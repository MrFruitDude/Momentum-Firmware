@ Main firmware build of targets/f7/ble_glue/services/battery_service.c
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
	.file	"battery_service.c"
	.text
	.section	.text.ble_svc_battery_start,"ax",%progbits
	.align	1
	.global	ble_svc_battery_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_battery_start, %function
ble_svc_battery_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #24
	bl	malloc
	movs	r2, #1
	str	r0, [sp]
	ldr	r1, .L8
	mov	r4, r0
	movs	r3, #8
	mov	r0, r2
	bl	ble_gatt_service_add
	mov	r5, r0
	cbz	r0, .L2
	mov	r2, r4
	ldr	r1, .L8+4
	ldrh	r0, [r2], #4
	bl	ble_gatt_characteristic_init
	mov	r2, r4
	ldr	r1, .L8+8
	ldrh	r0, [r2], #12
	bl	ble_gatt_characteristic_init
	strb	r6, [r4, #20]
	cbnz	r6, .L3
.L1:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L2:
	mov	r0, r4
	bl	free
	mov	r4, r5
	b	.L1
.L3:
	ldr	r3, .L8+12
	ldr	r5, .L8+16
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbnz	r2, .L5
	str	r2, [r5]
	movs	r2, #1
	strb	r2, [r3]
.L5:
	movs	r0, #8
	bl	malloc
	cbnz	r0, .L6
	bl	abort
.L6:
	ldr	r3, [r5]
	str	r3, [r0]
	str	r0, [r5]
	str	r4, [r0, #4]
	b	.L1
.L9:
	.align	2
.L8:
	.word	service_uuid
	.word	battery_svc_chars
	.word	battery_svc_chars+36
	.word	instances_initialized
	.word	instances
	.size	ble_svc_battery_start, .-ble_svc_battery_start
	.section	.text.ble_svc_battery_stop,"ax",%progbits
	.align	1
	.global	ble_svc_battery_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_battery_stop, %function
ble_svc_battery_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L11
	mov	ip, #2
	.syntax unified
	sukima97:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	ldrb	r3, [r0, #20]	@ zero_extendqisi2
	cbz	r3, .L12
	ldr	r1, .L22
	ldr	r0, [r1]
	movs	r3, #0
.L13:
	cbz	r0, .L12
	ldrd	r2, r5, [r0]
	cmp	r5, r4
	bne	.L18
	cbnz	r3, .L14
	str	r2, [r1]
.L15:
	bl	free
.L12:
	mov	r1, r4
	ldrh	r0, [r1], #4
	bl	ble_gatt_characteristic_delete
	mov	r1, r4
	ldrh	r0, [r1], #12
	bl	ble_gatt_characteristic_delete
	ldrh	r0, [r4]
	bl	ble_gatt_service_delete
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L14:
	str	r2, [r3]
	b	.L15
.L18:
	mov	r3, r0
	mov	r0, r2
	b	.L13
.L23:
	.align	2
.L22:
	.word	instances
	.size	ble_svc_battery_stop, .-ble_svc_battery_stop
	.section	.text.ble_svc_battery_update_level,"ax",%progbits
	.align	1
	.global	ble_svc_battery_update_level
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_battery_update_level, %function
ble_svc_battery_update_level:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	strb	r1, [sp, #7]
	mov	r1, r0
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima171:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldrh	r0, [r1], #4
	add	r2, sp, #7
	bl	ble_gatt_characteristic_update
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ble_svc_battery_update_level, .-ble_svc_battery_update_level
	.section	.text.ble_svc_battery_update_power_state,"ax",%progbits
	.align	1
	.global	ble_svc_battery_update_power_state
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_battery_update_power_state, %function
ble_svc_battery_update_power_state:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r1
	mov	r1, r0
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima199:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	cmp	r3, #0
	ite	ne
	movne	r0, #3
	moveq	r0, #2
	mov	r3, #67
	ite	ne
	movne	r2, #2
	moveq	r2, #3
	bfi	r3, r0, #4, #2
	bfi	r3, r2, #2, #2
	ldrh	r0, [r1], #12
	strb	r3, [sp, #4]
	add	r2, sp, #4
	bl	ble_gatt_characteristic_update
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ble_svc_battery_update_power_state, .-ble_svc_battery_update_power_state
	.section	.text.ble_svc_battery_state_update,"ax",%progbits
	.align	1
	.global	ble_svc_battery_state_update
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_battery_state_update, %function
ble_svc_battery_state_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, .L43
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r5, r0
	mov	r6, r1
	cbz	r3, .L30
	ldr	r3, .L43+4
	ldr	r4, [r3]
.L32:
	cbnz	r4, .L35
.L30:
	pop	{r3, r4, r5, r6, r7, pc}
.L35:
	ldr	r7, [r4, #4]
	cbz	r5, .L33
	ldrb	r1, [r5]	@ zero_extendqisi2
	mov	r0, r7
	bl	ble_svc_battery_update_level
.L33:
	cbz	r6, .L34
	ldrb	r1, [r6]	@ zero_extendqisi2
	mov	r0, r7
	bl	ble_svc_battery_update_power_state
.L34:
	ldr	r4, [r4]
	b	.L32
.L44:
	.align	2
.L43:
	.word	instances_initialized
	.word	instances
	.size	ble_svc_battery_state_update, .-ble_svc_battery_state_update
	.section	.bss.instances_initialized,"aw",%nobits
	.type	instances_initialized, %object
	.size	instances_initialized, 1
instances_initialized:
	.space	1
	.section	.bss.instances,"aw",%nobits
	.align	2
	.type	instances, %object
	.size	instances, 4
instances:
	.space	4
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Battery Level\000"
.LC1:
	.ascii	"Power State\000"
	.section	.rodata.battery_svc_chars,"a"
	.align	2
	.type	battery_svc_chars, %object
	.size	battery_svc_chars, 72
battery_svc_chars:
	.word	.LC0
	.space	4
	.space	4
	.short	1
	.space	2
	.short	10777
	.space	14
	.byte	16
	.byte	18
	.byte	1
	.byte	0
	.word	.LC1
	.space	4
	.space	4
	.short	1
	.space	2
	.short	10778
	.space	14
	.byte	16
	.byte	18
	.byte	1
	.byte	0
	.section	.rodata.service_uuid,"a"
	.align	1
	.type	service_uuid, %object
	.size	service_uuid, 2
service_uuid:
	.short	6159
