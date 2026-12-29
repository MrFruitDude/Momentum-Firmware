"""Stores instruction sequences that occur more than once in the firmware only once.

Works on the text of the assembly files. A sequence is moved to a function of its own in one of
three ways, none of them uses more stack or changes a register:

- tail:  it ends the function (`pop {.., pc}`, `bx lr`, `b other`), so a jump is enough
- thunk: it ends with a call, which becomes a jump. The called function returns to the caller
- plain: anything else, it returns with `bx lr`. Only where the caller has saved lr
"""

import heapq
import re
from collections import Counter, defaultdict
from functools import lru_cache

MAX_LENGTH = 40
# Bytes of a jump to another function, on average. asm_place.py makes most of them short
JUMP = 2
CRASH = "\tbl\t__furi_crash_implementation"
CRASH_CALL = CRASH.strip().replace("\t", " ")

LABEL_RE = re.compile(r"^\s*([A-Za-z_.$][\w.$]*):\s*$")
WORD_RE = re.compile(r"[A-Za-z_.$][\w.$]*")
POOL_REF_RE = re.compile(r"^ldr\s+(r\d+|ip|lr|sl|fp), (\.L\d+)(?:\+(\d+))?$")
# Lines that do not put anything into the code
SILENT_RE = re.compile(
    r"^\.(syntax|thumb|thumb_func|code|arm|cfi_\w+|loc|file|type|global|size|weak|hidden)\b"
)
REGISTERS = {
    *(f"r{i}" for i in range(16)),
    *(f"s{i}" for i in range(32)),
    *(f"d{i}" for i in range(16)),
    *"sp lr pc ip sl fp sb apsr fpscr ipsr primask lsl lsr asr ror rrx".split(),
}
# Has to stay where it is: position dependent, exclusive access, barriers, special registers
FIXED_RE = re.compile(
    r"^(adr|tb[bh]|ldrex|strex|clrex|cps|msr|mrs|dsb|dmb|isb|wf[ie]|sev|svc|bkpt|udf|nop|cbn?z)"
)
READ_ONLY_RE = re.compile(r"^mrs r\d+, ipsr$")
CONDITIONS = "eq|ne|cs|hs|cc|lo|mi|pl|vs|vc|hi|ls|ge|lt|gt|le"
BRANCH_RE = re.compile(rf"^b(?:{CONDITIONS})?(?:\.[nw])?\s+(\S+)$")


class Item:
    """One instruction, or an IT block with the instructions that belong to it."""

    __slots__ = ("lines", "text", "key", "size", "kind", "uses_lr", "saved")

    def __init__(self, lines, text, size):
        self.lines = lines  # line numbers in the file
        self.text = text  # instructions as they are written to the new function
        self.size = size
        self.key = None  # same key: same instruction. None: never moved
        self.kind = "plain"
        self.uses_lr = False
        self.saved = False  # lr is on the stack before this instruction


# The same lines occur again and again, so what is found out about their text is kept


@lru_cache(None)
def strip(line):
    return re.sub(r"\s+", " ", re.sub(r"\s*@ .*$", "", line).strip())


@lru_cache(None)
def names_in(line):
    if LABEL_RE.match(line):
        return ()
    return tuple(WORD_RE.findall(re.sub(r'"[^"]*"', "", line)))


@lru_cache(None)
def label_of(line):
    m = LABEL_RE.match(line)
    return m and m[1]


@lru_cache(None)
def is_silent(text):
    return not text or bool(SILENT_RE.match(text))


@lru_cache(None)
def is_unknown(text):
    """Written by hand, with features that are not read here"""
    return bool(re.match(r"^\d+:|\.(macro|rept|irp)", text))


@lru_cache(None)
def block_length(text):
    """Instructions that follow an IT."""
    m = re.match(r"^(it[te]{0,3}) ", text, re.I)
    return len(m[1]) - 1 if m else 0


@lru_cache(None)
def lr_use(text):
    """(uses lr, only saves or restores it)"""
    uses = bool(re.search(r"\blr\b", text))
    return uses, bool(
        re.match(r"^(push|pop|bx lr|ldmfd sp!|stmfd sp!|stmdb sp!|ldmia sp!)", text)
    )


@lru_cache(None)
def is_fixed(text):
    """Has to stay where it is."""
    lower = text.lower()
    return bool(
        (FIXED_RE.match(lower) and not READ_ONLY_RE.match(lower))
        or (re.search(r"\bpc\b", text) and not re.match(r"^pop \{.*pc\}$", text))
        or re.search(r"#:(lower|upper)16:\.L", text)
    )


