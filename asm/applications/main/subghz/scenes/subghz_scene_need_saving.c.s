@ Main firmware build of applications/main/subghz/scenes/subghz_scene_need_saving.c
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
	.file	"subghz_scene_need_saving.c"
	.text
	.section	.text.subghz_scene_need_saving_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_need_saving_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_need_saving_callback, %function
subghz_scene_need_saving_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #2
	bne	.L2
	cmp	r1, #2
	bne	.L1
	movs	r1, #123
.L4:
	ldr	r0, [r2, #16]
	b	view_dispatcher_send_custom_event
.L2:
	cbnz	r0, .L1
	cmp	r1, #2
	bne	.L1
	movs	r1, #122
	b	.L4
.L1:
	bx	lr
	.size	subghz_scene_need_saving_callback, .-subghz_scene_need_saving_callback
	.section	.rodata.subghz_scene_need_saving_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Discard Signals?\000"
.LC1:
	.ascii	"All unsaved data\012will be lost!\000"
.LC2:
	.ascii	"Stay\000"
.LC3:
	.ascii	"Continue\000"
	.section	.text.subghz_scene_need_saving_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_need_saving_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_need_saving_on_enter, %function
subghz_scene_need_saving_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r5, #4
	movs	r6, #0
	strd	r5, r6, [sp]
	ldr	r3, .L6
	str	r3, [sp, #8]
	mov	r4, r0
	mov	r3, r5
	ldr	r0, [r0, #36]
	movs	r2, #13
	movs	r1, #64
	bl	widget_add_string_multiline_element
	ldr	r3, .L6+4
	str	r3, [sp, #8]
	movs	r3, #1
	strd	r5, r3, [sp]
	movs	r2, #32
	ldr	r0, [r4, #36]
	mov	r3, r5
	movs	r1, #64
	ldr	r5, .L6+8
	bl	widget_add_string_multiline_element
	str	r4, [sp]
	ldr	r0, [r4, #36]
	ldr	r2, .L6+12
	mov	r3, r5
	movs	r1, #2
	bl	widget_add_button_element
	str	r4, [sp]
	ldr	r0, [r4, #36]
	ldr	r2, .L6+16
	mov	r1, r6
	mov	r3, r5
	bl	widget_add_button_element
	ldr	r0, [r4, #16]
	movs	r1, #5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	view_dispatcher_switch_to_view
.L7:
	.align	2
.L6:
	.word	.LC0
	.word	.LC1
	.word	subghz_scene_need_saving_callback
	.word	.LC2
	.word	.LC3
	.size	subghz_scene_need_saving_on_enter, .-subghz_scene_need_saving_on_enter
	.section	.rodata.subghz_scene_need_saving_on_event.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"AM650\000"
	.section	.text.subghz_scene_need_saving_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_need_saving_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_need_saving_on_event, %function
subghz_scene_need_saving_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r3, sp, #16
	stmdb	r3, {r1, r2}
	ldrb	r5, [sp, #8]	@ zero_extendqisi2
	cmp	r5, #1
	mov	r4, r0
	bne	.L9
.L12:
	movs	r1, #3
	mov	r0, r4
	bl	subghz_rx_key_state_set
.L17:
	ldr	r0, [r4, #12]
	bl	scene_manager_previous_scene
	b	.L10
.L9:
	cmp	r5, #0
	bne	.L19
	cmp	r2, #123
	beq	.L12
	cmp	r2, #122
	bne	.L20
	bl	subghz_rx_key_state_get
	mov	r1, r5
	mov	r6, r0
	mov	r0, r4
	bl	subghz_rx_key_state_set
	cmp	r6, #6
	bne	.L13
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_has_previous_scene
	cbz	r0, .L15
	ldr	r0, [r4, #48]
	bl	furi_string_empty
	cbnz	r0, .L15
	mov	r0, r4
	bl	subghz_delete_file
.L15:
	ldr	r2, [r4, #152]
	vldr.32	s1, .L24
	ldr	r1, .L24+4
	movs	r5, #0
	str	r5, [sp]
	ldr	r0, [r4, #8]
	ldr	r2, [r2]
	mov	r3, r5
	vmov.f32	s0, s1
	bl	subghz_txrx_set_preset
	ldr	r0, [r4, #12]
	mov	r1, r5
	bl	scene_manager_search_and_switch_to_previous_scene
.L10:
	movs	r0, #1
.L11:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L13:
	cmp	r6, #10
	bne	.L17
	ldr	r3, [r4, #152]
	movs	r5, #1
	strb	r5, [r4, #204]
	str	r5, [r3, #44]
	ldrh	r3, [r4, #156]
	lsls	r3, r3, #21
	bmi	.L17
	movw	r1, #1026
	ldr	r0, [r4, #8]
	strh	r1, [r4, #156]	@ movhi
	bl	subghz_txrx_receiver_set_filter
	strb	r5, [r4, #205]
	b	.L17
.L19:
	movs	r0, #0
	b	.L11
.L20:
	mov	r0, r5
	b	.L11
.L25:
	.align	2
.L24:
	.word	2143289344
	.word	.LC4
	.size	subghz_scene_need_saving_on_event, .-subghz_scene_need_saving_on_event
