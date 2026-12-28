@ Main firmware build of lib/subghz/protocols/nero_sketch.c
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
	.file	"nero_sketch.c"
	.text
	.section	.text.subghz_protocol_encoder_nero_sketch_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_sketch_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_sketch_stop, %function
subghz_protocol_encoder_nero_sketch_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_nero_sketch_stop, .-subghz_protocol_encoder_nero_sketch_stop
	.section	.text.subghz_protocol_encoder_nero_sketch_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_sketch_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_sketch_yield, %function
subghz_protocol_encoder_nero_sketch_yield:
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
	.size	subghz_protocol_encoder_nero_sketch_yield, .-subghz_protocol_encoder_nero_sketch_yield
	.section	.text.subghz_protocol_decoder_nero_sketch_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_reset, %function
subghz_protocol_decoder_nero_sketch_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_nero_sketch_reset, .-subghz_protocol_decoder_nero_sketch_reset
	.section	.rodata.subghz_protocol_encoder_nero_sketch_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Nero Sketch\000"
	.section	.text.subghz_protocol_encoder_nero_sketch_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_sketch_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_sketch_alloc, %function
subghz_protocol_encoder_nero_sketch_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	mov	r3, #256
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #1024
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_nero_sketch
	.word	.LC0
	.size	subghz_protocol_encoder_nero_sketch_alloc, .-subghz_protocol_encoder_nero_sketch_alloc
	.section	.text.subghz_protocol_decoder_nero_sketch_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_alloc, %function
subghz_protocol_decoder_nero_sketch_alloc:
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
	.word	subghz_protocol_nero_sketch
	.word	.LC0
	.size	subghz_protocol_decoder_nero_sketch_alloc, .-subghz_protocol_decoder_nero_sketch_alloc
	.section	.text.subghz_protocol_encoder_nero_sketch_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_sketch_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_sketch_free, %function
subghz_protocol_encoder_nero_sketch_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_nero_sketch_free, .-subghz_protocol_encoder_nero_sketch_free
	.section	.text.subghz_protocol_decoder_nero_sketch_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_free, %function
subghz_protocol_decoder_nero_sketch_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_nero_sketch_free, .-subghz_protocol_decoder_nero_sketch_free
	.section	.text.subghz_protocol_decoder_nero_sketch_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_deserialize, %function
subghz_protocol_decoder_nero_sketch_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #40
	add	r0, r0, r2
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_nero_sketch_deserialize, .-subghz_protocol_decoder_nero_sketch_deserialize
	.section	.text.subghz_protocol_decoder_nero_sketch_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_feed, %function
subghz_protocol_decoder_nero_sketch_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L23
	tbb	[pc, r3]
.L26:
	.byte	(.L29-.L26)/2
	.byte	(.L28-.L26)/2
	.byte	(.L27-.L26)/2
	.byte	(.L25-.L26)/2
	.p2align 1
