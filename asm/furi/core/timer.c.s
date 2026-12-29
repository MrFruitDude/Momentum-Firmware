@ Main firmware build of furi/core/timer.c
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
	.file	"timer.c"
	.text
	.section	.text.furi_timer_flush_epilogue,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_flush_epilogue, %function
furi_timer_flush_epilogue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vTaskSuspendAll
	mov	r0, r4
	movs	r1, #1
	bl	xEventGroupSetBits
	pop	{r4, lr}
	b	xTaskResumeAll
	.size	furi_timer_flush_epilogue, .-furi_timer_flush_epilogue
	.section	.text.furi_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_callback, %function
furi_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	pvTimerGetTimerID
	mov	r4, r0
	cbnz	r0, .L3
	mov	ip, #2
	.syntax unified
	sukima28:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	mov	r0, r5
	bl	pcTimerGetName
	ldr	r5, .L4
	str	r0, [r5]
	ldrd	r3, r0, [r4, #44]
	blx	r3
	movs	r3, #0
	str	r3, [r5]
	pop	{r3, r4, r5, pc}
.L5:
	.align	2
.L4:
	.word	current_timer_name
	.size	furi_timer_callback, .-furi_timer_callback
	.section	.text.furi_timer_get_current_name,"ax",%progbits
	.align	1
	.global	furi_timer_get_current_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_get_current_name, %function
furi_timer_get_current_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L7
	ldr	r0, [r3]
	bx	lr
.L8:
	.align	2
.L7:
	.word	current_timer_name
	.size	furi_timer_get_current_name, .-furi_timer_get_current_name
	.section	.text.furi_timer_alloc,"ax",%progbits
	.align	1
	.global	furi_timer_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_alloc, %function
furi_timer_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	bl	furi_kernel_is_irq_or_masked
	cbnz	r0, .L13
	cbnz	r5, .L11
.L13:
	mov	ip, #2
	.syntax unified
	sukima88:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	movs	r0, #52
	bl	malloc
	strd	r5, r7, [r0, #44]
	mov	r4, r0
	bl	furi_thread_get_current_id
	bl	furi_thread_get_appid
	subs	r2, r6, #0
	ldr	r3, .L14
	str	r3, [sp]
	it	ne
	movne	r2, #1
	str	r4, [sp, #4]
	mov	r3, r4
	mov	r1, #-1
	bl	xTimerCreateStatic
	cmp	r4, r0
	bne	.L13
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L15:
	.align	2
.L14:
	.word	furi_timer_callback
	.size	furi_timer_alloc, .-furi_timer_alloc
	.section	.text.furi_timer_flush,"ax",%progbits
	.align	1
	.global	furi_timer_flush
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_flush, %function
furi_timer_flush:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #40
	movs	r2, #32
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	add	r0, sp, #8
	bl	xEventGroupCreateStatic
	mov	r3, #-1
	mov	r1, r0
	mov	r4, r0
	movs	r2, #0
	ldr	r0, .L20
	bl	xTimerPendFunctionCall
	cmp	r0, #1
	mov	r3, r0
	beq	.L17
.L19:
	mov	ip, #2
	.syntax unified
	sukima152:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	mov	r2, #-1
	str	r2, [sp]
	mov	r1, r0
	movs	r2, #0
	mov	r0, r4
	bl	xEventGroupWaitBits
	cmp	r0, #1
	bne	.L19
	mov	r0, r4
	bl	vEventGroupDelete
	add	sp, sp, #40
	@ sp needed
	pop	{r4, pc}
.L21:
	.align	2
.L20:
	.word	furi_timer_flush_epilogue
	.size	furi_timer_flush, .-furi_timer_flush
	.section	.text.furi_timer_free,"ax",%progbits
	.align	1
	.global	furi_timer_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_free, %function
furi_timer_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	bl	furi_kernel_is_irq_or_masked
	mov	r3, r0
	cbz	r0, .L23
.L27:
	mov	ip, #2
	.syntax unified
	sukima195:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	cmp	r4, #0
	beq	.L27
	mov	r2, #-1
	str	r2, [sp]
	movs	r1, #5
	mov	r2, r0
	mov	r0, r4
	bl	xTimerGenericCommand
	cmp	r0, #1
	bne	.L27
	bl	furi_timer_flush
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	free
	.size	furi_timer_free, .-furi_timer_free
	.section	.text.furi_timer_start,"ax",%progbits
	.align	1
	.global	furi_timer_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_start, %function
furi_timer_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	furi_kernel_is_irq_or_masked
	mov	r3, r0
	cbz	r0, .L29
.L35:
	mov	ip, #2
	.syntax unified
	sukima237:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	cmp	r4, #0
	beq	.L35
	adds	r2, r5, #1
	beq	.L35
	mov	r2, #-1
	str	r2, [sp]
	movs	r1, #4
	mov	r2, r5
	mov	r0, r4
	bl	xTimerGenericCommand
	cmp	r0, #1
	ite	ne
	mvnne	r0, #2
	moveq	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	furi_timer_start, .-furi_timer_start
	.section	.text.furi_timer_restart,"ax",%progbits
	.align	1
	.global	furi_timer_restart
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_restart, %function
furi_timer_restart:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	bl	furi_kernel_is_irq_or_masked
	mov	r4, r0
	cbz	r0, .L37
.L44:
	mov	ip, #2
	.syntax unified
	sukima281:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	cmp	r5, #0
	beq	.L44
	adds	r3, r6, #1
	beq	.L44
	mov	r7, #-1
	mov	r3, r0
	str	r7, [sp]
	mov	r2, r6
	movs	r1, #4
	mov	r0, r5
	bl	xTimerGenericCommand
	cmp	r0, #1
	bne	.L40
	bl	xTaskGetTickCount
	str	r7, [sp]
	mov	r2, r0
	mov	r3, r4
	movs	r1, #2
	mov	r0, r5
	bl	xTimerGenericCommand
	cmp	r0, #1
	beq	.L42
.L40:
	mvn	r0, #2
.L36:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L42:
	mov	r0, r4
	b	.L36
	.size	furi_timer_restart, .-furi_timer_restart
	.section	.text.furi_timer_stop,"ax",%progbits
	.align	1
	.global	furi_timer_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_stop, %function
furi_timer_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	bl	furi_kernel_is_irq_or_masked
	mov	r4, r0
	cbz	r0, .L46
.L50:
	mov	ip, #2
	.syntax unified
	sukima345:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	cmp	r5, #0
	beq	.L50
	mov	r3, #-1
	str	r3, [sp]
	mov	r2, r0
	mov	r3, r0
	movs	r1, #3
	mov	r0, r5
	bl	xTimerGenericCommand
	cmp	r0, #1
	bne	.L50
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	furi_timer_stop, .-furi_timer_stop
	.section	.text.furi_timer_is_running,"ax",%progbits
	.align	1
	.global	furi_timer_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_is_running, %function
furi_timer_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L52
.L54:
	mov	ip, #2
	.syntax unified
	sukima386:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	cmp	r4, #0
	beq	.L54
	mov	r0, r4
	pop	{r4, lr}
	b	xTimerIsTimerActive
	.size	furi_timer_is_running, .-furi_timer_is_running
	.section	.text.furi_timer_get_expire_time,"ax",%progbits
	.align	1
	.global	furi_timer_get_expire_time
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_get_expire_time, %function
furi_timer_get_expire_time:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L56
.L58:
	mov	ip, #2
	.syntax unified
	sukima413:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	cmp	r4, #0
	beq	.L58
	mov	r0, r4
	pop	{r4, lr}
	b	xTimerGetExpiryTime
	.size	furi_timer_get_expire_time, .-furi_timer_get_expire_time
	.section	.text.furi_timer_pending_callback,"ax",%progbits
	.align	1
	.global	furi_timer_pending_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_pending_callback, %function
furi_timer_pending_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L60
.L64:
	mov	ip, #2
	.syntax unified
	sukima440:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L61
	movs	r3, #0
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	xTimerPendFunctionCallFromISR
.L62:
	cmp	r0, #1
	bne	.L64
	pop	{r4, r5, r6, pc}
.L61:
	mov	r3, #-1
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	xTimerPendFunctionCall
	b	.L62
	.size	furi_timer_pending_callback, .-furi_timer_pending_callback
	.section	.text.furi_timer_set_thread_priority,"ax",%progbits
	.align	1
	.global	furi_timer_set_thread_priority
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_timer_set_thread_priority, %function
furi_timer_set_thread_priority:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	furi_kernel_is_irq_or_masked
	mov	r4, r0
	cbz	r0, .L66
.L72:
	mov	ip, #2
.L71:
	.syntax unified
	sukima488:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L66:
	bl	xTimerGetTimerDaemonTaskHandle
	cmp	r0, #0
	beq	.L72
	cbnz	r5, .L68
	movs	r1, #2
.L70:
	pop	{r3, r4, r5, lr}
	b	vTaskPrioritySet
.L68:
	cmp	r5, #1
	bne	.L69
	movs	r1, #31
	b	.L70
.L69:
	mov	ip, r4
	b	.L71
	.size	furi_timer_set_thread_priority, .-furi_timer_set_thread_priority
	.global	current_timer_name
	.section	.bss.current_timer_name,"aw",%nobits
	.align	2
	.type	current_timer_name, %object
	.size	current_timer_name, 4
current_timer_name:
	.space	4
