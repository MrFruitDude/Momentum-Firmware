@ Main firmware build of targets/f7/furi_hal/furi_hal_usb_hid.c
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
	.file	"furi_hal_usb_hid.c"
	.text
	.section	.text.hid_control,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_control, %function
hid_control:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r1]	@ zero_extendqisi2
	and	r2, r2, #99
	cmp	r2, #33
	mov	r3, r0
	bne	.L2
	ldrh	r0, [r1, #4]
	cmp	r0, #0
	bne	.L14
	ldrb	r2, [r1, #1]	@ zero_extendqisi2
	cmp	r2, #10
	beq	.L4
	cmp	r2, #11
	beq	.L5
	cmp	r2, #1
	bne	.L3
	ldr	r2, .L20
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L6
	ldr	r2, .L20+4
	str	r2, [r3, #88]
	movs	r2, #8
.L19:
	strh	r2, [r3, #92]	@ movhi
.L4:
	movs	r0, #1
	bx	lr
.L6:
	ldr	r2, .L20+8
	str	r2, [r3, #88]
	movs	r2, #19
	b	.L19
.L5:
	ldrh	r3, [r1, #2]
	cbnz	r3, .L7
	ldr	r3, .L20
	movs	r2, #1
	strb	r2, [r3]
	b	.L4
.L7:
	cmp	r3, #1
	bne	.L3
	ldr	r3, .L20
	strb	r0, [r3]
	b	.L4
.L2:
	cmp	r2, #1
	bne	.L14
	ldrh	r0, [r1, #4]
	cbnz	r0, .L14
	ldrb	r2, [r1, #1]	@ zero_extendqisi2
	cmp	r2, #6
	bne	.L3
	ldrh	r2, [r1, #2]
	lsrs	r2, r2, #8
	cmp	r2, #33
	beq	.L8
	cmp	r2, #34
	beq	.L9
	bx	lr
.L8:
	ldr	r2, .L20+12
	str	r2, [r3, #88]
	movs	r2, #9
	b	.L19
.L9:
	ldr	r2, .L20
	strb	r0, [r2]
	ldr	r2, .L20+16
	str	r2, [r3, #88]
	movs	r2, #138
	b	.L19
.L14:
	movs	r0, #0
.L3:
	bx	lr
.L21:
	.align	2
.L20:
	.word	boot_protocol
	.word	hid_report+1
	.word	hid_report
	.word	hid_cfg_desc+18
	.word	hid_report_desc
	.size	hid_control, .-hid_control
	.section	.text.hid_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_deinit, %function
hid_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L23
	movs	r3, #0
	str	r3, [r0, #12]
	str	r3, [r0, #4]
	ldr	r0, [r4, #20]
	bl	free
	ldr	r0, [r4, #24]
	pop	{r4, lr}
	b	free
.L24:
	.align	2
.L23:
	.word	usb_hid
	.size	hid_deinit, .-hid_deinit
	.section	.text.hid_set_string_descr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_set_string_descr, %function
hid_set_string_descr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	strlen
	adds	r4, r0, #1
	lsls	r4, r4, #1
	mov	r0, r4
	bl	malloc
	movs	r3, #3
	strb	r4, [r0]
	subs	r4, r4, #2
	strb	r3, [r0, #1]
	mov	r2, r0
	subs	r3, r5, #1
	add	r4, r4, r0
.L26:
	cmp	r2, r4
	bne	.L27
	pop	{r3, r4, r5, pc}
.L27:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	strh	r1, [r2, #2]!	@ movhi
	b	.L26
	.size	hid_set_string_descr, .-hid_set_string_descr
	.section	.text.hid_on_wakeup,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_on_wakeup, %function
hid_on_wakeup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L35
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbnz	r2, .L28
	movs	r0, #1
	strb	r0, [r3]
	ldr	r3, .L35+4
	ldr	r3, [r3]
	cbz	r3, .L28
	ldr	r2, .L35+8
	ldr	r1, [r2]
	bx	r3	@ indirect register sibling call
.L28:
	bx	lr
.L36:
	.align	2
.L35:
	.word	hid_connected
	.word	callback
	.word	cb_ctx
	.size	hid_on_wakeup, .-hid_on_wakeup
	.section	.text.hid_on_suspend,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_on_suspend, %function
hid_on_suspend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L44
	ldrb	r2, [r3]	@ zero_extendqisi2
	push	{r4, lr}
	cbz	r2, .L37
	movs	r4, #0
	strb	r4, [r3]
	ldr	r3, .L44+4
	ldr	r0, [r3]
	bl	furi_semaphore_release
	ldr	r3, .L44+8
	ldr	r3, [r3]
	cbz	r3, .L37
	ldr	r2, .L44+12
	mov	r0, r4
	ldr	r1, [r2]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L37:
	pop	{r4, pc}
.L45:
	.align	2
.L44:
	.word	hid_connected
	.word	hid_semaphore
	.word	callback
	.word	cb_ctx
	.size	hid_on_suspend, .-hid_on_suspend
	.section	.text.usbd_ep_write.constprop.0.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_ep_write.constprop.0.isra.0, %function
usbd_ep_write.constprop.0.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	movs	r0, #129
	ldr	r3, [r3, #28]
	bx	r3
	.size	usbd_ep_write.constprop.0.isra.0, .-usbd_ep_write.constprop.0.isra.0
	.section	.text.hid_send_report,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_send_report, %function
hid_send_report:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L70
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r3]
	cbnz	r0, .L48
.L50:
	movs	r5, #0
.L49:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L48:
	ldr	r5, .L70+4
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L50
	ldr	r6, .L70+8
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L51
	cmp	r4, #1
	bne	.L50
.L51:
	movs	r1, #4
	bl	furi_semaphore_acquire
	adds	r3, r0, #2
	beq	.L50
	cbz	r0, .L52
	mov	ip, #2
	.syntax unified
	sukima321:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	ldrb	r5, [r5]	@ zero_extendqisi2
	cmp	r5, #0
	beq	.L50
	ldr	r3, .L70+12
	ldr	r0, [r3]
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L53
	ldr	r1, .L70+16
	movs	r2, #8
.L69:
	bl	usbd_ep_write.constprop.0.isra.0
	b	.L49
.L53:
	cmp	r4, #1
	bne	.L54
	ldr	r1, .L70+20
	movs	r2, #9
	b	.L69
.L54:
	cmp	r4, #2
	ite	eq
	ldreq	r1, .L70+24
	ldrne	r1, .L70+28
	movs	r2, #5
	b	.L69
.L71:
	.align	2
.L70:
	.word	hid_semaphore
	.word	hid_connected
	.word	boot_protocol
	.word	usb_dev
	.word	hid_report+1
	.word	hid_report
	.word	hid_report+9
	.word	hid_report+14
	.size	hid_send_report, .-hid_send_report
	.section	.text.hid_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_init, %function
hid_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L84
	ldr	r3, [r4]
	mov	r6, r0
	mov	r5, r2
	cbnz	r3, .L73
	movs	r1, #1
	mov	r0, r1
	bl	furi_semaphore_alloc
	str	r0, [r4]
.L73:
	ldr	r3, .L84+4
	ldr	r7, .L84+8
	str	r6, [r3]
	ldr	r3, .L84+12
	ldr	r4, [r7, #16]
	movs	r2, #2
	strb	r2, [r3, #9]
	mov	r8, #1
	movs	r2, #3
	strb	r2, [r3, #14]
	strb	r8, [r3]
	movs	r3, #0
	strb	r3, [r4, #14]
	strb	r3, [r4, #15]
	strd	r3, r3, [r7, #20]
	movs	r3, #109
	strb	r3, [r4, #8]
	movs	r3, #4
	strb	r3, [r4, #9]
	movs	r3, #41
	strb	r3, [r4, #10]
	mvn	r3, #58
	strb	r3, [r4, #11]
	cbz	r5, .L75
	ldr	r3, [r5]
	strh	r3, [r4, #8]	@ unaligned
	ldr	r3, [r5, #4]
	strh	r3, [r4, #10]	@ unaligned
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cbz	r3, .L76
	add	r0, r5, #8
	bl	hid_set_string_descr
	str	r0, [r7, #20]
	strb	r8, [r4, #14]
.L76:
	ldrb	r3, [r5, #40]	@ zero_extendqisi2
	cbz	r3, .L75
	add	r0, r5, #40
	bl	hid_set_string_descr
	movs	r3, #2
	str	r0, [r7, #24]
	strb	r3, [r4, #15]
.L75:
	ldr	r3, .L84+16
	str	r3, [r6, #12]
	ldr	r3, .L84+20
	str	r3, [r6, #4]
	ldr	r3, [r6]
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, lr}
	ldr	r3, [r3, #8]
	bx	r3
.L85:
	.align	2
.L84:
	.word	hid_semaphore
	.word	usb_dev
	.word	usb_hid
	.word	hid_report
	.word	hid_ep_config
	.word	hid_control
	.size	hid_init, .-hid_init
	.section	.text.hid_txrx_ep_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_txrx_ep_callback, %function
hid_txrx_ep_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #4
	push	{r0, r1, r2, lr}
	mov	r0, r2
	bne	.L87
	ldr	r3, .L89
	ldr	r0, [r3]
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	b	furi_semaphore_release
.L87:
	ldr	r3, .L89+4
	ldr	r2, .L89+8
	ldr	r3, [r3]
	ldrb	r2, [r2]	@ zero_extendqisi2
	ldr	r3, [r3]
	ldr	r3, [r3, #24]
	cbz	r2, .L88
	ldr	r1, .L89+12
	movs	r2, #1
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	bx	r3
.L88:
	movs	r2, #2
	add	r1, sp, #4
	blx	r3
	ldrb	r2, [sp, #5]	@ zero_extendqisi2
	ldr	r3, .L89+12
	strb	r2, [r3]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L90:
	.align	2
.L89:
	.word	hid_semaphore
	.word	usb_dev
	.word	boot_protocol
	.word	led_state
	.size	hid_txrx_ep_callback, .-hid_txrx_ep_callback
	.section	.text.hid_ep_config,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_ep_config, %function
hid_ep_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	cbz	r1, .L92
	cmp	r1, #1
	beq	.L93
	movs	r0, #0
.L94:
	pop	{r3, r4, r5, pc}
.L92:
	ldr	r3, [r0]
	movs	r0, #1
	ldr	r3, [r3, #20]
	blx	r3
	ldr	r3, [r4]
	movs	r0, #129
	ldr	r3, [r3, #20]
	blx	r3
	str	r5, [r4, #56]
.L95:
	movs	r0, #1
	b	.L94
.L93:
	ldr	r3, [r0]
	movs	r2, #16
	ldr	r3, [r3, #16]
	movs	r1, #3
	movs	r0, #129
	blx	r3
	ldr	r3, [r4]
	movs	r2, #16
	ldr	r3, [r3, #16]
	movs	r1, #3
	mov	r0, r5
	blx	r3
	ldr	r3, .L96
	str	r3, [r4, #56]
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	usbd_ep_write.constprop.0.isra.0
	ldr	r3, .L96+4
	movs	r2, #0
	strb	r2, [r3]
	b	.L95
.L97:
	.align	2
.L96:
	.word	hid_txrx_ep_callback
	.word	boot_protocol
	.size	hid_ep_config, .-hid_ep_config
	.section	.text.furi_hal_hid_is_connected,"ax",%progbits
	.align	1
	.global	furi_hal_hid_is_connected
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_is_connected, %function
furi_hal_hid_is_connected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L99
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L100:
	.align	2
.L99:
	.word	hid_connected
	.size	furi_hal_hid_is_connected, .-furi_hal_hid_is_connected
	.section	.text.furi_hal_hid_get_led_state,"ax",%progbits
	.align	1
	.global	furi_hal_hid_get_led_state
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_get_led_state, %function
furi_hal_hid_get_led_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L102
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L103:
	.align	2
.L102:
	.word	led_state
	.size	furi_hal_hid_get_led_state, .-furi_hal_hid_get_led_state
	.section	.text.furi_hal_hid_set_state_callback,"ax",%progbits
	.align	1
	.global	furi_hal_hid_set_state_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_set_state_callback, %function
furi_hal_hid_set_state_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, .L119
	ldr	r6, .L119+4
	ldr	r3, [r7]
	mov	r4, r0
	mov	r5, r1
	cbz	r3, .L105
	ldr	r2, .L119+8
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L105
	ldr	r1, [r6]
	movs	r0, #0
	blx	r3
.L105:
	str	r4, [r7]
	str	r5, [r6]
	cbz	r4, .L104
	ldr	r3, .L119+8
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L104
	mov	r1, r5
	mov	r3, r4
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L104:
	pop	{r4, r5, r6, r7, r8, pc}
.L120:
	.align	2
.L119:
	.word	callback
	.word	cb_ctx
	.word	hid_connected
	.size	furi_hal_hid_set_state_callback, .-furi_hal_hid_set_state_callback
	.section	.text.furi_hal_hid_kb_press,"ax",%progbits
	.align	1
	.global	furi_hal_hid_kb_press
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_kb_press, %function
furi_hal_hid_kb_press:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L126
	movs	r3, #0
.L124:
	ldrb	r1, [r2, #1]!	@ zero_extendqisi2
	cbnz	r1, .L122
	ldr	r2, .L126+4
	add	r3, r3, r2
	strb	r0, [r3, #3]
.L123:
	ldr	r2, .L126+4
	ldrb	r3, [r2, #1]	@ zero_extendqisi2
	orr	r3, r3, r0, lsr #8
	movs	r0, #1
	strb	r3, [r2, #1]
	b	hid_send_report
.L122:
	adds	r3, r3, #1
	cmp	r3, #6
	bne	.L124
	b	.L123
.L127:
	.align	2
.L126:
	.word	hid_report+2
	.word	hid_report
	.size	furi_hal_hid_kb_press, .-furi_hal_hid_kb_press
	.section	.text.furi_hal_hid_kb_release,"ax",%progbits
	.align	1
	.global	furi_hal_hid_kb_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_kb_release, %function
furi_hal_hid_kb_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r2, .L133
	movs	r3, #0
	uxtb	r1, r0
.L131:
	ldrb	r4, [r2, #1]!	@ zero_extendqisi2
	cmp	r4, r1
	bne	.L129
	ldr	r2, .L133+4
	add	r3, r3, r2
	movs	r2, #0
	strb	r2, [r3, #3]
.L130:
	ldr	r2, .L133+4
	ldrb	r3, [r2, #1]	@ zero_extendqisi2
	bic	r3, r3, r0, lsr #8
	strb	r3, [r2, #1]
	ldr	r4, [sp], #4
	movs	r0, #1
	b	hid_send_report
.L129:
	adds	r3, r3, #1
	cmp	r3, #6
	bne	.L131
	b	.L130
.L134:
	.align	2
.L133:
	.word	hid_report+2
	.word	hid_report
	.size	furi_hal_hid_kb_release, .-furi_hal_hid_kb_release
	.section	.text.furi_hal_hid_kb_release_all,"ax",%progbits
	.align	1
	.global	furi_hal_hid_kb_release_all
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_kb_release_all, %function
furi_hal_hid_kb_release_all:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L136
	movs	r2, #0
	movs	r0, #1
	strb	r2, [r3, #3]
	strb	r2, [r3, #4]
	strb	r2, [r3, #5]
	strb	r2, [r3, #6]
	strb	r2, [r3, #7]
	strb	r2, [r3, #8]
	strb	r2, [r3, #1]
	b	hid_send_report
.L137:
	.align	2
.L136:
	.word	hid_report
	.size	furi_hal_hid_kb_release_all, .-furi_hal_hid_kb_release_all
	.section	.text.furi_hal_hid_mouse_move,"ax",%progbits
	.align	1
	.global	furi_hal_hid_mouse_move
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_mouse_move, %function
furi_hal_hid_mouse_move:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L139
	strb	r0, [r4, #11]
	movs	r0, #2
	strb	r1, [r4, #12]
	bl	hid_send_report
	movs	r3, #0
	strb	r3, [r4, #11]
	strb	r3, [r4, #12]
	pop	{r4, pc}
.L140:
	.align	2
.L139:
	.word	hid_report
	.size	furi_hal_hid_mouse_move, .-furi_hal_hid_mouse_move
	.section	.text.furi_hal_hid_mouse_press,"ax",%progbits
	.align	1
	.global	furi_hal_hid_mouse_press
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_mouse_press, %function
furi_hal_hid_mouse_press:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L142
	ldrb	r2, [r3, #10]	@ zero_extendqisi2
	orrs	r0, r0, r2
	strb	r0, [r3, #10]
	movs	r0, #2
	b	hid_send_report
.L143:
	.align	2
.L142:
	.word	hid_report
	.size	furi_hal_hid_mouse_press, .-furi_hal_hid_mouse_press
	.section	.text.furi_hal_hid_mouse_release,"ax",%progbits
	.align	1
	.global	furi_hal_hid_mouse_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_mouse_release, %function
furi_hal_hid_mouse_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L145
	ldrb	r3, [r2, #10]	@ zero_extendqisi2
	bic	r3, r3, r0
	movs	r0, #2
	strb	r3, [r2, #10]
	b	hid_send_report
.L146:
	.align	2
.L145:
	.word	hid_report
	.size	furi_hal_hid_mouse_release, .-furi_hal_hid_mouse_release
	.section	.text.furi_hal_hid_mouse_scroll,"ax",%progbits
	.align	1
	.global	furi_hal_hid_mouse_scroll
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_mouse_scroll, %function
furi_hal_hid_mouse_scroll:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L148
	strb	r0, [r4, #13]
	movs	r0, #2
	bl	hid_send_report
	movs	r3, #0
	strb	r3, [r4, #13]
	pop	{r4, pc}
.L149:
	.align	2
.L148:
	.word	hid_report
	.size	furi_hal_hid_mouse_scroll, .-furi_hal_hid_mouse_scroll
	.section	.text.furi_hal_hid_consumer_key_press,"ax",%progbits
	.align	1
	.global	furi_hal_hid_consumer_key_press
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_consumer_key_press, %function
furi_hal_hid_consumer_key_press:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L154
	ldrh	r2, [r3, #15]	@ unaligned
	cbz	r2, .L151
	ldrh	r2, [r3, #17]	@ unaligned
	cbnz	r2, .L152
	movs	r2, #1
.L151:
	add	r3, r3, r2, lsl #1
	strh	r0, [r3, #15]	@ unaligned
.L152:
	movs	r0, #3
	b	hid_send_report
.L155:
	.align	2
.L154:
	.word	hid_report
	.size	furi_hal_hid_consumer_key_press, .-furi_hal_hid_consumer_key_press
	.section	.text.furi_hal_hid_consumer_key_release,"ax",%progbits
	.align	1
	.global	furi_hal_hid_consumer_key_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_consumer_key_release, %function
furi_hal_hid_consumer_key_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L160
	ldrh	r2, [r3, #15]	@ unaligned
	cmp	r2, r0
	beq	.L159
	ldrh	r2, [r3, #17]	@ unaligned
	cmp	r2, r0
	bne	.L158
	movs	r2, #1
.L157:
	adds	r2, r2, #4
	add	r3, r3, r2, lsl #1
	movs	r2, #0
	strb	r2, [r3, #7]
	strb	r2, [r3, #8]
.L158:
	movs	r0, #3
	b	hid_send_report
.L159:
	movs	r2, #0
	b	.L157
.L161:
	.align	2
.L160:
	.word	hid_report
	.size	furi_hal_hid_consumer_key_release, .-furi_hal_hid_consumer_key_release
	.section	.text.furi_hal_hid_consumer_key_release_all,"ax",%progbits
	.align	1
	.global	furi_hal_hid_consumer_key_release_all
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_consumer_key_release_all, %function
furi_hal_hid_consumer_key_release_all:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L163
	movs	r2, #0
	movs	r0, #3
	strb	r2, [r3, #15]
	strb	r2, [r3, #16]
	strb	r2, [r3, #17]
	strb	r2, [r3, #18]
	b	hid_send_report
.L164:
	.align	2
.L163:
	.word	hid_report
	.size	furi_hal_hid_consumer_key_release_all, .-furi_hal_hid_consumer_key_release_all
	.section	.bss.boot_protocol,"aw",%nobits
	.type	boot_protocol, %object
	.size	boot_protocol, 1
boot_protocol:
	.space	1
	.section	.bss.led_state,"aw",%nobits
	.type	led_state, %object
	.size	led_state, 1
led_state:
	.space	1
	.section	.bss.cb_ctx,"aw",%nobits
	.align	2
	.type	cb_ctx, %object
	.size	cb_ctx, 4
cb_ctx:
	.space	4
	.section	.bss.callback,"aw",%nobits
	.align	2
	.type	callback, %object
	.size	callback, 4
callback:
	.space	4
	.section	.bss.hid_connected,"aw",%nobits
	.type	hid_connected, %object
	.size	hid_connected, 1
hid_connected:
	.space	1
	.section	.bss.hid_semaphore,"aw",%nobits
	.align	2
	.type	hid_semaphore, %object
	.size	hid_semaphore, 4
hid_semaphore:
	.space	4
	.section	.bss.usb_dev,"aw",%nobits
	.align	2
	.type	usb_dev, %object
	.size	usb_dev, 4
usb_dev:
	.space	4
	.global	usb_hid
	.section	.data.usb_hid,"aw"
	.align	2
	.type	usb_hid, %object
	.size	usb_hid, 36
usb_hid:
	.word	hid_init
	.word	hid_deinit
	.word	hid_on_wakeup
	.word	hid_on_suspend
	.word	hid_device_desc
	.word	0
	.word	0
	.word	0
	.word	hid_cfg_desc
	.section	.bss.hid_report,"aw",%nobits
	.type	hid_report, %object
	.size	hid_report, 19
hid_report:
	.space	19
	.section	.rodata.hid_cfg_desc,"a"
	.type	hid_cfg_desc, %object
	.size	hid_cfg_desc, 41
hid_cfg_desc:
	.byte	9
	.byte	2
	.2byte	41
	.byte	1
	.byte	1
	.byte	0
	.byte	-64
	.byte	-6
	.byte	9
	.byte	4
	.byte	0
	.byte	0
	.byte	2
	.byte	3
	.byte	1
	.byte	1
	.byte	0
	.byte	9
	.byte	33
	.2byte	256
	.byte	0
	.byte	1
	.byte	34
	.2byte	138
	.byte	7
	.byte	5
	.byte	-127
	.byte	3
	.2byte	16
	.byte	2
	.byte	7
	.byte	5
	.byte	1
	.byte	3
	.2byte	16
	.byte	2
	.section	.data.hid_device_desc,"aw"
	.type	hid_device_desc, %object
	.size	hid_device_desc, 18
hid_device_desc:
	.byte	18
	.byte	1
	.2byte	512
	.byte	0
	.byte	0
	.byte	0
	.byte	8
	.2byte	1133
	.2byte	-15063
	.2byte	256
	.byte	0
	.byte	0
	.byte	0
	.byte	1
	.section	.rodata.hid_report_desc,"a"
	.type	hid_report_desc, %object
	.size	hid_report_desc, 138
hid_report_desc:
	.ascii	"\005\001\011\006\241\001\205\001\005\007\031\340)\347"
	.ascii	"\025\000%\001u\001\225\010\201\002\225\001u\010\201"
	.ascii	"\003\005\010\225\010u\001\031\001)\010\221\002\225\006"
	.ascii	"u\010\025\000%e\005\007\031\000)e\201\000\300\005\001"
	.ascii	"\011\002\241\001\011\001\241\000\205\002\005\011\031"
	.ascii	"\001)\003\025\000%\001\225\003u\001\201\002u\001\225"
	.ascii	"\005\201\003\005\001\0110\0111\0118\025\201%\177u\010"
	.ascii	"\225\003\201\006\300\300\005\014\011\001\241\001\205"
	.ascii	"\003\025\000&\377\003\031\000*\377\003\225\002u\020"
	.ascii	"\201\000\300"
