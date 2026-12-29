"""The main firmware as machine code: machine/firmware.bin and the list of what is where in it."""

import hashlib
import os
import re
import struct
from dataclasses import dataclass, field

MACHINE_ROOT = "machine"
IMAGE_FILE = f"{MACHINE_ROOT}/firmware.bin"
SYMBOLS_FILE = f"{MACHINE_ROOT}/firmware.sym"
INPUTS_FILE = f"{MACHINE_ROOT}/inputs.sha256"
FLASH_BASE = 0x08000000

# Texts that are different in every build: symbol in lib/toolbox/version.c -> name in version.inc.h
VERSION_TEXTS = {
    "version_text_git_hash": "GIT_COMMIT",
    "version_text_git_branch": "GIT_BRANCH",
    "version_text_build_date": "BUILD_DATE",
    "version_text_version": "VERSION",
    "version_text_firmware_origin": "FIRMWARE_ORIGIN",
    "version_text_git_origin": "GIT_ORIGIN",
}
VERSION_STRUCT = "version"
VERSION_DIRTY_OFFSET = 21

SHT_PROGBITS, SHT_SYMTAB, SHT_STRTAB, SHT_NOBITS = 1, 2, 3, 8


@dataclass
class Section:
    name: str
    address: int
    size: int
    flags: int
    type: int
    offset: int = -1  # in firmware.bin, -1: not in flash


@dataclass
class Symbol:
    name: str
    address: int
    size: int
    info: int  # binding and type as in ELF
    section: str  # "*": absolute


