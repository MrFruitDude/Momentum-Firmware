@ Main firmware build of applications/services/loader/loader_menu_storage.c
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
	.file	"loader_menu_storage.c"
	.text
	.section	.text.loader_menu_storage_settings_back,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_storage_settings_back, %function
loader_menu_storage_settings_back:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_thread_get_id
	pop	{r3, lr}
	movs	r1, #2
	b	furi_thread_flags_set
	.size	loader_menu_storage_settings_back, .-loader_menu_storage_settings_back
	.section	.text.loader_menu_storage_settings_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_storage_settings_callback, %function
loader_menu_storage_settings_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	bl	furi_thread_get_id
	cmp	r4, #2
	it	ne
	movne	r1, #2
	pop	{r4, lr}
	it	eq
	moveq	r1, #1
	b	furi_thread_flags_set
	.size	loader_menu_storage_settings_callback, .-loader_menu_storage_settings_callback
	.section	.rodata.loader_menu_storage_settings.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"loader\000"
.LC1:
	.ascii	"Storage\000"
.LC2:
	.ascii	"gui\000"
.LC3:
	.ascii	"Update needed\000"
.LC4:
	.ascii	"Reinstall firmware\012to run this app.\012Can forma"
	.ascii	"t SD\012here if needed.\000"
.LC5:
	.ascii	"Format SD\000"
.LC6:
	.ascii	"Format SD Card?\000"
.LC7:
	.ascii	"Cancel\000"
.LC8:
	.ascii	"Format\000"
.LC9:
	.ascii	"All data will be lost!\012%d presses left\000"
.LC10:
	.ascii	"Formatting...\000"
.LC11:
	.ascii	"Cannot Format SD Card\000"
.LC12:
	.ascii	"Formatted\000"
.LC13:
	.ascii	"Finish\000"
	.section	.text.loader_menu_storage_settings,"ax",%progbits
	.align	1
	.global	loader_menu_storage_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_storage_settings, %function
