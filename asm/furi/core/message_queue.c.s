@ Main firmware build of furi/core/message_queue.c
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
	.file	"message_queue.c"
	.text
	.section	.text.furi_message_queue_event_loop_get_link,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_event_loop_get_link, %function
furi_message_queue_event_loop_get_link:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #80
	bx	lr
	.size	furi_message_queue_event_loop_get_link, .-furi_message_queue_event_loop_get_link
	.section	.text.furi_message_queue_alloc,"ax",%progbits
	.align	1
	.global	furi_message_queue_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_alloc, %function
furi_message_queue_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	bl	furi_kernel_is_irq_or_masked
	mov	r7, r0
	cbnz	r0, .L9
	cbz	r5, .L9
	cbnz	r6, .L4
.L9:
	mov	ip, #2
	.syntax unified
	sukima33:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	mul	r0, r6, r5
	adds	r0, r0, #88
	bl	malloc
	str	r7, [sp]
	mov	r4, r0
	mov	r3, r0
	add	r2, r0, #88
	mov	r1, r6
	mov	r0, r5
	bl	xQueueGenericCreateStatic
	cmp	r4, r0
	bne	.L9
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	furi_message_queue_alloc, .-furi_message_queue_alloc
	.section	.text.furi_message_queue_free,"ax",%progbits
	.align	1
	.global	furi_message_queue_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_free, %function
