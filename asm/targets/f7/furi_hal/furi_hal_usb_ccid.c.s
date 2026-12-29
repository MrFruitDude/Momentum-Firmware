@ Main firmware build of targets/f7/furi_hal/furi_hal_usb_ccid.c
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
	.file	"furi_hal_usb_ccid.c"
	.text
	.section	.text.ccid_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_deinit, %function
ccid_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L2
	ldr	r3, [r4]
	mov	r5, r0
	ldr	r0, [r3, #12]
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
	ldr	r3, [r4]
	ldr	r0, [r3, #12]
	bl	furi_thread_join
	ldr	r3, [r4]
	movs	r6, #0
	ldr	r0, [r3, #12]
	bl	furi_thread_free
	str	r6, [r5, #12]
	str	r6, [r5, #4]
	ldr	r5, .L2+4
	ldr	r0, [r5, #24]
	bl	free
	ldr	r0, [r5, #28]
	bl	free
	ldr	r0, [r4]
	bl	free
	str	r6, [r4]
	pop	{r4, r5, r6, pc}
.L3:
	.align	2
.L2:
	.word	furi_hal_usb_ccid
	.word	usb_ccid
	.size	ccid_deinit, .-ccid_deinit
	.section	.text.ccid_control,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_control, %function
ccid_control:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r1]	@ zero_extendqisi2
	and	r3, r3, #99
	cmp	r3, #33
	mov	r2, r0
	bne	.L7
	ldrh	r3, [r1, #4]
	bic	r3, r3, #2
	uxth	r0, r3
	cbnz	r0, .L7
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L5
	ldr	r3, .L9
	str	r3, [r2, #88]
	movs	r3, #4
	strh	r3, [r2, #92]	@ movhi
	movs	r0, #1
	bx	lr
.L7:
	movs	r0, #0
.L5:
	bx	lr
.L10:
	.align	2
.L9:
	.word	ccid_cfg_desc+28
	.size	ccid_control, .-ccid_control
	.section	.text.ccid_on_suspend.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_on_suspend.part.0, %function
ccid_on_suspend.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima92:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	ccid_on_suspend.part.0, .-ccid_on_suspend.part.0
	.thumb_set ccid_set_string_descr.part.0,ccid_on_suspend.part.0
	.thumb_set ccid_rx_ep_callback.part.0,ccid_on_suspend.part.0
	.thumb_set ccid_on_wakeup.part.0,ccid_on_suspend.part.0
	.section	.text.ccid_on_suspend,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_on_suspend, %function
ccid_on_suspend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L14
	ldr	r3, [r3]
	cbnz	r3, .L13
	bl	ccid_on_suspend.part.0
.L13:
	movs	r2, #0
	strb	r2, [r3]
	pop	{r3, pc}
.L15:
	.align	2
.L14:
	.word	furi_hal_usb_ccid
	.size	ccid_on_suspend, .-ccid_on_suspend
	.section	.text.ccid_on_wakeup,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_on_wakeup, %function
ccid_on_wakeup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L18
	ldr	r3, [r3]
	cbnz	r3, .L17
	bl	ccid_on_wakeup.part.0
.L17:
	movs	r2, #1
	strb	r2, [r3]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	furi_hal_usb_ccid
	.size	ccid_on_wakeup, .-ccid_on_wakeup
	.section	.text.ccid_rx_ep_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_rx_ep_callback, %function
ccid_rx_ep_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L22
	ldr	r3, [r3]
	cbnz	r3, .L21
	bl	ccid_rx_ep_callback.part.0
.L21:
	ldr	r0, [r3, #16]
	pop	{r3, lr}
	b	furi_semaphore_release
.L23:
	.align	2
.L22:
	.word	furi_hal_usb_ccid
	.size	ccid_rx_ep_callback, .-ccid_rx_ep_callback
	.section	.text.ccid_set_string_descr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_set_string_descr, %function
ccid_set_string_descr:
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
.L25:
	cmp	r2, r4
	bne	.L26
	pop	{r3, r4, r5, pc}
.L26:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	strh	r1, [r2, #2]!	@ movhi
	b	.L25
	.size	ccid_set_string_descr, .-ccid_set_string_descr
	.section	.text.ccid_tx_ep_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_tx_ep_callback, %function
ccid_tx_ep_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #5
	push	{r3, r4, r5, lr}
	bne	.L27
	ldr	r4, .L32
	ldr	r3, [r4]
	cbnz	r3, .L30
	mov	ip, #2
	.syntax unified
	sukima224:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldr	r2, [r3, #20]
	ldrh	r1, [r3, #24]
	ldr	r2, [r2]
	add	r1, r1, #294
	ldr	r5, [r2, #24]
	add	r1, r1, r3
	movs	r2, #64
	movs	r0, #1
	blx	r5
	cmp	r0, #0
	ble	.L27
	ldr	r3, [r4]
	ldrh	r2, [r3, #24]
	add	r0, r0, r2
	strh	r0, [r3, #24]	@ movhi
	ldr	r0, [r3, #12]
	bl	furi_thread_get_id
	pop	{r3, r4, r5, lr}
	movs	r1, #2
	b	furi_thread_flags_set
.L27:
	pop	{r3, r4, r5, pc}
.L33:
	.align	2
.L32:
	.word	furi_hal_usb_ccid
	.size	ccid_tx_ep_callback, .-ccid_tx_ep_callback
	.section	.rodata.ccid_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"CcidWorker\000"
	.section	.text.ccid_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_init, %function
ccid_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r9, .L46+20
	ldr	r8, [r9]
	mov	r6, r0
	mov	r4, r2
	cmp	r8, #0
	beq	.L35
	mov	ip, #2
	.syntax unified
	sukima279:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	mov	r0, #564
	bl	malloc
	movs	r1, #1
	mov	r5, r0
	str	r0, [r9]
	str	r6, [r0, #20]
	mov	r0, r1
	bl	furi_semaphore_alloc
	ldr	r7, .L46
	str	r0, [r5, #16]
	ldr	r5, [r7, #16]
	movs	r3, #52
	strb	r8, [r5, #14]
	strb	r8, [r5, #15]
	strd	r8, r8, [r7, #20]
	strb	r3, [r5, #8]
	movs	r3, #18
	strb	r3, [r5, #9]
	mvn	r3, #50
	strb	r3, [r5, #10]
	mvn	r3, #84
	strb	r3, [r5, #11]
	cbz	r4, .L37
	ldrh	r3, [r4]
	strh	r3, [r5, #8]	@ unaligned
	ldrh	r3, [r4, #2]
	strh	r3, [r5, #10]	@ unaligned
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cbz	r3, .L38
	adds	r0, r4, #4
	bl	ccid_set_string_descr
	movs	r3, #1
	str	r0, [r7, #20]
	strb	r3, [r5, #14]
.L38:
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	cbz	r3, .L37
	add	r0, r4, #36
	bl	ccid_set_string_descr
	movs	r3, #2
	str	r0, [r7, #24]
	strb	r3, [r5, #15]
.L37:
	ldr	r3, .L46+4
	str	r3, [r6, #12]
	ldr	r3, .L46+8
	str	r3, [r6, #4]
	ldr	r3, [r6]
	movs	r0, #1
	ldr	r3, [r3, #8]
	blx	r3
	ldr	r5, [r9]
	ldr	r2, .L46+12
	ldr	r0, .L46+16
	movs	r3, #0
	strh	r3, [r5, #24]	@ movhi
	mov	r1, #2048
	mov	r3, r4
	bl	furi_thread_alloc_ex
	ldr	r3, [r9]
	str	r0, [r5, #12]
	ldr	r0, [r3, #12]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	furi_thread_start
.L47:
	.align	2
.L46:
	.word	usb_ccid
	.word	ccid_ep_config
	.word	ccid_control
	.word	ccid_worker
	.word	.LC0
	.word	furi_hal_usb_ccid
	.size	ccid_init, .-ccid_init
	.section	.text.ccid_ep_config,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_ep_config, %function
ccid_ep_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	cbz	r1, .L49
	cmp	r1, #1
	beq	.L50
	movs	r0, #0
.L51:
	pop	{r3, r4, r5, pc}
.L49:
	ldr	r3, [r0]
	movs	r0, #130
	ldr	r3, [r3, #20]
	blx	r3
	ldr	r3, [r5]
	movs	r0, #1
	ldr	r3, [r3, #20]
	blx	r3
	mov	r3, r4
.L52:
	strd	r3, r4, [r5, #56]
	movs	r0, #1
	b	.L51
.L50:
	ldr	r3, [r0]
	movs	r2, #64
	ldr	r3, [r3, #16]
	movs	r1, #2
	movs	r0, #130
	blx	r3
	ldr	r3, [r5]
	mov	r0, r4
	ldr	r3, [r3, #16]
	ldr	r4, .L53
	movs	r2, #64
	movs	r1, #2
	blx	r3
	ldr	r3, .L53+4
	b	.L52
.L54:
	.align	2
.L53:
	.word	ccid_rx_ep_callback
	.word	ccid_tx_ep_callback
	.size	ccid_ep_config, .-ccid_ep_config
	.section	.text.CALLBACK_CCID_GetSlotStatus,"ax",%progbits
	.align	1
	.global	CALLBACK_CCID_GetSlotStatus
	.syntax unified
	.thumb
	.thumb_func
	.type	CALLBACK_CCID_GetSlotStatus, %function
CALLBACK_CCID_GetSlotStatus:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r2, .L56
.L60:
	mov	ip, #2
	.syntax unified
	sukima449:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldr	r3, .L61
	ldr	r4, [r3]
	cmp	r4, #0
	beq	.L60
	movs	r3, #129
	strb	r3, [r2]
	movs	r3, #0
	strb	r0, [r2, #5]
	strb	r1, [r2, #6]
	strb	r3, [r2, #9]
	strb	r3, [r2, #1]
	strb	r3, [r2, #2]
	strb	r3, [r2, #3]
	strb	r3, [r2, #4]
	cbnz	r0, .L58
	strb	r0, [r2, #8]
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	eor	r3, r3, #1
	lsls	r3, r3, #1
	uxtb	r3, r3
.L59:
	strb	r3, [r2, #7]
	pop	{r4, pc}
.L58:
	movs	r3, #5
	strb	r3, [r2, #8]
	movs	r3, #66
	b	.L59
.L62:
	.align	2
.L61:
	.word	furi_hal_usb_ccid
	.size	CALLBACK_CCID_GetSlotStatus, .-CALLBACK_CCID_GetSlotStatus
	.section	.text.CALLBACK_CCID_SetParametersT0,"ax",%progbits
	.align	1
	.global	CALLBACK_CCID_SetParametersT0
	.syntax unified
	.thumb
	.thumb_func
	.type	CALLBACK_CCID_SetParametersT0, %function
CALLBACK_CCID_SetParametersT0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L64
.L72:
	mov	ip, #2
	.syntax unified
	sukima507:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	cmp	r1, #0
	beq	.L72
	ldr	r3, .L73
	ldr	r4, [r3]
	cmp	r4, #0
	beq	.L72
	ldrb	r2, [r0, #7]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L72
	movs	r3, #130
	strb	r3, [r1]
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	strb	r3, [r1, #5]
	ldrb	r0, [r0, #6]	@ zero_extendqisi2
	strb	r0, [r1, #6]
	movs	r0, #8
	strb	r0, [r1, #1]
	strb	r2, [r1, #2]
	strb	r2, [r1, #3]
	strb	r2, [r1, #4]
	cbnz	r3, .L68
	strb	r3, [r1, #8]
	ldrb	r2, [r4, #1]	@ zero_extendqisi2
	cbz	r2, .L70
	strb	r3, [r1, #9]
.L69:
	strb	r3, [r1, #7]
	pop	{r4, pc}
.L68:
	movs	r3, #5
	strb	r3, [r1, #8]
	movs	r3, #66
	b	.L69
.L70:
	movs	r3, #2
	b	.L69
.L74:
	.align	2
.L73:
	.word	furi_hal_usb_ccid
	.size	CALLBACK_CCID_SetParametersT0, .-CALLBACK_CCID_SetParametersT0
	.section	.text.CALLBACK_CCID_IccPowerOn,"ax",%progbits
	.align	1
	.global	CALLBACK_CCID_IccPowerOn
	.syntax unified
	.thumb
	.thumb_func
	.type	CALLBACK_CCID_IccPowerOn, %function
CALLBACK_CCID_IccPowerOn:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r2
	cbnz	r2, .L76
.L82:
	mov	ip, #2
	.syntax unified
	sukima581:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L76:
	ldr	r3, .L83
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L82
	movs	r2, #128
	strb	r2, [r4]
	movs	r2, #0
	strb	r2, [r4, #1]
	strb	r2, [r4, #2]
	strb	r2, [r4, #3]
	strb	r2, [r4, #4]
	strb	r0, [r4, #5]
	strb	r1, [r4, #6]
	cbnz	r0, .L78
	strb	r0, [r4, #8]
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	cbz	r2, .L80
	ldr	r2, [r3, #4]
	cbz	r2, .L81
	ldr	r6, [r2]
	ldr	r2, [r3, #8]
	adds	r1, r4, #1
	add	r0, r4, #10
	blx	r6
.L79:
	strb	r5, [r4, #7]
	pop	{r4, r5, r6, pc}
.L78:
	movs	r3, #5
	strb	r3, [r4, #8]
	movs	r5, #66
	b	.L79
.L80:
	movs	r5, #2
	b	.L79
.L81:
	movs	r5, #1
	b	.L79
.L84:
	.align	2
.L83:
	.word	furi_hal_usb_ccid
	.size	CALLBACK_CCID_IccPowerOn, .-CALLBACK_CCID_IccPowerOn
	.section	.text.CALLBACK_CCID_XfrBlock,"ax",%progbits
	.align	1
	.global	CALLBACK_CCID_XfrBlock
	.syntax unified
	.thumb
	.thumb_func
	.type	CALLBACK_CCID_XfrBlock, %function
CALLBACK_CCID_XfrBlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	cbnz	r0, .L86
.L94:
	mov	ip, #2
	.syntax unified
	sukima660:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
	cmp	r1, #0
	beq	.L94
	ldr	r3, .L95
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L94
	movs	r2, #128
	strb	r2, [r1]
	ldrb	r5, [r0, #5]	@ zero_extendqisi2
	strb	r5, [r1, #5]
	ldrb	r2, [r0, #6]	@ zero_extendqisi2
	strb	r2, [r1, #6]
	movs	r2, #0
	strb	r2, [r1, #9]
	cbnz	r5, .L89
	strb	r5, [r1, #8]
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	cbz	r2, .L91
	ldr	r2, [r3, #4]
	cbz	r2, .L92
	ldr	r3, [r3, #8]
	str	r3, [sp]
	ldr	r6, [r2, #4]
	adds	r3, r1, #1
	add	r2, r1, #10
	adds	r0, r0, #10
	ldr	r1, [r0, #-9]	@ unaligned
	blx	r6
.L90:
	strb	r5, [r4, #7]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L89:
	movs	r3, #5
	strb	r3, [r1, #8]
	movs	r5, #66
	b	.L90
.L91:
	movs	r5, #2
	b	.L90
.L92:
	movs	r5, #1
	b	.L90
.L96:
	.align	2
.L95:
	.word	furi_hal_usb_ccid
	.size	CALLBACK_CCID_XfrBlock, .-CALLBACK_CCID_XfrBlock
	.section	.text.furi_hal_usb_ccid_insert_smartcard,"ax",%progbits
	.align	1
	.global	furi_hal_usb_ccid_insert_smartcard
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_ccid_insert_smartcard, %function
furi_hal_usb_ccid_insert_smartcard:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L99
	ldr	r3, [r3]
	cbnz	r3, .L98
	mov	ip, #2
	.syntax unified
	sukima749:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L98:
	movs	r2, #1
	strb	r2, [r3, #1]
	pop	{r3, pc}
.L100:
	.align	2
.L99:
	.word	furi_hal_usb_ccid
	.size	furi_hal_usb_ccid_insert_smartcard, .-furi_hal_usb_ccid_insert_smartcard
	.section	.text.furi_hal_usb_ccid_remove_smartcard,"ax",%progbits
	.align	1
	.global	furi_hal_usb_ccid_remove_smartcard
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_ccid_remove_smartcard, %function
furi_hal_usb_ccid_remove_smartcard:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L103
	ldr	r3, [r3]
	cbnz	r3, .L102
	mov	ip, #2
	.syntax unified
	sukima777:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L102:
	movs	r2, #0
	strb	r2, [r3, #1]
	pop	{r3, pc}
.L104:
	.align	2
.L103:
	.word	furi_hal_usb_ccid
	.size	furi_hal_usb_ccid_remove_smartcard, .-furi_hal_usb_ccid_remove_smartcard
	.section	.text.furi_hal_usb_ccid_set_callbacks,"ax",%progbits
	.align	1
	.global	furi_hal_usb_ccid_set_callbacks
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_ccid_set_callbacks, %function
furi_hal_usb_ccid_set_callbacks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L107
	ldr	r3, [r3]
	cbnz	r3, .L106
	mov	ip, #2
	.syntax unified
	sukima805:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L106:
	strd	r0, r1, [r3, #4]
	pop	{r3, pc}
.L108:
	.align	2
.L107:
	.word	furi_hal_usb_ccid
	.size	furi_hal_usb_ccid_set_callbacks, .-furi_hal_usb_ccid_set_callbacks
	.section	.text.ccid_send_packet,"ax",%progbits
	.align	1
	.global	ccid_send_packet
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_send_packet, %function
ccid_send_packet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L122
	ldr	r3, [r6]
	mov	r4, r0
	mov	r5, r1
	cbnz	r3, .L110
.L121:
	mov	ip, #2
	.syntax unified
	sukima835:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L110:
	ldr	r0, [r3, #16]
	cbz	r0, .L109
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L109
	mov	r1, #-1
	bl	furi_semaphore_acquire
	cmp	r0, #0
	bne	.L121
	ldr	r3, [r6]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbz	r2, .L109
	ldr	r3, [r3, #20]
	ldr	r3, [r3]
	mov	r2, r5
	mov	r1, r4
	ldr	r3, [r3, #28]
	pop	{r4, r5, r6, lr}
	movs	r0, #130
	bx	r3
.L109:
	pop	{r4, r5, r6, pc}
.L123:
	.align	2
.L122:
	.word	furi_hal_usb_ccid
	.size	ccid_send_packet, .-ccid_send_packet
	.section	.text.ccid_send_response,"ax",%progbits
	.align	1
	.global	ccid_send_response
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_send_response, %function
ccid_send_response:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	mov	r6, r1
	adds	r7, r0, r1
.L125:
	cmp	r6, #63
	sub	r0, r7, r6
	bhi	.L126
	mvn	r3, #63
	lsrs	r1, r4, #6
	mla	r1, r3, r1, r4
	ands	r4, r4, r3
	adds	r0, r5, r4
	uxtb	r1, r1
	pop	{r3, r4, r5, r6, r7, lr}
	b	ccid_send_packet
.L126:
	movs	r1, #64
	bl	ccid_send_packet
	subs	r6, r6, #64
	b	.L125
	.size	ccid_send_response, .-ccid_send_response
	.section	.text.ccid_worker,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ccid_worker, %function
ccid_worker:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, .L142
	movs	r6, #0
.L128:
	ldr	r3, [r5]
	cbnz	r3, .L129
	mov	ip, #2
	.syntax unified
	sukima931:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L129:
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #3
	bl	furi_thread_flags_wait
	mov	r3, r0
	ands	r0, r0, #2
	beq	.L130
	ldr	r4, [r5]
	ldrb	r3, [r4, #294]	@ zero_extendqisi2
	cmp	r3, #98
	add	r0, r4, #294
	bne	.L131
	ldrb	r1, [r4, #300]	@ zero_extendqisi2
	ldrb	r0, [r4, #299]	@ zero_extendqisi2
	add	r2, r4, #26
	bl	CALLBACK_CCID_IccPowerOn
	ldr	r1, [r4, #27]	@ unaligned
	ldr	r0, [r5]
	adds	r1, r1, #10
	adds	r0, r0, #26
.L141:
	bl	ccid_send_response
	ldr	r3, [r5]
	strh	r6, [r3, #24]	@ movhi
	b	.L128
.L131:
	cmp	r3, #101
	beq	.L136
	bhi	.L134
	cmp	r3, #97
	beq	.L135
	cmp	r3, #99
	bne	.L128
.L136:
	add	r7, r4, #26
	ldrb	r1, [r4, #300]	@ zero_extendqisi2
	ldrb	r0, [r4, #299]	@ zero_extendqisi2
	mov	r2, r7
	bl	CALLBACK_CCID_GetSlotStatus
	movs	r1, #10
	mov	r0, r7
	b	.L141
.L134:
	cmp	r3, #111
	bne	.L128
	ldr	r3, [r4, #295]	@ unaligned
	ldrh	r2, [r4, #24]
	adds	r3, r3, #10
	cmp	r2, r3
	bcc	.L128
	add	r1, r4, #26
	bl	CALLBACK_CCID_XfrBlock
	ldr	r1, [r4, #27]	@ unaligned
	ldr	r0, [r5]
	adds	r1, r1, #10
	adds	r0, r0, #26
	bl	ccid_send_response
	ldr	r3, [r5]
	movs	r2, #0
	strh	r2, [r3, #24]	@ movhi
	b	.L128
.L135:
	adds	r4, r4, #26
	mov	r1, r4
	bl	CALLBACK_CCID_SetParametersT0
	movs	r1, #15
	mov	r0, r4
	b	.L141
.L130:
	lsls	r3, r3, #31
	bpl	.L128
	pop	{r3, r4, r5, r6, r7, pc}
.L143:
	.align	2
.L142:
	.word	furi_hal_usb_ccid
	.size	ccid_worker, .-ccid_worker
	.section	.bss.furi_hal_usb_ccid,"aw",%nobits
	.align	2
	.type	furi_hal_usb_ccid, %object
	.size	furi_hal_usb_ccid, 4
furi_hal_usb_ccid:
	.space	4
	.global	usb_ccid
	.section	.data.usb_ccid,"aw"
	.align	2
	.type	usb_ccid, %object
	.size	usb_ccid, 36
usb_ccid:
	.word	ccid_init
	.word	ccid_deinit
	.word	ccid_on_wakeup
	.word	ccid_on_suspend
	.word	ccid_device_desc
	.word	0
	.word	0
	.word	0
	.word	ccid_cfg_desc
	.section	.rodata.ccid_cfg_desc,"a"
	.type	ccid_cfg_desc, %object
	.size	ccid_cfg_desc, 86
ccid_cfg_desc:
	.byte	9
	.byte	2
	.2byte	86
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
	.byte	11
	.byte	0
	.byte	0
	.byte	0
	.byte	54
	.byte	33
	.2byte	272
	.byte	0
	.byte	0
	.4byte	1
	.4byte	16000
	.4byte	16000
	.byte	0
	.4byte	307200
	.4byte	307200
	.byte	0
	.4byte	2038
	.4byte	0
	.4byte	0
	.4byte	131086
	.4byte	3072
	.byte	-1
	.byte	-1
	.2byte	0
	.byte	0
	.byte	1
	.byte	7
	.byte	5
	.byte	-126
	.byte	2
	.2byte	64
	.byte	5
	.byte	7
	.byte	5
	.byte	1
	.byte	2
	.2byte	64
	.byte	5
	.section	.data.ccid_device_desc,"aw"
	.type	ccid_device_desc, %object
	.size	ccid_device_desc, 18
ccid_device_desc:
	.byte	18
	.byte	1
	.2byte	512
	.byte	0
	.byte	0
	.byte	0
	.byte	8
	.2byte	4660
	.2byte	-21555
	.2byte	256
	.byte	1
	.byte	2
	.byte	3
	.byte	1
@ The same code is also used as:
	.global	folded_targets_f7_furi_hal_furi_hal_usb_ccid_c_ccid_set_string_descr
	.thumb_set	folded_targets_f7_furi_hal_furi_hal_usb_ccid_c_ccid_set_string_descr, ccid_set_string_descr
