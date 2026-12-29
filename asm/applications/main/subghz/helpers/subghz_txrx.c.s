@ Main firmware build of applications/main/subghz/helpers/subghz_txrx.c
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
	.file	"subghz_txrx.c"
	.text
	.section	.rodata.subghz_txrx_radio_device_power_off.constprop.0.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"power\000"
	.section	.text.subghz_txrx_radio_device_power_off.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_power_off.constprop.0, %function
subghz_txrx_radio_device_power_off.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L2
	mov	r0, r4
	bl	furi_record_open
	movs	r1, #0
	bl	power_enable_otg
	mov	r0, r4
	pop	{r4, lr}
	b	furi_record_close
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	subghz_txrx_radio_device_power_off.constprop.0, .-subghz_txrx_radio_device_power_off.constprop.0
	.section	.text.subghz_txrx_radio_device_power_on.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_power_on.constprop.0, %function
subghz_txrx_radio_device_power_on.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L5
	mov	r0, r4
	bl	furi_record_open
	movs	r1, #1
	bl	power_enable_otg
	mov	r0, r4
	pop	{r4, lr}
	b	furi_record_close
.L6:
	.align	2
.L5:
	.word	.LC0
	.size	subghz_txrx_radio_device_power_on.constprop.0, .-subghz_txrx_radio_device_power_on.constprop.0
	.section	.text.subghz_txrx_free,"ax",%progbits
	.align	1
	.global	subghz_txrx_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_free, %function