furi_message_queue_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L11
.L16:
	mov	ip, #2
	.syntax unified
	sukima75:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	cmp	r4, #0
	beq	.L16
	ldr	r3, [r4, #80]
	cmp	r3, #0
	bne	.L16
	ldr	r3, [r4, #84]
	cmp	r3, #0
	bne	.L16
	mov	r0, r4
	bl	vQueueDelete
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	furi_message_queue_free, .-furi_message_queue_free
	.section	.text.furi_message_queue_put,"ax",%progbits
	.align	1
	.global	furi_message_queue_put
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_put, %function
furi_message_queue_put:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L18
	mov	ip, #2
	.syntax unified
	sukima111:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	bl	furi_kernel_is_irq_or_masked
	mov	r3, r0
	cbz	r0, .L19
	cbz	r6, .L27
	cbnz	r4, .L27
	mov	r3, r4
	add	r2, sp, #4
	mov	r1, r6
	mov	r0, r5
	str	r4, [sp, #4]
	bl	xQueueGenericSendFromISR
	cmp	r0, #1
	beq	.L21
.L24:
	mvn	r0, #2
.L17:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L21:
	ldr	r3, [sp, #4]
	cbz	r3, .L23
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L23:
	add	r0, r5, #80
	movs	r1, #1
	bl	furi_event_loop_link_notify
	movs	r0, #0
	b	.L17
.L19:
	cbz	r6, .L27
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	bl	xQueueGenericSend
	cmp	r0, #1
	beq	.L23
	cmp	r4, #0
	beq	.L24
	mvn	r0, #1
	b	.L17
.L27:
	mvn	r0, #3
	b	.L17
	.size	furi_message_queue_put, .-furi_message_queue_put
	.section	.text.furi_message_queue_get,"ax",%progbits
	.align	1
	.global	furi_message_queue_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_get, %function
furi_message_queue_get:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima206:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L37
	cbz	r6, .L45
	cbnz	r5, .L45
	add	r2, sp, #4
	mov	r1, r6
	mov	r0, r4
	str	r5, [sp, #4]
	bl	xQueueReceiveFromISR
	cmp	r0, #1
	beq	.L39
.L42:
	mvn	r0, #2
.L35:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L39:
	ldr	r3, [sp, #4]
	cbz	r3, .L41
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L41:
	add	r0, r4, #80
	movs	r1, #2
	bl	furi_event_loop_link_notify
	movs	r0, #0
	b	.L35
.L37:
	cbz	r6, .L45
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	xQueueReceive
	cmp	r0, #1
	beq	.L41
	cmp	r5, #0
	beq	.L42
	mvn	r0, #1
	b	.L35
.L45:
	mvn	r0, #3
	b	.L35
	.size	furi_message_queue_get, .-furi_message_queue_get
	.section	.text.furi_message_queue_get_capacity,"ax",%progbits
	.align	1
	.global	furi_message_queue_get_capacity
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_get_capacity, %function
furi_message_queue_get_capacity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L54
	mov	ip, #2
	.syntax unified
	sukima297:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldr	r0, [r0, #60]
	pop	{r3, pc}
	.size	furi_message_queue_get_capacity, .-furi_message_queue_get_capacity
	.section	.text.furi_message_queue_get_message_size,"ax",%progbits
	.align	1
	.global	furi_message_queue_get_message_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_get_message_size, %function
furi_message_queue_get_message_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L56
	mov	ip, #2
	.syntax unified
	sukima318:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldr	r0, [r0, #64]
	pop	{r3, pc}
	.size	furi_message_queue_get_message_size, .-furi_message_queue_get_message_size
	.section	.text.furi_message_queue_get_count,"ax",%progbits
	.align	1
	.global	furi_message_queue_get_count
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_get_count, %function
furi_message_queue_get_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L58
	mov	ip, #2
	.syntax unified
	sukima340:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L59
	mov	r0, r4
	pop	{r4, lr}
	b	uxQueueMessagesWaitingFromISR
.L59:
	mov	r0, r4
	pop	{r4, lr}
	b	uxQueueMessagesWaiting
	.size	furi_message_queue_get_count, .-furi_message_queue_get_count
	.section	.text.furi_message_queue_get_space,"ax",%progbits
	.align	1
	.global	furi_message_queue_get_space
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_get_space, %function
furi_message_queue_get_space:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L61
	mov	ip, #2
	.syntax unified
	sukima373:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	bl	furi_kernel_is_irq_or_masked
	cbnz	r0, .L65
	mov	r0, r4
	pop	{r4, lr}
	b	uxQueueSpacesAvailable
.L65:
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
	.size	furi_message_queue_get_space, .-furi_message_queue_get_space
	.section	.text.furi_message_queue_event_loop_get_level,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_event_loop_get_level, %function
furi_message_queue_event_loop_get_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, lr}
	bne	.L67
	bl	furi_message_queue_get_count
.L70:
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
.L67:
	cmp	r1, #2
	bne	.L69
	bl	furi_message_queue_get_space
	b	.L70
.L69:
	mov	ip, #0
	.syntax unified
	sukima430:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_message_queue_event_loop_get_level, .-furi_message_queue_event_loop_get_level
	.section	.text.furi_message_queue_reset,"ax",%progbits
	.align	1
	.global	furi_message_queue_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_message_queue_reset, %function
furi_message_queue_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima444:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	bl	furi_kernel_is_irq_or_masked
	mov	r4, r0
	cbnz	r0, .L74
	mov	r1, r0
	mov	r0, r5
	bl	xQueueGenericReset
	add	r0, r5, #80
	movs	r1, #2
	bl	furi_event_loop_link_notify
	mov	r0, r4
.L71:
	pop	{r3, r4, r5, pc}
.L74:
	mvn	r0, #5
	b	.L71
	.size	furi_message_queue_reset, .-furi_message_queue_reset
	.global	furi_message_queue_event_loop_contract
	.section	.rodata.furi_message_queue_event_loop_contract,"a"
	.align	2
	.type	furi_message_queue_event_loop_contract, %object
	.size	furi_message_queue_event_loop_contract, 8
furi_message_queue_event_loop_contract:
	.word	furi_message_queue_event_loop_get_link
	.word	furi_message_queue_event_loop_get_level
@ The same code is also used as:
	.global	folded_furi_core_message_queue_c_furi_message_queue_event_loop_get_link
	.thumb_set	folded_furi_core_message_queue_c_furi_message_queue_event_loop_get_link, furi_message_queue_event_loop_get_link
