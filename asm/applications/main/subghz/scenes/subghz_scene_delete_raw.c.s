@ Main firmware build of applications/main/subghz/scenes/subghz_scene_delete_raw.c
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
	.file	"subghz_scene_delete_raw.c"
	.text
	.section	.text.subghz_scene_delete_raw_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_raw_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_raw_callback, %function
subghz_scene_delete_raw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #2
	bne	.L2
	cmp	r1, #2
	bne	.L1
	movs	r1, #103
.L4:
	ldr	r0, [r2, #16]
	b	view_dispatcher_send_custom_event
.L2:
	cbnz	r0, .L1
	cmp	r1, #2
	bne	.L1
	movs	r1, #104
	b	.L4
.L1:
	bx	lr
	.size	subghz_scene_delete_raw_callback, .-subghz_scene_delete_raw_callback
	.section	.rodata.subghz_scene_delete_raw_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\033#Delete %s?\033#\000"
.LC1:
	.ascii	"RAW signal\000"
.LC2:
	.ascii	"Delete\000"
.LC3:
	.ascii	"Back\000"
	.section	.text.subghz_scene_delete_raw_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_raw_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_raw_on_enter, %function
subghz_scene_delete_raw_on_enter:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #104
	mov	r4, r0
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r6, r0
	bl	furi_string_alloc
	movs	r2, #1
	mov	r5, r0
	mov	r1, r0
	ldr	r0, [r4, #44]
	bl	path_extract_filename
	mov	r0, r5
	bl	furi_string_get_cstr
	add	r8, sp, #24
	mov	r3, r0
	ldr	r2, .L6
	movs	r1, #80
	mov	r0, r8
	bl	snprintf
	mov	r0, r5
	bl	furi_string_free
	movs	r5, #0
	movs	r3, #4
	strd	r8, r5, [sp, #12]
	strd	r3, r3, [sp, #4]
	movs	r3, #23
	str	r3, [sp]
	mov	r8, #2
	mov	r9, #1
	mov	r2, r5
	mov	r1, r5
	ldr	r0, [r4, #36]
	movs	r3, #128
	bl	widget_add_text_box_element
	strd	r8, r9, [sp]
	ldr	r3, .L6+4
	str	r3, [sp, #8]
	ldr	r0, [r4, #36]
	mov	r3, r5
	movs	r2, #25
	movs	r1, #38
	bl	widget_add_string_element
	mov	r3, r5
	mov	r2, r6
	mov	r1, r7
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_frequency_and_modulation
	mov	r0, r7
	ldr	r10, [r4, #36]
	bl	furi_string_get_cstr
	mov	r3, r5
	strd	r9, r0, [sp, #4]
	movs	r2, #37
	movs	r1, #35
	mov	r0, r10
	str	r8, [sp]
	bl	widget_add_string_element
	mov	r0, r6
	ldr	r10, [r4, #36]
	bl	furi_string_get_cstr
	mov	r3, r5
	movs	r2, #37
	movs	r1, #72
	strd	r9, r0, [sp, #4]
	str	r8, [sp]
	mov	r0, r10
	bl	widget_add_string_element
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	ldr	r6, .L6+8
	bl	furi_string_free
	str	r4, [sp]
	ldr	r0, [r4, #36]
	ldr	r2, .L6+12
	mov	r3, r6
	mov	r1, r8
	bl	widget_add_button_element
	str	r4, [sp]
	ldr	r2, .L6+16
	ldr	r0, [r4, #36]
	mov	r3, r6
	mov	r1, r5
	bl	widget_add_button_element
	ldr	r0, [r4, #16]
	movs	r1, #5
	bl	view_dispatcher_switch_to_view
	add	sp, sp, #104
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L7:
	.align	2
.L6:
	.word	.LC0
	.word	.LC1
	.word	subghz_scene_delete_raw_callback
	.word	.LC2
	.word	.LC3
	.size	subghz_scene_delete_raw_on_enter, .-subghz_scene_delete_raw_on_enter
	.section	.text.subghz_scene_delete_raw_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_raw_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_raw_on_event, %function
subghz_scene_delete_raw_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r4, r0
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L13
	cmp	r2, #103
	bne	.L10
	ldrd	r1, r0, [r4, #44]
	bl	furi_string_set
	mov	r0, r4
	bl	subghz_delete_file
	mov	r1, r0
	cbz	r0, .L11
	ldr	r0, [r4, #12]
	movs	r1, #8
	bl	scene_manager_next_scene
.L12:
	movs	r0, #1
.L9:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L11:
	ldr	r0, [r4, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	b	.L12
.L10:
	cmp	r2, #104
	bne	.L9
	ldr	r0, [r4, #12]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	scene_manager_previous_scene
.L13:
	movs	r0, #0
	b	.L9
	.size	subghz_scene_delete_raw_on_event, .-subghz_scene_delete_raw_on_event
