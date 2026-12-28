@ Main firmware build of lib/FreeRTOS-Kernel/stream_buffer.c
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
	.file	"stream_buffer.c"
	.text
	.section	.text.prvBytesInBuffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvBytesInBuffer, %function
prvBytesInBuffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0, #8]
	ldr	r3, [r0, #4]
	ldr	r0, [r0]
	add	r3, r3, r2
	subs	r0, r3, r0
	cmp	r2, r0
	it	ls
	subls	r0, r0, r2
	bx	lr
	.size	prvBytesInBuffer, .-prvBytesInBuffer
	.section	.text.prvWriteBytesToBuffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvWriteBytesToBuffer, %function
prvWriteBytesToBuffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, [r0, #8]
	subs	r5, r5, r3
	cmp	r5, r2
	mov	r6, r0
	ldr	r0, [r0, #24]
	it	cs
	movcs	r5, r2
	mov	r7, r2
	add	r0, r0, r3
	mov	r2, r5
	mov	r8, r1
	mov	r4, r3
	bl	memcpy
	cmp	r7, r5
	bls	.L4
	ldr	r0, [r6, #24]
	subs	r2, r7, r5
	add	r1, r8, r5
	bl	memcpy
.L4:
	ldr	r3, [r6, #8]
	adds	r0, r4, r7
	cmp	r3, r0
	it	ls
	subls	r0, r0, r3
	pop	{r4, r5, r6, r7, r8, pc}
	.size	prvWriteBytesToBuffer, .-prvWriteBytesToBuffer
	.section	.text.prvWriteMessageToBuffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvWriteMessageToBuffer, %function
prvWriteMessageToBuffer:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	ldrb	r1, [r0, #28]	@ zero_extendqisi2
	lsls	r1, r1, #31
	mov	r4, r2
	mov	r5, r0
	mov	r2, r3
	ldr	r3, [r0, #4]
	bpl	.L7
	ldr	r1, [sp, #24]
	str	r4, [sp, #4]
	cmp	r2, r1
	bcs	.L8
.L11:
	movs	r4, #0
.L9:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L8:
	movs	r2, #4
	add	r1, sp, r2
	bl	prvWriteBytesToBuffer
	mov	r3, r0
.L10:
	cmp	r4, #0
	beq	.L11
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	bl	prvWriteBytesToBuffer
	str	r0, [r5, #4]
	b	.L9
.L7:
	cmp	r4, r2
	it	cs
	movcs	r4, r2
	b	.L10
	.size	prvWriteMessageToBuffer, .-prvWriteMessageToBuffer
	.section	.text.prvReadBytesFromBuffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvReadBytesFromBuffer, %function
prvReadBytesFromBuffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, [r0, #8]
	subs	r5, r5, r3
	cmp	r5, r2
	mov	r8, r1
	ldr	r1, [r0, #24]
	it	cs
	movcs	r5, r2
	mov	r7, r2
	mov	r6, r0
	mov	r2, r5
	add	r1, r1, r3
	mov	r0, r8
	mov	r4, r3
	bl	memcpy
	cmp	r7, r5
	bls	.L16
	ldr	r1, [r6, #24]
	subs	r2, r7, r5
	add	r0, r8, r5
	bl	memcpy
.L16:
	ldr	r3, [r6, #8]
	adds	r0, r4, r7
	cmp	r3, r0
	it	ls
	subls	r0, r0, r3
	pop	{r4, r5, r6, r7, r8, pc}
	.size	prvReadBytesFromBuffer, .-prvReadBytesFromBuffer
	.section	.text.prvReadMessageFromBuffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvReadMessageFromBuffer, %function
prvReadMessageFromBuffer:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r2
	ldrb	r2, [r0, #28]	@ zero_extendqisi2
	lsls	r2, r2, #31
	mov	r4, r3
	mov	r5, r0
	ldr	r3, [r0]
	mov	r7, r1
	bpl	.L19
	movs	r2, #4
	add	r1, sp, r2
	bl	prvReadBytesFromBuffer
	ldr	r2, [sp, #4]
	cmp	r6, r2
	mov	r3, r0
	bcc	.L20
	subs	r4, r4, #4
	mov	r6, r2
.L19:
	cmp	r4, r6
	it	cs
	movcs	r4, r6
	cbnz	r4, .L21
.L20:
	movs	r4, #0
.L18:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L21:
	mov	r2, r4
	mov	r1, r7
	mov	r0, r5
	bl	prvReadBytesFromBuffer
	str	r0, [r5]
	b	.L18
	.size	prvReadMessageFromBuffer, .-prvReadMessageFromBuffer
	.section	.text.xStreamBufferGenericCreate,"ax",%progbits
	.align	1
	.global	xStreamBufferGenericCreate
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferGenericCreate, %function
xStreamBufferGenericCreate:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmn	r0, #38
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r7, r1
	mov	r6, r2
	bls	.L27
.L29:
	movs	r4, #0
.L26:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L27:
	adds	r0, r0, #37
	bl	pvPortMalloc
	mov	r4, r0
	cmp	r0, #0
	beq	.L29
	movs	r2, #36
	movs	r1, #0
	bl	memset
	add	r3, r4, #36
	cmp	r7, #1
	str	r3, [r4, #24]
	add	r3, r6, #-1
	it	cc
	movcc	r7, #1
	rsbs	r6, r3, #0
	add	r5, r5, #1
	adcs	r6, r6, r3
	str	r5, [r4, #8]
	str	r7, [r4, #12]
	strb	r6, [r4, #28]
	b	.L26
	.size	xStreamBufferGenericCreate, .-xStreamBufferGenericCreate
	.section	.text.xStreamBufferGenericCreateStatic,"ax",%progbits
	.align	1
	.global	xStreamBufferGenericCreateStatic
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferGenericCreateStatic, %function
xStreamBufferGenericCreateStatic:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	cmp	r2, #0
	ldr	r4, [sp, #24]
	mov	r7, r0
	mov	r6, r1
	ite	eq
	moveq	r8, #2
	movne	r8, #3
	mov	r5, r3
	cbz	r3, .L37
	cbz	r4, .L35
	movs	r2, #36
	movs	r1, #0
	mov	r0, r4
	bl	memset
	cmp	r6, #1
	it	cc
	movcc	r6, #1
	str	r5, [r4, #24]
	str	r7, [r4, #8]
	str	r6, [r4, #12]
	strb	r8, [r4, #28]
.L35:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L37:
	mov	r4, r3
	b	.L35
	.size	xStreamBufferGenericCreateStatic, .-xStreamBufferGenericCreateStatic
	.section	.text.vStreamBufferDelete,"ax",%progbits
	.align	1
	.global	vStreamBufferDelete
	.syntax unified
	.thumb
	.thumb_func
	.type	vStreamBufferDelete, %function
vStreamBufferDelete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	lsls	r3, r3, #30
	bmi	.L42
	b	vPortFree
.L42:
	movs	r2, #36
	movs	r1, #0
	b	memset
	.size	vStreamBufferDelete, .-vStreamBufferDelete
	.section	.text.xStreamBufferReset,"ax",%progbits
	.align	1
	.global	xStreamBufferReset
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferReset, %function
xStreamBufferReset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r5, [r0, #32]
	bl	vPortEnterCritical
	ldr	r0, [r4, #16]
	cbnz	r0, .L45
	ldr	r1, [r4, #20]
	cbnz	r1, .L46
	ldrd	r8, r7, [r4, #8]
	ldr	r9, [r4, #24]
	ldrb	r6, [r4, #28]	@ zero_extendqisi2
	mov	r0, r4
	movs	r2, #36
	bl	memset
	strd	r8, r7, [r4, #8]
	str	r9, [r4, #24]
	strb	r6, [r4, #28]
	str	r5, [r4, #32]
	movs	r4, #1
.L44:
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L45:
	movs	r4, #0
	b	.L44
.L46:
	mov	r4, r0
	b	.L44
	.size	xStreamBufferReset, .-xStreamBufferReset
	.section	.text.xStreamBufferSetTriggerLevel,"ax",%progbits
	.align	1
	.global	xStreamBufferSetTriggerLevel
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferSetTriggerLevel, %function
xStreamBufferSetTriggerLevel:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cmp	r1, #1
	it	cc
	movcc	r1, #1
	cmp	r3, r1
	itte	hi
	strhi	r1, [r0, #12]
	movhi	r0, #1
	movls	r0, #0
	bx	lr
	.size	xStreamBufferSetTriggerLevel, .-xStreamBufferSetTriggerLevel
	.section	.text.xStreamBufferSpacesAvailable,"ax",%progbits
	.align	1
	.global	xStreamBufferSpacesAvailable
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferSpacesAvailable, %function
xStreamBufferSpacesAvailable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r2, [r0, #8]
.L51:
	ldr	r4, [r0]
	ldr	r3, [r0]
	ldr	r1, [r0, #4]
	ldr	r5, [r0]
	cmp	r5, r4
	bne	.L51
	adds	r0, r2, r3
	subs	r0, r0, #1
	subs	r0, r0, r1
	cmp	r2, r0
	it	ls
	subls	r0, r0, r2
	pop	{r4, r5, pc}
	.size	xStreamBufferSpacesAvailable, .-xStreamBufferSpacesAvailable
	.section	.text.xStreamBufferBytesAvailable,"ax",%progbits
	.align	1
	.global	xStreamBufferBytesAvailable
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferBytesAvailable, %function
xStreamBufferBytesAvailable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	prvBytesInBuffer
	.size	xStreamBufferBytesAvailable, .-xStreamBufferBytesAvailable
	.section	.text.xStreamBufferSend,"ax",%progbits
	.align	1
	.global	xStreamBufferSend
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferSend, %function
xStreamBufferSend:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #28
	mov	r6, r2
	ldrb	r2, [r0, #28]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldr	r3, [r0, #8]
	lsls	r2, r2, #31
	mov	r4, r0
	mov	r8, r1
	add	r3, r3, #-1
	bpl	.L56
	adds	r7, r6, #4
	cmp	r3, r7
	bcs	.L57
	movs	r3, #0
	str	r3, [sp, #12]
.L58:
	mov	r0, r4
	bl	xStreamBufferSpacesAvailable
	mov	r5, r0
.L60:
	mov	r2, r6
	str	r7, [sp]
	mov	r3, r5
	mov	r1, r8
	mov	r0, r4
	bl	prvWriteMessageToBuffer
	mov	r6, r0
	cbz	r0, .L55
	mov	r0, r4
	bl	prvBytesInBuffer
	ldr	r3, [r4, #12]
	cmp	r0, r3
	bcc	.L55
	bl	vTaskSuspendAll
	ldr	r3, [r4, #16]
	cbz	r3, .L68
	movs	r5, #0
	ldr	r0, [r4, #16]
	str	r5, [sp]
	mov	r3, r5
	mov	r2, r5
	mov	r1, r5
	bl	xTaskGenericNotify
	str	r5, [r4, #16]
.L68:
	bl	xTaskResumeAll
.L55:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L56:
	cmp	r3, r6
	it	cs
	movcs	r3, r6
	mov	r7, r3
.L57:
	ldr	r3, [sp, #12]
	cmp	r3, #0
	beq	.L58
	add	r0, sp, #16
	bl	vTaskSetTimeOutState
	mov	r9, #0
.L62:
	bl	vPortEnterCritical
	mov	r0, r4
	bl	xStreamBufferSpacesAvailable
	cmp	r7, r0
	mov	r5, r0
	bls	.L61
	movs	r1, #0
	mov	r0, r1
	bl	xTaskGenericNotifyStateClear
	bl	xTaskGetCurrentTaskHandle
	str	r0, [r4, #20]
	bl	vPortExitCritical
	ldr	r3, [sp, #12]
	str	r3, [sp]
	movs	r3, #0
	mov	r1, r3
	mov	r2, r3
	mov	r0, r3
	bl	xTaskGenericNotifyWait
	str	r9, [r4, #20]
	add	r1, sp, #12
	add	r0, sp, #16
	bl	xTaskCheckForTimeOut
	cmp	r0, #0
	beq	.L62
.L63:
	cmp	r5, #0
	beq	.L58
	b	.L60
.L61:
	bl	vPortExitCritical
	b	.L63
	.size	xStreamBufferSend, .-xStreamBufferSend
	.section	.text.xStreamBufferSendFromISR,"ax",%progbits
	.align	1
	.global	xStreamBufferSendFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferSendFromISR, %function
xStreamBufferSendFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	lsls	r3, r3, #31
	ite	mi
	addmi	r8, r2, #4
	movpl	r8, r2
	mov	r6, r1
	mov	r4, r0
	mov	r5, r2
	bl	xStreamBufferSpacesAvailable
	mov	r1, r6
	mov	r3, r0
	str	r8, [sp]
	mov	r2, r5
	mov	r0, r4
	bl	prvWriteMessageToBuffer
	mov	r6, r0
	cbz	r0, .L77
	mov	r0, r4
	bl	prvBytesInBuffer
	ldr	r3, [r4, #12]
	cmp	r0, r3
	bcc	.L77
	.syntax unified
		mrs r8, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r3, [r4, #16]
	cbz	r3, .L82
	movs	r5, #0
	ldr	r0, [r4, #16]
	str	r7, [sp, #4]
	str	r5, [sp]
	mov	r3, r5
	mov	r2, r5
	mov	r1, r5
	bl	xTaskGenericNotifyFromISR
	str	r5, [r4, #16]
.L82:
	.syntax unified
		msr basepri, r8	
	.thumb
	.syntax unified
.L77:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	xStreamBufferSendFromISR, .-xStreamBufferSendFromISR
	.section	.text.xStreamBufferReceive,"ax",%progbits
	.align	1
	.global	xStreamBufferReceive
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferReceive, %function
xStreamBufferReceive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldrb	r6, [r0, #28]	@ zero_extendqisi2
	and	r6, r6, #1
	mov	r4, r0
	mov	r7, r1
	mov	r8, r2
	lsls	r6, r6, #2
	mov	r9, r3
	cbz	r3, .L88
	bl	vPortEnterCritical
	mov	r0, r4
	bl	prvBytesInBuffer
	cmp	r0, r6
	mov	r5, r0
	bls	.L89
	bl	vPortExitCritical
.L90:
	mov	r3, r5
	mov	r2, r8
	mov	r1, r7
	mov	r0, r4
	bl	prvReadMessageFromBuffer
	mov	r5, r0
	cbz	r0, .L93
	bl	vTaskSuspendAll
	ldr	r3, [r4, #20]
	cbz	r3, .L94
	movs	r6, #0
	ldr	r0, [r4, #20]
	str	r6, [sp]
	mov	r3, r6
	mov	r2, r6
	mov	r1, r6
	bl	xTaskGenericNotify
	str	r6, [r4, #20]
.L94:
	bl	xTaskResumeAll
	b	.L87
.L89:
	movs	r1, #0
	mov	r0, r1
	bl	xTaskGenericNotifyStateClear
	bl	xTaskGetCurrentTaskHandle
	str	r0, [r4, #16]
	bl	vPortExitCritical
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	mov	r0, r3
	str	r9, [sp]
	bl	xTaskGenericNotifyWait
	movs	r3, #0
	str	r3, [r4, #16]
	mov	r0, r4
.L88:
	bl	prvBytesInBuffer
	cmp	r0, r6
	mov	r5, r0
	bhi	.L90
.L93:
	movs	r5, #0
.L87:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	xStreamBufferReceive, .-xStreamBufferReceive
	.section	.text.xStreamBufferNextMessageLengthBytes,"ax",%progbits
	.align	1
	.global	xStreamBufferNextMessageLengthBytes
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferNextMessageLengthBytes, %function
xStreamBufferNextMessageLengthBytes:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	lsls	r3, r3, #31
	mov	r4, r0
	bmi	.L102
.L104:
	movs	r0, #0
.L101:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L102:
	bl	prvBytesInBuffer
	cmp	r0, #4
	bls	.L104
	movs	r2, #4
	ldr	r3, [r4]
	add	r1, sp, r2
	mov	r0, r4
	bl	prvReadBytesFromBuffer
	ldr	r0, [sp, #4]
	b	.L101
	.size	xStreamBufferNextMessageLengthBytes, .-xStreamBufferNextMessageLengthBytes
	.section	.text.xStreamBufferReceiveFromISR,"ax",%progbits
	.align	1
	.global	xStreamBufferReceiveFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferReceiveFromISR, %function
xStreamBufferReceiveFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldrb	r5, [r0, #28]	@ zero_extendqisi2
	mov	r6, r3
	mov	r4, r0
	mov	r7, r2
	bl	prvBytesInBuffer
	and	r5, r5, #1
	lsls	r5, r5, #2
	cmp	r0, r5
	mov	r3, r0
	bhi	.L106
.L108:
	movs	r5, #0
.L105:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L106:
	mov	r2, r7
	mov	r0, r4
	bl	prvReadMessageFromBuffer
	mov	r5, r0
	cmp	r0, #0
	beq	.L108
	.syntax unified
		mrs r7, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r3, [r4, #20]
	cbz	r3, .L109
	ldr	r0, [r4, #20]
	str	r6, [sp, #4]
	movs	r6, #0
	str	r6, [sp]
	mov	r3, r6
	mov	r2, r6
	mov	r1, r6
	bl	xTaskGenericNotifyFromISR
	str	r6, [r4, #20]
.L109:
	.syntax unified
		msr basepri, r7	
	.thumb
	.syntax unified
	b	.L105
	.size	xStreamBufferReceiveFromISR, .-xStreamBufferReceiveFromISR
	.section	.text.xStreamBufferIsEmpty,"ax",%progbits
	.align	1
	.global	xStreamBufferIsEmpty
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferIsEmpty, %function
xStreamBufferIsEmpty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	subs	r3, r0, r3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
	.size	xStreamBufferIsEmpty, .-xStreamBufferIsEmpty
	.section	.text.xStreamBufferIsFull,"ax",%progbits
	.align	1
	.global	xStreamBufferIsFull
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferIsFull, %function
xStreamBufferIsFull:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r4, [r0, #28]	@ zero_extendqisi2
	bl	xStreamBufferSpacesAvailable
	and	r4, r4, #1
	lsls	r4, r4, #2
	cmp	r0, r4
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	pop	{r4, pc}
	.size	xStreamBufferIsFull, .-xStreamBufferIsFull
	.section	.text.xStreamBufferSendCompletedFromISR,"ax",%progbits
	.align	1
	.global	xStreamBufferSendCompletedFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferSendCompletedFromISR, %function
xStreamBufferSendCompletedFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	.syntax unified
		mrs r6, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r0, [r0, #16]
	movs	r5, #0
	cbz	r0, .L119
	ldr	r0, [r4, #16]
	mov	r3, r5
	strd	r5, r1, [sp]
	mov	r2, r5
	mov	r1, r5
	bl	xTaskGenericNotifyFromISR
	str	r5, [r4, #16]
	movs	r0, #1
.L119:
	.syntax unified
		msr basepri, r6	
	.thumb
	.syntax unified
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	xStreamBufferSendCompletedFromISR, .-xStreamBufferSendCompletedFromISR
	.section	.text.xStreamBufferReceiveCompletedFromISR,"ax",%progbits
	.align	1
	.global	xStreamBufferReceiveCompletedFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xStreamBufferReceiveCompletedFromISR, %function
xStreamBufferReceiveCompletedFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	.syntax unified
		mrs r6, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r0, [r0, #20]
	movs	r5, #0
	cbz	r0, .L122
	ldr	r0, [r4, #20]
	mov	r3, r5
	strd	r5, r1, [sp]
	mov	r2, r5
	mov	r1, r5
	bl	xTaskGenericNotifyFromISR
	str	r5, [r4, #20]
	movs	r0, #1
.L122:
	.syntax unified
		msr basepri, r6	
	.thumb
	.syntax unified
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	xStreamBufferReceiveCompletedFromISR, .-xStreamBufferReceiveCompletedFromISR
	.section	.text.uxStreamBufferGetStreamBufferNumber,"ax",%progbits
	.align	1
	.global	uxStreamBufferGetStreamBufferNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	uxStreamBufferGetStreamBufferNumber, %function
uxStreamBufferGetStreamBufferNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #32]
	bx	lr
	.size	uxStreamBufferGetStreamBufferNumber, .-uxStreamBufferGetStreamBufferNumber
	.section	.text.vStreamBufferSetStreamBufferNumber,"ax",%progbits
	.align	1
	.global	vStreamBufferSetStreamBufferNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	vStreamBufferSetStreamBufferNumber, %function
vStreamBufferSetStreamBufferNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #32]
	bx	lr
	.size	vStreamBufferSetStreamBufferNumber, .-vStreamBufferSetStreamBufferNumber
	.section	.text.ucStreamBufferGetStreamBufferType,"ax",%progbits
	.align	1
	.global	ucStreamBufferGetStreamBufferType
	.syntax unified
	.thumb
	.thumb_func
	.type	ucStreamBufferGetStreamBufferType, %function
ucStreamBufferGetStreamBufferType:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #28]	@ zero_extendqisi2
	and	r0, r0, #1
	bx	lr
	.size	ucStreamBufferGetStreamBufferType, .-ucStreamBufferGetStreamBufferType
