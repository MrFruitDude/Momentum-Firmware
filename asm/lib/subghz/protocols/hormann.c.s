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
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #1
	movw	r2, #1850
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_hormann
	.size	subghz_protocol_encoder_hormann_alloc, .-subghz_protocol_encoder_hormann_alloc
	.section	.text.subghz_protocol_encoder_hormann_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hormann_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hormann_deserialize, %function
subghz_protocol_encoder_hormann_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r2, #44
	mov	r4, r0
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbnz	r0, .L19
	ldr	r3, [r4, #20]
	ldr	r8, .L23
	ldr	r9, .L23+4
	ldr	r10, .L23+8
	movs	r7, #20
.L21:
	mov	r0, r3
	movs	r6, #1
	str	r8, [r0], #8
	str	r9, [r3, #4]
	str	r6, [sp, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r2, [r4, #32]
	mov	r1, r10
	bl	subghz_block_upload_bits
	subs	r7, r7, #1
	mov	r3, r0
	bne	.L21
	str	r8, [r3], #4
	ldr	r2, [r4, #20]
	strb	r6, [r4, #4]
	subs	r3, r3, r2
	asrs	r3, r3, #2
	str	r3, [r4, #16]
.L19:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L24:
	.align	2
.L23:
	.word	-2147471648
	.word	1073742324
	.word	subghz_protocol_hormann_bits
	.size	subghz_protocol_encoder_hormann_deserialize, .-subghz_protocol_encoder_hormann_deserialize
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
	@ link register save eliminated.
	ldr	r0, .L26
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L27:
	.align	2
.L26:
	.word	subghz_protocol_hormann
	.size	subghz_protocol_decoder_hormann_alloc, .-subghz_protocol_decoder_hormann_alloc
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
	bhi	.L28
	tbb	[pc, r3]
.L31:
	.byte	(.L34-.L31)/2
	.byte	(.L28-.L31)/2
	.byte	(.L28-.L31)/2
	.byte	(.L33-.L31)/2
	.byte	(.L32-.L31)/2
	.byte	(.L30-.L31)/2
	.p2align 1
.L34:
	cbz	r1, .L28
	movw	r3, #11999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #11968
	subhi	r2, r2, #11968
	addls	r2, r2, #32
	subhi	r2, r2, #32
	cmp	r2, #4800
	bcs	.L28
	movs	r3, #3
.L65:
	str	r3, [r4, #16]
	b	.L28
.L33:
	cmp	r1, #0
	bne	.L39
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #199
	bhi	.L39
	movs	r3, #4
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L28:
	pop	{r4, r5, r6, pc}
.L32:
	cbz	r1, .L39
	movw	r3, #2499
	cmp	r2, r3
	bls	.L42
	ldrd	r0, r1, [r4, #24]
	movs	r3, #3
	and	r6, r0, #3
	and	r5, r1, #4080
	cmp	r5, #4080
	it	eq
	cmpeq	r6, r3
	bne	.L42
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #43
	bls	.L28
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, r1, [r4, #48]
	cmp	r3, #0
	beq	.L28
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L42:
	str	r2, [r4, #20]
	movs	r3, #5
	b	.L65
.L30:
	cbnz	r1, .L39
	ldr	r3, [r4, #20]
	cmp	r3, #500
	bcs	.L43
	rsb	r3, r3, #500
	cmp	r3, #199
	bls	.L66
.L39:
	movs	r3, #0
	b	.L65
.L43:
	sub	r1, r3, #500
	cmp	r1, #199
	bhi	.L45
.L66:
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #199
	bhi	.L39
	movs	r1, #0
.L64:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #4
	b	.L65
.L45:
	cmp	r3, #1000
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bhi	.L39
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #199
	bhi	.L39
	movs	r1, #1
	b	.L64
	.size	subghz_protocol_decoder_hormann_feed, .-subghz_protocol_decoder_hormann_feed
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
	.section	.rodata.subghz_protocol_decoder_hormann_get_string.str1.1,"aMS",%progbits,1
.LC0:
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
	ldr	r4, .L71
	ubfx	r3, r1, #8, #4
	movs	r6, #4
	strb	r3, [r2, #70]
	strb	r3, [r4, #11]
	strh	r6, [r4, #14]	@ movhi
	strd	r1, r3, [sp, #4]
	str	r5, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L71+4
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L72:
	.align	2
.L71:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_hormann_get_string, .-subghz_protocol_decoder_hormann_get_string
	.section	.rodata.subghz_protocol_hormann_bits,"a"
	.align	1
	.type	subghz_protocol_hormann_bits, %object
	.size	subghz_protocol_hormann_bits, 10
subghz_protocol_hormann_bits:
	.short	500
	.short	1000
	.short	1000
	.short	500
	.byte	1
	.space	1
	.global	subghz_protocol_hormann
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Hormann HSM\000"
	.section	.rodata.subghz_protocol_hormann,"a"
	.align	2
	.type	subghz_protocol_hormann, %object
	.size	subghz_protocol_hormann, 20
subghz_protocol_hormann:
	.word	.LC1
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