.L29:
	cbz	r1, .L23
	cmp	r2, #330
	ite	cc
	rsbcc	r3, r2, #330
	subcs	r3, r2, #330
	cmp	r3, #149
	bhi	.L23
	movs	r3, #1
	strd	r3, r2, [r4, #16]
	movs	r3, #0
.L75:
	strh	r3, [r4, #88]	@ movhi
	b	.L23
.L28:
	cbz	r1, .L32
	cmp	r2, #330
	bcs	.L33
	rsb	r3, r2, #330
.L37:
	cmp	r3, #149
	bhi	.L35
.L34:
	str	r2, [r4, #20]
.L23:
	pop	{r4, pc}
.L33:
	sub	r3, r2, #330
	cmp	r3, #149
	bls	.L34
	cmp	r2, #1320
	ite	cc
	rsbcc	r3, r2, #1320
	subcs	r3, r2, #1320
	b	.L37
.L32:
	cmp	r2, #330
	ite	cc
	rsbcc	r2, r2, #330
	subcs	r2, r2, #330
	cmp	r2, #149
	bhi	.L35
	ldr	r3, [r4, #20]
	cmp	r3, #330
	bcs	.L40
	rsb	r3, r3, #330
	cmp	r3, #149
	bls	.L41
.L35:
	movs	r3, #0
.L74:
	str	r3, [r4, #16]
	b	.L23
.L40:
	sub	r2, r3, #330
	cmp	r2, #149
	bhi	.L42
.L41:
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
	b	.L75
.L42:
	cmp	r3, #1320
	ite	cc
	rsbcc	r3, r3, #1320
	subcs	r3, r3, #1320
	cmp	r3, #149
	bhi	.L35
	ldrh	r3, [r4, #88]
	cmp	r3, #40
	bls	.L35
	movs	r3, #2
	str	r3, [r4, #16]
.L47:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L23
.L27:
	cmp	r1, #0
	beq	.L35
	cmp	r2, #960
	bcc	.L45
	movs	r3, #0
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #40
	bne	.L47
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L47
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L47
.L45:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L74
.L25:
	cmp	r1, #0
	bne	.L35
	ldr	r3, [r4, #20]
	cmp	r3, #330
	bcs	.L49
	rsb	r3, r3, #330
	cmp	r3, #149
	bhi	.L35
.L50:
	cmp	r2, #660
	ite	cc
	rsbcc	r2, r2, #660
	subcs	r2, r2, #660
	cmp	r2, #149
	bhi	.L35
	movs	r1, #0
.L73:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L74
.L49:
	sub	r1, r3, #330
	cmp	r1, #149
	bls	.L50
	cmp	r3, #660
	ite	cc
	rsbcc	r3, r3, #660
	subcs	r3, r3, #660
	cmp	r3, #149
	bhi	.L35
	cmp	r2, #330
	ite	cc
	rsbcc	r2, r2, #330
	subcs	r2, r2, #330
	cmp	r2, #149
	bhi	.L35
	movs	r1, #1
	b	.L73
	.size	subghz_protocol_decoder_nero_sketch_feed, .-subghz_protocol_decoder_nero_sketch_feed
	.section	.text.subghz_protocol_decoder_nero_sketch_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_get_hash_data, %function
subghz_protocol_decoder_nero_sketch_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_nero_sketch_get_hash_data, .-subghz_protocol_decoder_nero_sketch_get_hash_data
	.section	.text.subghz_protocol_decoder_nero_sketch_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_serialize, %function
subghz_protocol_decoder_nero_sketch_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_nero_sketch_serialize, .-subghz_protocol_decoder_nero_sketch_serialize
	.section	.rodata.subghz_protocol_decoder_nero_sketch_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:0x%lX%08lX\015\012Yek:0x%lX%08l"
	.ascii	"X\015\012\000"
	.section	.text.subghz_protocol_decoder_nero_sketch_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_get_string, %function
subghz_protocol_decoder_nero_sketch_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrd	r7, r6, [r0, #48]
	sub	sp, sp, #20
	mov	r4, r0
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	mov	r5, r1
	mov	r0, r7
	mov	r1, r6
	bl	subghz_protocol_blocks_reverse_key
	strd	r6, r7, [sp]
	strd	r1, r0, [sp, #8]
	ldr	r1, .L81
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L82:
	.align	2
.L81:
	.word	.LC1
	.size	subghz_protocol_decoder_nero_sketch_get_string, .-subghz_protocol_decoder_nero_sketch_get_string
	.section	.rodata.subghz_protocol_encoder_nero_sketch_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolNeroSketch\000"
	.section	.text.subghz_protocol_encoder_nero_sketch_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_sketch_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_sketch_deserialize, %function
subghz_protocol_encoder_nero_sketch_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r2, #40
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L83
	ldr	r1, .L92
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	add	r2, r3, #49
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L85
	ldr	r2, .L92+4
	ldr	r1, .L92+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L83:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L85:
	ldr	r2, [r4, #20]
	ldr	r7, .L92+12
	ldr	r0, .L92+16
	str	r1, [r4, #16]
	add	r6, r2, #376
	mov	r1, r2
.L86:
	strd	r7, r0, [r1]
	adds	r1, r1, #8
	cmp	r1, r6
	bne	.L86
	ldr	r1, .L92+20
	uxtb	r3, r3
	strd	r1, r0, [r2, #376]
	add	r7, r2, #384
	subs	r0, r3, #1
.L87:
	adds	r1, r0, #1
	add	ip, r7, #4
	bne	.L89
	lsls	r3, r3, #1
	add	r1, r3, #96
	ldr	r0, .L92+24
	str	r0, [r2, r1, lsl #2]
	adds	r3, r3, #97
	ldr	r1, .L92+16
	str	r1, [r2, r3, lsl #2]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L83
.L89:
	ldrd	r1, r8, [r4, #32]
	rsb	lr, r0, #32
	sub	r6, r0, #32
	lsrs	r1, r1, r0
	lsl	lr, r8, lr
	lsr	r6, r8, r6
	orr	r1, r1, lr
	orrs	r1, r1, r6
	lsls	r6, r1, #31
	ittee	pl
	movpl	r6, #330
	movpl	r1, #660
	movmi	r6, #660
	movmi	r1, #330
	orr	r6, r6, #-2147483648
	orr	r1, r1, #1073741824
	str	r6, [r7], #8
	subs	r0, r0, #1
	str	r1, [ip]
	b	.L87
.L93:
	.align	2
.L92:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	-2147483318
	.word	1073742154
	.word	-2147482328
	.word	-2147482658
	.size	subghz_protocol_encoder_nero_sketch_deserialize, .-subghz_protocol_encoder_nero_sketch_deserialize
	.global	subghz_protocol_nero_sketch
	.section	.rodata.subghz_protocol_nero_sketch,"a"
	.align	2
	.type	subghz_protocol_nero_sketch, %object
	.size	subghz_protocol_nero_sketch, 20
subghz_protocol_nero_sketch:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_nero_sketch_encoder
	.word	subghz_protocol_nero_sketch_decoder
	.space	4
	.global	subghz_protocol_nero_sketch_encoder
	.section	.rodata.subghz_protocol_nero_sketch_encoder,"a"
	.align	2
	.type	subghz_protocol_nero_sketch_encoder, %object
	.size	subghz_protocol_nero_sketch_encoder, 20
subghz_protocol_nero_sketch_encoder:
	.word	subghz_protocol_encoder_nero_sketch_alloc
	.word	subghz_protocol_encoder_nero_sketch_free
	.word	subghz_protocol_encoder_nero_sketch_deserialize
	.word	subghz_protocol_encoder_nero_sketch_stop
	.word	subghz_protocol_encoder_nero_sketch_yield
	.global	subghz_protocol_nero_sketch_decoder
	.section	.rodata.subghz_protocol_nero_sketch_decoder,"a"
	.align	2
	.type	subghz_protocol_nero_sketch_decoder, %object
	.size	subghz_protocol_nero_sketch_decoder, 40
subghz_protocol_nero_sketch_decoder:
	.word	subghz_protocol_decoder_nero_sketch_alloc
	.word	subghz_protocol_decoder_nero_sketch_free
	.word	subghz_protocol_decoder_nero_sketch_feed
	.word	subghz_protocol_decoder_nero_sketch_reset
	.word	0
	.word	subghz_protocol_decoder_nero_sketch_get_string
	.word	subghz_protocol_decoder_nero_sketch_serialize
	.word	subghz_protocol_decoder_nero_sketch_deserialize
	.word	subghz_protocol_decoder_nero_sketch_get_hash_data
	.word	0
