"""Run with the firmware toolchain on PATH: python3 scripts/test_machine_code.py"""

import struct
import subprocess
import tempfile
import unittest
from pathlib import Path

from fbt.asm_data import Elf, share_equal_objects
from fbt.asm_logs import encode_formats, mark_formats, pack_formats
from fbt.asm_outline import drop_unused_constants, single_use_literals
from machine_code import ARCH, Main


class LogFormats(unittest.TestCase):
    def test_decodes_records_in_any_order_with_printf_arguments_intact(self):
        formats = [b"Error reading %s at %08lx", b"Error reading %s", b"x" * 255]
        words, records, positions = encode_formats(formats + formats)
        self.assertEqual((words, records, positions), encode_formats(reversed(formats)))
        offsets = struct.unpack_from("<129H", words)
        for fmt in formats:
            i = positions[fmt]
            self.assertEqual(records[i], len(fmt))
            decoded = bytearray()
            while len(decoded) < len(fmt):
                i += 1
                code = records[i]
                if code < 128:
                    decoded.append(code)
                else:
                    decoded.extend(words[offsets[code - 128] : offsets[code - 127]])
            self.assertEqual(decoded, fmt)

    def test_only_packs_whole_marked_ascii_literals(self):
        def string(n, content, marked=True):
            tag = r"\001FuriLog:" if marked else ""
            return f'.LC{n}:\n\t.ascii\t"{tag}{content}\\000"\n'

        body = "Repeating message %s"
        asm = (
            string(0, body)
            + string(1, body, False)
            + string(2, body)
            + string(3, r"non-ascii \303\251")
            + string(4, "a" * 256)
            + string(5, "no references")
            + "\t.word\t.LC0\n\t.word\t.LC1\n\t.word\t.LC2\n\t.word\t.LC2+1\n"
            + "\t.word\t.LC3\n\t.word\t.LC4\n"
        )
        marked = mark_formats(asm)
        self.assertNotIn("FuriLog:", marked)
        texts = {
            "asm/furi/core/log.c.s": "\t.weak\t__furi_log_formats__\n",
            "x": marked,
        }
        self.assertEqual(pack_formats(texts), 1)
        self.assertIn(".set\t.LC0, __furi_log_formats__+0", texts["x"])
        for i in range(1, 6):
            self.assertIn(f".LC{i}:\n", texts["x"])
        with self.assertRaises(ValueError):
            mark_formats(r'unknown "\001FuriLog:message"')


class LiteralPools(unittest.TestCase):
    def test_only_credits_words_that_disappear_with_one_load(self):
        asm = (
            "\tldr\tr1, .L1\n\tldr\tr2, .L1+4\n\tldr\tr3, .L1+4\n"
            "\tldr\tr1, .L2\n\tadr\tr3, .L2\n"
            "\t.align\t2\n.L1:\n\t.word\tfoo\n\t.word\tbar\n"
            ".L2:\n\t.word\tbaz\n"
        )
        self.assertEqual(single_use_literals(asm), {0})
        changed = drop_unused_constants(asm.split("\n", 1)[1])
        self.assertNotIn("foo", changed)
        self.assertNotIn(".L1+4", changed)
        self.assertIn(".word\tbar", changed)
        self.assertIn(".word\tbaz", changed)


class BranchPlacement(unittest.TestCase):
    def test_counts_constants_between_a_branch_and_its_target(self):
        # The assembler normally truncates the listing of a long directive.
        # Counting only its first few bytes can put the target outside b.n range.
        message = "x" * 2304
        text = (
            ".syntax unified\n"
            ".thumb\n"
            ".text\n"
            "b.w target\n"
            f'.ascii "{message}"\n'
            ".space 256\n"
            "target: bx lr\n"
        )
        sizes = Main().sizes(text)
        self.assertEqual([sizes[i] for i in range(3, 7)], [4, 2304, 256, 2])


class MessageDescriptors(unittest.TestCase):
    def test_compares_table_targets_and_relocation_addends(self):
        def obj(name, value):
            return (
                f'.section .rodata.{name},"a"\n'
                f".global {name}\n.type {name}, %object\n"
                f"{name}: .word {value}\n.size {name}, .-{name}\n"
            )

        # A and B have different names for the same table. C and D must
        # remain distinct even though their descriptors also contain a pointer.
        source = (
            obj("PB_A_msg", "fields_a")
            + obj("PB_B_msg", "fields_b")
            + obj("PB_C_msg", "fields_c")
            + obj("PB_D_msg", "fields_b+4")
            + obj("fields_a", "1, 2")
            + obj("fields_b", "1, 2")
            + obj("fields_c", "1, 3")
        )
        with tempfile.TemporaryDirectory() as tmp:
            path = str(Path(tmp) / "example.pb.o")
            subprocess.run(
                ["arm-none-eabi-as", *ARCH, "-o", path, "-"],
                input=source,
                text=True,
                check=True,
            )
            self.assertEqual(share_equal_objects(path, path), 12)
            elf = Elf(path)
            a, b, c, d = (elf.offset(f"PB_{letter}_msg") for letter in "ABCD")
            self.assertEqual(a, b)
            self.assertEqual(len({a, c, d}), 3)


if __name__ == "__main__":
    unittest.main()
