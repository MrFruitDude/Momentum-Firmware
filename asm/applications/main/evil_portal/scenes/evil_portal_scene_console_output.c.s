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
	movs	r3, #0
	push	{r4, r5, r6, lr}
	strb	r3, [r0, r1]
	ldrb	r3, [r2, #355]	@ zero_extendqisi2
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	cbnz	r3, .L2
	ldr	r1, [r2, #24]
	movw	r3, #4094
	add	r1, r1, r6
	cmp	r1, r3
	str	r1, [r2, #24]
	bls	.L3
	ldr	r0, [r2, #20]
	lsrs	r1, r1, #1
	bl	furi_string_right
	ldr	r0, [r4, #20]
	bl	furi_string_size
	add	r0, r0, r6
	str	r0, [r4, #24]
.L3:
	ldr	r1, .L9
	ldr	r0, [r4, #20]
	mov	r2, r5
	bl	furi_string_cat_printf
.L2:
	ldrb	r3, [r4, #354]	@ zero_extendqisi2
	cbz	r3, .L4
	ldr	r1, .L9
	ldr	r0, [r4, #356]
	mov	r2, r5
	bl	furi_string_cat_printf
.L4:
	ldrb	r3, [r4, #355]	@ zero_extendqisi2
	cbnz	r3, .L1
	ldr	r0, [r4, #20]
	ldr	r5, [r4, #28]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	text_box_set_text
.L1:
	pop	{r4, r5, r6, pc}
.L10:
	.align	2
.L9:
	.word	.LC0
	.size	evil_portal_console_output_handle_rx_data_cb, .-evil_portal_console_output_handle_rx_data_cb
	.section	.rodata.evil_portal_console_progress.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Evil Portal\012%s\012%s %u%%\012\012Please wait...\000"
	.section	.text.evil_portal_console_progress,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_console_progress, %function
evil_portal_console_progress:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r3, #50
	sub	sp, sp, #28
	mov	r4, r0
	movs	r0, #10
	smlabb	r0, r0, r2, r3
	add	r6, sp, #8
	movs	r3, #100
	udiv	r0, r0, r3
	movs	r3, #91
	strb	r3, [sp, #8]
	uxtb	r0, r0
	movs	r5, #0
	mov	r3, r6
.L13:
	uxtb	r7, r5
	adds	r5, r5, #1
	cmp	r0, r7
	ite	hi
	movhi	r7, #35
	movls	r7, #45
	cmp	r5, #10
	strb	r7, [r6, #1]!
	bne	.L13
	movs	r0, #93
	str	r2, [sp]
	strb	r0, [sp, #19]
	movs	r0, #0
	mov	r2, r1
	strb	r0, [sp, #20]
	ldr	r1, .L16
	ldr	r0, [r4, #20]
	bl	furi_string_printf
	ldr	r0, [r4, #20]
	bl	furi_string_size
	str	r0, [r4, #24]
	ldr	r0, [r4, #20]
	ldr	r5, [r4, #28]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	text_box_set_text
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L17:
	.align	2
.L16:
	.word	.LC1
	.size	evil_portal_console_progress, .-evil_portal_console_progress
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
.LC2:
	.ascii	"help\000"
.LC3:
	.ascii	"BLUE = Waiting\012GREEN = Good\012RED = Bad\012\012"
	.ascii	"Submitted data appears here:\012u: user p: pass\012"
	.ascii	"\012Save logs writes to SD:\012/ext/apps_data/evil_"
	.ascii	"portal/logs\012\012Press BACK to return\012\000"
.LC4:
	.ascii	"savelogs\000"
.LC5:
	.ascii	"Logs saved to\012/ext/apps_data/evil_portal/logs\012"
	.ascii	"\012Press BACK to return\012\000"
.LC6:
	.ascii	"setapname\000"
.LC7:
	.ascii	"selecthtml\000"
.LC8:
	.ascii	"scanstart\000"
.LC9:
	.ascii	"Scanning for WiFi networks...\012\000"
.LC10:
	.ascii	"reset\000"
.LC11:
	.ascii	"Reseting portal\012Press BACK to return\012\012\012"
	.ascii	"\012\000"
.LC12:
	.ascii	"stopscan\012\000"
.LC13:
	.ascii	"scanall\012\000"
.LC14:
	.ascii	"\012>\000"
.LC15:
	.ascii	"list -a\012\000"
.LC16:
	.ascii	"][CH:\000"
.LC17:
	.ascii	"] \000"
.LC18:
	.ascii	"No WiFi networks found.\012Press BACK to return\012"
	.ascii	"\000"
.LC19:
	.ascii	"sethtml\000"
.LC20:
	.ascii	"Restarting board\000"
.LC21:
	.ascii	"reboot\012\000"
.LC22:
	.ascii	"Configuring portal\000"
.LC23:
	.ascii	"setap=%s\012\000"
.LC24:
	.ascii	"ap set\000"
.LC25:
	.ascii	"clearlist -a -s -c\012ssid -a -n '%s'\012\000"
.LC26:
	.ascii	"Loading page\000"
.LC27:
	.ascii	"evilportal -c sethtmlstr\012\000"
.LC28:
	.ascii	"Setting HTML from serial...\000"
.LC29:
	.ascii	"Sending page\000"
.LC30:
	.ascii	"\012\000"
.LC31:
	.ascii	"Starting portal\000"
.LC32:
	.ascii	"evilportal -c start\012\000"
.LC33:
	.ascii	"html set\000"
.LC34:
	.ascii	"Evil Portal READY\000"
.LC35:
	.ascii	"sethtml=\000"
.LC36:
	.ascii	"Portal ready\012SSID: %s\012\012Live data:\012\000"
.LC37:
	.ascii	"Evil Portal\012Portal started\012\000"
.LC38:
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
	beq	.L20
	movs	r1, #0
.L160:
	mov	r0, r5
	bl	text_box_set_focus
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	ldr	r0, [r4, #20]
	cmp	r3, #0
	beq	.L23
	bl	furi_string_reset
	movs	r3, #0
	ldr	r1, [r4, #80]
	ldr	r0, .L163
	str	r3, [r4, #24]
	strb	r3, [r4, #88]
	movs	r2, #4
	bl	strncmp
	cbnz	r0, .L24
	ldr	r1, .L163+4
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #163
	str	r3, [r4, #24]
.L24:
	ldr	r1, [r4, #80]
	ldr	r0, .L163+8
	movs	r2, #8
	bl	strncmp
	cbnz	r0, .L25
	ldr	r1, .L163+12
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
.L25:
	ldr	r5, [r4, #80]
	ldr	r0, .L163+16
	movs	r2, #9
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L26
	movs	r1, #2
.L161:
	ldr	r0, [r4, #8]
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	scene_manager_next_scene
.L20:
	movs	r1, #1
	b	.L160
.L26:
	ldr	r0, .L163+20
	movs	r2, #10
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L27
	movs	r1, #3
	b	.L161
.L27:
	ldr	r0, .L163+24
	movs	r2, #9
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L28
	ldr	r1, .L163+28
	ldr	r0, [r4, #20]
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #30
	str	r3, [r4, #24]
.L28:
	ldr	r1, [r4, #80]
	ldr	r0, .L163+32
	movs	r2, #5
	bl	strncmp
	ldr	r3, [r4, #20]
	cbnz	r0, .L23
	movs	r2, #1
	strb	r2, [r4, #88]
	ldrb	r2, [r4, #87]	@ zero_extendqisi2
	cbz	r2, .L23
	mov	r0, r3
	ldr	r1, .L163+36
	bl	furi_string_cat_str
	ldr	r3, [r4, #24]
	adds	r3, r3, #40
	str	r3, [r4, #24]
.L23:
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
	ldr	r1, .L163+40
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_set_handle_rx_data_cb
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L19
	ldr	r5, [r4, #80]
	cmp	r5, #0
	beq	.L19
	ldr	r0, .L163+24
	movs	r2, #9
	mov	r1, r5
	bl	strncmp
	cmp	r0, #0
	bne	.L31
	movs	r3, #1
	ldr	r0, [r4, #356]
	strb	r3, [r4, #354]
	bl	furi_string_reset
	ldr	r1, .L163+44
	ldr	r0, [r4, #36]
	ldr	r6, .L163+48
	movs	r2, #9
	bl	evil_portal_uart_tx
	movs	r5, #20
.L32:
	ldr	r0, [r4, #356]
	mov	r1, r6
	bl	captured.isra.0
	cbnz	r0, .L34
	movs	r0, #100
	subs	r5, r5, #1
	bl	furi_delay_ms
	ands	r5, r5, #255
	bne	.L32
.L34:
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	ldr	r1, .L163+52
	ldr	r0, [r4, #36]
	movs	r2, #8
	bl	evil_portal_uart_tx
	movs	r5, #80
.L33:
	movs	r0, #100
	subs	r5, r5, #1
	bl	furi_delay_ms
	ands	r5, r5, #255
	bne	.L33
	ldr	r0, [r4, #356]
	ldr	r6, .L163+48
	bl	furi_string_reset
	ldr	r1, .L163+44
	ldr	r0, [r4, #36]
	movs	r2, #9
	bl	evil_portal_uart_tx
	movs	r5, #30
.L36:
	ldr	r0, [r4, #356]
	mov	r1, r6
	bl	captured.isra.0
	cbnz	r0, .L38
	movs	r0, #100
	subs	r5, r5, #1
	bl	furi_delay_ms
	ands	r5, r5, #255
	bne	.L36
.L38:
	ldr	r0, [r4, #356]
	ldr	r6, .L163+48
	bl	furi_string_reset
	ldr	r1, .L163+56
	ldr	r0, [r4, #36]
	movs	r2, #8
	bl	evil_portal_uart_tx
	movs	r5, #30
.L37:
	ldr	r0, [r4, #356]
	mov	r1, r6
	bl	captured.isra.0
	cbnz	r0, .L42
	movs	r0, #100
	subs	r5, r5, #1
	bl	furi_delay_ms
	ands	r5, r5, #255
	bne	.L37
.L42:
	movs	r3, #0
	ldr	r0, [r4, #356]
	strb	r3, [r4, #1424]
	bl	furi_string_get_cstr
	mov	r6, r0
	cbz	r0, .L41
	add	r8, sp, #40
.L40:
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L41
	movs	r1, #10
	mov	r0, r6
	bl	strchr
	mov	r7, r0
	cbz	r0, .L44
	subs	r5, r0, r6
	subs	r3, r5, #1
	cmp	r3, #158
	bls	.L45
.L61:
	adds	r6, r7, #1
	b	.L40
.L44:
	mov	r0, r6
	bl	strlen
	subs	r3, r0, #1
	cmp	r3, #158
	mov	r5, r0
	bls	.L46
.L41:
	ldrb	r8, [r4, #1424]	@ zero_extendqisi2
	add	r7, r4, #44
	mov	ip, #1
	mov	lr, #44
.L47:
	uxtb	r3, ip
	cmp	r3, r8
	bcc	.L66
	movs	r3, #0
	strb	r3, [r4, #354]
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	ldrb	r3, [r4, #1424]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L67
	movs	r1, #4
	b	.L161
.L164:
	.align	2
.L163:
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
	.word	.LC15
.L46:
	mov	r2, r0
	mov	r1, r6
	add	r0, sp, #40
	bl	memcpy
	add	r3, r5, #200
	add	r3, sp, r3
	strb	r7, [r3, #-160]
.L48:
	add	r5, r5, r8
	movs	r2, #0
.L49:
	ldrb	r3, [r5, #-1]!	@ zero_extendqisi2
	cmp	r3, #13
	beq	.L52
	cmp	r3, #32
	bne	.L53
.L52:
	cmp	r5, r8
	strb	r2, [r5]
	bne	.L49
.L53:
	ldrb	r3, [sp, #40]	@ zero_extendqisi2
	cmp	r3, #91
	bne	.L54
	ldr	r1, .L165
	mov	r0, r8
	bl	strstr
	mov	r5, r0
	cbz	r0, .L54
	ldr	r1, .L165+4
	bl	strstr
	mov	r6, r0
	cbz	r0, .L54
	adds	r0, r5, #5
	bl	atoi
	adds	r6, r6, #2
	mov	r10, r0
	movs	r1, #32
	mov	r0, r6
	bl	strrchr
	mov	r5, r0
	cbz	r0, .L54
	cmp	r6, r0
	bcs	.L54
	adds	r0, r0, #1
	bl	atoi
	subs	r5, r5, r6
	cmp	r5, #32
	mov	r9, r0
	bgt	.L54
	mov	r2, r5
	mov	r1, r6
	add	r0, sp, #4
	bl	memcpy
	add	r2, r5, #200
	add	r2, sp, r2
	movs	r3, #0
	strb	r3, [r2, #-196]
	add	r2, sp, #4
.L56:
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	cmp	r1, #32
	bne	.L55
	adds	r3, r3, #1
	cmp	r5, r3
	bne	.L56
.L54:
	cmp	r7, #0
	bne	.L61
	b	.L41
.L45:
	mov	r2, r5
	mov	r1, r6
	mov	r0, r8
	bl	memcpy
	add	r3, r5, #200
	add	r3, sp, r3
	movs	r2, #0
	strb	r2, [r3, #-160]
	b	.L48
.L59:
	mov	r0, fp
	add	r1, sp, #4
	bl	strcmp
	add	fp, fp, #44
	adds	r3, r5, #1
	cbz	r0, .L58
	mov	r5, r3
.L99:
	uxtb	r3, r5
	cmp	r6, r3
	bhi	.L59
	cmp	r6, #23
	bhi	.L54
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
	b	.L54
.L58:
	movs	r3, #44
	mla	r3, r3, r5, r4
	ldr	r2, [r3, #404]
	cmp	r9, r2
	ble	.L54
	str	r9, [r3, #404]
	strb	r10, [r3, #408]
	b	.L54
.L66:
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
.L63:
	ldr	r3, [r10, #360]
	cmp	fp, r3
	ble	.L64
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
	bne	.L63
.L64:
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
	b	.L47
.L67:
	ldr	r1, .L165+8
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
.L31:
	ldr	r0, .L165+12
	movs	r2, #7
	mov	r1, r5
	bl	strncmp
	mov	r6, r0
	cmp	r0, #0
	bne	.L68
	bl	furi_string_alloc
	movw	r3, #257
	strh	r3, [r4, #354]	@ movhi
	movs	r3, #1
	strb	r3, [r4, #88]
	mov	r5, r0
	ldr	r0, [r4, #356]
	ldr	r7, .L165+16
	ldr	r8, .L165+20
	bl	furi_string_reset
	ldr	r1, .L165+20
	movs	r2, #5
	mov	r0, r4
	bl	evil_portal_console_progress
	ldr	r1, .L165+24
	ldr	r0, [r4, #36]
	movs	r2, #7
	bl	evil_portal_uart_tx
.L69:
	ldr	r0, [r4, #356]
	mov	r1, r7
	bl	captured.isra.0
	cbnz	r0, .L72
	movs	r0, #100
	bl	furi_delay_ms
	movs	r3, #10
	udiv	r2, r6, r3
	mls	r3, r3, r2, r6
	uxtb	r3, r3
	cmp	r3, #9
	bne	.L70
	add	r2, r2, r2, lsl #1
	adds	r2, r2, #5
	uxtb	r2, r2
	mov	r1, r8
	mov	r0, r4
	bl	evil_portal_console_progress
.L70:
	adds	r6, r6, #1
	uxtb	r6, r6
	cmp	r6, #150
	bne	.L69
.L72:
	ldr	r0, [r4, #356]
	ldr	r8, .L165+36
	ldr	r9, .L165+28
	bl	furi_string_reset
	ldr	r1, .L165+28
	movs	r2, #55
	mov	r0, r4
	bl	evil_portal_console_progress
	mov	r0, r4
	bl	evil_portal_read_ap_name
	ldr	r2, [r4, #364]
	ldr	r1, .L165+32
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
	ldr	r7, .L165+16
	movs	r6, #0
.L71:
	ldr	r0, [r4, #356]
	mov	r1, r8
	bl	captured.isra.0
	cbnz	r0, .L77
	ldr	r0, [r4, #356]
	mov	r1, r7
	bl	captured.isra.0
	cbnz	r0, .L77
	movs	r0, #100
	bl	furi_delay_ms
	movs	r3, #10
	udiv	r2, r6, r3
	mls	r3, r3, r2, r6
	uxtb	r3, r3
	cmp	r3, #9
	bne	.L74
	lsls	r2, r2, #1
	adds	r2, r2, #55
	uxtb	r2, r2
	mov	r1, r9
	mov	r0, r4
	bl	evil_portal_console_progress
.L74:
	adds	r6, r6, #1
	uxtb	r6, r6
	cmp	r6, #69
	bne	.L71
.L77:
	ldr	r1, .L165+36
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cmp	r0, #0
	bne	.L75
	ldr	r1, .L165+16
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	mov	r6, r0
	cmp	r0, #0
	beq	.L75
	ldr	r2, [r4, #364]
	ldr	r1, .L165+40
	mov	r0, r5
	bl	furi_string_printf
	ldr	r0, [r4, #356]
	bl	furi_string_reset
	mov	r0, r5
	ldr	r8, [r4, #36]
	bl	furi_string_get_cstr
	mov	r7, r0
	mov	r0, r5
	bl	furi_string_size
	mov	r1, r7
	mov	r2, r0
	mov	r0, r8
	bl	evil_portal_uart_tx
	movs	r7, #10
.L80:
	ldr	r1, [r4, #364]
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cbnz	r0, .L79
	movs	r0, #100
	subs	r7, r7, #1
	bl	furi_delay_ms
	ands	r7, r7, #255
	bne	.L80
	b	.L79
.L166:
	.align	2
.L165:
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC14
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
.L75:
	movs	r6, #0
.L79:
	ldr	r0, [r4, #364]
	bl	free
	mov	r0, r4
	ldr	r1, .L167
	movs	r2, #75
	bl	evil_portal_console_progress
	mov	r0, r4
	bl	evil_portal_read_index_html
	cmp	r6, #0
	beq	.L83
	ldr	r0, [r4, #356]
	ldr	r9, .L167+8
	ldr	r8, .L167+28
	bl	furi_string_reset
	ldr	r1, .L167+4
	ldr	r0, [r4, #36]
	movs	r2, #25
	bl	evil_portal_uart_tx
	movs	r7, #10
.L84:
	ldr	r0, [r4, #356]
	mov	r1, r9
	bl	captured.isra.0
	cbnz	r0, .L87
	ldr	r0, [r4, #356]
	mov	r1, r8
	bl	captured.isra.0
	cbnz	r0, .L87
	movs	r0, #100
	subs	r7, r7, #1
	bl	furi_delay_ms
	ands	r7, r7, #255
	bne	.L84
.L87:
	ldr	r1, .L167+8
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cmp	r0, #0
	bne	.L85
.L86:
	ldr	r0, [r4, #356]
	ldr	r8, .L167+56
	bl	furi_string_reset
	ldr	r1, .L167+12
	movs	r2, #85
	mov	r0, r4
	bl	evil_portal_console_progress
	ldr	r7, [r4, #360]
	mov	r0, r7
	bl	strlen
	mov	r1, r7
	mov	r2, r0
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	ldr	r1, .L167+16
	ldr	r0, [r4, #36]
	movs	r2, #1
	bl	evil_portal_uart_tx
	movs	r7, #20
.L89:
	ldr	r0, [r4, #356]
	mov	r1, r8
	bl	captured.isra.0
	cbnz	r0, .L92
	movs	r0, #100
	subs	r7, r7, #1
	bl	furi_delay_ms
	ands	r7, r7, #255
	bne	.L89
.L92:
	ldr	r1, .L167+20
	ldr	r8, .L167+60
	movs	r2, #95
	mov	r0, r4
	bl	evil_portal_console_progress
	ldr	r1, .L167+24
	ldr	r0, [r4, #36]
	movs	r2, #20
	bl	evil_portal_uart_tx
	movs	r7, #40
.L91:
	ldr	r0, [r4, #356]
	mov	r1, r8
	bl	captured.isra.0
	cbnz	r0, .L90
	movs	r0, #100
	subs	r7, r7, #1
	bl	furi_delay_ms
	ands	r7, r7, #255
	bne	.L91
	b	.L90
.L85:
	ldr	r1, .L167+28
	ldr	r0, [r4, #356]
	bl	captured.isra.0
	cmp	r0, #0
	bne	.L86
.L90:
	ldr	r0, [r4, #360]
	bl	free
	movs	r3, #0
	ldr	r0, [r4, #356]
	strb	r3, [r4, #354]
	strb	r3, [r4, #88]
	bl	furi_string_reset
	cmp	r6, #0
	beq	.L96
	ldr	r1, .L167+32
	ldr	r0, [r4, #20]
	add	r2, r4, #96
	bl	furi_string_printf
.L97:
	ldr	r0, [r4, #20]
	bl	furi_string_size
	str	r0, [r4, #24]
	ldr	r0, [r4, #20]
	ldr	r6, [r4, #28]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	text_box_set_text
	movs	r3, #0
	mov	r0, r5
	strb	r3, [r4, #355]
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L83:
	mov	r0, r5
	ldr	r1, .L167+36
	bl	furi_string_set_str
	ldr	r1, [r4, #360]
	mov	r0, r5
	bl	furi_string_cat_str
	mov	r0, r5
	ldr	r8, [r4, #36]
	bl	furi_string_get_cstr
	mov	r7, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	strlen
	mov	r1, r7
	mov	r2, r0
	mov	r0, r8
	bl	evil_portal_uart_tx
	ldr	r1, .L167+16
	ldr	r0, [r4, #36]
	movs	r2, #1
	bl	evil_portal_uart_tx
	b	.L90
.L96:
	ldr	r1, .L167+40
	ldr	r0, [r4, #20]
	bl	furi_string_printf
	b	.L97
.L68:
	ldr	r0, .L167+44
	movs	r2, #5
	mov	r1, r5
	bl	strncmp
	cbnz	r0, .L98
	mov	r0, r5
	bl	strlen
	mov	r1, r5
	mov	r2, r0
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	ldr	r1, .L167+48
	movs	r2, #10
.L162:
	ldr	r0, [r4, #36]
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	evil_portal_uart_tx
.L98:
	ldr	r0, .L167+52
	movs	r2, #4
	mov	r1, r5
	bl	strncmp
	cmp	r0, #1
	mov	r6, r0
	bne	.L19
	mov	r0, r5
	bl	strlen
	mov	r1, r5
	mov	r2, r0
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_tx
	ldr	r1, .L167+16
	mov	r2, r6
	b	.L162
.L55:
	ldrb	r6, [r4, #1424]	@ zero_extendqisi2
	add	fp, r4, #368
	movs	r5, #0
	b	.L99
.L19:
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L168:
	.align	2
.L167:
	.word	.LC26
	.word	.LC27
	.word	.LC14
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC28
	.word	.LC36
	.word	.LC35
	.word	.LC37
	.word	.LC10
	.word	.LC38
	.word	.LC2
	.word	.LC33
	.word	.LC34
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
	movs	r1, #0
	strh	r1, [r0, #354]	@ movhi
	ldr	r0, [r0, #36]
	b	evil_portal_uart_set_handle_rx_data_cb
	.size	evil_portal_scene_console_output_on_exit, .-evil_portal_scene_console_output_on_exit
