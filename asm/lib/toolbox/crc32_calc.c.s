@ Main firmware build of lib/toolbox/crc32_calc.c
@ hand-written: -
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
	.file	"crc32_calc.c"
	.text
	.section	.text.crc32_calc_buffer,"ax",%progbits
	.align	1
	.global	crc32_calc_buffer
	.syntax unified
	.thumb
	.thumb_func
	.type	crc32_calc_buffer, %function
crc32_calc_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L4
	mvns	r0, r0
	add	r2, r2, r1
.L2:
	cmp	r1, r2
	bne	.L3
	mvns	r0, r0
	pop	{r4, r5, pc}
.L3:
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	eor	r4, r3, r0
	and	r4, r4, #15
	ldr	r4, [r5, r4, lsl #2]
	eor	r0, r4, r0, lsr #4
	eor	r3, r0, r3, lsr #4
	and	r3, r3, #15
	ldr	r3, [r5, r3, lsl #2]
	eor	r0, r3, r0, lsr #4
	b	.L2
.L5:
	.align	2
.L4:
	.word	rtable.0
	.size	crc32_calc_buffer, .-crc32_calc_buffer
	.section	.text.crc32_calc_file,"ax",%progbits
	.align	1
	.global	crc32_calc_file
	.syntax unified
	.thumb
	.thumb_func
	.type	crc32_calc_file, %function
crc32_calc_file:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	mov	r9, r1
	mov	r10, r2
	bl	storage_file_is_open
	cbnz	r0, .L7
.L8:
	mov	ip, #2
	.syntax unified
	sukima62:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	movs	r2, #1
	movs	r1, #0
	mov	r0, r7
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L8
	mov	r0, #512
	bl	malloc
	mov	r6, r0
	mov	r0, r7
	bl	storage_file_size
	movs	r4, #0
	mov	r8, r0
	mov	r5, r4
	mov	fp, #100
.L9:
	cmp	r4, r8
	bcc	.L12
.L13:
	mov	r0, r6
	bl	free
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L12:
	mov	r2, #512
	mov	r1, r6
	mov	r0, r7
	bl	storage_file_read
	mov	r2, r0
	cmp	r0, #0
	beq	.L13
	add	r4, r4, r0
	cmp	r9, #0
	beq	.L11
	ubfx	r3, r4, #0, #9
	cbnz	r3, .L11
	str	r0, [sp, #4]
	mov	r1, r10
	mul	r0, fp, r4
	udiv	r0, r0, r8
	uxtb	r0, r0
	blx	r9
	ldr	r2, [sp, #4]
.L11:
	mov	r0, r5
	mov	r1, r6
	bl	crc32_calc_buffer
	mov	r5, r0
	b	.L9
	.size	crc32_calc_file, .-crc32_calc_file
	.section	.rodata.rtable.0,"a"
	.align	2
	.type	rtable.0, %object
	.size	rtable.0, 64
rtable.0:
	.word	0
	.word	498536548
	.word	997073096
	.word	651767980
	.word	1994146192
	.word	1802195444
	.word	1303535960
	.word	1342533948
	.word	-306674912
	.word	-267414716
	.word	-690576408
	.word	-882789492
	.word	-1687895376
	.word	-2032938284
	.word	-1609899400
	.word	-1111625188
