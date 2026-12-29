@ Main firmware build of lib/subghz/subghz_worker.c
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
	.file	"subghz_worker.c"
	.text
	.section	.rodata.subghz_worker_thread_callback.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Overrun buffer\000"
.LC1:
	.ascii	"SubGhzWorker\000"
	.section	.text.subghz_worker_thread_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_thread_callback, %function
subghz_worker_thread_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
.L3:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	and	r0, r3, #255
	cbnz	r3, .L9
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L9:
	movs	r2, #4
	ldr	r0, [r4, #4]
	movs	r3, #10
	add	r1, sp, r2
	bl	furi_stream_buffer_receive
	cmp	r0, #4
	bne	.L3
	ldr	r5, [sp, #4]
	cmp	r5, #1073741824
	bcs	.L4
	ldr	r2, .L17
	ldr	r1, .L17+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r4, #20]
	cmp	r3, #0
	beq	.L3
	ldr	r0, [r4, #28]
	blx	r3
	b	.L3
.L4:
	ldrh	r3, [r4, #16]
	lsrs	r6, r5, #24
	ubfx	r5, r5, #0, #30
	cmp	r3, r5
	bhi	.L6
	and	r6, r6, #192
	sub	r2, r6, #128
	ldrb	r3, [r4, #15]	@ zero_extendqisi2
	rsbs	r6, r2, #0
	adcs	r6, r6, r2
	cmp	r6, r3, lsr #6
	lsr	r1, r3, #6
	bne	.L7
.L6:
	ldr	r3, [r4, #12]
	ubfx	r2, r3, #0, #30
	add	r2, r2, r5
	bfi	r3, r2, #0, #30
	str	r3, [r4, #12]
	b	.L3
.L7:
	ldr	r3, [r4, #24]
	cbz	r3, .L8
	ldr	r2, [r4, #12]
	ldr	r0, [r4, #28]
	subs	r1, r1, #0
	bic	r2, r2, #-1073741824
	it	ne
	movne	r1, #1
	blx	r3
.L8:
	ldr	r3, [r4, #12]
	bfi	r3, r5, #0, #30
	str	r3, [r4, #12]
	ubfx	r3, r3, #24, #8
	bfi	r3, r6, #6, #2
	strb	r3, [r4, #15]
	b	.L3
.L18:
	.align	2
.L17:
	.word	.LC0
	.word	.LC1
	.size	subghz_worker_thread_callback, .-subghz_worker_thread_callback
	.section	.text.subghz_worker_rx_callback,"ax",%progbits
	.align	1
	.global	subghz_worker_rx_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_rx_callback, %function
subghz_worker_rx_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r3, r0
	ldr	r0, [r2, #4]
	mov	r4, r2
	cbz	r0, .L19
	adds	r3, r3, #1
	bic	r1, r1, #-1073741824
	orr	r1, r1, r3, lsl #30
	ldrb	r3, [r2, #9]	@ zero_extendqisi2
	str	r1, [sp, #4]
	cbz	r3, .L21
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	movs	r2, #0
	bfi	r3, r2, #6, #2
	strb	r2, [r4, #9]
	strb	r3, [sp, #7]
.L21:
	movs	r2, #4
	movs	r3, #0
	add	r1, sp, r2
	bl	furi_stream_buffer_send
	cmp	r0, #4
	itt	ne
	movne	r3, #1
	strbne	r3, [r4, #9]
.L19:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	subghz_worker_rx_callback, .-subghz_worker_rx_callback
	.section	.text.subghz_worker_alloc,"ax",%progbits
	.align	1
	.global	subghz_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_alloc, %function
subghz_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #32
	bl	malloc
	ldr	r2, .L30
	mov	r4, r0
	mov	r3, r0
	mov	r1, #2048
	ldr	r0, .L30+4
	bl	furi_thread_alloc_ex
	movs	r3, #30
	str	r0, [r4]
	strh	r3, [r4, #16]	@ movhi
	mov	r0, r4
	pop	{r4, pc}
.L31:
	.align	2
.L30:
	.word	subghz_worker_thread_callback
	.word	.LC1
	.size	subghz_worker_alloc, .-subghz_worker_alloc
	.section	.text.subghz_worker_free,"ax",%progbits
	.align	1
	.global	subghz_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_free, %function
subghz_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima212:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	ldr	r0, [r0, #4]
	cbz	r0, .L34
	bl	furi_stream_buffer_free
.L34:
	ldr	r0, [r4]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_worker_free, .-subghz_worker_free
	.section	.text.subghz_worker_set_overrun_callback,"ax",%progbits
	.align	1
	.global	subghz_worker_set_overrun_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_set_overrun_callback, %function
subghz_worker_set_overrun_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima241:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	str	r1, [r0, #20]
	pop	{r3, pc}
	.size	subghz_worker_set_overrun_callback, .-subghz_worker_set_overrun_callback
	.section	.text.subghz_worker_set_pair_callback,"ax",%progbits
	.align	1
	.global	subghz_worker_set_pair_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_set_pair_callback, %function
subghz_worker_set_pair_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L41
	mov	ip, #2
	.syntax unified
	sukima260:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	str	r1, [r0, #24]
	pop	{r3, pc}
	.size	subghz_worker_set_pair_callback, .-subghz_worker_set_pair_callback
	.section	.text.subghz_worker_set_context,"ax",%progbits
	.align	1
	.global	subghz_worker_set_context
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_set_context, %function
subghz_worker_set_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L43
	mov	ip, #2
	.syntax unified
	sukima279:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	str	r1, [r0, #28]
	pop	{r3, pc}
	.size	subghz_worker_set_context, .-subghz_worker_set_context
	.section	.text.subghz_worker_start,"ax",%progbits
	.align	1
	.global	subghz_worker_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_start, %function
subghz_worker_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L45
.L48:
	mov	ip, #2
	.syntax unified
	sukima300:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L45:
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L48
	ldr	r3, [r0, #4]
	cbnz	r3, .L47
	movs	r1, #4
	mov	r0, #16384
	bl	furi_stream_buffer_alloc
	str	r0, [r4, #4]
.L47:
	movs	r3, #1
	ldr	r0, [r4]
	strb	r3, [r4, #8]
	pop	{r4, lr}
	b	furi_thread_start
	.size	subghz_worker_start, .-subghz_worker_start
	.section	.text.subghz_worker_stop,"ax",%progbits
	.align	1
	.global	subghz_worker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_stop, %function
subghz_worker_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L50
.L52:
	mov	ip, #2
	.syntax unified
	sukima339:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L52
	movs	r3, #0
	strb	r3, [r0, #8]
	pop	{r3, lr}
	ldr	r0, [r0]
	b	furi_thread_join
	.size	subghz_worker_stop, .-subghz_worker_stop
	.section	.text.subghz_worker_is_running,"ax",%progbits
	.align	1
	.global	subghz_worker_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_is_running, %function
subghz_worker_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L54
	mov	ip, #2
	.syntax unified
	sukima366:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	subghz_worker_is_running, .-subghz_worker_is_running
	.section	.text.subghz_worker_set_filter,"ax",%progbits
	.align	1
	.global	subghz_worker_set_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_worker_set_filter, %function
subghz_worker_set_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L56
	mov	ip, #2
	.syntax unified
	sukima387:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	strh	r1, [r0, #16]	@ movhi
	pop	{r3, pc}
	.size	subghz_worker_set_filter, .-subghz_worker_set_filter
