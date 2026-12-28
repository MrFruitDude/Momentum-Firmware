@ Main firmware build of lib/nfc/protocols/mf_plus/mf_plus_poller.c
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
	.file	"mf_plus_poller.c"
	.text
	.section	.text.mf_plus_poller_get_data,"ax",%progbits
	.align	1
	.global	mf_plus_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_get_data, %function
mf_plus_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	mf_plus_poller_get_data, .-mf_plus_poller_get_data
	.section	.text.mf_plus_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_set_callback, %function
mf_plus_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #56]
	bx	lr
	.size	mf_plus_poller_set_callback, .-mf_plus_poller_set_callback
	.section	.text.mf_plus_poller_alloc,"ax",%progbits
	.align	1
	.global	mf_plus_poller_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_alloc, %function
mf_plus_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #64
	bl	malloc
	str	r5, [r0]
	mov	r4, r0
	bl	mf_plus_alloc
	str	r0, [r4, #4]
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
	movs	r3, #8
	strb	r3, [r4, #32]
	add	r3, r4, #44
	strd	r4, r3, [r4, #36]
	add	r3, r4, #52
	str	r0, [r4, #24]
	str	r3, [r4, #48]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	mf_plus_poller_alloc, .-mf_plus_poller_alloc
	.section	.text.mf_plus_poller_free,"ax",%progbits
	.align	1
	.global	mf_plus_poller_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_free, %function
mf_plus_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	ldr	r0, [r4, #20]
	bl	bit_buffer_free
	ldr	r0, [r4, #24]
	bl	bit_buffer_free
	ldr	r0, [r4, #4]
	bl	mf_plus_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_plus_poller_free, .-mf_plus_poller_free
	.section	.text.mf_plus_poller_handler_read_version,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_handler_read_version, %function
mf_plus_poller_handler_read_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #4]
	push	{r4, lr}
	adds	r1, r1, #4
	mov	r4, r0
	bl	mf_plus_poller_read_version
	cmp	r0, #0
	ite	ne
	movne	r3, #3
	moveq	r3, #2
	strb	r3, [r4, #8]
	movs	r0, #0
	pop	{r4, pc}
	.size	mf_plus_poller_handler_read_version, .-mf_plus_poller_handler_read_version
	.section	.text.mf_plus_poller_handler_parse_version,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_handler_parse_version, %function
mf_plus_poller_handler_parse_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	iso14443_4a_poller_get_data
	ldr	r1, [r4, #4]
	bl	mf_plus_get_type_from_version
	cbz	r0, .L10
	strb	r0, [r4, #28]
	movs	r3, #4
.L9:
	strb	r3, [r4, #8]
	movs	r0, #0
	pop	{r4, pc}
.L10:
	movs	r3, #5
	b	.L9
	.size	mf_plus_poller_handler_parse_version, .-mf_plus_poller_handler_parse_version
	.section	.text.mf_plus_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_detect, %function
mf_plus_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L14
	ldr	r1, [r4, #4]
	mov	r0, r4
	adds	r1, r1, #4
	bl	mf_plus_poller_read_version
	cbnz	r0, .L13
	ldr	r0, [r4]
	bl	iso14443_4a_poller_get_data
	ldr	r1, [r4, #4]
	bl	mf_plus_get_type_from_version
.L12:
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L13:
	ldr	r0, [r4]
	bl	iso14443_4a_poller_get_data
	ldr	r1, [r4, #4]
	bl	mf_plus_get_type_from_iso4
	b	.L12
.L14:
	movs	r0, #1
	b	.L12
	.size	mf_plus_poller_detect, .-mf_plus_poller_detect
	.section	.text.mf_plus_poller_handler_parse_iso4,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_handler_parse_iso4, %function
mf_plus_poller_handler_parse_iso4:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	iso14443_4a_poller_get_data
	ldr	r1, [r4, #4]
	bl	mf_plus_get_type_from_iso4
	cbz	r0, .L17
	strb	r0, [r4, #28]
	movs	r3, #4
.L16:
	strb	r3, [r4, #8]
	movs	r0, #0
	pop	{r4, pc}
.L17:
	movs	r3, #5
	b	.L16
	.size	mf_plus_poller_handler_parse_iso4, .-mf_plus_poller_handler_parse_iso4
	.section	.rodata.mf_plus_poller_handler_read_success.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Read success\000"
.LC1:
	.ascii	"MfPlusPoller\000"
	.section	.text.mf_plus_poller_handler_read_success,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_handler_read_success, %function
mf_plus_poller_handler_read_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r2, .L19
	ldr	r1, .L19+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #0
	strb	r3, [r4, #44]
	ldrd	r5, r3, [r4, #56]
	adds	r4, r4, #32
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L20:
	.align	2
.L19:
	.word	.LC0
	.word	.LC1
	.size	mf_plus_poller_handler_read_success, .-mf_plus_poller_handler_read_success
	.section	.rodata.mf_plus_poller_handler_read_failed.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Read failed\000"
	.section	.text.mf_plus_poller_handler_read_failed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_handler_read_failed, %function
mf_plus_poller_handler_read_failed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L22
	ldr	r1, .L22+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #1
	strb	r3, [r4, #44]
	ldr	r3, [r4, #48]
	ldrb	r2, [r4, #28]	@ zero_extendqisi2
	strb	r2, [r3]
	add	r2, r4, #32
	ldrd	r5, r3, [r4, #56]
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #8]
	pop	{r3, r4, r5, pc}
.L23:
	.align	2
.L22:
	.word	.LC2
	.word	.LC1
	.size	mf_plus_poller_handler_read_failed, .-mf_plus_poller_handler_read_failed
	.section	.text.mf_plus_poller_handler_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_handler_idle, %function
mf_plus_poller_handler_idle:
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
	ldr	r3, [r4, #4]
	ldr	r0, [r4]
	ldr	r5, [r3]
	bl	iso14443_4a_poller_get_data
	mov	r1, r0
	mov	r0, r5
	bl	iso14443_4a_copy
	movs	r3, #1
	strb	r3, [r4, #8]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	mf_plus_poller_handler_idle, .-mf_plus_poller_handler_idle
	.section	.text.mf_plus_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_run, %function
mf_plus_poller_run:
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
	bne	.L26
	ldrb	r2, [r0, #8]	@ zero_extendqisi2
	ldr	r3, .L28
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	r3
.L26:
	cbnz	r3, .L27
	movs	r3, #1
	strb	r3, [r0, #44]
	ldrd	r4, r3, [r0, #56]
	adds	r0, r0, #32
	ldm	r0, {r0, r1, r2}
	mov	ip, r4
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	ip
.L27:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
.L29:
	.align	2
.L28:
	.word	mf_plus_poller_read_handler
	.size	mf_plus_poller_run, .-mf_plus_poller_run
	.global	mf_plus_poller
	.section	.rodata.mf_plus_poller,"a"
	.align	2
	.type	mf_plus_poller, %object
	.size	mf_plus_poller, 24
mf_plus_poller:
	.word	mf_plus_poller_alloc
	.word	mf_plus_poller_free
	.word	mf_plus_poller_set_callback
	.word	mf_plus_poller_run
	.word	mf_plus_poller_detect
	.word	mf_plus_poller_get_data
	.section	.rodata.mf_plus_poller_read_handler,"a"
	.align	2
	.type	mf_plus_poller_read_handler, %object
	.size	mf_plus_poller_read_handler, 24
mf_plus_poller_read_handler:
	.word	mf_plus_poller_handler_idle
	.word	mf_plus_poller_handler_read_version
	.word	mf_plus_poller_handler_parse_version
	.word	mf_plus_poller_handler_parse_iso4
	.word	mf_plus_poller_handler_read_failed
	.word	mf_plus_poller_handler_read_success
