# The firmware in assembly

The main firmware is built from the assembly files in this folder. The C and C++ sources stay in the repo: they are what most of these files are made from, and other builds still use them.

| Folder | What it is |
| --- | --- |
| `asm/<path of the C file>.s` | One file per C or C++ source. Made by a script, don't edit. |
| `asm/hand/<path of the C file>/<function>.s` | Functions written by hand, because they are used a lot. They replace the compiled version. |
| `asm/inputs.sha256` | Checksums of everything the files were made from. |

## Building

`./fbt` works as before. It uses the assembly for the normal release build (`COMPACT=1 DEBUG=0`, target 7).

- `./fbt ASM=0` builds everything from C.
- Debug builds, the updater and apps on the SD card are always built from C.
- With another app set, such as `unit_tests`, apps are built from C and the rest from assembly.

## After changing C code

The build stops if a C file, a header or a build setting changed after the assembly was made. Build once from C, then make the files again:

```sh
./fbt firmware_dfu firmware_cdb ASM=0
PYTHONPATH=scripts toolchain/current/bin/python3 scripts/asm_firmware.py generate
```

With `--no-hand` the hand-written functions are left out. The firmware is then byte for byte the same as the one from C.

## Writing a function by hand

- Name the file after the function and keep its section (`.text.<function>`), `.type`, `.size` and `.thumb_func`.
- `LDM`, `STM`, `LDRD` and `STRD` crash on addresses that are not a multiple of 4. `LDR`, `STR` and `LDRH` are fine.
- A called function may change the stack slots of its arguments. Store them again before every call.
- Struct offsets are plain numbers in these files. Check them when a struct changes.

## What stays C

- `firmware_api.cpp` and `version.c`, because they use files that every build makes new
- `u8g2_fonts.c`, icons and other generated data, because there is no code in them
- Libraries that only come compiled, such as the C library and the radio stack
