#!/usr/bin/env python3
"""Generate and check the assembly sources of the main firmware (see asm/ReadMe.md)."""

import glob
import json
import os
import re
import shlex
import subprocess
from concurrent.futures import ThreadPoolExecutor

from flipper.app import App
from fbt.asm_fold import Folder
from fbt.asm_logs import mark_formats
from fbt.asm_sources import (
    APP_SET_DEPENDENT,
    ASM_ROOT,
    HAND_ROOT,
    asm_path,
    changed_inputs,
    write_inputs,
)

GENERATED_DATA = ("version.inc.h", "firmware_api_table.h")
# Font bitmaps without any code, 36 MB as assembly
DATA_ONLY = ("lib/u8g2/u8g2_fonts.c",)
BUILD_SETTINGS = ("site_scons/cc.scons", "site_scons/firmwareopts.scons")

OBJECT_RE = re.compile(r"^ \S+\s+0x[0-9a-f]+\s+0x([0-9a-f]+) (\S+)$", re.M)
FUNCTION_RE = re.compile(
    r"^\t\.section\t\.text\.(?P<section>\S+?),[^\n]*\n"
    r"(?:(?!^\t\.section|^\t\.size).*\n)*?"
    r"^(?P<name>[A-Za-z_][\w.$]*):\n"
    r"(?:(?!^\t\.section\t\.text).*\n)*?"
    r"^\t\.size\t(?P=name), \.-(?P=name)\n",
    re.M,
)


def splice(text, name, body):
    """Replace one compiled function with its hand-written version."""
    for m in FUNCTION_RE.finditer(text):
        if m["name"] == name:
            return text[: m.start()] + body.rstrip("\n") + "\n" + text[m.end() :]
    raise ValueError(f"function {name} not found in compiler output")


