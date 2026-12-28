@ Main firmware build of applications/services/rpc/rpc_desktop.c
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
	.file	"rpc_desktop.c"
	.text
	.section	.rodata.rpc_desktop_on_status_unsubscribe_request.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"StatusUnsubscribeRequest\000"
.LC1:
	.ascii	"RpcDesktop\000"
	.section	.text.rpc_desktop_on_status_unsubscribe_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_desktop_on_status_unsubscribe_request, %function
rpc_desktop_on_status_unsubscribe_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	ldr	r2, .L4
	ldr	r1, .L4+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, [r4, #12]
	ldr	r6, [r4]
	cbz	r1, .L2
	ldr	r0, [r4, #8]
	bl	furi_pubsub_unsubscribe
	movs	r2, #0
	str	r2, [r4, #12]
.L3:
	ldr	r1, [r5]
	mov	r0, r6
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L2:
	movs	r2, #1
	b	.L3
.L5:
	.align	2
.L4:
	.word	.LC0
	.word	.LC1
	.size	rpc_desktop_on_status_unsubscribe_request, .-rpc_desktop_on_status_unsubscribe_request
	.section	.rodata.rpc_desktop_on_status_subscribe_request.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"StatusSubscribeRequest\000"
	.section	.text.rpc_desktop_on_status_subscribe_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_desktop_on_status_subscribe_request, %function
rpc_desktop_on_status_subscribe_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	ldr	r2, .L9
	ldr	r1, .L9+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r7, [r4, #12]
	ldr	r6, [r4]
	cbz	r7, .L7
	movs	r2, #1
.L8:
	ldr	r1, [r5]
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	rpc_send_and_release_empty
.L7:
	mov	r2, r4
	ldr	r1, .L9+8
	ldr	r0, [r4, #8]
	bl	furi_pubsub_subscribe
	mov	r2, r7
	str	r0, [r4, #12]
	b	.L8
.L10:
	.align	2
.L9:
	.word	.LC2
	.word	.LC1
	.word	rpc_desktop_on_desktop_pubsub
	.size	rpc_desktop_on_status_subscribe_request, .-rpc_desktop_on_status_subscribe_request
	.section	.text.rpc_desktop_on_desktop_pubsub,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_desktop_on_desktop_pubsub, %function
rpc_desktop_on_desktop_pubsub:
	@ args = 0, pretend = 0, frame = 544
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #548
	ldr	r5, [r1]
	mov	r4, r0
	mov	r2, #544
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #70
	strh	r3, [sp, #16]	@ movhi
	mov	r1, sp
	ldrb	r3, [r4]	@ zero_extendqisi2
	strb	r3, [sp, #24]
	mov	r0, r5
	bl	rpc_send_and_release
	add	sp, sp, #548
	@ sp needed
	pop	{r4, r5, pc}
	.size	rpc_desktop_on_desktop_pubsub, .-rpc_desktop_on_desktop_pubsub
	.section	.rodata.rpc_desktop_on_unlock_request.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"UnlockRequest\000"
	.section	.text.rpc_desktop_on_unlock_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_desktop_on_unlock_request, %function
rpc_desktop_on_unlock_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r2, .L13
	mov	r5, r0
	mov	r4, r1
	movs	r0, #5
	ldr	r1, .L13+4
	bl	furi_log_print_format
	ldrd	r6, r0, [r4]
	bl	desktop_api_unlock
	ldr	r1, [r5]
	mov	r0, r6
	movs	r2, #0
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L14:
	.align	2
.L13:
	.word	.LC3
	.word	.LC1
	.size	rpc_desktop_on_unlock_request, .-rpc_desktop_on_unlock_request
	.section	.rodata.rpc_desktop_on_is_locked_request.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"IsLockedRequest\000"
	.section	.text.rpc_desktop_on_is_locked_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_desktop_on_is_locked_request, %function
rpc_desktop_on_is_locked_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r2, .L16
	mov	r5, r0
	mov	r4, r1
	movs	r0, #5
	ldr	r1, .L16+4
	bl	furi_log_print_format
	ldrd	r6, r0, [r4]
	bl	desktop_api_is_locked
	eor	r2, r0, #1
	ldr	r1, [r5]
	mov	r0, r6
	uxtb	r2, r2
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L17:
	.align	2
.L16:
	.word	.LC4
	.word	.LC1
	.size	rpc_desktop_on_is_locked_request, .-rpc_desktop_on_is_locked_request
	.section	.rodata.rpc_desktop_alloc.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"desktop\000"
	.section	.text.rpc_desktop_alloc,"ax",%progbits
	.align	1
	.global	rpc_desktop_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_desktop_alloc, %function
rpc_desktop_alloc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #20
	movs	r0, #16
	bl	malloc
	mov	r4, r0
	ldr	r0, .L19
	bl	furi_record_open
	str	r0, [r4, #4]
	bl	desktop_api_get_status_pubsub
	movs	r3, #0
	str	r0, [r4, #8]
	str	r3, [sp, #4]
	add	r2, sp, #4
	ldr	r3, .L19+4
	str	r5, [r4]
	mov	r0, r5
	movs	r1, #66
	str	r3, [sp, #8]
	str	r4, [sp, #12]
	bl	rpc_add_handler
	ldr	r3, .L19+8
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r5
	movs	r1, #67
	bl	rpc_add_handler
	ldr	r3, .L19+12
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r5
	movs	r1, #68
	bl	rpc_add_handler
	ldr	r3, .L19+16
	str	r3, [sp, #8]
	mov	r0, r5
	add	r2, sp, #4
	movs	r1, #69
	bl	rpc_add_handler
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L20:
	.align	2
.L19:
	.word	.LC5
	.word	rpc_desktop_on_is_locked_request
	.word	rpc_desktop_on_unlock_request
	.word	rpc_desktop_on_status_subscribe_request
	.word	rpc_desktop_on_status_unsubscribe_request
	.size	rpc_desktop_alloc, .-rpc_desktop_alloc
	.section	.text.rpc_desktop_free,"ax",%progbits
	.align	1
	.global	rpc_desktop_free
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_desktop_free, %function
rpc_desktop_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #12]
	push	{r4, lr}
	mov	r4, r0
	cbz	r1, .L22
	ldr	r0, [r0, #8]
	bl	furi_pubsub_unsubscribe
.L22:
	ldr	r0, .L26
	bl	furi_record_close
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L27:
	.align	2
.L26:
	.word	.LC5
	.size	rpc_desktop_free, .-rpc_desktop_free