subghz_txrx_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #44]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r4, r0
	beq	.L8
	bl	subghz_txrx_radio_device_power_off.constprop.0
	ldr	r0, [r4, #40]
	bl	subghz_devices_end
.L8:
	bl	subghz_devices_deinit
	ldr	r0, [r4]
	bl	subghz_worker_free
	ldr	r0, [r4, #8]
	bl	subghz_receiver_free
	ldr	r0, [r4, #4]
	bl	subghz_environment_free
	ldr	r0, [r4, #20]
	bl	flipper_format_free
	ldr	r3, [r4, #24]
	ldr	r0, [r3]
	bl	furi_string_free
	ldr	r0, [r4, #28]
	bl	subghz_setting_free
	ldr	r0, [r4, #24]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_txrx_free, .-subghz_txrx_free
	.section	.text.subghz_txrx_is_database_loaded,"ax",%progbits
	.align	1
	.global	subghz_txrx_is_database_loaded
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_is_database_loaded, %function
subghz_txrx_is_database_loaded:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #34]	@ zero_extendqisi2
	bx	lr
	.size	subghz_txrx_is_database_loaded, .-subghz_txrx_is_database_loaded
	.section	.text.subghz_txrx_set_preset,"ax",%progbits
	.align	1
	.global	subghz_txrx_set_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_set_preset, %function
subghz_txrx_set_preset:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r3
	ldr	r3, [r0, #24]
	mov	r4, r0
	vpush.64	{d8}
	ldr	r0, [r3]
	vmov.f32	s17, s0
	vmov.f32	s16, s1
	mov	r6, r2
	bl	furi_string_set_str
	ldr	r1, [r4, #24]
	ldr	r3, [sp, #24]
	vstr.32	s17, [r1, #16]
	vstr.32	s16, [r1, #20]
	vldm	sp!, {d8}
	str	r6, [r1, #4]
	str	r5, [r1, #8]
	str	r3, [r1, #12]
	pop	{r4, r5, r6, pc}
	.size	subghz_txrx_set_preset, .-subghz_txrx_set_preset
	.section	.text.subghz_txrx_set_tx_power,"ax",%progbits
	.align	1
	.global	subghz_txrx_set_tx_power
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_set_tx_power, %function
subghz_txrx_set_tx_power:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	r3, r1, #8
	push	{r4, r5, lr}
	subs	r1, r1, #7
	ldrb	r5, [r0, r3]	@ zero_extendqisi2
	ldrb	r4, [r0, r1]	@ zero_extendqisi2
	cbz	r5, .L15
	cbnz	r4, .L16
	cbz	r2, .L17
	ldr	r1, .L24
	add	r2, r2, r1
	ldrb	r2, [r2, #8]	@ zero_extendqisi2
.L22:
	strb	r2, [r0, r3]
.L16:
	pop	{r4, r5, pc}
.L17:
	movs	r2, #192
	b	.L22
.L15:
	cmp	r4, #0
	beq	.L16
	cbz	r2, .L18
	ldr	r3, .L24
	ldrb	r3, [r3, r2]	@ zero_extendqisi2
.L23:
	strb	r3, [r0, r1]
	b	.L16
.L18:
	movs	r3, #192
	b	.L23
.L25:
	.align	2
.L24:
	.word	tx_pa_table.0
	.size	subghz_txrx_set_tx_power, .-subghz_txrx_set_tx_power
	.section	.rodata.subghz_txrx_get_preset_name.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"AM270\000"
.LC2:
	.ascii	"AM650\000"
.LC3:
	.ascii	"FM238\000"
.LC4:
	.ascii	"FM12K\000"
.LC5:
	.ascii	"FM476\000"
.LC6:
	.ascii	"CUSTOM\000"
.LC7:
	.ascii	"\000"
.LC8:
	.ascii	"FuriHalSubGhzPresetOok270Async\000"
.LC9:
	.ascii	"FuriHalSubGhzPresetOok650Async\000"
.LC10:
	.ascii	"FuriHalSubGhzPreset2FSKDev238Async\000"
.LC11:
	.ascii	"FuriHalSubGhzPreset2FSKDev12KAsync\000"
.LC12:
	.ascii	"FuriHalSubGhzPreset2FSKDev476Async\000"
.LC13:
	.ascii	"FuriHalSubGhzPresetCustom\000"
@ Furi log format
.LC14:
	.ascii	"Unknown preset\000"
.LC15:
	.ascii	"SubGhzTxRx\000"
	.section	.text.subghz_txrx_get_preset_name,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_preset_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_preset_name, %function
subghz_txrx_get_preset_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r0, r4
	ldr	r1, .L34
	bl	strcmp
	cbz	r0, .L28
	ldr	r1, .L34+4
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L29
	ldr	r1, .L34+8
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L30
	ldr	r1, .L34+12
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L31
	ldr	r1, .L34+16
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L32
	ldr	r1, .L34+20
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L33
	movs	r0, #2
	ldr	r2, .L34+24
	ldr	r1, .L34+28
	bl	furi_log_print_format
	ldr	r0, .L34+32
.L26:
	pop	{r4, pc}
.L28:
	ldr	r0, .L34+36
	b	.L26
.L29:
	ldr	r0, .L34+40
	b	.L26
.L30:
	ldr	r0, .L34+44
	b	.L26
.L31:
	ldr	r0, .L34+48
	b	.L26
.L32:
	ldr	r0, .L34+52
	b	.L26
.L33:
	ldr	r0, .L34+56
	b	.L26
.L35:
	.align	2
.L34:
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC7
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	subghz_txrx_get_preset_name, .-subghz_txrx_get_preset_name
	.section	.text.subghz_txrx_get_preset,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_preset, %function
subghz_txrx_get_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, [r1, #24]
	mov	r6, r0
	mov	r4, r0
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1}
	stm	r4, {r0, r1}
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	subghz_txrx_get_preset, .-subghz_txrx_get_preset
	.section	.rodata.subghz_txrx_get_frequency_and_modulation.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"%03ld.%02ld\000"
.LC17:
	.ascii	"%s\000"
.LC18:
	.ascii	"%.2s\000"
	.section	.text.subghz_txrx_get_frequency_and_modulation,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_frequency_and_modulation
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_frequency_and_modulation, %function
subghz_txrx_get_frequency_and_modulation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, [r0, #24]
	mov	r4, r2
	mov	r6, r3
	mov	r0, r1
	cbz	r1, .L38
	ldr	r5, [r7, #4]
	ldr	r2, .L45
	movs	r3, #100
	movw	r1, #10000
	udiv	r1, r5, r1
	udiv	r5, r5, r2
	mov	r2, #1000
	udiv	lr, r1, r3
	udiv	ip, r5, r2
	mls	r3, r3, lr, r1
	mls	r2, r2, ip, r5
	ldr	r1, .L45+4
	bl	furi_string_printf
.L38:
	cbz	r4, .L37
	ldr	r0, [r7]
	cbz	r6, .L40
	bl	furi_string_get_cstr
	ldr	r1, .L45+8
	mov	r2, r0
.L44:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_printf
.L40:
	bl	furi_string_get_cstr
	ldr	r1, .L45+12
	mov	r2, r0
	b	.L44
.L37:
	pop	{r3, r4, r5, r6, r7, pc}
.L46:
	.align	2
.L45:
	.word	1000000
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.size	subghz_txrx_get_frequency_and_modulation, .-subghz_txrx_get_frequency_and_modulation
	.section	.text.subghz_txrx_get_latitude,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_latitude
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_latitude, %function
subghz_txrx_get_latitude:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #24]
	vldr.32	s0, [r3, #16]
	bx	lr
	.size	subghz_txrx_get_latitude, .-subghz_txrx_get_latitude
	.section	.text.subghz_txrx_get_longitude,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_longitude
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_longitude, %function
subghz_txrx_get_longitude:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #24]
	vldr.32	s0, [r3, #20]
	bx	lr
	.size	subghz_txrx_get_longitude, .-subghz_txrx_get_longitude
	.section	.text.subghz_txrx_sleep,"ax",%progbits
	.align	1
	.global	subghz_txrx_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_sleep, %function
subghz_txrx_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #40]
	bl	subghz_devices_sleep
	movs	r3, #3
	strb	r3, [r4, #36]
	pop	{r4, pc}
	.size	subghz_txrx_sleep, .-subghz_txrx_sleep
	.section	.text.subghz_txrx_set_need_save_callback,"ax",%progbits
	.align	1
	.global	subghz_txrx_set_need_save_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_set_need_save_callback, %function
subghz_txrx_set_need_save_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #48]
	bx	lr
	.size	subghz_txrx_set_need_save_callback, .-subghz_txrx_set_need_save_callback
	.section	.text.subghz_txrx_get_fff_data,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_fff_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_fff_data, %function
subghz_txrx_get_fff_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #20]
	bx	lr
	.size	subghz_txrx_get_fff_data, .-subghz_txrx_get_fff_data
	.section	.text.subghz_txrx_get_setting,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_setting
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_setting, %function
subghz_txrx_get_setting:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #28]
	bx	lr
	.size	subghz_txrx_get_setting, .-subghz_txrx_get_setting
	.section	.text.subghz_txrx_hopper_get_state,"ax",%progbits
	.align	1
	.global	subghz_txrx_hopper_get_state
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_hopper_get_state, %function
subghz_txrx_hopper_get_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #35]	@ zero_extendqisi2
	bx	lr
	.size	subghz_txrx_hopper_get_state, .-subghz_txrx_hopper_get_state
	.section	.text.subghz_txrx_hopper_set_state,"ax",%progbits
	.align	1
	.global	subghz_txrx_hopper_set_state
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_hopper_set_state, %function
subghz_txrx_hopper_set_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #35]
	bx	lr
	.size	subghz_txrx_hopper_set_state, .-subghz_txrx_hopper_set_state
	.section	.text.subghz_txrx_hopper_unpause,"ax",%progbits
	.align	1
	.global	subghz_txrx_hopper_unpause
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_hopper_unpause, %function
subghz_txrx_hopper_unpause:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #35]	@ zero_extendqisi2
	cmp	r3, #2
	itt	eq
	moveq	r3, #1
	strbeq	r3, [r0, #35]
	bx	lr
	.size	subghz_txrx_hopper_unpause, .-subghz_txrx_hopper_unpause
	.section	.text.subghz_txrx_hopper_pause,"ax",%progbits
	.align	1
	.global	subghz_txrx_hopper_pause
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_hopper_pause, %function
subghz_txrx_hopper_pause:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #35]	@ zero_extendqisi2
	cmp	r3, #1
	itt	eq
	moveq	r3, #2
	strbeq	r3, [r0, #35]
	bx	lr
	.size	subghz_txrx_hopper_pause, .-subghz_txrx_hopper_pause
	.section	.text.subghz_txrx_speaker_on,"ax",%progbits
	.align	1
	.global	subghz_txrx_speaker_on
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_speaker_on, %function
subghz_txrx_speaker_on:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #56]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L60
	ldr	r1, .L68
	ldr	r0, [r0, #40]
	bl	subghz_devices_set_async_mirror_pin
.L60:
	ldrb	r3, [r4, #37]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L59
	movs	r0, #30
	bl	furi_hal_speaker_acquire
	cbz	r0, .L63
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cbnz	r3, .L59
	ldr	r0, [r4, #40]
	ldr	r1, .L68+4
	pop	{r4, lr}
	b	subghz_devices_set_async_mirror_pin
.L63:
	strb	r0, [r4, #37]
.L59:
	pop	{r4, pc}
.L69:
	.align	2
.L68:
	.word	gpio_ibutton
	.word	gpio_speaker
	.size	subghz_txrx_speaker_on, .-subghz_txrx_speaker_on
	.section	.text.subghz_txrx_rx.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_rx.isra.0, %function
subghz_txrx_rx.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #40]
	bl	subghz_devices_idle
	mov	r1, r5
	ldr	r0, [r4, #40]
	bl	subghz_devices_set_frequency
	ldr	r0, [r4, #40]
	bl	subghz_devices_flush_rx
	mov	r0, r4
	bl	subghz_txrx_speaker_on
	ldr	r2, [r4]
	ldr	r1, .L71
	ldr	r0, [r4, #40]
	bl	subghz_devices_start_async_rx
	ldr	r0, [r4]
	bl	subghz_worker_start
	movs	r3, #1
	strb	r3, [r4, #36]
	pop	{r3, r4, r5, pc}
.L72:
	.align	2
.L71:
	.word	subghz_worker_rx_callback
	.size	subghz_txrx_rx.isra.0, .-subghz_txrx_rx.isra.0
	.section	.text.subghz_txrx_speaker_off,"ax",%progbits
	.align	1
	.global	subghz_txrx_speaker_off
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_speaker_off, %function
subghz_txrx_speaker_off:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #56]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L74
	ldr	r0, [r0, #40]
	movs	r1, #0
	bl	subghz_devices_set_async_mirror_pin
.L74:
	ldrb	r3, [r4, #37]	@ zero_extendqisi2
	cbz	r3, .L73
	bl	furi_hal_speaker_is_mine
	cbz	r0, .L73
	ldrb	r1, [r4, #56]	@ zero_extendqisi2
	cbnz	r1, .L78
	ldr	r0, [r4, #40]
	bl	subghz_devices_set_async_mirror_pin
.L78:
	bl	furi_hal_speaker_release
	ldrb	r3, [r4, #37]	@ zero_extendqisi2
	cmp	r3, #1
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #37]
.L73:
	pop	{r4, pc}
	.size	subghz_txrx_speaker_off, .-subghz_txrx_speaker_off
	.section	.text.subghz_txrx_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_idle, %function
subghz_txrx_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #36]	@ zero_extendqisi2
	cmp	r3, #3
	mov	r4, r0
	beq	.L85
	ldr	r0, [r0, #40]
	bl	subghz_devices_idle
	mov	r0, r4
	bl	subghz_txrx_speaker_off
	movs	r3, #0
	strb	r3, [r4, #36]
.L85:
	pop	{r4, pc}
	.size	subghz_txrx_idle, .-subghz_txrx_idle
	.section	.text.subghz_txrx_rx_end,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_rx_end, %function
subghz_txrx_rx_end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	subghz_worker_is_running
	cbz	r0, .L91
	ldr	r0, [r4]
	bl	subghz_worker_stop
	ldr	r0, [r4, #40]
	bl	subghz_devices_stop_async_rx
.L91:
	ldr	r0, [r4, #40]
	bl	subghz_devices_idle
	mov	r0, r4
	bl	subghz_txrx_speaker_off
	movs	r3, #0
	strb	r3, [r4, #36]
	pop	{r4, pc}
	.size	subghz_txrx_rx_end, .-subghz_txrx_rx_end
	.section	.text.subghz_txrx_hopper_update,"ax",%progbits
	.align	1
	.global	subghz_txrx_hopper_update
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_hopper_update, %function
subghz_txrx_hopper_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	vpush.64	{d8}
	ldrb	r3, [r0, #35]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r4, r0
	vmov.f32	s16, s0
	beq	.L95
	cmp	r3, #3
	beq	.L97
	cbnz	r3, .L112
.L95:
	vldm	sp!, {d8}
	pop	{r3, r4, r5, pc}
.L97:
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cbz	r3, .L99
	subs	r3, r3, #1
	strb	r3, [r0, #32]
	b	.L95
.L112:
	ldr	r0, [r0, #40]
	bl	subghz_devices_get_rssi
	vcmpe.f32	s0, s16
	vmrs	APSR_nzcv, FPSCR
	ble	.L100
	movs	r3, #10
	strb	r3, [r4, #32]
	movs	r3, #3
	strb	r3, [r4, #35]
	b	.L95
.L99:
	movs	r3, #1
	strb	r3, [r0, #35]
.L100:
	ldr	r0, [r4, #28]
	ldrb	r5, [r4, #33]	@ zero_extendqisi2
	bl	subghz_setting_get_hopper_frequency_count
	subs	r0, r0, #1
	cmp	r5, r0
	ittte	cc
	ldrbcc	r3, [r4, #33]	@ zero_extendqisi2
	addcc	r3, r3, #1
	uxtbcc	r3, r3
	movcs	r3, #0
	strb	r3, [r4, #33]
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L103
	mov	r0, r4
	bl	subghz_txrx_rx_end
.L103:
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L95
	ldr	r0, [r4, #8]
	bl	subghz_receiver_reset
	ldrb	r1, [r4, #33]	@ zero_extendqisi2
	ldr	r0, [r4, #28]
	ldr	r5, [r4, #24]
	bl	subghz_setting_get_hopper_frequency
	vldm	sp!, {d8}
	ldr	r3, [r4, #24]
	str	r0, [r5, #4]
	ldr	r1, [r3, #4]
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	subghz_txrx_rx.isra.0
	.size	subghz_txrx_hopper_update, .-subghz_txrx_hopper_update
	.section	.text.subghz_txrx_speaker_mute,"ax",%progbits
	.align	1
	.global	subghz_txrx_speaker_mute
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_speaker_mute, %function
subghz_txrx_speaker_mute:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #56]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L114
	ldr	r0, [r0, #40]
	movs	r1, #0
	bl	subghz_devices_set_async_mirror_pin
.L114:
	ldrb	r3, [r4, #37]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L113
	bl	furi_hal_speaker_is_mine
	cbz	r0, .L113
	ldrb	r1, [r4, #56]	@ zero_extendqisi2
	cbnz	r1, .L113
	ldr	r0, [r4, #40]
	pop	{r4, lr}
	b	subghz_devices_set_async_mirror_pin
.L113:
	pop	{r4, pc}
	.size	subghz_txrx_speaker_mute, .-subghz_txrx_speaker_mute
	.section	.text.subghz_txrx_speaker_unmute,"ax",%progbits
	.align	1
	.global	subghz_txrx_speaker_unmute
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_speaker_unmute, %function
subghz_txrx_speaker_unmute:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #56]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L125
	ldr	r1, .L135
	ldr	r0, [r0, #40]
	bl	subghz_devices_set_async_mirror_pin
.L125:
	ldrb	r3, [r4, #37]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L124
	bl	furi_hal_speaker_is_mine
	cbz	r0, .L124
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cbnz	r3, .L124
	ldr	r0, [r4, #40]
	ldr	r1, .L135+4
	pop	{r4, lr}
	b	subghz_devices_set_async_mirror_pin
.L124:
	pop	{r4, pc}
.L136:
	.align	2
.L135:
	.word	gpio_ibutton
	.word	gpio_speaker
	.size	subghz_txrx_speaker_unmute, .-subghz_txrx_speaker_unmute
	.section	.text.subghz_txrx_stop,"ax",%progbits
	.align	1
	.global	subghz_txrx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_stop, %function
subghz_txrx_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #36]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r4, r0
	beq	.L138
	cmp	r3, #2
	bne	.L137
	ldr	r0, [r0, #40]
	bl	subghz_devices_stop_async_tx
	ldr	r0, [r4, #12]
	bl	subghz_transmitter_stop
	ldr	r0, [r4, #12]
	bl	subghz_transmitter_free
	ldr	r3, [r4, #16]
	ldr	r3, [r3]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L140
	ldr	r3, [r4, #48]
	cbz	r3, .L140
	ldr	r0, [r4, #52]
	blx	r3
.L140:
	mov	r0, r4
	bl	subghz_txrx_idle
	mov	r0, r4
	bl	subghz_txrx_speaker_off
	mov	r0, r4
	pop	{r4, lr}
	b	subghz_txrx_speaker_unmute
.L138:
	bl	subghz_txrx_rx_end
	mov	r0, r4
	pop	{r4, lr}
	b	subghz_txrx_speaker_mute
.L137:
	pop	{r4, pc}
	.size	subghz_txrx_stop, .-subghz_txrx_stop
	.section	.rodata.subghz_txrx_tx_start.str1.1,"aMS",%progbits,1
@ Furi log format
.LC19:
	.ascii	"Rewind error\000"
.LC20:
	.ascii	"Protocol\000"
@ Furi log format
.LC21:
	.ascii	"Missing Protocol\000"
@ Furi log format
.LC22:
	.ascii	"Only Rx\000"
@ Furi log format
.LC23:
	.ascii	"Unknown name preset \" %s \"\000"
	.section	.text.subghz_txrx_tx_start,"ax",%progbits
	.align	1
	.global	subghz_txrx_tx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_tx_start, %function
subghz_txrx_tx_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	bl	subghz_txrx_stop
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L145
	ldr	r2, .L167
.L166:
	ldr	r1, .L167+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #2
.L148:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L145:
	ldr	r1, .L167+8
	mov	r2, r6
	mov	r0, r5
	bl	flipper_format_read_string
	cbnz	r0, .L147
	ldr	r2, .L167+12
	b	.L166
.L147:
	mov	r0, r6
	ldr	r8, [r4, #4]
	ldr	r7, [r4, #24]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	subghz_transmitter_alloc_init
	str	r0, [r4, #12]
	cbnz	r0, .L149
.L154:
	movs	r5, #2
.L150:
	ldr	r0, [r4, #12]
	cbz	r0, .L155
	bl	subghz_transmitter_free
.L155:
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L148
	mov	r0, r4
	bl	subghz_txrx_idle
	b	.L148
.L149:
	mov	r1, r5
	bl	subghz_transmitter_deserialize
	mov	r5, r0
	cmp	r0, #0
	bne	.L154
	ldr	r0, [r7]
	bl	furi_string_get_cstr
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L152
	ldr	r0, [r7]
	ldr	r8, [r4, #28]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	subghz_setting_get_preset_data_by_name
	mov	r8, r0
	ldr	r0, [r4, #40]
	bl	subghz_devices_reset
	ldr	r0, [r4, #40]
	bl	subghz_devices_idle
	ldr	r0, [r4, #40]
	mov	r2, r8
	movs	r1, #8
	bl	subghz_devices_load_preset
	strb	r5, [r4, #36]
	ldr	r7, [r7, #4]
	cmp	r7, #0
	beq	.L154
	ldr	r0, [r4, #40]
	bl	subghz_devices_idle
	ldr	r0, [r4, #40]
	mov	r1, r7
	bl	subghz_devices_set_frequency
	ldr	r0, [r4, #40]
	bl	subghz_devices_set_tx
	cbnz	r0, .L153
	ldr	r2, .L167+16
	ldr	r1, .L167+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #1
	b	.L150
.L153:
	mov	r0, r4
	bl	subghz_txrx_speaker_on
	movs	r3, #2
	ldr	r2, [r4, #12]
	ldr	r1, .L167+20
	ldr	r0, [r4, #40]
	strb	r3, [r4, #36]
	bl	subghz_devices_start_async_tx
	b	.L148
.L152:
	ldr	r0, [r7]
	bl	furi_string_get_cstr
	ldr	r2, .L167+24
	ldr	r1, .L167+4
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
	b	.L154
.L168:
	.align	2
.L167:
	.word	.LC19
	.word	.LC15
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	subghz_transmitter_yield
	.word	.LC23
	.size	subghz_txrx_tx_start, .-subghz_txrx_tx_start
	.section	.text.subghz_txrx_rx_start,"ax",%progbits
	.align	1
	.global	subghz_txrx_rx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_rx_start, %function
subghz_txrx_rx_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	subghz_txrx_stop
	ldrd	r3, r5, [r4, #24]
	ldr	r0, [r3]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	subghz_setting_get_preset_data_by_name
	mov	r5, r0
	ldr	r0, [r4, #40]
	bl	subghz_devices_reset
	ldr	r0, [r4, #40]
	bl	subghz_devices_idle
	ldr	r0, [r4, #40]
	mov	r2, r5
	movs	r1, #8
	bl	subghz_devices_load_preset
	movs	r3, #0
	strb	r3, [r4, #36]
	ldr	r3, [r4, #24]
	mov	r0, r4
	ldr	r1, [r3, #4]
	pop	{r3, r4, r5, lr}
	b	subghz_txrx_rx.isra.0
	.size	subghz_txrx_rx_start, .-subghz_txrx_rx_start
	.section	.text.subghz_txrx_speaker_set_state,"ax",%progbits
	.align	1
	.global	subghz_txrx_speaker_set_state
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_speaker_set_state, %function
subghz_txrx_speaker_set_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #37]
	bx	lr
	.size	subghz_txrx_speaker_set_state, .-subghz_txrx_speaker_set_state
	.section	.text.subghz_txrx_speaker_get_state,"ax",%progbits
	.align	1
	.global	subghz_txrx_speaker_get_state
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_speaker_get_state, %function
subghz_txrx_speaker_get_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #37]	@ zero_extendqisi2
	bx	lr
	.size	subghz_txrx_speaker_get_state, .-subghz_txrx_speaker_get_state
	.section	.text.subghz_txrx_load_decoder_by_name_protocol,"ax",%progbits
	.align	1
	.global	subghz_txrx_load_decoder_by_name_protocol
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_load_decoder_by_name_protocol, %function
subghz_txrx_load_decoder_by_name_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	subghz_receiver_search_decoder_base_by_name
	str	r0, [r4, #16]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r4, pc}
	.size	subghz_txrx_load_decoder_by_name_protocol, .-subghz_txrx_load_decoder_by_name_protocol
	.section	.text.subghz_txrx_get_decoder,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_decoder
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_decoder, %function
subghz_txrx_get_decoder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	bx	lr
	.size	subghz_txrx_get_decoder, .-subghz_txrx_get_decoder
	.section	.text.subghz_txrx_protocol_is_serializable,"ax",%progbits
	.align	1
	.global	subghz_txrx_protocol_is_serializable
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_protocol_is_serializable, %function
subghz_txrx_protocol_is_serializable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3]
	ldrh	r0, [r3, #6]
	ubfx	r0, r0, #7, #1
	bx	lr
	.size	subghz_txrx_protocol_is_serializable, .-subghz_txrx_protocol_is_serializable
	.section	.text.subghz_txrx_protocol_is_transmittable,"ax",%progbits
	.align	1
	.global	subghz_txrx_protocol_is_transmittable
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_protocol_is_transmittable, %function
subghz_txrx_protocol_is_transmittable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3]
	ldrh	r0, [r3, #6]
	and	r0, r0, #512
	cbz	r1, .L176
	cbz	r0, .L178
	ldr	r2, [r3, #8]
	ldr	r0, [r2, #8]
	cbz	r0, .L178
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
.L176:
	cbz	r0, .L178
	ldr	r3, [r3, #8]
	ldr	r0, [r3, #8]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L178:
	bx	lr
	.size	subghz_txrx_protocol_is_transmittable, .-subghz_txrx_protocol_is_transmittable
	.section	.text.subghz_txrx_receiver_set_filter,"ax",%progbits
	.align	1
	.global	subghz_txrx_receiver_set_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_receiver_set_filter, %function
subghz_txrx_receiver_set_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	subghz_receiver_set_filter
	.size	subghz_txrx_receiver_set_filter, .-subghz_txrx_receiver_set_filter
	.section	.text.subghz_txrx_receiver_set_ignore_filter,"ax",%progbits
	.align	1
	.global	subghz_txrx_receiver_set_ignore_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_receiver_set_ignore_filter, %function
subghz_txrx_receiver_set_ignore_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	subghz_receiver_set_ignore_filter
	.size	subghz_txrx_receiver_set_ignore_filter, .-subghz_txrx_receiver_set_ignore_filter
	.section	.text.subghz_txrx_set_rx_callback,"ax",%progbits
	.align	1
	.global	subghz_txrx_set_rx_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_set_rx_callback, %function
subghz_txrx_set_rx_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	subghz_receiver_set_rx_callback
	.size	subghz_txrx_set_rx_callback, .-subghz_txrx_set_rx_callback
	.section	.text.subghz_txrx_set_raw_file_encoder_worker_callback_end,"ax",%progbits
	.align	1
	.global	subghz_txrx_set_raw_file_encoder_worker_callback_end
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_set_raw_file_encoder_worker_callback_end, %function
subghz_txrx_set_raw_file_encoder_worker_callback_end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r0, [r0, #12]
	mov	r4, r1
	mov	r5, r2
	bl	subghz_transmitter_get_protocol_instance
	mov	r2, r5
	mov	r1, r4
	pop	{r3, r4, r5, lr}
	b	subghz_protocol_raw_file_encoder_worker_set_callback_end
	.size	subghz_txrx_set_raw_file_encoder_worker_callback_end, .-subghz_txrx_set_raw_file_encoder_worker_callback_end
	.section	.text.subghz_txrx_radio_device_is_external_connected,"ax",%progbits
	.align	1
	.global	subghz_txrx_radio_device_is_external_connected
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_is_external_connected, %function
subghz_txrx_radio_device_is_external_connected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	bl	furi_hal_power_is_otg_enabled
	mov	r4, r0
	cbz	r0, .L188
	mov	r0, r5
	bl	subghz_devices_get_by_name
	mov	r4, r0
	cbnz	r0, .L189
.L190:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L188:
	bl	subghz_txrx_radio_device_power_on.constprop.0
	mov	r0, r5
	bl	subghz_devices_get_by_name
	cbz	r0, .L191
	bl	subghz_devices_is_connect
	mov	r4, r0
.L191:
	bl	subghz_txrx_radio_device_power_off.constprop.0
	b	.L190
.L189:
	pop	{r3, r4, r5, lr}
	b	subghz_devices_is_connect
	.size	subghz_txrx_radio_device_is_external_connected, .-subghz_txrx_radio_device_is_external_connected
	.section	.rodata.subghz_txrx_radio_device_set.str1.1,"aMS",%progbits,1
.LC24:
	.ascii	"cc1101_ext\000"
.LC25:
	.ascii	"cc1101_int\000"
	.section	.text.subghz_txrx_radio_device_set,"ax",%progbits
	.align	1
	.global	subghz_txrx_radio_device_set
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_set, %function
subghz_txrx_radio_device_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #2
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bne	.L196
	ldr	r1, .L205
	bl	subghz_txrx_radio_device_is_external_connected
	cbz	r0, .L196
	bl	subghz_txrx_radio_device_power_on.constprop.0
	ldr	r0, .L205
	bl	subghz_devices_get_by_name
	str	r0, [r4, #40]
	bl	subghz_devices_begin
.L197:
	strb	r5, [r4, #44]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L196:
	bl	subghz_txrx_radio_device_power_off.constprop.0
	ldrb	r3, [r4, #44]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L198
	ldr	r0, [r4, #40]
	bl	subghz_devices_end
.L198:
	ldr	r0, .L205+4
	bl	subghz_devices_get_by_name
	movs	r5, #1
	str	r0, [r4, #40]
	b	.L197
.L206:
	.align	2
.L205:
	.word	.LC24
	.word	.LC25
	.size	subghz_txrx_radio_device_set, .-subghz_txrx_radio_device_set
	.section	.text.subghz_txrx_radio_device_get,"ax",%progbits
	.align	1
	.global	subghz_txrx_radio_device_get
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_get, %function
subghz_txrx_radio_device_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #44]	@ zero_extendqisi2
	bx	lr
	.size	subghz_txrx_radio_device_get, .-subghz_txrx_radio_device_get
	.section	.text.subghz_txrx_radio_device_get_rssi,"ax",%progbits
	.align	1
	.global	subghz_txrx_radio_device_get_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_get_rssi, %function
subghz_txrx_radio_device_get_rssi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #40]
	b	subghz_devices_get_rssi
	.size	subghz_txrx_radio_device_get_rssi, .-subghz_txrx_radio_device_get_rssi
	.section	.text.subghz_txrx_radio_device_get_name,"ax",%progbits
	.align	1
	.global	subghz_txrx_radio_device_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_get_name, %function
subghz_txrx_radio_device_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #40]
	b	subghz_devices_get_name
	.size	subghz_txrx_radio_device_get_name, .-subghz_txrx_radio_device_get_name
	.section	.text.subghz_txrx_radio_device_is_frequency_valid,"ax",%progbits
	.align	1
	.global	subghz_txrx_radio_device_is_frequency_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_is_frequency_valid, %function
subghz_txrx_radio_device_is_frequency_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #40]
	b	subghz_devices_is_frequency_valid
	.size	subghz_txrx_radio_device_is_frequency_valid, .-subghz_txrx_radio_device_is_frequency_valid
	.section	.text.subghz_txrx_radio_device_check_tx,"ax",%progbits
	.align	1
	.global	subghz_txrx_radio_device_check_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_radio_device_check_tx, %function
subghz_txrx_radio_device_check_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #40]
	b	subghz_devices_check_tx
	.size	subghz_txrx_radio_device_check_tx, .-subghz_txrx_radio_device_check_tx
	.section	.text.subghz_txrx_set_debug_pin_state,"ax",%progbits
	.align	1
	.global	subghz_txrx_set_debug_pin_state
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_set_debug_pin_state, %function
subghz_txrx_set_debug_pin_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #56]
	bx	lr
	.size	subghz_txrx_set_debug_pin_state, .-subghz_txrx_set_debug_pin_state
	.section	.text.subghz_txrx_get_debug_pin_state,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_debug_pin_state
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_debug_pin_state, %function
subghz_txrx_get_debug_pin_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #56]	@ zero_extendqisi2
	bx	lr
	.size	subghz_txrx_get_debug_pin_state, .-subghz_txrx_get_debug_pin_state
	.section	.text.subghz_txrx_reset_dynamic_and_custom_btns,"ax",%progbits
	.align	1
	.global	subghz_txrx_reset_dynamic_and_custom_btns
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_reset_dynamic_and_custom_btns, %function
subghz_txrx_reset_dynamic_and_custom_btns:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0, #4]
	bl	subghz_environment_reset_keeloq
	bl	faac_slh_reset_prog_mode
	pop	{r3, lr}
	b	subghz_custom_btns_reset
	.size	subghz_txrx_reset_dynamic_and_custom_btns, .-subghz_txrx_reset_dynamic_and_custom_btns
	.section	.text.subghz_txrx_get_receiver,"ax",%progbits
	.align	1
	.global	subghz_txrx_get_receiver
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_get_receiver, %function
subghz_txrx_get_receiver:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	subghz_txrx_get_receiver, .-subghz_txrx_get_receiver
	.section	.text.subghz_txrx_set_default_preset,"ax",%progbits
	.align	1
	.global	subghz_txrx_set_default_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_set_default_preset, %function
subghz_txrx_set_default_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r2, r1
	mov	r4, r0
	cbnz	r1, .L217
	ldr	r0, [r0, #28]
	bl	subghz_setting_get_default_frequency
	mov	r2, r0
.L217:
	vldr.32	s1, .L218
	ldr	r1, .L218+4
	movs	r3, #0
	str	r3, [sp]
	vmov.f32	s0, s1
	mov	r0, r4
	bl	subghz_txrx_set_preset
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L219:
	.align	2
.L218:
	.word	2143289344
	.word	.LC2
	.size	subghz_txrx_set_default_preset, .-subghz_txrx_set_default_preset
	.section	.rodata.subghz_txrx_alloc.str1.1,"aMS",%progbits,1
.LC26:
	.ascii	"/ext/subghz/assets/setting_user\000"
.LC27:
	.ascii	"/ext/subghz/assets/keeloq_mfcodes\000"
.LC28:
	.ascii	"/ext/subghz/assets/keeloq_mfcodes_user\000"
.LC29:
	.ascii	"/ext/subghz/assets/alutech_at_4n\000"
.LC30:
	.ascii	"/ext/subghz/assets/nice_flor_s\000"
	.section	.text.subghz_txrx_alloc,"ax",%progbits
	.align	1
	.global	subghz_txrx_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_alloc, %function
subghz_txrx_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #60
	bl	malloc
	mov	r4, r0
	bl	subghz_setting_alloc
	ldr	r1, .L221
	str	r0, [r4, #28]
	bl	subghz_setting_load
	movs	r0, #24
	bl	malloc
	str	r0, [r4, #24]
	mov	r5, r0
	bl	furi_string_alloc
	movs	r1, #0
	str	r0, [r5]
	mov	r0, r4
	bl	subghz_txrx_set_default_preset
	movs	r3, #0
	movs	r2, #3
	strb	r3, [r4, #35]
	strh	r2, [r4, #36]	@ movhi
	strb	r3, [r4, #56]
	bl	subghz_worker_alloc
	str	r0, [r4]
	bl	flipper_format_string_alloc
	str	r0, [r4, #20]
	bl	subghz_environment_alloc
	ldr	r1, .L221+4
	str	r0, [r4, #4]
	bl	subghz_environment_load_keystore
	ldr	r1, .L221+8
	strb	r0, [r4, #34]
	ldr	r0, [r4, #4]
	bl	subghz_environment_load_keystore
	ldr	r0, [r4, #4]
	ldr	r1, .L221+12
	bl	subghz_environment_set_alutech_at_4n_rainbow_table_file_name
	ldr	r0, [r4, #4]
	ldr	r1, .L221+16
	bl	subghz_environment_set_nice_flor_s_rainbow_table_file_name
	ldr	r1, .L221+20
	ldr	r0, [r4, #4]
	bl	subghz_environment_set_protocol_registry
	ldr	r0, [r4, #4]
	bl	subghz_receiver_alloc_init
	ldr	r1, .L221+24
	str	r0, [r4, #8]
	ldr	r0, [r4]
	bl	subghz_worker_set_overrun_callback
	ldr	r0, [r4]
	ldr	r1, .L221+28
	bl	subghz_worker_set_pair_callback
	ldr	r1, [r4, #8]
	ldr	r0, [r4]
	bl	subghz_worker_set_context
	bl	subghz_devices_init
	movs	r3, #1
	strb	r3, [r4, #44]
	movs	r1, #2
	mov	r0, r4
	bl	subghz_txrx_radio_device_set
	strb	r0, [r4, #44]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L222:
	.align	2
.L221:
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	subghz_protocol_registry
	.word	subghz_receiver_reset
	.word	subghz_receiver_decode
	.size	subghz_txrx_alloc, .-subghz_txrx_alloc
	.section	.text.subghz_txrx_set_preset_internal,"ax",%progbits
	.align	1
	.global	subghz_txrx_set_preset_internal
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_txrx_set_preset_internal, %function
subghz_txrx_set_preset_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r9, [r0, #28]
	mov	r7, r1
	mov	r6, r0
	mov	r1, r2
	mov	r0, r9
	mov	r4, r2
	mov	r10, r3
	bl	subghz_setting_get_preset_name
	mov	r1, r7
	mov	r5, r0
	mov	r0, r9
	bl	subghz_setting_set_default_frequency
	mov	r1, r4
	mov	r0, r9
	bl	subghz_setting_get_preset_data
	mov	r1, r4
	mov	r8, r0
	mov	r0, r9
	bl	subghz_setting_get_preset_data_size
	vldr.32	s1, .L224
	mov	r4, r0
	mov	r2, r10
	mov	r1, r0
	mov	r0, r8
	bl	subghz_txrx_set_tx_power
	vmov.f32	s0, s1
	mov	r0, r6
	str	r4, [sp]
	mov	r3, r8
	mov	r2, r7
	mov	r1, r5
	bl	subghz_txrx_set_preset
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L225:
	.align	2
.L224:
	.word	2143289344
	.size	subghz_txrx_set_preset_internal, .-subghz_txrx_set_preset_internal
	.section	.rodata.tx_pa_table.0,"a"
	.type	tx_pa_table.0, %object
	.size	tx_pa_table.0, 17
tx_pa_table.0:
	.ascii	"\000\300\315\206P&\035\027\003\300\310\204`4\035\016"
	.ascii	"\022"
@ The same code is also used as:
	.global	storage_data_get_timestamp
	.thumb_set	storage_data_get_timestamp, subghz_txrx_get_fff_data
	.global	view_holder_get_free_context
	.thumb_set	view_holder_get_free_context, subghz_txrx_get_decoder
	.global	subghz_view_receiver_get_view
	.thumb_set	subghz_view_receiver_get_view, subghz_txrx_get_receiver
	.global	updater_main_get_storage_pubsub
	.thumb_set	updater_main_get_storage_pubsub, subghz_txrx_get_receiver
