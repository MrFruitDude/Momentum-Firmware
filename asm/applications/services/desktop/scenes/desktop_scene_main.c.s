@ Main firmware build of applications/services/desktop/scenes/desktop_scene_main.c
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
	.file	"desktop_scene_main.c"
	.text
	.section	.text.desktop_scene_main_interact_animation_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_main_interact_animation_callback, %function
desktop_scene_main_interact_animation_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #33
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_main_interact_animation_callback, .-desktop_scene_main_interact_animation_callback
	.section	.text.desktop_scene_main_check_animation_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_main_check_animation_callback, %function
desktop_scene_main_check_animation_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #31
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_main_check_animation_callback, .-desktop_scene_main_check_animation_callback
	.section	.text.desktop_scene_main_new_idle_animation_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_main_new_idle_animation_callback, %function
desktop_scene_main_new_idle_animation_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #32
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_main_new_idle_animation_callback, .-desktop_scene_main_new_idle_animation_callback
	.section	.text.desktop_scene_main_callback,"ax",%progbits
	.align	1
	.global	desktop_scene_main_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_main_callback, %function
desktop_scene_main_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r1, #124]	@ zero_extendqisi2
	mov	r3, r1
	cbnz	r2, .L4
	mov	r1, r0
	ldr	r0, [r3, #8]
	b	view_dispatcher_send_custom_event
.L4:
	bx	lr
	.size	desktop_scene_main_callback, .-desktop_scene_main_callback
	.section	.text.desktop_scene_main_on_enter,"ax",%progbits
	.align	1
	.global	desktop_scene_main_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_main_on_enter, %function
desktop_scene_main_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, [r0, #32]
	mov	r1, r0
	ldr	r0, [r0, #104]
	bl	animation_manager_set_context
	ldr	r0, [r4, #104]
	ldr	r1, .L7
	bl	animation_manager_set_new_idle_callback
	ldr	r0, [r4, #104]
	ldr	r1, .L7+4
	bl	animation_manager_set_check_callback
	ldr	r0, [r4, #104]
	ldr	r1, .L7+8
	bl	animation_manager_set_interact_callback
	mov	r0, r5
	ldr	r1, .L7+12
	mov	r2, r4
	bl	desktop_main_set_callback
	ldr	r0, [r4, #8]
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L8:
	.align	2
.L7:
	.word	desktop_scene_main_new_idle_animation_callback
	.word	desktop_scene_main_check_animation_callback
	.word	desktop_scene_main_interact_animation_callback
	.word	desktop_scene_main_callback
	.size	desktop_scene_main_on_enter, .-desktop_scene_main_on_enter
	.section	.rodata.desktop_scene_main_on_event.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"loader\000"
@ Furi log format
.LC1:
	.ascii	"Thread is already running\000"
.LC2:
	.ascii	"Desktop\000"
	.section	.text.desktop_scene_main_on_event,"ax",%progbits
	.align	1
	.global	desktop_scene_main_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_main_on_event, %function
desktop_scene_main_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r1, [sp]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r1, .L29
	cmp	r2, #14
	mov	r3, r2
	bhi	.L11
	cmp	r3, #14
	bhi	.L29
	tbb	[pc, r3]
.L13:
	.byte	(.L18-.L13)/2
	.byte	(.L17-.L13)/2
	.byte	(.L16-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L15-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L14-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L29-.L13)/2
	.byte	(.L12-.L13)/2
	.p2align 1
.L11:
	cmp	r2, #33
	beq	.L19
	bhi	.L20
	cmp	r2, #31
	beq	.L21
	cmp	r2, #32
	beq	.L22
.L29:
	movs	r0, #0
	b	.L10
.L20:
	cmp	r2, #44
	bne	.L29
.L23:
	bl	desktop_lock
	b	.L24
.L15:
	ldr	r0, .L30
	bl	furi_record_open
	bl	loader_show_menu
	ldr	r0, .L30
	bl	furi_record_close
.L24:
	movs	r0, #1
.L10:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L18:
	movs	r1, #1
	b	.L23
.L17:
	ldr	r0, [r0, #12]
	movs	r1, #1
	bl	scene_manager_next_scene
	b	.L24
.L16:
	ldr	r6, [r0, #136]
	ldr	r0, [r0]
	bl	furi_thread_get_state
	cbz	r0, .L25
	ldr	r2, .L30+4
	ldr	r1, .L30+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L24
.L25:
	bl	furi_hal_rtc_get_heap_track_mode
	cbz	r0, .L26
	ldr	r0, [r4]
	bl	furi_thread_enable_heap_trace
.L27:
	ldr	r5, .L30+12
	ldr	r0, [r4]
	ldr	r1, [r5, #4]
	bl	furi_thread_set_name
	ldr	r1, [r5, #12]
	ldr	r0, [r4]
	bl	furi_thread_set_stack_size
	ldr	r1, [r5]
	ldr	r0, [r4]
	bl	furi_thread_set_callback
	ldr	r0, [r4]
	mov	r1, r6
	bl	furi_thread_set_context
	ldr	r0, [r4]
	bl	furi_thread_start
	b	.L24
.L26:
	ldr	r0, [r4]
	bl	furi_thread_disable_heap_trace
	b	.L27
.L14:
	mov	r1, r0
	mov	r2, #512
	ldr	r0, .L30+16
	bl	run_parallel
	b	.L24
.L21:
	ldr	r0, [r0, #104]
	bl	animation_manager_check_blocking_process
	b	.L24
.L22:
	ldr	r0, [r0, #104]
	bl	animation_manager_new_idle_process
	b	.L24
.L19:
	ldr	r0, [r0, #104]
	bl	animation_manager_interact_process
	cmp	r0, #0
	bne	.L24
	movs	r2, #2
	mov	r1, r2
	mov	r0, r4
	bl	desktop_run_keybind
	b	.L24
.L12:
	ldr	r0, [r0, #28]
	bl	desktop_view_locked_update
	b	.L24
.L31:
	.align	2
.L30:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	FLIPPER_ARCHIVE
	.word	desktop_shutdown
	.size	desktop_scene_main_on_event, .-desktop_scene_main_on_event
	.section	.text.desktop_scene_main_on_exit,"ax",%progbits
	.align	1
	.global	desktop_scene_main_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_main_on_exit, %function
desktop_scene_main_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r1, #0
	ldr	r0, [r0, #104]
	bl	animation_manager_set_new_idle_callback
	ldr	r0, [r4, #104]
	movs	r1, #0
	bl	animation_manager_set_check_callback
	ldr	r0, [r4, #104]
	movs	r1, #0
	bl	animation_manager_set_interact_callback
	ldr	r0, [r4, #104]
	mov	r1, r4
	pop	{r4, lr}
	b	animation_manager_set_context
	.size	desktop_scene_main_on_exit, .-desktop_scene_main_on_exit
