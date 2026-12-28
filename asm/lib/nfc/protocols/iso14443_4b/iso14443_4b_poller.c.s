@ Main firmware build of lib/nfc/protocols/iso14443_4b/iso14443_4b_poller.c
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
	.file	"iso14443_4b_poller.c"
	.text
	.section	.text.iso14443_4b_poller_get_data,"ax",%progbits
	.align	1
	.global	iso14443_4b_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_get_data, %function
iso14443_4b_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	iso14443_4b_poller_get_data, .-iso14443_4b_poller_get_data
	.section	.text.iso14443_4b_poller_handler_ready,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_handler_ready, %function
iso14443_4b_poller_handler_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	push	{r4}
	strb	r3, [r0, #28]
	ldrd	r4, r3, [r0, #48]
	adds	r0, r0, #36
	mov	ip, r4
	ldm	r0, {r0, r1, r2}
	ldr	r4, [sp], #4
	bx	ip
	.size	iso14443_4b_poller_handler_ready, .-iso14443_4b_poller_handler_ready
	.section	.text.iso14443_4b_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_set_callback, %function
iso14443_4b_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #48]
	bx	lr
	.size	iso14443_4b_poller_set_callback, .-iso14443_4b_poller_set_callback
	.section	.text.iso14443_4b_poller_handler_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_handler_error, %function
iso14443_4b_poller_handler_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	iso14443_3b_poller_halt
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	strb	r3, [r4, #24]
	add	r2, r4, #36
	ldrd	r5, r3, [r4, #48]
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #4]
	pop	{r3, r4, r5, pc}
	.size	iso14443_4b_poller_handler_error, .-iso14443_4b_poller_handler_error
	.section	.text.iso14443_4b_poller_handler_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_handler_idle, %function
iso14443_4b_poller_handler_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #8]
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r5, [r3]
	bl	iso14443_3b_poller_get_data
	mov	r1, r0
	mov	r0, r5
	bl	iso14443_3b_copy
	ldr	r0, [r4, #12]
	bl	iso14443_4_layer_reset
	movs	r3, #2
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	iso14443_4b_poller_handler_idle, .-iso14443_4b_poller_handler_idle
	.section	.text.iso14443_4b_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_free, %function
iso14443_4b_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	iso14443_4b_free
	ldr	r0, [r4, #12]
	bl	iso14443_4_layer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	ldr	r0, [r4, #20]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso14443_4b_poller_free, .-iso14443_4b_poller_free
	.section	.text.iso14443_4b_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_alloc, %function
iso14443_4b_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #56
	bl	malloc
	str	r5, [r0]
	mov	r4, r0
	bl	iso14443_4b_alloc
	str	r0, [r4, #8]
	bl	iso14443_4_layer_alloc
	str	r0, [r4, #12]
	mov	r0, #256
	bl	bit_buffer_alloc
	str	r0, [r4, #16]
	mov	r0, #256
	bl	bit_buffer_alloc
	add	r3, r4, #24
	str	r3, [r4, #32]
	movs	r3, #3
	strb	r3, [r4, #36]
	add	r3, r4, #28
	str	r0, [r4, #20]
	strd	r4, r3, [r4, #40]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	iso14443_4b_poller_alloc, .-iso14443_4b_poller_alloc
	.section	.text.iso14443_4b_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_run, %function
iso14443_4b_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L9
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r3, .L11
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	r3
.L9:
	cbnz	r3, .L10
	strb	r3, [r0, #28]
	ldrd	r4, r3, [r0, #48]
	adds	r0, r0, #36
	ldm	r0, {r0, r1, r2}
	mov	ip, r4
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	ip
.L10:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
.L12:
	.align	2
.L11:
	.word	iso14443_4b_poller_state_handler
	.size	iso14443_4b_poller_run, .-iso14443_4b_poller_run
	.section	.text.iso14443_4b_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_detect, %function
iso14443_4b_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldr	r3, [r3, #8]
	ldr	r0, [r4]
	ldr	r6, [r3]
	mov	r5, r2
	bl	iso14443_3b_poller_get_data
	mov	r1, r0
	mov	r0, r6
	bl	iso14443_3b_copy
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L14
	ldr	r3, [r4, #8]
	ldr	r0, [r3]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	iso14443_3b_supports_iso14443_4
.L14:
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	iso14443_4b_poller_detect, .-iso14443_4b_poller_detect
	.global	nfc_poller_iso14443_4b
	.section	.rodata.nfc_poller_iso14443_4b,"a"
	.align	2
	.type	nfc_poller_iso14443_4b, %object
	.size	nfc_poller_iso14443_4b, 24
nfc_poller_iso14443_4b:
	.word	iso14443_4b_poller_alloc
	.word	iso14443_4b_poller_free
	.word	iso14443_4b_poller_set_callback
	.word	iso14443_4b_poller_run
	.word	iso14443_4b_poller_detect
	.word	iso14443_4b_poller_get_data
	.section	.rodata.iso14443_4b_poller_state_handler,"a"
	.align	2
	.type	iso14443_4b_poller_state_handler, %object
	.size	iso14443_4b_poller_state_handler, 12
iso14443_4b_poller_state_handler:
	.word	iso14443_4b_poller_handler_idle
	.word	iso14443_4b_poller_handler_error
	.word	iso14443_4b_poller_handler_ready
