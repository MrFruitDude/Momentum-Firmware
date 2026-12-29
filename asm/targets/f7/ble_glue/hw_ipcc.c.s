@ Main firmware build of targets/f7/ble_glue/hw_ipcc.c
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
	.file	"hw_ipcc.c"
	.text
	.section	.text.HW_IPCC_SYS_CmdEvtHandler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_SYS_CmdEvtHandler, %function
HW_IPCC_SYS_CmdEvtHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L2
	ldr	r3, [r2, #4]
	orr	r3, r3, #131072
	str	r3, [r2, #4]
	b	HW_IPCC_SYS_CmdEvtNot
.L3:
	.align	2
.L2:
	.word	1476398080
	.size	HW_IPCC_SYS_CmdEvtHandler, .-HW_IPCC_SYS_CmdEvtHandler
	.section	.text.NVIC_EncodePriority.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	NVIC_EncodePriority.constprop.0, %function
NVIC_EncodePriority.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	and	r0, r0, #7
	rsb	r2, r0, #7
	adds	r3, r0, #4
	cmp	r2, #4
	it	cs
	movcs	r2, #4
	cmp	r3, #6
	mov	r3, #-1
	lsl	r3, r3, r2
	mvn	r3, r3
	ite	hi
	subhi	r0, r0, #3
	movls	r0, #0
	and	r3, r3, #6
	lsl	r0, r3, r0
	bx	lr
	.size	NVIC_EncodePriority.constprop.0, .-NVIC_EncodePriority.constprop.0
	.section	.text.HW_IPCC_Rx_Handler,"ax",%progbits
	.align	1
	.global	HW_IPCC_Rx_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_Rx_Handler, %function
HW_IPCC_Rx_Handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L21
	ldr	r3, [r4, #28]
	lsls	r2, r3, #30
	bpl	.L8
	ldr	r3, [r4, #4]
	lsls	r3, r3, #30
	bmi	.L8
	bl	HW_IPCC_SYS_EvtNot
	movs	r3, #2
.L20:
	str	r3, [r4, #8]
.L7:
	pop	{r4, pc}
.L8:
	ldr	r3, [r4, #28]
	lsls	r0, r3, #31
	bpl	.L10
	ldr	r3, [r4, #4]
	lsls	r1, r3, #31
	bmi	.L10
	bl	HW_IPCC_BLE_RxEvtNot
	movs	r3, #1
	b	.L20
.L10:
	ldr	r4, .L21
	ldr	r3, [r4, #28]
	lsls	r2, r3, #28
	bpl	.L7
	ldr	r3, [r4, #4]
	lsls	r3, r3, #28
	bmi	.L7
	bl	HW_IPCC_TRACES_EvtNot
	movs	r3, #8
	b	.L20
.L22:
	.align	2
.L21:
	.word	1476398080
	.size	HW_IPCC_Rx_Handler, .-HW_IPCC_Rx_Handler
	.section	.text.HW_IPCC_Tx_Handler,"ax",%progbits
	.align	1
	.global	HW_IPCC_Tx_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_Tx_Handler, %function
HW_IPCC_Tx_Handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L32
	ldr	r2, [r3, #12]
	lsls	r0, r2, #30
	push	{r4, lr}
	bmi	.L24
	ldr	r2, [r3, #4]
	lsls	r1, r2, #14
	bmi	.L24
.L26:
	pop	{r4, lr}
	b	HW_IPCC_SYS_CmdEvtHandler
.L24:
	ldr	r2, [r3, #12]
	lsls	r2, r2, #30
	bmi	.L25
	ldr	r3, [r3, #4]
	lsls	r4, r3, #14
	bpl	.L26
.L25:
	ldr	r4, .L32
	ldr	r3, [r4, #12]
	lsls	r0, r3, #28
	bmi	.L27
	ldr	r3, [r4, #4]
	lsls	r1, r3, #12
	bmi	.L27
	ldr	r3, [r4, #4]
	orr	r3, r3, #524288
	str	r3, [r4, #4]
	ldr	r3, .L32+4
	ldr	r3, [r3]
	blx	r3
	mov	r3, #524288
	str	r3, [r4, #8]
.L23:
	pop	{r4, pc}
.L27:
	ldr	r3, [r4, #12]
	lsls	r2, r3, #26
	bmi	.L23
	ldr	r3, [r4, #4]
	lsls	r3, r3, #10
	bmi	.L23
	ldr	r3, [r4, #4]
	orr	r3, r3, #2097152
	str	r3, [r4, #4]
	pop	{r4, lr}
	b	HW_IPCC_BLE_AclDataAckNot
.L33:
	.align	2
.L32:
	.word	1476398080
	.word	FreeBufCb
	.size	HW_IPCC_Tx_Handler, .-HW_IPCC_Tx_Handler
	.section	.text.HW_IPCC_Enable,"ax",%progbits
	.align	1
	.global	HW_IPCC_Enable
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_Enable, %function
HW_IPCC_Enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L35
	ldr	r2, [r3, #212]
	orr	r2, r2, #512
	str	r2, [r3, #212]
	ldr	r2, [r3, #32]
	orr	r2, r2, #512
	str	r2, [r3, #32]
	.syntax unified
	sev
	wfe
	.thumb
	.syntax unified
	ldr	r2, .L35+4
	ldr	r3, [r2, #12]
	orr	r3, r3, #32768
	str	r3, [r2, #12]
	bx	lr
.L36:
	.align	2
.L35:
	.word	1476397056
	.word	1476396032
	.size	HW_IPCC_Enable, .-HW_IPCC_Enable
	.section	.text.HW_IPCC_Init,"ax",%progbits
	.align	1
	.global	HW_IPCC_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_Init, %function
HW_IPCC_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L38
	ldr	r1, .L38+4
	ldr	r2, [r3]
	orr	r2, r2, #1
	push	{r4, lr}
	str	r2, [r3]
	ldr	r2, [r3]
	ldr	r4, .L38+8
	orr	r2, r2, #65536
	str	r2, [r3]
	ldr	r0, [r4, #12]
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #812]
	mov	r3, #4096
	str	r3, [r1, #4]
	ldr	r0, [r4, #12]
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #813]
	mov	r3, #8192
	str	r3, [r1, #4]
	pop	{r4, pc}
.L39:
	.align	2
.L38:
	.word	1476398080
	.word	-536813312
	.word	-536810240
	.size	HW_IPCC_Init, .-HW_IPCC_Init
	.section	.text.HW_IPCC_BLE_Init,"ax",%progbits
	.align	1
	.global	HW_IPCC_BLE_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_BLE_Init, %function
HW_IPCC_BLE_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L41
	ldr	r3, [r2, #4]
	bic	r3, r3, #1
	str	r3, [r2, #4]
	bx	lr
.L42:
	.align	2
.L41:
	.word	1476398080
	.size	HW_IPCC_BLE_Init, .-HW_IPCC_BLE_Init
	.section	.text.HW_IPCC_BLE_SendCmd,"ax",%progbits
	.align	1
	.global	HW_IPCC_BLE_SendCmd
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_BLE_SendCmd, %function
HW_IPCC_BLE_SendCmd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L44
	mov	r2, #65536
	str	r2, [r3, #8]
	bx	lr
.L45:
	.align	2
.L44:
	.word	1476398080
	.size	HW_IPCC_BLE_SendCmd, .-HW_IPCC_BLE_SendCmd
	.section	.text.HW_IPCC_BLE_SendAclData,"ax",%progbits
	.align	1
	.global	HW_IPCC_BLE_SendAclData
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_BLE_SendAclData, %function
HW_IPCC_BLE_SendAclData:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L47
	mov	r2, #2097152
	str	r2, [r3, #8]
	ldr	r2, [r3, #4]
	bic	r2, r2, #2097152
	str	r2, [r3, #4]
	bx	lr
.L48:
	.align	2
.L47:
	.word	1476398080
	.size	HW_IPCC_BLE_SendAclData, .-HW_IPCC_BLE_SendAclData
	.section	.text.HW_IPCC_SYS_Init,"ax",%progbits
	.align	1
	.global	HW_IPCC_SYS_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_SYS_Init, %function
HW_IPCC_SYS_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L50
	ldr	r3, [r2, #4]
	bic	r3, r3, #2
	str	r3, [r2, #4]
	bx	lr
.L51:
	.align	2
.L50:
	.word	1476398080
	.size	HW_IPCC_SYS_Init, .-HW_IPCC_SYS_Init
	.section	.rodata.HW_IPCC_SYS_SendCmd.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"HW_IPCC_SYS_SendCmd timeout\000"
	.section	.text.HW_IPCC_SYS_SendCmd,"ax",%progbits
	.align	1
	.global	HW_IPCC_SYS_SendCmd
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_SYS_SendCmd, %function
HW_IPCC_SYS_SendCmd:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, .L56
	ldr	r1, .L56+4
	mov	r3, #131072
	mov	r4, sp
	str	r3, [r5, #8]
	mov	r0, r4
	bl	furi_hal_cortex_timer_get
.L53:
	ldr	r3, [r5, #12]
	lsls	r3, r3, #30
	bpl	.L54
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L53
	ldr	ip, .L56+8
	.syntax unified
	sukima372:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	HW_IPCC_SYS_CmdEvtHandler
.L57:
	.align	2
.L56:
	.word	1476398080
	.word	33000000
	.word	.LC0
	.size	HW_IPCC_SYS_SendCmd, .-HW_IPCC_SYS_SendCmd
	.section	.text.HW_IPCC_MM_SendFreeBuf,"ax",%progbits
	.align	1
	.global	HW_IPCC_MM_SendFreeBuf
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_MM_SendFreeBuf, %function
HW_IPCC_MM_SendFreeBuf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L61
	ldr	r3, [r4, #12]
	lsls	r3, r3, #28
	bpl	.L59
	ldr	r3, .L61+4
	str	r0, [r3]
	ldr	r3, [r4, #4]
	bic	r3, r3, #524288
	str	r3, [r4, #4]
.L58:
	pop	{r4, pc}
.L59:
	blx	r0
	mov	r3, #524288
	str	r3, [r4, #8]
	b	.L58
.L62:
	.align	2
.L61:
	.word	1476398080
	.word	FreeBufCb
	.size	HW_IPCC_MM_SendFreeBuf, .-HW_IPCC_MM_SendFreeBuf
	.section	.text.HW_IPCC_TRACES_Init,"ax",%progbits
	.align	1
	.global	HW_IPCC_TRACES_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	HW_IPCC_TRACES_Init, %function
HW_IPCC_TRACES_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L64
	ldr	r3, [r2, #4]
	bic	r3, r3, #8
	str	r3, [r2, #4]
	bx	lr
.L65:
	.align	2
.L64:
	.word	1476398080
	.size	HW_IPCC_TRACES_Init, .-HW_IPCC_TRACES_Init
	.section	.bss.FreeBufCb,"aw",%nobits
	.align	2
	.type	FreeBufCb, %object
	.size	FreeBufCb, 4
FreeBufCb:
	.space	4
