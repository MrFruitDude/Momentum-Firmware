@ Main firmware build of lib/libusb_stm32/src/usbd_core.c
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
	.file	"usbd_core.c"
	.text
	.section	.text.usbd_set_address,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_set_address, %function
usbd_set_address:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0]
	mov	r5, r1
	ldr	r3, [r3, #12]
	mov	r4, r0
	ldrb	r0, [r1, #2]	@ zero_extendqisi2
	blx	r3
	ldrh	r3, [r5, #2]
	cmp	r3, #0
	ite	eq
	moveq	r3, #2
	movne	r3, #3
	strb	r3, [r4, #98]
	pop	{r3, r4, r5, pc}
	.size	usbd_set_address, .-usbd_set_address
	.section	.text.usbd_stall_pid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_stall_pid, %function
usbd_stall_pid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0]
	mov	r4, r0
	mov	r5, r1
	ldr	r3, [r3, #32]
	movs	r1, #1
	and	r0, r5, #127
	blx	r3
	ldr	r3, [r4]
	movs	r1, #1
	ldr	r3, [r3, #32]
	orr	r0, r5, #128
	blx	r3
	movs	r3, #0
	strb	r3, [r4, #99]
	pop	{r3, r4, r5, pc}
	.size	usbd_stall_pid, .-usbd_stall_pid
	.section	.text.usbd_process_evt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_process_evt, %function
usbd_process_evt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	cbz	r1, .L6
	subs	r3, r1, #4
	cmp	r3, #2
	bls	.L13
.L7:
	add	r3, r4, r5, lsl #2
	ldr	r3, [r3, #20]
	cbz	r3, .L5
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L6:
	movs	r3, #2
	strb	r3, [r0, #98]
	ldr	r3, [r0]
	strb	r1, [r0, #99]
	strb	r1, [r0, #97]
	ldrb	r2, [r0, #96]	@ zero_extendqisi2
	ldr	r3, [r3, #16]
	mov	r0, r1
	blx	r3
	ldr	r3, .L14
	str	r3, [r4, #52]
	ldr	r3, [r4]
	mov	r0, r5
	ldr	r3, [r3, #12]
	blx	r3
	b	.L7
.L13:
	and	r3, r2, #7
	add	r3, r0, r3, lsl #2
	ldr	r3, [r3, #52]
	cmp	r3, #0
	beq	.L7
	blx	r3
	b	.L7
.L5:
	pop	{r4, r5, r6, pc}
.L15:
	.align	2
.L14:
	.word	usbd_process_ep0
	.size	usbd_process_evt, .-usbd_process_evt
	.section	.text.usbd_process_callback.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_process_callback.constprop.0, %function
usbd_process_callback.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L16
	ldr	r1, [r0, #84]
	blx	r3
	movs	r3, #0
	str	r3, [r4, #8]
.L16:
	pop	{r4, pc}
	.size	usbd_process_callback.constprop.0, .-usbd_process_callback.constprop.0
	.section	.text.usbd_process_eptx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_process_eptx, %function
usbd_process_eptx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldrb	r3, [r0, #99]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r4, r0
	mov	r6, r1
	beq	.L22
	bhi	.L23
	subs	r3, r3, #2
	cmp	r3, #1
	bls	.L33
.L21:
	pop	{r3, r4, r5, r6, r7, pc}
.L23:
	cmp	r3, #5
	bne	.L21
	movs	r3, #0
	strb	r3, [r0, #99]
	pop	{r3, r4, r5, r6, r7, lr}
	b	usbd_process_callback.constprop.0
.L33:
	ldrh	r5, [r0, #92]
	ldrb	r3, [r0, #96]	@ zero_extendqisi2
	ldr	r1, [r0, #88]
	cmp	r5, r3
	it	cs
	movcs	r5, r3
	ldr	r3, [r0]
	uxth	r7, r5
	ldr	r3, [r3, #28]
	mov	r2, r7
	mov	r0, r6
	blx	r3
	ldr	r3, [r4, #88]
	add	r3, r3, r5
	str	r3, [r4, #88]
	ldrh	r3, [r4, #92]
	subs	r2, r3, r7
	uxth	r2, r2
	strh	r2, [r4, #92]	@ movhi
	cmp	r2, #0
	bne	.L21
	ldrb	r3, [r4, #99]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L29
	ldrb	r3, [r4, #96]	@ zero_extendqisi2
	cmp	r5, r3
	beq	.L21
.L29:
	movs	r3, #4
.L34:
	strb	r3, [r4, #99]
	b	.L21
.L22:
	movs	r3, #6
	b	.L34
	.size	usbd_process_eptx, .-usbd_process_eptx
	.section	.text.usbd_process_ep0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_process_ep0, %function
usbd_process_ep0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #5
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r2
	beq	.L36
	cmp	r1, #6
	beq	.L37
	cmp	r1, #4
	bne	.L35
	mov	r1, r2
	b	.L89
.L37:
	movs	r3, #0
	strb	r3, [r0, #99]
	str	r3, [r0, #8]
.L36:
	ldrb	r3, [r4, #99]	@ zero_extendqisi2
	ldr	r5, [r4, #84]
	cmp	r3, #1
	beq	.L40
	cmp	r3, #6
	beq	.L41
	cbnz	r3, .L42
	ldr	r3, [r4]
	ldrh	r2, [r4, #94]
	ldr	r3, [r3, #24]
	mov	r1, r5
	mov	r0, r6
	blx	r3
	cmp	r0, #8
	beq	.L43
.L42:
	mov	r1, r6
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	usbd_stall_pid
.L43:
	add	r3, r5, #8
	str	r3, [r4, #88]
	ldrh	r3, [r5, #6]
	strh	r3, [r4, #92]	@ movhi
	ldrsb	r1, [r5]
	ldrh	r2, [r4, #94]
	cmp	r1, #0
	blt	.L44
	cbz	r3, .L44
	cmp	r3, r2
	bhi	.L42
	movs	r3, #1
.L88:
	strb	r3, [r4, #99]
	b	.L35
.L40:
	ldr	r3, [r4]
	ldrh	r2, [r4, #92]
	ldr	r3, [r3, #24]
	ldr	r1, [r4, #88]
	mov	r0, r6
	blx	r3
	ldrh	r3, [r4, #92]
	uxth	r2, r0
	cmp	r2, r3
	bhi	.L42
	beq	.L44
	subs	r3, r3, r2
	strh	r3, [r4, #92]	@ movhi
	ldr	r3, [r4, #88]
	uxtah	r0, r3, r0
	str	r0, [r4, #88]
.L35:
	pop	{r3, r4, r5, r6, r7, pc}
.L41:
	ldr	r3, [r4]
	movs	r2, #0
	ldr	r3, [r3, #24]
	mov	r0, r6
	mov	r1, r2
	blx	r3
	movs	r3, #0
	strb	r3, [r4, #99]
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	usbd_process_callback.constprop.0
.L44:
	ldrh	r3, [r4, #94]
	strh	r3, [r4, #92]	@ movhi
	ldr	r3, [r4, #4]
	add	r7, r5, #8
	str	r7, [r4, #88]
	cbnz	r3, .L46
.L52:
	ldrb	r3, [r5]	@ zero_extendqisi2
	and	r3, r3, #99
	cmp	r3, #1
	beq	.L47
	cmp	r3, #2
	beq	.L48
	cmp	r3, #0
	bne	.L42
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
	cmp	r3, #9
	bhi	.L42
	adr	r2, .L54
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L54:
	.word	.L58+1
	.word	.L42+1
	.word	.L42+1
	.word	.L42+1
	.word	.L42+1
	.word	.L57+1
	.word	.L56+1
	.word	.L42+1
	.word	.L55+1
	.word	.L53+1
	.p2align 1
.L46:
	add	r2, r4, #8
	mov	r1, r5
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	beq	.L52
.L51:
	cmp	r0, #1
	beq	.L59
	cmp	r0, #2
	bne	.L42
.L68:
	movs	r3, #5
	b	.L88
.L55:
	ldrb	r3, [r4, #97]	@ zero_extendqisi2
	strb	r3, [r5, #8]
.L59:
	ldrsb	r3, [r5]
	cmp	r3, #0
	orr	r0, r6, #128
	bge	.L69
	ldrh	r3, [r5, #6]
	ldrh	r2, [r4, #92]
	cmp	r2, r3
	itet	cs
	strhcs	r3, [r4, #92]	@ movhi
	movcc	r3, #3
	movcs	r3, #2
	mov	r1, r0
	strb	r3, [r4, #99]
	mov	r0, r4
.L89:
	pop	{r3, r4, r5, r6, r7, lr}
	b	usbd_process_eptx
.L56:
	ldrh	r2, [r5, #2]
	movw	r3, #1022
	cmp	r2, r3
	bne	.L60
	ldr	r3, [r4]
	mov	r0, r7
	ldr	r3, [r3, #48]
	blx	r3
	strh	r0, [r4, #92]	@ movhi
	b	.L59
.L60:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	beq	.L42
	add	r2, r4, #92
	add	r1, r4, #88
	mov	r0, r5
	blx	r3
	b	.L51
.L58:
	movs	r3, #0
.L86:
	strh	r3, [r5, #8]	@ movhi
	b	.L59
.L57:
	ldr	r3, [r4]
	ldr	r3, [r3]
	blx	r3
	lsls	r3, r0, #31
	bpl	.L62
	mov	r1, r5
	mov	r0, r4
	bl	usbd_set_address
	b	.L59
.L62:
	ldr	r3, .L90
	str	r3, [r4, #8]
	b	.L59
.L53:
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L42
	ldrb	r7, [r5, #2]	@ zero_extendqisi2
	mov	r0, r4
	mov	r1, r7
	blx	r3
	cmp	r0, #1
	bne	.L42
	cmp	r7, #0
	ite	eq
	moveq	r3, #3
	movne	r3, #4
	strb	r7, [r4, #97]
	strb	r3, [r4, #98]
	b	.L59
.L47:
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L42
	b	.L86
.L48:
	ldrb	r7, [r5, #1]	@ zero_extendqisi2
	cmp	r7, #1
	beq	.L65
	cmp	r7, #3
	beq	.L66
	cmp	r7, #0
	bne	.L42
	ldr	r3, [r4]
	ldrb	r0, [r5, #4]	@ zero_extendqisi2
	ldr	r3, [r3, #36]
	blx	r3
	strb	r7, [r5, #9]
	strb	r0, [r5, #8]
	b	.L59
.L66:
	ldr	r3, [r4]
	ldr	r3, [r3, #32]
	movs	r1, #1
.L87:
	ldrb	r0, [r5, #4]	@ zero_extendqisi2
	blx	r3
	b	.L59
.L65:
	ldr	r3, [r4]
	movs	r1, #0
	ldr	r3, [r3, #32]
	b	.L87
.L69:
	ldr	r3, [r4]
	movs	r2, #0
	ldr	r3, [r3, #28]
	mov	r1, r2
	blx	r3
	b	.L68
.L91:
	.align	2
.L90:
	.word	usbd_set_address
	.size	usbd_process_ep0, .-usbd_process_ep0
	.section	.text.usbd_poll,"ax",%progbits
	.align	1
	.global	usbd_poll
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_poll, %function
usbd_poll:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r1, .L93
	ldr	r3, [r3, #40]
	bx	r3	@ indirect register sibling call
.L94:
	.align	2
.L93:
	.word	usbd_process_evt
	.size	usbd_poll, .-usbd_poll
