@ Main firmware build of targets/f7/furi_hal/furi_hal_serial_control.c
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
	.file	"furi_hal_serial_control.c"
	.text
	.section	.text.furi_hal_serial_control_handler_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_handler_stop, %function
furi_hal_serial_control_handler_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	furi_hal_serial_control_handler_stop, .-furi_hal_serial_control_handler_stop
	.section	.text.furi_hal_serial_control_handler_is_busy,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_handler_is_busy, %function
furi_hal_serial_control_handler_is_busy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
	ldrb	r2, [r0]	@ zero_extendqisi2
	ldr	r3, [r3]
	add	r3, r3, r2, lsl #1
	movs	r0, #1
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	strb	r3, [r1]
	bx	lr
.L4:
	.align	2
.L3:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_handler_is_busy, .-furi_hal_serial_control_handler_is_busy
	.section	.text.furi_hal_serial_control_handler_expansion_irq,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_handler_expansion_irq, %function
furi_hal_serial_control_handler_expansion_irq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L10
	ldr	r2, [r3]
	ldr	r3, [r2, #36]
	cbz	r3, .L6
	ldr	r0, [r2, #40]
	blx	r3
.L6:
	movs	r0, #1
	pop	{r3, pc}
.L11:
	.align	2
.L10:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_handler_expansion_irq, .-furi_hal_serial_control_handler_expansion_irq
	.section	.text.furi_hal_serial_control_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_thread, %function
furi_hal_serial_control_thread:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldr	r5, .L22
	ldr	r6, .L22+4
	movs	r4, #1
.L13:
	ldr	r3, [r5]
	ldr	r0, [r3, #4]
	cbnz	r4, .L17
	bl	furi_message_queue_get_count
	cbnz	r0, .L17
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L17:
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	ldr	r3, [r5]
	mov	r2, #-1
	ldr	r0, [r3, #4]
	mov	r1, sp
	bl	furi_message_queue_get
	cbz	r0, .L14
.L21:
	mov	ip, #2
	.syntax unified
	sukima110:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldrb	r3, [sp]	@ zero_extendqisi2
	cmp	r3, #6
	bhi	.L21
	ldrd	r0, r1, [sp, #8]
	ldr	r3, [r6, r3, lsl #2]
	blx	r3
	mov	r4, r0
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L13
	movs	r1, #1
	bl	furi_event_flag_set
	b	.L13
.L23:
	.align	2
.L22:
	.word	furi_hal_serial_control
	.word	furi_hal_serial_control_handlers
	.size	furi_hal_serial_control_thread, .-furi_hal_serial_control_thread
	.section	.text.furi_hal_serial_control_enable_expansion_irq,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_enable_expansion_irq, %function
furi_hal_serial_control_enable_expansion_irq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	movs	r1, #1
	mov	r4, r0
	bl	furi_hal_serial_get_gpio_pin
	mov	r5, r0
	cbz	r6, .L25
	mov	r0, r4
	movs	r1, #1
	bl	furi_hal_serial_disable_direction
	mov	r0, r5
	ldr	r1, .L26
	movs	r2, #0
	bl	furi_hal_gpio_add_int_callback
	mov	r0, r5
	movs	r3, #0
	pop	{r4, r5, r6, lr}
	movs	r2, #1
	movs	r1, #7
	b	furi_hal_gpio_init
.L25:
	bl	furi_hal_gpio_remove_int_callback
	mov	r0, r4
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	furi_hal_serial_enable_direction
.L27:
	.align	2
.L26:
	.word	furi_hal_serial_control_expansion_irq_callback
	.size	furi_hal_serial_control_enable_expansion_irq, .-furi_hal_serial_control_enable_expansion_irq
	.section	.text.furi_hal_serial_control_handler_expansion_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_handler_expansion_set_callback, %function
furi_hal_serial_control_handler_expansion_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, .L37
	ldrb	r2, [r0]	@ zero_extendqisi2
	ldr	r3, [r3]
	mov	r4, r0
	add	r0, r3, r2, lsl #1
	ldr	r2, [r4, #4]
	ldr	r5, [r3, #32]
	cmp	r2, #0
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	beq	.L29
	cbz	r5, .L30
.L36:
	mov	ip, #2
	.syntax unified
	sukima207:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldr	r5, [r3, #36]
	cmp	r5, #0
	bne	.L36
	mov	r5, r0
.L31:
	strd	r5, r2, [r3, #32]
	ldr	r2, [r4, #8]
	str	r2, [r3, #40]
	bl	furi_hal_serial_control_enable_expansion_irq
	movs	r0, #1
	pop	{r3, r4, r5, pc}
.L29:
	cmp	r0, r5
	bne	.L36
	ldr	r5, [r3, #36]
	cmp	r5, #0
	beq	.L36
	mov	r5, r2
	b	.L31
.L38:
	.align	2
.L37:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_handler_expansion_set_callback, .-furi_hal_serial_control_handler_expansion_set_callback
	.section	.text.furi_hal_serial_control_expansion_irq_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_expansion_irq_callback, %function
furi_hal_serial_control_expansion_irq_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #6
	strb	r3, [sp]
	ldr	r3, .L40
	ldr	r3, [r3]
	movs	r2, #0
	ldr	r0, [r3, #4]
	str	r2, [sp, #4]
	mov	r1, sp
	bl	furi_message_queue_put
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L41:
	.align	2
.L40:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_expansion_irq_callback, .-furi_hal_serial_control_expansion_irq_callback
	.section	.text.furi_hal_serial_control_log_set_handle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_log_set_handle, %function
furi_hal_serial_control_log_set_handle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L56
	ldr	r3, [r4]
	mov	r5, r0
	ldr	r0, [r3, #32]
	cbz	r0, .L43
	movs	r1, #0
	bl	furi_hal_serial_control_enable_expansion_irq
.L43:
	ldr	r3, [r4]
	ldr	r2, [r3, #28]
	cbz	r2, .L44
	ldrd	r0, r1, [r3, #20]
	bl	furi_log_remove_handler
	ldr	r3, [r4]
	ldr	r0, [r3, #28]
	bl	furi_hal_serial_deinit
	ldr	r3, [r4]
	movs	r2, #0
	str	r2, [r3, #28]
.L44:
	cbz	r5, .L45
	ldr	r3, [r4]
	mov	r0, r5
	ldr	r1, [r3, #16]
	str	r5, [r3, #28]
	bl	furi_hal_serial_init
	ldr	r3, [r4]
	ldr	r2, .L56+4
	str	r2, [r3, #20]
	ldr	r2, [r3, #28]
	ldr	r0, .L56+4
	str	r2, [r3, #24]
	mov	r1, r2
	bl	furi_log_add_handler
.L45:
	ldr	r3, [r4]
	ldr	r0, [r3, #32]
	cbz	r0, .L42
	pop	{r3, r4, r5, lr}
	movs	r1, #1
	b	furi_hal_serial_control_enable_expansion_irq
.L42:
	pop	{r3, r4, r5, pc}
.L57:
	.align	2
.L56:
	.word	furi_hal_serial_control
	.word	furi_hal_serial_control_log_callback
	.size	furi_hal_serial_control_log_set_handle, .-furi_hal_serial_control_log_set_handle
	.section	.text.furi_hal_serial_control_handler_logging,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_handler_logging, %function
furi_hal_serial_control_handler_logging:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L62
	ldrb	r2, [r0]	@ zero_extendqisi2
	ldr	r3, [r3]
	strb	r2, [r3, #12]
	ldr	r1, [r0, #4]
	str	r1, [r3, #16]
	cmp	r2, #1
	bhi	.L60
	add	r0, r3, r2, lsl #1
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	cmp	r3, #0
	it	ne
	movne	r0, #0
.L59:
	bl	furi_hal_serial_control_log_set_handle
	movs	r0, #1
	pop	{r3, pc}
.L60:
	movs	r0, #0
	b	.L59
.L63:
	.align	2
.L62:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_handler_logging, .-furi_hal_serial_control_handler_logging
	.section	.text.furi_hal_serial_control_handler_release,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_handler_release, %function
furi_hal_serial_control_handler_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0]
	mov	r0, r4
	bl	furi_hal_serial_deinit
	movs	r3, #0
	strb	r3, [r4, #1]
	ldr	r3, .L67
	ldrb	r2, [r4]	@ zero_extendqisi2
	ldr	r3, [r3]
	ldrb	r1, [r3, #12]	@ zero_extendqisi2
	cmp	r1, r2
	bne	.L65
	mov	r0, r4
	bl	furi_hal_serial_control_log_set_handle
.L66:
	movs	r0, #1
	pop	{r4, pc}
.L65:
	ldr	r0, [r3, #32]
	cmp	r0, r4
	bne	.L66
	movs	r1, #1
	bl	furi_hal_serial_control_enable_expansion_irq
	b	.L66
.L68:
	.align	2
.L67:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_handler_release, .-furi_hal_serial_control_handler_release
	.section	.text.furi_hal_serial_control_handler_acquire,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_handler_acquire, %function
furi_hal_serial_control_handler_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, .L74
	ldrb	r2, [r0]	@ zero_extendqisi2
	ldr	r3, [r3]
	add	r4, r3, r2, lsl #1
	mov	r5, r1
	ldrb	r1, [r4, #1]	@ zero_extendqisi2
	cbnz	r1, .L73
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	cmp	r0, r2
	bne	.L71
	mov	r0, r1
	bl	furi_hal_serial_control_log_set_handle
.L72:
	movs	r3, #1
	strb	r3, [r4, #1]
.L70:
	str	r4, [r5]
	movs	r0, #1
	pop	{r3, r4, r5, pc}
.L71:
	ldr	r3, [r3, #32]
	cmp	r3, r4
	bne	.L72
	mov	r0, r4
	bl	furi_hal_serial_control_enable_expansion_irq
	b	.L72
.L73:
	movs	r4, #0
	b	.L70
.L75:
	.align	2
.L74:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_handler_acquire, .-furi_hal_serial_control_handler_acquire
	.section	.text.furi_hal_serial_control_log_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_log_callback, %function
furi_hal_serial_control_log_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	mov	r0, r3
	b	furi_hal_serial_tx
	.size	furi_hal_serial_control_log_callback, .-furi_hal_serial_control_log_callback
	.section	.rodata.furi_hal_serial_control_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SerialControlDriver\000"
	.section	.text.furi_hal_serial_control_init,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_init, %function
furi_hal_serial_control_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L79
	ldr	r6, [r5]
	cbz	r6, .L78
	mov	ip, #2
	.syntax unified
	sukima511:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	movs	r0, #44
	bl	malloc
	movs	r3, #1
	mov	r4, r0
	str	r0, [r5]
	strb	r6, [r0]
	strb	r3, [r0, #2]
	movs	r1, #16
	movs	r0, #8
	bl	furi_message_queue_alloc
	ldr	r2, .L79+4
	str	r0, [r4, #4]
	mov	r3, r6
	mov	r1, #512
	ldr	r0, .L79+8
	ldr	r4, [r5]
	bl	furi_thread_alloc_service
	ldr	r3, [r5]
	str	r0, [r4, #8]
	ldr	r0, [r3, #8]
	movs	r1, #18
	bl	furi_thread_set_priority
	ldr	r3, [r5]
	movs	r2, #2
	strb	r2, [r3, #12]
	pop	{r4, r5, r6, lr}
	ldr	r0, [r3, #8]
	b	furi_thread_start
.L80:
	.align	2
.L79:
	.word	furi_hal_serial_control
	.word	furi_hal_serial_control_thread
	.word	.LC0
	.size	furi_hal_serial_control_init, .-furi_hal_serial_control_init
	.section	.text.furi_hal_serial_control_deinit,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_deinit, %function
furi_hal_serial_control_deinit:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r4, .L83
	ldr	r3, [r4]
	cbnz	r3, .L82
	mov	ip, #2
	.syntax unified
	sukima568:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	movs	r2, #0
	mov	r1, sp
	strb	r2, [sp]
	str	r2, [sp, #4]
	ldr	r0, [r3, #4]
	mov	r2, #-1
	bl	furi_message_queue_put
	ldr	r3, [r4]
	ldr	r0, [r3, #8]
	bl	furi_thread_join
	ldr	r3, [r4]
	ldr	r0, [r3, #8]
	bl	furi_thread_free
	ldr	r3, [r4]
	ldr	r0, [r3, #4]
	bl	furi_message_queue_free
	ldr	r0, [r4]
	bl	free
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L84:
	.align	2
.L83:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_deinit, .-furi_hal_serial_control_deinit
	.section	.text.furi_hal_serial_control_suspend,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_suspend
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_suspend, %function
furi_hal_serial_control_suspend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L87
	ldr	r0, [r4]
	cbz	r0, .L86
	bl	furi_hal_serial_tx_wait_complete
	ldr	r0, [r4]
	bl	furi_hal_serial_suspend
	ldr	r0, [r4]
	adds	r0, r0, #2
	bl	furi_hal_serial_tx_wait_complete
	ldr	r0, [r4]
	pop	{r4, lr}
	adds	r0, r0, #2
	b	furi_hal_serial_suspend
.L86:
	mov	ip, #2
	.syntax unified
	sukima632:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	.align	2
.L87:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_suspend, .-furi_hal_serial_control_suspend
	.section	.text.furi_hal_serial_control_resume,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_resume
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_resume, %function
furi_hal_serial_control_resume:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L91
	ldr	r0, [r4]
	cbz	r0, .L90
	bl	furi_hal_serial_resume
	ldr	r0, [r4]
	pop	{r4, lr}
	adds	r0, r0, #2
	b	furi_hal_serial_resume
.L90:
	mov	ip, #2
	.syntax unified
	sukima663:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L92:
	.align	2
.L91:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_resume, .-furi_hal_serial_control_resume
	.section	.text.furi_hal_serial_control_acquire,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_acquire, %function
furi_hal_serial_control_acquire:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L95
	sub	sp, sp, #32
	ldr	r3, [r6]
	strb	r0, [sp, #7]
	cbnz	r3, .L94
	mov	ip, #2
	.syntax unified
	sukima687:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L94:
	movs	r5, #0
	movs	r4, #1
	str	r5, [sp, #12]
	strb	r4, [sp, #16]
	bl	furi_event_flag_alloc
	add	r3, sp, #7
	str	r3, [sp, #24]
	add	r3, sp, #12
	str	r3, [sp, #28]
	ldr	r3, [r6]
	str	r0, [sp, #20]
	add	r1, sp, #16
	ldr	r0, [r3, #4]
	mov	r2, #-1
	bl	furi_message_queue_put
	mov	r3, #-1
	mov	r2, r5
	mov	r1, r4
	ldr	r0, [sp, #20]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #20]
	bl	furi_event_flag_free
	ldr	r0, [sp, #12]
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L96:
	.align	2
.L95:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_acquire, .-furi_hal_serial_control_acquire
	.section	.text.furi_hal_serial_control_release,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_release, %function
furi_hal_serial_control_release:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L101
	sub	sp, sp, #24
	ldr	r3, [r4]
	str	r0, [sp, #4]
	cbnz	r3, .L98
.L100:
	mov	ip, #2
	.syntax unified
	sukima746:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L98:
	cmp	r0, #0
	beq	.L100
	movs	r3, #2
	strb	r3, [sp, #8]
	bl	furi_event_flag_alloc
	add	r3, sp, #4
	str	r3, [sp, #16]
	ldr	r3, [r4]
	str	r0, [sp, #12]
	add	r1, sp, #8
	ldr	r0, [r3, #4]
	mov	r2, #-1
	bl	furi_message_queue_put
	mov	r3, #-1
	movs	r2, #0
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L102:
	.align	2
.L101:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_release, .-furi_hal_serial_control_release
	.section	.text.furi_hal_serial_control_is_busy,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_is_busy
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_is_busy, %function
furi_hal_serial_control_is_busy:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L105
	sub	sp, sp, #36
	ldr	r3, [r5]
	strb	r0, [sp, #7]
	cbnz	r3, .L104
	mov	ip, #2
	.syntax unified
	sukima802:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	movs	r4, #0
	movs	r3, #3
	strb	r3, [sp, #16]
	strb	r4, [sp, #15]
	bl	furi_event_flag_alloc
	add	r3, sp, #7
	str	r3, [sp, #24]
	add	r3, sp, #15
	str	r3, [sp, #28]
	ldr	r3, [r5]
	str	r0, [sp, #20]
	add	r1, sp, #16
	ldr	r0, [r3, #4]
	mov	r2, #-1
	bl	furi_message_queue_put
	mov	r3, #-1
	mov	r2, r4
	movs	r1, #1
	ldr	r0, [sp, #20]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #20]
	bl	furi_event_flag_free
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L106:
	.align	2
.L105:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_is_busy, .-furi_hal_serial_control_is_busy
	.section	.text.furi_hal_serial_control_set_logging_config,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_set_logging_config
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_set_logging_config, %function
furi_hal_serial_control_set_logging_config:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cmp	r0, #2
	sub	sp, sp, #24
	mov	r4, r0
	mov	r5, r1
	bls	.L108
.L116:
	mov	ip, #2
	.syntax unified
	sukima860:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L108:
	ldr	r3, .L117
	sub	r2, r1, #9600
	cmp	r2, r3
	bhi	.L116
	ldr	r6, .L117+4
	ldr	r0, [r6]
	cbz	r0, .L107
	add	r0, r0, r4, lsl #1
	bl	furi_hal_serial_is_baud_rate_supported
	cmp	r0, #0
	beq	.L116
	movs	r3, #4
	strb	r3, [sp, #8]
	strb	r4, [sp]
	str	r5, [sp, #4]
	bl	furi_event_flag_alloc
	ldr	r3, [r6]
	str	r0, [sp, #12]
	mov	r2, #-1
	ldr	r0, [r3, #4]
	str	sp, [sp, #16]
	add	r1, sp, #8
	bl	furi_message_queue_put
	ldr	r0, [sp, #12]
	mov	r3, #-1
	movs	r2, #0
	movs	r1, #1
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
.L107:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L118:
	.align	2
.L117:
	.word	3990400
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_set_logging_config, .-furi_hal_serial_control_set_logging_config
	.section	.text.furi_hal_serial_control_set_expansion_callback,"ax",%progbits
	.align	1
	.global	furi_hal_serial_control_set_expansion_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_control_set_expansion_callback, %function
furi_hal_serial_control_set_expansion_callback:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cmp	r0, #2
	sub	sp, sp, #32
	bls	.L120
.L122:
	mov	ip, #2
	.syntax unified
	sukima932:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L120:
	ldr	r4, .L123
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L122
	movs	r3, #5
	strd	r1, r2, [sp, #8]
	strb	r3, [sp, #16]
	strb	r0, [sp, #4]
	bl	furi_event_flag_alloc
	add	r3, sp, #4
	str	r3, [sp, #24]
	ldr	r3, [r4]
	str	r0, [sp, #20]
	add	r1, sp, #16
	ldr	r0, [r3, #4]
	mov	r2, #-1
	bl	furi_message_queue_put
	mov	r3, #-1
	movs	r2, #0
	movs	r1, #1
	ldr	r0, [sp, #20]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #20]
	bl	furi_event_flag_free
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L124:
	.align	2
.L123:
	.word	furi_hal_serial_control
	.size	furi_hal_serial_control_set_expansion_callback, .-furi_hal_serial_control_set_expansion_callback
	.section	.rodata.furi_hal_serial_control_handlers,"a"
	.align	2
	.type	furi_hal_serial_control_handlers, %object
	.size	furi_hal_serial_control_handlers, 28
furi_hal_serial_control_handlers:
	.word	furi_hal_serial_control_handler_stop
	.word	furi_hal_serial_control_handler_acquire
	.word	furi_hal_serial_control_handler_release
	.word	furi_hal_serial_control_handler_is_busy
	.word	furi_hal_serial_control_handler_logging
	.word	furi_hal_serial_control_handler_expansion_set_callback
	.word	furi_hal_serial_control_handler_expansion_irq
	.global	furi_hal_serial_control
	.section	.bss.furi_hal_serial_control,"aw",%nobits
	.align	2
	.type	furi_hal_serial_control, %object
	.size	furi_hal_serial_control, 4
furi_hal_serial_control:
	.space	4
