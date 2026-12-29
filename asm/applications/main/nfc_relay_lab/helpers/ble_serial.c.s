@ Main firmware build of applications/main/nfc_relay_lab/helpers/ble_serial.c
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
	.file	"ble_serial.c"
	.text
	.section	.rodata.nfc_relay_ble_profile_serial_get_config.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Serial\000"
.LC1:
	.ascii	"%c%s %s\000"
	.section	.text.nfc_relay_ble_profile_serial_get_config,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_relay_ble_profile_serial_get_config, %function
nfc_relay_ble_profile_serial_get_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima12:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r1, .L9
	movs	r2, #84
	bl	memcpy
	bl	furi_hal_version_get_ble_mac
	ldr	r3, [r0]	@ unaligned
	str	r3, [r4, #48]	@ unaligned
	ldrh	r3, [r0, #4]	@ unaligned
	strh	r3, [r4, #52]	@ unaligned
	ldrb	r3, [r4, #50]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #50]
	cbnz	r5, .L3
.L5:
	ldr	r5, .L9+4
.L4:
	bl	furi_hal_version_get_ble_local_device_name_ptr
	ldrb	r6, [r0]	@ zero_extendqisi2
	bl	furi_hal_version_get_name_ptr
	ldr	r2, .L9+8
	strd	r5, r0, [sp]
	mov	r3, r6
	movs	r1, #21
	add	r0, r4, #54
	bl	snprintf
	movs	r3, #1
	strb	r3, [r4]
	bl	furi_hal_version_get_hw_color
	ldrh	r3, [r4, #2]
	orrs	r0, r0, r3
	strh	r0, [r4, #2]	@ movhi
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L3:
	ldrh	r2, [r5, #4]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	eors	r3, r3, r2
	strb	r3, [r4, #48]
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	eor	r3, r3, r2, lsr #8
	strb	r3, [r4, #49]
	ldr	r5, [r5]
	cmp	r5, #0
	bne	.L4
	b	.L5
.L10:
	.align	2
.L9:
	.word	serial_template_config
	.word	.LC0
	.word	.LC1
	.size	nfc_relay_ble_profile_serial_get_config, .-nfc_relay_ble_profile_serial_get_config
	.section	.text.nfc_relay_ble_profile_serial_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_relay_ble_profile_serial_start, %function
nfc_relay_ble_profile_serial_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #8
	bl	malloc
	ldr	r3, .L14
	str	r3, [r0]
	mov	r5, r0
	bl	ble_svc_serial_start
	mov	r4, r0
	str	r0, [r5, #4]
	cbnz	r0, .L12
	mov	r0, r5
	bl	free
.L11:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L12:
	mov	r4, r5
	b	.L11
.L15:
	.align	2
.L14:
	.word	profile_callbacks
	.size	nfc_relay_ble_profile_serial_start, .-nfc_relay_ble_profile_serial_start
	.section	.text.nfc_relay_ble_profile_serial_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_relay_ble_profile_serial_stop, %function
nfc_relay_ble_profile_serial_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L17
.L19:
	mov	ip, #2
	.syntax unified
	sukima133:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r2, [r0]
	ldr	r3, .L20
	cmp	r2, r3
	bne	.L19
	pop	{r3, lr}
	ldr	r0, [r0, #4]
	b	ble_svc_serial_stop
.L21:
	.align	2
.L20:
	.word	profile_callbacks
	.size	nfc_relay_ble_profile_serial_stop, .-nfc_relay_ble_profile_serial_stop
	.section	.text.nfc_relay_ble_profile_serial_set_event_callback,"ax",%progbits
	.align	1
	.global	nfc_relay_ble_profile_serial_set_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_relay_ble_profile_serial_set_event_callback, %function
nfc_relay_ble_profile_serial_set_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbz	r0, .L23
	ldr	r5, [r0]
	ldr	r4, .L28
	cmp	r5, r4
	beq	.L24
.L23:
	mov	ip, #2
	.syntax unified
	sukima170:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	pop	{r4, r5, r6, lr}
	ldr	r0, [r0, #4]
	b	ble_svc_serial_set_callbacks
.L29:
	.align	2
.L28:
	.word	profile_callbacks
	.size	nfc_relay_ble_profile_serial_set_event_callback, .-nfc_relay_ble_profile_serial_set_event_callback
	.section	.text.nfc_relay_ble_profile_serial_tx,"ax",%progbits
	.align	1
	.global	nfc_relay_ble_profile_serial_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_relay_ble_profile_serial_tx, %function
nfc_relay_ble_profile_serial_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbz	r0, .L31
	ldr	r5, [r0]
	ldr	r4, .L37
	cmp	r5, r4
	beq	.L32
.L31:
	mov	ip, #2
	.syntax unified
	sukima202:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	cmp	r2, #486
	bhi	.L33
	pop	{r3, r4, r5, lr}
	ldr	r0, [r0, #4]
	b	ble_svc_serial_update_tx
.L33:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L38:
	.align	2
.L37:
	.word	profile_callbacks
	.size	nfc_relay_ble_profile_serial_tx, .-nfc_relay_ble_profile_serial_tx
	.global	nfc_relay_ble_profile_serial
	.section	.rodata.nfc_relay_ble_profile_serial,"a"
	.align	2
	.type	nfc_relay_ble_profile_serial, %object
	.size	nfc_relay_ble_profile_serial, 4
nfc_relay_ble_profile_serial:
	.word	profile_callbacks
	.section	.rodata.profile_callbacks,"a"
	.align	2
	.type	profile_callbacks, %object
	.size	profile_callbacks, 12
profile_callbacks:
	.word	nfc_relay_ble_profile_serial_start
	.word	nfc_relay_ble_profile_serial_stop
	.word	nfc_relay_ble_profile_serial_get_config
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
