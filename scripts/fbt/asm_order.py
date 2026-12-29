"""Makes code that does the same also look the same, so that more of it can be stored once.

Neither of the two steps adds, removes or changes the size of an instruction:

- rename:  a function may use r4 to r7 in any order, as long as it saves and restores all that it uses
- reorder: instructions between two labels, branches or calls that do not depend on each other
           can have any order. What often comes before the same call goes right before it.
"""

import re
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import permutations

from .asm_outline import Item, strip

ALIASES = {"sb": 9, "sl": 10, "fp": 11, "ip": 12, "sp": 13, "lr": 14, "pc": 15}
REGISTER_RE = re.compile(r"(?<![\w.$])(?:r(\d+)|(sb|sl|fp|ip|sp|lr|pc))(?![\w.$])")
SP, LR, PC, FLAGS = 13, 14, 15, 16
ONE_SOURCE = set("mov mvn movw uxtb uxth sxtb sxth clz rev rev16 rbit neg".split())
# <operation> target, sources
SIMPLE = ONE_SOURCE | set(
    "add sub rsb and orr eor bic orn lsl lsr asr mul sdiv udiv ubfx sbfx mla mls".split()
)
LOADS = set("ldr ldrb ldrh ldrsb ldrsh".split())
STORES = set("str strb strh".split())
SAVED = (4, 5, 6, 7)
SWEEPS = 3
LONG = 24  # Pairs of instructions are not counted in longer stretches


def registers(text):
    return {int(m[1]) if m[1] else ALIASES[m[2]] for m in REGISTER_RE.finditer(text)}


@lru_cache(None)
def effects(text):
    """(registers read, registers written, uses memory), None if the instruction has to stay."""
    head, _, rest = text.partition(" ")
    head = re.sub(r"\.[nw]$", "", head)
    ops = [x.strip() for x in rest.split(",")]
    if head in ("cmp", "cmn", "tst", "teq"):
        return registers(rest), {FLAGS}, False
    if "rrx" in rest or not ops[0]:
        return None
    flags = head[-1] == "s" and head[:-1] in SIMPLE
    if flags or head in SIMPLE:
        read, written = registers(",".join(ops[1:])), registers(ops[0])
        if len(ops) == 2 and head.removesuffix("s" if flags else "") not in ONE_SOURCE:
            read |= written
        if PC in read | written or len(written) != 1:
            return None
        return read, written | ({FLAGS} if flags else set()), False
    count = 2 if head in ("ldrd", "strd") else 1
    if head not in LOADS | STORES and count == 1:
        return None
    values = registers(",".join(ops[:count]))
    place = ",".join(ops[count:])
    if len(values) != count or PC in values | registers(place):
        return None
    if re.match(r"^(\.L\w+(\+\d+)?|=.*)$", place):
        return set(), values, False  # A constant, not memory that can change
    m = re.match(r"^\[(\w+)[^\]]*\](!|,.*)?$", place)
    if not m:
        return None
    base = registers(m[1]) if m[2] else set()
    if head.startswith("ld"):
        return registers(place), values | base, True
    return registers(place) | values, base, True


def name_pairs(text):
    """The compiler leaves out the second register of a pair, it is always the next one."""

    def both(m):
        first = next(iter(registers(m[2])))
        names = {v: k for k, v in ALIASES.items() if k != "sb"}
        return f"{m[1]}{m[2]}, {names.get(first + 1, f'r{first + 1}')}, ["

    return re.sub(r"^(\t(?:ldrd|strd)\w*\t)(\w+), \[", both, text, flags=re.M)


# Order


@lru_cache(None)
def is_unmovable(text):
    return effects(text) is None


def stays(item):
    return (
        not isinstance(item, Item)
        or item.key is None
        or item.kind != "plain"
        or len(item.text) > 1
        or is_unmovable(item.text[0])
    )


def flags_used_after(items, i):
    """Can what comes behind this end of a stretch depend on the flags?"""
    x = items[i] if i < len(items) else None
    if not isinstance(x, Item) or x.kind not in ("thunk", "tail"):
        return True
    if re.search(r"\bshared\d*_\d+$", x.text[-1]):
        return True
    if x.kind == "tail":
        return False
    # A function does not keep flags. The compiler knows when a certain one does: look what follows
    for y in items[i + 1 :]:
        if not isinstance(y, Item) or len(y.text) > 1:
            return True
        if y.kind in ("thunk", "tail"):
            return False
        e = effects(y.text[0])
        if e is None:
            return not re.match(r"^(cbn?z|push|pop|ldm|stm|bl) ", y.text[0])
        if FLAGS in e[1]:
            return False
    return True


