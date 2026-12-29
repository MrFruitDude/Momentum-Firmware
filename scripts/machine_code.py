#!/usr/bin/env python3
"""Make the machine code of the main firmware from the assembly (see machine/ReadMe.md)."""

import json
import os
import re
import shlex
import struct
import subprocess
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from tempfile import NamedTemporaryFile, TemporaryDirectory

from asm_firmware import FUNCTION_RE
from fbt.asm_data import ApiTable, DataPlacer, share_equal_objects
from fbt.asm_fold import Folder
from fbt.asm_logs import pack_formats
from fbt.asm_order import name_pairs, normalise
from fbt.asm_outline import Outliner
from fbt.asm_place import Placer
from fbt.asm_sources import APP_SET_DEPENDENT, ASM_ROOT, asm_path
from fbt.machine_image import MACHINE_ROOT, Image, changed_inputs, write_inputs
from flipper.app import App

LINKER = "arm-none-eabi-g++"
ARCH = "-mcpu=cortex-m4 -mfloat-abi=hard -mfpu=fpv4-sp-d16 -mthumb".split()
LINKER_SCRIPT = "targets/f7/stm32wb55xx_flash.ld"
SPEED_FILE = f"{MACHINE_ROOT}/speed.txt"
ORDER_FILE = f"{MACHINE_ROOT}/order.txt"
# What makes the machine code, apart from the code itself
TOOLS = (
    "scripts/machine_code.py",
    "scripts/fbt/api_resolve.s",
    "scripts/fbt/asm_data.py",
    "scripts/fbt/asm_fold.py",
    "scripts/fbt/asm_logs.py",
    "scripts/fbt/asm_order.py",
    "scripts/fbt/asm_outline.py",
    "scripts/fbt/asm_place.py",
    "scripts/fbt/machine_image.py",
    "site_scons/firmwareopts.scons",
    LINKER_SCRIPT,
    SPEED_FILE,
    ORDER_FILE,
)
# Different in every build, put in later
VERSION_HEADER = "toolbox/version.inc.h"

LISTING_RE = re.compile(r"^ *(\d+) (?:[0-9a-f]{4,8}|    ) ([0-9A-F]+(?: [0-9A-F]+)*) ")
MEMBER_RE = re.compile(r"0x[0-9a-f]+\s+0x([0-9a-f]+) (\S+)$", re.M)
UNUSED_RE = re.compile(r"^ \.text\.(\S+)\s+0x[0-9a-f]+\s+0x[0-9a-f]+ (\S+)$", re.M)


def read_list(path):
    """Lines of a text file without comments."""
    if not os.path.exists(path):
        return []
    with open(path) as f:
        lines = (line.split("#")[0].strip() for line in f)
        return [line for line in lines if line]


