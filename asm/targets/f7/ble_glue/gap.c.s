@ Main firmware build of targets/f7/ble_glue/gap.c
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
	.file	"gap.c"
	.text
	.section	.rodata.gap_advertise_start.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Start: %d\000"
.LC1:
	.ascii	"BleGap\000"
@ Furi log format
.LC2:
	.ascii	"set_non_discoverable failed %d\000"
@ Furi log format
.LC3:
	.ascii	"set_non_discoverable success\000"
@ Furi log format
.LC4:
	.ascii	"set_discoverable failed %d\000"
	.section	.text.gap_advertise_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_advertise_start, %function
gap_advertise_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, .L15
	ldr	r2, .L15+4
	ldr	r1, .L15+8
	mov	r3, r0
	mov	r5, r0
	sub	sp, sp, #44
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4]
	cmp	r5, #3
	ldr	r0, [r3, #84]
	bne	.L2
	bl	furi_timer_stop
	mov	r8, #160
	movs	r7, #128
.L3:
	ldr	r1, [r4]
	ldrb	r0, [r1, #29]	@ zero_extendqisi2
	cbz	r0, .L7
	adds	r1, r1, #30
	bl	hci_le_set_scan_response_data
.L7:
	ldr	r6, [r4]
	ldr	r9, [r6, #56]
	mov	r0, r9
	bl	strlen
	movs	r3, #0
	strd	r3, r3, [sp, #20]
	add	r2, r6, #9
	str	r2, [sp, #16]
	ldrb	r2, [r6, #8]	@ zero_extendqisi2
	uxtb	r0, r0
	strd	r3, r0, [sp]
	strd	r9, r2, [sp, #8]
	mov	r0, r3
	mov	r2, r8
	mov	r1, r7
	bl	aci_gap_set_discoverable
	mov	r3, r0
	cbz	r0, .L8
	ldr	r2, .L15+12
	ldr	r1, .L15+8
	movs	r0, #2
	bl	furi_log_print_format
.L8:
	movs	r1, #0
	strd	r1, r1, [sp, #32]
	ldr	r2, [r4]
	movs	r1, #2
	add	r3, sp, #32
	strb	r1, [sp, #32]
	ldm	r3, {r0, r1}
	strb	r5, [r2, #70]
	ldrd	r5, r2, [r2, #76]
	blx	r5
	ldr	r3, [r4]
	ldr	r0, [r3, #84]
	movw	r1, #60000
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	furi_timer_start
.L2:
	bl	furi_timer_stop
	ldr	r3, [r4]
	ldrb	r3, [r3, #70]	@ zero_extendqisi2
	subs	r3, r3, #3
	cmp	r3, #1
	bls	.L4
.L6:
	mov	r8, #4000
	mov	r7, #1600
	b	.L3
.L4:
	bl	aci_gap_set_non_discoverable
	mov	r3, r0
	cbz	r0, .L5
	ldr	r2, .L15+16
	ldr	r1, .L15+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L6
.L5:
	ldr	r2, .L15+20
	ldr	r1, .L15+8
	movs	r0, #5
	bl	furi_log_print_format
	b	.L6
.L16:
	.align	2
.L15:
	.word	gap
	.word	.LC0
	.word	.LC1
	.word	.LC4
	.word	.LC2
	.word	.LC3
	.size	gap_advertise_start, .-gap_advertise_start
	.section	.rodata.gap_verify_connection_parameters.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Connection parameters: Connection Inter"
	.ascii	"val: %d (%d ms), Slave Latency: %d, Supervision Tim"
	.ascii	"eout: %d\000"
@ Furi log format
.LC6:
	.ascii	"Connection interval doesn't suite us. T"
	.ascii	"rying to negotiate, round %u\000"
@ Furi log format
.LC7:
	.ascii	"Failed to request connection parameters"
	.ascii	" update\000"
@ Furi log format
.LC8:
	.ascii	"Connection interval suits us. Spent %u "
	.ascii	"rounds to negotiate\000"
	.section	.text.gap_verify_connection_parameters,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_verify_connection_parameters, %function
gap_verify_connection_parameters:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L18
	mov	ip, #2
	.syntax unified
	sukima139:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	ldrh	r3, [r0, #64]
	ldrh	r2, [r0, #68]
	str	r2, [sp, #8]
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	vmov.f32	s14, #1.25e+0
	vmul.f32	s15, s15, s14
	ldrh	r2, [r0, #66]
	str	r2, [sp, #4]
	vcvt.u32.f32	s15, s15
	ldr	r1, .L29
	vmov	r2, s15	@ int
	uxth	r2, r2
	str	r2, [sp]
	movs	r0, #4
	ldr	r2, .L29+4
	bl	furi_log_print_format
	ldr	r6, [r4, #60]
	ldrb	r3, [r4, #98]	@ zero_extendqisi2
	ldrh	r2, [r6, #76]
	cbz	r3, .L19
	ldrh	r5, [r6, #78]
.L20:
	ldrh	r1, [r4, #64]
	ldrb	r0, [r4, #97]	@ zero_extendqisi2
	cmp	r2, r1
	ite	ls
	movls	r2, #0
	movhi	r2, #1
	cbz	r0, .L21
	cmp	r1, r5
	it	hi
	orrhi	r2, r2, #1
.L21:
	cbz	r2, .L22
	ldr	r2, .L29+8
	ldr	r1, .L29
	adds	r3, r3, #1
	movs	r0, #3
	bl	furi_log_print_format
	ldrh	r3, [r4, #68]
	ldrh	r1, [r6, #76]
	str	r3, [sp]
	ldrh	r3, [r4, #66]
	ldrh	r0, [r4, #6]
	mov	r2, r5
	bl	aci_l2cap_connection_parameter_update_req
	cbz	r0, .L23
	ldr	r2, .L29+12
	ldr	r1, .L29
	movs	r0, #2
	bl	furi_log_print_format
.L24:
	movs	r3, #0
	b	.L25
.L19:
	mov	r5, r2
	b	.L20
.L23:
	ldrb	r3, [r4, #98]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L25:
	strb	r3, [r4, #98]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L22:
	ldr	r2, .L29+16
	ldr	r1, .L29
	movs	r0, #4
	bl	furi_log_print_format
	b	.L24
.L30:
	.align	2
.L29:
	.word	.LC1
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	gap_verify_connection_parameters, .-gap_verify_connection_parameters
	.section	.rodata.gap_app.str1.1,"aMS",%progbits,1
@ Furi log format
.LC9:
	.ascii	"Message queue get error: %d\000"
@ Furi log format
.LC10:
	.ascii	"Stop\000"
@ Furi log format
.LC11:
	.ascii	"terminate failed %d\000"
@ Furi log format
.LC12:
	.ascii	"terminate success\000"
	.section	.text.gap_app,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_app, %function
gap_app:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r4, .L50
	ldr	r6, .L50+4
	sub	sp, sp, #20
.L32:
	ldr	r3, [r4]
	mov	r2, #-1
	ldr	r0, [r3, #92]
	add	r1, sp, #7
	bl	furi_message_queue_get
	mov	r3, r0
	cbz	r0, .L33
	ldr	r2, .L50+8
	ldr	r1, .L50+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L32
.L33:
	ldr	r3, [r4]
	mov	r1, #-1
	ldr	r0, [r3, #72]
	bl	furi_mutex_acquire
	cbz	r0, .L35
.L49:
	mov	ip, #2
	.syntax unified
	sukima293:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	ldrb	r5, [sp, #7]	@ zero_extendqisi2
	cmp	r5, #3
	beq	.L36
	cbnz	r5, .L37
	movs	r0, #3
.L48:
	bl	gap_advertise_start
.L38:
	ldr	r3, [r4]
	ldr	r0, [r3, #72]
	bl	furi_mutex_release
	cmp	r0, #0
	beq	.L32
	b	.L49
.L37:
	cmp	r5, #1
	bne	.L39
	movs	r0, #4
	b	.L48
.L39:
	cmp	r5, #2
	bne	.L38
	ldr	r1, .L50+12
	mov	r2, r6
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4]
	ldrb	r7, [r3, #70]	@ zero_extendqisi2
	cmp	r7, #1
	bls	.L40
	cmp	r7, #5
	bne	.L41
	ldrh	r0, [r3, #6]
	movs	r1, #19
	bl	aci_gap_terminate
	mov	r3, r0
	cbz	r0, .L42
	ldr	r2, .L50+16
	ldr	r1, .L50+12
	mov	r0, r5
	bl	furi_log_print_format
.L41:
	ldr	r3, [r4]
	ldr	r0, [r3, #84]
	bl	furi_timer_stop
	bl	aci_gap_set_non_discoverable
	mov	r3, r0
	cbz	r0, .L43
	ldr	r2, .L50+20
	ldr	r1, .L50+12
	movs	r0, #2
	bl	furi_log_print_format
.L44:
	ldr	r3, [r4]
	movs	r2, #1
	strb	r2, [r3, #70]
.L40:
	movs	r2, #0
	strd	r2, r2, [sp, #8]
	movs	r2, #3
	strb	r2, [sp, #8]
	ldr	r2, [r4]
	add	r3, sp, #8
	ldrd	r5, r2, [r2, #76]
	ldm	r3, {r0, r1}
	blx	r5
	b	.L38
.L42:
	ldr	r2, .L50+24
	ldr	r1, .L50+12
	mov	r0, r7
	bl	furi_log_print_format
	b	.L41
.L43:
	ldr	r2, .L50+28
	ldr	r1, .L50+12
	movs	r0, #5
	bl	furi_log_print_format
	b	.L44
.L36:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L51:
	.align	2
.L50:
	.word	gap
	.word	.LC10
	.word	.LC9
	.word	.LC1
	.word	.LC11
	.word	.LC2
	.word	.LC12
	.word	.LC3
	.size	gap_app, .-gap_app
	.section	.text.gap_advetise_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_advetise_timer_callback, %function
gap_advetise_timer_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #1
	strb	r3, [sp, #7]
	ldr	r3, .L54
	ldr	r3, [r3]
	movs	r2, #0
	ldr	r0, [r3, #92]
	add	r1, sp, #7
	bl	furi_message_queue_put
	cbz	r0, .L52
	mov	ip, #2
	.syntax unified
	sukima447:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L55:
	.align	2
.L54:
	.word	gap
	.size	gap_advetise_timer_callback, .-gap_advetise_timer_callback
	.section	.rodata.ble_event_app_notification.str1.1,"aMS",%progbits,1
@ Furi log format
.LC13:
	.ascii	"Disconnect from client. Reason: %02X\000"
@ Furi log format
.LC14:
	.ascii	"Connection parameters event complete\000"
@ Furi log format
.LC15:
	.ascii	"Update PHY failed, status %d\000"
@ Furi log format
.LC16:
	.ascii	"Update PHY succeed\000"
@ Furi log format
.LC17:
	.ascii	"Read PHY failed, status: %d\000"
@ Furi log format
.LC18:
	.ascii	"PHY Params TX = %d, RX = %d \000"
@ Furi log format
.LC19:
	.ascii	"Limited discoverable event\000"
@ Furi log format
.LC20:
	.ascii	"Pass key request event. Pin: ******\000"
@ Furi log format
.LC21:
	.ascii	"Pass key request event. Pin: %06ld\000"
@ Furi log format
.LC22:
	.ascii	"Rx MTU size: %d\000"
@ Furi log format
.LC23:
	.ascii	"Authorization request event\000"
@ Furi log format
.LC24:
	.ascii	"Slave security initiated\000"
@ Furi log format
.LC25:
	.ascii	"Bond lost event. Start rebonding\000"
@ Furi log format
.LC26:
	.ascii	"Address not resolved event\000"
@ Furi log format
.LC27:
	.ascii	"Key press notification event\000"
@ Furi log format
.LC28:
	.ascii	"Verify numeric comparison: %06lu\000"
@ Furi log format
.LC29:
	.ascii	"Pairing failed with status: %d. Termina"
	.ascii	"ting connection\000"
@ Furi log format
.LC30:
	.ascii	"Pairing complete\000"
@ Furi log format
.LC31:
	.ascii	"Procedure complete event\000"
@ Furi log format
.LC32:
	.ascii	"Connection parameters accepted\000"
@ Furi log format
.LC33:
	.ascii	"Connection parameters denied\000"
	.section	.text.ble_event_app_notification,"ax",%progbits
	.align	1
	.global	ble_event_app_notification
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_app_notification, %function
ble_event_app_notification:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L101
	ldr	r3, [r5]
	sub	sp, sp, #24
	mov	r4, r0
	cbnz	r3, .L57
.L100:
	mov	ip, #2
	.syntax unified
	sukima479:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	ldr	r0, [r3, #72]
	mov	r1, #-1
	bl	furi_mutex_acquire
	mov	r6, r0
	cmp	r0, #0
	bne	.L100
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	cmp	r3, #62
	beq	.L59
	cmp	r3, #255
	beq	.L60
	cmp	r3, #5
	bne	.L61
	ldr	r3, [r5]
	ldrh	r1, [r4, #4]	@ unaligned
	ldrh	r2, [r3, #6]
	cmp	r1, r2
	bne	.L62
	movs	r2, #1
	strh	r0, [r3, #6]	@ movhi
	strb	r2, [r3, #70]
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	ldr	r2, .L101+4
	ldr	r1, .L101+8
	movs	r0, #4
	bl	furi_log_print_format
.L62:
	ldr	r3, [r5]
	movs	r4, #0
	strb	r4, [r3, #97]
	strb	r4, [r3, #98]
	movw	r0, #1332
	bl	furi_delay_us
	ldr	r3, [r5]
	ldrb	r3, [r3, #96]	@ zero_extendqisi2
	cbz	r3, .L63
	movs	r0, #3
	bl	gap_advertise_start
.L63:
	movs	r2, #1
	strd	r4, r4, [sp, #16]
	add	r3, sp, #16
	strb	r2, [sp, #16]
.L96:
	ldr	r2, [r5]
	ldm	r3, {r0, r1}
	ldrd	r4, r2, [r2, #76]
	b	.L95
.L59:
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L64
	cmp	r3, #12
	beq	.L65
	cmp	r3, #1
	bne	.L61
	ldrb	r1, [r4, #16]	@ zero_extendqisi2
	ldrb	r2, [r4, #15]	@ zero_extendqisi2
	ldr	r3, [r5]
	orr	r2, r2, r1, lsl #8
	strh	r2, [r3, #64]	@ movhi
	ldrb	r1, [r4, #18]	@ zero_extendqisi2
	ldrb	r2, [r4, #17]	@ zero_extendqisi2
	ldr	r0, [r3, #84]
	orr	r2, r2, r1, lsl #8
	strh	r2, [r3, #66]	@ movhi
	ldrb	r1, [r4, #20]	@ zero_extendqisi2
	ldrb	r2, [r4, #19]	@ zero_extendqisi2
	orr	r2, r2, r1, lsl #8
	strh	r2, [r3, #68]	@ movhi
	bl	furi_timer_stop
	ldr	r0, [r5]
	movs	r3, #5
	strb	r3, [r0, #70]
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	ldrb	r2, [r4, #6]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #8
	strh	r3, [r0, #6]	@ movhi
	bl	gap_verify_connection_parameters
	ldr	r3, [r5]
	ldr	r3, [r3, #60]
	ldrb	r3, [r3, #47]	@ zero_extendqisi2
	cbz	r3, .L61
	ldrh	r0, [r4, #5]	@ unaligned
	bl	aci_gap_peripheral_security_req
	b	.L61
.L64:
	ldrb	r1, [r4, #8]	@ zero_extendqisi2
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	ldr	r3, [r5]
	orr	r2, r2, r1, lsl #8
	strh	r2, [r3, #64]	@ movhi
	ldrb	r1, [r4, #10]	@ zero_extendqisi2
	ldrb	r2, [r4, #9]	@ zero_extendqisi2
	orr	r2, r2, r1, lsl #8
	strh	r2, [r3, #66]	@ movhi
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	ldrb	r2, [r4, #11]	@ zero_extendqisi2
	orr	r2, r2, r1, lsl #8
	strh	r2, [r3, #68]	@ movhi
	movs	r0, #4
	ldr	r2, .L101+12
	ldr	r1, .L101+8
	bl	furi_log_print_format
	ldr	r0, [r5]
	bl	gap_verify_connection_parameters
.L61:
	ldr	r3, [r5]
	ldr	r0, [r3, #72]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L100
	movs	r0, #1
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L65:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cbz	r3, .L67
	ldr	r2, .L101+16
	ldr	r1, .L101+8
	movs	r0, #2
	bl	furi_log_print_format
.L68:
	ldr	r3, [r5]
	add	r2, sp, #16
	ldrh	r0, [r3, #6]
	add	r1, sp, #15
	bl	hci_le_read_phy
	mov	r3, r0
	cbz	r0, .L69
	ldr	r2, .L101+20
	ldr	r1, .L101+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L61
.L67:
	ldr	r2, .L101+24
	ldr	r1, .L101+8
	movs	r0, #4
	bl	furi_log_print_format
	b	.L68
.L69:
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r2, .L101+28
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	ldr	r1, .L101+8
	movs	r0, #4
	bl	furi_log_print_format
	b	.L61
.L60:
	ldrh	r3, [r4, #3]	@ unaligned
	movw	r2, #1034
	cmp	r3, r2
	bhi	.L71
	cmp	r3, #1024
	bcc	.L61
	sub	r3, r3, #1024
	cmp	r3, #10
	bhi	.L61
	adr	r2, .L73
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L73:
	.word	.L81+1
	.word	.L80+1
	.word	.L79+1
	.word	.L78+1
	.word	.L77+1
	.word	.L76+1
	.word	.L61+1
	.word	.L61+1
	.word	.L75+1
	.word	.L74+1
	.word	.L72+1
	.p2align 1
.L71:
	movw	r2, #2050
	cmp	r3, r2
	beq	.L82
	movw	r2, #3075
	cmp	r3, r2
	beq	.L83
	cmp	r3, #2048
	bne	.L61
	ldr	r2, .L101+32
	b	.L98
.L81:
	ldr	r2, .L101+36
	ldr	r1, .L101+8
	movs	r0, #4
.L97:
	bl	furi_log_print_format
	b	.L61
.L79:
	bl	rand
	ldr	r4, .L101+40
	ldr	r3, [r5]
	sdiv	r2, r0, r4
	mls	r4, r2, r4, r0
	mov	r1, r4
	ldrh	r0, [r3, #6]
	bl	aci_gap_pass_key_resp
	movs	r0, #4
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L85
	ldr	r2, .L101+44
	ldr	r1, .L101+8
	movs	r0, #4
	bl	furi_log_print_format
.L86:
	movs	r3, #4
	strb	r3, [sp, #16]
	ldr	r3, [r5]
	str	r4, [sp, #20]
	ldrd	r4, r2, [r3, #76]
	add	r3, sp, #24
	ldmdb	r3, {r0, r1}
.L95:
	blx	r4
	b	.L61
.L85:
	ldr	r2, .L101+48
	ldr	r1, .L101+8
	mov	r3, r4
	movs	r0, #4
	bl	furi_log_print_format
	b	.L86
.L83:
	ldrh	r3, [r4, #7]	@ unaligned
	ldr	r2, .L101+52
	ldr	r1, .L101+8
	movs	r0, #4
	bl	furi_log_print_format
	strd	r6, r6, [sp, #16]
	movs	r2, #6
	strb	r2, [sp, #16]
	ldrh	r2, [r4, #7]	@ unaligned
	subs	r2, r2, #3
	add	r3, sp, #16
	strh	r2, [sp, #20]	@ movhi
	b	.L96
.L78:
	ldr	r2, .L101+56
.L98:
	ldr	r1, .L101+8
	movs	r0, #5
	b	.L97
.L77:
	ldr	r2, .L101+60
	ldr	r1, .L101+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5]
	movs	r2, #1
	strb	r2, [r3, #97]
	b	.L61
.L76:
	ldr	r2, .L101+64
	ldr	r1, .L101+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5]
	ldrh	r0, [r3, #6]
	bl	aci_gap_allow_rebond
	b	.L61
.L75:
	ldr	r2, .L101+68
	b	.L98
.L72:
	ldr	r2, .L101+72
	b	.L98
.L102:
	.align	2
.L101:
	.word	gap
	.word	.LC13
	.word	.LC1
	.word	.LC14
	.word	.LC15
	.word	.LC17
	.word	.LC16
	.word	.LC18
	.word	.LC31
	.word	.LC19
	.word	999999
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
.L74:
	ldr	r4, [r4, #7]	@ unaligned
	ldr	r2, .L103
	ldr	r1, .L103+4
	mov	r3, r4
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #5
	strb	r3, [sp, #16]
	ldr	r3, [r5]
	str	r4, [sp, #20]
	ldrd	r4, r2, [r3, #76]
	add	r3, sp, #24
	ldmdb	r3, {r0, r1}
	blx	r4
	ldr	r3, [r5]
	mov	r1, r0
	ldrh	r0, [r3, #6]
	bl	aci_gap_numeric_comparison_value_confirm_yesno
	b	.L61
.L80:
	ldrb	r4, [r4, #7]	@ zero_extendqisi2
	cbz	r4, .L87
	mov	r3, r4
	ldr	r2, .L103+8
	ldr	r1, .L103+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r5]
	movs	r1, #5
	ldrh	r0, [r3, #6]
	bl	aci_gap_terminate
	b	.L61
.L87:
	ldr	r2, .L103+12
	ldr	r1, .L103+4
	movs	r0, #4
	bl	furi_log_print_format
	strd	r4, r4, [sp, #16]
	add	r3, sp, #16
	b	.L96
.L82:
	ldrh	r3, [r4, #7]	@ unaligned
	cbnz	r3, .L88
	ldr	r2, .L103+16
	b	.L98
.L88:
	cmp	r3, #1
	bne	.L61
	ldr	r2, .L103+20
	b	.L98
.L104:
	.align	2
.L103:
	.word	.LC28
	.word	.LC1
	.word	.LC29
	.word	.LC30
	.word	.LC32
	.word	.LC33
	.size	ble_event_app_notification, .-ble_event_app_notification
	.section	.rodata.gap_start_advertising.str1.1,"aMS",%progbits,1
@ Furi log format
.LC34:
	.ascii	"Start advertising\000"
	.section	.text.gap_start_advertising,"ax",%progbits
	.align	1
	.global	gap_start_advertising
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_start_advertising, %function
gap_start_advertising:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r5, .L115
	ldr	r3, [r5]
	mov	r1, #-1
	ldr	r0, [r3, #72]
	bl	furi_mutex_acquire
	mov	r4, r0
	cbz	r0, .L106
.L114:
	mov	ip, #2
	.syntax unified
	sukima964:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L106:
	ldr	r3, [r5]
	ldrb	r7, [r3, #70]	@ zero_extendqisi2
	cmp	r7, #1
	bne	.L107
	movs	r6, #2
	ldr	r2, .L115+4
	ldr	r1, .L115+8
	strb	r6, [r3, #70]
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r5]
	strb	r4, [sp, #7]
	ldr	r0, [r3, #92]
	strb	r7, [r3, #96]
	mov	r2, r4
	add	r1, sp, #7
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L114
.L107:
	ldr	r3, [r5]
	ldr	r0, [r3, #72]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L114
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L116:
	.align	2
.L115:
	.word	gap
	.word	.LC34
	.word	.LC1
	.size	gap_start_advertising, .-gap_start_advertising
	.section	.rodata.gap_stop_advertising.str1.1,"aMS",%progbits,1
@ Furi log format
.LC35:
	.ascii	"Stop advertising\000"
	.section	.text.gap_stop_advertising,"ax",%progbits
	.align	1
	.global	gap_stop_advertising
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_stop_advertising, %function
gap_stop_advertising:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r5, .L127
	ldr	r3, [r5]
	mov	r1, #-1
	ldr	r0, [r3, #72]
	bl	furi_mutex_acquire
	mov	r4, r0
	cbz	r0, .L118
.L126:
	mov	ip, #2
	.syntax unified
	sukima1031:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	ldr	r3, [r5]
	ldrb	r3, [r3, #70]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L119
	ldr	r2, .L127+4
	ldr	r1, .L127+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r5]
	movs	r6, #2
	ldr	r0, [r3, #92]
	strb	r4, [r3, #96]
	mov	r2, r4
	add	r1, sp, #7
	strb	r6, [sp, #7]
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L126
.L119:
	ldr	r3, [r5]
	ldr	r0, [r3, #72]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L126
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L128:
	.align	2
.L127:
	.word	gap
	.word	.LC35
	.word	.LC1
	.size	gap_stop_advertising, .-gap_stop_advertising
	.section	.rodata.gap_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC36:
	.ascii	"Failed updating name characteristic: %d"
	.ascii	"\000"
@ Furi log format
.LC37:
	.ascii	"Failed updating appearence characterist"
	.ascii	"ic: %d\000"
.LC38:
	.ascii	"BleGapDriver\000"
.LC39:
	.ascii	"Invalid UUID type\000"
	.section	.text.gap_init,"ax",%progbits
	.align	1
	.global	gap_init
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_init, %function
gap_init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	mov	r10, r0
	mov	fp, r1
	mov	r8, r2
	mov	r7, r3
	bl	ble_glue_is_radio_stack_ready
	mov	r6, r0
	cmp	r0, #0
	beq	.L130
	ldr	r5, .L161
	ldr	r9, [r5]
	cmp	r9, #0
	beq	.L131
.L159:
	mov	ip, #2
.L160:
	.syntax unified
	sukima1105:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L131:
	movs	r0, #100
	bl	malloc
	mov	r2, r9
	mov	r4, r0
	str	r0, [r5]
	str	r10, [r0, #60]
	mov	r1, r9
	ldr	r0, .L161+4
	bl	furi_timer_alloc
	str	r0, [r4, #84]
	ldr	r4, [r5]
	add	r3, r10, #54
	str	r3, [r4, #56]
	cmp	fp, #0
	beq	.L159
	ldr	r2, [r4, #60]
	movs	r1, #6
	adds	r2, r2, #48
	mov	r0, r9
	bl	aci_hal_write_config_data
	movw	r3, #60782
	str	r3, [sp, #36]
	ldr	r3, .L161+8
	add	r2, sp, #32
	ldr	r3, [r3, #1408]
	str	r3, [sp, #32]
	movs	r1, #6
	movs	r0, #46
	bl	aci_hal_write_config_data
	add	r2, fp, #16
	movs	r1, #16
	movs	r0, #24
	bl	aci_hal_write_config_data
	mov	r2, fp
	movs	r1, #16
	movs	r0, #8
	bl	aci_hal_write_config_data
	movs	r1, #25
	movs	r0, #1
	bl	aci_hal_set_tx_power_level
	bl	aci_gatt_init
	ldr	r3, [r4, #56]
	add	r10, r3, #1
	mov	r0, r10
	bl	strlen
	adds	r3, r4, #4
	str	r3, [sp, #4]
	adds	r3, r4, #2
	uxtb	r2, r0
	mov	r1, r9
	str	r3, [sp]
	movs	r0, #1
	mov	r3, r4
	bl	aci_gap_init
	mov	r0, r10
	bl	strlen
	mov	r3, r0
	ldrh	r1, [r4, #2]
	ldrh	r0, [r4]
	str	r10, [sp]
	uxtb	r3, r3
	mov	r2, r9
	bl	aci_gatt_update_char_value
	mov	r3, r0
	cbz	r0, .L133
	ldr	r2, .L161+12
	ldr	r1, .L161+16
	movs	r0, #2
	bl	furi_log_print_format
.L133:
	ldr	r3, [r4, #60]
	ldrh	r1, [r4, #4]
	ldrh	r3, [r3, #44]
	strh	r3, [sp, #28]	@ movhi
	add	r3, sp, #28
	ldrh	r0, [r4]
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #2
	bl	aci_gatt_update_char_value
	mov	r3, r0
	cbz	r0, .L134
	ldr	r2, .L161+20
	ldr	r1, .L161+16
	movs	r0, #2
	bl	furi_log_print_format
.L134:
	movs	r2, #2
	mov	r1, r2
	movs	r0, #0
	bl	hci_le_set_default_phy
	ldr	r3, [r4, #60]
	ldrb	r9, [r3, #47]	@ zero_extendqisi2
	cmp	r9, #1
	bne	.L135
	movs	r0, #0
	bl	aci_gap_set_io_capability
	movs	r3, #0
.L136:
	ldr	r2, [r4, #60]
	mov	r10, #0
	ldrb	r0, [r2, #46]	@ zero_extendqisi2
	str	r9, [sp, #8]
	movs	r4, #8
	movs	r2, #16
	mov	r1, r9
	strd	r4, r2, [sp]
	strd	r10, r10, [sp, #12]
	movs	r2, #1
	bl	aci_gap_set_authentication_requirement
	bl	aci_gap_configure_filter_accept_list
	bl	ble_event_dispatcher_init
	mov	r0, r10
	ldr	r9, [r5]
	bl	furi_mutex_alloc
	ldr	fp, [r5]
	str	r0, [r9, #72]
	movs	r1, #1
	movw	r9, #65535
	strb	r1, [fp, #70]
	strb	r1, [fp, #96]
	mov	r0, r4
	strh	r9, [fp, #6]	@ movhi
	bl	furi_message_queue_alloc
	ldr	r4, [r5]
	ldr	r2, .L161+24
	str	r0, [fp, #92]
	mov	r3, r4
	mov	r1, #1024
	ldr	r0, .L161+28
	bl	furi_thread_alloc_ex
	ldr	r3, [r5]
	str	r0, [r4, #88]
	ldr	r0, [r3, #88]
	bl	furi_thread_start
	ldr	r4, [r5]
	ldr	r1, [r4, #60]
	strb	r10, [r4, #97]
	strb	r10, [r4, #98]
	ldrb	r5, [r1, #43]	@ zero_extendqisi2
	cbz	r5, .L138
	mov	ip, #2
	cmp	r5, #21
	strb	ip, [r4, #29]
	add	r1, r1, #20
	bhi	.L160
	adds	r3, r5, #1
	mov	r2, r5
	strb	r3, [r4, #30]
	strb	r9, [r4, #31]
	add	r0, r4, #32
	adds	r5, r5, #2
	bl	memcpy
	strb	r5, [r4, #29]
.L138:
	movs	r3, #1
	strb	r3, [r4, #8]
	ldr	r3, [r4, #60]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L140
	ldrh	r3, [r3, #2]
	strh	r3, [r4, #10]	@ unaligned
	movw	r3, #515
	strh	r3, [r4, #8]	@ movhi
.L141:
	strd	r8, r7, [r4, #76]
.L130:
	mov	r0, r6
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L135:
	cmp	r9, #2
	bne	.L137
	movs	r0, #1
	bl	aci_gap_set_io_capability
	mov	r3, r6
.L158:
	mov	r9, #1
	b	.L136
.L137:
	cmp	r9, #0
	bne	.L144
	movs	r0, #1
	bl	aci_gap_set_io_capability
	mov	r3, r6
	b	.L136
.L144:
	movs	r3, #0
	b	.L158
.L140:
	cmp	r2, #2
	bne	.L142
	movs	r2, #7
	strb	r2, [r4, #9]
	add	r1, r4, #10
	adds	r2, r3, #4
	adds	r3, r3, #20
.L143:
	ldr	r0, [r2], #4	@ unaligned
	str	r0, [r1], #4	@ unaligned
	cmp	r2, r3
	bne	.L143
	movs	r3, #17
	strb	r3, [r4, #8]
	b	.L141
.L142:
	ldr	ip, .L161+32
	b	.L160
.L162:
	.align	2
.L161:
	.word	gap
	.word	gap_advetise_timer_callback
	.word	536834048
	.word	.LC36
	.word	.LC1
	.word	.LC37
	.word	gap_app
	.word	.LC38
	.word	.LC39
	.size	gap_init, .-gap_init
	.section	.text.gap_get_state,"ax",%progbits
	.align	1
	.global	gap_get_state
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_get_state, %function
gap_get_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L171
	ldr	r0, [r4]
	cbz	r0, .L166
	ldr	r0, [r0, #72]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L165
.L170:
	mov	ip, #2
	.syntax unified
	sukima1403:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L165:
	ldr	r3, [r4]
	ldr	r0, [r3, #72]
	ldrb	r4, [r3, #70]	@ zero_extendqisi2
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L170
.L164:
	mov	r0, r4
	pop	{r4, pc}
.L166:
	mov	r4, r0
	b	.L164
.L172:
	.align	2
.L171:
	.word	gap
	.size	gap_get_state, .-gap_get_state
	.section	.text.gap_thread_stop,"ax",%progbits
	.align	1
	.global	gap_thread_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_thread_stop, %function
gap_thread_stop:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, .L181
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L173
	ldr	r0, [r3, #72]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L175
.L180:
	mov	ip, #2
	.syntax unified
	sukima1452:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L175:
	ldr	r3, [r4]
	movs	r2, #3
	strb	r0, [r3, #96]
	strb	r2, [sp, #7]
	ldr	r0, [r3, #92]
	mov	r2, #-1
	add	r1, sp, #7
	bl	furi_message_queue_put
	ldr	r3, [r4]
	ldr	r0, [r3, #72]
	bl	furi_mutex_release
	mov	r5, r0
	cmp	r0, #0
	bne	.L180
	ldr	r3, [r4]
	ldr	r0, [r3, #88]
	bl	furi_thread_join
	ldr	r3, [r4]
	ldr	r0, [r3, #88]
	bl	furi_thread_free
	ldr	r3, [r4]
	ldr	r0, [r3, #72]
	str	r5, [r3, #88]
	bl	furi_mutex_free
	ldr	r3, [r4]
	ldr	r0, [r3, #92]
	str	r5, [r3, #72]
	bl	furi_message_queue_free
	ldr	r3, [r4]
	ldr	r0, [r3, #84]
	str	r5, [r3, #92]
	bl	furi_timer_free
	ldr	r3, [r4]
	str	r5, [r3, #84]
	bl	ble_event_dispatcher_reset
	ldr	r0, [r4]
	bl	free
	str	r5, [r4]
.L173:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L182:
	.align	2
.L181:
	.word	gap
	.size	gap_thread_stop, .-gap_thread_stop
	.section	.rodata.gap_emit_ble_beacon_status_event.str1.1,"aMS",%progbits,1
@ Furi log format
.LC40:
	.ascii	"Beacon status event: %d\000"
	.section	.text.gap_emit_ble_beacon_status_event,"ax",%progbits
	.align	1
	.global	gap_emit_ble_beacon_status_event
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_emit_ble_beacon_status_event, %function
gap_emit_ble_beacon_status_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r3, sp
	movs	r2, #0
	str	r2, [sp]
	str	r2, [r3, #4]
	rsb	r2, r0, #8
	strb	r2, [sp]
	ldr	r2, .L184
	ldr	r2, [r2]
	mov	r4, r0
	ldrd	r5, r2, [r2, #76]
	ldm	r3, {r0, r1}
	blx	r5
	ldr	r2, .L184+4
	ldr	r1, .L184+8
	mov	r3, r4
	movs	r0, #4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_log_print_format
.L185:
	.align	2
.L184:
	.word	gap
	.word	.LC40
	.word	.LC1
	.size	gap_emit_ble_beacon_status_event, .-gap_emit_ble_beacon_status_event
	.section	.bss.gap,"aw",%nobits
	.align	2
	.type	gap, %object
	.size	gap, 4
gap:
	.space	4
