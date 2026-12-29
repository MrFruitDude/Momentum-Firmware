"""Leaves out functions of asm/ that have the same machine code as another one."""

import re
from collections import defaultdict

# Everything up to the next label or section
CONSTANT_RE = re.compile(
    r"^(\.LC\d+):\n((?:(?!\t\.(?:section|text|data|bss)\b)\t.*\n)*)", re.M
)
LITERAL_RE = re.compile(
    r'\t\.(?:ascii\t".*"|(?:byte|short|word|space|align)\t-?\d+(?:,\s*-?\d+)*)'
)
WORD_RE = re.compile(r"[A-Za-z_.$][\w.$]*")
SECTION_RE = re.compile(
    r"^\t(?:\.section\t(?P<name>[^\s,]+)[^\n]*|\.text|\.data|\.bss)$", re.M
)


class Folder:
    """Keep one copy of functions with the same machine code.

    `texts` maps each asm file to its text. Only files of the same `group` share functions,
    because not every build uses all groups. A function stays as it is when code (not a table)
    takes its address: such addresses may be compared with each other.
    """

    def __init__(self, texts, function_re, group):
        self.texts = texts
        self.group = group
        self.functions = {}  # (file, name) -> match
        self.globals = {}  # (group, name) -> (file, name)
        self.keep = set()
        self.labels = {}
        self.words = {}  # (file, name) -> how a name that is not a function is compared
        address_taken = set()
        for file, text in texts.items():
            local = {}
            for m in function_re.finditer(text):
                name = m["name"]
                local[name] = m
                self.functions[file, name] = m
                if f"\t.global\t{name}\n" in m[0]:
                    self.globals[group(file), name] = (file, name)
                if (
                    f"\t.weak\t{name}\n" in text
                    or ",comdat" in m[0]
                    or "\t.section" in m[0][10:]
                    or m["section"] != name
                    or text.count(f"\n{name}:\n") != 1
                    or re.search(
                        rf"^\t\.(thumb_)?set\t.*\b{re.escape(name)}\b", text, re.M
                    )
                ):
                    self.keep.add((file, name))
            self.labels[file] = self.constants(text)
            # Which section a mention of an address is in
            marks = [
                (m.start(), m["name"] or ".text") for m in SECTION_RE.finditer(text)
            ]
            for (start, section), (end, _) in zip(marks, marks[1:] + [(len(text), "")]):
                if not section.startswith(".text"):
                    continue
                for m in re.finditer(
                    r"^\t(?:\.word\t|mov[wt]\t.*:(?:lower|upper)16:|adr\w*\t.*, )([A-Za-z_][\w.$]*)",
                    text[start:end],
                    re.M,
                ):
                    address_taken.add((file, m[1]) if m[1] in local else m[1])
        for file, name in self.functions:
            is_global = self.globals.get((group(file), name)) == (file, name)
            if (file, name) in address_taken or (is_global and name in address_taken):
                self.keep.add((file, name))

    @staticmethod
    def constants(text):
        """Constants without a name are the same when their data is, whatever their label is."""
        found = {}
        for m in CONSTANT_RE.finditer(text):
            lines = m[2].splitlines()
            # Only plain data: an address may be of something else in every file
            if lines and all(LITERAL_RE.fullmatch(line) for line in lines):
                found[m[1]] = m[2]
        return found

    def template(self, file, name):
        """The code with everything that depends on names taken out."""
        body = self.functions[file, name][0]
        body = re.sub(r"[ \t]*@ .*", "", body)
        body = re.sub(
            r"^\t\.(section|global|type|size|syntax|thumb|thumb_func)\b.*\n",
            "",
            body,
            flags=re.M,
        )
        body = re.sub(r"^\s*\n", "", body, flags=re.M)
        own = {
            m[1]: f"L{i}" for i, m in enumerate(re.finditer(r"^(\.L\w+):", body, re.M))
        }
        refs = []

        def word(m):
            w = m[0]
            if w in own:
                return own[w]
            if w == name:
                return "SELF"
            if w in self.labels[file]:
                return f"<{self.labels[file][w]}>"
            if w.startswith(".L"):
                return f"<{file}:{w}>"
            target = (file, w)
            if target not in self.functions:
                target = self.globals.get((self.group(file), w))
            if target is None:
                if (file, w) not in self.words:
                    # A variable of this file or something from another one
                    local = (
                        f"\n{w}:\n" in self.texts[file]
                        and f"\t.global\t{w}\n" not in self.texts[file]
                    )
                    self.words[file, w] = f"<{file}:{w}>" if local else w
                return self.words[file, w]
            refs.append(target)
            return "<REF>"

        return self.group(file), WORD_RE.sub(word, body), refs

    def classes(self):
        templates = {f: self.template(*f) for f in self.functions}
        cls = {f: 0 for f in self.functions}
        count = 1
        while True:
            ids = {}
            new = {}
            for f, (group, body, refs) in templates.items():
                key = (
                    f if f in self.keep else (group, body, tuple(cls[r] for r in refs))
                )
                new[f] = ids.setdefault(key, len(ids))
            if len(ids) == count:
                return new
            cls, count = new, len(ids)

    def fold(self):
        members = defaultdict(list)
        for f, c in self.classes().items():
            members[c].append(f)
        cuts = defaultdict(list)
        added = defaultdict(list)
        count = 0
        for group in members.values():
            if len(group) < 2:
                continue
            group.sort()
            file, name = first = group[0]
            shared = name
            if self.globals.get((self.group(file), name)) != first:
                shared = "folded_" + re.sub(
                    r"\W", "_", f"{file.removeprefix('asm/').removesuffix('.s')}_{name}"
                )
                added[file] += [
                    f"\t.global\t{shared}",
                    f"\t.thumb_set\t{shared}, {name}",
                ]
            for f in group[1:]:
                dup_file, dup = f
                m = self.functions[f]
                count += 1
                if self.globals.get((self.group(dup_file), dup)) == f:
                    cuts[dup_file].append((m, ""))
                    added[file] += [f"\t.global\t{dup}", f"\t.thumb_set\t{dup}, {name}"]
                else:
                    cuts[dup_file].append(
                        (m, f"\t.set\t{dup}, {shared if dup_file != file else name}\n")
                    )
        for file in self.texts.keys() & (cuts.keys() | added.keys()):
            text = self.texts[file]
            for m, new in sorted(cuts[file], key=lambda c: -c[0].start()):
                text = text[: m.start()] + new + text[m.end() :]
            if added[file]:
                text = (
                    text.rstrip("\n")
                    + "\n@ The same code is also used as:\n"
                    + "\n".join(added[file])
                    + "\n"
                )
            self.texts[file] = text
        return count
