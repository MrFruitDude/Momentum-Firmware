@ Main firmware build of lib/subghz/protocols/doitrand.c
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
	.file	"doitrand.c"
	.text
	.section	.text.subghz_protocol_encoder_doitrand_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_doitrand_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_doitrand_stop, %function
subghz_protocol_encoder_doitrand_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_doitrand_stop, .-subghz_protocol_encoder_doitrand_stop
	.section	.text.subghz_protocol_encoder_doitrand_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_doitrand_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_doitrand_yield, %function
subghz_protocol_encoder_doitrand_yield:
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
	.size	subghz_protocol_encoder_doitrand_yield, .-subghz_protocol_encoder_doitrand_yield
	.section	.text.subghz_protocol_decoder_doitrand_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_reset, %function
subghz_protocol_decoder_doitrand_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_doitrand_reset, .-subghz_protocol_decoder_doitrand_reset
	.section	.rodata.subghz_protocol_encoder_doitrand_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Doitrand\000"
	.section	.text.subghz_protocol_encoder_doitrand_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_doitrand_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_doitrand_alloc, %function
subghz_protocol_encoder_doitrand_alloc:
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
	movs	r3, #128
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #512
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_doitrand
	.word	.LC0
	.size	subghz_protocol_encoder_doitrand_alloc, .-subghz_protocol_encoder_doitrand_alloc
	.section	.text.subghz_protocol_decoder_doitrand_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_alloc, %function
subghz_protocol_decoder_doitrand_alloc:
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
	.word	subghz_protocol_doitrand
	.word	.LC0
	.size	subghz_protocol_decoder_doitrand_alloc, .-subghz_protocol_decoder_doitrand_alloc
	.section	.text.subghz_protocol_encoder_doitrand_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_doitrand_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_doitrand_free, %function
subghz_protocol_encoder_doitrand_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_doitrand_free, .-subghz_protocol_encoder_doitrand_free
	.section	.text.subghz_protocol_decoder_doitrand_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_free, %function
subghz_protocol_decoder_doitrand_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_doitrand_free, .-subghz_protocol_decoder_doitrand_free
	.section	.text.subghz_protocol_decoder_doitrand_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_deserialize, %function
subghz_protocol_decoder_doitrand_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #37
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_doitrand_deserialize, .-subghz_protocol_decoder_doitrand_deserialize
	.section	.text.subghz_protocol_decoder_doitrand_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_feed, %function
subghz_protocol_decoder_doitrand_feed:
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
	cbnz	r1, .L23
	movw	r3, #24799
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #24704
	subhi	r2, r2, #24704
	addls	r2, r2, #96
	subhi	r2, r2, #96
	movw	r3, #4499
	cmp	r2, r3
	bhi	.L23
	movs	r3, #1
