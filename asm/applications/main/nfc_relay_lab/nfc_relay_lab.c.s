@ Main firmware build of applications/main/nfc_relay_lab/nfc_relay_lab.c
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
	.file	"nfc_relay_lab.c"
	.text
	.section	.text.input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	input_callback, %function
input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r2, #-1
	mov	r1, r0
	ldr	r0, [r3, #8]
	b	furi_message_queue_put
	.size	input_callback, .-input_callback
	.section	.rodata.render_callback.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"NFC Relay Lab\000"
.LC3:
	.ascii	"%.35s\000"
.LC4:
	.ascii	"Back = exit\000"
	.section	.text.render_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	render_callback, %function
render_callback:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #76
	mov	r5, r1
	bl	canvas_clear
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_font
	ldr	r3, .L4
	movs	r2, #10
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_str
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	movs	r1, #2
	mov	r0, r4
	addw	r3, r5, #1068
	movs	r2, #22
	bl	canvas_draw_str
	ldr	r0, [r5, #16]
	movs	r1, #50
	bl	furi_mutex_acquire
	cbnz	r0, .L3
	ldr	r2, .L4+4
	addw	r3, r5, #1108
	movs	r1, #36
	mov	r0, sp
	bl	snprintf
	movs	r1, #36
	ldr	r2, .L4+4
	addw	r3, r5, #1188
	add	r0, sp, r1
	bl	snprintf
	ldr	r0, [r5, #16]
	bl	furi_mutex_release
	mov	r3, sp
	movs	r2, #36
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_str
	add	r3, sp, #36
	movs	r2, #48
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_str
.L3:
	ldr	r3, .L4+8
	movs	r2, #62
	movs	r1, #2
	mov	r0, r4
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, lr}
	b	canvas_draw_str
.L5:
	.align	2
.L4:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	render_callback, .-render_callback
	.section	.text.ble_send_text,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_send_text, %function
ble_send_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #24]
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r7, r1
	cbz	r3, .L6
	mov	r0, r1
	bl	strlen
	movs	r4, #0
	mov	r5, r0
.L8:
	cmp	r4, r5
	bcc	.L9
.L6:
	pop	{r4, r5, r6, r7, r8, pc}
.L9:
	sub	r8, r5, r4
	cmp	r8, #200
	it	cs
	movcs	r8, #200
	adds	r1, r7, r4
	ldr	r0, [r6, #24]
	uxth	r2, r8
	bl	nfc_relay_ble_profile_serial_tx
	movs	r0, #2
	add	r4, r4, r8
	bl	furi_delay_ms
	b	.L8
	.size	ble_send_text, .-ble_send_text
	.section	.rodata.bt_serial_callback.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"PING\000"
.LC6:
	.ascii	"PONG\012\000"
@ Furi log format
.LC7:
	.ascii	"BLE response queued (%d bytes)\000"
.LC8:
	.ascii	"NfcRelayLab\000"
	.section	.text.bt_serial_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_serial_callback, %function
bt_serial_callback:
	@ args = 0, pretend = 0, frame = 280
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #284
	add	r6, sp, #4
	stm	r6, {r0, r1, r2}
	ldrb	r5, [r6]	@ zero_extendqisi2
	mov	r4, r3
	cmp	r5, #0
	beq	.L31
.L61:
	movs	r0, #0
	add	sp, sp, #284
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L29:
	ldr	r2, [r6, #4]
	uxth	r3, r5
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	cmp	r2, #10
	bne	.L13
	ldr	r3, [r4, #1064]
	add	r3, r3, r4
	add	r9, r4, #40
	strb	r7, [r3, #40]
	movs	r2, #4
	mov	r1, r8
	mov	r0, r9
	bl	strncmp
	cbnz	r0, .L14
	ldr	r1, .L64
	mov	r0, r4
	bl	ble_send_text
.L15:
	str	r7, [r4, #1064]
.L28:
	adds	r5, r5, #1
.L12:
	ldrh	r2, [r6, #8]
	uxth	r3, r5
	cmp	r2, r3
	bhi	.L29
	b	.L61
.L14:
	mov	r2, #258
	movs	r1, #0
	add	r0, sp, #20
	bl	memset
	mov	r0, r9
.L49:
	mov	r3, r0
	ldrb	r2, [r0], #1	@ zero_extendqisi2
	cmp	r2, #32
	beq	.L49
	cmp	r2, #9
	beq	.L49
	and	r2, r2, #223
	cmp	r2, #82
	it	eq
	moveq	r3, r0
.L50:
	mov	ip, r3
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	cmp	r2, #32
	beq	.L50
	cmp	r2, #9
	beq	.L50
	movs	r3, #0
	add	ip, ip, #-1
	mov	r9, r3
.L63:
	mov	r2, r3
.L19:
	ldrb	r1, [ip, #1]!	@ zero_extendqisi2
	cbz	r1, .L25
	cmp	r1, #13
	beq	.L25
	bhi	.L26
	cmp	r1, #9
	beq	.L19
	cmp	r1, #10
	bne	.L15
.L25:
	cmp	r2, #0
	bne	.L15
	add	r1, sp, #20
	ldr	r0, [r4, #12]
	strh	r9, [sp, #20]	@ movhi
	bl	furi_message_queue_put
	ldr	r2, .L64+4
	ldr	r1, .L64+8
	mov	r3, r9
	movs	r0, #5
	bl	furi_log_print_format
	b	.L15
.L20:
	sub	r0, r1, #97
	cmp	r0, #5
	bhi	.L22
	subs	r1, r1, #87
	b	.L21
.L22:
	sub	r0, r1, #65
	cmp	r0, #5
	bhi	.L15
	subs	r1, r1, #55
	b	.L21
.L32:
	movs	r2, #1
	b	.L19
.L26:
	cmp	r1, #32
	beq	.L19
	sub	r0, r1, #48
	uxtb	lr, r0
	cmp	lr, #9
	bhi	.L20
	mov	r1, r0
.L21:
	orr	r1, r1, r3, lsl #4
	uxtb	r3, r1
	cmp	r2, #0
	beq	.L32
	cmp	r9, #255
	bhi	.L15
	add	r2, sp, #22
	strb	r3, [r2, r9]
	add	r9, r9, #1
	movs	r3, #0
	b	.L63
.L13:
	cmp	r2, #13
	beq	.L28
	ldr	r3, [r4, #1064]
	adds	r1, r3, #1
	cmp	r1, #1024
	bcs	.L15
	add	r3, r3, r4
	str	r1, [r4, #1064]
	strb	r2, [r3, #40]
	b	.L28
.L31:
	ldr	r8, .L64+12
	mov	r7, r5
	b	.L12
.L65:
	.align	2
.L64:
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC5
	.size	bt_serial_callback, .-bt_serial_callback
	.section	.text.bytes_to_hex.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bytes_to_hex.constprop.0, %function
bytes_to_hex.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #256
	push	{r4, lr}
	it	cs
	movcs	r1, #256
	ldr	r4, .L70
	subs	r0, r0, #1
	add	r1, r2, r1, lsl #1
.L68:
	cmp	r2, r1
	bne	.L67
	movs	r3, #0
	strb	r3, [r2]
	pop	{r4, pc}
.L67:
	ldrb	r3, [r0, #1]!	@ zero_extendqisi2
	lsrs	r3, r3, #4
	adds	r2, r2, #2
	ldrb	r3, [r4, r3]	@ zero_extendqisi2
	strb	r3, [r2, #-2]
	ldrb	r3, [r0]	@ zero_extendqisi2
	and	r3, r3, #15
	ldrb	r3, [r4, r3]	@ zero_extendqisi2
	strb	r3, [r2, #-1]
	b	.L68
.L71:
	.align	2
.L70:
	.word	hex.0
	.size	bytes_to_hex.constprop.0, .-bytes_to_hex.constprop.0
	.section	.rodata.nfc_listener_callback.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"RX %.72s\000"
.LC10:
	.ascii	"E %s\012\000"
.LC11:
	.ascii	"TX %.72s\000"
.LC12:
	.ascii	"RX --\000"
.LC13:
	.ascii	"TX --\000"
	.section	.text.nfc_listener_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_callback, %function
nfc_listener_callback:
	@ args = 0, pretend = 0, frame = 1848
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	subw	sp, sp, #1852
	add	r5, sp, #4
	stm	r5, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L73
	cmp	r2, #0
	beq	.L73
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r5, r1
	bne	.L74
	ldr	r3, [r2, #4]
	ldr	r7, [r3]
	mov	r0, r7
	bl	bit_buffer_get_size_bytes
	mov	r6, r0
	mov	r0, r7
	bl	bit_buffer_get_data
	mov	r1, r6
	add	r2, sp, #280
	bl	bytes_to_hex.constprop.0
	ldr	r0, [r4, #16]
	movs	r1, #50
	bl	furi_mutex_acquire
	cbnz	r0, .L75
	ldr	r2, .L85
	add	r3, sp, #280
	movs	r1, #80
	addw	r0, r4, #1108
	bl	snprintf
	ldr	r0, [r4, #16]
	bl	furi_mutex_release
.L75:
	ldr	r0, [r4, #4]
	bl	view_port_update
	ldr	r0, [r4, #12]
	bl	furi_message_queue_reset
	add	r3, sp, #280
	ldr	r2, .L85+4
	mov	r1, #528
	add	r0, sp, #1320
	bl	snprintf
	add	r1, sp, #1320
	mov	r0, r4
	bl	ble_send_text
	mov	r2, #258
	movs	r1, #0
	add	r0, sp, #20
	bl	memset
	movw	r0, #4500
	ldr	r6, [r4, #12]
	bl	furi_ms_to_ticks
	add	r1, sp, #20
	mov	r2, r0
	mov	r0, r6
	bl	furi_message_queue_get
	cbz	r0, .L76
	ldr	r3, .L85+8
	str	r3, [sp, #20]
.L76:
	ldrh	r1, [sp, #20]
	add	r0, sp, #22
	add	r2, sp, #800
	bl	bytes_to_hex.constprop.0
	ldr	r0, [r4, #16]
	movs	r1, #50
	bl	furi_mutex_acquire
	cbnz	r0, .L77
	ldr	r2, .L85+12
	add	r3, sp, #800
	movs	r1, #80
	addw	r0, r4, #1188
	bl	snprintf
	ldr	r0, [r4, #16]
	bl	furi_mutex_release
.L77:
	ldr	r0, [r4, #4]
	bl	view_port_update
	mov	r0, #272
	bl	bit_buffer_alloc
	mov	r4, r0
	bl	bit_buffer_reset
	ldrh	r2, [sp, #20]
	add	r1, sp, #22
	mov	r0, r4
	bl	bit_buffer_append_bytes
	mov	r1, r4
	mov	r0, r5
	bl	iso14443_4a_listener_send_block
	mov	r0, r4
	bl	bit_buffer_free
.L73:
	movs	r0, #0
	addw	sp, sp, #1852
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L74:
	cmp	r3, #1
	bhi	.L73
	ldr	r0, [r4, #16]
	movs	r1, #50
	bl	furi_mutex_acquire
	cbnz	r0, .L78
	ldr	r1, .L85+16
	addw	r0, r4, #1108
	bl	strcpy
	ldr	r1, .L85+20
	addw	r0, r4, #1188
	bl	strcpy
	ldr	r0, [r4, #16]
	bl	furi_mutex_release
.L78:
	ldr	r0, [r4, #4]
	bl	view_port_update
	b	.L73
.L86:
	.align	2
.L85:
	.word	.LC9
	.word	.LC10
	.word	7274498
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.size	nfc_listener_callback, .-nfc_listener_callback
	.section	.rodata.nfc_relay_lab_app.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"gui\000"
.LC15:
	.ascii	"Starting...\000"
.LC16:
	.ascii	"bt\000"
.LC17:
	.ascii	"/data/.bt_serial.keys\000"
@ Furi log format
.LC19:
	.ascii	"BLE profile start failed\000"
.LC20:
	.ascii	"BLE start failed\000"
.LC21:
	.ascii	"BLE advertising...\000"
@ Furi log format
.LC22:
	.ascii	"Failed to restore default BLE profile\000"
	.section	.text.nfc_relay_lab_app,"ax",%progbits
	.align	1
	.global	nfc_relay_lab_app
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_relay_lab_app, %function
nfc_relay_lab_app:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movw	r0, #1268
	bl	malloc
	movw	r2, #1268
	movs	r1, #0
	mov	r4, r0
	bl	memset
	movs	r0, #0
	bl	furi_mutex_alloc
	movs	r1, #8
	str	r0, [r4, #16]
	mov	r0, r1
	bl	furi_message_queue_alloc
	mov	r1, #258
	str	r0, [r4, #8]
	movs	r0, #4
	bl	furi_message_queue_alloc
	str	r0, [r4, #12]
	bl	view_port_alloc
	str	r0, [r4, #4]
	ldr	r0, .L114
	bl	furi_record_open
	addw	r5, r4, #1068
	ldr	r1, .L114+4
	str	r0, [r4]
	mov	r0, r5
	bl	strcpy
	ldr	r1, .L114+8
	addw	r0, r4, #1108
	bl	strcpy
	ldr	r1, .L114+12
	addw	r0, r4, #1188
	bl	strcpy
	ldr	r1, .L114+16
	ldr	r0, [r4, #4]
	mov	r2, r4
	bl	view_port_draw_callback_set
	ldr	r1, .L114+20
	ldr	r0, [r4, #4]
	mov	r2, r4
	bl	view_port_input_callback_set
	ldrd	r0, r1, [r4]
	movs	r2, #4
	bl	gui_add_view_port
	ldr	r0, .L114+24
	bl	furi_record_open
	str	r0, [r4, #20]
	bl	bt_disconnect
	movs	r0, #200
	bl	furi_delay_ms
	ldr	r1, .L114+28
	ldr	r0, [r4, #20]
	bl	bt_keys_storage_set_storage_path
	ldr	r3, .L114+32
	ldm	r3, {r0, r1}
	ldr	r3, .L114+36
	mov	r6, sp
	stm	r6, {r0, r1}
	mov	r2, r6
	ldr	r1, [r3]
	ldr	r0, [r4, #20]
	bl	bt_profile_start
	str	r0, [r4, #24]
	cmp	r0, #0
	bne	.L88
	ldr	r1, .L114+40
	ldr	r2, .L114+44
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r1, .L114+48
.L113:
	mov	r0, r5
	bl	strcpy
	bl	nfc_alloc
	str	r0, [r4, #28]
	bl	iso14443_4a_alloc
	str	r0, [r4, #36]
	bl	iso14443_4a_reset
	ldr	r3, [r4, #36]
	ldr	r1, .L114+52
	ldr	r0, [r3]
	movs	r2, #7
	bl	iso14443_3a_set_uid
	ldr	r3, [r4, #36]
	ldr	r1, .L114+56
	ldr	r0, [r3]
	bl	iso14443_3a_set_atqa
	ldr	r3, [r4, #36]
	movs	r1, #32
	ldr	r0, [r3]
	bl	iso14443_3a_set_sak
	ldr	r3, [r4, #36]
	ldr	r2, .L114+60
	str	r2, [r3, #4]
	movs	r5, #2
	ldr	r0, [r3, #12]
	strb	r5, [r3, #8]
	movs	r1, #1
	bl	simple_array_init
	ldr	r3, [r4, #36]
	ldr	r0, [r3, #12]
	bl	simple_array_get_data
	movs	r3, #128
	strb	r3, [r0]
	ldr	r2, [r4, #36]
	ldr	r0, [r4, #28]
	mov	r1, r5
	bl	nfc_listener_alloc
	ldr	r1, .L114+64
	str	r0, [r4, #32]
	mov	r2, r4
	bl	nfc_listener_start
	ldr	r0, [r4, #4]
	bl	view_port_update
	movw	r7, #517
.L107:
	movs	r0, #100
	ldr	r5, [r4, #8]
	bl	furi_ms_to_ticks
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	furi_message_queue_get
	mov	r5, r0
	cmp	r0, #0
	bne	.L107
	ldrh	r3, [sp, #4]
	cmp	r3, r7
	bne	.L107
	ldr	r0, [r4, #32]
	cbz	r0, .L91
	bl	nfc_listener_stop
	ldr	r0, [r4, #32]
	bl	nfc_listener_free
	str	r5, [r4, #32]
.L91:
	ldr	r0, [r4, #36]
	cbz	r0, .L92
	bl	iso14443_4a_free
	movs	r3, #0
	str	r3, [r4, #36]
.L92:
	ldr	r0, [r4, #28]
	cbz	r0, .L93
	bl	nfc_free
	movs	r3, #0
	str	r3, [r4, #28]
.L93:
	ldr	r3, [r4, #20]
	cbz	r3, .L94
	ldr	r0, [r4, #24]
	cbz	r0, .L95
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	bl	nfc_relay_ble_profile_serial_set_event_callback
	ldr	r0, [r4, #20]
	bl	bt_disconnect
	movs	r0, #200
	bl	furi_delay_ms
	ldr	r0, [r4, #20]
	bl	bt_keys_storage_set_default_path
.L95:
	ldr	r0, [r4, #20]
	bl	bt_profile_restore_default
	cbnz	r0, .L96
	ldr	r2, .L114+68
	ldr	r1, .L114+40
	movs	r0, #2
	bl	furi_log_print_format
.L96:
	movs	r5, #0
	ldr	r0, .L114+24
	str	r5, [r4, #24]
	bl	furi_record_close
	str	r5, [r4, #20]
.L94:
	ldrd	r0, r1, [r4]
	bl	gui_remove_view_port
	ldr	r0, [r4, #4]
	bl	view_port_free
	ldr	r0, [r4, #8]
	bl	furi_message_queue_free
	ldr	r0, [r4, #12]
	bl	furi_message_queue_free
	ldr	r0, [r4, #16]
	bl	furi_mutex_free
	ldr	r0, .L114
	bl	furi_record_close
	mov	r0, r4
	bl	free
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L88:
	mov	r1, #486
	ldr	r2, .L114+72
	mov	r3, r4
	bl	nfc_relay_ble_profile_serial_set_event_callback
	bl	furi_hal_bt_start_advertising
	ldr	r1, .L114+76
	b	.L113
.L115:
	.align	2
.L114:
	.word	.LC14
	.word	.LC15
	.word	.LC12
	.word	.LC13
	.word	render_callback
	.word	input_callback
	.word	.LC16
	.word	.LC17
	.word	.LANCHOR0
	.word	nfc_relay_ble_profile_serial
	.word	.LC8
	.word	.LC19
	.word	.LC20
	.word	uid.2
	.word	atqa.1
	.word	-520062970
	.word	nfc_listener_callback
	.word	.LC22
	.word	bt_serial_callback
	.word	.LC21
	.size	nfc_relay_lab_app, .-nfc_relay_lab_app
	.section	.rodata.hex.0,"a"
	.type	hex.0, %object
	.size	hex.0, 17
hex.0:
	.ascii	"0123456789abcdef\000"
	.section	.rodata.atqa.1,"a"
	.type	atqa.1, %object
	.size	atqa.1, 2
atqa.1:
	.ascii	"D\003"
	.section	.rodata.uid.2,"a"
	.type	uid.2, %object
	.size	uid.2, 7
uid.2:
	.ascii	"\004\021\"3DUf"
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"NfcRelay\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC18:
	.word	.LC0
	.short	4
	.space	2
