/**
 * Word-based memcpy, memmove and memset.
 *
 * They replace the versions from the C library of our toolchain, which move one byte at a time.
 *
 * Written in assembly, so that these rules hold whatever the compiler does:
 * - Only single LDR/STR access memory. Source may be unaligned, and Cortex-M4 allows that for
 *   LDR, but not for LDM and LDRD. Destination is always aligned before the first word.
 * - Nothing is accessed outside of the given buffers.
 * - No stack is used. These run before .data and .bss are ready, and while the updater
 *   overwrites RAM.
 * - No loop is turned back into a call to the function itself.
 *
 * Most calls are for a few bytes, so that path comes first and stays in one piece.
 *
 * strlen and memcmp are plain C. They are here so that the main firmware can use the faster
 * versions from asm/hand/.
 */
#include <stddef.h>
#include <string.h>

#include "common_defines.h"

/* Overlapping buffers are not allowed here, but callers exist: realloc() in memmgr.c copies the
 * new size out of the old block. So the result is kept the same as when copying byte by byte from
 * the start. Words give the same result, unless destination is 1 to 3 bytes after source. */
FURI_NAKED void* memcpy(
    [[maybe_unused]] void* dst,
    [[maybe_unused]] const void* src,
    [[maybe_unused]] size_t n) {
    asm volatile("    mov   ip, r0             \n" // r0 is the return value, keep it
                 "    cmp   r2, #8             \n"
                 "    bhs   4f                 \n"
                 "1:  cbz   r2, 3f             \n" // r2 = bytes left
                 "2:  ldrb  r3, [r1], #1       \n"
                 "    strb  r3, [ip], #1       \n"
                 "    subs  r2, #1             \n"
                 "    bne   2b                 \n"
                 "3:  bx    lr                 \n"
                 "4:  subs  r3, r0, r1         \n"
                 "    cmp   r3, #4             \n"
                 "    blo   1b                 \n"
                 "5:  tst   ip, #3             \n" // align destination
                 "    beq   6f                 \n"
                 "    ldrb  r3, [r1], #1       \n"
                 "    strb  r3, [ip], #1       \n"
                 "    subs  r2, #1             \n"
                 "    b     5b                 \n"
                 "6:  subs  r2, #16            \n"
                 "    blo   8f                 \n"
                 "7:  ldr   r3, [r1], #4       \n" // 16 bytes per pass
                 "    str   r3, [ip], #4       \n"
                 "    ldr   r3, [r1], #4       \n"
                 "    str   r3, [ip], #4       \n"
                 "    ldr   r3, [r1], #4       \n"
                 "    str   r3, [ip], #4       \n"
                 "    ldr   r3, [r1], #4       \n"
                 "    str   r3, [ip], #4       \n"
                 "    subs  r2, #16            \n"
                 "    bhs   7b                 \n"
                 "8:  adds  r2, #12            \n" // r2 = bytes left - 4
                 "    bmi   10f                \n"
                 "9:  ldr   r3, [r1], #4       \n" // 4 bytes per pass
                 "    str   r3, [ip], #4       \n"
                 "    subs  r2, #4             \n"
                 "    bhs   9b                 \n"
                 "10: adds  r2, #4             \n"
                 "    b     1b                 \n");
}

FURI_NAKED void* memmove(
    [[maybe_unused]] void* dst,
    [[maybe_unused]] const void* src,
    [[maybe_unused]] size_t n) {
    asm volatile("    subs  r3, r0, r1         \n" // copy forward, unless destination starts
                 "    cmp   r3, r2             \n" // inside of source
                 "    bhs   memcpy             \n"
                 "    add   ip, r0, r2         \n" // copy backward from the end
                 "    add   r1, r2             \n"
                 "    cmp   r2, #8             \n"
                 "    bhs   4f                 \n"
                 "1:  cbz   r2, 3f             \n" // r2 = bytes left
                 "2:  ldrb  r3, [r1, #-1]!     \n"
                 "    strb  r3, [ip, #-1]!     \n"
                 "    subs  r2, #1             \n"
                 "    bne   2b                 \n"
                 "3:  bx    lr                 \n"
                 "4:  tst   ip, #3             \n" // align destination
                 "    beq   5f                 \n"
                 "    ldrb  r3, [r1, #-1]!     \n"
                 "    strb  r3, [ip, #-1]!     \n"
                 "    subs  r2, #1             \n"
                 "    b     4b                 \n"
                 "5:  subs  r2, #4             \n"
                 "6:  ldr   r3, [r1, #-4]!     \n" // 4 bytes per pass
                 "    str   r3, [ip, #-4]!     \n"
                 "    subs  r2, #4             \n"
                 "    bhs   6b                 \n"
                 "    adds  r2, #4             \n"
                 "    b     1b                 \n");
}

FURI_NAKED void*
    memset([[maybe_unused]] void* dst, [[maybe_unused]] int c, [[maybe_unused]] size_t n) {
    asm volatile("    mov   r3, r0             \n" // r0 is the return value, keep it
                 "    cmp   r2, #8             \n"
                 "    bhs   4f                 \n"
                 "1:  cbz   r2, 3f             \n" // r2 = bytes left
                 "2:  strb  r1, [r3], #1       \n"
                 "    subs  r2, #1             \n"
                 "    bne   2b                 \n"
                 "3:  bx    lr                 \n"
                 "4:  tst   r3, #3             \n" // align destination
                 "    beq   5f                 \n"
                 "    strb  r1, [r3], #1       \n"
                 "    subs  r2, #1             \n"
                 "    b     4b                 \n"
                 "5:  uxtb  r1, r1             \n" // repeat the byte in the whole word
                 "    orr   r1, r1, r1, lsl #8 \n"
                 "    orr   r1, r1, r1, lsl #16\n"
                 "    subs  r2, #16            \n"
                 "    blo   7f                 \n"
                 "6:  str   r1, [r3], #4       \n" // 16 bytes per pass
                 "    str   r1, [r3], #4       \n"
                 "    str   r1, [r3], #4       \n"
                 "    str   r1, [r3], #4       \n"
                 "    subs  r2, #16            \n"
                 "    bhs   6b                 \n"
                 "7:  adds  r2, #12            \n" // r2 = bytes left - 4
                 "    bmi   9f                 \n"
                 "8:  str   r1, [r3], #4       \n" // 4 bytes per pass
                 "    subs  r2, #4             \n"
                 "    bhs   8b                 \n"
                 "9:  adds  r2, #4             \n"
                 "    b     1b                 \n");
}

/* The compiler would turn the loop in strlen into a call to strlen */
#define NO_LIBRARY_CALLS __attribute__((optimize("no-tree-loop-distribute-patterns")))

NO_LIBRARY_CALLS size_t strlen(const char* s) {
    const char* end = s;
    while(*end++)
        ;
    return end - s - 1;
}

/* Returns the difference of the first two bytes that differ, like the C library does */
NO_LIBRARY_CALLS int memcmp(const void* a, const void* b, size_t n) {
    const unsigned char* left = a;
    const unsigned char* right = b;
    for(; n; n--, left++, right++) {
        if(*left != *right) return *left - *right;
    }
    return 0;
}