def depends(first, second, flags):
    """Has `second` to stay behind `first`? `flags`: one of them makes flags that are used."""
    read1, written1, memory1 = first
    read2, written2, memory2 = second
    shared = (written1 & (read2 | written2) | read1 & written2) - {FLAGS}
    if shared or (memory1 and memory2):
        return True
    # An interrupt may write below the stack pointer at any time
    if (memory1 and SP in written2) or (memory2 and SP in written1):
        return True
    if FLAGS in written1:
        return FLAGS in read2 or (FLAGS in written2 and flags)
    return FLAGS in read1 and FLAGS in written2


def reorder(functions):
    """Changes the order of `items` in the functions. Returns the stretches that changed."""
    often = Counter()
    stretches = []
    for f in functions:
        start = 0
        for i in range(len(f.items) + 1):
            if i < len(f.items) and not stays(f.items[i]):
                continue
            if i - start > 1:
                end = f.items[i] if i < len(f.items) else None
                key = end.key if isinstance(end, Item) else None
                stretches.append((f, start, i, key))
                for x in f.items[start:i]:
                    often[key, x.key] += 1
                    often[None, x.key] += 1
                    if i - start <= LONG:
                        for y in f.items[start:i]:
                            if x is not y:
                                often[key, x.key, y.key] += 1
            start = i + 1
    changed = 0
    for f, start, end, key in stretches:
        items = f.items[start:end]
        what = [effects(x.text[0]) for x in items]
        used = [False] * len(items)
        live = flags_used_after(f.items, end)
        for i in reversed(range(len(items))):
            if FLAGS in what[i][1]:
                used[i], live = live, False
            live |= FLAGS in what[i][0]
        behind = [
            {
                k
                for k in range(i + 1, len(items))
                if depends(what[i], what[k], used[i] or used[k])
            }
            for i in range(len(items))
        ]
        left = set(range(len(items)))
        order = []
        while left:
            last = items[order[-1]].key if order else None
            best = max(
                (i for i in left if not behind[i] & left),
                key=lambda i: (
                    often[key, items[i].key, last],
                    often[key, items[i].key],
                    often[None, items[i].key],
                    i,
                ),
            )
            order.append(best)
            left.remove(best)
        order.reverse()
        if order != sorted(order):
            changed += 1
            f.items[start:end] = [items[i] for i in order]
    return changed


# Names of registers


def renamable(lines):
    """Registers of r4 to r7 that this function saves, () if they can't be swapped."""
    saved = None
    used = set()
    for line in lines:
        text = strip(line)
        if not text or text[0] == "." or text.endswith(":"):
            continue
        if re.match(r"^(ldrd|strd)\w* \w+, \[", text):
            return ()  # Uses a register that is not named
        now = registers(text) & set(SAVED)
        if "{" in text:
            head = text.split(" ")[0]
            if not now:
                if re.search(r"r\d+-", text):
                    return ()
                continue
            if head not in ("push", "pop") or "-" in text:
                return ()
            if saved is None and head == "push" and not used:
                saved = now
            elif saved != now or head == "push":
                return ()
        else:
            used |= now
    if saved is None or not used <= saved or len(saved) < 2:
        return ()
    return tuple(sorted(saved))


def writes(item):
    """(registers read, registers surely written) by an instruction or an IT block"""
    if len(item.text) == 1:
        text = item.text[0]
        if e := effects(text):
            return e[0], e[1]
        m = re.match(r"^(?:vmov|ldrd|[su]mull|adr)\S* (\w+)(?:, (\w+))?, (.*)$", text)
        if m and "{" not in text:
            written = registers(m[1]) | registers(m[2] or "")
            return registers(m[3]), written
        return registers(text), set()
    read, written = set(), defaultdict(set)
    head, condition = item.text[0].lower().split(" ")
    for way, text in zip("t" + head[2:], item.text[1:]):
        operation, _, rest = text.partition(" ")
        plain = re.sub(
            r"(eq|ne|cs|hs|cc|lo|mi|pl|vs|vc|hi|ls|ge|lt|gt|le)$",
            "",
            re.sub(r"\.[nw]$", "", operation),
        )
        e = effects(f"{plain} {rest}")
        if e is None:
            read |= registers(text)
            continue
        read |= e[0] - written[way]
        written[way] |= e[1]
    return read, written["t"] & written["e"]


