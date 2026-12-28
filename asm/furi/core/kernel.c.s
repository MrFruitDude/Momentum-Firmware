@ Main firmware build of furi/core/kernel.c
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
	.file	"kernel.c"
	.text
	.section	.text.furi_kernel_is_irq_or_masked,"ax",%progbits
	.align	1
	.global	furi_kernel_is_irq_or_masked
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_kernel_is_irq_or_masked, %function
furi_kernel_is_irq_or_masked:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.syntax unified
	MRS r4, ipsr
	.thumb
	.syntax unified
	cbnz	r4, .L3
	bl	xTaskGetSchedulerState
	cmp	r0, #1
	beq	.L4
	.syntax unified
	MRS r0, primask
	.thumb
	.syntax unified
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L2:
	pop	{r4, pc}
.L3:
	movs	r0, #1
	b	.L2
.L4:
	mov	r0, r4
	b	.L2
	.size	furi_kernel_is_irq_or_masked, .-furi_kernel_is_irq_or_masked
	.section	.text.furi_kernel_is_running,"ax",%progbits
	.align	1
	.global	furi_kernel_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_kernel_is_running, %function
furi_kernel_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	xTaskGetSchedulerState
	subs	r3, r0, #2
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	furi_kernel_is_running, .-furi_kernel_is_running
	.section	.text.furi_kernel_lock,"ax",%progbits
	.align	1
	.global	furi_kernel_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_kernel_lock, %function
furi_kernel_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_kernel_is_irq_or_masked
	mov	r4, r0
	cbz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima66:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	bl	xTaskGetSchedulerState
	cbz	r0, .L9
	cmp	r0, #2
	bne	.L10
	bl	vTaskSuspendAll
	mov	r0, r4
.L6:
	pop	{r4, pc}
.L9:
	movs	r0, #1
	b	.L6
.L10:
	mov	r0, #-1
	b	.L6
	.size	furi_kernel_lock, .-furi_kernel_lock
	.section	.text.furi_kernel_unlock,"ax",%progbits
	.align	1
	.global	furi_kernel_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_kernel_unlock, %function
furi_kernel_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_kernel_is_irq_or_masked
	mov	r4, r0
	cbz	r0, .L12
	mov	ip, #2
	.syntax unified
	sukima108:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	bl	xTaskGetSchedulerState
	cbz	r0, .L13
	cmp	r0, #2
	beq	.L17
.L15:
	mov	r0, #-1
.L11:
	pop	{r4, pc}
.L13:
	bl	xTaskResumeAll
	cmp	r0, #1
	beq	.L16
	bl	xTaskGetSchedulerState
	cmp	r0, #0
	beq	.L15
.L16:
	movs	r0, #1
	b	.L11
.L17:
	mov	r0, r4
	b	.L11
	.size	furi_kernel_unlock, .-furi_kernel_unlock
	.section	.text.furi_kernel_restore_lock,"ax",%progbits
	.align	1
	.global	furi_kernel_restore_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_kernel_restore_lock, %function
furi_kernel_restore_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L22
	mov	ip, #2
	.syntax unified
	sukima162:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	bl	xTaskGetSchedulerState
	bics	r3, r0, #2
	bne	.L26
	cmp	r4, #1
	bne	.L24
	bl	vTaskSuspendAll
.L23:
	mov	r0, r4
	pop	{r4, pc}
.L24:
	cbnz	r4, .L26
	bl	xTaskResumeAll
	cmp	r0, #1
	beq	.L23
	bl	xTaskGetSchedulerState
	subs	r4, r0, #2
	it	ne
	movne	r4, #-1
	b	.L23
.L26:
	mov	r4, #-1
	b	.L23
	.size	furi_kernel_restore_lock, .-furi_kernel_restore_lock
	.section	.text.furi_kernel_get_tick_frequency,"ax",%progbits
	.align	1
	.global	furi_kernel_get_tick_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_kernel_get_tick_frequency, %function
furi_kernel_get_tick_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #1000
	bx	lr
	.size	furi_kernel_get_tick_frequency, .-furi_kernel_get_tick_frequency
	.section	.text.furi_delay_tick,"ax",%progbits
	.align	1
	.global	furi_delay_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_delay_tick, %function
furi_delay_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L32
.L37:
	mov	ip, #2
	.syntax unified
	sukima232:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	bl	furi_thread_get_current_id
	mov	r5, r0
	bl	xTaskGetIdleTaskHandle
	cmp	r5, r0
	beq	.L37
	cbnz	r4, .L34
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
	pop	{r3, r4, r5, pc}
.L34:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	vTaskDelay
	.size	furi_delay_tick, .-furi_delay_tick
	.section	.text.furi_delay_until_tick,"ax",%progbits
	.align	1
	.global	furi_delay_until_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_delay_until_tick, %function
furi_delay_until_tick:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L39
.L43:
	mov	ip, #2
	.syntax unified
	sukima276:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	bl	furi_thread_get_current_id
	mov	r5, r0
	bl	xTaskGetIdleTaskHandle
	cmp	r5, r0
	beq	.L43
	bl	xTaskGetTickCount
	subs	r1, r4, r0
	cmp	r1, #0
	str	r0, [sp, #4]
	ble	.L42
	add	r0, sp, #4
	bl	xTaskDelayUntil
	clz	r0, r0
	lsrs	r0, r0, #5
	rsbs	r0, r0, #0
.L38:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L42:
	mvn	r0, #3
	b	.L38
	.size	furi_delay_until_tick, .-furi_delay_until_tick
	.section	.text.furi_get_tick,"ax",%progbits
	.align	1
	.global	furi_get_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_get_tick, %function
furi_get_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L45
	pop	{r3, lr}
	b	xTaskGetTickCountFromISR
.L45:
	pop	{r3, lr}
	b	xTaskGetTickCount
	.size	furi_get_tick, .-furi_get_tick
	.section	.text.furi_ms_to_ticks,"ax",%progbits
	.align	1
	.global	furi_ms_to_ticks
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_ms_to_ticks, %function
furi_ms_to_ticks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	furi_ms_to_ticks, .-furi_ms_to_ticks
	.section	.text.furi_delay_ms,"ax",%progbits
	.align	1
	.global	furi_delay_ms
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_delay_ms, %function
furi_delay_ms:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L48
	.syntax unified
	MRS r3, primask
	.thumb
	.syntax unified
	cbnz	r3, .L48
	bl	xTaskGetSchedulerState
	cmp	r0, #2
	bne	.L48
	subs	r3, r4, #1
	adds	r3, r3, #4
	it	ls
	addls	r4, r4, #1
	mov	r0, r4
	pop	{r4, lr}
	b	furi_delay_tick
.L48:
	cbz	r4, .L47
	mov	r0, #1000
	muls	r0, r4, r0
	pop	{r4, lr}
	b	furi_hal_cortex_delay_us
.L47:
	pop	{r4, pc}
	.size	furi_delay_ms, .-furi_delay_ms
	.section	.text.furi_delay_us,"ax",%progbits
	.align	1
	.global	furi_delay_us
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_delay_us, %function
furi_delay_us:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_cortex_delay_us
	.size	furi_delay_us, .-furi_delay_us
@ The same code is also used as:
	.global	vPortInitialiseBlocks
	.thumb_set	vPortInitialiseBlocks, furi_ms_to_ticks
