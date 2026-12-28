@ Main firmware build of lib/stm32wb_copro/wpan/ble/core/auto/ble_l2cap_aci.c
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
	.file	"ble_l2cap_aci.c"
	.text
	.section	.text.aci_l2cap_connection_parameter_update_req,"ax",%progbits
	.align	1
	.global	aci_l2cap_connection_parameter_update_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_connection_parameter_update_req, %function
aci_l2cap_connection_parameter_update_req:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	strh	r3, [sp, #38]	@ movhi
	mov	r1, r6
	ldrh	r3, [sp, #304]
	strh	r3, [sp, #40]	@ movhi
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L4
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #10
	strd	r3, r5, [sp, #20]
	add	r4, sp, #32
	movs	r3, #1
	mov	r1, r6
	add	r0, sp, #8
	str	r4, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r6
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L5:
	.align	2
.L4:
	.word	25231423
	.size	aci_l2cap_connection_parameter_update_req, .-aci_l2cap_connection_parameter_update_req
	.section	.text.aci_l2cap_connection_parameter_update_resp,"ax",%progbits
	.align	1
	.global	aci_l2cap_connection_parameter_update_resp
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_connection_parameter_update_resp, %function
aci_l2cap_connection_parameter_update_resp:
	@ args = 20, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r3, [sp, #38]	@ movhi
	ldrh	r3, [sp, #304]
	strh	r3, [sp, #40]	@ movhi
	ldrh	r3, [sp, #308]
	strh	r3, [sp, #42]	@ movhi
	ldrh	r3, [sp, #312]
	strh	r3, [sp, #44]	@ movhi
	ldrb	r3, [sp, #316]	@ zero_extendqisi2
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	strb	r3, [sp, #46]
	movs	r2, #24
	ldrb	r3, [sp, #320]	@ zero_extendqisi2
	strb	r3, [sp, #47]
	mov	r1, r6
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L9
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #16
	strd	r3, r5, [sp, #20]
	add	r4, sp, #32
	movs	r3, #1
	mov	r1, r6
	add	r0, sp, #8
	str	r4, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r6
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L10:
	.align	2
.L9:
	.word	25296959
	.size	aci_l2cap_connection_parameter_update_resp, .-aci_l2cap_connection_parameter_update_resp
	.section	.text.aci_l2cap_coc_connect,"ax",%progbits
	.align	1
	.global	aci_l2cap_coc_connect
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_coc_connect, %function
aci_l2cap_coc_connect:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r3, [sp, #38]	@ movhi
	ldrh	r3, [sp, #304]
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	strh	r3, [sp, #40]	@ movhi
	movs	r2, #24
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	strb	r3, [sp, #42]
	mov	r1, r6
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L14
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #11
	strd	r3, r5, [sp, #20]
	add	r4, sp, #32
	movs	r3, #1
	mov	r1, r6
	add	r0, sp, #8
	str	r4, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r6
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L15:
	.align	2
.L14:
	.word	25690175
	.size	aci_l2cap_coc_connect, .-aci_l2cap_coc_connect
	.section	.text.aci_l2cap_coc_connect_confirm,"ax",%progbits
	.align	1
	.global	aci_l2cap_coc_connect_confirm
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_coc_connect_confirm, %function
aci_l2cap_coc_connect_confirm:
	@ args = 12, pretend = 0, frame = 536
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #540
	add	r5, sp, #28
	mov	r9, r0
	mov	r8, r1
	mov	r7, r2
	movs	r1, #0
	movs	r2, #252
	mov	r0, r5
	mov	r6, r3
	bl	Osal_MemSet
	ldrh	r3, [sp, #568]
	strh	r3, [sp, #288]	@ movhi
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #4
	strh	r9, [sp, #280]	@ movhi
	strh	r8, [sp, #282]	@ movhi
	strh	r7, [sp, #284]	@ movhi
	strh	r6, [sp, #286]	@ movhi
	bl	Osal_MemSet
	ldr	r3, .L19
	str	r3, [sp, #4]
	movs	r3, #10
	strd	r3, r5, [sp, #16]
	add	r4, sp, #280
	movs	r3, #252
	movs	r1, #0
	add	r0, sp, #4
	str	r4, [sp, #12]
	str	r3, [sp, #24]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L18
	ldrb	r4, [sp, #28]	@ zero_extendqisi2
	cbnz	r4, .L17
	ldr	r3, [sp, #572]
	ldrb	r2, [sp, #29]	@ zero_extendqisi2
	ldr	r0, [sp, #576]
	strb	r2, [r3]
	add	r1, sp, #30
	bl	Osal_MemCpy
.L17:
	mov	r0, r4
	add	sp, sp, #540
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L18:
	movs	r4, #255
	b	.L17
.L20:
	.align	2
.L19:
	.word	25755711
	.size	aci_l2cap_coc_connect_confirm, .-aci_l2cap_coc_connect_confirm
	.section	.text.aci_l2cap_coc_reconf,"ax",%progbits
	.align	1
	.global	aci_l2cap_coc_reconf
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_coc_reconf, %function
aci_l2cap_coc_reconf:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	ldr	r1, [sp, #312]
	strb	r3, [sp, #38]
	mov	r2, r3
	add	r0, sp, #39
	mov	r4, r3
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L24
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #7
	mov	r1, r7
	add	r0, sp, #8
	strd	r4, r6, [sp, #20]
	str	r5, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r7
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L25:
	.align	2
.L24:
	.word	25821247
	.size	aci_l2cap_coc_reconf, .-aci_l2cap_coc_reconf
	.section	.text.aci_l2cap_coc_reconf_confirm,"ax",%progbits
	.align	1
	.global	aci_l2cap_coc_reconf_confirm
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_coc_reconf_confirm, %function
aci_l2cap_coc_reconf_confirm:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L29
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #4
	strd	r3, r4, [sp, #20]
	add	r6, sp, #32
	movs	r3, #1
	mov	r1, r5
	add	r0, sp, #8
	str	r6, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r5
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L30:
	.align	2
.L29:
	.word	25886783
	.size	aci_l2cap_coc_reconf_confirm, .-aci_l2cap_coc_reconf_confirm
	.section	.text.aci_l2cap_coc_disconnect,"ax",%progbits
	.align	1
	.global	aci_l2cap_coc_disconnect
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_coc_disconnect, %function
aci_l2cap_coc_disconnect:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strb	r0, [sp, #32]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L34
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #1
	add	r6, sp, #32
	mov	r1, r5
	add	r0, sp, #8
	strd	r3, r4, [sp, #20]
	str	r6, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r5
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L35:
	.align	2
.L34:
	.word	25952319
	.size	aci_l2cap_coc_disconnect, .-aci_l2cap_coc_disconnect
	.section	.text.aci_l2cap_coc_flow_control,"ax",%progbits
	.align	1
	.global	aci_l2cap_coc_flow_control
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_coc_flow_control, %function
aci_l2cap_coc_flow_control:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strb	r0, [sp, #32]
	strh	r1, [sp, #33]	@ unaligned
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L39
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #3
	strd	r3, r4, [sp, #20]
	add	r6, sp, #32
	movs	r3, #1
	mov	r1, r5
	add	r0, sp, #8
	str	r6, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r5
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L40:
	.align	2
.L39:
	.word	26017855
	.size	aci_l2cap_coc_flow_control, .-aci_l2cap_coc_flow_control
	.section	.text.aci_l2cap_coc_tx_data,"ax",%progbits
	.align	1
	.global	aci_l2cap_coc_tx_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_l2cap_coc_tx_data, %function
aci_l2cap_coc_tx_data:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r4, r1
	movs	r6, #0
	mov	r1, r2
	strb	r0, [sp, #32]
	mov	r2, r4
	add	r0, sp, #35
	strh	r4, [sp, #33]	@ unaligned
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L44
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #1
	add	r7, sp, #32
	adds	r4, r4, #3
	mov	r1, r6
	add	r0, sp, #8
	strd	r4, r5, [sp, #20]
	str	r7, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r6
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L45:
	.align	2
.L44:
	.word	26083391
	.size	aci_l2cap_coc_tx_data, .-aci_l2cap_coc_tx_data
