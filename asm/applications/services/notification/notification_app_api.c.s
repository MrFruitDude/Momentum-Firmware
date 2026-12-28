@ Main firmware build of applications/services/notification/notification_app_api.c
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
	.file	"notification_app_api.c"
	.text
	.section	.text.notification_message,"ax",%progbits
	.align	1
	.global	notification_message
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_message, %function
notification_message:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L2
.L6:
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r1, #0
	beq	.L6
	movs	r3, #0
	str	r1, [sp, #4]
	ldr	r0, [r0]
	strb	r3, [sp, #8]
	mov	r2, #-1
	add	r1, sp, #4
	str	r3, [sp, #12]
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L6
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	notification_message, .-notification_message
	.section	.text.notification_internal_message,"ax",%progbits
	.align	1
	.global	notification_internal_message
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_internal_message, %function
notification_internal_message:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L8
.L12:
	mov	ip, #2
	.syntax unified
	sukima49:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	cmp	r1, #0
	beq	.L12
	movs	r3, #1
	str	r1, [sp, #4]
	strb	r3, [sp, #8]
	ldr	r0, [r0]
	movs	r3, #0
	mov	r2, #-1
	add	r1, sp, #4
	str	r3, [sp, #12]
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L12
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	notification_internal_message, .-notification_internal_message
	.section	.text.notification_message_block,"ax",%progbits
	.align	1
	.global	notification_message_block
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_message_block, %function
notification_message_block:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	cbnz	r0, .L14
.L18:
	mov	ip, #2
	.syntax unified
	sukima89:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	cmp	r1, #0
	beq	.L18
	movs	r3, #0
	str	r1, [sp, #4]
	strb	r3, [sp, #8]
	bl	furi_event_flag_alloc
	mov	r2, #-1
	str	r0, [sp, #12]
	add	r1, sp, #4
	ldr	r0, [r4]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L18
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	notification_message_block, .-notification_message_block
	.section	.text.notification_internal_message_block,"ax",%progbits
	.align	1
	.global	notification_internal_message_block
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_internal_message_block, %function
notification_internal_message_block:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	cbnz	r0, .L20
.L24:
	mov	ip, #2
	.syntax unified
	sukima137:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	cmp	r1, #0
	beq	.L24
	movs	r5, #1
	str	r1, [sp, #4]
	strb	r5, [sp, #8]
	bl	furi_event_flag_alloc
	mov	r2, #-1
	str	r0, [sp, #12]
	add	r1, sp, #4
	ldr	r0, [r4]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L24
	mov	r3, #-1
	mov	r1, r5
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	notification_internal_message_block, .-notification_internal_message_block
