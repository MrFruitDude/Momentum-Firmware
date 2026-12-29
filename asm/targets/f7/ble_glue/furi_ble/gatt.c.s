@ Main firmware build of targets/f7/ble_glue/furi_ble/gatt.c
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
	.file	"gatt.c"
	.text
	.section	.rodata.ble_gatt_characteristic_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Failed to add %s char: %d\000"
.LC1:
	.ascii	"GattChar\000"
@ Furi log format
.LC2:
	.ascii	"Failed to add %s char descriptor: %d\000"
	.section	.text.ble_gatt_characteristic_init,"ax",%progbits
	.align	1
	.global	ble_gatt_characteristic_init
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_gatt_characteristic_init, %function
ble_gatt_characteristic_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r0
	sub	sp, sp, #52
	mov	r6, r2
	mov	r4, r1
	cbnz	r1, .L2
.L19:
	mov	ip, #2
	.syntax unified
	sukima15:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r2, #0
	beq	.L19
	movs	r0, #36
	bl	malloc
	mov	r2, r4
	mov	r3, r0
	str	r0, [r6]
	add	ip, r4, #32
.L4:
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	mov	r5, r3
	stmia	r5!, {r0, r1}
	adds	r2, r2, #8
	cmp	r2, ip
	mov	r3, r5
	bne	.L4
	ldr	r0, [r2]	@ unaligned
	str	r0, [r5]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	movs	r1, #0
	ands	r3, r3, #3
	strh	r1, [sp, #42]	@ movhi
	bne	.L5
	ldrh	r3, [r4, #12]
	strh	r3, [sp, #42]	@ movhi
.L6:
	ldrb	r1, [r4, #32]	@ zero_extendqisi2
	adds	r3, r6, #4
	str	r3, [sp, #20]
	mov	r8, #10
	ubfx	r3, r1, #2, #2
	str	r3, [sp, #16]
	str	r8, [sp, #12]
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [r4, #34]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	str	r3, [sp]
	add	r2, r4, #16
	ldrh	r3, [sp, #42]
	ubfx	r1, r1, #4, #2
	mov	r0, r7
	bl	aci_gatt_add_char
	cbnz	r0, .L7
	ldr	r5, [r4, #4]
	strh	r0, [r6, #6]	@ movhi
	cbnz	r5, .L8
.L1:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L5:
	cmp	r3, #1
	bne	.L6
	ldr	r3, [r4, #8]
	ldr	r0, [r4, #12]
	add	r2, sp, #42
	blx	r3
	b	.L6
.L7:
	str	r0, [sp]
	ldr	r3, [r4]
	ldr	r2, .L20
	ldr	r1, .L20+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #0
	strh	r3, [r6, #6]	@ movhi
	b	.L1
.L8:
	ldr	r3, [r5, #16]
	str	r0, [sp, #44]
	add	r2, sp, #42
	add	r1, sp, #44
	ldr	r0, [r5, #20]
	blx	r3
	adds	r3, r6, #6
	ldrb	r2, [r5, #24]	@ zero_extendqisi2
	str	r3, [sp, #32]
	ldrb	r3, [r5, #29]	@ zero_extendqisi2
	strd	r8, r3, [sp, #24]
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	str	r3, [sp, #20]
	ldrb	r3, [r5, #27]	@ zero_extendqisi2
	str	r3, [sp, #16]
	ldrb	r3, [r5, #26]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldr	r3, [sp, #44]
	str	r3, [sp, #8]
	ldrb	r3, [sp, #42]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [r5, #25]	@ zero_extendqisi2
	str	r3, [sp]
	mov	r9, r0
	ldrh	r1, [r6, #4]
	mov	r3, r5
	mov	r0, r7
	bl	aci_gatt_add_char_desc
	cbz	r0, .L10
	str	r0, [sp]
	ldr	r3, [r4]
	ldr	r2, .L20+8
	ldr	r1, .L20+4
	movs	r0, #2
	bl	furi_log_print_format
.L10:
	cmp	r9, #0
	beq	.L1
	ldr	r0, [sp, #44]
	bl	free
	b	.L1
.L21:
	.align	2
.L20:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	ble_gatt_characteristic_init, .-ble_gatt_characteristic_init
	.section	.rodata.ble_gatt_characteristic_delete.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Failed to delete %s char: %d\000"
	.section	.text.ble_gatt_characteristic_delete,"ax",%progbits
	.align	1
	.global	ble_gatt_characteristic_delete
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_gatt_characteristic_delete, %function
ble_gatt_characteristic_delete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r1
	ldrh	r1, [r1, #4]
	bl	aci_gatt_del_char
	cbz	r0, .L23
	ldr	r3, [r4]
	str	r0, [sp]
	ldr	r3, [r3]
	ldr	r2, .L27
	ldr	r1, .L27+4
	movs	r0, #2
	bl	furi_log_print_format
.L23:
	ldr	r0, [r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	free
.L28:
	.align	2
.L27:
	.word	.LC3
	.word	.LC1
	.size	ble_gatt_characteristic_delete, .-ble_gatt_characteristic_delete
	.section	.rodata.ble_gatt_characteristic_update.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Updating %s char\000"
@ Furi log format
.LC5:
	.ascii	"Insufficient resources for %s character"
	.ascii	"istic\000"
@ Furi log format
.LC6:
	.ascii	"Failed updating %s characteristic: %d\000"
	.section	.text.ble_gatt_characteristic_update,"ax",%progbits
	.align	1
	.global	ble_gatt_characteristic_update
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_gatt_characteristic_update, %function
ble_gatt_characteristic_update:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r0
	sub	sp, sp, #20
	mov	r4, r2
	mov	r7, r1
	cbnz	r1, .L30
	mov	ip, #2
	.syntax unified
	sukima226:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldr	r5, [r1]
	ldr	r2, .L58
	ldr	r3, [r5]
	ldr	r1, .L58+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #0
	str	r3, [sp, #12]
	strh	r3, [sp, #10]	@ movhi
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	ands	r3, r3, #3
	bne	.L31
	cbnz	r4, .L32
	ldr	r4, [r5, #8]
.L32:
	ldrh	r3, [r5, #12]
	str	r4, [sp, #12]
	strh	r3, [sp, #10]	@ movhi
.L33:
	movs	r6, #0
.L35:
	ldr	fp, .L58+12
	ldr	r10, .L58+4
	mov	r8, #1000
.L38:
	ldr	r3, [sp, #12]
	str	r3, [sp]
	ldrh	r1, [r7, #4]
	ldrb	r3, [sp, #10]	@ zero_extendqisi2
	movs	r2, #0
	mov	r0, r9
	bl	aci_gatt_update_char_value
	cmp	r0, #100
	mov	r4, r0
	bne	.L37
	ldr	r3, [r5]
	mov	r2, fp
	mov	r1, r10
	movs	r0, #3
	bl	furi_log_print_format
	movs	r0, #1
	bl	furi_delay_ms
	subs	r8, r8, #1
	bne	.L38
	cbz	r6, .L42
	ldr	r0, [sp, #12]
	bl	free
	b	.L42
.L31:
	cmp	r3, #1
	bne	.L33
	ldrd	r3, r0, [r5, #8]
	add	r2, sp, #10
	add	r1, sp, #12
	cmp	r4, #0
	it	ne
	movne	r0, r4
	blx	r3
	mov	r6, r0
	b	.L35
.L37:
	cbz	r6, .L40
	ldr	r0, [sp, #12]
	bl	free
.L40:
	cbz	r4, .L41
.L42:
	str	r4, [sp]
	ldr	r3, [r5]
	ldr	r2, .L58+8
	ldr	r1, .L58+4
	movs	r0, #2
	bl	furi_log_print_format
.L41:
	subs	r0, r4, #0
	it	ne
	movne	r0, #1
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L59:
	.align	2
.L58:
	.word	.LC4
	.word	.LC1
	.word	.LC6
	.word	.LC5
	.size	ble_gatt_characteristic_update, .-ble_gatt_characteristic_update
	.section	.rodata.ble_gatt_service_add.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Failed to add service: %x\000"
	.section	.text.ble_gatt_service_add,"ax",%progbits
	.align	1
	.global	ble_gatt_service_add
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_gatt_service_add, %function
ble_gatt_service_add:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, [sp, #16]
	str	r4, [sp]
	bl	aci_gatt_add_service
	mov	r4, r0
	cbz	r0, .L61
	mov	r3, r0
	ldr	r2, .L65
	ldr	r1, .L65+4
	movs	r0, #2
	bl	furi_log_print_format
.L61:
	clz	r0, r4
	lsrs	r0, r0, #5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L66:
	.align	2
.L65:
	.word	.LC7
	.word	.LC1
	.size	ble_gatt_service_add, .-ble_gatt_service_add
	.section	.rodata.ble_gatt_service_delete.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"Failed to delete service: %x\000"
	.section	.text.ble_gatt_service_delete,"ax",%progbits
	.align	1
	.global	ble_gatt_service_delete
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_gatt_service_delete, %function
ble_gatt_service_delete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	aci_gatt_del_service
	mov	r4, r0
	cbz	r0, .L68
	mov	r3, r0
	ldr	r2, .L72
	ldr	r1, .L72+4
	movs	r0, #2
	bl	furi_log_print_format
.L68:
	clz	r0, r4
	lsrs	r0, r0, #5
	pop	{r4, pc}
.L73:
	.align	2
.L72:
	.word	.LC8
	.word	.LC1
	.size	ble_gatt_service_delete, .-ble_gatt_service_delete
