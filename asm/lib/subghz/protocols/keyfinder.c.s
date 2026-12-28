@ Main firmware build of lib/subghz/protocols/keyfinder.c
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
	.file	"keyfinder.c"
	.text
	.section	.text.subghz_protocol_encoder_keyfinder_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keyfinder_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keyfinder_stop, %function
subghz_protocol_encoder_keyfinder_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_keyfinder_stop, .-subghz_protocol_encoder_keyfinder_stop
	.section	.text.subghz_protocol_encoder_keyfinder_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keyfinder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keyfinder_yield, %function
subghz_protocol_encoder_keyfinder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	cbz	r1, .L3
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbnz	r3, .L4
.L3:
	movs	r3, #0
	strb	r3, [r0, #4]
	mov	r0, r3
	bfi	r0, r3, #30, #2
.L5:
	pop	{r4, pc}
.L4:
	ldr	r2, [r0, #12]
	ldr	r3, [r0, #20]
	ldr	r4, [r0, #16]
	ldr	r3, [r3, r2, lsl #2]
	adds	r2, r2, #1
	cmp	r2, r4
	str	r2, [r0, #12]
	bne	.L6
	ldr	r2, .L11
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	cbnz	r2, .L7
	subs	r1, r1, #1
	str	r1, [r0, #8]
.L7:
	movs	r2, #0
	str	r2, [r0, #12]
.L6:
	mov	r0, r3
	b	.L5
.L12:
	.align	2
.L11:
	.word	subghz_block_generic_global
	.size	subghz_protocol_encoder_keyfinder_yield, .-subghz_protocol_encoder_keyfinder_yield
	.section	.text.subghz_protocol_decoder_keyfinder_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_reset, %function
subghz_protocol_decoder_keyfinder_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_keyfinder_reset, .-subghz_protocol_decoder_keyfinder_reset
	.section	.rodata.subghz_protocol_encoder_keyfinder_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"KeyFinder\000"
	.section	.text.subghz_protocol_encoder_keyfinder_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keyfinder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keyfinder_alloc, %function
subghz_protocol_encoder_keyfinder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #5
	str	r3, [r0, #8]
	movs	r3, #60
	mov	r4, r0
	str	r3, [r0, #16]
	movs	r0, #240
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_keyfinder
	.word	.LC0
	.size	subghz_protocol_encoder_keyfinder_alloc, .-subghz_protocol_encoder_keyfinder_alloc
	.section	.text.subghz_protocol_decoder_keyfinder_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_alloc, %function
subghz_protocol_decoder_keyfinder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_keyfinder
	.word	.LC0
	.size	subghz_protocol_decoder_keyfinder_alloc, .-subghz_protocol_decoder_keyfinder_alloc
	.section	.text.subghz_protocol_encoder_keyfinder_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keyfinder_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keyfinder_free, %function
subghz_protocol_encoder_keyfinder_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_keyfinder_free, .-subghz_protocol_encoder_keyfinder_free
	.section	.text.subghz_protocol_decoder_keyfinder_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_free, %function
subghz_protocol_decoder_keyfinder_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_keyfinder_free, .-subghz_protocol_decoder_keyfinder_free
	.section	.text.subghz_protocol_decoder_keyfinder_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_deserialize, %function
subghz_protocol_decoder_keyfinder_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #24
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_keyfinder_deserialize, .-subghz_protocol_decoder_keyfinder_deserialize
	.section	.rodata.subghz_protocol_encoder_keyfinder_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_keyfinder_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keyfinder_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keyfinder_deserialize, %function
subghz_protocol_encoder_keyfinder_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #24
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	add	r0, r0, r2
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L23
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	ldr	r1, .L31
	bl	flipper_format_read_uint32
	ldrd	ip, lr, [r4, #32]
	lsr	r3, ip, #4
	orr	r3, r3, lr, lsl #28
	ldrb	r0, [r4, #52]	@ zero_extendqisi2
	str	r3, [r4, #48]
	ldr	r2, [r4, #20]
	and	r3, ip, #15
	strb	r3, [r4, #54]
	mov	r6, r5
	subs	r3, r0, #1
.L25:
	adds	r1, r3, #1
	add	r9, r2, r6
	add	r8, r6, #4
	bne	.L27
	add	r6, r2, #24
	add	r3, r2, r0, lsl #3
	lsls	r1, r0, #1
	ldr	ip, .L31+12
	add	r0, r6, r0, lsl #3
	ldr	r6, .L31+4
	mov	r7, r3
.L28:
	strd	r6, ip, [r3]
	adds	r3, r3, #8
	cmp	r0, r3
	bne	.L28
	adds	r3, r1, #7
	ldr	r0, .L31+8
	str	r6, [r7, #24]
	adds	r1, r1, #8
	str	r0, [r2, r3, lsl #2]
	movs	r3, #1
	str	r1, [r4, #16]
	strb	r3, [r4, #4]
.L23:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L27:
	rsb	r10, r3, #32
	sub	r7, r3, #32
	lsr	r1, ip, r3
	lsl	r10, lr, r10
	lsr	r7, lr, r7
	orr	r1, r1, r10
	orrs	r1, r1, r7
	lsls	r7, r1, #31
	ittee	pl
	movpl	r7, #1200
	movpl	r1, #400
	movmi	r7, #400
	movmi	r1, #1200
	orr	r7, r7, #-2147483648
	orr	r1, r1, #1073741824
	str	r7, [r9]
	adds	r6, r6, #8
	str	r1, [r2, r8]
	subs	r3, r3, #1
	b	.L25
.L32:
	.align	2
.L31:
	.word	.LC1
	.word	-2147483248
	.word	1073745824
	.word	1073742224
	.size	subghz_protocol_encoder_keyfinder_deserialize, .-subghz_protocol_encoder_keyfinder_deserialize
	.section	.text.subghz_protocol_decoder_keyfinder_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_feed, %function
subghz_protocol_decoder_keyfinder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	mov	r4, r0
	cmp	r3, #3
	bhi	.L33
	tbb	[pc, r3]
.L36:
	.byte	(.L39-.L36)/2
	.byte	(.L38-.L36)/2
	.byte	(.L37-.L36)/2
	.byte	(.L35-.L36)/2
	.p2align 1
.L39:
	cbnz	r1, .L33
	ldr	r3, [sp, #4]
	cmp	r3, #4000
	ldr	r3, [sp, #4]
	movw	r2, #749
	ite	cc
	rsbcc	r3, r3, #4000
	subcs	r3, r3, #4000
	cmp	r3, r2
	bhi	.L33
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L72:
	movs	r3, #1
	b	.L71
.L38:
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #24
	bne	.L44
	ldr	r3, [sp, #4]
	cbz	r1, .L45
	cmp	r3, #400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #149
	bhi	.L49
	ldrb	r3, [r0, #88]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #4
	strb	r3, [r0, #88]
	bne	.L33
	movs	r3, #3
	str	r3, [r0, #16]
	movs	r3, #0
	strb	r3, [r0, #88]
.L33:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L45:
	cmp	r3, #400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #149
	bls	.L33
.L49:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	strb	r3, [r4, #88]
.L71:
	str	r3, [r4, #16]
	b	.L33
.L44:
	cbz	r1, .L53
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
	b	.L71
.L37:
	cbnz	r1, .L53
	ldr	r3, [r0, #20]
	cmp	r3, #400
	bcs	.L54
	rsb	r2, r3, #400
	cmp	r2, #149
	bls	.L55
.L53:
	movs	r3, #0
	b	.L71
.L54:
	sub	r2, r3, #400
	cmp	r2, #149
	bhi	.L56
.L55:
	ldr	r2, [sp, #4]
	cmp	r2, #1200
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #1200
	subcs	r2, r2, #1200
	cmp	r2, #149
	bhi	.L56
	movs	r1, #1
.L70:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L72
.L56:
	cmp	r3, #1200
	ite	cc
	rsbcc	r3, r3, #1200
	subcs	r3, r3, #1200
	cmp	r3, #149
	bhi	.L53
	ldr	r3, [sp, #4]
	cmp	r3, #400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #149
	bhi	.L53
	movs	r1, #0
	b	.L70
.L35:
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #24
	bne	.L49
	ldrd	r0, [r0, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L49
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L49
	.size	subghz_protocol_decoder_keyfinder_feed, .-subghz_protocol_decoder_keyfinder_feed
	.section	.text.subghz_protocol_decoder_keyfinder_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_get_hash_data, %function
subghz_protocol_decoder_keyfinder_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data
	.size	subghz_protocol_decoder_keyfinder_get_hash_data, .-subghz_protocol_decoder_keyfinder_get_hash_data
	.section	.text.subghz_protocol_decoder_keyfinder_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_serialize, %function
subghz_protocol_decoder_keyfinder_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_keyfinder_serialize, .-subghz_protocol_decoder_keyfinder_serialize
	.section	.rodata.subghz_protocol_decoder_keyfinder_get_string.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"%s %db\015\012Key: 0x%06lX\015\012Yek: 0x%06lX\015\012"
	.ascii	"Serial: 0x%05lX\015\012ID: 0x%0X\000"
	.section	.text.subghz_protocol_decoder_keyfinder_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_get_string, %function
subghz_protocol_decoder_keyfinder_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r0, #48]
	lsrs	r3, r0, #4
	orr	r3, r3, r1, lsl #28
	str	r3, [r4, #64]
	and	r3, r0, #15
	sub	sp, sp, #20
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	strb	r3, [r4, #70]
	bl	subghz_protocol_blocks_reverse_key
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldr	r3, [r4, #64]
	str	r3, [sp, #8]
	bic	r0, r0, #-16777216
	str	r0, [sp, #4]
	ldr	r3, [r4, #48]
	ldr	r1, .L76
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L77:
	.align	2
.L76:
	.word	.LC2
	.size	subghz_protocol_decoder_keyfinder_get_string, .-subghz_protocol_decoder_keyfinder_get_string
	.global	subghz_protocol_keyfinder
	.section	.rodata.subghz_protocol_keyfinder,"a"
	.align	2
	.type	subghz_protocol_keyfinder, %object
	.size	subghz_protocol_keyfinder, 20
subghz_protocol_keyfinder:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_keyfinder_encoder
	.word	subghz_protocol_keyfinder_decoder
	.space	4
	.global	subghz_protocol_keyfinder_encoder
	.section	.rodata.subghz_protocol_keyfinder_encoder,"a"
	.align	2
	.type	subghz_protocol_keyfinder_encoder, %object
	.size	subghz_protocol_keyfinder_encoder, 20
subghz_protocol_keyfinder_encoder:
	.word	subghz_protocol_encoder_keyfinder_alloc
	.word	subghz_protocol_encoder_keyfinder_free
	.word	subghz_protocol_encoder_keyfinder_deserialize
	.word	subghz_protocol_encoder_keyfinder_stop
	.word	subghz_protocol_encoder_keyfinder_yield
	.global	subghz_protocol_keyfinder_decoder
	.section	.rodata.subghz_protocol_keyfinder_decoder,"a"
	.align	2
	.type	subghz_protocol_keyfinder_decoder, %object
	.size	subghz_protocol_keyfinder_decoder, 40
subghz_protocol_keyfinder_decoder:
	.word	subghz_protocol_decoder_keyfinder_alloc
	.word	subghz_protocol_decoder_keyfinder_free
	.word	subghz_protocol_decoder_keyfinder_feed
	.word	subghz_protocol_decoder_keyfinder_reset
	.word	subghz_protocol_decoder_keyfinder_get_hash_data
	.word	subghz_protocol_decoder_keyfinder_get_string
	.word	subghz_protocol_decoder_keyfinder_serialize
	.word	subghz_protocol_decoder_keyfinder_deserialize
	.space	8
