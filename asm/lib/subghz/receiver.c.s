@ Main firmware build of lib/subghz/receiver.c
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
	.file	"receiver.c"
	.text
	.section	.text.subghz_receiver_rx_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_rx_callback, %function
subghz_receiver_rx_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r1, #16]
	mov	r3, r0
	mov	r0, r1
	cbz	r4, .L1
	ldr	r2, [r1, #20]
	mov	r1, r3
	mov	r3, r4
	ldr	r4, [sp], #4
	bx	r3	@ indirect register sibling call
.L1:
	ldr	r4, [sp], #4
	bx	lr
	.size	subghz_receiver_rx_callback, .-subghz_receiver_rx_callback
	.section	.text.subghz_receiver_alloc_init,"ax",%progbits
	.align	1
	.global	subghz_receiver_alloc_init
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_alloc_init, %function
subghz_receiver_alloc_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r0
	movs	r0, #24
	bl	malloc
	movs	r5, #0
	strd	r5, r5, [r0]
	str	r5, [r0, #8]
	mov	r4, r0
	mov	r0, r9
	bl	subghz_environment_get_protocol_registry
	mov	r10, r5
	mov	r8, r0
.L4:
	mov	r0, r8
	bl	subghz_protocol_registry_count
	cmp	r0, r5
	bhi	.L12
	movs	r3, #0
	mov	r0, r4
	strd	r3, r3, [r4, #16]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L12:
	mov	r1, r5
	mov	r0, r8
	bl	subghz_protocol_registry_get_by_index
	ldr	r3, [r0, #12]
	mov	fp, r0
	cbz	r3, .L5
	ldr	r3, [r3]
	cbz	r3, .L5
	ldrd	r7, r2, [r4]
	cmp	r7, r2
	lsl	r6, r7, #2
	add	r7, r7, #1
	bcs	.L6
	ldr	r3, [r4, #8]
	add	r6, r6, r3
.L7:
	str	r10, [r6]	@ unaligned
	ldr	r3, [fp, #12]
	str	r7, [r4]
	ldr	r3, [r3]
	mov	r0, r9
	blx	r3
	str	r0, [r6]
.L5:
	adds	r5, r5, #1
	b	.L4
.L6:
	cmp	r2, #8
	mov	r1, r2
	it	cc
	movcc	r1, #8
	cmp	r2, r1, lsl #1
	lsl	r3, r1, #1
	bcc	.L8
.L10:
	bl	abort
.L8:
	cmp	r3, #1073741824
	str	r3, [sp, #4]
	bcs	.L10
	ldr	r0, [r4, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L10
	ldr	r3, [sp, #4]
	str	r0, [r4, #8]
	str	r3, [r4, #4]
	add	r6, r6, r0
	b	.L7
	.size	subghz_receiver_alloc_init, .-subghz_receiver_alloc_init
	.section	.text.subghz_receiver_free,"ax",%progbits
	.align	1
	.global	subghz_receiver_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_free, %function
subghz_receiver_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima139:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	movs	r4, #0
	strd	r4, r4, [r0, #16]
	mov	r7, r4
.L25:
	ldr	r3, [r5]
	ldr	r6, [r5, #8]
	cmp	r3, r4
	bls	.L24
	ldr	r0, [r6, r4, lsl #2]
	ldr	r3, [r0]
	ldr	r3, [r3, #12]
	ldr	r3, [r3, #4]
	blx	r3
	str	r7, [r6, r4, lsl #2]
	adds	r4, r4, #1
	b	.L25
.L24:
	mov	r0, r6
	bl	free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
	.size	subghz_receiver_free, .-subghz_receiver_free
	.section	.text.subghz_receiver_decode,"ax",%progbits
	.align	1
	.global	subghz_receiver_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_decode, %function
subghz_receiver_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r7, r2
	mov	r4, r0
	cbnz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima185:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldrb	r1, [r3, #16]	@ zero_extendqisi2
	ldrb	r2, [r4, #14]	@ zero_extendqisi2
	tst	r1, r2
	bne	.L28
	ldr	r3, [r3, #12]
	mov	r2, r7
	ldr	r3, [r3, #8]
	mov	r1, r6
	blx	r3
.L28:
	adds	r5, r5, #1
.L27:
	ldr	r3, [r4]
	cmp	r5, r3
	bcs	.L26
	ldr	r3, [r4, #8]
	ldrh	r2, [r4, #12]
	ldr	r0, [r3, r5, lsl #2]
	ldr	r3, [r0]
	ldrh	r1, [r3, #6]
	tst	r1, r2
	bne	.L30
	b	.L28
.L31:
	movs	r5, #0
	b	.L27
.L26:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	subghz_receiver_decode, .-subghz_receiver_decode
	.section	.text.subghz_receiver_reset,"ax",%progbits
	.align	1
	.global	subghz_receiver_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_reset, %function
subghz_receiver_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L35
	mov	ip, #2
	.syntax unified
	sukima244:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	movs	r5, #0
.L33:
	ldr	r3, [r4]
	cmp	r5, r3
	bcs	.L32
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r5, lsl #2]
	ldr	r3, [r0]
	ldr	r3, [r3, #12]
	ldr	r3, [r3, #12]
	blx	r3
	adds	r5, r5, #1
	b	.L33
.L32:
	pop	{r3, r4, r5, pc}
	.size	subghz_receiver_reset, .-subghz_receiver_reset
	.section	.text.subghz_receiver_set_rx_callback,"ax",%progbits
	.align	1
	.global	subghz_receiver_set_rx_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_set_rx_callback, %function
subghz_receiver_set_rx_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima283:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	ldr	r8, .L40
	movs	r5, #0
.L37:
	ldr	r3, [r4]
	cmp	r5, r3
	bcs	.L38
	ldr	r3, [r4, #8]
	mov	r2, r4
	ldr	r0, [r3, r5, lsl #2]
	mov	r1, r8
	bl	subghz_protocol_decoder_base_set_decoder_callback
	adds	r5, r5, #1
	b	.L37
.L38:
	strd	r7, r6, [r4, #16]
	pop	{r4, r5, r6, r7, r8, pc}
.L41:
	.align	2
.L40:
	.word	subghz_receiver_rx_callback
	.size	subghz_receiver_set_rx_callback, .-subghz_receiver_set_rx_callback
	.section	.text.subghz_receiver_set_filter,"ax",%progbits
	.align	1
	.global	subghz_receiver_set_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_set_filter, %function
subghz_receiver_set_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L43
	mov	ip, #2
	.syntax unified
	sukima326:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	strh	r1, [r0, #12]	@ movhi
	pop	{r3, pc}
	.size	subghz_receiver_set_filter, .-subghz_receiver_set_filter
	.section	.text.subghz_receiver_set_ignore_filter,"ax",%progbits
	.align	1
	.global	subghz_receiver_set_ignore_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_set_ignore_filter, %function
subghz_receiver_set_ignore_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #14]
	bx	lr
	.size	subghz_receiver_set_ignore_filter, .-subghz_receiver_set_ignore_filter
	.section	.text.subghz_receiver_search_decoder_base_by_name,"ax",%progbits
	.align	1
	.global	subghz_receiver_search_decoder_base_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_search_decoder_base_by_name, %function
subghz_receiver_search_decoder_base_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r4, r0
	cbnz	r0, .L46
	mov	ip, #2
	.syntax unified
	sukima358:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	movs	r6, #0
	b	.L45
.L46:
	ldr	r8, [r0]
	movs	r5, #0
.L48:
	cmp	r8, r5
	beq	.L49
	ldr	r3, [r4, #8]
	ldr	r6, [r3, r5, lsl #2]
	ldr	r3, [r6]
	mov	r1, r7
	ldr	r0, [r3]
	bl	strcmp
	adds	r5, r5, #1
	cmp	r0, #0
	bne	.L48
.L45:
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
	.size	subghz_receiver_search_decoder_base_by_name, .-subghz_receiver_search_decoder_base_by_name
