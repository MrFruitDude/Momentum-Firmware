@ Main firmware build of targets/f7/furi_hal/furi_hal_usb_cdc.c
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
	.file	"furi_hal_usb_cdc.c"
	.text
	.section	.text.usbd_ep_deconfig,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_ep_deconfig, %function
usbd_ep_deconfig:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	mov	r0, r1
	ldr	r3, [r3, #20]
	bx	r3	@ indirect register sibling call
	.size	usbd_ep_deconfig, .-usbd_ep_deconfig
	.section	.text.cdc_on_wakeup,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cdc_on_wakeup, %function
cdc_on_wakeup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L17
	ldr	r4, .L17+4
	movs	r1, #1
	strb	r1, [r3]
	ldr	r3, [r4]
	cbz	r3, .L3
	ldr	r2, [r3, #8]
	cbz	r2, .L3
	ldr	r2, .L17+8
	ldr	r3, [r3, #8]
	ldr	r0, [r2]
	blx	r3
.L3:
	ldr	r3, [r4, #4]
	cbz	r3, .L2
	ldr	r2, [r3, #8]
	cbz	r2, .L2
	ldr	r2, .L17+8
	ldr	r3, [r3, #8]
	ldr	r0, [r2, #4]
	pop	{r4, lr}
	movs	r1, #1
	bx	r3	@ indirect register sibling call
.L2:
	pop	{r4, pc}
.L18:
	.align	2
.L17:
	.word	connected
	.word	callbacks
	.word	cb_ctx
	.size	cdc_on_wakeup, .-cdc_on_wakeup
	.section	.text.cdc_on_suspend,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cdc_on_suspend, %function
cdc_on_suspend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L34
	ldr	r4, .L34+4
	ldr	r5, .L34+8
	movs	r1, #0
	strb	r1, [r3]
	ldr	r3, [r4]
	strb	r1, [r5]
	cbz	r3, .L20
	ldr	r2, [r3, #8]
	cbz	r2, .L20
	ldr	r2, .L34+12
	ldr	r3, [r3, #8]
	ldr	r0, [r2]
	blx	r3
.L20:
	ldr	r3, [r4, #4]
	movs	r1, #0
	strb	r1, [r5, #1]
	cbz	r3, .L19
	ldr	r2, [r3, #8]
	cbz	r2, .L19
	ldr	r2, .L34+12
	ldr	r3, [r3, #8]
	ldr	r0, [r2, #4]
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L19:
	pop	{r4, r5, r6, pc}
.L35:
	.align	2
.L34:
	.word	connected
	.word	callbacks
	.word	cdc_ctrl_line_state
	.word	cb_ctx
	.size	cdc_on_suspend, .-cdc_on_suspend
	.section	.text.cdc_rx_ep_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cdc_rx_ep_callback, %function
cdc_rx_ep_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r2, r2, #1
	ldr	r3, .L44
	it	ne
	movne	r2, #1
	ldr	r3, [r3, r2, lsl #2]
	cbz	r3, .L36
	ldr	r1, [r3, #4]
	cbz	r1, .L36
	ldr	r1, .L44+4
	ldr	r3, [r3, #4]
	ldr	r0, [r1, r2, lsl #2]
	bx	r3	@ indirect register sibling call
.L36:
	bx	lr
.L45:
	.align	2
.L44:
	.word	callbacks
	.word	cb_ctx
	.size	cdc_rx_ep_callback, .-cdc_rx_ep_callback
	.section	.text.cdc_tx_ep_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cdc_tx_ep_callback, %function
cdc_tx_ep_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r2, r2, #130
	ldr	r3, .L54
	it	ne
	movne	r2, #1
	ldr	r3, [r3, r2, lsl #2]
	cbz	r3, .L46
	ldr	r1, [r3]
	cbz	r1, .L46
	ldr	r1, .L54+4
	ldr	r3, [r3]
	ldr	r0, [r1, r2, lsl #2]
	bx	r3	@ indirect register sibling call
.L46:
	bx	lr
.L55:
	.align	2
.L54:
	.word	callbacks
	.word	cb_ctx
	.size	cdc_tx_ep_callback, .-cdc_tx_ep_callback
	.section	.text.cdc_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cdc_deinit, %function
cdc_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L57
	ldr	r6, [r5]
	movs	r4, #0
	str	r4, [r0, #12]
	str	r4, [r0, #4]
	ldr	r0, [r6, #24]
	bl	free
	ldr	r0, [r6, #28]
	bl	free
	str	r4, [r5]
	pop	{r4, r5, r6, pc}
.L58:
	.align	2
.L57:
	.word	cdc_if_cur
	.size	cdc_deinit, .-cdc_deinit
	.section	.text.cdc_control,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cdc_control, %function
cdc_control:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r1]	@ zero_extendqisi2
	and	r3, r3, #99
	cmp	r3, #33
	mov	r2, r1
	bne	.L70
	ldrh	r3, [r1, #4]
	cbz	r3, .L61
	cmp	r3, #2
	bne	.L70
	movs	r3, #1
.L61:
	ldrb	r1, [r2, #1]	@ zero_extendqisi2
	cmp	r1, #33
	beq	.L62
	cmp	r1, #34
	beq	.L63
	cmp	r1, #32
	beq	.L64
.L70:
	movs	r0, #0
	b	.L60
.L63:
	ldr	r1, .L80
	ldr	r0, [r1, r3, lsl #2]
	cbz	r0, .L66
	ldrb	r1, [r2, #2]	@ zero_extendqisi2
	ldr	r2, .L80+4
	strb	r1, [r2, r3]
	ldr	r2, [r0, #12]
	cbz	r2, .L66
	ldr	r2, [r0, #12]
	ldr	r0, .L80+8
	ldr	r0, [r0, r3, lsl #2]
	blx	r2
.L66:
	movs	r0, #1
.L60:
	pop	{r3, r4, r5, pc}
.L64:
	rsb	r0, r3, r3, lsl #3
	ldr	r4, .L80+12
	ldr	r5, [r2, #8]	@ unaligned
	str	r5, [r4, r0]	@ unaligned
	adds	r1, r0, r4
	ldrh	r0, [r2, #12]	@ unaligned
	strh	r0, [r1, #4]	@ unaligned
	ldrb	r2, [r2, #14]	@ zero_extendqisi2
	strb	r2, [r1, #6]
	ldr	r2, .L80
	ldr	r2, [r2, r3, lsl #2]
	cmp	r2, #0
	beq	.L66
	ldr	r0, [r2, #16]
	cmp	r0, #0
	beq	.L66
	ldr	r0, .L80+8
	ldr	r2, [r2, #16]
	ldr	r0, [r0, r3, lsl #2]
	blx	r2
	b	.L66
.L62:
	ldr	r2, .L80+12
	rsb	r3, r3, r3, lsl #3
	add	r3, r3, r2
	str	r3, [r0, #88]
	movs	r3, #7
	strh	r3, [r0, #92]	@ movhi
	b	.L66
.L81:
	.align	2
.L80:
	.word	callbacks
	.word	cdc_ctrl_line_state
	.word	cb_ctx
	.word	cdc_config
	.size	cdc_control, .-cdc_control
	.section	.text.cdc_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cdc_init, %function
cdc_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r3, .L91
	ldr	r6, .L91+4
	str	r0, [r3]
	mov	r5, r0
	str	r1, [r6]
	bl	furi_hal_version_get_device_name_ptr
	mov	r4, r0
	cmp	r0, #0
	beq	.L89
	bl	strlen
	uxtb	r8, r0
.L83:
	add	r9, r8, #1
	lsl	r9, r9, #1
	mov	r0, r9
	bl	malloc
	movs	r3, #3
	strb	r3, [r0, #1]
	mov	r7, r0
	strb	r9, [r0]
	subs	r4, r4, #1
	mov	r3, r0
	add	r8, r0, r8, lsl #1
.L84:
	cmp	r3, r8
	bne	.L85
	bl	furi_hal_version_get_name_ptr
	mov	r4, r0
	cbz	r0, .L90
	bl	strlen
	uxtb	r8, r0
.L86:
	add	r9, r8, #6
	lsl	r9, r9, #1
	mov	r0, r9
	bl	malloc
	movs	r3, #3
	strb	r3, [r0, #1]
	ldr	r3, .L91+8
	strb	r9, [r0]
	ldr	r1, [r3]	@ unaligned
	str	r1, [r0, #2]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	ldrh	r3, [r3, #8]	@ unaligned
	str	r1, [r0, #6]	@ unaligned
	strh	r3, [r0, #10]	@ unaligned
	mov	r2, r0
	mov	r3, r4
	add	r1, r0, #10
	add	r8, r8, r4
.L87:
	cmp	r8, r3
	bne	.L88
	ldr	r3, [r6]
	str	r7, [r3, #24]
	str	r2, [r3, #28]
	ldr	r3, .L91+12
	str	r3, [r5, #12]
	ldr	r3, .L91+16
	str	r3, [r5, #4]
	ldr	r3, [r5]
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r3, [r3, #8]
	bx	r3
.L89:
	mov	r8, r0
	b	.L83
.L85:
	ldrb	r2, [r4, #1]!	@ zero_extendqisi2
	strh	r2, [r3, #2]!	@ movhi
	b	.L84
.L90:
	mov	r8, r0
	b	.L86
.L88:
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	strh	r0, [r1, #2]!	@ movhi
	b	.L87
.L92:
	.align	2
.L91:
	.word	usb_dev
	.word	cdc_if_cur
	.word	.LANCHOR0
	.word	cdc_ep_config
	.word	cdc_control
	.size	cdc_init, .-cdc_init
	.section	.text.usbd_ep_write.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_ep_write.isra.0, %function
usbd_ep_write.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	ldr	r2, [r4]
	ldr	r4, [r2, #28]
	mov	r2, r3
	mov	r3, r4
	ldr	r4, [sp], #4
	bx	r3
	.size	usbd_ep_write.isra.0, .-usbd_ep_write.isra.0
	.section	.text.usbd_ep_config.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_ep_config.isra.0, %function
usbd_ep_config.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	ldr	r2, [r4]
	ldr	r4, [r2, #16]
	mov	r2, r3
	mov	r3, r4
	ldr	r4, [sp], #4
	bx	r3
	.size	usbd_ep_config.isra.0, .-usbd_ep_config.isra.0
	.section	.text.cdc_ep_config,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cdc_ep_config, %function
cdc_ep_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, .L101
	ldr	r3, [r3]
	ldr	r3, [r3, #32]
	mov	r4, r0
	ldrb	r6, [r3, #4]	@ zero_extendqisi2
	mov	r5, r1
	cbz	r1, .L96
	cmp	r1, #1
	beq	.L97
	movs	r0, #0
.L98:
	pop	{r3, r4, r5, r6, r7, pc}
.L96:
	cmp	r6, #4
	bne	.L99
	movs	r1, #134
	bl	usbd_ep_deconfig
	movs	r1, #133
	mov	r0, r4
	bl	usbd_ep_deconfig
	mov	r1, r6
	mov	r0, r4
	bl	usbd_ep_deconfig
	strd	r5, r5, [r4, #68]
.L99:
	movs	r1, #131
	mov	r0, r4
	bl	usbd_ep_deconfig
	movs	r1, #130
	mov	r0, r4
	bl	usbd_ep_deconfig
	movs	r1, #1
	mov	r0, r4
	bl	usbd_ep_deconfig
	movs	r3, #0
	strd	r3, r3, [r4, #56]
.L100:
	movs	r0, #1
	b	.L98
.L97:
	movs	r3, #64
	movs	r2, #6
	bl	usbd_ep_config.isra.0
	movs	r3, #64
	movs	r2, #6
	movs	r1, #130
	mov	r0, r4
	bl	usbd_ep_config.isra.0
	movs	r3, #8
	movs	r2, #3
	movs	r1, #131
	mov	r0, r4
	bl	usbd_ep_config.isra.0
	ldr	r7, .L101+4
	ldr	r5, .L101+8
	str	r7, [r4, #56]
	movs	r3, #0
	str	r5, [r4, #60]
	mov	r2, r3
	movs	r1, #130
	mov	r0, r4
	bl	usbd_ep_write.isra.0
	cmp	r6, #4
	bne	.L100
	mov	r1, r6
	mov	r0, r4
	movs	r3, #64
	movs	r2, #6
	bl	usbd_ep_config.isra.0
	mov	r0, r4
	movs	r3, #64
	movs	r2, #6
	movs	r1, #133
	bl	usbd_ep_config.isra.0
	mov	r0, r4
	movs	r3, #8
	movs	r2, #3
	movs	r1, #134
	bl	usbd_ep_config.isra.0
	movs	r3, #0
	strd	r7, r5, [r4, #68]
	mov	r2, r3
	movs	r1, #133
	mov	r0, r4
	bl	usbd_ep_write.isra.0
	b	.L100
.L102:
	.align	2
.L101:
	.word	cdc_if_cur
	.word	cdc_rx_ep_callback
	.word	cdc_tx_ep_callback
	.size	cdc_ep_config, .-cdc_ep_config
	.section	.text.furi_hal_cdc_set_callbacks,"ax",%progbits
	.align	1
	.global	furi_hal_cdc_set_callbacks
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cdc_set_callbacks, %function
furi_hal_cdc_set_callbacks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	bls	.L104
	mov	ip, #2
	.syntax unified
	sukima620:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	ldr	r8, .L128+12
	ldr	r7, .L128
	ldr	r3, [r8, r0, lsl #2]
	cbz	r3, .L105
	ldr	r2, [r3, #8]
	cbz	r2, .L105
	ldr	r2, .L128+4
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L105
	ldr	r3, [r3, #8]
	ldr	r0, [r7, r0, lsl #2]
	movs	r1, #0
	blx	r3
.L105:
	str	r5, [r8, r4, lsl #2]
	str	r6, [r7, r4, lsl #2]
	cbz	r5, .L103
	ldr	r3, [r5, #8]
	cbz	r3, .L108
	ldr	r3, .L128+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L108
	ldr	r3, [r5, #8]
	movs	r1, #1
	mov	r0, r6
	blx	r3
.L108:
	ldr	r3, [r8, r4, lsl #2]
	ldr	r2, [r3, #12]
	cbz	r2, .L103
	ldr	r2, .L128+8
	ldr	r0, [r7, r4, lsl #2]
	ldrb	r1, [r2, r4]	@ zero_extendqisi2
	ldr	r3, [r3, #12]
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L103:
	pop	{r4, r5, r6, r7, r8, pc}
.L129:
	.align	2
.L128:
	.word	cb_ctx
	.word	connected
	.word	cdc_ctrl_line_state
	.word	callbacks
	.size	furi_hal_cdc_set_callbacks, .-furi_hal_cdc_set_callbacks
	.section	.text.furi_hal_cdc_get_port_settings,"ax",%progbits
	.align	1
	.global	furi_hal_cdc_get_port_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cdc_get_port_settings, %function
furi_hal_cdc_get_port_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r3, lr}
	bls	.L131
	mov	ip, #2
	.syntax unified
	sukima706:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L131:
	ldr	r3, .L132
	rsb	r0, r0, r0, lsl #3
	add	r0, r0, r3
	pop	{r3, pc}
.L133:
	.align	2
.L132:
	.word	cdc_config
	.size	furi_hal_cdc_get_port_settings, .-furi_hal_cdc_get_port_settings
	.section	.text.furi_hal_cdc_get_ctrl_line_state,"ax",%progbits
	.align	1
	.global	furi_hal_cdc_get_ctrl_line_state
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cdc_get_ctrl_line_state, %function
furi_hal_cdc_get_ctrl_line_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r3, lr}
	bls	.L135
	mov	ip, #2
	.syntax unified
	sukima737:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L135:
	ldr	r3, .L136
	ldrb	r0, [r3, r0]	@ zero_extendqisi2
	pop	{r3, pc}
.L137:
	.align	2
.L136:
	.word	cdc_ctrl_line_state
	.size	furi_hal_cdc_get_ctrl_line_state, .-furi_hal_cdc_get_ctrl_line_state
	.section	.text.furi_hal_cdc_send,"ax",%progbits
	.align	1
	.global	furi_hal_cdc_send
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cdc_send, %function
furi_hal_cdc_send:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r2
	cbnz	r0, .L139
	mov	r2, r1
	movs	r1, #130
.L141:
	ldr	r0, .L142
	pop	{r4, lr}
	ldr	r0, [r0]
	b	usbd_ep_write.isra.0
.L139:
	cmp	r0, #1
	bne	.L140
	mov	r2, r1
	movs	r1, #133
	b	.L141
.L140:
	mov	ip, #0
	.syntax unified
	sukima788:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L143:
	.align	2
.L142:
	.word	usb_dev
	.size	furi_hal_cdc_send, .-furi_hal_cdc_send
	.section	.text.furi_hal_cdc_receive,"ax",%progbits
	.align	1
	.global	furi_hal_cdc_receive
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_cdc_receive, %function
furi_hal_cdc_receive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L149
	cbnz	r0, .L145
	ldr	r3, [r3]
	ldr	r3, [r3]
	ldr	r3, [r3, #24]
	movs	r0, #1
.L148:
	blx	r3
	bic	r0, r0, r0, asr #31
	pop	{r3, pc}
.L145:
	cmp	r0, #1
	bne	.L147
	ldr	r3, [r3]
	ldr	r3, [r3]
	movs	r0, #4
	ldr	r3, [r3, #24]
	b	.L148
.L147:
	mov	ip, #0
	.syntax unified
	sukima834:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L150:
	.align	2
.L149:
	.word	usb_dev
	.size	furi_hal_cdc_receive, .-furi_hal_cdc_receive
	.global	usb_cdc_dual
	.section	.data.usb_cdc_dual,"aw"
	.align	2
	.type	usb_cdc_dual, %object
	.size	usb_cdc_dual, 36
usb_cdc_dual:
	.word	cdc_init
	.word	cdc_deinit
	.word	cdc_on_wakeup
	.word	cdc_on_suspend
	.word	cdc_device_desc
	.word	dev_manuf_desc
	.word	0
	.word	0
	.word	cdc_cfg_desc_dual
	.global	usb_cdc_single
	.section	.data.usb_cdc_single,"aw"
	.align	2
	.type	usb_cdc_single, %object
	.size	usb_cdc_single, 36
usb_cdc_single:
	.word	cdc_init
	.word	cdc_deinit
	.word	cdc_on_wakeup
	.word	cdc_on_suspend
	.word	cdc_device_desc
	.word	dev_manuf_desc
	.word	0
	.word	0
	.word	cdc_cfg_desc_single
	.section	.bss.cb_ctx,"aw",%nobits
	.align	2
	.type	cb_ctx, %object
	.size	cb_ctx, 8
cb_ctx:
	.space	8
	.section	.bss.callbacks,"aw",%nobits
	.align	2
	.type	callbacks, %object
	.size	callbacks, 8
callbacks:
	.space	8
	.section	.bss.connected,"aw",%nobits
	.type	connected, %object
	.size	connected, 1
connected:
	.space	1
	.section	.bss.cdc_if_cur,"aw",%nobits
	.align	2
	.type	cdc_if_cur, %object
	.size	cdc_if_cur, 4
cdc_if_cur:
	.space	4
	.section	.bss.usb_dev,"aw",%nobits
	.align	2
	.type	usb_dev, %object
	.size	usb_dev, 4
usb_dev:
	.space	4
	.section	.bss.cdc_ctrl_line_state,"aw",%nobits
	.type	cdc_ctrl_line_state, %object
	.size	cdc_ctrl_line_state, 2
cdc_ctrl_line_state:
	.space	2
	.section	.bss.cdc_config,"aw",%nobits
	.type	cdc_config, %object
	.size	cdc_config, 14
cdc_config:
	.space	14
	.section	.rodata.cdc_cfg_desc_dual,"a"
	.type	cdc_cfg_desc_dual, %object
	.size	cdc_cfg_desc_dual, 141
cdc_cfg_desc_dual:
	.byte	9
	.byte	2
	.2byte	141
	.byte	4
	.byte	1
	.byte	0
	.byte	-64
	.byte	-6
	.byte	8
	.byte	11
	.byte	0
	.byte	2
	.byte	2
	.byte	2
	.byte	0
	.byte	0
	.byte	9
	.byte	4
	.byte	0
	.byte	0
	.byte	1
	.byte	2
	.byte	2
	.byte	0
	.byte	0
	.byte	5
	.byte	36
	.byte	0
	.2byte	272
	.byte	5
	.byte	36
	.byte	1
	.byte	0
	.byte	1
	.byte	4
	.byte	36
	.byte	2
	.byte	0
	.byte	5
	.byte	36
	.byte	6
	.byte	0
	.byte	1
	.byte	7
	.byte	5
	.byte	-125
	.byte	3
	.2byte	8
	.byte	-1
	.byte	9
	.byte	4
	.byte	1
	.byte	0
	.byte	2
	.byte	10
	.byte	0
	.byte	0
	.byte	0
	.byte	7
	.byte	5
	.byte	1
	.byte	2
	.2byte	64
	.byte	1
	.byte	7
	.byte	5
	.byte	-126
	.byte	2
	.2byte	64
	.byte	1
	.byte	8
	.byte	11
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	0
	.byte	0
	.byte	9
	.byte	4
	.byte	2
	.byte	0
	.byte	1
	.byte	2
	.byte	2
	.byte	0
	.byte	0
	.byte	5
	.byte	36
	.byte	0
	.2byte	272
	.byte	5
	.byte	36
	.byte	1
	.byte	0
	.byte	3
	.byte	4
	.byte	36
	.byte	2
	.byte	0
	.byte	5
	.byte	36
	.byte	6
	.byte	2
	.byte	3
	.byte	7
	.byte	5
	.byte	-122
	.byte	3
	.2byte	8
	.byte	-1
	.byte	9
	.byte	4
	.byte	3
	.byte	0
	.byte	2
	.byte	10
	.byte	0
	.byte	0
	.byte	0
	.byte	7
	.byte	5
	.byte	4
	.byte	2
	.2byte	64
	.byte	1
	.byte	7
	.byte	5
	.byte	-123
	.byte	2
	.2byte	64
	.byte	1
	.section	.rodata.cdc_cfg_desc_single,"a"
	.type	cdc_cfg_desc_single, %object
	.size	cdc_cfg_desc_single, 75
cdc_cfg_desc_single:
	.byte	9
	.byte	2
	.2byte	75
	.byte	2
	.byte	1
	.byte	0
	.byte	-64
	.byte	-6
	.byte	8
	.byte	11
	.byte	0
	.byte	2
	.byte	2
	.byte	2
	.byte	0
	.byte	0
	.byte	9
	.byte	4
	.byte	0
	.byte	0
	.byte	1
	.byte	2
	.byte	2
	.byte	0
	.byte	0
	.byte	5
	.byte	36
	.byte	0
	.2byte	272
	.byte	5
	.byte	36
	.byte	1
	.byte	0
	.byte	1
	.byte	4
	.byte	36
	.byte	2
	.byte	0
	.byte	5
	.byte	36
	.byte	6
	.byte	0
	.byte	1
	.byte	7
	.byte	5
	.byte	-125
	.byte	3
	.2byte	8
	.byte	-1
	.byte	9
	.byte	4
	.byte	1
	.byte	0
	.byte	2
	.byte	10
	.byte	0
	.byte	0
	.byte	0
	.byte	7
	.byte	5
	.byte	1
	.byte	2
	.2byte	64
	.byte	1
	.byte	7
	.byte	5
	.byte	-126
	.byte	2
	.2byte	64
	.byte	1
	.section	.rodata.cdc_device_desc,"a"
	.type	cdc_device_desc, %object
	.size	cdc_device_desc, 18
cdc_device_desc:
	.byte	18
	.byte	1
	.2byte	512
	.byte	-17
	.byte	2
	.byte	1
	.byte	8
	.2byte	1155
	.2byte	22336
	.2byte	256
	.byte	1
	.byte	2
	.byte	3
	.byte	1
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
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC0:
	.ascii	"f\000l\000i\000p\000_\000\000"
