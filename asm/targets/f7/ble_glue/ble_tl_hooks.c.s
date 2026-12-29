@ Main firmware build of targets/f7/ble_glue/ble_tl_hooks.c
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
	.file	"ble_tl_hooks.c"
	.text
	.section	.rodata.ble_glue_TL_SYS_SendCmd.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ST(R) Copro(R) HardFault\000"
	.section	.text.ble_glue_TL_SYS_SendCmd,"ax",%progbits
	.align	1
	.global	ble_glue_TL_SYS_SendCmd
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_TL_SYS_SendCmd, %function
ble_glue_TL_SYS_SendCmd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	ble_glue_get_hardfault_info
	cbz	r0, .L2
	ldr	ip, .L3
	.syntax unified
	sukima14:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	TL_SYS_SendCmd
.L4:
	.align	2
.L3:
	.word	.LC0
	.size	ble_glue_TL_SYS_SendCmd, .-ble_glue_TL_SYS_SendCmd
	.section	.text.ble_glue_TL_BLE_SendCmd,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_TL_BLE_SendCmd, %function
ble_glue_TL_BLE_SendCmd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	ble_glue_get_hardfault_info
	cbz	r0, .L6
	ldr	ip, .L7
	.syntax unified
	sukima45:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	TL_BLE_SendCmd
.L8:
	.align	2
.L7:
	.word	.LC0
	.size	ble_glue_TL_BLE_SendCmd, .-ble_glue_TL_BLE_SendCmd
	.section	.text.shci_register_io_bus,"ax",%progbits
	.align	1
	.global	shci_register_io_bus
	.syntax unified
	.thumb
	.thumb_func
	.type	shci_register_io_bus, %function
shci_register_io_bus:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L10
	str	r3, [r0]
	ldr	r3, .L10+4
	str	r3, [r0, #16]
	bx	lr
.L11:
	.align	2
.L10:
	.word	TL_SYS_Init
	.word	ble_glue_TL_SYS_SendCmd
	.size	shci_register_io_bus, .-shci_register_io_bus
	.section	.text.hci_register_io_bus,"ax",%progbits
	.align	1
	.global	hci_register_io_bus
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_register_io_bus, %function
hci_register_io_bus:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L13
	str	r3, [r0]
	ldr	r3, .L13+4
	str	r3, [r0, #16]
	bx	lr
.L14:
	.align	2
.L13:
	.word	TL_BLE_Init
	.word	ble_glue_TL_BLE_SendCmd
	.size	hci_register_io_bus, .-hci_register_io_bus
