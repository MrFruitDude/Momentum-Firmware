@ Main firmware build of targets/f7/ble_glue/profiles/serial_profile.c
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
	.file	"serial_profile.c"
	.text
	.section	.text.ble_profile_serial_get_config,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_profile_serial_get_config, %function
ble_profile_serial_get_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r1, .L3
	movs	r2, #84
	bl	memcpy
	bl	furi_hal_version_get_ble_mac
	ldr	r3, [r0]	@ unaligned
	str	r3, [r4, #48]	@ unaligned
	ldrh	r3, [r0, #4]	@ unaligned
	strh	r3, [r4, #52]	@ unaligned
	bl	furi_hal_version_get_ble_local_device_name_ptr
	movs	r2, #21
	mov	r1, r0
	add	r0, r4, #54
	bl	strlcpy
	movs	r3, #1
	strb	r3, [r4]
	bl	furi_hal_version_get_hw_color
	ldrh	r3, [r4, #2]
	orrs	r0, r0, r3
	strh	r0, [r4, #2]	@ movhi
	pop	{r4, pc}
.L4:
	.align	2
.L3:
	.word	serial_template_config
	.size	ble_profile_serial_get_config, .-ble_profile_serial_get_config
	.section	.text.ble_profile_serial_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_profile_serial_start, %function
ble_profile_serial_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #16
	bl	malloc
	ldr	r3, .L6
	str	r3, [r0]
	mov	r4, r0
	bl	ble_svc_dev_info_start
	str	r0, [r4, #4]
	movs	r0, #1
	bl	ble_svc_battery_start
	str	r0, [r4, #8]
	bl	ble_svc_serial_start
	str	r0, [r4, #12]
	mov	r0, r4
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	profile_callbacks
	.size	ble_profile_serial_start, .-ble_profile_serial_start
	.section	.text.ble_profile_serial_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_profile_serial_stop, %function
ble_profile_serial_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L9
.L11:
	mov	ip, #2
	.syntax unified
	sukima92:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldr	r2, [r0]
	ldr	r3, .L12
	cmp	r2, r3
	bne	.L11
	ldr	r0, [r0, #8]
	bl	ble_svc_battery_stop
	ldr	r0, [r4, #4]
	bl	ble_svc_dev_info_stop
	ldr	r0, [r4, #12]
	pop	{r4, lr}
	b	ble_svc_serial_stop
.L13:
	.align	2
.L12:
	.word	profile_callbacks
	.size	ble_profile_serial_stop, .-ble_profile_serial_stop
	.section	.text.ble_profile_serial_set_event_callback,"ax",%progbits
	.align	1
	.global	ble_profile_serial_set_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_profile_serial_set_event_callback, %function
ble_profile_serial_set_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbz	r0, .L15
	ldr	r5, [r0]
	ldr	r4, .L20
	cmp	r5, r4
	beq	.L16
.L15:
	mov	ip, #2
	.syntax unified
	sukima133:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	pop	{r4, r5, r6, lr}
	ldr	r0, [r0, #12]
	b	ble_svc_serial_set_callbacks
.L21:
	.align	2
.L20:
	.word	profile_callbacks
	.size	ble_profile_serial_set_event_callback, .-ble_profile_serial_set_event_callback
	.section	.text.ble_profile_serial_notify_buffer_is_empty,"ax",%progbits
	.align	1
	.global	ble_profile_serial_notify_buffer_is_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_profile_serial_notify_buffer_is_empty, %function
ble_profile_serial_notify_buffer_is_empty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L23
	ldr	r2, [r0]
	ldr	r3, .L28
	cmp	r2, r3
	beq	.L24
.L23:
	mov	ip, #2
	.syntax unified
	sukima165:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	pop	{r3, lr}
	ldr	r0, [r0, #12]
	b	ble_svc_serial_notify_buffer_is_empty
.L29:
	.align	2
.L28:
	.word	profile_callbacks
	.size	ble_profile_serial_notify_buffer_is_empty, .-ble_profile_serial_notify_buffer_is_empty
	.section	.text.ble_profile_serial_set_rpc_active,"ax",%progbits
	.align	1
	.global	ble_profile_serial_set_rpc_active
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_profile_serial_set_rpc_active, %function
ble_profile_serial_set_rpc_active:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L31
	ldr	r2, [r0]
	ldr	r3, .L36
	cmp	r2, r3
	beq	.L32
.L31:
	mov	ip, #2
	.syntax unified
	sukima197:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	pop	{r3, lr}
	ldr	r0, [r0, #12]
	b	ble_svc_serial_set_rpc_active
.L37:
	.align	2
.L36:
	.word	profile_callbacks
	.size	ble_profile_serial_set_rpc_active, .-ble_profile_serial_set_rpc_active
	.section	.text.ble_profile_serial_tx,"ax",%progbits
	.align	1
	.global	ble_profile_serial_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_profile_serial_tx, %function
ble_profile_serial_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbz	r0, .L39
	ldr	r5, [r0]
	ldr	r4, .L45
	cmp	r5, r4
	beq	.L40
.L39:
	mov	ip, #2
	.syntax unified
	sukima229:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	cmp	r2, #486
	bhi	.L41
	pop	{r3, r4, r5, lr}
	ldr	r0, [r0, #12]
	b	ble_svc_serial_update_tx
.L41:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L46:
	.align	2
.L45:
	.word	profile_callbacks
	.size	ble_profile_serial_tx, .-ble_profile_serial_tx
	.global	ble_profile_serial
	.section	.rodata.ble_profile_serial,"a"
	.align	2
	.type	ble_profile_serial, %object
	.size	ble_profile_serial, 4
ble_profile_serial:
	.word	profile_callbacks
	.section	.rodata.profile_callbacks,"a"
	.align	2
	.type	profile_callbacks, %object
	.size	profile_callbacks, 12
profile_callbacks:
	.word	ble_profile_serial_start
	.word	ble_profile_serial_stop
	.word	ble_profile_serial_get_config
	.section	.rodata.serial_template_config,"a"
	.align	1
	.type	serial_template_config, %object
	.size	serial_template_config, 84
serial_template_config:
	.byte	1
	.space	1
	.short	12416
	.space	16
	.space	24
	.short	-31232
	.byte	1
	.byte	1
	.space	28
	.short	6
	.short	36
	.short	0
	.short	0
