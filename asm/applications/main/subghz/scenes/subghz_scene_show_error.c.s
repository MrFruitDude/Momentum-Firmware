@ Main firmware build of applications/main/subghz/scenes/subghz_scene_show_error.c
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
	.file	"subghz_scene_show_error.c"
	.text
	.section	.text.subghz_scene_show_error_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_show_error_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_error_callback, %function
subghz_scene_show_error_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #2
	bne	.L2
	cmp	r1, #2
	bne	.L1
	movs	r1, #113
.L4:
	ldr	r0, [r2, #16]
	b	view_dispatcher_send_custom_event
.L2:
	cbnz	r0, .L1
	cmp	r1, #2
	bne	.L1
	movs	r1, #112
	b	.L4
.L1:
	bx	lr
	.size	subghz_scene_show_error_callback, .-subghz_scene_show_error_callback
	.section	.rodata.subghz_scene_show_error_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"OK\000"
.LC1:
	.ascii	"Back\000"
	.section	.text.subghz_scene_show_error_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_show_error_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_error_on_enter, %function
subghz_scene_show_error_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	movs	r2, #0
	mov	r4, r0
	sub	sp, sp, #20
	mov	r1, r2
	ldr	r3, .L8
	ldr	r0, [r0, #36]
	bl	widget_add_icon_element
	ldr	r0, [r4, #160]
	ldr	r5, [r4, #36]
	bl	furi_string_get_cstr
	movs	r3, #4
	movs	r2, #1
	strd	r3, r2, [sp]
	str	r0, [sp, #8]
	movs	r2, #24
	movs	r1, #81
	mov	r0, r5
	bl	widget_add_string_multiline_element
	ldr	r0, [r4, #12]
	movs	r1, #21
	bl	scene_manager_get_scene_state
	cmp	r0, #1
	bne	.L6
	str	r4, [sp]
	ldr	r3, .L8+4
	ldr	r2, .L8+8
	ldr	r0, [r4, #36]
	movs	r1, #2
	bl	widget_add_button_element
.L7:
	str	r4, [sp]
	ldr	r0, [r4, #36]
	ldr	r3, .L8+4
	ldr	r2, .L8+12
	movs	r1, #0
	bl	widget_add_button_element
	ldr	r0, [r4, #16]
	movs	r1, #5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L6:
	ldr	r1, .L8+16
	ldr	r0, [r4, #4]
	bl	notification_message
	b	.L7
.L9:
	.align	2
.L8:
	.word	I_SDQuestion_35x43
	.word	subghz_scene_show_error_callback
	.word	.LC0
	.word	.LC1
	.word	subghz_sequence_sd_error
	.size	subghz_scene_show_error_on_enter, .-subghz_scene_show_error_on_enter
	.section	.text.subghz_scene_show_error_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_show_error_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_error_on_event, %function
subghz_scene_show_error_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r5, r0
	movs	r1, #21
	ldr	r0, [r0, #12]
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r6, r2
	bl	scene_manager_get_scene_state
	cmp	r4, #1
	uxtb	r3, r0
	bne	.L11
	cmp	r3, #1
	beq	.L19
	ldr	r0, [r5, #12]
	movs	r1, #0
.L21:
	bl	scene_manager_search_and_switch_to_previous_scene
	b	.L13
.L11:
	cbnz	r4, .L19
	cmp	r6, #113
	bne	.L14
	cmp	r3, #1
	bne	.L13
	ldr	r0, [r5, #12]
	mov	r1, r4
	bl	scene_manager_next_scene
.L13:
	movs	r0, #1
.L12:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L14:
	cmp	r6, #112
	bne	.L20
	cmp	r3, #1
	ldr	r0, [r5, #12]
	bne	.L16
	bl	scene_manager_previous_scene
	cmp	r0, #0
	bne	.L13
	ldr	r0, [r5, #12]
	bl	scene_manager_stop
	ldr	r0, [r5, #16]
	bl	view_dispatcher_stop
	b	.L13
.L16:
	mov	r1, r4
	b	.L21
.L19:
	movs	r0, #0
	b	.L12
.L20:
	mov	r0, r4
	b	.L12
	.size	subghz_scene_show_error_on_event, .-subghz_scene_show_error_on_event
	.section	.text.subghz_scene_show_error_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_show_error_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_error_on_exit, %function
subghz_scene_show_error_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r1, #21
	movs	r2, #0
	ldr	r0, [r0, #12]
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #36]
	bl	widget_reset
	ldr	r0, [r4, #160]
	bl	furi_string_reset
	ldr	r0, [r4, #4]
	ldr	r1, .L23
	pop	{r4, lr}
	b	notification_message
.L24:
	.align	2
.L23:
	.word	sequence_reset_rgb
	.size	subghz_scene_show_error_on_exit, .-subghz_scene_show_error_on_exit
	.section	.rodata.subghz_sequence_sd_error,"a"
	.align	2
	.type	subghz_sequence_sd_error, %object
	.size	subghz_sequence_sd_error, 16
subghz_sequence_sd_error:
	.word	message_red_255
	.word	message_green_255
	.word	message_do_not_reset
	.word	0
