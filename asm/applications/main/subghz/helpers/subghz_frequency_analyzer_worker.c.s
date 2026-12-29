@ Main firmware build of applications/main/subghz/helpers/subghz_frequency_analyzer_worker.c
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
	.file	"subghz_frequency_analyzer_worker.c"
	.text
	.section	.text.subghz_frequency_analyzer_worker_load_registers,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_load_registers, %function
subghz_frequency_analyzer_worker_load_registers:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, .L4
	ldr	r5, .L4
	bl	furi_hal_spi_acquire
	adds	r4, r4, #1
.L2:
	ldrb	r1, [r4, #-1]	@ zero_extendqisi2
	adds	r4, r4, #2
	cbnz	r1, .L3
	pop	{r3, r4, r5, lr}
	ldr	r0, .L4
	b	furi_hal_spi_release
.L3:
	ldrb	r2, [r4, #-2]	@ zero_extendqisi2
	mov	r0, r5
	bl	cc1101_write_reg
	b	.L2
.L5:
	.align	2
.L4:
	.word	furi_hal_spi_bus_handle_subghz
	.size	subghz_frequency_analyzer_worker_load_registers, .-subghz_frequency_analyzer_worker_load_registers
	.global	__aeabi_f2d
	.section	.rodata.subghz_frequency_analyzer_worker_thread.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"RSSI: avg %f, max %f at %lu, min %f\000"
.LC1:
	.ascii	"SubghzFrequencyAnalyzerWorker\000"
@ Furi log format
.LC2:
	.ascii	"#:%lu:%f\000"
@ Furi log format
.LC3:
	.ascii	"=:%lu:%f\000"
@ Furi log format
.LC4:
	.ascii	"~:%lu:%f\000"
	.section	.text.subghz_frequency_analyzer_worker_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_thread, %function
subghz_frequency_analyzer_worker_thread:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8, d9, d10}
	sub	sp, sp, #44
	mov	r4, r0
	bl	furi_hal_subghz_reset
	ldr	r0, .L84
	vldr.32	s19, .L84+4
	bl	furi_hal_spi_acquire
	ldr	r0, .L84
	bl	cc1101_flush_rx
	ldr	r0, .L84
	bl	cc1101_flush_tx
	movs	r2, #47
	movs	r1, #2
	ldr	r0, .L84
	bl	cc1101_write_reg
	movs	r2, #127
	movs	r1, #17
	ldr	r0, .L84
	bl	cc1101_write_reg
	movs	r2, #7
	movs	r1, #27
	ldr	r0, .L84
	bl	cc1101_write_reg
	movs	r2, #8
	movs	r1, #28
	ldr	r0, .L84
	bl	cc1101_write_reg
	movs	r2, #48
	movs	r1, #29
	ldr	r0, .L84
	bl	cc1101_write_reg
	ldr	r0, .L84
	bl	furi_hal_spi_release
	movs	r0, #0
	bl	furi_hal_subghz_set_path
	movs	r6, #0
	mov	r5, r6
	mov	r10, r6
	vmov.f32	s20, s19
.L7:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cbnz	r3, .L43
.L44:
	bl	furi_hal_subghz_idle
	bl	furi_hal_subghz_sleep
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	vldm	sp!, {d8-d10}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L43:
	bl	furi_get_tick
	mov	r8, r0
	movs	r0, #11
	bl	furi_ms_to_ticks
	mov	r7, r0
.L8:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L9
.L12:
	bl	furi_hal_subghz_idle
	ldr	r0, .L84+8
	vldr.32	s17, .L84+12
	vldr.32	s18, .L84+4
	ldr	fp, .L84+60
	bl	subghz_frequency_analyzer_worker_load_registers
	movs	r7, #0
	mov	r8, r7
	vmov.f32	s16, #2.6e+1
.L10:
	ldr	r0, [r4, #24]
	bl	subghz_setting_get_frequency_count
	cmp	r0, r7
	bhi	.L17
.L13:
	vmov	r0, s17
	bl	__aeabi_f2d
	strd	r0, [sp, #32]
	vmov	r0, s16
	bl	__aeabi_f2d
	vldr.64	d7, [sp, #32]
	vstr.64	d7, [sp, #8]
	vmov	s15, r8	@ int
	vcvt.f32.u32	s15, s15
	strd	r0, [sp, #24]
	vdiv.f32	s15, s18, s15
	str	r5, [sp, #16]
	vmov	r0, s15
	bl	__aeabi_f2d
	ldr	r2, .L84+16
	strd	r0, [sp]
	ldr	r1, .L84+20
	movs	r0, #6
	bl	furi_log_print_format
	vldr.32	s15, [r4, #32]
	vcmpe.f32	s15, s17
	vmrs	APSR_nzcv, FPSCR
	bpl	.L78
	bl	furi_hal_subghz_idle
	ldr	r0, .L84+24
	vldr.32	s16, .L84+12
	ldr	r8, .L84
	bl	subghz_frequency_analyzer_worker_load_registers
	sub	r7, r5, #299008
	add	fp, r5, #299008
	sub	r7, r7, #992
	add	fp, fp, #992
.L20:
	cmp	fp, r7
	bhi	.L24
.L18:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L44
	vldr.32	s15, [r4, #32]
	vcmpe.f32	s15, s16
	vmrs	APSR_nzcv, FPSCR
	bpl	.L80
	vmov	r0, s16
	bl	__aeabi_f2d
	mov	r3, r6
	strd	r0, [sp]
	ldr	r2, .L84+28
	ldr	r1, .L84+20
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #20
	vldr.32	s1, .L84+4
	vldr.32	s0, [r4, #28]
	strb	r3, [r4, #5]
	bl	float_is_equal
	cmp	r0, #0
	bne	.L48
	vmov	s14, r6	@ int
	vldr.32	s15, [r4, #28]
	vldr.32	s13, .L84+32
	vcvt.f32.u32	s14, s14
	vsub.f32	s14, s14, s15
	vabs.f32	s12, s14
	vcmpe.f32	s12, s13
	vldr.32	s13, .L84+36
	vldr.32	s12, .L84+40
	vmrs	APSR_nzcv, FPSCR
	it	le
	vmovle.f32	s13, s12
	vfma.f32	s15, s14, s13
	vstr.32	s15, [r4, #28]
	vcvt.u32.f32	s15, s15
	vmov	r7, s15	@ int
.L28:
	ldr	r3, [r4, #36]
	cmp	r3, #0
	bne	.L31
.L33:
	mov	r10, r6
	mov	r6, r7
.L32:
	vmov.f32	s19, s16
	b	.L7
.L9:
	bl	furi_get_tick
	sub	r0, r0, r8
	cmp	r7, r0
	bls	.L12
	movs	r0, #1
	bl	furi_delay_tick
	b	.L8
.L17:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L13
	ldr	r0, [r4, #24]
	mov	r1, r7
	bl	subghz_setting_get_frequency
	mov	r9, r0
	bl	furi_hal_subghz_is_frequency_valid
	cmp	r0, #0
	beq	.L14
	ldr	r3, .L84+44
	cmp	r9, r3
	beq	.L14
	ldr	r3, .L84+48
	cmp	r9, r3
	beq	.L14
	cmp	r9, fp
	beq	.L14
	ldr	r3, .L84+52
	cmp	r9, r3
	bhi	.L14
	ldr	r0, .L84
	bl	furi_hal_spi_acquire
	ldr	r0, .L84
	bl	cc1101_switch_to_idle
	mov	r1, r7
	ldr	r0, [r4, #24]
	bl	subghz_setting_get_frequency
	mov	r1, r0
	ldr	r0, .L84
	bl	cc1101_set_frequency
	mov	r9, r0
	ldr	r0, .L84
	bl	cc1101_calibrate
	ldr	r0, .L84
	movw	r2, #10000
	movs	r1, #0
	bl	cc1101_wait_status_state
	cbnz	r0, .L15
.L83:
	mov	ip, #2
	.syntax unified
	sukima305:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	ldr	r0, .L84
	bl	cc1101_switch_to_rx
	ldr	r0, .L84
	bl	furi_hal_spi_release
	movs	r0, #2
	bl	furi_delay_ms
	bl	furi_hal_subghz_get_rssi
	vcmp.f32	s16, s0
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f32	s17, s0
	it	gt
	vmovgt.f32	s16, s0
	vadd.f32	s18, s18, s0
	vmrs	APSR_nzcv, FPSCR
	add	r8, r8, #1
	itt	mi
	vmovmi.f32	s17, s0
	movmi	r5, r9
.L14:
	adds	r7, r7, #1
	b	.L10
.L24:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L18
	mov	r0, r7
	bl	furi_hal_subghz_is_frequency_valid
	cbz	r0, .L21
	mov	r0, r8
	bl	furi_hal_spi_acquire
	mov	r0, r8
	bl	cc1101_switch_to_idle
	mov	r1, r7
	mov	r0, r8
	bl	cc1101_set_frequency
	mov	r9, r0
	mov	r0, r8
	bl	cc1101_calibrate
	movw	r2, #10000
	movs	r1, #0
	mov	r0, r8
	bl	cc1101_wait_status_state
	cmp	r0, #0
	beq	.L83
	mov	r0, r8
	bl	cc1101_switch_to_rx
	mov	r0, r8
	bl	furi_hal_spi_release
	movs	r0, #2
	bl	furi_delay_ms
	bl	furi_hal_subghz_get_rssi
	vmov	r0, s0
	vmov.f32	s18, s0
	bl	__aeabi_f2d
	ldr	r2, .L84+56
	strd	r0, [sp]
	mov	r3, r9
	ldr	r1, .L84+20
	movs	r0, #6
	bl	furi_log_print_format
	vcmpe.f32	s18, s16
	vmrs	APSR_nzcv, FPSCR
	bgt	.L23
.L21:
	vmov.f32	s18, s16
	mov	r9, r6
.L23:
	add	r7, r7, #19968
	adds	r7, r7, #32
	vmov.f32	s16, s18
	mov	r6, r9
	b	.L20
.L78:
	vldr.32	s16, .L84+12
	b	.L18
.L48:
	mov	r7, r6
	b	.L28
.L31:
	ldr	r0, [r4, #40]
	movs	r2, #1
	vmov.f32	s0, s16
	mov	r1, r7
	blx	r3
	b	.L33
.L85:
	.align	2
.L84:
	.word	furi_hal_spi_bus_handle_subghz
	.word	0
	.word	subghz_preset_ook_650khz
	.word	-1023541248
	.word	.LC0
	.word	.LC1
	.word	subghz_preset_ook_58khz
	.word	.LC3
	.word	1223959552
	.word	1063675494
	.word	1022739087
	.word	462750000
	.word	467750000
	.word	920000000
	.word	.LC2
	.word	464000000
.L80:
	vcmpe.f32	s15, s17
	vmrs	APSR_nzcv, FPSCR
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	bpl	.L81
	cmp	r2, #9
	bhi	.L36
	vldr.64	d7, [sp, #32]
	mov	r3, r5
	vstr.64	d7, [sp]
	ldr	r2, .L86
	ldr	r1, .L86+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #20
	vldr.32	s1, .L86+8
	vldr.32	s0, [r4, #28]
	strb	r3, [r4, #5]
	bl	float_is_equal
	cbnz	r0, .L50
	vmov	s14, r5	@ int
	vldr.32	s15, [r4, #28]
	vldr.32	s13, .L86+12
	vcvt.f32.u32	s14, s14
	vsub.f32	s14, s14, s15
	vabs.f32	s12, s14
	vcmpe.f32	s12, s13
	vldr.32	s13, .L86+16
	vldr.32	s12, .L86+20
	vmrs	APSR_nzcv, FPSCR
	it	le
	vmovle.f32	s13, s12
	vfma.f32	s15, s14, s13
	vstr.32	s15, [r4, #28]
	vcvt.u32.f32	s15, s15
	vmov	r7, s15	@ int
.L37:
	ldr	r3, [r4, #36]
	cbz	r3, .L40
	ldr	r0, [r4, #40]
	movs	r2, #1
	vmov.f32	s0, s17
	mov	r1, r7
	blx	r3
.L40:
	mov	r10, r5
	vmov.f32	s16, s17
	mov	r5, r7
	b	.L32
.L50:
	mov	r7, r5
	b	.L37
.L81:
	cbz	r2, .L41
.L36:
	subs	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #18
	strb	r2, [r4, #5]
	bne	.L42
	ldr	r3, [r4, #36]
	cbz	r3, .L42
	movs	r2, #0
	vmov.f32	s0, s19
	mov	r1, r10
.L82:
	ldr	r0, [r4, #40]
	blx	r3
.L42:
	vmov.f32	s16, s19
	b	.L32
.L41:
	ldr	r3, [r4, #36]
	vstr.32	s20, [r4, #28]
	cmp	r3, #0
	beq	.L42
	vldr.32	s0, .L86+8
	mov	r1, r2
	b	.L82
.L87:
	.align	2
.L86:
	.word	.LC4
	.word	.LC1
	.word	0
	.word	1223959552
	.word	1063675494
	.word	1022739087
	.size	subghz_frequency_analyzer_worker_thread, .-subghz_frequency_analyzer_worker_thread
	.section	.rodata.subghz_frequency_analyzer_worker_alloc.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"SubGhzFAWorker\000"
	.section	.text.subghz_frequency_analyzer_worker_alloc,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_alloc, %function
subghz_frequency_analyzer_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #44
	bl	malloc
	ldr	r2, .L89
	mov	r4, r0
	mov	r3, r0
	mov	r1, #2048
	ldr	r0, .L89+4
	bl	furi_thread_alloc_ex
	str	r0, [r4]
	ldr	r0, [r5, #8]
	bl	subghz_txrx_get_setting
	ldr	r3, [r5, #152]
	str	r0, [r4, #24]
	ldr	r3, [r3, #12]	@ float
	str	r3, [r4, #32]	@ float
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L90:
	.align	2
.L89:
	.word	subghz_frequency_analyzer_worker_thread
	.word	.LC5
	.size	subghz_frequency_analyzer_worker_alloc, .-subghz_frequency_analyzer_worker_alloc
	.section	.text.subghz_frequency_analyzer_worker_free,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_free, %function
subghz_frequency_analyzer_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_frequency_analyzer_worker_free, .-subghz_frequency_analyzer_worker_free
	.section	.text.subghz_frequency_analyzer_worker_set_pair_callback,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_worker_set_pair_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_set_pair_callback, %function
subghz_frequency_analyzer_worker_set_pair_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #36]
	bx	lr
	.size	subghz_frequency_analyzer_worker_set_pair_callback, .-subghz_frequency_analyzer_worker_set_pair_callback
	.section	.text.subghz_frequency_analyzer_worker_start,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_worker_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_start, %function
subghz_frequency_analyzer_worker_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	movs	r3, #1
	strb	r3, [r0, #4]
	ldr	r0, [r0]
	b	furi_thread_start
	.size	subghz_frequency_analyzer_worker_start, .-subghz_frequency_analyzer_worker_start
	.section	.text.subghz_frequency_analyzer_worker_stop,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_worker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_stop, %function
subghz_frequency_analyzer_worker_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	movs	r3, #0
	strb	r3, [r0, #4]
	ldr	r0, [r0]
	b	furi_thread_join
	.size	subghz_frequency_analyzer_worker_stop, .-subghz_frequency_analyzer_worker_stop
	.section	.text.subghz_frequency_analyzer_worker_is_running,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_worker_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_is_running, %function
subghz_frequency_analyzer_worker_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	bx	lr
	.size	subghz_frequency_analyzer_worker_is_running, .-subghz_frequency_analyzer_worker_is_running
	.section	.text.subghz_frequency_analyzer_worker_set_trigger_level,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_worker_set_trigger_level
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_set_trigger_level, %function
subghz_frequency_analyzer_worker_set_trigger_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vstr.32	s0, [r0, #32]
	bx	lr
	.size	subghz_frequency_analyzer_worker_set_trigger_level, .-subghz_frequency_analyzer_worker_set_trigger_level
	.section	.text.subghz_frequency_analyzer_worker_get_trigger_level,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_worker_get_trigger_level
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_worker_get_trigger_level, %function
subghz_frequency_analyzer_worker_get_trigger_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vldr.32	s0, [r0, #32]
	bx	lr
	.size	subghz_frequency_analyzer_worker_get_trigger_level, .-subghz_frequency_analyzer_worker_get_trigger_level
	.section	.text.subghz_frequency_analyzer_get_nearest_frequency,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_get_nearest_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_get_nearest_frequency, %function
subghz_frequency_analyzer_get_nearest_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r6, #0
	mov	r7, r0
	mov	r5, r1
	mov	r4, r6
.L99:
	ldr	r0, [r7, #24]
	bl	subghz_setting_get_frequency_count
	cmp	r0, r6
	bhi	.L102
	movs	r4, #0
	b	.L98
.L102:
	ldr	r0, [r7, #24]
	mov	r1, r6
	bl	subghz_setting_get_frequency
	cbz	r0, .L103
	cmp	r0, r5
	beq	.L104
	bls	.L100
	cmp	r4, r5
	bcs	.L100
	subs	r3, r0, r5
	subs	r5, r5, r4
	cmp	r3, r5
	it	cc
	movcc	r4, r0
.L98:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L103:
	mov	r0, r4
.L100:
	adds	r6, r6, #1
	mov	r4, r0
	b	.L99
.L104:
	mov	r4, r5
	b	.L98
	.size	subghz_frequency_analyzer_get_nearest_frequency, .-subghz_frequency_analyzer_get_nearest_frequency
	.section	.rodata.subghz_preset_ook_650khz,"a"
	.type	subghz_preset_ook_650khz, %object
	.size	subghz_preset_ook_650khz, 4
subghz_preset_ook_650khz:
	.ascii	"\020\027"
	.ascii	"\000\000"
	.section	.rodata.subghz_preset_ook_58khz,"a"
	.type	subghz_preset_ook_58khz, %object
	.size	subghz_preset_ook_58khz, 4
subghz_preset_ook_58khz:
	.ascii	"\020\367"
	.ascii	"\000\000"
@ The same code is also used as:
	.global	icon_get_frame_count
	.thumb_set	icon_get_frame_count, subghz_frequency_analyzer_worker_is_running