@lru_cache(None)
def kind_of(texts):
    """Kind of an instruction or IT block, None when it can't be moved."""
    last = texts[-1]
    if len(texts) > 1:
        if any(re.match(r"^(b|bl|blx|bx|pop|ldm\w*)[ .a-z]* .*", t) for t in texts[1:]):
            return None
    elif re.match(r"^bl ", last):
        return "thunk"
    elif last == "blx lr":
        return None
    elif last.startswith("blx "):
        return "thunk"
    elif last == "bx lr" or re.match(r"^pop \{.*pc\}$", last):
        return "tail"
    elif BRANCH_RE.match(last):
        return "tail" if last.split(" ")[0] in ("b", "b.w", "b.n") else None
    elif last.startswith("bx "):
        return "tail"
    return "plain"


@lru_cache(None)
def way(text):
    """(lr is saved after it, jump table, label it goes to, always goes there, leaves the function)"""
    saved = None
    if re.match(r"^(push|stm\w* sp!,|str lr, \[sp, #-)", text) and "lr" in text:
        saved = True
    elif re.match(r"^(pop|ldm\w* sp!,)", text) and "lr" in text:
        saved = False
    elif re.match(r"^ldr lr, \[sp", text):
        saved = False
    label = re.search(r"(\.L\w+)$", text)
    return (
        saved,
        bool(re.match(r"^(tb[bh]|ldr pc, \[r)", text)),
        label[1] if label and re.match(r"^(b|cb)", text) else None,
        bool(re.match(r"^b(\.[nw])? ", text)),
        bool(
            re.match(r"^(b(\.[nw])?|bx) ", text)
            or (re.match(r"^(pop|ldm|ldr)", text) and re.search(r"\bpc\b", text))
        ),
    )


class Function:
    def __init__(self, file, name, items, scratch_lr, start, end):
        self.file = file
        self.start = start  # lines in the file
        self.end = end
        self.name = name
        self.items = items
        self.scratch_lr = scratch_lr
        self.hot = False  # must not get slower


