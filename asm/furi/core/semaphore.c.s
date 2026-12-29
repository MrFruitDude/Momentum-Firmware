@ Main firmware build of furi/core/semaphore.c
@ hand-written: furi_semaphore_acquire furi_semaphore_release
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
	.file	"semaphore.c"
	.text
	.set	furi_semaphore_event_loop_get_link, folded_furi_core_message_queue_c_furi_message_queue_event_loop_get_link
	.section	.text.furi_semaphore_alloc,"ax",%progbits
	.align	1
	.global	furi_semaphore_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_alloc, %function
furi_semaphore_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	.syntax unified
	MRS r7, ipsr
	.thumb
	.syntax unified
	cbz	r7, .L3
.L19:
	mov	ip, #2
	.syntax unified
	sukima26:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	cmp	r0, #0
	beq	.L19
	cmp	r0, r1
	bcc	.L19
	movs	r0, #88
	bl	malloc
	cmp	r5, #1
	mov	r4, r0
	bne	.L6
	movs	r3, #3
	str	r3, [sp]
	mov	r2, r7
	mov	r3, r0
	mov	r1, r7
	mov	r0, r5
	bl	xQueueGenericCreateStatic
	cmp	r4, r0
	bne	.L19
	cbz	r6, .L2
	mov	r3, r7
	mov	r2, r7
	mov	r1, r7
	bl	xQueueGenericSend
	cmp	r0, #1
	b	.L21
.L6:
	mov	r2, r0
	mov	r1, r6
	mov	r0, r5
	bl	xQueueCreateCountingSemaphoreStatic
	cmp	r4, r0
.L21:
	bne	.L19
.L2:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	furi_semaphore_alloc, .-furi_semaphore_alloc
	.section	.text.furi_semaphore_free,"ax",%progbits
	.align	1
	.global	furi_semaphore_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_free, %function
