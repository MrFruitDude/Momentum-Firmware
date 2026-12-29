@ Main firmware build of lib/stm32wb_copro/wpan/interface/patterns/ble_thread/tl/shci_tl.c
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
	.file	"shci_tl.c"
	.text
	.section	.text.TlUserEvtReceived,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	TlUserEvtReceived, %function
TlUserEvtReceived:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L2
	mov	r1, r0
	mov	r0, r4
	bl	LST_insert_tail
	mov	r0, r4
	pop	{r4, lr}
	b	shci_notify_asynch_evt
.L3:
	.align	2
.L2:
	.word	SHciAsynchEventQueue
	.size	TlUserEvtReceived, .-TlUserEvtReceived
	.section	.text.Cmd_SetStatus.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	Cmd_SetStatus.constprop.0, %function
Cmd_SetStatus.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L6
	movs	r0, #1
	strb	r0, [r3]
	ldr	r3, .L6+4
	ldr	r3, [r3]
	cbz	r3, .L4
	bx	r3	@ indirect register sibling call
.L4:
	bx	lr
.L7:
	.align	2
.L6:
	.word	SHCICmdStatus
	.word	StatusNotCallBackFunction
	.size	Cmd_SetStatus.constprop.0, .-Cmd_SetStatus.constprop.0
	.section	.text.shci_init,"ax",%progbits
	.align	1
	.global	shci_init
	.syntax unified
	.thumb
	.thumb_func
	.type	shci_init, %function
