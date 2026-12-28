@ Main firmware build of lib/nfc/protocols/st25tb/st25tb_poller.c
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
	.file	"st25tb_poller.c"
	.text
	.section	.text.st25tb_poller_get_data,"ax",%progbits
	.align	1
	.global	st25tb_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_get_data, %function
st25tb_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	st25tb_poller_get_data, .-st25tb_poller_get_data
	.section	.text.st25tb_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_set_callback, %function
st25tb_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #60]
	bx	lr
	.size	st25tb_poller_set_callback, .-st25tb_poller_set_callback
	.section	.text.st25tb_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_run, %function
st25tb_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #16
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L4
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r3, .L5
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #16
	@ sp needed
	bx	r3
.L4:
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	bx	lr
.L6:
	.align	2
.L5:
	.word	st25tb_poller_state_handlers
	.size	st25tb_poller_run, .-st25tb_poller_run
	.section	.text.st25tb_poller_success_handler,"ax",%progbits
	.align	1
	.global	st25tb_poller_success_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_success_handler, %function
st25tb_poller_success_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #3
	strb	r3, [r0, #40]
	add	r2, r0, #28
	ldrd	r5, r3, [r0, #60]
	mov	r4, r0
	ldm	r2, {r0, r1, r2}
	blx	r5
	mov	r5, r0
	movs	r0, #100
	bl	furi_delay_ms
	movs	r3, #1
	strb	r3, [r4, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	st25tb_poller_success_handler, .-st25tb_poller_success_handler
	.section	.text.st25tb_poller_failure_handler,"ax",%progbits
	.align	1
	.global	st25tb_poller_failure_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_failure_handler, %function
st25tb_poller_failure_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #2
	strb	r3, [r0, #40]
	add	r2, r0, #28
	ldrd	r5, r3, [r0, #60]
	mov	r4, r0
	ldm	r2, {r0, r1, r2}
	blx	r5
	mov	r5, r0
	movs	r0, #100
	bl	furi_delay_ms
	movs	r3, #0
	strb	r3, [r4, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	st25tb_poller_failure_handler, .-st25tb_poller_failure_handler
	.section	.text.st25tb_poller_write_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_write_handler, %function
st25tb_poller_write_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r1, [r0, #24]
	ldrb	r2, [r0, #20]	@ zero_extendqisi2
	mov	r4, r0
	bl	st25tb_poller_write_block
	cbnz	r0, .L10
	movs	r3, #4
	strb	r3, [r4, #4]
.L11:
	movs	r0, #0
	pop	{r4, pc}
.L10:
	movs	r3, #5
	strb	r3, [r4, #4]
	strb	r0, [r4, #48]
	b	.L11
	.size	st25tb_poller_write_handler, .-st25tb_poller_write_handler
	.section	.rodata.st25tb_poller_read_handler.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Failed to read OTP block\000"
.LC1:
	.ascii	"ST25TBPoller\000"
.LC2:
	.ascii	"Failed to read block %d\000"
	.section	.text.st25tb_poller_read_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_read_handler, %function
st25tb_poller_read_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #8]
	mov	r4, r0
	ldrb	r0, [r3, #8]	@ zero_extendqisi2
	bl	st25tb_get_block_count
	ldrb	r2, [r4, #20]	@ zero_extendqisi2
	ldr	r1, [r4, #8]
	cmp	r2, r0
	bne	.L13
	movs	r2, #255
	add	r1, r1, #524
	mov	r0, r4
	bl	st25tb_poller_read_block
	mov	r5, r0
	cbz	r0, .L14
	ldr	r2, .L18
	ldr	r1, .L18+4
	movs	r0, #2
	bl	furi_log_print_format
.L17:
	movs	r3, #5
	strb	r3, [r4, #4]
	strb	r5, [r4, #48]
	b	.L15
.L14:
	movs	r3, #4
	strb	r3, [r4, #4]
.L15:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L13:
	adds	r3, r2, #3
	add	r1, r1, r3, lsl #2
	mov	r0, r4
	bl	st25tb_poller_read_block
	ldrb	r3, [r4, #20]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r0, .L16
	ldr	r2, .L18+8
	ldr	r1, .L18+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L17
.L16:
	adds	r3, r3, #1
	strb	r3, [r4, #20]
	b	.L15
.L19:
	.align	2
.L18:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	st25tb_poller_read_handler, .-st25tb_poller_read_handler
	.section	.text.st25tb_poller_request_mode_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_request_mode_handler, %function
st25tb_poller_request_mode_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #1
	strb	r3, [r0, #40]
	mov	r4, r0
	add	r2, r0, #28
	ldrd	r5, r3, [r0, #60]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L21
	mov	ip, #2
	.syntax unified
	sukima237:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	cbnz	r3, .L22
	movs	r2, #2
	strb	r2, [r4, #4]
	strb	r3, [r4, #20]
.L23:
	pop	{r3, r4, r5, pc}
.L22:
	movs	r3, #3
	strb	r3, [r4, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	strb	r3, [r4, #20]
	ldr	r3, [r4, #56]
	str	r3, [r4, #24]
	b	.L23
	.size	st25tb_poller_request_mode_handler, .-st25tb_poller_request_mode_handler
	.section	.text.st25tb_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_free, %function
st25tb_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	ldr	r0, [r4, #8]
	bl	st25tb_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	st25tb_poller_free, .-st25tb_poller_free
	.section	.text.st25tb_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_alloc, %function
st25tb_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #68
	bl	malloc
	str	r5, [r0]
	movs	r5, #0
	mov	r4, r0
	strb	r5, [r0, #4]
	movs	r0, #16
	bl	bit_buffer_alloc
	str	r0, [r4, #12]
	movs	r0, #16
	bl	bit_buffer_alloc
	movs	r2, #1
	str	r0, [r4, #16]
	mov	r1, r5
	ldr	r0, [r4]
	bl	nfc_config
	ldr	r0, [r4]
	movw	r1, #5000
	bl	nfc_set_guard_time_us
	ldr	r0, [r4]
	movw	r1, #8494
	bl	nfc_set_fdt_poll_fc
	ldr	r0, [r4]
	mov	r1, #1280
	bl	nfc_set_fdt_poll_poll_us
	bl	st25tb_alloc
	add	r3, r4, #48
	str	r3, [r4, #44]
	movs	r3, #11
	strb	r3, [r4, #28]
	add	r3, r4, #40
	str	r0, [r4, #8]
	strd	r4, r3, [r4, #32]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	st25tb_poller_alloc, .-st25tb_poller_alloc
	.section	.text.st25tb_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_detect, %function
st25tb_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L28
	movs	r1, #0
	bl	st25tb_poller_initiate
	clz	r0, r0
	lsrs	r0, r0, #5
.L27:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L28:
	movs	r0, #0
	b	.L27
	.size	st25tb_poller_detect, .-st25tb_poller_detect
	.section	.text.st25tb_poller_select_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_select_handler, %function
st25tb_poller_select_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #0
	mov	r4, r0
	bl	st25tb_poller_select
	cbz	r0, .L30
	movs	r3, #5
	strb	r0, [r4, #48]
	strb	r3, [r4, #4]
	movs	r0, #0
.L31:
	pop	{r3, r4, r5, pc}
.L30:
	ldr	r2, [r4, #8]
	strb	r0, [r4, #40]
	ldr	r3, [r4, #44]
	ldrb	r2, [r2, #8]	@ zero_extendqisi2
	strb	r2, [r3]
	add	r2, r4, #28
	ldrd	r5, r3, [r4, #60]
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L31
	.size	st25tb_poller_select_handler, .-st25tb_poller_select_handler
	.global	nfc_poller_st25tb
	.section	.rodata.nfc_poller_st25tb,"a"
	.align	2
	.type	nfc_poller_st25tb, %object
	.size	nfc_poller_st25tb, 24
nfc_poller_st25tb:
	.word	st25tb_poller_alloc
	.word	st25tb_poller_free
	.word	st25tb_poller_set_callback
	.word	st25tb_poller_run
	.word	st25tb_poller_detect
	.word	st25tb_poller_get_data
	.section	.rodata.st25tb_poller_state_handlers,"a"
	.align	2
	.type	st25tb_poller_state_handlers, %object
	.size	st25tb_poller_state_handlers, 24
st25tb_poller_state_handlers:
	.word	st25tb_poller_select_handler
	.word	st25tb_poller_request_mode_handler
	.word	st25tb_poller_read_handler
	.word	st25tb_poller_write_handler
	.word	st25tb_poller_success_handler
	.word	st25tb_poller_failure_handler