class Main(App):
    def init(self):
        self.subparsers = self.parser.add_subparsers(help="sub-command help")
        make = self.subparsers.add_parser("make", help="Write machine/ from asm/")
        make.add_argument("--build-dir", default="build/f7-firmware-C")
        make.add_argument("--output", help="Write firmware.elf and .bin here instead")
        make.add_argument(
            "--other-apps",
            action="store_true",
            help="The build has another app set, such as unit_tests",
        )
        make.add_argument("--no-fold", action="store_true")
        make.add_argument("--no-outline", action="store_true")
        make.add_argument("--no-order", action="store_true")
        make.add_argument("--no-data", action="store_true")
        make.add_argument(
            "--only-normalise",
            action="store_true",
            help="Only bring instructions into another order, for checks",
        )
        make.set_defaults(func=self.make)
        check = self.subparsers.add_parser("check", help="Find what changed since")
        check.set_defaults(func=self.check)

    # What is in the firmware

    def linked_objects(self):
        """Objects of the last build in link order: (path of the object, source or None)."""
        build_dir = self.args.build_dir
        with open(f"{build_dir}/firmware.elf.map") as f:
            text = f.read()
        unused, _, text = text.partition("Linker script and memory map")
        self.unused = Counter((n, f) for f, n in UNUSED_RE.findall(unused))
        found = {}
        for size, name in MEMBER_RE.findall(text):
            if int(size, 16) and "toolchain/" not in name and name != "stubs":
                found.setdefault(name)
        with open(f"{build_dir}/compile_commands.json") as f:
            commands = json.load(f)
        self.map_names = {}
        sources = {}
        by_content = {}
        for entry in commands:
            if "/.extapps/" in entry["output"] or not os.path.exists(entry["output"]):
                continue
            sources[os.path.normpath(entry["output"])] = entry
            with open(entry["output"], "rb") as f:
                key = os.path.basename(entry["output"]), f.read()
            by_content[key] = entry
        objects = []
        archives = {}
        for name in found:
            if m := re.search(r"^(.+\.a)\((.+)\)$", name):
                if m[1] not in archives:
                    archives[m[1]] = self.archive_members(m[1])
                # Two sources in different folders may have the same name
                members = archives[m[1]][m[2]]
                for data in members:
                    if entry := by_content.get((m[2], data)):
                        objects.append((entry["output"], entry))
                        self.map_names[entry["output"]] = name, len(members)
                        continue
                    # Icons, they are made outside of the build folder
                    path = f"{self.temp}/{len(objects)}_{m[2]}"
                    with open(path, "wb") as f:
                        f.write(data)
                    objects.append((path, None))
                continue
            elif os.path.exists(name):
                entry = sources.get(os.path.relpath(name))
                if entry is None:
                    objects.append((name, None))
                    continue
            else:
                continue
            objects.append((entry["output"], entry))
            self.map_names[entry["output"]] = name, 1
        return objects

    def without_unused(self, text, output):
        """Leave out the functions that the linker would throw away."""
        name, copies = self.map_names[output]

        def keep(m):
            unused = self.unused[name, m["name"]] >= copies
            return "" if unused and m["section"] == m["name"] else m[0]

        return FUNCTION_RE.sub(keep, text)

    @staticmethod
    def archive_members(path):
        with open(path, "rb") as f:
            data = f.read()
        members = {}
        names = b""
        at = 8
        while at < len(data):
            name = data[at : at + 16].decode().strip()
            size = int(data[at + 48 : at + 58])
            body = data[at + 60 : at + 60 + size]
            at += 60 + size + (size & 1)
            if name == "//":
                names = body
            elif name not in ("/", "/SYM64/"):
                if name[0] == "/":
                    start = int(name[1:])
                    name = names[start : names.index(b"/", start)].decode()
                members.setdefault(name.rstrip("/"), []).append(body)
        return members

    def dependencies(self, entry):
        """Files in the repo that this C source is made from."""
        args = shlex.split(entry["command"])
        out = args.index("-o")
        del args[out : out + 2]
        args = [a for a in args if a not in ("-c", "-g") and not a.startswith("-Wa,")]
        text = subprocess.run(
            [*args, "-MM"], check=True, capture_output=True, text=True
        ).stdout
        deps = text.split(":", 1)[1].replace("\\\n", " ").split()
        return {os.path.relpath(d) for d in deps}

    # Making it smaller

    def sizes(self, text):
        """Bytes that each line of an assembly file puts into the firmware."""
        # A short branch can span constants placed after a function. Include all
        # 4 KiB reachable by ADR, even for a single long .ascii or .space line.
        listing = subprocess.run(
            [
                "arm-none-eabi-as",
                *ARCH,
                "-aln",
                "--listing-cont-lines=1024",
                "-o",
                os.devnull,
                "-",
            ],
            input=text,
            check=True,
            capture_output=True,
            text=True,
        ).stdout
        sizes = Counter()
        for line in listing.split("\n"):
            if m := LISTING_RE.match(line + " "):
                sizes[int(m[1]) - 1] += len(m[2].replace(" ", "")) // 2
        return sizes

    @staticmethod
    def sections(text):
        """Name, bytes and alignment of the sections with code."""
        with NamedTemporaryFile(suffix=".o") as file:
            subprocess.run(
                ["arm-none-eabi-as", *ARCH, "-o", file.name, "-"],
                input=text,
                check=True,
                text=True,
            )
            data = file.read()
        (start,) = struct.unpack_from("<I", data, 32)
        size, count, names = struct.unpack_from("<HHH", data, 46)
        headers = [
            struct.unpack_from("<10I", data, start + i * size) for i in range(count)
        ]
        found = []
        for h in headers:
            if h[2] & 4:  # Code
                at = headers[names][4] + h[0]
                name = data[at : data.index(b"\0", at)].decode()
                found.append((name, h[5], h[8]))
        return found

    def is_cold(self, file, function):
        """Functions that may take a few cycles longer."""
        path = file.removeprefix(f"{ASM_ROOT}/").removesuffix(".s")
        if function in self.busy:
            return False

        def fits(rule):
            where, _, name = rule.partition(":")
            return re.match(where, path) and re.fullmatch(name or ".*", function)

        return any(fits(r[1:]) for r in self.speed if r[0] == "!") or not any(
            fits(r) for r in self.speed if r[0] != "!"
        )

    def shrink(self, texts, pool):
        """Smaller code. The constants and the places of the functions come after it."""
        self.speed = read_list(SPEED_FILE)
        self.busy = {
            line.split()[0].removeprefix(".text.") for line in read_list(ORDER_FILE)
        }
        self.line_sizes = sizes = {}
        if self.args.only_normalise or not self.args.no_outline:
            for file, text in texts.items():
                texts[file] = name_pairs(text)
            sizes.update(self.all_sizes(texts, texts, pool))
            counts = normalise(Outliner(texts, sizes.get, self.is_cold))
            self.logger.info(
                "%d functions with other registers, %d places in another order" % counts
            )
        if self.args.only_normalise:
            return
        before = dict(texts)
        if not self.args.no_fold:
            count = Folder(texts, FUNCTION_RE, lambda _: "firmware").fold()
            self.logger.info(f"{count} more functions use the code of another one")
        if self.args.no_outline:
            return
        changed = [f for f in texts if texts[f] != before[f]]
        sizes.update(self.all_sizes(changed, texts, pool))
        known = {}
        for i in range(5):
            before = dict(texts)
            outliner = Outliner(texts, sizes.get, self.is_cold, f"shared{i}", known)
            count = outliner.run()
            self.logger.info(
                f"{count} repeated sequences stored once, {outliner.saved} bytes less"
            )
            changed = [f for f in texts if texts[f] != before[f]]
            sizes.update(self.all_sizes(changed, texts, pool))
            if outliner.saved < 100:
                break
        before = dict(texts)
        outliner = Outliner(texts, sizes.get, self.is_cold, "shared5", known)
        count = outliner.run(credit_literals=True)
        self.logger.info(
            f"{count} sequences shared including single-use constants, {outliner.saved} bytes less"
        )
        changed = [f for f in texts if texts[f] != before[f]]
        sizes.update(self.all_sizes(changed, texts, pool))

    def shrink_data(self, texts, objects):
        """Smaller constants, see asm_data.py. Gives the objects to link instead of the ones that are not assembly."""
        self.api = None
        if self.args.no_data or self.args.only_normalise:
            return {}
        count = pack_formats(texts)
        self.logger.info(f"{count} log formats packed")
        others = {}
        for path, entry in objects:
            if entry and self.from_asm(entry):
                continue
            output = f"{self.temp}/data_{len(others)}.o"
            if entry and entry["file"].endswith("/firmware_api.cpp"):
                self.api = ApiTable(path, output)
                source = next(t for t in texts if t.endswith("/api_hashtable.cpp.s"))
                texts[source] = self.api.add_to(texts[source], FUNCTION_RE)
            else:
                share_equal_objects(path, output)
            others[path] = output
        placer = DataPlacer(texts, lambda _, f: f not in self.busy, others)
        count = placer.store_equal_once()
        self.logger.info(f"{count} constants are the same as another one")
        count = placer.place_near()
        self.logger.info(f"{count} constants are behind the function that uses them")
        return others

    def place(self, texts, pool, unused=()):
        """Every function next to the one it jumps to, see asm_place.py. Nothing may change the code after this."""
        self.placer = None
        if self.args.only_normalise or self.args.no_outline:
            return

        def sections(files):
            for found in pool.map(self.sections, [texts[f] for f in files]):
                yield from found

        self.placer = Placer(texts, self.line_sizes, sections, self.busy, unused)
        counts = self.placer.run()
        self.logger.info("%d jumps left out, %d made short" % counts)

    def all_sizes(self, files, texts, pool):
        return dict(zip(files, pool.map(self.sizes, [texts[f] for f in files])))

    # Linking

    def linker_script(self):
        """The usual one, but with the busiest functions first and in a fixed order."""
        with open(LINKER_SCRIPT) as f:
            text = f.read()
        order = [] if self.args.no_order else read_list(ORDER_FILE)
        lines = []
        for line in order:
            section, _, align = line.partition(" ")
            if align:
                lines.append(f"        . = ALIGN({int(align)});")
            lines.append(f"        *({section})")
        if self.placer:
            lines.append("        . = ALIGN(4);")
            lines += [f"        *({section})" for section in self.placer.order]
        mark = (
            "        *lib*.a:*(.text .text.*) /* code from libraries before apps */\n"
        )
        if mark not in text:
            raise ValueError(f"{LINKER_SCRIPT} has changed, look at machine_code.py")
        text = text.replace(mark, "".join(f"{line}\n" for line in lines))
        if self.api:
            end = "    .ARM.attributes 0 "
            if end not in text:
                raise ValueError(
                    f"{LINKER_SCRIPT} has changed, look at machine_code.py"
                )
            text = text.replace(end, ApiTable.LINKER_SCRIPT + end)
        path = f"{self.temp}/firmware.ld"
        with open(path, "w") as f:
            f.write(text)
        return path

    def link_flags(self):
        """The options of the last build, it writes them next to its firmware.elf."""
        with open(f"{self.args.build_dir}/firmware.elf.flags") as f:
            flags = f.read().split("\n")
        drop = ("-T", "-Map", "-Xlinker", "-Wl,-Map")
        flags = [f for f in flags if f and not f.startswith(drop)]
        return [*flags, f"-T{self.linker_script()}"]

    def compare_names(self, elf):
        """Nothing may be in the image that is not in the usual firmware."""
        text = subprocess.run(
            ["arm-none-eabi-nm", elf], check=True, capture_output=True, text=True
        ).stdout
        # Of the last build that was linked, its firmware.elf may be from machine/ by now
        with open(f"{self.args.build_dir}/firmware.elf.names") as f:
            usual = set(f.read().split("\n"))
        extra = {line.split()[-1] for line in text.splitlines()} - usual
        extra = {n for n in extra if not re.match(r"shared\d_\d+$|folded_|__\w+__$", n)}
        if extra:
            raise ValueError(f"not in the usual firmware: {sorted(extra)[:20]}")

    @staticmethod
    def linked_functions(elf):
        text = subprocess.run(
            ["arm-none-eabi-nm", "-S", elf], check=True, capture_output=True, text=True
        ).stdout
        for line in text.splitlines():
            words = line.split()
            if len(words) > 2 and words[-2] in "tTwW":
                # No size: a function that was only a jump, it is now the same as its target
                size = int(words[1], 16) if len(words) == 4 else 0
                yield words[-1], int(words[0], 16), size

    def assemble(self, item):
        number, (path, text) = item
        output = f"{self.temp}/{number}.o"
        result = subprocess.run(
            ["arm-none-eabi-as", *ARCH, "-o", output, "-"],
            input=text,
            capture_output=True,
            text=True,
        )
        if result.returncode:
            raise RuntimeError(f"{path}: {result.stderr[:2000]}")
        return path, output

    def make(self):
        with TemporaryDirectory() as self.temp, ThreadPoolExecutor(8) as pool:
            objects = self.linked_objects()
            texts = {}
            for path, entry in objects:
                if entry and self.from_asm(entry):
                    source = asm_path(entry["file"])
                    with open(source) as f:
                        texts[source] = self.without_unused(f.read(), path)
            self.logger.info(f"{len(objects)} parts, {len(texts)} of them assembly")
            for path, entry in objects:
                if not entry and not path.endswith("_assets_icons.o"):
                    self.logger.warning(f"source not known: {path}")
            self.shrink(texts, pool)
            before = dict(texts)
            others = self.shrink_data(texts, objects)
            changed = [f for f in texts if texts[f] != before[f]]
            if self.line_sizes:
                self.line_sizes.update(self.all_sizes(changed, texts, pool))
            elf = f"{self.temp}/firmware.elf"
            before, unused = dict(texts), set()
            while True:
                self.place(texts, pool, unused)
                made = dict(pool.map(self.assemble, enumerate(texts.items())))
                files = [
                    made.get(asm_path(entry["file"]) if entry else None)
                    or others.get(path, path)
                    for path, entry in objects
                ]
                command = [LINKER, *self.link_flags(), *files, "-o", elf]
                subprocess.run(command, check=True)
                symbols = list(self.linked_functions(elf))
                more = self.placer.not_linked(symbols) if self.placer else set()
                if not more:
                    break
                self.logger.info(f"{len(more)} functions are not used, places again")
                unused |= more
                texts.update(before)
            self.compare_names(elf)
            if self.placer:
                self.placer.check(symbols)
            if self.api:
                self.api.fill(elf)
            flash = f"{self.temp}/firmware.bin"
            subprocess.run(
                ["arm-none-eabi-objcopy", "-O", "binary", "-S", elf, flash], check=True
            )
            with open(elf, "rb") as e, open(flash, "rb") as b:
                image = Image.from_elf(e.read(), b.read())
            self.logger.info(f"{len(image.data)} bytes")
            if self.args.output:
                os.makedirs(self.args.output, exist_ok=True)
                with open(f"{self.args.output}/firmware.elf", "wb") as f:
                    f.write(image.to_elf())
                with open(f"{self.args.output}/firmware.bin", "wb") as f:
                    f.write(image.data)
                return 0
            inputs = {t for t in TOOLS if os.path.exists(t)} | set(texts)
            for path, entry in objects:
                if entry and asm_path(entry["file"]) not in texts:
                    inputs |= self.dependencies(entry)
                elif not entry:
                    inputs.add("build/icons/assets_icons.c")
            inputs = {i for i in inputs if not i.startswith("../") and i[0] != "/"}
            inputs = {i for i in inputs if not i.endswith(VERSION_HEADER)}
        image.write()
        write_inputs(inputs)
        return 0

    def from_asm(self, entry):
        """Apps are compiled differently in a build with other apps."""
        other = self.args.other_apps and entry["file"].startswith(APP_SET_DEPENDENT)
        return not other and os.path.exists(asm_path(entry["file"]))

    def check(self):
        changed = changed_inputs()
        for path in changed:
            self.logger.error(f"changed after {MACHINE_ROOT}/ was made: {path}")
        return 1 if changed else 0


if __name__ == "__main__":
    Main()()
