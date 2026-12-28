@ Main firmware build of applications/main/subghz/scenes/subghz_scene_save_success.c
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
	.file	"subghz_scene_save_success.c"
	.text
	.section	.text.subghz_scene_save_success_popup_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_save_success_popup_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_save_success_popup_callback, %function
subghz_scene_save_success_popup_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	movs	r1, #111
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_save_success_popup_callback, .-subghz_scene_save_success_popup_callback
	.section	.rodata.subghz_scene_save_success_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Saved\000"
	.section	.text.subghz_scene_save_success_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_save_success_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_save_success_on_enter, %function
subghz_scene_save_success_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, [r0, #24]
	ldr	r3, .L3
	mov	r5, r0
	movs	r2, #5
	mov	r0, r4
	movs	r1, #36
	bl	popup_set_icon
	movs	r3, #0
	movs	r2, #3
	strd	r3, r2, [sp]
	mov	r0, r4
	movs	r3, #19
	movs	r2, #15
	ldr	r1, .L3+4
	bl	popup_set_header
	mov	r0, r4
	movw	r1, #1500
	bl	popup_set_timeout
	mov	r1, r5
	mov	r0, r4
	bl	popup_set_context
	ldr	r1, .L3+8
	mov	r0, r4
	bl	popup_set_callback
	mov	r0, r4
	bl	popup_enable_timeout
	ldr	r0, [r5, #16]
	movs	r1, #2
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	I_DolphinSaved_92x58
	.word	.LC0
	.word	subghz_scene_save_success_popup_callback
	.size	subghz_scene_save_success_on_enter, .-subghz_scene_save_success_on_enter
	.section	.text.subghz_scene_save_success_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_save_success_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_save_success_on_event, %function
subghz_scene_save_success_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r5, [sp]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r5, #0
	bne	.L12
	cmp	r2, #111
	bne	.L13
	ldr	r0, [r0, #12]
	movs	r1, #13
	bl	scene_manager_has_previous_scene
	cbnz	r0, .L7
	ldr	r0, [r4, #12]
	movs	r1, #1
	bl	scene_manager_search_and_switch_to_previous_scene
	cbnz	r0, .L9
	movs	r1, #9
	mov	r0, r4
	bl	subghz_rx_key_state_set
	movs	r1, #11
	ldr	r0, [r4, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	mov	r1, r0
	cbnz	r0, .L9
	mov	r0, r4
	bl	subghz_rx_key_state_set
.L19:
	ldr	r0, [r4, #12]
	movs	r1, #4
	bl	scene_manager_search_and_switch_to_previous_scene
	cbnz	r0, .L9
	ldr	r0, [r4, #12]
	movs	r1, #4
	bl	scene_manager_next_scene
.L9:
	movs	r0, #1
.L6:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L7:
	ldr	r0, [r4, #12]
	mov	r2, r5
	movs	r1, #13
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #8]
	strh	r5, [r4, #206]	@ movhi
	mov	r2, r4
	mov	r1, r5
	bl	subghz_txrx_set_rx_callback
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_is_running
	cbz	r0, .L11
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_stop
.L11:
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_free
	movs	r3, #1
	mov	r0, r4
	strb	r3, [r4, #116]
	movs	r1, #0
	bl	subghz_rx_key_state_set
	ldr	r0, [r4, #12]
	movs	r2, #0
	movs	r1, #11
	bl	scene_manager_set_scene_state
	b	.L19
.L12:
	movs	r0, #0
	b	.L6
.L13:
	mov	r0, r5
	b	.L6
	.size	subghz_scene_save_success_on_event, .-subghz_scene_save_success_on_event
