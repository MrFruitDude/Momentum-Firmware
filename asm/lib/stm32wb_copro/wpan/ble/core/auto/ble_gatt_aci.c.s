@ Main firmware build of lib/stm32wb_copro/wpan/ble/core/auto/ble_gatt_aci.c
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
	.file	"ble_gatt_aci.c"
	.text
	.section	.text.aci_gatt_init,"ax",%progbits
	.align	1
	.global	aci_gatt_init
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_init, %function
aci_gatt_init:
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
	.word	16842815
	.size	aci_gatt_init, .-aci_gatt_init
	.section	.text.aci_gatt_add_service,"ax",%progbits
	.align	1
	.global	aci_gatt_add_service
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_add_service, %function
aci_gatt_add_service:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #292
	cmp	r0, #1
	add	r4, sp, #4
	mov	r6, r0
	mov	r10, r1
	mov	r9, r2
	mov	r8, r3
	mov	r2, #3
	mov	r1, #0
	mov	r0, r4
	beq	.L7
	cmp	r6, #2
	beq	.L8
	bl	Osal_MemSet
	movs	r0, #151
.L9:
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L8:
	bl	Osal_MemSet
	add	r7, sp, #49
	movs	r5, #16
.L10:
	mov	r2, r5
	mov	r1, r10
	add	r0, sp, #33
	strb	r6, [sp, #32]
	bl	Osal_MemCpy
	movs	r2, #24
	movs	r1, #0
	strb	r9, [r7]
	strb	r8, [r7, #1]
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L12
	str	r3, [sp, #8]
	add	fp, sp, #32
	movs	r3, #3
	adds	r5, r5, #3
	movs	r1, #0
	add	r0, sp, #8
	strd	r5, r4, [sp, #20]
	str	fp, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L11
	ldrb	r0, [r4]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L9
	ldr	r3, [r4]
	ldr	r2, [sp, #328]
	ubfx	r3, r3, #8, #16
	strh	r3, [r2]	@ movhi
	b	.L9
.L7:
	bl	Osal_MemSet
	add	r7, sp, #35
	movs	r5, #2
	b	.L10
.L11:
	movs	r0, #255
	b	.L9
.L13:
	.align	2
.L12:
	.word	16908351
	.size	aci_gatt_add_service, .-aci_gatt_add_service
	.section	.text.aci_gatt_include_service,"ax",%progbits
	.align	1
	.global	aci_gatt_include_service
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_include_service, %function
aci_gatt_include_service:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #288
	add	r5, sp, #4
	mov	r7, r3
	mov	r10, r0
	mov	r9, r1
	mov	r8, r2
	movs	r1, #0
	movs	r2, #3
	mov	r0, r5
	bl	Osal_MemSet
	cmp	r7, #2
	ite	eq
	moveq	r6, #16
	movne	r6, #2
	mov	r2, r6
	ldr	r1, [sp, #320]
	strh	r10, [sp, #32]	@ movhi
	add	r0, sp, #39
	strh	r9, [sp, #34]	@ movhi
	strh	r8, [sp, #36]	@ movhi
	strb	r7, [sp, #38]
	bl	Osal_MemCpy
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L19
	str	r3, [sp, #8]
	add	r4, sp, #32
	movs	r3, #3
	adds	r6, r6, #7
	movs	r1, #0
	add	r0, sp, #8
	strd	r6, r5, [sp, #20]
	str	r4, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L18
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L16
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #324]
	ubfx	r3, r3, #8, #16
	strh	r3, [r2]	@ movhi
.L16:
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L18:
	movs	r0, #255
	b	.L16
.L20:
	.align	2
.L19:
	.word	16973887
	.size	aci_gatt_include_service, .-aci_gatt_include_service
	.section	.text.aci_gatt_add_char,"ax",%progbits
	.align	1
	.global	aci_gatt_add_char
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_add_char, %function
aci_gatt_add_char:
	@ args = 24, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r1
	sub	sp, sp, #288
	cmp	r6, #1
	mov	r10, r0
	mov	r9, r2
	mov	r8, r3
	mov	r2, #3
	mov	r1, #0
	add	r0, sp, #4
	bne	.L22
	bl	Osal_MemSet
	movs	r7, #5
	movs	r4, #2
.L23:
	add	r5, sp, #32
	mov	r2, r4
	strb	r6, [sp, #34]
	mov	r1, r9
	adds	r6, r5, r7
	add	r0, sp, #35
	strh	r10, [sp, #32]	@ movhi
	bl	Osal_MemCpy
	ldrb	r3, [sp, #320]	@ zero_extendqisi2
	strh	r8, [r5, r7]	@ unaligned
	strb	r3, [r6, #2]
	ldrb	r3, [sp, #324]	@ zero_extendqisi2
	strb	r3, [r6, #3]
	ldrb	r3, [sp, #328]	@ zero_extendqisi2
	strb	r3, [r6, #4]
	ldrb	r3, [sp, #332]	@ zero_extendqisi2
	strb	r3, [r6, #5]
	ldrb	r3, [sp, #336]	@ zero_extendqisi2
	strb	r3, [r6, #6]
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	adds	r4, r4, #10
	ldr	r3, .L27
	str	r3, [sp, #8]
	str	r4, [sp, #20]
	movs	r3, #3
	add	r4, sp, #4
	movs	r1, #0
	add	r0, sp, #8
	str	r5, [sp, #16]
	str	r4, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L26
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L25
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #340]
	ubfx	r3, r3, #8, #16
	strh	r3, [r2]	@ movhi
	b	.L25
.L22:
	cmp	r6, #2
	bne	.L24
	bl	Osal_MemSet
	movs	r7, #19
	movs	r4, #16
	b	.L23
.L24:
	bl	Osal_MemSet
	movs	r0, #151
.L25:
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L26:
	movs	r0, #255
	b	.L25
.L28:
	.align	2
.L27:
	.word	17039423
	.size	aci_gatt_add_char, .-aci_gatt_add_char
	.section	.text.aci_gatt_add_char_desc,"ax",%progbits
	.align	1
	.global	aci_gatt_add_char_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_add_char_desc, %function
aci_gatt_add_char_desc:
	@ args = 36, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #292
	cmp	r2, #1
	ldrb	r8, [sp, #332]	@ zero_extendqisi2
	mov	fp, r0
	mov	r10, r1
	mov	r4, r2
	mov	r9, r3
	beq	.L33
	cmp	r2, #2
	bne	.L34
	add	r7, sp, #53
	movs	r6, #23
.L30:
	add	r5, sp, #32
	movs	r2, #3
	movs	r1, #0
	add	r0, sp, #4
	bl	Osal_MemSet
	cmp	r4, #1
	strh	fp, [r5]	@ movhi
	strh	r10, [r5, #2]	@ movhi
	strb	r4, [r5, #4]
	beq	.L35
	cmp	r4, #2
	bne	.L36
	movs	r4, #16
.L31:
	mov	r2, r4
	mov	r1, r9
	add	r0, sp, #37
	bl	Osal_MemCpy
	ldrb	r3, [sp, #328]	@ zero_extendqisi2
	ldr	r1, [sp, #336]
	strb	r3, [r7]
	add	r6, r6, r8
	mov	r2, r8
	strb	r8, [r7, #1]
	adds	r0, r7, #2
	bl	Osal_MemCpy
	add	r10, r5, r6
	ldrb	r3, [sp, #340]	@ zero_extendqisi2
	strb	r3, [r5, r6]
	ldrb	r3, [sp, #344]	@ zero_extendqisi2
	strb	r3, [r10, #1]
	ldrb	r3, [sp, #348]	@ zero_extendqisi2
	strb	r3, [r10, #2]
	ldrb	r3, [sp, #352]	@ zero_extendqisi2
	strb	r3, [r10, #3]
	adds	r4, r4, #7
	ldrb	r3, [sp, #356]	@ zero_extendqisi2
	strb	r3, [r10, #4]
	movs	r2, #24
	movs	r1, #0
	add	r4, r4, r8
	add	r0, sp, #8
	bl	Osal_MemSet
	adds	r4, r4, #5
	ldr	r3, .L38
	str	r3, [sp, #8]
	str	r4, [sp, #20]
	movs	r3, #3
	add	r4, sp, #4
	movs	r1, #0
	add	r0, sp, #8
	str	r5, [sp, #16]
	str	r4, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L37
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L32
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #360]
	ubfx	r3, r3, #8, #16
	strh	r3, [r2]	@ movhi
.L32:
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L33:
	add	r7, sp, #39
	movs	r6, #9
	b	.L30
.L34:
	add	r7, sp, #37
	movs	r6, #7
	b	.L30
.L35:
	movs	r4, #2
	b	.L31
.L36:
	movs	r0, #151
	b	.L32
.L37:
	movs	r0, #255
	b	.L32
.L39:
	.align	2
.L38:
	.word	17104959
	.size	aci_gatt_add_char_desc, .-aci_gatt_add_char_desc
	.section	.text.aci_gatt_update_char_value,"ax",%progbits
	.align	1
	.global	aci_gatt_update_char_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_update_char_value, %function
aci_gatt_update_char_value:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	ldr	r1, [sp, #312]
	strb	r3, [sp, #37]
	mov	r2, r3
	add	r0, sp, #38
	mov	r4, r3
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L43
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #6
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
.L44:
	.align	2
.L43:
	.word	17170495
	.size	aci_gatt_update_char_value, .-aci_gatt_update_char_value
	.section	.text.aci_gatt_del_char,"ax",%progbits
	.align	1
	.global	aci_gatt_del_char
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_del_char, %function
aci_gatt_del_char:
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
	ldr	r3, .L48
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
.L49:
	.align	2
.L48:
	.word	17236031
	.size	aci_gatt_del_char, .-aci_gatt_del_char
	.section	.text.aci_gatt_del_service,"ax",%progbits
	.align	1
	.global	aci_gatt_del_service
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_del_service, %function
aci_gatt_del_service:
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
	ldr	r3, .L53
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
.L54:
	.align	2
.L53:
	.word	17301567
	.size	aci_gatt_del_service, .-aci_gatt_del_service
	.section	.text.aci_gatt_del_include_service,"ax",%progbits
	.align	1
	.global	aci_gatt_del_include_service
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_del_include_service, %function
aci_gatt_del_include_service:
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
	ldr	r3, .L58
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
.L59:
	.align	2
.L58:
	.word	17367103
	.size	aci_gatt_del_include_service, .-aci_gatt_del_include_service
	.section	.text.aci_gatt_set_event_mask,"ax",%progbits
	.align	1
	.global	aci_gatt_set_event_mask
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_set_event_mask, %function
aci_gatt_set_event_mask:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	str	r0, [sp, #32]
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r5, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L63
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
.L64:
	.align	2
.L63:
	.word	17432639
	.size	aci_gatt_set_event_mask, .-aci_gatt_set_event_mask
	.section	.text.aci_gatt_exchange_config,"ax",%progbits
	.align	1
	.global	aci_gatt_exchange_config
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_exchange_config, %function
aci_gatt_exchange_config:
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
	ldr	r2, .L68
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
.L69:
	.align	2
.L68:
	.word	17498175
	.size	aci_gatt_exchange_config, .-aci_gatt_exchange_config
	.section	.text.aci_att_find_info_req,"ax",%progbits
	.align	1
	.global	aci_att_find_info_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_att_find_info_req, %function
aci_att_find_info_req:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L73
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
.L74:
	.align	2
.L73:
	.word	17563711
	.size	aci_att_find_info_req, .-aci_att_find_info_req
	.section	.text.aci_att_find_by_type_value_req,"ax",%progbits
	.align	1
	.global	aci_att_find_by_type_value_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_att_find_by_type_value_req, %function
aci_att_find_by_type_value_req:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	ldrb	r5, [sp, #312]	@ zero_extendqisi2
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	ldr	r1, [sp, #316]
	strh	r3, [sp, #38]	@ movhi
	mov	r2, r5
	add	r0, sp, #41
	strb	r5, [sp, #40]
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L78
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #9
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
.L79:
	.align	2
.L78:
	.word	17629247
	.size	aci_att_find_by_type_value_req, .-aci_att_find_by_type_value_req
	.section	.text.aci_att_read_by_type_req,"ax",%progbits
	.align	1
	.global	aci_att_read_by_type_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_att_read_by_type_req, %function
aci_att_read_by_type_req:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	cmp	r3, #2
	sub	sp, sp, #292
	ite	eq
	moveq	r5, #16
	movne	r5, #2
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	ldr	r1, [sp, #312]
	strb	r3, [sp, #38]
	mov	r2, r5
	add	r0, sp, #39
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L85
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #7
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
.L86:
	.align	2
.L85:
	.word	17694783
	.size	aci_att_read_by_type_req, .-aci_att_read_by_type_req
	.section	.text.aci_att_read_by_group_type_req,"ax",%progbits
	.align	1
	.global	aci_att_read_by_group_type_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_att_read_by_group_type_req, %function
aci_att_read_by_group_type_req:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	cmp	r3, #2
	sub	sp, sp, #292
	ite	eq
	moveq	r5, #16
	movne	r5, #2
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	ldr	r1, [sp, #312]
	strb	r3, [sp, #38]
	mov	r2, r5
	add	r0, sp, #39
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L92
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #7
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
.L93:
	.align	2
.L92:
	.word	17760319
	.size	aci_att_read_by_group_type_req, .-aci_att_read_by_group_type_req
	.section	.text.aci_att_prepare_write_req,"ax",%progbits
	.align	1
	.global	aci_att_prepare_write_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_att_prepare_write_req, %function
aci_att_prepare_write_req:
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
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L97
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L98:
	.align	2
.L97:
	.word	17825855
	.size	aci_att_prepare_write_req, .-aci_att_prepare_write_req
	.section	.text.aci_att_execute_write_req,"ax",%progbits
	.align	1
	.global	aci_att_execute_write_req
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_att_execute_write_req, %function
aci_att_execute_write_req:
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
	ldr	r2, .L102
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
.L103:
	.align	2
.L102:
	.word	17891391
	.size	aci_att_execute_write_req, .-aci_att_execute_write_req
	.section	.text.aci_gatt_disc_all_primary_services,"ax",%progbits
	.align	1
	.global	aci_gatt_disc_all_primary_services
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_disc_all_primary_services, %function
aci_gatt_disc_all_primary_services:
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
	ldr	r2, .L107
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
.L108:
	.align	2
.L107:
	.word	17956927
	.size	aci_gatt_disc_all_primary_services, .-aci_gatt_disc_all_primary_services
	.section	.text.aci_gatt_disc_primary_service_by_uuid,"ax",%progbits
	.align	1
	.global	aci_gatt_disc_primary_service_by_uuid
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_disc_primary_service_by_uuid, %function
aci_gatt_disc_primary_service_by_uuid:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r3, r1
	sub	sp, sp, #292
	cmp	r3, #2
	ite	eq
	moveq	r4, #16
	movne	r4, #2
	movs	r6, #0
	mov	r1, r2
	strh	r0, [sp, #32]	@ movhi
	mov	r2, r4
	add	r0, sp, #35
	strb	r3, [sp, #34]
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L114
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L115:
	.align	2
.L114:
	.word	18022463
	.size	aci_gatt_disc_primary_service_by_uuid, .-aci_gatt_disc_primary_service_by_uuid
	.section	.text.aci_gatt_find_included_services,"ax",%progbits
	.align	1
	.global	aci_gatt_find_included_services
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_find_included_services, %function
aci_gatt_find_included_services:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L119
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
.L120:
	.align	2
.L119:
	.word	18087999
	.size	aci_gatt_find_included_services, .-aci_gatt_find_included_services
	.section	.text.aci_gatt_disc_all_char_of_service,"ax",%progbits
	.align	1
	.global	aci_gatt_disc_all_char_of_service
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_disc_all_char_of_service, %function
aci_gatt_disc_all_char_of_service:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L124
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
.L125:
	.align	2
.L124:
	.word	18153535
	.size	aci_gatt_disc_all_char_of_service, .-aci_gatt_disc_all_char_of_service
	.section	.text.aci_gatt_disc_char_by_uuid,"ax",%progbits
	.align	1
	.global	aci_gatt_disc_char_by_uuid
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_disc_char_by_uuid, %function
aci_gatt_disc_char_by_uuid:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	cmp	r3, #2
	sub	sp, sp, #292
	ite	eq
	moveq	r5, #16
	movne	r5, #2
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	ldr	r1, [sp, #312]
	strb	r3, [sp, #38]
	mov	r2, r5
	add	r0, sp, #39
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L131
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #7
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
.L132:
	.align	2
.L131:
	.word	18219071
	.size	aci_gatt_disc_char_by_uuid, .-aci_gatt_disc_char_by_uuid
	.section	.text.aci_gatt_disc_all_char_desc,"ax",%progbits
	.align	1
	.global	aci_gatt_disc_all_char_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_disc_all_char_desc, %function
aci_gatt_disc_all_char_desc:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L136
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
.L137:
	.align	2
.L136:
	.word	18284607
	.size	aci_gatt_disc_all_char_desc, .-aci_gatt_disc_all_char_desc
	.section	.text.aci_gatt_read_char_value,"ax",%progbits
	.align	1
	.global	aci_gatt_read_char_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_read_char_value, %function
aci_gatt_read_char_value:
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
	ldr	r2, .L141
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L142:
	.align	2
.L141:
	.word	18350143
	.size	aci_gatt_read_char_value, .-aci_gatt_read_char_value
	.section	.text.aci_gatt_read_using_char_uuid,"ax",%progbits
	.align	1
	.global	aci_gatt_read_using_char_uuid
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_read_using_char_uuid, %function
aci_gatt_read_using_char_uuid:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	cmp	r3, #2
	sub	sp, sp, #292
	ite	eq
	moveq	r5, #16
	movne	r5, #2
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	ldr	r1, [sp, #312]
	strb	r3, [sp, #38]
	mov	r2, r5
	add	r0, sp, #39
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L148
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #7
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
.L149:
	.align	2
.L148:
	.word	18415679
	.size	aci_gatt_read_using_char_uuid, .-aci_gatt_read_using_char_uuid
	.section	.text.aci_gatt_read_long_char_value,"ax",%progbits
	.align	1
	.global	aci_gatt_read_long_char_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_read_long_char_value, %function
aci_gatt_read_long_char_value:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L153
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
.L154:
	.align	2
.L153:
	.word	18481215
	.size	aci_gatt_read_long_char_value, .-aci_gatt_read_long_char_value
	.section	.text.aci_gatt_read_multiple_char_value,"ax",%progbits
	.align	1
	.global	aci_gatt_read_multiple_char_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_read_multiple_char_value, %function
aci_gatt_read_multiple_char_value:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r4, r1
	strb	r4, [sp, #34]
	lsls	r4, r4, #1
	movs	r6, #0
	mov	r1, r2
	strh	r0, [sp, #32]	@ movhi
	mov	r2, r4
	add	r0, sp, #35
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L158
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L159:
	.align	2
.L158:
	.word	18546751
	.size	aci_gatt_read_multiple_char_value, .-aci_gatt_read_multiple_char_value
	.section	.text.aci_gatt_write_char_value,"ax",%progbits
	.align	1
	.global	aci_gatt_write_char_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_write_char_value, %function
aci_gatt_write_char_value:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	add	r0, sp, #37
	mov	r1, r3
	mov	r4, r2
	strb	r2, [sp, #36]
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L163
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #5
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
.L164:
	.align	2
.L163:
	.word	18612287
	.size	aci_gatt_write_char_value, .-aci_gatt_write_char_value
	.section	.text.aci_gatt_write_long_char_value,"ax",%progbits
	.align	1
	.global	aci_gatt_write_long_char_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_write_long_char_value, %function
aci_gatt_write_long_char_value:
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
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L168
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L169:
	.align	2
.L168:
	.word	18677823
	.size	aci_gatt_write_long_char_value, .-aci_gatt_write_long_char_value
	.section	.text.aci_gatt_write_char_reliable,"ax",%progbits
	.align	1
	.global	aci_gatt_write_char_reliable
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_write_char_reliable, %function
aci_gatt_write_char_reliable:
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
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L173
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L174:
	.align	2
.L173:
	.word	18743359
	.size	aci_gatt_write_char_reliable, .-aci_gatt_write_char_reliable
	.section	.text.aci_gatt_write_long_char_desc,"ax",%progbits
	.align	1
	.global	aci_gatt_write_long_char_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_write_long_char_desc, %function
aci_gatt_write_long_char_desc:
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
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L178
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L179:
	.align	2
.L178:
	.word	18808895
	.size	aci_gatt_write_long_char_desc, .-aci_gatt_write_long_char_desc
	.section	.text.aci_gatt_read_long_char_desc,"ax",%progbits
	.align	1
	.global	aci_gatt_read_long_char_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_read_long_char_desc, %function
aci_gatt_read_long_char_desc:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L183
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
.L184:
	.align	2
.L183:
	.word	18874431
	.size	aci_gatt_read_long_char_desc, .-aci_gatt_read_long_char_desc
	.section	.text.aci_gatt_write_char_desc,"ax",%progbits
	.align	1
	.global	aci_gatt_write_char_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_write_char_desc, %function
aci_gatt_write_char_desc:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	add	r0, sp, #37
	mov	r1, r3
	mov	r4, r2
	strb	r2, [sp, #36]
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L188
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #5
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
.L189:
	.align	2
.L188:
	.word	18939967
	.size	aci_gatt_write_char_desc, .-aci_gatt_write_char_desc
	.section	.text.aci_gatt_read_char_desc,"ax",%progbits
	.align	1
	.global	aci_gatt_read_char_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_read_char_desc, %function
aci_gatt_read_char_desc:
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
	ldr	r2, .L193
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L194:
	.align	2
.L193:
	.word	19005503
	.size	aci_gatt_read_char_desc, .-aci_gatt_read_char_desc
	.section	.text.aci_gatt_write_without_resp,"ax",%progbits
	.align	1
	.global	aci_gatt_write_without_resp
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_write_without_resp, %function
aci_gatt_write_without_resp:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	add	r0, sp, #37
	mov	r1, r3
	mov	r4, r2
	strb	r2, [sp, #36]
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L198
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #5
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
.L199:
	.align	2
.L198:
	.word	19071039
	.size	aci_gatt_write_without_resp, .-aci_gatt_write_without_resp
	.section	.text.aci_gatt_signed_write_without_resp,"ax",%progbits
	.align	1
	.global	aci_gatt_signed_write_without_resp
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_signed_write_without_resp, %function
aci_gatt_signed_write_without_resp:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	add	r0, sp, #37
	mov	r1, r3
	mov	r4, r2
	strb	r2, [sp, #36]
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L203
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r5, sp, #32
	adds	r4, r4, #5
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
.L204:
	.align	2
.L203:
	.word	19136575
	.size	aci_gatt_signed_write_without_resp, .-aci_gatt_signed_write_without_resp
	.section	.text.aci_gatt_confirm_indication,"ax",%progbits
	.align	1
	.global	aci_gatt_confirm_indication
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_confirm_indication, %function
aci_gatt_confirm_indication:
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
	ldr	r3, .L208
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
.L209:
	.align	2
.L208:
	.word	19202111
	.size	aci_gatt_confirm_indication, .-aci_gatt_confirm_indication
	.section	.text.aci_gatt_write_resp,"ax",%progbits
	.align	1
	.global	aci_gatt_write_resp
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_write_resp, %function
aci_gatt_write_resp:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	ldrb	r5, [sp, #312]	@ zero_extendqisi2
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	ldr	r1, [sp, #316]
	strb	r3, [sp, #37]
	mov	r2, r5
	add	r0, sp, #39
	strb	r5, [sp, #38]
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L213
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #7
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
.L214:
	.align	2
.L213:
	.word	19267647
	.size	aci_gatt_write_resp, .-aci_gatt_write_resp
	.section	.text.aci_gatt_allow_read,"ax",%progbits
	.align	1
	.global	aci_gatt_allow_read
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_allow_read, %function
aci_gatt_allow_read:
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
	ldr	r3, .L218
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
.L219:
	.align	2
.L218:
	.word	19333183
	.size	aci_gatt_allow_read, .-aci_gatt_allow_read
	.section	.text.aci_gatt_set_security_permission,"ax",%progbits
	.align	1
	.global	aci_gatt_set_security_permission
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_set_security_permission, %function
aci_gatt_set_security_permission:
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
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L223
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #5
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
.L224:
	.align	2
.L223:
	.word	19398719
	.size	aci_gatt_set_security_permission, .-aci_gatt_set_security_permission
	.section	.text.aci_gatt_set_desc_value,"ax",%progbits
	.align	1
	.global	aci_gatt_set_desc_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_set_desc_value, %function
aci_gatt_set_desc_value:
	@ args = 8, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	ldrb	r5, [sp, #312]	@ zero_extendqisi2
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	ldr	r1, [sp, #316]
	strh	r3, [sp, #38]	@ movhi
	mov	r2, r5
	add	r0, sp, #41
	strb	r5, [sp, #40]
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L228
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #9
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
.L229:
	.align	2
.L228:
	.word	19464255
	.size	aci_gatt_set_desc_value, .-aci_gatt_set_desc_value
	.section	.text.aci_gatt_read_handle_value,"ax",%progbits
	.align	1
	.global	aci_gatt_read_handle_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_read_handle_value, %function
aci_gatt_read_handle_value:
	@ args = 8, pretend = 0, frame = 536
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #540
	add	r4, sp, #28
	mov	r9, r0
	mov	r8, r1
	mov	r7, r2
	movs	r1, #0
	movs	r2, #252
	mov	r0, r4
	mov	r6, r3
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #4
	strh	r9, [sp, #280]	@ movhi
	strh	r8, [sp, #282]	@ movhi
	strh	r7, [sp, #284]	@ movhi
	bl	Osal_MemSet
	ldr	r3, .L233
	str	r3, [sp, #4]
	movs	r3, #6
	strd	r3, r4, [sp, #16]
	add	r5, sp, #280
	movs	r3, #252
	movs	r1, #0
	add	r0, sp, #4
	str	r5, [sp, #12]
	str	r3, [sp, #24]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L232
	ldrb	r5, [sp, #28]	@ zero_extendqisi2
	cbnz	r5, .L231
	ldr	r3, [sp, #28]
	ldr	r0, [sp, #572]
	ubfx	r3, r3, #8, #16
	strh	r3, [r6]	@ movhi
	ldrh	r2, [sp, #31]	@ unaligned
	ldr	r3, [sp, #568]
	add	r1, sp, #33
	strh	r2, [r3]	@ movhi
	uxth	r2, r2
	bl	Osal_MemCpy
.L231:
	mov	r0, r5
	add	sp, sp, #540
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L232:
	movs	r5, #255
	b	.L231
.L234:
	.align	2
.L233:
	.word	19529791
	.size	aci_gatt_read_handle_value, .-aci_gatt_read_handle_value
	.section	.text.aci_gatt_update_char_value_ext,"ax",%progbits
	.align	1
	.global	aci_gatt_update_char_value_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_update_char_value_ext, %function
aci_gatt_update_char_value_ext:
	@ args = 16, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r7, #0
	ldrb	r5, [sp, #320]	@ zero_extendqisi2
	strb	r3, [sp, #38]
	ldrh	r3, [sp, #312]
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strh	r2, [sp, #36]	@ movhi
	ldr	r1, [sp, #324]
	strh	r3, [sp, #39]	@ unaligned
	mov	r2, r5
	ldrh	r3, [sp, #316]
	strh	r3, [sp, #41]	@ unaligned
	add	r0, sp, #44
	strb	r5, [sp, #43]
	strb	r7, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r7
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L238
	str	r3, [sp, #8]
	add	r6, sp, #7
	movs	r3, #1
	add	r4, sp, #32
	adds	r5, r5, #12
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
.L239:
	.align	2
.L238:
	.word	19660863
	.size	aci_gatt_update_char_value_ext, .-aci_gatt_update_char_value_ext
	.section	.text.aci_gatt_deny_read,"ax",%progbits
	.align	1
	.global	aci_gatt_deny_read
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_deny_read, %function
aci_gatt_deny_read:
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
	ldr	r3, .L243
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
.L244:
	.align	2
.L243:
	.word	19726399
	.size	aci_gatt_deny_read, .-aci_gatt_deny_read
	.section	.text.aci_gatt_set_access_permission,"ax",%progbits
	.align	1
	.global	aci_gatt_set_access_permission
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_set_access_permission, %function
aci_gatt_set_access_permission:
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
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L248
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #5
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
.L249:
	.align	2
.L248:
	.word	19791935
	.size	aci_gatt_set_access_permission, .-aci_gatt_set_access_permission
	.section	.text.aci_gatt_store_db,"ax",%progbits
	.align	1
	.global	aci_gatt_store_db
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_store_db, %function
aci_gatt_store_db:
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
	ldr	r3, .L253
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
.L254:
	.align	2
.L253:
	.word	19923007
	.size	aci_gatt_store_db, .-aci_gatt_store_db
	.section	.text.aci_gatt_send_mult_notification,"ax",%progbits
	.align	1
	.global	aci_gatt_send_mult_notification
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_send_mult_notification, %function
aci_gatt_send_mult_notification:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r4, r1
	strb	r4, [sp, #34]
	lsls	r4, r4, #1
	movs	r6, #0
	mov	r1, r2
	strh	r0, [sp, #32]	@ movhi
	mov	r2, r4
	add	r0, sp, #35
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L258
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
.L259:
	.align	2
.L258:
	.word	19988543
	.size	aci_gatt_send_mult_notification, .-aci_gatt_send_mult_notification
	.section	.text.aci_gatt_read_multiple_var_char_value,"ax",%progbits
	.align	1
	.global	aci_gatt_read_multiple_var_char_value
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_gatt_read_multiple_var_char_value, %function
aci_gatt_read_multiple_var_char_value:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r4, r1
	strb	r4, [sp, #34]
	lsls	r4, r4, #1
	movs	r6, #0
	mov	r1, r2
	strh	r0, [sp, #32]	@ movhi
	mov	r2, r4
	add	r0, sp, #35
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L263
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L264:
	.align	2
.L263:
	.word	20054079
	.size	aci_gatt_read_multiple_var_char_value, .-aci_gatt_read_multiple_var_char_value