class Outliner:
    """`sizes(file)` gives the bytes of each line, `cold(file, function)` what may get slower.

    `known` keeps what was read of files that do not change until the next round.
    """

    def __init__(self, texts, sizes, cold, prefix="shared", known=None):
        self.texts = texts
        self.sizes = sizes
        self.cold = cold
        self.prefix = prefix
        self.lines = {}
        self.functions = []
        self.constants = {}
        self.locals = {}
        self.new = defaultdict(list)
        self.count = 0
        self.saved = 0
        known = {} if known is None else known
        for file in sorted(texts):
            text, *found = known.get(file, (None,))
            if text != texts[file]:
                first = len(self.functions)
                self.read(file)
                found = [self.lines[file], self.locals[file], self.constants[file]]
                found.append(self.functions[first:])
                known[file] = (texts[file], *found)
                continue
            self.lines[file], self.locals[file], self.constants[file], functions = found
            self.functions += functions

    # Reading

    def read(self, file):
        text = self.texts[file]
        lines = self.lines[file] = text.split("\n")
        defined = {label for line in lines if (label := label_of(line))}
        defined |= {
            m[1]
            for m in re.finditer(
                r"^\t\.(?:set|thumb_set|lcomm|comm)\t([\w.$]+),", text, re.M
            )
        }
        exported = set(re.findall(r"^\t\.(?:global|weak)\t([\w.$]+)$", text, re.M))
        self.locals[file] = defined - exported
        self.constants[file] = {}
        for m in re.finditer(
            r'^((?:\t\.align\t\d+\n)?)(\.LC\d+):\n((?:\t\.(?:ascii\t".*"|byte\t-?\d+|space\t\d+)\n)+)'
            r"(?=\t\.(?:section|text|data|bss|align)\b|\.LC\d+:|\n|\Z)",
            text,
            re.M,
        ):
            self.constants[file][m[2]] = m[1] + m[3]
        used = Counter()
        for line in lines:
            used.update(names_in(line))
        by_hand = re.search(r"^@ hand-written: (.*)$", text, re.M)
        by_hand = by_hand[1].split() if by_hand else []
        sizes = self.sizes(file)
        start = None
        for n, line in enumerate(lines):
            if not line.startswith("\t."):
                continue
            if m := re.match(r"^\t\.section\t\.text\.(\S+?),", line):
                start = n + 1
            elif re.match(r"^\t(\.section|\.text|\.data|\.bss)\b", line):
                start = None
            elif start and (m := re.match(r"^\t\.size\t(\S+), \.-", line)):
                cold = self.cold(file, m[1])
                body = "\n".join(lines[start:n])
                if m[1] not in by_hand and (cold or CRASH in body):
                    if f := self.read_function(file, m[1], start, n, used, sizes):
                        f.hot = not cold
                        if f.hot:
                            self.only_crashes(f.items)
                        self.functions.append(f)
                start = None

    @staticmethod
    def only_crashes(items):
        """Fast functions only share what runs right before a crash."""
        for x, after in zip(items, [*items[1:], None]):
            if not isinstance(x, Item) or x.text[-1] == CRASH_CALL:
                continue
            if not isinstance(after, Item) or after.text[-1] != CRASH_CALL:
                x.key = None

    def pools(self, file, start, end):
        """Constants behind the code: (label, offset) -> value."""
        values = {}
        label, offset = None, 0
        for n in range(start, end):
            line = self.lines[file][n]
            if name := label_of(line):
                label, offset = name, 0
            elif label and (m := re.match(r"^\t\.word\t(\S+)$", line)):
                values[label, offset] = m[1]
                offset += 4
            elif not re.match(r"^\t\.align\t", line):
                label = None
        return values

    def canonical(self, file, text, own):
        """The same text for the same instruction in every file, None if it can't be moved."""
        host = [False]

        def word(m):
            w = m[0]
            if w in own:
                raise KeyError(w)
            if w in self.constants[file]:
                host[0] = True
                return f"<{self.constants[file][w]}>"
            if w in self.locals[file] or w.startswith(".L"):
                host[0] = True
                return f"<{file}:{w}>"
            return w

        head, _, rest = text.partition(" ")
        try:
            return head.lower() + " " + WORD_RE.sub(word, rest), host[0]
        except KeyError:
            return None, False

    def read_function(self, file, name, start, end, used, sizes):
        lines = self.lines[file]
        labels = {
            label
            for n in range(start, end)
            if (label := label_of(lines[n])) and label != name
        }
        pools = self.pools(file, start, end)
        items = []  # Item, or a label (str) or None for data
        n = start
        begun = False
        scratch_lr = False
        while n < end:
            line = lines[n]
            text = strip(line)
            n += 1
            if label := label_of(line):
                begun |= label == name
                if label != name and used[label]:
                    items.append(label)
                continue
            if is_silent(text) or not begun:
                continue
            if is_unknown(text):
                return None
            if text.startswith("."):
                items.append(None)
                continue
            if ";" in text or '"' in text:
                return None
            block, numbers = [text], [n - 1]
            if count := block_length(text):
                while len(block) <= count:
                    follow = strip(lines[n])
                    if not is_silent(follow):
                        if label_of(lines[n]) or follow.startswith("."):
                            return None
                        block.append(follow)
                        numbers.append(n)
                    n += 1
            size = sum(sizes[k] for k in numbers)
            item = Item(numbers, block, size)
            of_lr = [only for uses, only in map(lr_use, block) if uses]
            item.uses_lr = bool(of_lr)
            scratch_lr |= not all(of_lr)
            self.classify(file, item, labels, pools)
            items.append(item)
        self.track_lr(items)
        return Function(file, name, items, scratch_lr, start, end)

    def classify(self, file, item, labels, pools):
        text, key, extra = [], [], 0
        local = False
        for t in item.text:
            if is_fixed(t):
                return
            if ", .L" in t and (m := POOL_REF_RE.match(t)):
                value = pools.get((m[2], int(m[3] or 0)))
                if value is None:
                    return
                t = f"ldr {m[1]}, ={value}"
                extra += 4
            k, is_local = self.canonical(file, t, labels)
            if k is None:
                return
            local |= is_local
            text.append(t)
            key.append(k)
        kind = kind_of(tuple(item.text))
        if kind is None:
            return
        item.kind = kind
        item.text = text
        item.key = ("\n".join(key), local)
        if extra:
            item.key = (*item.key, extra)

    @staticmethod
    def track_lr(items):
        """Finds the instructions at which lr was saved, whatever way led there."""
        index = {x: i for i, x in enumerate(items) if isinstance(x, str)}
        state = [None] * (len(items) + 1)
        work = [(0, False)]
        while work:
            i, saved = work.pop()
            while i < len(items):
                if state[i] is not None and (not state[i] or saved):
                    break  # nothing new
                state[i] = saved
                x = items[i]
                if x is None:
                    break
                if isinstance(x, str):
                    i += 1
                    continue
                stop = False
                for t in x.text:
                    now, table, label, always, leaves = way(t)
                    if now is not None:
                        saved = now
                    if table:
                        # Any label of the function
                        work += [(k, saved) for k in index.values()]
                        stop = True
                    if label in index:
                        work.append((index[label], saved))
                        stop |= always
                    elif len(x.text) == 1 and leaves:
                        stop = True
                if stop:
                    break
                i += 1
        for i, x in enumerate(items):
            if isinstance(x, Item):
                x.saved = bool(state[i])

    # Finding

    def run(self, credit_literals=False):
        # Only the final pass credits pool words. Earlier passes keep their
        # choices and the names referenced by machine/order.txt.
        if credit_literals:
            single = {
                file: single_use_literals(text) for file, text in self.texts.items()
            }
        ids = {}
        tokens, owner = [], []
        for f in self.functions:
            for i, x in enumerate(f.items):
                if isinstance(x, Item) and x.key is not None:
                    tokens.append(ids.setdefault(x.key, len(ids)))
                else:
                    tokens.append(-1)
                owner.append((f, i))
            tokens.append(-1)
            owner.append((f, len(f.items)))
        self.tokens, self.owner = tokens, owner
        taken = bytearray(len(tokens))

        def gain(positions, length):
            """Bytes saved, and the places that can use it."""
            f, i = owner[positions[0]]
            body = f.items[i : i + length]
            kind = body[-1].kind
            if length == 1 and body[0].text[0].startswith("b"):
                return 0, positions, kind  # A jump to a jump
            usable, end = [], -1
            for p in positions:
                if p < end or any(taken[p : p + length]):
                    continue
                g, j = owner[p]
                part = g.items[j : j + length]
                if g.hot and body[-1].text[-1] != CRASH_CALL:
                    continue
                if kind == "plain" and (g.scratch_lr or not all(x.saved for x in part)):
                    continue
                if kind != "tail" and any(x.uses_lr for x in part):
                    continue
                usable.append(p)
                end = p + length
            if len(usable) < 2:
                return 0, usable, kind
            size = sum(x.size for x in body)
            pool = sum(x.key[2] for x in body if len(x.key) > 2)
            if kind == "plain":
                size += 2
            elif kind == "thunk":
                size -= 4 - JUMP
            cost = JUMP if kind == "tail" else 4
            total = 0
            for p in usable:
                g, j = owner[p]
                total += sum(x.size for x in g.items[j : j + length]) - cost
                if credit_literals and pool:
                    total += 4 * sum(
                        n in single[g.file]
                        for x in g.items[j : j + length]
                        for n in x.lines
                    )
            return total - size - pool - (2 if pool else 0), usable, kind

        # Positions with the same sequence of `length` instructions
        groups = defaultdict(list)
        for p, t in enumerate(tokens):
            if t >= 0:
                groups[t].append(p)
        level = [ps for ps in groups.values() if len(ps) > 1]
        heap = []
        length = 1
        order = 0
        while level and length <= MAX_LENGTH:
            following = []
            for ps in level:
                g, usable, _ = gain(ps, length)
                if g > 0:
                    order += 1
                    heap.append((-g, -length, order, ps))
                parts = defaultdict(list)
                for p in ps:
                    f, i = owner[p + length - 1]
                    # Nothing follows a call that became a jump, or the end of a function.
                    # Calls inside are fine when the end is a tail
                    if f.items[i].kind == "tail":
                        continue
                    if (t := tokens[p + length]) >= 0:
                        parts[t].append(p)
                following += [q for q in parts.values() if len(q) > 1]
            level = following
            length += 1
        heap = [h for h in heap if self.allowed(h[3][0], -h[1])]
        heapq.heapify(heap)
        chosen = []
        while heap:
            g, neg, order, ps = heapq.heappop(heap)
            now, usable, kind = gain(ps, -neg)
            if now <= 0:
                continue
            if -now != g:
                heapq.heappush(heap, (-now, neg, order, usable))
                continue
            for p in usable:
                taken[p : p - neg] = b"\1" * -neg
            chosen.append((usable, -neg, kind))
            self.saved += now
        self.apply(chosen)
        return len(chosen)

    def allowed(self, p, length):
        """A call inside overwrites lr, so only a tail can have one before its end."""
        f, i = self.owner[p]
        body = f.items[i : i + length]
        return body[-1].kind == "tail" or all(x.kind == "plain" for x in body[:-1])

    # Writing

    def apply(self, chosen):
        cuts = defaultdict(dict)
        for usable, length, kind in chosen:
            f, i = self.owner[usable[0]]
            body = f.items[i : i + length]
            name = f"{self.prefix}_{self.count}"
            self.count += 1
            text = [t for x in body for t in x.text]
            if kind == "plain":
                text.append("bx lr")
            elif kind == "thunk":
                text[-1] = re.sub(
                    r"^blx? ", "bx " if text[-1].startswith("blx") else "b ", text[-1]
                )
            pool = any(len(x.key) > 2 for x in body)
            self.new[f.file].append(
                f'\t.section\t.text.{name},"ax",%progbits\n\t.align\t1\n\t.global\t{name}\n'
                "\t.syntax unified\n\t.thumb\n\t.thumb_func\n"
                f"\t.type\t{name}, %function\n{name}:\n"
                + "".join("\t" + t.replace(" ", "\t", 1) + "\n" for t in text)
                + ("\t.ltorg\n" if pool else "")
                + f"\t.size\t{name}, .-{name}\n"
            )
            for p in usable:
                g, j = self.owner[p]
                numbers = [k for x in g.items[j : j + length] for k in x.lines]
                for k in numbers:
                    cuts[g.file][k] = None
                cuts[g.file][
                    numbers[0]
                ] = f"\t{'b.w' if kind == 'tail' else 'bl'}\t{name}"
        for file in cuts.keys() | self.new.keys():
            lines = [
                cuts[file].get(n, line)
                for n, line in enumerate(self.lines[file])
                if cuts[file].get(n, line) is not None
            ]
            text = "\n".join(lines).rstrip("\n") + "\n" + "".join(self.new[file])
            self.texts[file] = drop_unused_constants(text)


