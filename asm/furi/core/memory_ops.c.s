@ Main firmware build of furi/core/memory_ops.c
@ hand-written: memcmp memcpy memset strlen
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"memory_ops.c"
	.text
@ void* memcpy(void* dst, const void* src, size_t n)
@
@ Same rules as the C file: only single LDR/STR, destination aligned before the first word,
@ nothing outside of the buffers, no stack. Overlapping buffers give the same result as copying
@ byte by byte from the start, callers rely on it. So every load is stored before the next one,
@ and a destination 1 to 3 bytes after the source is copied in bytes.
@
@ r0 dst, stays the return value   r1 next byte to read    r2 bytes left
@ r3 data                          r12 next byte to write
	.section	.text.memcpy,"ax",%progbits
	.p2align	3
	.global	memcpy
	.syntax unified
	.thumb
	.thumb_func
	.type	memcpy, %function
memcpy:
	mov	ip, r0
	cmp.w	r2, #8			@ wide, so that the loop starts at a multiple of 8
	blo	.Lmemcpy_bytes
	subs	r3, r0, r1
	cmp	r3, #4
	blo	.Lmemcpy_bytes
	tst	r0, #3
	bne	.Lmemcpy_align
.Lmemcpy_aligned:
	subs.w	r2, r2, #16
	blo	.Lmemcpy_tail
	@ 32 bytes per pass. With an odd number of 16 byte blocks, start in the middle.
	tst	r2, #16
	beq	.Lmemcpy_half
	.p2align	3
.Lmemcpy_loop:
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
.Lmemcpy_half:
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	subs	r2, r2, #32
	bhs	.Lmemcpy_loop
.Lmemcpy_tail:
	@ r2 went below zero by a multiple of 16, so its lowest 4 bits are still the bytes left
	lsls	r2, r2, #28		@ N = 8 bytes, Z = nothing left
	it	eq
	bxeq	lr
	itttt	mi
	ldrmi	r3, [r1], #4
	strmi	r3, [ip], #4
	ldrmi	r3, [r1], #4
	strmi	r3, [ip], #4
	lsls	r2, r2, #2		@ C = 4 bytes, N = 2 bytes
	itt	cs
	ldrcs	r3, [r1], #4
	strcs	r3, [ip], #4
	itt	mi
	ldrhmi	r3, [r1], #2
	strhmi	r3, [ip], #2
	lsls	r2, r2, #1		@ N = 1 byte
	itt	mi
	ldrbmi	r3, [r1]
	strbmi	r3, [ip]
	bx	lr

.Lmemcpy_align:
	ldrb	r3, [r1], #1
	strb	r3, [ip], #1
	subs	r2, r2, #1
	tst	ip, #3
	bne	.Lmemcpy_align
	b	.Lmemcpy_aligned

.Lmemcpy_bytes:
	cbz	r2, .Lmemcpy_end
.Lmemcpy_byte:
	ldrb	r3, [r1], #1
	strb	r3, [ip], #1
	subs	r2, r2, #1
	bne	.Lmemcpy_byte
.Lmemcpy_end:
	bx	lr
	.size	memcpy, .-memcpy
	.section	.text.memmove,"ax",%progbits
	.align	1
	.global	memmove
	.syntax unified
	.thumb
	.thumb_func
	.type	memmove, %function
memmove:
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.syntax unified
	    subs  r3, r0, r1         
    cmp   r3, r2             
    bhs   memcpy             
    add   ip, r0, r2         
    add   r1, r2             
    cmp   r2, #8             
    bhs   4f                 
