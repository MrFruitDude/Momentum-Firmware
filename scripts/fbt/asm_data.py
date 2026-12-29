"""Makes the constants of the firmware smaller. Works on the text of the assembly files, after asm_outline.py and
before asm_place.py: a function with constants behind it can't run into the next one.

- equal:  constants with the same content are stored once
- near:   a text or table that only one function uses is put behind this function. Its address is then calculated
          (`adr`), which saves the 4 bytes of the address and is not slower than loading it. Functions whose
          place in the flash was chosen (`machine/order.txt`) stay as they are
- packed: the table with the functions that apps can use has 5.5 instead of 8 bytes for each. The linker puts the
          addresses into the full table, which is not part of the image. The packed one is made from it after linking
"""

import os
import re
import struct
import subprocess
from collections import defaultdict
from functools import lru_cache

from fbt.asm_outline import drop_unused_constants

SECTION_RE = re.compile(r"^\t\.(?:section\t([^\s,]+)|(text|data|bss)\b)")
LABEL_RE = re.compile(r"^([A-Za-z_.$][\w.$]*):$")
NAME_RE = re.compile(r"[A-Za-z_.$][\w.$]*")
CONDITIONS = "eq|ne|cs|hs|cc|lo|mi|pl|vs|vc|hi|ls|ge|lt|gt|le"
LOAD_RE = re.compile(
    rf"^\tldr((?:{CONDITIONS})?)\t(r\d+|ip|lr|sl|fp), (\.L\d+)(?:\+(\d+))?\s*(?:@.*)?$"
)
LITERAL_RE = re.compile(r"^\tldr\t(r\d+|ip|lr|sl|fp), =([A-Za-z_.$][\w.$]*)$")
OBJECT_RE = re.compile(
    r"^\t\.section\t\.rodata\.(?P<section>[^\s,]+),\"a\"(?:,%progbits)?\n"
    r"(?P<head>(?:\t\.(?:align|type|size|global|hidden)\t.*\n)*)"
    r"(?P<name>[A-Za-z_][\w.$]*):\n"
    r"(?P<body>(?:\t\.(?:word|short|hword|2byte|4byte|byte|ascii|space|zero)\t.*\n)+)"
    r"(?=\t\.(?:section|text|data|bss|global|align|ident)\b|\Z)",
    re.M,
)
ESCAPES = {"n": 10, "t": 9, "r": 13, "b": 8, "f": 12, "v": 11, '"': 34, "\\": 92}
UNITS = {"word": 4, "4byte": 4, "short": 2, "hword": 2, "2byte": 2, "byte": 1}
# `adr` reaches 4095 bytes, its short form 1020. Instructions are counted with 4 bytes, most have 2
REACH = 3900
NEAR = 1000
# Patched in every build
FIXED = re.compile(r"version")


def text_bytes(line):
    """The bytes of an .ascii line."""
    out = bytearray()
    text = line[line.index('"') + 1 : line.rindex('"')]
    for m in re.finditer(r"\\([0-7]{1,3})|\\(.)|([^\\]+)", text):
        if m[1]:
            out.append(int(m[1], 8))
        elif m[2]:
            out.append(ESCAPES[m[2]])
        else:
            out += m[3].encode()
    return bytes(out)


def data_size(lines):
    size = 0
    for line in lines:
        kind, _, value = line.strip().removeprefix(".").partition("\t")
        if kind == "ascii":
            size += len(text_bytes(line))
        elif kind in ("space", "zero"):
            size += int(value, 0)
        else:
            size += UNITS[kind] * (value.count(",") + 1)
    return size


def without_texts(line):
    return re.sub(r'"(?:[^"\\]|\\.)*"', "", line)


def merged_texts(path):
    """Texts in an object file that the linker shares with equal ones."""
    with open(path, "rb") as f:
        data = f.read()
    table, count = (
        struct.unpack_from("<I", data, 32)[0],
        struct.unpack_from("<H", data, 48)[0],
    )
    for i in range(count):
        s = struct.unpack_from("<10I", data, table + 40 * i)
        if s[2] & 0x32 == 0x32 and s[9] == 1:  # alloc, merge, strings
            for text in data[s[4] : s[4] + s[5]].split(b"\0")[:-1]:
                yield text + b"\0"