furi_semaphore_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L23
.L28:
	mov	ip, #2
	.syntax unified
	sukima98:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cmp	r3, #0
	bne	.L28
	ldr	r3, [r0, #80]
	cmp	r3, #0
	bne	.L28
	ldr	r3, [r0, #84]
	cmp	r3, #0
	bne	.L28
	bl	vQueueDelete
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	furi_semaphore_free, .-furi_semaphore_free
@ FuriStatus furi_semaphore_acquire(FuriSemaphore* instance, uint32_t timeout)
@
@ The usual way (from a thread, and it works) runs straight through.
	.section	.text.furi_semaphore_acquire,"ax",%progbits
	.align	3
	.global	furi_semaphore_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_acquire, %function
furi_semaphore_acquire:
	cbz	r0, 5f
	push	{r3, r4, r5, lr}
	mrs	r3, ipsr
	mov	r4, r0
	mov	r5, r1
	cbnz	r3, 3f
	bl	xQueueSemaphoreTake
	cmp	r0, #1
	bne	2f
1:	ldr	r3, [r4, #84]		@ does somebody listen? See furi_event_loop_link_notify.s
	mrs	r2, basepri
	orrs	r3, r3, r2
	bne	8f
	movs	r0, #0
	pop	{r3, r4, r5, pc}
8:	add	r0, r4, #80		@ event_loop_link
	movs	r1, #2			@ FuriEventLoopEventOut
	bl	furi_event_loop_link_notify
	movs	r0, #0
	pop	{r3, r4, r5, pc}
2:	cmp	r5, #0
	ite	ne
	mvnne	r0, #1			@ FuriStatusErrorTimeout
	mvneq	r0, #2			@ FuriStatusErrorResource
	pop	{r3, r4, r5, pc}

3:	cbnz	r1, 4f			@ in an interrupt
	str	r1, [sp]		@ yield = false
	mov	r2, sp
	bl	xQueueReceiveFromISR
	cmp	r0, #1
	bne	2b			@ timeout is 0 here
	ldr	r3, [sp]
	cmp	r3, #0
	beq	1b
	mov	r3, #0xe000e000
	mov	r2, #0x10000000		@ switch threads after the interrupt
	str	r2, [r3, #0xd04]
	dsb
	isb
	b	1b
4:	mvn	r0, #3			@ FuriStatusErrorParameter
	pop	{r3, r4, r5, pc}
5:	mov	ip, #2			@ furi_check failed
	bl	__furi_crash_implementation
	.size	furi_semaphore_acquire, .-furi_semaphore_acquire
@ FuriStatus furi_semaphore_release(FuriSemaphore* instance)
@
@ The usual way (from a thread, and it works) runs straight through.
	.section	.text.furi_semaphore_release,"ax",%progbits
	.align	3
	.global	furi_semaphore_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_release, %function
furi_semaphore_release:
	cbz	r0, 4f
	push	{r2, r3, r4, lr}
	mrs	r3, ipsr
	mov	r4, r0
	cbnz	r3, 3f
	movs	r1, #0
	movs	r2, #0
	bl	xQueueGenericSend	@ r3 = 0: queueSEND_TO_BACK
	cmp	r0, #1
	bne	2f
1:	ldr	r3, [r4, #80]		@ does somebody listen? See furi_event_loop_link_notify.s
	mrs	r2, basepri
	orrs	r3, r3, r2
	bne	8f
	movs	r0, #0
	pop	{r2, r3, r4, pc}
8:	add	r0, r4, #80		@ event_loop_link
	movs	r1, #1			@ FuriEventLoopEventIn
	bl	furi_event_loop_link_notify
	movs	r0, #0
	pop	{r2, r3, r4, pc}
2:	mvn	r0, #2			@ FuriStatusErrorResource
	pop	{r2, r3, r4, pc}

3:	movs	r3, #0			@ in an interrupt
	str	r3, [sp]		@ yield = false
	mov	r1, sp
	bl	xQueueGiveFromISR
	cmp	r0, #1
	bne	2b
	ldr	r3, [sp]
	cmp	r3, #0
	beq	1b
	mov	r3, #0xe000e000
	mov	r2, #0x10000000		@ switch threads after the interrupt
	str	r2, [r3, #0xd04]
	dsb
	isb
	b	1b
4:	mov	ip, #2			@ furi_check failed
	bl	__furi_crash_implementation
	.size	furi_semaphore_release, .-furi_semaphore_release
	.section	.text.furi_semaphore_get_count,"ax",%progbits
	.align	1
	.global	furi_semaphore_get_count
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_get_count, %function
furi_semaphore_get_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L55
	mov	ip, #2
	.syntax unified
	sukima284:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L56
	pop	{r3, lr}
	b	uxQueueMessagesWaitingFromISR
.L56:
	pop	{r3, lr}
	b	uxQueueMessagesWaiting
	.size	furi_semaphore_get_count, .-furi_semaphore_get_count
	.section	.text.furi_semaphore_get_space,"ax",%progbits
	.align	1
	.global	furi_semaphore_get_space
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_get_space, %function
furi_semaphore_get_space:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_kernel_is_irq_or_masked
	cbnz	r0, .L61
	mov	r0, r4
	pop	{r4, lr}
	b	uxQueueSpacesAvailable
.L61:
	.syntax unified
		mrs r3, basepri											
	mov r2, #80												
	msr basepri, r2											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldrd	r2, r0, [r4, #56]
	subs	r0, r0, r2
	.syntax unified
		msr basepri, r3	
	.thumb
	.syntax unified
	pop	{r4, pc}
	.size	furi_semaphore_get_space, .-furi_semaphore_get_space
	.section	.text.furi_semaphore_event_loop_get_level,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_event_loop_get_level, %function
furi_semaphore_event_loop_get_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, lr}
	bne	.L63
	bl	furi_semaphore_get_count
.L66:
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
.L63:
	cmp	r1, #2
	bne	.L65
	bl	furi_semaphore_get_space
	b	.L66
.L65:
	mov	ip, #0
	.syntax unified
	sukima362:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_semaphore_event_loop_get_level, .-furi_semaphore_event_loop_get_level
	.global	furi_semaphore_event_loop_contract
	.section	.rodata.furi_semaphore_event_loop_contract,"a"
	.align	2
	.type	furi_semaphore_event_loop_contract, %object
	.size	furi_semaphore_event_loop_contract, 8
furi_semaphore_event_loop_contract:
	.word	furi_semaphore_event_loop_get_link
	.word	furi_semaphore_event_loop_get_level
