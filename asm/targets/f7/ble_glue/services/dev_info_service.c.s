@ Main firmware build of targets/f7/ble_glue/services/dev_info_service.c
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
	.file	"dev_info_service.c"
	.text
	.section	.text.dev_info_char_data_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dev_info_char_data_callback, %function
dev_info_char_data_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r2
	mov	r5, r0
	mov	r4, r1
	bl	strlen
	strh	r0, [r6]	@ movhi
	cbz	r4, .L2
	str	r5, [r4]
.L2:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
	.size	dev_info_char_data_callback, .-dev_info_char_data_callback
	.section	.rodata.ble_svc_dev_info_start.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %s %s %s\000"
.LC1:
	.ascii	"%d\000"
	.section	.text.ble_svc_dev_info_start,"ax",%progbits
	.align	1
	.global	ble_svc_dev_info_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_dev_info_start, %function
ble_svc_dev_info_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r0, #44
	sub	sp, sp, #28
	bl	malloc
	mov	r4, r0
	movs	r0, #0
	bl	version_get_githash
	mov	r5, r0
	movs	r0, #0
	bl	version_get_gitbranch
	mov	r6, r0
	movs	r0, #0
	bl	version_get_gitbranchnum
	mov	r7, r0
	movs	r0, #0
	bl	version_get_builddate
	mov	r3, r5
	ldr	r2, .L11
	str	r6, [sp]
	movs	r1, #40
	strd	r7, r0, [sp, #4]
	ldr	r0, .L11+4
	bl	snprintf
	movs	r0, #0
	bl	version_get_target
	ldr	r2, .L11+8
	mov	r3, r0
	movs	r1, #4
	ldr	r0, .L11+12
	bl	snprintf
	movw	r3, #6154
	movs	r2, #1
	strh	r3, [sp, #22]	@ movhi
	str	r4, [sp]
	movs	r3, #11
	add	r1, sp, #22
	mov	r0, r2
	bl	ble_gatt_service_add
	mov	r5, r0
	cbnz	r0, .L7
	mov	r0, r4
	bl	free
	mov	r4, r5
.L6:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L7:
	ldr	r6, .L11+16
	adds	r5, r4, #4
	add	r7, r4, #44
.L9:
	mov	r2, r5
	mov	r1, r6
	ldrh	r0, [r4]
	bl	ble_gatt_characteristic_init
	mov	r1, r5
	ldrh	r0, [r4]
	movs	r2, #0
	adds	r5, r5, #8
	bl	ble_gatt_characteristic_update
	cmp	r5, r7
	add	r6, r6, #36
	bne	.L9
	b	.L6
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	software_revision
	.word	.LC1
	.word	hardware_revision
	.word	ble_svc_dev_info_chars
	.size	ble_svc_dev_info_start, .-ble_svc_dev_info_start
	.section	.text.ble_svc_dev_info_stop,"ax",%progbits
	.align	1
	.global	ble_svc_dev_info_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_dev_info_stop, %function
ble_svc_dev_info_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L14
	mov	ip, #2
	.syntax unified
	sukima131:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	adds	r5, r0, #4
	add	r6, r0, #44
.L15:
	mov	r1, r5
	ldrh	r0, [r4]
	adds	r5, r5, #8
	bl	ble_gatt_characteristic_delete
	cmp	r5, r6
	bne	.L15
	ldrh	r0, [r4]
	bl	ble_gatt_service_delete
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
	.size	ble_svc_dev_info_stop, .-ble_svc_dev_info_stop
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Manufacturer Name\000"
.LC3:
	.ascii	"Serial Number\000"
.LC4:
	.ascii	"Firmware Revision\000"
.LC5:
	.ascii	"Software Revision\000"
.LC6:
	.ascii	"RPC Version\000"
	.section	.rodata.ble_svc_dev_info_chars,"a"
	.align	2
	.type	ble_svc_dev_info_chars, %object
	.size	ble_svc_dev_info_chars, 180
ble_svc_dev_info_chars:
	.word	.LC2
	.space	4
	.word	dev_info_man_name
	.short	20
	.space	2
	.short	10793
	.space	14
	.byte	16
	.byte	2
	.byte	1
	.byte	0
	.word	.LC3
	.space	4
	.word	dev_info_serial_num
	.short	3
	.space	2
	.short	10789
	.space	14
	.byte	16
	.byte	2
	.byte	1
	.byte	0
	.word	.LC4
	.space	4
	.word	dev_info_char_data_callback
	.word	hardware_revision
	.short	10790
	.space	14
	.byte	17
	.byte	2
	.byte	1
	.byte	0
	.word	.LC5
	.space	4
	.word	dev_info_char_data_callback
	.word	software_revision
	.short	10792
	.space	14
	.byte	17
	.byte	2
	.byte	1
	.byte	0
	.word	.LC6
	.space	4
	.word	dev_info_rpc_version
	.short	4
	.space	2
	.byte	51
	.byte	-87
	.byte	-75
	.byte	62
	.byte	-121
	.byte	93
	.byte	26
	.byte	-114
	.byte	-56
	.byte	71
	.byte	94
	.byte	-82
	.byte	109
	.byte	102
	.byte	-10
	.byte	3
	.byte	32
	.byte	2
	.byte	1
	.byte	0
	.section	.bss.software_revision,"aw",%nobits
	.type	software_revision, %object
	.size	software_revision, 40
software_revision:
	.space	40
	.section	.bss.hardware_revision,"aw",%nobits
	.type	hardware_revision, %object
	.size	hardware_revision, 4
hardware_revision:
	.space	4
	.section	.rodata.dev_info_rpc_version,"a"
	.type	dev_info_rpc_version, %object
	.size	dev_info_rpc_version, 5
dev_info_rpc_version:
	.ascii	"0.25\000"
	.section	.rodata.dev_info_serial_num,"a"
	.type	dev_info_serial_num, %object
	.size	dev_info_serial_num, 4
dev_info_serial_num:
	.ascii	"1.0\000"
	.section	.rodata.dev_info_man_name,"a"
	.type	dev_info_man_name, %object
	.size	dev_info_man_name, 21
dev_info_man_name:
	.ascii	"Flipper Devices Inc.\000"