def always_set(items, saved):
    """Is every register written before it is read, whatever way the function takes?"""
    index = {x: i for i, x in enumerate(items) if isinstance(x, str)}
    start = next(
        i
        for i, x in enumerate(items)
        if isinstance(x, Item)
        and x.text[0].startswith("push")
        and registers(x.text[0]) & saved
    )
    state = {}
    work = [(start + 1, frozenset())]
    while work:
        i, known = work.pop()
        while i < len(items):
            if i in state:
                if state[i] <= known:
                    break
                known &= state[i]
            state[i] = known
            x = items[i]
            i += 1
            if x is None:
                break
            if isinstance(x, str):
                continue
            text = x.text[-1]
            if "{" in text and registers(text) & saved:
                if re.search(r"\bpc\b", text):
                    break
                continue  # Takes back the values of the caller, nothing but the end follows
            read, written = writes(x)
            if read & saved - known:
                return False
            known |= written & saved
            if re.match(r"^bl (abort|__furi_(crash|halt)_implementation)$", text):
                break
            if re.match(r"^(tb[bh]|ldr pc, \[r)", text):
                work += [(k, known) for k in index.values()]
                break
            if re.match(r"^(b|cb)", text) and (m := re.search(r"(\.L\w+)$", text)):
                if m[1] not in index:
                    return False
                work.append((index[m[1]], known))
            if (
                len(x.text) == 1
                and re.match(r"^(b(\.[nw])?|bx|pop .*pc\}|ldr pc,) ?", text)
                and not re.match(r"^bl", text)
            ):
                if re.match(r"^(b(\.[nw])?|bx) ", text) or "pc" in text:
                    break
    return True


@lru_cache(None)
def with_names(text, order):
    """`order`: the new numbers of r4 to r7"""
    if "{" in text:
        return text
    return re.sub(
        r"(?<![\w.$])r([4-7])(?![\w.$])", lambda m: f"r{order[int(m[1]) - 4]}", text
    )


def rename_text(text, names):
    return with_names(text, tuple(names.get(r, r) for r in SAVED))


def rename(functions, lines_of):
    """Finds the names with which most of the code is the same as somewhere else.

    Returns (function, {old: new}) for the functions that should change.
    """
    ids = {}
    versions = []  # per function: [(names, tokens)]
    for f in functions:
        saved = renamable(lines_of(f))
        if saved and not always_set(f.items, set(saved)):
            saved = ()
        choices = []
        for order in permutations(saved) if saved else [()]:
            names = dict(zip(saved, order))
            tokens = []
            new = tuple(names.get(r, r) for r in SAVED)
            for x in f.items:
                if not isinstance(x, Item) or x.key is None:
                    tokens.append(None)
                    continue
                key = x.key
                if saved:
                    key = (with_names(key[0], new), *key[1:])
                tokens.append((ids.setdefault(key, len(ids)), x.size))
            choices.append((names, tokens))
        versions.append(choices)

    def parts(tokens):
        """Hashes of all sequences of 2 to 5 instructions, with the bytes they stand for."""
        found = []
        for i in range(len(tokens)):
            key, size = (), 0
            for x in tokens[i : i + 5]:
                if x is None:
                    break
                key += (x[0],)
                size += x[1]
                if len(key) > 1 and size > 4:
                    found.append((key, size - 4))
        return found

    grams = [[parts(t) for _, t in choices] for choices in versions]
    count = Counter()
    now = [0] * len(functions)
    for g in grams:
        count.update({k for k, _ in g[0]})
    for _ in range(SWEEPS):
        moved = 0
        for n, g in enumerate(grams):
            if len(g) < 2:
                continue
            count.subtract({k for k, _ in g[now[n]]})
            scores = [
                sum(size * min(count[k], 3) for k, size in found if count[k] > 0)
                for found in g
            ]
            best = max(range(len(g)), key=lambda i: (scores[i], i == now[n], -i))
            moved += best != now[n]
            now[n] = best
            count.update({k for k, _ in g[best]})
        if not moved:
            break
    return [(f, versions[n][now[n]][0]) for n, f in enumerate(functions) if now[n]]


def normalise(outliner):
    """Changes the texts of an Outliner that has read them. The sizes of its lines move with them.

    Returns (renamed, reordered).
    """
    lines = outliner.lines
    functions = [f for f in outliner.functions if not f.hot]

    def lines_of(f):
        return lines[f.file][f.start : f.end]

    renamed = rename(functions, lines_of)
    for f, names in renamed:
        for n in range(f.start, f.end):
            line = lines[f.file][n]
            code, at, comment = line.partition("@")
            if not code.lstrip().startswith(".") and not code.rstrip().endswith(":"):
                lines[f.file][n] = rename_text(code, names) + at + comment
        for x in f.items:
            if isinstance(x, Item):
                x.text = [rename_text(t, names) for t in x.text]
                if x.key:
                    x.key = (rename_text(x.key[0], names), *x.key[1:])
    before = {id(f): list(f.items) for f in functions}
    reordered = reorder(functions)
    for f in functions:
        old = before[id(f)]
        if old == f.items:
            continue
        text, sizes = lines[f.file], outliner.sizes(f.file)
        moves = {}
        for x, y in zip(old, f.items):
            if x is not y:
                moves[x.lines[0]] = text[y.lines[0]], sizes[y.lines[0]]
        for n, (line, size) in moves.items():
            text[n], sizes[n] = line, size
    for file, text in lines.items():
        outliner.texts[file] = "\n".join(text)
    return len(renamed), reordered
