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
	.section	.text.lfrfid_worker_write_result,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_write_result, %function
lfrfid_worker_write_result:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	ldr	r2, [r3, #28]
	cbz	r2, .L1
	ldr	r1, [r3, #40]
	bx	r2	@ indirect register sibling call
.L1:
	bx	lr
	.size	lfrfid_worker_write_result, .-lfrfid_worker_write_result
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
.L4:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	cbz	r0, .L5
	mov	r0, r5
	bl	lfrfid_raw_worker_stop
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	lfrfid_raw_worker_free
.L5:
	movs	r0, #100
	bl	furi_delay_ms
	b	.L4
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
	beq	.L7
	cmp	r3, #2
	bne	.L8
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #32]
	vldr.32	s0, .L13
	vmov.f32	s1, #2.5e-1
.L12:
	ldr	r1, [r4]
	bl	lfrfid_raw_worker_start_read
.L10:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	cbz	r0, .L11
	mov	r0, r5
	bl	lfrfid_raw_worker_stop
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	lfrfid_raw_worker_free
.L7:
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #32]
	vldr.32	s0, .L13+4
	vmov.f32	s1, #5.0e-1
	b	.L12
.L8:
	ldr	ip, .L13+8
	.syntax unified
	sukima102:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	movs	r0, #100
	bl	furi_delay_ms
	b	.L10
.L14:
	.align	2
.L13:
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
.L17:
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
	beq	.L17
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
	bne	.L17
	ldr	r3, .L28
	str	r8, [sp]
	mov	r2, #1024
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_rfid_tim_emulate_dma_start
	mov	r10, #0
.L23:
	movs	r3, #100
	movs	r2, #4
	add	r1, sp, #12
	mov	r0, r8
	str	r10, [sp, #12]
	bl	furi_stream_buffer_receive
	cmp	r0, #4
	bne	.L19
	ldr	r3, [sp, #12]
	subs	r2, r3, #1
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
	add	fp, r4, r3, lsl #11
	add	r5, fp, #2048
.L21:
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
	beq	.L21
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
	bne	.L21
.L19:
	mov	r0, r7
	bl	lfrfid_worker_check_for_stop
	cmp	r0, #0
	beq	.L23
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
.L29:
	.align	2
.L28:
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
	cbz	r2, .L32
	movs	r3, #0
	strb	r3, [r4, #8]
.L31:
	pop	{r4, r5, r6, pc}
.L32:
	cmp	r1, #16
	ldr	r0, [r4, #4]
	bhi	.L34
	cbz	r3, .L42
	movs	r3, #1
	strb	r3, [r4, #8]
.L42:
	pop	{r4, r5, r6, lr}
	b	varint_pair_reset
.L34:
	mov	r2, r1
	mov	r1, r3
	bl	varint_pair_pack
	cmp	r0, #0
	beq	.L31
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
	b	.L42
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
.L44:
	cmp	r5, r4
	bne	.L46
.L43:
	pop	{r4, r5, r6, pc}
.L46:
	mov	r0, r6
	bl	lfrfid_worker_check_for_stop
	cmp	r0, #0
	bne	.L43
	movs	r0, #50
	bl	furi_delay_ms
	adds	r4, r4, #1
	b	.L44
	.size	lfrfid_worker_delay, .-lfrfid_worker_delay
	.section	.rodata.lfrfid_worker_read_internal.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Start ASK\000"
.LC2:
	.ascii	"LfRfidWorker\000"
@ Furi log format
.LC3:
	.ascii	"Start PSK\000"
@ Furi log format
.LC4:
	.ascii	"Read started\000"
@ Furi log format
.LC5:
	.ascii	"Read overrun, recovering\000"
@ Furi log format
.LC6:
	.ascii	"can't unpack varint pair\000"
.LC7:
	.ascii	" \000"
.LC8:
	.ascii	"%02X\000"
@ Furi log format
.LC9:
	.ascii	"%s, %zu, [%s]\000"
@ Furi log format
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
	bpl	.L49
	vldr.32	s0, .L114
	vmov.f32	s1, #5.0e-1
	bl	furi_hal_rfid_tim_read_start
	ldr	r2, .L114+4
	ldr	r1, .L114+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #24]
	cbz	r3, .L51
	ldr	r2, [r4, #40]
	mov	r1, #-1
	movs	r0, #4
.L111:
	blx	r3
.L51:
	mov	r1, #450
	mov	r0, r4
	bl	lfrfid_worker_delay
	ldr	r0, [r4, #44]
	vldr.32	s16, .L114+12
	bl	protocol_dict_decoders_start
	bl	varint_pair_alloc
	movs	r1, #16
	str	r0, [sp, #88]
	mov	r0, #512
	bl	buffer_stream_alloc
	add	r1, sp, #84
	str	r0, [sp, #84]
	ldr	r0, .L114+16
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
	ldr	r2, .L114+20
	str	r0, [sp, #48]
	ldr	r1, .L114+8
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
.L53:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	cmp	r0, #0
	bne	.L78
	movs	r1, #100
	ldr	r0, [sp, #84]
	bl	buffer_stream_receive
	str	r0, [sp, #24]
	ldr	r0, [sp, #84]
	bl	buffer_stream_get_overrun_count
	mov	r7, r0
	cbz	r0, .L55
	ldr	r2, .L114+24
	ldr	r1, .L114+8
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [sp, #84]
	bl	buffer_stream_reset
	b	.L53
.L49:
	vldr.32	s0, .L114+28
	vmov.f32	s1, #2.5e-1
	bl	furi_hal_rfid_tim_read_start
	ldr	r2, .L114+32
	ldr	r1, .L114+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #24]
	cmp	r3, #0
	beq	.L51
	ldr	r2, [r4, #40]
	mov	r1, #-1
	movs	r0, #5
	b	.L111
.L55:
	ldr	r3, [sp, #24]
	cmp	r3, #0
	beq	.L53
	mov	r0, r3
	bl	buffer_get_size
	str	r0, [sp, #52]
	ldr	r0, [sp, #24]
	vldr.32	s17, .L114+36
	bl	buffer_get_data
	str	r7, [sp, #16]
	str	r0, [sp, #56]
.L57:
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #52]
	cmp	r3, r2
	bcs	.L73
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
	bne	.L58
	ldr	r2, .L114+40
	ldr	r1, .L114+8
	movs	r0, #2
	bl	furi_log_print_format
.L73:
	ldr	r0, [sp, #24]
	bl	buffer_reset
	ldr	r3, [sp, #44]
	ldr	r3, [r3]
	adds	r3, r3, #1
	bne	.L54
	bl	furi_get_tick
	ldr	r3, [sp, #48]
	subs	r0, r0, r3
	ldr	r3, [sp, #60]
	cmp	r0, r3
	bls	.L53
	movs	r3, #2
.L113:
	str	r3, [sp, #32]
.L54:
	ldr	r2, .L114+44
	ldr	r1, .L114+8
	movs	r0, #5
	bl	furi_log_print_format
	cmp	r8, #-1
	beq	.L76
	ldr	r3, [r4, #24]
	cbz	r3, .L76
	ldr	r2, [r4, #40]
	mov	r1, r8
	movs	r0, #3
	blx	r3
.L76:
	cbz	r6, .L77
	ldr	r3, [r4, #24]
	cbz	r3, .L77
	ldr	r2, [r4, #40]
	mov	r1, r8
	movs	r0, #1
	blx	r3
.L77:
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
.L58:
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
	bls	.L60
	ldr	r5, [r4, #24]
	cbz	r5, .L112
	vmov	s15, fp	@ int
	vcvt.f32.u32	s13, s15
	vmov	s15, r10	@ int
	vcvt.f32.u32	s14, s15
	vdiv.f32	s15, s13, s14
	vcmpe.f32	s15, s16
	vmrs	APSR_nzcv, FPSCR
	ble	.L61
	vcmpe.f32	s15, s17
	vmrs	APSR_nzcv, FPSCR
	bpl	.L61
	cbnz	r6, .L80
	mov	r0, r6
	ldr	r2, [r4, #40]
	mov	r1, #-1
	blx	r5
	mov	r6, r7
.L80:
	movs	r5, #0
.L112:
	mov	fp, r5
	mov	r10, r5
.L60:
	movs	r2, #1
	ldr	r3, [sp, #76]
	ldr	r1, [sp, #40]
	ldr	r0, [r4, #44]
	bl	protocol_dict_decoders_feed_by_feature
	adds	r2, r0, #1
	mov	r7, r0
	bne	.L64
	ldrd	r2, r3, [sp, #72]
	ldr	r1, [sp, #40]
	ldr	r0, [r4, #44]
	subs	r3, r2, r3
	movs	r2, #0
	bl	protocol_dict_decoders_feed_by_feature
	adds	r3, r0, #1
	mov	r7, r0
	beq	.L57
.L64:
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
	bne	.L66
	ldr	r2, [sp, #28]
	ldr	r1, [sp, #20]
	ldr	r0, [sp, #36]
	bl	memcmp
	mov	r9, r0
	cmp	r0, #0
	bne	.L67
	ldr	r3, [sp, #12]
	ldr	r0, [r4, #44]
	adds	r3, r3, #1
	mov	r1, r8
	str	r3, [sp, #12]
	bl	protocol_dict_get_validate_count
	ldr	r3, [sp, #12]
	cmp	r3, r0
	bcc	.L68
	ldr	r3, [sp, #44]
	str	r9, [sp, #32]
	str	r8, [r3]
	b	.L73
.L61:
	cbz	r6, .L81
	ldr	r2, [r4, #40]
	mov	r1, #-1
	movs	r0, #1
	blx	r5
	movs	r6, #0
.L81:
	mov	r5, r6
	mov	fp, r6
	mov	r10, r6
	b	.L60
.L115:
	.align	2
.L114:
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
.L66:
	cmp	r8, #-1
	bne	.L67
	ldr	r3, [r4, #24]
	cbz	r3, .L67
	ldr	r2, [r4, #40]
	mov	r1, r7
	movs	r0, #2
	blx	r3
.L67:
	ldr	r2, [sp, #28]
	ldr	r1, [sp, #20]
	ldr	r0, [sp, #36]
	bl	memcpy
	movs	r3, #0
	str	r3, [sp, #12]
	mov	r8, r7
.L68:
	bl	furi_log_get_level
	cmp	r0, #4
	bls	.L69
	bl	furi_string_alloc
	movs	r3, #0
	mov	r9, r0
.L70:
	ldr	r1, [sp, #28]
	uxtb	r2, r3
	cmp	r1, r2
	bhi	.L72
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
	ldr	r2, .L116
	ldr	r1, .L116+4
	mov	r3, r7
	bl	furi_log_print_format
	mov	r0, r9
	bl	furi_string_free
.L69:
	ldr	r0, [r4, #44]
	bl	protocol_dict_decoders_start
	b	.L57
.L72:
	cbz	r2, .L71
	ldr	r1, .L116+8
	mov	r0, r9
	strd	r2, r3, [sp, #64]
	bl	furi_string_cat_printf
	ldrd	r2, r3, [sp, #64]
.L71:
	str	r3, [sp, #64]
	ldr	r3, [sp, #20]
	ldr	r1, .L116+12
	ldrb	r2, [r3, r2]	@ zero_extendqisi2
	mov	r0, r9
	bl	furi_string_cat_printf
	ldr	r3, [sp, #64]
	adds	r3, r3, #1
	b	.L70
.L78:
	movs	r3, #1
	b	.L113
.L117:
	.align	2
.L116:
	.word	.LC9
	.word	.LC2
	.word	.LC7
	.word	.LC8
	.size	lfrfid_worker_read_internal, .-lfrfid_worker_read_internal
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
	beq	.L121
	cbz	r5, .L126
	movs	r5, #1
.L121:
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
	bls	.L122
	movs	r1, #50
	mov	r0, r4
	bl	lfrfid_worker_delay
	b	.L121
.L126:
	movs	r5, #1
.L120:
	add	r3, sp, #4
	mov	r2, #2000
	mov	r1, r5
	mov	r0, r4
	bl	lfrfid_worker_read_internal
	cmp	r0, #1
	bls	.L122
	rsb	r5, r5, #3
	movs	r1, #50
	mov	r0, r4
	uxtb	r5, r5
	bl	lfrfid_worker_delay
	b	.L120
.L122:
	cbnz	r0, .L118
	ldr	r3, [r4, #24]
	cbz	r3, .L118
	ldr	r2, [r4, #40]
	ldr	r1, [sp, #4]
	movs	r0, #6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	bx	r3	@ indirect register sibling call
.L118:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	lfrfid_worker_mode_read_process, .-lfrfid_worker_mode_read_process
	.section	.rodata.t5577_trace.str1.1,"aMS",%progbits,1
@ Furi log format
.LC11:
	.ascii	"%s\000"
@ Furi log format
.LC12:
	.ascii	"\012Block %u %08lX\000"
@ Furi log format
.LC13:
	.ascii	"Mask: %u\000"
@ Furi log format
.LC14:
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
	bne	.L134
	ldr	r3, [sp, #64]
	ldr	r2, .L138
	ldr	r1, .L138+4
	ldr	r6, .L138+8
	bl	furi_log_print_format
	mov	r5, r4
	movs	r4, #0
.L136:
	ldr	r3, [r5], #4
	str	r3, [sp]
	ldr	r1, .L138+4
	mov	r3, r4
	mov	r2, r6
	movs	r0, #6
	adds	r4, r4, #1
	bl	furi_log_print_format
	cmp	r4, #8
	bne	.L136
	ldrb	r3, [sp, #60]	@ zero_extendqisi2
	ldr	r2, .L138+12
	ldr	r1, .L138+4
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r3, [sp, #56]
	ldr	r2, .L138+16
	ldr	r1, .L138+4
	movs	r0, #6
	bl	furi_log_print_format
.L134:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	add	sp, sp, #16
	bx	lr
.L139:
	.align	2
.L138:
	.word	.LC11
	.word	.LC2
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.size	t5577_trace, .-t5577_trace
	.section	.rodata.lfrfid_worker_write.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"Data write with pass\000"
.LC16:
	.ascii	"Data write\000"
.LC17:
	.ascii	"Write with password\000"
.LC18:
	.ascii	"Unknown write type\000"
@ Furi log format
.LC19:
	.ascii	"Write with password %08lX success\000"
	.section	.text.lfrfid_worker_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_write, %function
lfrfid_worker_write:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	ldrb	r8, [r0, #48]	@ zero_extendqisi2
	sub	sp, sp, #68
	movs	r0, #72
	mov	r7, r1
	bl	malloc
	mov	r5, r0
	cbz	r7, .L141
	movs	r3, #0
	strb	r3, [r0]
	mov	r2, r0
	mov	r1, r8
	ldr	r0, [r4, #44]
	bl	protocol_dict_get_write_data
	cbnz	r0, .L141
	mov	r0, r4
	movs	r1, #1
	bl	lfrfid_worker_write_result
	mov	r0, r5
.L175:
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	free
.L141:
	bl	furi_get_tick
	mov	r1, r8
	str	r0, [sp, #48]
	ldr	r0, [r4, #44]
	bl	protocol_dict_get_data_size
	mov	r6, r0
	bl	malloc
	mov	fp, r0
	mov	r0, r6
	bl	malloc
	mov	r10, #0
	str	r0, [sp, #32]
	mov	r3, r6
	ldr	r0, [r4, #44]
	mov	r2, fp
	mov	r1, r8
	bl	protocol_dict_get_data
	str	r10, [sp, #36]
.L142:
	mov	r0, r4
	bl	lfrfid_worker_check_for_stop
	mov	r9, r0
	cmp	r0, #0
	bne	.L160
	cmp	r7, #0
	beq	.L143
	ldr	r2, .L176
	ldr	r1, .L176+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #5
	bl	furi_delay_ms
	movs	r3, #129
	ldr	r0, [r4, #40]
	ldr	r2, [r5, #36]
	strb	r3, [r5, #40]
	movs	r1, #1
.L144:
	uxtb	r3, r9
	cmp	r3, r2
	add	r9, r9, #1
	bcc	.L146
	ldr	r3, [r5, #4]
	orr	r3, r3, #16
	str	r3, [r5, #4]
	movs	r1, #4
	adds	r0, r0, #112
	bl	bit_lib_bytes_to_num_be
	ldr	r3, .L176+8
	str	r0, [r5, #32]
	add	lr, r5, #20
	str	r3, [sp, #24]
	ldmia	lr!, {r0, r1, r2, r3}
	mov	ip, sp
	stmia	ip!, {r0, r1, r2, r3}
	ldm	lr, {r0, r1}
	stm	ip, {r0, r1}
	add	r9, r5, #4
	ldm	r9, {r0, r1, r2, r3}
	bl	t5577_trace
	movs	r3, #0
	movs	r2, #1
	mov	r1, r3
	mov	r0, r9
	bl	t5577_write_with_mask
.L147:
	mov	r3, #-1
	mov	r1, r8
	ldr	r0, [r4, #44]
	str	r3, [sp, #60]
	bl	protocol_dict_get_features
	add	r3, sp, #60
	uxtb	r1, r0
	mov	r2, #2000
	mov	r0, r4
	bl	lfrfid_worker_read_internal
	cmp	r0, #0
	bne	.L152
	ldr	r3, [sp, #60]
	cmp	r8, r3
	bne	.L153
	ldr	r2, [sp, #32]
	ldr	r0, [r4, #44]
	mov	r1, r8
	mov	r3, r6
	bl	protocol_dict_get_data
	ldr	r0, [sp, #32]
	mov	r2, r6
	mov	r1, fp
	bl	memcmp
	cmp	r0, #0
	bne	.L153
	cbz	r7, .L154
	ldr	r3, [r5, #32]
	ldr	r2, .L176+12
	ldr	r1, .L176+4
	movs	r0, #5
	bl	furi_log_print_format
.L154:
	movs	r1, #0
	mov	r0, r4
	bl	lfrfid_worker_write_result
.L160:
	mov	r0, r5
	bl	free
	mov	r0, fp
	bl	free
	ldr	r0, [sp, #32]
	b	.L175
.L143:
	ldr	r2, .L176+16
	ldr	r1, .L176+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #5
	bl	furi_delay_ms
	adds	r3, r5, #1
	str	r7, [sp, #44]
	mov	r9, r7
	str	r3, [sp, #52]
.L145:
	movs	r2, #71
	movs	r1, #0
	ldr	r0, [sp, #52]
	bl	memset
	ldrb	r1, [r4, #48]	@ zero_extendqisi2
	ldr	r0, [r4, #44]
	strb	r9, [r5]
	mov	r3, r6
	mov	r2, fp
	bl	protocol_dict_set_data
	ldrb	r1, [r4, #48]	@ zero_extendqisi2
	ldr	r0, [r4, #44]
	mov	r2, r5
	bl	protocol_dict_get_write_data
	str	r0, [sp, #40]
	cbz	r0, .L148
	mov	r0, r5
	ldrb	r3, [r0], #4	@ zero_extendqisi2
	cbnz	r3, .L149
	bl	t5577_write
.L150:
	ldr	r3, [sp, #40]
	str	r3, [sp, #44]
.L148:
	cmp	r9, #0
	beq	.L162
	ldr	r3, [sp, #44]
	cmp	r3, #0
	bne	.L147
	movs	r1, #1
	mov	r0, r4
	bl	lfrfid_worker_write_result
	b	.L147
.L146:
	ldrb	ip, [r5, #40]	@ zero_extendqisi2
	lsl	r3, r1, r3
	orr	r3, ip, r3
	strb	r3, [r5, #40]
	b	.L144
.L162:
	mov	r9, #1
	b	.L145
.L149:
	cmp	r3, #1
	bne	.L151
	bl	em4305_write
	b	.L150
.L151:
	ldr	ip, .L176+20
	.syntax unified
	sukima1267:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L153:
	add	r10, r10, #1
	cmp	r10, #5
	bne	.L157
	movs	r1, #2
	mov	r0, r4
	bl	lfrfid_worker_write_result
.L157:
	ldr	r3, [sp, #36]
	cbnz	r3, .L158
	bl	furi_get_tick
	ldr	r3, [sp, #48]
	subs	r0, r0, r3
	movw	r3, #10000
	cmp	r0, r3
	bls	.L159
	movs	r1, #3
	mov	r0, r4
	bl	lfrfid_worker_write_result
.L158:
	movs	r3, #1
	str	r3, [sp, #36]
.L159:
	movs	r1, #50
	mov	r0, r4
	bl	lfrfid_worker_delay
	b	.L142
.L152:
	cmp	r0, #1
	bne	.L157
	b	.L160
.L177:
	.align	2
.L176:
	.word	.LC15
	.word	.LC2
	.word	.LC17
	.word	.LC19
	.word	.LC16
	.word	.LC18
	.size	lfrfid_worker_write, .-lfrfid_worker_write
	.section	.text.lfrfid_worker_mode_write_and_set_pass_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_mode_write_and_set_pass_process, %function
lfrfid_worker_mode_write_and_set_pass_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	b	lfrfid_worker_write
	.size	lfrfid_worker_mode_write_and_set_pass_process, .-lfrfid_worker_mode_write_and_set_pass_process
	.section	.text.lfrfid_worker_mode_write_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_mode_write_process, %function
lfrfid_worker_mode_write_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	lfrfid_worker_write
	.size	lfrfid_worker_mode_write_process, .-lfrfid_worker_mode_write_process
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
