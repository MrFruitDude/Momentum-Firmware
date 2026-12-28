@ Main firmware build of furi/core/event_loop_tick.c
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
	.file	"event_loop_tick.c"
	.text
	.section	.text.furi_event_loop_init_tick,"ax",%progbits
	.align	1
	.global	furi_event_loop_init_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_init_tick, %function
furi_event_loop_init_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #60]
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L1
	bl	xTaskGetTickCount
	str	r0, [r4, #56]
.L1:
	pop	{r4, pc}
	.size	furi_event_loop_init_tick, .-furi_event_loop_init_tick
	.section	.text.furi_event_loop_process_tick,"ax",%progbits
	.align	1
	.global	furi_event_loop_process_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_process_tick, %function
furi_event_loop_process_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #60]
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L6
	bl	xTaskGetTickCount
	ldrd	r3, r2, [r4, #52]
	subs	r0, r0, r2
	cmp	r3, r0
	bhi	.L6
	add	r3, r3, r2
	str	r3, [r4, #56]
	ldrd	r3, r0, [r4, #60]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L6:
	pop	{r4, pc}
	.size	furi_event_loop_process_tick, .-furi_event_loop_process_tick
	.section	.text.furi_event_loop_get_tick_wait_time,"ax",%progbits
	.align	1
	.global	furi_event_loop_get_tick_wait_time
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_get_tick_wait_time, %function
furi_event_loop_get_tick_wait_time:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #60]
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L12
	bl	xTaskGetTickCount
	ldrd	r3, r2, [r4, #52]
	subs	r1, r0, r2
	cmp	r3, r1
	bls	.L13
	add	r3, r3, r2
	subs	r0, r3, r0
.L10:
	pop	{r4, pc}
.L12:
	mov	r0, #-1
	b	.L10
.L13:
	movs	r0, #0
	b	.L10
	.size	furi_event_loop_get_tick_wait_time, .-furi_event_loop_get_tick_wait_time
	.section	.text.furi_event_loop_tick_set,"ax",%progbits
	.align	1
	.global	furi_event_loop_tick_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_tick_set, %function
furi_event_loop_tick_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L15
.L22:
	mov	ip, #2
	.syntax unified
	sukima99:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	ldr	r8, [r0]
	bl	furi_thread_get_current_id
	cmp	r8, r0
	bne	.L22
	cbz	r6, .L17
	cmp	r5, #0
	beq	.L22
.L17:
	strd	r6, r7, [r4, #60]
	str	r5, [r4, #52]
	bl	xTaskGetTickCount
	str	r0, [r4, #56]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	furi_event_loop_tick_set, .-furi_event_loop_tick_set
