@ Main firmware build of lib/stm32wb_copro/wpan/interface/patterns/ble_thread/tl/tl_mbox.c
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
	.file	"tl_mbox.c"
	.text
	.section	.text.SendFreeBuf,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	SendFreeBuf, %function
SendFreeBuf:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, .L4
	ldr	r5, .L4+4
.L2:
	ldr	r0, .L4
	bl	LST_is_empty
	cbz	r0, .L3
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L3:
	add	r1, sp, #4
	mov	r0, r4
	bl	LST_remove_head
	ldr	r3, [r5, #16]
	ldr	r1, [sp, #4]
	ldr	r0, [r3, #16]
	bl	LST_insert_tail
	b	.L2
.L5:
	.align	2
.L4:
	.word	LocalFreeBufQueue
	.word	TL_RefTable
	.size	SendFreeBuf, .-SendFreeBuf
	.section	.text.TL_Enable,"ax",%progbits
	.align	1
	.global	TL_Enable
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_Enable, %function
TL_Enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	HW_IPCC_Enable
	.size	TL_Enable, .-TL_Enable
	.section	.text.TL_Init,"ax",%progbits
	.align	1
	.global	TL_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_Init, %function
TL_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L8
	ldr	r2, .L8+4
	str	r2, [r3]
	ldr	r2, .L8+8
	str	r2, [r3, #4]
	ldr	r2, .L8+12
	str	r2, [r3, #8]
	ldr	r2, .L8+16
	str	r2, [r3, #32]
	ldr	r2, .L8+20
	str	r2, [r3, #36]
	ldr	r2, .L8+24
	str	r2, [r3, #12]
	ldr	r2, .L8+28
	str	r2, [r3, #16]
	ldr	r2, .L8+32
	str	r2, [r3, #20]
	ldr	r2, .L8+36
	str	r2, [r3, #24]
	ldr	r2, .L8+40
	str	r2, [r3, #28]
	b	HW_IPCC_Init
.L9:
	.align	2
.L8:
	.word	TL_RefTable
	.word	TL_DeviceInfoTable
	.word	TL_BleTable
	.word	TL_ThreadTable
	.word	TL_LldTestsTable
	.word	TL_BleLldTable
	.word	TL_SysTable
	.word	TL_MemManagerTable
	.word	TL_TracesTable
	.word	TL_Mac_802_15_4_Table
	.word	TL_Zigbee_Table
	.size	TL_Init, .-TL_Init
	.section	.text.TL_BLE_Init,"ax",%progbits
	.align	1
	.global	TL_BLE_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_BLE_Init, %function
TL_BLE_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L11
	mov	r4, r0
	mov	r0, r5
	bl	LST_init_head
	ldr	r3, .L11+4
	ldr	r2, [r4, #8]
	ldr	r3, [r3, #4]
	str	r2, [r3]
	ldr	r2, [r4, #12]
	str	r2, [r3, #12]
	ldr	r2, .L11+8
	strd	r2, r5, [r3, #4]
	bl	HW_IPCC_BLE_Init
	ldr	r3, .L11+12
	ldr	r2, [r4]
	str	r2, [r3]
	ldr	r3, .L11+16
	ldr	r2, [r4, #4]
	str	r2, [r3]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L12:
	.align	2
.L11:
	.word	EvtQueue
	.word	TL_RefTable
	.word	CsBuffer
	.word	BLE_IoBusEvtCallBackFunction
	.word	BLE_IoBusAclDataTxAck
	.size	TL_BLE_Init, .-TL_BLE_Init
	.section	.text.TL_BLE_SendCmd,"ax",%progbits
	.align	1
	.global	TL_BLE_SendCmd
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_BLE_SendCmd, %function
TL_BLE_SendCmd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L14
	ldr	r2, [r3, #4]
	ldr	r3, [r3, #4]
	ldr	r2, [r2]
	movs	r1, #1
	strb	r1, [r2, #8]
	bl	HW_IPCC_BLE_SendCmd
	movs	r0, #0
	pop	{r3, pc}
.L15:
	.align	2
.L14:
	.word	TL_RefTable
	.size	TL_BLE_SendCmd, .-TL_BLE_SendCmd
	.section	.text.HW_IPCC_BLE_RxEvtNot,"ax",%progbits
	.align	1
	.global	HW_IPCC_BLE_RxEvtNot
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_BLE_RxEvtNot, %function
HW_IPCC_BLE_RxEvtNot:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, .L19
	ldr	r5, .L19+4
.L17:
	ldr	r0, .L19
	bl	LST_is_empty
	cbz	r0, .L18
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L18:
	mov	r0, r4
	add	r1, sp, #4
	bl	LST_remove_head
	ldr	r3, [r5]
	ldr	r0, [sp, #4]
	blx	r3
	b	.L17
.L20:
	.align	2
.L19:
	.word	EvtQueue
	.word	BLE_IoBusEvtCallBackFunction
	.size	HW_IPCC_BLE_RxEvtNot, .-HW_IPCC_BLE_RxEvtNot
	.section	.text.TL_BLE_SendAclData,"ax",%progbits
	.align	1
	.global	TL_BLE_SendAclData
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_BLE_SendAclData, %function
TL_BLE_SendAclData:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L22
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #12]
	movs	r2, #2
	strb	r2, [r3, #8]
	bl	HW_IPCC_BLE_SendAclData
	movs	r0, #0
	pop	{r3, pc}
.L23:
	.align	2
.L22:
	.word	TL_RefTable
	.size	TL_BLE_SendAclData, .-TL_BLE_SendAclData
	.section	.text.HW_IPCC_BLE_AclDataAckNot,"ax",%progbits
	.align	1
	.global	HW_IPCC_BLE_AclDataAckNot
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_BLE_AclDataAckNot, %function
HW_IPCC_BLE_AclDataAckNot:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L25
	ldr	r3, [r3]
	bx	r3	@ indirect register sibling call
.L26:
	.align	2
.L25:
	.word	BLE_IoBusAclDataTxAck
	.size	HW_IPCC_BLE_AclDataAckNot, .-HW_IPCC_BLE_AclDataAckNot
	.section	.text.TL_SYS_Init,"ax",%progbits
	.align	1
	.global	TL_SYS_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_SYS_Init, %function
TL_SYS_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L28
	mov	r4, r0
	mov	r0, r5
	bl	LST_init_head
	ldr	r3, .L28+4
	ldr	r2, [r4, #8]
	ldr	r3, [r3, #12]
	strd	r2, r5, [r3]
	bl	HW_IPCC_SYS_Init
	ldr	r3, .L28+8
	ldr	r2, [r4]
	str	r2, [r3]
	ldr	r3, .L28+12
	ldr	r2, [r4, #4]
	str	r2, [r3]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L29:
	.align	2
.L28:
	.word	SystemEvtQueue
	.word	TL_RefTable
	.word	SYS_CMD_IoBusCallBackFunction
	.word	SYS_EVT_IoBusCallBackFunction
	.size	TL_SYS_Init, .-TL_SYS_Init
	.section	.text.TL_SYS_SendCmd,"ax",%progbits
	.align	1
	.global	TL_SYS_SendCmd
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_SYS_SendCmd, %function
TL_SYS_SendCmd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L31
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #12]
	ldr	r2, [r2]
	movs	r1, #16
	strb	r1, [r2, #8]
	bl	HW_IPCC_SYS_SendCmd
	movs	r0, #0
	pop	{r3, pc}
.L32:
	.align	2
.L31:
	.word	TL_RefTable
	.size	TL_SYS_SendCmd, .-TL_SYS_SendCmd
	.section	.text.HW_IPCC_SYS_CmdEvtNot,"ax",%progbits
	.align	1
	.global	HW_IPCC_SYS_CmdEvtNot
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_SYS_CmdEvtNot, %function
HW_IPCC_SYS_CmdEvtNot:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L34
	ldr	r2, [r3, #12]
	ldr	r2, [r3, #12]
	ldr	r3, .L34+4
	ldr	r0, [r2]
	ldr	r3, [r3]
	bx	r3	@ indirect register sibling call
.L35:
	.align	2
.L34:
	.word	TL_RefTable
	.word	SYS_CMD_IoBusCallBackFunction
	.size	HW_IPCC_SYS_CmdEvtNot, .-HW_IPCC_SYS_CmdEvtNot
	.section	.text.HW_IPCC_SYS_EvtNot,"ax",%progbits
	.align	1
	.global	HW_IPCC_SYS_EvtNot
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_SYS_EvtNot, %function
HW_IPCC_SYS_EvtNot:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, .L39
	ldr	r5, .L39+4
.L37:
	ldr	r0, .L39
	bl	LST_is_empty
	cbz	r0, .L38
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L38:
	mov	r0, r4
	add	r1, sp, #4
	bl	LST_remove_head
	ldr	r3, [r5]
	ldr	r0, [sp, #4]
	blx	r3
	b	.L37
.L40:
	.align	2
.L39:
	.word	SystemEvtQueue
	.word	SYS_EVT_IoBusCallBackFunction
	.size	HW_IPCC_SYS_EvtNot, .-HW_IPCC_SYS_EvtNot
	.section	.text.TL_MM_Init,"ax",%progbits
	.align	1
	.global	TL_MM_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_MM_Init, %function
TL_MM_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L42
	mov	r4, r0
	mov	r0, r5
	bl	LST_init_head
	ldr	r0, .L42+4
	bl	LST_init_head
	ldr	r3, .L42+8
	ldr	r2, [r4, #8]
	ldr	r3, [r3, #16]
	str	r2, [r3, #8]
	ldr	r2, [r4, #12]
	strd	r2, r5, [r3, #12]
	ldr	r2, [r4]
	str	r2, [r3]
	ldr	r2, [r4, #4]
	str	r2, [r3, #4]
	ldr	r2, [r4, #16]
	str	r2, [r3, #20]
	ldr	r2, [r4, #20]
	str	r2, [r3, #24]
	pop	{r3, r4, r5, pc}
.L43:
	.align	2
.L42:
	.word	FreeBufQueue
	.word	LocalFreeBufQueue
	.word	TL_RefTable
	.size	TL_MM_Init, .-TL_MM_Init
	.section	.text.TL_MM_EvtDone,"ax",%progbits
	.align	1
	.global	TL_MM_EvtDone
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_MM_EvtDone, %function
TL_MM_EvtDone:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r1, r0
	ldr	r0, .L45
	bl	LST_insert_tail
	pop	{r3, lr}
	ldr	r0, .L45+4
	b	HW_IPCC_MM_SendFreeBuf
.L46:
	.align	2
.L45:
	.word	LocalFreeBufQueue
	.word	SendFreeBuf
	.size	TL_MM_EvtDone, .-TL_MM_EvtDone
	.section	.text.TL_TRACES_Init,"ax",%progbits
	.align	1
	.global	TL_TRACES_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_TRACES_Init, %function
TL_TRACES_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L48
	mov	r0, r4
	bl	LST_init_head
	ldr	r3, .L48+4
	ldr	r3, [r3, #20]
	str	r4, [r3]
	pop	{r4, lr}
	b	HW_IPCC_TRACES_Init
.L49:
	.align	2
.L48:
	.word	TracesEvtQueue
	.word	TL_RefTable
	.size	TL_TRACES_Init, .-TL_TRACES_Init
	.section	.text.TL_TRACES_EvtReceived,"ax",%progbits
	.align	1
	.weak	TL_TRACES_EvtReceived
	.syntax unified
	.thumb
	.thumb_func
	.type	TL_TRACES_EvtReceived, %function
TL_TRACES_EvtReceived:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	TL_TRACES_EvtReceived, .-TL_TRACES_EvtReceived
	.section	.text.HW_IPCC_TRACES_EvtNot,"ax",%progbits
	.align	1
	.global	HW_IPCC_TRACES_EvtNot
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_TRACES_EvtNot, %function
HW_IPCC_TRACES_EvtNot:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L54
.L52:
	ldr	r0, .L54
	bl	LST_is_empty
	cbz	r0, .L53
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L53:
	mov	r0, r4
	add	r1, sp, #4
	bl	LST_remove_head
	ldr	r0, [sp, #4]
	bl	TL_TRACES_EvtReceived
	b	.L52
.L55:
	.align	2
.L54:
	.word	TracesEvtQueue
	.size	HW_IPCC_TRACES_EvtNot, .-HW_IPCC_TRACES_EvtNot
	.section	.bss.SYS_EVT_IoBusCallBackFunction,"aw",%nobits
	.align	2
	.type	SYS_EVT_IoBusCallBackFunction, %object
	.size	SYS_EVT_IoBusCallBackFunction, 4
SYS_EVT_IoBusCallBackFunction:
	.space	4
	.section	.bss.SYS_CMD_IoBusCallBackFunction,"aw",%nobits
	.align	2
	.type	SYS_CMD_IoBusCallBackFunction, %object
	.size	SYS_CMD_IoBusCallBackFunction, 4
SYS_CMD_IoBusCallBackFunction:
	.space	4
	.section	.bss.BLE_IoBusAclDataTxAck,"aw",%nobits
	.align	2
	.type	BLE_IoBusAclDataTxAck, %object
	.size	BLE_IoBusAclDataTxAck, 4
BLE_IoBusAclDataTxAck:
	.space	4
	.section	.bss.BLE_IoBusEvtCallBackFunction,"aw",%nobits
	.align	2
	.type	BLE_IoBusEvtCallBackFunction, %object
	.size	BLE_IoBusEvtCallBackFunction, 4
BLE_IoBusEvtCallBackFunction:
	.space	4
	.section	.bss.LocalFreeBufQueue,"aw",%nobits
	.type	LocalFreeBufQueue, %object
	.size	LocalFreeBufQueue, 8
LocalFreeBufQueue:
	.space	8
	.section	MB_MEM1,"aw"
	.align	2
	.type	SystemEvtQueue, %object
	.size	SystemEvtQueue, 8
SystemEvtQueue:
	.space	8
	.align	2
	.type	EvtQueue, %object
	.size	EvtQueue, 8
EvtQueue:
	.space	8
	.section	MB_MEM2,"aw"
	.align	2
	.type	CsBuffer, %object
	.size	CsBuffer, 15
CsBuffer:
	.space	15
	.section	MB_MEM1
	.align	2
	.type	TracesEvtQueue, %object
	.size	TracesEvtQueue, 8
TracesEvtQueue:
	.space	8
	.align	2
	.type	FreeBufQueue, %object
	.size	FreeBufQueue, 8
FreeBufQueue:
	.space	8
	.align	2
	.type	TL_Zigbee_Table, %object
	.size	TL_Zigbee_Table, 12
TL_Zigbee_Table:
	.space	12
	.align	2
	.type	TL_Mac_802_15_4_Table, %object
	.size	TL_Mac_802_15_4_Table, 12
TL_Mac_802_15_4_Table:
	.space	12
	.align	2
	.type	TL_TracesTable, %object
	.size	TL_TracesTable, 4
TL_TracesTable:
	.space	4
	.align	2
	.type	TL_MemManagerTable, %object
	.size	TL_MemManagerTable, 28
TL_MemManagerTable:
	.space	28
	.align	2
	.type	TL_SysTable, %object
	.size	TL_SysTable, 8
TL_SysTable:
	.space	8
	.align	2
	.type	TL_BleLldTable, %object
	.size	TL_BleLldTable, 8
TL_BleLldTable:
	.space	8
	.align	2
	.type	TL_LldTestsTable, %object
	.size	TL_LldTestsTable, 8
TL_LldTestsTable:
	.space	8
	.align	2
	.type	TL_ThreadTable, %object
	.size	TL_ThreadTable, 16
TL_ThreadTable:
	.space	16
	.align	2
	.type	TL_BleTable, %object
	.size	TL_BleTable, 16
TL_BleTable:
	.space	16
	.align	2
	.type	TL_DeviceInfoTable, %object
	.size	TL_DeviceInfoTable, 32
TL_DeviceInfoTable:
	.space	32
	.section	MAPPING_TABLE,"aw"
	.align	2
	.type	TL_RefTable, %object
	.size	TL_RefTable, 40
TL_RefTable:
	.space	40
