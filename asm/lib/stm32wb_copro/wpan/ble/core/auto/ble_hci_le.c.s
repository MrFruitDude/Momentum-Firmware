@ Main firmware build of lib/stm32wb_copro/wpan/ble/core/auto/ble_hci_le.c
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
	.file	"ble_hci_le.c"
	.text
	.section	.text.hci_disconnect,"ax",%progbits
	.align	1
	.global	hci_disconnect
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_disconnect, %function
hci_disconnect:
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
	ldr	r2, .L4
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
.L5:
	.align	2
.L4:
	.word	393217
	.size	hci_disconnect, .-hci_disconnect
	.section	.text.hci_read_remote_version_information,"ax",%progbits
	.align	1
	.global	hci_read_remote_version_information
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_read_remote_version_information, %function
hci_read_remote_version_information:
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
	ldr	r2, .L9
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
.L10:
	.align	2
.L9:
	.word	1900545
	.size	hci_read_remote_version_information, .-hci_read_remote_version_information
	.section	.text.hci_set_event_mask,"ax",%progbits
	.align	1
	.global	hci_set_event_mask
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_set_event_mask, %function
hci_set_event_mask:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	add	r6, sp, #32
	movs	r5, #0
	mov	r1, r0
	movs	r2, #8
	mov	r0, r6
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L14
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #8
	strd	r3, r4, [sp, #20]
	mov	r1, r5
	movs	r3, #1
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
.L15:
	.align	2
.L14:
	.word	65539
	.size	hci_set_event_mask, .-hci_set_event_mask
	.section	.text.hci_reset,"ax",%progbits
	.align	1
	.global	hci_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_reset, %function
hci_reset:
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
	mov	r3, #196611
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
	.size	hci_reset, .-hci_reset
	.section	.text.hci_read_transmit_power_level,"ax",%progbits
	.align	1
	.global	hci_read_transmit_power_level
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_read_transmit_power_level, %function
hci_read_transmit_power_level:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #288
	add	r4, sp, #4
	mov	r8, r0
	mov	r7, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #4
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strh	r8, [sp, #32]	@ movhi
	strb	r7, [sp, #34]
	bl	Osal_MemSet
	ldr	r3, .L22
	str	r3, [sp, #8]
	movs	r3, #3
	strd	r3, r4, [sp, #20]
	add	r6, sp, #32
	movs	r3, #4
	movs	r1, #0
	add	r0, sp, #8
	str	r6, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L21
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L20
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	strb	r3, [r5]
.L20:
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L21:
	movs	r0, #255
	b	.L20
.L23:
	.align	2
.L22:
	.word	2949123
	.size	hci_read_transmit_power_level, .-hci_read_transmit_power_level
	.section	.text.hci_set_controller_to_host_flow_control,"ax",%progbits
	.align	1
	.global	hci_set_controller_to_host_flow_control
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_set_controller_to_host_flow_control, %function
hci_set_controller_to_host_flow_control:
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
	ldr	r3, .L27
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
.L28:
	.align	2
.L27:
	.word	3211267
	.size	hci_set_controller_to_host_flow_control, .-hci_set_controller_to_host_flow_control
	.section	.text.hci_host_buffer_size,"ax",%progbits
	.align	1
	.global	hci_host_buffer_size
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_host_buffer_size, %function
hci_host_buffer_size:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strb	r1, [sp, #34]
	strh	r2, [sp, #35]	@ unaligned
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strh	r3, [sp, #37]	@ unaligned
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L32
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #7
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
.L33:
	.align	2
.L32:
	.word	3342339
	.size	hci_host_buffer_size, .-hci_host_buffer_size
	.section	.text.hci_host_number_of_completed_packets,"ax",%progbits
	.align	1
	.global	hci_host_number_of_completed_packets
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_host_number_of_completed_packets, %function
hci_host_number_of_completed_packets:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	lsls	r4, r0, #2
	movs	r6, #0
	strb	r0, [sp, #32]
	mov	r2, r4
	add	r0, sp, #33
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L37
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
.L38:
	.align	2
.L37:
	.word	3473411
	.size	hci_host_number_of_completed_packets, .-hci_host_number_of_completed_packets
	.section	.text.hci_read_local_version_information,"ax",%progbits
	.align	1
	.global	hci_read_local_version_information
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_read_local_version_information, %function
hci_read_local_version_information:
	@ args = 4, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #40
	add	r8, sp, #4
	mov	r7, r0
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #9
	mov	r0, r8
	mov	r4, r3
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #16
	bl	Osal_MemSet
	ldr	r3, .L42
	str	r3, [sp, #16]
	movs	r1, #0
	movs	r3, #9
	add	r0, sp, #16
	str	r8, [sp, #32]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L41
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L40
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r7]
	ldrh	r3, [sp, #6]
	strh	r3, [r6]	@ movhi
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	strb	r3, [r5]
	ldr	r3, [sp, #8]
	ubfx	r3, r3, #8, #16
	strh	r3, [r4]	@ movhi
	ldrb	r2, [sp, #12]	@ zero_extendqisi2
	ldrb	r3, [sp, #11]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #8
	ldr	r2, [sp, #64]
	strh	r3, [r2]	@ movhi
.L40:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L41:
	movs	r0, #255
	b	.L40
.L43:
	.align	2
.L42:
	.word	65540
	.size	hci_read_local_version_information, .-hci_read_local_version_information
	.section	.text.hci_read_local_supported_commands,"ax",%progbits
	.align	1
	.global	hci_read_local_supported_commands
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_read_local_supported_commands, %function
hci_read_local_supported_commands:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #100
	add	r4, sp, #28
	movs	r2, #65
	movs	r1, #0
	mov	r5, r0
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #4
	bl	Osal_MemSet
	ldr	r3, .L47
	str	r3, [sp, #4]
	movs	r1, #0
	movs	r3, #65
	add	r0, sp, #4
	str	r4, [sp, #20]
	str	r3, [sp, #24]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L46
	ldrb	r4, [sp, #28]	@ zero_extendqisi2
	cbnz	r4, .L45
	movs	r2, #64
	add	r1, sp, #29
	mov	r0, r5
	bl	Osal_MemCpy
.L45:
	mov	r0, r4
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, pc}
.L46:
	movs	r4, #255
	b	.L45
.L48:
	.align	2
.L47:
	.word	131076
	.size	hci_read_local_supported_commands, .-hci_read_local_supported_commands
	.section	.text.hci_read_local_supported_features,"ax",%progbits
	.align	1
	.global	hci_read_local_supported_features
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_read_local_supported_features, %function
hci_read_local_supported_features:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #44
	add	r4, sp, #4
	movs	r2, #9
	movs	r1, #0
	mov	r5, r0
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #16
	bl	Osal_MemSet
	ldr	r3, .L52
	str	r3, [sp, #16]
	movs	r1, #0
	movs	r3, #9
	add	r0, sp, #16
	str	r4, [sp, #32]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L51
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	cbnz	r4, .L50
	movs	r2, #8
	add	r1, sp, #5
	mov	r0, r5
	bl	Osal_MemCpy
.L50:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L51:
	movs	r4, #255
	b	.L50
.L53:
	.align	2
.L52:
	.word	196612
	.size	hci_read_local_supported_features, .-hci_read_local_supported_features
	.section	.text.hci_read_bd_addr,"ax",%progbits
	.align	1
	.global	hci_read_bd_addr
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_read_bd_addr, %function
hci_read_bd_addr:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	movs	r2, #7
	movs	r1, #0
	mov	r5, r0
	mov	r0, sp
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L57
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #7
	add	r0, sp, #8
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L56
	ldrb	r4, [sp]	@ zero_extendqisi2
	cbnz	r4, .L55
	movs	r2, #6
	add	r1, sp, #1
	mov	r0, r5
	bl	Osal_MemCpy
.L55:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L56:
	movs	r4, #255
	b	.L55
.L58:
	.align	2
.L57:
	.word	589828
	.size	hci_read_bd_addr, .-hci_read_bd_addr
	.section	.text.hci_read_rssi,"ax",%progbits
	.align	1
	.global	hci_read_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_read_rssi, %function
hci_read_rssi:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	add	r4, sp, #4
	mov	r6, r0
	movs	r2, #4
	mov	r5, r1
	mov	r0, r4
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strh	r6, [sp, #32]	@ movhi
	bl	Osal_MemSet
	mov	r3, #327685
	str	r3, [sp, #8]
	movs	r3, #2
	strd	r3, r4, [sp, #20]
	add	r7, sp, #32
	movs	r3, #4
	movs	r1, #0
	add	r0, sp, #8
	str	r7, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L61
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L60
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	strb	r3, [r5]
.L60:
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L61:
	movs	r0, #255
	b	.L60
	.size	hci_read_rssi, .-hci_read_rssi
	.section	.text.hci_le_set_event_mask,"ax",%progbits
	.align	1
	.global	hci_le_set_event_mask
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_event_mask, %function
hci_le_set_event_mask:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	add	r6, sp, #32
	movs	r5, #0
	mov	r1, r0
	movs	r2, #8
	mov	r0, r6
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L65
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #8
	strd	r3, r4, [sp, #20]
	mov	r1, r5
	movs	r3, #1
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
.L66:
	.align	2
.L65:
	.word	65544
	.size	hci_le_set_event_mask, .-hci_le_set_event_mask
	.section	.text.hci_le_read_buffer_size,"ax",%progbits
	.align	1
	.global	hci_le_read_buffer_size
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_buffer_size, %function
hci_le_read_buffer_size:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #32
	add	r6, sp, #4
	movs	r2, #4
	mov	r5, r0
	mov	r4, r1
	mov	r0, r6
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L70
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #4
	add	r0, sp, #8
	str	r6, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L69
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L68
	ldr	r3, [sp, #4]
	ubfx	r3, r3, #8, #16
	strh	r3, [r5]	@ movhi
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	strb	r3, [r4]
.L68:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L69:
	movs	r0, #255
	b	.L68
.L71:
	.align	2
.L70:
	.word	131080
	.size	hci_le_read_buffer_size, .-hci_le_read_buffer_size
	.section	.text.hci_le_read_local_supported_features,"ax",%progbits
	.align	1
	.global	hci_le_read_local_supported_features
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_local_supported_features, %function
hci_le_read_local_supported_features:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #44
	add	r4, sp, #4
	movs	r2, #9
	movs	r1, #0
	mov	r5, r0
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #16
	bl	Osal_MemSet
	ldr	r3, .L75
	str	r3, [sp, #16]
	movs	r1, #0
	movs	r3, #9
	add	r0, sp, #16
	str	r4, [sp, #32]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L74
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	cbnz	r4, .L73
	movs	r2, #8
	add	r1, sp, #5
	mov	r0, r5
	bl	Osal_MemCpy
.L73:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L74:
	movs	r4, #255
	b	.L73
.L76:
	.align	2
.L75:
	.word	196616
	.size	hci_le_read_local_supported_features, .-hci_le_read_local_supported_features
	.section	.text.hci_le_set_random_address,"ax",%progbits
	.align	1
	.global	hci_le_set_random_address
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_random_address, %function
hci_le_set_random_address:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	add	r6, sp, #32
	movs	r5, #0
	mov	r1, r0
	movs	r2, #6
	mov	r0, r6
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L80
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #6
	strd	r3, r4, [sp, #20]
	mov	r1, r5
	movs	r3, #1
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
.L81:
	.align	2
.L80:
	.word	327688
	.size	hci_le_set_random_address, .-hci_le_set_random_address
	.section	.text.hci_le_set_advertising_parameters,"ax",%progbits
	.align	1
	.global	hci_le_set_advertising_parameters
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_advertising_parameters, %function
hci_le_set_advertising_parameters:
	@ args = 16, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strh	r1, [sp, #34]	@ movhi
	strb	r2, [sp, #36]
	ldr	r1, [sp, #308]
	strb	r3, [sp, #37]
	movs	r2, #6
	ldrb	r3, [sp, #304]	@ zero_extendqisi2
	strb	r3, [sp, #38]
	add	r0, sp, #39
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	ldrb	r3, [sp, #312]	@ zero_extendqisi2
	strb	r3, [sp, #45]
	movs	r2, #24
	ldrb	r3, [sp, #316]	@ zero_extendqisi2
	strb	r3, [sp, #46]
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L85
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #15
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
.L86:
	.align	2
.L85:
	.word	393224
	.size	hci_le_set_advertising_parameters, .-hci_le_set_advertising_parameters
	.section	.text.hci_le_read_advertising_physical_channel_tx_power,"ax",%progbits
	.align	1
	.global	hci_le_read_advertising_physical_channel_tx_power
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_advertising_physical_channel_tx_power, %function
hci_le_read_advertising_physical_channel_tx_power:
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
	ldr	r3, .L90
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #2
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L89
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L88
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r4]
.L88:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L89:
	movs	r0, #255
	b	.L88
.L91:
	.align	2
.L90:
	.word	458760
	.size	hci_le_read_advertising_physical_channel_tx_power, .-hci_le_read_advertising_physical_channel_tx_power
	.section	.text.hci_le_set_advertising_data,"ax",%progbits
	.align	1
	.global	hci_le_set_advertising_data
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_advertising_data, %function
hci_le_set_advertising_data:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strb	r0, [sp, #32]
	movs	r2, #31
	add	r0, sp, #33
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	mov	r3, #524296
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #32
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
	.size	hci_le_set_advertising_data, .-hci_le_set_advertising_data
	.section	.text.hci_le_set_scan_response_data,"ax",%progbits
	.align	1
	.global	hci_le_set_scan_response_data
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_scan_response_data, %function
hci_le_set_scan_response_data:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r5, #0
	strb	r0, [sp, #32]
	movs	r2, #31
	add	r0, sp, #33
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L98
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #32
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
.L99:
	.align	2
.L98:
	.word	589832
	.size	hci_le_set_scan_response_data, .-hci_le_set_scan_response_data
	.section	.text.hci_le_set_advertising_enable,"ax",%progbits
	.align	1
	.global	hci_le_set_advertising_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_advertising_enable, %function
hci_le_set_advertising_enable:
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
	ldr	r3, .L103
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
.L104:
	.align	2
.L103:
	.word	655368
	.size	hci_le_set_advertising_enable, .-hci_le_set_advertising_enable
	.section	.text.hci_le_set_scan_parameters,"ax",%progbits
	.align	1
	.global	hci_le_set_scan_parameters
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_scan_parameters, %function
hci_le_set_scan_parameters:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strh	r1, [sp, #33]	@ unaligned
	strh	r2, [sp, #35]	@ unaligned
	strb	r3, [sp, #37]
	movs	r2, #24
	ldrb	r3, [sp, #304]	@ zero_extendqisi2
	strb	r3, [sp, #38]
	mov	r1, r6
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L108
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #7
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
.L109:
	.align	2
.L108:
	.word	720904
	.size	hci_le_set_scan_parameters, .-hci_le_set_scan_parameters
	.section	.text.hci_le_set_scan_enable,"ax",%progbits
	.align	1
	.global	hci_le_set_scan_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_scan_enable, %function
hci_le_set_scan_enable:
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
	ldr	r3, .L113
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
.L114:
	.align	2
.L113:
	.word	786440
	.size	hci_le_set_scan_enable, .-hci_le_set_scan_enable
	.section	.text.hci_le_create_connection,"ax",%progbits
	.align	1
	.global	hci_le_create_connection
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_create_connection, %function
hci_le_create_connection:
	@ args = 32, pretend = 0, frame = 288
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
	ldrh	r3, [sp, #312]
	strh	r3, [sp, #45]	@ unaligned
	ldrh	r3, [sp, #316]
	strh	r3, [sp, #47]	@ unaligned
	ldrh	r3, [sp, #320]
	strh	r3, [sp, #49]	@ unaligned
	ldrh	r3, [sp, #324]
	strh	r3, [sp, #51]	@ unaligned
	ldrh	r3, [sp, #328]
	strh	r3, [sp, #53]	@ unaligned
	mov	r1, r6
	ldrh	r3, [sp, #332]
	strh	r3, [sp, #55]	@ unaligned
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L118
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #25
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
.L119:
	.align	2
.L118:
	.word	851976
	.size	hci_le_create_connection, .-hci_le_create_connection
	.section	.text.hci_le_create_connection_cancel,"ax",%progbits
	.align	1
	.global	hci_le_create_connection_cancel
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_create_connection_cancel, %function
hci_le_create_connection_cancel:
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
	ldr	r3, .L123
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
.L124:
	.align	2
.L123:
	.word	917512
	.size	hci_le_create_connection_cancel, .-hci_le_create_connection_cancel
	.section	.text.hci_le_read_filter_accept_list_size,"ax",%progbits
	.align	1
	.global	hci_le_read_filter_accept_list_size
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_filter_accept_list_size, %function
hci_le_read_filter_accept_list_size:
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
	ldr	r3, .L128
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #2
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L127
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L126
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r4]
.L126:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L127:
	movs	r0, #255
	b	.L126
.L129:
	.align	2
.L128:
	.word	983048
	.size	hci_le_read_filter_accept_list_size, .-hci_le_read_filter_accept_list_size
	.section	.text.hci_le_clear_filter_accept_list,"ax",%progbits
	.align	1
	.global	hci_le_clear_filter_accept_list
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_clear_filter_accept_list, %function
hci_le_clear_filter_accept_list:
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
	ldr	r3, .L133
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
.L134:
	.align	2
.L133:
	.word	1048584
	.size	hci_le_clear_filter_accept_list, .-hci_le_clear_filter_accept_list
	.section	.text.hci_le_add_device_to_filter_accept_list,"ax",%progbits
	.align	1
	.global	hci_le_add_device_to_filter_accept_list
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_add_device_to_filter_accept_list, %function
hci_le_add_device_to_filter_accept_list:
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
	ldr	r3, .L138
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
.L139:
	.align	2
.L138:
	.word	1114120
	.size	hci_le_add_device_to_filter_accept_list, .-hci_le_add_device_to_filter_accept_list
	.section	.text.hci_le_remove_device_from_filter_accept_list,"ax",%progbits
	.align	1
	.global	hci_le_remove_device_from_filter_accept_list
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_remove_device_from_filter_accept_list, %function
hci_le_remove_device_from_filter_accept_list:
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
	ldr	r3, .L143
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
.L144:
	.align	2
.L143:
	.word	1179656
	.size	hci_le_remove_device_from_filter_accept_list, .-hci_le_remove_device_from_filter_accept_list
	.section	.text.hci_le_connection_update,"ax",%progbits
	.align	1
	.global	hci_le_connection_update
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_connection_update, %function
hci_le_connection_update:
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
	ldr	r2, .L148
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
.L149:
	.align	2
.L148:
	.word	1245192
	.size	hci_le_connection_update, .-hci_le_connection_update
	.section	.text.hci_le_set_host_channel_classification,"ax",%progbits
	.align	1
	.global	hci_le_set_host_channel_classification
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_host_channel_classification, %function
hci_le_set_host_channel_classification:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	add	r6, sp, #32
	movs	r5, #0
	mov	r1, r0
	movs	r2, #5
	mov	r0, r6
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L153
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #5
	strd	r3, r4, [sp, #20]
	mov	r1, r5
	movs	r3, #1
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
.L154:
	.align	2
.L153:
	.word	1310728
	.size	hci_le_set_host_channel_classification, .-hci_le_set_host_channel_classification
	.section	.text.hci_le_read_channel_map,"ax",%progbits
	.align	1
	.global	hci_le_read_channel_map
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_channel_map, %function
hci_le_read_channel_map:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	mov	r4, r0
	movs	r2, #8
	mov	r5, r1
	mov	r0, sp
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strh	r4, [sp, #32]	@ movhi
	bl	Osal_MemSet
	ldr	r3, .L158
	str	r3, [sp, #8]
	movs	r3, #2
	str	r3, [sp, #20]
	movs	r3, #8
	add	r6, sp, #32
	movs	r1, #0
	add	r0, sp, r3
	str	r6, [sp, #16]
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L157
	ldrb	r4, [sp]	@ zero_extendqisi2
	cbnz	r4, .L156
	movs	r2, #5
	add	r1, sp, #3
	mov	r0, r5
	bl	Osal_MemCpy
.L156:
	mov	r0, r4
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L157:
	movs	r4, #255
	b	.L156
.L159:
	.align	2
.L158:
	.word	1376264
	.size	hci_le_read_channel_map, .-hci_le_read_channel_map
	.section	.text.hci_le_read_remote_features,"ax",%progbits
	.align	1
	.global	hci_le_read_remote_features
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_remote_features, %function
hci_le_read_remote_features:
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
	ldr	r2, .L163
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
.L164:
	.align	2
.L163:
	.word	1441800
	.size	hci_le_read_remote_features, .-hci_le_read_remote_features
	.section	.text.hci_le_encrypt,"ax",%progbits
	.align	1
	.global	hci_le_encrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_encrypt, %function
hci_le_encrypt:
	@ args = 0, pretend = 0, frame = 304
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #304
	add	r4, sp, #4
	mov	r7, r0
	mov	r6, r1
	add	r8, sp, #48
	movs	r1, #0
	mov	r5, r2
	mov	r0, r4
	movs	r2, #17
	bl	Osal_MemSet
	movs	r2, #16
	mov	r1, r7
	mov	r0, r8
	bl	Osal_MemCpy
	movs	r2, #16
	mov	r1, r6
	add	r0, sp, #64
	bl	Osal_MemCpy
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, r2
	bl	Osal_MemSet
	ldr	r3, .L168
	str	r3, [sp, #24]
	movs	r3, #32
	strd	r3, r4, [sp, #36]
	movs	r1, #0
	movs	r3, #17
	add	r0, sp, #24
	str	r8, [sp, #32]
	str	r3, [sp, #44]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L167
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	cbnz	r4, .L166
	movs	r2, #16
	add	r1, sp, #5
	mov	r0, r5
	bl	Osal_MemCpy
.L166:
	mov	r0, r4
	add	sp, sp, #304
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L167:
	movs	r4, #255
	b	.L166
.L169:
	.align	2
.L168:
	.word	1507336
	.size	hci_le_encrypt, .-hci_le_encrypt
	.section	.text.hci_le_rand,"ax",%progbits
	.align	1
	.global	hci_le_rand
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_rand, %function
hci_le_rand:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #44
	add	r4, sp, #4
	movs	r2, #9
	movs	r1, #0
	mov	r5, r0
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #16
	bl	Osal_MemSet
	ldr	r3, .L173
	str	r3, [sp, #16]
	movs	r1, #0
	movs	r3, #9
	add	r0, sp, #16
	str	r4, [sp, #32]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L172
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	cbnz	r4, .L171
	movs	r2, #8
	add	r1, sp, #5
	mov	r0, r5
	bl	Osal_MemCpy
.L171:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L172:
	movs	r4, #255
	b	.L171
.L174:
	.align	2
.L173:
	.word	1572872
	.size	hci_le_rand, .-hci_le_rand
	.section	.text.hci_le_enable_encryption,"ax",%progbits
	.align	1
	.global	hci_le_enable_encryption
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_enable_encryption, %function
hci_le_enable_encryption:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #288
	mov	r7, r3
	movs	r5, #0
	mov	r8, r2
	strh	r0, [sp, #32]	@ movhi
	movs	r2, #8
	add	r0, sp, #34
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #16
	add	r0, sp, #44
	strh	r8, [sp, #42]	@ movhi
	bl	Osal_MemCpy
	mov	r1, r5
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L178
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #28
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
	pop	{r4, r5, r6, r7, r8, pc}
.L179:
	.align	2
.L178:
	.word	1638408
	.size	hci_le_enable_encryption, .-hci_le_enable_encryption
	.section	.text.hci_le_long_term_key_request_reply,"ax",%progbits
	.align	1
	.global	hci_le_long_term_key_request_reply
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_long_term_key_request_reply, %function
hci_le_long_term_key_request_reply:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	add	r4, sp, #4
	mov	r6, r0
	mov	r5, r1
	movs	r2, #3
	movs	r1, #0
	mov	r0, r4
	bl	Osal_MemSet
	mov	r1, r5
	movs	r2, #16
	add	r0, sp, #34
	strh	r6, [sp, #32]	@ movhi
	bl	Osal_MemCpy
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L183
	str	r3, [sp, #8]
	movs	r3, #18
	strd	r3, r4, [sp, #20]
	add	r7, sp, #32
	movs	r3, #3
	movs	r1, #0
	add	r0, sp, #8
	str	r7, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	ite	ge
	ldrbge	r0, [sp, #4]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L184:
	.align	2
.L183:
	.word	1703944
	.size	hci_le_long_term_key_request_reply, .-hci_le_long_term_key_request_reply
	.section	.text.hci_le_long_term_key_request_negative_reply,"ax",%progbits
	.align	1
	.global	hci_le_long_term_key_request_negative_reply
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_long_term_key_request_negative_reply, %function
hci_le_long_term_key_request_negative_reply:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	add	r4, sp, #4
	mov	r5, r0
	movs	r2, #3
	movs	r1, #0
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strh	r5, [sp, #32]	@ movhi
	bl	Osal_MemSet
	ldr	r3, .L188
	str	r3, [sp, #8]
	movs	r3, #2
	strd	r3, r4, [sp, #20]
	add	r6, sp, #32
	movs	r3, #3
	movs	r1, #0
	add	r0, sp, #8
	str	r6, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	ite	ge
	ldrbge	r0, [sp, #4]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L189:
	.align	2
.L188:
	.word	1769480
	.size	hci_le_long_term_key_request_negative_reply, .-hci_le_long_term_key_request_negative_reply
	.section	.text.hci_le_read_supported_states,"ax",%progbits
	.align	1
	.global	hci_le_read_supported_states
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_supported_states, %function
hci_le_read_supported_states:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #44
	add	r4, sp, #4
	movs	r2, #9
	movs	r1, #0
	mov	r5, r0
	mov	r0, r4
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #16
	bl	Osal_MemSet
	ldr	r3, .L193
	str	r3, [sp, #16]
	movs	r1, #0
	movs	r3, #9
	add	r0, sp, #16
	str	r4, [sp, #32]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L192
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	cbnz	r4, .L191
	movs	r2, #8
	add	r1, sp, #5
	mov	r0, r5
	bl	Osal_MemCpy
.L191:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L192:
	movs	r4, #255
	b	.L191
.L194:
	.align	2
.L193:
	.word	1835016
	.size	hci_le_read_supported_states, .-hci_le_read_supported_states
	.section	.text.hci_le_receiver_test,"ax",%progbits
	.align	1
	.global	hci_le_receiver_test
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_receiver_test, %function
hci_le_receiver_test:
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
	ldr	r3, .L198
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
.L199:
	.align	2
.L198:
	.word	1900552
	.size	hci_le_receiver_test, .-hci_le_receiver_test
	.section	.text.hci_le_transmitter_test,"ax",%progbits
	.align	1
	.global	hci_le_transmitter_test
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_transmitter_test, %function
hci_le_transmitter_test:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L203
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #3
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
.L204:
	.align	2
.L203:
	.word	1966088
	.size	hci_le_transmitter_test, .-hci_le_transmitter_test
	.section	.text.hci_le_test_end,"ax",%progbits
	.align	1
	.global	hci_le_test_end
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_test_end, %function
hci_le_test_end:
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
	ldr	r3, .L208
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #3
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L207
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L206
	ldr	r3, [sp, #4]
	ubfx	r3, r3, #8, #16
	strh	r3, [r4]	@ movhi
.L206:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L207:
	movs	r0, #255
	b	.L206
.L209:
	.align	2
.L208:
	.word	2031624
	.size	hci_le_test_end, .-hci_le_test_end
	.section	.text.hci_le_set_data_length,"ax",%progbits
	.align	1
	.global	hci_le_set_data_length
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_data_length, %function
hci_le_set_data_length:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #288
	add	r5, sp, #4
	mov	r8, r0
	mov	r7, r1
	mov	r6, r2
	movs	r1, #0
	movs	r2, #3
	mov	r0, r5
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strh	r8, [sp, #32]	@ movhi
	strh	r7, [sp, #34]	@ movhi
	strh	r6, [sp, #36]	@ movhi
	bl	Osal_MemSet
	ldr	r3, .L213
	str	r3, [sp, #8]
	movs	r3, #6
	strd	r3, r5, [sp, #20]
	add	r4, sp, #32
	movs	r3, #3
	movs	r1, #0
	add	r0, sp, #8
	str	r4, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	ite	ge
	ldrbge	r0, [sp, #4]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L214:
	.align	2
.L213:
	.word	2228232
	.size	hci_le_set_data_length, .-hci_le_set_data_length
	.section	.text.hci_le_read_suggested_default_data_length,"ax",%progbits
	.align	1
	.global	hci_le_read_suggested_default_data_length
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_suggested_default_data_length, %function
hci_le_read_suggested_default_data_length:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	movs	r2, #5
	mov	r5, r0
	mov	r4, r1
	mov	r0, sp
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L218
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #5
	add	r0, sp, #8
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L217
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L216
	ldr	r3, [sp]
	ubfx	r3, r3, #8, #16
	strh	r3, [r5]	@ movhi
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #8
	strh	r3, [r4]	@ movhi
.L216:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L217:
	movs	r0, #255
	b	.L216
.L219:
	.align	2
.L218:
	.word	2293768
	.size	hci_le_read_suggested_default_data_length, .-hci_le_read_suggested_default_data_length
	.section	.text.hci_le_write_suggested_default_data_length,"ax",%progbits
	.align	1
	.global	hci_le_write_suggested_default_data_length
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_write_suggested_default_data_length, %function
hci_le_write_suggested_default_data_length:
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
	ldr	r3, .L223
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
.L224:
	.align	2
.L223:
	.word	2359304
	.size	hci_le_write_suggested_default_data_length, .-hci_le_write_suggested_default_data_length
	.section	.text.hci_le_read_local_p256_public_key,"ax",%progbits
	.align	1
	.global	hci_le_read_local_p256_public_key
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_local_p256_public_key, %function
hci_le_read_local_p256_public_key:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r4, #0
	sub	sp, sp, #32
	mov	r1, r4
	movs	r2, #24
	add	r0, sp, #8
	strb	r4, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L228
	movs	r3, #15
	strd	r2, r3, [sp, #8]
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
.L229:
	.align	2
.L228:
	.word	2424840
	.size	hci_le_read_local_p256_public_key, .-hci_le_read_local_p256_public_key
	.section	.text.hci_le_generate_dhkey,"ax",%progbits
	.align	1
	.global	hci_le_generate_dhkey
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_generate_dhkey, %function
hci_le_generate_dhkey:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	add	r6, sp, #32
	movs	r5, #0
	mov	r1, r0
	movs	r2, #64
	mov	r0, r6
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r5
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L233
	str	r6, [sp, #16]
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #64
	strd	r3, r4, [sp, #20]
	mov	r1, r5
	movs	r3, #1
	add	r0, sp, #8
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r5
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L234:
	.align	2
.L233:
	.word	2490376
	.size	hci_le_generate_dhkey, .-hci_le_generate_dhkey
	.section	.text.hci_le_add_device_to_resolving_list,"ax",%progbits
	.align	1
	.global	hci_le_add_device_to_resolving_list
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_add_device_to_resolving_list, %function
hci_le_add_device_to_resolving_list:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #288
	movs	r5, #0
	mov	r7, r2
	strb	r0, [sp, #32]
	movs	r2, #6
	add	r0, sp, #33
	mov	r6, r3
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r7
	movs	r2, #16
	add	r0, sp, #39
	bl	Osal_MemCpy
	mov	r1, r6
	movs	r2, #16
	add	r0, sp, #55
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L238
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #39
	strd	r3, r4, [sp, #20]
	add	r8, sp, #32
	movs	r3, #1
	mov	r1, r5
	add	r0, sp, #8
	str	r8, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r5
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L239:
	.align	2
.L238:
	.word	2555912
	.size	hci_le_add_device_to_resolving_list, .-hci_le_add_device_to_resolving_list
	.section	.text.hci_le_remove_device_from_resolving_list,"ax",%progbits
	.align	1
	.global	hci_le_remove_device_from_resolving_list
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_remove_device_from_resolving_list, %function
hci_le_remove_device_from_resolving_list:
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
	ldr	r3, .L243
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
.L244:
	.align	2
.L243:
	.word	2621448
	.size	hci_le_remove_device_from_resolving_list, .-hci_le_remove_device_from_resolving_list
	.section	.text.hci_le_clear_resolving_list,"ax",%progbits
	.align	1
	.global	hci_le_clear_resolving_list
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_clear_resolving_list, %function
hci_le_clear_resolving_list:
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
	ldr	r3, .L248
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
.L249:
	.align	2
.L248:
	.word	2686984
	.size	hci_le_clear_resolving_list, .-hci_le_clear_resolving_list
	.section	.text.hci_le_read_resolving_list_size,"ax",%progbits
	.align	1
	.global	hci_le_read_resolving_list_size
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_resolving_list_size, %function
hci_le_read_resolving_list_size:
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
	ldr	r3, .L253
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #2
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L252
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L251
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r4]
.L251:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L252:
	movs	r0, #255
	b	.L251
.L254:
	.align	2
.L253:
	.word	2752520
	.size	hci_le_read_resolving_list_size, .-hci_le_read_resolving_list_size
	.section	.text.hci_le_read_peer_resolvable_address,"ax",%progbits
	.align	1
	.global	hci_le_read_peer_resolvable_address
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_peer_resolvable_address, %function
hci_le_read_peer_resolvable_address:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r6, r0
	mov	r4, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #7
	mov	r0, sp
	bl	Osal_MemSet
	movs	r2, #6
	mov	r1, r4
	add	r0, sp, #33
	strb	r6, [sp, #32]
	bl	Osal_MemCpy
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L258
	str	r3, [sp, #8]
	add	r7, sp, #32
	movs	r3, #7
	movs	r1, #0
	add	r0, sp, #8
	str	r7, [sp, #16]
	str	r3, [sp, #20]
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L257
	ldrb	r4, [sp]	@ zero_extendqisi2
	cbnz	r4, .L256
	movs	r2, #6
	add	r1, sp, #1
	mov	r0, r5
	bl	Osal_MemCpy
.L256:
	mov	r0, r4
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L257:
	movs	r4, #255
	b	.L256
.L259:
	.align	2
.L258:
	.word	2818056
	.size	hci_le_read_peer_resolvable_address, .-hci_le_read_peer_resolvable_address
	.section	.text.hci_le_read_local_resolvable_address,"ax",%progbits
	.align	1
	.global	hci_le_read_local_resolvable_address
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_local_resolvable_address, %function
hci_le_read_local_resolvable_address:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r6, r0
	mov	r4, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #7
	mov	r0, sp
	bl	Osal_MemSet
	movs	r2, #6
	mov	r1, r4
	add	r0, sp, #33
	strb	r6, [sp, #32]
	bl	Osal_MemCpy
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L263
	str	r3, [sp, #8]
	add	r7, sp, #32
	movs	r3, #7
	movs	r1, #0
	add	r0, sp, #8
	str	r7, [sp, #16]
	str	r3, [sp, #20]
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L262
	ldrb	r4, [sp]	@ zero_extendqisi2
	cbnz	r4, .L261
	movs	r2, #6
	add	r1, sp, #1
	mov	r0, r5
	bl	Osal_MemCpy
.L261:
	mov	r0, r4
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L262:
	movs	r4, #255
	b	.L261
.L264:
	.align	2
.L263:
	.word	2883592
	.size	hci_le_read_local_resolvable_address, .-hci_le_read_local_resolvable_address
	.section	.text.hci_le_set_address_resolution_enable,"ax",%progbits
	.align	1
	.global	hci_le_set_address_resolution_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_address_resolution_enable, %function
hci_le_set_address_resolution_enable:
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
	ldr	r3, .L268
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
.L269:
	.align	2
.L268:
	.word	2949128
	.size	hci_le_set_address_resolution_enable, .-hci_le_set_address_resolution_enable
	.section	.text.hci_le_set_resolvable_private_address_timeout,"ax",%progbits
	.align	1
	.global	hci_le_set_resolvable_private_address_timeout
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_resolvable_private_address_timeout, %function
hci_le_set_resolvable_private_address_timeout:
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
	ldr	r3, .L273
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
.L274:
	.align	2
.L273:
	.word	3014664
	.size	hci_le_set_resolvable_private_address_timeout, .-hci_le_set_resolvable_private_address_timeout
	.section	.text.hci_le_read_maximum_data_length,"ax",%progbits
	.align	1
	.global	hci_le_read_maximum_data_length
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_maximum_data_length, %function
hci_le_read_maximum_data_length:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #40
	add	r8, sp, #4
	mov	r7, r0
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #9
	mov	r0, r8
	mov	r4, r3
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #16
	bl	Osal_MemSet
	ldr	r3, .L278
	str	r3, [sp, #16]
	movs	r1, #0
	movs	r3, #9
	add	r0, sp, #16
	str	r8, [sp, #32]
	str	r3, [sp, #36]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L277
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L276
	ldr	r3, [sp, #4]
	ubfx	r3, r3, #8, #16
	strh	r3, [r7]	@ movhi
	ldrb	r2, [sp, #8]	@ zero_extendqisi2
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #8
	strh	r3, [r6]	@ movhi
	ldr	r3, [sp, #8]
	ubfx	r3, r3, #8, #16
	strh	r3, [r5]	@ movhi
	ldrb	r3, [sp, #11]	@ zero_extendqisi2
	ldrb	r2, [sp, #12]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #8
	strh	r3, [r4]	@ movhi
.L276:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L277:
	movs	r0, #255
	b	.L276
.L279:
	.align	2
.L278:
	.word	3080200
	.size	hci_le_read_maximum_data_length, .-hci_le_read_maximum_data_length
	.section	.text.hci_le_read_phy,"ax",%progbits
	.align	1
	.global	hci_le_read_phy
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_phy, %function
hci_le_read_phy:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	mov	r6, r0
	mov	r5, r1
	mov	r4, r2
	movs	r1, #0
	movs	r2, #5
	mov	r0, sp
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	strh	r6, [sp, #32]	@ movhi
	bl	Osal_MemSet
	ldr	r3, .L283
	str	r3, [sp, #8]
	movs	r3, #2
	str	r3, [sp, #20]
	add	r7, sp, #32
	movs	r3, #5
	movs	r1, #0
	add	r0, sp, #8
	str	r7, [sp, #16]
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L282
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L281
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	strb	r3, [r5]
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	strb	r3, [r4]
.L281:
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L282:
	movs	r0, #255
	b	.L281
.L284:
	.align	2
.L283:
	.word	3145736
	.size	hci_le_read_phy, .-hci_le_read_phy
	.section	.text.hci_le_set_default_phy,"ax",%progbits
	.align	1
	.global	hci_le_set_default_phy
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_default_phy, %function
hci_le_set_default_phy:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L288
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #3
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
.L289:
	.align	2
.L288:
	.word	3211272
	.size	hci_le_set_default_phy, .-hci_le_set_default_phy
	.section	.text.hci_le_set_phy,"ax",%progbits
	.align	1
	.global	hci_le_set_phy
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_phy, %function
hci_le_set_phy:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strh	r0, [sp, #32]	@ movhi
	strb	r1, [sp, #34]
	strb	r2, [sp, #35]
	strb	r3, [sp, #36]
	mov	r1, r6
	ldrh	r3, [sp, #304]
	strh	r3, [sp, #37]	@ unaligned
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r2, .L293
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #7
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
.L294:
	.align	2
.L293:
	.word	3276808
	.size	hci_le_set_phy, .-hci_le_set_phy
	.section	.text.hci_le_receiver_test_v2,"ax",%progbits
	.align	1
	.global	hci_le_receiver_test_v2
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_receiver_test_v2, %function
hci_le_receiver_test_v2:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L298
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #3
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
.L299:
	.align	2
.L298:
	.word	3342344
	.size	hci_le_receiver_test_v2, .-hci_le_receiver_test_v2
	.section	.text.hci_le_transmitter_test_v2,"ax",%progbits
	.align	1
	.global	hci_le_transmitter_test_v2
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_transmitter_test_v2, %function
hci_le_transmitter_test_v2:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strb	r3, [sp, #35]
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L303
	str	r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #4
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
.L304:
	.align	2
.L303:
	.word	3407880
	.size	hci_le_transmitter_test_v2, .-hci_le_transmitter_test_v2
	.section	.text.hci_le_set_advertising_set_random_address,"ax",%progbits
	.align	1
	.global	hci_le_set_advertising_set_random_address
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_advertising_set_random_address, %function
hci_le_set_advertising_set_random_address:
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
	ldr	r3, .L308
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
.L309:
	.align	2
.L308:
	.word	3473416
	.size	hci_le_set_advertising_set_random_address, .-hci_le_set_advertising_set_random_address
	.section	.text.hci_le_set_extended_advertising_parameters,"ax",%progbits
	.align	1
	.global	hci_le_set_extended_advertising_parameters
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_extended_advertising_parameters, %function
hci_le_set_extended_advertising_parameters:
	@ args = 48, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #292
	add	r5, sp, #4
	mov	r9, r0
	mov	r8, r1
	mov	r7, r2
	movs	r1, #0
	movs	r2, #2
	mov	r0, r5
	mov	r6, r3
	bl	Osal_MemSet
	movs	r2, #3
	mov	r1, r7
	add	r0, sp, #35
	strb	r9, [sp, #32]
	strh	r8, [sp, #33]	@ unaligned
	bl	Osal_MemCpy
	movs	r2, #3
	mov	r1, r6
	add	r0, sp, #38
	bl	Osal_MemCpy
	ldrb	r3, [sp, #320]	@ zero_extendqisi2
	strb	r3, [sp, #41]
	ldrb	r3, [sp, #324]	@ zero_extendqisi2
	ldr	r1, [sp, #332]
	strb	r3, [sp, #42]
	movs	r2, #6
	ldrb	r3, [sp, #328]	@ zero_extendqisi2
	strb	r3, [sp, #43]
	add	r0, sp, #44
	bl	Osal_MemCpy
	ldrb	r3, [sp, #336]	@ zero_extendqisi2
	strb	r3, [sp, #50]
	ldrb	r3, [sp, #340]	@ zero_extendqisi2
	strb	r3, [sp, #51]
	ldrb	r3, [sp, #344]	@ zero_extendqisi2
	strb	r3, [sp, #52]
	ldrb	r3, [sp, #348]	@ zero_extendqisi2
	strb	r3, [sp, #53]
	ldrb	r3, [sp, #352]	@ zero_extendqisi2
	strb	r3, [sp, #54]
	ldrb	r3, [sp, #356]	@ zero_extendqisi2
	strb	r3, [sp, #55]
	movs	r2, #24
	ldrb	r3, [sp, #360]	@ zero_extendqisi2
	strb	r3, [sp, #56]
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L313
	str	r3, [sp, #8]
	movs	r3, #25
	strd	r3, r5, [sp, #20]
	add	r4, sp, #32
	movs	r3, #2
	movs	r1, #0
	add	r0, sp, #8
	str	r4, [sp, #16]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L312
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L311
	ldr	r3, [sp, #364]
	ldrb	r2, [sp, #5]	@ zero_extendqisi2
	strb	r2, [r3]
.L311:
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L312:
	movs	r0, #255
	b	.L311
.L314:
	.align	2
.L313:
	.word	3538952
	.size	hci_le_set_extended_advertising_parameters, .-hci_le_set_extended_advertising_parameters
	.section	.text.hci_le_set_extended_advertising_data,"ax",%progbits
	.align	1
	.global	hci_le_set_extended_advertising_data
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_extended_advertising_data, %function
hci_le_set_extended_advertising_data:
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
	ldr	r3, .L318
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
.L319:
	.align	2
.L318:
	.word	3604488
	.size	hci_le_set_extended_advertising_data, .-hci_le_set_extended_advertising_data
	.section	.text.hci_le_set_extended_scan_response_data,"ax",%progbits
	.align	1
	.global	hci_le_set_extended_scan_response_data
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_extended_scan_response_data, %function
hci_le_set_extended_scan_response_data:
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
	ldr	r3, .L323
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
.L324:
	.align	2
.L323:
	.word	3670024
	.size	hci_le_set_extended_scan_response_data, .-hci_le_set_extended_scan_response_data
	.section	.text.hci_le_set_extended_advertising_enable,"ax",%progbits
	.align	1
	.global	hci_le_set_extended_advertising_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_extended_advertising_enable, %function
hci_le_set_extended_advertising_enable:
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
	ldr	r3, .L328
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
.L329:
	.align	2
.L328:
	.word	3735560
	.size	hci_le_set_extended_advertising_enable, .-hci_le_set_extended_advertising_enable
	.section	.text.hci_le_read_maximum_advertising_data_length,"ax",%progbits
	.align	1
	.global	hci_le_read_maximum_advertising_data_length
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_maximum_advertising_data_length, %function
hci_le_read_maximum_advertising_data_length:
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
	ldr	r3, .L333
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #3
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L332
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L331
	ldr	r3, [sp, #4]
	ubfx	r3, r3, #8, #16
	strh	r3, [r4]	@ movhi
.L331:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L332:
	movs	r0, #255
	b	.L331
.L334:
	.align	2
.L333:
	.word	3801096
	.size	hci_le_read_maximum_advertising_data_length, .-hci_le_read_maximum_advertising_data_length
	.section	.text.hci_le_read_number_of_supported_advertising_sets,"ax",%progbits
	.align	1
	.global	hci_le_read_number_of_supported_advertising_sets
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_number_of_supported_advertising_sets, %function
hci_le_read_number_of_supported_advertising_sets:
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
	ldr	r3, .L338
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #2
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L337
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L336
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r4]
.L336:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L337:
	movs	r0, #255
	b	.L336
.L339:
	.align	2
.L338:
	.word	3866632
	.size	hci_le_read_number_of_supported_advertising_sets, .-hci_le_read_number_of_supported_advertising_sets
	.section	.text.hci_le_remove_advertising_set,"ax",%progbits
	.align	1
	.global	hci_le_remove_advertising_set
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_remove_advertising_set, %function
hci_le_remove_advertising_set:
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
	ldr	r3, .L343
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
.L344:
	.align	2
.L343:
	.word	3932168
	.size	hci_le_remove_advertising_set, .-hci_le_remove_advertising_set
	.section	.text.hci_le_clear_advertising_sets,"ax",%progbits
	.align	1
	.global	hci_le_clear_advertising_sets
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_clear_advertising_sets, %function
hci_le_clear_advertising_sets:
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
	ldr	r3, .L348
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
.L349:
	.align	2
.L348:
	.word	3997704
	.size	hci_le_clear_advertising_sets, .-hci_le_clear_advertising_sets
	.section	.text.hci_le_set_extended_scan_parameters,"ax",%progbits
	.align	1
	.global	hci_le_set_extended_scan_parameters
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_extended_scan_parameters, %function
hci_le_set_extended_scan_parameters:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strb	r2, [sp, #34]
	mov	r1, r3
	movs	r2, #10
	add	r0, sp, #35
	strb	r6, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r6
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L353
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
.L354:
	.align	2
.L353:
	.word	4259848
	.size	hci_le_set_extended_scan_parameters, .-hci_le_set_extended_scan_parameters
	.section	.text.hci_le_set_extended_scan_enable,"ax",%progbits
	.align	1
	.global	hci_le_set_extended_scan_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_extended_scan_enable, %function
hci_le_set_extended_scan_enable:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #288
	movs	r6, #0
	strb	r0, [sp, #32]
	strb	r1, [sp, #33]
	strh	r2, [sp, #34]	@ movhi
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	strh	r3, [sp, #36]	@ movhi
	strb	r6, [sp, #7]
	bl	Osal_MemSet
	ldr	r3, .L358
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
.L359:
	.align	2
.L358:
	.word	4325384
	.size	hci_le_set_extended_scan_enable, .-hci_le_set_extended_scan_enable
	.section	.text.hci_le_extended_create_connection,"ax",%progbits
	.align	1
	.global	hci_le_extended_create_connection
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_extended_create_connection, %function
hci_le_extended_create_connection:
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
	ldrb	r3, [sp, #304]	@ zero_extendqisi2
	ldr	r1, [sp, #308]
	strb	r3, [sp, #41]
	movs	r2, #48
	add	r0, sp, #42
	bl	Osal_MemCpy
	mov	r1, r6
	movs	r2, #24
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r2, .L363
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r5, sp, #7
	movs	r3, #58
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
.L364:
	.align	2
.L363:
	.word	4390920
	.size	hci_le_extended_create_connection, .-hci_le_extended_create_connection
	.section	.text.hci_le_read_transmit_power,"ax",%progbits
	.align	1
	.global	hci_le_read_transmit_power
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_transmit_power, %function
hci_le_read_transmit_power:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #32
	add	r6, sp, #4
	movs	r2, #3
	mov	r5, r0
	mov	r4, r1
	mov	r0, r6
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L368
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #3
	add	r0, sp, #8
	str	r6, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L367
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cbnz	r0, .L366
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r3, [r5]
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	strb	r3, [r4]
.L366:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L367:
	movs	r0, #255
	b	.L366
.L369:
	.align	2
.L368:
	.word	4915208
	.size	hci_le_read_transmit_power, .-hci_le_read_transmit_power
	.section	.text.hci_le_read_rf_path_compensation,"ax",%progbits
	.align	1
	.global	hci_le_read_rf_path_compensation
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_read_rf_path_compensation, %function
hci_le_read_rf_path_compensation:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	movs	r2, #5
	mov	r5, r0
	mov	r4, r1
	mov	r0, sp
	movs	r1, #0
	bl	Osal_MemSet
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	Osal_MemSet
	ldr	r3, .L373
	str	r3, [sp, #8]
	movs	r1, #0
	movs	r3, #5
	add	r0, sp, #8
	str	sp, [sp, #24]
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, #0
	blt	.L372
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L371
	ldr	r3, [sp]
	ubfx	r3, r3, #8, #16
	strh	r3, [r5]	@ movhi
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #8
	strh	r3, [r4]	@ movhi
.L371:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L372:
	movs	r0, #255
	b	.L371
.L374:
	.align	2
.L373:
	.word	4980744
	.size	hci_le_read_rf_path_compensation, .-hci_le_read_rf_path_compensation
	.section	.text.hci_le_write_rf_path_compensation,"ax",%progbits
	.align	1
	.global	hci_le_write_rf_path_compensation
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_write_rf_path_compensation, %function
hci_le_write_rf_path_compensation:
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
	ldr	r3, .L378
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
.L379:
	.align	2
.L378:
	.word	5046280
	.size	hci_le_write_rf_path_compensation, .-hci_le_write_rf_path_compensation
	.section	.text.hci_le_set_privacy_mode,"ax",%progbits
	.align	1
	.global	hci_le_set_privacy_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_set_privacy_mode, %function
hci_le_set_privacy_mode:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	movs	r5, #0
	mov	r7, r2
	strb	r0, [sp, #32]
	movs	r2, #6
	add	r0, sp, #33
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #8
	strb	r7, [sp, #39]
	bl	Osal_MemSet
	ldr	r3, .L383
	str	r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #8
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
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L384:
	.align	2
.L383:
	.word	5111816
	.size	hci_le_set_privacy_mode, .-hci_le_set_privacy_mode
	.section	.text.hci_le_generate_dhkey_v2,"ax",%progbits
	.align	1
	.global	hci_le_generate_dhkey_v2
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_le_generate_dhkey_v2, %function
hci_le_generate_dhkey_v2:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #292
	add	r6, sp, #32
	movs	r5, #0
	mov	r7, r1
	movs	r2, #64
	mov	r1, r0
	mov	r0, r6
	strb	r5, [sp, #7]
	bl	Osal_MemCpy
	mov	r1, r5
	movs	r2, #24
	add	r0, sp, #8
	strb	r7, [sp, #96]
	bl	Osal_MemSet
	ldr	r2, .L388
	str	r6, [sp, #16]
	movs	r3, #15
	strd	r2, r3, [sp, #8]
	add	r4, sp, #7
	movs	r3, #65
	strd	r3, r4, [sp, #20]
	mov	r1, r5
	movs	r3, #1
	add	r0, sp, #8
	str	r3, [sp, #28]
	bl	hci_send_req
	cmp	r0, r5
	ite	ge
	ldrbge	r0, [sp, #7]	@ zero_extendqisi2
	movlt	r0, #255
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L389:
	.align	2
.L388:
	.word	6160392
	.size	hci_le_generate_dhkey_v2, .-hci_le_generate_dhkey_v2
