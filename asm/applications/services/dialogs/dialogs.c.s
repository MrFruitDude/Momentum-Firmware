@ Main firmware build of applications/services/dialogs/dialogs.c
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
	.file	"dialogs.c"
	.text
	.section	.text.dialog_file_browser_set_basic_options,"ax",%progbits
	.align	1
	.global	dialog_file_browser_set_basic_options
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_file_browser_set_basic_options, %function
dialog_file_browser_set_basic_options:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima10:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r3, #0
	str	r1, [r0]
	str	r2, [r0, #12]
	movw	r1, #257
	movs	r2, #1
	strd	r3, r3, [r0, #20]
	str	r3, [r0, #4]
	strh	r1, [r0, #8]	@ movhi
	strb	r2, [r0, #16]
	strb	r3, [r0, #28]
	pop	{r3, pc}
	.size	dialog_file_browser_set_basic_options, .-dialog_file_browser_set_basic_options
	.section	.rodata.dialogs_srv.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"dialogs\000"
	.section	.text.dialogs_srv,"ax",%progbits
	.align	1
	.global	dialogs_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	dialogs_srv, %function
dialogs_srv:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	movs	r0, #4
	sub	sp, sp, #20
	bl	malloc
	movs	r1, #16
	mov	r4, r0
	movs	r0, #8
	bl	furi_message_queue_alloc
	mov	r1, r4
	str	r0, [r4]
	ldr	r0, .L11
	bl	furi_record_create
.L4:
	ldr	r0, [r4]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_get
	cmp	r0, #0
	bne	.L4
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	cbz	r3, .L5
	cmp	r3, #1
	beq	.L6
.L7:
	ldr	r0, [sp]
	movs	r1, #1
	bl	furi_event_flag_set
	b	.L4
.L5:
	ldrd	r0, r5, [sp, #8]
	bl	dialogs_app_process_module_file_browser
.L10:
	strb	r0, [r5]
	b	.L7
.L6:
	ldrd	r0, r5, [sp, #8]
	bl	dialogs_app_process_module_message
	b	.L10
.L12:
	.align	2
.L11:
	.word	.LC0
	.size	dialogs_srv, .-dialogs_srv
