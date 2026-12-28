@ Main firmware build of lib/subghz/protocols/hormann.c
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
	.file	"hormann.c"
	.text
	.section	.text.subghz_protocol_encoder_hormann_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hormann_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hormann_stop, %function
subghz_protocol_encoder_hormann_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_hormann_stop, .-subghz_protocol_encoder_hormann_stop
	.section	.text.subghz_protocol_encoder_hormann_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hormann_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hormann_yield, %function
subghz_protocol_encoder_hormann_yield:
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
	.size	subghz_protocol_encoder_hormann_yield, .-subghz_protocol_encoder_hormann_yield
	.section	.text.subghz_protocol_decoder_hormann_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hormann_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hormann_reset, %function
subghz_protocol_decoder_hormann_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_hormann_reset, .-subghz_protocol_decoder_hormann_reset
	.section	.rodata.subghz_protocol_encoder_hormann_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Hormann HSM\000"
	.section	.text.subghz_protocol_encoder_hormann_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hormann_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hormann_alloc, %function
subghz_protocol_encoder_hormann_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #1
	str	r3, [r0, #8]
	movw	r3, #1850
	mov	r4, r0
	str	r3, [r0, #16]
	movw	r0, #7400
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_hormann
	.word	.LC0
	.size	subghz_protocol_encoder_hormann_alloc, .-subghz_protocol_encoder_hormann_alloc
	.section	.text.subghz_protocol_decoder_hormann_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hormann_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hormann_alloc, %function
subghz_protocol_decoder_hormann_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #88
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_hormann
	.word	.LC0
	.size	subghz_protocol_decoder_hormann_alloc, .-subghz_protocol_decoder_hormann_alloc
	.section	.text.subghz_protocol_encoder_hormann_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hormann_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hormann_free, %function
subghz_protocol_encoder_hormann_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_hormann_free, .-subghz_protocol_encoder_hormann_free
	.section	.text.subghz_protocol_decoder_hormann_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hormann_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hormann_free, %function
subghz_protocol_decoder_hormann_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_hormann_free, .-subghz_protocol_decoder_hormann_free
	.section	.text.subghz_protocol_decoder_hormann_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hormann_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hormann_deserialize, %function
subghz_protocol_decoder_hormann_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #44
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_hormann_deserialize, .-subghz_protocol_decoder_hormann_deserialize
	.section	.text.subghz_protocol_decoder_hormann_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hormann_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hormann_feed, %function
subghz_protocol_decoder_hormann_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cmp	r3, #5
	bhi	.L23
	tbb	[pc, r3]
.L26:
	.byte	(.L29-.L26)/2
	.byte	(.L23-.L26)/2
	.byte	(.L23-.L26)/2
	.byte	(.L28-.L26)/2
	.byte	(.L27-.L26)/2
	.byte	(.L25-.L26)/2
	.p2align 1
.L29:
	cbz	r1, .L23
	movw	r3, #11999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #11968
	subhi	r2, r2, #11968
	addls	r2, r2, #32
	subhi	r2, r2, #32
	cmp	r2, #4800
	bcs	.L23
	movs	r3, #3
.L60:
	str	r3, [r4, #16]
	b	.L23
.L28:
	cmp	r1, #0
	bne	.L34
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #199
	bhi	.L34
	movs	r3, #4
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r4, r5, r6, pc}
.L27:
	cbz	r1, .L34
	movw	r3, #2499
	cmp	r2, r3
	bls	.L37
	ldrd	r0, r1, [r4, #24]
	movs	r3, #3
	and	r6, r0, #3
	and	r5, r1, #4080
	cmp	r5, #4080
	it	eq
	cmpeq	r6, r3
	bne	.L37
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #43
	bls	.L23
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, r1, [r4, #48]
	cmp	r3, #0
	beq	.L23
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L37:
	str	r2, [r4, #20]
	movs	r3, #5
	b	.L60
.L25:
	cbnz	r1, .L34
	ldr	r3, [r4, #20]
	cmp	r3, #500
	bcs	.L38
	rsb	r3, r3, #500
	cmp	r3, #199
	bls	.L61
.L34:
	movs	r3, #0
	b	.L60
.L38:
	sub	r1, r3, #500
	cmp	r1, #199
	bhi	.L40
.L61:
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #199
	bhi	.L34
	movs	r1, #0
.L59:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #4
	b	.L60
.L40:
	cmp	r3, #1000
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bhi	.L34
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #199
	bhi	.L34
	movs	r1, #1
	b	.L59
	.size	subghz_protocol_decoder_hormann_feed, .-subghz_protocol_decoder_hormann_feed
	.section	.text.subghz_protocol_decoder_hormann_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hormann_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hormann_get_hash_data, %function
subghz_protocol_decoder_hormann_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_hormann_get_hash_data, .-subghz_protocol_decoder_hormann_get_hash_data
	.section	.text.subghz_protocol_decoder_hormann_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hormann_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hormann_serialize, %function
subghz_protocol_decoder_hormann_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_hormann_serialize, .-subghz_protocol_decoder_hormann_serialize
	.section	.rodata.subghz_protocol_decoder_hormann_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s\015\012%dbit\015\012Key:0x%03lX%08lX\015\012Btn:"
	.ascii	"0x%01X\015\012\000"
	.section	.text.subghz_protocol_decoder_hormann_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hormann_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hormann_get_string, %function
subghz_protocol_decoder_hormann_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r2, r0
	mov	r0, r1
	ldrd	r1, r5, [r2, #48]
	ldr	r4, .L65
	ubfx	r3, r1, #8, #4
	movs	r6, #4
	strb	r3, [r2, #70]
	strb	r3, [r4, #11]
	strh	r6, [r4, #14]	@ movhi
	strd	r1, r3, [sp, #4]
	str	r5, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L65+4
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L66:
	.align	2
.L65:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_hormann_get_string, .-subghz_protocol_decoder_hormann_get_string
	.section	.rodata.subghz_protocol_encoder_hormann_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolHormannHsm\000"
	.section	.text.subghz_protocol_encoder_hormann_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hormann_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hormann_deserialize, %function
subghz_protocol_encoder_hormann_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	movs	r2, #44
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L67
	movs	r3, #1
	add	r2, r4, #8
	ldr	r1, .L76
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r0, [r4, #52]
	ldr	r2, [r4, #16]
	movs	r3, #40
	mla	r3, r0, r3, r3
	adds	r3, r3, #1
	cmp	r3, r2
	bls	.L69
	ldr	r2, .L76+4
	ldr	r1, .L76+8
	movs	r0, #2
	bl	furi_log_print_format
	str	r5, [r4, #12]
	mvn	r5, #11
.L67:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L69:
	uxtb	r0, r0
	adds	r6, r0, #1
	ldr	r9, [r4, #20]
	str	r3, [r4, #16]
	lsls	r3, r6, #3
	str	r3, [sp, #4]
	ldr	r10, .L76+16
	movs	r3, #20
	mov	r1, r9
	str	r3, [sp]
.L73:
	ldr	r3, .L76+12
	str	r10, [r1]
	str	r3, [r1, #4]
	add	ip, r1, #8
	subs	r2, r0, #1
.L70:
	adds	r3, r2, #1
	bne	.L72
	ldr	r3, [sp, #4]
	add	r1, r1, r3
	ldr	r3, [sp]
	subs	r3, r3, #1
	str	r3, [sp]
	bne	.L73
	movs	r3, #160
	muls	r6, r3, r6
	movs	r3, #1
	str	r10, [r9, r6]
	strb	r3, [r4, #4]
	b	.L67
.L72:
	ldr	r7, [r4, #36]
	ldr	r3, [r4, #32]
	rsb	r8, r2, #32
	sub	lr, r2, #32
	lsrs	r3, r3, r2
	lsl	r8, r7, r8
	lsr	lr, r7, lr
	orr	r3, r3, r8
	orr	r3, r3, lr
	lsls	r7, r3, #31
	add	fp, ip, #4
	ittee	pl
	movpl	lr, #500
	movpl	r3, #1000
	movmi	lr, #1000
	movmi	r3, #500
	orr	lr, lr, #-2147483648
	orr	r3, r3, #1073741824
	str	lr, [ip], #8
	subs	r2, r2, #1
	str	r3, [fp]
	b	.L70
.L77:
	.align	2
.L76:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	1073742324
	.word	-2147471648
	.size	subghz_protocol_encoder_hormann_deserialize, .-subghz_protocol_encoder_hormann_deserialize
	.global	subghz_protocol_hormann
	.section	.rodata.subghz_protocol_hormann,"a"
	.align	2
	.type	subghz_protocol_hormann, %object
	.size	subghz_protocol_hormann, 20
subghz_protocol_hormann:
	.word	.LC0
	.byte	1
	.space	1
	.short	954
	.word	subghz_protocol_hormann_encoder
	.word	subghz_protocol_hormann_decoder
	.space	4
	.global	subghz_protocol_hormann_encoder
	.section	.rodata.subghz_protocol_hormann_encoder,"a"
	.align	2
	.type	subghz_protocol_hormann_encoder, %object
	.size	subghz_protocol_hormann_encoder, 20
subghz_protocol_hormann_encoder:
	.word	subghz_protocol_encoder_hormann_alloc
	.word	subghz_protocol_encoder_hormann_free
	.word	subghz_protocol_encoder_hormann_deserialize
	.word	subghz_protocol_encoder_hormann_stop
	.word	subghz_protocol_encoder_hormann_yield
	.global	subghz_protocol_hormann_decoder
	.section	.rodata.subghz_protocol_hormann_decoder,"a"
	.align	2
	.type	subghz_protocol_hormann_decoder, %object
	.size	subghz_protocol_hormann_decoder, 40
subghz_protocol_hormann_decoder:
	.word	subghz_protocol_decoder_hormann_alloc
	.word	subghz_protocol_decoder_hormann_free
	.word	subghz_protocol_decoder_hormann_feed
	.word	subghz_protocol_decoder_hormann_reset
	.word	0
	.word	subghz_protocol_decoder_hormann_get_string
	.word	subghz_protocol_decoder_hormann_serialize
	.word	subghz_protocol_decoder_hormann_deserialize
	.word	subghz_protocol_decoder_hormann_get_hash_data
	.word	0