loader_menu_storage_settings:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r8, r0
	sub	sp, sp, #48
	ldr	r0, .L16
	bl	furi_record_open
	movs	r3, #0
	ldr	r1, .L16+4
	mov	r2, r3
	bl	loader_start
	mov	r4, r0
	ldr	r0, .L16
	bl	furi_record_close
	cmp	r4, #0
	beq	.L6
	bl	dialog_ex_alloc
	mov	r4, r0
	ldr	r0, .L16+8
	bl	furi_record_open
	mov	r5, r0
	bl	view_holder_alloc
	mov	r1, r5
	mov	r6, r0
	bl	view_holder_attach_to_gui
	mov	r0, r4
	bl	dialog_ex_get_view
	mov	r1, r0
	mov	r0, r6
	bl	view_holder_set_view
	bl	furi_thread_get_current
	mov	r1, r0
	mov	r0, r4
	bl	dialog_ex_set_context
	ldr	r1, .L16+12
	mov	r0, r4
	bl	dialog_ex_set_result_callback
	bl	furi_thread_get_current
	movs	r7, #2
	mov	r2, r0
	ldr	r1, .L16+16
	mov	r0, r6
	mov	r9, #4
	bl	view_holder_set_back_callback
	movs	r5, #0
	ldr	r1, .L16+20
	movs	r3, #0
	movs	r2, #64
	mov	r0, r4
	strd	r9, r7, [sp]
	bl	dialog_ex_set_header
	ldr	r1, .L16+24
	str	r7, [sp, #4]
	movs	r3, #17
	movs	r2, #3
	mov	r0, r4
	str	r5, [sp]
	bl	dialog_ex_set_text
	ldr	r3, .L16+28
	movs	r2, #11
	movs	r1, #83
	mov	r0, r4
	bl	dialog_ex_set_icon
	ldr	r1, .L16+32
	mov	r0, r4
	bl	dialog_ex_set_right_button_text
	mov	r2, #-1
	mov	r1, r5
	movs	r0, #3
	bl	furi_thread_flags_wait
	uxtb	r0, r0
	cmp	r0, #1
	bne	.L7
	strd	r9, r7, [sp]
	ldr	r1, .L16+36
	ldr	r10, .L16+72
	mov	r3, r5
	movs	r2, #64
	mov	r0, r4
	bl	dialog_ex_set_header
	mov	r3, r5
	mov	r2, r5
	mov	r1, r5
	mov	r0, r4
	bl	dialog_ex_set_icon
	ldr	r1, .L16+40
	mov	r0, r4
	bl	dialog_ex_set_left_button_text
	ldr	r1, .L16+44
	mov	r0, r4
	bl	dialog_ex_set_right_button_text
	movs	r7, #5
.L10:
	mov	r3, r7
	mov	r2, r10
	movs	r1, #39
	add	r0, sp, #8
	movs	r5, #4
	mov	r9, #2
	bl	snprintf
	movs	r3, #12
	movs	r2, #64
	add	r1, sp, #8
	mov	r0, r4
	strd	r5, r9, [sp]
	bl	dialog_ex_set_text
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #3
	bl	furi_thread_flags_wait
	uxtb	r0, r0
	cmp	r0, #1
	bne	.L7
	cmp	r7, #1
	beq	.L9
	subs	r7, r7, #1
	b	.L10
.L9:
	ldr	r1, .L16+48
	movs	r3, #32
	movs	r2, #70
	mov	r0, r4
	strd	r5, r5, [sp]
	bl	dialog_ex_set_header
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	mov	r0, r4
	strd	r5, r5, [sp]
	bl	dialog_ex_set_text
	ldr	r3, .L16+52
	movs	r2, #20
	movs	r1, #15
	mov	r0, r4
	bl	dialog_ex_set_icon
	movs	r1, #0
	mov	r0, r4
	bl	dialog_ex_set_left_button_text
	movs	r1, #0
	mov	r0, r4
	bl	dialog_ex_set_right_button_text
	mov	r0, r8
	bl	storage_sd_format
	mov	r7, r0
	cbz	r0, .L11
	ldr	r1, .L16+56
	movs	r3, #10
	movs	r2, #64
	mov	r0, r4
	strd	r5, r5, [sp]
	bl	dialog_ex_set_header
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	mov	r0, r4
	bl	dialog_ex_set_icon
	mov	r0, r7
	bl	storage_error_get_desc
	strd	r5, r5, [sp]
	mov	r1, r0
	movs	r3, #32
	movs	r2, #64
	mov	r0, r4
	bl	dialog_ex_set_text
.L12:
	ldr	r1, .L16+60
	mov	r0, r4
	bl	dialog_ex_set_left_button_text
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #3
	bl	furi_thread_flags_wait
.L7:
	movs	r1, #0
	mov	r0, r6
	bl	view_holder_set_view
	mov	r0, r6
	bl	view_holder_free
	ldr	r0, .L16+8
	bl	furi_record_close
	mov	r0, r4
	bl	dialog_ex_free
.L6:
	movs	r0, #0
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L11:
	mov	r0, r4
	ldr	r3, .L16+64
	movs	r2, #6
	movs	r1, #48
	bl	dialog_ex_set_icon
	strd	r7, r9, [sp]
	ldr	r1, .L16+68
	movs	r3, #10
	movs	r2, #5
	mov	r0, r4
	bl	dialog_ex_set_header
	b	.L12
.L17:
	.align	2
.L16:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	loader_menu_storage_settings_callback
	.word	loader_menu_storage_settings_back
	.word	.LC3
	.word	.LC4
	.word	I_WarningDolphinFlip_45x42
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC10
	.word	I_LoadingHourglass_24x24
	.word	.LC11
	.word	.LC13
	.word	I_DolphinDone_80x58
	.word	.LC12
	.word	.LC9
	.size	loader_menu_storage_settings, .-loader_menu_storage_settings
