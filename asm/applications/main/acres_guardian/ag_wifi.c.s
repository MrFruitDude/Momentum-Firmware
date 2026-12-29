@ Main firmware build of applications/main/acres_guardian/ag_wifi.c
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
	.file	"ag_wifi.c"
	.text
	.section	.rodata.ag_uart_send.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\012\000"
	.section	.text.ag_uart_send,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_uart_send, %function
ag_uart_send:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	strlen
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	bl	furi_hal_serial_tx
	mov	r0, r4
	ldr	r1, .L2
	movs	r2, #1
	bl	furi_hal_serial_tx
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_hal_serial_tx_wait_complete
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	ag_uart_send, .-ag_uart_send
	.section	.text.ag_uart_rx_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_uart_rx_callback, %function
ag_uart_rx_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	lsls	r3, r1, #31
	push	{r0, r1, r4, lr}
	mov	r4, r2
	bpl	.L4
	bl	furi_hal_serial_async_rx
	movs	r3, #0
	strb	r0, [sp, #7]
	movs	r2, #1
	ldr	r0, [r4, #68]
	add	r1, sp, #7
	bl	furi_stream_buffer_send
.L4:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	ag_uart_rx_callback, .-ag_uart_rx_callback
	.section	.rodata.ag_run_wifi.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"with the Guardian camera\000"
.LC2:
	.ascii	"running Marauder, on the\000"
.LC3:
	.ascii	"sketch. OK = try again\000"
.LC4:
	.ascii	"GPIO pins. OK = try again\000"
.LC5:
	.ascii	"expansion\000"
.LC6:
	.ascii	"Serial port busy\000"
.LC7:
	.ascii	"Close other GPIO/UART apps\000"
.LC8:
	.ascii	"Looking for the board...\000"
.LC9:
	.ascii	"motion\000"
.LC10:
	.ascii	"stopscan\000"
.LC11:
	.ascii	"Board responded\000"
.LC12:
	.ascii	"Board connected\000"
.LC13:
	.ascii	"%s: running\000"
.LC14:
	.ascii	"Started: %s\000"
.LC15:
	.ascii	"Board\000"
.LC16:
	.ascii	"%s: restarted\000"
.LC17:
	.ascii	"not supported\000"
.LC18:
	.ascii	"Unknown command\000"
.LC19:
	.ascii	"Unsupported board or mode\000"
.LC20:
	.ascii	"MOTION\000"
.LC21:
	.ascii	"RSSI\000"
.LC22:
	.ascii	"Camera board saw motion\000"
.LC23:
	.ascii	"%s nearby (%d dBm)\000"
.LC24:
	.ascii	"No board answered\000"
.LC25:
	.ascii	"Plug in an ESP32 board\000"
	.section	.text.ag_run_wifi,"ax",%progbits
	.align	1
	.global	ag_run_wifi
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_wifi, %function
ag_run_wifi:
	@ args = 0, pretend = 0, frame = 312
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #324
	ldrb	r8, [r0, #51]	@ zero_extendqisi2
	mov	r4, r0
	bl	furi_hal_power_is_otg_enabled
	mov	r7, r0
	cbnz	r0, .L10
	bl	furi_hal_power_enable_otg
.L10:
	ldr	r0, .L75
	bl	furi_record_open
	str	r0, [sp, #20]
	bl	expansion_disable
	movs	r0, #0
	bl	furi_hal_serial_control_acquire
	mov	r6, r0
	cbnz	r0, .L11
	ldr	r1, .L75+4
	mov	r0, r4
	bl	ag_status
	ldr	r1, .L75+8
	mov	r0, r4
	bl	ag_push_line
.L73:
	ldr	r0, [sp, #20]
	bl	expansion_enable
	ldr	r0, .L75
	bl	furi_record_close
	cmp	r7, #0
	bne	.L9
	add	sp, sp, #324
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_hal_power_disable_otg
.L11:
	movs	r1, #1
	mov	r0, #1024
	bl	furi_stream_buffer_alloc
	mov	r1, #115200
	str	r0, [r4, #68]
	mov	r0, r6
	bl	furi_hal_serial_init
	ldr	r1, .L75+12
	mov	r0, r6
	movs	r3, #0
	mov	r2, r4
	bl	furi_hal_serial_async_rx_start
	ldr	r1, .L75+16
	mov	r0, r4
	bl	ag_status
	cbnz	r7, .L14
	mov	r1, #2000
	mov	r0, r4
	bl	ag_wait
.L14:
	ldr	r5, .L75+20
	movw	r9, #1499
.L15:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L20
	ldr	r0, [r4, #68]
	bl	furi_stream_buffer_reset
	mov	r1, r5
	mov	r0, r6
	bl	ag_uart_send
	bl	furi_get_tick
	mov	r10, r0
.L22:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L21
	bl	furi_get_tick
	sub	r0, r0, r10
	cmp	r0, r9
	bhi	.L21
	ldr	r0, [r4, #68]
	movs	r3, #50
	movs	r2, #32
	add	r1, sp, #224
	bl	furi_stream_buffer_receive
	cmp	r0, #0
	beq	.L22
	ldr	r0, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	ldr	r5, .L75+24
	bl	view_get_model
	mov	r10, #20
	movs	r1, #1
	strb	r1, [r0, #301]
	mul	r10, r10, r8
	ldr	r0, [r4, #16]
	bl	view_commit_model
	add	fp, r5, r10
	movs	r0, #200
	bl	furi_delay_ms
	ldr	r0, [r4, #68]
	bl	furi_stream_buffer_reset
	ldr	r9, [fp, #4]
	mov	r0, r6
	mov	r1, r9
	bl	ag_uart_send
	ldrb	r3, [fp, #12]	@ zero_extendqisi2
	str	r3, [sp, #8]
	cmp	r3, #0
	bne	.L23
	ldr	r1, .L75+28
	mov	r0, r4
	bl	ag_push_line
	ldr	r1, .L75+32
	mov	r0, r4
	bl	ag_status
.L24:
	movs	r3, #20
	mul	r3, r3, r8
	ldr	r2, .L75+36
	ldr	r3, [r5, r3]
	str	r3, [sp, #12]
	movs	r1, #64
	add	r0, sp, #32
	bl	snprintf
	ldr	r1, .L75+40
	add	r2, sp, #32
	mov	r0, r4
	bl	ag_log
	mov	r10, #0
	mvn	r3, #126
	str	r3, [sp, #16]
	mov	r5, r10
.L25:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r2, r3, #255
	cmp	r3, #0
	beq	.L40
	mov	r0, r6
	ldr	r1, .L75+20
	bl	ag_uart_send
	movs	r0, #100
	bl	furi_delay_ms
.L20:
	mov	r0, r6
	bl	furi_hal_serial_async_rx_stop
	ldr	r0, [r4, #68]
	bl	furi_stream_buffer_free
	movs	r3, #0
	mov	r0, r6
	str	r3, [r4, #68]
	bl	furi_hal_serial_deinit
	mov	r0, r6
	bl	furi_hal_serial_control_release
	b	.L73
.L19:
	movs	r0, #50
	bl	furi_delay_ms
.L17:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L18
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L19
.L18:
	mov	r10, #0
	ldr	r0, [r4, #16]
	strb	r10, [r4, #49]
	bl	view_get_model
	strb	r10, [r0, #300]
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
	ldr	r1, .L75+16
	mov	r0, r4
	bl	ag_status
	b	.L15
.L23:
	ldr	r2, [r5, r10]
	ldr	r1, .L75+44
	mov	r0, r4
	bl	ag_status
	b	.L24
.L40:
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cbz	r3, .L26
	strb	r2, [r4, #49]
	ldr	r1, .L75+20
	mov	r0, r6
	bl	ag_uart_send
	mov	r0, #300
	bl	furi_delay_ms
	mov	r1, r9
	mov	r0, r6
	bl	ag_uart_send
	ldr	r2, [sp, #12]
	ldr	r1, .L75+48
	mov	r0, r4
	bl	ag_status
.L26:
	ldr	r0, [r4, #68]
	movs	r3, #50
	movs	r2, #64
	add	r1, sp, #96
	bl	furi_stream_buffer_receive
	mov	fp, #0
	str	r0, [sp, #24]
.L27:
	ldr	r3, [sp, #24]
	cmp	fp, r3
	beq	.L25
	add	r3, sp, #96
	ldrb	r3, [fp, r3]	@ zero_extendqisi2
	cmp	r3, #10
	beq	.L28
	cmp	r3, #13
	bne	.L29
.L28:
	add	r3, r5, #320
	add	r3, sp, r3
	movs	r5, #0
	strb	r5, [r3, #-96]
	ldrb	r3, [sp, #224]	@ zero_extendqisi2
	cbz	r3, .L52
	cmp	r3, #62
	beq	.L30
	cmp	r3, #35
	beq	.L30
	mov	r1, r9
	add	r0, sp, #224
	bl	strcmp
	mov	r5, r0
	cmp	r0, #0
	beq	.L30
	ldr	r1, .L75+20
	add	r0, sp, #224
	bl	strcmp
	mov	r5, r0
	cmp	r0, #0
	beq	.L30
	ldr	r1, .L75+52
	add	r0, sp, #224
	bl	strstr
	cbnz	r0, .L31
	ldr	r1, .L75+56
	add	r0, sp, #224
	bl	strstr
	cbz	r0, .L32
.L31:
	ldr	r1, .L75+60
	mov	r0, r4
	bl	ag_status
.L52:
	movs	r5, #0
	b	.L30
.L76:
	.align	2
.L75:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	ag_uart_rx_callback
	.word	.LC8
	.word	.LC10
	.word	ag_wifi_commands
	.word	.LC11
	.word	.LC12
	.word	.LC14
	.word	.LC15
	.word	.LC13
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
.L32:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.L52
	add	r2, sp, #224
.L33:
	mov	r5, r2
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cmp	r3, #32
	beq	.L33
	ldr	r1, .L77
	str	r3, [sp, #28]
	movs	r2, #6
	mov	r0, r5
	bl	strncmp
	cmp	r0, #0
	beq	.L50
	ldr	r3, [sp, #28]
	cmp	r3, #45
	bne	.L35
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
	subs	r3, r3, #48
	cmp	r3, #9
	bhi	.L35
	adds	r0, r5, #1
.L74:
	bl	atoi
	rsbs	r5, r0, #0
	sxth	r5, r5
.L34:
	ldr	r3, [sp, #16]
	ldr	r1, .L77+4
	cmp	r3, r5
	it	lt
	movlt	r3, r5
	mov	r0, r9
	add	r10, r10, #1
	str	r3, [sp, #16]
	bl	strcmp
	cbnz	r0, .L37
	ldr	r1, .L77+8
	add	r0, sp, #160
	bl	strcpy
.L38:
	add	r1, sp, #160
	mov	r0, r4
	bl	ag_push_line
	add	r3, sp, #160
	ldr	r2, [sp, #12]
	movs	r1, #2
	mov	r0, r4
	bl	ag_alert
	ldr	r0, [r4, #16]
	bl	view_get_model
	ldr	r3, [sp, #16]
	strh	r3, [r0, #88]	@ movhi
	movs	r3, #2
	strb	r3, [r0, #8]
	str	r10, [r0, #84]
	movs	r1, #1
	ldr	r0, [r4, #16]
	bl	view_commit_model
	b	.L52
.L35:
	ldr	r1, .L77+12
	add	r0, sp, #224
	bl	strstr
	mov	r5, r0
	cbz	r0, .L30
	adds	r5, r5, #4
.L64:
	ldrb	r3, [r5], #1	@ zero_extendqisi2
	cmp	r3, #58
	beq	.L64
	cmp	r3, #32
	beq	.L64
	cmp	r3, #45
	bne	.L52
	mov	r0, r5
	b	.L74
.L50:
	mov	r5, r0
	b	.L34
.L37:
	ldr	r3, .L77+16
	str	r5, [sp]
	movs	r2, #20
	mla	r3, r2, r8, r3
	movs	r1, #64
	ldr	r3, [r3, #8]
	ldr	r2, .L77+20
	add	r0, sp, #160
	bl	snprintf
	b	.L38
.L29:
	sub	r2, r3, #32
	cmp	r2, #94
	bhi	.L30
	cmp	r5, #94
	bhi	.L30
	add	r2, r5, #320
	add	r2, sp, r2
	adds	r5, r5, #1
	strb	r3, [r2, #-96]
.L30:
	add	fp, fp, #1
	b	.L27
.L21:
	ldr	r1, .L77+24
	mov	r0, r4
	bl	ag_status
	ldr	r0, [r4, #16]
	bl	view_get_model
	movs	r3, #0
	strh	r3, [r0, #300]	@ movhi
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r4
	ldr	r1, .L77+28
	bl	ag_push_line
	ldr	r3, .L77+16
	ldr	r1, .L77+4
	movs	r2, #20
	mla	r3, r2, r8, r3
	ldr	r10, [r3, #4]
	mov	r0, r10
	bl	strcmp
	ldr	r2, .L77+32
	ldr	r1, .L77+36
	cmp	r0, #0
	it	ne
	movne	r1, r2
	mov	r0, r4
	bl	ag_push_line
	ldr	r1, .L77+4
	mov	r0, r10
	bl	strcmp
	ldr	r2, .L77+40
	ldr	r1, .L77+44
	cmp	r0, #0
	it	ne
	movne	r1, r2
	mov	r0, r4
	bl	ag_push_line
	b	.L17
.L9:
	add	sp, sp, #324
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L78:
	.align	2
.L77:
	.word	.LC20
	.word	.LC9
	.word	.LC22
	.word	.LC21
	.word	ag_wifi_commands
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC2
	.word	.LC1
	.word	.LC4
	.word	.LC3
	.size	ag_run_wifi, .-ag_run_wifi
	.global	ag_wifi_command_count
	.section	.rodata.ag_wifi_command_count,"a"
	.align	2
	.type	ag_wifi_command_count, %object
	.size	ag_wifi_command_count, 4
ag_wifi_command_count:
	.word	6
	.global	ag_wifi_commands
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC26:
	.ascii	"Check board\000"
.LC27:
	.ascii	"info\000"
.LC28:
	.ascii	"line\000"
.LC29:
	.ascii	"0\000"
.LC30:
	.ascii	"Deauth attack alarm\000"
.LC31:
	.ascii	"sniffdeauth\000"
.LC32:
	.ascii	"deauth frame\000"
.LC33:
	.ascii	"2\000"
.LC34:
	.ascii	"AirTag trackers\000"
.LC35:
	.ascii	"sniffbt -t airtag\000"
.LC36:
	.ascii	"AirTag\000"
.LC37:
	.ascii	"7\000"
.LC38:
	.ascii	"Smart glasses (Meta)\000"
.LC39:
	.ascii	"sniffbt -t meta\000"
.LC40:
	.ascii	"glasses\000"
.LC41:
	.ascii	"8\000"
.LC42:
	.ascii	"Card skimmers (BT)\000"
.LC43:
	.ascii	"sniffskim\000"
.LC44:
	.ascii	"skimmer\000"
.LC45:
	.ascii	"9\000"
.LC46:
	.ascii	"Camera board motion\000"
.LC47:
	.ascii	"13\000"
	.section	.rodata.ag_wifi_commands,"a"
	.align	2
	.type	ag_wifi_commands, %object
	.size	ag_wifi_commands, 120
ag_wifi_commands:
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.byte	0
	.space	3
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.byte	1
	.space	3
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.byte	1
	.space	3
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.byte	1
	.space	3
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.byte	1
	.space	3
	.word	.LC45
	.word	.LC46
	.word	.LC9
	.word	.LC9
	.byte	1
	.space	3
	.word	.LC47
