@ Main firmware build of lib/subghz/devices/devices.c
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
	.file	"devices.c"
	.text
	.section	.text.subghz_devices_init,"ax",%progbits
	.align	1
	.global	subghz_devices_init
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_init, %function
subghz_devices_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	subghz_device_registry_is_valid
	cbz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima12:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	pop	{r3, lr}
	b	subghz_device_registry_init
	.size	subghz_devices_init, .-subghz_devices_init
	.section	.text.subghz_devices_deinit,"ax",%progbits
	.align	1
	.global	subghz_devices_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_deinit, %function
subghz_devices_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	subghz_device_registry_is_valid
	cbnz	r0, .L4
	mov	ip, #2
	.syntax unified
	sukima33:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	pop	{r3, lr}
	b	subghz_device_registry_deinit
	.size	subghz_devices_deinit, .-subghz_devices_deinit
	.section	.text.subghz_devices_get_by_name,"ax",%progbits
	.align	1
	.global	subghz_devices_get_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_get_by_name, %function
subghz_devices_get_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	subghz_device_registry_is_valid
	cbnz	r0, .L6
	mov	ip, #2
	.syntax unified
	sukima55:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	mov	r0, r4
	pop	{r4, lr}
	b	subghz_device_registry_get_by_name
	.size	subghz_devices_get_by_name, .-subghz_devices_get_by_name
	.section	.text.subghz_devices_get_name,"ax",%progbits
	.align	1
	.global	subghz_devices_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_get_name, %function
subghz_devices_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L8
	ldr	r0, [r0]
