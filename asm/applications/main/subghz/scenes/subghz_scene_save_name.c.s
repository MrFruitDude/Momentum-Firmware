@ Main firmware build of applications/main/subghz/scenes/subghz_scene_save_name.c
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
	.file	"subghz_scene_save_name.c"
	.text
	.section	.text.subghz_scene_save_name_text_input_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_save_name_text_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_save_name_text_input_callback, %function
subghz_scene_save_name_text_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	movs	r1, #109
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_save_name_text_input_callback, .-subghz_scene_save_name_text_input_callback
	.section	.rodata.subghz_scene_save_name_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SubGHz\000"
.LC1:
	.ascii	"/ext/subghz\000"
.LC2:
	.ascii	"RAW\000"
.LC3:
	.ascii	"Name signal\000"
.LC4:
	.ascii	"\000"
.LC5:
	.ascii	".sub\000"
	.section	.text.subghz_scene_save_name_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_save_name_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_save_name_on_enter, %function
subghz_scene_save_name_on_enter:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #76
	mov	r4, r0
	ldr	r9, [r0, #28]
	bl	furi_string_alloc
	mov	r5, r0
	bl	furi_string_alloc
	movs	r6, #0
	mov	r7, r0
	movs	r2, #60
	mov	r1, r6
	add	r0, sp, #12
	str	r6, [sp, #8]
	bl	memset
	ldrb	r3, [r4, #141]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L13
	add	r8, r4, #142
.L3:
	strb	r6, [r4, #141]
	ldr	r0, [r4, #44]
	bl	subghz_path_is_file
	mov	r6, r0
	cmp	r0, #0
	bne	.L4
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_decoder
	ldr	r3, [r4, #152]
	ldrb	r3, [r3, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L5
	cmp	r0, #0
	beq	.L5
	ldr	r3, [r0]
	ldr	r2, [r3]
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L5
	mov	r3, r8
.L23:
	movs	r1, #64
	add	r0, sp, #8
	bl	name_generator_make_auto_datetime
	add	r1, sp, #8
	mov	r0, r5
	bl	furi_string_set_str
	ldr	r1, .L25
	ldr	r0, [r4, #44]
	bl	furi_string_set_str
	movs	r6, #1
.L7:
	mov	r0, r5
	bl	furi_string_get_cstr
	add	r8, r4, #52
	mov	r1, r0
	movs	r2, #64
	mov	r0, r8
	bl	strlcpy
	mov	r0, r9
	ldr	r1, .L25+4
	bl	text_input_set_header_text
	movs	r3, #64
	mov	r2, r4
	ldr	r1, .L25+8
	str	r3, [sp]
	mov	r0, r9
	mov	r3, r8
	str	r6, [sp, #4]
	bl	text_input_set_result_callback
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	ldr	r2, .L25+12
	ldr	r1, .L25+16
	bl	validator_is_file_alloc_init
	ldr	r1, .L25+20
	mov	r2, r0
	mov	r0, r9
	bl	text_input_set_validator
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r7
	bl	furi_string_free
	ldr	r0, [r4, #16]
	movs	r1, #3
	bl	view_dispatcher_switch_to_view
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L13:
	mov	r8, r6
	b	.L3
.L5:
	ldr	r2, .L25+24
	mov	r3, r8
	b	.L23
.L4:
	ldr	r0, [r4, #48]
	bl	furi_string_reset
	ldrd	r1, r0, [r4, #44]
	bl	furi_string_set
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	mov	r1, r7
	bl	path_extract_dirname
	ldr	r0, [r4, #44]
	mov	r1, r5
	movs	r2, #1
	bl	path_extract_filename
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cbnz	r0, .L8
.L10:
	movs	r6, #0
.L9:
	ldr	r0, [r4, #44]
	mov	r1, r7
	bl	furi_string_set
	b	.L7
.L8:
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cmp	r0, #2
	bne	.L10
	ldr	r3, [r4, #152]
	ldrb	r3, [r3, #16]	@ zero_extendqisi2
	cbz	r3, .L11
	ldr	r2, .L25+28
	mov	r3, r8
.L24:
	add	r0, sp, #8
	movs	r1, #64
	bl	name_generator_make_auto_datetime
	add	r1, sp, #8
	mov	r0, r5
	bl	furi_string_set_str
	b	.L9
.L11:
	ldr	r2, .L25+24
	mov	r3, r8
	b	.L24
.L26:
	.align	2
.L25:
	.word	.LC1
	.word	.LC3
	.word	subghz_scene_save_name_text_input_callback
	.word	.LC4
	.word	.LC5
	.word	validator_is_file_callback
	.word	.LC0
	.word	.LC2
	.size	subghz_scene_save_name_on_enter, .-subghz_scene_save_name_on_enter
	.section	.rodata.subghz_scene_save_name_on_event.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"/%s%s\000"
.LC7:
	.ascii	"No name file\000"
	.section	.text.subghz_scene_save_name_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_save_name_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_save_name_on_event, %function
subghz_scene_save_name_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r3, [sp]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r4, r0
	bne	.L28
	ldr	r1, .L50
	ldr	r0, [r0, #44]
	bl	furi_string_set_str
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	cbz	r3, .L29
.L32:
	ldr	r0, [r4, #12]
	movs	r1, #13
	bl	scene_manager_has_previous_scene
	cbnz	r0, .L33
	ldrd	r0, r1, [r4, #44]
	bl	furi_string_set
	b	.L33
.L29:
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cmp	r0, #0
	bne	.L32
.L33:
	ldr	r0, [r4, #12]
	bl	scene_manager_previous_scene
.L34:
	movs	r0, #1
	b	.L36
.L28:
	cbz	r3, .L35
.L37:
	movs	r0, #0
.L36:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L35:
	ldr	r3, [sp, #4]
	cmp	r3, #109
	bne	.L37
	ldrb	r3, [r0, #52]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L38
	add	r2, r0, #52
	ldr	r3, .L50+4
	ldr	r1, .L50+8
	ldr	r0, [r0, #44]
	bl	furi_string_cat_printf
	ldr	r0, [r4, #48]
	bl	subghz_path_is_file
	cbz	r0, .L39
	mov	r0, r4
	bl	subghz_rename_file
	cmp	r0, #0
	beq	.L37
.L42:
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cbnz	r0, .L40
	mov	r0, r4
	bl	subghz_file_name_clear
	b	.L43
.L39:
	ldrh	r1, [r4, #206]
	ldr	r0, [r4, #196]
	bl	subghz_history_get_raw_data
	mov	r5, r0
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	bl	subghz_save_protocol_to_file
	cmp	r0, #0
	bne	.L42
	b	.L34
.L40:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	mov	r5, r0
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	mov	r6, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_get_name
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	subghz_protocol_raw_gen_fff_data
	ldr	r0, [r4, #12]
	movs	r2, #0
	movs	r1, #11
	bl	scene_manager_set_scene_state
.L43:
	ldr	r0, [r4, #12]
	movs	r1, #20
	bl	scene_manager_next_scene
	ldr	r0, [r4, #12]
	movs	r1, #6
	bl	scene_manager_has_previous_scene
	cmp	r0, #0
	bne	.L34
	ldr	r0, [r4, #12]
	movs	r1, #12
	bl	scene_manager_has_previous_scene
	cmp	r0, #0
	bne	.L34
	movs	r0, #1
	bl	dolphin_deed
	b	.L34
.L38:
	ldr	r1, .L50+12
	ldr	r0, [r0, #160]
	bl	furi_string_set_str
	ldr	r0, [r4, #12]
	movs	r1, #22
	bl	scene_manager_next_scene
	b	.L34
.L51:
	.align	2
.L50:
	.word	.LC1
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	subghz_scene_save_name_on_event, .-subghz_scene_save_name_on_event
	.section	.text.subghz_scene_save_name_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_save_name_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_save_name_on_exit, %function
subghz_scene_save_name_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #28]
	bl	text_input_get_validator_callback_context
	movs	r2, #0
	mov	r5, r0
	mov	r1, r2
	ldr	r0, [r4, #28]
	bl	text_input_set_validator
	mov	r0, r5
	bl	validator_is_file_free
	ldr	r0, [r4, #28]
	pop	{r3, r4, r5, lr}
	b	text_input_reset
	.size	subghz_scene_save_name_on_exit, .-subghz_scene_save_name_on_exit
