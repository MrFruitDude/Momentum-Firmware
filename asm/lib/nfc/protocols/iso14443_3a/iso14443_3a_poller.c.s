@ Main firmware build of lib/nfc/protocols/iso14443_3a/iso14443_3a_poller.c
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
	.file	"iso14443_3a_poller.c"
	.text
	.section	.text.iso14443_3a_poller_get_data,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_get_data, %function
iso14443_3a_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #28]
	bx	lr
	.size	iso14443_3a_poller_get_data, .-iso14443_3a_poller_get_data
	.section	.text.iso14443_3a_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_set_callback, %function
iso14443_3a_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #64]
	bx	lr
	.size	iso14443_3a_poller_set_callback, .-iso14443_3a_poller_set_callback
	.section	.text.iso14443_3a_poller_free_new,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_free_new, %function
iso14443_3a_poller_free_new:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #32]
	bl	bit_buffer_free
	ldr	r0, [r4, #36]
	bl	bit_buffer_free
	ldr	r0, [r4, #28]
	bl	iso14443_3a_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso14443_3a_poller_free_new, .-iso14443_3a_poller_free_new
	.section	.text.iso14443_3a_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_alloc, %function
iso14443_3a_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #72
	bl	malloc
	mov	r4, r0
	str	r5, [r0]
	mov	r0, #512
	bl	bit_buffer_alloc
	str	r0, [r4, #32]
	mov	r0, #512
	bl	bit_buffer_alloc
	movs	r2, #0
	mov	r1, r2
	str	r0, [r4, #36]
	ldr	r0, [r4]
	bl	nfc_config
	ldr	r0, [r4]
	movw	r1, #5000
	bl	nfc_set_guard_time_us
	ldr	r0, [r4]
	movw	r1, #1620
	bl	nfc_set_fdt_poll_fc
	ldr	r0, [r4]
	movw	r1, #1100
	bl	nfc_set_fdt_poll_poll_us
	bl	iso14443_3a_alloc
	add	r3, r4, #60
	str	r3, [r4, #56]
	movs	r3, #0
	strb	r3, [r4, #40]
	add	r3, r4, #52
	str	r0, [r4, #28]
	strd	r4, r3, [r4, #44]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	iso14443_3a_poller_alloc, .-iso14443_3a_poller_alloc
	.section	.text.iso14443_3a_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_detect, %function
iso14443_3a_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L7
	movs	r1, #0
	bl	iso14443_3a_poller_activate
	clz	r0, r0
	lsrs	r0, r0, #5
.L6:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L7:
	movs	r0, #0
	b	.L6
	.size	iso14443_3a_poller_detect, .-iso14443_3a_poller_detect
	.section	.text.iso14443_3a_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_run, %function
iso14443_3a_poller_run:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #32
	add	r4, sp, #4
	stm	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L14
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #3
	add	r5, r4, #40
	beq	.L10
	movs	r2, #14
	movs	r1, #0
	add	r0, sp, #16
	bl	memset
	add	r1, sp, #16
	mov	r0, r4
	bl	iso14443_3a_poller_activate
	ldr	r6, [r4, #64]
	cbnz	r0, .L11
	movs	r3, #3
	strb	r3, [r4, #4]
	movs	r3, #1
	strb	r3, [r4, #52]
	strb	r0, [r4, #60]
.L15:
	ldm	r5, {r0, r1, r2}
	ldr	r3, [r4, #68]
	blx	r6
	mov	r5, r0
	b	.L13
.L11:
	movs	r3, #0
	strb	r3, [r4, #52]
	strb	r0, [r4, #60]
	ldr	r3, [r4, #68]
	ldm	r5, {r0, r1, r2}
	blx	r6
	mov	r5, r0
	movs	r0, #100
	bl	furi_delay_ms
.L13:
	cmp	r5, #1
	bne	.L9
	movs	r3, #0
	strb	r3, [r4, #4]
.L9:
	mov	r0, r5
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L10:
	movs	r3, #1
	strb	r3, [r4, #52]
	movs	r3, #0
	ldr	r6, [r4, #64]
	strb	r3, [r4, #60]
	b	.L15
.L14:
	movs	r5, #0
	b	.L9
	.size	iso14443_3a_poller_run, .-iso14443_3a_poller_run
	.global	nfc_poller_iso14443_3a
	.section	.rodata.nfc_poller_iso14443_3a,"a"
	.align	2
	.type	nfc_poller_iso14443_3a, %object
	.size	nfc_poller_iso14443_3a, 24
nfc_poller_iso14443_3a:
	.word	iso14443_3a_poller_alloc
	.word	iso14443_3a_poller_free_new
	.word	iso14443_3a_poller_set_callback
	.word	iso14443_3a_poller_run
	.word	iso14443_3a_poller_detect
	.word	iso14443_3a_poller_get_data
