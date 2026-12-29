@ Main firmware build of lib/stm32wb_copro/wpan/ble/core/auto/ble_hal_aci.c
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
	.file	"ble_hal_aci.c"
	.text
	.section	.text.aci_hal_get_fw_build_number,"ax",%progbits
	.align	1
	.global	aci_hal_get_fw_build_number
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_get_fw_build_number, %function
aci_hal_get_fw_build_number:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	add	r5, sp, #4
	movs	r2, #3
	movs	r1, #0
	mov	r4, r0
	mov	r0, r5
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	movs	r3, #63
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #3
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L3
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L2
	ldr	r3, [sp, #4]
	ubfx	r3, r3, #8, #16
	strh	r3, [r4]	@ movhi
.L2:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L3:
	movs	r0, #255
	b	.L2
	.size	aci_hal_get_fw_build_number, .-aci_hal_get_fw_build_number
	.section	.text.aci_hal_write_config_data,"ax",%progbits
	.align	1
	.global	aci_hal_write_config_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_write_config_data, %function
aci_hal_write_config_data:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r4, r1
	movs	r6, #0
	mov	r1, r2
	strb	r0, [sp, #32]
	mov	r2, r4
	add	r0, sp, #34
	strb	r4, [sp, #33]
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L7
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
.L8:
	.align	2
.L7:
	.word	786495
	.size	aci_hal_write_config_data, .-aci_hal_write_config_data
	.section	.text.aci_hal_read_config_data,"ax",%progbits
	.align	1
	.global	aci_hal_read_config_data
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_read_config_data, %function
aci_hal_read_config_data:
	@ args = 0, pretend = 0, frame = 536
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #536
	add	r4, sp, #28
	mov	r5, r0
	mov	r7, r1
	mov	r6, r2
	movs	r1, #0
	movs	r2, #252
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #4
	strb	r5, [sp, #280]
	bl	Osal_MemSet
	ldr	r3, .L12
	str	r3, [sp, #4]
	movs	r3, #1
	strd	r3, r4, [sp, #16]
	add	r8, sp, #280
	movs	r3, #252
	movs	r1, #0
	add	r0, sp, #4
	str	r8, [sp, #12]
	str	r3, [sp, #24]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L11
	ldrb	r5, [sp, #28]	@ zero_extendqisi2
	cbnz	r5, .L10
	ldrb	r2, [sp, #29]	@ zero_extendqisi2
	strb	r2, [r7]
	add	r1, sp, #30
	mov	r0, r6
	bl	Osal_MemCpy
.L10:
	mov	r0, r5
	add	sp, sp, #536
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L11:
	movs	r5, #255
	b	.L10
.L13:
	.align	2
.L12:
	.word	852031
	.size	aci_hal_read_config_data, .-aci_hal_read_config_data
	.section	.text.aci_hal_set_tx_power_level,"ax",%progbits
	.align	1
	.global	aci_hal_set_tx_power_level
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_set_tx_power_level, %function
aci_hal_set_tx_power_level:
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
	ldr	r3, .L17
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
.L18:
	.align	2
.L17:
	.word	983103
	.size	aci_hal_set_tx_power_level, .-aci_hal_set_tx_power_level
	.section	.text.aci_hal_le_tx_test_packet_number,"ax",%progbits
	.align	1
	.global	aci_hal_le_tx_test_packet_number
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_le_tx_test_packet_number, %function
aci_hal_le_tx_test_packet_number:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #32
	movs	r2, #5
	movs	r1, #0
	mov	r4, r0
	mov	r0, sp
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L22
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #5
	add	r0, sp, #8
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L21
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L20
	ldr	r3, [sp, #1]	@ unaligned
	str	r3, [r4]
.L20:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L21:
	movs	r0, #255
	b	.L20
.L23:
	.align	2
.L22:
	.word	1310783
	.size	aci_hal_le_tx_test_packet_number, .-aci_hal_le_tx_test_packet_number
	.section	.text.aci_hal_tone_start,"ax",%progbits
	.align	1
	.global	aci_hal_tone_start
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_tone_start, %function
aci_hal_tone_start:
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
	ldr	r3, .L27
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
.L28:
	.align	2
.L27:
	.word	1376319
	.size	aci_hal_tone_start, .-aci_hal_tone_start
	.section	.text.aci_hal_tone_stop,"ax",%progbits
	.align	1
	.global	aci_hal_tone_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_tone_stop, %function
aci_hal_tone_stop:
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
	ldr	r3, .L32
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
.L33:
	.align	2
.L32:
	.word	1441855
	.size	aci_hal_tone_stop, .-aci_hal_tone_stop
	.section	.text.aci_hal_get_link_status,"ax",%progbits
	.align	1
	.global	aci_hal_get_link_status
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_get_link_status, %function
aci_hal_get_link_status:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #56
	add	r4, sp, #28
	movs	r2, #25
	mov	r6, r0
	mov	r5, r1
	mov	r0, r4
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #4
	bl	Osal_MemSet
	ldr	r3, .L37
	str	r3, [sp, #4]
	movs	r1, #0
	movs	r3, #25
	add	r0, sp, #4
	str	r4, [sp, #20]
	str	r3, [sp, #24]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L36
	ldrb	r4, [sp, #28]	@ zero_extendqisi2
	cbnz	r4, .L35
	movs	r2, #8
	add	r1, sp, #29
	mov	r0, r6
	bl	Osal_MemCpy
	movs	r2, #16
	add	r1, sp, #37
	mov	r0, r5
	bl	Osal_MemCpy
.L35:
	mov	r0, r4
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, pc}
.L36:
	movs	r4, #255
	b	.L35
.L38:
	.align	2
.L37:
	.word	1507391
	.size	aci_hal_get_link_status, .-aci_hal_get_link_status
	.section	.text.aci_hal_set_radio_activity_mask,"ax",%progbits
	.align	1
	.global	aci_hal_set_radio_activity_mask
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_set_radio_activity_mask, %function
aci_hal_set_radio_activity_mask:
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
	ldr	r3, .L42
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
.L43:
	.align	2
.L42:
	.word	1572927
	.size	aci_hal_set_radio_activity_mask, .-aci_hal_set_radio_activity_mask
	.section	.text.aci_hal_get_anchor_period,"ax",%progbits
	.align	1
	.global	aci_hal_get_anchor_period
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_get_anchor_period, %function
aci_hal_get_anchor_period:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #40
	add	r6, sp, #4
	movs	r2, #9
	mov	r5, r0
	mov	r4, r1
	mov	r0, r6
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #16
	bl	Osal_MemSet
	ldr	r3, .L47
	str	r3, [sp, #16]
	movs	r1, #0
	movs	r3, #9
	add	r0, sp, #16
	str	r6, [sp, #32]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L46
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L45
	ldr	r3, [sp, #5]	@ unaligned
	str	r3, [r5]
	ldr	r3, [sp, #9]	@ unaligned
	str	r3, [r4]
.L45:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L46:
	movs	r0, #255
	b	.L45
.L48:
	.align	2
.L47:
	.word	1638463
	.size	aci_hal_get_anchor_period, .-aci_hal_get_anchor_period
	.section	.text.aci_hal_set_event_mask,"ax",%progbits
	.align	1
	.global	aci_hal_set_event_mask
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_set_event_mask, %function
aci_hal_set_event_mask:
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
	ldr	r3, .L52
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
.L53:
	.align	2
.L52:
	.word	1703999
	.size	aci_hal_set_event_mask, .-aci_hal_set_event_mask
	.section	.text.aci_hal_get_pm_debug_info,"ax",%progbits
	.align	1
	.global	aci_hal_get_pm_debug_info
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_get_pm_debug_info, %function
aci_hal_get_pm_debug_info:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #36
	add	r7, sp, #4
	mov	r6, r0
	mov	r5, r1
	mov	r4, r2
	movs	r1, #0
	movs	r2, #4
	mov	r0, r7
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L57
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #4
	add	r0, sp, #8
	str	r7, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L56
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L55
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r6]
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	strb	r3, [r5]
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	strb	r3, [r4]
.L55:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L56:
	movs	r0, #255
	b	.L55
.L58:
	.align	2
.L57:
	.word	1835071
	.size	aci_hal_get_pm_debug_info, .-aci_hal_get_pm_debug_info
	.section	.text.aci_hal_set_peripheral_latency,"ax",%progbits
	.align	1
	.global	aci_hal_set_peripheral_latency
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_set_peripheral_latency, %function
aci_hal_set_peripheral_latency:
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
	ldr	r3, .L62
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
.L63:
	.align	2
.L62:
	.word	2097215
	.size	aci_hal_set_peripheral_latency, .-aci_hal_set_peripheral_latency
	.section	.text.aci_hal_read_rssi,"ax",%progbits
	.align	1
	.global	aci_hal_read_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_read_rssi, %function
aci_hal_read_rssi:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	add	r5, sp, #4
	movs	r2, #2
	movs	r1, #0
	mov	r4, r0
	mov	r0, r5
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L67
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #2
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L66
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L65
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r4]
.L65:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L66:
	movs	r0, #255
	b	.L65
.L68:
	.align	2
.L67:
	.word	2228287
	.size	aci_hal_read_rssi, .-aci_hal_read_rssi
	.section	.text.aci_hal_ead_encrypt_decrypt,"ax",%progbits
	.align	1
	.global	aci_hal_ead_encrypt_decrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_ead_encrypt_decrypt, %function
aci_hal_ead_encrypt_decrypt:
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
	mov	r4, r3
	bl	Osal_MemSet
	movs	r2, #16
	mov	r1, r8
	addw	r0, sp, #281
	strb	r9, [sp, #280]
	bl	Osal_MemCpy
	movs	r2, #8
	mov	r1, r7
	addw	r0, sp, #297
	bl	Osal_MemCpy
	mov	r2, r4
	ldr	r1, [sp, #568]
	strh	r4, [sp, #305]	@ unaligned
	addw	r0, sp, #307
	bl	Osal_MemCpy
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #4
	bl	Osal_MemSet
	ldr	r3, .L72
	str	r3, [sp, #4]
	add	r6, sp, #280
	movs	r3, #252
	adds	r4, r4, #27
	movs	r1, #0
	add	r0, sp, #4
	strd	r4, r5, [sp, #16]
	str	r6, [sp, #12]
	str	r3, [sp, #24]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L71
	ldrb	r4, [sp, #28]	@ zero_extendqisi2
	cbnz	r4, .L70
	ldrh	r2, [sp, #29]	@ unaligned
	ldr	r3, [sp, #572]
	ldr	r0, [sp, #576]
	strh	r2, [r3]	@ movhi
	add	r1, sp, #31
	uxth	r2, r2
	bl	Osal_MemCpy
.L70:
	mov	r0, r4
	add	sp, sp, #540
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L71:
	movs	r4, #255
	b	.L70
.L73:
	.align	2
.L72:
	.word	3080255
	.size	aci_hal_ead_encrypt_decrypt, .-aci_hal_ead_encrypt_decrypt
	.section	.text.aci_hal_read_radio_reg,"ax",%progbits
	.align	1
	.global	aci_hal_read_radio_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_read_radio_reg, %function
aci_hal_read_radio_reg:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	add	r4, sp, #4
	mov	r6, r0
	movs	r2, #2
	mov	r5, r1
	mov	r0, r4
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strb	r6, [sp, #32]
	bl	Osal_MemSet
	ldr	r3, .L77
	str	r3, [sp, #8]
	movs	r3, #1
	strd	r3, r4, [sp, #20]
	add	r7, sp, #32
	movs	r3, #2
	movs	r1, #0
	add	r0, sp, #8
	str	r7, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L76
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L75
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r5]
.L75:
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L76:
	movs	r0, #255
	b	.L75
.L78:
	.align	2
.L77:
	.word	3145791
	.size	aci_hal_read_radio_reg, .-aci_hal_read_radio_reg
	.section	.text.aci_hal_write_radio_reg,"ax",%progbits
	.align	1
	.global	aci_hal_write_radio_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_write_radio_reg, %function
aci_hal_write_radio_reg:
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
	ldr	r3, .L82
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
.L83:
	.align	2
.L82:
	.word	3211327
	.size	aci_hal_write_radio_reg, .-aci_hal_write_radio_reg
	.section	.text.aci_hal_read_raw_rssi,"ax",%progbits
	.align	1
	.global	aci_hal_read_raw_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_read_raw_rssi, %function
aci_hal_read_raw_rssi:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	add	r4, sp, #4
	movs	r2, #4
	movs	r1, #0
	mov	r5, r0
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L87
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #4
	add	r0, sp, #8
	str	r4, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L86
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	cbnz	r4, .L85
	movs	r2, #3
	add	r1, sp, #5
	mov	r0, r5
	bl	Osal_MemCpy
.L85:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L86:
	movs	r4, #255
	b	.L85
.L88:
	.align	2
.L87:
	.word	3276863
	.size	aci_hal_read_raw_rssi, .-aci_hal_read_raw_rssi
	.section	.text.aci_hal_rx_start,"ax",%progbits
	.align	1
	.global	aci_hal_rx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_rx_start, %function
aci_hal_rx_start:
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
	ldr	r3, .L92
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
.L93:
	.align	2
.L92:
	.word	3342399
	.size	aci_hal_rx_start, .-aci_hal_rx_start
	.section	.text.aci_hal_rx_stop,"ax",%progbits
	.align	1
	.global	aci_hal_rx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_rx_stop, %function
aci_hal_rx_stop:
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
	ldr	r3, .L97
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
.L98:
	.align	2
.L97:
	.word	3407935
	.size	aci_hal_rx_stop, .-aci_hal_rx_stop
	.section	.text.aci_hal_stack_reset,"ax",%progbits
	.align	1
	.global	aci_hal_stack_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	aci_hal_stack_reset, %function
aci_hal_stack_reset:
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
	ldr	r3, .L102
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
.L103:
	.align	2
.L102:
	.word	3866687
	.size	aci_hal_stack_reset, .-aci_hal_stack_reset
