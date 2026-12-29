"""Keep normal log strings in asm/, pack only marked literals in the machine image."""

import re
import struct
from collections import Counter

from fbt.asm_data import text_bytes

MARK = "@ Furi log format\n"
TAG = r"\001FuriLog:"
FORMAT = re.compile(r"^" + MARK + r"(\.LC\d+):\n((?:\t\.ascii\t.*\n)+)", re.M)


def mark_formats(text):
    """Remove the compiler-only prefix before the assembly is written or linked."""
    if TAG not in text:
        return text
    text = re.sub(
        r'^(\.LC\d+:\n\t\.ascii\t")' + re.escape(TAG),
        lambda m: MARK + m[1],
        text,
        flags=re.M,
    )
    if TAG in text:
        raise ValueError("unrecognized assembly for a log format")
    return text


def encode_formats(formats):
    """Replace frequent adjacent pairs with codes 128..255. Store the expanded
    words so decoding needs neither recursion nor a second temporary buffer."""
    encoded = {s: s for s in sorted(set(formats))}
    words = [bytes([i]) for i in range(128)]
    for code in range(128, 256):
        pairs = Counter((a, b) for s in encoded.values() for a, b in zip(s, s[1:]))
        if not pairs:
            break
        a, b = max(pairs, key=pairs.get)
        words.append(words[a] + words[b])
        pair, token = bytes([a, b]), bytes([code])
        for s, data in encoded.items():
            encoded[s] = data.replace(pair, token)

    # Little-endian offsets from the beginning of the dictionary, including an
    # end offset. Each record begins with the length of the expanded string.
    offsets = [129 * 2]
    for word in words[128:]:
        offsets.append(offsets[-1] + len(word))
    offsets += [offsets[-1]] * (129 - len(offsets))
    dictionary = struct.pack("<129H", *offsets) + b"".join(words[128:])
    records = bytearray()
    positions = {}
    for s, data in encoded.items():
        if b"".join(words[token] for token in data) != s:
            raise ValueError("log format did not round trip")
        if len(data) + 1 < len(s):
            positions[s] = len(records)
            records.append(len(s))
            records.extend(data)
    return dictionary, records, positions


def pack_formats(texts):
    """Only use complete, referenced ASCII literals, never dynamic or raw log data."""
    source = "asm/furi/core/log.c.s"
    if source not in texts or "__furi_log_formats__" not in texts[source]:
        return 0
    candidates = {}
    for file, text in texts.items():
        if MARK not in text:
            continue
        references = Counter(re.findall(r"\.LC\d+\b", text))
        pointers = Counter(re.findall(r"^\t\.word\t(\.LC\d+)$", text, re.M))
        for m in FORMAT.finditer(text):
            name = m[1]
            if not pointers[name] or references[name] != pointers[name] + 1:
                continue
            raw = b"".join(text_bytes(line) for line in m[2].splitlines())
            if (
                5 <= len(raw) <= 256
                and raw.isascii()
                and raw.endswith(b"\0")
                and not b"\0" in raw[:-1]
            ):
                candidates[file, name] = raw[:-1]

    dictionary, records, positions = encode_formats(candidates.values())
    if not positions:
        return 0
    for file, text in texts.items():
        if MARK not in text:
            continue

        def replace(m):
            offset = positions.get(candidates.get((file, m[1])))
            if offset is None:
                return m[0].removeprefix(MARK)
            return f"\t.set\t{m[1]}, __furi_log_formats__+{offset}\n"

        texts[file] = FORMAT.sub(replace, text)

    def emit(data):
        return "".join(
            "\t.byte\t" + ", ".join(map(str, data[i : i + 32])) + "\n"
            for i in range(0, len(data), 32)
        )

    texts[source] += (
        '\n\t.section\t.rodata.log_formats,"a",%progbits\n\t.align\t1\n'
        "\t.global\t__furi_log_words__\n__furi_log_words__:\n"
        + emit(dictionary)
        + "\t.global\t__furi_log_formats__\n__furi_log_formats__:\n"
        + emit(records)
        + "\t.global\t__furi_log_formats_end__\n__furi_log_formats_end__:\n"
    )
    return len(positions)
