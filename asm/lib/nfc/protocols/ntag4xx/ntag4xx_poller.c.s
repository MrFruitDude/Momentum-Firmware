@ Main firmware build of lib/nfc/protocols/ntag4xx/ntag4xx_poller.c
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
	.file	"ntag4xx_poller.c"
	.text
	.section	.text.ntag4xx_poller_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_get_data, %function
ntag4xx_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	ntag4xx_poller_get_data, .-ntag4xx_poller_get_data
	.section	.text.ntag4xx_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_set_callback, %function
ntag4xx_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #52]
	bx	lr
	.size	ntag4xx_poller_set_callback, .-ntag4xx_poller_set_callback
	.section	.text.ntag4xx_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_detect, %function
ntag4xx_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L5
	ldr	r1, [r0, #8]
	adds	r1, r1, #4
	bl	ntag4xx_poller_read_version
	clz	r0, r0
	lsrs	r0, r0, #5
.L4:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L5:
	movs	r0, #0
	b	.L4
	.size	ntag4xx_poller_detect, .-ntag4xx_poller_detect
	.section	.rodata.ntag4xx_poller_handler_read_success.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Read success\000"
.LC1:
	.ascii	"Ntag4xxPoller\000"
	.section	.text.ntag4xx_poller_handler_read_success,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_handler_read_success, %function
ntag4xx_poller_handler_read_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r2, .L7
	ldr	r1, .L7+4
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
.L8:
	.align	2
.L7:
	.word	.LC0
	.word	.LC1
	.size	ntag4xx_poller_handler_read_success, .-ntag4xx_poller_handler_read_success
	.section	.rodata.ntag4xx_poller_handler_read_failed.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Read Failed\000"
	.section	.text.ntag4xx_poller_handler_read_failed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_handler_read_failed, %function
ntag4xx_poller_handler_read_failed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L10
	ldr	r1, .L10+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #1
	strb	r3, [r4, #32]
	ldr	r3, [r4, #36]
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	strb	r2, [r3]
	add	r2, r4, #40
	ldrd	r5, r3, [r4, #52]
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #4]
	pop	{r3, r4, r5, pc}
.L11:
	.align	2
.L10:
	.word	.LC2
	.word	.LC1
	.size	ntag4xx_poller_handler_read_failed, .-ntag4xx_poller_handler_read_failed
	.section	.text.ntag4xx_poller_handler_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_handler_idle, %function
ntag4xx_poller_handler_idle:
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
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	ntag4xx_poller_handler_idle, .-ntag4xx_poller_handler_idle
	.section	.text.ntag4xx_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_free, %function
ntag4xx_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	ntag4xx_free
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
	.size	ntag4xx_poller_free, .-ntag4xx_poller_free
	.section	.text.ntag4xx_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_alloc, %function
ntag4xx_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #60
	bl	malloc
	str	r5, [r0]
	mov	r4, r0
	bl	ntag4xx_alloc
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
	movs	r3, #12
	strb	r3, [r4, #40]
	add	r3, r4, #32
	str	r0, [r4, #24]
	strd	r4, r3, [r4, #44]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	ntag4xx_poller_alloc, .-ntag4xx_poller_alloc
	.section	.text.ntag4xx_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_run, %function
ntag4xx_poller_run:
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
	bne	.L16
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r3, .L18
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	r3
.L16:
	cbnz	r3, .L17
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
.L17:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
.L19:
	.align	2
.L18:
	.word	ntag4xx_poller_read_handler
	.size	ntag4xx_poller_run, .-ntag4xx_poller_run
	.section	.rodata.ntag4xx_poller_handler_read_version.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Read version success\000"
.LC4:
	.ascii	"Failed to read version\000"
	.section	.text.ntag4xx_poller_handler_read_version,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_handler_read_version, %function
ntag4xx_poller_handler_read_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	adds	r1, r1, #4
	mov	r4, r0
	bl	ntag4xx_poller_read_version
	strb	r0, [r4, #5]
	cbnz	r0, .L21
	ldr	r2, .L23
	ldr	r1, .L23+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #3
.L22:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L21:
	ldr	r2, .L23+8
	ldr	r1, .L23+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_4a_poller_halt
	movs	r3, #2
	b	.L22
.L24:
	.align	2
.L23:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.size	ntag4xx_poller_handler_read_version, .-ntag4xx_poller_handler_read_version
	.global	ntag4xx_poller
	.section	.rodata.ntag4xx_poller,"a"
	.align	2
	.type	ntag4xx_poller, %object
	.size	ntag4xx_poller, 24
ntag4xx_poller:
	.word	ntag4xx_poller_alloc
	.word	ntag4xx_poller_free
	.word	ntag4xx_poller_set_callback
	.word	ntag4xx_poller_run
	.word	ntag4xx_poller_detect
	.word	ntag4xx_poller_get_data
	.section	.rodata.ntag4xx_poller_read_handler,"a"
	.align	2
	.type	ntag4xx_poller_read_handler, %object
	.size	ntag4xx_poller_read_handler, 16
ntag4xx_poller_read_handler:
	.word	ntag4xx_poller_handler_idle
	.word	ntag4xx_poller_handler_read_version
	.word	ntag4xx_poller_handler_read_failed
	.word	ntag4xx_poller_handler_read_success
