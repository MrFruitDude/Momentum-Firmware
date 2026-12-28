@ Main firmware build of applications/services/input/input.c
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
	.file	"input.c"
	.text
	.section	.text.input_press_timer_callback,"ax",%progbits
	.align	1
	.global	input_press_timer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	input_press_timer_callback, %function
input_press_timer_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldrb	r3, [sp]	@ zero_extendqisi2
	ldr	r2, [r0, #20]
	bfc	r3, #0, #2
	strb	r3, [sp]
	ldr	r3, [sp]
	bfi	r3, r2, #2, #30
	str	r3, [sp]
	ldr	r3, [r0]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	strb	r3, [sp, #4]
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r0, #16]
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L2
	movs	r3, #3
.L4:
	ldr	r0, [r0, #12]
	strb	r3, [sp, #5]
	mov	r1, sp
	bl	furi_pubsub_publish
.L1:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L2:
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	cmp	r3, #2
	bls	.L1
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	subs	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r0, #16]
	movs	r3, #4
	b	.L4
	.size	input_press_timer_callback, .-input_press_timer_callback
	.section	.text.input_isr,"ax",%progbits
	.align	1
	.global	input_isr
	.syntax unified
	.thumb
	.thumb_func
	.type	input_isr, %function
input_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	b	furi_thread_flags_set
	.size	input_isr, .-input_isr
	.section	.rodata.input_get_key_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
	.section	.text.input_get_key_name,"ax",%progbits
	.align	1
	.global	input_get_key_name
	.syntax unified
	.thumb
	.thumb_func
	.type	input_get_key_name, %function
input_get_key_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L11
	ldr	r2, .L11+4
	push	{r4, r5, lr}
	mov	r1, r2
	ldr	r4, [r3]
	movs	r3, #0
.L7:
	cmp	r4, r3
	bne	.L10
	ldr	r0, .L11+8
	b	.L6
.L10:
	ldrb	r5, [r2, #4]	@ zero_extendqisi2
	cmp	r5, r0
	add	r2, r2, #12
	bne	.L8
	movs	r2, #12
	mla	r1, r2, r3, r1
	ldr	r0, [r1, #8]
.L6:
	pop	{r4, r5, pc}
.L8:
	adds	r3, r3, #1
	b	.L7
.L12:
	.align	2
.L11:
	.word	input_pins_count
	.word	input_pins
	.word	.LC0
	.size	input_get_key_name, .-input_get_key_name
	.section	.text.input_get_type_name,"ax",%progbits
	.align	1
	.global	input_get_type_name
	.syntax unified
	.thumb
	.thumb_func
	.type	input_get_type_name, %function
input_get_type_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #4
	itte	ls
	ldrls	r3, .L16
	ldrls	r0, [r3, r0, lsl #2]
	ldrhi	r0, .L16+4
	bx	lr
.L17:
	.align	2
.L16:
	.word	CSWTCH.17
	.word	.LC0
	.size	input_get_type_name, .-input_get_type_name
	.section	.rodata.input_srv.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"input_events\000"
.LC2:
	.ascii	"ascii_events\000"
.LC3:
	.ascii	"input_settings\000"
	.section	.text.input_srv,"ax",%progbits
	.align	1
	.global	input_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	input_srv, %function
input_srv:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	add	r7, sp, #0
	bl	furi_thread_get_current_id
	mov	r8, r0
	bl	furi_pubsub_alloc
	str	r0, [r7, #12]
	bl	furi_pubsub_alloc
	ldr	r1, [r7, #12]
	ldr	r6, .L50
	mov	r4, r0
	ldr	r0, .L50+4
	bl	furi_record_create
	mov	r1, r4
	ldr	r0, .L50+8
	bl	furi_record_create
	movs	r0, #2
	bl	malloc
	str	r0, [r7, #8]
	bl	input_settings_load
	ldr	r1, [r7, #8]
	ldr	r0, .L50+12
	bl	furi_record_create
	ldr	r3, .L50+16
	ldr	r3, [r3]
	str	r3, [r7, #4]
	mov	r2, sp
	mov	r9, #24
	mls	r3, r9, r3, r2
	mov	sp, r3
	mov	r4, sp
	mov	r5, r4
	mov	r10, #0
.L19:
	ldr	r3, [r7, #4]
	cmp	r3, r10
	bne	.L20
	mov	fp, #1
	movs	r6, #24
.L21:
	movs	r5, #0
	mov	r8, r4
	str	r5, [r7, #4]
.L22:
	cmp	r10, r5
	bne	.L33
	ldr	r3, [r7, #4]
	cmp	r3, #0
	beq	.L34
	movs	r0, #1
	bl	furi_delay_tick
	b	.L21
.L20:
	ldr	fp, [r6]
	ldr	r1, .L50+20
	mov	r0, fp
	mov	r2, r8
	bl	furi_hal_gpio_add_int_callback
	ldr	r3, [fp]
	str	r6, [r5]
	ldr	r2, [r3, #16]
	ldrh	r3, [fp, #4]
	ldr	r0, .L50+24
	ands	r3, r3, r2
	ldrb	r2, [r6, #5]	@ zero_extendqisi2
	mla	fp, r9, r10, r4
	cmp	r3, #0
	it	ne
	eorne	r2, r2, #1
	strb	r2, [fp, #4]
	movs	r2, #2
	strb	r2, [fp, #5]
	movs	r1, #1
	mov	r2, r5
	bl	furi_timer_alloc
	ldr	r3, [r7, #12]
	str	r0, [r5, #8]
	movs	r2, #0
	str	r3, [r5, #12]
	add	r10, r10, #1
	strb	r2, [fp, #16]
	adds	r6, r6, #12
	adds	r5, r5, #24
	b	.L19
.L33:
	ldr	r0, [r8]
	ldr	r3, [r0]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	ldrb	r2, [r0, #5]	@ zero_extendqisi2
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	mla	ip, r6, r5, r4
	cmp	r1, r2
	ldrb	r3, [ip, #5]	@ zero_extendqisi2
	eor	lr, r1, r2
	beq	.L23
	cmp	r3, #3
	bhi	.L24
	ldrb	r3, [ip, #5]	@ zero_extendqisi2
	adds	r3, r3, #1
.L49:
	uxtb	r3, r3
	strb	r3, [ip, #5]
.L24:
	mla	r9, r6, r5, r4
	ldrb	r3, [r9, #5]	@ zero_extendqisi2
	cbz	r3, .L25
	ldrb	r3, [r9, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bls	.L36
.L25:
	ldrb	r3, [r9, #4]	@ zero_extendqisi2
	cmp	r3, lr
	beq	.L26
	ldrb	r3, [r7, #16]	@ zero_extendqisi2
	strb	lr, [r9, #4]
	bfc	r3, #0, #2
	strb	r3, [r7, #16]
	cmp	r1, r2
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	strb	r3, [r7, #20]
	ldr	r3, [r7, #16]
	beq	.L27
	mla	r1, r6, r5, r4
	add	r2, fp, #1
	str	fp, [r1, #20]
	ldr	r1, [r1, #20]
	ldr	r0, [r8, #8]
	str	r2, [r7]
	bfi	r3, r1, #2, #30
	movs	r1, #150
	str	r3, [r7, #16]
	bl	furi_timer_start
	ldr	r2, [r7]
	mov	fp, r2
.L28:
	ldrb	r3, [r9, #4]	@ zero_extendqisi2
	ldr	r0, [r7, #12]
	eor	r3, r3, #1
	add	r1, r7, #16
	strb	r3, [r7, #21]
	bl	furi_pubsub_publish
	ldr	r3, [r7, #8]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L26
	ldr	r3, [r7, #8]
	ldrb	r2, [r7, #21]	@ zero_extendqisi2
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	asrs	r3, r3, r2
	lsls	r3, r3, #31
	bpl	.L26
	movs	r0, #1
	bl	furi_delay_tick
	movs	r0, #1
	bl	furi_hal_vibro_on
	ldr	r3, [r7, #8]
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	furi_delay_tick
	movs	r0, #0
	bl	furi_hal_vibro_on
.L26:
	adds	r5, r5, #1
	add	r8, r8, #24
	b	.L22
.L23:
	cmp	r3, #0
	beq	.L24
	ldrb	r3, [ip, #5]	@ zero_extendqisi2
	subs	r3, r3, #1
	b	.L49
.L27:
	mla	r2, r6, r5, r4
	ldr	r0, [r8, #8]
	ldr	r2, [r2, #20]
	bfi	r3, r2, #2, #30
	str	r3, [r7, #16]
	bl	furi_timer_stop
.L29:
	ldr	r0, [r8, #8]
	bl	furi_timer_is_running
	cbnz	r0, .L30
	mla	r3, r6, r5, r4
	ldrb	r3, [r3, #16]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L31
	movs	r3, #2
	ldr	r0, [r7, #12]
	strb	r3, [r7, #21]
	add	r1, r7, #16
	bl	furi_pubsub_publish
.L31:
	mla	r3, r6, r5, r4
	movs	r2, #0
	strb	r2, [r3, #16]
	b	.L28
.L30:
	movs	r0, #1
	bl	furi_delay_tick
	b	.L29
.L36:
	movs	r3, #1
	str	r3, [r7, #4]
	b	.L26
.L34:
	ldr	r1, [r7, #4]
	mov	r2, #-1
	movs	r0, #1
	bl	furi_thread_flags_wait
	b	.L21
.L51:
	.align	2
.L50:
	.word	input_pins
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	input_pins_count
	.word	input_isr
	.word	input_press_timer_callback
	.size	input_srv, .-input_srv
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Press\000"
.LC5:
	.ascii	"Release\000"
.LC6:
	.ascii	"Short\000"
.LC7:
	.ascii	"Long\000"
.LC8:
	.ascii	"Repeat\000"
	.section	.rodata.CSWTCH.17,"a"
	.align	2
	.type	CSWTCH.17, %object
	.size	CSWTCH.17, 20
CSWTCH.17:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
