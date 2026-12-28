@ Main firmware build of lib/subghz/protocols/intertechno_v3.c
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
	.file	"intertechno_v3.c"
	.text
	.section	.text.subghz_protocol_encoder_intertechno_v3_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_intertechno_v3_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_intertechno_v3_stop, %function
subghz_protocol_encoder_intertechno_v3_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_intertechno_v3_stop, .-subghz_protocol_encoder_intertechno_v3_stop
	.section	.text.subghz_protocol_encoder_intertechno_v3_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_intertechno_v3_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_intertechno_v3_yield, %function
subghz_protocol_encoder_intertechno_v3_yield:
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
	.size	subghz_protocol_encoder_intertechno_v3_yield, .-subghz_protocol_encoder_intertechno_v3_yield
	.section	.text.subghz_protocol_decoder_intertechno_v3_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_intertechno_v3_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_intertechno_v3_reset, %function
subghz_protocol_decoder_intertechno_v3_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_intertechno_v3_reset, .-subghz_protocol_decoder_intertechno_v3_reset
	.section	.rodata.subghz_protocol_encoder_intertechno_v3_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Intertechno_V3\000"
	.section	.text.subghz_protocol_encoder_intertechno_v3_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_intertechno_v3_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_intertechno_v3_alloc, %function
subghz_protocol_encoder_intertechno_v3_alloc:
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
	.word	subghz_protocol_intertechno_v3
	.word	.LC0
	.size	subghz_protocol_encoder_intertechno_v3_alloc, .-subghz_protocol_encoder_intertechno_v3_alloc
	.section	.text.subghz_protocol_decoder_intertechno_v3_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_intertechno_v3_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_intertechno_v3_alloc, %function
subghz_protocol_decoder_intertechno_v3_alloc:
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
	.word	subghz_protocol_intertechno_v3
	.word	.LC0
	.size	subghz_protocol_decoder_intertechno_v3_alloc, .-subghz_protocol_decoder_intertechno_v3_alloc
	.section	.text.subghz_protocol_encoder_intertechno_v3_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_intertechno_v3_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_intertechno_v3_free, %function
subghz_protocol_encoder_intertechno_v3_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_intertechno_v3_free, .-subghz_protocol_encoder_intertechno_v3_free
	.section	.text.subghz_protocol_decoder_intertechno_v3_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_intertechno_v3_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_intertechno_v3_free, %function
subghz_protocol_decoder_intertechno_v3_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_intertechno_v3_free, .-subghz_protocol_decoder_intertechno_v3_free
	.section	.text.subghz_protocol_decoder_intertechno_v3_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_intertechno_v3_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_intertechno_v3_feed, %function
subghz_protocol_decoder_intertechno_v3_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #6
	bhi	.L22
	tbb	[pc, r3]
.L25:
	.byte	(.L31-.L25)/2
	.byte	(.L30-.L25)/2
	.byte	(.L29-.L25)/2
	.byte	(.L28-.L25)/2
	.byte	(.L27-.L25)/2
	.byte	(.L26-.L25)/2
	.byte	(.L24-.L25)/2
	.p2align 1
.L31:
	cmp	r1, #0
	bne	.L22
	movw	r3, #10174
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #10112
	subhi	r2, r2, #10112
	addls	r2, r2, #63
	subhi	r2, r2, #63
	movw	r3, #2249
	cmp	r2, r3
	bhi	.L22
	movs	r3, #1
