"""Puts functions next to the ones they jump to.

`b.w other` at the end of a function takes 4 bytes. It takes none when `other` comes right behind it, and
2 bytes (`b.n`) when it is less than 2 KB away. Only whole functions move: each of them has its own
section, and the linker script gets the order.
"""

import re
from collections import defaultdict

SECTION_RE = re.compile(r'^\t\.section\t\.text\.([\w.$]+),"ax",%progbits$')
JUMP_RE = re.compile(r"^\tb(?:\.w)?\t([A-Za-z_][\w.$]*)$")
ALIGN_RE = re.compile(r"^\t\.(?:p2)?align[\t ]+(\d+)")
QUIET_RE = re.compile(r"^\s*(@.*)?$|^\t\.(size|cfi_\w+|fnend|cantunwind)\b")
REACH = 1900  # of a short jump, with some room for padding


class Part:
    """A section with one function."""

    def __init__(self, file, name, start, end):
        self.file, self.name = file, name
        self.start, self.end = start, end  # lines
        self.align = 2
        self.size = 0
        self.jumps = []  # (line, target part, its name in this file)
        self.last = None  # target of a jump that is the last instruction
        self.only_jump = False  # There is nothing in front of this jump
        self.section = None
        self.pad = False

    def __repr__(self):
        return self.name


