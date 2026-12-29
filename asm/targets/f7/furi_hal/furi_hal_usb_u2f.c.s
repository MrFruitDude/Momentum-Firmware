@ Main firmware build of targets/f7/furi_hal/furi_hal_usb_u2f.c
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
	.file	"furi_hal_usb_u2f.c"
	.text
	.section	.text.hid_u2f_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_u2f_deinit, %function
hid_u2f_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #12]
	str	r3, [r0, #4]
	bx	lr
	.size	hid_u2f_deinit, .-hid_u2f_deinit
	.section	.text.hid_u2f_on_wakeup,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_u2f_on_wakeup, %function
hid_u2f_on_wakeup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L4
	movs	r0, #1
	strb	r0, [r3]
	ldr	r3, .L4+4
	ldr	r3, [r3]
	cbz	r3, .L2
	ldr	r2, .L4+8
	ldr	r1, [r2]
	bx	r3	@ indirect register sibling call
.L2:
	bx	lr
.L5:
	.align	2
.L4:
	.word	hid_u2f_connected
	.word	callback
	.word	cb_ctx
	.size	hid_u2f_on_wakeup, .-hid_u2f_on_wakeup
	.section	.text.hid_u2f_control,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_u2f_control, %function
hid_u2f_control:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r1]	@ zero_extendqisi2
	mov	r2, r0
	and	r0, r3, #99
	cmp	r0, #33
	bne	.L7
	ldrh	r3, [r1, #4]
	cbnz	r3, .L12
	ldrb	r0, [r1, #1]	@ zero_extendqisi2
	sub	r3, r0, #10
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L8:
	pop	{r4, pc}
.L7:
	cmp	r0, #1
	bne	.L12
	ldrh	r4, [r1, #4]
	cbnz	r4, .L12
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	cmp	r3, #6
	bne	.L12
	ldrh	r3, [r1, #2]
	lsrs	r3, r3, #8
	cmp	r3, #33
	beq	.L14
	cmp	r3, #34
	bne	.L15
	ldr	r1, .L16
.L9:
	str	r1, [r2, #88]
	strh	r3, [r2, #92]	@ movhi
	b	.L8
.L14:
	ldr	r1, .L16+4
	movs	r3, #9
	b	.L9
.L12:
	movs	r0, #0
	b	.L8
.L15:
	mov	r0, r4
	b	.L8
.L17:
	.align	2
.L16:
	.word	hid_u2f_report_desc
	.word	hid_u2f_cfg_desc+26
	.size	hid_u2f_control, .-hid_u2f_control
	.section	.text.hid_u2f_on_suspend,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_u2f_on_suspend, %function
hid_u2f_on_suspend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L25
	ldrb	r2, [r3]	@ zero_extendqisi2
	push	{r4, lr}
	cbz	r2, .L18
	movs	r4, #0
	strb	r4, [r3]
	ldr	r3, .L25+4
	ldr	r0, [r3]
	bl	furi_semaphore_release
	ldr	r3, .L25+8
	ldr	r3, [r3]
	cbz	r3, .L18
	ldr	r2, .L25+12
	mov	r0, r4
	ldr	r1, [r2]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L18:
	pop	{r4, pc}
.L26:
	.align	2
.L25:
	.word	hid_u2f_connected
	.word	hid_u2f_semaphore
	.word	callback
	.word	cb_ctx
	.size	hid_u2f_on_suspend, .-hid_u2f_on_suspend
	.section	.text.hid_u2f_txrx_ep_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_u2f_txrx_ep_callback, %function
hid_u2f_txrx_ep_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #4
	bne	.L28
	ldr	r3, .L30
	ldr	r0, [r3]
	b	furi_semaphore_release
.L28:
	ldr	r3, .L30+4
	ldr	r3, [r3]
	cbz	r3, .L27
	ldr	r2, .L30+8
	movs	r0, #2
	ldr	r1, [r2]
	bx	r3	@ indirect register sibling call
.L27:
	bx	lr
.L31:
	.align	2
.L30:
	.word	hid_u2f_semaphore
	.word	callback
	.word	cb_ctx
	.size	hid_u2f_txrx_ep_callback, .-hid_u2f_txrx_ep_callback
	.section	.text.hid_u2f_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_u2f_init, %function
hid_u2f_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L34
	ldr	r3, [r5]
	mov	r4, r0
	cbnz	r3, .L33
	movs	r1, #1
	mov	r0, r1
	bl	furi_semaphore_alloc
	str	r0, [r5]
.L33:
	ldr	r3, .L34+4
	str	r4, [r3]
	ldr	r3, .L34+8
	str	r3, [r4, #12]
	ldr	r3, .L34+12
	str	r3, [r4, #4]
	ldr	r3, [r4]
	movs	r0, #1
	pop	{r4, r5, r6, lr}
	ldr	r3, [r3, #8]
	bx	r3
.L35:
	.align	2
.L34:
	.word	hid_u2f_semaphore
	.word	usb_dev
	.word	hid_u2f_ep_config
	.word	hid_u2f_control
	.size	hid_u2f_init, .-hid_u2f_init
	.section	.text.hid_u2f_ep_config,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hid_u2f_ep_config, %function
hid_u2f_ep_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	cbz	r1, .L37
	cmp	r1, #1
	beq	.L38
	movs	r0, #0
.L39:
	pop	{r3, r4, r5, pc}
.L37:
	ldr	r3, [r0]
	movs	r0, #1
	ldr	r3, [r3, #20]
	blx	r3
	ldr	r3, [r4]
	movs	r0, #129
	ldr	r3, [r3, #20]
	blx	r3
	str	r5, [r4, #56]
.L40:
	movs	r0, #1
	b	.L39
.L38:
	ldr	r3, [r0]
	movs	r2, #64
	ldr	r3, [r3, #16]
	movs	r1, #3
	movs	r0, #129
	blx	r3
	ldr	r3, [r4]
	movs	r2, #64
	ldr	r3, [r3, #16]
	movs	r1, #3
	mov	r0, r5
	blx	r3
	ldr	r3, .L41
	str	r3, [r4, #56]
	ldr	r3, [r4]
	movs	r2, #0
	ldr	r3, [r3, #28]
	mov	r1, r2
	movs	r0, #64
	blx	r3
	b	.L40
.L42:
	.align	2
.L41:
	.word	hid_u2f_txrx_ep_callback
	.size	hid_u2f_ep_config, .-hid_u2f_ep_config
	.section	.text.furi_hal_hid_u2f_is_connected,"ax",%progbits
	.align	1
	.global	furi_hal_hid_u2f_is_connected
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_u2f_is_connected, %function
furi_hal_hid_u2f_is_connected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L44
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L45:
	.align	2
.L44:
	.word	hid_u2f_connected
	.size	furi_hal_hid_u2f_is_connected, .-furi_hal_hid_u2f_is_connected
	.section	.text.furi_hal_hid_u2f_set_callback,"ax",%progbits
	.align	1
	.global	furi_hal_hid_u2f_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_u2f_set_callback, %function
furi_hal_hid_u2f_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, .L61
	ldr	r6, .L61+4
	ldr	r3, [r7]
	mov	r4, r0
	mov	r5, r1
	cbz	r3, .L47
	ldr	r2, .L61+8
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L47
	ldr	r1, [r6]
	movs	r0, #0
	blx	r3
.L47:
	str	r4, [r7]
	str	r5, [r6]
	cbz	r4, .L46
	ldr	r3, .L61+8
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L46
	mov	r1, r5
	mov	r3, r4
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L46:
	pop	{r4, r5, r6, r7, r8, pc}
.L62:
	.align	2
.L61:
	.word	callback
	.word	cb_ctx
	.word	hid_u2f_connected
	.size	furi_hal_hid_u2f_set_callback, .-furi_hal_hid_u2f_set_callback
	.section	.text.furi_hal_hid_u2f_send_response,"ax",%progbits
	.align	1
	.global	furi_hal_hid_u2f_send_response
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_u2f_send_response, %function
furi_hal_hid_u2f_send_response:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L74
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r3]
	mov	r5, r1
	cbz	r0, .L63
	ldr	r6, .L74+4
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L63
	mov	r1, #-1
	bl	furi_semaphore_acquire
	cbz	r0, .L67
	mov	ip, #2
	.syntax unified
	sukima408:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L67:
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L63
	ldr	r3, .L74+8
	ldr	r3, [r3]
	ldr	r3, [r3]
	mov	r2, r5
	mov	r1, r4
	ldr	r3, [r3, #28]
	pop	{r4, r5, r6, lr}
	movs	r0, #1
	bx	r3
.L63:
	pop	{r4, r5, r6, pc}
.L75:
	.align	2
.L74:
	.word	hid_u2f_semaphore
	.word	hid_u2f_connected
	.word	usb_dev
	.size	furi_hal_hid_u2f_send_response, .-furi_hal_hid_u2f_send_response
	.section	.text.furi_hal_hid_u2f_get_request,"ax",%progbits
	.align	1
	.global	furi_hal_hid_u2f_get_request
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_hid_u2f_get_request, %function
furi_hal_hid_u2f_get_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L77
	ldr	r3, [r3]
	ldr	r3, [r3]
	mov	r1, r0
	ldr	r3, [r3, #24]
	movs	r2, #64
	movs	r0, #129
	blx	r3
	bic	r0, r0, r0, asr #31
	pop	{r3, pc}
.L78:
	.align	2
.L77:
	.word	usb_dev
	.size	furi_hal_hid_u2f_get_request, .-furi_hal_hid_u2f_get_request
	.global	usb_hid_u2f
	.section	.data.usb_hid_u2f,"aw"
	.align	2
	.type	usb_hid_u2f, %object
	.size	usb_hid_u2f, 36
usb_hid_u2f:
	.word	hid_u2f_init
	.word	hid_u2f_deinit
	.word	hid_u2f_on_wakeup
	.word	hid_u2f_on_suspend
	.word	hid_u2f_device_desc
	.word	dev_manuf_desc
	.word	dev_prod_desc
	.word	0
	.word	hid_u2f_cfg_desc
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
	.section	.bss.hid_u2f_connected,"aw",%nobits
	.type	hid_u2f_connected, %object
	.size	hid_u2f_connected, 1
hid_u2f_connected:
	.space	1
	.section	.bss.hid_u2f_semaphore,"aw",%nobits
	.align	2
	.type	hid_u2f_semaphore, %object
	.size	hid_u2f_semaphore, 4
hid_u2f_semaphore:
	.space	4
	.section	.bss.usb_dev,"aw",%nobits
	.align	2
	.type	usb_dev, %object
	.size	usb_dev, 4
usb_dev:
	.space	4
	.section	.rodata.hid_u2f_cfg_desc,"a"
	.type	hid_u2f_cfg_desc, %object
	.size	hid_u2f_cfg_desc, 49
hid_u2f_cfg_desc:
	.byte	9
	.byte	2
	.2byte	49
	.byte	1
	.byte	1
	.byte	0
	.byte	-64
	.byte	-6
	.byte	8
	.byte	11
	.byte	0
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	9
	.byte	4
	.byte	0
	.byte	0
	.byte	2
	.byte	3
	.byte	0
	.byte	0
	.byte	0
	.byte	9
	.byte	33
	.2byte	256
	.byte	0
	.byte	1
	.byte	34
	.2byte	34
	.byte	7
	.byte	5
	.byte	-127
	.byte	3
	.2byte	64
	.byte	5
	.byte	7
	.byte	5
	.byte	1
	.byte	3
	.2byte	64
	.byte	5
	.section	.rodata.hid_u2f_device_desc,"a"
	.type	hid_u2f_device_desc, %object
	.size	hid_u2f_device_desc, 18
hid_u2f_device_desc:
	.byte	18
	.byte	1
	.2byte	512
	.byte	-17
	.byte	2
	.byte	1
	.byte	8
	.2byte	1155
	.2byte	22337
	.2byte	256
	.byte	1
	.byte	2
	.byte	0
	.byte	1
	.section	.rodata.dev_prod_desc,"a"
	.align	1
	.type	dev_prod_desc, %object
	.size	dev_prod_desc, 22
dev_prod_desc:
	.byte	20
	.byte	3
	.ascii	"U\0002\000F\000 \000T\000o\000k\000e\000n\000\000\000"
	.section	.rodata.dev_manuf_desc,"a"
	.align	1
	.type	dev_manuf_desc, %object
	.size	dev_manuf_desc, 44
dev_manuf_desc:
	.byte	42
	.byte	3
	.ascii	"F\000l\000i\000p\000p\000e\000r\000 \000D\000e\000v"
	.ascii	"\000i\000c\000e\000s\000 \000I\000n\000c\000.\000\000"
	.ascii	"\000"
	.section	.rodata.hid_u2f_report_desc,"a"
	.type	hid_u2f_report_desc, %object
	.size	hid_u2f_report_desc, 34
hid_u2f_report_desc:
	.ascii	"\006\320\361\011\001\241\001\011 \025\000&\377\000u"
	.ascii	"\010\225@\201\002\011!\025\000&\377\000u\010\225@\221"
	.ascii	"\002\300"
