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
	push	{r4, r5, lr}
	subs	r1, r0, #1
	adds	r0, r0, #6
.L2:
	movs	r2, #0
	ldrb	r5, [r1, #1]!	@ zero_extendqisi2
	mov	r3, r2
.L3:
	asr	r4, r5, r2
	and	r4, r4, #1
	adds	r2, r2, #1
	orr	r3, r4, r3, lsl #1
	cmp	r2, #8
	uxtb	r3, r3
	bne	.L3
	cmp	r0, r1
	strb	r3, [r1]
	bne	.L2
	pop	{r4, r5, pc}
	.size	gol4_bit_reverse, .-gol4_bit_reverse
	.section	.text.gol4_lcg_step,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gol4_lcg_step, %function
gol4_lcg_step:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
.L7:
	uxtb	r2, r3
	cmp	r1, r2
	bhi	.L8
	bx	lr
.L8:
	add	r0, r0, r0, lsl #1
	rsb	r0, r0, r0, lsl #3
	adds	r0, r0, #1
	and	r0, r0, #255
	adds	r3, r3, #1
	b	.L7
	.size	gol4_lcg_step, .-gol4_lcg_step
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
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r3, #4
	movs	r2, #128
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_ditec_gol4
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
	@ link register save eliminated.
	ldr	r0, .L28
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L29:
	.align	2
.L28:
	.word	subghz_protocol_ditec_gol4
	.size	subghz_protocol_decoder_ditec_gol4_alloc, .-subghz_protocol_decoder_ditec_gol4_alloc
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
	cbnz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima205:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	ldr	r3, [r0, #16]
	cmp	r3, #3
	bhi	.L30
	tbb	[pc, r3]
.L34:
	.byte	(.L37-.L34)/2
	.byte	(.L36-.L34)/2
	.byte	(.L35-.L34)/2
	.byte	(.L33-.L34)/2
	.p2align 1
.L37:
	cbnz	r1, .L30
	movw	r3, #24199
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #24192
	subhi	r2, r2, #24192
	addls	r2, r2, #8
	subhi	r2, r2, #8
	movw	r3, #4399
	cmp	r2, r3
	bhi	.L30
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	movs	r3, #1
.L70:
	str	r3, [r4, #16]
	b	.L30
.L36:
	cbz	r1, .L40
	cmp	r2, #800
	ite	cc
	rsbcc	r2, r2, #800
	subcs	r2, r2, #800
	cmp	r2, #199
	bhi	.L40
.L72:
	movs	r3, #2
	b	.L70
.L40:
	movs	r3, #0
	b	.L70
.L35:
	cmp	r1, #0
	bne	.L40
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L70
.L33:
	ldr	r3, [r4, #20]
	cbz	r1, .L43
	cmp	r3, #400
	bcs	.L44
	rsb	r3, r3, #400
	cmp	r3, #199
	bls	.L45
.L30:
	pop	{r4, pc}
.L44:
	sub	r1, r3, #400
	cmp	r1, #199
	movw	r1, #1099
	bhi	.L46
	cmp	r2, r1
.L73:
	bhi	.L47
	rsb	r2, r2, #1096
	adds	r2, r2, #4
.L67:
	cmp	r2, #199
	bhi	.L30
	movs	r1, #1
.L71:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L72
.L45:
	movw	r3, #1099
	cmp	r2, r3
	b	.L73
.L47:
	subw	r2, r2, #1100
	b	.L67
.L46:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1096
	addls	r3, r3, #4
	subwhi	r3, r3, #1100
	cmp	r3, #199
	bhi	.L30
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #199
	bhi	.L30
	movs	r1, #0
	b	.L71
.L43:
	movw	r2, #21999
	cmp	r3, r2
	itete	ls
	rsbls	r3, r3, #21888
	subhi	r3, r3, #21888
	addls	r3, r3, #112
	subhi	r3, r3, #112
	movw	r2, #3299
	cmp	r3, r2
	bhi	.L40
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #54
	bne	.L57
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L57
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L57:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L70
	.size	subghz_protocol_decoder_ditec_gol4_feed, .-subghz_protocol_decoder_ditec_gol4_feed
	.section	.rodata.subghz_protocol_ditec_gol4_encode_key.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC1:
	.ascii	"SubGhzProtocolDitecGOL4\000"
	.section	.text.subghz_protocol_ditec_gol4_encode_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_ditec_gol4_encode_key, %function
subghz_protocol_ditec_gol4_encode_key:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L78
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L78:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L79
	subs	r2, r5, #1
	cmp	r2, #3
	bhi	.L79
	tbb	[pc, r2]
.L81:
	.byte	(.L84-.L81)/2
	.byte	(.L83-.L81)/2
	.byte	(.L82-.L81)/2
	.byte	(.L80-.L81)/2
	.p2align 1
.L84:
	cmp	r0, #8
	bhi	.L79
	movs	r2, #1
	lsls	r2, r2, r0
	movw	r1, #277
	tst	r2, r1
	bne	.L103
	cmp	r0, #1
	it	eq
	moveq	r3, #2
.L79:
	mov	r0, r4
	strb	r3, [r0, #30]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L92
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	ldr	r2, .L118
	ldr	r1, .L118+4
	movs	r0, #5
	bl	furi_log_print_format
.L92:
	movs	r3, #0
	mov	r1, r3
	movw	r2, #65535
	add	r0, r4, #32
	bl	subghz_block_counter_next
	ldr	r3, [r4, #24]
	ldr	r0, [r4, #32]
	ldrb	r5, [r4, #30]	@ zero_extendqisi2
	strb	r3, [sp, #3]
	lsrs	r2, r3, #24
	eor	r7, r0, #167
	strb	r2, [sp]
	uxtb	r7, r7
	lsrs	r2, r3, #16
	ubfx	r0, r0, #8, #8
	strb	r2, [sp, #4]
	mov	r1, r7
	lsrs	r2, r3, #8
	and	r5, r5, #15
	eor	r0, r0, #105
	strb	r2, [sp, #1]
	strb	r5, [sp, #2]
	bl	gol4_lcg_step
	movs	r1, #254
	mov	r6, r0
	mov	r0, r7
	bl	gol4_lcg_step
	lsls	r3, r6, #24
	itt	mi
	eormi	r0, r0, #1
	uxtbmi	r0, r0
	strb	r0, [sp, #5]
	strb	r6, [sp, #6]
	cbnz	r5, .L94
	movs	r3, #240
	strb	r3, [sp, #2]
.L94:
	mov	r0, sp
	bl	gol4_bit_reverse
	ldrb	r3, [sp, #2]	@ zero_extendqisi2
	mvns	r3, r3
	uxtb	r2, r3
	ubfx	r3, r3, #4, #4
	orr	r3, r3, r2, lsl #4
	bic	r3, r3, #32
	ldrb	r2, [sp, #5]	@ zero_extendqisi2
	strb	r3, [sp, #2]
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	movs	r0, #0
	eors	r2, r2, r3
.L95:
	cmp	r2, #0
	bne	.L96
	movs	r3, #3
.L97:
	add	r5, sp, #7
	movs	r1, #5
.L98:
	ldrb	r7, [r5, #-1]!	@ zero_extendqisi2
	mov	r6, r2
	subs	r1, r1, #1
	orr	r6, r6, r7, lsl #1
	ands	r1, r1, #255
	lsr	r2, r7, #7
	strb	r6, [r5]
	bne	.L98
	subs	r3, r3, #1
	ands	r3, r3, #255
	bne	.L97
	ldrb	r2, [sp, #6]	@ zero_extendqisi2
	bic	r2, r2, #4
	orr	r2, r2, r0, lsl #2
	strb	r2, [sp, #6]
	mov	r0, sp
	movs	r1, #7
	mov	r2, r3
.L100:
	ldrb	r5, [r0], #1	@ zero_extendqisi2
	subs	r1, r1, #1
	lsls	r2, r2, #8
	ands	r1, r1, #255
	orr	r2, r2, r3, lsr #24
	orr	r3, r5, r3, lsl #8
	bne	.L100
	lsrs	r3, r3, #2
	orr	r3, r3, r2, lsl #30
	lsrs	r2, r2, #2
	strd	r3, r2, [r4, #8]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L83:
	cmp	r0, #4
	beq	.L103
	bhi	.L85
	cmp	r0, #3
	ite	eq
	moveq	r3, #3
	movne	r3, #4
	b	.L79
.L85:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L79
.L82:
	cmp	r0, #8
	bhi	.L79
	adr	r2, .L88
	ldr	pc, [r2, r0, lsl #2]
	.p2align 2
.L88:
	.word	.L87+1
	.word	.L105+1
	.word	.L105+1
	.word	.L79+1
	.word	.L105+1
	.word	.L79+1
	.word	.L79+1
	.word	.L79+1
	.word	.L87+1
	.p2align 1
.L87:
	movs	r3, #2
	b	.L79
.L80:
	cmp	r0, #8
	bhi	.L79
	adr	r2, .L90
	ldr	pc, [r2, r0, lsl #2]
	.p2align 2
.L90:
	.word	.L105+1
	.word	.L106+1
	.word	.L106+1
	.word	.L79+1
	.word	.L106+1
	.word	.L79+1
	.word	.L79+1
	.word	.L79+1
	.word	.L106+1
	.p2align 1
.L103:
	mov	r3, r5
	b	.L79
.L105:
	movs	r3, #8
	b	.L79
.L106:
	movs	r3, #0
	b	.L79
.L96:
	and	r3, r2, #1
	eors	r0, r0, r3
	lsrs	r2, r2, #1
	b	.L95
.L119:
	.align	2
.L118:
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_ditec_gol4_encode_key, .-subghz_protocol_ditec_gol4_encode_key
	.section	.text.subghz_protocol_ditec_gol4_decode_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_ditec_gol4_decode_key, %function
subghz_protocol_ditec_gol4_decode_key:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r2, [r0, #8]
	lsls	r2, r2, #2
	push	{r0, r1, r4, r5, r6, lr}
	orr	r2, r2, r3, lsr #30
	mov	r6, r0
	lsls	r3, r3, #2
	movs	r1, #6
.L121:
	strb	r3, [sp, r1]
	lsrs	r3, r3, #8
	subs	r1, r1, #1
	orr	r3, r3, r2, lsl #24
	lsr	r2, r2, #8
	bcs	.L121
	movs	r2, #3
	movs	r4, #0
.L122:
	add	r0, sp, #1
	movs	r3, #2
.L123:
	ldrb	r5, [r0, #1]!	@ zero_extendqisi2
	mov	r1, r4
	adds	r3, r3, #1
	lsls	r1, r1, #7
	uxtb	r3, r3
	orr	r1, r1, r5, lsr #1
	cmp	r3, #7
	and	r4, r5, #1
	strb	r1, [r0]
	bne	.L123
	subs	r2, r2, #1
	ands	r2, r2, #255
	bne	.L122
	ldrb	r2, [sp, #2]	@ zero_extendqisi2
	and	r2, r2, #223
	lsls	r3, r2, #4
	orr	r3, r3, r2, lsr #4
	mvns	r3, r3
	mov	r0, sp
	strb	r3, [sp, #2]
	bl	gol4_bit_reverse
	ldrsb	r3, [sp, #6]
	ldrb	r5, [sp, #6]	@ zero_extendqisi2
	cmp	r3, #0
	ittt	lt
	ldrblt	r3, [sp, #5]	@ zero_extendqisi2
	eorlt	r3, r3, #1
	strblt	r3, [sp, #5]
	ldrb	r0, [sp, #5]	@ zero_extendqisi2
	movs	r1, #2
	bl	gol4_lcg_step
	mov	r4, r0
	cbz	r0, .L126
	rsbs	r1, r0, #0
	uxtb	r1, r1
	mov	r0, r5
	bl	gol4_lcg_step
	mov	r5, r0
.L126:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	ldrb	r2, [sp]	@ zero_extendqisi2
	lsls	r3, r3, #16
	orr	r3, r3, r2, lsl #24
	ldrb	r2, [sp, #3]	@ zero_extendqisi2
	orrs	r3, r3, r2
	ldrb	r2, [sp, #1]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #8
	str	r3, [r6, #24]
	eor	r5, r5, #105
	ldrb	r3, [sp, #2]	@ zero_extendqisi2
	eor	r4, r4, #167
	uxtb	r5, r5
	uxtb	r4, r4
	and	r3, r3, #15
	orr	r4, r4, r5, lsl #8
	strb	r3, [r6, #30]
	str	r4, [r6, #32]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L127
	ldrb	r0, [r6, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L127:
	movs	r0, #4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_ditec_gol4_decode_key, .-subghz_protocol_ditec_gol4_decode_key
	.section	.text.subghz_protocol_encoder_ditec_gol4_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ditec_gol4_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ditec_gol4_deserialize, %function
subghz_protocol_encoder_ditec_gol4_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r2, #54
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbnz	r0, .L133
	add	r7, r4, #24
	mov	r0, r7
	bl	subghz_protocol_ditec_gol4_decode_key
	mov	r0, r7
	bl	subghz_protocol_ditec_gol4_encode_key
	ldr	r1, .L135
	movs	r2, #1
	mov	r0, r4
	bl	subghz_block_encoder_upload
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_save
.L133:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L136:
	.align	2
.L135:
	.word	subghz_protocol_ditec_gol4_pwm
	.size	subghz_protocol_encoder_ditec_gol4_deserialize, .-subghz_protocol_encoder_ditec_gol4_deserialize
	.section	.rodata.subghz_protocol_decoder_ditec_gol4_get_string.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"- Prog\000"
.LC3:
	.ascii	"\000"
.LC4:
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
	ldr	r3, .L140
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
	ldr	r1, .L140+4
	ldr	r3, .L140+8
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
	ldr	r1, .L140+12
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L141:
	.align	2
.L140:
	.word	subghz_block_generic_global
	.word	.LC3
	.word	.LC2
	.word	.LC4
	.size	subghz_protocol_decoder_ditec_gol4_get_string, .-subghz_protocol_decoder_ditec_gol4_get_string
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
	.section	.rodata.subghz_protocol_ditec_gol4_pwm,"a"
	.align	1
	.type	subghz_protocol_ditec_gol4_pwm, %object
	.size	subghz_protocol_ditec_gol4_pwm, 26
subghz_protocol_ditec_gol4_pwm:
	.short	1100
	.short	400
	.short	400
	.short	1100
	.space	2
	.byte	54
	.byte	2
	.space	6
	.short	24200
	.short	800
	.space	4
	.global	subghz_protocol_ditec_gol4
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Ditec GOL4\000"
	.section	.rodata.subghz_protocol_ditec_gol4,"a"
	.align	2
	.type	subghz_protocol_ditec_gol4, %object
	.size	subghz_protocol_ditec_gol4, 20
subghz_protocol_ditec_gol4:
	.word	.LC5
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
