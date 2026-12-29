#!/usr/bin/env python3
"""Make lib/u8g2/u8g2_column_fonts.h: the fonts of the firmware as columns of pixels.

u8g2 fonts are compressed as runs of pixels, which takes a while to draw. A column is one byte per
8 pixels, the same as in the frame buffer. The size is about the same.

    python3 scripts/u8g2_column_fonts.py          (run it in the root of the repo)

Layout of a font:
    0   23 bytes like in every u8g2 font, with two changes:
        byte 1: bit 7 is set, this is how the format is recognized
        byte 2: number of entries in the table
    23  table for the characters from 32 on: place of the glyph from the start of the font, 2 bytes,
        low byte first, 0 if there is none
    then the glyphs: 3 bytes, low byte first, and the pixels
        bit 0-3    advance to the next glyph
        bit 4-7    columns
        bit 8-12   lines
        bit 13-17  distance from the baseline up to the first line
        bit 18-20  first column + 1
        bit 21-23  empty columns on the right side
        pixels: all columns of line 0-7, then of line 8-15 and so on. Bit 0 is the upper line.
"""

import re

FONTS = "haxrcorp4089_tr", "helvB08_tr", "profont11_mr", "profont22_tn", "5x7_tr"
HEADER = 23
FIRST = 32


def read_font(source, name):
    text = re.search(
        r"^const uint8_t u8g2_font_%s\[(\d+)\][^=]*=\n(.*?);\n" % name,
        source,
        re.M | re.S,
    )
    strings = "".join(re.findall(r'^\s*"(.*)"', text[2], re.M))
    data = bytearray()
    simple = {"n": 10, "r": 13, "t": 9, "a": 7, "b": 8, "f": 12, "v": 11}
    for m in re.finditer(r"\\([0-7]{1,3})|\\(.)|(.)", strings):
        if m[1]:
            data.append(int(m[1], 8))
        elif m[2]:
            data.append(simple.get(m[2]) or ord(m[2]))
        else:
            data.append(ord(m[3]))
    size = int(text[1])
    assert len(data) in (size, size - 1), (name, len(data), size)
    return bytes(data).ljust(size, b"\0")


class Bits:
    def __init__(self, data):
        self.value = int.from_bytes(data, "little")

    def get(self, count):
        result = self.value & ((1 << count) - 1)
        self.value >>= count
        return result

    def signed(self, count):
        return self.get(count) - (1 << (count - 1))


def read_glyphs(font):
    """-> {character: (width, height, x, y, advance, pixels line by line)}"""
    glyphs = {}
    at = HEADER
    while font[at + 1]:
        bits = Bits(font[at + 2 : at + font[at + 1]])
        width, height = bits.get(font[4]), bits.get(font[5])
        x, y, advance = (bits.signed(font[i]) for i in (6, 7, 8))
        pixels = []
        while len(pixels) < width * height:
            run = [0] * bits.get(font[2]) + [1] * bits.get(font[3])
            pixels += run
            while bits.get(1):
                pixels += run
        assert len(pixels) == width * height
        glyphs[font[at]] = width, height, x, y, advance, pixels
        at += font[at + 1]
    # No characters above 255: the list for them is empty
    assert font[at:] == b"\0\0\0\4\xff\xff\0\0"
    return glyphs


def pack_glyph(width, height, x, y, advance, pixels):
    columns = [
        sum(pixels[line * width + column] << line for line in range(height))
        for column in range(width)
    ]
    up = height + y
    blank = 0
    while columns and not columns[0]:
        del columns[0]
        x += 1
    while columns and not columns[-1]:
        del columns[-1]
        blank += 1
    while columns and not any(c & 1 for c in columns):
        columns = [c >> 1 for c in columns]
        up -= 1
    while up < 0:  # an underline: keep empty lines down from the baseline
        columns = [c << 1 for c in columns]
        up += 1
    if not columns:
        # x + width has to stay the same, texts are measured with it
        blank, x, up = x + blank, 0, 0
        assert blank == 0 or width
    lines = max((c.bit_length() for c in columns), default=0)
    head = 0
    for value, count in (
        (advance, 4),
        (len(columns), 4),
        (lines, 5),
        (up, 5),
        (x + 1, 3),
        (blank, 3),
    ):
        assert 0 <= value < 1 << count, (value, count)
        head = head >> count | value << (24 - count)
    pages = range(0, lines, 8)
    return head.to_bytes(3, "little") + bytes(
        c >> page & 255 for page in pages for c in columns
    )


def make_font(font):
    glyphs = read_glyphs(font)
    count = max(glyphs) + 1 - FIRST
    assert min(glyphs) == FIRST and not font[1] & 128
    head = bytearray(font[:HEADER])
    head[1] |= 128
    head[2] = count
    head[17:] = bytes(6)  # places in the old format
    table, body = b"", b""
    lines = []
    for char in range(FIRST, FIRST + count):
        place = 0
        if char in glyphs:
            place = HEADER + 2 * count + len(body)
            glyph = pack_glyph(*glyphs[char])
            body += glyph
            lines.append(glyph)
        table += place.to_bytes(2, "little")
    return [bytes(head), *(table[i : i + 24] for i in range(0, len(table), 24)), *lines]


def main():
    with open("lib/u8g2/u8g2_fonts.c", encoding="latin-1") as f:
        source = f.read()
    out = (
        "/* Made by scripts/u8g2_column_fonts.py, which also describes the format */\n"
        "// clang-format off\n"
    )
    for name in FONTS:
        parts = make_font(read_font(source, name))
        size = sum(map(len, parts))
        out += f"\nconst uint8_t u8g2_font_{name}_columns[{size}] = {{\n"
        for part in parts:
            for i in range(0, len(part), 16):
                out += "    " + " ".join(f"0x{b:02X}," for b in part[i : i + 16]) + "\n"
        out += "};\n"
    with open("lib/u8g2/u8g2_column_fonts.h", "w") as f:
        f.write(out)


if __name__ == "__main__":
    main()
