@ Main firmware build of lib/subghz/protocols/chamberlain_code.c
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
	.file	"chamberlain_code.c"
	.text
	.section	.text.subghz_protocol_encoder_chamb_code_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_chamb_code_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_chamb_code_alloc, %function
subghz_protocol_encoder_chamb_code_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #24
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_chamb_code
	.size	subghz_protocol_encoder_chamb_code_alloc, .-subghz_protocol_encoder_chamb_code_alloc
	.section	.text.subghz_protocol_decoder_chamb_code_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_chamb_code_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_chamb_code_alloc, %function
subghz_protocol_decoder_chamb_code_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L21:
	.align	2
.L20:
	.word	subghz_protocol_chamb_code
	.size	subghz_protocol_decoder_chamb_code_alloc, .-subghz_protocol_decoder_chamb_code_alloc
	.section	.rodata.subghz_protocol_decoder_chamb_code_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key:0x%03lX\015\012Yek:0x%03lX\015\012"
	.ascii	"\000"
.LC1:
	.ascii	"DIP:gfedcba\015\012\000"
.LC2:
	.ascii	"DIP:hgfedxab\015\012\000"
.LC3:
	.ascii	"DIP:ihgfedabc\015\012\000"
	.section	.text.subghz_protocol_decoder_chamb_code_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_chamb_code_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_chamb_code_get_string, %function
