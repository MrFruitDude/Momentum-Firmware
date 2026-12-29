@ Main firmware build of lib/nfc/nfc_device_i.c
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
	.file	"nfc_device_i.c"
	.text
	.section	.rodata.nfc_device_get_data_ptr.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Incorrect protocol\000"
	.section	.text.nfc_device_get_data_ptr,"ax",%progbits
	.align	1
	.global	nfc_device_get_data_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_get_data_ptr, %function
nfc_device_get_data_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldrb	r0, [r0]	@ zero_extendqisi2
	cmp	r0, r1
	mov	r6, r1
	bne	.L2
	ldr	r4, [r4, #4]
.L1:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L2:
	bl	nfc_protocol_has_parent
	cbz	r0, .L4
	ldrb	r5, [r4]	@ zero_extendqisi2
	ldr	r7, .L6
	ldr	r4, [r4, #4]
.L5:
	ldr	r3, [r7, r5, lsl #2]
	mov	r0, r4
	ldr	r3, [r3, #48]
	blx	r3
	mov	r4, r0
	mov	r0, r5
	bl	nfc_protocol_get_parent
	cmp	r6, r0
	mov	r5, r0
	bne	.L5
	b	.L1
.L4:
	ldr	ip, .L6+4
	.syntax unified
	sukima48:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	.align	2
.L6:
	.word	nfc_devices
	.word	.LC0
	.size	nfc_device_get_data_ptr, .-nfc_device_get_data_ptr
