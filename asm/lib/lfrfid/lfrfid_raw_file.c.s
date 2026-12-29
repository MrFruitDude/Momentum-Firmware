@ Main firmware build of lib/lfrfid/lfrfid_raw_file.c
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
	.file	"lfrfid_raw_file.c"
	.text
	.section	.text.lfrfid_raw_file_alloc,"ax",%progbits
	.align	1
	.global	lfrfid_raw_file_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_file_alloc, %function
lfrfid_raw_file_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r0, #20
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	file_stream_alloc
	movs	r3, #0
	str	r0, [r4]
	str	r3, [r4, #8]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	lfrfid_raw_file_alloc, .-lfrfid_raw_file_alloc
	.section	.text.lfrfid_raw_file_free,"ax",%progbits
	.align	1
	.global	lfrfid_raw_file_free
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_file_free, %function
lfrfid_raw_file_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L4
	mov	ip, #2
	.syntax unified
	sukima41:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	ldr	r0, [r0, #8]
	cbz	r0, .L5
	bl	free
.L5:
	ldr	r0, [r4]
	bl	stream_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	lfrfid_raw_file_free, .-lfrfid_raw_file_free
	.section	.text.lfrfid_raw_file_open_write,"ax",%progbits
	.align	1
	.global	lfrfid_raw_file_open_write
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_file_open_write, %function
lfrfid_raw_file_open_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L10
.L12:
	mov	ip, #2
	.syntax unified
	sukima71:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	cmp	r1, #0
	beq	.L12
	pop	{r4, lr}
	ldr	r0, [r0]
	movs	r3, #16
	movs	r2, #3
	b	file_stream_open
	.size	lfrfid_raw_file_open_write, .-lfrfid_raw_file_open_write
	.section	.text.lfrfid_raw_file_open_read,"ax",%progbits
	.align	1
	.global	lfrfid_raw_file_open_read
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_file_open_read, %function
lfrfid_raw_file_open_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L14
.L16:
	mov	ip, #2
	.syntax unified
	sukima97:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	cmp	r1, #0
	beq	.L16
	movs	r3, #1
	pop	{r4, lr}
	ldr	r0, [r0]
	mov	r2, r3
	b	file_stream_open
	.size	lfrfid_raw_file_open_read, .-lfrfid_raw_file_open_read
	.section	.text.lfrfid_raw_file_write_header,"ax",%progbits
	.align	1
	.global	lfrfid_raw_file_write_header
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_file_write_header, %function
lfrfid_raw_file_write_header:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	cbnz	r0, .L18
	mov	ip, #2
	.syntax unified
	sukima122:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	ldr	r2, .L19
	str	r1, [sp, #20]
	movs	r3, #1
	strd	r2, r3, [sp, #4]
	add	r1, sp, #4
	movs	r2, #20
	ldr	r0, [r0]
	vstr.32	s0, [sp, #12]
	vstr.32	s1, [sp, #16]
	bl	stream_write
	sub	r1, r0, #20
	rsbs	r0, r1, #0
	adcs	r0, r0, r1
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
.L20:
	.align	2
.L19:
	.word	1279674706
	.size	lfrfid_raw_file_write_header, .-lfrfid_raw_file_write_header
	.section	.text.lfrfid_raw_file_write_buffer,"ax",%progbits
	.align	1
	.global	lfrfid_raw_file_write_buffer
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_file_write_buffer, %function
lfrfid_raw_file_write_buffer:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r1
	str	r2, [sp, #4]
	mov	r4, r0
	cbnz	r0, .L22
.L28:
	mov	ip, #2
	.syntax unified
	sukima172:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	cmp	r1, #0
	beq	.L28
	cmp	r2, #0
	beq	.L28
	movs	r2, #4
	ldr	r0, [r0]
	add	r1, sp, r2
	bl	stream_write
	cmp	r0, #4
	bne	.L26
	ldr	r2, [sp, #4]
	ldr	r0, [r4]
	mov	r1, r5
	bl	stream_write
	ldr	r3, [sp, #4]
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L25:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L26:
	movs	r0, #0
	b	.L25
	.size	lfrfid_raw_file_write_buffer, .-lfrfid_raw_file_write_buffer
	.section	.text.lfrfid_raw_file_read_header,"ax",%progbits
	.align	1
	.global	lfrfid_raw_file_read_header
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_file_read_header, %function
lfrfid_raw_file_read_header:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	sub	sp, sp, #28
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L30
.L38:
	mov	ip, #2
	.syntax unified
	sukima233:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	cmp	r1, #0
	beq	.L38
	cmp	r2, #0
	beq	.L38
	ldr	r0, [r0]
	movs	r2, #20
	add	r1, sp, #4
	bl	stream_read
	cmp	r0, #20
	bne	.L36
	ldr	r3, .L39
	ldr	r2, [sp, #4]
	cmp	r2, r3
	bne	.L36
	ldr	r5, [sp, #8]
	cmp	r5, #1
	bne	.L36
	ldr	r3, [sp, #12]	@ float
	str	r3, [r7]	@ float
	ldr	r0, [sp, #20]
	ldr	r3, [sp, #16]	@ float
	str	r3, [r6]	@ float
	str	r0, [r4, #4]
	bl	malloc
	movs	r3, #0
	strd	r3, r3, [r4, #12]
	str	r0, [r4, #8]
	mov	r0, r5
.L33:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L36:
	movs	r0, #0
	b	.L33
.L40:
	.align	2
.L39:
	.word	1279674706
	.size	lfrfid_raw_file_read_header, .-lfrfid_raw_file_read_header
	.section	.rodata.lfrfid_raw_file_read_pair.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"read pair: failed to read size\000"
.LC1:
	.ascii	"LfRfidRawFile\000"
@ Furi log format
.LC2:
	.ascii	"read pair: buffer size is too big\000"
@ Furi log format
.LC3:
	.ascii	"read pair: failed to read data\000"
@ Furi log format
.LC4:
	.ascii	"read pair: buffer is too small\000"
	.section	.text.lfrfid_raw_file_read_pair,"ax",%progbits
	.align	1
	.global	lfrfid_raw_file_read_pair
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_file_read_pair, %function
lfrfid_raw_file_read_pair:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L42
.L60:
	mov	ip, #2
	.syntax unified
	sukima310:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	cmp	r1, #0
	beq	.L60
	cmp	r2, #0
	beq	.L60
	ldrd	r3, r2, [r0, #12]
	cmp	r2, r3
	bcc	.L45
	ldr	r0, [r0]
	bl	stream_eof
	cbz	r0, .L47
	ldr	r0, [r4]
	movs	r2, #1
	movs	r1, #20
	bl	stream_seek
	cbz	r7, .L47
	movs	r3, #1
	strb	r3, [r7]
.L47:
	ldr	r0, [r4]
	movs	r2, #4
	add	r1, r4, #12
	bl	stream_read
	cmp	r0, #4
	beq	.L49
	ldr	r2, .L61
.L58:
	ldr	r1, .L61+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r0, #0
.L52:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L49:
	ldr	r2, [r4, #12]
	ldr	r3, [r4, #4]
	cmp	r2, r3
	bls	.L51
	ldr	r2, .L61+8
	b	.L58
.L51:
	ldr	r1, [r4, #8]
	ldr	r0, [r4]
	bl	stream_read
	ldr	r3, [r4, #12]
	cmp	r3, r0
	beq	.L53
	ldr	r2, .L61+12
	b	.L58
.L53:
	movs	r3, #0
	str	r3, [r4, #16]
.L45:
	ldrd	r1, r0, [r4, #12]
	ldr	r7, [r4, #8]
	movs	r3, #0
	str	r3, [sp, #12]
	add	r3, sp, #12
	str	r3, [sp]
	subs	r1, r1, r0
	mov	r3, r6
	mov	r2, r5
	add	r0, r0, r7
	bl	varint_pair_unpack
	cbz	r0, .L54
	ldr	r3, [r4, #16]
	ldr	r2, [sp, #12]
	add	r3, r3, r2
	str	r3, [r4, #16]
	b	.L52
.L54:
	ldr	r2, .L61+16
	b	.L58
.L62:
	.align	2
.L61:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	lfrfid_raw_file_read_pair, .-lfrfid_raw_file_read_pair
