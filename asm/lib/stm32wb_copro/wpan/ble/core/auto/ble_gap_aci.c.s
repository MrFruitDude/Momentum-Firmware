@ Main firmware build of lib/stm32wb_copro/wpan/ble/core/auto/ble_gap_aci.c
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
	.file	"ble_gap_aci.c"
	.text
	.section	.text.aci_gap_set_non_discoverable,"ax",%progbits
	.align	1
	.global	aci_gap_set_non_discoverable
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_non_discoverable, %function
aci_gap_set_non_discoverable:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r4, #0
	sub	sp, sp, #32
	movs	r2, #24
	mov	r1, r4
	add	r0, sp, #8
	strb	r4, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L4
	str	r3, [sp, #8]
	add	r3, sp, #7
	str	r3, [sp, #24]
	mov	r1, r4
	movs	r3, #1
	add	r0, sp, #8
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r4
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L5:
	.align	2
.L4:
	.word	8454207
	.size	aci_gap_set_non_discoverable, .-aci_gap_set_non_discoverable
	.section	.text.aci_gap_set_limited_discoverable,"ax",%progbits
	.align	1
	.global	aci_gap_set_limited_discoverable
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_limited_discoverable, %function
aci_gap_set_limited_discoverable:
	@ args = 28, pretend = 0, frame = 296
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #300
	mov	ip, r3
	ldrb	r4, [sp, #340]	@ zero_extendqisi2
	strh	r2, [sp, #43]	@ unaligned
	ldrb	r2, [sp, #336]	@ zero_extendqisi2
	ldrb	r7, [sp, #348]	@ zero_extendqisi2
	strb	r0, [sp, #40]
	add	r5, sp, #40
	add	r3, r4, #8
	mov	r8, #0
	strh	r1, [sp, #41]	@ unaligned
	strb	r2, [sp, #46]
	ldr	r1, [sp, #344]
	strb	ip, [sp, #45]
	mov	r2, r4
	add	r0, sp, #48
	add	fp, r5, r3
	str	r3, [sp, #4]
	strb	r4, [sp, #47]
	strb	r8, [sp, #15]
	bl	Osal_MemCpy
	ldr	r3, [sp, #4]
	ldr	r1, [sp, #352]
	strb	r7, [r5, r3]
	add	r6, r7, #9
	add	r6, r6, r4
	mov	r2, r7
	add	r0, fp, #1
	bl	Osal_MemCpy
	add	r10, r5, r6
	ldrh	r3, [sp, #356]
	strh	r3, [r5, r6]	@ unaligned
	ldrh	r3, [sp, #360]
	strh	r3, [r10, #2]	@ unaligned
	mov	r1, r8
	movs	r2, #24
	add	r0, sp, #16
	bl	Osal_MemSet
	adds	r4, r4, #9
	ldr	r2, .L9
	str	r5, [sp, #24]
	add	r4, r4, r7
	movs	r3, #15
	strd	r2, r3, [sp, #16]
	add	r9, sp, #15
	movs	r3, #1
	adds	r4, r4, #4
	mov	r1, r8
	add	r0, sp, #16
	strd	r4, r9, [sp, #28]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, r8
	ite	ge
	ldrbge	r0, [sp, #15]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #300
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L10:
	.align	2
.L9:
	.word	8519743
	.size	aci_gap_set_limited_discoverable, .-aci_gap_set_limited_discoverable
	.section	.text.aci_gap_set_discoverable,"ax",%progbits
	.align	1
	.global	aci_gap_set_discoverable
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_discoverable, %function
aci_gap_set_discoverable:
	@ args = 28, pretend = 0, frame = 296
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #300
	mov	ip, r3
	ldrb	r6, [sp, #340]	@ zero_extendqisi2
	strh	r2, [sp, #43]	@ unaligned
	ldrb	r2, [sp, #336]	@ zero_extendqisi2
	ldrb	r5, [sp, #348]	@ zero_extendqisi2
	strb	r0, [sp, #40]
	add	r4, sp, #40
	add	r3, r6, #8
	mov	r8, #0
	strh	r1, [sp, #41]	@ unaligned
	strb	r2, [sp, #46]
	ldr	r1, [sp, #344]
	strb	ip, [sp, #45]
	mov	r2, r6
	add	r0, sp, #48
	add	fp, r4, r3
	str	r3, [sp, #4]
	strb	r6, [sp, #47]
	strb	r8, [sp, #15]
	bl	Osal_MemCpy
	ldr	r3, [sp, #4]
	ldr	r1, [sp, #352]
	strb	r5, [r4, r3]
	add	r7, r5, #9
	add	r7, r7, r6
	mov	r2, r5
	add	r0, fp, #1
	bl	Osal_MemCpy
	add	r10, r4, r7
	ldrh	r3, [sp, #356]
	strh	r3, [r4, r7]	@ unaligned
	ldrh	r3, [sp, #360]
	strh	r3, [r10, #2]	@ unaligned
	movs	r2, #24
	mov	r1, r8
	adds	r6, r6, #9
	add	r0, sp, #16
	bl	Osal_MemSet
	add	r5, r5, r6
	ldr	r3, .L14
	str	r3, [sp, #16]
	add	r9, sp, #15
	movs	r3, #1
	adds	r5, r5, #4
	mov	r1, r8
	add	r0, sp, #16
	strd	r5, r9, [sp, #28]
	str	r4, [sp, #24]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, r8
	ite	ge
	ldrbge	r0, [sp, #15]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #300
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L15:
	.align	2
.L14:
	.word	8585279
	.size	aci_gap_set_discoverable, .-aci_gap_set_discoverable
	.section	.text.aci_gap_set_direct_connectable,"ax",%progbits
	.align	1
	.global	aci_gap_set_direct_connectable
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_direct_connectable, %function
aci_gap_set_direct_connectable:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	mov	r1, r3
	movs	r2, #6
	add	r0, sp, #35
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	ldrh	r3, [sp, #304]
	strh	r3, [sp, #41]	@ unaligned
	movs	r2, #24
	ldrh	r3, [sp, #308]
	strh	r3, [sp, #43]	@ unaligned
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L19
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #13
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
.L20:
	.align	2
.L19:
	.word	8650815
	.size	aci_gap_set_direct_connectable, .-aci_gap_set_direct_connectable
	.section	.text.aci_gap_set_io_capability,"ax",%progbits
	.align	1
	.global	aci_gap_set_io_capability
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_io_capability, %function
aci_gap_set_io_capability:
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
	ldr	r3, .L24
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
.L25:
	.align	2
.L24:
	.word	8716351
	.size	aci_gap_set_io_capability, .-aci_gap_set_io_capability
	.section	.text.aci_gap_set_authentication_requirement,"ax",%progbits
	.align	1
	.global	aci_gap_set_authentication_requirement
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_authentication_requirement, %function
aci_gap_set_authentication_requirement:
	@ args = 20, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r3, [sp, #35]
	ldrb	r3, [sp, #304]	@ zero_extendqisi2
	strb	r3, [sp, #36]
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	strb	r3, [sp, #37]
	ldrb	r3, [sp, #312]	@ zero_extendqisi2
	strb	r3, [sp, #38]
	ldr	r3, [sp, #316]
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	str	r3, [sp, #39]	@ unaligned
	movs	r2, #24
	ldrb	r3, [sp, #320]	@ zero_extendqisi2
	strb	r3, [sp, #43]
	mov	r1, r6
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L29
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #12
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
.L30:
	.align	2
.L29:
	.word	8781887
	.size	aci_gap_set_authentication_requirement, .-aci_gap_set_authentication_requirement
	.section	.text.aci_gap_set_authorization_requirement,"ax",%progbits
	.align	1
	.global	aci_gap_set_authorization_requirement
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_authorization_requirement, %function
aci_gap_set_authorization_requirement:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	strb	r1, [sp, #34]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L34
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
.L35:
	.align	2
.L34:
	.word	8847423
	.size	aci_gap_set_authorization_requirement, .-aci_gap_set_authorization_requirement
	.section	.text.aci_gap_pass_key_resp,"ax",%progbits
	.align	1
	.global	aci_gap_pass_key_resp
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_pass_key_resp, %function
aci_gap_pass_key_resp:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	str	r1, [sp, #34]	@ unaligned
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L39
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #6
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
	.word	8912959
	.size	aci_gap_pass_key_resp, .-aci_gap_pass_key_resp
	.section	.text.aci_gap_authorization_resp,"ax",%progbits
	.align	1
	.global	aci_gap_authorization_resp
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_authorization_resp, %function
aci_gap_authorization_resp:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	strb	r1, [sp, #34]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L44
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
.L45:
	.align	2
.L44:
	.word	8978495
	.size	aci_gap_authorization_resp, .-aci_gap_authorization_resp
	.section	.text.aci_gap_init,"ax",%progbits
	.align	1
	.global	aci_gap_init
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_init, %function
aci_gap_init:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #288
	mov	r8, r0
	mov	r7, r1
	mov	r6, r2
	movs	r1, #0
	movs	r2, #7
	mov	r0, sp
	mov	r5, r3
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strb	r8, [sp, #32]
	strb	r7, [sp, #33]
	strb	r6, [sp, #34]
	bl	Osal_MemSet
	ldr	r3, .L49
	str	r3, [sp, #8]
	movs	r3, #3
	str	r3, [sp, #20]
	add	r4, sp, #32
	movs	r3, #7
	movs	r1, #0
	add	r0, sp, #8
	str	r4, [sp, #16]
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L48
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L47
	ldr	r3, [sp]
	ubfx	r3, r3, #8, #16
	strh	r3, [r5]	@ movhi
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #8
	ldr	r2, [sp, #312]
	strh	r3, [r2]	@ movhi
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #316]
	ubfx	r3, r3, #8, #16
	strh	r3, [r2]	@ movhi
.L47:
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L48:
	movs	r0, #255
	b	.L47
.L50:
	.align	2
.L49:
	.word	9044031
	.size	aci_gap_init, .-aci_gap_init
	.section	.text.aci_gap_set_non_connectable,"ax",%progbits
	.align	1
	.global	aci_gap_set_non_connectable
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_non_connectable, %function
aci_gap_set_non_connectable:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L54
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #2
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
.L55:
	.align	2
.L54:
	.word	9109567
	.size	aci_gap_set_non_connectable, .-aci_gap_set_non_connectable
	.section	.text.aci_gap_set_undirected_connectable,"ax",%progbits
	.align	1
	.global	aci_gap_set_undirected_connectable
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_undirected_connectable, %function
aci_gap_set_undirected_connectable:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r3, [sp, #37]
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L59
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #6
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
.L60:
	.align	2
.L59:
	.word	9175103
	.size	aci_gap_set_undirected_connectable, .-aci_gap_set_undirected_connectable
	.section	.text.aci_gap_peripheral_security_req,"ax",%progbits
	.align	1
	.global	aci_gap_peripheral_security_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_peripheral_security_req, %function
aci_gap_peripheral_security_req:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	mov	r1, r5
	movs	r2, #24
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L64
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #2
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
.L65:
	.align	2
.L64:
	.word	9240639
	.size	aci_gap_peripheral_security_req, .-aci_gap_peripheral_security_req
	.section	.text.aci_gap_update_adv_data,"ax",%progbits
	.align	1
	.global	aci_gap_update_adv_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_update_adv_data, %function
aci_gap_update_adv_data:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r6, #0
	strb	r0, [sp, #32]
	mov	r2, r0
	mov	r4, r0
	add	r0, sp, #33
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L69
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #1
	add	r7, sp, #32
	adds	r4, r4, #1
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
.L70:
	.align	2
.L69:
	.word	9306175
	.size	aci_gap_update_adv_data, .-aci_gap_update_adv_data
	.section	.text.aci_gap_delete_ad_type,"ax",%progbits
	.align	1
	.global	aci_gap_delete_ad_type
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_delete_ad_type, %function
aci_gap_delete_ad_type:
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
	ldr	r3, .L74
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
.L75:
	.align	2
.L74:
	.word	9371711
	.size	aci_gap_delete_ad_type, .-aci_gap_delete_ad_type
	.section	.text.aci_gap_get_security_level,"ax",%progbits
	.align	1
	.global	aci_gap_get_security_level
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_get_security_level, %function
aci_gap_get_security_level:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #288
	add	r4, sp, #4
	mov	r7, r0
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #3
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strh	r7, [sp, #32]	@ movhi
	bl	Osal_MemSet
	ldr	r3, .L79
	str	r3, [sp, #8]
	movs	r3, #2
	strd	r3, r4, [sp, #20]
	add	r8, sp, #32
	movs	r3, #3
	movs	r1, #0
	add	r0, sp, #8
	str	r8, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L78
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L77
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r6]
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	strb	r3, [r5]
.L77:
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L78:
	movs	r0, #255
	b	.L77
.L80:
	.align	2
.L79:
	.word	9437247
	.size	aci_gap_get_security_level, .-aci_gap_get_security_level
	.section	.text.aci_gap_set_event_mask,"ax",%progbits
	.align	1
	.global	aci_gap_set_event_mask
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_event_mask, %function
aci_gap_set_event_mask:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L84
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #2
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
.L85:
	.align	2
.L84:
	.word	9502783
	.size	aci_gap_set_event_mask, .-aci_gap_set_event_mask
	.section	.text.aci_gap_configure_filter_accept_list,"ax",%progbits
	.align	1
	.global	aci_gap_configure_filter_accept_list
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_configure_filter_accept_list, %function
aci_gap_configure_filter_accept_list:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r4, #0
	sub	sp, sp, #32
	movs	r2, #24
	mov	r1, r4
	add	r0, sp, #8
	strb	r4, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L89
	str	r3, [sp, #8]
	add	r3, sp, #7
	str	r3, [sp, #24]
	mov	r1, r4
	movs	r3, #1
	add	r0, sp, #8
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r4
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L90:
	.align	2
.L89:
	.word	9568319
	.size	aci_gap_configure_filter_accept_list, .-aci_gap_configure_filter_accept_list
	.section	.text.aci_gap_terminate,"ax",%progbits
	.align	1
	.global	aci_gap_terminate
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_terminate, %function
aci_gap_terminate:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	strb	r1, [sp, #34]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L94
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L95:
	.align	2
.L94:
	.word	9633855
	.size	aci_gap_terminate, .-aci_gap_terminate
	.section	.text.aci_gap_clear_security_db,"ax",%progbits
	.align	1
	.global	aci_gap_clear_security_db
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_clear_security_db, %function
aci_gap_clear_security_db:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r4, #0
	sub	sp, sp, #32
	movs	r2, #24
	mov	r1, r4
	add	r0, sp, #8
	strb	r4, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L99
	str	r3, [sp, #8]
	add	r3, sp, #7
	str	r3, [sp, #24]
	mov	r1, r4
	movs	r3, #1
	add	r0, sp, #8
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r4
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L100:
	.align	2
.L99:
	.word	9699391
	.size	aci_gap_clear_security_db, .-aci_gap_clear_security_db
	.section	.text.aci_gap_allow_rebond,"ax",%progbits
	.align	1
	.global	aci_gap_allow_rebond
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_allow_rebond, %function
aci_gap_allow_rebond:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L104
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #2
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
.L105:
	.align	2
.L104:
	.word	9764927
	.size	aci_gap_allow_rebond, .-aci_gap_allow_rebond
	.section	.text.aci_gap_start_limited_discovery_proc,"ax",%progbits
	.align	1
	.global	aci_gap_start_limited_discovery_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_start_limited_discovery_proc, %function
aci_gap_start_limited_discovery_proc:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r3, [sp, #37]
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L109
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #6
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
.L110:
	.align	2
.L109:
	.word	9830463
	.size	aci_gap_start_limited_discovery_proc, .-aci_gap_start_limited_discovery_proc
	.section	.text.aci_gap_start_general_discovery_proc,"ax",%progbits
	.align	1
	.global	aci_gap_start_general_discovery_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_start_general_discovery_proc, %function
aci_gap_start_general_discovery_proc:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r3, [sp, #37]
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L114
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #6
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
.L115:
	.align	2
.L114:
	.word	9895999
	.size	aci_gap_start_general_discovery_proc, .-aci_gap_start_general_discovery_proc
	.section	.text.aci_gap_start_auto_connection_establish_proc,"ax",%progbits
	.align	1
	.global	aci_gap_start_auto_connection_establish_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_start_auto_connection_establish_proc, %function
aci_gap_start_auto_connection_establish_proc:
	@ args = 28, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strh	r3, [sp, #37]	@ unaligned
	ldrh	r3, [sp, #312]
	ldrb	r5, [sp, #332]	@ zero_extendqisi2
	strh	r3, [sp, #39]	@ unaligned
	ldrh	r3, [sp, #316]
	strh	r3, [sp, #41]	@ unaligned
	ldrh	r3, [sp, #320]
	strh	r3, [sp, #43]	@ unaligned
	strb	r5, [sp, #49]
	ldrh	r3, [sp, #324]
	strh	r0, [sp, #32]	@ movhi
	rsb	r5, r5, r5, lsl #3
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	ldr	r1, [sp, #336]
	strh	r3, [sp, #45]	@ unaligned
	mov	r2, r5
	ldrh	r3, [sp, #328]
	strh	r3, [sp, #47]	@ unaligned
	add	r0, sp, #50
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L119
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #18
	mov	r1, r7
	add	r0, sp, #8
	strd	r5, r6, [sp, #20]
	str	r4, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r7
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L120:
	.align	2
.L119:
	.word	10027071
	.size	aci_gap_start_auto_connection_establish_proc, .-aci_gap_start_auto_connection_establish_proc
	.section	.text.aci_gap_start_general_connection_establish_proc,"ax",%progbits
	.align	1
	.global	aci_gap_start_general_connection_establish_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_start_general_connection_establish_proc, %function
aci_gap_start_general_connection_establish_proc:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r3, [sp, #37]
	ldrb	r3, [sp, #304]	@ zero_extendqisi2
	strb	r0, [sp, #32]
	strh	r1, [sp, #33]	@ unaligned
	strh	r2, [sp, #35]	@ unaligned
	strb	r3, [sp, #38]
	mov	r1, r6
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	strb	r3, [sp, #39]
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L124
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #8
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
.L125:
	.align	2
.L124:
	.word	10092607
	.size	aci_gap_start_general_connection_establish_proc, .-aci_gap_start_general_connection_establish_proc
	.section	.text.aci_gap_start_selective_connection_establish_proc,"ax",%progbits
	.align	1
	.global	aci_gap_start_selective_connection_establish_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_start_selective_connection_establish_proc, %function
aci_gap_start_selective_connection_establish_proc:
	@ args = 16, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	ldrb	r4, [sp, #320]	@ zero_extendqisi2
	strb	r3, [sp, #37]
	strb	r4, [sp, #40]
	ldrb	r3, [sp, #312]	@ zero_extendqisi2
	strb	r0, [sp, #32]
	rsb	r4, r4, r4, lsl #3
	strh	r1, [sp, #33]	@ unaligned
	strh	r2, [sp, #35]	@ unaligned
	ldr	r1, [sp, #324]
	strb	r3, [sp, #38]
	mov	r2, r4
	ldrb	r3, [sp, #316]	@ zero_extendqisi2
	strb	r3, [sp, #39]
	add	r0, sp, #41
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L129
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #9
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
.L130:
	.align	2
.L129:
	.word	10158143
	.size	aci_gap_start_selective_connection_establish_proc, .-aci_gap_start_selective_connection_establish_proc
	.section	.text.aci_gap_create_connection,"ax",%progbits
	.align	1
	.global	aci_gap_create_connection
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_create_connection, %function
aci_gap_create_connection:
	@ args = 28, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	mov	r1, r3
	movs	r2, #6
	add	r0, sp, #37
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	ldrb	r3, [sp, #304]	@ zero_extendqisi2
	strb	r3, [sp, #43]
	ldrh	r3, [sp, #308]
	strh	r3, [sp, #44]	@ movhi
	ldrh	r3, [sp, #312]
	strh	r3, [sp, #46]	@ movhi
	ldrh	r3, [sp, #316]
	strh	r3, [sp, #48]	@ movhi
	ldrh	r3, [sp, #320]
	strh	r3, [sp, #50]	@ movhi
	ldrh	r3, [sp, #324]
	strh	r3, [sp, #52]	@ movhi
	mov	r1, r6
	ldrh	r3, [sp, #328]
	strh	r3, [sp, #54]	@ movhi
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L134
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #24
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
.L135:
	.align	2
.L134:
	.word	10223679
	.size	aci_gap_create_connection, .-aci_gap_create_connection
	.section	.text.aci_gap_terminate_gap_proc,"ax",%progbits
	.align	1
	.global	aci_gap_terminate_gap_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_terminate_gap_proc, %function
aci_gap_terminate_gap_proc:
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
	ldr	r3, .L139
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
.L140:
	.align	2
.L139:
	.word	10289215
	.size	aci_gap_terminate_gap_proc, .-aci_gap_terminate_gap_proc
	.section	.text.aci_gap_start_connection_update,"ax",%progbits
	.align	1
	.global	aci_gap_start_connection_update
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_start_connection_update, %function
aci_gap_start_connection_update:
	@ args = 12, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r3, [sp, #38]	@ movhi
	ldrh	r3, [sp, #304]
	strh	r3, [sp, #40]	@ movhi
	ldrh	r3, [sp, #308]
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	strh	r3, [sp, #42]	@ movhi
	mov	r1, r6
	ldrh	r3, [sp, #312]
	strh	r3, [sp, #44]	@ movhi
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L144
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #14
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
.L145:
	.align	2
.L144:
	.word	10354751
	.size	aci_gap_start_connection_update, .-aci_gap_start_connection_update
	.section	.text.aci_gap_send_pairing_req,"ax",%progbits
	.align	1
	.global	aci_gap_send_pairing_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_send_pairing_req, %function
aci_gap_send_pairing_req:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	strb	r1, [sp, #34]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L149
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L150:
	.align	2
.L149:
	.word	10420287
	.size	aci_gap_send_pairing_req, .-aci_gap_send_pairing_req
	.section	.text.aci_gap_resolve_private_addr,"ax",%progbits
	.align	1
	.global	aci_gap_resolve_private_addr
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_resolve_private_addr, %function
aci_gap_resolve_private_addr:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	add	r6, sp, #32
	mov	r4, r0
	movs	r2, #7
	mov	r5, r1
	mov	r0, sp
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #6
	mov	r1, r4
	mov	r0, r6
	bl	Osal_MemCpy
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L154
	str	r3, [sp, #8]
	str	r6, [sp, #16]
	movs	r3, #7
	movs	r6, #6
	movs	r1, #0
	add	r0, sp, #8
	str	r6, [sp, #20]
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L153
	ldrb	r4, [sp]	@ zero_extendqisi2
	cbnz	r4, .L152
	mov	r2, r6
	add	r1, sp, #1
	mov	r0, r5
	bl	Osal_MemCpy
.L152:
	mov	r0, r4
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L153:
	movs	r4, #255
	b	.L152
.L155:
	.align	2
.L154:
	.word	10485823
	.size	aci_gap_resolve_private_addr, .-aci_gap_resolve_private_addr
	.section	.text.aci_gap_set_broadcast_mode,"ax",%progbits
	.align	1
	.global	aci_gap_set_broadcast_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_broadcast_mode, %function
aci_gap_set_broadcast_mode:
	@ args = 16, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #288
	add	r5, sp, #32
	ldrb	r4, [sp, #320]	@ zero_extendqisi2
	ldrb	r6, [sp, #328]	@ zero_extendqisi2
	strh	r0, [sp, #32]	@ movhi
	add	r9, r4, #7
	mov	r8, #0
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	ldr	r1, [sp, #324]
	strb	r3, [sp, #37]
	mov	r2, r4
	add	r0, sp, #39
	strb	r4, [sp, #38]
	add	r10, r5, r9
	strb	r8, [sp, #7]
	bl	Osal_MemCpy
	strb	r6, [r5, r9]
	rsb	r6, r6, r6, lsl #3
	ldr	r1, [sp, #332]
	mov	r2, r6
	add	r0, r10, #1
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r8
	add	r0, sp, #8
	bl	Osal_MemSet
	adds	r4, r4, #8
	ldr	r3, .L159
	str	r3, [sp, #8]
	add	r7, sp, #7
	movs	r3, #1
	add	r4, r4, r6
	mov	r1, r8
	add	r0, sp, #8
	strd	r5, r4, [sp, #16]
	str	r7, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r8
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L160:
	.align	2
.L159:
	.word	10551359
	.size	aci_gap_set_broadcast_mode, .-aci_gap_set_broadcast_mode
	.section	.text.aci_gap_start_observation_proc,"ax",%progbits
	.align	1
	.global	aci_gap_start_observation_proc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_start_observation_proc, %function
aci_gap_start_observation_proc:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r3, [sp, #37]
	ldrb	r3, [sp, #304]	@ zero_extendqisi2
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	strb	r3, [sp, #38]
	mov	r1, r6
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	strb	r3, [sp, #39]
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L164
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #8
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
.L165:
	.align	2
.L164:
	.word	10616895
	.size	aci_gap_start_observation_proc, .-aci_gap_start_observation_proc
	.section	.text.aci_gap_get_bonded_devices,"ax",%progbits
	.align	1
	.global	aci_gap_get_bonded_devices
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_get_bonded_devices, %function
aci_gap_get_bonded_devices:
	@ args = 0, pretend = 0, frame = 272
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #272
	add	r4, sp, #24
	movs	r2, #247
	mov	r6, r0
	mov	r5, r1
	mov	r0, r4
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	Osal_MemSet
	ldr	r3, .L169
	str	r3, [sp]
	movs	r1, #0
	movs	r3, #247
	mov	r0, sp
	str	r4, [sp, #16]
	str	r3, [sp, #20]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L168
	ldrb	r4, [sp, #24]	@ zero_extendqisi2
	cbnz	r4, .L167
	ldrb	r2, [sp, #25]	@ zero_extendqisi2
	strb	r2, [r6]
	add	r1, sp, #26
	rsb	r2, r2, r2, lsl #3
	mov	r0, r5
	bl	Osal_MemCpy
.L167:
	mov	r0, r4
	add	sp, sp, #272
	@ sp needed
	pop	{r4, r5, r6, pc}
.L168:
	movs	r4, #255
	b	.L167
.L170:
	.align	2
.L169:
	.word	10682431
	.size	aci_gap_get_bonded_devices, .-aci_gap_get_bonded_devices
	.section	.text.aci_gap_is_device_bonded,"ax",%progbits
	.align	1
	.global	aci_gap_is_device_bonded
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_is_device_bonded, %function
aci_gap_is_device_bonded:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strb	r0, [sp, #32]
	movs	r2, #6
	add	r0, sp, #33
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L174
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #7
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
.L175:
	.align	2
.L174:
	.word	10747967
	.size	aci_gap_is_device_bonded, .-aci_gap_is_device_bonded
	.section	.text.aci_gap_numeric_comparison_value_confirm_yesno,"ax",%progbits
	.align	1
	.global	aci_gap_numeric_comparison_value_confirm_yesno
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_numeric_comparison_value_confirm_yesno, %function
aci_gap_numeric_comparison_value_confirm_yesno:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	strb	r1, [sp, #34]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L179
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
.L180:
	.align	2
.L179:
	.word	10813503
	.size	aci_gap_numeric_comparison_value_confirm_yesno, .-aci_gap_numeric_comparison_value_confirm_yesno
	.section	.text.aci_gap_passkey_input,"ax",%progbits
	.align	1
	.global	aci_gap_passkey_input
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_passkey_input, %function
aci_gap_passkey_input:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strh	r0, [sp, #32]	@ movhi
	strb	r1, [sp, #34]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L184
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
.L185:
	.align	2
.L184:
	.word	10879039
	.size	aci_gap_passkey_input, .-aci_gap_passkey_input
	.section	.text.aci_gap_get_oob_data,"ax",%progbits
	.align	1
	.global	aci_gap_get_oob_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_get_oob_data, %function
aci_gap_get_oob_data:
	@ args = 4, pretend = 0, frame = 312
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #316
	add	r4, sp, #28
	mov	r5, r0
	mov	r8, r1
	mov	r7, r2
	movs	r1, #0
	movs	r2, #26
	mov	r0, r4
	mov	r6, r3
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #4
	strb	r5, [sp, #56]
	bl	Osal_MemSet
	ldr	r3, .L189
	str	r3, [sp, #4]
	movs	r3, #1
	strd	r3, r4, [sp, #16]
	add	r9, sp, #56
	movs	r3, #26
	movs	r1, #0
	add	r0, sp, #4
	str	r9, [sp, #12]
	str	r3, [sp, #24]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L188
	ldrb	r5, [sp, #28]	@ zero_extendqisi2
	cbnz	r5, .L187
	ldrb	r3, [sp, #29]	@ zero_extendqisi2
	strb	r3, [r8]
	movs	r2, #6
	add	r1, sp, #30
	mov	r0, r7
	bl	Osal_MemCpy
	ldrb	r3, [sp, #37]	@ zero_extendqisi2
	ldr	r0, [sp, #344]
	strb	r3, [r6]
	movs	r2, #16
	add	r1, sp, #38
	bl	Osal_MemCpy
.L187:
	mov	r0, r5
	add	sp, sp, #316
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L188:
	movs	r5, #255
	b	.L187
.L190:
	.align	2
.L189:
	.word	10944575
	.size	aci_gap_get_oob_data, .-aci_gap_get_oob_data
	.section	.text.aci_gap_set_oob_data,"ax",%progbits
	.align	1
	.global	aci_gap_set_oob_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_set_oob_data, %function
aci_gap_set_oob_data:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	ip, r1
	movs	r6, #0
	mov	r1, r2
	strb	r0, [sp, #32]
	movs	r2, #6
	add	r0, sp, #34
	strb	ip, [sp, #33]
	mov	r7, r3
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	ldrb	r3, [sp, #312]	@ zero_extendqisi2
	ldr	r1, [sp, #316]
	strb	r3, [sp, #41]
	movs	r2, #16
	add	r0, sp, #42
	strb	r7, [sp, #40]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L194
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #26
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
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L195:
	.align	2
.L194:
	.word	11010111
	.size	aci_gap_set_oob_data, .-aci_gap_set_oob_data
	.section	.text.aci_gap_add_devices_to_resolving_list,"ax",%progbits
	.align	1
	.global	aci_gap_add_devices_to_resolving_list
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_add_devices_to_resolving_list, %function
aci_gap_add_devices_to_resolving_list:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #288
	rsb	r4, r0, r0, lsl #3
	movs	r6, #0
	mov	r7, r2
	strb	r0, [sp, #32]
	mov	r2, r4
	add	r0, sp, #33
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	add	r3, r4, #288
	add	r3, sp, r3
	movs	r2, #24
	strb	r7, [r3, #-255]
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L199
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #1
	add	r8, sp, #32
	adds	r4, r4, #2
	mov	r1, r6
	add	r0, sp, #8
	strd	r4, r5, [sp, #20]
	str	r8, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r6
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L200:
	.align	2
.L199:
	.word	11075647
	.size	aci_gap_add_devices_to_resolving_list, .-aci_gap_add_devices_to_resolving_list
	.section	.text.aci_gap_remove_bonded_device,"ax",%progbits
	.align	1
	.global	aci_gap_remove_bonded_device
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_remove_bonded_device, %function
aci_gap_remove_bonded_device:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strb	r0, [sp, #32]
	movs	r2, #6
	add	r0, sp, #33
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L204
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #7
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
.L205:
	.align	2
.L204:
	.word	11141183
	.size	aci_gap_remove_bonded_device, .-aci_gap_remove_bonded_device
	.section	.text.aci_gap_add_devices_to_list,"ax",%progbits
	.align	1
	.global	aci_gap_add_devices_to_list
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_add_devices_to_list, %function
aci_gap_add_devices_to_list:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #288
	rsb	r4, r0, r0, lsl #3
	movs	r6, #0
	mov	r7, r2
	strb	r0, [sp, #32]
	mov	r2, r4
	add	r0, sp, #33
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	add	r3, r4, #288
	add	r3, sp, r3
	movs	r2, #24
	strb	r7, [r3, #-255]
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L209
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #1
	add	r8, sp, #32
	adds	r4, r4, #2
	mov	r1, r6
	add	r0, sp, #8
	strd	r4, r5, [sp, #20]
	str	r8, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r6
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L210:
	.align	2
.L209:
	.word	11206719
	.size	aci_gap_add_devices_to_list, .-aci_gap_add_devices_to_list
	.section	.text.aci_gap_additional_beacon_start,"ax",%progbits
	.align	1
	.global	aci_gap_additional_beacon_start
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_additional_beacon_start, %function
aci_gap_additional_beacon_start:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	ldr	r1, [sp, #304]
	strb	r3, [sp, #37]
	movs	r2, #6
	add	r0, sp, #38
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	strb	r3, [sp, #44]
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L214
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #13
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
.L215:
	.align	2
.L214:
	.word	11534399
	.size	aci_gap_additional_beacon_start, .-aci_gap_additional_beacon_start
	.section	.text.aci_gap_additional_beacon_stop,"ax",%progbits
	.align	1
	.global	aci_gap_additional_beacon_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_additional_beacon_stop, %function
aci_gap_additional_beacon_stop:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r4, #0
	sub	sp, sp, #32
	movs	r2, #24
	mov	r1, r4
	add	r0, sp, #8
	strb	r4, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L219
	str	r3, [sp, #8]
	add	r3, sp, #7
	str	r3, [sp, #24]
	mov	r1, r4
	movs	r3, #1
	add	r0, sp, #8
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r4
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L220:
	.align	2
.L219:
	.word	11599935
	.size	aci_gap_additional_beacon_stop, .-aci_gap_additional_beacon_stop
	.section	.text.aci_gap_additional_beacon_set_data,"ax",%progbits
	.align	1
	.global	aci_gap_additional_beacon_set_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_additional_beacon_set_data, %function
aci_gap_additional_beacon_set_data:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r6, #0
	strb	r0, [sp, #32]
	mov	r2, r0
	mov	r4, r0
	add	r0, sp, #33
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L224
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #1
	add	r7, sp, #32
	adds	r4, r4, #1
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
.L225:
	.align	2
.L224:
	.word	11665471
	.size	aci_gap_additional_beacon_set_data, .-aci_gap_additional_beacon_set_data
	.section	.text.aci_gap_adv_set_configuration,"ax",%progbits
	.align	1
	.global	aci_gap_adv_set_configuration
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_adv_set_configuration, %function
aci_gap_adv_set_configuration:
	@ args = 44, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	str	r3, [sp, #36]
	ldr	r3, [sp, #304]
	str	r3, [sp, #40]
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	strb	r3, [sp, #44]
	ldrb	r3, [sp, #312]	@ zero_extendqisi2
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strh	r2, [sp, #34]	@ movhi
	ldr	r1, [sp, #320]
	strb	r3, [sp, #45]
	movs	r2, #6
	ldrb	r3, [sp, #316]	@ zero_extendqisi2
	strb	r3, [sp, #46]
	add	r0, sp, #47
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	ldrb	r3, [sp, #324]	@ zero_extendqisi2
	strb	r3, [sp, #53]
	ldrb	r3, [sp, #328]	@ zero_extendqisi2
	strb	r3, [sp, #54]
	ldrb	r3, [sp, #332]	@ zero_extendqisi2
	strb	r3, [sp, #55]
	ldrb	r3, [sp, #336]	@ zero_extendqisi2
	strb	r3, [sp, #56]
	ldrb	r3, [sp, #340]	@ zero_extendqisi2
	strb	r3, [sp, #57]
	movs	r2, #24
	ldrb	r3, [sp, #344]	@ zero_extendqisi2
	strb	r3, [sp, #58]
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L229
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #27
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
.L230:
	.align	2
.L229:
	.word	12582975
	.size	aci_gap_adv_set_configuration, .-aci_gap_adv_set_configuration
	.section	.text.aci_gap_adv_set_enable,"ax",%progbits
	.align	1
	.global	aci_gap_adv_set_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_adv_set_enable, %function
aci_gap_adv_set_enable:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r4, r1
	strb	r4, [sp, #33]
	lsls	r4, r4, #2
	movs	r6, #0
	mov	r1, r2
	strb	r0, [sp, #32]
	mov	r2, r4
	add	r0, sp, #34
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L234
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #1
	add	r7, sp, #32
	adds	r4, r4, #2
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
.L235:
	.align	2
.L234:
	.word	12648511
	.size	aci_gap_adv_set_enable, .-aci_gap_adv_set_enable
	.section	.text.aci_gap_adv_set_adv_data,"ax",%progbits
	.align	1
	.global	aci_gap_adv_set_adv_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_adv_set_adv_data, %function
aci_gap_adv_set_adv_data:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	ldr	r1, [sp, #312]
	strb	r3, [sp, #35]
	mov	r2, r3
	add	r0, sp, #36
	mov	r4, r3
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L239
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #4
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
.L240:
	.align	2
.L239:
	.word	12714047
	.size	aci_gap_adv_set_adv_data, .-aci_gap_adv_set_adv_data
	.section	.text.aci_gap_adv_set_scan_resp_data,"ax",%progbits
	.align	1
	.global	aci_gap_adv_set_scan_resp_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_adv_set_scan_resp_data, %function
aci_gap_adv_set_scan_resp_data:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	ldr	r1, [sp, #312]
	strb	r3, [sp, #35]
	mov	r2, r3
	add	r0, sp, #36
	mov	r4, r3
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L244
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #4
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
.L245:
	.align	2
.L244:
	.word	12779583
	.size	aci_gap_adv_set_scan_resp_data, .-aci_gap_adv_set_scan_resp_data
	.section	.text.aci_gap_adv_remove_set,"ax",%progbits
	.align	1
	.global	aci_gap_adv_remove_set
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_adv_remove_set, %function
aci_gap_adv_remove_set:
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
	ldr	r3, .L249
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
.L250:
	.align	2
.L249:
	.word	12845119
	.size	aci_gap_adv_remove_set, .-aci_gap_adv_remove_set
	.section	.text.aci_gap_adv_clear_sets,"ax",%progbits
	.align	1
	.global	aci_gap_adv_clear_sets
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_adv_clear_sets, %function
aci_gap_adv_clear_sets:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r4, #0
	sub	sp, sp, #32
	movs	r2, #24
	mov	r1, r4
	add	r0, sp, #8
	strb	r4, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L254
	str	r3, [sp, #8]
	add	r3, sp, #7
	str	r3, [sp, #24]
	mov	r1, r4
	movs	r3, #1
	add	r0, sp, #8
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r4
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L255:
	.align	2
.L254:
	.word	12910655
	.size	aci_gap_adv_clear_sets, .-aci_gap_adv_clear_sets
	.section	.text.aci_gap_adv_set_random_address,"ax",%progbits
	.align	1
	.global	aci_gap_adv_set_random_address
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_adv_set_random_address, %function
aci_gap_adv_set_random_address:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strb	r0, [sp, #32]
	movs	r2, #6
	add	r0, sp, #33
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L259
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #7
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
.L260:
	.align	2
.L259:
	.word	12976191
	.size	aci_gap_adv_set_random_address, .-aci_gap_adv_set_random_address
	.section	.text.aci_gap_ext_start_scan,"ax",%progbits
	.align	1
	.global	aci_gap_ext_start_scan
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_ext_start_scan, %function
aci_gap_ext_start_scan:
	@ args = 20, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r3, [sp, #35]
	ldrh	r3, [sp, #304]
	strh	r3, [sp, #36]	@ movhi
	ldrh	r3, [sp, #308]
	strh	r3, [sp, #38]	@ movhi
	ldrb	r3, [sp, #312]	@ zero_extendqisi2
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	ldr	r1, [sp, #320]
	strb	r3, [sp, #40]
	movs	r2, #10
	ldrb	r3, [sp, #316]	@ zero_extendqisi2
	strb	r3, [sp, #41]
	add	r0, sp, #42
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L264
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #20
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
.L265:
	.align	2
.L264:
	.word	13631551
	.size	aci_gap_ext_start_scan, .-aci_gap_ext_start_scan
	.section	.text.aci_gap_ext_create_connection,"ax",%progbits
	.align	1
	.global	aci_gap_ext_create_connection
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gap_ext_create_connection, %function
aci_gap_ext_create_connection:
	@ args = 24, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	ldr	r1, [sp, #304]
	strb	r3, [sp, #35]
	movs	r2, #6
	add	r0, sp, #36
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	strb	r3, [sp, #42]
	ldrb	r3, [sp, #312]	@ zero_extendqisi2
	strb	r3, [sp, #43]
	ldrb	r3, [sp, #316]	@ zero_extendqisi2
	ldr	r1, [sp, #324]
	strb	r3, [sp, #44]
	movs	r2, #48
	ldrb	r3, [sp, #320]	@ zero_extendqisi2
	strb	r3, [sp, #45]
	add	r0, sp, #46
	bl	Osal_MemCpy
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L269
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #62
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
.L270:
	.align	2
.L269:
	.word	13697087
	.size	aci_gap_ext_create_connection, .-aci_gap_ext_create_connection
