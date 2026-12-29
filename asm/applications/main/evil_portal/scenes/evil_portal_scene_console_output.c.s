@ Main firmware build of applications/main/evil_portal/scenes/evil_portal_scene_console_output.c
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
	.file	"evil_portal_scene_console_output.c"
	.text
	.section	.rodata.evil_portal_console_output_handle_rx_data_cb.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s\000"
	.section	.text.evil_portal_console_output_handle_rx_data_cb,"ax",%progbits
	.align	1
	.global	evil_portal_console_output_handle_rx_data_cb
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_console_output_handle_rx_data_cb, %function
evil_portal_console_output_handle_rx_data_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldr	r1, [r2, #24]
	movw	r3, #4094
	add	r1, r1, r6
	cmp	r1, r3
	mov	r5, r0
	mov	r4, r2
	str	r1, [r2, #24]
	bls	.L2
	ldr	r0, [r2, #20]
	lsrs	r1, r1, #1
	bl	furi_string_right
	ldr	r0, [r4, #20]
	bl	furi_string_size
	add	r0, r0, r6
	str	r0, [r4, #24]
.L2:
	movs	r3, #0
	strb	r3, [r5, r6]
	ldr	r1, .L7
	ldr	r0, [r4, #20]
	mov	r2, r5
	bl	furi_string_cat_printf
	ldrb	r3, [r4, #354]	@ zero_extendqisi2
	cbz	r3, .L3
	ldr	r1, .L7
	ldr	r0, [r4, #356]
	mov	r2, r5
	bl	furi_string_cat_printf
.L3:
	ldr	r0, [r4, #20]
	ldr	r5, [r4, #28]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	text_box_set_text
.L8:
	.align	2
.L7:
	.word	.LC0
	.size	evil_portal_console_output_handle_rx_data_cb, .-evil_portal_console_output_handle_rx_data_cb
	.section	.text.captured.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	captured.isra.0, %function
captured.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #0
	bl	furi_string_search_str
	adds	r0, r0, #1
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	captured.isra.0, .-captured.isra.0
	.section	.rodata.evil_portal_scene_console_output_on_enter.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"help\000"
.LC2:
	.ascii	"BLUE = Waiting\012GREEN = Good\012RED = Bad\012\012"
	.ascii	"This project is a WIP.\012github.com/bigbrodude6119"
	.ascii	"/flipper-zero-evil-portal\012\012Version 0.0.2\012\012"
	.ascii	"\000"
.LC3:
	.ascii	"Press BACK to return\012\000"
.LC4:
	.ascii	"savelogs\000"
.LC5:
	.ascii	"Logs saved.\012\012\000"
.LC6:
	.ascii	"setapname\000"
.LC7:
	.ascii	"selecthtml\000"
.LC8:
	.ascii	"sethtml\000"
.LC9:
	.ascii	"Starting portal\012Marauder takes a few secs to sta"
	.ascii	"rt\012Press BACK to return\012\000"
.LC10:
	.ascii	"reset\000"
.LC11:
	.ascii	"Reseting portal\012Press BACK to return\012\012\012"
	.ascii	"\012\000"
.LC12:
	.ascii	"setap=%s\012\000"
.LC13:
	.ascii	"ap set\000"
.LC14:
	.ascii	"\012>\000"
.LC15:
	.ascii	"clearlist -a -s -c\012ssid -a -n '%s'\012\000"
.LC16:
	.ascii	"evilportal -c sethtmlstr\012\000"
.LC17:
	.ascii	"Setting HTML from serial...\000"
.LC18:
	.ascii	"\012\000"
.LC19:
	.ascii	"evilportal -c start\012\000"
.LC20:
	.ascii	"html set\000"
.LC21:
	.ascii	"sethtml=\000"
.LC22:
	.ascii	"\012stopscan\012\000"
	.section	.text.evil_portal_scene_console_output_on_enter,"ax",%progbits
	.align	1
	.global	evil_portal_scene_console_output_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_console_output_on_enter, %function
evil_portal_scene_console_output_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, [r0, #28]
	mov	r4, r0
	mov	r0, r5
	bl	text_box_reset
	movs	r1, #0
	mov	r0, r5
	bl	text_box_set_font
	ldrb	r3, [r4, #86]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L11
	movs	r1, #0
.L74:
	mov	r0, r5
	bl	text_box_set_focus
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	ldr	r0, [r4, #20]
	cmp	r3, #0
	beq	.L14
	bl	furi_string_reset
	movs	r3, #0
	ldr	r1, [r4, #80]
	ldr	r0, .L79
	str	r3, [r4, #24]
	strb	r3, [r4, #88]
	movs	r2, #4
	bl	strncmp
	cbnz	r0, .L16
	ldr	r1, .L79+4
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #129
	str	r3, [r4, #24]
	ldrb	r3, [r4, #87]	@ zero_extendqisi2
	cbz	r3, .L16
	ldr	r1, .L79+8
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #21
	str	r3, [r4, #24]
.L16:
	ldr	r1, [r4, #80]
	ldr	r0, .L79+12
	movs	r2, #8
	bl	strncmp
	cbnz	r0, .L19
	ldr	r1, .L79+16
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	ldr	r0, [r4, #16]
	adds	r3, r3, #13
	str	r3, [r4, #24]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r0, [r4, #12]
	bl	write_logs
	ldr	r0, [r4, #12]
	bl	furi_string_reset
	ldr	r0, [r4, #16]
	bl	furi_mutex_release
	ldrb	r3, [r4, #87]	@ zero_extendqisi2
	cbz	r3, .L19
	ldr	r1, .L79+8
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #21
	str	r3, [r4, #24]
.L19:
	ldr	r5, [r4, #80]
	ldr	r0, .L79+20
	movs	r2, #9
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L21
	movs	r1, #2
.L77:
	ldr	r0, [r4, #8]
	pop	{r4, r5, r6, r7, r8, lr}
	b	scene_manager_next_scene
.L11:
	movs	r1, #1
	b	.L74
.L21:
	ldr	r0, .L79+24
	movs	r2, #10
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L22
	movs	r1, #3
	b	.L77
.L22:
	ldr	r0, .L79+28
	movs	r2, #7
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L23
	ldrb	r3, [r4, #87]	@ zero_extendqisi2
	cbz	r3, .L23
	ldr	r1, .L79+32
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #72
	str	r3, [r4, #24]
.L23:
	ldr	r1, [r4, #80]
	ldr	r0, .L79+36
	movs	r2, #5
	bl	strncmp
	ldr	r3, [r4, #20]
	cbnz	r0, .L14
	movs	r2, #1
	strb	r2, [r4, #88]
	ldrb	r2, [r4, #87]	@ zero_extendqisi2
	cbz	r2, .L14
	mov	r0, r3
	ldr	r1, .L79+40
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #40
	str	r3, [r4, #24]
.L14:
	ldr	r0, [r4, #20]
	ldr	r5, [r4, #28]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	text_box_set_text
	movs	r2, #0
	ldr	r0, [r4, #8]
	movs	r1, #1
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #4]
	movs	r1, #1
	bl	view_dispatcher_switch_to_view
	ldr	r1, .L79+44
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_set_handle_rx_data_cb
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L10
	ldr	r5, [r4, #80]
	cmp	r5, #0
	beq	.L10
	ldr	r0, .L79+28
	movs	r2, #7
	mov	r1, r5
	bl	strncmp
	cmp	r0, #0
	bne	.L26
	bl	furi_string_alloc
	movs	r3, #1
	strb	r3, [r4, #354]
	mov	r5, r0
	mov	r0, r4
	bl	evil_portal_read_ap_name
	ldr	r2, [r4, #364]
	ldr	r1, .L79+48
	ldr	r8, .L79+56
	mov	r0, r5
	bl	furi_string_printf
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	mov	r0, r5
	ldr	r7, [r4, #36]
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r7
	bl	evil_portal_uart_tx
	ldr	r7, .L79+52
	movs	r6, #69
.L27:
	ldr	r0, [r4, #356]
	mov	r1, r8
	bl	captured.isra.0
	cbnz	r0, .L30
	ldr	r0, [r4, #356]
	mov	r1, r7
	bl	captured.isra.0
	cbnz	r0, .L30
	movs	r0, #100
	subs	r6, r6, #1
	bl	furi_delay_ms
	ands	r6, r6, #255
	bne	.L27
.L30:
	ldr	r1, .L79+56
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cbnz	r0, .L75
	ldr	r1, .L79+52
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cmp	r0, #0
	bne	.L33
.L75:
	ldr	r0, [r4, #364]
	bl	free
	mov	r0, r4
	bl	evil_portal_read_index_html
	ldr	r1, .L79+60
	mov	r0, r5
	bl	furi_string_set_str
	ldr	r1, [r4, #360]
	mov	r0, r5
	bl	furi_string_cat_str
	mov	r0, r5
	ldr	r7, [r4, #36]
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	strlen
	mov	r1, r6
	mov	r2, r0
	mov	r0, r7
	bl	evil_portal_uart_tx
	ldr	r1, .L79+64
	movs	r2, #1
.L76:
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	b	.L43
.L80:
	.align	2
.L79:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	evil_portal_console_output_handle_rx_data_cb
	.word	.LC12
	.word	.LC14
	.word	.LC13
	.word	.LC21
	.word	.LC18
.L33:
	ldr	r2, [r4, #364]
	ldr	r1, .L81
	mov	r0, r5
	bl	furi_string_printf
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	mov	r0, r5
	ldr	r7, [r4, #36]
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r7
	bl	evil_portal_uart_tx
	movs	r6, #10
.L34:
	ldr	r1, [r4, #364]
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cbnz	r0, .L36
	movs	r0, #100
	subs	r6, r6, #1
	bl	furi_delay_ms
	ands	r6, r6, #255
	bne	.L34
.L36:
	ldr	r0, [r4, #364]
	ldr	r8, .L81+12
	ldr	r7, .L81+4
	bl	free
	mov	r0, r4
	bl	evil_portal_read_index_html
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	ldr	r1, .L81+8
	ldr	r0, [r4, #36]
	movs	r2, #25
	bl	evil_portal_uart_tx
	movs	r6, #10
.L35:
	ldr	r0, [r4, #356]
	mov	r1, r8
	bl	captured.isra.0
	cbnz	r0, .L40
	ldr	r0, [r4, #356]
	mov	r1, r7
	bl	captured.isra.0
	cbnz	r0, .L40
	movs	r0, #100
	subs	r6, r6, #1
	bl	furi_delay_ms
	ands	r6, r6, #255
	bne	.L35
.L40:
	ldr	r1, .L81+12
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cbnz	r0, .L38
.L39:
	ldr	r0, [r4, #356]
	ldr	r7, .L81+16
	bl	furi_string_reset
	ldr	r6, [r4, #360]
	mov	r0, r6
	bl	strlen
	mov	r1, r6
	mov	r2, r0
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	ldr	r1, .L81+20
	ldr	r0, [r4, #36]
	movs	r2, #1
	bl	evil_portal_uart_tx
	movs	r6, #20
.L42:
	ldr	r0, [r4, #356]
	mov	r1, r7
	bl	captured.isra.0
	cbnz	r0, .L44
	movs	r0, #100
	subs	r6, r6, #1
	bl	furi_delay_ms
	ands	r6, r6, #255
	bne	.L42
.L44:
	ldr	r1, .L81+24
	movs	r2, #20
	b	.L76
.L38:
	ldr	r1, .L81+4
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cmp	r0, #0
	bne	.L39
.L43:
	ldr	r0, [r4, #360]
	bl	free
	movs	r3, #0
	ldr	r0, [r4, #356]
	strb	r3, [r4, #354]
	bl	furi_string_reset
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_free
.L26:
	ldr	r0, .L81+28
	movs	r2, #5
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L46
	mov	r0, r5
	bl	strlen
	mov	r1, r5
	mov	r2, r0
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	ldr	r1, .L81+32
	movs	r2, #10
.L78:
	ldr	r0, [r4, #36]
	pop	{r4, r5, r6, r7, r8, lr}
	b	evil_portal_uart_tx
.L46:
	ldr	r0, .L81+36
	movs	r2, #4
	mov	r1, r5
	bl	strncmp
	cmp	r0, #1
	mov	r6, r0
	bne	.L10
	mov	r0, r5
	bl	strlen
	mov	r1, r5
	mov	r2, r0
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	ldr	r1, .L81+20
	mov	r2, r6
	b	.L78
.L10:
	pop	{r4, r5, r6, r7, r8, pc}
.L82:
	.align	2
.L81:
	.word	.LC15
	.word	.LC17
	.word	.LC16
	.word	.LC14
	.word	.LC20
	.word	.LC18
	.word	.LC19
	.word	.LC10
	.word	.LC22
	.word	.LC1
	.size	evil_portal_scene_console_output_on_enter, .-evil_portal_scene_console_output_on_enter
	.section	.text.evil_portal_scene_console_output_on_event,"ax",%progbits
	.align	1
	.global	evil_portal_scene_console_output_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_console_output_on_event, %function
evil_portal_scene_console_output_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r0, [sp]	@ zero_extendqisi2
	subs	r3, r0, #2
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	add	sp, sp, #8
	@ sp needed
	bx	lr
	.size	evil_portal_scene_console_output_on_event, .-evil_portal_scene_console_output_on_event
	.section	.text.evil_portal_scene_console_output_on_exit,"ax",%progbits
	.align	1
	.global	evil_portal_scene_console_output_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_console_output_on_exit, %function
evil_portal_scene_console_output_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #36]
	movs	r1, #0
	b	evil_portal_uart_set_handle_rx_data_cb
	.size	evil_portal_scene_console_output_on_exit, .-evil_portal_scene_console_output_on_exit
