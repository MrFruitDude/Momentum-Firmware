@ Main firmware build of lib/subghz/protocols/ditec_gol4.c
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
	.file	"ditec_gol4.c"
	.text
	.section	.text.gol4_bit_reverse,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gol4_bit_reverse, %function
gol4_bit_reverse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r1, r0
	movs	r2, #8
	movs	r0, #0
.L2:
	lsls	r3, r0, #1
	uxtb	r3, r3
	and	r0, r1, #1
	orrs	r0, r0, r3
	subs	r3, r2, #1
	ands	r2, r3, #255
	lsr	r1, r1, #1
	bne	.L2
	bx	lr
	.size	gol4_bit_reverse, .-gol4_bit_reverse
	.section	.text.subghz_protocol_encoder_ditec_gol4_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ditec_gol4_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ditec_gol4_stop, %function
subghz_protocol_encoder_ditec_gol4_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_ditec_gol4_stop, .-subghz_protocol_encoder_ditec_gol4_stop
	.section	.text.subghz_protocol_encoder_ditec_gol4_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ditec_gol4_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ditec_gol4_yield, %function
subghz_protocol_encoder_ditec_gol4_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	cbz	r1, .L6
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbnz	r3, .L7
.L6:
	movs	r3, #0
	strb	r3, [r0, #4]
	mov	r0, r3
	bfi	r0, r3, #30, #2
.L8:
	pop	{r4, pc}
.L7:
	ldr	r2, [r0, #12]
	ldr	r3, [r0, #20]
	ldr	r4, [r0, #16]
	ldr	r3, [r3, r2, lsl #2]
	adds	r2, r2, #1
	cmp	r2, r4
	str	r2, [r0, #12]
	bne	.L9
	ldr	r2, .L14
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	cbnz	r2, .L10
	subs	r1, r1, #1
	str	r1, [r0, #8]
.L10:
	movs	r2, #0
	str	r2, [r0, #12]
.L9:
	mov	r0, r3
	b	.L8
.L15:
	.align	2
.L14:
	.word	subghz_block_generic_global
	.size	subghz_protocol_encoder_ditec_gol4_yield, .-subghz_protocol_encoder_ditec_gol4_yield
	.section	.text.subghz_protocol_decoder_ditec_gol4_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ditec_gol4_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ditec_gol4_reset, %function
subghz_protocol_decoder_ditec_gol4_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_ditec_gol4_reset, .-subghz_protocol_decoder_ditec_gol4_reset
	.section	.rodata.subghz_protocol_encoder_ditec_gol4_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Ditec GOL4\000"
	.section	.text.subghz_protocol_encoder_ditec_gol4_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ditec_gol4_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ditec_gol4_alloc, %function
subghz_protocol_encoder_ditec_gol4_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L18
	str	r3, [r0]
	ldr	r3, .L18+4
	str	r3, [r0, #24]
	movs	r3, #4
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
.L19:
	.align	2
.L18:
	.word	subghz_protocol_ditec_gol4
	.word	.LC0
	.size	subghz_protocol_encoder_ditec_gol4_alloc, .-subghz_protocol_encoder_ditec_gol4_alloc
	.section	.text.subghz_protocol_decoder_ditec_gol4_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ditec_gol4_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ditec_gol4_alloc, %function
subghz_protocol_decoder_ditec_gol4_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #88
	bl	malloc
	ldr	r2, .L21
	str	r2, [r0]
	ldr	r2, .L21+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L22:
	.align	2
.L21:
	.word	subghz_protocol_ditec_gol4
	.word	.LC0
	.size	subghz_protocol_decoder_ditec_gol4_alloc, .-subghz_protocol_decoder_ditec_gol4_alloc
	.section	.text.subghz_protocol_encoder_ditec_gol4_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ditec_gol4_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ditec_gol4_free, %function
subghz_protocol_encoder_ditec_gol4_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_ditec_gol4_free, .-subghz_protocol_encoder_ditec_gol4_free
	.section	.text.subghz_protocol_decoder_ditec_gol4_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ditec_gol4_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ditec_gol4_free, %function
subghz_protocol_decoder_ditec_gol4_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_ditec_gol4_free, .-subghz_protocol_decoder_ditec_gol4_free
	.section	.text.subghz_protocol_decoder_ditec_gol4_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ditec_gol4_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ditec_gol4_deserialize, %function
subghz_protocol_decoder_ditec_gol4_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #54
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_ditec_gol4_deserialize, .-subghz_protocol_decoder_ditec_gol4_deserialize
	.section	.text.subghz_protocol_decoder_ditec_gol4_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ditec_gol4_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ditec_gol4_feed, %function
subghz_protocol_decoder_ditec_gol4_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima205:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	ldr	r3, [r0, #16]
	cmp	r3, #3
	bhi	.L26
	tbb	[pc, r3]
.L30:
	.byte	(.L33-.L30)/2
	.byte	(.L32-.L30)/2
	.byte	(.L31-.L30)/2
	.byte	(.L29-.L30)/2
	.p2align 1
.L33:
	cbnz	r1, .L26
	movw	r3, #24199
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #24192
	subhi	r2, r2, #24192
	addls	r2, r2, #8
	subhi	r2, r2, #8
	movw	r3, #4399
	cmp	r2, r3
	bhi	.L26
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	movs	r3, #1
.L66:
	str	r3, [r4, #16]
	b	.L26
.L32:
	cbz	r1, .L36
	cmp	r2, #800
	ite	cc
	rsbcc	r2, r2, #800
	subcs	r2, r2, #800
	cmp	r2, #199
	bhi	.L36
.L68:
	movs	r3, #2
	b	.L66
.L36:
	movs	r3, #0
	b	.L66
.L31:
	cmp	r1, #0
	bne	.L36
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L66
.L29:
	ldr	r3, [r4, #20]
	cbz	r1, .L39
	cmp	r3, #400
	bcs	.L40
	rsb	r3, r3, #400
	cmp	r3, #199
	bls	.L41
.L26:
	pop	{r4, pc}
.L40:
	sub	r1, r3, #400
	cmp	r1, #199
	movw	r1, #1099
	bhi	.L42
	cmp	r2, r1
.L69:
	bhi	.L43
	rsb	r2, r2, #1096
	adds	r2, r2, #4
.L63:
	cmp	r2, #199
	bhi	.L26
	movs	r1, #1
.L67:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L68
.L41:
	movw	r3, #1099
	cmp	r2, r3
	b	.L69
.L43:
	subw	r2, r2, #1100
	b	.L63
.L42:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1096
	addls	r3, r3, #4
	subwhi	r3, r3, #1100
	cmp	r3, #199
	bhi	.L26
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #199
	bhi	.L26
	movs	r1, #0
	b	.L67
.L39:
	movw	r2, #21999
	cmp	r3, r2
	itete	ls
	rsbls	r3, r3, #21888
	subhi	r3, r3, #21888
	addls	r3, r3, #112
	subhi	r3, r3, #112
	movw	r2, #3299
	cmp	r3, r2
	bhi	.L36
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #54
	bne	.L53
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L53
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L53:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L66
	.size	subghz_protocol_decoder_ditec_gol4_feed, .-subghz_protocol_decoder_ditec_gol4_feed
	.section	.text.subghz_protocol_decoder_ditec_gol4_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ditec_gol4_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ditec_gol4_get_hash_data, %function
subghz_protocol_decoder_ditec_gol4_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_ditec_gol4_get_hash_data, .-subghz_protocol_decoder_ditec_gol4_get_hash_data
	.section	.text.subghz_protocol_decoder_ditec_gol4_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ditec_gol4_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ditec_gol4_serialize, %function
subghz_protocol_decoder_ditec_gol4_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_ditec_gol4_serialize, .-subghz_protocol_decoder_ditec_gol4_serialize
	.section	.text.subghz_protocol_ditec_gol4_decode_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_ditec_gol4_decode_key, %function
subghz_protocol_ditec_gol4_decode_key:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	ldrd	r3, r0, [r0, #8]
	sub	sp, sp, #64
	movs	r2, #53
	add	r1, sp, #8
.L73:
	and	r4, r3, #1
	strb	r4, [r2, r1]
	lsrs	r3, r3, #1
	subs	r2, r2, #1
	orr	r3, r3, r0, lsl #31
	lsr	r0, r0, #1
	bcs	.L73
	movs	r3, #0
	str	r3, [sp]
	movs	r4, #1
	str	r3, [sp, #3]	@ unaligned
.L75:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	cbz	r2, .L74
	lsrs	r0, r3, #3
	mvns	r2, r3
	ldrb	r6, [sp, r0]	@ zero_extendqisi2
	and	r2, r2, #7
	lsl	r2, r4, r2
	orrs	r2, r2, r6
	strb	r2, [sp, r0]
.L74:
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #54
	bne	.L75
	movs	r2, #3
	movs	r4, #0
.L76:
	add	r0, sp, #1
	movs	r3, #2
.L77:
	ldrb	r6, [r0, #1]!	@ zero_extendqisi2
	mov	r1, r4
	adds	r3, r3, #1
	lsls	r1, r1, #7
	uxtb	r3, r3
	orr	r1, r1, r6, lsr #1
	cmp	r3, #7
	and	r4, r6, #1
	strb	r1, [r0]
	bne	.L77
	subs	r2, r2, #1
	ands	r2, r2, #255
	bne	.L76
	ldrb	r0, [sp]	@ zero_extendqisi2
	bl	gol4_bit_reverse
	mov	r9, r0
	ldrb	r0, [sp, #1]	@ zero_extendqisi2
	bl	gol4_bit_reverse
	mov	r7, r0
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	gol4_bit_reverse
	mov	r8, r0
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	bl	gol4_bit_reverse
	ldrb	r3, [sp, #2]	@ zero_extendqisi2
	and	r3, r3, #223
	mov	r4, r0
	lsls	r0, r3, #4
	uxtb	r0, r0
	orr	r0, r0, r3, lsr #4
	mvns	r0, r0
	uxtb	r0, r0
	bl	gol4_bit_reverse
	mov	r6, r0
	ldrb	r0, [sp, #5]	@ zero_extendqisi2
	bl	gol4_bit_reverse
	mov	r10, r0
	strb	r0, [sp, #5]
	ldrb	r0, [sp, #6]	@ zero_extendqisi2
	bl	gol4_bit_reverse
	lsls	r3, r0, #24
	itt	mi
	eormi	r10, r10, #1
	strbmi	r10, [sp, #5]
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	add	r3, r3, r3, lsl #1
	rsb	r3, r3, r3, lsl #3
	adds	r3, r3, #1
	add	r3, r3, r3, lsl #1
	rsb	r3, r3, r3, lsl #3
	uxtb	r3, r3
	adds	r1, r3, #1
	ands	r1, r1, #255
	mov	r2, r0
	beq	.L80
	mvns	r3, r3
	uxtb	r3, r3
	movs	r0, #0
.L81:
	add	r2, r2, r2, lsl #1
	adds	r0, r0, #1
	rsb	r2, r2, r2, lsl #3
	uxtb	ip, r0
	adds	r2, r2, #1
	cmp	r3, ip
	and	r2, r2, #255
	bhi	.L81
.L80:
	lsls	r4, r4, #16
	orr	r4, r4, r9, lsl #24
	eor	r2, r2, #105
	orr	r4, r4, r8
	uxtb	r2, r2
	eor	r1, r1, #167
	orr	r4, r4, r7, lsl #8
	and	r6, r6, #15
	orr	r1, r1, r2, lsl #8
	str	r4, [r5, #24]
	strb	r6, [r5, #30]
	str	r1, [r5, #32]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L82
	ldrb	r0, [r5, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L82:
	movs	r0, #4
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_ditec_gol4_decode_key, .-subghz_protocol_ditec_gol4_decode_key
	.section	.rodata.subghz_protocol_decoder_ditec_gol4_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"- Prog\000"
.LC2:
	.ascii	"\000"
.LC3:
	.ascii	"%s %db\015\012Key:0x%0lX%08lX\015\012Serial:0x%08lX"
	.ascii	"\015\012Btn:%01X %s\015\012Cnt:%04lX\000"
	.section	.text.subghz_protocol_decoder_ditec_gol4_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ditec_gol4_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ditec_gol4_get_string, %function
subghz_protocol_decoder_ditec_gol4_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #28
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_ditec_gol4_decode_key
	ldr	r3, .L96
	ldr	r7, [r4, #72]
	str	r7, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	mov	r1, #260
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	strh	r1, [r3, #14]	@ movhi
	ldr	r1, .L96+4
	ldr	r3, .L96+8
	ldr	r6, [r4, #64]
	ldr	r0, [r4, #48]
	str	r0, [sp, #4]
	cmp	r2, #0
	it	ne
	movne	r3, r1
	strd	r3, r7, [sp, #16]
	strd	r6, r2, [sp, #8]
	ldr	r3, [r4, #52]
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L96+12
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L97:
	.align	2
.L96:
	.word	subghz_block_generic_global
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.size	subghz_protocol_decoder_ditec_gol4_get_string, .-subghz_protocol_decoder_ditec_gol4_get_string
	.section	.rodata.subghz_protocol_ditec_gol4_encode_key.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC5:
	.ascii	"SubGhzProtocolDitecGOL4\000"
	.section	.text.subghz_protocol_ditec_gol4_encode_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_ditec_gol4_encode_key, %function
subghz_protocol_ditec_gol4_encode_key:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #68
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L99
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L99:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L100
	subs	r2, r5, #1
	cmp	r2, #3
	bhi	.L100
	tbh	[pc, r2, lsl #1]
.L102:
	.2byte	(.L105-.L102)/2
	.2byte	(.L104-.L102)/2
	.2byte	(.L103-.L102)/2
	.2byte	(.L101-.L102)/2
	.p2align 1
.L105:
	cmp	r0, #8
	bhi	.L100
	movs	r2, #1
	lsls	r2, r2, r0
	movw	r1, #277
	tst	r2, r1
	bne	.L137
	cmp	r0, #1
	it	eq
	moveq	r3, #2
.L100:
	mov	r0, r4
	strb	r3, [r0, #30]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L113
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	ldr	r2, .L166
	ldr	r1, .L166+4
	movs	r0, #5
	bl	furi_log_print_format
.L113:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L166+8
	cmp	r0, r3
	beq	.L114
	add	r0, r4, #32
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L115
	ldr	r5, [r4, #32]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r5
	cmp	r0, #65536
	bcc	.L116
.L117:
	movs	r3, #0
.L165:
	str	r3, [r4, #32]
.L115:
	ldr	r5, [r4, #32]
	ldrb	fp, [r4, #30]	@ zero_extendqisi2
	ldr	r3, [r4, #24]
	eor	r6, r5, #167
	and	fp, fp, #15
	ubfx	r5, r5, #8, #8
	lsrs	r0, r3, #24
	ubfx	r9, r3, #16, #8
	ubfx	r10, r3, #8, #8
	uxtb	r8, r3
	strb	fp, [sp, #2]
	uxtb	r6, r6
	eor	r5, r5, #105
	movs	r3, #0
.L119:
	uxtb	r2, r3
	cmp	r6, r2
	bhi	.L120
	movs	r7, #254
.L121:
	add	r6, r6, r6, lsl #1
	rsb	r6, r6, r6, lsl #3
	subs	r7, r7, #1
	adds	r6, r6, #1
	ands	r7, r7, #255
	and	r6, r6, #255
	bne	.L121
	lsls	r3, r5, #24
	it	mi
	eormi	r6, r6, #1
	bl	gol4_bit_reverse
	strb	r0, [sp]
	mov	r0, r10
	bl	gol4_bit_reverse
	strb	r0, [sp, #1]
	mov	r0, r8
	bl	gol4_bit_reverse
	strb	r0, [sp, #3]
	mov	r0, r9
	bl	gol4_bit_reverse
	strb	r0, [sp, #4]
	cmp	fp, #0
	bne	.L123
	movs	r3, #240
	strb	r3, [sp, #2]
.L123:
	ldrb	r0, [sp, #2]	@ zero_extendqisi2
	bl	gol4_bit_reverse
	mvns	r0, r0
	ubfx	r3, r0, #4, #4
	lsls	r0, r0, #4
	and	r0, r0, #208
	orrs	r0, r0, r3
	strb	r0, [sp, #2]
	mov	r0, r6
	bl	gol4_bit_reverse
	strb	r0, [sp, #5]
	mov	r6, r0
	mov	r0, r5
	bl	gol4_bit_reverse
	movs	r1, #0
	strb	r0, [sp, #6]
	mov	r3, r1
.L125:
	asr	r2, r6, r3
	lsls	r5, r2, #31
	add	r3, r3, #1
	it	mi
	eormi	r1, r1, #1
	cmp	r3, #8
	bne	.L125
	movs	r5, #0
	mov	r3, r5
.L127:
	asr	r2, r0, r3
	lsls	r2, r2, #31
	add	r3, r3, #1
	it	mi
	eormi	r5, r5, #1
	cmp	r3, #8
	bne	.L127
	movs	r2, #3
.L128:
	add	r0, sp, #7
	movs	r3, #6
.L129:
	ldrb	ip, [r0, #-1]!	@ zero_extendqisi2
	mov	r6, r7
	orr	r6, r6, ip, lsl #1
	subs	r3, r3, #1
	strb	r6, [r0]
	uxtb	r6, r3
	cmp	r6, #1
	lsr	r7, ip, #7
	sxtb	r3, r3
	bne	.L129
	subs	r2, r2, #1
	ands	r2, r2, #255
	bne	.L128
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	cmp	r5, r1
	ite	eq
	andeq	r3, r3, #251
	orrne	r3, r3, #4
	add	r5, sp, #8
	strb	r3, [sp, #6]
	mov	r6, r5
	movs	r3, #0
.L133:
	ubfx	r1, r3, #3, #5
	adds	r1, r1, #64
	add	r1, sp, r1
	mvns	r0, r3
	ldrb	r1, [r1, #-64]	@ zero_extendqisi2
	and	r0, r0, #7
	asrs	r1, r1, r0
	adds	r3, r3, #1
	and	r1, r1, #1
	cmp	r3, #54
	strb	r1, [r6], #1
	bne	.L133
	movs	r3, #0
	mov	r1, r3
.L134:
	ldrb	r0, [r5], #1	@ zero_extendqisi2
	adds	r2, r2, #1
	adds	r3, r3, r3
	uxtb	r2, r2
	adcs	r1, r1, r1
	and	r0, r0, #1
	cmp	r2, #54
	orr	r3, r3, r0
	bne	.L134
	strd	r3, r1, [r4, #8]
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L104:
	cmp	r0, #4
	beq	.L137
	bhi	.L106
	cmp	r0, #3
	ite	eq
	moveq	r3, #3
	movne	r3, #4
	b	.L100
.L106:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L100
.L103:
	cmp	r0, #8
	bhi	.L100
	adr	r2, .L109
	ldr	pc, [r2, r0, lsl #2]
	.p2align 2
.L109:
	.word	.L108+1
	.word	.L139+1
	.word	.L139+1
	.word	.L100+1
	.word	.L139+1
	.word	.L100+1
	.word	.L100+1
	.word	.L100+1
	.word	.L108+1
	.p2align 1
.L108:
	movs	r3, #2
	b	.L100
.L101:
	cmp	r0, #8
	bhi	.L100
	adr	r2, .L111
	ldr	pc, [r2, r0, lsl #2]
	.p2align 2
.L111:
	.word	.L139+1
	.word	.L140+1
	.word	.L140+1
	.word	.L100+1
	.word	.L140+1
	.word	.L100+1
	.word	.L100+1
	.word	.L100+1
	.word	.L140+1
	.p2align 1
.L137:
	mov	r3, r5
	b	.L100
.L139:
	movs	r3, #8
	b	.L100
.L140:
	movs	r3, #0
	b	.L100
.L116:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #32]
	add	r3, r3, r0
	b	.L165
.L114:
	ldr	r3, [r4, #32]
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L117
	cbz	r3, .L118
	movw	r1, #65534
	cmp	r3, r1
	beq	.L118
	str	r1, [r4, #32]
	b	.L115
.L118:
	str	r2, [r4, #32]
	b	.L115
.L120:
	add	r5, r5, r5, lsl #1
	rsb	r5, r5, r5, lsl #3
	adds	r5, r5, #1
	and	r5, r5, #255
	adds	r3, r3, #1
	b	.L119
.L167:
	.align	2
.L166:
	.word	.LC4
	.word	.LC5
	.word	-2147483647
	.size	subghz_protocol_ditec_gol4_encode_key, .-subghz_protocol_ditec_gol4_encode_key
	.section	.rodata.subghz_protocol_encoder_ditec_gol4_deserialize.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Repeat\000"
.LC7:
	.ascii	"Rewind error\000"
.LC8:
	.ascii	"Key\000"
.LC9:
	.ascii	"Unable to update Key\000"
	.section	.text.subghz_protocol_encoder_ditec_gol4_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ditec_gol4_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ditec_gol4_deserialize, %function
subghz_protocol_encoder_ditec_gol4_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	add	r7, r0, #24
	mov	r4, r0
	movs	r2, #54
	mov	r0, r7
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r6, r0
	cbnz	r0, .L168
	ldr	r1, .L180
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r0, r7
	bl	subghz_protocol_ditec_gol4_decode_key
	mov	r0, r7
	bl	subghz_protocol_ditec_gol4_encode_key
	ldr	r3, [r4, #20]
	ldr	ip, .L180+24
	ldr	r2, .L180+4
	ldrb	r1, [r4, #52]	@ zero_extendqisi2
	strd	ip, r2, [r3]
	subs	r0, r1, #1
	adds	r3, r3, #8
.L170:
	adds	r2, r0, #1
	bne	.L172
	adds	r1, r1, #1
	lsls	r1, r1, #1
	str	r1, [r4, #16]
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L173
	ldr	r2, .L180+8
.L179:
	ldr	r1, .L180+12
	movs	r0, #2
	bl	furi_log_print_format
.L168:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L172:
	ldrd	r2, r8, [r4, #32]
	rsb	lr, r0, #32
	sub	r7, r0, #32
	lsrs	r2, r2, r0
	lsl	lr, r8, lr
	lsr	r7, r8, r7
	orr	r2, r2, lr
	orrs	r2, r2, r7
	lsls	r7, r2, #31
	add	ip, r3, #4
	ittee	pl
	movwpl	r7, #1100
	movpl	r2, #400
	movmi	r7, #400
	movwmi	r2, #1100
	orr	r7, r7, #1073741824
	orr	r2, r2, #-2147483648
	str	r7, [r3], #8
	subs	r0, r0, #1
	str	r2, [ip]
	b	.L170
.L173:
	movs	r3, #0
	strd	r3, r3, [sp]
	ldrd	lr, ip, [r4, #32]
	add	r7, sp, #8
.L174:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, lr, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r7, #-1]!
	bne	.L174
	ldr	r1, .L180+16
	movs	r3, #8
	mov	r2, sp
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L175
	ldr	r2, .L180+20
	b	.L179
.L175:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L168
.L181:
	.align	2
.L180:
	.word	.LC6
	.word	-2147482848
	.word	.LC7
	.word	.LC5
	.word	.LC8
	.word	.LC9
	.word	1073766024
	.size	subghz_protocol_encoder_ditec_gol4_deserialize, .-subghz_protocol_encoder_ditec_gol4_deserialize
	.section	.text.subghz_protocol_ditec_gol4_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_ditec_gol4_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_ditec_gol4_create_data, %function
subghz_protocol_ditec_gol4_create_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	strb	r3, [r0, #54]
	ldrh	r3, [sp, #16]
	str	r3, [r0, #56]
	add	r4, r0, #24
	movs	r3, #54
	strh	r3, [r0, #52]	@ movhi
	mov	r5, r1
	str	r2, [r0, #48]
	mov	r0, r4
	bl	subghz_protocol_ditec_gol4_encode_key
	ldr	r2, [sp, #20]
	mov	r1, r5
	mov	r0, r4
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_ditec_gol4_create_data, .-subghz_protocol_ditec_gol4_create_data
	.global	subghz_protocol_ditec_gol4
	.section	.rodata.subghz_protocol_ditec_gol4,"a"
	.align	2
	.type	subghz_protocol_ditec_gol4, %object
	.size	subghz_protocol_ditec_gol4, 20
subghz_protocol_ditec_gol4:
	.word	.LC0
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_ditec_gol4_encoder
	.word	subghz_protocol_ditec_gol4_decoder
	.space	4
	.global	subghz_protocol_ditec_gol4_encoder
	.section	.rodata.subghz_protocol_ditec_gol4_encoder,"a"
	.align	2
	.type	subghz_protocol_ditec_gol4_encoder, %object
	.size	subghz_protocol_ditec_gol4_encoder, 20
subghz_protocol_ditec_gol4_encoder:
	.word	subghz_protocol_encoder_ditec_gol4_alloc
	.word	subghz_protocol_encoder_ditec_gol4_free
	.word	subghz_protocol_encoder_ditec_gol4_deserialize
	.word	subghz_protocol_encoder_ditec_gol4_stop
	.word	subghz_protocol_encoder_ditec_gol4_yield
	.global	subghz_protocol_ditec_gol4_decoder
	.section	.rodata.subghz_protocol_ditec_gol4_decoder,"a"
	.align	2
	.type	subghz_protocol_ditec_gol4_decoder, %object
	.size	subghz_protocol_ditec_gol4_decoder, 40
subghz_protocol_ditec_gol4_decoder:
	.word	subghz_protocol_decoder_ditec_gol4_alloc
	.word	subghz_protocol_decoder_ditec_gol4_free
	.word	subghz_protocol_decoder_ditec_gol4_feed
	.word	subghz_protocol_decoder_ditec_gol4_reset
	.word	0
	.word	subghz_protocol_decoder_ditec_gol4_get_string
	.word	subghz_protocol_decoder_ditec_gol4_serialize
	.word	subghz_protocol_decoder_ditec_gol4_deserialize
	.word	subghz_protocol_decoder_ditec_gol4_get_hash_data
	.word	0
