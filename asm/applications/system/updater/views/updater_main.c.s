@ Main firmware build of applications/system/updater/views/updater_main.c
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
	.file	"updater_main.c"
	.text
	.section	.text.updater_main_input,"ax",%progbits
	.align	1
	.global	updater_main_input
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_input, %function
updater_main_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	ldr	r0, [r1, #4]
	cbz	r0, .L2
	ldrh	r3, [r3, #4]
	cmp	r3, #516
	bne	.L3
	movs	r1, #2
.L7:
	bl	view_dispatcher_send_custom_event
.L2:
	movs	r0, #1
	pop	{r3, pc}
.L3:
	movw	r2, #773
	cmp	r3, r2
	bne	.L2
	movs	r1, #3
	b	.L7
	.size	updater_main_input, .-updater_main_input
	.section	.rodata.updater_main_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Update Failed!\000"
.LC1:
	.ascii	"to retry, hold       to abort\000"
.LC2:
	.ascii	"Installing\000"
	.section	.text.updater_main_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_draw_callback, %function
updater_main_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r1
	movs	r1, #0
	mov	r4, r0
	bl	canvas_set_font
	ldrb	r3, [r5, #6]	@ zero_extendqisi2
	cbz	r3, .L9
	mov	r0, r4
	ldr	r3, .L10
	movs	r2, #22
	movs	r1, #2
	bl	canvas_draw_icon
	movs	r6, #2
	ldr	r3, .L10+4
	str	r3, [sp, #4]
	movs	r2, #9
	movs	r3, #0
	mov	r0, r4
	str	r6, [sp]
	movs	r1, #40
	bl	canvas_draw_str_aligned
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	movs	r3, #4
	strd	r6, r0, [sp]
	movs	r2, #26
	mov	r0, r4
	movs	r1, #75
	bl	elements_multiline_text_aligned
	ldr	r3, .L10+8
	mov	r0, r4
	strd	r6, r3, [sp]
	movs	r2, #55
	movs	r3, #0
	movs	r1, #18
	bl	canvas_draw_str_aligned
	mov	r0, r4
	ldr	r3, .L10+12
	movs	r2, #54
	movs	r1, #7
	bl	canvas_draw_icon
	ldr	r3, .L10+16
	movs	r2, #55
	movs	r1, #75
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	canvas_draw_icon
.L9:
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	movs	r6, #2
	ldr	r3, .L10+20
	str	r3, [sp, #4]
	movs	r2, #5
	movs	r3, #4
	movs	r1, #82
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_str_aligned
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	movs	r3, #4
	strd	r6, r0, [sp]
	movs	r2, #51
	mov	r0, r4
	movs	r1, #64
	bl	canvas_draw_str_aligned
	mov	r0, r4
	ldr	r3, .L10+24
	movs	r2, #5
	movs	r1, #4
	bl	canvas_draw_icon
	mov	r0, r4
	ldr	r3, .L10+28
	movs	r2, #16
	movs	r1, #50
	bl	canvas_draw_icon
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	vldr.32	s15, .L10+32
	vmov	s0, r3	@ int
	vcvt.f32.u32	s0, s0
	movs	r3, #80
	vdiv.f32	s0, s0, s15
	movs	r2, #36
	movs	r1, #42
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	elements_progress_bar
.L11:
	.align	2
.L10:
	.word	I_Warning_30x23
	.word	.LC0
	.word	.LC1
	.word	I_Ok_btn_9x9
	.word	I_Pin_back_arrow_10x8
	.word	.LC2
	.word	I_Updating_32x40
	.word	I_Updating_Logo_62x15
	.word	1120403456
	.size	updater_main_draw_callback, .-updater_main_draw_callback
	.section	.text.updater_main_model_set_state,"ax",%progbits
	.align	1
	.global	updater_main_model_set_state
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_model_set_state, %function
updater_main_model_set_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	ldr	r0, [r0]
	mov	r5, r2
	mov	r8, r3
	mov	r7, r1
	bl	view_get_model
	mov	r1, r7
	strb	r8, [r0, #6]
	strb	r5, [r0, #4]
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_string_cmp_str
	mov	r1, r0
	cbz	r0, .L13
	ldr	r0, [r4]
	mov	r1, r7
	bl	furi_string_set_str
.L14:
	strb	r5, [r4, #5]
	movs	r1, #1
	b	.L15
.L13:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, r5
	bhi	.L14
	subs	r3, r5, r3
	cmp	r3, #1
	bgt	.L14
.L15:
	ldr	r0, [r6]
	pop	{r4, r5, r6, r7, r8, lr}
	b	view_commit_model
	.size	updater_main_model_set_state, .-updater_main_model_set_state
	.section	.text.updater_main_get_view,"ax",%progbits
	.align	1
	.global	updater_main_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_get_view, %function
updater_main_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	updater_main_get_view, .-updater_main_get_view
	.section	.rodata.updater_main_alloc.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Waiting for SD card\000"
	.section	.text.updater_main_alloc,"ax",%progbits
	.align	1
	.global	updater_main_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_alloc, %function
updater_main_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #16
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #8
	movs	r1, #2
	str	r0, [r4]
	bl	view_allocate_model
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, .L19
	bl	furi_string_alloc_set_str
	movs	r1, #1
	str	r0, [r5]
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L19+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L19+8
	bl	view_set_draw_callback
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L20:
	.align	2
.L19:
	.word	.LC3
	.word	updater_main_input
	.word	updater_main_draw_callback
	.size	updater_main_alloc, .-updater_main_alloc
	.section	.text.updater_main_free,"ax",%progbits
	.align	1
	.global	updater_main_free
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_free, %function
updater_main_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r0, [r0]
	bl	furi_string_free
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	updater_main_free, .-updater_main_free
	.section	.text.updater_main_set_storage_pubsub,"ax",%progbits
	.align	1
	.global	updater_main_set_storage_pubsub
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_set_storage_pubsub, %function
updater_main_set_storage_pubsub:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #8]
	bx	lr
	.size	updater_main_set_storage_pubsub, .-updater_main_set_storage_pubsub
	.section	.text.updater_main_get_storage_pubsub,"ax",%progbits
	.align	1
	.global	updater_main_get_storage_pubsub
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_get_storage_pubsub, %function
updater_main_get_storage_pubsub:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	updater_main_get_storage_pubsub, .-updater_main_get_storage_pubsub
	.section	.text.updater_main_set_view_dispatcher,"ax",%progbits
	.align	1
	.global	updater_main_set_view_dispatcher
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_main_set_view_dispatcher, %function
updater_main_set_view_dispatcher:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #4]
	bx	lr
	.size	updater_main_set_view_dispatcher, .-updater_main_set_view_dispatcher
