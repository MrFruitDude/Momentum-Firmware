@ Main firmware build of applications/services/gui/view_holder.c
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
	.file	"view_holder.c"
	.text
	.section	.text.view_holder_ascii_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_ascii_callback, %function
view_holder_ascii_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r0, [r1]
	cbz	r0, .L2
	mov	r1, r3
	b	view_ascii
.L2:
	bx	lr
	.size	view_holder_ascii_callback, .-view_holder_ascii_callback
	.section	.rodata.view_holder_input_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"non-complementary input, discarding key: %s, type: "
	.ascii	"%s\000"
.LC1:
	.ascii	"ViewHolder\000"
	.section	.text.view_holder_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_input_callback, %function
view_holder_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	ldrb	r6, [r5, #5]	@ zero_extendqisi2
	mov	r4, r1
	movs	r1, #1
	lsls	r1, r1, r0
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	uxtb	r2, r1
	cbnz	r6, .L4
	orrs	r2, r2, r3
	strb	r2, [r4, #28]
.L5:
	ldr	r0, [r4]
	cbnz	r0, .L8
.L11:
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L3
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L3
	ldr	r3, [r4, #20]
	cbz	r3, .L3
	ldr	r0, [r4, #24]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L4:
	cmp	r6, #1
	bne	.L6
	bic	r3, r3, r1
	strb	r3, [r4, #28]
	b	.L5
.L6:
	tst	r2, r3
	bne	.L5
	bl	input_get_key_name
	mov	r4, r0
	ldrb	r0, [r5, #5]	@ zero_extendqisi2
	bl	input_get_type_name
	ldr	r2, .L18
	str	r0, [sp]
	ldr	r1, .L18+4
	mov	r3, r4
	movs	r0, #3
	bl	furi_log_print_format
.L3:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L8:
	mov	r1, r5
	bl	view_input
	cmp	r0, #0
	beq	.L11
	b	.L3
.L19:
	.align	2
.L18:
	.word	.LC0
	.word	.LC1
	.size	view_holder_input_callback, .-view_holder_input_callback
	.section	.text.view_holder_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_draw_callback, %function
view_holder_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r0, [r1]
	cbz	r0, .L20
	mov	r1, r3
	b	view_draw
.L20:
	bx	lr
	.size	view_holder_draw_callback, .-view_holder_draw_callback
	.section	.text.view_holder_update,"ax",%progbits
	.align	1
	.global	view_holder_update
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_update, %function
view_holder_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L23
.L26:
	mov	ip, #2
	.syntax unified
	sukima150:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	cmp	r1, #0
	beq	.L26
	ldr	r3, [r1]
	cmp	r3, r0
	bne	.L22
	pop	{r3, lr}
	ldr	r0, [r1, #4]
	b	view_port_update
.L22:
	pop	{r3, pc}
	.size	view_holder_update, .-view_holder_update
	.section	.text.view_holder_alloc,"ax",%progbits
	.align	1
	.global	view_holder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_alloc, %function
view_holder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #32
	bl	malloc
	mov	r4, r0
	bl	view_port_alloc
	mov	r2, r4
	str	r0, [r4, #4]
	ldr	r1, .L28
	bl	view_port_draw_callback_set
	ldr	r0, [r4, #4]
	ldr	r1, .L28+4
	mov	r2, r4
	bl	view_port_input_callback_set
	ldr	r0, [r4, #4]
	ldr	r1, .L28+8
	mov	r2, r4
	bl	view_port_ascii_callback_set
	ldr	r0, [r4, #4]
	movs	r1, #0
	bl	view_port_enabled_set
	mov	r0, r4
	pop	{r4, pc}
.L29:
	.align	2
.L28:
	.word	view_holder_draw_callback
	.word	view_holder_input_callback
	.word	view_holder_ascii_callback
	.size	view_holder_alloc, .-view_holder_alloc
	.section	.text.view_holder_free,"ax",%progbits
	.align	1
	.global	view_holder_free
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_free, %function
view_holder_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L31
.L41:
	mov	ip, #2
	.syntax unified
	sukima226:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.L41
	ldr	r0, [r0, #8]
	cbz	r0, .L33
	ldr	r1, [r4, #4]
	bl	gui_remove_view_port
.L33:
	ldr	r0, [r4, #4]
	bl	view_port_free
	ldr	r3, [r4, #12]
	cbz	r3, .L34
	ldr	r0, [r4, #16]
	blx	r3
.L34:
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	view_holder_free, .-view_holder_free
	.section	.text.view_holder_set_view,"ax",%progbits
	.align	1
	.global	view_holder_set_view
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_set_view, %function
view_holder_set_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L43
	mov	ip, #2
	.syntax unified
	sukima270:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	ldr	r3, [r0]
	cbnz	r3, .L44
.L45:
	ldr	r0, [r4, #4]
	str	r5, [r4]
	cbz	r5, .L47
	ldrb	r5, [r5, #28]	@ zero_extendqisi2
	bl	view_port_get_orientation
	cmp	r0, r5
	beq	.L48
	ldr	r0, [r4, #4]
	mov	r1, r5
	bl	view_port_set_orientation
	movs	r3, #0
	strb	r3, [r4, #28]
.L48:
	ldr	r0, [r4]
	ldr	r1, .L50
	bl	view_set_update_callback
	mov	r1, r4
	ldr	r0, [r4]
	bl	view_set_update_callback_context
	ldr	r0, [r4]
	bl	view_enter
	ldr	r0, [r4, #4]
	movs	r1, #1
	bl	view_port_enabled_set
	ldr	r0, [r4, #4]
	pop	{r4, r5, r6, lr}
	b	view_port_update
.L46:
	movs	r0, #1
	bl	furi_delay_tick
.L44:
	ldrb	r6, [r4, #28]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L46
	ldr	r0, [r4]
	bl	view_exit
	ldr	r0, [r4]
	mov	r1, r6
	bl	view_set_update_callback
	ldr	r0, [r4]
	mov	r1, r6
	bl	view_set_update_callback_context
	b	.L45
.L47:
	mov	r1, r5
	pop	{r4, r5, r6, lr}
	b	view_port_enabled_set
.L51:
	.align	2
.L50:
	.word	view_holder_update
	.size	view_holder_set_view, .-view_holder_set_view
	.section	.text.view_holder_set_free_callback,"ax",%progbits
	.align	1
	.global	view_holder_set_free_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_set_free_callback, %function
view_holder_set_free_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima357:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	strd	r1, r2, [r0, #12]
	pop	{r3, pc}
	.size	view_holder_set_free_callback, .-view_holder_set_free_callback
	.section	.text.view_holder_get_free_context,"ax",%progbits
	.align	1
	.global	view_holder_get_free_context
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_get_free_context, %function
view_holder_get_free_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	bx	lr
	.size	view_holder_get_free_context, .-view_holder_get_free_context
	.section	.text.view_holder_set_back_callback,"ax",%progbits
	.align	1
	.global	view_holder_set_back_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_set_back_callback, %function
view_holder_set_back_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L56
	mov	ip, #2
	.syntax unified
	sukima388:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	strd	r1, r2, [r0, #20]
	pop	{r3, pc}
	.size	view_holder_set_back_callback, .-view_holder_set_back_callback
	.section	.text.view_holder_attach_to_gui,"ax",%progbits
	.align	1
	.global	view_holder_attach_to_gui
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_attach_to_gui, %function
view_holder_attach_to_gui:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L58
.L62:
	mov	ip, #2
	.syntax unified
	sukima410:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	ldr	r3, [r0, #8]
	cmp	r3, #0
	bne	.L62
	cmp	r1, #0
	beq	.L62
	ldr	r1, [r0, #4]
	movs	r2, #4
	mov	r0, r5
	bl	gui_add_view_port
	str	r5, [r4, #8]
	pop	{r3, r4, r5, pc}
	.size	view_holder_attach_to_gui, .-view_holder_attach_to_gui
	.section	.text.view_holder_send_to_front,"ax",%progbits
	.align	1
	.global	view_holder_send_to_front
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_send_to_front, %function
view_holder_send_to_front:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L64
.L66:
	mov	ip, #2
	.syntax unified
	sukima442:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.L66
	ldr	r1, [r3, #4]
	pop	{r3, lr}
	b	gui_view_port_send_to_front
	.size	view_holder_send_to_front, .-view_holder_send_to_front
	.section	.text.view_holder_send_to_back,"ax",%progbits
	.align	1
	.global	view_holder_send_to_back
	.syntax unified
	.thumb
	.thumb_func
	.type	view_holder_send_to_back, %function
view_holder_send_to_back:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L68
.L70:
	mov	ip, #2
	.syntax unified
	sukima468:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.L70
	ldr	r1, [r3, #4]
	pop	{r3, lr}
	b	gui_view_port_send_to_back
	.size	view_holder_send_to_back, .-view_holder_send_to_back
