@ Main firmware build of lib/mjs/mjs_bcode.c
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
	.file	"mjs_bcode.c"
	.text
	.section	.text.add_lineno_map_item,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	add_lineno_map_item, %function
add_lineno_map_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r2, [r0, #12]
	cmp	r2, r3
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	bge	.L1
	ldrd	r3, r7, [r0, #52]
	subs	r7, r7, r3
	asr	r8, r7, #31
	mov	r1, r8
	mov	r0, r7
	bl	cs_varint_llen
	mov	r5, r0
	ldr	r0, [r4, #12]
	asrs	r1, r0, #31
	bl	cs_varint_llen
	ldr	r3, [r4, #28]
	adds	r1, r5, r0
	mov	r6, r0
	add	r1, r1, r3
	add	r0, r4, #20
	bl	mbuf_resize
	ldrd	r1, r2, [r4, #20]
	mov	r3, r5
	add	r2, r2, r1
	mov	r0, r7
	mov	r1, r8
	bl	cs_varint_encode
	ldr	r3, [r4, #24]
	ldr	r2, [r4, #20]
	ldr	r0, [r4, #12]
	add	r5, r5, r3
	str	r5, [r4, #24]
	mov	r3, r6
	add	r2, r2, r5
	asrs	r1, r0, #31
	bl	cs_varint_encode
	ldr	r3, [r4, #24]
	add	r3, r3, r6
	str	r3, [r4, #24]
	ldr	r3, [r4, #12]
	str	r3, [r4, #16]
.L1:
	pop	{r4, r5, r6, r7, r8, pc}
	.size	add_lineno_map_item, .-add_lineno_map_item
	.section	.text.emit_byte,"ax",%progbits
	.align	1
	.global	emit_byte
	.syntax unified
	.thumb
	.thumb_func
	.type	emit_byte, %function
emit_byte:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	strb	r1, [sp, #7]
	bl	add_lineno_map_item
	ldr	r1, [r4, #56]
	ldr	r0, [r4, #48]
	movs	r3, #1
	add	r2, sp, #7
	bl	mbuf_insert
	ldr	r3, [r4, #56]
	adds	r3, r3, #1
	str	r3, [r4, #56]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	emit_byte, .-emit_byte
	.section	.text.emit_int,"ax",%progbits
	.align	1
	.global	emit_int
	.syntax unified
	.thumb
	.thumb_func
	.type	emit_int, %function
emit_int:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r1, r3
	mov	r4, r0
	ldr	r8, [r0, #48]
	mov	r0, r2
	mov	r7, r2
	mov	r6, r3
	bl	cs_varint_llen
	mov	r5, r0
	mov	r0, r4
	bl	add_lineno_map_item
	ldr	r1, [r4, #56]
	mov	r3, r5
	movs	r2, #0
	mov	r0, r8
	bl	mbuf_insert
	ldr	r1, [r8]
	ldr	r2, [r4, #56]
	mov	r3, r5
	add	r2, r2, r1
	mov	r0, r7
	mov	r1, r6
	bl	cs_varint_encode
	ldr	r3, [r4, #56]
	add	r3, r3, r5
	str	r3, [r4, #56]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	emit_int, .-emit_int
	.section	.text.emit_str,"ax",%progbits
	.align	1
	.global	emit_str
	.syntax unified
	.thumb
	.thumb_func
	.type	emit_str, %function
emit_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r10, #0
	mov	r4, r0
	ldr	r8, [r0, #48]
	mov	r7, r1
	mov	r0, r2
	mov	r1, r10
	mov	r6, r2
	bl	cs_varint_llen
	mov	r5, r0
	add	r9, r6, r5
	mov	r0, r4
	bl	add_lineno_map_item
	ldr	r1, [r4, #56]
	mov	r3, r9
	mov	r2, r10
	mov	r0, r8
	bl	mbuf_insert
	ldr	r1, [r8]
	ldr	r2, [r4, #56]
	mov	r3, r5
	add	r2, r2, r1
	mov	r0, r6
	mov	r1, r10
	bl	cs_varint_encode
	ldr	r3, [r4, #56]
	ldr	r0, [r8]
	add	r5, r5, r3
	mov	r2, r6
	mov	r1, r7
	add	r0, r0, r5
	bl	memcpy
	ldr	r2, [r4, #56]
	add	r2, r2, r9
	str	r2, [r4, #56]
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	emit_str, .-emit_str
	.section	.text.mjs_bcode_insert_offset,"ax",%progbits
	.align	1
	.global	mjs_bcode_insert_offset
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_bcode_insert_offset, %function
mjs_bcode_insert_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r0
	mov	r4, r1
	mov	r0, r3
	movs	r1, #0
	mov	r5, r2
	mov	r9, r3
	bl	cs_varint_llen
	subs	r6, r0, #1
	cmp	r6, #0
	mov	r7, r0
	ble	.L7
	ldr	r1, [r4, #8]
	mov	r0, r4
	add	r1, r1, r6
	bl	mbuf_resize
.L7:
	ldrd	r3, r2, [r4]
	adds	r1, r5, #1
	subs	r2, r2, r5
	adds	r0, r7, r5
	add	r1, r1, r3
	subs	r2, r2, #1
	add	r0, r0, r3
	bl	memmove
	ldr	r3, [r4, #4]
	ldr	r2, [r4]
	add	r3, r3, r6
	str	r3, [r4, #4]
	add	r2, r2, r5
	mov	r3, r7
	mov	r0, r9
	movs	r1, #0
	bl	cs_varint_encode
	ldr	r3, [r8, #56]
	cmp	r3, r5
	itt	ge
	addge	r3, r3, r6
	strge	r3, [r8, #56]
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	mjs_bcode_insert_offset, .-mjs_bcode_insert_offset
	.section	.text.mjs_bcode_part_add,"ax",%progbits
	.align	1
	.global	mjs_bcode_part_add
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_bcode_part_add, %function
mjs_bcode_part_add:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #16
	adds	r0, r0, #12
	b	mbuf_append
	.size	mjs_bcode_part_add, .-mjs_bcode_part_add
	.section	.text.mjs_bcode_part_get,"ax",%progbits
	.align	1
	.global	mjs_bcode_part_get
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_bcode_part_get, %function
mjs_bcode_part_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	add	r0, r0, r1, lsl #4
	bx	lr
	.size	mjs_bcode_part_get, .-mjs_bcode_part_get
	.section	.text.mjs_bcode_part_get_by_offset,"ax",%progbits
	.align	1
	.global	mjs_bcode_part_get_by_offset
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_bcode_part_get_by_offset, %function
mjs_bcode_part_get_by_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, r5, r6, lr}
	lsrs	r4, r3, #4
	ldr	r3, [r0, #24]
	cmp	r3, r1
	mov	r2, r0
	mov	r0, #0
	bls	.L11
	mov	r3, r0
.L13:
	cmp	r3, r4
	blt	.L14
.L11:
	pop	{r4, r5, r6, pc}
.L14:
	ldr	r6, [r2, #12]
	lsls	r5, r3, #4
	add	r0, r6, r3, lsl #4
	ldr	r5, [r6, r5]
	ldr	r6, [r0, #8]
	add	r5, r5, r6
	cmp	r5, r1
	bhi	.L11
	adds	r3, r3, #1
	b	.L13
	.size	mjs_bcode_part_get_by_offset, .-mjs_bcode_part_get_by_offset
	.section	.text.mjs_bcode_parts_cnt,"ax",%progbits
	.align	1
	.global	mjs_bcode_parts_cnt
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_bcode_parts_cnt, %function
mjs_bcode_parts_cnt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	lsrs	r0, r0, #4
	bx	lr
	.size	mjs_bcode_parts_cnt, .-mjs_bcode_parts_cnt
	.section	.text.mjs_bcode_commit,"ax",%progbits
	.align	1
	.global	mjs_bcode_commit
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_bcode_commit, %function
mjs_bcode_commit:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	mov	r0, r4
	bl	mbuf_trim
	ldr	r3, [r4]
	str	r3, [sp, #4]
	mov	r0, r4
	ldr	r3, [r4, #4]
	str	r3, [sp, #8]
	movs	r1, #0
	bl	mbuf_init
	ldr	r3, [r4, #24]
	str	r3, [sp]
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	movs	r2, #10
	bfi	r3, r2, #0, #4
	mov	r1, sp
	mov	r0, r4
	strb	r3, [sp, #12]
	bl	mjs_bcode_part_add
	ldr	r3, [r4, #24]
	ldr	r2, [sp, #8]
	add	r3, r3, r2
	str	r3, [r4, #24]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	mjs_bcode_commit, .-mjs_bcode_commit