class Main(App):
    def init(self):
        self.subparsers = self.parser.add_subparsers(help="sub-command help")
        gen = self.subparsers.add_parser("generate", help="Write asm/ from C sources")
        gen.add_argument("--build-dir", default="build/f7-firmware-C")
        gen.add_argument(
            "--meta-dir", help="Saved firmware.elf.map and compile_commands.json"
        )
        gen.add_argument(
            "--no-hand",
            action="store_true",
            help="Leave out asm/hand/",
        )
        gen.add_argument(
            "--no-fold",
            action="store_true",
            help="Keep functions that have the same code as another one",
        )
        gen.set_defaults(func=self.generate)
        check = self.subparsers.add_parser("check", help="Find outdated asm files")
        check.set_defaults(func=self.check)

    def linked_objects(self, meta_dir):
        """Objects that put at least one byte into firmware.elf."""
        with open(f"{meta_dir}/firmware.elf.map") as f:
            text = f.read()
        text = text[text.index("Linker script and memory map") :]
        plain, members = set(), set()
        for size, name in OBJECT_RE.findall(text):
            if not int(size, 16):
                continue
            if m := re.search(r"/lib(\w+)\.a\((.+)\)$", name):
                members.add((m[1], m[2]))
            else:
                plain.add(os.path.relpath(name))
        return plain, members

    def select(self, build_dir, meta_dir):
        with open(f"{meta_dir}/compile_commands.json") as f:
            db = json.load(f)
        plain, members = self.linked_objects(meta_dir)
        names = {name for _, name in members}
        chosen = {}
        for entry in db:
            out, src = entry["output"], entry["file"]
            if "/.extapps/" in out or src.startswith(("build/", "asm/", *DATA_ONLY)):
                continue
            if out not in plain and os.path.basename(out) not in names:
                continue
            if not out.startswith(f"{build_dir}/"):
                continue
            if src in chosen and chosen[src]["output"] != out:
                raise ValueError(f"{src} is compiled twice for the firmware")
            chosen[src] = entry
        return chosen

    def dependencies(self, cmd):
        """Every file this source is compiled from, without toolchain headers."""
        deps = subprocess.run(
            [*cmd, "-MM"], check=True, capture_output=True, text=True
        ).stdout
        deps = deps.split(":", 1)[1].replace("\\\n", " ").split()
        return {os.path.relpath(d) for d in deps}

    @staticmethod
    def fold_group(path):
        """Files that are always used together: apps link some libraries on their own."""
        src = path.removeprefix(f"{ASM_ROOT}/")
        if src.startswith(APP_SET_DEPENDENT):
            return "apps"
        return "/".join(src.split("/")[:2])

    def compile_one(self, item):
        src, entry = item
        args = shlex.split(entry["command"])
        out = args.index("-o")
        del args[out : out + 2]
        args = [a for a in args if a not in ("-c", "-g") and not a.startswith("-Wa,")]
        deps = self.dependencies(args)
        # Version info and tables that are made during the build have to stay C
        if any(d.endswith(GENERATED_DATA) for d in deps):
            return src, None, set()
        hand_dir = f"{HAND_ROOT}/{src}"
        hand = []
        if os.path.isdir(hand_dir) and not self.args.no_hand:
            hand = sorted(os.listdir(hand_dir))
        flags = ["-S", "-g0", "-o", "-"]
        if not self.args.no_hand:
            flags.append("-DFURI_LOG_MARK_FORMATS")
        if hand:
            # Callers in the same file may otherwise rely on registers that the
            # compiled version of a function happens to leave alone.
            flags.insert(0, "-fno-ipa-ra")
        text = subprocess.run(
            [*args, *flags], check=True, capture_output=True, text=True
        ).stdout
        text = re.sub(r"^@ \d+ .*\n|^\t\.ident\t.*\n", "", text, flags=re.M)
        text = mark_formats(text)
        for name in hand:
            with open(f"{hand_dir}/{name}") as f:
                text = splice(text, name.removesuffix(".s"), f.read())
        text = (
            f"@ Main firmware build of {src}\n"
            f"@ hand-written: {' '.join(h.removesuffix('.s') for h in hand) or '-'}\n"
            f"@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.\n"
            + text
        )
        deps.update(f"{hand_dir}/{name}" for name in hand)
        return src, text, {d for d in deps if not d.startswith(("build/", "../", "/"))}

    def generate(self):
        chosen = self.select(
            self.args.build_dir, self.args.meta_dir or self.args.build_dir
        )
        with ThreadPoolExecutor(os.cpu_count()) as pool:
            results = list(pool.map(self.compile_one, chosen.items()))
        kept = sorted(src for src, text, _ in results if text is None)
        texts = {asm_path(src): text for src, text, _ in results if text is not None}
        if not self.args.no_fold:
            count = Folder(texts, FUNCTION_RE, self.fold_group).fold()
            self.logger.info(f"{count} functions use the code of another one")
        # A file left over from a source that is no longer in the firmware would still be used
        for old in glob.glob(f"{ASM_ROOT}/**/*.s", recursive=True):
            if old not in texts and not old.startswith(f"{HAND_ROOT}/"):
                os.remove(old)
        for dst, text in texts.items():
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            with open(dst, "w") as f:
                f.write(text)
        self.logger.info(f"{len(texts)} files written to {ASM_ROOT}/")
        for src in kept:
            self.logger.info(f"stays C (uses generated data): {src}")
        inputs = set(BUILD_SETTINGS).union(*(deps for _, _, deps in results))
        inputs.add("scripts/fbt/asm_logs.py")
        inputs.update(glob.glob("assets/protobuf/*.proto"))
        if "applications/main/acres_guardian/ag_lang.c" in chosen:
            # The generated ag_text.h lives under build/, so track its sources.
            for pattern in ("pack.py", "translations.json", "help_*.txt"):
                inputs.update(
                    glob.glob(f"applications/main/acres_guardian/text/{pattern}")
                )
        write_inputs(inputs)
        return 0

    def check(self):
        changed = changed_inputs()
        for path in changed:
            self.logger.error(f"changed after {ASM_ROOT}/ was made: {path}")
        return 1 if changed else 0


if __name__ == "__main__":
    Main()()