class Constant:
    def __init__(self, file, name, start, end, lines, align):
        self.file = file
        self.name = name
        self.start = start  # lines in the file
        self.end = end
        self.lines = lines
        self.align = align
        self.size = data_size(lines)


class Use:
    """A function that needs the address of a constant."""

    def __init__(self, function):
        self.function = function
        self.loads = []  # (line, condition, register)
        self.possible = True
        self.size = 0  # of the function, at most

    def is_far(self):
        """Every load may need 2 bytes more, is there still something to gain?"""
        return self.size > NEAR and len(self.loads) > 1


class DataPlacer:
    """`movable(file, function)`: can its size change? `others` are object files that are not in `texts`."""

    def __init__(self, texts, movable, others=()):
        self.texts = texts
        self.movable = movable
        self.others = others
        self.saved = 0

    # The same content only once

    def store_equal_once(self):
        """Gives the number of constants that now are another name for an equal one."""
        first = {}
        count = 0
        cut = defaultdict(list)
        extra = defaultdict(list)
        for file in sorted(self.texts):
            text = self.texts[file]
            names = {m[1]: m[2] for m in re.finditer(r"^(\.LC\d+):\n((?:\t\.ascii\t.*\n)+)", text, re.M)}  # fmt: skip
            exported = set(re.findall(r"^\t\.global\t(\S+)$", text, re.M))
            for m in OBJECT_RE.finditer(text):
                name = m["name"]
                if FIXED.search(name) or name != m["section"]:
                    continue
                if text.count(f"\t.size\t{name},") != 1 or ".LANCHOR" in m[0]:
                    continue
                size = data_size(m["body"].splitlines())
                if size < 8:
                    continue
                body = m["body"]
                known = True
                for word in NAME_RE.findall(without_texts(re.sub(r"^\t\.\w+\t", "", body, flags=re.M))):  # fmt: skip
                    if word in names:
                        body = body.replace(f"\t{word}\n", f"\t<{names[word]}>\n")
                    elif word.startswith(".") or not self.is_global(file, word, text):
                        known = False
                if not known:
                    continue
                align = max([int(a) for a in re.findall(r"\.align\t(\d+)", m["head"])] or [0])  # fmt: skip
                key = align, body
                if key not in first:
                    first[key] = file, name, name in exported
                    continue
                if name in exported:
                    continue  # Has to be defined where it is
                keep_file, keep, is_exported = first[key]
                if keep_file != file and not is_exported:
                    alias = f"folded_data_{count}"
                    extra[keep_file].append(f"\t.global\t{alias}\n\t.set\t{alias}, {keep}\n")  # fmt: skip
                    first[key] = keep_file, alias, True
                    keep = alias
                cut[file].append((m.start(), m.end(), f"\t.set\t{name}, {keep}\n"))
                self.saved += size
                count += 1
        for file in cut.keys() | extra.keys():
            text = self.texts[file]
            for start, end, new in sorted(cut[file], reverse=True):
                text = text[:start] + new + text[end:]
            self.texts[file] = text + "".join(extra[file])
        return count

    @staticmethod
    def is_global(file, word, text):
        defined = re.search(rf"^{re.escape(word)}:$", text, re.M)
        return not defined or f"\t.global\t{word}\n" in text

    # Behind the function that uses it

    def place_near(self):
        """Gives the number of constants that are behind their function now."""
        constants, uses, blocked = [], {}, set()
        self.lines = {file: text.split("\n") for file, text in self.texts.items()}
        for file in sorted(self.texts):
            found = self.read_constants(file)
            constants += found.values()
            self.read_uses(file, found, uses, blocked)
        self.contents = defaultdict(list)
        for c in constants:
            if c.name.startswith(".LC"):
                content = b"".join(text_bytes(line) for line in c.lines)
                self.contents[content].append(c)
        for path in self.others:
            for text in merged_texts(path):
                self.contents[text].append(None)
        chosen = defaultdict(list)
        # The end of a text can be another text, the linker stores that only once
        backwards = sorted(content[::-1] for content in self.contents)
        shared = set()
        for a, b in zip(backwards, backwards[1:]):
            if b.startswith(a):
                shared |= {a[::-1], b[::-1]}
        for content, same in self.contents.items():
            if content in shared or None in same or content.count(0) != 1:
                continue
            users = [u for c in same for u in uses.get((c.file, c.name), {}).values()]
            if any((c.file, c.name) in blocked for c in same) or not users:
                continue
            if not all(u.possible for u in users):
                continue
            if len(users) > 1 and len(content) > 4 or any(u.is_far() for u in users):
                continue
            for c in same:
                for u in uses.get((c.file, c.name), {}).values():
                    chosen[c.file, u.function].append((c, u))
        for c in constants:
            if c.name.startswith(".LC") or (c.file, c.name) in blocked:
                continue
            users = list(uses.get((c.file, c.name), {}).values())
            if len(users) == 1 and users[0].possible and not users[0].is_far():
                chosen[c.file, users[0].function].append((c, users[0]))
        for key, items in chosen.items():
            items.sort(key=lambda x: (x[0].size, x[0].name))
            while sum(c.size + 4 for c, _ in items) + items[0][1].size > REACH:
                items.pop()
                if not items:
                    break
        chosen = {key: items for key, items in chosen.items() if items}
        self.move(chosen)
        return sum(len(v) for v in chosen.values())

    def read_constants(self, file):
        """Texts, and tables that are not known outside of the file."""
        lines = self.lines[file]
        exported = {line[9:] for line in lines if line.startswith("\t.global\t")}
        found = {}
        section = ""
        n = 0
        while n < len(lines):
            line = lines[n]
            if m := SECTION_RE.match(line):
                section = m[1] or m[2]
            elif ".str1." in section and (m := re.match(r"^(\.LC\d+):$", line)):
                end = n + 1
                while end < len(lines) and lines[end].startswith("\t.ascii\t"):
                    end += 1
                if end > n + 1:
                    found[m[1]] = Constant(file, m[1], n, end, lines[n + 1 : end], 0)
                n = end
                continue
            n += 1
        text = "\n".join(lines)
        at = 0
        number = 0
        for m in OBJECT_RE.finditer(text):
            number += text.count("\n", at, m.start())
            at = m.start()
            name = m["name"]
            if name in exported or FIXED.search(name) or name != m["section"]:
                continue
            body = m["body"].splitlines()
            align = max([int(a) for a in re.findall(r"\.align\t(\d+)", m["head"])] or [0])  # fmt: skip
            c = Constant(file, name, number, number + m[0].count("\n"), body, align)
            if align <= 2:
                found[name] = c
        return found

    def read_uses(self, file, found, uses, blocked):
        lines = self.lines[file]
        inside = [
            range(c.start, c.end)
            for c in found.values()
            if not c.name.startswith(".LC")
        ]
        own = {n: r for r in inside for n in r}
        n = 0
        while n < len(lines):
            m = SECTION_RE.match(lines[n])
            end = n + 1
            while end < len(lines) and not SECTION_RE.match(lines[end]):
                end += 1
            name = m and m[1] and re.match(r"\.text\.(.+)", m[1])
            if name:
                self.read_function(file, name[1], n + 1, end, found, uses, blocked)
            else:
                for k in range(n, end):
                    line = lines[k]
                    if LABEL_RE.match(line) or line.startswith("\t.ascii"):
                        continue
                    for word in NAME_RE.findall(without_texts(line)):
                        if word in found and not (
                            k in own and k in range(found[word].start, found[word].end)
                            and re.match(r"^\t\.(section|type|size)\t", line)
                        ):  # fmt: skip
                            blocked.add((file, word))
            n = end

    def read_function(self, file, name, start, end, found, uses, blocked):
        lines = self.lines[file]
        pools, loads = {}, defaultdict(list)
        other = set()  # Labels that are used in a way that is not known here
        label, offset = None, 0
        direct = []
        size = 0
        for n in range(start, end):
            line = lines[n]
            if m := LABEL_RE.match(line):
                label, offset = m[1], 0
                continue
            if m := re.match(r"^\t\.word\t(\S+)$", line):
                if label:
                    pools[label, offset] = n, m[1]
                offset += 4
                size += 4
                continue
            if line.startswith("\t.align"):
                continue
            label = None
            if m := LOAD_RE.match(line):
                loads[m[3], int(m[4] or 0)].append((n, m[1], m[2]))
            elif m := LITERAL_RE.match(line):
                direct.append((n, "", m[1], m[2]))
            else:
                other.update(re.findall(r"\.L\d+", line))
                for word in NAME_RE.findall(without_texts(line.split("@")[0])):
                    if word in found:
                        blocked.add((file, word))
            if line.startswith("\t") and not line.startswith(("\t.", "\t@")):
                size += 4
        movable = self.movable(file, name) and size < REACH
        in_pool = {n for n, _ in pools.values()}
        for n in range(start, end):
            m = re.match(r"^\t\.word\t([A-Za-z_.$][\w.$]*)", lines[n])
            if m and m[1] in found and n not in in_pool:
                blocked.add((file, m[1]))
        for (label, offset), (_, value) in pools.items():
            word = NAME_RE.match(value)
            if not word or word[0] not in found:
                continue
            if value != word[0]:
                blocked.add((file, word[0]))
                continue
            use = uses.setdefault((file, value), {}).setdefault(name, Use(name))
            use.loads += loads[label, offset]
            use.size = size
            use.possible &= (
                movable and label not in other and bool(loads[label, offset])
            )
        for n, condition, register, value in direct:
            if value in found:
                use = uses.setdefault((file, value), {}).setdefault(name, Use(name))
                use.loads.append((n, condition, register))
                use.possible &= movable
                use.size = size

    @staticmethod
    def arrange(items):
        """The order with the least padding. `adr` has 2 bytes for a multiple of 4, else 4 bytes."""
        items = sorted(items, key=lambda x: (x[0].align < 2, x[0].size % 4, x[0].name))
        head, items = items[:-9], items[-9:]
        start = 0
        for c, _ in head:
            start = (start + c.size + 3) & ~3

        def narrow(use):
            return sum(r in ("r0", "r1", "r2", "r3", "r4", "r5", "r6", "r7") for *_, r in use.loads)  # fmt: skip

        @lru_cache(None)
        def best(left, at):
            if not left:
                return -at % 4, ()
            options = []
            for i in range(len(items)):
                if not left >> i & 1:
                    continue
                c, use = items[i]
                for align in {c.align, 2}:
                    pad = -at % (1 << align)
                    here = (at + pad) % 4
                    cost = pad + (2 * narrow(use) if here else 0)
                    rest, order = best(left & ~(1 << i), (here + c.size) % 4)
                    options.append((cost + rest, ((i, align), *order)))
            return min(options)

        _, order = best((1 << len(items)) - 1, 0)
        return [(c, u, 2) for c, u in head] + [(*items[i], a) for i, a in order]

    def move(self, chosen):
        cuts = defaultdict(dict)
        for (file, function), items in chosen.items():
            lines = self.lines[file]
            for c, _ in items:
                for n in range(c.start, c.end):
                    cuts[file][n] = None
        for (file, function), items in chosen.items():
            lines = self.lines[file]
            start = next(n for n, line in enumerate(lines) if re.match(rf"^\t\.section\t\.text\.{re.escape(function)}(,|$)", line))  # fmt: skip
            size = next(n for n in range(start, len(lines)) if lines[n].startswith("\t.size\t"))  # fmt: skip
            new = ["\t.align\t2"]
            for c, _, align in self.arrange(items):
                if align:
                    new.append(f"\t.align\t{align}")
                if not c.name.startswith(".LC"):
                    new += [f"\t.type\t{c.name}, %object", f"\t.size\t{c.name}, {c.size}"]  # fmt: skip
                # A text of two functions is there twice, each has its own label
                new += [f"{self.label(c, function)}:", *c.lines]
            cuts[file][size] = "\n".join([*new, lines[size]])
            for c, use in items:
                for n, condition, register in use.loads:
                    cuts[file][
                        n
                    ] = f"\tadr{condition}\t{register}, {self.label(c, function)}"
        for file, cut in cuts.items():
            lines = [cut.get(n, line) for n, line in enumerate(self.lines[file])]
            text = "\n".join(line for line in lines if line is not None)
            self.texts[file] = drop_unused_constants(text)

    @staticmethod
    def label(constant, function=""):
        if constant.name.startswith(".LC"):
            return f".LN{constant.name[3:]}.{function}"
        return constant.name


