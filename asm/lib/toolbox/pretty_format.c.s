@ Main firmware build of lib/toolbox/pretty_format.c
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
	.file	"pretty_format.c"
	.text
	.section	.rodata.pretty_format_bytes_hex_canonical.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%c%c\000"
.LC1:
	.ascii	"%c\000"
.LC2:
	.ascii	"%02X \000"
.LC3:
	.ascii	"   \000"
.LC4:
	.ascii	"\012(Data is too big. Showing only the first %zu by"
	.ascii	"tes.)\000"
	.section	.text.pretty_format_bytes_hex_canonical,"ax",%progbits
	.align	1
	.global	pretty_format_bytes_hex_canonical
	.syntax unified
	.thumb
	.thumb_func
	.type	pretty_format_bytes_hex_canonical, %function
pretty_format_bytes_hex_canonical:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r5, r0
	ldr	r4, [sp, #56]
	str	r1, [sp, #4]
	mov	r8, r2
	str	r3, [sp, #8]
	cbnz	r3, .L2
	mov	ip, #2
	.syntax unified
	sukima16:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r4, #256
	bhi	.L3
	ldr	r2, [sp, #4]
	ldr	r3, [sp, #4]
	udiv	r3, r4, r3
	mls	r6, r2, r3, r4
	cbz	r6, .L19
	mov	r9, #0
	adds	r3, r3, #1
	mov	r6, r9
.L4:
	add	r6, r6, r3
	mov	r0, r8
	cmp	r8, #0
	beq	.L5
	bl	strlen
.L5:
	ldr	r3, [sp, #4]
	add	r0, r0, r3, lsl #2
	add	r10, r0, #2
	mov	r0, r5
	bl	furi_string_size
	mla	r1, r10, r6, r0
	mov	r0, r5
	bl	furi_string_reserve
	movs	r6, #0
.L6:
	cmp	r6, r4
	bcc	.L17
	cmp	r9, #0
	beq	.L1
	ldr	r1, .L30
	mov	r2, r4
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_cat_printf
.L3:
	ldr	r2, [sp, #4]
	ldr	r3, [sp, #4]
	mov	r4, #256
	udiv	r3, r4, r3
	muls	r2, r3, r2
	cmp	r2, r4
	beq	.L20
	adds	r3, r3, #1
.L20:
	mov	r9, #1
	movs	r6, #2
	b	.L4
.L19:
	mov	r9, r6
	b	.L4
.L17:
	cmp	r8, #0
	beq	.L7
	mov	r1, r8
	mov	r0, r5
	bl	furi_string_cat_str
.L7:
	ldr	r3, [sp, #4]
	add	fp, r6, r3
	cmp	fp, r4
	mov	r10, fp
	mov	r3, r6
	it	cs
	movcs	r10, r4
.L8:
	cmp	r3, r10
	bcc	.L9
	cmp	fp, r10
	bhi	.L22
.L12:
	movs	r1, #124
	mov	r0, r5
	bl	furi_string_push_back
	add	r3, r10, #-1
	str	r3, [sp, #12]
.L11:
	cmp	r6, r10
	bcc	.L16
	mov	r6, fp
	b	.L6
.L9:
	ldr	r2, [sp, #8]
	ldr	r1, .L30+4
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	str	r3, [sp, #12]
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r3, [sp, #12]
	adds	r3, r3, #1
	b	.L8
.L22:
	ldr	r1, .L30+8
	mov	r3, r10
.L10:
	mov	r0, r5
	str	r3, [sp, #12]
	bl	furi_string_cat_printf
	ldr	r3, [sp, #12]
	ldr	r1, .L30+8
	adds	r3, r3, #1
	cmp	fp, r3
	bne	.L10
	b	.L12
.L16:
	ldr	r3, [sp, #8]
	ldr	r0, .L30+12
	ldrb	r2, [r3, r6]	@ zero_extendqisi2
	ldr	r7, .L30+16
	sub	r3, r2, #32
	cmp	r3, #94
	add	r1, r4, #-1
	ldr	r3, [sp, #12]
	it	hi
	movhi	r2, #46
	cmp	r1, r6
	it	ls
	movls	r0, r7
	cmp	r3, r6
	ite	hi
	movhi	r3, #32
	movls	r3, #10
	mov	r1, r0
	mov	r0, r5
	bl	furi_string_cat_printf
	adds	r6, r6, #1
	b	.L11
.L1:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L31:
	.align	2
.L30:
	.word	.LC4
	.word	.LC2
	.word	.LC3
	.word	.LC0
	.word	.LC1
	.size	pretty_format_bytes_hex_canonical, .-pretty_format_bytes_hex_canonical
