@ Main firmware build of applications/main/subghz/scenes/subghz_scene_more_raw.c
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
	.file	"subghz_scene_more_raw.c"
	.text
	.section	.text.subghz_scene_more_raw_submenu_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_more_raw_submenu_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_more_raw_submenu_callback, %function
subghz_scene_more_raw_submenu_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_more_raw_submenu_callback, .-subghz_scene_more_raw_submenu_callback
	.section	.rodata.subghz_scene_more_raw_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Decode\000"
.LC1:
	.ascii	"Rename\000"
.LC2:
	.ascii	"Delete\000"
	.section	.text.subghz_scene_more_raw_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_more_raw_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_more_raw_on_enter, %function
subghz_scene_more_raw_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, .L3
	str	r0, [sp]
	mov	r4, r0
	mov	r3, r5
	ldr	r1, .L3+4
	ldr	r0, [r0, #20]
	movs	r2, #0
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r0, [r4, #20]
	ldr	r1, .L3+8
	mov	r3, r5
	movs	r2, #1
	bl	submenu_add_item
	str	r4, [sp]
	mov	r3, r5
	movs	r2, #2
	ldr	r0, [r4, #20]
	ldr	r1, .L3+12
	bl	submenu_add_item
	ldr	r0, [r4, #12]
	ldr	r5, [r4, #20]
	movs	r1, #12
	bl	scene_manager_get_scene_state
	mov	r1, r0
	mov	r0, r5
	bl	submenu_set_selected_item
	ldr	r0, [r4, #16]
	movs	r1, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	subghz_scene_more_raw_submenu_callback
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	subghz_scene_more_raw_on_enter, .-subghz_scene_more_raw_on_enter
	.section	.text.subghz_scene_more_raw_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_more_raw_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_more_raw_on_event, %function
subghz_scene_more_raw_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r6, [sp]	@ zero_extendqisi2
	mov	r4, r0
	mov	r5, r2
	cbz	r6, .L6
.L12:
	movs	r0, #0
.L7:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L6:
	bl	subghz_file_available
	mov	r1, r0
	cbnz	r0, .L8
	ldr	r0, [r4, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	cbnz	r0, .L9
	ldr	r0, [r4, #12]
	bl	scene_manager_stop
	ldr	r0, [r4, #16]
	bl	view_dispatcher_stop
.L9:
	movs	r0, #1
	b	.L7
.L8:
	ldr	r0, [r4, #12]
	mov	r2, r5
	movs	r1, #12
	bl	scene_manager_set_scene_state
	cmp	r5, #2
	bne	.L10
	movs	r1, #11
	ldr	r0, [r4, #12]
	mov	r2, r6
	bl	scene_manager_set_scene_state
	movs	r1, #14
.L13:
	ldr	r0, [r4, #12]
	bl	scene_manager_next_scene
	b	.L9
.L10:
	cmp	r5, #1
	bne	.L11
	ldr	r0, [r4, #48]
	bl	furi_string_reset
	movs	r1, #19
	b	.L13
.L11:
	cmp	r5, #0
	bne	.L12
	movs	r1, #13
	b	.L13
	.size	subghz_scene_more_raw_on_event, .-subghz_scene_more_raw_on_event
	.section	.text.subghz_scene_more_raw_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_more_raw_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_more_raw_on_exit, %function
subghz_scene_more_raw_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #20]
	b	submenu_reset
	.size	subghz_scene_more_raw_on_exit, .-subghz_scene_more_raw_on_exit
@ The same code is also used as:
	.global	subghz_scene_saved_menu_on_exit
	.thumb_set	subghz_scene_saved_menu_on_exit, subghz_scene_more_raw_on_exit
	.global	subghz_scene_start_on_exit
	.thumb_set	subghz_scene_start_on_exit, subghz_scene_more_raw_on_exit