1:  cbz   r2, 3f             
2:  ldrb  r3, [r1, #-1]!     
    strb  r3, [ip, #-1]!     
    subs  r2, #1             
    bne   2b                 
3:  bx    lr                 
4:  tst   ip, #3             
    beq   5f                 
    ldrb  r3, [r1, #-1]!     
    strb  r3, [ip, #-1]!     
    subs  r2, #1             
    b     4b                 
5:  subs  r2, #4             
6:  ldr   r3, [r1, #-4]!     
    str   r3, [ip, #-4]!     
    subs  r2, #4             
    bhs   6b                 
    adds  r2, #4             
    b     1b                 

	.thumb
	.syntax unified
	.size	memmove, .-memmove
@ void* memset(void* dst, int c, size_t n)
@
@ Same rules as the C file: only single STR, destination aligned before the first word, nothing
@ outside of the buffer, no stack. Aligned buffers of 8 bytes and more run straight through.
@
@ r0 dst, stays the return value   r1 byte, later repeated in the whole word
@ r2 bytes left                    r3 next byte to write
	.section	.text.memset,"ax",%progbits
	.p2align	3
	.global	memset
	.syntax unified
	.thumb
	.thumb_func
	.type	memset, %function
memset:
	mov	r3, r0
	cmp	r2, #8
	blo	.Lmemset_bytes
	tst	r0, #3
	bne	.Lmemset_align
.Lmemset_aligned:
	bfi	r1, r1, #8, #8
	bfi	r1, r1, #16, #16
	subs.w	r2, r2, #16		@ wide, so that the loop starts at a multiple of 8
	blo	.Lmemset_tail
	@ 32 bytes per pass. With an odd number of 16 byte blocks, start in the middle.
	tst	r2, #16
	beq	.Lmemset_half
	.p2align	3
.Lmemset_loop:
	str	r1, [r3], #4
	str	r1, [r3], #4
	str	r1, [r3], #4
	str	r1, [r3], #4
.Lmemset_half:
	str	r1, [r3], #4
	str	r1, [r3], #4
	str	r1, [r3], #4
	str	r1, [r3], #4
	subs	r2, r2, #32
	bhs	.Lmemset_loop
.Lmemset_tail:
	@ r2 went below zero by a multiple of 16, so its lowest 4 bits are still the bytes left
	lsls	r2, r2, #29		@ C = 8 bytes, N = 4 bytes
	itt	cs
	strcs	r1, [r3], #4
	strcs	r1, [r3], #4
	it	mi
	strmi	r1, [r3], #4
	lsls	r2, r2, #2		@ C = 2 bytes, N = 1 byte
	it	cs
	strhcs	r1, [r3], #2
	it	mi
	strbmi	r1, [r3]
	bx	lr

.Lmemset_align:
	strb	r1, [r3], #1
	subs	r2, r2, #1
	tst	r3, #3
	bne	.Lmemset_align
	b	.Lmemset_aligned

.Lmemset_bytes:
	cbz	r2, .Lmemset_end
.Lmemset_byte:
	strb	r1, [r3], #1
	subs	r2, r2, #1
	bne	.Lmemset_byte
.Lmemset_end:
	bx	lr
	.size	memset, .-memset
@ size_t strlen(const char* s)
@
@ Looks at one aligned word at a time. An aligned word never crosses the end of a memory region,
@ so the bytes around the string are safe to read.
@
@ r0 s   r1 next word   r2 data   r3 bit 7 of every byte that is zero
	.section	.text.strlen,"ax",%progbits
	.p2align	3
	.global	strlen
	.syntax unified
	.thumb
	.thumb_func
	.type	strlen, %function
strlen:
	bic	r1, r0, #3
	ldr	r2, [r1], #4
	ands	r3, r0, #3
	beq	.Lstrlen_check
	@ Fill the bytes before the string with ones, so that they don't count as its end
	lsls	r3, r3, #3
	mov	ip, #-1
	lsl	ip, ip, r3
	orn	r2, r2, ip
	b	.Lstrlen_check
	.p2align	3
.Lstrlen_loop:
	ldr	r2, [r1], #4
.Lstrlen_check:
	@ The lowest bit that is set belongs to the first zero byte. Higher ones may be wrong.
	sub	r3, r2, #0x01010101
	bic	r3, r3, r2
	ands	r3, r3, #0x80808080
	beq	.Lstrlen_loop
	rbit	r3, r3
	clz	r3, r3			@ 7, 15, 23 or 31
	subs	r1, r1, r0
	subs	r1, r1, #4
	add	r0, r1, r3, lsr #3
	bx	lr
	.size	strlen, .-strlen
@ int memcmp(const void* a, const void* b, size_t n)
@
@ Whole words while at least 4 bytes are left, so nothing outside of the buffers is read.
@ Single LDR may be unaligned. Returns the difference of the first two bytes that differ, like
@ the version from the C library. No stack.
@
@ r0 a   r1 b   r2 bytes left   r3, r12 data
	.section	.text.memcmp,"ax",%progbits
	.p2align	3
	.global	memcmp
	.syntax unified
	.thumb
	.thumb_func
	.type	memcmp, %function
memcmp:
	subs	r2, r2, #4
	blo	.Lmemcmp_tail
.Lmemcmp_loop:
	ldr	r3, [r0], #4
	ldr	ip, [r1], #4
	cmp	r3, ip
	bne	.Lmemcmp_word
	subs	r2, r2, #4
	bhs	.Lmemcmp_loop
.Lmemcmp_tail:
	adds	r2, r2, #4
	beq	.Lmemcmp_equal
.Lmemcmp_byte:
	ldrb	r3, [r0], #1
	ldrb	ip, [r1], #1
	subs	r3, r3, ip
	bne	.Lmemcmp_end
	subs	r2, r2, #1
	bne	.Lmemcmp_byte
.Lmemcmp_equal:
	movs	r3, #0
.Lmemcmp_end:
	mov	r0, r3
	bx	lr

.Lmemcmp_word:
	@ Move the first byte that differs to the bottom of both words
	eor	r2, r3, ip
	rbit	r2, r2
	clz	r2, r2
	bic	r2, r2, #7
	lsrs	r3, r3, r2
	lsr	ip, ip, r2
	uxtb	r0, r3
	uxtb	ip, ip
	sub	r0, r0, ip
	bx	lr
	.size	memcmp, .-memcmp
