@ Main firmware build of lib/infrared/worker/infrared_worker.c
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
	.file	"infrared_worker.c"
	.text
	.section	.text.infrared_worker_rx_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_callback, %function
infrared_worker_rx_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	adds	r1, r1, #1
	bic	r2, r2, #-1073741824
	orr	r2, r2, r1, lsl #30
	str	r2, [sp, #4]
	movs	r2, #4
	add	r1, sp, r2
	movs	r3, #0
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	furi_stream_buffer_send
	cmp	r0, #4
	ite	ne
	movne	r5, #4
	moveq	r5, #1
	ldr	r0, [r4]
	bl	furi_thread_get_id
	mov	r1, r5
	bl	furi_thread_flags_set
	tst	r5, r0
	bne	.L1
	mov	ip, #2
	.syntax unified
	sukima37:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L1:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	infrared_worker_rx_callback, .-infrared_worker_rx_callback
	.section	.text.infrared_worker_furi_hal_data_isr_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_furi_hal_data_isr_callback, %function
infrared_worker_furi_hal_data_isr_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #0
	mov	r6, r0
	mov	r4, r1
	ldr	r0, [r0, #4]
	mov	r5, r2
	mov	r1, sp
	movs	r2, #8
	bl	furi_stream_buffer_receive
	cmp	r0, #8
	bne	.L6
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	strb	r3, [r5]
	ldr	r3, [sp]
	str	r3, [r4]
	ldr	r0, [r6]
	ldrb	r4, [sp, #5]	@ zero_extendqisi2
	bl	furi_thread_get_id
	movs	r1, #16
	bl	furi_thread_flags_set
	lsls	r3, r0, #27
	bmi	.L9
	mov	ip, #2
	b	.L10
.L6:
	mov	ip, #0
	movs	r3, #100
	strb	ip, [r5]
	str	r3, [r4]
.L10:
	.syntax unified
	sukima92:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	infrared_worker_furi_hal_data_isr_callback, .-infrared_worker_furi_hal_data_isr_callback
	.section	.rodata.infrared_worker_rx_thread.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\012OVERRUN, max samples: %d\012\000"
	.section	.text.infrared_worker_rx_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_thread, %function
infrared_worker_rx_thread:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r8, .L67+16
	mov	r5, r0
	movs	r7, #0
	add	r4, r0, #4096
.L38:
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #15
	bl	furi_thread_flags_wait
	lsls	r2, r0, #28
	mov	r6, r0
	bne	.L12
.L66:
	mov	ip, #2
	.syntax unified
	sukima128:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	lsls	r3, r0, #31
	bpl	.L13
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cbnz	r3, .L16
	ldrb	r3, [r4, #44]	@ zero_extendqisi2
	cbz	r3, .L16
	bl	furi_get_tick
	subs	r0, r0, r7
	cmp	r0, #80
	bls	.L16
	bl	furi_get_tick
	ldr	r1, .L67
	mov	r7, r0
	ldr	r0, [r4, #40]
	bl	notification_message
.L16:
	ldr	r3, [r5, #12]
	cbnz	r3, .L19
	ldr	r0, [r4, #40]
	mov	r1, r8
	bl	notification_message
.L19:
	movs	r2, #4
	ldr	r0, [r5, #4]
	movs	r3, #0
	add	r1, sp, r2
	bl	furi_stream_buffer_receive
	cmp	r0, #4
	beq	.L28
.L13:
	lsls	r1, r6, #29
	bpl	.L30
	movs	r0, #35
	bl	putchar
	ldr	r0, [r4, #36]
	bl	infrared_reset_decoder
	movs	r3, #0
	str	r3, [r5, #12]
	ldrb	r3, [r4, #44]	@ zero_extendqisi2
	cbz	r3, .L30
	ldr	r1, .L67+4
	ldr	r0, [r4, #40]
	bl	notification_message
.L30:
	lsls	r2, r6, #30
	bpl	.L32
	ldrb	r9, [r4, #56]	@ zero_extendqisi2
	cmp	r9, #0
	beq	.L33
	ldr	r0, .L67+8
	mov	r1, #1024
	bl	printf
	movs	r3, #0
	strb	r3, [r4, #56]
	ldrb	r3, [r4, #44]	@ zero_extendqisi2
	cbz	r3, .L35
	ldr	r1, .L67+12
	ldr	r0, [r4, #40]
	bl	notification_message
.L35:
	movs	r3, #0
	str	r3, [r5, #12]
.L32:
	lsls	r3, r6, #28
	bpl	.L38
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L28:
	ldrb	r9, [r4, #56]	@ zero_extendqisi2
	cmp	r9, #0
	bne	.L19
	ldr	r3, [sp, #4]
	ubfx	r10, r3, #24, #8
	ubfx	fp, r3, #0, #30
	ldrb	r3, [r4, #45]	@ zero_extendqisi2
	and	r10, r10, #192
	cbz	r3, .L20
	sub	ip, r10, #128
	rsbs	r1, ip, #0
	adc	r1, r1, ip
	ldr	r0, [r4, #36]
	mov	r2, fp
	bl	infrared_decode
	cbz	r0, .L20
	ldm	r0, {r0, r1, r2, r3}
	add	ip, r5, #16
	stm	ip, {r0, r1, r2, r3}
	movs	r3, #1
	strb	r3, [r5, #8]
	ldr	r3, [r4, #48]
	str	r9, [r5, #12]
	cmp	r3, #0
	beq	.L19
	ldr	r0, [r4, #52]
	add	r1, r5, #8
	blx	r3
	b	.L19
.L20:
	ldrb	r3, [r4, #80]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L19
	ldr	r3, [r5, #12]
	cbnz	r3, .L24
	cmp	r10, #128
	bne	.L19
.L25:
	adds	r2, r3, #4
	adds	r3, r3, #1
	str	fp, [r5, r2, lsl #2]
	str	r3, [r5, #12]
	b	.L19
.L24:
	cmp	r3, #1024
	bcc	.L25
	ldr	r0, [r5]
	bl	furi_thread_get_id
	movs	r1, #4
	bl	furi_thread_flags_set
	lsls	r0, r0, #29
	bpl	.L66
	movs	r3, #1
	strb	r3, [r4, #56]
	b	.L19
.L33:
	ldr	r3, [r5, #12]
	cmp	r3, #1
	bls	.L35
	ldr	r0, [r4, #36]
	bl	infrared_check_decoder_ready
	cbz	r0, .L37
	ldm	r0, {r0, r1, r2, r3}
	add	ip, r5, #16
	stm	ip, {r0, r1, r2, r3}
	str	r9, [r5, #12]
	mov	r9, #1
.L37:
	ldr	r3, [r4, #48]
	strb	r9, [r5, #8]
	cmp	r3, #0
	beq	.L35
	ldr	r0, [r4, #52]
	add	r1, r5, #8
	blx	r3
	b	.L35
.L68:
	.align	2
.L67:
	.word	sequence_blink_blue_10
	.word	sequence_set_red_255
	.word	.LC0
	.word	sequence_reset_red
	.word	sequence_display_backlight_on
	.size	infrared_worker_rx_thread, .-infrared_worker_rx_thread
	.section	.text.infrared_get_new_signal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_new_signal, %function
infrared_get_new_signal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r4, r0, #4096
	vpush.64	{d8}
	mov	r5, r0
	mov	r1, r0
	ldr	r3, [r4, #48]
	ldr	r0, [r4, #56]
	blx	r3
	cbnz	r0, .L70
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cbz	r3, .L71
	ldrsb	r0, [r5, #16]
	bl	infrared_get_protocol_frequency
	mov	r6, r0
	ldrsb	r0, [r5, #16]
	bl	infrared_get_protocol_duty_cycle
	vmov.f32	s16, s0
.L72:
	movs	r3, #0
	str	r3, [r4, #72]
	ldr	r3, [r4, #64]
	cmp	r3, r6
	bne	.L77
	vldr.32	s1, [r4, #68]
	vmov.f32	s0, s16
	bl	float_is_equal
	eor	r3, r0, #1
	uxtb	r3, r3
.L73:
	and	r3, r3, #1
	strb	r3, [r4, #76]
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	str	r6, [r4, #64]
	vstr.32	s16, [r4, #68]
	cbz	r3, .L75
	ldr	r0, [r4, #32]
	add	r1, r5, #16
	bl	infrared_reset_encoder
.L75:
	movs	r0, #1
.L76:
	vldm	sp!, {d8}
	pop	{r4, r5, r6, pc}
.L71:
	ldr	r6, [r4, #20]
	vldr.32	s16, [r4, #24]
	b	.L72
.L77:
	movs	r3, #1
	b	.L73
.L70:
	cmp	r0, #1
	beq	.L75
	cmp	r0, #2
	beq	.L78
	mov	ip, #0
	.syntax unified
	sukima443:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	movs	r0, #0
	b	.L76
	.size	infrared_get_new_signal, .-infrared_get_new_signal
	.section	.text.infrared_worker_tx_fill_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_tx_fill_buffer, %function
infrared_worker_tx_fill_buffer:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	movs	r6, #1
	add	r5, r0, #4096
.L86:
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_is_full
	cbnz	r0, .L97
	ldrb	r7, [r5, #76]	@ zero_extendqisi2
	cbnz	r7, .L97
	cbnz	r6, .L98
.L97:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L98:
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	cbz	r2, .L87
	ldr	r0, [r5, #32]
	add	r2, sp, #4
	mov	r1, sp
	bl	infrared_encode
	mov	ip, r0
	cbnz	r0, .L102
.L103:
	.syntax unified
	sukima501:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	ldr	r3, [r5, #72]
	adds	r1, r3, #4
	ldr	r1, [r4, r1, lsl #2]
	str	r1, [sp]
	and	r1, r3, #1
	strb	r1, [sp, #4]
	ldr	r1, [r4, #12]
	adds	r3, r3, #1
	cmp	r3, r1
	str	r3, [r5, #72]
	bcs	.L90
.L93:
	movs	r3, #0
	strb	r3, [sp, #5]
.L96:
	ldr	r0, [r4, #4]
	movs	r3, #0
	movs	r2, #8
	mov	r1, sp
	bl	furi_stream_buffer_send
	b	.L86
.L90:
	str	r2, [r5, #72]
.L92:
	movs	r3, #1
	mov	r0, r4
	strb	r3, [sp, #5]
	bl	infrared_get_new_signal
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cbnz	r3, .L95
	cmp	r0, #0
	bne	.L96
.L95:
	movs	r3, #2
	strb	r3, [sp, #5]
	mov	r6, r0
	b	.L96
.L102:
	cmp	r0, #1
	beq	.L93
	cmp	r0, #2
	beq	.L92
	mov	ip, r7
	b	.L103
	.size	infrared_worker_tx_fill_buffer, .-infrared_worker_tx_fill_buffer
	.section	.text.infrared_worker_tx_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_tx_thread, %function
infrared_worker_tx_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	mov	r7, r0
	cbz	r3, .L132
	ldrsb	r0, [r0, #16]
	bl	infrared_get_protocol_min_repeat_count
	mov	r5, r0
.L105:
	mov	r0, r7
	bl	infrared_get_new_signal
	mov	r8, #0
	mov	r6, r0
	add	r4, r7, #4096
.L106:
	cbnz	r6, .L131
	b	.L116
.L132:
	movs	r5, #1
	b	.L105
.L108:
	movs	r3, #0
	strb	r3, [r4, #76]
	mov	r0, r7
	bl	infrared_worker_tx_fill_buffer
	vldr.32	s0, [r4, #68]
	mov	r9, r0
	ldr	r0, [r4, #64]
	bl	furi_hal_infrared_async_tx_start
	cmp	r9, #0
	bne	.L113
	movs	r3, #4
.L115:
	subs	r5, r5, #1
	strb	r3, [r4, #28]
.L131:
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	subs	r3, r3, #2
	cmp	r3, #3
	bhi	.L107
	adr	r2, .L109
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L109:
	.word	.L112+1
	.word	.L111+1
	.word	.L110+1
	.word	.L108+1
	.p2align 1
.L113:
	ldrb	r3, [r4, #76]	@ zero_extendqisi2
	adds	r3, r3, #2
	uxtb	r3, r3
	b	.L115
.L110:
	bl	furi_hal_infrared_async_tx_stop
.L116:
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L111:
	bl	furi_hal_infrared_async_tx_wait_termination
	movs	r3, #5
	strb	r3, [r4, #28]
	bl	furi_thread_flags_get
	eor	r6, r0, #8
	ubfx	r6, r6, #3, #1
	b	.L106
.L112:
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #56
	bl	furi_thread_flags_wait
	tst	r0, #56
	bne	.L117
	mov	ip, #2
.L156:
	.syntax unified
	sukima668:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L117:
	lsls	r2, r0, #28
	and	r3, r0, #16
	and	r9, r0, #32
	bpl	.L118
	cbnz	r3, .L133
	cmp	r9, #0
	beq	.L120
	ldr	r3, [r4, #52]
	cbnz	r5, .L121
	cbz	r3, .L122
	ldr	r0, [r4, #60]
	blx	r3
.L122:
	movs	r3, #4
	strb	r3, [r4, #28]
	mov	r8, r6
	movs	r5, #0
	b	.L131
.L118:
	cbz	r3, .L123
.L119:
	mov	r0, r7
	bl	infrared_worker_tx_fill_buffer
	ldrb	r3, [r4, #76]	@ zero_extendqisi2
	cbz	r3, .L123
	movs	r3, #3
	strb	r3, [r4, #28]
.L123:
	cmp	r9, #0
	beq	.L126
	ldr	r3, [r4, #52]
	cbnz	r5, .L127
	cbnz	r3, .L128
	cmp	r8, #0
	beq	.L131
	b	.L122
.L133:
	mov	r8, r6
	b	.L119
.L121:
	cbnz	r3, .L129
.L130:
	subs	r5, r5, #1
.L120:
	cmp	r5, #0
	beq	.L122
	mov	r8, r6
	b	.L131
.L129:
	ldr	r0, [r4, #60]
	blx	r3
	b	.L130
.L127:
	subs	r5, r5, #1
	cbz	r3, .L126
.L128:
	ldr	r0, [r4, #60]
	blx	r3
.L126:
	cmp	r8, #0
	beq	.L131
	b	.L120
.L107:
	mov	ip, #0
	b	.L156
	.size	infrared_worker_tx_thread, .-infrared_worker_tx_thread
	.section	.text.infrared_worker_rx_timeout_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_timeout_callback, %function
infrared_worker_rx_timeout_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0]
	bl	furi_thread_get_id
	movs	r1, #2
	bl	furi_thread_flags_set
	lsls	r3, r0, #30
	bmi	.L157
	mov	ip, #2
	.syntax unified
	sukima797:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L157:
	pop	{r3, pc}
	.size	infrared_worker_rx_timeout_callback, .-infrared_worker_rx_timeout_callback
	.section	.text.infrared_worker_furi_hal_message_sent_isr_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_furi_hal_message_sent_isr_callback, %function
infrared_worker_furi_hal_message_sent_isr_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0]
	bl	furi_thread_get_id
	movs	r1, #32
	bl	furi_thread_flags_set
	lsls	r3, r0, #26
	bmi	.L159
	mov	ip, #2
	.syntax unified
	sukima822:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L159:
	pop	{r3, pc}
	.size	infrared_worker_furi_hal_message_sent_isr_callback, .-infrared_worker_furi_hal_message_sent_isr_callback
	.section	.text.infrared_worker_rx_set_received_signal_callback,"ax",%progbits
	.align	1
	.global	infrared_worker_rx_set_received_signal_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_set_received_signal_callback, %function
infrared_worker_rx_set_received_signal_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L162
	mov	ip, #2
	.syntax unified
	sukima840:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L162:
	add	r0, r0, #4096
	strd	r1, r2, [r0, #48]
	pop	{r3, pc}
	.size	infrared_worker_rx_set_received_signal_callback, .-infrared_worker_rx_set_received_signal_callback
	.section	.rodata.infrared_worker_alloc.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"InfraredWorker\000"
.LC2:
	.ascii	"notification\000"
	.section	.text.infrared_worker_alloc,"ax",%progbits
	.align	1
	.global	infrared_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_alloc, %function
infrared_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movw	r0, #4180
	bl	malloc
	movs	r2, #0
	mov	r4, r0
	mov	r3, r0
	mov	r1, #2048
	ldr	r0, .L164
	bl	furi_thread_alloc_ex
	movs	r1, #8
	str	r0, [r4]
	movw	r0, #8200
	bl	furi_stream_buffer_alloc
	str	r0, [r4, #4]
	bl	infrared_alloc_decoder
	add	r5, r4, #4096
	movs	r6, #0
	str	r0, [r5, #36]
	bl	infrared_alloc_encoder
	mov	r3, #256
	str	r0, [r5, #32]
	strh	r3, [r5, #44]	@ movhi
	strb	r6, [r5, #80]
	ldr	r0, .L164+4
	bl	furi_record_open
	strb	r6, [r5, #28]
	str	r0, [r5, #40]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L165:
	.align	2
.L164:
	.word	.LC1
	.word	.LC2
	.size	infrared_worker_alloc, .-infrared_worker_alloc
	.section	.text.infrared_worker_free,"ax",%progbits
	.align	1
	.global	infrared_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_free, %function
infrared_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L167
.L169:
	mov	ip, #2
	.syntax unified
	sukima913:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L167:
	add	r5, r0, #4096
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L169
	ldr	r0, .L170
	bl	furi_record_close
	ldr	r0, [r5, #36]
	bl	infrared_free_decoder
	ldr	r0, [r5, #32]
	bl	infrared_free_encoder
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_free
	ldr	r0, [r4]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L171:
	.align	2
.L170:
	.word	.LC2
	.size	infrared_worker_free, .-infrared_worker_free
	.section	.text.infrared_worker_rx_start,"ax",%progbits
	.align	1
	.global	infrared_worker_rx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_start, %function
infrared_worker_rx_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L173
.L175:
	mov	ip, #2
	.syntax unified
	sukima956:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L173:
	add	r5, r0, #4096
	ldrb	r6, [r5, #28]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L175
	movs	r1, #4
	ldr	r0, [r0, #4]
	bl	furi_stream_set_trigger_level
	ldr	r1, .L176
	ldr	r0, [r4]
	bl	furi_thread_set_callback
	ldr	r0, [r4]
	bl	furi_thread_start
	ldr	r0, .L176+4
	mov	r1, r4
	bl	furi_hal_infrared_async_rx_set_capture_isr_callback
	ldr	r0, .L176+8
	mov	r1, r4
	bl	furi_hal_infrared_async_rx_set_timeout_isr_callback
	bl	furi_hal_infrared_async_rx_start
	ldr	r0, .L176+12
	bl	furi_hal_infrared_async_rx_set_timeout
	movs	r3, #1
	strb	r3, [r5, #28]
	strb	r6, [r5, #56]
	pop	{r4, r5, r6, pc}
.L177:
	.align	2
.L176:
	.word	infrared_worker_rx_thread
	.word	infrared_worker_rx_callback
	.word	infrared_worker_rx_timeout_callback
	.word	150000
	.size	infrared_worker_rx_start, .-infrared_worker_rx_start
	.section	.text.infrared_worker_rx_stop,"ax",%progbits
	.align	1
	.global	infrared_worker_rx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_stop, %function
infrared_worker_rx_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L179
.L183:
	mov	ip, #2
	.syntax unified
	sukima1010:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L179:
	add	r5, r0, #4096
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L183
	movs	r1, #0
	mov	r0, r1
	bl	furi_hal_infrared_async_rx_set_timeout_isr_callback
	movs	r1, #0
	mov	r0, r1
	bl	furi_hal_infrared_async_rx_set_capture_isr_callback
	bl	furi_hal_infrared_async_rx_stop
	ldr	r0, [r4]
	bl	furi_thread_get_id
	movs	r1, #8
	bl	furi_thread_flags_set
	ldr	r0, [r4]
	bl	furi_thread_join
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_reset
	cmp	r0, #0
	bne	.L183
	strb	r0, [r5, #28]
	pop	{r3, r4, r5, pc}
	.size	infrared_worker_rx_stop, .-infrared_worker_rx_stop
	.section	.text.infrared_worker_signal_is_decoded,"ax",%progbits
	.align	1
	.global	infrared_worker_signal_is_decoded
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_signal_is_decoded, %function
infrared_worker_signal_is_decoded:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L185
	mov	ip, #2
	.syntax unified
	sukima1052:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L185:
	ldrb	r0, [r0]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	infrared_worker_signal_is_decoded, .-infrared_worker_signal_is_decoded
	.section	.text.infrared_worker_get_raw_signal,"ax",%progbits
	.align	1
	.global	infrared_worker_get_raw_signal
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_get_raw_signal, %function
infrared_worker_get_raw_signal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L187
.L191:
	mov	ip, #2
	.syntax unified
	sukima1075:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L187:
	cmp	r1, #0
	beq	.L191
	cmp	r2, #0
	beq	.L191
	add	r3, r0, #8
	str	r3, [r1]
	ldr	r3, [r0, #4]
	str	r3, [r2]
	pop	{r3, pc}
	.size	infrared_worker_get_raw_signal, .-infrared_worker_get_raw_signal
	.section	.text.infrared_worker_get_decoded_signal,"ax",%progbits
	.align	1
	.global	infrared_worker_get_decoded_signal
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_get_decoded_signal, %function
infrared_worker_get_decoded_signal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L193
	mov	ip, #2
	.syntax unified
	sukima1103:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L193:
	adds	r0, r0, #8
	pop	{r3, pc}
	.size	infrared_worker_get_decoded_signal, .-infrared_worker_get_decoded_signal
	.section	.text.infrared_worker_rx_enable_blink_on_receiving,"ax",%progbits
	.align	1
	.global	infrared_worker_rx_enable_blink_on_receiving
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_enable_blink_on_receiving, %function
infrared_worker_rx_enable_blink_on_receiving:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L195
	mov	ip, #2
	.syntax unified
	sukima1124:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L195:
	add	r0, r0, #4096
	strb	r1, [r0, #44]
	pop	{r3, pc}
	.size	infrared_worker_rx_enable_blink_on_receiving, .-infrared_worker_rx_enable_blink_on_receiving
	.section	.text.infrared_worker_rx_enable_signal_decoding,"ax",%progbits
	.align	1
	.global	infrared_worker_rx_enable_signal_decoding
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_enable_signal_decoding, %function
infrared_worker_rx_enable_signal_decoding:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L197
	mov	ip, #2
	.syntax unified
	sukima1144:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L197:
	add	r0, r0, #4096
	strb	r1, [r0, #45]
	pop	{r3, pc}
	.size	infrared_worker_rx_enable_signal_decoding, .-infrared_worker_rx_enable_signal_decoding
	.section	.text.infrared_worker_rx_force_signal_decoding,"ax",%progbits
	.align	1
	.global	infrared_worker_rx_force_signal_decoding
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_rx_force_signal_decoding, %function
infrared_worker_rx_force_signal_decoding:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L199
	mov	ip, #2
	.syntax unified
	sukima1164:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L199:
	add	r0, r0, #4096
	strb	r1, [r0, #80]
	pop	{r3, pc}
	.size	infrared_worker_rx_force_signal_decoding, .-infrared_worker_rx_force_signal_decoding
	.section	.text.infrared_worker_tx_start,"ax",%progbits
	.align	1
	.global	infrared_worker_tx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_tx_start, %function
infrared_worker_tx_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L201
.L205:
	mov	ip, #2
	.syntax unified
	sukima1186:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L201:
	add	r5, r0, #4096
	ldrb	r6, [r5, #28]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L205
	ldr	r3, [r5, #48]
	cmp	r3, #0
	beq	.L205
	movs	r1, #8
	ldr	r0, [r0, #4]
	bl	furi_stream_set_trigger_level
	ldr	r0, [r4]
	ldr	r1, .L206
	bl	furi_thread_set_callback
	mov	r1, r4
	ldr	r0, .L206+4
	strh	r6, [r5, #76]	@ movhi
	bl	furi_hal_infrared_async_tx_set_data_isr_callback
	ldr	r0, .L206+8
	mov	r1, r4
	bl	furi_hal_infrared_async_tx_set_signal_sent_isr_callback
	movs	r3, #5
	strb	r3, [r5, #28]
	ldr	r0, [r4]
	pop	{r4, r5, r6, lr}
	b	furi_thread_start
.L207:
	.align	2
.L206:
	.word	infrared_worker_tx_thread
	.word	infrared_worker_furi_hal_data_isr_callback
	.word	infrared_worker_furi_hal_message_sent_isr_callback
	.size	infrared_worker_tx_start, .-infrared_worker_tx_start
	.section	.text.infrared_worker_tx_set_get_signal_callback,"ax",%progbits
	.align	1
	.global	infrared_worker_tx_set_get_signal_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_tx_set_get_signal_callback, %function
infrared_worker_tx_set_get_signal_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L209
	mov	ip, #2
	.syntax unified
	sukima1238:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L209:
	add	r0, r0, #4096
	str	r1, [r0, #48]
	str	r2, [r0, #56]
	pop	{r3, pc}
	.size	infrared_worker_tx_set_get_signal_callback, .-infrared_worker_tx_set_get_signal_callback
	.section	.text.infrared_worker_tx_set_signal_sent_callback,"ax",%progbits
	.align	1
	.global	infrared_worker_tx_set_signal_sent_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_tx_set_signal_sent_callback, %function
infrared_worker_tx_set_signal_sent_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L211
	mov	ip, #2
	.syntax unified
	sukima1259:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L211:
	add	r0, r0, #4096
	str	r1, [r0, #52]
	str	r2, [r0, #60]
	pop	{r3, pc}
	.size	infrared_worker_tx_set_signal_sent_callback, .-infrared_worker_tx_set_signal_sent_callback
	.section	.text.infrared_worker_tx_stop,"ax",%progbits
	.align	1
	.global	infrared_worker_tx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_tx_stop, %function
infrared_worker_tx_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L213
.L217:
	mov	ip, #2
	.syntax unified
	sukima1282:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L213:
	add	r5, r0, #4096
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L217
	ldr	r0, [r0]
	bl	furi_thread_get_id
	movs	r1, #8
	bl	furi_thread_flags_set
	ldr	r0, [r4]
	bl	furi_thread_join
	movs	r1, #0
	mov	r0, r1
	bl	furi_hal_infrared_async_tx_set_data_isr_callback
	movs	r1, #0
	mov	r0, r1
	bl	furi_hal_infrared_async_tx_set_signal_sent_isr_callback
	movs	r3, #0
	ldr	r0, [r4, #4]
	str	r3, [r4, #12]
	bl	furi_stream_buffer_reset
	cmp	r0, #0
	bne	.L217
	strb	r0, [r5, #28]
	pop	{r3, r4, r5, pc}
	.size	infrared_worker_tx_stop, .-infrared_worker_tx_stop
	.section	.text.infrared_worker_set_decoded_signal,"ax",%progbits
	.align	1
	.global	infrared_worker_set_decoded_signal
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_set_decoded_signal, %function
infrared_worker_set_decoded_signal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L219
.L221:
	mov	ip, #2
	.syntax unified
	sukima1326:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L219:
	cmp	r1, #0
	beq	.L221
	movs	r3, #1
	strb	r3, [r0, #8]
	add	r4, r0, #16
	ldm	r1, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	pop	{r4, pc}
	.size	infrared_worker_set_decoded_signal, .-infrared_worker_set_decoded_signal
	.section	.text.infrared_worker_set_raw_signal,"ax",%progbits
	.align	1
	.global	infrared_worker_set_raw_signal
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_set_raw_signal, %function
infrared_worker_set_raw_signal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L223
.L233:
	mov	ip, #2
	.syntax unified
	sukima1355:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L223:
	cmp	r1, #0
	beq	.L233
	cmp	r2, #0
	beq	.L233
	ldr	r0, .L234
	sub	r2, r3, #9984
	subs	r2, r2, #16
	cmp	r2, r0
	bhi	.L233
	vmov.f32	s15, #1.0e+0
	vcmpe.f32	s0, s15
	vmrs	APSR_nzcv, FPSCR
	bhi	.L233
	vcmpe.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	ble	.L233
	cmp	r5, #1024
	bhi	.L233
	add	r2, r4, #4096
	vstr.32	s0, [r2, #24]
	str	r3, [r2, #20]
	ldr	r3, .L234+4
	str	r3, [r4, #16]
	lsls	r2, r5, #2
	add	r0, r4, #20
	bl	memcpy
	adds	r5, r5, #1
	movs	r3, #0
	strb	r3, [r4, #8]
	str	r5, [r4, #12]
	pop	{r4, r5, r6, pc}
.L235:
	.align	2
.L234:
	.word	990000
	.word	180000
	.size	infrared_worker_set_raw_signal, .-infrared_worker_set_raw_signal
	.section	.text.infrared_worker_tx_get_signal_steady_callback,"ax",%progbits
	.align	1
	.global	infrared_worker_tx_get_signal_steady_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_worker_tx_get_signal_steady_callback, %function
infrared_worker_tx_get_signal_steady_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r1, .L237
	mov	ip, #2
	.syntax unified
	sukima1419:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L237:
	add	r1, r1, #4096
	movs	r3, #1
	ldrb	r0, [r1, #77]	@ zero_extendqisi2
	strb	r3, [r1, #77]
	pop	{r3, pc}
	.size	infrared_worker_tx_get_signal_steady_callback, .-infrared_worker_tx_get_signal_steady_callback
