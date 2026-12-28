@ Main firmware build of lib/digital_signal/presets/nfc/iso14443_3a_signal.c
@ hand-written: -
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 23, 1
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"iso14443_3a_signal.c"
	.text
	.section	.text.iso14443_3a_signal_alloc,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso14443_3a_signal_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_signal_alloc, %function
iso14443_3a_signal_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	movs	r0, #12
	bl	malloc
	mov	r1, r4
	mov	r6, r0
	movs	r0, #168
	bl	digital_sequence_alloc
	mov	r8, r6
	str	r0, [r6]
	movs	r7, #0
.L5:
	movs	r0, #10
	bl	digital_signal_alloc
	mov	r1, r7
	str	r0, [r8, #4]!
	mov	r5, r0
	bl	digital_signal_set_start_level
	cbz	r7, .L2
	movs	r7, #7
.L3:
	movw	r1, #58992
	mov	r0, r5
	bl	digital_signal_add_period
	subs	r7, r7, #1
	bne	.L3
	mov	r0, r5
	ldr	r1, .L12
	bl	digital_signal_add_period
	ldrd	r8, r2, [r6]
	mov	r1, r7
	mov	r0, r8
	bl	digital_sequence_register_signal
	mov	r0, r8
	ldr	r2, [r6, #8]
	movs	r1, #1
	bl	digital_sequence_register_signal
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L2:
	ldr	r1, .L12+4
	mov	r0, r5
	bl	digital_signal_add_period
	movs	r4, #8
	movs	r7, #1
.L4:
	movw	r1, #58992
	mov	r0, r5
	bl	digital_signal_add_period
	subs	r4, r4, #1
	bne	.L4
	b	.L5
.L13:
	.align	2
.L12:
	.word	530928
	.word	471936
	.size	iso14443_3a_signal_alloc, .-iso14443_3a_signal_alloc
	.section	.text.iso14443_3a_signal_free,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso14443_3a_signal_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_signal_free, %function
iso14443_3a_signal_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	digital_signal_free
	ldr	r0, [r4, #8]
	bl	digital_signal_free
	ldr	r0, [r4]
	bl	digital_sequence_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso14443_3a_signal_free, .-iso14443_3a_signal_free
	.section	.text.iso14443_3a_signal_tx,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso14443_3a_signal_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_signal_tx, %function
iso14443_3a_signal_tx:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #12
	mov	r0, sp
	mov	r6, r3
	mov	r9, r1
	mov	r10, r2
	bl	__furi_critical_enter
	ldr	r0, [r4]
	bl	digital_sequence_clear
	ldr	r0, [r4]
	movs	r1, #1
	bl	digital_sequence_add_signal
	cmp	r6, #7
	bls	.L17
	add	r0, r9, r6, lsr #3
	add	r7, r9, #-1
	add	r8, r0, #-1
	rsb	r9, r9, #1
.L18:
	add	r3, r9, r7
	lsrs	r2, r3, #3
	and	r1, r3, #7
	ldrb	r6, [r10, r2]	@ zero_extendqisi2
	ldrb	r5, [r7, #1]!	@ zero_extendqisi2
	asrs	r6, r6, r1
	and	r6, r6, #1
	mov	fp, #0
.L21:
	asr	r3, r5, fp
	ldr	r0, [r4]
	and	r1, r3, #1
	add	fp, fp, #1
	bl	digital_sequence_add_signal
	cmp	fp, #8
	bne	.L21
	ldr	r0, [r4]
	mov	r1, r6
	bl	digital_sequence_add_signal
	cmp	r8, r7
	bne	.L18
.L20:
	ldr	r0, [r4]
	bl	digital_sequence_transmit
	ldm	sp, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	__furi_critical_exit
.L17:
	cmp	r6, #0
	beq	.L20
	movs	r7, #0
.L19:
	ldrb	r2, [r9]	@ zero_extendqisi2
	ldr	r0, [r4]
	asrs	r2, r2, r7
	and	r1, r2, #1
	adds	r7, r7, #1
	bl	digital_sequence_add_signal
	cmp	r6, r7
	bne	.L19
	b	.L20
	.size	iso14443_3a_signal_tx, .-iso14443_3a_signal_tx
