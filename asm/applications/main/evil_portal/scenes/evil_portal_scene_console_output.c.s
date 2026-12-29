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
	.ascii	"Submitted data appears here:\012u: user p: pass\012"
	.ascii	"\012Save logs writes to SD:\012/ext/apps_data/evil_"
	.ascii	"portal/logs\012\012Press BACK to return\012\000"
.LC3:
	.ascii	"savelogs\000"
.LC4:
	.ascii	"Logs saved to\012/ext/apps_data/evil_portal/logs\012"
	.ascii	"\012Press BACK to return\012\000"
.LC5:
	.ascii	"setapname\000"
.LC6:
	.ascii	"selecthtml\000"
.LC7:
	.ascii	"scanstart\000"
.LC8:
	.ascii	"Scanning for WiFi networks...\012\000"
.LC9:
	.ascii	"sethtml\000"
.LC10:
	.ascii	"Starting portal\012Marauder takes a few secs to sta"
	.ascii	"rt\012Press BACK to return\012\000"
.LC11:
	.ascii	"reset\000"
.LC12:
	.ascii	"Reseting portal\012Press BACK to return\012\012\012"
	.ascii	"\012\000"
.LC13:
	.ascii	"stopscan\012\000"
.LC14:
	.ascii	"sniffbeacon\012\000"
.LC15:
	.ascii	"\012>\000"
.LC16:
	.ascii	"list -a\012\000"
.LC17:
	.ascii	"][CH:\000"
.LC18:
	.ascii	"] \000"
.LC19:
	.ascii	"No WiFi networks found.\012Press BACK to return\012"
	.ascii	"\000"
.LC20:
	.ascii	"setap=%s\012\000"
.LC21:
	.ascii	"ap set\000"
.LC22:
	.ascii	"clearlist -a -s -c\012ssid -a -n '%s'\012\000"
.LC23:
	.ascii	"evilportal -c sethtmlstr\012\000"
.LC24:
	.ascii	"Setting HTML from serial...\000"
.LC25:
	.ascii	"\012\000"
.LC26:
	.ascii	"evilportal -c start\012\000"
.LC27:
	.ascii	"html set\000"
.LC28:
	.ascii	"sethtml=\000"
.LC29:
	.ascii	"\012stopscan\012\000"
	.section	.text.evil_portal_scene_console_output_on_enter,"ax",%progbits
	.align	1
	.global	evil_portal_scene_console_output_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_console_output_on_enter, %function
