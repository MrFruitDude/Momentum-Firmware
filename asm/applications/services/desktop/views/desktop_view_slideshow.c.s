@ Main firmware build of applications/services/desktop/views/desktop_view_slideshow.c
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
	.file	"desktop_view_slideshow.c"
	.text
	.section	.text.desktop_first_start_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_first_start_timer_callback, %function
desktop_first_start_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrd	r3, r1, [r0, #4]
	movs	r0, #35
	bx	r3	@ indirect register sibling call
	.size	desktop_first_start_timer_callback, .-desktop_first_start_timer_callback
	.section	.text.desktop_view_slideshow_exit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_slideshow_exit, %function
desktop_view_slideshow_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	furi_timer_stop
	movs	r5, #0
	ldr	r0, [r4, #12]
	bl	furi_timer_free
	ldr	r0, [r4, #16]
	str	r5, [r4, #12]
	bl	furi_timer_stop
	ldr	r0, [r4, #16]
	bl	furi_timer_free
	ldr	r0, [r4]
	str	r5, [r4, #16]
	bl	view_get_model
	ldr	r0, [r0, #4]
	bl	slideshow_free
	ldr	r0, [r4]
	mov	r1, r5
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	desktop_view_slideshow_exit, .-desktop_view_slideshow_exit
	.section	.rodata.desktop_view_slideshow_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/int/.slideshow\000"
	.section	.text.desktop_view_slideshow_enter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_slideshow_enter, %function
desktop_view_slideshow_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, r0
	mov	r4, r0
	movs	r1, #0
	ldr	r0, .L6
	bl	furi_timer_alloc
	movs	r1, #1
	mov	r2, r4
	str	r0, [r4, #12]
	ldr	r0, .L6+4
	bl	furi_timer_alloc
	str	r0, [r4, #16]
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	slideshow_alloc
	ldr	r1, .L6+8
	str	r0, [r5, #4]
	bl	slideshow_load
	cbnz	r0, .L4
	ldrd	r3, r1, [r4, #4]
	movs	r0, #34
	blx	r3
.L5:
	ldr	r0, [r4]
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L4:
	ldr	r0, [r5, #4]
	bl	slideshow_is_one_page
	cmp	r0, #0
	bne	.L5
	ldr	r1, .L6+12
	ldr	r0, [r4, #12]
	bl	furi_timer_start
	b	.L5
.L7:
	.align	2
.L6:
	.word	desktop_first_start_timer_callback
	.word	desktop_first_start_auto_timer_callback
	.word	.LC0
	.word	3600000
	.size	desktop_view_slideshow_enter, .-desktop_view_slideshow_enter
	.section	.text.desktop_first_start_auto_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_first_start_auto_timer_callback, %function
desktop_first_start_auto_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r0, [r0, #4]
	ldr	r3, [r0, #12]
	subs	r3, r3, #2
	cmp	r3, #2
	bhi	.L9
	bl	slideshow_advance
.L10:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r4, lr}
	b	view_commit_model
.L9:
	ldr	r0, [r4, #16]
	bl	furi_timer_stop
	b	.L10
	.size	desktop_first_start_auto_timer_callback, .-desktop_first_start_auto_timer_callback
	.section	.text.desktop_view_slideshow_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_slideshow_input, %function
desktop_view_slideshow_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	mov	r6, r0
	ldr	r0, [r0, #4]
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #7
	bne	.L12
	cmp	r2, #2
	bne	.L13
	ldr	r3, [r0, #12]
	cmp	r3, #6
	bhi	.L14
	tbb	[pc, r3]
.L16:
	.byte	(.L19-.L16)/2
	.byte	(.L18-.L16)/2
	.byte	(.L14-.L16)/2
	.byte	(.L14-.L16)/2
	.byte	(.L14-.L16)/2
	.byte	(.L17-.L16)/2
	.byte	(.L15-.L16)/2
	.p2align 1
.L19:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L14
.L37:
	bl	slideshow_advance
.L14:
	movs	r1, #1
.L29:
	ldr	r0, [r4]
	bl	view_commit_model
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L18:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L14
	bl	slideshow_advance
.L38:
	ldr	r5, [r4, #16]
	bl	furi_kernel_get_tick_frequency
	lsls	r1, r0, #1
	mov	r0, r5
	bl	furi_timer_start
	b	.L14
.L17:
	ldr	r0, [r4, #16]
	bl	furi_timer_stop
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L22
	ldr	r0, [r6, #4]
	b	.L37
.L22:
	cmp	r3, #3
	bne	.L14
	ldr	r3, [r6, #4]
	movs	r2, #2
	str	r2, [r3, #12]
	b	.L38
.L15:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L23
.L25:
	ldrd	r3, r1, [r4, #4]
	movs	r0, #34
	blx	r3
	b	.L14
.L23:
	cmp	r3, #3
	bne	.L14
	movs	r3, #0
	str	r3, [r0, #12]
	b	.L14
.L12:
	cmp	r2, #2
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	bne	.L24
	subs	r3, r3, #2
	cmp	r3, #3
	bhi	.L14
	adr	r2, .L26
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L26:
	.word	.L27+1
	.word	.L28+1
	.word	.L27+1
	.word	.L25+1
	.p2align 1
.L28:
	bl	slideshow_goback
	b	.L14
.L27:
	bl	slideshow_advance
	cmp	r0, #0
	bne	.L14
	b	.L25
.L24:
	cmp	r3, #4
	bne	.L13
	ldr	r0, [r4, #12]
	cbz	r0, .L13
	cbnz	r2, .L30
	movw	r1, #5000
	bl	furi_timer_start
.L13:
	movs	r1, #0
	b	.L29
.L30:
	cmp	r2, #1
	bne	.L13
	bl	furi_timer_stop
	b	.L13
	.size	desktop_view_slideshow_input, .-desktop_view_slideshow_input
	.section	.text.desktop_view_slideshow_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_slideshow_draw, %function
desktop_view_slideshow_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	bl	canvas_clear
	ldr	r0, [r4, #4]
	bl	slideshow_is_loaded
	cbz	r0, .L39
	movs	r3, #0
	ldr	r0, [r4, #4]
	mov	r1, r5
	mov	r2, r3
	pop	{r4, r5, r6, lr}
	b	slideshow_draw
.L39:
	pop	{r4, r5, r6, pc}
	.size	desktop_view_slideshow_draw, .-desktop_view_slideshow_draw
	.section	.text.desktop_view_slideshow_alloc,"ax",%progbits
	.align	1
	.global	desktop_view_slideshow_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_slideshow_alloc, %function
desktop_view_slideshow_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #20
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #8
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L42
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L42+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L42+8
	bl	view_set_enter_callback
	ldr	r0, [r4]
	ldr	r1, .L42+12
	bl	view_set_exit_callback
	mov	r0, r4
	pop	{r4, pc}
.L43:
	.align	2
.L42:
	.word	desktop_view_slideshow_draw
	.word	desktop_view_slideshow_input
	.word	desktop_view_slideshow_enter
	.word	desktop_view_slideshow_exit
	.size	desktop_view_slideshow_alloc, .-desktop_view_slideshow_alloc
	.section	.text.desktop_view_slideshow_free,"ax",%progbits
	.align	1
	.global	desktop_view_slideshow_free
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_slideshow_free, %function
desktop_view_slideshow_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	desktop_view_slideshow_free, .-desktop_view_slideshow_free
	.section	.text.desktop_view_slideshow_get_view,"ax",%progbits
	.align	1
	.global	desktop_view_slideshow_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_slideshow_get_view, %function
desktop_view_slideshow_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	desktop_view_slideshow_get_view, .-desktop_view_slideshow_get_view
	.section	.text.desktop_view_slideshow_set_callback,"ax",%progbits
	.align	1
	.global	desktop_view_slideshow_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_slideshow_set_callback, %function
desktop_view_slideshow_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #4]
	bx	lr
	.size	desktop_view_slideshow_set_callback, .-desktop_view_slideshow_set_callback
