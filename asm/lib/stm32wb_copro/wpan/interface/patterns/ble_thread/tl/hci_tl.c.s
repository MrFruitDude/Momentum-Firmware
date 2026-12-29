@ Main firmware build of lib/stm32wb_copro/wpan/interface/patterns/ble_thread/tl/hci_tl.c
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
	.file	"hci_tl.c"
	.text
	.section	.text.hci_init,"ax",%progbits
	.align	1
	.global	hci_init
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_init, %function
hci_init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L6
	ldr	r3, .L6+4
	ldr	r2, [r1, #4]
	str	r0, [r5, #28]
	mov	r4, r1
	sub	sp, sp, #20
	mov	r0, r5
	str	r2, [r3]
	bl	hci_register_io_bus
	ldr	r0, .L6+8
	ldr	r4, [r4]
	bl	LST_init_head
	ldr	r3, .L6+12
	ldr	r0, .L6+16
	str	r4, [r3]
	bl	LST_init_head
	ldr	r3, .L6+20
	movs	r2, #1
	strb	r2, [r3]
	ldr	r3, [r5]
	cbz	r3, .L1
	ldr	r2, .L6+24
	str	r4, [sp, #8]
	str	r2, [sp]
	mov	r0, sp
	blx	r3
.L1:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L7:
	.align	2
.L6:
	.word	hciContext
	.word	StatusNotCallBackFunction
	.word	HciCmdEventQueue
	.word	pCmdBuffer
	.word	HciAsynchEventQueue
	.word	UserEventFlow
	.word	TlEvtReceived
	.size	hci_init, .-hci_init
	.section	.text.hci_user_evt_proc,"ax",%progbits
	.align	1
	.global	hci_user_evt_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_user_evt_proc, %function
hci_user_evt_proc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r0, .L21
	bl	LST_is_empty
	cbnz	r0, .L9
	ldr	r4, .L21+4
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L9
	ldr	r0, .L21
	add	r1, sp, #4
	bl	LST_remove_head
	ldr	r3, .L21+8
	ldr	r2, [r3, #28]
	movs	r3, #1
	cbz	r2, .L10
	ldr	r1, [sp, #4]
	strb	r3, [sp, #8]
	str	r1, [sp, #12]
	add	r0, sp, #8
	blx	r2
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	strb	r3, [r4]
	cbz	r3, .L20
.L11:
	ldr	r0, [sp, #4]
	bl	TL_MM_EvtDone
.L9:
	ldr	r0, .L21
	bl	LST_is_empty
	cbnz	r0, .L8
	ldr	r3, .L21+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L8
	ldr	r0, .L21
	bl	hci_notify_asynch_evt
.L8:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L10:
	strb	r3, [r4]
	b	.L11
.L20:
	ldr	r1, [sp, #4]
	ldr	r0, .L21
	bl	LST_insert_head
	b	.L9
.L22:
	.align	2
.L21:
	.word	HciAsynchEventQueue
	.word	UserEventFlow
	.word	hciContext
	.size	hci_user_evt_proc, .-hci_user_evt_proc
	.section	.text.hci_resume_flow,"ax",%progbits
	.align	1
	.global	hci_resume_flow
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_resume_flow, %function
hci_resume_flow:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L24
	ldr	r0, .L24+4
	movs	r2, #1
	strb	r2, [r3]
	b	hci_notify_asynch_evt
.L25:
	.align	2
.L24:
	.word	UserEventFlow
	.word	HciAsynchEventQueue
	.size	hci_resume_flow, .-hci_resume_flow
	.section	.text.hci_cmd_resp_wait,"ax",%progbits
	.align	1
	.weak	hci_cmd_resp_wait
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_cmd_resp_wait, %function
hci_cmd_resp_wait:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L29
.L27:
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L27
	bx	lr
.L30:
	.align	2
.L29:
	.word	CmdRspStatusFlag
	.size	hci_cmd_resp_wait, .-hci_cmd_resp_wait
	.section	.text.hci_send_req,"ax",%progbits
	.align	1
	.global	hci_send_req
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_send_req, %function
hci_send_req:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldr	r6, .L55
	ldr	r3, [r6]
	mov	r4, r0
	cbz	r3, .L32
	movs	r0, #0
	blx	r3
.L32:
	ldrh	r3, [r4, #2]
	ldrh	r2, [r4]
	ldr	r0, .L55+4
	ldr	r9, .L55+16
	ldr	r0, [r0]
	ubfx	r3, r3, #0, #10
	orr	r3, r3, r2, lsl #10
	ldr	r2, .L55+8
	movs	r1, #1
	strb	r1, [r2]
	ldrd	r1, r2, [r4, #8]
	adds	r0, r0, #12
	strh	r3, [r0, #-3]	@ unaligned
	strb	r2, [r0, #-1]
	uxtb	r2, r2
	uxth	r8, r3
	bl	memcpy
	ldr	r3, .L55+12
	movs	r1, #0
	ldr	r3, [r3, #16]
	mov	r0, r1
	blx	r3
.L41:
	movw	r0, #33000
	bl	hci_cmd_resp_wait
	movs	r7, #0
.L33:
	mov	r0, r9
	bl	LST_is_empty
	cbz	r0, .L40
	cmp	r7, #0
	beq	.L41
	ldr	r3, [r6]
	cbz	r3, .L42
	movs	r0, #1
	blx	r3
.L42:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L40:
	add	r1, sp, #4
	mov	r0, r9
	bl	LST_remove_head
	ldr	r5, [sp, #4]
	ldrb	r3, [r5, #9]	@ zero_extendqisi2
	cmp	r3, #15
	bne	.L34
	ldrh	r3, [r5, #13]	@ unaligned
	cmp	r3, r8
	ittt	eq
	ldreq	r3, [r4, #16]
	ldrbeq	r2, [r5, #11]	@ zero_extendqisi2
	strbeq	r2, [r3]
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
.L54:
	cmp	r3, #0
	beq	.L33
	movs	r7, #1
	b	.L33
.L34:
	ldrh	r3, [r5, #12]	@ unaligned
	cmp	r3, r8
	bne	.L38
	ldrb	r2, [r5, #10]	@ zero_extendqisi2
	ldr	r3, [r4, #20]
	ldr	r0, [r4, #16]
	subs	r2, r2, #3
	uxtb	r2, r2
	cmp	r2, r3
	it	ge
	movge	r2, r3
	str	r2, [r4, #20]
	add	r1, r5, #14
	bl	memcpy
.L38:
	ldrb	r3, [r5, #11]	@ zero_extendqisi2
	b	.L54
.L56:
	.align	2
.L55:
	.word	StatusNotCallBackFunction
	.word	pCmdBuffer
	.word	CmdRspStatusFlag
	.word	hciContext
	.word	HciCmdEventQueue
	.size	hci_send_req, .-hci_send_req
	.section	.text.hci_cmd_resp_release,"ax",%progbits
	.align	1
	.weak	hci_cmd_resp_release
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_cmd_resp_release, %function
hci_cmd_resp_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L58
	movs	r2, #0
	strb	r2, [r3]
	bx	lr
.L59:
	.align	2
.L58:
	.word	CmdRspStatusFlag
	.size	hci_cmd_resp_release, .-hci_cmd_resp_release
	.section	.text.TlEvtReceived,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	TlEvtReceived, %function
TlEvtReceived:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldrb	r3, [r0, #9]	@ zero_extendqisi2
	subs	r3, r3, #14
	cmp	r3, #1
	mov	r1, r0
	bhi	.L61
	ldr	r0, .L64
	bl	LST_insert_tail
	movs	r0, #0
	bl	hci_cmd_resp_release
	pop	{r3, pc}
.L61:
	ldr	r0, .L64+4
	bl	LST_insert_tail
	pop	{r3, lr}
	ldr	r0, .L64+4
	b	hci_notify_asynch_evt
.L65:
	.align	2
.L64:
	.word	HciCmdEventQueue
	.word	HciAsynchEventQueue
	.size	TlEvtReceived, .-TlEvtReceived
	.section	.bss.CmdRspStatusFlag,"aw",%nobits
	.type	CmdRspStatusFlag, %object
	.size	CmdRspStatusFlag, 1
CmdRspStatusFlag:
	.space	1
	.section	.bss.StatusNotCallBackFunction,"aw",%nobits
	.align	2
	.type	StatusNotCallBackFunction, %object
	.size	StatusNotCallBackFunction, 4
StatusNotCallBackFunction:
	.space	4
	.section	.bss.HciCmdEventQueue,"aw",%nobits
	.type	HciCmdEventQueue, %object
	.size	HciCmdEventQueue, 8
HciCmdEventQueue:
	.space	8
	.section	.bss.hciContext,"aw",%nobits
	.align	2
	.type	hciContext, %object
	.size	hciContext, 32
hciContext:
	.space	32
	.global	UserEventFlow
	.section	BLE_DRIVER_CONTEXT,"aw"
	.type	UserEventFlow, %object
	.size	UserEventFlow, 1
UserEventFlow:
	.space	1
	.align	2
	.type	pCmdBuffer, %object
	.size	pCmdBuffer, 4
pCmdBuffer:
	.space	4
	.type	HciAsynchEventQueue, %object
	.size	HciAsynchEventQueue, 8
HciAsynchEventQueue:
	.space	8
	.type	hci_timer_id, %object
	.size	hci_timer_id, 1
hci_timer_id:
	.space	1
