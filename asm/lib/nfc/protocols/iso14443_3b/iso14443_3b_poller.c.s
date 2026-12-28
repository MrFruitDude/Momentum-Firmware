@ Main firmware build of lib/nfc/protocols/iso14443_3b/iso14443_3b_poller.c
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
	.file	"iso14443_3b_poller.c"
	.text
	.section	.text.iso14443_3b_poller_get_data,"ax",%progbits
	.align	1
	.global	iso14443_3b_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_get_data, %function
iso14443_3b_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	iso14443_3b_poller_get_data, .-iso14443_3b_poller_get_data
	.section	.text.iso14443_3b_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_set_callback, %function
iso14443_3b_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #44]
	bx	lr
	.size	iso14443_3b_poller_set_callback, .-iso14443_3b_poller_set_callback
	.section	.text.iso14443_3b_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_free, %function
iso14443_3b_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	ldr	r0, [r4, #8]
	bl	iso14443_3b_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso14443_3b_poller_free, .-iso14443_3b_poller_free
	.section	.text.iso14443_3b_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_alloc, %function
iso14443_3b_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #52
	bl	malloc
	mov	r4, r0
	str	r5, [r0]
	mov	r0, #256
	bl	bit_buffer_alloc
	str	r0, [r4, #12]
	mov	r0, #256
	bl	bit_buffer_alloc
	movs	r2, #1
	str	r0, [r4, #16]
	movs	r1, #0
	ldr	r0, [r4]
	bl	nfc_config
	ldr	r0, [r4]
	movw	r1, #5000
	bl	nfc_set_guard_time_us
	ldr	r0, [r4]
	movw	r1, #9000
	bl	nfc_set_fdt_poll_fc
	ldr	r0, [r4]
	mov	r1, #1280
	bl	nfc_set_fdt_poll_poll_us
	bl	iso14443_3b_alloc
	add	r3, r4, #40
	str	r3, [r4, #36]
	movs	r3, #1
	strb	r3, [r4, #20]
	add	r3, r4, #32
	str	r0, [r4, #8]
	strd	r4, r3, [r4, #24]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	iso14443_3b_poller_alloc, .-iso14443_3b_poller_alloc
	.section	.text.iso14443_3b_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_detect, %function
iso14443_3b_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L7
	ldr	r1, [r0, #8]
	bl	iso14443_3b_poller_activate
	clz	r0, r0
	lsrs	r0, r0, #5
.L6:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L7:
	movs	r0, #0
	b	.L6
	.size	iso14443_3b_poller_detect, .-iso14443_3b_poller_detect
	.section	.text.iso14443_3b_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_run, %function
iso14443_3b_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L12
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #5
	add	r5, r4, #20
	beq	.L10
	ldr	r1, [r4, #8]
	mov	r0, r4
	bl	iso14443_3b_poller_activate
	ldr	r6, [r4, #44]
	cbnz	r0, .L11
	movs	r3, #1
	strb	r3, [r4, #32]
	strb	r0, [r4, #40]
.L13:
	ldm	r5, {r0, r1, r2}
	ldr	r3, [r4, #48]
	mov	ip, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	ip
.L11:
	movs	r3, #0
	strb	r3, [r4, #32]
	strb	r0, [r4, #40]
	ldr	r3, [r4, #48]
	ldm	r5, {r0, r1, r2}
	blx	r6
	mov	r4, r0
	movs	r0, #100
	bl	furi_delay_ms
.L9:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L10:
	movs	r3, #1
	strb	r3, [r4, #32]
	movs	r3, #0
	ldr	r6, [r4, #44]
	strb	r3, [r4, #40]
	b	.L13
.L12:
	movs	r4, #0
	b	.L9
	.size	iso14443_3b_poller_run, .-iso14443_3b_poller_run
	.global	nfc_poller_iso14443_3b
	.section	.rodata.nfc_poller_iso14443_3b,"a"
	.align	2
	.type	nfc_poller_iso14443_3b, %object
	.size	nfc_poller_iso14443_3b, 24
nfc_poller_iso14443_3b:
	.word	iso14443_3b_poller_alloc
	.word	iso14443_3b_poller_free
	.word	iso14443_3b_poller_set_callback
	.word	iso14443_3b_poller_run
	.word	iso14443_3b_poller_detect
	.word	iso14443_3b_poller_get_data
