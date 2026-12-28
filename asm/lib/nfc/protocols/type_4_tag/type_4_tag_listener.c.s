@ Main firmware build of lib/nfc/protocols/type_4_tag/type_4_tag_listener.c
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
	.file	"type_4_tag_listener.c"
	.text
	.section	.text.type_4_tag_listener_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_set_callback, %function
type_4_tag_listener_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #40]
	bx	lr
	.size	type_4_tag_listener_set_callback, .-type_4_tag_listener_set_callback
	.section	.text.type_4_tag_listener_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_get_data, %function
type_4_tag_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	type_4_tag_listener_get_data, .-type_4_tag_listener_get_data
	.section	.text.type_4_tag_listener_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_run, %function
type_4_tag_listener_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	mov	r3, r2
	ldr	r2, [r2, #4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	ldr	r6, [r2]
	cmp	r3, #1
	bne	.L4
	movs	r3, #0
	strb	r3, [r4, #8]
	movs	r0, #3
.L5:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L4:
	cbnz	r3, .L6
	strb	r3, [r4, #8]
.L7:
	movs	r0, #0
	b	.L5
.L6:
	cmp	r3, #2
	bne	.L7
	mov	r1, r6
	mov	r0, r4
	bl	type_4_tag_listener_handle_apdu
	cmp	r0, #9
	bne	.L7
	ldr	r5, [r4, #40]
	cmp	r5, #0
	beq	.L7
	movs	r3, #0
	strb	r3, [r4, #28]
	ldr	r3, [r4, #32]
	adds	r4, r4, #16
	str	r6, [r3]
	ldr	r3, [r4, #28]
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	ip
	.size	type_4_tag_listener_run, .-type_4_tag_listener_run
	.section	.text.type_4_tag_listener_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_free, %function
type_4_tag_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	type_4_tag_listener_free, .-type_4_tag_listener_free
	.section	.text.type_4_tag_listener_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_alloc, %function
type_4_tag_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #48
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	strd	r6, r5, [r0]
	movs	r0, #251
	bl	bit_buffer_alloc
	add	r3, r4, #36
	str	r3, [r4, #32]
	movs	r3, #13
	strb	r3, [r4, #16]
	add	r3, r4, #28
	str	r0, [r4, #12]
	str	r4, [r4, #20]
	str	r3, [r4, #24]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	type_4_tag_listener_alloc, .-type_4_tag_listener_alloc
	.global	nfc_listener_type_4_tag
	.section	.rodata.nfc_listener_type_4_tag,"a"
	.align	2
	.type	nfc_listener_type_4_tag, %object
	.size	nfc_listener_type_4_tag, 20
nfc_listener_type_4_tag:
	.word	type_4_tag_listener_alloc
	.word	type_4_tag_listener_free
	.word	type_4_tag_listener_set_callback
	.word	type_4_tag_listener_run
	.word	type_4_tag_listener_get_data
