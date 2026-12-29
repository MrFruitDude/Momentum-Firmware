@ Main firmware build of lib/lfrfid/lfrfid_worker_modes.c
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
	.file	"lfrfid_worker_modes.c"
	.text
	.section	.text.lfrfid_worker_mode_emulate_raw_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_mode_emulate_raw_process, %function
lfrfid_worker_mode_emulate_raw_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	lfrfid_raw_worker_alloc
	ldrd	r2, r3, [r4, #36]
	ldr	r1, [r4]
	mov	r5, r0
	bl	lfrfid_raw_worker_start_emulate
.L2:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	cbz	r0, .L3
	mov	r0, r5
	bl	lfrfid_raw_worker_stop
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	lfrfid_raw_worker_free
.L3:
	movs	r0, #100
	bl	furi_delay_ms
	b	.L2
	.size	lfrfid_worker_mode_emulate_raw_process, .-lfrfid_worker_mode_emulate_raw_process
	.section	.rodata.lfrfid_worker_mode_read_raw_process.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"RAW can be only PSK or ASK\000"
	.section	.text.lfrfid_worker_mode_read_raw_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_mode_read_raw_process, %function
lfrfid_worker_mode_read_raw_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	lfrfid_raw_worker_alloc
	ldrb	r3, [r4, #20]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r5, r0
	beq	.L5
	cmp	r3, #2
	bne	.L6
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #32]
	vldr.32	s0, .L11
	vmov.f32	s1, #2.5e-1
.L10:
	ldr	r1, [r4]
	bl	lfrfid_raw_worker_start_read
.L8:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	cbz	r0, .L9
	mov	r0, r5
	bl	lfrfid_raw_worker_stop
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	lfrfid_raw_worker_free
.L5:
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #32]
	vldr.32	s0, .L11+4
	vmov.f32	s1, #5.0e-1
	b	.L10
.L6:
	ldr	ip, .L11+8
	.syntax unified
	sukima83:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	movs	r0, #100
	bl	furi_delay_ms
	b	.L8
.L12:
	.align	2
.L11:
	.word	1198793728
	.word	1207182336
	.word	.LC0
	.size	lfrfid_worker_mode_read_raw_process, .-lfrfid_worker_mode_read_raw_process
	.section	.text.lfrfid_worker_mode_emulate_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_mode_emulate_process, %function
lfrfid_worker_mode_emulate_process:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	sub	sp, sp, #28
	mov	r0, #8192
	bl	malloc
	movs	r1, #4
	mov	r4, r0
	mov	r0, r1
	bl	furi_stream_buffer_alloc
	ldrb	r9, [r7, #48]	@ zero_extendqisi2
	mov	r8, r0
	bl	pulse_glue_alloc
	mov	r1, r9
	mov	r6, r0
	ldr	r0, [r7, #44]
	bl	protocol_dict_encoder_start
	add	r10, r4, #4096
	mov	r5, r4
.L15:
	mov	r1, r9
	ldr	r0, [r7, #44]
	bl	protocol_dict_encoder_yield
	ubfx	r1, r0, #24, #8
	and	r1, r1, #192
	bic	r2, r0, #-1073741824
	sub	r0, r1, #128
	rsbs	r1, r0, #0
	adcs	r1, r1, r0
	mov	r0, r6
	bl	pulse_glue_push
	cmp	r0, #0
	beq	.L15
	add	r2, sp, #20
	add	r1, sp, #16
	mov	r0, r6
	bl	pulse_glue_pop
	ldr	r3, [sp, #16]
	subs	r3, r3, #1
	str	r3, [r5], #4
	ldr	r3, [sp, #20]
	str	r3, [r5, #4092]
	cmp	r5, r10
	bne	.L15
	ldr	r3, .L26
	str	r8, [sp]
	mov	r2, #1024
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_rfid_tim_emulate_dma_start
	mov	r10, #0
.L21:
	movs	r3, #100
	movs	r2, #4
	add	r1, sp, #12
	mov	r0, r8
	str	r10, [sp, #12]
	bl	furi_stream_buffer_receive
	cmp	r0, #4
	bne	.L17
	ldr	r3, [sp, #12]
	subs	r2, r3, #1
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
	add	fp, r4, r3, lsl #11
	add	r5, fp, #2048
.L19:
	mov	r1, r9
	ldr	r0, [r7, #44]
	bl	protocol_dict_encoder_yield
	ubfx	r1, r0, #24, #8
	and	r1, r1, #192
	sub	r3, r1, #128
	rsbs	r1, r3, #0
	bic	r2, r0, #-1073741824
	adcs	r1, r1, r3
	mov	r0, r6
	bl	pulse_glue_push
	cmp	r0, #0
	beq	.L19
	add	r2, sp, #20
	add	r1, sp, #16
	mov	r0, r6
	bl	pulse_glue_pop
	ldr	r3, [sp, #16]
	subs	r3, r3, #1
	str	r3, [fp], #4
	ldr	r3, [sp, #20]
	str	r3, [fp, #4092]
	cmp	fp, r5
	bne	.L19
.L17:
	mov	r0, r7
	bl	lfrfid_worker_check_for_stop
	cmp	r0, #0
	beq	.L21
	bl	furi_hal_rfid_tim_emulate_dma_stop
	mov	r0, r4
	bl	free
	mov	r0, r8
	bl	furi_stream_buffer_free
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	pulse_glue_free
.L27:
	.align	2
.L26:
	.word	lfrfid_worker_emulate_dma_isr
	.size	lfrfid_worker_mode_emulate_process, .-lfrfid_worker_mode_emulate_process
	.section	.text.lfrfid_worker_emulate_dma_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_emulate_dma_isr, %function
lfrfid_worker_emulate_dma_isr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r0
	movs	r2, #4
	eor	r3, r3, #1
	str	r3, [sp, #4]
	mov	r0, r1
	movs	r3, #0
	add	r1, sp, r2
	bl	furi_stream_buffer_send
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	lfrfid_worker_emulate_dma_isr, .-lfrfid_worker_emulate_dma_isr
	.section	.text.lfrfid_worker_read_capture,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_read_capture, %function
lfrfid_worker_read_capture:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r2
	ldrb	r2, [r2, #8]	@ zero_extendqisi2
	mov	r3, r0
	cbz	r2, .L30
	movs	r3, #0
	strb	r3, [r4, #8]
.L29:
	pop	{r4, r5, r6, pc}
.L30:
	cmp	r1, #16
	ldr	r0, [r4, #4]
	bhi	.L32
	cbz	r3, .L40
	movs	r3, #1
	strb	r3, [r4, #8]
.L40:
	pop	{r4, r5, r6, lr}
	b	varint_pair_reset
.L32:
	mov	r2, r1
	mov	r1, r3
	bl	varint_pair_pack
	cmp	r0, #0
	beq	.L29
	ldrd	r6, r0, [r4]
	bl	varint_pair_get_data
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl	varint_pair_get_size
	mov	r1, r5
	mov	r2, r0
	mov	r0, r6
	bl	buffer_stream_send_from_isr
	ldr	r0, [r4, #4]
	b	.L40
	.size	lfrfid_worker_read_capture, .-lfrfid_worker_read_capture
	.section	.text.lfrfid_worker_delay,"ax",%progbits
	.align	1
	.global	lfrfid_worker_delay
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_delay, %function
lfrfid_worker_delay:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r4, #0
	movs	r3, #50
	udiv	r5, r1, r3
.L42:
	cmp	r5, r4
	bne	.L44
.L41:
	pop	{r4, r5, r6, pc}
.L44:
	mov	r0, r6
	bl	lfrfid_worker_check_for_stop
	cmp	r0, #0
	bne	.L41
	movs	r0, #50
	bl	furi_delay_ms
	adds	r4, r4, #1
	b	.L42
	.size	lfrfid_worker_delay, .-lfrfid_worker_delay
	.section	.rodata.lfrfid_worker_read_internal.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Start ASK\000"
.LC2:
	.ascii	"LfRfidWorker\000"
.LC3:
	.ascii	"Start PSK\000"
.LC4:
	.ascii	"Read started\000"
.LC5:
	.ascii	"Read overrun, recovering\000"
.LC6:
	.ascii	"can't unpack varint pair\000"
.LC7:
	.ascii	" \000"
.LC8:
	.ascii	"%02X\000"
.LC9:
	.ascii	"%s, %zu, [%s]\000"
.LC10:
	.ascii	"Read stopped\000"
	.section	.text.lfrfid_worker_read_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_read_internal, %function
lfrfid_worker_read_internal:
	@ args = 0, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	sub	sp, sp, #100
	mov	r4, r0
	str	r3, [sp, #44]
	mov	r3, r1
	str	r1, [sp, #40]
	lsls	r1, r3, #31
	str	r2, [sp, #60]
	bpl	.L47
	vldr.32	s0, .L112
	vmov.f32	s1, #5.0e-1
	bl	furi_hal_rfid_tim_read_start
	ldr	r2, .L112+4
	ldr	r1, .L112+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #24]
	cbz	r3, .L49
	ldr	r2, [r4, #40]
	mov	r1, #-1
	movs	r0, #4
.L109:
	blx	r3
.L49:
	mov	r1, #450
	mov	r0, r4
	bl	lfrfid_worker_delay
	ldr	r0, [r4, #44]
	vldr.32	s16, .L112+12
	bl	protocol_dict_decoders_start
	bl	varint_pair_alloc
	movs	r1, #16
	str	r0, [sp, #88]
	mov	r0, #512
	bl	buffer_stream_alloc
	add	r1, sp, #84
	str	r0, [sp, #84]
	ldr	r0, .L112+16
	bl	furi_hal_rfid_tim_read_capture_start
	ldr	r3, [sp, #44]
	ldr	r0, [r4, #44]
	mov	r7, #-1
	str	r7, [r3]
	bl	protocol_dict_get_max_data_size
	mov	r5, r0
	bl	malloc
	str	r0, [sp, #36]
	mov	r0, r5
	bl	malloc
	str	r0, [sp, #20]
	bl	furi_get_tick
	ldr	r2, .L112+20
	str	r0, [sp, #48]
	ldr	r1, .L112+8
	movs	r0, #5
	movs	r6, #0
	bl	furi_log_print_format
	movs	r3, #2
	mov	r5, r6
	mov	fp, r6
	mov	r10, r6
	str	r6, [sp, #12]
	mov	r8, r7
	str	r3, [sp, #32]
.L51:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	cmp	r0, #0
	bne	.L76
	movs	r1, #100
	ldr	r0, [sp, #84]
	bl	buffer_stream_receive
	str	r0, [sp, #24]
	ldr	r0, [sp, #84]
	bl	buffer_stream_get_overrun_count
	mov	r7, r0
	cbz	r0, .L53
	ldr	r2, .L112+24
	ldr	r1, .L112+8
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [sp, #84]
	bl	buffer_stream_reset
	b	.L51
.L47:
	vldr.32	s0, .L112+28
	vmov.f32	s1, #2.5e-1
	bl	furi_hal_rfid_tim_read_start
	ldr	r2, .L112+32
	ldr	r1, .L112+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #24]
	cmp	r3, #0
	beq	.L49
	ldr	r2, [r4, #40]
	mov	r1, #-1
	movs	r0, #5
	b	.L109
.L53:
	ldr	r3, [sp, #24]
	cmp	r3, #0
	beq	.L51
	mov	r0, r3
	bl	buffer_get_size
	str	r0, [sp, #52]
	ldr	r0, [sp, #24]
	vldr.32	s17, .L112+36
	bl	buffer_get_data
	str	r7, [sp, #16]
	str	r0, [sp, #56]
.L55:
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #52]
	cmp	r3, r2
	bcs	.L71
	ldr	r0, [sp, #16]
	ldr	r1, [sp, #52]
	ldr	r7, [sp, #16]
	subs	r1, r1, r0
	ldr	r0, [sp, #56]
	add	r3, sp, #80
	str	r3, [sp]
	add	r0, r0, r7
	add	r3, sp, #72
	add	r2, sp, #76
	bl	varint_pair_unpack
	mov	r7, r0
	cmp	r0, #0
	bne	.L56
	ldr	r2, .L112+40
	ldr	r1, .L112+8
	movs	r0, #2
	bl	furi_log_print_format
.L71:
	ldr	r0, [sp, #24]
	bl	buffer_reset
	ldr	r3, [sp, #44]
	ldr	r3, [r3]
	adds	r3, r3, #1
	bne	.L52
	bl	furi_get_tick
	ldr	r3, [sp, #48]
	subs	r0, r0, r3
	ldr	r3, [sp, #60]
	cmp	r0, r3
	bls	.L51
	movs	r3, #2
.L111:
	str	r3, [sp, #32]
.L52:
	ldr	r2, .L112+44
	ldr	r1, .L112+8
	movs	r0, #5
	bl	furi_log_print_format
	cmp	r8, #-1
	beq	.L74
	ldr	r3, [r4, #24]
	cbz	r3, .L74
	ldr	r2, [r4, #40]
	mov	r1, r8
	movs	r0, #3
	blx	r3
.L74:
	cbz	r6, .L75
	ldr	r3, [r4, #24]
	cbz	r3, .L75
	ldr	r2, [r4, #40]
	mov	r1, r8
	movs	r0, #1
	blx	r3
.L75:
	bl	furi_hal_rfid_tim_read_capture_stop
	bl	furi_hal_rfid_tim_read_stop
	bl	furi_hal_rfid_pins_reset
	ldr	r0, [sp, #88]
	bl	varint_pair_free
	ldr	r0, [sp, #84]
	bl	buffer_stream_free
	ldr	r0, [sp, #20]
	bl	free
	ldr	r0, [sp, #36]
	bl	free
	ldr	r0, [sp, #32]
	add	sp, sp, #100
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L56:
	ldr	r3, [sp, #80]
	ldr	r2, [sp, #16]
	add	r2, r2, r3
	ldr	r3, [sp, #72]
	str	r2, [sp, #16]
	add	r10, r10, r3
	adds	r5, r5, #1
	ldr	r3, [sp, #76]
	cmp	r5, #63
	add	fp, fp, r3
	bls	.L58
	ldr	r5, [r4, #24]
	cbz	r5, .L110
	vmov	s15, fp	@ int
	vcvt.f32.u32	s13, s15
	vmov	s15, r10	@ int
	vcvt.f32.u32	s14, s15
	vdiv.f32	s15, s13, s14
	vcmpe.f32	s15, s16
	vmrs	APSR_nzcv, FPSCR
	ble	.L59
	vcmpe.f32	s15, s17
	vmrs	APSR_nzcv, FPSCR
	bpl	.L59
	cbnz	r6, .L78
	mov	r0, r6
	ldr	r2, [r4, #40]
	mov	r1, #-1
	blx	r5
	mov	r6, r7
.L78:
	movs	r5, #0
.L110:
	mov	fp, r5
	mov	r10, r5
.L58:
	movs	r2, #1
	ldr	r3, [sp, #76]
	ldr	r1, [sp, #40]
	ldr	r0, [r4, #44]
	bl	protocol_dict_decoders_feed_by_feature
	adds	r2, r0, #1
	mov	r7, r0
	bne	.L62
	ldrd	r2, r3, [sp, #72]
	ldr	r1, [sp, #40]
	ldr	r0, [r4, #44]
	subs	r3, r2, r3
	movs	r2, #0
	bl	protocol_dict_decoders_feed_by_feature
	adds	r3, r0, #1
	mov	r7, r0
	beq	.L55
.L62:
	bl	furi_get_tick
	mov	r1, r7
	str	r0, [sp, #48]
	ldr	r0, [r4, #44]
	bl	protocol_dict_get_data_size
	ldr	r2, [sp, #20]
	str	r0, [sp, #28]
	mov	r3, r0
	mov	r1, r7
	ldr	r0, [r4, #44]
	bl	protocol_dict_get_data
	cmp	r8, r7
	bne	.L64
	ldr	r2, [sp, #28]
	ldr	r1, [sp, #20]
	ldr	r0, [sp, #36]
	bl	memcmp
	mov	r9, r0
	cmp	r0, #0
	bne	.L65
	ldr	r3, [sp, #12]
	ldr	r0, [r4, #44]
	adds	r3, r3, #1
	mov	r1, r8
	str	r3, [sp, #12]
	bl	protocol_dict_get_validate_count
	ldr	r3, [sp, #12]
	cmp	r3, r0
	bcc	.L66
	ldr	r3, [sp, #44]
	str	r9, [sp, #32]
	str	r8, [r3]
	b	.L71
.L59:
	cbz	r6, .L79
	ldr	r2, [r4, #40]
	mov	r1, #-1
	movs	r0, #1
	blx	r5
	movs	r6, #0
.L79:
	mov	r5, r6
	mov	fp, r6
	mov	r10, r6
	b	.L58
.L113:
	.align	2
.L112:
	.word	1207182336
	.word	.LC1
	.word	.LC2
	.word	1045220557
	.word	lfrfid_worker_read_capture
	.word	.LC4
	.word	.LC5
	.word	1198793728
	.word	.LC3
	.word	1061997773
	.word	.LC6
	.word	.LC10
.L64:
	cmp	r8, #-1
	bne	.L65
	ldr	r3, [r4, #24]
	cbz	r3, .L65
	ldr	r2, [r4, #40]
	mov	r1, r7
	movs	r0, #2
	blx	r3
.L65:
	ldr	r2, [sp, #28]
	ldr	r1, [sp, #20]
	ldr	r0, [sp, #36]
	bl	memcpy
	movs	r3, #0
	str	r3, [sp, #12]
	mov	r8, r7
.L66:
	bl	furi_log_get_level
	cmp	r0, #4
	bls	.L67
	bl	furi_string_alloc
	movs	r3, #0
	mov	r9, r0
.L68:
	ldr	r1, [sp, #28]
	uxtb	r2, r3
	cmp	r1, r2
	bhi	.L70
	mov	r1, r7
	ldr	r0, [r4, #44]
	bl	protocol_dict_get_name
	mov	r7, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	ldr	r3, [sp, #12]
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r0, #5
	ldr	r2, .L114
	ldr	r1, .L114+4
	mov	r3, r7
	bl	furi_log_print_format
	mov	r0, r9
	bl	furi_string_free
.L67:
	ldr	r0, [r4, #44]
	bl	protocol_dict_decoders_start
	b	.L55
.L70:
	cbz	r2, .L69
	ldr	r1, .L114+8
	mov	r0, r9
	strd	r2, r3, [sp, #64]
	bl	furi_string_cat_printf
	ldrd	r2, r3, [sp, #64]
.L69:
	str	r3, [sp, #64]
	ldr	r3, [sp, #20]
	ldr	r1, .L114+12
	ldrb	r2, [r3, r2]	@ zero_extendqisi2
	mov	r0, r9
	bl	furi_string_cat_printf
	ldr	r3, [sp, #64]
	adds	r3, r3, #1
	b	.L68
.L76:
	movs	r3, #1
	b	.L111
.L115:
	.align	2
.L114:
	.word	.LC9
	.word	.LC2
	.word	.LC7
	.word	.LC8
	.size	lfrfid_worker_read_internal, .-lfrfid_worker_read_internal
	.section	.rodata.lfrfid_worker_mode_write_process.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"Data write\000"
.LC12:
	.ascii	"Unknown write type\000"
	.section	.text.lfrfid_worker_mode_write_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_mode_write_process, %function
lfrfid_worker_mode_write_process:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #28
	ldrb	r8, [r0, #48]	@ zero_extendqisi2
	movs	r0, #72
	bl	malloc
	mov	r7, r0
	bl	furi_get_tick
	mov	r1, r8
	str	r0, [sp, #8]
	ldr	r0, [r4, #44]
	bl	protocol_dict_get_data_size
	mov	r6, r0
	bl	malloc
	mov	fp, r0
	mov	r0, r6
	bl	malloc
	mov	r10, #0
	mov	r9, r0
	mov	r3, r6
	ldr	r0, [r4, #44]
	mov	r2, fp
	mov	r1, r8
	bl	protocol_dict_get_data
	str	r10, [sp, #4]
.L117:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	mov	r5, r0
	cmp	r0, #0
	bne	.L136
	ldr	r2, .L155
	ldr	r1, .L155+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #5
	bl	furi_delay_ms
	adds	r3, r7, #1
	str	r5, [sp]
	str	r3, [sp, #12]
.L125:
	movs	r2, #71
	movs	r1, #0
	ldr	r0, [sp, #12]
	bl	memset
	ldr	r0, [r4, #44]
	strb	r5, [r7]
	mov	r2, fp
	mov	r1, r8
	mov	r3, r6
	bl	protocol_dict_set_data
	ldr	r0, [r4, #44]
	mov	r2, r7
	mov	r1, r8
	bl	protocol_dict_get_write_data
	cmp	r0, #0
	bne	.L118
	ldr	r3, [sp]
	cmp	r3, #0
	beq	.L138
	ldr	r3, [r4, #28]
	cbz	r3, .L121
	ldr	r1, [r4, #40]
	ldr	r0, [sp]
	blx	r3
.L121:
	mov	r3, #-1
	mov	r1, r8
	ldr	r0, [r4, #44]
	str	r3, [sp, #20]
	bl	protocol_dict_get_features
	add	r3, sp, #20
	uxtb	r1, r0
	mov	r2, #2000
	mov	r0, r4
	bl	lfrfid_worker_read_internal
	cmp	r0, #0
	bne	.L126
	ldr	r3, [sp, #20]
	cmp	r8, r3
	bne	.L127
	ldr	r0, [r4, #44]
	mov	r2, r9
	mov	r1, r8
	mov	r3, r6
	bl	protocol_dict_get_data
	mov	r2, r6
	mov	r1, fp
	mov	r0, r9
	bl	memcmp
	cbnz	r0, .L127
	ldr	r3, [r4, #28]
	cbz	r3, .L136
	ldr	r1, [r4, #40]
	blx	r3
.L136:
	mov	r0, r7
	bl	free
	mov	r0, fp
	bl	free
	mov	r0, r9
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	free
.L118:
	mov	r2, r6
	movs	r1, #0
	mov	r0, r9
	bl	memset
	mov	r0, r7
	ldrb	r3, [r0], #4	@ zero_extendqisi2
	cbnz	r3, .L122
	bl	t5577_write
.L119:
	cmp	r5, #0
	bne	.L121
	movs	r5, #1
	b	.L125
.L122:
	cmp	r3, #1
	bne	.L124
	bl	em4305_write
	b	.L119
.L124:
	ldr	ip, .L155+8
	.syntax unified
	sukima1011:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L138:
	movs	r3, #1
	str	r3, [sp]
	b	.L119
.L127:
	add	r10, r10, #1
	cmp	r10, #5
	bne	.L130
	ldr	r3, [r4, #28]
	cbz	r3, .L130
	ldr	r1, [r4, #40]
	movs	r0, #2
	blx	r3
.L130:
	ldr	r3, [sp, #4]
	cbnz	r3, .L133
	bl	furi_get_tick
	ldr	r3, [sp, #8]
	subs	r0, r0, r3
	movw	r3, #10000
	cmp	r0, r3
	bls	.L134
	ldr	r3, [r4, #28]
	cbz	r3, .L133
	ldr	r1, [r4, #40]
	movs	r0, #3
	blx	r3
.L133:
	movs	r3, #1
	str	r3, [sp, #4]
.L134:
	movs	r1, #50
	mov	r0, r4
	bl	lfrfid_worker_delay
	b	.L117
.L126:
	cmp	r0, #1
	bne	.L130
	b	.L136
.L156:
	.align	2
.L155:
	.word	.LC11
	.word	.LC2
	.word	.LC12
	.size	lfrfid_worker_mode_write_process, .-lfrfid_worker_mode_write_process
	.section	.text.lfrfid_worker_mode_read_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_mode_read_process, %function
lfrfid_worker_mode_read_process:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldrb	r5, [r0, #20]	@ zero_extendqisi2
	mov	r3, #-1
	cmp	r5, #2
	mov	r4, r0
	str	r3, [sp, #4]
	beq	.L160
	cbz	r5, .L165
	movs	r5, #1
.L160:
	ldrb	r3, [r4, #20]	@ zero_extendqisi2
	cmp	r3, #1
	ite	eq
	moveq	r2, #-1
	movne	r2, #2000
	add	r3, sp, #4
	mov	r1, r5
	mov	r0, r4
	bl	lfrfid_worker_read_internal
	cmp	r0, #1
	bls	.L161
	movs	r1, #50
	mov	r0, r4
	bl	lfrfid_worker_delay
	b	.L160
.L165:
	movs	r5, #1
.L159:
	add	r3, sp, #4
	mov	r2, #2000
	mov	r1, r5
	mov	r0, r4
	bl	lfrfid_worker_read_internal
	cmp	r0, #1
	bls	.L161
	rsb	r5, r5, #3
	movs	r1, #50
	mov	r0, r4
	uxtb	r5, r5
	bl	lfrfid_worker_delay
	b	.L159
.L161:
	cbnz	r0, .L157
	ldr	r3, [r4, #24]
	cbz	r3, .L157
	ldr	r2, [r4, #40]
	ldr	r1, [sp, #4]
	movs	r0, #6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	bx	r3	@ indirect register sibling call
.L157:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	lfrfid_worker_mode_read_process, .-lfrfid_worker_mode_read_process
	.section	.rodata.t5577_trace.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"%s\000"
.LC14:
	.ascii	"\012Block %u %08lX\000"
.LC15:
	.ascii	"Mask: %u\000"
.LC16:
	.ascii	"Blocks to write: %lu\000"
	.section	.text.t5577_trace,"ax",%progbits
	.align	1
	.global	t5577_trace
	.syntax unified
	.thumb
	.thumb_func
	.type	t5577_trace, %function
t5577_trace:
	@ args = 44, pretend = 16, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	sp, sp, #16
	push	{r0, r1, r4, r5, r6, lr}
	add	r4, sp, #24
	stm	r4, {r0, r1, r2, r3}
	bl	furi_log_get_level
	cmp	r0, #6
	bne	.L173
	ldr	r3, [sp, #64]
	ldr	r2, .L177
	ldr	r1, .L177+4
	ldr	r6, .L177+8
	bl	furi_log_print_format
	mov	r5, r4
	movs	r4, #0
.L175:
	ldr	r3, [r5], #4
	str	r3, [sp]
	ldr	r1, .L177+4
	mov	r3, r4
	mov	r2, r6
	movs	r0, #6
	adds	r4, r4, #1
	bl	furi_log_print_format
	cmp	r4, #8
	bne	.L175
	ldrb	r3, [sp, #60]	@ zero_extendqisi2
	ldr	r2, .L177+12
	ldr	r1, .L177+4
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r3, [sp, #56]
	ldr	r2, .L177+16
	ldr	r1, .L177+4
	movs	r0, #6
	bl	furi_log_print_format
.L173:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	add	sp, sp, #16
	bx	lr
.L178:
	.align	2
.L177:
	.word	.LC13
	.word	.LC2
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.size	t5577_trace, .-t5577_trace
	.section	.rodata.lfrfid_worker_mode_write_and_set_pass_process.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"Data write with pass\000"
.LC18:
	.ascii	"Write with password\000"
.LC19:
	.ascii	"Write with password %08lX success\000"
	.section	.text.lfrfid_worker_mode_write_and_set_pass_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_mode_write_and_set_pass_process, %function
lfrfid_worker_mode_write_and_set_pass_process:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #60
	ldrb	r7, [r0, #48]	@ zero_extendqisi2
	movs	r0, #72
	bl	malloc
	movs	r6, #0
	mov	r2, r0
	mov	r1, r7
	strb	r6, [r0]
	mov	r5, r0
	ldr	r0, [r4, #44]
	bl	protocol_dict_get_write_data
	str	r0, [sp, #36]
	bl	furi_get_tick
	mov	r1, r7
	str	r0, [sp, #44]
	ldr	r0, [r4, #44]
	bl	protocol_dict_get_data_size
	mov	r8, r0
	bl	malloc
	mov	fp, r0
	mov	r0, r8
	bl	malloc
	mov	r3, r8
	mov	r9, r0
	mov	r2, fp
	ldr	r0, [r4, #44]
	mov	r1, r7
	bl	protocol_dict_get_data
	ldr	r3, [sp, #36]
	cmp	r3, #0
	bne	.L197
	ldr	r3, [r4, #28]
	cmp	r3, #0
	beq	.L194
	ldr	r1, [r4, #40]
	movs	r0, #1
	b	.L214
.L183:
	ldrb	ip, [r5, #40]	@ zero_extendqisi2
	lsl	r3, r1, r3
	orr	r3, ip, r3
	strb	r3, [r5, #40]
	b	.L182
.L185:
	adds	r6, r6, #1
	cmp	r6, #5
	bne	.L188
	ldr	r3, [r4, #28]
	cbz	r3, .L188
	ldr	r1, [r4, #40]
	movs	r0, #2
	blx	r3
.L188:
	ldr	r3, [sp, #32]
	cbnz	r3, .L191
	bl	furi_get_tick
	ldr	r3, [sp, #44]
	subs	r0, r0, r3
	movw	r3, #10000
	cmp	r0, r3
	bls	.L192
	ldr	r3, [r4, #28]
	cbz	r3, .L191
	ldr	r1, [r4, #40]
	movs	r0, #3
	blx	r3
.L191:
	ldr	r3, [sp, #36]
	str	r3, [sp, #32]
.L192:
	movs	r1, #50
	mov	r0, r4
	bl	lfrfid_worker_delay
.L180:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	mov	r10, r0
	cmp	r0, #0
	bne	.L194
	ldr	r2, .L215
	ldr	r1, .L215+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #5
	bl	furi_delay_ms
	ldr	r0, [r4, #40]
	movs	r1, #4
	adds	r0, r0, #112
	bl	bit_lib_bytes_to_num_be
	movs	r3, #129
	ldr	r2, [r5, #36]
	str	r0, [sp, #40]
	strb	r3, [r5, #40]
	mov	r0, r10
	movs	r1, #1
.L182:
	uxtb	r3, r0
	cmp	r2, r3
	add	r0, r0, #1
	bhi	.L183
	ldr	r3, [r5, #4]
	orr	r3, r3, #16
	str	r3, [r5, #4]
	ldr	r3, [sp, #40]
	str	r3, [r5, #32]
	ldr	r3, .L215+8
	str	r3, [sp, #24]
	add	lr, r5, #20
	ldmia	lr!, {r0, r1, r2, r3}
	mov	ip, sp
	stmia	ip!, {r0, r1, r2, r3}
	ldm	lr, {r0, r1}
	stm	ip, {r0, r1}
	add	r10, r5, #4
	ldm	r10, {r0, r1, r2, r3}
	bl	t5577_trace
	movs	r3, #0
	movs	r2, #1
	mov	r1, r3
	mov	r0, r10
	bl	t5577_write_with_mask
	mov	r3, #-1
	mov	r1, r7
	ldr	r0, [r4, #44]
	str	r3, [sp, #52]
	bl	protocol_dict_get_features
	add	r3, sp, #52
	uxtb	r1, r0
	mov	r2, #2000
	mov	r0, r4
	bl	lfrfid_worker_read_internal
	cbnz	r0, .L184
	ldr	r3, [sp, #52]
	cmp	r7, r3
	bne	.L185
	ldr	r0, [r4, #44]
	mov	r3, r8
	mov	r2, r9
	mov	r1, r7
	bl	protocol_dict_get_data
	mov	r2, r8
	mov	r1, fp
	mov	r0, r9
	bl	memcmp
	mov	r10, r0
	cmp	r0, #0
	bne	.L185
	ldr	r3, [sp, #40]
	ldr	r2, .L215+12
	ldr	r1, .L215+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #28]
	cbz	r3, .L194
	ldr	r1, [r4, #40]
	mov	r0, r10
.L214:
	blx	r3
	b	.L194
.L184:
	cmp	r0, #1
	bne	.L188
.L194:
	mov	r0, r5
	bl	free
	mov	r0, fp
	bl	free
	mov	r0, r9
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	free
.L197:
	str	r6, [sp, #32]
	b	.L180
.L216:
	.align	2
.L215:
	.word	.LC17
	.word	.LC2
	.word	.LC18
	.word	.LC19
	.size	lfrfid_worker_mode_write_and_set_pass_process, .-lfrfid_worker_mode_write_and_set_pass_process
	.global	lfrfid_worker_modes
	.section	.rodata.lfrfid_worker_modes,"a"
	.align	2
	.type	lfrfid_worker_modes, %object
	.size	lfrfid_worker_modes, 28
lfrfid_worker_modes:
	.word	0
	.word	lfrfid_worker_mode_read_process
	.word	lfrfid_worker_mode_write_process
	.word	lfrfid_worker_mode_write_and_set_pass_process
	.word	lfrfid_worker_mode_emulate_process
	.word	lfrfid_worker_mode_read_raw_process
	.word	lfrfid_worker_mode_emulate_raw_process
