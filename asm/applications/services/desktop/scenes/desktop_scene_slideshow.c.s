@ Main firmware build of applications/services/desktop/scenes/desktop_scene_slideshow.c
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
	.file	"desktop_scene_slideshow.c"
	.text
	.section	.text.desktop_scene_slideshow_callback,"ax",%progbits
	.align	1
	.global	desktop_scene_slideshow_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_slideshow_callback, %function
desktop_scene_slideshow_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r0, [r3, #8]
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_slideshow_callback, .-desktop_scene_slideshow_callback
	.section	.text.desktop_scene_slideshow_on_enter,"ax",%progbits
	.align	1
	.global	desktop_scene_slideshow_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_slideshow_on_enter, %function
desktop_scene_slideshow_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r2, r0
	ldr	r1, .L3
	ldr	r0, [r0, #40]
	bl	desktop_view_slideshow_set_callback
	ldr	r0, [r4, #4]
	movs	r1, #1
	bl	gui_set_hide_statusbar
	ldr	r0, [r4, #8]
	movs	r1, #7
	pop	{r4, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	desktop_scene_slideshow_callback
	.size	desktop_scene_slideshow_on_enter, .-desktop_scene_slideshow_on_enter
	.section	.rodata.desktop_scene_slideshow_on_event.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"power\000"
	.section	.text.desktop_scene_slideshow_on_event,"ax",%progbits
	.align	1
	.global	desktop_scene_slideshow_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_slideshow_on_event, %function
desktop_scene_slideshow_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r0
	add	r0, sp, #8
	stmdb	r0, {r1, r2}
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L10
	cmp	r2, #34
	beq	.L7
	cmp	r2, #35
	beq	.L8
.L6:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L7:
	ldr	r0, [r3, #12]
	bl	scene_manager_previous_scene
.L9:
	movs	r0, #1
	b	.L6
.L8:
	ldr	r0, .L11
	bl	furi_record_open
	bl	power_off
	ldr	r0, .L11
	bl	furi_record_close
	b	.L9
.L10:
	movs	r0, #0
	b	.L6
.L12:
	.align	2
.L11:
	.word	.LC0
	.size	desktop_scene_slideshow_on_event, .-desktop_scene_slideshow_on_event
	.section	.rodata.desktop_scene_slideshow_on_exit.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"/int/.slideshow\000"
	.section	.text.desktop_scene_slideshow_on_exit,"ax",%progbits
	.align	1
	.global	desktop_scene_slideshow_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_slideshow_on_exit, %function
desktop_scene_slideshow_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r1, #0
	ldr	r0, [r0, #4]
	bl	gui_set_hide_statusbar
	ldr	r0, [r4, #76]
	ldr	r1, .L14
	pop	{r4, lr}
	b	storage_common_remove
.L15:
	.align	2
.L14:
	.word	.LC1
	.size	desktop_scene_slideshow_on_exit, .-desktop_scene_slideshow_on_exit