@dataclass
class Image:
    data: bytearray
    sections: list[Section] = field(default_factory=list)
    symbols: list[Symbol] = field(default_factory=list)

    @classmethod
    def from_elf(cls, elf: bytes, flash: bytes) -> "Image":
        header = struct.unpack_from("<IIIIIHHHHHH", elf, 20)
        table, count, names = header[3], header[9], header[10]
        raw = [struct.unpack_from("<10I", elf, table + 40 * i) for i in range(count)]

        def text(section, offset):
            start = raw[section][4] + offset
            return elf[start : elf.index(b"\0", start)].decode()

        segments = [
            struct.unpack_from("<8I", elf, header[2] + 32 * i) for i in range(header[7])
        ]
        image = cls(bytearray(flash))
        by_index = {}
        for i, s in enumerate(raw):
            if not s[2] & 2:  # SHF_ALLOC
                continue
            section = Section(text(names, s[0]), s[3], s[5], s[2], s[1])
            by_index[i] = section.name
            if s[1] != SHT_NOBITS and s[5]:
                for kind, offset, _, load, size, *_ in segments:
                    if kind == 1 and offset <= s[4] < offset + size:
                        section.offset = load + s[4] - offset - FLASH_BASE
                if elf[s[4] : s[4] + s[5]] != flash[section.offset :][: s[5]]:
                    raise ValueError(f"{section.name} is not in the image")
            image.sections.append(section)
        for i, s in enumerate(raw):
            if s[1] != SHT_SYMTAB:
                continue
            for k in range(1, s[5] // 16):
                name, value, size, info, _, index = struct.unpack_from(
                    "<IIIBBH", elf, s[4] + 16 * k
                )
                if info & 15 in (3, 4) or index not in by_index and index != 0xFFF1:
                    continue
                name = text(s[6], name)
                # $t and $d say where code and data begin, debuggers need them
                if name:
                    image.symbols.append(
                        Symbol(name, value, size, info, by_index.get(index, "*"))
                    )
        image.symbols.sort(key=lambda s: (s.address, s.name, s.info, s.size, s.section))
        return image

    def to_elf(self) -> bytes:
        """An ELF file without debug information, for flashing and debugging tools."""
        names = bytearray(b"\0")
        texts = bytearray(b"\0")

        def add(table, name):
            table += name.encode() + b"\0"
            return len(table) - len(name.encode()) - 1

        loaded = [s for s in self.sections if s.offset >= 0]
        head = 52 + 32 * len(loaded)
        # Same distance in the file as in flash, so one copy of the image is enough
        start = -(-head // 16) * 16
        section_table = [struct.pack("<10I", *[0] * 10)]
        for s in self.sections:
            section_table.append(
                struct.pack(
                    "<10I",
                    add(names, s.name),
                    s.type,
                    s.flags,
                    s.address,
                    start + max(s.offset, 0),
                    s.size,
                    0,
                    0,
                    4,
                    0,
                )
            )
        index = {s.name: i + 1 for i, s in enumerate(self.sections)}
        ordered = sorted(self.symbols, key=lambda s: s.info >> 4 != 0)
        entries = bytearray(16)
        for s in ordered:
            entries += struct.pack(
                "<IIIBBH",
                add(texts, s.name),
                s.address,
                s.size,
                s.info,
                0,
                index.get(s.section, 0xFFF1),
            )
        body = bytearray(self.data)
        body += bytes(-len(body) % 4)
        symbols_at = start + len(body)
        body += entries
        texts_at = start + len(body)
        body += texts
        first_global = 1 + sum(s.info >> 4 == 0 for s in ordered)
        n = len(section_table)
        section_table.append(
            struct.pack(
                "<10I",
                add(names, ".symtab"),
                SHT_SYMTAB,
                0,
                0,
                symbols_at,
                len(entries),
                n + 1,
                first_global,
                4,
                16,
            )
        )
        section_table.append(
            struct.pack(
                "<10I",
                add(names, ".strtab"),
                SHT_STRTAB,
                0,
                0,
                texts_at,
                len(texts),
                0,
                0,
                1,
                0,
            )
        )
        name_offset = add(names, ".shstrtab")
        names_at = start + len(body)
        section_table.append(
            struct.pack(
                "<10I",
                name_offset,
                SHT_STRTAB,
                0,
                0,
                names_at,
                len(names),
                0,
                0,
                1,
                0,
            )
        )
        body += names
        body += bytes(-len(body) % 4)
        entry = next(s.address for s in self.symbols if s.name == "Reset_Handler")
        out = bytearray(
            b"\x7fELF\1\1\1"
            + bytes(9)
            + struct.pack(
                "<HHIIIIIHHHHHH",
                2,
                40,
                1,
                entry,
                52,
                start + len(body),
                0x05000400,
                52,
                32,
                len(loaded),
                40,
                len(section_table),
                len(section_table) - 1,
            )
        )
        for s in loaded:
            out += struct.pack(
                "<8I",
                1,
                start + s.offset,
                s.address,
                FLASH_BASE + s.offset,
                s.size,
                s.size,
                7,
                4,
            )
        out += bytes(start - len(out))
        return bytes(out + body + b"".join(section_table))

    def find(self, name: str) -> Symbol:
        found = [s for s in self.symbols if s.name == name and s.info & 15 == 1]
        if len(found) != 1:
            raise ValueError(f"{len(found)} variables are called {name}")
        return found[0]

    def offset(self, symbol: Symbol) -> int:
        """Where the (start) value of a variable is in the image."""
        section = next(s for s in self.sections if s.name == symbol.section)
        return section.offset + symbol.address - section.address

    def set_version(self, header: str) -> None:
        """Puts in the version of this build, `header` is the text of version.inc.h."""
        info = dict(re.findall(r'^#define (\w+) "?(.*?)"?$', header, re.M))
        for name, key in VERSION_TEXTS.items():
            symbol = self.find(name)
            value = info[key].encode()
            if len(value) >= symbol.size:
                raise ValueError(
                    f"{key} is too long for the firmware ({symbol.size - 1} bytes): {info[key]}"
                )
            at = self.offset(symbol)
            self.data[at : at + symbol.size] = value.ljust(symbol.size, b"\0")
        at = self.offset(self.find(VERSION_STRUCT)) + VERSION_DIRTY_OFFSET
        self.data[at] = int(info["BUILD_DIRTY"])

    # Files

    def write(self, root: str = ".") -> None:
        os.makedirs(os.path.join(root, MACHINE_ROOT), exist_ok=True)
        with open(os.path.join(root, IMAGE_FILE), "wb") as f:
            f.write(self.data)
        with open(os.path.join(root, SYMBOLS_FILE), "w", newline="\n") as f:
            for s in self.sections:
                f.write(
                    f"section {s.name} {s.address:08x} {s.size:x} {s.flags:x} {s.type} {s.offset}\n"
                )
            for s in self.symbols:
                f.write(f"{s.address:08x} {s.size:x} {s.info:x} {s.section} {s.name}\n")

    @classmethod
    def read(cls, root: str = ".") -> "Image":
        with open(os.path.join(root, IMAGE_FILE), "rb") as f:
            image = cls(bytearray(f.read()))
        with open(os.path.join(root, SYMBOLS_FILE)) as f:
            for line in f:
                part = line.split()
                if part[0] == "section":
                    image.sections.append(
                        Section(
                            part[1],
                            int(part[2], 16),
                            int(part[3], 16),
                            int(part[4], 16),
                            int(part[5]),
                            int(part[6]),
                        )
                    )
                else:
                    image.symbols.append(
                        Symbol(
                            part[4],
                            int(part[0], 16),
                            int(part[1], 16),
                            int(part[2], 16),
                            part[3],
                        )
                    )
        return image


def content_hash(path: str) -> str:
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def write_inputs(paths) -> None:
    with open(INPUTS_FILE, "w", newline="\n") as f:
        for path in sorted(paths):
            f.write(f"{content_hash(path)}  {path}\n")


def read_inputs(root: str = ".") -> list[tuple[str, str]]:
    with open(os.path.join(root, INPUTS_FILE)) as f:
        return [tuple(reversed(line.rstrip("\n").split("  ", 1))) for line in f]


def changed_inputs(root: str = ".") -> list[str]:
    """Everything that changed after the machine code was made from it."""
    return [
        path
        for path, digest in read_inputs(root)
        if not os.path.exists(os.path.join(root, path))
        or content_hash(os.path.join(root, path)) != digest
    ]
