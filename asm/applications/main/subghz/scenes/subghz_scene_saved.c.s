@ Main firmware build of applications/main/subghz/scenes/subghz_scene_saved.c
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
	.file	"subghz_scene_saved.c"
	.text
	.section	.text.subghz_scene_saved_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_saved_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_saved_on_enter, %function
subghz_scene_saved_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	subghz_load_protocol_from_file
	mov	r1, r0
	cbz	r0, .L2
	mov	r0, r4
	bl	subghz_get_load_type_file
	cmp	r0, #2
	mov	r1, #7
	mov	r0, r4
	bne	.L3
	bl	subghz_rx_key_state_set
	movs	r1, #11
.L4:
	ldr	r0, [r4, #12]
	pop	{r4, lr}
	b	scene_manager_next_scene
.L3:
	bl	subghz_rx_key_state_set
	movs	r1, #6
	b	.L4
.L2:
	ldr	r0, [r4, #12]
	pop	{r4, lr}
	b	scene_manager_search_and_switch_to_previous_scene
	.size	subghz_scene_saved_on_enter, .-subghz_scene_saved_on_enter
	.section	.text.subghz_scene_saved_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_saved_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_saved_on_exit, %function
subghz_scene_saved_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	movs	r2, #0
	movs	r1, #6
	b	scene_manager_set_scene_state
	.size	subghz_scene_saved_on_exit, .-subghz_scene_saved_on_exit
