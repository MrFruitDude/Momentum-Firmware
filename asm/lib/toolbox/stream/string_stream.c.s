@ Main firmware build of lib/toolbox/stream/string_stream.c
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
	.file	"string_stream.c"
	.text
	.section	.text.string_stream_tell,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_tell, %function
string_stream_tell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	string_stream_tell, .-string_stream_tell
	.section	.text.string_stream_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_size, %function
string_stream_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	b	furi_string_size
	.size	string_stream_size, .-string_stream_size
	.section	.text.string_stream_eof,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_eof, %function
string_stream_eof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0, #8]
	bl	string_stream_size
	cmp	r0, r4
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	pop	{r4, pc}
	.size	string_stream_eof, .-string_stream_eof
	.section	.text.string_stream_seek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_seek, %function
string_stream_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #4]
	beq	.L5
	cmp	r2, #2
	beq	.L6
	cbnz	r2, .L8
	ldr	r3, [r4, #8]
	adds	r3, r3, r1
	bmi	.L9
	str	r3, [r4, #8]
	b	.L8
.L5:
	cmp	r1, #0
	blt	.L9
.L12:
	str	r5, [r4, #8]
.L8:
	movs	r5, #1
.L10:
	ldrd	r0, r6, [r4, #4]
	bl	furi_string_size
	subs	r3, r6, r0
	cmp	r3, #0
	ble	.L11
	ldr	r3, [r4, #8]
	subs	r3, r3, r6
	add	r0, r0, r3
	str	r0, [r4, #8]
	movs	r5, #0
.L11:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L9:
	movs	r5, #0
	str	r5, [r4, #8]
	b	.L10
.L6:
	bl	furi_string_size
	cmn	r0, r5
	bmi	.L9
	ldr	r0, [r4, #4]
	bl	furi_string_size
	add	r5, r5, r0
	b	.L12
	.size	string_stream_seek, .-string_stream_seek
	.section	.text.string_stream_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_read, %function
string_stream_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0, #4]
	mov	r6, r1
	mov	r8, r2
	bl	furi_string_get_cstr
	mov	r7, r0
	mov	r0, r5
	bl	string_stream_eof
	mov	r4, r0
	cbnz	r0, .L16
.L15:
	cmp	r4, r8
	beq	.L13
	ldr	r3, [r5, #8]
	ldrb	r3, [r7, r3]	@ zero_extendqisi2
	strb	r3, [r6, r4]
	movs	r2, #0
	movs	r1, #1
	mov	r0, r5
	bl	string_stream_seek
	mov	r0, r5
	adds	r4, r4, #1
	bl	string_stream_eof
	cmp	r0, #0
	beq	.L15
.L13:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L16:
	movs	r4, #0
	b	.L13
	.size	string_stream_read, .-string_stream_read
	.section	.text.string_stream_clean,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_clean, %function
string_stream_clean:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #8]
	ldr	r0, [r0, #4]
	b	furi_string_reset
	.size	string_stream_clean, .-string_stream_clean
	.section	.text.string_stream_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_free, %function
string_stream_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	string_stream_free, .-string_stream_free
	.section	.rodata.string_stream_delete_and_insert.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\000"
	.section	.text.string_stream_delete_and_insert,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_delete_and_insert, %function
string_stream_delete_and_insert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r7, r3
	mov	r6, r1
	cbz	r1, .L24
	bl	string_stream_size
	ldr	r1, [r4, #8]
	subs	r2, r0, r1
	cmp	r2, r6
	it	cs
	movcs	r2, r6
	cbz	r2, .L24
	ldr	r3, .L31
	ldr	r0, [r4, #4]
	bl	furi_string_replace_at
.L24:
	cbz	r5, .L27
	ldr	r0, [r4, #4]
	bl	furi_string_get_cstr
	ldr	r3, [r4, #8]
	add	r0, r0, r3
	bl	furi_string_alloc_set_str
	mov	r6, r0
	ldrd	r0, r1, [r4, #4]
	bl	furi_string_left
	mov	r1, r7
	mov	r0, r4
	blx	r5
	mov	r1, r6
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl	furi_string_cat
	mov	r0, r6
	bl	furi_string_free
.L26:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L27:
	movs	r5, #1
	b	.L26
.L32:
	.align	2
.L31:
	.word	.LC0
	.size	string_stream_delete_and_insert, .-string_stream_delete_and_insert
	.section	.text.string_stream_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_write, %function
string_stream_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	add	r8, r1, r2
.L34:
	cmp	r5, r8
	bne	.L37
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L37:
	mov	r0, r4
	ldrb	r7, [r5], #1	@ zero_extendqisi2
	bl	string_stream_eof
	cbz	r0, .L35
	ldr	r0, [r4, #4]
	mov	r1, r7
	bl	furi_string_push_back
.L36:
	ldr	r3, [r4, #8]
	adds	r3, r3, #1
	str	r3, [r4, #8]
	b	.L34
.L35:
	ldrd	r0, r1, [r4, #4]
	mov	r2, r7
	bl	furi_string_set_char
	b	.L36
	.size	string_stream_write, .-string_stream_write
	.section	.text.string_stream_alloc,"ax",%progbits
	.align	1
	.global	string_stream_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	string_stream_alloc, %function
string_stream_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #12
	bl	malloc
	mov	r4, r0
	bl	furi_string_alloc
	movs	r3, #0
	str	r3, [r4, #8]
	ldr	r3, .L39
	str	r0, [r4, #4]
	str	r3, [r4]
	mov	r0, r4
	pop	{r4, pc}
.L40:
	.align	2
.L39:
	.word	string_stream_vtable
	.size	string_stream_alloc, .-string_stream_alloc
	.global	string_stream_vtable
	.section	.rodata.string_stream_vtable,"a"
	.align	2
	.type	string_stream_vtable, %object
	.size	string_stream_vtable, 36
string_stream_vtable:
	.word	string_stream_free
	.word	string_stream_eof
	.word	string_stream_clean
	.word	string_stream_seek
	.word	string_stream_tell
	.word	string_stream_size
	.word	string_stream_write
	.word	string_stream_read
	.word	string_stream_delete_and_insert
