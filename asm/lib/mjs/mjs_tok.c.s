@ Main firmware build of lib/mjs/mjs_tok.c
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
	.file	"mjs_tok.c"
	.text
	.section	.text.longtok3,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	longtok3, %function
longtok3:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r4, [r0, #8]
	ldrb	r5, [r4]	@ zero_extendqisi2
	cmp	r5, r1
	bne	.L5
	ldrb	r1, [r4, #1]	@ zero_extendqisi2
	cmp	r1, r2
	bne	.L5
	ldrb	r2, [r4, #2]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L5
	ldr	r3, [r0, #40]
	adds	r3, r3, #2
	str	r3, [r0, #40]
	adds	r3, r4, #2
	str	r3, [r0, #8]
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	ldrb	r3, [r4]	@ zero_extendqisi2
	lsls	r0, r0, #8
	orr	r0, r0, r3, lsl #16
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	orrs	r0, r0, r3
.L1:
	pop	{r4, r5, pc}
.L5:
	movs	r0, #0
	b	.L1
	.size	longtok3, .-longtok3
	.section	.text.longtok,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	longtok, %function
longtok:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r0, r1
	ldr	r6, [r5, #8]
	ldrb	r4, [r6]	@ zero_extendqisi2
	mov	r1, r4
	mov	r7, r2
	bl	strchr
	cbz	r0, .L8
	ldrb	r1, [r6, #1]	@ zero_extendqisi2
	cbz	r1, .L6
	mov	r0, r7
	bl	strchr
	cbz	r0, .L6
	ldr	r3, [r5, #40]
	adds	r3, r3, #1
	str	r3, [r5, #40]
	adds	r3, r6, #1
	str	r3, [r5, #8]
	ldrh	r4, [r6]	@ unaligned
	rev16	r4, r4
	uxth	r4, r4
.L6:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L8:
	mov	r4, r0
	b	.L6
	.size	longtok, .-longtok
	.section	.text.pinit,"ax",%progbits
	.align	1
	.global	pinit
	.syntax unified
	.thumb
	.thumb_func
	.type	pinit, %function
pinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r3, r2, #20
	mov	r4, r2
	mov	r6, r0
	mov	r5, r1
	movs	r2, #44
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #1
	strd	r2, r2, [r4, #12]
	strd	r5, r5, [r4, #4]
	str	r6, [r4]
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	mbuf_init
	.size	pinit, .-pinit
	.section	.text.mjs_is_digit,"ax",%progbits
	.align	1
	.global	mjs_is_digit
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_digit, %function
mjs_is_digit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #48
	cmp	r0, #9
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
	.size	mjs_is_digit, .-mjs_is_digit
	.section	.text.mjs_is_ident,"ax",%progbits
	.align	1
	.global	mjs_is_ident
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_ident, %function
mjs_is_ident:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #95
	beq	.L20
	cmp	r0, #36
	beq	.L20
	bic	r0, r0, #32
	subs	r0, r0, #65
	cmp	r0, #25
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L20:
	movs	r0, #1
	bx	lr
	.size	mjs_is_ident, .-mjs_is_ident
	.section	.rodata.pnext.str1.1,"aMS",%progbits,1
.LC33:
	.ascii	"bfnrtv\\\000"
.LC35:
	.ascii	",.:;{}[]()?\000"
.LC36:
	.ascii	"&=\000"
.LC37:
	.ascii	"&\000"
.LC38:
	.ascii	"|=\000"
.LC39:
	.ascii	"|\000"
.LC40:
	.ascii	"<=\000"
.LC41:
	.ascii	"<\000"
.LC42:
	.ascii	">=\000"
.LC43:
	.ascii	">\000"
.LC44:
	.ascii	"-=\000"
.LC45:
	.ascii	"-\000"
.LC46:
	.ascii	"+=\000"
.LC47:
	.ascii	"+\000"
.LC48:
	.ascii	"=\000"
.LC49:
	.ascii	"^~+-%/*<>=!|&\000"
	.section	.text.pnext,"ax",%progbits
	.align	1
	.global	pnext
	.syntax unified
	.thumb
	.thumb_func
	.type	pnext, %function
pnext:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #140
.L36:
	ldr	r1, [r5, #8]
.L22:
	ldr	r2, [r5, #8]
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #32
	beq	.L23
	cmp	r3, #13
	beq	.L23
	cmp	r3, #10
	beq	.L24
	cmp	r3, #9
	beq	.L23
	sub	r0, r3, #11
	cmp	r0, #1
	bls	.L23
	cmp	r3, #47
	beq	.L25
.L29:
	ldr	r3, [r5, #8]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #47
	bne	.L31
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	cmp	r2, #42
	bne	.L31
	adds	r3, r3, #2
.L32:
	str	r3, [r5, #8]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbz	r2, .L31
	cmp	r2, #10
	ittt	eq
	ldreq	r2, [r5, #12]
	addeq	r2, r2, #1
	streq	r2, [r5, #12]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #42
	bne	.L34
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	cmp	r2, #47
	bne	.L34
	adds	r3, r3, #2
	str	r3, [r5, #8]
.L31:
	ldr	r6, [r5, #8]
	cmp	r1, r6
	bcc	.L36
	movs	r3, #1
	str	r6, [r5, #44]
	str	r3, [r5, #40]
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbnz	r3, .L37
	ldr	r2, [r5, #36]
	str	r2, [r5, #32]
	mov	r4, r3
.L38:
	mov	r0, r4
	str	r4, [r5, #36]
	add	sp, sp, #140
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L24:
	ldr	r3, [r5, #12]
	adds	r3, r3, #1
	str	r3, [r5, #12]
.L23:
	adds	r2, r2, #1
	str	r2, [r5, #8]
	b	.L22
.L25:
	ldrb	r3, [r2, #1]	@ zero_extendqisi2
	cmp	r3, #47
	bne	.L29
.L28:
	ldr	r3, [r5, #8]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L29
	cmp	r2, #10
	beq	.L29
	adds	r3, r3, #1
	str	r3, [r5, #8]
	b	.L28
.L34:
	adds	r3, r3, #1
	b	.L32
.L37:
	sub	r2, r3, #48
	cmp	r2, #9
	bhi	.L39
	cmp	r3, #48
	add	r1, r5, #8
	bne	.L40
	ldrb	r3, [r6, #1]	@ zero_extendqisi2
	cmp	r3, #120
	bne	.L40
	movs	r2, #16
	adds	r0, r6, #2
	bl	strtoul
.L41:
	ldr	r3, [r5, #8]
	ldr	r2, [r5, #44]
	subs	r2, r3, r2
	str	r2, [r5, #40]
	subs	r2, r3, #1
	str	r2, [r5, #8]
	ldrb	r1, [r3, #-1]	@ zero_extendqisi2
	ldr	r2, [r5, #36]
	cbz	r1, .L42
	str	r3, [r5, #8]
.L42:
	str	r2, [r5, #32]
	movs	r4, #200
	b	.L38
.L40:
	mov	r0, r6
	bl	strtod
	b	.L41
.L39:
	cmp	r3, #39
	beq	.L44
	cmp	r3, #34
	bne	.L45
.L44:
	adds	r7, r6, #1
	str	r7, [r5, #8]
	ldrb	r6, [r6]	@ zero_extendqisi2
	str	r7, [r5, #44]
.L46:
	ldr	r4, [r5, #8]
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L50
	cmp	r6, r3
	bne	.L51
.L50:
	subs	r7, r4, r7
	str	r7, [r5, #40]
	ldrb	r2, [r4]	@ zero_extendqisi2
	ldr	r3, [r5, #36]
	cbz	r2, .L52
	adds	r4, r4, #1
	str	r4, [r5, #8]
.L52:
	str	r3, [r5, #32]
	movs	r4, #201
	b	.L38
.L51:
	cmp	r3, #92
	bne	.L47
	ldrb	r1, [r4, #1]	@ zero_extendqisi2
	cbz	r1, .L47
	cmp	r6, r1
	beq	.L48
	ldr	r0, .L165
	bl	strchr
	cbz	r0, .L47
.L48:
	adds	r4, r4, #2
.L49:
	str	r4, [r5, #8]
	b	.L46
.L47:
	adds	r4, r4, #1
	b	.L49
.L45:
	mov	r0, r3
	mov	r4, r3
	bl	mjs_is_ident
	cmp	r0, #0
	beq	.L162
.L53:
	ldr	r7, [r5, #8]
	ldrb	r3, [r7]	@ zero_extendqisi2
	mov	r0, r3
	bl	mjs_is_ident
	mov	r4, r0
	cbnz	r0, .L55
	subs	r3, r3, #48
	cmp	r3, #9
	bls	.L55
	subs	r3, r7, #1
	sub	r10, r7, r6
	str	r3, [r5, #8]
	ldr	r1, .L165+4
	str	r10, [r5, #40]
	movs	r2, #132
	add	r0, sp, #4
	bl	memcpy
	ldrb	r3, [r6]	@ zero_extendqisi2
	bic	r3, r3, #32
	subs	r3, r3, #65
	cmp	r3, #25
	bhi	.L56
	add	r8, sp, #4
	mov	r9, r4
.L57:
	ldr	fp, [r8], #4
	cmp	fp, #0
	beq	.L56
	mov	r0, fp
	bl	strlen
	cmp	r0, r10
	add	r9, r9, #1
	bne	.L57
	mov	r2, r10
	mov	r1, fp
	mov	r0, r6
	bl	strncmp
	cmp	r0, #0
	bne	.L57
	mov	r4, r9
.L56:
	ldrb	r2, [r7, #-1]	@ zero_extendqisi2
	ldr	r3, [r5, #36]
	adds	r4, r4, #202
	cbz	r2, .L60
	str	r7, [r5, #8]
.L60:
	str	r3, [r5, #32]
	b	.L38
.L55:
	adds	r7, r7, #1
	str	r7, [r5, #8]
	b	.L53
.L162:
	ldr	r0, .L165+8
	mov	r1, r3
	bl	strchr
	cmp	r0, #0
	bne	.L61
	movs	r2, #60
	movs	r3, #61
	mov	r1, r2
	mov	r0, r5
	bl	longtok3
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	movs	r2, #62
	movs	r3, #61
	mov	r1, r2
	mov	r0, r5
	bl	longtok3
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	ldr	r3, [r5, #8]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #62
	beq	.L63
.L65:
	movs	r3, #62
	mov	r2, r3
	mov	r1, r3
	mov	r0, r5
	bl	longtok3
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	movs	r3, #61
	mov	r2, r3
	mov	r1, r3
	mov	r0, r5
	bl	longtok3
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	movs	r3, #61
	mov	r2, r3
	movs	r1, #33
	mov	r0, r5
	bl	longtok3
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	ldr	r2, .L165+12
	ldr	r1, .L165+16
	mov	r0, r5
	bl	longtok
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	ldr	r2, .L165+20
	ldr	r1, .L165+24
	mov	r0, r5
	bl	longtok
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	ldr	r2, .L165+28
	ldr	r1, .L165+32
	mov	r0, r5
	bl	longtok
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	ldr	r2, .L165+36
	ldr	r1, .L165+40
	mov	r0, r5
	bl	longtok
	mov	r4, r0
	cmp	r0, #0
	bne	.L62
	ldr	r2, .L165+44
	ldr	r1, .L165+48
	mov	r0, r5
	bl	longtok
	mov	r4, r0
	cbnz	r0, .L62
	ldr	r2, .L165+52
	ldr	r1, .L165+56
	mov	r0, r5
	bl	longtok
	mov	r4, r0
	cbnz	r0, .L62
	ldr	r2, .L165+60
	ldr	r1, .L165+64
	mov	r0, r5
	bl	longtok
	mov	r4, r0
	cbnz	r0, .L62
	ldr	r3, [r5, #8]
	ldr	r2, [r5, #36]
	ldrb	r1, [r3]	@ zero_extendqisi2
	cbz	r1, .L66
	adds	r3, r3, #1
	str	r3, [r5, #8]
.L66:
	str	r2, [r5, #32]
	movs	r4, #1
	b	.L38
.L63:
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	cmp	r2, #62
	bne	.L65
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	cmp	r2, #62
	bne	.L65
	ldrb	r2, [r3, #3]	@ zero_extendqisi2
	cmp	r2, #61
	bne	.L65
	ldr	r2, [r5, #40]
	adds	r2, r2, #3
	str	r2, [r5, #40]
	adds	r2, r3, #3
	str	r2, [r5, #8]
	ldr	r3, [r3]	@ unaligned
	rev	r4, r3
	cmp	r3, #0
	beq	.L65
.L62:
	ldr	r6, [r5, #8]
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L69
.L67:
	adds	r6, r6, #1
	str	r6, [r5, #8]
.L69:
	ldr	r3, [r5, #36]
	str	r3, [r5, #32]
	movw	r3, #8509
	cmp	r4, r3
	bne	.L68
	movs	r4, #39
	b	.L38
.L61:
	cmp	r4, #0
	bne	.L67
	ldr	r3, [r5, #36]
	str	r3, [r5, #32]
.L68:
	movw	r3, #8509
	cmp	r4, r3
	bgt	.L70
	cmp	r4, #63
	bgt	.L71
	cmp	r4, #32
	ble	.L38
	sub	r3, r4, #33
	cmp	r3, #30
	bhi	.L38
	adr	r2, .L78
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L78:
	.word	.L93+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L92+1
	.word	.L91+1
	.word	.L38+1
	.word	.L90+1
	.word	.L89+1
	.word	.L88+1
	.word	.L87+1
	.word	.L86+1
	.word	.L85+1
	.word	.L84+1
	.word	.L83+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L38+1
	.word	.L82+1
	.word	.L104+1
	.word	.L81+1
	.word	.L80+1
	.word	.L79+1
	.word	.L77+1
	.p2align 1
.L94:
	subs	r4, r4, #124
	cmp	r4, #2
	bhi	.L103
	tbb	[pc, r4]
.L74:
	.byte	(.L76-.L74)/2
	.byte	(.L75-.L74)/2
	.byte	(.L73-.L74)/2
	.p2align 1
.L75:
	movs	r4, #7
	b	.L38
.L82:
	movs	r4, #2
	b	.L38
.L71:
	cmp	r4, #126
	bgt	.L38
	cmp	r4, #122
	bgt	.L94
	cmp	r4, #93
	beq	.L105
	cmp	r4, #94
	beq	.L106
	cmp	r4, #91
	it	eq
	moveq	r4, #10
	b	.L38
.L166:
	.align	2
.L165:
	.word	.LC33
	.word	.LANCHOR0
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
.L70:
	movw	r3, #15677
	cmp	r4, r3
	beq	.L108
	bgt	.L95
	movw	r3, #11069
	cmp	r4, r3
	beq	.L109
	bgt	.L96
	movw	r3, #9789
	cmp	r4, r3
	beq	.L110
	bgt	.L97
	movw	r3, #9533
	cmp	r4, r3
	beq	.L111
	movw	r3, #9766
	cmp	r4, r3
	it	eq
	moveq	r4, #42
	b	.L38
.L97:
	movw	r3, #10813
	cmp	r4, r3
	beq	.L113
	movw	r3, #11051
	cmp	r4, r3
	it	eq
	moveq	r4, #29
	b	.L38
.L96:
	movw	r3, #12093
	cmp	r4, r3
	beq	.L115
	bgt	.L98
	movw	r3, #11565
	cmp	r4, r3
	beq	.L116
	movw	r3, #11581
	cmp	r4, r3
	it	eq
	moveq	r4, #31
	b	.L38
.L98:
	movw	r3, #15420
	cmp	r4, r3
	beq	.L118
	movw	r3, #15421
	cmp	r4, r3
	it	eq
	moveq	r4, #40
	b	.L38
.L95:
	ldr	r3, .L167
	cmp	r4, r3
	beq	.L120
	bgt	.L99
	movw	r3, #24125
	cmp	r4, r3
	beq	.L121
	bgt	.L100
	movw	r3, #15933
	cmp	r4, r3
	beq	.L122
	movw	r3, #15934
	cmp	r4, r3
	it	eq
	moveq	r4, #27
	b	.L38
.L100:
	movw	r3, #31805
	cmp	r4, r3
	beq	.L124
	movw	r3, #31868
	cmp	r4, r3
	it	eq
	moveq	r4, #43
	b	.L38
.L99:
	ldr	r3, .L167+4
	cmp	r4, r3
	beq	.L126
	adds	r3, r3, #1
	cmp	r4, r3
	bge	.L101
	sub	r3, r3, #131072
	mvn	r2, #512
	add	r3, r3, r2
	cmp	r4, r3
	beq	.L127
	ldr	r3, .L167+8
	cmp	r4, r3
	it	eq
	moveq	r4, #44
	b	.L38
.L101:
	beq	.L129
	ldr	r3, .L167+12
	cmp	r4, r3
	it	eq
	moveq	r4, #49
	b	.L38
.L86:
	movs	r4, #4
	b	.L38
.L80:
	movs	r4, #5
	b	.L38
.L90:
	movs	r4, #8
	b	.L38
.L89:
	movs	r4, #9
	b	.L38
.L88:
	movs	r4, #12
	b	.L38
.L87:
	movs	r4, #13
	b	.L38
.L85:
	movs	r4, #14
	b	.L38
.L83:
	movs	r4, #15
	b	.L38
.L92:
	movs	r4, #16
	b	.L38
.L91:
	movs	r4, #17
	b	.L38
.L76:
	movs	r4, #18
	b	.L38
.L84:
	movs	r4, #20
	b	.L38
.L77:
	movs	r4, #21
	b	.L38
.L93:
	movs	r4, #22
	b	.L38
.L73:
	movs	r4, #23
	b	.L38
.L81:
	movs	r4, #24
	b	.L38
.L79:
	movs	r4, #25
	b	.L38
.L103:
	movs	r4, #6
	b	.L38
.L104:
	movs	r4, #3
	b	.L38
.L105:
	movs	r4, #11
	b	.L38
.L106:
	movs	r4, #19
	b	.L38
.L108:
	movs	r4, #38
	b	.L38
.L109:
	movs	r4, #30
	b	.L38
.L110:
	movs	r4, #34
	b	.L38
.L111:
	movs	r4, #36
	b	.L38
.L113:
	movs	r4, #32
	b	.L38
.L115:
	movs	r4, #33
	b	.L38
.L116:
	movs	r4, #28
	b	.L38
.L118:
	movs	r4, #26
	b	.L38
.L120:
	movs	r4, #45
	b	.L38
.L121:
	movs	r4, #37
	b	.L38
.L122:
	movs	r4, #41
	b	.L38
.L124:
	movs	r4, #35
	b	.L38
.L126:
	movs	r4, #47
	b	.L38
.L127:
	movs	r4, #46
	b	.L38
.L129:
	movs	r4, #48
	b	.L38
.L168:
	.align	2
.L167:
	.word	2178365
	.word	4079165
	.word	4013373
	.word	1044266557
	.size	pnext, .-pnext
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"break\000"
.LC1:
	.ascii	"case\000"
.LC2:
	.ascii	"catch\000"
.LC3:
	.ascii	"continue\000"
.LC4:
	.ascii	"debugger\000"
.LC5:
	.ascii	"default\000"
.LC6:
	.ascii	"delete\000"
.LC7:
	.ascii	"do\000"
.LC8:
	.ascii	"else\000"
.LC9:
	.ascii	"false\000"
.LC10:
	.ascii	"finally\000"
.LC11:
	.ascii	"for\000"
.LC12:
	.ascii	"function\000"
.LC13:
	.ascii	"if\000"
.LC14:
	.ascii	"in\000"
.LC15:
	.ascii	"instanceof\000"
.LC16:
	.ascii	"new\000"
.LC17:
	.ascii	"null\000"
.LC18:
	.ascii	"return\000"
.LC19:
	.ascii	"switch\000"
.LC20:
	.ascii	"this\000"
.LC21:
	.ascii	"throw\000"
.LC22:
	.ascii	"true\000"
.LC23:
	.ascii	"try\000"
.LC24:
	.ascii	"typeof\000"
.LC25:
	.ascii	"var\000"
.LC26:
	.ascii	"void\000"
.LC27:
	.ascii	"while\000"
.LC28:
	.ascii	"with\000"
.LC29:
	.ascii	"let\000"
.LC30:
	.ascii	"const\000"
.LC31:
	.ascii	"undefined\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC34:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	0