class Placer:
    """`texts`: file -> assembly. `sizes`: file -> bytes of each line.

    `sections(files)` assembles files and gives (name, bytes, alignment) of all their sections.
    """

    def __init__(self, texts, sizes, sections, keep, unused=()):
        self.texts, self.sizes, self.sections = texts, sizes, sections
        self.keep = keep  # sections that have their place already
        self.unused = unused  # (file, name) of functions that the linker leaves out
        self.lines = {f: t.split("\n") for f, t in texts.items()}
        self.parts = {}
        self.read()

    def read(self):
        exported, aliases = {}, {}
        self.weak = set()
        for file, lines in self.lines.items():
            start = name = None
            count = 0
            for n, line in enumerate(lines):
                if line.startswith("\t.weak\t"):
                    self.weak.add(line.split("\t")[2])
                elif m := re.match(r"^\t\.(?:thumb_)?set\t([\w.$]+), ([\w.$]+)$", line):
                    aliases[file, m[1]] = m[2]
                elif line.startswith("\t.global\t"):
                    exported[line.split("\t")[2]] = file
                if re.match(r"^\t\.(section|text|data|bss)\b", line):
                    if start is not None and count == 1:
                        self.add(file, name, start, n)
                    m = SECTION_RE.match(line)
                    start, count = (n if m else None), 0
                    name = m and m[1]
                elif start is not None and re.match(
                    r"^\t\.type\t\S+, ?%function", line
                ):
                    count += 1 if line.split("\t")[2].split(",")[0] == name else 9
            if start is not None and count == 1:
                self.add(file, name, start, len(lines))
        sizes = self.sizes

        def find(file, name):
            for _ in range(5):
                if (file, name) not in self.parts and (file, name) not in aliases:
                    file = exported.get(name)
                if (file, name) in aliases:
                    name = aliases[file, name]
                    continue
                break
            return self.parts.get((file, name))

        for p in self.parts.values():
            lines = self.lines[p.file]
            # The first line has the filler of what was in front of it, if that had an odd size
            for n in range(p.start + 1, p.end):
                p.size += sizes[p.file].get(n, 0)
                if m := ALIGN_RE.match(lines[n]):
                    p.align = max(p.align, 1 << int(m[1]))
                elif m := JUMP_RE.match(lines[n]):
                    if sizes[p.file].get(n) == 4 and m[1] not in self.weak:
                        target = find(p.file, m[1])
                        if target and target is not p:
                            p.jumps.append((n, target, m[1]))
            if p.jumps:
                n = p.jumps[-1][0]
                if all(QUIET_RE.match(x) for x in lines[n + 1 : p.end]):
                    p.last = p.jumps[-1][1]
                    before = range(p.start + 1, n)
                    p.only_jump = not any(sizes[p.file].get(k) for k in before)

    def add(self, file, name, start, end):
        text = "\n".join(self.lines[file][start:end])
        # Constants without a place of their own come behind the last line, so the size is not known
        loose = re.search(r", ?=", text) and "\t.ltorg" not in text
        left_out = name in self.keep or (file, name) in self.unused
        if not left_out and f"\n{name}:" in text and not loose:
            self.parts[file, name] = Part(file, name, start, end)

    # Finding places

    def run(self):
        parts = sorted(self.parts.values(), key=lambda p: (p.file, p.name))
        group = {p: [p] for p in parts}  # part -> all parts of its group, in order

        def join(first, second):
            both = group[first] + group[second]
            for p in both:
                group[p] = both

        def offset(p):
            return sum(x.size for x in group[p][: group[p].index(p)])

        # The last jump disappears
        before = defaultdict(list)
        for p in parts:
            # A function that is only a jump would get the address of the other one, and code may
            # compare addresses. Nothing takes the address of shared code
            alone = p.only_jump and not re.match(r"shared\d_\d+$", p.name)
            # The assembler fills up a section to its alignment, that is not code to run into
            if p.last and p.last.align <= 4 and p.align == 2 and not alone:
                before[p.last].append(p)
        falls = {}
        for target in sorted(before, key=lambda p: (-len(before[p]), p.file, p.name)):
            for p in sorted(before[target], key=lambda p: (p.size, p.file, p.name)):
                if (
                    group[p] is not group[target]
                    and group[p][-1] is p
                    and group[target][0] is target
                ):
                    join(p, target)
                    falls[p] = target
                    break
        # Short jumps
        users = defaultdict(list)
        for p in parts:
            for n, target, name in p.jumps:
                if falls.get(p) is not target or n != p.jumps[-1][0]:
                    users[target].append((p, n, name))
        short = []
        for target in sorted(users, key=lambda t: (len(users[t]), t.file, t.name)):
            for p, n, name in sorted(
                users[target],
                key=lambda u: (len(group[u[0]]), u[0].size, u[0].file, u[0].name, u[1]),
            ):
                if group[p] is not group[target]:
                    a, b = group[p], group[target]
                    in_front = sum(x.size for x in a) - offset(p) + offset(target)
                    behind = (
                        sum(x.size for x in b) - offset(target) + offset(p) + p.size
                    )
                    if min(in_front, behind) > REACH:
                        continue
                    join(p, target) if in_front <= behind else join(target, p)
                elif abs(offset(p) - offset(target)) + p.size > REACH:
                    continue
                short.append((p, n, name))
        self.falls, self.short = falls, short
        seen, groups = set(), []
        for p in parts:
            if id(group[p]) not in seen:
                seen.add(id(group[p]))
                groups.append(group[p])
        return self.write([g for g in groups if len(g) > 1])

    # Writing

    def write(self, groups):
        order = [p for g in groups for p in g]
        for i, p in enumerate(order):
            p.section = f".text.placed_{i}"
            self.lines[p.file][p.start] = f'\t.section\t{p.section},"ax",%progbits'
        for p, n, name in self.short:
            self.lines[p.file][n] = f"\tb.n\t{name}"
        for p in self.falls:
            # The linker has to know that the next function is used
            n, _, name = p.jumps[-1]
            self.lines[p.file][n] = f"\t.reloc\t0, R_ARM_NONE, {name}"
        self.update()
        by_section = {p.section: p for p in order}
        for name, size, align in self.sections(sorted({p.file for p in order})):
            if p := by_section.get(name):
                p.size, p.align = size, max(align, 2)
        # Now all sizes are known. Groups follow each other so that nothing has to be filled up
        left = defaultdict(list)
        for g in reversed(groups):
            left[self.fits(g, 0), self.fits(g, 2)].append(g)
        at, placed = 0, []
        while any(left.values()):
            best = min(
                (k for k in left if left[k]),
                key=lambda k: (k[at % 4 // 2], -k[1 - at % 4 // 2]),
            )
            g = left[best].pop()
            for i, p in enumerate(g):
                gap = -at % p.align
                if gap and i and self.falls.get(g[i - 1]) is p:
                    g[i - 1].pad = True  # A nop fills it
                p.at = at + gap
                at = p.at + p.size
            placed += g
        for p in placed:
            if p.pad:
                n = p.jumps[-1][0]
                self.lines[p.file][n] += "\n\tnop"
        self.update()
        self.placed = placed
        self.order = [p.section for p in placed]
        return len(self.falls), len(self.short)

    def fits(self, g, at):
        """Bytes that are lost when a group starts here."""
        lost = 0
        for p in g:
            gap = -at % p.align
            lost += gap
            at += gap + p.size
        return lost

    def update(self):
        for file, lines in self.lines.items():
            self.texts[file] = "\n".join(lines)

    def not_linked(self, symbols):
        """Functions with a place that are not in the firmware. The ones behind them are then somewhere else."""
        names = {name for name, _, _ in symbols}
        return {(p.file, p.name) for p in self.placed if p.name not in names}

    def check(self, symbols):
        """`symbols`: (name, address, size) of the linked functions. Is every function where it has to be?"""
        ends = defaultdict(set)
        starts = defaultdict(set)
        for name, address, size in symbols:
            ends[name].add((address & ~1) + size)
            starts[name].add(address & ~1)
        wrong = [
            f"{target.name} is not right behind {p.name}"
            for p, target in self.falls.items()
            if not ends[p.name] & starts[target.name]
        ]
        if wrong:
            raise ValueError(f"{len(wrong)} functions: {'; '.join(wrong[:5])}")
