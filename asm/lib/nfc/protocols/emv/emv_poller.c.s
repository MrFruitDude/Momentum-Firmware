@ Main firmware build of lib/nfc/protocols/emv/emv_poller.c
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
	.file	"emv_poller.c"
	.text
	.section	.text.emv_poller_get_data,"ax",%progbits
	.align	1
	.global	emv_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_get_data, %function
emv_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	emv_poller_get_data, .-emv_poller_get_data
	.section	.text.emv_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_set_callback, %function
emv_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #44]
	str	r2, [r0, #52]
	bx	lr
	.size	emv_poller_set_callback, .-emv_poller_set_callback
	.section	.rodata.emv_poller_handler_read_success.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Read success\000"
.LC1:
	.ascii	"EMVPoller\000"
	.section	.text.emv_poller_handler_read_success,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_handler_read_success, %function
emv_poller_handler_read_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r2, .L4
	ldr	r1, .L4+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	ldr	r5, [r4, #44]
	movs	r3, #0
	strb	r3, [r4, #24]
	ldr	r3, [r4, #52]
	adds	r4, r4, #32
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L5:
	.align	2
.L4:
	.word	.LC0
	.word	.LC1
	.size	emv_poller_handler_read_success, .-emv_poller_handler_read_success
	.section	.rodata.emv_poller_handler_read_fail.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Read failed\000"
	.section	.text.emv_poller_handler_read_fail,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_handler_read_fail, %function
emv_poller_handler_read_fail:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L7
	ldr	r1, .L7+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	ldr	r3, [r4, #28]
	ldrb	r2, [r4, #6]	@ zero_extendqisi2
	strb	r2, [r3]
	add	r2, r4, #32
	ldr	r3, [r4, #52]
	ldr	r5, [r4, #44]
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #5]
	pop	{r3, r4, r5, pc}
.L8:
	.align	2
.L7:
	.word	.LC2
	.word	.LC1
	.size	emv_poller_handler_read_fail, .-emv_poller_handler_read_fail
	.section	.text.emv_poller_handler_read_extra_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_handler_read_extra_data, %function
emv_poller_handler_read_extra_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	emv_poller_get_last_online_atc
	mov	r0, r4
	bl	emv_poller_get_pin_try_counter
	add	r2, r4, #48
	movs	r1, #1
	mov	r0, r4
	bl	emv_poller_read_afl
	movs	r3, #7
	strb	r3, [r4, #5]
	movs	r0, #0
	pop	{r4, pc}
	.size	emv_poller_handler_read_extra_data, .-emv_poller_handler_read_extra_data
	.section	.text.emv_poller_handler_read_files,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_handler_read_files, %function
emv_poller_handler_read_files:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	add	r2, r0, #48
	mov	r4, r0
	movs	r1, #0
	bl	emv_poller_read_afl
	mov	r0, r4
	bl	emv_poller_read_log_entry
	movs	r3, #5
	strb	r3, [r4, #5]
	movs	r0, #0
	pop	{r4, pc}
	.size	emv_poller_handler_read_files, .-emv_poller_handler_read_files
	.section	.rodata.emv_poller_handler_get_processing_options.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Get processing options success\000"
@ Furi log format
.LC4:
	.ascii	"Failed to get processing options\000"
	.section	.text.emv_poller_handler_get_processing_options,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_handler_get_processing_options, %function
emv_poller_handler_get_processing_options:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	emv_poller_get_processing_options
	strb	r0, [r4, #6]
	cbnz	r0, .L12
	ldr	r2, .L15
	ldr	r1, .L15+4
	movs	r0, #5
.L14:
	bl	furi_log_print_format
	movs	r3, #4
	strb	r3, [r4, #5]
	movs	r0, #0
	pop	{r4, pc}
.L12:
	ldr	r2, .L15+8
	ldr	r1, .L15+4
	movs	r0, #2
	b	.L14
.L16:
	.align	2
.L15:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.size	emv_poller_handler_get_processing_options, .-emv_poller_handler_get_processing_options
	.section	.rodata.emv_poller_handler_select_application.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Select application success\000"
@ Furi log format
.LC6:
	.ascii	"Failed to select application\000"
	.section	.text.emv_poller_handler_select_application,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_handler_select_application, %function
emv_poller_handler_select_application:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	emv_poller_select_application
	strb	r0, [r4, #6]
	cbnz	r0, .L18
	ldr	r2, .L21
	ldr	r1, .L21+4
	movs	r0, #5
.L20:
	bl	furi_log_print_format
	movs	r3, #3
	strb	r3, [r4, #5]
	movs	r0, #0
	pop	{r4, pc}
.L18:
	ldr	r2, .L21+8
	ldr	r1, .L21+4
	movs	r0, #2
	b	.L20
.L22:
	.align	2
.L21:
	.word	.LC5
	.word	.LC1
	.word	.LC6
	.size	emv_poller_handler_select_application, .-emv_poller_handler_select_application
	.section	.text.emv_poller_handler_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_handler_idle, %function
emv_poller_handler_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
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
	strb	r3, [r4, #5]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	emv_poller_handler_idle, .-emv_poller_handler_idle
	.section	.text.emv_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_free, %function
emv_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	emv_free
	ldr	r0, [r4, #12]
	bl	bit_buffer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	emv_poller_free, .-emv_poller_free
	.section	.text.emv_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_alloc, %function
emv_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #56
	bl	malloc
	str	r5, [r0]
	mov	r4, r0
	bl	emv_alloc
	str	r0, [r4, #8]
	mov	r0, #512
	bl	bit_buffer_alloc
	str	r0, [r4, #12]
	mov	r0, #512
	bl	bit_buffer_alloc
	movs	r3, #0
	strb	r3, [r4, #5]
	add	r3, r4, #20
	str	r3, [r4, #28]
	movs	r3, #14
	strb	r3, [r4, #32]
	add	r3, r4, #24
	str	r0, [r4, #16]
	strd	r4, r3, [r4, #36]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	emv_poller_alloc, .-emv_poller_alloc
	.section	.text.emv_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_run, %function
emv_poller_run:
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
	bne	.L27
	ldrb	r2, [r0, #5]	@ zero_extendqisi2
	ldr	r3, .L29
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	r3
.L27:
	cbnz	r3, .L28
	movs	r3, #1
	ldr	r4, [r0, #44]
	strb	r3, [r0, #24]
	ldr	r3, [r0, #52]
	adds	r0, r0, #32
	ldm	r0, {r0, r1, r2}
	mov	ip, r4
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	ip
.L28:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
.L30:
	.align	2
.L29:
	.word	emv_poller_read_handler
	.size	emv_poller_run, .-emv_poller_run
	.section	.text.emv_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_detect, %function
emv_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L34
	mov	r0, r4
	bl	emv_poller_select_ppse
	cbnz	r0, .L34
	ldr	r3, [r4, #8]
	ldrb	r0, [r3, #593]	@ zero_extendqisi2
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L32:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L34:
	movs	r0, #0
	b	.L32
	.size	emv_poller_detect, .-emv_poller_detect
	.section	.rodata.emv_poller_handler_select_ppse.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Select PPSE success\000"
@ Furi log format
.LC8:
	.ascii	"Failed to select PPSE\000"
	.section	.text.emv_poller_handler_select_ppse,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_handler_select_ppse, %function
emv_poller_handler_select_ppse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	emv_poller_select_ppse
	strb	r0, [r4, #6]
	cbnz	r0, .L37
	ldr	r2, .L39
	ldr	r1, .L39+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #2
.L38:
	strb	r3, [r4, #5]
	movs	r0, #0
	pop	{r4, pc}
.L37:
	ldr	r2, .L39+8
	ldr	r1, .L39+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #6
	b	.L38
.L40:
	.align	2
.L39:
	.word	.LC7
	.word	.LC1
	.word	.LC8
	.size	emv_poller_handler_select_ppse, .-emv_poller_handler_select_ppse
	.global	emv_poller
	.section	.rodata.emv_poller,"a"
	.align	2
	.type	emv_poller, %object
	.size	emv_poller, 24
emv_poller:
	.word	emv_poller_alloc
	.word	emv_poller_free
	.word	emv_poller_set_callback
	.word	emv_poller_run
	.word	emv_poller_detect
	.word	emv_poller_get_data
	.section	.rodata.emv_poller_read_handler,"a"
	.align	2
	.type	emv_poller_read_handler, %object
	.size	emv_poller_read_handler, 32
emv_poller_read_handler:
	.word	emv_poller_handler_idle
	.word	emv_poller_handler_select_ppse
	.word	emv_poller_handler_select_application
	.word	emv_poller_handler_get_processing_options
	.word	emv_poller_handler_read_files
	.word	emv_poller_handler_read_extra_data
	.word	emv_poller_handler_read_fail
	.word	emv_poller_handler_read_success
@ The same code is also used as:
	.global	iso14443_3b_poller_get_data
	.thumb_set	iso14443_3b_poller_get_data, emv_poller_get_data
	.global	iso14443_4a_poller_get_data
	.thumb_set	iso14443_4a_poller_get_data, emv_poller_get_data
	.global	iso14443_4b_poller_get_data
	.thumb_set	iso14443_4b_poller_get_data, emv_poller_get_data
	.global	iso15693_3_poller_get_data
	.thumb_set	iso15693_3_poller_get_data, emv_poller_get_data
	.global	mf_classic_listener_get_data
	.thumb_set	mf_classic_listener_get_data, emv_poller_get_data
	.global	mf_desfire_poller_get_data
	.thumb_set	mf_desfire_poller_get_data, emv_poller_get_data
	.global	mf_ultralight_listener_get_data
	.thumb_set	mf_ultralight_listener_get_data, emv_poller_get_data
	.global	slix_poller_get_data
	.thumb_set	slix_poller_get_data, emv_poller_get_data
	.global	st25tb_poller_get_data
	.thumb_set	st25tb_poller_get_data, emv_poller_get_data