POOL_RE = re.compile(r"(?<!:\n)^(\.L\d+):\n((?:\t\.word\t.*\n)+)", re.M)


def literal_references(text):
    """Map each pool offset to its only load, or None when shared."""
    refs = defaultdict(dict)
    fixed = set()  # Tables, or loaded in another way
    for n, line in enumerate(text.split("\n")):
        if LABEL_RE.match(line):
            continue
        single = re.match(
            rf"^\t(?:ldr(?:{CONDITIONS})?|vldr\.32)(?:\.[nw])?\t\S+, (\.L\d+)(?:\+(\d+))?(?:\s*@.*)?$",
            line,
        )
        if single:
            offsets = refs[single[1]]
            offset = int(single[2] or 0)
            offsets[offset] = None if offset in offsets else n
        else:
            fixed.update(re.findall(r"\.L\d+", line))
    return refs, fixed


def single_use_literals(text):
    """Loads whose removal will also delete a word from their original pool."""
    refs, fixed = literal_references(text)
    lines = set()
    for m in POOL_RE.finditer(text):
        offsets = refs[m[1]]
        if m[1] not in fixed and all(
            o % 4 == 0 and o < 4 * m[2].count("\n") for o in offsets
        ):
            lines.update(n for n in offsets.values() if n is not None)
    return lines


def drop_unused_constants(text):
    """Removes constants behind a function that no instruction loads any more."""
    refs, fixed = literal_references(text)
    moved = {}

    def pool(m):
        label = m[1]
        words = m[2].splitlines(keepends=True)
        if label in fixed or not all(
            o % 4 == 0 and o < 4 * len(words) for o in refs[label]
        ):
            return m[0]
        used = sorted(refs[label])
        for i, offset in enumerate(used):
            moved[label, offset] = f"{label}+{4 * i}" if i else label
        if not used:
            return ""
        return f"{label}:\n" + "".join(words[o // 4] for o in used)

    text = POOL_RE.sub(pool, text)
    return re.sub(
        r"(?<=, )(\.L\d+)(?:\+(\d+))?(?=\s*(?:@.*)?$)",
        lambda m: moved.get((m[1], int(m[2] or 0)), m[0]),
        text,
        flags=re.M,
    )
