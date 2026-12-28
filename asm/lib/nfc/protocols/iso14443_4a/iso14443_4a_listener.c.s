@ Main firmware build of lib/nfc/protocols/iso14443_4a/iso14443_4a_listener.c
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
	.file	"iso14443_4a_listener.c"
	.text
	.section	.text.iso14443_4a_listener_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_listener_set_callback, %function
iso14443_4a_listener_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #48]
	bx	lr
	.size	iso14443_4a_listener_set_callback, .-iso14443_4a_listener_set_callback
	.section	.text.iso14443_4a_listener_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_listener_get_data, %function
iso14443_4a_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	iso14443_4a_listener_get_data, .-iso14443_4a_listener_get_data
	.section	.text.iso14443_4a_listener_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_listener_free, %function
iso14443_4a_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	iso14443_4_layer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	ldr	r0, [r4, #20]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso14443_4a_listener_free, .-iso14443_4a_listener_free
	.section	.text.iso14443_4a_listener_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_listener_alloc, %function
iso14443_4a_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #56
	mov	r5, r1
	bl	malloc
	strd	r6, r5, [r0]
	mov	r4, r0
	bl	iso14443_4_layer_alloc
	str	r0, [r4, #8]
	mov	r0, #256
	bl	bit_buffer_alloc
	str	r0, [r4, #16]
	mov	r0, #256
	bl	bit_buffer_alloc
	add	r3, r4, #44
	str	r3, [r4, #40]
	movs	r3, #2
	strb	r3, [r4, #24]
	add	r3, r4, #36
	str	r0, [r4, #20]
	str	r4, [r4, #28]
	str	r3, [r4, #32]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	iso14443_4a_listener_alloc, .-iso14443_4a_listener_alloc
	.section	.text.iso14443_4a_listener_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_listener_run, %function
iso14443_4a_listener_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldr	r3, [r2, #4]
	ldr	r5, [r3]
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r6, r2
	bne	.L6
	ldrb	r6, [r4, #12]	@ zero_extendqisi2
	cbnz	r6, .L7
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	bne	.L9
	mov	r1, r6
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r0, #224
	bne	.L9
	ldr	r1, [r4, #4]
	mov	r0, r4
	adds	r1, r1, #4
	bl	iso14443_4a_listener_send_ats
	cbnz	r0, .L9
	movs	r6, #1
	ldr	r0, [r4, #4]
	strb	r6, [r4, #12]
	mov	r1, r6
	bl	iso14443_4a_supports_frame_option
	cbz	r0, .L11
	mov	r1, r6
	mov	r0, r5
	bl	bit_buffer_get_byte
	and	r1, r0, #15
	ldr	r0, [r4, #8]
	bl	iso14443_4_layer_set_cid
.L11:
	movs	r1, #0
	ldr	r0, [r4, #4]
	ldr	r5, [r4, #8]
	bl	iso14443_4a_supports_frame_option
	mov	r1, r0
	mov	r0, r5
	bl	iso14443_4_layer_set_nad_supported
.L9:
	movs	r0, #0
.L12:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L7:
	ldr	r2, [r4, #16]
	ldr	r0, [r4, #8]
	mov	r1, r5
	bl	iso14443_4_layer_decode_command
	lsls	r2, r0, #29
	mov	r5, r0
	bpl	.L13
	ldr	r1, [r4, #16]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
.L13:
	ands	r0, r5, #8
	beq	.L14
	movs	r7, #0
	ldr	r0, [r4, #8]
	strb	r7, [r4, #12]
	bl	iso14443_4_layer_reset
	ldr	r6, [r4, #48]
	cbnz	r6, .L15
.L16:
	movs	r0, #3
.L14:
	lsls	r3, r5, #30
	bpl	.L12
	movs	r3, #2
	strb	r3, [r4, #36]
	ldr	r5, [r4, #48]
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #16]
	str	r2, [r3]
	cmp	r5, #0
	beq	.L12
.L34:
	ldr	r3, [r4, #52]
	adds	r4, r4, #24
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	ip
.L15:
	strb	r7, [r4, #36]
	add	r2, r4, #24
	ldm	r2, {r0, r1, r2}
	ldr	r3, [r4, #52]
	blx	r6
	b	.L16
.L6:
	cmp	r3, #1
	bhi	.L9
	movs	r3, #0
	strb	r3, [r4, #12]
	ldr	r0, [r4, #8]
	bl	iso14443_4_layer_reset
	ldrb	r3, [r6]	@ zero_extendqisi2
	ldr	r5, [r4, #48]
	subs	r3, r3, #1
	it	ne
	movne	r3, #1
	strb	r3, [r4, #36]
	cmp	r5, #0
	bne	.L34
	b	.L9
	.size	iso14443_4a_listener_run, .-iso14443_4a_listener_run
	.global	nfc_listener_iso14443_4a
	.section	.rodata.nfc_listener_iso14443_4a,"a"
	.align	2
	.type	nfc_listener_iso14443_4a, %object
	.size	nfc_listener_iso14443_4a, 20
nfc_listener_iso14443_4a:
	.word	iso14443_4a_listener_alloc
	.word	iso14443_4a_listener_free
	.word	iso14443_4a_listener_set_callback
	.word	iso14443_4a_listener_run
	.word	iso14443_4a_listener_get_data