subghz_protocol_decoder_chamb_code_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	ldr	r6, [r0, #48]
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	mov	r5, r1
	mov	r0, r6
	ldr	r1, [r4, #52]
	bl	subghz_protocol_blocks_reverse_key
	strd	r6, r0, [sp]
	ldr	r1, .L29
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	ldrh	r3, [r4, #68]
	cmp	r3, #8
	beq	.L25
	cmp	r3, #9
	beq	.L26
	cmp	r3, #7
	bne	.L24
	ldr	r2, .L29+4
.L28:
	mov	r1, r6
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	subghz_block_cat_dip
.L25:
	ldr	r2, .L29+8
	b	.L28
.L26:
	ldr	r2, .L29+12
	b	.L28
.L24:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L30:
	.align	2
.L29:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	subghz_protocol_decoder_chamb_code_get_string, .-subghz_protocol_decoder_chamb_code_get_string
	.section	.rodata.subghz_protocol_decoder_chamb_code_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Wrong number of bits in key\000"
.LC5:
	.ascii	"SubGhzProtocolChambCode\000"
	.section	.text.subghz_protocol_decoder_chamb_code_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_chamb_code_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_chamb_code_deserialize, %function
subghz_protocol_decoder_chamb_code_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L31
	ldrh	r3, [r4, #68]
	cmp	r3, #10
	bls	.L31
	movs	r0, #2
	ldr	r2, .L33
	ldr	r1, .L33+4
	bl	furi_log_print_format
	mvn	r0, #10
.L31:
	pop	{r4, pc}
.L34:
	.align	2
.L33:
	.word	.LC4
	.word	.LC5
	.size	subghz_protocol_decoder_chamb_code_deserialize, .-subghz_protocol_decoder_chamb_code_deserialize
	.section	.text.subghz_protocol_decoder_chamb_code_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_chamb_code_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_chamb_code_feed, %function
subghz_protocol_decoder_chamb_code_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, [r0, #16]
	mov	r4, r0
	cmp	r3, #3
	bhi	.L35
	tbb	[pc, r3]
.L38:
	.byte	(.L41-.L38)/2
	.byte	(.L40-.L38)/2
	.byte	(.L39-.L38)/2
	.byte	(.L37-.L38)/2
	.p2align 1
.L41:
	cbnz	r1, .L35
	movw	r3, #38999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #38912
	subhi	r2, r2, #38912
	addls	r2, r2, #88
	subhi	r2, r2, #88
	cmp	r2, #4000
	bcs	.L35
	movs	r3, #1
.L96:
	str	r3, [r4, #16]
.L35:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L40:
	cmp	r1, #0
	beq	.L47
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #199
	bhi	.L47
	movs	r3, #0
	movs	r2, #1
	strd	r2, [r4, #24]
	movs	r3, #1
.L97:
	strb	r3, [r4, #32]
	movs	r3, #2
	b	.L96
.L39:
	cmp	r1, #0
	bne	.L47
	movw	r3, #5000
	cmp	r2, r3
	bls	.L48
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #9
	bls	.L47
	cmp	r3, #11
	str	r1, [r4, #64]
	strb	r1, [r4, #70]
	bhi	.L47
	ldrd	r3, r6, [r4, #24]
	movw	r1, #65295
	ands	r1, r1, r3
	and	r5, r6, #3840
	mov	r0, #256
	movw	r2, #4353
	cmp	r5, r0
	it	eq
	cmpeq	r1, r2
	bne	.L49
	bic	r2, r3, #65280
	bic	r2, r2, #15
	bic	r1, r6, #3840
	lsrs	r2, r2, #12
	orr	r2, r2, r1, lsl #20
	ubfx	r3, r3, #4, #4
	orrs	r3, r3, r2
	lsrs	r1, r1, #12
	movs	r7, #7
.L50:
	movs	r2, #0
	strb	r7, [r4, #32]
	mov	ip, r3
	mov	r8, r1
	mov	r5, r2
	mov	r0, r2
	movs	r6, #1
.L52:
	uxtb	lr, r2
	cmp	r7, lr
	bhi	.L56
	ldr	r3, [r4, #4]
	strh	r7, [r4, #68]	@ movhi
	strd	r5, r0, [r4, #24]
	strd	r5, r0, [r4, #48]
	cmp	r3, #0
	beq	.L47
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L47
.L49:
	movw	r1, #61455
	and	r2, r6, #240
	movw	r7, #4097
	ands	r1, r1, r3
	cmp	r2, #16
	it	eq
	cmpeq	r1, r7
	bne	.L51
	lsrs	r3, r3, #4
	orr	r3, r3, r6, lsl #28
	lsrs	r1, r6, #4
	bic	r3, r3, #3840
	bic	r1, r1, #-268435456
	orr	r3, r3, #1792
	bic	r1, r1, #15
	movs	r7, #8
	b	.L50
.L51:
	and	r2, r3, #15
	cmp	r5, r0
	it	eq
	cmpeq	r2, #1
	bne	.L47
	lsrs	r1, r6, #4
	lsrs	r3, r3, #4
	bic	r1, r1, #-268435456
	orr	r3, r3, r6, lsl #28
	bic	r1, r1, #240
	movs	r7, #9
	b	.L50
.L56:
	and	lr, ip, #15
	cmp	lr, #7
	bne	.L53
	sub	lr, r2, #32
	rsb	r9, r2, #32
	lsr	r9, r6, r9
	lsl	lr, r6, lr
	orr	lr, lr, r9
	lsl	r9, r6, r2
	bic	r5, r5, r9
	bic	r0, r0, lr
.L54:
	lsr	ip, ip, #4
	orr	ip, ip, r8, lsl #28
	adds	r2, r2, #1
	lsr	r8, r8, #4
	b	.L52
.L53:
	cmp	lr, #3
	beq	.L55
	strd	r3, r1, [r4, #24]
.L47:
	movs	r3, #0
	b	.L96
.L55:
	sub	lr, r2, #32
	rsb	r9, r2, #32
	lsr	r9, r6, r9
	lsl	lr, r6, lr
	orr	lr, lr, r9
	lsl	r9, r6, r2
	orr	r5, r9, r5
	orr	r0, lr, r0
	b	.L54
.L48:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L96
.L37:
	cmp	r1, #0
	beq	.L47
	ldr	r3, [r4, #20]
	movw	r1, #2999
	cmp	r3, r1
	bhi	.L57
	rsb	r1, r3, #2992
	adds	r1, r1, #8
	cmp	r1, #199
	bhi	.L58
.L98:
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #199
	bhi	.L47
	ldrd	r3, r2, [r4, #24]
	lsls	r2, r2, #4
	orr	r2, r2, r3, lsr #28
	lsls	r3, r3, #4
	orr	r3, r3, #1
.L95:
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	b	.L97
.L57:
	subw	r3, r3, #3000
	cmp	r3, #199
	bhi	.L47
	b	.L98
.L58:
	cmp	r3, #2000
	bcs	.L62
	rsb	r1, r3, #2000
	cmp	r1, #199
	bls	.L63
	cmp	r3, #1000
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bhi	.L47
	movw	r3, #2999
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #2992
	addls	r2, r2, #8
	subwhi	r2, r2, #3000
	cmp	r2, #199
	bhi	.L47
	ldrd	r3, r2, [r4, #24]
	lsls	r2, r2, #4
	orr	r2, r2, r3, lsr #28
	lsls	r3, r3, #4
	orr	r3, r3, #7
	b	.L95
.L62:
	sub	r3, r3, #2000
	cmp	r3, #199
	bhi	.L47
.L63:
	cmp	r2, #2000
	bcs	.L65
	rsb	r2, r2, #2000
	b	.L91
.L65:
	sub	r2, r2, #2000
.L91:
	cmp	r2, #199
	bhi	.L47
	ldrd	r3, r2, [r4, #24]
	lsls	r2, r2, #4
	orr	r2, r2, r3, lsr #28
	lsls	r3, r3, #4
	orr	r3, r3, #3
	b	.L95
	.size	subghz_protocol_decoder_chamb_code_feed, .-subghz_protocol_decoder_chamb_code_feed
	.section	.rodata.subghz_protocol_encoder_chamb_code_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Invalid bits count\000"
	.section	.text.subghz_protocol_encoder_chamb_code_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_chamb_code_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_chamb_code_deserialize, %function
subghz_protocol_encoder_chamb_code_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #24
	adds	r0, r0, #24
	mov	r4, r1
	bl	subghz_block_generic_deserialize
	mov	r6, r0
	cbnz	r0, .L100
	ldrh	r3, [r5, #52]
	cmp	r3, #10
	bls	.L102
	ldr	r2, .L129
	ldr	r1, .L129+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #10
.L100:
	mov	r0, r6
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L102:
	mov	r1, r4
	mov	r0, r5
	bl	subghz_block_encoder_read_repeat
	ldrb	r1, [r5, #52]	@ zero_extendqisi2
	ldrh	r4, [r5, #52]
	ldrd	r8, lr, [r5, #32]
	subs	r1, r1, #1
	mov	r2, r6
	mov	r3, r6
.L103:
	adds	r0, r1, #1
	bne	.L106
	cmp	r4, #8
	beq	.L107
	cmp	r4, #9
	beq	.L108
	cmp	r4, #7
	bne	.L109
	lsrs	r1, r2, #4
	lsls	r7, r2, #4
	orr	r1, r1, r3, lsl #28
	lsrs	r4, r3, #4
	and	r7, r7, #255
	lsls	r4, r4, #16
	orr	r7, r7, r1, lsl #16
	orr	r4, r4, r1, lsr #16
	orr	r7, r7, #4352
	orr	r7, r7, #1
	orr	r4, r4, #256
.L110:
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	strh	r3, [sp, #20]	@ movhi
	mov	r8, r3
.L111:
	mov	r2, r8
	movs	r3, #10
	add	r8, r8, #1
	add	r1, sp, #12
	movs	r0, #0
	bl	subghz_protocol_blocks_set_bit_array
	cmp	r8, #36
	bne	.L111
	ldrh	r3, [r5, #52]
	cmp	r3, #8
	beq	.L112
	cmp	r3, #9
	beq	.L117
	cmp	r3, #7
	bne	.L114
.L117:
	rsb	r0, r8, #79
	sub	r2, r8, #47
	rsb	r3, r8, #47
	lsl	r2, r4, r2
	lsr	r0, r7, r0
	orrs	r0, r0, r2
	lsr	r3, r4, r3
	orrs	r0, r0, r3
	ands	r0, r0, #1
	mov	r2, r8
	it	ne
	movne	r0, #1
	add	r8, r8, #1
	movs	r3, #10
	add	r1, sp, #12
	bl	subghz_protocol_blocks_set_bit_array
	cmp	r8, #80
	bne	.L117
.L114:
	mov	r3, #1000
	movs	r2, #0
	strd	r3, r2, [sp]
	mov	r1, r8
	ldrd	r3, r2, [r5, #16]
	add	r0, sp, #12
	bl	subghz_protocol_blocks_get_upload_from_bit_array
	movs	r3, #1
	str	r0, [r5, #16]
	strb	r3, [r5, #4]
	b	.L100
.L106:
	rsb	ip, r1, #32
	sub	r7, r1, #32
	lsr	r0, r8, r1
	lsl	ip, lr, ip
	lsr	r7, lr, r7
	orr	r0, r0, ip
	lsls	r3, r3, #4
	orrs	r0, r0, r7
	lsls	r7, r0, #31
	orr	r3, r3, r2, lsr #28
	lsl	r2, r2, #4
	ite	pl
	orrpl	r2, r2, #7
	orrmi	r2, r2, #3
	subs	r1, r1, #1
	b	.L103
.L107:
	lsrs	r1, r2, #12
	lsls	r7, r2, #4
	orr	r1, r1, r3, lsl #20
	lsrs	r4, r3, #12
	and	r7, r7, #4080
	lsls	r4, r4, #16
	orr	r7, r7, r1, lsl #16
	orr	r4, r4, r1, lsr #16
	orr	r7, r7, #4096
	orr	r7, r7, #1
	orr	r4, r4, #16
	b	.L110
.L108:
	lsls	r3, r3, #4
	orr	r3, r3, r2, lsr #28
	lsls	r2, r2, #4
	orr	r7, r2, #1
	orr	r4, r3, #256
	b	.L110
.L109:
	ldr	r2, .L129+8
	ldr	r1, .L129+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #11
	b	.L100
.L112:
	rsb	r0, r8, #75
	sub	r2, r8, #43
	rsb	r3, r8, #43
	lsl	r2, r4, r2
	lsr	r0, r7, r0
	orrs	r0, r0, r2
	lsr	r3, r4, r3
	orrs	r0, r0, r3
	ands	r0, r0, #1
	mov	r2, r8
	it	ne
	movne	r0, #1
	add	r8, r8, #1
	movs	r3, #10
	add	r1, sp, #12
	bl	subghz_protocol_blocks_set_bit_array
	cmp	r8, #76
	bne	.L112
	b	.L114
.L130:
	.align	2
.L129:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	subghz_protocol_encoder_chamb_code_deserialize, .-subghz_protocol_encoder_chamb_code_deserialize
	.global	subghz_protocol_chamb_code
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Cham_Code\000"
	.section	.rodata.subghz_protocol_chamb_code,"a"
	.align	2
	.type	subghz_protocol_chamb_code, %object
	.size	subghz_protocol_chamb_code, 20
subghz_protocol_chamb_code:
	.word	.LC7
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_chamb_code_encoder
	.word	subghz_protocol_chamb_code_decoder
	.space	4
	.global	subghz_protocol_chamb_code_encoder
	.section	.rodata.subghz_protocol_chamb_code_encoder,"a"
	.align	2
	.type	subghz_protocol_chamb_code_encoder, %object
	.size	subghz_protocol_chamb_code_encoder, 20
subghz_protocol_chamb_code_encoder:
	.word	subghz_protocol_encoder_chamb_code_alloc
	.word	subghz_protocol_encoder_chamb_code_free
	.word	subghz_protocol_encoder_chamb_code_deserialize
	.word	subghz_protocol_encoder_chamb_code_stop
	.word	subghz_protocol_encoder_chamb_code_yield
	.global	subghz_protocol_chamb_code_decoder
	.section	.rodata.subghz_protocol_chamb_code_decoder,"a"
	.align	2
	.type	subghz_protocol_chamb_code_decoder, %object
	.size	subghz_protocol_chamb_code_decoder, 40
subghz_protocol_chamb_code_decoder:
	.word	subghz_protocol_decoder_chamb_code_alloc
	.word	subghz_protocol_decoder_chamb_code_free
	.word	subghz_protocol_decoder_chamb_code_feed
	.word	subghz_protocol_decoder_chamb_code_reset
	.word	0
	.word	subghz_protocol_decoder_chamb_code_get_string
	.word	subghz_protocol_decoder_chamb_code_serialize
	.word	subghz_protocol_decoder_chamb_code_deserialize
	.word	subghz_protocol_decoder_chamb_code_get_hash_data
	.word	0
