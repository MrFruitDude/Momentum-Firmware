# The firmware as machine code

`firmware.bin` is the main firmware as the processor runs it: the bytes that go into the flash. The normal build uses it as it is. It does not compile, assemble or link the main firmware, it only puts in the version, branch and date.

| File | What it is |
| --- | --- |
| `firmware.bin` | The machine code, from address `0x08000000`. |
| `firmware.sym` | Which function or variable is at which address. Debuggers and crash reports need it. |
| `inputs.sha256` | Checksums of everything the machine code was made from. |
| `speed.txt` | Code that must stay fast. The rest may get a little slower to save space. |
| `order.txt` | The functions that are used most, in the order they are in the flash. |

## Building

`./fbt` uses the machine code for the normal release build (`COMPACT=1 DEBUG=0`, target 7, the usual apps).

- `MACHINE=0` links the assembly in [`asm/`](../asm/ReadMe.md) instead.
- Debug builds, the updater and apps on the SD card are always built from C.
- The build stops if anything the machine code was made from has changed.

## Making it again

After a change in the C code, make the assembly again first, as described in [`asm/ReadMe.md`](../asm/ReadMe.md). Then:

```sh
./fbt firmware_elf firmware_cdb MACHINE=0
export PATH="$PWD/toolchain/current/bin:$PATH"
PYTHONPATH=scripts python3 scripts/machine_code.py make
```

The same input always gives the same bytes. To look at the result: `arm-none-eabi-objdump -d build/latest/firmware.elf`.

## How it gets smaller and faster

The script works on the whole firmware at once:

1. Functions that are not used are left out.
2. In code that may be slower, registers get other names and instructions change places where that makes no difference. Then more pieces of code look the same.
3. Functions with the same code are stored once.
4. Instructions that are repeated in many places are stored once, and the other places call them. This is not done for the code in `speed.txt` and the functions in `order.txt`.
5. Constants with the same content are stored once. A text or table that only one function uses is put right behind this function, then the function can calculate its address and does not have to store it. This is not done for the functions in `order.txt`.
6. The table with the functions that apps can use is packed, from 8 to 5.5 bytes for each. `scripts/fbt/api_resolve.s` is the search for it.
7. A function that ends with a jump to another one is put right in front of it, then the jump can be left out. Functions that jump to each other are put close together, then the short form of the jump reaches.
8. Variables and constants are sorted by alignment, so there are no gaps between them.
9. The functions in `order.txt` come first, so that code that runs together is close together and the small cache of the flash works better.
10. Within each compiled nanopb file, identical field tables share storage. Message descriptors that refer to those tables can then share storage too, provided their bytes, alignment and relocation targets match.
11. In the last pass over repeated instructions, a load can save another four bytes if it was the only reference to a word in the original function's literal pool.
12. Built-in log formats share a dictionary of common byte sequences. The logger expands a format only after checking the log level and taking the lock. The temporary buffer holds the original string and its terminator. Apps, dynamic formats and raw logs still use plain text.

A line in `speed.txt` is a folder or file, and after a colon the functions in it. A line that starts with `!` is an exception: code in a fast folder that rarely runs, such as setup and info functions.

A crash in shared code shows a name like `shared0_12`. The `lr` value of the crash report shows where it was called from.