.L84:
	str	r3, [r4, #16]
	b	.L22
.L30:
	cmp	r1, #0
	beq	.L36
	cmp	r2, #274
	itete	ls
	rsbls	r2, r2, #274
	mvnhi	ip, #274
	addls	r2, r2, #1
	addhi	r2, r2, ip
	cmp	r2, #149
	bhi	.L36
	movs	r3, #2
	b	.L84
.L29:
	cmp	r1, #0
	bne	.L36
	movw	r3, #2749
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #2736
	addls	r2, r2, #14
	subwhi	r2, r2, #2750
	cmp	r2, #450
	bcs	.L36
	movs	r3, #3
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L22:
	pop	{r4, pc}
.L28:
	cmp	r1, #0
	beq	.L36
	cmp	r2, #274
	itete	ls
	rsbls	r2, r2, #274
	mvnhi	r0, #274
	addls	r2, r2, #1
	addhi	r2, r2, r0
	cmp	r2, #149
	bhi	.L36
	movs	r3, #4
	b	.L84
.L27:
	cmp	r1, #0
	bne	.L36
	cmp	r2, #3024
	bls	.L43
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	and	r2, r3, #251
	cmp	r2, #32
	bne	.L22
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L22
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L43:
	str	r2, [r4, #20]
	movs	r3, #5
	b	.L84
.L26:
	cmp	r1, #0
	beq	.L36
	ldr	r3, [r4, #20]
	cmp	r3, #274
	bhi	.L44
	movw	r0, #275
	subs	r1, r0, r3
	cmp	r1, #149
	bls	.L45
.L46:
	cmp	r1, #300
	bcs	.L36
	cmp	r2, #274
	itete	ls
	rsbls	r2, r2, #274
	mvnhi	r1, #274
	addls	r2, r2, #1
	addhi	r2, r2, r1
	cmp	r2, #149
	bhi	.L36
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #27
	bne	.L36
	b	.L49
.L44:
	mvn	r1, #274
	adds	r1, r3, r1
	cmp	r1, #149
	bhi	.L47
	cmp	r2, #274
	bhi	.L48
	rsb	r2, r2, #274
	adds	r2, r2, #1
.L79:
	cmp	r2, #149
	b	.L81
.L45:
	cmp	r2, #274
	bhi	.L48
	subs	r0, r0, r2
	cmp	r0, #149
.L81:
	bhi	.L36
.L49:
	movs	r1, #0
.L85:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #6
	b	.L84
.L48:
	mvn	ip, #274
	add	r2, r2, ip
	b	.L79
.L47:
	movw	r0, #1374
	cmp	r3, r0
	bhi	.L51
	rsb	r3, r3, #1368
	adds	r3, r3, #7
	cmp	r3, #300
	bcs	.L46
.L52:
	cmp	r2, #274
	itete	ls
	rsbls	r2, r2, #274
	mvnhi	r0, #274
	addls	r2, r2, #1
	addhi	r2, r2, r0
	cmp	r2, #149
	bhi	.L36
	movs	r1, #1
	b	.L85
.L51:
	subw	r3, r3, #1375
	cmp	r3, #300
	bcc	.L52
.L36:
	movs	r3, #0
	b	.L84
.L24:
	cmp	r1, #0
	bne	.L36
	cmp	r2, #274
	bhi	.L57
	rsb	r2, r2, #274
	adds	r2, r2, #1
	cmp	r2, #149
	bhi	.L36
.L58:
	movs	r3, #3
	b	.L84
.L57:
	mvn	r3, #274
	adds	r3, r2, r3
	cmp	r3, #149
	bls	.L58
	movw	r3, #1374
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1368
	addls	r2, r2, #7
	subwhi	r2, r2, #1375
	cmp	r2, #300
	bcc	.L58
	b	.L36
	.size	subghz_protocol_decoder_intertechno_v3_feed, .-subghz_protocol_decoder_intertechno_v3_feed
	.section	.text.subghz_protocol_decoder_intertechno_v3_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_intertechno_v3_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_intertechno_v3_get_hash_data, %function
subghz_protocol_decoder_intertechno_v3_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_intertechno_v3_get_hash_data, .-subghz_protocol_decoder_intertechno_v3_get_hash_data
	.section	.text.subghz_protocol_decoder_intertechno_v3_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_intertechno_v3_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_intertechno_v3_serialize, %function
subghz_protocol_decoder_intertechno_v3_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_intertechno_v3_serialize, .-subghz_protocol_decoder_intertechno_v3_serialize
	.section	.rodata.subghz_protocol_decoder_intertechno_v3_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"On\000"
.LC2:
	.ascii	"Off\000"
.LC3:
	.ascii	"%.11s %db\015\012Key:0x%08llX\015\012Sn:%07lX\015\012"
	.ascii	"\000"
.LC4:
	.ascii	"Ch: All Btn:%s\015\012\000"
.LC5:
	.ascii	"Ch:%c%c%c%c Btn:%s\015\012\000"
.LC6:
	.ascii	"Ch:%c%c%c%c Dimm:%d%%\015\012\000"
	.section	.text.subghz_protocol_decoder_intertechno_v3_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_intertechno_v3_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_intertechno_v3_get_string, %function
subghz_protocol_decoder_intertechno_v3_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrh	r3, [r0, #68]
	cmp	r3, #32
	mov	r6, r1
	sub	sp, sp, #20
	ldrd	r1, ip, [r0, #48]
	mov	r4, r0
	bne	.L89
	lsls	r0, r1, #26
	it	pl
	mvnpl	r2, r1
	lsr	r5, r1, #6
	ite	pl
	andpl	r2, r2, #15
	movmi	r2, r3
	ubfx	r0, r1, #4, #1
.L91:
	ldr	r7, .L117
	str	r2, [r4, #72]
	strb	r0, [r4, #70]
	strb	r0, [r7, #11]
	str	r5, [r4, #64]
	strd	r1, ip, [sp]
	str	r5, [sp, #8]
	ldr	r2, [r4, #40]
	ldr	r1, .L117+4
	mov	r0, r6
	bl	furi_string_cat_printf
	ldrh	r3, [r4, #68]
	cmp	r3, #32
	bne	.L93
	ldr	r1, [r4, #72]
	ldrb	r4, [r4, #70]	@ zero_extendqisi2
	lsrs	r3, r1, #5
	beq	.L94
	ldr	r2, .L117+8
	ldr	r3, .L117+12
	ldr	r1, .L117+16
	cmp	r4, #0
	it	ne
	movne	r2, r3
	mov	r0, r6
	bl	furi_string_cat_printf
.L116:
	movs	r3, #1
.L115:
	strh	r3, [r7, #14]	@ movhi
.L88:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L89:
	cmp	r3, #36
	bne	.L105
	lsls	r2, r1, #22
	itt	pl
	lsrpl	r2, r1, #4
	orrpl	r2, r2, ip, lsl #28
	lsr	r5, r1, #10
	orr	r5, r5, ip, lsl #22
	it	pl
	mvnpl	r2, r2
	bic	r5, r5, #-67108864
	ite	pl
	andpl	r2, r2, #15
	movmi	r2, #32
	and	r0, r1, #15
	b	.L91
.L105:
	movs	r5, #0
	mov	r2, r5
	mov	r0, r5
	b	.L91
.L94:
	tst	r1, #8
	ldr	ip, .L117+12
	ldr	r0, .L117+8
	ite	ne
	movne	r2, #49
	moveq	r2, #48
	tst	r1, #4
	ite	ne
	movne	r3, #49
	moveq	r3, #48
	tst	r1, #2
	and	r1, r1, #1
	ite	ne
	movne	r5, #49
	moveq	r5, #48
	adds	r1, r1, #48
	cmp	r4, #0
	it	ne
	movne	r0, ip
	strd	r1, r0, [sp, #4]
	str	r5, [sp]
	ldr	r1, .L117+20
	mov	r0, r6
	bl	furi_string_cat_printf
	b	.L116
.L93:
	cmp	r3, #36
	bne	.L88
	ldr	r1, [r4, #72]
	ldrb	r4, [r4, #70]	@ zero_extendqisi2
	vldr.32	s14, .L117+24
	vmov	s15, r4	@ int
	vcvt.f32.u32	s15, s15
	tst	r1, #8
	vmul.f32	s15, s15, s14
	ite	ne
	movne	r2, #49
	moveq	r2, #48
	tst	r1, #4
	ite	ne
	movne	r3, #49
	moveq	r3, #48
	vcvt.s32.f32	s15, s15
	tst	r1, #2
	and	r1, r1, #1
	ite	ne
	movne	r0, #49
	moveq	r0, #48
	adds	r1, r1, #48
	strd	r0, r1, [sp]
	vstr.32	s15, [sp, #8]	@ int
	ldr	r1, .L117+28
	mov	r0, r6
	bl	furi_string_cat_printf
	movs	r3, #4
	b	.L115
.L118:
	.align	2
.L117:
	.word	subghz_block_generic_global
	.word	.LC3
	.word	.LC2
	.word	.LC1
	.word	.LC4
	.word	.LC5
	.word	1087729828
	.word	.LC6
	.size	subghz_protocol_decoder_intertechno_v3_get_string, .-subghz_protocol_decoder_intertechno_v3_get_string
	.section	.rodata.subghz_protocol_decoder_intertechno_v3_deserialize.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Wrong number of bits in key\000"
.LC8:
	.ascii	"SubGhzProtocolIntertechnoV3\000"
	.section	.text.subghz_protocol_decoder_intertechno_v3_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_intertechno_v3_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_intertechno_v3_deserialize, %function
subghz_protocol_decoder_intertechno_v3_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L119
	ldrh	r3, [r4, #68]
	bic	r3, r3, #4
	uxth	r3, r3
	cmp	r3, #32
	beq	.L119
	movs	r0, #2
	ldr	r2, .L124
	ldr	r1, .L124+4
	bl	furi_log_print_format
	mvn	r0, #10
.L119:
	pop	{r4, pc}
.L125:
	.align	2
.L124:
	.word	.LC7
	.word	.LC8
	.size	subghz_protocol_decoder_intertechno_v3_deserialize, .-subghz_protocol_decoder_intertechno_v3_deserialize
	.section	.rodata.subghz_protocol_encoder_intertechno_v3_deserialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_intertechno_v3_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_intertechno_v3_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_intertechno_v3_deserialize, %function
subghz_protocol_encoder_intertechno_v3_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	mov	r6, r0
	cbnz	r0, .L126
	ldrh	r3, [r4, #52]
	bic	r3, r3, #4
	uxth	r3, r3
	cmp	r3, #32
	beq	.L128
	ldr	r2, .L136
	ldr	r1, .L136+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #10
.L126:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L128:
	movs	r3, #1
	add	r2, r4, #8
	ldr	r1, .L136+8
	mov	r0, r5
	bl	flipper_format_read_uint32
	ldr	r3, [r4, #20]
	ldr	r0, .L136+12
	ldr	r2, .L136+16
	ldrh	r8, [r4, #52]
	str	r0, [r3, #8]
	strd	r0, r2, [r3]
	ldr	r2, .L136+20
	str	r2, [r3, #12]
	ldrb	r2, [r4, #52]	@ zero_extendqisi2
	str	r2, [sp, #4]
	adds	r3, r3, #16
.L129:
	cbnz	r2, .L132
	ldr	r5, [sp, #4]
	adds	r5, r5, #1
	lsls	r5, r5, #2
	movs	r3, #1
	str	r5, [r4, #16]
	strb	r3, [r4, #4]
	b	.L126
.L132:
	cmp	r8, #36
	add	fp, r3, #4
	add	r10, r3, #8
	add	r9, r3, #12
	bne	.L130
	cmp	r2, #9
	beq	.L133
.L130:
	ldr	r5, [r4, #36]
	ldr	r1, [r4, #32]
	add	lr, r2, #-1
	rsb	ip, r2, #33
	sub	r7, r2, #33
	lsr	r1, r1, lr
	lsl	ip, r5, ip
	orr	r1, r1, ip
	lsr	r7, r5, r7
	orrs	r1, r1, r7
	lsls	r1, r1, #31
	bmi	.L134
	movw	r1, #275
	movw	r7, #1375
.L131:
	orr	r1, r1, #1073741824
	orr	r7, r7, #1073741824
	str	r0, [r3], #16
	subs	r2, r2, #1
	str	r1, [fp]
	str	r0, [r10]
	str	r7, [r9]
	b	.L129
.L133:
	movw	r1, #275
.L135:
	movw	r7, #275
	b	.L131
.L134:
	movw	r1, #1375
	b	.L135
.L137:
	.align	2
.L136:
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	-2147483373
	.word	1073752274
	.word	1073744574
	.size	subghz_protocol_encoder_intertechno_v3_deserialize, .-subghz_protocol_encoder_intertechno_v3_deserialize
	.global	subghz_protocol_intertechno_v3
	.section	.rodata.subghz_protocol_intertechno_v3,"a"
	.align	2
	.type	subghz_protocol_intertechno_v3, %object
	.size	subghz_protocol_intertechno_v3, 20
subghz_protocol_intertechno_v3:
	.word	.LC0
	.byte	1
	.space	1
	.short	958
	.word	subghz_protocol_intertechno_v3_encoder
	.word	subghz_protocol_intertechno_v3_decoder
	.space	4
	.global	subghz_protocol_intertechno_v3_encoder
	.section	.rodata.subghz_protocol_intertechno_v3_encoder,"a"
	.align	2
	.type	subghz_protocol_intertechno_v3_encoder, %object
	.size	subghz_protocol_intertechno_v3_encoder, 20
subghz_protocol_intertechno_v3_encoder:
	.word	subghz_protocol_encoder_intertechno_v3_alloc
	.word	subghz_protocol_encoder_intertechno_v3_free
	.word	subghz_protocol_encoder_intertechno_v3_deserialize
	.word	subghz_protocol_encoder_intertechno_v3_stop
	.word	subghz_protocol_encoder_intertechno_v3_yield
	.global	subghz_protocol_intertechno_v3_decoder
	.section	.rodata.subghz_protocol_intertechno_v3_decoder,"a"
	.align	2
	.type	subghz_protocol_intertechno_v3_decoder, %object
	.size	subghz_protocol_intertechno_v3_decoder, 40
subghz_protocol_intertechno_v3_decoder:
	.word	subghz_protocol_decoder_intertechno_v3_alloc
	.word	subghz_protocol_decoder_intertechno_v3_free
	.word	subghz_protocol_decoder_intertechno_v3_feed
	.word	subghz_protocol_decoder_intertechno_v3_reset
	.word	0
	.word	subghz_protocol_decoder_intertechno_v3_get_string
	.word	subghz_protocol_decoder_intertechno_v3_serialize
	.word	subghz_protocol_decoder_intertechno_v3_deserialize
	.word	subghz_protocol_decoder_intertechno_v3_get_hash_data
	.word	0