class Elf:
    """Just enough of an ELF file to read tables and to change bytes in place."""

    def __init__(self, path):
        self.path = path
        with open(path, "rb") as f:
            self.data = bytearray(f.read())
        table = struct.unpack_from("<I", self.data, 32)[0]
        count, names = struct.unpack_from("<HH", self.data, 48)
        self.sections = [struct.unpack_from("<10I", self.data, table + 40 * i) for i in range(count)]  # fmt: skip
        self.names = [self.text(self.sections[names], s[0]) for s in self.sections]
        self.symbols = []  # (name, value, size, info, section)
        for s in self.sections:
            if s[1] == 2:
                self.table = s[4]
                texts = self.sections[s[6]]
                for i in range(s[5] // 16):
                    name, value, size, info, _, section = struct.unpack_from("<IIIBBH", self.data, s[4] + 16 * i)  # fmt: skip
                    self.symbols.append((self.text(texts, name), value, size, info, section))  # fmt: skip

    def text(self, section, offset):
        start = section[4] + offset
        return self.data[start : self.data.index(b"\0", start)].decode()

    def content(self, index):
        s = self.sections[index]
        return bytes(self.data[s[4] : s[4] + s[5]])

    def offset(self, name):
        """Where the value of a variable is in the file."""
        found = {(v, i) for n, v, _, _, i in self.symbols if n == name and 0 < i < len(self.sections) and self.sections[i][2] & 2}  # fmt: skip
        if len(found) != 1:
            raise ValueError(f"{len(found)} variables are called {name}")
        value, index = found.pop()
        s = self.sections[index]
        return s[4] + value - s[3]

    def relocations(self):
        """Number of a section -> [(offset, type, number of the symbol)]"""
        found = defaultdict(list)
        for s in self.sections:
            if s[1] == 9:
                for at in range(s[4], s[4] + s[5], 8):
                    offset, info = struct.unpack_from("<II", self.data, at)
                    found[s[7]].append((offset, info & 255, info >> 8))
        return found

    def write(self, path=None):
        with open(path or self.path, "wb") as f:
            f.write(self.data)


def share_equal_objects(path, output):
    """Tables with the same content in a compiled object: all names point to the first one, the linker leaves
    out the others. Gives the bytes saved."""
    elf = Elf(path)
    relocations = elf.relocations()
    owners = defaultdict(list)
    for i, (name, _, _, info, section) in enumerate(elf.symbols):
        # $d says that data begins here
        if info & 15 != 3 and name[:1] != "$" and 0 < section < len(elf.sections):
            owners[section].append(i)
    # Compare nanopb descriptors after their field and submessage tables.
    # Two relocation symbols can then refer to the same read-only data.
    protobuf = os.fspath(path).endswith(".pb.o")
    tables, messages = [], []
    for section, symbols in sorted(owners.items()):
        name, value, size, info, _ = elf.symbols[symbols[0]]
        s = elf.sections[section]
        # Icons are found by their address, they have to stay different
        if elf.names[section] != f".rodata.{name}" or re.match("[IA]_", name) or FIXED.search(name):  # fmt: skip
            continue
        if len(symbols) != 1 or info != 0x11 or value or size != s[5] or s[2] != 2:
            continue
        if protobuf and name.startswith("PB_") and name.endswith("_msg"):
            messages.append(section)
        else:
            tables.append(section)

    saved = 0
    aliases = {}
    for group in (tables, messages):
        first = {}
        for section in group:
            refs = relocations[section]
            if group is messages:
                refs = [(off, kind, aliases.get(sym, sym)) for off, kind, sym in refs]
            key = elf.content(section), elf.sections[section][8], tuple(refs)
            if key not in first:
                first[key] = section
                continue
            symbol = owners[section][0]
            if group is tables:
                aliases[symbol] = owners[first[key]][0]
            struct.pack_into("<H", elf.data, elf.table + 16 * symbol + 14, first[key])
            saved += elf.symbols[symbol][2]
    elf.write(output)
    return saved


class ApiTable:
    """The table with the functions that apps can use, see api_resolve.s for the packed form."""

    NAME = "_ZL13elf_api_table"
    INTERFACE = "_ZL17elf_api_interface"
    FULL = ".api_full"
    SOURCE = os.path.join(os.path.dirname(__file__), "api_resolve.s")
    FUNCTION = "elf_resolve_from_hashtable"
    LINKER_SCRIPT = f"    {FULL} 0 (INFO) : {{ KEEP(*({FULL})) }}\n"

    def __init__(self, path, output):
        """Takes the full table in the object `path` out of the image."""
        elf = Elf(path)
        data = elf.content(elf.names.index(f".rodata.{self.NAME}"))
        self.hashes = [h for h, _ in struct.iter_unpack("<II", data)]
        self.count = len(self.hashes)
        if self.hashes != sorted(set(self.hashes)) or self.count > 8000:
            raise ValueError("the API table is not what was expected")
        self.size = 2 * self.count + (7 * self.count + 1) // 2
        rename = f".rodata.{self.NAME}={self.FULL}"
        subprocess.run(["arm-none-eabi-objcopy", "--rename-section", rename, path, output], check=True)  # fmt: skip

    def add_to(self, text, functions):
        """Puts the packed table (still empty) and the function that reads it into the assembly."""
        old = next(m for m in functions.finditer(text) if m["name"] == self.FUNCTION)
        with open(self.SOURCE) as f:
            new = f.read()
        new = new.replace("* API_COUNT", f"* {self.count}")
        new = new.replace("#API_COUNT", f"#{self.count}")
        table = (
            f'\t.section\t.rodata.{self.NAME},"a"\n\t.align\t1\n'
            f"\t.type\t{self.NAME}, %object\n\t.size\t{self.NAME}, {258 + self.size}\n"
            f"{self.NAME}:\n\t.word\t.LAPI_ENTRY\n\t.space\t254\n.LAPI_TABLE:\n\t.space\t{self.size}\n"
        )
        return text[: old.start()] + table + new + text[old.end() :]

    def pack(self, addresses):
        before = bytearray(258)
        starts = [sum(h >> 24 < b for h in self.hashes) for b in range(257)]
        for b, start in enumerate(starts):
            struct.pack_into("<b", before, 257 - b, start - b * self.count // 256)
        records = 0
        for i, (h, a) in enumerate(zip(self.hashes, addresses)):
            if 0x08000000 <= a < 0x080F0000:
                a -= 0x08000000
            elif 0x20000000 <= a < 0x20010000:
                a += 0xF0000 - 0x20000000
            else:
                raise ValueError(f"address {a:#x} does not fit into the API table")
            records |= (a << 8 | h & 255) << 28 * i
        middle = struct.pack(f"<{self.count}H", *(h >> 8 & 0xFFFF for h in self.hashes))
        return before + middle + records.to_bytes(self.size - len(middle), "little")

    def fill(self, path):
        """Packs the addresses that the linker has put into the full table."""
        elf = Elf(path)
        full = list(struct.iter_unpack("<II", elf.content(elf.names.index(self.FULL))))
        if [h for h, _ in full] != self.hashes:
            raise ValueError("the API table has changed")
        packed = self.pack([a for _, a in full])
        at = elf.offset(self.NAME)
        # The assembler has left the address of the search here
        search = struct.unpack_from("<I", elf.data, at)[0] | 1
        elf.data[at : at + len(packed)] = packed
        value = next(v for n, v, _, _, i in elf.symbols if n == self.NAME and elf.sections[i][2] & 2)  # fmt: skip
        table = value + 258
        struct.pack_into("<III", elf.data, elf.offset(self.INTERFACE) + 4, search, table, table)  # fmt: skip
        elf.write()