.L8:
	bx	lr
	.size	subghz_devices_get_name, .-subghz_devices_get_name
	.section	.text.subghz_devices_begin,"ax",%progbits
	.align	1
	.global	subghz_devices_begin
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_begin, %function
subghz_devices_begin:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L13
	mov	ip, #2
	.syntax unified
	sukima91:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	ldr	r3, [r0, #4]
	ldr	r0, [r3]
	cbz	r0, .L14
	movs	r5, #1
	strb	r5, [sp, #4]
	bl	furi_hal_subghz_get_extended_range
	strb	r0, [sp, #5]
	bl	furi_hal_subghz_get_bypass_region
	ldr	r3, [r4, #4]
	strb	r0, [sp, #6]
	ldr	r3, [r3]
	strb	r5, [sp, #7]
	add	r0, sp, #4
	blx	r3
.L14:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	subghz_devices_begin, .-subghz_devices_begin
	.section	.text.subghz_devices_end,"ax",%progbits
	.align	1
	.global	subghz_devices_end
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_end, %function
subghz_devices_end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima134:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #4]
	cbz	r3, .L16
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L16:
	pop	{r4, pc}
	.size	subghz_devices_end, .-subghz_devices_end
	.section	.text.subghz_devices_is_connect,"ax",%progbits
	.align	1
	.global	subghz_devices_is_connect
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_is_connect, %function
subghz_devices_is_connect:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L20
	mov	ip, #2
	.syntax unified
	sukima163:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	ldr	r3, [r0, #4]
	ldr	r0, [r3, #8]
	cbz	r0, .L21
	pop	{r4, lr}
	bx	r0
.L21:
	pop	{r4, pc}
	.size	subghz_devices_is_connect, .-subghz_devices_is_connect
	.section	.text.subghz_devices_reset,"ax",%progbits
	.align	1
	.global	subghz_devices_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_reset, %function
subghz_devices_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima193:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #12]
	cbz	r3, .L22
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L22:
	pop	{r4, pc}
	.size	subghz_devices_reset, .-subghz_devices_reset
	.section	.text.subghz_devices_sleep,"ax",%progbits
	.align	1
	.global	subghz_devices_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_sleep, %function
subghz_devices_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima222:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #16]
	cbz	r3, .L25
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L25:
	pop	{r4, pc}
	.size	subghz_devices_sleep, .-subghz_devices_sleep
	.section	.text.subghz_devices_idle,"ax",%progbits
	.align	1
	.global	subghz_devices_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_idle, %function
subghz_devices_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L29
	mov	ip, #2
	.syntax unified
	sukima251:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #20]
	cbz	r3, .L28
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L28:
	pop	{r4, pc}
	.size	subghz_devices_idle, .-subghz_devices_idle
	.section	.text.subghz_devices_load_preset,"ax",%progbits
	.align	1
	.global	subghz_devices_load_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_load_preset, %function
subghz_devices_load_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	mov	r1, r2
	cbnz	r3, .L32
	mov	ip, #2
	.syntax unified
	sukima283:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #24]
	cbz	r3, .L31
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L31:
	pop	{r4, pc}
	.size	subghz_devices_load_preset, .-subghz_devices_load_preset
	.section	.text.subghz_devices_set_frequency,"ax",%progbits
	.align	1
	.global	subghz_devices_set_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_set_frequency, %function
subghz_devices_set_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	cbnz	r3, .L35
	mov	ip, #2
	.syntax unified
	sukima314:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #28]
	cbz	r3, .L36
	pop	{r4, lr}
	bx	r3
.L36:
	mov	r0, r3
	pop	{r4, pc}
	.size	subghz_devices_set_frequency, .-subghz_devices_set_frequency
	.section	.text.subghz_devices_is_frequency_valid,"ax",%progbits
	.align	1
	.global	subghz_devices_is_frequency_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_is_frequency_valid, %function
subghz_devices_is_frequency_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	cbnz	r3, .L38
	mov	ip, #2
	.syntax unified
	sukima347:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #32]
	cbz	r3, .L39
	pop	{r4, lr}
	bx	r3
.L39:
	mov	r0, r3
	pop	{r4, pc}
	.size	subghz_devices_is_frequency_valid, .-subghz_devices_is_frequency_valid
	.section	.text.subghz_devices_set_async_mirror_pin,"ax",%progbits
	.align	1
	.global	subghz_devices_set_async_mirror_pin
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_set_async_mirror_pin, %function
subghz_devices_set_async_mirror_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	cbnz	r3, .L41
	mov	ip, #2
	.syntax unified
	sukima380:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #36]
	cbz	r3, .L40
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L40:
	pop	{r4, pc}
	.size	subghz_devices_set_async_mirror_pin, .-subghz_devices_set_async_mirror_pin
	.section	.text.subghz_devices_get_data_gpio,"ax",%progbits
	.align	1
	.global	subghz_devices_get_data_gpio
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_get_data_gpio, %function
subghz_devices_get_data_gpio:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L44
	mov	ip, #2
	.syntax unified
	sukima409:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	ldr	r3, [r0, #4]
	ldr	r0, [r3, #40]
	cbz	r0, .L45
	pop	{r4, lr}
	bx	r0
.L45:
	pop	{r4, pc}
	.size	subghz_devices_get_data_gpio, .-subghz_devices_get_data_gpio
	.section	.text.subghz_devices_set_tx,"ax",%progbits
	.align	1
	.global	subghz_devices_set_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_set_tx, %function
subghz_devices_set_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L47
	mov	ip, #2
	.syntax unified
	sukima439:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	ldr	r3, [r0, #4]
	ldr	r0, [r3, #44]
	cbz	r0, .L48
	pop	{r4, lr}
	bx	r0
.L48:
	pop	{r4, pc}
	.size	subghz_devices_set_tx, .-subghz_devices_set_tx
	.section	.text.subghz_devices_flush_tx,"ax",%progbits
	.align	1
	.global	subghz_devices_flush_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_flush_tx, %function
subghz_devices_flush_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L50
	mov	ip, #2
	.syntax unified
	sukima469:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #48]
	cbz	r3, .L49
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L49:
	pop	{r4, pc}
	.size	subghz_devices_flush_tx, .-subghz_devices_flush_tx
	.section	.text.subghz_devices_start_async_tx,"ax",%progbits
	.align	1
	.global	subghz_devices_start_async_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_start_async_tx, %function
subghz_devices_start_async_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	mov	r1, r2
	cbnz	r3, .L53
	mov	ip, #2
	.syntax unified
	sukima501:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #52]
	cbz	r3, .L54
	pop	{r4, lr}
	bx	r3
.L54:
	mov	r0, r3
	pop	{r4, pc}
	.size	subghz_devices_start_async_tx, .-subghz_devices_start_async_tx
	.section	.text.subghz_devices_is_async_complete_tx,"ax",%progbits
	.align	1
	.global	subghz_devices_is_async_complete_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_is_async_complete_tx, %function
subghz_devices_is_async_complete_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L56
	mov	ip, #2
	.syntax unified
	sukima532:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldr	r3, [r0, #4]
	ldr	r0, [r3, #56]
	cbz	r0, .L57
	pop	{r4, lr}
	bx	r0
.L57:
	pop	{r4, pc}
	.size	subghz_devices_is_async_complete_tx, .-subghz_devices_is_async_complete_tx
	.section	.text.subghz_devices_stop_async_tx,"ax",%progbits
	.align	1
	.global	subghz_devices_stop_async_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_stop_async_tx, %function
subghz_devices_stop_async_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L59
	mov	ip, #2
	.syntax unified
	sukima562:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #60]
	cbz	r3, .L58
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L58:
	pop	{r4, pc}
	.size	subghz_devices_stop_async_tx, .-subghz_devices_stop_async_tx
	.section	.text.subghz_devices_set_rx,"ax",%progbits
	.align	1
	.global	subghz_devices_set_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_set_rx, %function
subghz_devices_set_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L62
	mov	ip, #2
	.syntax unified
	sukima591:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L62:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #64]
	cbz	r3, .L61
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L61:
	pop	{r4, pc}
	.size	subghz_devices_set_rx, .-subghz_devices_set_rx
	.section	.text.subghz_devices_flush_rx,"ax",%progbits
	.align	1
	.global	subghz_devices_flush_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_flush_rx, %function
subghz_devices_flush_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L65
	mov	ip, #2
	.syntax unified
	sukima620:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #68]
	cbz	r3, .L64
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L64:
	pop	{r4, pc}
	.size	subghz_devices_flush_rx, .-subghz_devices_flush_rx
	.section	.text.subghz_devices_start_async_rx,"ax",%progbits
	.align	1
	.global	subghz_devices_start_async_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_start_async_rx, %function
subghz_devices_start_async_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	mov	r1, r2
	cbnz	r3, .L68
	mov	ip, #2
	.syntax unified
	sukima652:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #72]
	cbz	r3, .L67
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L67:
	pop	{r4, pc}
	.size	subghz_devices_start_async_rx, .-subghz_devices_start_async_rx
	.section	.text.subghz_devices_stop_async_rx,"ax",%progbits
	.align	1
	.global	subghz_devices_stop_async_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_stop_async_rx, %function
subghz_devices_stop_async_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L71
	mov	ip, #2
	.syntax unified
	sukima681:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #76]
	cbz	r3, .L70
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L70:
	pop	{r4, pc}
	.size	subghz_devices_stop_async_rx, .-subghz_devices_stop_async_rx
	.section	.text.subghz_devices_get_rssi,"ax",%progbits
	.align	1
	.global	subghz_devices_get_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_get_rssi, %function
subghz_devices_get_rssi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L74
	mov	ip, #2
	.syntax unified
	sukima710:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L74:
	ldr	r3, [r0, #4]
	ldr	r3, [r3, #80]
	cbz	r3, .L75
	pop	{r4, lr}
	bx	r3
.L75:
	vldr.32	s0, .L76
	pop	{r4, pc}
.L77:
	.align	2
.L76:
	.word	0
	.size	subghz_devices_get_rssi, .-subghz_devices_get_rssi
	.section	.text.subghz_devices_get_lqi,"ax",%progbits
	.align	1
	.global	subghz_devices_get_lqi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_get_lqi, %function
subghz_devices_get_lqi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L79
	mov	ip, #2
	.syntax unified
	sukima747:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L79:
	ldr	r3, [r0, #4]
	ldr	r0, [r3, #84]
	cbz	r0, .L80
	pop	{r4, lr}
	bx	r0
.L80:
	pop	{r4, pc}
	.size	subghz_devices_get_lqi, .-subghz_devices_get_lqi
	.section	.text.subghz_devices_rx_pipe_not_empty,"ax",%progbits
	.align	1
	.global	subghz_devices_rx_pipe_not_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_rx_pipe_not_empty, %function
subghz_devices_rx_pipe_not_empty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L82
	mov	ip, #2
	.syntax unified
	sukima777:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	ldr	r3, [r0, #4]
	ldr	r0, [r3, #88]
	cbz	r0, .L83
	pop	{r4, lr}
	bx	r0
.L83:
	pop	{r4, pc}
	.size	subghz_devices_rx_pipe_not_empty, .-subghz_devices_rx_pipe_not_empty
	.section	.text.subghz_devices_is_rx_data_crc_valid,"ax",%progbits
	.align	1
	.global	subghz_devices_is_rx_data_crc_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_is_rx_data_crc_valid, %function
subghz_devices_is_rx_data_crc_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L85
	mov	ip, #2
	.syntax unified
	sukima807:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L85:
	ldr	r3, [r0, #4]
	ldr	r0, [r3, #92]
	cbz	r0, .L86
	pop	{r4, lr}
	bx	r0
.L86:
	pop	{r4, pc}
	.size	subghz_devices_is_rx_data_crc_valid, .-subghz_devices_is_rx_data_crc_valid
	.section	.text.subghz_devices_read_packet,"ax",%progbits
	.align	1
	.global	subghz_devices_read_packet
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_read_packet, %function
subghz_devices_read_packet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	mov	r1, r2
	cbnz	r3, .L88
	mov	ip, #2
	.syntax unified
	sukima840:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #96]
	cbz	r3, .L87
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L87:
	pop	{r4, pc}
	.size	subghz_devices_read_packet, .-subghz_devices_read_packet
	.section	.text.subghz_devices_write_packet,"ax",%progbits
	.align	1
	.global	subghz_devices_write_packet
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_write_packet, %function
subghz_devices_write_packet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	mov	r1, r2
	cbnz	r3, .L91
	mov	ip, #2
	.syntax unified
	sukima872:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #100]
	cbz	r3, .L90
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L90:
	pop	{r4, pc}
	.size	subghz_devices_write_packet, .-subghz_devices_write_packet
	.section	.text.subghz_devices_check_tx,"ax",%progbits
	.align	1
	.global	subghz_devices_check_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_devices_check_tx, %function
subghz_devices_check_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	cbnz	r3, .L94
	mov	ip, #2
	.syntax unified
	sukima903:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L94:
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #104]
	cbz	r3, .L95
	pop	{r4, lr}
	bx	r3
.L95:
	movs	r0, #4
	pop	{r4, pc}
	.size	subghz_devices_check_tx, .-subghz_devices_check_tx
