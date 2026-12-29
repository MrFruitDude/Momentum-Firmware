# The firmware in assembly

The machine code of the main firmware in [`machine/`](../machine/ReadMe.md) is made from the assembly files in this folder. The C and C++ sources stay in the repo: they are what most of these files are made from, and apps, the updater and debug builds use them.

| Folder | What it is |
| --- | --- |
| `asm/<path of the C file>.s` | One file per C or C++ source. Made by a script, don't edit. |
| `asm/hand/<path of the C file>/<function>.s` | Functions written by hand, because they are used a lot. They replace the compiled version. |
| `asm/inputs.sha256` | Checksums of everything the files were made from. |

## Building

`./fbt` uses the machine code for the normal release build (`COMPACT=1 DEBUG=0`, target 7). The firmware itself is then not linked from these files, but the libraries for apps still are.

- `MACHINE=0` assembles and links the files in this folder instead, without the changes that make the machine code smaller.
- `ASM=0` compiles the C code, only to make these files again. It stops before making anything that can be flashed.
- Debug builds, the updater and apps on the SD card are always built from C.
- With another app set, such as `unit_tests`, apps are built from C and the rest from the assembly here.

## After changing C code

The build stops if a C file, a header or a build setting changed after the assembly was made. Build once from C, then make the files again:

```sh
./fbt firmware_elf firmware_cdb ASM=0
PYTHONPATH=scripts toolchain/current/bin/python3 scripts/asm_firmware.py generate
```

Then make the machine code again, see [`machine/ReadMe.md`](../machine/ReadMe.md).

Functions with the same machine code are only stored once, the other names point to it. This is done inside each library, because some apps link a library on their own.

The generator marks literal log formats with a comment for the machine build. The assembly still contains plain strings. For a format chosen at runtime, call `furi_log_print_format` directly so the generator only marks literals.

With `--no-hand --no-fold` the hand-written functions are left out and nothing is shared. The firmware is then byte for byte the same as the one from C.

## Size

The radio stack uses the end of the flash. The build prints how much is left before it and stops when the firmware is too big. The C code alone would be too big, because nothing is shared there.

## Writing a function by hand

- Name the file after the function and keep its section (`.text.<function>`), `.type`, `.size` and `.thumb_func`.
- `LDM`, `STM`, `LDRD` and `STRD` crash on addresses that are not a multiple of 4. `LDR`, `STR` and `LDRH` are fine.
- A called function may change the stack slots of its arguments. Store them again before every call.
- Struct offsets are plain numbers in these files. Check them when a struct changes.

## What stays C

- `firmware_api.cpp` and `version.c`, because they use files that every build makes new
- `u8g2_fonts.c`, icons and other generated data, because there is no code in them
- Libraries that only come compiled, such as the C library and the radio stack
