@ Main firmware build of lib/infrared/worker/infrared_transmit.c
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
	.file	"infrared_transmit.c"
	.text
	.section	.text.infrared_get_raw_data_callback,"ax",%progbits
	.align	1
	.global	infrared_get_raw_data_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_raw_data_callback, %function
infrared_get_raw_data_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L7
	ldr	r4, .L7+4
	ldrb	r6, [r5]	@ zero_extendqisi2
	ldr	r3, [r4]
	cbz	r6, .L2
	cbnz	r3, .L2
	strb	r3, [r5]
	strb	r3, [r2]
	ldr	r3, .L7+8
.L3:
	str	r3, [r1]
	ldr	r3, .L7+12
	ldr	r0, [r3]
	ldr	r3, [r4]
	subs	r3, r0, r3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	lsls	r0, r0, #1
	pop	{r4, r5, r6, pc}
.L2:
	ldr	r6, .L7+16
	ldr	r6, [r6]
	and	r5, r3, #1
	subs	r5, r5, r6
	it	ne
	movne	r5, #1
	strb	r5, [r2]
	adds	r2, r3, #1
	str	r2, [r4]
	ldr	r3, [r0, r3, lsl #2]
	b	.L3
.L8:
	.align	2
.L7:
	.word	infrared_tx_raw_add_silence
	.word	infrared_tx_raw_timings_index
	.word	180000
	.word	infrared_tx_raw_timings_number
	.word	infrared_tx_raw_start_from_mark
	.size	infrared_get_raw_data_callback, .-infrared_get_raw_data_callback
	.section	.text.infrared_get_data_callback,"ax",%progbits
	.align	1
	.global	infrared_get_data_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_data_callback, %function
infrared_get_data_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L22
	ldr	r3, [r4]
	mov	r5, r1
	mov	r6, r2
	cbnz	r3, .L10
.L12:
	movs	r3, #0
	str	r3, [r5]
	strb	r3, [r6]
.L11:
	movs	r0, #2
	b	.L13
.L10:
	bl	infrared_encode
	cmp	r0, #0
	beq	.L12
	cmp	r0, #1
	beq	.L15
	cmp	r0, #2
	bne	.L14
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
	cmp	r3, #0
	beq	.L11
	movs	r0, #1
.L13:
	pop	{r4, r5, r6, pc}
.L14:
	mov	ip, #0
	.syntax unified
	sukima110:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	movs	r0, #0
	b	.L13
.L23:
	.align	2
.L22:
	.word	infrared_tx_number_of_transmissions
	.size	infrared_get_data_callback, .-infrared_get_data_callback
	.section	.text.infrared_send_raw_ext,"ax",%progbits
	.align	1
	.global	infrared_send_raw_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_send_raw_ext, %function
infrared_send_raw_ext:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	vpush.64	{d8}
	mov	r4, r3
	vmov.f32	s16, s0
	mov	r1, r0
	cbnz	r0, .L25
.L27:
	mov	ip, #2
	.syntax unified
	sukima140:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldr	r3, .L28
	str	r2, [r3]
	ldr	r3, .L28+4
	movs	r0, #0
	str	r0, [r3]
	ldr	r3, .L28+8
	ldr	r0, .L28+12
	str	r5, [r3]
	ldr	r3, .L28+16
	strb	r2, [r3]
	bl	furi_hal_infrared_async_tx_set_data_isr_callback
	vmov.f32	s0, s16
	mov	r0, r4
	bl	furi_hal_infrared_async_tx_start
	bl	furi_hal_infrared_async_tx_wait_termination
	bl	furi_hal_infrared_is_busy
	cmp	r0, #0
	bne	.L27
	vldm	sp!, {d8}
	pop	{r3, r4, r5, pc}
.L29:
	.align	2
.L28:
	.word	infrared_tx_raw_start_from_mark
	.word	infrared_tx_raw_timings_index
	.word	infrared_tx_raw_timings_number
	.word	infrared_get_raw_data_callback
	.word	infrared_tx_raw_add_silence
	.size	infrared_send_raw_ext, .-infrared_send_raw_ext
	.section	.text.infrared_send_raw,"ax",%progbits
	.align	1
	.global	infrared_send_raw
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_send_raw, %function
infrared_send_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vldr.32	s0, .L31
	movw	r3, #38000
	b	infrared_send_raw_ext
.L32:
	.align	2
.L31:
	.word	1051260355
	.size	infrared_send_raw, .-infrared_send_raw
	.section	.text.infrared_send,"ax",%progbits
	.align	1
	.global	infrared_send
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_send, %function
infrared_send:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	vpush.64	{d8}
	mov	r4, r0
	cbnz	r0, .L34
.L39:
	mov	ip, #2
	.syntax unified
	sukima209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	cmp	r1, #0
	beq	.L39
	ldrsb	r0, [r0]
	bl	infrared_is_protocol_valid
	cmp	r0, #0
	beq	.L39
	bl	infrared_alloc_encoder
	mov	r1, r4
	mov	r5, r0
	bl	infrared_reset_encoder
	ldrsb	r0, [r4]
	bl	infrared_get_protocol_min_repeat_count
	ldr	r3, .L40
	cmp	r0, r6
	ite	ge
	strge	r0, [r3]
	strlt	r6, [r3]
	ldrsb	r0, [r4]
	bl	infrared_get_protocol_frequency
	mov	r6, r0
	ldrsb	r0, [r4]
	bl	infrared_get_protocol_duty_cycle
	mov	r1, r5
	ldr	r0, .L40+4
	vmov.f32	s16, s0
	bl	furi_hal_infrared_async_tx_set_data_isr_callback
	vmov.f32	s0, s16
	mov	r0, r6
	bl	furi_hal_infrared_async_tx_start
	bl	furi_hal_infrared_async_tx_wait_termination
	mov	r0, r5
	bl	infrared_free_encoder
	bl	furi_hal_infrared_is_busy
	cmp	r0, #0
	bne	.L39
	vldm	sp!, {d8}
	pop	{r4, r5, r6, pc}
.L41:
	.align	2
.L40:
	.word	infrared_tx_number_of_transmissions
	.word	infrared_get_data_callback
	.size	infrared_send, .-infrared_send
	.section	.bss.infrared_tx_raw_add_silence,"aw",%nobits
	.type	infrared_tx_raw_add_silence, %object
	.size	infrared_tx_raw_add_silence, 1
infrared_tx_raw_add_silence:
	.space	1
	.section	.bss.infrared_tx_raw_start_from_mark,"aw",%nobits
	.align	2
	.type	infrared_tx_raw_start_from_mark, %object
	.size	infrared_tx_raw_start_from_mark, 4
infrared_tx_raw_start_from_mark:
	.space	4
	.section	.bss.infrared_tx_raw_timings_number,"aw",%nobits
	.align	2
	.type	infrared_tx_raw_timings_number, %object
	.size	infrared_tx_raw_timings_number, 4
infrared_tx_raw_timings_number:
	.space	4
	.section	.bss.infrared_tx_raw_timings_index,"aw",%nobits
	.align	2
	.type	infrared_tx_raw_timings_index, %object
	.size	infrared_tx_raw_timings_index, 4
infrared_tx_raw_timings_index:
	.space	4
	.section	.bss.infrared_tx_number_of_transmissions,"aw",%nobits
	.align	2
	.type	infrared_tx_number_of_transmissions, %object
	.size	infrared_tx_number_of_transmissions, 4
infrared_tx_number_of_transmissions:
	.space	4
