@ Main firmware build of lib/nfc/protocols/type_4_tag/type_4_tag_poller.c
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
	.file	"type_4_tag_poller.c"
	.text
	.section	.text.type_4_tag_poller_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_get_data, %function
type_4_tag_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	type_4_tag_poller_get_data, .-type_4_tag_poller_get_data
	.section	.text.type_4_tag_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_set_callback, %function
type_4_tag_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #48]
	bx	lr
	.size	type_4_tag_poller_set_callback, .-type_4_tag_poller_set_callback
	.section	.text.type_4_tag_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_detect, %function
type_4_tag_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L5
	bl	type_4_tag_poller_select_app
	clz	r0, r0
	lsrs	r0, r0, #5
.L4:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L5:
	movs	r0, #0
	b	.L4
	.size	type_4_tag_poller_detect, .-type_4_tag_poller_detect
	.section	.text.type_4_tag_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_run, %function
type_4_tag_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	mov	r3, r2
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L7
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	ldr	r3, .L9
	ldr	r3, [r3, r2, lsl #2]
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	bx	r3
.L7:
	cbnz	r2, .L8
	movs	r2, #2
	strb	r2, [r4, #28]
	ldr	r3, [r3, #4]
	ldr	r5, [r4, #32]
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	type_4_tag_process_error
	strb	r0, [r5]
	ldrd	r5, r3, [r4, #48]
	adds	r4, r4, #36
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	bx	ip
.L8:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L10:
	.align	2
.L9:
	.word	type_4_tag_poller_read_handler
	.size	type_4_tag_poller_run, .-type_4_tag_poller_run
	.section	.rodata.type_4_tag_poller_handler_success.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Operation succeeded\000"
.LC1:
	.ascii	"Type4TagPoller\000"
	.section	.text.type_4_tag_poller_handler_success,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_success, %function
type_4_tag_poller_handler_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r2, .L14
	ldr	r1, .L14+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #0
	ite	ne
	movne	r3, #3
	moveq	r3, #1
	strb	r3, [r4, #28]
	ldrd	r5, r3, [r4, #48]
	adds	r4, r4, #36
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L15:
	.align	2
.L14:
	.word	.LC0
	.word	.LC1
	.size	type_4_tag_poller_handler_success, .-type_4_tag_poller_handler_success
	.section	.rodata.type_4_tag_poller_handler_failed.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Operation Failed\000"
	.section	.text.type_4_tag_poller_handler_failed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_failed, %function
type_4_tag_poller_handler_failed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L19
	ldr	r1, .L19+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	ldrb	r2, [r4, #6]	@ zero_extendqisi2
	cmp	r3, #0
	ite	ne
	movne	r3, #4
	moveq	r3, #2
	strb	r3, [r4, #28]
	ldr	r3, [r4, #32]
	strb	r2, [r3]
	add	r2, r4, #36
	ldrd	r5, r3, [r4, #48]
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #4]
	pop	{r3, r4, r5, pc}
.L20:
	.align	2
.L19:
	.word	.LC2
	.word	.LC1
	.size	type_4_tag_poller_handler_failed, .-type_4_tag_poller_handler_failed
	.section	.rodata.type_4_tag_poller_handler_detect_platform.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Detect platform success\000"
.LC4:
	.ascii	"Failed to detect platform\000"
	.section	.text.type_4_tag_poller_handler_detect_platform,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_detect_platform, %function
type_4_tag_poller_handler_detect_platform:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	type_4_tag_poller_detect_platform
	strb	r0, [r4, #6]
	cbnz	r0, .L22
	ldr	r2, .L25
	ldr	r1, .L25+4
	movs	r0, #5
.L24:
	bl	furi_log_print_format
	movs	r3, #3
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L22:
	ldr	r2, .L25+8
	ldr	r1, .L25+4
	movs	r0, #3
	b	.L24
.L26:
	.align	2
.L25:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.size	type_4_tag_poller_handler_detect_platform, .-type_4_tag_poller_handler_detect_platform
	.section	.text.type_4_tag_poller_handler_request_mode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_request_mode, %function
type_4_tag_poller_handler_request_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #32]
	push	{r3, r4, r5, lr}
	movs	r3, #0
	strb	r3, [r0, #28]
	mov	r4, r0
	strb	r3, [r2]
	str	r3, [r2, #4]
	add	r2, r0, #36
	ldrd	r5, r3, [r0, #48]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldr	r3, [r4, #32]
	ldrb	r2, [r3]	@ zero_extendqisi2
	strb	r2, [r4, #5]
	cmp	r2, #1
	mov	r5, r0
	bne	.L28
	ldr	r1, [r3, #4]
	ldr	r0, [r4, #8]
	bl	type_4_tag_copy
.L28:
	movs	r3, #2
	strb	r3, [r4, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	type_4_tag_poller_handler_request_mode, .-type_4_tag_poller_handler_request_mode
	.section	.text.type_4_tag_poller_handler_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_idle, %function
type_4_tag_poller_handler_idle:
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
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	type_4_tag_poller_handler_idle, .-type_4_tag_poller_handler_idle
	.section	.text.type_4_tag_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_free, %function
type_4_tag_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	type_4_tag_free
	ldr	r0, [r4, #12]
	bl	bit_buffer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	type_4_tag_poller_free, .-type_4_tag_poller_free
	.section	.text.type_4_tag_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_alloc, %function
type_4_tag_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #56
	bl	malloc
	str	r5, [r0]
	mov	r4, r0
	bl	type_4_tag_alloc
	str	r0, [r4, #8]
	movs	r0, #251
	bl	bit_buffer_alloc
	str	r0, [r4, #12]
	movs	r0, #251
	bl	bit_buffer_alloc
	add	r3, r4, #20
	str	r3, [r4, #32]
	movs	r3, #13
	strb	r3, [r4, #36]
	add	r3, r4, #28
	str	r0, [r4, #16]
	strd	r4, r3, [r4, #40]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	type_4_tag_poller_alloc, .-type_4_tag_poller_alloc
	.section	.rodata.type_4_tag_poller_handler_select_app.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Select application success\000"
.LC6:
	.ascii	"Failed to select application\000"
	.section	.text.type_4_tag_poller_handler_select_app,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_select_app, %function
type_4_tag_poller_handler_select_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	type_4_tag_poller_select_app
	strb	r0, [r4, #6]
	cbnz	r0, .L33
	ldr	r2, .L36
	ldr	r1, .L36+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #4
.L34:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L33:
	ldr	r2, .L36+8
	ldr	r1, .L36+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r4, #4]
	ldr	r2, .L36+12
	bic	r3, r3, #-16777216
	bic	r3, r3, #255
	cmp	r3, r2
	ite	eq
	moveq	r3, #6
	movne	r3, #10
	b	.L34
.L37:
	.align	2
.L36:
	.word	.LC5
	.word	.LC1
	.word	.LC6
	.word	459008
	.size	type_4_tag_poller_handler_select_app, .-type_4_tag_poller_handler_select_app
	.section	.rodata.type_4_tag_poller_handler_write_ndef.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Write NDEF success\000"
.LC8:
	.ascii	"Failed to write NDEF\000"
	.section	.text.type_4_tag_poller_handler_write_ndef,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_write_ndef, %function
type_4_tag_poller_handler_write_ndef:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	type_4_tag_poller_write_ndef
	strb	r0, [r4, #6]
	cbnz	r0, .L39
	ldr	r2, .L42
	ldr	r1, .L42+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #11
.L40:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L39:
	ldr	r2, .L42+8
	ldr	r1, .L42+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r4, #4]
	ldr	r2, .L42+12
	bic	r3, r3, #-16777216
	bic	r3, r3, #255
	cmp	r3, r2
	ite	eq
	moveq	r3, #8
	movne	r3, #10
	b	.L40
.L43:
	.align	2
.L42:
	.word	.LC7
	.word	.LC1
	.word	.LC8
	.word	459008
	.size	type_4_tag_poller_handler_write_ndef, .-type_4_tag_poller_handler_write_ndef
	.section	.rodata.type_4_tag_poller_handler_create_ndef.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Create NDEF success\000"
.LC10:
	.ascii	"Failed to create NDEF\000"
	.section	.text.type_4_tag_poller_handler_create_ndef,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_create_ndef, %function
type_4_tag_poller_handler_create_ndef:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	type_4_tag_poller_create_ndef
	strb	r0, [r4, #6]
	cbnz	r0, .L45
	ldr	r2, .L47
	ldr	r1, .L47+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #9
.L46:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L45:
	ldr	r2, .L47+8
	ldr	r1, .L47+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #10
	b	.L46
.L48:
	.align	2
.L47:
	.word	.LC9
	.word	.LC1
	.word	.LC10
	.size	type_4_tag_poller_handler_create_ndef, .-type_4_tag_poller_handler_create_ndef
	.section	.rodata.type_4_tag_poller_handler_create_cc.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"Create CC success\000"
.LC12:
	.ascii	"Failed to create CC\000"
	.section	.text.type_4_tag_poller_handler_create_cc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_create_cc, %function
type_4_tag_poller_handler_create_cc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	type_4_tag_poller_create_cc
	strb	r0, [r4, #6]
	cbnz	r0, .L50
	ldr	r2, .L52
	ldr	r1, .L52+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #4
.L51:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L50:
	ldr	r2, .L52+8
	ldr	r1, .L52+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #10
	b	.L51
.L53:
	.align	2
.L52:
	.word	.LC11
	.word	.LC1
	.word	.LC12
	.size	type_4_tag_poller_handler_create_cc, .-type_4_tag_poller_handler_create_cc
	.section	.rodata.type_4_tag_poller_handler_create_app.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Create application success\000"
.LC14:
	.ascii	"Failed to create application\000"
	.section	.text.type_4_tag_poller_handler_create_app,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_create_app, %function
type_4_tag_poller_handler_create_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	type_4_tag_poller_create_app
	strb	r0, [r4, #6]
	cbnz	r0, .L55
	ldr	r2, .L57
	ldr	r1, .L57+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #3
.L56:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L55:
	ldr	r2, .L57+8
	ldr	r1, .L57+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #10
	b	.L56
.L58:
	.align	2
.L57:
	.word	.LC13
	.word	.LC1
	.word	.LC14
	.size	type_4_tag_poller_handler_create_app, .-type_4_tag_poller_handler_create_app
	.section	.rodata.type_4_tag_poller_handler_read_ndef.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"Read NDEF success\000"
.LC16:
	.ascii	"Failed to read NDEF\000"
	.section	.text.type_4_tag_poller_handler_read_ndef,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_read_ndef, %function
type_4_tag_poller_handler_read_ndef:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	type_4_tag_poller_read_ndef
	strb	r0, [r4, #6]
	cbnz	r0, .L60
	ldr	r2, .L62
	ldr	r1, .L62+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #11
.L61:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L60:
	ldr	r2, .L62+8
	ldr	r1, .L62+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #10
	b	.L61
.L63:
	.align	2
.L62:
	.word	.LC15
	.word	.LC1
	.word	.LC16
	.size	type_4_tag_poller_handler_read_ndef, .-type_4_tag_poller_handler_read_ndef
	.section	.rodata.type_4_tag_poller_handler_read_cc.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"Read CC success\000"
.LC18:
	.ascii	"Failed to read CC\000"
	.section	.text.type_4_tag_poller_handler_read_cc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_handler_read_cc, %function
type_4_tag_poller_handler_read_cc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	type_4_tag_poller_read_cc
	strb	r0, [r4, #6]
	cbnz	r0, .L65
	ldr	r2, .L70
	ldr	r1, .L70+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #0
	ite	ne
	movne	r3, #9
	moveq	r3, #5
.L67:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L65:
	ldr	r2, .L70+8
	ldr	r1, .L70+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r4, #4]
	ldr	r2, .L70+12
	bic	r3, r3, #-16777216
	bic	r3, r3, #255
	cmp	r3, r2
	ite	eq
	moveq	r3, #7
	movne	r3, #10
	b	.L67
.L71:
	.align	2
.L70:
	.word	.LC17
	.word	.LC1
	.word	.LC18
	.word	459008
	.size	type_4_tag_poller_handler_read_cc, .-type_4_tag_poller_handler_read_cc
	.global	type_4_tag_poller
	.section	.rodata.type_4_tag_poller,"a"
	.align	2
	.type	type_4_tag_poller, %object
	.size	type_4_tag_poller, 24
type_4_tag_poller:
	.word	type_4_tag_poller_alloc
	.word	type_4_tag_poller_free
	.word	type_4_tag_poller_set_callback
	.word	type_4_tag_poller_run
	.word	type_4_tag_poller_detect
	.word	type_4_tag_poller_get_data
	.section	.rodata.type_4_tag_poller_read_handler,"a"
	.align	2
	.type	type_4_tag_poller_read_handler, %object
	.size	type_4_tag_poller_read_handler, 48
type_4_tag_poller_read_handler:
	.word	type_4_tag_poller_handler_idle
	.word	type_4_tag_poller_handler_request_mode
	.word	type_4_tag_poller_handler_detect_platform
	.word	type_4_tag_poller_handler_select_app
	.word	type_4_tag_poller_handler_read_cc
	.word	type_4_tag_poller_handler_read_ndef
	.word	type_4_tag_poller_handler_create_app
	.word	type_4_tag_poller_handler_create_cc
	.word	type_4_tag_poller_handler_create_ndef
	.word	type_4_tag_poller_handler_write_ndef
	.word	type_4_tag_poller_handler_failed
	.word	type_4_tag_poller_handler_success