.L64:
	str	r3, [r4, #16]
	b	.L23
.L28:
	cmp	r1, #0
	beq	.L32
	cmp	r2, #800
	ite	cc
	rsbcc	r2, r2, #800
	subcs	r2, r2, #800
	cmp	r2, #450
	bcs	.L32
	movs	r3, #2
	str	r3, [r4, #16]
.L37:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r4, pc}
.L27:
	cmp	r1, #0
	bne	.L23
	movw	r3, #4149
	cmp	r2, r3
	bls	.L35
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #37
	bne	.L37
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L37
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L37
.L35:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L64
.L25:
	cbz	r1, .L32
	ldr	r3, [r4, #20]
	cmp	r3, #400
	bcs	.L39
	rsb	r3, r3, #400
	cmp	r3, #149
	bls	.L40
.L32:
	movs	r3, #0
	b	.L64
.L39:
	sub	r1, r3, #400
	cmp	r1, #149
	movw	r1, #1099
	bhi	.L41
	cmp	r2, r1
.L65:
	bhi	.L42
	rsb	r2, r2, #1096
	adds	r2, r2, #4
.L60:
	cmp	r2, #450
	bcs	.L32
	movs	r1, #0
.L63:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L64
.L40:
	movw	r3, #1099
	cmp	r2, r3
	b	.L65
.L42:
	subw	r2, r2, #1100
	b	.L60
.L41:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1096
	addls	r3, r3, #4
	subwhi	r3, r3, #1100
	cmp	r3, #450
	bcs	.L32
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #149
	bhi	.L32
	movs	r1, #1
	b	.L63
	.size	subghz_protocol_decoder_doitrand_feed, .-subghz_protocol_decoder_doitrand_feed
	.section	.text.subghz_protocol_decoder_doitrand_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_get_hash_data, %function
subghz_protocol_decoder_doitrand_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_doitrand_get_hash_data, .-subghz_protocol_decoder_doitrand_get_hash_data
	.section	.text.subghz_protocol_decoder_doitrand_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_serialize, %function
subghz_protocol_decoder_doitrand_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_doitrand_serialize, .-subghz_protocol_decoder_doitrand_serialize
	.section	.rodata.subghz_protocol_decoder_doitrand_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:%02lX%08lX\015\012Btn:%X\015\012"
	.ascii	"DIP:%c%c%c%c%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_doitrand_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_get_string, %function
subghz_protocol_decoder_doitrand_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	mov	r0, r1
	ldr	r1, [r2, #48]
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r5, [r2, #52]
	lsrs	r4, r1, #24
	orr	r4, r4, r5, lsl #8
	ubfx	r3, r1, #15, #1
	orrs	r3, r3, r4
	ldr	r5, .L87
	str	r3, [r2, #72]
	tst	r3, #256
	mov	r6, #2
	strh	r6, [r5, #14]	@ movhi
	ite	ne
	movne	r6, #49
	moveq	r6, #48
	tst	r3, #128
	ite	ne
	movne	r7, #49
	moveq	r7, #48
	tst	r3, #64
	ite	ne
	movne	ip, #49
	moveq	ip, #48
	tst	r3, #32
	ite	ne
	movne	lr, #49
	moveq	lr, #48
	tst	r3, #4096
	ite	ne
	movne	r8, #49
	moveq	r8, #48
	tst	r3, #2048
	ite	ne
	movne	r9, #49
	moveq	r9, #48
	tst	r3, #1024
	ubfx	r4, r1, #18, #2
	ite	ne
	movne	r10, #49
	moveq	r10, #48
	tst	r3, #512
	strb	r4, [r5, #11]
	it	ne
	movne	fp, #49
	and	r5, r3, #1
	it	eq
	moveq	fp, #48
	tst	r3, #2
	sub	sp, sp, #60
	ite	eq
	moveq	r3, #48
	movne	r3, #49
	adds	r5, r5, #48
	strb	r4, [r2, #70]
	strd	r1, r4, [sp, #4]
	strd	fp, r3, [sp, #44]
	strd	r9, r10, [sp, #36]
	strd	lr, r8, [sp, #28]
	strd	r7, ip, [sp, #20]
	strd	r5, r6, [sp, #12]
	ldr	r3, [r2, #52]
	str	r3, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L87+4
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L88:
	.align	2
.L87:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_doitrand_get_string, .-subghz_protocol_decoder_doitrand_get_string
	.section	.rodata.subghz_protocol_encoder_doitrand_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolDoitrand\000"
	.section	.text.subghz_protocol_encoder_doitrand_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_doitrand_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_doitrand_deserialize, %function
subghz_protocol_encoder_doitrand_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r2, #37
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L89
	ldr	r1, .L97
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L91
	ldr	r2, .L97+4
	ldr	r1, .L97+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L89:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L91:
	ldr	r2, [r4, #20]
	str	r1, [r4, #16]
	ldr	r0, .L97+12
	ldr	r1, .L97+16
	uxtb	r3, r3
	strd	r0, r1, [r2]
	adds	r2, r2, #8
.L96:
	subs	r3, r3, #1
	bcs	.L94
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L89
.L94:
	ldrd	r1, r7, [r4, #32]
	rsb	r6, r3, #32
	sub	r0, r3, #32
	lsrs	r1, r1, r3
	lsl	r6, r7, r6
	lsr	r0, r7, r0
	orrs	r1, r1, r6
	orrs	r1, r1, r0
	lsls	r1, r1, #31
	add	ip, r2, #4
	ittee	pl
	movpl	r0, #400
	movwpl	r1, #1100
	movwmi	r0, #1100
	movmi	r1, #400
	orr	r0, r0, #1073741824
	orr	r1, r1, #-2147483648
	str	r0, [r2], #8
	str	r1, [ip]
	b	.L96
.L98:
	.align	2
.L97:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	1073766624
	.word	-2147482948
	.size	subghz_protocol_encoder_doitrand_deserialize, .-subghz_protocol_encoder_doitrand_deserialize
	.global	subghz_protocol_doitrand
	.section	.rodata.subghz_protocol_doitrand,"a"
	.align	2
	.type	subghz_protocol_doitrand, %object
	.size	subghz_protocol_doitrand, 20
subghz_protocol_doitrand:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_doitrand_encoder
	.word	subghz_protocol_doitrand_decoder
	.space	4
	.global	subghz_protocol_doitrand_encoder
	.section	.rodata.subghz_protocol_doitrand_encoder,"a"
	.align	2
	.type	subghz_protocol_doitrand_encoder, %object
	.size	subghz_protocol_doitrand_encoder, 20
subghz_protocol_doitrand_encoder:
	.word	subghz_protocol_encoder_doitrand_alloc
	.word	subghz_protocol_encoder_doitrand_free
	.word	subghz_protocol_encoder_doitrand_deserialize
	.word	subghz_protocol_encoder_doitrand_stop
	.word	subghz_protocol_encoder_doitrand_yield
	.global	subghz_protocol_doitrand_decoder
	.section	.rodata.subghz_protocol_doitrand_decoder,"a"
	.align	2
	.type	subghz_protocol_doitrand_decoder, %object
	.size	subghz_protocol_doitrand_decoder, 40
subghz_protocol_doitrand_decoder:
	.word	subghz_protocol_decoder_doitrand_alloc
	.word	subghz_protocol_decoder_doitrand_free
	.word	subghz_protocol_decoder_doitrand_feed
	.word	subghz_protocol_decoder_doitrand_reset
	.word	0
	.word	subghz_protocol_decoder_doitrand_get_string
	.word	subghz_protocol_decoder_doitrand_serialize
	.word	subghz_protocol_decoder_doitrand_deserialize
	.word	subghz_protocol_decoder_doitrand_get_hash_data
	.word	0