shci_init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L13
	ldr	r3, .L13+4
	ldr	r2, [r1, #4]
	str	r0, [r5, #28]
	mov	r4, r1
	sub	sp, sp, #20
	mov	r0, r5
	str	r2, [r3]
	bl	shci_register_io_bus
	ldr	r3, .L13+8
	ldr	r4, [r4]
	ldr	r0, .L13+12
	str	r4, [r3]
	bl	LST_init_head
	bl	Cmd_SetStatus.constprop.0
	ldr	r3, .L13+16
	movs	r2, #1
	strb	r2, [r3]
	ldr	r3, [r5]
	cbz	r3, .L8
	ldr	r2, .L13+20
	str	r2, [sp, #4]
	ldr	r2, .L13+24
	str	r4, [sp, #12]
	str	r2, [sp, #8]
	add	r0, sp, #4
	blx	r3
.L8:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L14:
	.align	2
.L13:
	.word	shciContext
	.word	StatusNotCallBackFunction
	.word	pCmdBuffer
	.word	SHciAsynchEventQueue
	.word	SHCI_TL_UserEventFlow
	.word	TlCmdEvtReceived
	.word	TlUserEvtReceived
	.size	shci_init, .-shci_init
	.section	.text.shci_user_evt_proc,"ax",%progbits
	.align	1
	.global	shci_user_evt_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	shci_user_evt_proc, %function
shci_user_evt_proc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r0, .L28
	bl	LST_is_empty
	cbnz	r0, .L16
	ldr	r4, .L28+4
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L16
	ldr	r0, .L28
	add	r1, sp, #4
	bl	LST_remove_head
	ldr	r3, .L28+8
	ldr	r2, [r3, #28]
	movs	r3, #1
	cbz	r2, .L17
	ldr	r1, [sp, #4]
	strb	r3, [sp, #8]
	str	r1, [sp, #12]
	add	r0, sp, #8
	blx	r2
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	strb	r3, [r4]
	cbz	r3, .L27
.L18:
	ldr	r0, [sp, #4]
	bl	TL_MM_EvtDone
.L16:
	ldr	r0, .L28
	bl	LST_is_empty
	cbnz	r0, .L15
	ldr	r3, .L28+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L15
	ldr	r0, .L28
	bl	shci_notify_asynch_evt
.L15:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L17:
	strb	r3, [r4]
	b	.L18
.L27:
	ldr	r1, [sp, #4]
	ldr	r0, .L28
	bl	LST_insert_head
	b	.L16
.L29:
	.align	2
.L28:
	.word	SHciAsynchEventQueue
	.word	SHCI_TL_UserEventFlow
	.word	shciContext
	.size	shci_user_evt_proc, .-shci_user_evt_proc
	.section	.text.shci_resume_flow,"ax",%progbits
	.align	1
	.global	shci_resume_flow
	.syntax unified
	.thumb
	.thumb_func
	.type	shci_resume_flow, %function
shci_resume_flow:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L31
	ldr	r0, .L31+4
	movs	r2, #1
	strb	r2, [r3]
	b	shci_notify_asynch_evt
.L32:
	.align	2
.L31:
	.word	SHCI_TL_UserEventFlow
	.word	SHciAsynchEventQueue
	.size	shci_resume_flow, .-shci_resume_flow
	.section	.text.shci_cmd_resp_wait,"ax",%progbits
	.align	1
	.weak	shci_cmd_resp_wait
	.syntax unified
	.thumb
	.thumb_func
	.type	shci_cmd_resp_wait, %function
shci_cmd_resp_wait:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L36
.L34:
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L34
	bx	lr
.L37:
	.align	2
.L36:
	.word	CmdRspStatusFlag
	.size	shci_cmd_resp_wait, .-shci_cmd_resp_wait
	.section	.text.shci_send,"ax",%progbits
	.align	1
	.global	shci_send
	.syntax unified
	.thumb
	.thumb_func
	.type	shci_send, %function
shci_send:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r3
	ldr	r3, .L43
	ldr	r3, [r3]
	mov	r7, r0
	mov	r4, r1
	mov	r6, r2
	cbz	r3, .L39
	movs	r0, #0
	blx	r3
.L39:
	ldr	r8, .L43+16
	ldr	r3, .L43+4
	ldr	r0, [r8]
	mov	r9, #0
	strh	r7, [r0, #9]	@ unaligned
	strb	r4, [r0, #11]
	mov	r2, r4
	mov	r1, r6
	adds	r0, r0, #12
	strb	r9, [r3]
	bl	memcpy
	ldr	r3, .L43+8
	movs	r2, #1
	strb	r2, [r3]
	ldr	r3, .L43+12
	mov	r1, r9
	ldr	r3, [r3, #16]
	mov	r0, r9
	blx	r3
	movw	r0, #33000
	bl	shci_cmd_resp_wait
	ldr	r1, [r8]
	ldrb	r2, [r1, #2]	@ zero_extendqisi2
	add	r0, r5, #8
	adds	r2, r2, #3
	bl	memcpy
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	Cmd_SetStatus.constprop.0
.L44:
	.align	2
.L43:
	.word	StatusNotCallBackFunction
	.word	SHCICmdStatus
	.word	CmdRspStatusFlag
	.word	shciContext
	.word	pCmdBuffer
	.size	shci_send, .-shci_send
	.section	.text.shci_cmd_resp_release,"ax",%progbits
	.align	1
	.weak	shci_cmd_resp_release
	.syntax unified
	.thumb
	.thumb_func
	.type	shci_cmd_resp_release, %function
shci_cmd_resp_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L46
	movs	r2, #0
	strb	r2, [r3]
	bx	lr
.L47:
	.align	2
.L46:
	.word	CmdRspStatusFlag
	.size	shci_cmd_resp_release, .-shci_cmd_resp_release
	.section	.text.TlCmdEvtReceived,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	TlCmdEvtReceived, %function
TlCmdEvtReceived:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #0
	bl	shci_cmd_resp_release
	pop	{r3, pc}
	.size	TlCmdEvtReceived, .-TlCmdEvtReceived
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
	.section	.bss.shciContext,"aw",%nobits
	.align	2
	.type	shciContext, %object
	.size	shciContext, 32
shciContext:
	.space	32
	.global	SHCI_TL_UserEventFlow
	.section	SYSTEM_DRIVER_CONTEXT,"aw"
	.type	SHCI_TL_UserEventFlow, %object
	.size	SHCI_TL_UserEventFlow, 1
SHCI_TL_UserEventFlow:
	.space	1
	.align	2
	.type	pCmdBuffer, %object
	.size	pCmdBuffer, 4
pCmdBuffer:
	.space	4
	.type	SHCICmdStatus, %object
	.size	SHCICmdStatus, 1
SHCICmdStatus:
	.space	1
	.type	SHciAsynchEventQueue, %object
	.size	SHciAsynchEventQueue, 8
SHciAsynchEventQueue:
	.space	8
