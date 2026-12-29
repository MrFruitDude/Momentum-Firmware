@ Main firmware build of targets/f7/ble_glue/services/serial_service.c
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
	.file	"serial_service.c"
	.text
	.section	.rodata.ble_svc_serial_event_handler.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"RX descriptor event\000"
.LC1:
	.ascii	"BtSerialSvc\000"
@ Furi log format
.LC2:
	.ascii	"Received %d bytes\000"
@ Furi log format
.LC3:
	.ascii	"Received %d, while was ready to receive"
	.ascii	" %d bytes. Can lead to buffer overflow!\000"
@ Furi log format
.LC4:
	.ascii	"Available buff size: %ld\000"
@ Furi log format
.LC5:
	.ascii	"Ack received\000"
	.section	.text.ble_svc_serial_event_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_serial_event_handler, %function
ble_svc_serial_event_handler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	cmp	r3, #255
	sub	sp, sp, #28
	mov	r5, r0
	mov	r4, r1
	bne	.L2
	ldrh	r3, [r0, #3]	@ unaligned
	movw	r2, #3073
	cmp	r3, r2
	bne	.L3
	ldrh	r3, [r1, #8]
	ldrh	r2, [r0, #7]	@ unaligned
	adds	r1, r3, #2
	cmp	r2, r1
	bne	.L4
	ldr	r2, .L23
	ldr	r1, .L23+4
	movs	r0, #5
	bl	furi_log_print_format
.L5:
	movs	r0, #1
	b	.L11
.L4:
	adds	r3, r3, #1
	cmp	r2, r3
	bne	.L6
	ldrh	r3, [r0, #11]	@ unaligned
	ldr	r2, .L23+8
	ldr	r1, .L23+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #48]
	cmp	r3, #0
	beq	.L5
	ldr	r0, [r4, #36]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L8
.L22:
	mov	ip, #2
	.syntax unified
	sukima64:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldrh	r3, [r5, #11]	@ unaligned
	ldrh	r2, [r4, #44]
	cmp	r3, r2
	bls	.L9
	str	r2, [sp]
	ldr	r1, .L23+4
	ldr	r2, .L23+12
	movs	r0, #3
	bl	furi_log_print_format
.L9:
	ldrh	r2, [r5, #11]	@ unaligned
	ldrh	r3, [r4, #44]
	strh	r2, [sp, #20]	@ movhi
	uxth	r1, r2
	cmp	r3, r1
	ite	hi
	subhi	r3, r3, r1
	subls	r3, r3, r3
	strh	r3, [r4, #44]	@ movhi
	adds	r5, r5, #13
	movs	r3, #0
	strb	r3, [sp, #12]
	str	r5, [sp, #16]
	add	r2, sp, #24
	ldmdb	r2, {r0, r1, r2}
	ldrd	r5, r3, [r4, #48]
	blx	r5
	ldr	r2, .L23+16
	ldr	r1, .L23+4
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #36]
	bl	furi_mutex_release
	cmp	r0, #0
	beq	.L5
	b	.L22
.L6:
	ldrh	r3, [r4, #32]
	adds	r3, r3, #1
	cmp	r2, r3
	bne	.L2
	ldrb	r3, [r0, #13]	@ zero_extendqisi2
	cbnz	r3, .L2
	ldr	r5, [r4, #48]
	cbz	r5, .L2
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #2
	strb	r3, [sp, #12]
	add	r2, sp, #12
	ldm	r2, {r0, r1, r2}
	ldr	r3, [r4, #52]
	blx	r5
.L2:
	movs	r0, #0
.L11:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L3:
	movw	r2, #3095
	cmp	r3, r2
	bne	.L2
	ldr	r2, .L23+20
	ldr	r1, .L23+4
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r5, [r4, #48]
	cmp	r5, #0
	beq	.L5
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #1
	strb	r3, [sp, #12]
	add	r2, sp, #12
	ldm	r2, {r0, r1, r2}
	ldr	r3, [r4, #52]
	blx	r5
	b	.L5
.L24:
	.align	2
.L23:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	ble_svc_serial_event_handler, .-ble_svc_serial_event_handler
	.section	.text.ble_svc_serial_start,"ax",%progbits
	.align	1
	.global	ble_svc_serial_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_serial_start, %function
ble_svc_serial_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r0, #60
	sub	sp, sp, #20
	bl	malloc
	mov	r4, r0
	mov	r1, r0
	ldr	r0, .L30
	bl	ble_event_dispatcher_register_svc_handler
	ldr	r1, .L30+4
	str	r0, [r4, #56]
	movs	r3, #12
	str	r4, [sp]
	movs	r2, #1
	movs	r0, #2
	bl	ble_gatt_service_add
	mov	r5, r0
	cbnz	r0, .L26
	mov	r0, r4
	bl	free
	mov	r4, r5
.L25:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L26:
	ldr	r6, .L30+8
	adds	r5, r4, #4
	add	r7, r4, #36
.L28:
	mov	r2, r5
	mov	r1, r6
	ldrh	r0, [r4]
	adds	r5, r5, #8
	bl	ble_gatt_characteristic_init
	cmp	r5, r7
	add	r6, r6, #36
	bne	.L28
	mov	r1, r4
	movs	r5, #0
	ldrh	r0, [r1], #28
	strb	r5, [sp, #15]
	add	r2, sp, #15
	bl	ble_gatt_characteristic_update
	mov	r0, r5
	bl	furi_mutex_alloc
	str	r0, [r4, #36]
	b	.L25
.L31:
	.align	2
.L30:
	.word	ble_svc_serial_event_handler
	.word	service_uuid
	.word	ble_svc_serial_chars
	.size	ble_svc_serial_start, .-ble_svc_serial_start
	.section	.text.ble_svc_serial_set_callbacks,"ax",%progbits
	.align	1
	.global	ble_svc_serial_set_callbacks
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_serial_set_callbacks, %function
ble_svc_serial_set_callbacks:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima273:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	str	r1, [r0, #40]
	strh	r1, [r0, #44]	@ movhi
	rev	r1, r1
	str	r1, [sp, #4]
	mov	r1, r0
	strd	r2, r3, [r0, #48]
	ldrh	r0, [r1], #20
	add	r2, sp, #4
	bl	ble_gatt_characteristic_update
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ble_svc_serial_set_callbacks, .-ble_svc_serial_set_callbacks
	.section	.rodata.ble_svc_serial_notify_buffer_is_empty.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Buffer is empty. Notifying client\000"
	.section	.text.ble_svc_serial_notify_buffer_is_empty,"ax",%progbits
	.align	1
	.global	ble_svc_serial_notify_buffer_is_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_serial_notify_buffer_is_empty, %function
ble_svc_serial_notify_buffer_is_empty:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L35
.L41:
	mov	ip, #2
	.syntax unified
	sukima306:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	ldr	r0, [r0, #36]
	cmp	r0, #0
	beq	.L41
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L41
	ldrh	r3, [r4, #44]
	cbnz	r3, .L38
	ldr	r2, .L42
	ldr	r1, .L42+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #40]
	strh	r3, [r4, #44]	@ movhi
	mov	r1, r4
	rev	r2, r3
	str	r2, [sp, #4]
	ldrh	r0, [r1], #20
	add	r2, sp, #4
	bl	ble_gatt_characteristic_update
.L38:
	ldr	r0, [r4, #36]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L41
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L43:
	.align	2
.L42:
	.word	.LC6
	.word	.LC1
	.size	ble_svc_serial_notify_buffer_is_empty, .-ble_svc_serial_notify_buffer_is_empty
	.section	.text.ble_svc_serial_stop,"ax",%progbits
	.align	1
	.global	ble_svc_serial_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_serial_stop, %function
ble_svc_serial_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L45
	mov	ip, #2
	.syntax unified
	sukima370:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L45:
	ldr	r0, [r0, #56]
	bl	ble_event_dispatcher_unregister_svc_handler
	adds	r5, r4, #4
	add	r6, r4, #36
.L46:
	mov	r1, r5
	ldrh	r0, [r4]
	adds	r5, r5, #8
	bl	ble_gatt_characteristic_delete
	cmp	r5, r6
	bne	.L46
	ldrh	r0, [r4]
	bl	ble_gatt_service_delete
	ldr	r0, [r4, #36]
	bl	furi_mutex_free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
	.size	ble_svc_serial_stop, .-ble_svc_serial_stop
	.section	.rodata.ble_svc_serial_update_tx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Failed updating TX characteristic: %d\000"
	.section	.text.ble_svc_serial_update_tx,"ax",%progbits
	.align	1
	.global	ble_svc_serial_update_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_serial_update_tx, %function
ble_svc_serial_update_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	cmp	r2, #486
	sub	sp, sp, #20
	mov	r6, r0
	mov	r7, r1
	mov	r5, r2
	bhi	.L49
	mov	r4, r2
.L50:
	cbnz	r4, .L52
	movs	r0, #1
	b	.L51
.L52:
	cmp	r4, #243
	mov	r2, r4
	sub	r1, r5, r4
	it	cs
	movcs	r2, #243
	uxth	r0, r1
	subs	r4, r4, r2
	uxtb	r2, r2
	strd	r0, r2, [sp, #4]
	uxth	r4, r4
	uxtah	r1, r7, r1
	clz	r3, r4
	str	r1, [sp, #12]
	str	r5, [sp]
	lsrs	r3, r3, #5
	lsls	r3, r3, #1
	ldrh	r2, [r6, #16]
	ldrh	r1, [r6]
	movs	r0, #0
	bl	aci_gatt_update_char_value_ext
	mov	r3, r0
	cmp	r0, #0
	beq	.L50
	ldr	r2, .L55
	ldr	r1, .L55+4
	movs	r0, #2
	bl	furi_log_print_format
.L49:
	movs	r0, #0
.L51:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L56:
	.align	2
.L55:
	.word	.LC7
	.word	.LC1
	.size	ble_svc_serial_update_tx, .-ble_svc_serial_update_tx
	.section	.text.ble_svc_serial_set_rpc_active,"ax",%progbits
	.align	1
	.global	ble_svc_serial_set_rpc_active
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_svc_serial_set_rpc_active, %function
ble_svc_serial_set_rpc_active:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r1
	mov	r1, r0
	cbnz	r0, .L58
	mov	ip, #2
	.syntax unified
	sukima487:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	ldrh	r0, [r1], #28
	strb	r3, [sp, #7]
	add	r2, sp, #7
	bl	ble_gatt_characteristic_update
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ble_svc_serial_set_rpc_active, .-ble_svc_serial_set_rpc_active
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"RX\000"
.LC9:
	.ascii	"TX\000"
.LC10:
	.ascii	"Flow control\000"
.LC11:
	.ascii	"RPC status\000"
	.section	.rodata.ble_svc_serial_chars,"a"
	.align	2
	.type	ble_svc_serial_chars, %object
	.size	ble_svc_serial_chars, 144
ble_svc_serial_chars:
	.word	.LC8
	.space	4
	.space	4
	.short	486
	.space	2
	.byte	0
	.byte	0
	.byte	-2
	.byte	98
	.byte	-114
	.byte	34
	.byte	69
	.byte	65
	.byte	-99
	.byte	76
	.byte	33
	.byte	-19
	.byte	-82
	.byte	-126
	.byte	-19
	.byte	25
	.byte	36
	.byte	14
	.byte	9
	.byte	1
	.word	.LC9
	.space	4
	.space	4
	.short	486
	.space	2
	.byte	0
	.byte	0
	.byte	-2
	.byte	97
	.byte	-114
	.byte	34
	.byte	69
	.byte	65
	.byte	-99
	.byte	76
	.byte	33
	.byte	-19
	.byte	-82
	.byte	-126
	.byte	-19
	.byte	25
	.byte	36
	.byte	34
	.byte	1
	.byte	0
	.word	.LC10
	.space	4
	.space	4
	.short	4
	.space	2
	.byte	0
	.byte	0
	.byte	-2
	.byte	99
	.byte	-114
	.byte	34
	.byte	69
	.byte	65
	.byte	-99
	.byte	76
	.byte	33
	.byte	-19
	.byte	-82
	.byte	-126
	.byte	-19
	.byte	25
	.byte	32
	.byte	18
	.byte	1
	.byte	0
	.word	.LC11
	.space	4
	.space	4
	.short	4
	.space	2
	.byte	0
	.byte	0
	.byte	-2
	.byte	100
	.byte	-114
	.byte	34
	.byte	69
	.byte	65
	.byte	-99
	.byte	76
	.byte	33
	.byte	-19
	.byte	-82
	.byte	-126
	.byte	-19
	.byte	25
	.byte	32
	.byte	26
	.byte	9
	.byte	1
	.section	.rodata.service_uuid,"a"
	.type	service_uuid, %object
	.size	service_uuid, 16
service_uuid:
	.byte	0
	.byte	0
	.byte	-2
	.byte	96
	.byte	-52
	.byte	122
	.byte	72
	.byte	42
	.byte	-104
	.byte	74
	.byte	127
	.byte	46
	.byte	-43
	.byte	-77
	.byte	-27
	.byte	-113
