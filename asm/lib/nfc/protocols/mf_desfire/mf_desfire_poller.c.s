@ Main firmware build of lib/nfc/protocols/mf_desfire/mf_desfire_poller.c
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
	.file	"mf_desfire_poller.c"
	.text
	.section	.text.mf_desfire_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_set_callback, %function
mf_desfire_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #52]
	bx	lr
	.size	mf_desfire_poller_set_callback, .-mf_desfire_poller_set_callback
	.section	.text.mf_desfire_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_detect, %function
mf_desfire_poller_detect:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	add	r4, sp, #4
	stm	r4, {r0, r1, r2}
	ldrb	r4, [r2]	@ zero_extendqisi2
	cmp	r4, #1
	mov	r5, r3
	bne	.L4
	movs	r1, #0
	add	r2, sp, #23
	mov	r0, r5
	strb	r1, [sp, #23]
	bl	mf_desfire_poller_read_key_version
	cbnz	r0, .L4
	ldr	r1, [r5, #8]
	mov	r0, r5
	adds	r1, r1, #4
	bl	mf_desfire_poller_read_version
	cbnz	r0, .L4
	mov	r0, r4
.L6:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L4:
	movs	r0, #0
	b	.L6
	.size	mf_desfire_poller_detect, .-mf_desfire_poller_detect
	.section	.rodata.mf_desfire_poller_handler_read_success.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Read success.\000"
.LC1:
	.ascii	"MfDesfirePoller\000"
	.section	.text.mf_desfire_poller_handler_read_success,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_read_success, %function
mf_desfire_poller_handler_read_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r2, .L8
	ldr	r1, .L8+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #0
	strb	r3, [r4, #32]
	ldrd	r5, r3, [r4, #52]
	adds	r4, r4, #40
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L9:
	.align	2
.L8:
	.word	.LC0
	.word	.LC1
	.size	mf_desfire_poller_handler_read_success, .-mf_desfire_poller_handler_read_success
	.section	.rodata.mf_desfire_poller_handler_read_fail.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Read Failed\000"
	.section	.text.mf_desfire_poller_handler_read_fail,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_read_fail, %function
mf_desfire_poller_handler_read_fail:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L11
	ldr	r1, .L11+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	ldr	r3, [r4, #36]
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	strb	r2, [r3]
	add	r2, r4, #40
	ldrd	r5, r3, [r4, #52]
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #6]
	pop	{r3, r4, r5, pc}
.L12:
	.align	2
.L11:
	.word	.LC2
	.word	.LC1
	.size	mf_desfire_poller_handler_read_fail, .-mf_desfire_poller_handler_read_fail
	.section	.rodata.mf_desfire_poller_handler_read_application_ids.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Read application ids success\000"
@ Furi log format
.LC4:
	.ascii	"Read application ids impossible without"
	.ascii	" authentication\000"
@ Furi log format
.LC5:
	.ascii	"Failed to read application ids\000"
	.section	.text.mf_desfire_poller_handler_read_application_ids,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_read_application_ids, %function
mf_desfire_poller_handler_read_application_ids:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	push	{r4, lr}
	ldr	r1, [r3, #52]
	mov	r4, r0
	bl	mf_desfire_poller_read_application_ids
	strb	r0, [r4, #7]
	cbnz	r0, .L14
	ldr	r2, .L17
	ldr	r1, .L17+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #6
.L15:
	strb	r3, [r4, #6]
	movs	r0, #0
	pop	{r4, pc}
.L14:
	cmp	r0, #4
	bne	.L16
	ldr	r2, .L17+8
	ldr	r1, .L17+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #8
	b	.L15
.L16:
	ldr	r2, .L17+12
	ldr	r1, .L17+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #7
	b	.L15
.L18:
	.align	2
.L17:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.word	.LC5
	.size	mf_desfire_poller_handler_read_application_ids, .-mf_desfire_poller_handler_read_application_ids
	.section	.rodata.mf_desfire_poller_handler_read_master_key_settings.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Read master key settings success\000"
@ Furi log format
.LC7:
	.ascii	"Auth is required to read master key set"
	.ascii	"tings and app ids\000"
@ Furi log format
.LC8:
	.ascii	"Failed to read master key settings\000"
	.section	.text.mf_desfire_poller_handler_read_master_key_settings,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_read_master_key_settings, %function
mf_desfire_poller_handler_read_master_key_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	adds	r1, r1, #40
	mov	r4, r0
	bl	mf_desfire_poller_read_key_settings
	strb	r0, [r4, #7]
	cbnz	r0, .L20
	ldr	r2, .L24
	ldr	r1, .L24+4
	movs	r0, #5
	bl	furi_log_print_format
.L23:
	movs	r3, #4
.L21:
	strb	r3, [r4, #6]
	movs	r0, #0
	pop	{r4, pc}
.L20:
	cmp	r0, #4
	bne	.L22
	ldr	r2, .L24+8
	ldr	r1, .L24+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #8]
	movs	r2, #0
	strb	r2, [r3, #41]
	movs	r2, #1
	strb	r2, [r3, #45]
	b	.L23
.L22:
	ldr	r2, .L24+12
	ldr	r1, .L24+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #7
	b	.L21
.L25:
	.align	2
.L24:
	.word	.LC6
	.word	.LC1
	.word	.LC7
	.word	.LC8
	.size	mf_desfire_poller_handler_read_master_key_settings, .-mf_desfire_poller_handler_read_master_key_settings
	.section	.rodata.mf_desfire_poller_handler_read_free_memory.str1.1,"aMS",%progbits,1
@ Furi log format
.LC9:
	.ascii	"Read free memory success\000"
@ Furi log format
.LC10:
	.ascii	"Read free memory is not present\000"
@ Furi log format
.LC11:
	.ascii	"Read free memory is unsupported\000"
@ Furi log format
.LC12:
	.ascii	"Failed to read free memory\000"
	.section	.text.mf_desfire_poller_handler_read_free_memory,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_read_free_memory, %function
mf_desfire_poller_handler_read_free_memory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r3, r4, r5, lr}
	adds	r1, r1, #32
	mov	r5, r0
	bl	mf_desfire_poller_read_free_memory
	mov	r4, r0
	strb	r0, [r5, #7]
	cbnz	r0, .L27
	ldr	r2, .L34
	ldr	r1, .L34+4
	movs	r0, #5
.L32:
	bl	furi_log_print_format
	movs	r3, #3
.L33:
	movs	r4, #0
	b	.L30
.L27:
	cmp	r0, #1
	bne	.L29
	ldr	r2, .L34+8
	ldr	r1, .L34+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #3
.L30:
	strb	r3, [r5, #6]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L29:
	cmp	r0, #5
	bne	.L31
	ldr	r2, .L34+12
	ldr	r1, .L34+4
	b	.L32
.L31:
	ldr	r2, .L34+16
	ldr	r1, .L34+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r5]
	bl	iso14443_4a_poller_halt
	movs	r3, #7
	b	.L33
.L35:
	.align	2
.L34:
	.word	.LC9
	.word	.LC1
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.size	mf_desfire_poller_handler_read_free_memory, .-mf_desfire_poller_handler_read_free_memory
	.section	.text.mf_desfire_poller_handler_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_idle, %function
mf_desfire_poller_handler_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #24]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r3, [r4, #8]
	ldr	r0, [r4]
	ldr	r5, [r3]
	bl	iso14443_4a_poller_get_data
	mov	r1, r0
	mov	r0, r5
	bl	iso14443_4a_copy
	movs	r3, #1
	strb	r3, [r4, #6]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	mf_desfire_poller_handler_idle, .-mf_desfire_poller_handler_idle
	.section	.text.mf_desfire_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_free, %function
mf_desfire_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	mf_desfire_free
	ldr	r0, [r4, #12]
	bl	bit_buffer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	ldr	r0, [r4, #20]
	bl	bit_buffer_free
	ldr	r0, [r4, #24]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_desfire_poller_free, .-mf_desfire_poller_free
	.section	.text.mf_desfire_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_alloc, %function
mf_desfire_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #60
	bl	malloc
	str	r5, [r0]
	mov	r4, r0
	bl	mf_desfire_alloc
	str	r0, [r4, #8]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #12]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #16]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #20]
	mov	r0, #512
	bl	bit_buffer_alloc
	add	r3, r4, #28
	str	r3, [r4, #36]
	movs	r3, #9
	strb	r3, [r4, #40]
	add	r3, r4, #32
	str	r0, [r4, #24]
	strd	r4, r3, [r4, #44]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	mf_desfire_poller_alloc, .-mf_desfire_poller_alloc
	.section	.text.mf_desfire_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_run, %function
mf_desfire_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L40
	ldrb	r2, [r0, #6]	@ zero_extendqisi2
	ldr	r3, .L42
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	r3
.L40:
	cbnz	r3, .L41
	movs	r3, #1
	strb	r3, [r0, #32]
	ldrd	r4, r3, [r0, #52]
	adds	r0, r0, #40
	ldm	r0, {r0, r1, r2}
	mov	ip, r4
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	ip
.L41:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
.L43:
	.align	2
.L42:
	.word	mf_desfire_poller_read_handler
	.size	mf_desfire_poller_run, .-mf_desfire_poller_run
	.section	.rodata.mf_desfire_poller_handler_read_version.str1.1,"aMS",%progbits,1
@ Furi log format
.LC13:
	.ascii	"Read version success\000"
@ Furi log format
.LC14:
	.ascii	"Failed to read version\000"
	.section	.text.mf_desfire_poller_handler_read_version,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_read_version, %function
mf_desfire_poller_handler_read_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	adds	r1, r1, #4
	mov	r4, r0
	bl	mf_desfire_poller_read_version
	strb	r0, [r4, #7]
	cbnz	r0, .L45
	ldr	r2, .L47
	ldr	r1, .L47+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #2
.L46:
	strb	r3, [r4, #6]
	movs	r0, #0
	pop	{r4, pc}
.L45:
	ldr	r2, .L47+8
	ldr	r1, .L47+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #7
	b	.L46
.L48:
	.align	2
.L47:
	.word	.LC13
	.word	.LC1
	.word	.LC14
	.size	mf_desfire_poller_handler_read_version, .-mf_desfire_poller_handler_read_version
	.section	.rodata.mf_desfire_poller_handler_read_applications.str1.1,"aMS",%progbits,1
@ Furi log format
.LC15:
	.ascii	"Read applications success\000"
@ Furi log format
.LC16:
	.ascii	"Failed to read applications\000"
	.section	.text.mf_desfire_poller_handler_read_applications,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_read_applications, %function
mf_desfire_poller_handler_read_applications:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	push	{r4, lr}
	ldrd	r1, r2, [r3, #52]
	mov	r4, r0
	bl	mf_desfire_poller_read_applications
	strb	r0, [r4, #7]
	cbnz	r0, .L50
	ldr	r2, .L52
	ldr	r1, .L52+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #8
.L51:
	strb	r3, [r4, #6]
	movs	r0, #0
	pop	{r4, pc}
.L50:
	ldr	r2, .L52+8
	ldr	r1, .L52+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #7
	b	.L51
.L53:
	.align	2
.L52:
	.word	.LC15
	.word	.LC1
	.word	.LC16
	.size	mf_desfire_poller_handler_read_applications, .-mf_desfire_poller_handler_read_applications
	.section	.rodata.mf_desfire_poller_handler_read_master_key_version.str1.1,"aMS",%progbits,1
@ Furi log format
.LC17:
	.ascii	"Read master key version success\000"
@ Furi log format
.LC18:
	.ascii	"Failed to read master key version\000"
	.section	.text.mf_desfire_poller_handler_read_master_key_version,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_handler_read_master_key_version, %function
mf_desfire_poller_handler_read_master_key_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r0, #8]
	ldrb	r2, [r3, #45]	@ zero_extendqisi2
	ldr	r1, [r3, #48]
	mov	r4, r0
	bl	mf_desfire_poller_read_key_versions
	strb	r0, [r4, #7]
	cbnz	r0, .L55
	ldr	r2, .L58
	ldr	r1, .L58+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #8]
	ldrb	r3, [r3, #41]	@ zero_extendqisi2
	cmp	r3, #0
	ite	ne
	movne	r3, #5
	moveq	r3, #8
.L56:
	strb	r3, [r4, #6]
	movs	r0, #0
	pop	{r4, pc}
.L55:
	ldr	r2, .L58+8
	ldr	r1, .L58+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #7
	b	.L56
.L59:
	.align	2
.L58:
	.word	.LC17
	.word	.LC1
	.word	.LC18
	.size	mf_desfire_poller_handler_read_master_key_version, .-mf_desfire_poller_handler_read_master_key_version
	.global	mf_desfire_poller
	.section	.rodata.mf_desfire_poller,"a"
	.align	2
	.type	mf_desfire_poller, %object
	.size	mf_desfire_poller, 24
mf_desfire_poller:
	.word	mf_desfire_poller_alloc
	.word	mf_desfire_poller_free
	.word	mf_desfire_poller_set_callback
	.word	mf_desfire_poller_run
	.word	mf_desfire_poller_detect
	.word	mf_desfire_poller_get_data
	.section	.rodata.mf_desfire_poller_read_handler,"a"
	.align	2
	.type	mf_desfire_poller_read_handler, %object
	.size	mf_desfire_poller_read_handler, 36
mf_desfire_poller_read_handler:
	.word	mf_desfire_poller_handler_idle
	.word	mf_desfire_poller_handler_read_version
	.word	mf_desfire_poller_handler_read_free_memory
	.word	mf_desfire_poller_handler_read_master_key_settings
	.word	mf_desfire_poller_handler_read_master_key_version
	.word	mf_desfire_poller_handler_read_application_ids
	.word	mf_desfire_poller_handler_read_applications
	.word	mf_desfire_poller_handler_read_fail
	.word	mf_desfire_poller_handler_read_success
@ The same code is also used as:
	.global	folded_lib_nfc_protocols_mf_desfire_mf_desfire_poller_c_mf_desfire_poller_set_callback
	.thumb_set	folded_lib_nfc_protocols_mf_desfire_mf_desfire_poller_c_mf_desfire_poller_set_callback, mf_desfire_poller_set_callback