evil_portal_scene_console_output_on_enter:
	@ args = 0, pretend = 0, frame = 200
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r5, [r0, #28]
	sub	sp, sp, #204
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
.L136:
	mov	r0, r5
	bl	text_box_set_focus
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	ldr	r0, [r4, #20]
	cmp	r3, #0
	beq	.L14
	bl	furi_string_reset
	movs	r3, #0
	ldr	r1, [r4, #80]
	ldr	r0, .L141
	str	r3, [r4, #24]
	strb	r3, [r4, #88]
	movs	r2, #4
	bl	strncmp
	cbnz	r0, .L15
	ldr	r1, .L141+4
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #163
	str	r3, [r4, #24]
.L15:
	ldr	r1, [r4, #80]
	ldr	r0, .L141+8
	movs	r2, #8
	bl	strncmp
	cbnz	r0, .L16
	ldr	r1, .L141+12
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	ldr	r0, [r4, #16]
	adds	r3, r3, #68
	str	r3, [r4, #24]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r0, [r4, #12]
	bl	write_logs
	ldr	r0, [r4, #12]
	bl	furi_string_reset
	ldr	r0, [r4, #16]
	bl	furi_mutex_release
.L16:
	ldr	r5, [r4, #80]
	ldr	r0, .L141+16
	movs	r2, #9
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L17
	movs	r1, #2
.L139:
	ldr	r0, [r4, #8]
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	scene_manager_next_scene
.L11:
	movs	r1, #1
	b	.L136
.L17:
	ldr	r0, .L141+20
	movs	r2, #10
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L18
	movs	r1, #3
	b	.L139
.L18:
	ldr	r0, .L141+24
	movs	r2, #9
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L19
	ldr	r1, .L141+28
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #30
	str	r3, [r4, #24]
.L19:
	ldr	r1, [r4, #80]
	ldr	r0, .L141+32
	movs	r2, #7
	bl	strncmp
	cbnz	r0, .L20
	ldrb	r3, [r4, #87]	@ zero_extendqisi2
	cbz	r3, .L20
	ldr	r1, .L141+36
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #72
	str	r3, [r4, #24]
.L20:
	ldr	r1, [r4, #80]
	ldr	r0, .L141+40
	movs	r2, #5
	bl	strncmp
	ldr	r3, [r4, #20]
	cbnz	r0, .L14
	movs	r2, #1
	strb	r2, [r4, #88]
	ldrb	r2, [r4, #87]	@ zero_extendqisi2
	cbz	r2, .L14
	mov	r0, r3
	ldr	r1, .L141+44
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
	ldr	r1, .L141+48
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_set_handle_rx_data_cb
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L10
	ldr	r5, [r4, #80]
	cmp	r5, #0
	beq	.L10
	ldr	r0, .L141+24
	movs	r2, #9
	mov	r1, r5
	bl	strncmp
	cmp	r0, #0
	bne	.L23
	movs	r3, #1
	ldr	r0, [r4, #356]
	strb	r3, [r4, #354]
	bl	furi_string_reset
	ldr	r1, .L141+52
	ldr	r0, [r4, #36]
	ldr	r6, .L141+56
	movs	r2, #9
	bl	evil_portal_uart_tx
	movs	r5, #20
.L24:
	ldr	r0, [r4, #356]
	mov	r1, r6
	bl	captured.isra.0
	cbnz	r0, .L26
	movs	r0, #100
	subs	r5, r5, #1
	bl	furi_delay_ms
	ands	r5, r5, #255
	bne	.L24
.L26:
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	ldr	r1, .L141+60
	ldr	r0, [r4, #36]
	movs	r2, #12
	bl	evil_portal_uart_tx
	movs	r5, #80
.L25:
	movs	r0, #100
	subs	r5, r5, #1
	bl	furi_delay_ms
	ands	r5, r5, #255
	bne	.L25
	ldr	r0, [r4, #356]
	ldr	r6, .L141+56
	bl	furi_string_reset
	ldr	r1, .L141+52
	ldr	r0, [r4, #36]
	movs	r2, #9
	bl	evil_portal_uart_tx
	movs	r5, #30
.L28:
	ldr	r0, [r4, #356]
	mov	r1, r6
	bl	captured.isra.0
	cbnz	r0, .L30
	movs	r0, #100
	subs	r5, r5, #1
	bl	furi_delay_ms
	ands	r5, r5, #255
	bne	.L28
.L30:
	ldr	r0, [r4, #356]
	ldr	r6, .L141+56
	bl	furi_string_reset
	ldr	r1, .L141+64
	ldr	r0, [r4, #36]
	movs	r2, #8
	bl	evil_portal_uart_tx
	movs	r5, #30
.L29:
	ldr	r0, [r4, #356]
	mov	r1, r6
	bl	captured.isra.0
	cbnz	r0, .L34
	movs	r0, #100
	subs	r5, r5, #1
	bl	furi_delay_ms
	ands	r5, r5, #255
	bne	.L29
.L34:
	movs	r3, #0
	ldr	r0, [r4, #356]
	strb	r3, [r4, #1424]
	bl	furi_string_get_cstr
	mov	r6, r0
	cbz	r0, .L33
	add	r8, sp, #40
.L32:
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L33
	movs	r1, #10
	mov	r0, r6
	bl	strchr
	mov	r7, r0
	cbz	r0, .L36
	subs	r5, r0, r6
	subs	r3, r5, #1
	cmp	r3, #158
	bls	.L37
.L53:
	adds	r6, r7, #1
	b	.L32
.L36:
	mov	r0, r6
	bl	strlen
	subs	r3, r0, #1
	cmp	r3, #158
	mov	r5, r0
	bls	.L38
.L33:
	ldrb	r8, [r4, #1424]	@ zero_extendqisi2
	add	r7, r4, #44
	mov	ip, #1
	mov	lr, #44
.L39:
	uxtb	r3, ip
	cmp	r8, r3
	bhi	.L58
	movs	r3, #0
	strb	r3, [r4, #354]
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	ldrb	r3, [r4, #1424]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L59
	movs	r1, #4
	b	.L139
.L142:
	.align	2
.L141:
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
	.word	.LC12
	.word	evil_portal_console_output_handle_rx_data_cb
	.word	.LC13
	.word	.LC15
	.word	.LC14
	.word	.LC16
.L38:
	mov	r2, r0
	mov	r1, r6
	add	r0, sp, #40
	bl	memcpy
	add	r3, r5, #200
	add	r3, sp, r3
	strb	r7, [r3, #-160]
.L40:
	add	r5, r5, r8
	movs	r2, #0
.L41:
	ldrb	r3, [r5, #-1]!	@ zero_extendqisi2
	cmp	r3, #13
	beq	.L44
	cmp	r3, #32
	bne	.L45
.L44:
	cmp	r5, r8
	strb	r2, [r5]
	bne	.L41
.L45:
	ldrb	r3, [sp, #40]	@ zero_extendqisi2
	cmp	r3, #91
	bne	.L46
	ldr	r1, .L143
	mov	r0, r8
	bl	strstr
	mov	r5, r0
	cbz	r0, .L46
	ldr	r1, .L143+4
	bl	strstr
	mov	r6, r0
	cbz	r0, .L46
	adds	r0, r5, #5
	bl	atoi
	adds	r6, r6, #2
	mov	r10, r0
	movs	r1, #32
	mov	r0, r6
	bl	strrchr
	mov	r5, r0
	cbz	r0, .L46
	cmp	r6, r0
	bcs	.L46
	adds	r0, r0, #1
	bl	atoi
	subs	r5, r5, r6
	cmp	r5, #32
	mov	r9, r0
	bgt	.L46
	mov	r2, r5
	mov	r1, r6
	add	r0, sp, #4
	bl	memcpy
	add	r2, r5, #200
	add	r2, sp, r2
	movs	r3, #0
	strb	r3, [r2, #-196]
	add	r2, sp, #4
.L48:
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	cmp	r1, #32
	bne	.L47
	adds	r3, r3, #1
	cmp	r5, r3
	bne	.L48
.L46:
	cmp	r7, #0
	bne	.L53
	b	.L33
.L37:
	mov	r2, r5
	mov	r1, r6
	mov	r0, r8
	bl	memcpy
	add	r3, r5, #200
	add	r3, sp, r3
	movs	r2, #0
	strb	r2, [r3, #-160]
	b	.L40
.L51:
	mov	r0, fp
	add	r1, sp, #4
	bl	strcmp
	add	fp, fp, #44
	adds	r3, r5, #1
	cbz	r0, .L50
	mov	r5, r3
.L81:
	uxtb	r3, r5
	cmp	r3, r6
	bcc	.L51
	cmp	r6, #23
	bhi	.L46
	movs	r5, #44
	adds	r3, r6, #1
	mla	r0, r5, r6, r4
	mla	r5, r5, r6, r4
	strb	r3, [r4, #1424]
	movs	r2, #33
	add	r1, sp, #4
	add	r0, r0, #368
	bl	strlcpy
	str	r9, [r5, #404]
	strb	r10, [r5, #408]
	b	.L46
.L50:
	movs	r3, #44
	mla	r3, r3, r5, r4
	ldr	r2, [r3, #404]
	cmp	r9, r2
	ble	.L46
	str	r9, [r3, #404]
	strb	r10, [r3, #408]
	b	.L46
.L58:
	add	r6, r7, #368
	ldmia	r6!, {r0, r1, r2, r3}
	add	r5, sp, #40
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1, r2}
	ldr	fp, [r7, #404]
	stm	r5, {r0, r1, r2}
	mov	r10, r7
	add	r5, ip, #-1
.L55:
	ldr	r3, [r10, #360]
	cmp	fp, r3
	ble	.L56
	add	r9, r10, #324
	ldmia	r9!, {r0, r1, r2, r3}
	add	r6, r10, #368
	stmia	r6!, {r0, r1, r2, r3}
	ldmia	r9!, {r0, r1, r2, r3}
	stmia	r6!, {r0, r1, r2, r3}
	ldm	r9, {r0, r1, r2}
	subs	r5, r5, #1
	adds	r3, r5, #1
	stm	r6, {r0, r1, r2}
	sub	r10, r10, #44
	bne	.L55
.L56:
	add	r6, sp, #40
	ldmia	r6!, {r0, r1, r2, r3}
	mla	r5, r5, lr, lr
	add	r5, r5, r4
	add	r5, r5, #368
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1, r2}
	add	ip, ip, #1
	stm	r5, {r0, r1, r2}
	adds	r7, r7, #44
	b	.L39
.L59:
	ldr	r1, .L143+8
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	ldr	r0, [r4, #20]
	ldr	r5, [r4, #28]
	adds	r3, r3, #45
	str	r3, [r4, #24]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	text_box_set_text
.L23:
	ldr	r0, .L143+12
	movs	r2, #7
	mov	r1, r5
	bl	strncmp
	cmp	r0, #0
	bne	.L60
	bl	furi_string_alloc
	movs	r3, #1
	strb	r3, [r4, #354]
	mov	r5, r0
	mov	r0, r4
	bl	evil_portal_read_ap_name
	ldr	r2, [r4, #364]
	ldr	r1, .L143+16
	ldr	r8, .L143+24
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
	ldr	r7, .L143+20
	movs	r6, #69
.L61:
	ldr	r0, [r4, #356]
	mov	r1, r8
	bl	captured.isra.0
	cbnz	r0, .L64
	ldr	r0, [r4, #356]
	mov	r1, r7
	bl	captured.isra.0
	cbnz	r0, .L64
	movs	r0, #100
	subs	r6, r6, #1
	bl	furi_delay_ms
	ands	r6, r6, #255
	bne	.L61
.L64:
	ldr	r1, .L143+24
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cbnz	r0, .L137
	ldr	r1, .L143+20
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cbnz	r0, .L67
.L137:
	ldr	r0, [r4, #364]
	bl	free
	mov	r0, r4
	bl	evil_portal_read_index_html
	ldr	r1, .L143+28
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
	ldr	r1, .L143+32
	movs	r2, #1
.L138:
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	b	.L77
.L144:
	.align	2
.L143:
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC9
	.word	.LC20
	.word	.LC15
	.word	.LC21
	.word	.LC28
	.word	.LC25
.L67:
	ldr	r2, [r4, #364]
	ldr	r1, .L145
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
.L68:
	ldr	r1, [r4, #364]
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cbnz	r0, .L70
	movs	r0, #100
	subs	r6, r6, #1
	bl	furi_delay_ms
	ands	r6, r6, #255
	bne	.L68
.L70:
	ldr	r0, [r4, #364]
	ldr	r8, .L145+12
	ldr	r7, .L145+4
	bl	free
	mov	r0, r4
	bl	evil_portal_read_index_html
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	ldr	r1, .L145+8
	ldr	r0, [r4, #36]
	movs	r2, #25
	bl	evil_portal_uart_tx
	movs	r6, #10
.L69:
	ldr	r0, [r4, #356]
	mov	r1, r8
	bl	captured.isra.0
	cbnz	r0, .L74
	ldr	r0, [r4, #356]
	mov	r1, r7
	bl	captured.isra.0
	cbnz	r0, .L74
	movs	r0, #100
	subs	r6, r6, #1
	bl	furi_delay_ms
	ands	r6, r6, #255
	bne	.L69
.L74:
	ldr	r1, .L145+12
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cbnz	r0, .L72
.L73:
	ldr	r0, [r4, #356]
	ldr	r7, .L145+16
	bl	furi_string_reset
	ldr	r6, [r4, #360]
	mov	r0, r6
	bl	strlen
	mov	r1, r6
	mov	r2, r0
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	ldr	r1, .L145+20
	ldr	r0, [r4, #36]
	movs	r2, #1
	bl	evil_portal_uart_tx
	movs	r6, #20
.L76:
	ldr	r0, [r4, #356]
	mov	r1, r7
	bl	captured.isra.0
	cbnz	r0, .L78
	movs	r0, #100
	subs	r6, r6, #1
	bl	furi_delay_ms
	ands	r6, r6, #255
	bne	.L76
.L78:
	ldr	r1, .L145+24
	movs	r2, #20
	b	.L138
.L72:
	ldr	r1, .L145+4
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cmp	r0, #0
	bne	.L73
.L77:
	ldr	r0, [r4, #360]
	bl	free
	movs	r3, #0
	ldr	r0, [r4, #356]
	strb	r3, [r4, #354]
	bl	furi_string_reset
	mov	r0, r5
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L60:
	ldr	r0, .L145+28
	movs	r2, #5
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L80
	mov	r0, r5
	bl	strlen
	mov	r1, r5
	mov	r2, r0
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	ldr	r1, .L145+32
	movs	r2, #10
.L140:
	ldr	r0, [r4, #36]
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	evil_portal_uart_tx
.L80:
	ldr	r0, .L145+36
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
	ldr	r1, .L145+20
	mov	r2, r6
	b	.L140
.L47:
	ldrb	r6, [r4, #1424]	@ zero_extendqisi2
	add	fp, r4, #368
	movs	r5, #0
	b	.L81
.L10:
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L146:
	.align	2
.L145:
	.word	.LC22
	.word	.LC24
	.word	.LC23
	.word	.LC15
	.word	.LC27
	.word	.LC25
	.word	.LC26
	.word	.LC11
	.word	.LC29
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
