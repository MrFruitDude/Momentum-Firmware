@ Main firmware build of furi/core/event_loop_timer.c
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
	.file	"event_loop_timer.c"
	.text
	.section	.text.furi_event_loop_timer_get_remaining_time_private,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_get_remaining_time_private, %function
furi_event_loop_timer_get_remaining_time_private:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	xTaskGetTickCount
	ldrd	r3, r2, [r4, #12]
	subs	r1, r0, r2
	cmp	r3, r1
	itte	hi
	addhi	r3, r3, r2
	subhi	r0, r3, r0
	movls	r0, #0
	pop	{r4, pc}
	.size	furi_event_loop_timer_get_remaining_time_private, .-furi_event_loop_timer_get_remaining_time_private
	.section	.text.furi_event_loop_schedule_timer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_schedule_timer, %function
furi_event_loop_schedule_timer:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, sp
	mov	r5, r0
	mov	r6, r1
	mov	r0, r7
	bl	__furi_critical_enter
	mov	r0, r6
	bl	furi_event_loop_timer_get_remaining_time_private
	ldr	r3, [r5, #28]
	ldr	r4, [r5, #32]
	ldr	r10, [r3, #4]
	ldr	r9, [r4, #4]
	mov	r8, r0
.L5:
	cmp	r10, r4
	bne	.L7
	movs	r4, #0
.L6:
	ldm	r7, {r0, r1}
	bl	__furi_critical_exit
	add	r3, r6, #24
	cbz	r4, .L8
	ldr	r2, [r4, #24]
	str	r3, [r4, #24]!
	strd	r2, r4, [r6, #24]
.L10:
	str	r3, [r2, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L7:
	subs	r4, r4, #24
	mov	r0, r4
	bl	furi_event_loop_timer_get_remaining_time_private
	cmp	r0, r8
	bls	.L6
	mov	r4, r9
	ldr	r9, [r9, #4]
	b	.L5
.L8:
	ldr	r2, [r5, #28]
	str	r3, [r5, #28]!
	strd	r2, r5, [r6, #24]
	b	.L10
	.size	furi_event_loop_schedule_timer, .-furi_event_loop_schedule_timer
	.section	.text.furi_event_loop_timer_enqueue_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_enqueue_request, %function
furi_event_loop_timer_enqueue_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r3, [r0, #40]	@ zero_extendqisi2
	cbz	r3, .L12
	cmp	r3, #3
	bne	.L13
	mov	ip, #2
	.syntax unified
	sukima97:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	ldrd	r2, r3, [r0, #32]
	str	r3, [r2, #4]
	str	r2, [r3]
.L12:
	mov	r3, r0
	strb	r1, [r0, #40]
	ldr	r4, [r3], #32
	ldr	r2, [r4, #40]
	str	r3, [r4, #40]
	add	r1, r4, #36
	str	r2, [r0, #36]
	str	r1, [r0, #32]
	str	r3, [r2]
	movs	r3, #0
	str	r3, [sp]
	ldr	r0, [r4]
	movs	r3, #1
	movs	r2, #4
	movs	r1, #2
	bl	xTaskGenericNotify
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	furi_event_loop_timer_enqueue_request, .-furi_event_loop_timer_enqueue_request
	.section	.text.furi_event_loop_get_timer_wait_time,"ax",%progbits
	.align	1
	.global	furi_event_loop_get_timer_wait_time
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_get_timer_wait_time, %function
furi_event_loop_get_timer_wait_time:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #28]!
	cmp	r3, r0
	beq	.L18
	sub	r0, r3, #24
	b	furi_event_loop_timer_get_remaining_time_private
.L18:
	mov	r0, #-1
	bx	lr
	.size	furi_event_loop_get_timer_wait_time, .-furi_event_loop_get_timer_wait_time
	.section	.text.furi_event_loop_process_timer_queue,"ax",%progbits
	.align	1
	.global	furi_event_loop_process_timer_queue
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_process_timer_queue, %function
furi_event_loop_process_timer_queue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	add	r8, r0, #36
	movs	r6, #0
.L20:
	ldr	r4, [r5, #36]
	cmp	r4, r8
	bne	.L26
	pop	{r4, r5, r6, r7, r8, pc}
.L26:
	mov	r7, r4
	ldr	r3, [r7], #-32
	str	r3, [r5, #36]
	str	r8, [r3, #4]
	ldrb	r3, [r4, #9]	@ zero_extendqisi2
	cbz	r3, .L21
	ldrd	r2, r3, [r4, #-8]
	str	r3, [r2, #4]
	str	r2, [r3]
	strd	r6, r6, [r4, #-8]
.L21:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L22
	strb	r3, [r4, #9]
	ldr	r3, [r4, #-12]
	str	r3, [r4, #-20]
	bl	xTaskGetTickCount
	strb	r6, [r4, #8]
	str	r0, [r4, #-16]
	mov	r1, r7
	mov	r0, r5
	bl	furi_event_loop_schedule_timer
	b	.L20
.L22:
	cmp	r3, #2
	bne	.L24
	strh	r6, [r4, #8]	@ movhi
	b	.L20
.L24:
	cmp	r3, #3
	bne	.L25
	mov	r0, r7
	bl	free
	b	.L20
.L25:
	mov	ip, #0
	.syntax unified
	sukima220:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_event_loop_process_timer_queue, .-furi_event_loop_process_timer_queue
	.section	.text.furi_event_loop_process_expired_timers,"ax",%progbits
	.align	1
	.global	furi_event_loop_process_expired_timers
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_process_expired_timers, %function
furi_event_loop_process_expired_timers:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r3, r0
	mov	r5, r0
	ldr	r4, [r3, #28]!
	cmp	r4, r3
	bne	.L31
.L33:
	movs	r0, #0
.L32:
	pop	{r3, r4, r5, pc}
.L31:
	bl	xTaskGetTickCount
	ldr	r3, [r4, #-8]
	subs	r0, r0, r3
	ldr	r3, [r4, #-12]
	cmp	r3, r0
	bhi	.L33
	ldrd	r2, r3, [r4]
	str	r3, [r2, #4]
	str	r2, [r3]
	movs	r3, #0
	strd	r3, r3, [r4]
	ldrb	r3, [r4, #18]	@ zero_extendqisi2
	cbz	r3, .L34
	bl	xTaskGetTickCount
	ldrd	r1, r2, [r4, #-12]
	subs	r3, r0, r2
	udiv	r3, r3, r1
	mla	r2, r1, r3, r2
	str	r2, [r4, #-8]
	sub	r1, r4, #24
	mov	r0, r5
	bl	furi_event_loop_schedule_timer
.L35:
	ldrd	r3, r0, [r4, #-20]
	blx	r3
	movs	r0, #1
	b	.L32
.L34:
	strb	r3, [r4, #17]
	b	.L35
	.size	furi_event_loop_process_expired_timers, .-furi_event_loop_process_expired_timers
	.section	.text.furi_event_loop_timer_alloc,"ax",%progbits
	.align	1
	.global	furi_event_loop_timer_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_alloc, %function
furi_event_loop_timer_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r8, r3
	mov	r6, r0
	cbnz	r0, .L37
.L42:
	mov	ip, #2
	.syntax unified
	sukima301:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	ldr	r4, [r0]
	bl	furi_thread_get_current_id
	cmp	r4, r0
	bne	.L42
	cmp	r7, #0
	beq	.L42
	cmp	r5, #1
	bhi	.L42
	movs	r0, #44
	bl	malloc
	and	r5, r5, #1
	movs	r3, #0
	strd	r6, r7, [r0]
	strd	r3, r3, [r0, #24]
	strd	r3, r3, [r0, #32]
	str	r8, [r0, #8]
	strb	r5, [r0, #42]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	furi_event_loop_timer_alloc, .-furi_event_loop_timer_alloc
	.section	.text.furi_event_loop_timer_free,"ax",%progbits
	.align	1
	.global	furi_event_loop_timer_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_free, %function
furi_event_loop_timer_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L44
.L46:
	mov	ip, #2
	.syntax unified
	sukima343:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	ldr	r3, [r0]
	ldr	r5, [r3]
	bl	furi_thread_get_current_id
	cmp	r5, r0
	bne	.L46
	mov	r0, r4
	movs	r1, #3
	pop	{r3, r4, r5, lr}
	b	furi_event_loop_timer_enqueue_request
	.size	furi_event_loop_timer_free, .-furi_event_loop_timer_free
	.section	.text.furi_event_loop_timer_start,"ax",%progbits
	.align	1
	.global	furi_event_loop_timer_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_start, %function
furi_event_loop_timer_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L48
.L50:
	mov	ip, #2
	.syntax unified
	sukima374:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r3, [r0]
	ldr	r6, [r3]
	bl	furi_thread_get_current_id
	cmp	r6, r0
	bne	.L50
	str	r5, [r4, #20]
	mov	r0, r4
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	furi_event_loop_timer_enqueue_request
	.size	furi_event_loop_timer_start, .-furi_event_loop_timer_start
	.section	.text.furi_event_loop_timer_restart,"ax",%progbits
	.align	1
	.global	furi_event_loop_timer_restart
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_restart, %function
furi_event_loop_timer_restart:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L52
.L54:
	mov	ip, #2
	.syntax unified
	sukima405:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	ldr	r3, [r0]
	ldr	r5, [r3]
	bl	furi_thread_get_current_id
	cmp	r5, r0
	bne	.L54
	ldr	r3, [r4, #12]
	str	r3, [r4, #20]
	mov	r0, r4
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	furi_event_loop_timer_enqueue_request
	.size	furi_event_loop_timer_restart, .-furi_event_loop_timer_restart
	.section	.text.furi_event_loop_timer_stop,"ax",%progbits
	.align	1
	.global	furi_event_loop_timer_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_stop, %function
furi_event_loop_timer_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L56
.L58:
	mov	ip, #2
	.syntax unified
	sukima437:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldr	r3, [r0]
	ldr	r5, [r3]
	bl	furi_thread_get_current_id
	cmp	r5, r0
	bne	.L58
	mov	r0, r4
	movs	r1, #2
	pop	{r3, r4, r5, lr}
	b	furi_event_loop_timer_enqueue_request
	.size	furi_event_loop_timer_stop, .-furi_event_loop_timer_stop
	.section	.text.furi_event_loop_timer_get_remaining_time,"ax",%progbits
	.align	1
	.global	furi_event_loop_timer_get_remaining_time
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_get_remaining_time, %function
furi_event_loop_timer_get_remaining_time:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima466:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	pop	{r3, lr}
	b	furi_event_loop_timer_get_remaining_time_private
	.size	furi_event_loop_timer_get_remaining_time, .-furi_event_loop_timer_get_remaining_time
	.section	.text.furi_event_loop_timer_get_interval,"ax",%progbits
	.align	1
	.global	furi_event_loop_timer_get_interval
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_get_interval, %function
furi_event_loop_timer_get_interval:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L62
	mov	ip, #2
	.syntax unified
	sukima485:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L62:
	ldr	r0, [r0, #12]
	pop	{r3, pc}
	.size	furi_event_loop_timer_get_interval, .-furi_event_loop_timer_get_interval
	.section	.text.furi_event_loop_timer_is_running,"ax",%progbits
	.align	1
	.global	furi_event_loop_timer_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_timer_is_running, %function
furi_event_loop_timer_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L64
	mov	ip, #2
	.syntax unified
	sukima506:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	ldrb	r0, [r0, #41]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	furi_event_loop_timer_is_running, .-furi_event_loop_timer_is_running
