@ Main firmware build of applications/main/subghz/scenes/subghz_scene_delete.c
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
	.file	"subghz_scene_delete.c"
	.text
	.section	.text.subghz_scene_delete_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_callback, %function
subghz_scene_delete_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #2
	bne	.L2
	cmp	r1, #2
	bne	.L1
	movs	r1, #101
.L4:
	ldr	r0, [r2, #16]
	b	view_dispatcher_send_custom_event
.L2:
	cbnz	r0, .L1
	cmp	r1, #2
	bne	.L1
	movs	r1, #102
	b	.L4
.L1:
	bx	lr
	.size	subghz_scene_delete_callback, .-subghz_scene_delete_callback
	.section	.rodata.subghz_scene_delete_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\033#Delete %s?\033#\012\000"
.LC1:
	.ascii	"%s\012\000"
.LC2:
	.ascii	"%s %s\000"
.LC3:
	.ascii	"Delete\000"
.LC4:
	.ascii	"Cancel\000"
	.section	.text.subghz_scene_delete_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_on_enter, %function
subghz_scene_delete_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #24
	mov	r4, r0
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
	ldr	r1, .L10
	mov	r2, r0
	mov	r0, r6
	bl	furi_string_cat_printf
	mov	r0, r5
	bl	furi_string_reset
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_decoder
	mov	r1, r5
	bl	subghz_protocol_decoder_base_get_string
	movs	r1, #13
	movs	r2, #0
	mov	r0, r5
	bl	furi_string_search_char
	mov	r1, r0
	cbz	r0, .L6
	mov	r0, r5
	bl	furi_string_left
.L6:
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r1, .L10+4
	mov	r2, r0
	mov	r0, r6
	bl	furi_string_cat_printf
	mov	r0, r5
	bl	furi_string_free
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r1, r7
	mov	r2, r0
	mov	r5, r0
	movs	r3, #0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_frequency_and_modulation
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r8, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r8
	mov	r3, r0
	ldr	r1, .L10+8
	mov	r0, r6
	bl	furi_string_cat_printf
	mov	r0, r6
	ldr	r10, [r4, #36]
	bl	furi_string_get_cstr
	mov	r9, #2
	movs	r3, #4
	mov	r8, #0
	strd	r3, r9, [sp, #4]
	movs	r3, #54
	mov	r2, r8
	mov	r1, r8
	strd	r0, r8, [sp, #12]
	str	r3, [sp]
	mov	r0, r10
	movs	r3, #128
	bl	widget_add_text_box_element
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	str	r4, [sp]
	ldr	r0, [r4, #36]
	ldr	r3, .L10+12
	ldr	r2, .L10+16
	mov	r1, r9
	bl	widget_add_button_element
	str	r4, [sp]
	ldr	r0, [r4, #36]
	ldr	r3, .L10+12
	ldr	r2, .L10+20
	mov	r1, r8
	bl	widget_add_button_element
	ldr	r0, [r4, #16]
	movs	r1, #5
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	view_dispatcher_switch_to_view
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	subghz_scene_delete_callback
	.word	.LC3
	.word	.LC4
	.size	subghz_scene_delete_on_enter, .-subghz_scene_delete_on_enter
	.section	.text.subghz_scene_delete_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_on_event, %function
subghz_scene_delete_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r4, r0
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L17
	cmp	r2, #101
	bne	.L14
	ldrd	r1, r0, [r4, #44]
	bl	furi_string_set
	mov	r0, r4
	bl	subghz_delete_file
	mov	r1, r0
	cbz	r0, .L15
	ldr	r0, [r4, #12]
	movs	r1, #8
	bl	scene_manager_next_scene
.L16:
	movs	r0, #1
.L13:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L15:
	ldr	r0, [r4, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	b	.L16
.L14:
	cmp	r2, #102
	bne	.L13
	ldr	r0, [r4, #12]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	scene_manager_previous_scene
.L17:
	movs	r0, #0
	b	.L13
	.size	subghz_scene_delete_on_event, .-subghz_scene_delete_on_event
	.section	.text.subghz_scene_delete_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_delete_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_delete_on_exit, %function
subghz_scene_delete_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #36]
	b	widget_reset
	.size	subghz_scene_delete_on_exit, .-subghz_scene_delete_on_exit
@ The same code is also used as:
	.global	subghz_scene_delete_raw_on_exit
	.thumb_set	subghz_scene_delete_raw_on_exit, subghz_scene_delete_on_exit
	.global	subghz_scene_need_saving_on_exit
	.thumb_set	subghz_scene_need_saving_on_exit, subghz_scene_delete_on_exit
