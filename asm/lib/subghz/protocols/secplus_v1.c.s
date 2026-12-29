@ Main firmware build of lib/subghz/protocols/secplus_v1.c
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
	.file	"secplus_v1.c"
	.text
	.section	.text.subghz_protocol_encoder_secplus_v1_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v1_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v1_alloc, %function
subghz_protocol_encoder_secplus_v1_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #128
	movs	r1, #120
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_secplus_v1
	.size	subghz_protocol_encoder_secplus_v1_alloc, .-subghz_protocol_encoder_secplus_v1_alloc
	.section	.text.subghz_protocol_decoder_secplus_v1_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_alloc, %function
subghz_protocol_decoder_secplus_v1_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L21
	movs	r1, #136
	b	subghz_block_decoder_alloc
.L22:
	.align	2
.L21:
	.word	subghz_protocol_secplus_v1
	.size	subghz_protocol_decoder_secplus_v1_alloc, .-subghz_protocol_decoder_secplus_v1_alloc
	.section	.text.subghz_protocol_decoder_secplus_v1_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_feed, %function
subghz_protocol_decoder_secplus_v1_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, [r0, #16]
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
	cmp	r1, #0
	bne	.L23
	movw	r3, #59999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #59904
	subhi	r2, r2, #59904
	addls	r2, r2, #96
	subhi	r2, r2, #96
	movw	r3, #11999
	cmp	r2, r3
	bhi	.L23
	movs	r3, #1
	movs	r1, #0
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strb	r1, [r4, #32]
	strb	r1, [r4, #88]
	strd	r2, [r4, #24]
	add	r0, r4, #90
	movs	r2, #44
	pop	{r3, r4, r5, r6, r7, lr}
	b	memset
.L28:
	cbz	r1, .L32
	cmp	r2, #500
	bcs	.L33
	rsb	r2, r2, #500
	cmp	r2, #99
	bls	.L34
.L32:
	movs	r3, #0
.L91:
	str	r3, [r4, #16]
	b	.L23
.L33:
	sub	r3, r2, #500
	cmp	r3, #99
	bhi	.L35
.L34:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r1, r4, r3
	movs	r2, #0
	strb	r2, [r4, #89]
	adds	r3, r3, #1
	strb	r2, [r1, #90]
.L90:
	strb	r3, [r4, #32]
	movs	r3, #2
	b	.L91
.L35:
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #99
	bhi	.L32
	movs	r3, #21
	strb	r3, [r4, #89]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r1, r4, r3
	movs	r2, #2
	strb	r2, [r1, #111]
	adds	r3, r3, #1
.L92:
	strb	r3, [r4, #32]
	str	r2, [r4, #16]
	b	.L23
.L27:
	cmp	r1, #0
	bne	.L32
	movw	r3, #59999
	cmp	r2, r3
	itete	ls
	rsbls	r3, r2, #59904
	subhi	r3, r2, #59904
	addls	r3, r3, #96
	subhi	r3, r3, #96
	movw	r1, #11999
	cmp	r3, r1
	bhi	.L40
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #21
	bne	.L42
	ldrb	r2, [r4, #89]	@ zero_extendqisi2
	ldrb	r3, [r4, #88]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L43
	orr	r3, r3, #1
.L88:
	strb	r3, [r4, #88]
.L44:
	ldrb	ip, [r4, #88]	@ zero_extendqisi2
	cmp	ip, #3
	bne	.L42
	movs	r5, #0
	mov	r2, r4
	add	r1, r4, #20
	mov	r7, r4
	mov	r3, r5
	mov	r0, r5
.L46:
	ldrb	r6, [r7, #91]	@ zero_extendqisi2
	add	lr, r6, r3
	ldrb	r3, [r7, #92]	@ zero_extendqisi2
	add	r0, r0, r0, lsl #1
	adds	r3, r3, #60
	sub	r3, r3, lr
	add	r0, r0, r6
	adds	r7, r7, #2
	udiv	r6, r3, ip
	add	r6, r6, r6, lsl #1
	subs	r3, r3, r6
	add	r5, r5, r5, lsl #1
	cmp	r1, r7
	add	r5, r5, r3
	add	r3, r3, lr
	bne	.L46
	movs	r3, #0
	mov	ip, #3
.L47:
	ldrb	r6, [r2, #112]	@ zero_extendqisi2
	add	r0, r0, r0, lsl #1
	add	r0, r0, r6
	add	r6, r6, r3
	ldrb	r3, [r2, #113]	@ zero_extendqisi2
	adds	r3, r3, #60
	subs	r3, r3, r6
	adds	r2, r2, #2
	udiv	r7, r3, ip
	add	r7, r7, r7, lsl #1
	subs	r3, r3, r7
	add	r5, r5, r5, lsl #1
	cmp	r1, r2
	add	r5, r5, r3
	add	r3, r3, r6
	bne	.L47
	movs	r2, #32
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	movs	r3, #42
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, r5, [r4, #48]
	cbz	r3, .L42
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L42:
	movs	r3, #1
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r3, r4, r5, r6, r7, pc}
.L43:
	cmp	r2, #21
	bne	.L44
	orr	r3, r3, #2
	b	.L88
.L40:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L91
.L25:
	cmp	r1, #0
	beq	.L32
	ldrb	r1, [r4, #32]	@ zero_extendqisi2
	cmp	r1, #21
	bhi	.L32
	ldr	r3, [r4, #20]
	movw	r0, #1499
	cmp	r3, r0
	bhi	.L48
	rsb	r0, r3, #1496
	adds	r0, r0, #4
	cmp	r0, #300
	bcs	.L49
.L93:
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #99
	bhi	.L32
	ldrb	r2, [r4, #89]	@ zero_extendqisi2
	adds	r3, r4, r1
	add	r3, r3, r2
	movs	r2, #0
	strb	r2, [r3, #90]
	adds	r3, r1, #1
	b	.L90
.L48:
	subw	r3, r3, #1500
	cmp	r3, #300
	bcs	.L32
	b	.L93
.L49:
	cmp	r3, #1000
	bcs	.L53
	rsb	r0, r3, #1000
	cmp	r0, #199
	bls	.L54
	cmp	r3, #500
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #99
	bhi	.L32
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #300
	bcs	.L32
	ldrb	r2, [r4, #89]	@ zero_extendqisi2
	adds	r3, r4, r1
	add	r3, r3, r2
	movs	r2, #2
	strb	r2, [r3, #90]
	adds	r3, r1, #1
	b	.L92
.L53:
	cmp	r3, #1200
	beq	.L32
.L54:
	cmp	r2, #1000
	bcs	.L56
	rsb	r2, r2, #1000
	b	.L80
.L56:
	sub	r2, r2, #1000
.L80:
	cmp	r2, #199
	bhi	.L32
	ldrb	r2, [r4, #89]	@ zero_extendqisi2
	adds	r3, r4, r1
	add	r3, r3, r2
	movs	r2, #1
	strb	r2, [r3, #90]
	adds	r3, r1, r2
	b	.L90
	.size	subghz_protocol_decoder_secplus_v1_feed, .-subghz_protocol_decoder_secplus_v1_feed
	.section	.rodata.subghz_protocol_decoder_secplus_v1_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key:%lX%08lX\015\012id1:%d id0:%d\000"
.LC1:
	.ascii	" pin:%d\000"
.LC2:
	.ascii	" pin:enter\000"
.LC3:
	.ascii	" #\015\012\000"
.LC4:
	.ascii	" *\015\012\000"
.LC5:
	.ascii	"\015\012\000"
.LC6:
	.ascii	"Sn:0x%08lX\015\012Cnt:%08lX SwID:0x%X\015\012\000"
.LC7:
	.ascii	" Btn:left\015\012\000"
.LC8:
	.ascii	" Btn:middle\015\012\000"
.LC9:
	.ascii	" Btn:right\015\012\000"
	.section	.text.subghz_protocol_decoder_secplus_v1_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_get_string, %function
subghz_protocol_decoder_secplus_v1_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrd	ip, r6, [r0, #48]
	movs	r3, #3
	mov	r5, r1
	udiv	r2, r6, r3
	add	r1, r2, r2, lsl #1
	subs	r1, r6, r1
	uxtb	r1, r1
	strb	r1, [r0, #70]
	str	ip, [r0, #72]
	mov	r4, r0
	movs	r7, #9
	udiv	r7, r6, r7
	udiv	r0, r7, r3
	add	r0, r0, r0, lsl #1
	subs	r7, r7, r0
	ldr	r0, .L110
	udiv	r3, r2, r3
	mov	lr, #1
	add	r3, r3, r3, lsl #1
	strb	lr, [r0, #10]
	strb	r1, [r0, #11]
	sub	sp, sp, #20
	subs	r2, r2, r3
	mov	lr, #32
	movs	r1, #2
	strh	r1, [r0, #14]	@ movhi
	strb	lr, [r0, #9]
	str	ip, [r0]
	strd	r7, r2, [sp, #8]
	strd	r6, ip, [sp]
	ldr	r1, .L110+4
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	movs	r3, #27
	udiv	r3, r6, r3
	cmp	r7, #0
	bne	.L98
	movw	r2, #2187
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	str	r3, [r4, #64]
	movw	r3, #19683
	movw	r2, #59049
	udiv	r2, r6, r2
	udiv	r1, r2, r3
	mls	r2, r3, r1, r2
	movw	r3, #9999
	cmp	r2, r3
	bhi	.L99
	ldr	r1, .L110+8
	mov	r0, r5
	bl	furi_string_cat_printf
.L100:
	ldr	r3, .L110+12
	udiv	r6, r6, r3
	movs	r3, #3
	udiv	r3, r6, r3
	add	r3, r3, r3, lsl #1
	subs	r6, r6, r3
	cmp	r6, #1
	bne	.L101
	ldr	r1, .L110+16
.L109:
	mov	r0, r5
	bl	furi_string_cat_printf
.L106:
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r3, [r4, #72]
	ldr	r2, [r4, #64]
	ldr	r1, .L110+20
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L99:
	movw	r3, #11029
	cmp	r2, r3
	bhi	.L100
	ldr	r1, .L110+24
	mov	r0, r5
	bl	furi_string_cat_printf
	b	.L100
.L101:
	cmp	r6, #2
	ite	eq
	ldreq	r1, .L110+28
	ldrne	r1, .L110+32
	b	.L109
.L98:
	str	r3, [r4, #64]
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L105
	ldr	r1, .L110+36
	b	.L109
.L105:
	cbnz	r3, .L107
	ldr	r1, .L110+40
	b	.L109
.L107:
	cmp	r3, #2
	bne	.L106
	ldr	r1, .L110+44
	b	.L109
.L111:
	.align	2
.L110:
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC1
	.word	1162261467
	.word	.LC3
	.word	.LC6
	.word	.LC2
	.word	.LC4
	.word	.LC5
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	subghz_protocol_decoder_secplus_v1_get_string, .-subghz_protocol_decoder_secplus_v1_get_string
	.section	.rodata.subghz_protocol_encoder_secplus_v1_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Encode wrong fixed data\000"
.LC11:
	.ascii	"SubGhzProtocoSecPlusV1\000"
@ Furi log format
.LC12:
	.ascii	"Encoder size upload exceeds allocated e"
	.ascii	"ncoder buffer.\000"
@ Furi log format
.LC13:
	.ascii	"Encoder error, wrong bit type\000"
@ Furi log format
.LC14:
	.ascii	"Encoder error, wrong bit type.\000"
.LC15:
	.ascii	"Key\000"
	.section	.text.subghz_protocol_encoder_secplus_v1_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v1_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v1_deserialize, %function
subghz_protocol_encoder_secplus_v1_deserialize:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r2, #42
	sub	sp, sp, #48
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L112
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	ldrd	r3, r7, [r4, #32]
	movs	r2, #16
	mov	r1, r5
	add	r0, sp, #12
	strd	r3, r5, [sp, #4]
	bl	memset
	movs	r2, #16
	mov	r1, r5
	add	r0, sp, #32
	str	r5, [sp, #28]
	bl	memset
	mov	r3, r5
	add	r0, sp, #4
	mov	r2, #-1
	mov	r1, #-436207616
	bl	subghz_block_counter_next
	ldr	r3, .L139
	ldr	r0, [sp, #4]
	str	r0, [r4, #32]
	cmp	r7, r3
	bls	.L114
	ldr	r2, .L139+4
	ldr	r1, .L139+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L112:
	mov	r0, r5
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L114:
	movs	r2, #32
	mov	r1, r5
	bl	subghz_protocol_blocks_reverse_key
	mov	r8, #3
	movs	r3, #19
	add	ip, sp, #8
	add	lr, sp, #28
.L115:
	udiv	r2, r0, r8
	add	r1, r2, r2, lsl #1
	subs	r0, r0, r1
	strb	r0, [r3, ip]
	mov	r0, r2
	udiv	r2, r7, r8
	add	r1, r2, r2, lsl #1
	subs	r1, r7, r1
	strb	r1, [r3, lr]
	subs	r3, r3, #1
	mov	r7, r2
	bcs	.L115
	movs	r3, #0
	movs	r2, #2
	mov	r7, lr
	strb	r3, [r4, #72]
	strb	r2, [r4, #93]
	add	r0, r4, #20
	mov	r1, r4
	mov	lr, #3
.L116:
	ldrb	r2, [ip], #1	@ zero_extendqisi2
	ldrb	r8, [r7], #1	@ zero_extendqisi2
	strb	r2, [r1, #73]
	add	r2, r2, r8
	add	r3, r3, r2
	udiv	r2, r3, lr
	add	r2, r2, r2, lsl #1
	subs	r2, r3, r2
	strb	r2, [r1, #74]
	adds	r1, r1, #2
	cmp	r1, r0
	bne	.L116
	add	ip, sp, #17
	add	r7, sp, #37
	mov	r2, r4
	movs	r1, #0
	mov	lr, #3
.L117:
	ldrb	r8, [ip, #1]!	@ zero_extendqisi2
	ldrb	r3, [r7, #1]!	@ zero_extendqisi2
	strb	r8, [r2, #94]
	add	r3, r3, r8
	add	r1, r1, r3
	udiv	r3, r1, lr
	add	r3, r3, r3, lsl #1
	subs	r3, r1, r3
	strb	r3, [r2, #95]
	adds	r2, r2, #2
	cmp	r2, r0
	bne	.L117
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L118
	ldr	r2, .L139+12
.L136:
	ldr	r1, .L139+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L112
.L118:
	ldr	r0, .L139+16
	str	r2, [r4, #16]
	ldr	r3, .L139+20
	ldr	r2, [r4, #20]
	add	ip, r4, #72
	strd	r0, r3, [r2]
	add	r1, r2, #12
	add	r0, r2, #8
	movs	r7, #4
.L124:
	ldrb	r3, [ip, #1]!	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L120
	cmp	r3, #2
	beq	.L121
	cmp	r3, #0
	bne	.L122
	ldr	r3, .L139+24
	str	r3, [r0]
	ldr	r3, .L139+20
.L137:
	str	r3, [r1]
	adds	r7, r7, #2
	cmp	r7, #44
	add	r0, r0, #8
	add	r1, r1, #8
	bne	.L124
	ldr	r3, .L139+28
	ldr	r1, .L139+32
	add	r0, r4, #113
	strd	r1, r3, [r2, #168]
	add	r3, r4, #93
	adds	r2, r2, #176
.L129:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	cmp	r1, #1
	beq	.L125
	cmp	r1, #2
	beq	.L126
	cbnz	r1, .L127
	ldr	r1, .L139+24
	str	r1, [r2]
	ldr	r1, .L139+20
.L138:
	str	r1, [r2, #4]
	cmp	r0, r3
	add	r2, r2, #8
	bne	.L129
	ldrd	r2, [r4, #32]
	ldr	r1, .L139+36
	mov	r0, r6
	bl	subghz_block_update_hex64
	cbz	r0, .L130
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L112
.L120:
	ldr	r3, .L139+40
	str	r3, [r0]
	add	r3, r3, #1073741824
	b	.L137
.L121:
	ldr	r3, .L139+44
	str	r3, [r0]
	ldr	r3, .L139+28
	b	.L137
.L122:
	ldr	r2, .L139+48
	b	.L136
.L125:
	ldr	r1, .L139+40
	str	r1, [r2]
	add	r1, r1, #1073741824
	b	.L138
.L126:
	ldr	r1, .L139+44
	str	r1, [r2]
	ldr	r1, .L139+28
	b	.L138
.L127:
	ldr	r2, .L139+52
	b	.L136
.L130:
	mvn	r5, #7
	b	.L112
.L140:
	.align	2
.L139:
	.word	-808182896
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	1073801324
	.word	-2147483148
	.word	1073743324
	.word	-2147482148
	.word	1073799824
	.word	.LC15
	.word	1073742824
	.word	1073742324
	.word	.LC13
	.word	.LC14
	.size	subghz_protocol_encoder_secplus_v1_deserialize, .-subghz_protocol_encoder_secplus_v1_deserialize
	.section	.text.subghz_protocol_secplus_v1_check_fixed,"ax",%progbits
	.align	1
	.global	subghz_protocol_secplus_v1_check_fixed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_secplus_v1_check_fixed, %function
subghz_protocol_secplus_v1_check_fixed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #9
	udiv	r0, r0, r3
	ldr	r3, .L142
	muls	r0, r3, r0
	cmp	r0, #1431655765
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	bx	lr
.L143:
	.align	2
.L142:
	.word	-1431655765
	.size	subghz_protocol_secplus_v1_check_fixed, .-subghz_protocol_secplus_v1_check_fixed
	.global	subghz_protocol_secplus_v1
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"Security+ 1.0\000"
	.section	.rodata.subghz_protocol_secplus_v1,"a"
	.align	2
	.type	subghz_protocol_secplus_v1, %object
	.size	subghz_protocol_secplus_v1, 20
subghz_protocol_secplus_v1:
	.word	.LC16
	.byte	2
	.space	1
	.short	934
	.word	subghz_protocol_secplus_v1_encoder
	.word	subghz_protocol_secplus_v1_decoder
	.space	4
	.global	subghz_protocol_secplus_v1_encoder
	.section	.rodata.subghz_protocol_secplus_v1_encoder,"a"
	.align	2
	.type	subghz_protocol_secplus_v1_encoder, %object
	.size	subghz_protocol_secplus_v1_encoder, 20
subghz_protocol_secplus_v1_encoder:
	.word	subghz_protocol_encoder_secplus_v1_alloc
	.word	subghz_protocol_encoder_secplus_v1_free
	.word	subghz_protocol_encoder_secplus_v1_deserialize
	.word	subghz_protocol_encoder_secplus_v1_stop
	.word	subghz_protocol_encoder_secplus_v1_yield
	.global	subghz_protocol_secplus_v1_decoder
	.section	.rodata.subghz_protocol_secplus_v1_decoder,"a"
	.align	2
	.type	subghz_protocol_secplus_v1_decoder, %object
	.size	subghz_protocol_secplus_v1_decoder, 40
subghz_protocol_secplus_v1_decoder:
	.word	subghz_protocol_decoder_secplus_v1_alloc
	.word	subghz_protocol_decoder_secplus_v1_free
	.word	subghz_protocol_decoder_secplus_v1_feed
	.word	subghz_protocol_decoder_secplus_v1_reset
	.word	0
	.word	subghz_protocol_decoder_secplus_v1_get_string
	.word	subghz_protocol_decoder_secplus_v1_serialize
	.word	subghz_protocol_decoder_secplus_v1_deserialize
	.word	subghz_protocol_decoder_secplus_v1_get_hash_data
	.word	0
