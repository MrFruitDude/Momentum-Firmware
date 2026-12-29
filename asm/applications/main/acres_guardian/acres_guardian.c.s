@ Main firmware build of applications/main/acres_guardian/acres_guardian.c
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
	.file	"acres_guardian.c"
	.text
	.section	.text.ag_tool_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_tool_input, %function
ag_tool_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r3, [r0, #4]
	cmp	r3, #516
	itte	eq
	moveq	r0, #1
	strbeq	r0, [r1, #49]
	movne	r0, #0
	bx	lr
	.size	ag_tool_input, .-ag_tool_input
	.section	.text.ag_tool_previous,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_tool_previous, %function
ag_tool_previous:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #50]	@ zero_extendqisi2
	sub	r3, r0, #8
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
	.size	ag_tool_previous, .-ag_tool_previous
	.section	.text.ag_to_menu,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_to_menu, %function
ag_to_menu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	ag_to_menu, .-ag_to_menu
	.section	.text.ag_exit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_exit, %function
ag_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #-1
	bx	lr
	.size	ag_exit, .-ag_exit
	.section	.text.ag_navigation,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_navigation, %function
ag_navigation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	ag_navigation, .-ag_navigation
	.section	.text.ag_start_tool,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_start_tool, %function
ag_start_tool:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #50]
	ldr	r0, [r0, #4]
	movs	r1, #2
	b	view_dispatcher_switch_to_view
	.size	ag_start_tool, .-ag_start_tool
	.section	.text.ag_wifi_menu_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_wifi_menu_callback, %function
ag_wifi_menu_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #51]
	movs	r1, #8
	b	ag_start_tool
	.size	ag_wifi_menu_callback, .-ag_wifi_menu_callback
	.section	.text.ag_confirm_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_confirm_callback, %function
ag_confirm_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	cmp	r0, #2
	movw	r1, #1001
	ldr	r0, [r3, #4]
	it	eq
	moveq	r1, #1000
	b	view_dispatcher_send_custom_event
	.size	ag_confirm_callback, .-ag_confirm_callback
	.section	.text.ag_tool_exit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_tool_exit, %function
ag_tool_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r5, #0
	movs	r3, #1
	mov	r4, r0
	strb	r5, [r0, #60]
	strb	r3, [r0, #48]
	ldr	r0, [r0, #44]
	cbz	r0, .L13
	bl	furi_thread_join
	ldr	r0, [r4, #44]
	bl	furi_thread_free
	str	r5, [r4, #44]
.L13:
	pop	{r3, r4, r5, pc}
	.size	ag_tool_exit, .-ag_tool_exit
	.section	.rodata.ag_tool_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Starting...\000"
.LC1:
	.ascii	"AgWorker\000"
	.section	.text.ag_tool_enter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_tool_enter, %function
ag_tool_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r6, #0
	movs	r7, #1
	mov	r4, r0
	strb	r6, [r0, #48]
	str	r6, [r0, #64]
	strb	r6, [r0, #49]
	strb	r7, [r0, #60]
	ldr	r0, [r0, #16]
	bl	view_get_model
	mov	r1, r6
	mov	r5, r0
	mov	r2, #776
	bl	memset
	ldrb	r3, [r4, #50]	@ zero_extendqisi2
	strb	r3, [r5]
	ldrb	r3, [r4, #51]	@ zero_extendqisi2
	strb	r3, [r5, #1]
	movs	r3, #129
	strb	r3, [r5, #75]
	movw	r3, #65409
	strh	r3, [r5, #88]	@ movhi
	ldr	r0, .L19
	bl	ag_translate
	movs	r2, #42
	mov	r1, r0
	add	r0, r5, #9
	bl	strlcpy
	ldr	r0, [r4, #16]
	mov	r1, r7
	bl	view_commit_model
	mov	r3, r4
	ldr	r2, .L19+4
	ldr	r0, .L19+8
	mov	r1, #4096
	bl	furi_thread_alloc_ex
	str	r0, [r4, #44]
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_thread_start
.L20:
	.align	2
.L19:
	.word	.LC0
	.word	ag_worker
	.word	.LC1
	.size	ag_tool_enter, .-ag_tool_enter
	.section	.text.ag_show_text,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_show_text, %function
ag_show_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	mov	r5, r1
	bl	text_box_reset
	ldr	r0, [r4, #20]
	movs	r1, #0
	bl	text_box_set_font
	ldr	r0, [r4, #40]
	ldr	r6, [r4, #20]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	text_box_set_text
	ldr	r0, [r4, #20]
	mov	r1, r5
	bl	text_box_set_focus
	ldr	r0, [r4, #4]
	movs	r1, #3
	pop	{r4, r5, r6, lr}
	b	view_dispatcher_switch_to_view
	.size	ag_show_text, .-ag_show_text
	.section	.rodata.ag_build_menus.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"ACRES Guardian\000"
.LC3:
	.ascii	"Boards on the GPIO\000"
	.section	.text.ag_build_menus,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_build_menus, %function
ag_build_menus:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	sub	sp, sp, #20
	ldr	r0, [r0, #8]
	ldr	r5, .L27
	ldr	r8, .L27+24
	bl	submenu_reset
	ldr	r1, .L27+4
	ldr	r0, [r4, #8]
	bl	submenu_set_header
	movs	r6, #0
.L23:
	ldr	r0, [r5]
	ldr	r7, [r4, #8]
	bl	ag_translate
	str	r4, [sp]
	ldr	r2, [r5, #4]
	mov	r1, r0
	mov	r3, r8
	mov	r0, r7
	adds	r6, r6, #1
	bl	submenu_add_item
	cmp	r6, #18
	add	r5, r5, #8
	bne	.L23
	ldr	r0, [r4, #12]
	ldr	r7, .L27+8
	ldr	r6, .L27+12
	bl	submenu_reset
	ldr	r0, .L27+16
	ldr	r5, [r4, #12]
	bl	ag_translate
	mov	r1, r0
	mov	r0, r5
	bl	submenu_set_header
	ldr	r3, .L27+20
	ldr	r3, [r3]
	str	r3, [sp, #12]
	movs	r5, #0
.L24:
	ldr	r3, [sp, #12]
	cmp	r3, r5
	bhi	.L25
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L25:
	movs	r3, #20
	muls	r3, r5, r3
	ldr	r9, [r4, #12]
	ldr	r0, [r7, r3]
	bl	ag_translate
	mov	r2, r5
	mov	r1, r0
	str	r4, [sp]
	mov	r3, r6
	mov	r0, r9
	bl	submenu_add_item
	adds	r5, r5, #1
	b	.L24
.L28:
	.align	2
.L27:
	.word	ag_menu_items
	.word	.LC2
	.word	ag_wifi_commands
	.word	ag_wifi_menu_callback
	.word	.LC3
	.word	ag_wifi_command_count
	.word	ag_menu_callback
	.size	ag_build_menus, .-ag_build_menus
	.section	.rodata.ag_dialog_texts.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Clear findings log?\000"
.LC5:
	.ascii	"This deletes the saved\012list of findings.\000"
.LC6:
	.ascii	"Keep\000"
.LC7:
	.ascii	"Clear\000"
	.section	.text.ag_dialog_texts,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_dialog_texts, %function
ag_dialog_texts:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r6, [r0, #24]
	mov	r4, r0
	ldr	r0, .L30
	bl	ag_translate
	movs	r5, #4
	mov	r1, r0
	strd	r5, r5, [sp]
	movs	r3, #10
	movs	r2, #64
	mov	r0, r6
	bl	dialog_ex_set_header
	ldr	r0, .L30+4
	ldr	r6, [r4, #24]
	bl	ag_translate
	movs	r3, #32
	movs	r2, #64
	mov	r1, r0
	strd	r5, r5, [sp]
	mov	r0, r6
	bl	dialog_ex_set_text
	ldr	r0, .L30+8
	ldr	r5, [r4, #24]
	bl	ag_translate
	mov	r1, r0
	mov	r0, r5
	bl	dialog_ex_set_left_button_text
	ldr	r0, .L30+12
	ldr	r4, [r4, #24]
	bl	ag_translate
	mov	r1, r0
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	dialog_ex_set_right_button_text
.L31:
	.align	2
.L30:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	ag_dialog_texts, .-ag_dialog_texts
	.section	.rodata.ag_settings_build.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Language\000"
.LC9:
	.ascii	"Region\000"
.LC10:
	.ascii	"Alerts\000"
	.section	.text.ag_settings_build,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_settings_build, %function
ag_settings_build:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #28]
	ldr	r6, .L33
	bl	variable_item_list_reset
	ldr	r0, .L33+4
	ldr	r5, [r4, #28]
	bl	ag_translate
	ldr	r3, .L33+8
	str	r4, [sp]
	movs	r2, #4
	mov	r1, r0
	mov	r0, r5
	bl	variable_item_list_add
	ldrb	r1, [r6]	@ zero_extendqisi2
	mov	r5, r0
	bl	variable_item_set_current_value_index
	ldrb	r0, [r6]	@ zero_extendqisi2
	ldr	r6, .L33+12
	bl	ag_lang_name
	mov	r1, r0
	mov	r0, r5
	bl	variable_item_set_current_value_text
	ldr	r0, .L33+16
	ldr	r5, [r4, #28]
	bl	ag_translate
	ldr	r3, .L33+20
	str	r4, [sp]
	movs	r2, #2
	mov	r1, r0
	mov	r0, r5
	bl	variable_item_list_add
	ldrb	r1, [r6]	@ zero_extendqisi2
	mov	r5, r0
	bl	variable_item_set_current_value_index
	ldrb	r0, [r6]	@ zero_extendqisi2
	bl	ag_region_name
	mov	r1, r0
	mov	r0, r5
	bl	variable_item_set_current_value_text
	ldr	r0, .L33+24
	ldr	r5, [r4, #28]
	bl	ag_translate
	ldr	r3, .L33+28
	str	r4, [sp]
	movs	r2, #3
	mov	r1, r0
	mov	r0, r5
	bl	variable_item_list_add
	ldr	r5, .L33+32
	ldrb	r1, [r5]	@ zero_extendqisi2
	mov	r4, r0
	bl	variable_item_set_current_value_index
	ldrb	r0, [r5]	@ zero_extendqisi2
	bl	ag_alerts_name
	mov	r1, r0
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	variable_item_set_current_value_text
.L34:
	.align	2
.L33:
	.word	ag_lang
	.word	.LC8
	.word	ag_set_lang
	.word	ag_region
	.word	.LC9
	.word	ag_set_region
	.word	.LC10
	.word	ag_set_alerts
	.word	ag_alerts_mode
	.size	ag_settings_build, .-ag_settings_build
	.section	.rodata.ag_custom_event.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"/data/findings.log\000"
.LC12:
	.ascii	"Could not clear the log.\012Check the SD card.\000"
	.section	.text.ag_custom_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_custom_event, %function
ag_custom_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movw	r3, #1001
	cmp	r1, r3
	mov	r4, r0
	beq	.L42
	movw	r3, #1002
	cmp	r1, r3
	beq	.L37
	cmp	r1, #1000
	bne	.L43
	ldr	r1, .L44
	ldr	r0, [r0, #36]
	bl	storage_simply_remove
	mov	r5, r0
	cbnz	r0, .L39
	ldr	r1, .L44+4
	ldr	r0, [r4, #40]
	bl	furi_string_set_str
	mov	r1, r5
	mov	r0, r4
	bl	ag_show_text
.L40:
	movs	r0, #1
.L38:
	pop	{r3, r4, r5, pc}
.L39:
	ldr	r5, .L44+8
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbnz	r3, .L41
	ldr	r1, .L44+12
	ldr	r0, [r4, #32]
	bl	notification_message
.L41:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L42
	ldr	r1, .L44+16
	ldr	r0, [r4, #32]
	bl	notification_message
.L42:
	ldr	r0, [r4, #4]
	movs	r1, #0
	bl	view_dispatcher_switch_to_view
	b	.L40
.L37:
	bl	ag_settings_build
	ldr	r0, [r4, #28]
	movs	r1, #0
	bl	variable_item_list_set_selected_item
	b	.L40
.L43:
	movs	r0, #0
	b	.L38
.L45:
	.align	2
.L44:
	.word	.LC11
	.word	.LC12
	.word	ag_alerts_mode
	.word	sequence_success
	.word	sequence_blink_green_100
	.size	ag_custom_event, .-ag_custom_event
	.section	.text.ag_set_alerts,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_set_alerts, %function
ag_set_alerts:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r5
	bl	variable_item_get_current_value_index
	ldr	r6, .L48
	strb	r0, [r6]
	ldr	r0, [r4, #36]
	bl	ag_settings_save
	ldrb	r0, [r6]	@ zero_extendqisi2
	bl	ag_alerts_name
	mov	r1, r0
	mov	r0, r5
	bl	variable_item_set_current_value_text
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbnz	r3, .L46
	ldr	r0, [r4, #32]
	ldr	r1, .L48+4
	pop	{r4, r5, r6, lr}
	b	notification_message
.L46:
	pop	{r4, r5, r6, pc}
.L49:
	.align	2
.L48:
	.word	ag_alerts_mode
	.word	sequence_single_vibro
	.size	ag_set_alerts, .-ag_set_alerts
	.section	.text.ag_set_region,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_set_region, %function
ag_set_region:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bl	variable_item_get_context
	mov	r5, r0
	mov	r0, r4
	bl	variable_item_get_current_value_index
	ldr	r6, .L51
	strb	r0, [r6]
	bl	ag_region_apply
	ldr	r0, [r5, #36]
	bl	ag_settings_save
	ldrb	r0, [r6]	@ zero_extendqisi2
	bl	ag_region_name
	mov	r1, r0
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	variable_item_set_current_value_text
.L52:
	.align	2
.L51:
	.word	ag_region
	.size	ag_set_region, .-ag_set_region
	.section	.text.ag_set_lang,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_set_lang, %function
ag_set_lang:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r5
	bl	variable_item_get_current_value_index
	bl	ag_select_language
	ldr	r0, [r4, #36]
	bl	ag_settings_save
	mov	r0, r4
	bl	ag_build_menus
	mov	r0, r4
	bl	ag_dialog_texts
	ldr	r0, [r4, #4]
	movw	r1, #1002
	pop	{r3, r4, r5, lr}
	b	view_dispatcher_send_custom_event
	.size	ag_set_lang, .-ag_set_lang
	.section	.rodata.ag_show_log.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"(older lines on SD card)\012\000"
.LC14:
	.ascii	"No findings yet.\012\012Run a tool and anything it\012"
	.ascii	"notices is saved here.\012\000"
	.section	.text.ag_show_log,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_show_log, %function
ag_show_log:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #72
	ldr	r0, [r0, #40]
	bl	furi_string_reset
	ldr	r0, [r5, #36]
	bl	storage_file_alloc
	movs	r3, #1
	ldr	r1, .L61
	mov	r2, r3
	mov	r4, r0
	bl	storage_file_open
	mov	r7, r0
	mov	r0, r4
	cbnz	r7, .L55
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
.L56:
	ldr	r0, .L61+4
	ldr	r4, [r5, #40]
	bl	ag_translate
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_set_str
	movs	r6, #0
	b	.L60
.L55:
	bl	storage_file_size
	movw	r3, #2401
	cmp	r0, r3
	sbcs	r1, r1, #0
	bcc	.L57
	sub	r1, r0, #2400
	movs	r2, #1
	mov	r0, r4
	bl	storage_file_seek
	ldr	r0, .L61+8
	ldr	r6, [r5, #40]
	bl	ag_translate
	mov	r1, r0
	mov	r0, r6
	bl	furi_string_cat_str
.L57:
	movs	r6, #0
	mov	r8, r6
.L58:
	movs	r2, #64
	add	r1, sp, #4
	mov	r0, r4
	bl	storage_file_read
	cbnz	r0, .L59
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	cmp	r6, #0
	beq	.L56
.L60:
	mov	r1, r6
	mov	r0, r5
	add	sp, sp, #72
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	ag_show_text
.L59:
	add	r3, r0, #72
	add	r3, sp, r3
	ldr	r0, [r5, #40]
	strb	r8, [r3, #-68]
	add	r1, sp, #4
	bl	furi_string_cat_str
	mov	r6, r7
	b	.L58
.L62:
	.align	2
.L61:
	.word	.LC11
	.word	.LC14
	.word	.LC13
	.size	ag_show_log, .-ag_show_log
	.section	.rodata.ag_menu_callback.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"\012\000"
	.section	.text.ag_menu_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_menu_callback, %function
ag_menu_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cmp	r1, #17
	bhi	.L63
	tbb	[pc, r1]
.L66:
	.byte	(.L83-.L66)/2
	.byte	(.L82-.L66)/2
	.byte	(.L81-.L66)/2
	.byte	(.L80-.L66)/2
	.byte	(.L79-.L66)/2
	.byte	(.L78-.L66)/2
	.byte	(.L77-.L66)/2
	.byte	(.L76-.L66)/2
	.byte	(.L75-.L66)/2
	.byte	(.L74-.L66)/2
	.byte	(.L73-.L66)/2
	.byte	(.L72-.L66)/2
	.byte	(.L71-.L66)/2
	.byte	(.L70-.L66)/2
	.byte	(.L69-.L66)/2
	.byte	(.L68-.L66)/2
	.byte	(.L67-.L66)/2
	.byte	(.L65-.L66)/2
	.p2align 1
.L83:
	movs	r1, #1
.L88:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	ag_start_tool
.L82:
	movs	r1, #2
	b	.L88
.L81:
	movs	r1, #3
	b	.L88
.L80:
	movs	r1, #4
	b	.L88
.L79:
	movs	r1, #5
	b	.L88
.L78:
	movs	r1, #6
	b	.L88
.L77:
	movs	r1, #7
	b	.L88
.L76:
	movs	r1, #1
.L89:
	ldr	r0, [r4, #4]
	pop	{r3, r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L75:
	movs	r1, #9
	b	.L88
.L70:
	movs	r1, #10
	b	.L88
.L69:
	movs	r1, #11
	b	.L88
.L68:
	movs	r1, #12
	b	.L88
.L67:
	movs	r1, #13
	b	.L88
.L74:
	pop	{r3, r4, r5, lr}
	b	ag_show_log
.L73:
	movs	r1, #4
	b	.L89
.L72:
	ldr	r0, [r0, #40]
	bl	ag_read_help
.L84:
	mov	r0, r4
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	ag_show_text
.L65:
	movs	r1, #5
	b	.L89
.L71:
	ldr	r1, .L90
	ldr	r0, [r0, #40]
	bl	furi_string_set_str
	bl	ag_about_extra_lang
	mov	r5, r0
	cmp	r0, #0
	beq	.L84
	ldr	r0, [r4, #40]
	ldr	r1, .L90+4
	bl	furi_string_cat_str
	ldr	r0, [r4, #40]
	mov	r1, r5
	bl	furi_string_cat_str
	b	.L84
.L63:
	pop	{r3, r4, r5, pc}
.L91:
	.align	2
.L90:
	.word	ag_about_text
	.word	.LC15
	.size	ag_menu_callback, .-ag_menu_callback
	.section	.text.ag_tick,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_tick, %function
ag_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #60]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L92
	ldr	r0, [r0, #16]
	bl	view_get_model
	ldr	r3, [r0, #4]
	adds	r3, r3, #1
	str	r3, [r0, #4]
	movs	r1, #1
	ldr	r0, [r4, #16]
	pop	{r4, lr}
	b	view_commit_model
.L92:
	pop	{r4, pc}
	.size	ag_tick, .-ag_tick
	.section	.text.ag_draw_line,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_draw_line, %function
ag_draw_line:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	ldrd	r4, r9, [sp, #48]
	mov	r6, r1
	mov	r1, r4
	mov	r8, r3
	mov	r5, r0
	mov	r7, r2
	bl	canvas_string_width
	cmp	r0, r8
	bhi	.L95
	mov	r3, r4
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_draw_str
.L95:
	mov	r0, r4
	bl	furi_string_alloc_set_str
	movs	r3, #0
	str	r3, [sp, #8]
	lsr	r3, r9, #2
	strd	r0, r3, [sp]
	mov	r4, r0
	mov	r3, r8
	mov	r0, r5
	mov	r2, r7
	mov	r1, r6
	bl	elements_scrollable_text_line
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	furi_string_free
	.size	ag_draw_line, .-ag_draw_line
	.section	.text.ag_draw_lines,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_draw_lines, %function
ag_draw_lines:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r1
	movs	r1, #1
	mov	r7, r2
	mov	r8, r0
	bl	canvas_set_font
	ldrb	r4, [r5, #300]	@ zero_extendqisi2
	rsb	r3, r7, #52
	movs	r2, #9
	udiv	r3, r3, r2
	uxtb	r3, r3
	cmp	r4, r3
	itte	hi
	subhi	r4, r4, r3
	uxtbhi	r4, r4
	movls	r4, #0
	movs	r6, #0
	adds	r7, r7, #8
	mov	r9, #9
	mov	r10, #42
.L98:
	ldrb	r2, [r5, #300]	@ zero_extendqisi2
	adds	r3, r6, r4
	uxtb	r3, r3
	cmp	r2, r3
	bhi	.L99
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L99:
	mla	r3, r10, r3, r5
	ldr	r2, [r5, #4]
	str	r2, [sp, #4]
	adds	r3, r3, #90
	str	r3, [sp]
	mla	r2, r9, r6, r7
	movs	r3, #127
	movs	r1, #1
	mov	r0, r8
	adds	r6, r6, #1
	bl	ag_draw_line
	uxtb	r6, r6
	b	.L98
	.size	ag_draw_lines, .-ag_draw_lines
	.section	.rodata.ag_tool_draw.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"OK\000"
.LC17:
	.ascii	"Quick Sweep\000"
.LC18:
	.ascii	"Bug Sweep\000"
.LC19:
	.ascii	"Sub-GHz Monitor\000"
.LC20:
	.ascii	"NFC Reader Detect\000"
.LC21:
	.ascii	"125kHz Reader Detect\000"
.LC22:
	.ascii	"Check My NFC Card\000"
.LC23:
	.ascii	"IR Watch\000"
.LC24:
	.ascii	"GPIO & 5V Power\000"
.LC25:
	.ascii	"Sentry Mode\000"
.LC26:
	.ascii	"Car Check\000"
.LC27:
	.ascii	"Sleeve Test\000"
.LC28:
	.ascii	"Spectrum\000"
.LC29:
	.ascii	"!\000"
.LC30:
	.ascii	"*\000"
.LC31:
	.ascii	"ALERT\000"
.LC32:
	.ascii	"SEEN\000"
.LC33:
	.ascii	"POSSIBLE JAMMING\000"
.LC34:
	.ascii	"%lu.%02lu MHz %d dBm\000"
.LC35:
	.ascii	"READER FIELD!\000"
.LC36:
	.ascii	"No reader field\000"
.LC37:
	.ascii	"Seen %lu times  %lu Hz\000"
.LC38:
	.ascii	"Seen %lu times\000"
.LC39:
	.ascii	"Cards checked: %lu\000"
.LC40:
	.ascii	"Seen: %lu\000"
.LC41:
	.ascii	"Found %lu  closest %d dBm\000"
.LC42:
	.ascii	"Found %lu\000"
.LC43:
	.ascii	"5V pin: ON (OK to turn off)\000"
.LC44:
	.ascii	"5V pin: off (OK to turn on)\000"
.LC45:
	.ascii	"checking...\000"
.LC46:
	.ascii	"%lu.%lu MHz\000"
.LC47:
	.ascii	"RIGHT HERE\000"
.LC48:
	.ascii	"close\000"
.LC49:
	.ascii	"nearby\000"
.LC50:
	.ascii	"far\000"
.LC51:
	.ascii	"%d dBm  %s\000"
.LC52:
	.ascii	"Pass %u  New: %u\000"
.LC53:
	.ascii	"Pass %u  %u steps 300-928\000"
.LC54:
	.ascii	"Listening on every band.\000"
.LC55:
	.ascii	"Walk the room slowly.\000"
.LC56:
	.ascii	"No always-on signals.\000"
.LC57:
	.ascii	"Bugs that send nonstop\000"
.LC58:
	.ascii	"would show up here.\000"
.LC59:
	.ascii	"usual\000"
.LC60:
	.ascii	"yours\000"
.LC61:
	.ascii	"here\000"
.LC62:
	.ascii	"near\000"
.LC63:
	.ascii	"%lu.%lu %d %s\000"
.LC64:
	.ascii	"%lu.%lu MHz %d %s\000"
.LC65:
	.ascii	"Bursts: %lu\000"
.LC66:
	.ascii	"Tests: %lu\000"
.LC67:
	.ascii	"Ext radio  OK=reset peaks\000"
.LC68:
	.ascii	"300MHz .. 925MHz  OK=reset\000"
.LC69:
	.ascii	"Cameras? Use phone Sweep\000"
	.section	.text.ag_tool_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_tool_draw, %function
ag_tool_draw:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	sub	sp, sp, #76
	mov	r4, r0
	bl	canvas_clear
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L102
	ldr	r0, .L281
.L265:
	bl	ag_translate
	mov	r7, r0
.L103:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	mov	r1, r7
	mov	r0, r4
	bl	canvas_string_width
	movs	r1, #0
	adds	r6, r0, #4
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r2, [r5]	@ zero_extendqisi2
	uxth	r6, r6
	subs	r2, r2, #1
	rsb	r8, r6, #124
	cmp	r2, #12
	bhi	.L104
	tbb	[pc, r2]
.L106:
	.byte	(.L118-.L106)/2
	.byte	(.L211-.L106)/2
	.byte	(.L116-.L106)/2
	.byte	(.L115-.L106)/2
	.byte	(.L114-.L106)/2
	.byte	(.L113-.L106)/2
	.byte	(.L112-.L106)/2
	.byte	(.L111-.L106)/2
	.byte	(.L110-.L106)/2
	.byte	(.L109-.L106)/2
	.byte	(.L108-.L106)/2
	.byte	(.L107-.L106)/2
	.byte	(.L105-.L106)/2
	.p2align 1
.L102:
	bne	.L210
	ldr	r0, .L281+4
	b	.L265
.L210:
	ldr	r7, .L281+8
	b	.L103
.L118:
	ldr	r0, .L281+12
.L117:
	bl	ag_translate
	ldr	r3, [r5, #4]
	movs	r2, #9
	strd	r0, r3, [sp]
	movs	r1, #1
	mov	r3, r8
	mov	r0, r4
	bl	ag_draw_line
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cmp	r3, #1
	rsb	r1, r6, #127
	bls	.L119
	ldr	r3, [r5, #4]
	lsls	r3, r3, #30
	bpl	.L119
	movs	r3, #11
	mov	ip, #2
	strd	r3, ip, [sp]
	mov	r0, r4
	mov	r3, r6
	movs	r2, #0
	bl	canvas_draw_rbox
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L120:
	mov	r3, r7
	movs	r2, #9
	rsb	r1, r6, #129
	mov	r0, r4
	bl	canvas_draw_str
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r2, #12
	movs	r3, #127
	str	r2, [sp]
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_line
	ldrb	r3, [r5]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #12
	bhi	.L121
	tbh	[pc, r3, lsl #1]
.L123:
	.2byte	(.L131-.L123)/2
	.2byte	(.L125-.L123)/2
	.2byte	(.L130-.L123)/2
	.2byte	(.L129-.L123)/2
	.2byte	(.L129-.L123)/2
	.2byte	(.L128-.L123)/2
	.2byte	(.L128-.L123)/2
	.2byte	(.L127-.L123)/2
	.2byte	(.L126-.L123)/2
	.2byte	(.L125-.L123)/2
	.2byte	(.L124-.L123)/2
	.2byte	(.L124-.L123)/2
	.2byte	(.L122-.L123)/2
	.p2align 1
.L116:
	ldr	r0, .L281+16
	b	.L117
.L115:
	ldr	r0, .L281+20
	b	.L117
.L114:
	ldr	r0, .L281+24
	b	.L117
.L113:
	ldr	r0, .L281+28
	b	.L117
.L112:
	ldr	r0, .L281+32
	b	.L117
.L111:
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
	movs	r3, #20
	muls	r2, r3, r2
	ldr	r3, .L281+36
	ldr	r0, [r3, r2]
	b	.L117
.L110:
	ldr	r0, .L281+40
	b	.L117
.L109:
	ldr	r0, .L281+44
	b	.L117
.L108:
	ldr	r0, .L281+48
	b	.L117
.L107:
	ldr	r0, .L281+52
	b	.L117
.L105:
	ldr	r0, .L281+56
	b	.L117
.L104:
	ldr	r0, .L281+60
	b	.L117
.L211:
	ldr	r0, .L281+64
	b	.L117
.L119:
	movs	r3, #11
	movs	r0, #2
	strd	r3, r0, [sp]
	movs	r2, #0
	mov	r3, r6
	mov	r0, r4
	bl	canvas_draw_rframe
	b	.L120
.L130:
	add	r10, r5, #50
	mov	r8, #0
	mov	fp, #38
	movw	r9, #2729
.L144:
	ldrsb	r2, [r10, #1]!
	ldrsb	r6, [r10, #12]
	adds	r2, r2, #100
	mul	r2, fp, r2
	adds	r6, r6, #100
	cmn	r2, #69
	mul	r6, fp, r6
	bge	.L132
	cmn	r6, #69
	blt	.L139
	cmp	r8, #7
	mov	r7, #10
	ite	ls
	movls	r3, #0
	movhi	r3, #1
	mul	r7, r7, r8
	add	r7, r7, r3, lsl #1
	cmp	r6, r9
	add	r1, r7, #2
	bgt	.L224
	movs	r3, #70
	sdiv	r6, r6, r3
.L143:
	cmp	r6, #0
	bne	.L141
	b	.L139
.L132:
	cmp	r2, r9
	ble	.L135
	cmp	r8, #7
	mov	r7, #10
	ite	ls
	movls	r3, #0
	movhi	r3, #1
	mul	r7, r7, r8
	add	r7, r7, r3, lsl #1
	cmn	r6, #69
	add	r1, r7, #2
	blt	.L212
	cmp	r6, r9
	bgt	.L223
	movs	r2, #38
	movs	r3, #70
	sdiv	r6, r6, r3
.L142:
	str	r2, [sp]
	movs	r3, #8
	rsb	r2, r2, #52
	mov	r0, r4
	str	r1, [sp, #20]
	bl	canvas_draw_box
	ldr	r1, [sp, #20]
	b	.L143
.L135:
	cmp	r8, #7
	mov	r7, #10
	ite	ls
	movls	r1, #0
	movhi	r1, #1
	mul	r7, r7, r8
	add	r7, r7, r1, lsl #1
	cmn	r6, #69
	mov	r3, #70
	add	r1, r7, #2
	sdiv	r2, r2, r3
	bge	.L138
	cbz	r2, .L139
.L136:
	str	r2, [sp]
	movs	r3, #8
	rsb	r2, r2, #52
	mov	r0, r4
	bl	canvas_draw_box
.L139:
	add	r8, r8, #1
	cmp	r8, #12
	bne	.L144
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5, #78]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L145
	movs	r3, #11
	movs	r2, #2
	strd	r3, r2, [sp]
	movs	r1, #14
	movs	r3, #100
	movs	r2, #15
	mov	r0, r4
	bl	canvas_draw_rbox
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	ldr	r0, .L281+68
	bl	ag_translate
	movs	r3, #4
	str	r0, [sp, #4]
	movs	r1, #64
	mov	r0, r4
	str	r3, [sp]
	movs	r2, #21
	bl	canvas_draw_str_aligned
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
.L121:
	ldrb	r1, [r5]	@ zero_extendqisi2
	cmp	r1, #3
	bne	.L199
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	movs	r2, #53
	movs	r3, #127
	str	r2, [sp]
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_line
	ldrb	r3, [r5, #77]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L200
	ldr	r0, .L281+72
.L279:
	bl	ag_translate
	mov	r3, r0
.L206:
	movs	r2, #63
	movs	r1, #1
	mov	r0, r4
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_str
.L212:
	movs	r2, #38
	b	.L136
.L138:
	cmp	r6, r9
	ble	.L140
	cmp	r2, #0
	beq	.L224
.L207:
	str	r2, [sp]
	movs	r3, #8
	rsb	r2, r2, #52
	mov	r0, r4
	str	r1, [sp, #20]
	bl	canvas_draw_box
	ldr	r1, [sp, #20]
	movs	r6, #38
.L141:
	rsb	r2, r6, #52
	str	r2, [sp]
	add	r3, r7, #9
	mov	r0, r4
	bl	canvas_draw_line
	b	.L139
.L282:
	.align	2
.L281:
	.word	.LC31
	.word	.LC32
	.word	.LC16
	.word	.LC17
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	ag_wifi_commands
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC2
	.word	.LC18
	.word	.LC33
	.word	.LC67
.L223:
	movs	r2, #38
	b	.L207
.L140:
	sdiv	r6, r6, r3
	cmp	r2, #0
	beq	.L143
	b	.L142
.L224:
	movs	r6, #38
	b	.L141
.L145:
	ldrsb	r0, [r5, #75]
	cmn	r0, #126
	blt	.L121
	ldrb	r2, [r5, #76]	@ zero_extendqisi2
	ldr	r3, .L283
	ldr	r1, .L283+4
	ldr	r2, [r3, r2, lsl #2]
	str	r0, [sp, #4]
	add	r6, sp, #32
	udiv	r3, r2, r1
	mov	r0, r6
	mls	r2, r1, r3, r2
	movw	r1, #10000
	udiv	r2, r2, r1
	movs	r1, #40
	str	r2, [sp]
	ldr	r2, .L283+8
	bl	snprintf
	movs	r3, #3
	str	r3, [sp]
	str	r6, [sp, #4]
	movs	r3, #1
	movs	r2, #20
	movs	r1, #126
.L275:
	mov	r0, r4
	bl	canvas_draw_str_aligned
	b	.L121
.L129:
	ldrb	r1, [r5, #79]	@ zero_extendqisi2
	movs	r3, #18
	movs	r2, #3
	strd	r3, r2, [sp]
	movs	r3, #116
	movs	r2, #16
	cmp	r1, #0
	beq	.L147
	movs	r1, #6
	mov	r0, r4
	bl	canvas_draw_rbox
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, .L283+12
	bl	ag_translate
	movs	r3, #4
	str	r0, [sp, #4]
	movs	r1, #64
	mov	r0, r4
	str	r3, [sp]
	movs	r2, #25
	bl	canvas_draw_str_aligned
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
.L148:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L149
	ldr	r3, [r5, #80]
	cbz	r3, .L149
	ldr	r0, .L283+16
	bl	ag_translate
	ldr	r3, [r5, #80]
	str	r3, [sp]
	mov	r2, r0
	ldr	r3, [r5, #84]
	movs	r1, #40
	add	r0, sp, #32
	bl	snprintf
.L150:
	add	r3, sp, #32
	movs	r2, #45
	movs	r1, #4
.L276:
	mov	r0, r4
	bl	canvas_draw_str
	b	.L121
.L147:
	mov	r0, r4
	movs	r1, #6
	bl	canvas_draw_rframe
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, .L283+20
	bl	ag_translate
	movs	r3, #4
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #25
	movs	r1, #64
	mov	r0, r4
	bl	canvas_draw_str_aligned
	b	.L148
.L149:
	ldr	r0, .L283+24
	bl	ag_translate
	ldr	r3, [r5, #84]
	mov	r2, r0
	movs	r1, #40
	add	r0, sp, #32
	bl	snprintf
	b	.L150
.L128:
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #6
	ite	eq
	ldreq	r0, .L283+28
	ldrne	r0, .L283+32
.L274:
	bl	ag_translate
	movs	r1, #32
	mov	r2, r0
	ldr	r3, [r5, #84]
	add	r0, sp, r1
	b	.L280
.L127:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5, #301]	@ zero_extendqisi2
	cbz	r3, .L153
	ldrsh	r3, [r5, #88]
	adds	r3, r3, #126
	blt	.L154
	ldr	r3, [r5, #84]
	cbz	r3, .L154
	ldr	r0, .L283+36
	bl	ag_translate
	ldrsh	r3, [r5, #88]
	str	r3, [sp]
	mov	r2, r0
	ldr	r3, [r5, #84]
	movs	r1, #40
	add	r0, sp, #32
	bl	snprintf
.L155:
	movs	r2, #21
	add	r3, sp, #32
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_str
	movs	r2, #22
.L278:
	mov	r1, r5
	mov	r0, r4
	bl	ag_draw_lines
	b	.L121
.L154:
	ldr	r0, .L283+40
	bl	ag_translate
	ldr	r3, [r5, #84]
	mov	r2, r0
	movs	r1, #40
	add	r0, sp, #32
.L280:
	bl	snprintf
	b	.L155
.L153:
	movs	r2, #13
	b	.L278
.L126:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r7, .L283+44
	movs	r6, #0
	mov	r8, #10
.L159:
	lsls	r1, r6, #4
	ldr	r3, [r7], #4
	add	r9, r1, #2
	movs	r2, #22
	adds	r1, r1, #3
	mov	r0, r4
	bl	canvas_draw_str
	ldrb	r3, [r5, #302]	@ zero_extendqisi2
	str	r8, [sp]
	asrs	r3, r3, r6
	tst	r3, #1
	mov	r2, #25
	mov	r3, #12
	mov	r1, r9
	mov	r0, r4
	beq	.L157
	bl	canvas_draw_box
.L158:
	adds	r6, r6, #1
	cmp	r6, #8
	bne	.L159
	ldrb	r3, [r5, #303]	@ zero_extendqisi2
	cbz	r3, .L160
	ldr	r0, .L283+48
.L267:
	bl	ag_translate
	movs	r2, #47
	mov	r3, r0
	movs	r1, #2
	b	.L276
.L157:
	bl	canvas_draw_frame
	b	.L158
.L160:
	ldr	r0, .L283+52
	b	.L267
.L131:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r10, .L283+60
	ldr	fp, .L283+64
	add	r8, r5, #306
	movs	r6, #0
	add	r9, r5, #474
.L165:
	ldrb	r3, [r8]	@ zero_extendqisi2
	add	r7, r6, r6, lsl #3
	adds	r7, r7, #21
	cbz	r3, .L162
	ldrb	r3, [r9, r6]	@ zero_extendqisi2
	mov	r2, r7
	cmp	r3, #0
	ite	eq
	moveq	r3, r10
	movne	r3, fp
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_str
	mov	r3, r8
.L268:
	mov	r2, r7
	movs	r1, #7
	mov	r0, r4
	bl	canvas_draw_str
.L164:
	adds	r6, r6, #1
	cmp	r6, #4
	add	r8, r8, #42
	bne	.L165
	b	.L121
.L162:
	ldrb	r3, [r5, #304]	@ zero_extendqisi2
	cmp	r3, r6
	bne	.L164
	ldr	r0, .L283+56
	bl	ag_translate
	mov	r3, r0
	b	.L268
.L284:
	.align	2
.L283:
	.word	ag_sub_freqs
	.word	1000000
	.word	.LC34
	.word	.LC35
	.word	.LC37
	.word	.LC36
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	names.2
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC30
	.word	.LC29
.L125:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5, #502]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L166
	movs	r1, #0
	mov	r0, r4
	ldr	r6, [r5, #504]
	bl	canvas_set_font
	ldr	r2, .L285
	udiv	r3, r6, r2
	movs	r1, #40
	mls	r6, r2, r3, r6
	add	r0, sp, #32
	ldr	r2, .L285+4
	udiv	r6, r6, r2
	ldr	r2, .L285+8
	str	r6, [sp]
	bl	snprintf
	add	r3, sp, #32
	str	r3, [sp, #4]
	movs	r3, #3
	str	r3, [sp]
	movs	r2, #22
	movs	r3, #4
	movs	r1, #64
	mov	r0, r4
	bl	canvas_draw_str_aligned
	ldrsb	r3, [r5, #508]
	ldrsb	r6, [r5, #509]
	movs	r7, #120
	adds	r3, r3, #100
	muls	r3, r7, r3
	adds	r6, r6, #100
	cmn	r3, #69
	mul	r6, r7, r6
	blt	.L215
	movw	r2, #8469
	cmp	r3, r2
	bgt	.L167
	movs	r7, #70
	sdiv	r7, r3, r7
.L167:
	cmn	r6, #69
	blt	.L217
	movw	r3, #8469
	cmp	r6, r3
	bgt	.L218
	movs	r3, #70
	sdiv	r6, r6, r3
.L168:
	mov	r8, #10
	str	r8, [sp]
	movs	r3, #120
	movs	r2, #26
	movs	r1, #4
	mov	r0, r4
	bl	canvas_draw_frame
	cbz	r7, .L169
	str	r8, [sp]
	mov	r3, r7
	movs	r2, #26
	movs	r1, #4
	mov	r0, r4
	bl	canvas_draw_box
.L169:
	cbz	r6, .L170
	movs	r2, #37
	adds	r3, r6, #3
	str	r2, [sp]
	mov	r1, r3
	movs	r2, #24
	mov	r0, r4
	bl	canvas_draw_line
.L170:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrsb	r3, [r5, #508]
	cmn	r3, #49
	blt	.L171
	ldr	r0, .L285+12
.L269:
	bl	ag_translate
	str	r0, [sp]
	ldrsb	r3, [r5, #508]
	ldr	r2, .L285+16
	movs	r1, #40
	add	r0, sp, #32
	bl	snprintf
	add	r3, sp, #32
	str	r3, [sp, #4]
	movs	r3, #3
	str	r3, [sp]
	movs	r2, #47
	movs	r3, #4
	movs	r1, #64
	b	.L275
.L215:
	movs	r7, #0
	b	.L167
.L217:
	movs	r6, #0
	b	.L168
.L218:
	movs	r6, #120
	b	.L168
.L171:
	cmn	r3, #64
	blt	.L173
	ldr	r0, .L285+20
	b	.L269
.L173:
	adds	r3, r3, #77
	ite	ge
	ldrge	r0, .L285+24
	ldrlt	r0, .L285+28
	b	.L269
.L166:
	ldrb	r3, [r5, #514]	@ zero_extendqisi2
	cbz	r3, .L176
	ldr	r0, .L285+32
	bl	ag_translate
	ldrh	r3, [r5, #516]
	mov	r2, r0
.L270:
	str	r3, [sp]
	ldrh	r3, [r5, #478]
	movs	r1, #40
	add	r0, sp, #32
	bl	snprintf
	add	r3, sp, #32
	movs	r2, #21
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_str
	ldrh	r3, [r5, #478]
	cmp	r3, #3
	bhi	.L178
	ldr	r0, .L285+36
	bl	ag_translate
	movs	r2, #33
	mov	r3, r0
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, .L285+40
	bl	ag_translate
	movs	r2, #42
	mov	r3, r0
.L277:
	movs	r1, #1
	b	.L276
.L176:
	ldr	r0, .L285+44
	bl	ag_translate
	ldrh	r3, [r5, #480]
	mov	r2, r0
	b	.L270
.L178:
	ldrb	r3, [r5, #482]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L179
	ldr	fp, .L285
	add	r9, r5, #496
	add	r10, r5, #480
	mov	r8, #0
.L180:
	ldrb	r2, [r5, #482]	@ zero_extendqisi2
	uxtb	r3, r8
	cmp	r2, r3
	bls	.L121
	cmp	r8, #3
	beq	.L121
	ldr	r7, [r10, #4]!
	movs	r3, #0
	add	r1, sp, #31
	mov	r0, r7
	strb	r3, [sp, #31]
	bl	ag_band_kind
	bl	ag_translate
	ldrb	r3, [r9, #15]	@ zero_extendqisi2
	mov	r6, r0
	cbz	r3, .L181
	cmp	r3, #2
	ite	eq
	ldreq	r0, .L285+48
	ldrne	r0, .L285+52
	bl	ag_translate
	movs	r3, #1
	mov	r6, r0
	strb	r3, [sp, #31]
.L181:
	ldrsb	r3, [r9]
	cmn	r3, #49
	blt	.L184
	ldr	r0, .L285+56
.L272:
	bl	ag_translate
	udiv	r3, r7, fp
	ldrb	r1, [r6]	@ zero_extendqisi2
	ldr	r2, .L285+4
	mls	r7, fp, r3, r7
	udiv	r7, r7, r2
	ldrsb	r2, [r9]
	cmp	r1, #0
	beq	.L188
	strd	r2, r6, [sp, #4]
	ldr	r2, .L285+60
	str	r7, [sp]
.L273:
	movs	r1, #40
	add	r0, sp, #32
	bl	snprintf
	ldrb	r3, [sp, #31]	@ zero_extendqisi2
	add	r6, r8, r8, lsl #3
	adds	r6, r6, #31
	cmp	r3, #0
	bne	.L219
	ldrsb	r0, [r9]
	ldrsb	r1, [r5, #510]
	ldr	r3, .L285+64
	ldr	r2, .L285+68
	cmp	r0, r1
	it	gt
	movgt	r3, r2
.L190:
	mov	r2, r6
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_str
	add	r3, sp, #32
	mov	r2, r6
	movs	r1, #7
	mov	r0, r4
	bl	canvas_draw_str
	add	r8, r8, #1
	add	r9, r9, #1
	b	.L180
.L179:
	ldr	r0, .L285+72
	bl	ag_translate
	movs	r2, #33
	mov	r3, r0
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, .L285+76
	bl	ag_translate
	movs	r2, #42
	mov	r3, r0
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, .L285+80
	bl	ag_translate
	movs	r2, #51
	mov	r3, r0
	b	.L277
.L184:
	cmn	r3, #64
	blt	.L186
	ldr	r0, .L285+20
	b	.L272
.L186:
	adds	r3, r3, #77
	ite	ge
	ldrge	r0, .L285+84
	ldrlt	r0, .L285+28
	b	.L272
.L188:
	strd	r2, r0, [sp, #4]
	str	r7, [sp]
	ldr	r2, .L285+88
	b	.L273
.L219:
	ldr	r3, .L285+64
	b	.L190
.L124:
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #11
	ite	eq
	ldreq	r0, .L285+92
	ldrne	r0, .L285+96
	b	.L274
.L286:
	.align	2
.L285:
	.word	1000000
	.word	100000
	.word	.LC46
	.word	.LC47
	.word	.LC51
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC52
	.word	.LC54
	.word	.LC55
	.word	.LC53
	.word	.LC59
	.word	.LC60
	.word	.LC61
	.word	.LC63
	.word	.LC30
	.word	.LC29
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	.LC62
	.word	.LC64
	.word	.LC65
	.word	.LC66
.L122:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	addw	r6, r5, #517
	mov	r9, #0
	movs	r7, #38
	mov	r8, #80
.L198:
	ldrsb	r2, [r6, #1]!
	adds	r2, r2, #110
	muls	r2, r7, r2
	cmn	r2, #79
	blt	.L194
	cmp	r2, #3120
	bge	.L221
	sdiv	r2, r2, r8
	cbnz	r2, .L195
.L194:
	ldrsb	r2, [r6, #128]
	adds	r2, r2, #110
	muls	r2, r7, r2
	cmp	r2, #3120
	bge	.L222
	cmp	r2, #79
	ble	.L197
	sdiv	r2, r2, r8
.L196:
	rsb	r2, r2, #52
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_dot
.L197:
	add	r9, r9, #1
	cmp	r9, #128
	bne	.L198
	movs	r6, #16
	movs	r3, #22
	mov	r1, r3
	mov	r0, r4
	str	r6, [sp]
	movs	r2, #13
	bl	canvas_draw_line
	movs	r3, #58
	str	r6, [sp]
	movs	r2, #13
	mov	r1, r3
	mov	r0, r4
	bl	canvas_draw_line
	b	.L121
.L221:
	movs	r2, #38
.L195:
	rsb	r2, r2, #52
	str	r2, [sp]
	mov	r3, r9
	movs	r2, #52
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_line
	b	.L194
.L222:
	movs	r2, #38
	b	.L196
.L200:
	ldr	r0, .L287
	b	.L279
.L199:
	cmp	r1, #1
	bne	.L202
	ldrb	r3, [r5, #305]	@ zero_extendqisi2
	cbnz	r3, .L203
.L202:
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	movs	r2, #53
	str	r2, [sp]
	mov	r0, r4
	movs	r3, #127
	movs	r1, #0
	bl	canvas_draw_line
	ldr	r3, [r5, #4]
	ldr	r2, .L287+4
	ubfx	r3, r3, #1, #2
	mov	r0, r4
	ldr	r3, [r2, r3, lsl #2]
	movs	r1, #1
	movs	r2, #63
	bl	canvas_draw_str
	adds	r5, r5, #9
	ldr	r3, [r5, #-5]
	str	r3, [sp, #4]
	str	r5, [sp]
	movs	r3, #120
	movs	r2, #63
	movs	r1, #8
	mov	r0, r4
	bl	ag_draw_line
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L203:
	mov	r0, r4
	bl	canvas_set_font
	movs	r2, #53
	str	r2, [sp]
	movs	r3, #127
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_line
	ldr	r3, [r5, #4]
	movs	r2, #30
	udiv	r3, r3, r2
	lsls	r3, r3, #31
	bpl	.L205
	ldr	r0, .L287+8
	b	.L279
.L205:
	add	r3, r5, #9
	b	.L206
.L288:
	.align	2
.L287:
	.word	.LC68
	.word	spin.1
	.word	.LC69
	.size	ag_tool_draw, .-ag_tool_draw
	.section	.text.ag_status,"ax",%progbits
	.align	1
	.global	ag_status
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_status, %function
ag_status:
	@ args = 4, pretend = 12, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r4, lr}
	sub	sp, sp, #52
	add	r3, sp, #60
	mov	r4, r0
	ldr	r0, [r3], #4
	str	r3, [sp]
	bl	ag_translate
	ldr	r3, [sp]
	mov	r2, r0
	movs	r1, #42
	add	r0, sp, #4
	bl	vsnprintf
	ldr	r0, [r4, #16]
	bl	view_get_model
	movs	r2, #42
	add	r1, sp, #4
	adds	r0, r0, #9
	bl	strlcpy
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
	add	sp, sp, #52
	@ sp needed
	pop	{r4, lr}
	add	sp, sp, #12
	bx	lr
	.size	ag_status, .-ag_status
	.section	.text.ag_push_line,"ax",%progbits
	.align	1
	.global	ag_push_line
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_push_line, %function
ag_push_line:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #16]
	mov	r5, r1
	bl	view_get_model
	ldrb	r1, [r0, #300]	@ zero_extendqisi2
	cmp	r1, #4
	mov	r3, r0
	bhi	.L291
	adds	r2, r1, #1
	strb	r2, [r0, #300]
	movs	r2, #42
	mla	r3, r2, r1, r0
	add	r0, r3, #90
	mov	r1, r5
.L297:
	bl	strlcpy
	ldr	r0, [r4, #16]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L291:
	adds	r0, r0, #90
	add	r3, r3, #258
.L294:
	mov	r2, r0
	adds	r0, r0, #42
	mov	r1, r0
	add	r6, r0, #40
.L293:
	ldr	r7, [r1], #4	@ unaligned
	str	r7, [r2], #4	@ unaligned
	cmp	r1, r6
	bne	.L293
	ldrh	r1, [r1]	@ unaligned
	strh	r1, [r2]	@ unaligned
	cmp	r0, r3
	bne	.L294
	movs	r2, #42
	mov	r1, r5
	b	.L297
	.size	ag_push_line, .-ag_push_line
	.section	.rodata.ag_log.str1.1,"aMS",%progbits,1
.LC70:
	.ascii	"%04u-%02u-%02u %02u:%02u:%02u | %s | %s\012\000"
	.section	.text.ag_log,"ax",%progbits
	.align	1
	.global	ag_log
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_log, %function
ag_log:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #40
	mov	r5, r0
	add	r0, sp, #28
	mov	r4, r1
	mov	r6, r2
	bl	furi_hal_rtc_get_datetime
	ldrb	r3, [sp, #30]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [sp, #29]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [sp, #28]	@ zero_extendqisi2
	ldrb	r2, [sp, #32]	@ zero_extendqisi2
	ldrh	r1, [sp, #34]
	str	r3, [sp]
	strd	r4, r6, [sp, #12]
	ldrb	r3, [sp, #31]	@ zero_extendqisi2
	ldr	r0, .L303
	bl	furi_string_alloc_printf
	mov	r4, r0
	ldr	r0, [r5, #36]
	bl	storage_file_alloc
	ldr	r1, .L303+4
	movs	r3, #4
	movs	r2, #2
	mov	r5, r0
	bl	storage_file_open
	cbz	r0, .L299
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r4
	bl	furi_string_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	storage_file_write
.L299:
	mov	r0, r5
	bl	storage_file_close
	mov	r0, r5
	bl	storage_file_free
	mov	r0, r4
	bl	furi_string_free
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L304:
	.align	2
.L303:
	.word	.LC70
	.word	.LC11
	.size	ag_log, .-ag_log
	.section	.rodata.ag_worker.str1.1,"aMS",%progbits,1
.LC71:
	.ascii	"Checking %s\000"
.LC72:
	.ascii	"%u of 4 marked  OK=again\000"
.LC73:
	.ascii	"Done: %u of 4 checks marked\000"
.LC74:
	.ascii	"4 checks, all quiet  OK=again\000"
.LC75:
	.ascii	"Done: all 4 checks quiet\000"
	.section	.text.ag_worker,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_worker, %function
ag_worker:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrb	r3, [r0, #50]	@ zero_extendqisi2
	subs	r3, r3, #1
	sub	sp, sp, #52
	mov	r4, r0
	cmp	r3, #12
	bhi	.L306
	tbh	[pc, r3, lsl #1]
.L308:
	.2byte	(.L346-.L308)/2
	.2byte	(.L319-.L308)/2
	.2byte	(.L318-.L308)/2
	.2byte	(.L317-.L308)/2
	.2byte	(.L316-.L308)/2
	.2byte	(.L315-.L308)/2
	.2byte	(.L314-.L308)/2
	.2byte	(.L313-.L308)/2
	.2byte	(.L312-.L308)/2
	.2byte	(.L311-.L308)/2
	.2byte	(.L310-.L308)/2
	.2byte	(.L309-.L308)/2
	.2byte	(.L307-.L308)/2
	.p2align 1
.L346:
	ldr	r6, .L355
.L320:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r5, r3, #255
	cmp	r3, #0
	bne	.L306
	ldr	r0, [r4, #16]
	ldr	r8, .L355+40
	bl	view_get_model
	strh	r5, [r0, #304]	@ movhi
	strb	r5, [r0, #306]
	strb	r5, [r0, #348]
	strb	r5, [r0, #390]
	strb	r5, [r0, #432]
	strh	r5, [r0, #474]	@ movhi
	strh	r5, [r0, #476]	@ movhi
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
.L321:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	uxtb	r9, r5
	and	r7, r3, #255
	cmp	r3, #0
	bne	.L328
	movs	r2, #38
	mov	r1, r7
	add	r0, sp, #8
	str	r7, [sp, #4]
	bl	memset
	ldr	r0, [r4, #16]
	strb	r7, [sp, #3]
	bl	view_get_model
	strb	r9, [r0, #304]
	movs	r1, #1
	ldr	r0, [r4, #16]
	bl	view_commit_model
	ldr	r0, [r8], #4
	bl	ag_translate
	mov	r1, r6
	mov	r2, r0
	mov	r0, r4
	bl	ag_status
	cmp	r5, #1
	add	r3, sp, #3
	add	r2, sp, #4
	beq	.L322
	cmp	r5, #2
	beq	.L323
	cbnz	r5, .L324
	movw	r1, #6000
	mov	r0, r4
	bl	ag_run_subghz
.L325:
	ldr	r0, [r4, #16]
	bl	view_get_model
	movs	r2, #42
	mov	r7, r0
	mla	r0, r2, r5, r0
	add	r1, sp, #4
	add	r7, r7, r5
	add	r0, r0, #306
	bl	strlcpy
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	strb	r3, [r7, #474]
	ldr	r0, [r4, #16]
	movs	r1, #1
	adds	r5, r5, #1
	bl	view_commit_model
	cmp	r5, #4
	bne	.L321
.L328:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r5, r3, #255
	cbz	r3, .L350
.L306:
	movs	r0, #0
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L322:
	mov	r1, #4000
	mov	r0, r4
	bl	ag_run_nfc_field
	b	.L325
.L323:
	mov	r1, #4000
	mov	r0, r4
	bl	ag_run_rfid_field
	b	.L325
.L324:
	mov	r1, #4000
	mov	r0, r4
	bl	ag_run_ir
	b	.L325
.L350:
	ldr	r0, [r4, #16]
	bl	view_get_model
	mov	r3, #260
	strh	r3, [r0, #304]	@ movhi
	addw	r1, r0, #477
	addw	r3, r0, #473
	mov	r7, r5
.L331:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	cmp	r7, r2
	it	cc
	movcc	r7, r2
	cbz	r2, .L330
	adds	r5, r5, #1
	uxtb	r5, r5
.L330:
	cmp	r3, r1
	bne	.L331
	strb	r7, [r0, #8]
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
	cbz	r7, .L332
	ldr	r1, .L355+4
	mov	r2, r5
	mov	r0, r4
	bl	ag_status
	ldr	r2, .L355+8
	mov	r3, r5
	movs	r1, #42
	add	r0, sp, #4
	bl	snprintf
.L333:
	ldr	r1, .L355+12
	add	r2, sp, #4
	mov	r0, r4
	bl	ag_log
	ldr	r3, .L355+16
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbnz	r3, .L334
	ldr	r1, .L355+20
	ldr	r3, .L355+24
.L354:
	ldr	r0, [r4, #32]
	cmp	r7, #1
	it	hi
	movhi	r1, r3
	bl	notification_message
.L336:
	movs	r3, #0
	strb	r3, [r4, #49]
.L338:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L339
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cbz	r3, .L340
.L339:
	movs	r3, #0
	strb	r3, [r4, #49]
	b	.L320
.L332:
	mov	r0, r4
	ldr	r1, .L355+28
	bl	ag_status
	ldr	r1, .L355+32
	add	r0, sp, #4
	bl	strcpy
	b	.L333
.L334:
	cmp	r3, #1
	bne	.L336
	ldr	r1, .L355+20
	ldr	r3, .L355+36
	b	.L354
.L340:
	movs	r0, #50
	bl	furi_delay_ms
	b	.L338
.L319:
	bl	ag_run_bug
	b	.L306
.L318:
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	bl	ag_run_subghz
	b	.L306
.L317:
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	bl	ag_run_nfc_field
	b	.L306
.L316:
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	bl	ag_run_rfid_field
	b	.L306
.L315:
	bl	ag_run_nfc_card
	b	.L306
.L314:
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	bl	ag_run_ir
	b	.L306
.L313:
	bl	ag_run_wifi
	b	.L306
.L312:
	bl	ag_run_gpio
	b	.L306
.L311:
	bl	ag_run_sentry
	b	.L306
.L310:
	bl	ag_run_car
	b	.L306
.L309:
	bl	ag_run_sleeve
	b	.L306
.L307:
	bl	ag_run_spectrum
	b	.L306
.L356:
	.align	2
.L355:
	.word	.LC71
	.word	.LC72
	.word	.LC73
	.word	.LC17
	.word	ag_alerts_mode
	.word	sequence_blink_green_100
	.word	sequence_error
	.word	.LC74
	.word	.LC75
	.word	sequence_blink_red_100
	.word	stages.3
	.size	ag_worker, .-ag_worker
	.section	.text.ag_alert_always,"ax",%progbits
	.align	1
	.global	ag_alert_always
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_alert_always, %function
ag_alert_always:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r3
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	bl	furi_get_tick
	mov	r2, r7
	str	r0, [r4, #64]
	mov	r1, r6
	mov	r0, r4
	bl	ag_log
	ldr	r3, .L362
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L357
	cmp	r5, #1
	ldr	r0, [r4, #32]
	bls	.L359
	cbnz	r3, .L360
	ldr	r1, .L362+4
	bl	notification_message
.L360:
	ldr	r1, .L362+8
	ldr	r0, [r4, #32]
.L361:
	pop	{r3, r4, r5, r6, r7, lr}
	b	notification_message
.L359:
	ldr	r1, .L362+12
	b	.L361
.L357:
	pop	{r3, r4, r5, r6, r7, pc}
.L363:
	.align	2
.L362:
	.word	ag_alerts_mode
	.word	sequence_single_vibro
	.word	sequence_blink_red_100
	.word	sequence_blink_blue_10
	.size	ag_alert_always, .-ag_alert_always
	.section	.text.ag_alert,"ax",%progbits
	.align	1
	.global	ag_alert
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_alert, %function
ag_alert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	bl	furi_get_tick
	ldr	r3, [r4, #64]
	sub	r8, r0, r3
	movw	r0, #3000
	bl	furi_ms_to_ticks
	cmp	r8, r0
	bcs	.L365
	ldr	r3, [r4, #64]
	cbnz	r3, .L364
.L365:
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	ag_alert_always
.L364:
	pop	{r4, r5, r6, r7, r8, pc}
	.size	ag_alert, .-ag_alert
	.section	.text.ag_wait,"ax",%progbits
	.align	1
	.global	ag_wait
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_wait, %function
ag_wait:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bl	furi_get_tick
	mov	r6, r0
.L368:
	bl	furi_get_tick
	subs	r3, r0, r6
	cmp	r3, r5
	bcc	.L370
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	eor	r0, r0, #1
.L369:
	pop	{r4, r5, r6, pc}
.L370:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L371
	movs	r0, #50
	bl	furi_delay_ms
	b	.L368
.L371:
	movs	r0, #0
	b	.L369
	.size	ag_wait, .-ag_wait
	.section	.rodata.acres_guardian_app.str1.1,"aMS",%progbits,1
.LC76:
	.ascii	"gui\000"
.LC77:
	.ascii	"notification\000"
.LC78:
	.ascii	"storage\000"
.LC79:
	.ascii	"bug:\000"
.LC80:
	.ascii	"log\000"
.LC81:
	.ascii	"wifi:\000"
	.section	.text.acres_guardian_app,"ax",%progbits
	.align	1
	.global	acres_guardian_app
	.syntax unified
	.thumb
	.thumb_func
	.type	acres_guardian_app, %function
acres_guardian_app:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	movs	r0, #84
	bl	malloc
	movs	r2, #84
	movs	r1, #0
	mov	r4, r0
	bl	memset
	ldr	r0, .L400
	bl	furi_record_open
	str	r0, [r4]
	ldr	r0, .L400+4
	bl	furi_record_open
	str	r0, [r4, #32]
	ldr	r0, .L400+8
	bl	furi_record_open
	str	r0, [r4, #36]
	bl	furi_string_alloc
	str	r0, [r4, #40]
	bl	view_dispatcher_alloc
	mov	r1, r4
	str	r0, [r4, #4]
	bl	view_dispatcher_set_event_callback_context
	ldr	r1, .L400+12
	ldr	r0, [r4, #4]
	bl	view_dispatcher_set_custom_event_callback
	ldr	r1, .L400+16
	ldr	r0, [r4, #4]
	bl	view_dispatcher_set_navigation_event_callback
	movs	r2, #100
	ldr	r1, .L400+20
	ldr	r0, [r4, #4]
	bl	view_dispatcher_set_tick_event_callback
	bl	submenu_alloc
	str	r0, [r4, #8]
	bl	submenu_alloc
	str	r0, [r4, #12]
	ldr	r0, [r4, #36]
	bl	ag_settings_load
	mov	r0, r4
	bl	ag_build_menus
	ldr	r0, [r4, #8]
	bl	submenu_get_view
	ldr	r1, .L400+24
	bl	view_set_previous_callback
	ldrd	r6, r0, [r4, #4]
	bl	submenu_get_view
	movs	r1, #0
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	ldr	r0, [r4, #12]
	bl	submenu_get_view
	ldr	r1, .L400+28
	bl	view_set_previous_callback
	ldr	r0, [r4, #12]
	ldr	r6, [r4, #4]
	bl	submenu_get_view
	movs	r1, #1
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	view_alloc
	mov	r2, #776
	str	r0, [r4, #16]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4, #16]
	mov	r1, r4
	bl	view_set_context
	ldr	r1, .L400+32
	ldr	r0, [r4, #16]
	bl	view_set_draw_callback
	ldr	r1, .L400+36
	ldr	r0, [r4, #16]
	bl	view_set_input_callback
	ldr	r1, .L400+40
	ldr	r0, [r4, #16]
	bl	view_set_enter_callback
	ldr	r1, .L400+44
	ldr	r0, [r4, #16]
	bl	view_set_exit_callback
	ldr	r1, .L400+48
	ldr	r0, [r4, #16]
	bl	view_set_previous_callback
	ldr	r2, [r4, #16]
	ldr	r0, [r4, #4]
	movs	r1, #2
	bl	view_dispatcher_add_view
	bl	text_box_alloc
	str	r0, [r4, #20]
	bl	text_box_get_view
	ldr	r1, .L400+28
	bl	view_set_previous_callback
	ldr	r0, [r4, #20]
	ldr	r6, [r4, #4]
	bl	text_box_get_view
	movs	r1, #3
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	dialog_ex_alloc
	str	r0, [r4, #24]
	mov	r0, r4
	bl	ag_dialog_texts
	ldr	r0, [r4, #24]
	mov	r1, r4
	bl	dialog_ex_set_context
	ldr	r1, .L400+52
	ldr	r0, [r4, #24]
	bl	dialog_ex_set_result_callback
	ldr	r0, [r4, #24]
	bl	dialog_ex_get_view
	ldr	r1, .L400+28
	bl	view_set_previous_callback
	ldr	r0, [r4, #24]
	ldr	r6, [r4, #4]
	bl	dialog_ex_get_view
	movs	r1, #4
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	variable_item_list_alloc
	str	r0, [r4, #28]
	mov	r0, r4
	bl	ag_settings_build
	ldr	r0, [r4, #28]
	bl	variable_item_list_get_view
	ldr	r1, .L400+28
	bl	view_set_previous_callback
	ldr	r0, [r4, #28]
	ldr	r6, [r4, #4]
	bl	variable_item_list_get_view
	movs	r1, #5
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	movs	r6, #0
	ldrd	r1, r0, [r4]
	movs	r2, #2
	bl	view_dispatcher_attach_to_gui
	strh	r6, [r4, #52]	@ movhi
	str	r6, [r4, #56]
	cbz	r5, .L373
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L373
	ldr	r7, .L400+56
.L375:
	ldr	r1, [r7, r6, lsl #3]
	mov	r0, r5
	add	r8, r7, r6, lsl #3
	bl	strcmp
	cbnz	r0, .L374
	ldrb	r3, [r8, #4]	@ zero_extendqisi2
	strb	r3, [r4, #52]
.L373:
	ldrb	r1, [r4, #52]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L386
	ldr	r0, [r4, #4]
	bl	view_dispatcher_switch_to_view
	b	.L385
.L374:
	adds	r6, r6, #1
	cmp	r6, #12
	bne	.L375
	ldr	r1, .L400+60
	movs	r2, #4
	mov	r0, r5
	bl	strncmp
	cmp	r0, #0
	bne	.L376
	adds	r0, r5, #4
	movs	r2, #10
	add	r1, sp, #12
	bl	strtoul
	ldr	r3, [sp, #12]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r5, r0
	cbnz	r3, .L378
	bl	ag_sweep_frequency_valid
	cbz	r0, .L378
	movs	r3, #2
	strb	r3, [r4, #52]
	str	r5, [r4, #56]
.L378:
	ldrb	r3, [r4, #53]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L373
.L380:
	mov	r0, r4
	bl	ag_show_log
.L385:
	ldr	r0, [r4, #4]
	bl	view_dispatcher_run
	ldr	r0, [r4, #4]
	movs	r1, #0
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #4]
	movs	r1, #1
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #4]
	movs	r1, #2
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #4]
	movs	r1, #3
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #4]
	movs	r1, #4
	bl	view_dispatcher_remove_view
	movs	r1, #5
	ldr	r0, [r4, #4]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #28]
	bl	variable_item_list_free
	ldr	r0, [r4, #8]
	bl	submenu_free
	ldr	r0, [r4, #12]
	bl	submenu_free
	ldr	r0, [r4, #16]
	bl	view_free
	ldr	r0, [r4, #20]
	bl	text_box_free
	ldr	r0, [r4, #24]
	bl	dialog_ex_free
	ldr	r0, [r4, #4]
	bl	view_dispatcher_free
	ldr	r0, [r4, #40]
	bl	furi_string_free
	movs	r0, #0
	bl	ag_select_language
	ldr	r0, .L400+8
	bl	furi_record_close
	ldr	r0, .L400+4
	bl	furi_record_close
	ldr	r0, .L400
	bl	furi_record_close
	mov	r0, r4
	bl	free
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L376:
	ldr	r1, .L400+64
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L381
	movs	r3, #1
	strb	r3, [r4, #53]
	b	.L380
.L381:
	ldr	r1, .L400+68
	movs	r2, #5
	mov	r0, r5
	bl	strncmp
	mov	r7, r0
	cmp	r0, #0
	bne	.L373
	ldr	r3, .L400+72
	ldr	r6, .L400+76
	ldr	r3, [r3]
	str	r3, [sp, #4]
	adds	r5, r5, #5
.L382:
	ldr	r3, [sp, #4]
	cmp	r7, r3
	beq	.L373
	ldr	r1, [r6, #16]
	mov	r0, r5
	bl	strcmp
	adds	r6, r6, #20
	cbnz	r0, .L383
	movs	r3, #8
	strb	r3, [r4, #52]
	strb	r7, [r4, #51]
	b	.L373
.L383:
	adds	r7, r7, #1
	b	.L382
.L386:
	mov	r0, r4
	bl	ag_start_tool
	b	.L385
.L401:
	.align	2
.L400:
	.word	.LC76
	.word	.LC77
	.word	.LC78
	.word	ag_custom_event
	.word	ag_navigation
	.word	ag_tick
	.word	ag_exit
	.word	ag_to_menu
	.word	ag_tool_draw
	.word	ag_tool_input
	.word	ag_tool_enter
	.word	ag_tool_exit
	.word	ag_tool_previous
	.word	ag_confirm_callback
	.word	names.0
	.word	.LC79
	.word	.LC80
	.word	.LC81
	.word	ag_wifi_command_count
	.word	ag_wifi_commands
	.size	acres_guardian_app, .-acres_guardian_app
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC82:
	.ascii	"sweep\000"
.LC83:
	.ascii	"bug\000"
.LC84:
	.ascii	"subghz\000"
.LC85:
	.ascii	"nfcfield\000"
.LC86:
	.ascii	"rfidfield\000"
.LC87:
	.ascii	"nfccard\000"
.LC88:
	.ascii	"ir\000"
.LC89:
	.ascii	"gpio\000"
.LC90:
	.ascii	"sentry\000"
.LC91:
	.ascii	"car\000"
.LC92:
	.ascii	"sleeve\000"
.LC93:
	.ascii	"spectrum\000"
	.section	.rodata.names.0,"a"
	.align	2
	.type	names.0, %object
	.size	names.0, 96
names.0:
	.word	.LC82
	.byte	1
	.space	3
	.word	.LC83
	.byte	2
	.space	3
	.word	.LC84
	.byte	3
	.space	3
	.word	.LC85
	.byte	4
	.space	3
	.word	.LC86
	.byte	5
	.space	3
	.word	.LC87
	.byte	6
	.space	3
	.word	.LC88
	.byte	7
	.space	3
	.word	.LC89
	.byte	9
	.space	3
	.word	.LC90
	.byte	10
	.space	3
	.word	.LC91
	.byte	11
	.space	3
	.word	.LC92
	.byte	12
	.space	3
	.word	.LC93
	.byte	13
	.space	3
	.section	.rodata.str1.1
.LC94:
	.ascii	"|\000"
.LC95:
	.ascii	"/\000"
.LC96:
	.ascii	"-\000"
.LC97:
	.ascii	"\\\000"
	.section	.rodata.spin.1,"a"
	.align	2
	.type	spin.1, %object
	.size	spin.1, 16
spin.1:
	.word	.LC94
	.word	.LC95
	.word	.LC96
	.word	.LC97
	.section	.rodata.str1.1
.LC98:
	.ascii	"A7\000"
.LC99:
	.ascii	"A6\000"
.LC100:
	.ascii	"A4\000"
.LC101:
	.ascii	"B3\000"
.LC102:
	.ascii	"B2\000"
.LC103:
	.ascii	"C3\000"
.LC104:
	.ascii	"C1\000"
.LC105:
	.ascii	"C0\000"
	.section	.rodata.names.2,"a"
	.align	2
	.type	names.2, %object
	.size	names.2, 32
names.2:
	.word	.LC98
	.word	.LC99
	.word	.LC100
	.word	.LC101
	.word	.LC102
	.word	.LC103
	.word	.LC104
	.word	.LC105
	.section	.rodata.str1.1
.LC106:
	.ascii	"Sub-GHz radio\000"
.LC107:
	.ascii	"NFC readers\000"
.LC108:
	.ascii	"125 kHz readers\000"
.LC109:
	.ascii	"Infrared\000"
	.section	.rodata.stages.3,"a"
	.align	2
	.type	stages.3, %object
	.size	stages.3, 16
stages.3:
	.word	.LC106
	.word	.LC107
	.word	.LC108
	.word	.LC109
	.section	.rodata.str1.1
.LC110:
	.ascii	"Quick Sweep (start here)\000"
.LC111:
	.ascii	"Bug Sweep: all bands\000"
.LC112:
	.ascii	"Board alerts >\000"
.LC113:
	.ascii	"Findings Log\000"
.LC114:
	.ascii	"Clear Findings Log\000"
.LC115:
	.ascii	"Settings & Language\000"
.LC116:
	.ascii	"Help & Limits\000"
.LC117:
	.ascii	"About\000"
	.section	.rodata.ag_menu_items,"a"
	.align	2
	.type	ag_menu_items, %object
	.size	ag_menu_items, 144
ag_menu_items:
	.word	.LC110
	.word	0
	.word	.LC111
	.word	1
	.word	.LC25
	.word	13
	.word	.LC28
	.word	16
	.word	.LC26
	.word	14
	.word	.LC19
	.word	2
	.word	.LC20
	.word	3
	.word	.LC21
	.word	4
	.word	.LC22
	.word	5
	.word	.LC27
	.word	15
	.word	.LC23
	.word	6
	.word	.LC112
	.word	7
	.word	.LC24
	.word	8
	.word	.LC113
	.word	9
	.word	.LC114
	.word	10
	.word	.LC115
	.word	17
	.word	.LC116
	.word	11
	.word	.LC117
	.word	12
	.section	.rodata.ag_about_text,"a"
	.type	ag_about_text, %object
	.size	ag_about_text, 405
ag_about_text:
	.ascii	"ACRES Guardian v1.11\012An ACRES NYC app.\012Made b"
	.ascii	"y H.E. Alex Judah\012(Alex Ben Judah)\012Momentum p"
	.ascii	"ort\012\012Welcome all. World peace.\012\012With th"
	.ascii	"anks to HaShem,\012the Higher Power.\012\012A free,"
	.ascii	" altruistic app made\012to help people protect\012t"
	.ascii	"hemselves and know what's\012around them.\012\012Fo"
	.ascii	"r defensive use on your\012own surroundings and you"
	.ascii	"r\012own gear. It only listens:\012it never jams, s"
	.ascii	"poofs,\012clones or attacks.\012\012Open source, MI"
	.ascii	"T license.\012\000"
