@ Main firmware build of lib/digital_signal/presets/nfc/iso15693_signal.c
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
	.file	"iso15693_signal.c"
	.text
	.section	.text.iso15693_signal_alloc,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_signal_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_signal_alloc, %function
iso15693_signal_alloc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #20
	movs	r0, #36
	bl	malloc
	mov	r1, r4
	mov	r10, r0
	movw	r0, #2074
	bl	digital_sequence_alloc
	ldr	r4, .L109
	ldr	r1, .L109+4
	str	r0, [r10]
	movs	r3, #0
	mov	r7, r10
	mov	r8, #4
	str	r3, [sp, #8]
	movs	r6, #16
	mov	fp, #17
	mov	r9, #64
	movs	r0, #65
	str	r1, [sp, #4]
.L13:
	bl	digital_signal_alloc
	str	r0, [r7, #4]
	mov	r0, r9
	bl	digital_signal_alloc
	mov	r2, r0
	str	r2, [r7, #8]
	mov	r0, fp
	bl	digital_signal_alloc
	mov	r5, r0
	str	r5, [r7, #12]
	mov	r0, r6
	bl	digital_signal_alloc
	str	r0, [r7, #16]
	ldr	r0, [r7, #4]
	str	r7, [sp, #12]
	movs	r3, #3
	mov	r7, r6
	mov	r9, r8
	mov	r6, r0
	mov	r8, r3
.L2:
	mov	fp, #1
.L3:
	and	r2, fp, #1
	add	r5, fp, #1
	mov	r1, r4
	mov	r0, r6
	bl	digital_signal_add_period_with_level
	and	r2, r5, #1
	mov	r1, r4
	mov	r0, r6
	bl	digital_signal_add_period_with_level
	add	r1, fp, #2
	and	r2, r1, #1
	add	r5, fp, #3
	mov	r1, r4
	mov	r0, r6
	bl	digital_signal_add_period_with_level
	and	r2, r5, #1
	mov	r1, r4
	mov	r0, r6
	bl	digital_signal_add_period_with_level
	cmp	r5, r7
	add	fp, fp, #4
	bne	.L3
	subs	r8, r8, #1
	bne	.L2
	mov	ip, r8
	mov	r5, r6
	ldr	r1, [sp, #4]
	mov	r2, ip
	mov	r0, r5
	mov	r6, r7
	ldr	r7, [sp, #12]
	bl	digital_signal_add_period_with_level
	mov	r8, r9
	mov	r9, #1
.L5:
	and	r2, r9, #1
	add	fp, r9, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	and	r2, fp, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	add	r0, r9, #2
	and	r2, r0, #1
	add	fp, r9, #3
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	and	r2, fp, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	cmp	fp, r6
	add	r9, r9, #4
	bne	.L5
	ldr	r5, [r7, #8]
	mov	r9, #1
.L6:
	and	r2, r9, #1
	add	fp, r9, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	and	r2, fp, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	add	r3, r9, #2
	and	r2, r3, #1
	add	fp, r9, #3
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	and	r2, fp, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	cmp	fp, r6
	add	r9, r9, #4
	bne	.L6
	ldr	r1, [sp, #4]
	movs	r2, #0
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	movs	r3, #3
	str	r7, [sp, #12]
	mov	r9, r8
	mov	r7, r6
	mov	r8, r3
	mov	r6, r5
.L7:
	mov	fp, #1
.L8:
	and	r2, fp, #1
	add	r5, fp, #1
	mov	r1, r4
	mov	r0, r6
	bl	digital_signal_add_period_with_level
	and	r2, r5, #1
	mov	r1, r4
	mov	r0, r6
	bl	digital_signal_add_period_with_level
	add	r1, fp, #2
	and	r2, r1, #1
	add	r5, fp, #3
	mov	r1, r4
	mov	r0, r6
	bl	digital_signal_add_period_with_level
	and	r2, r5, #1
	mov	r1, r4
	mov	r0, r6
	bl	digital_signal_add_period_with_level
	cmp	r5, r7
	add	fp, fp, #4
	bne	.L8
	subs	r8, r8, #1
	bne	.L7
	mov	r6, r7
	ldr	r7, [sp, #12]
	ldr	r1, [sp, #4]
	ldr	r5, [r7, #12]
	mov	lr, r8
	mov	r2, lr
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	mov	r8, r9
	mov	r9, #1
.L10:
	and	r2, r9, #1
	add	fp, r9, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	and	r2, fp, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	add	r0, r9, #2
	and	r2, r0, #1
	add	fp, r9, #3
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	and	r2, fp, #1
	mov	r1, r4
	mov	r0, r5
	bl	digital_signal_add_period_with_level
	cmp	fp, r6
	add	r9, r9, #4
	bne	.L10
	ldr	r9, [r7, #16]
	mov	fp, #1
.L11:
	and	r2, fp, #1
	add	r5, fp, #1
	mov	r1, r4
	mov	r0, r9
	bl	digital_signal_add_period_with_level
	and	r2, r5, #1
	mov	r1, r4
	mov	r0, r9
	bl	digital_signal_add_period_with_level
	add	r3, fp, #2
	and	r2, r3, #1
	add	r5, fp, #3
	mov	r1, r4
	mov	r0, r9
	bl	digital_signal_add_period_with_level
	and	r2, r5, #1
	mov	r1, r4
	mov	r0, r9
	bl	digital_signal_add_period_with_level
	cmp	r5, r6
	add	fp, fp, #4
	bne	.L11
	ldr	r1, [sp, #4]
	movs	r2, #0
	mov	r0, r9
	bl	digital_signal_add_period_with_level
	ldr	r1, [sp, #8]
	mov	r6, r7
	lsls	r5, r1, #2
.L12:
	mov	r1, r5
	adds	r5, r5, #1
	ldr	r2, [r6, #4]!
	ldr	r0, [r10]
	uxtb	r5, r5
	bl	digital_sequence_register_signal
	cmp	r8, r5
	bne	.L12
	ldr	r1, [sp, #8]
	ldr	r3, .L109+8
	str	r3, [sp, #4]
	add	r2, r8, #4
	adds	r7, r7, #16
	uxtb	r8, r2
	mov	r0, #260
	mov	r9, #256
	mov	fp, #68
	movs	r6, #64
	cbnz	r1, .L108
	movs	r5, #1
	str	r5, [sp, #8]
	b	.L13
.L108:
	mov	r0, r10
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L110:
	.align	2
.L109:
	.word	117994
	.word	1887905
	.word	7551622
	.size	iso15693_signal_alloc, .-iso15693_signal_alloc
	.section	.text.iso15693_signal_free,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_signal_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_signal_free, %function
iso15693_signal_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r0
	mov	r4, r0
	ldr	r0, [r6], #16
	bl	digital_sequence_free
.L112:
	ldr	r0, [r4, #4]!
	bl	digital_signal_free
	cmp	r4, r6
	bne	.L112
	add	r6, r5, #32
.L113:
	ldr	r0, [r4, #4]!
	bl	digital_signal_free
	cmp	r6, r4
	bne	.L113
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	free
	.size	iso15693_signal_free, .-iso15693_signal_free
	.section	.text.iso15693_signal_tx,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_signal_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_signal_tx, %function
iso15693_signal_tx:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	sub	sp, sp, #12
	mov	r0, sp
	mov	r5, r3
	lsls	r4, r1, #2
	mov	r9, r2
	bl	__furi_critical_enter
	ldr	r0, [r7]
	bl	digital_sequence_clear
	ldr	r0, [r7]
	and	r1, r4, #252
	bl	digital_sequence_add_signal
	cbz	r5, .L124
	subs	r0, r5, #1
	adds	r1, r4, #3
	add	r10, r9, r0
	uxtb	r8, r1
	add	r9, r9, #-1
.L123:
	ldrb	r6, [r9, #1]!	@ zero_extendqisi2
	mov	fp, #0
	movs	r5, #1
.L122:
	lsl	r2, r5, fp
	tst	r6, r2
	add	r3, r4, #2
	and	r1, r3, #254
	ldr	r0, [r7]
	it	eq
	moveq	r1, r8
	add	fp, fp, #1
	bl	digital_sequence_add_signal
	cmp	fp, #8
	bne	.L122
	cmp	r10, r9
	bne	.L123
.L124:
	adds	r4, r4, #1
	uxtb	r1, r4
	ldr	r0, [r7]
	bl	digital_sequence_add_signal
	ldr	r0, [r7]
	bl	digital_sequence_transmit
	ldm	sp, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	__furi_critical_exit
	.size	iso15693_signal_tx, .-iso15693_signal_tx
	.section	.text.iso15693_signal_tx_sof,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_signal_tx_sof
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_signal_tx_sof, %function
iso15693_signal_tx_sof:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #8
	mov	r4, r0
	mov	r6, sp
	mov	r0, r6
	mov	r5, r1
	bl	__furi_critical_enter
	ldr	r0, [r4]
	bl	digital_sequence_clear
	lsls	r1, r5, #2
	ldr	r0, [r4]
	and	r1, r1, #252
	bl	digital_sequence_add_signal
	ldr	r0, [r4]
	bl	digital_sequence_transmit
	ldm	r6, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	__furi_critical_exit
	.size	iso15693_signal_tx_sof, .-iso15693_signal_tx_sof
