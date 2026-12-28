@ Main firmware build of applications/main/subghz/scenes/subghz_scene_delete_success.c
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
	.file	"subghz_scene_delete_success.c"
	.text
	.section	.text.subghz_scene_delete_success_popup_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_success_popup_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_success_popup_callback, %function
subghz_scene_delete_success_popup_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	movs	r1, #100
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_delete_success_popup_callback, .-subghz_scene_delete_success_popup_callback
	.section	.rodata.subghz_scene_delete_success_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Deleted\000"
	.section	.text.subghz_scene_delete_success_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_success_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_success_on_enter, %function
subghz_scene_delete_success_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, [r0, #24]
	ldr	r3, .L3
	mov	r5, r0
	movs	r2, #2
	mov	r0, r4
	movs	r1, #0
	bl	popup_set_icon
	movs	r3, #0
	movs	r2, #3
	strd	r3, r2, [sp]
	mov	r0, r4
	movs	r3, #19
	movs	r2, #80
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
	.word	I_DolphinMafia_119x62
	.word	.LC0
	.word	subghz_scene_delete_success_popup_callback
	.size	subghz_scene_delete_success_on_enter, .-subghz_scene_delete_success_on_enter
	.section	.text.subghz_scene_delete_success_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_success_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_success_on_event, %function
subghz_scene_delete_success_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r5, r0
	cbnz	r4, .L11
	cmp	r2, #100
	bne	.L12
	bl	subghz_rx_key_state_get
	cmp	r0, #7
	bne	.L7
	movs	r1, #4
.L14:
	ldr	r0, [r5, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	mov	r1, r0
	cbz	r0, .L13
.L9:
	movs	r0, #1
.L6:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L7:
	mov	r1, r4
	mov	r0, r5
	bl	subghz_rx_key_state_set
	movs	r1, #11
	b	.L14
.L13:
	ldr	r0, [r5, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	b	.L9
.L11:
	movs	r0, #0
	b	.L6
.L12:
	mov	r0, r4
	b	.L6
	.size	subghz_scene_delete_success_on_event, .-subghz_scene_delete_success_on_event
	.section	.text.subghz_scene_delete_success_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_success_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_success_on_exit, %function
subghz_scene_delete_success_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	b	popup_reset
	.size	subghz_scene_delete_success_on_exit, .-subghz_scene_delete_success_on_exit
@ The same code is also used as:
	.global	subghz_scene_save_success_on_exit
	.thumb_set	subghz_scene_save_success_on_exit, subghz_scene_delete_success_on_exit
