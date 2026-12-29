@ Main firmware build of applications/services/dialogs/dialogs_api.c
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
	.file	"dialogs_api.c"
	.text
	.section	.rodata.dialog_file_browser_show.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"\000"
	.section	.text.dialog_file_browser_show,"ax",%progbits
	.align	1
	.global	dialog_file_browser_show
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_file_browser_show, %function
dialog_file_browser_show:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #56
	mov	r10, r0
	mov	r7, r1
	mov	r4, r2
	mov	r5, r3
	bl	furi_event_flag_alloc
	mov	r9, r0
	cbnz	r0, .L2
.L28:
	mov	ip, #2
	.syntax unified
	sukima18:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r0, .L32
	bl	furi_record_open
	mov	r6, r0
	bl	furi_string_alloc
	mov	r8, r0
	cmp	r5, #0
	bne	.L3
	cbz	r7, .L4
	mov	r1, r7
	mov	r0, r6
	bl	storage_common_resolve_path_and_ensure_app_directory
.L4:
	cbz	r4, .L6
	mov	r1, r4
	mov	r0, r6
	bl	storage_common_resolve_path_and_ensure_app_directory
.L6:
	ldr	r3, .L32+4
	str	r3, [sp, #20]
	movw	r3, #257
	strh	r3, [sp, #24]	@ movhi
	ldr	r3, .L32+8
	ldrb	r3, [r3, #59]	@ zero_extendqisi2
	movs	r5, #0
	eor	r3, r3, #1
	mov	r0, r8
	strd	r5, r7, [sp, #28]
	strd	r4, r5, [sp, #36]
	strb	r3, [sp, #26]
	str	r5, [sp, #44]
	bl	furi_string_get_cstr
	str	r0, [sp, #48]
.L7:
	movs	r3, #0
	strb	r3, [sp, #8]
	mov	r2, #-1
	add	r3, sp, #20
	ldr	r0, [r10]
	strb	r5, [sp, #52]
	add	r1, sp, #4
	str	r9, [sp, #4]
	str	r3, [sp, #12]
	str	sp, [sp, #16]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L28
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r9
	bl	furi_event_flag_wait
	mov	r0, r9
	bl	furi_event_flag_free
	ldr	r0, .L32
	bl	furi_record_close
	mov	r0, r8
	bl	furi_string_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L3:
	ldr	r1, [r5, #4]
	cbz	r1, .L8
	bl	furi_string_set_str
	mov	r1, r8
	mov	r0, r6
	bl	storage_common_resolve_path_and_ensure_app_directory
.L8:
	cbz	r7, .L13
	mov	r1, r7
	mov	r0, r6
	bl	storage_common_resolve_path_and_ensure_app_directory
.L13:
	cbz	r4, .L12
	mov	r1, r4
	mov	r0, r6
	bl	storage_common_resolve_path_and_ensure_app_directory
.L12:
	ldr	r3, [r5]
	str	r3, [sp, #20]
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	strb	r3, [sp, #24]
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	strb	r3, [sp, #25]
	ldrb	r3, [r5, #9]	@ zero_extendqisi2
	strb	r3, [sp, #26]
	ldr	r3, [r5, #12]
	str	r4, [sp, #36]
	strd	r3, r7, [sp, #28]
	ldr	r3, [r5, #20]
	str	r3, [sp, #40]
	mov	r0, r8
	ldr	r3, [r5, #24]
	str	r3, [sp, #44]
	bl	furi_string_get_cstr
	ldrb	r5, [r5, #28]	@ zero_extendqisi2
	str	r0, [sp, #48]
	b	.L7
.L33:
	.align	2
.L32:
	.word	.LC0
	.word	.LC1
	.word	momentum_settings
	.size	dialog_file_browser_show, .-dialog_file_browser_show
	.section	.text.dialog_message_show,"ax",%progbits
	.align	1
	.global	dialog_message_show
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_message_show, %function
dialog_message_show:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #56
	mov	r5, r0
	cbnz	r0, .L35
.L39:
	mov	ip, #2
	.syntax unified
	sukima173:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	bl	furi_event_flag_alloc
	mov	r4, r0
	cmp	r0, #0
	beq	.L39
	movs	r2, #32
	movs	r1, #0
	add	r0, sp, #24
	bl	memset
	str	r6, [sp, #20]
	add	r3, sp, #20
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #4]
	movs	r6, #1
	add	r1, sp, #4
	strb	r6, [sp, #8]
	str	r3, [sp, #12]
	str	sp, [sp, #16]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L39
	mov	r3, #-1
	mov	r1, r6
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	dialog_message_show, .-dialog_message_show
	.section	.rodata.dialog_message_show_storage_error.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Back\000"
	.section	.text.dialog_message_show_storage_error,"ax",%progbits
	.align	1
	.global	dialog_message_show_storage_error
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_message_show_storage_error, %function
dialog_message_show_storage_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r0
	cbnz	r0, .L41
	mov	ip, #2
	.syntax unified
	sukima232:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	bl	dialog_message_alloc
	movs	r3, #4
	mov	r4, r0
	strd	r3, r3, [sp]
	mov	r1, r6
	movs	r3, #32
	movs	r2, #88
	bl	dialog_message_set_text
	mov	r0, r4
	ldr	r1, .L42
	movs	r3, #6
	movs	r2, #5
	bl	dialog_message_set_icon
	movs	r3, #0
	mov	r2, r3
	mov	r0, r4
	ldr	r1, .L42+4
	bl	dialog_message_set_buttons
	mov	r1, r4
	mov	r0, r5
	bl	dialog_message_show
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	dialog_message_free
.L43:
	.align	2
.L42:
	.word	I_SDQuestion_35x43
	.word	.LC2
	.size	dialog_message_show_storage_error, .-dialog_message_show_storage_error
