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
	.section	.text.subghz_protocol_encoder_chamb_code_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_chamb_code_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_chamb_code_stop, %function
subghz_protocol_encoder_chamb_code_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_chamb_code_stop, .-subghz_protocol_encoder_chamb_code_stop
	.section	.text.subghz_protocol_encoder_chamb_code_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_chamb_code_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_chamb_code_yield, %function
subghz_protocol_encoder_chamb_code_yield:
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
	.size	subghz_protocol_encoder_chamb_code_yield, .-subghz_protocol_encoder_chamb_code_yield
	.section	.text.subghz_protocol_decoder_chamb_code_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_chamb_code_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_chamb_code_reset, %function
subghz_protocol_decoder_chamb_code_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_chamb_code_reset, .-subghz_protocol_decoder_chamb_code_reset
	.section	.rodata.subghz_protocol_encoder_chamb_code_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Cham_Code\000"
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
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	movs	r3, #24
	mov	r4, r0
	str	r3, [r0, #16]
	movs	r0, #96
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_chamb_code
	.word	.LC0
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
	.word	subghz_protocol_chamb_code
	.word	.LC0
	.size	subghz_protocol_decoder_chamb_code_alloc, .-subghz_protocol_decoder_chamb_code_alloc
	.section	.text.subghz_protocol_encoder_chamb_code_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_chamb_code_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_chamb_code_free, %function
subghz_protocol_encoder_chamb_code_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_chamb_code_free, .-subghz_protocol_encoder_chamb_code_free
	.section	.text.subghz_protocol_decoder_chamb_code_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_chamb_code_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_chamb_code_free, %function
subghz_protocol_decoder_chamb_code_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_chamb_code_free, .-subghz_protocol_decoder_chamb_code_free
	.section	.text.subghz_protocol_decoder_chamb_code_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_chamb_code_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_chamb_code_get_hash_data, %function
subghz_protocol_decoder_chamb_code_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_chamb_code_get_hash_data, .-subghz_protocol_decoder_chamb_code_get_hash_data
	.section	.text.subghz_protocol_decoder_chamb_code_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_chamb_code_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_chamb_code_serialize, %function
subghz_protocol_decoder_chamb_code_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_chamb_code_serialize, .-subghz_protocol_decoder_chamb_code_serialize
	.section	.rodata.subghz_protocol_decoder_chamb_code_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %db\015\012Key:0x%03lX\015\012Yek:0x%03lX\015\012"
	.ascii	"\000"
.LC2:
	.ascii	"DIP:%c%c%c%c%c%c%c\015\012\000"
.LC3:
	.ascii	"DIP:%c%c%c%c%cx%c%c\015\012\000"
.LC4:
	.ascii	"DIP:%c%c%c%c%c%c%c%c%c\015\012\000"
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
	push	{r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r4, [r0, #48]
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	sub	sp, sp, #36
	mov	r6, r1
	mov	r0, r4
	ldr	r1, [r5, #52]
	bl	subghz_protocol_blocks_reverse_key
	strd	r4, r0, [sp]
	ldr	r1, .L69
	ldrh	r3, [r5, #68]
	ldr	r2, [r5, #40]
	mov	r0, r6
	bl	furi_string_cat_printf
	ldrh	r3, [r5, #68]
	cmp	r3, #8
	beq	.L25
	cmp	r3, #9
	beq	.L26
	cmp	r3, #7
	bne	.L24
	tst	r4, #64
	ite	ne
	movne	r2, #49
	moveq	r2, #48
	tst	r4, #32
	ite	ne
	movne	r3, #49
	moveq	r3, #48
	tst	r4, #16
	ite	ne
	movne	r1, #49
	moveq	r1, #48
	tst	r4, #8
	ite	ne
	movne	r0, #49
	moveq	r0, #48
	tst	r4, #4
	ite	ne
	movne	r5, #49
	moveq	r5, #48
	tst	r4, #2
	and	r4, r4, #1
	ite	ne
	movne	r7, #49
	moveq	r7, #48
	adds	r4, r4, #48
	strd	r7, r4, [sp, #12]
	strd	r0, r5, [sp, #4]
	str	r1, [sp]
	ldr	r1, .L69+4
.L68:
	mov	r0, r6
	bl	furi_string_cat_printf
.L24:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L25:
	tst	r4, #128
	ite	ne
	movne	r2, #49
	moveq	r2, #48
	tst	r4, #64
	ite	ne
	movne	r3, #49
	moveq	r3, #48
	tst	r4, #32
	ite	ne
	movne	r1, #49
	moveq	r1, #48
	tst	r4, #16
	ite	ne
	movne	r0, #49
	moveq	r0, #48
	tst	r4, #8
	and	r5, r4, #1
	ite	ne
	movne	r7, #49
	moveq	r7, #48
	tst	r4, #2
	add	r5, r5, #48
	ite	eq
	moveq	r4, #48
	movne	r4, #49
	str	r1, [sp]
	strd	r5, r4, [sp, #12]
	strd	r0, r7, [sp, #4]
	ldr	r1, .L69+8
	b	.L68
.L26:
	tst	r4, #256
	ite	ne
	movne	r2, #49
	moveq	r2, #48
	tst	r4, #128
	ite	ne
	movne	r3, #49
	moveq	r3, #48
	tst	r4, #64
	ite	ne
	movne	r1, #49
	moveq	r1, #48
	tst	r4, #32
	ite	ne
	movne	r0, #49
	moveq	r0, #48
	tst	r4, #16
	ite	ne
	movne	r7, #49
	moveq	r7, #48
	tst	r4, #8
	ite	ne
	movne	ip, #49
	moveq	ip, #48
	tst	r4, #2
	and	r5, r4, #1
	ite	ne
	movne	lr, #49
	moveq	lr, #48
	tst	r4, #4
	add	r5, r5, #48
	ite	eq
	moveq	r4, #48
	movne	r4, #49
	strd	r0, r7, [sp, #4]
	str	r1, [sp]
	strd	lr, r4, [sp, #20]
	strd	ip, r5, [sp, #12]
	ldr	r1, .L69+12
	mov	r0, r6
	bl	furi_string_cat_printf
	b	.L24
.L70:
	.align	2
.L69:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_decoder_chamb_code_get_string, .-subghz_protocol_decoder_chamb_code_get_string
	.section	.rodata.subghz_protocol_decoder_chamb_code_deserialize.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Wrong number of bits in key\000"
.LC6:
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
	cbnz	r0, .L71
	ldrh	r3, [r4, #68]
	cmp	r3, #10
	bls	.L71
	movs	r0, #2
	ldr	r2, .L73
	ldr	r1, .L73+4
	bl	furi_log_print_format
	mvn	r0, #10
.L71:
	pop	{r4, pc}
.L74:
	.align	2
.L73:
	.word	.LC5
	.word	.LC6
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
	bhi	.L75
	tbb	[pc, r3]
.L78:
	.byte	(.L81-.L78)/2
	.byte	(.L80-.L78)/2
	.byte	(.L79-.L78)/2
	.byte	(.L77-.L78)/2
	.p2align 1
.L81:
	cbnz	r1, .L75
	movw	r3, #38999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #38912
	subhi	r2, r2, #38912
	addls	r2, r2, #88
	subhi	r2, r2, #88
	cmp	r2, #4000
	bcs	.L75
	movs	r3, #1
.L136:
	str	r3, [r4, #16]
.L75:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L80:
	cmp	r1, #0
	beq	.L87
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #199
	bhi	.L87
	movs	r3, #0
	movs	r2, #1
	strd	r2, [r4, #24]
	movs	r3, #1
.L137:
	strb	r3, [r4, #32]
	movs	r3, #2
	b	.L136
.L79:
	cmp	r1, #0
	bne	.L87
	movw	r3, #5000
	cmp	r2, r3
	bls	.L88
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #9
	bls	.L87
	cmp	r3, #11
	str	r1, [r4, #64]
	strb	r1, [r4, #70]
	bhi	.L87
	ldrd	r3, r6, [r4, #24]
	movw	r1, #65295
	ands	r1, r1, r3
	and	r5, r6, #3840
	mov	r0, #256
	movw	r2, #4353
	cmp	r5, r0
	it	eq
	cmpeq	r1, r2
	bne	.L89
	bic	r2, r3, #65280
	bic	r2, r2, #15
	bic	r1, r6, #3840
	lsrs	r2, r2, #12
	orr	r2, r2, r1, lsl #20
	ubfx	r3, r3, #4, #4
	orrs	r3, r3, r2
	lsrs	r1, r1, #12
	movs	r7, #7
.L90:
	movs	r2, #0
	strb	r7, [r4, #32]
	mov	ip, r3
	mov	r8, r1
	mov	r5, r2
	mov	r0, r2
	movs	r6, #1
.L92:
	uxtb	lr, r2
	cmp	r7, lr
	bhi	.L96
	ldr	r3, [r4, #4]
	strh	r7, [r4, #68]	@ movhi
	strd	r5, r0, [r4, #24]
	strd	r5, r0, [r4, #48]
	cmp	r3, #0
	beq	.L87
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L87
.L89:
	movw	r1, #61455
	and	r2, r6, #240
	movw	r7, #4097
	ands	r1, r1, r3
	cmp	r2, #16
	it	eq
	cmpeq	r1, r7
	bne	.L91
	lsrs	r3, r3, #4
	orr	r3, r3, r6, lsl #28
	lsrs	r1, r6, #4
	bic	r3, r3, #3840
	bic	r1, r1, #-268435456
	orr	r3, r3, #1792
	bic	r1, r1, #15
	movs	r7, #8
	b	.L90
.L91:
	and	r2, r3, #15
	cmp	r5, r0
	it	eq
	cmpeq	r2, #1
	bne	.L87
	lsrs	r1, r6, #4
	lsrs	r3, r3, #4
	bic	r1, r1, #-268435456
	orr	r3, r3, r6, lsl #28
	bic	r1, r1, #240
	movs	r7, #9
	b	.L90
.L96:
	and	lr, ip, #15
	cmp	lr, #7
	bne	.L93
	sub	lr, r2, #32
	rsb	r9, r2, #32
	lsr	r9, r6, r9
	lsl	lr, r6, lr
	orr	lr, lr, r9
	lsl	r9, r6, r2
	bic	r5, r5, r9
	bic	r0, r0, lr
.L94:
	lsr	ip, ip, #4
	orr	ip, ip, r8, lsl #28
	adds	r2, r2, #1
	lsr	r8, r8, #4
	b	.L92
.L93:
	cmp	lr, #3
	beq	.L95
	strd	r3, r1, [r4, #24]
.L87:
	movs	r3, #0
	b	.L136
.L95:
	sub	lr, r2, #32
	rsb	r9, r2, #32
	lsr	r9, r6, r9
	lsl	lr, r6, lr
	orr	lr, lr, r9
	lsl	r9, r6, r2
	orr	r5, r9, r5
	orr	r0, lr, r0
	b	.L94
.L88:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L136
.L77:
	cmp	r1, #0
	beq	.L87
	ldr	r3, [r4, #20]
	movw	r1, #2999
	cmp	r3, r1
	bhi	.L97
	rsb	r1, r3, #2992
	adds	r1, r1, #8
	cmp	r1, #199
	bhi	.L98
.L138:
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #199
	bhi	.L87
	ldrd	r3, r2, [r4, #24]
	lsls	r2, r2, #4
	orr	r2, r2, r3, lsr #28
	lsls	r3, r3, #4
	orr	r3, r3, #1
.L135:
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	b	.L137
.L97:
	subw	r3, r3, #3000
	cmp	r3, #199
	bhi	.L87
	b	.L138
.L98:
	cmp	r3, #2000
	bcs	.L102
	rsb	r1, r3, #2000
	cmp	r1, #199
	bls	.L103
	cmp	r3, #1000
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bhi	.L87
	movw	r3, #2999
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #2992
	addls	r2, r2, #8
	subwhi	r2, r2, #3000
	cmp	r2, #199
	bhi	.L87
	ldrd	r3, r2, [r4, #24]
	lsls	r2, r2, #4
	orr	r2, r2, r3, lsr #28
	lsls	r3, r3, #4
	orr	r3, r3, #7
	b	.L135
.L102:
	sub	r3, r3, #2000
	cmp	r3, #199
	bhi	.L87
.L103:
	cmp	r2, #2000
	bcs	.L105
	rsb	r2, r2, #2000
	b	.L131
.L105:
	sub	r2, r2, #2000
.L131:
	cmp	r2, #199
	bhi	.L87
	ldrd	r3, r2, [r4, #24]
	lsls	r2, r2, #4
	orr	r2, r2, r3, lsr #28
	lsls	r3, r3, #4
	orr	r3, r3, #3
	b	.L135
	.size	subghz_protocol_decoder_chamb_code_feed, .-subghz_protocol_decoder_chamb_code_feed
	.section	.rodata.subghz_protocol_encoder_chamb_code_deserialize.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Repeat\000"
.LC8:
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
	cbnz	r0, .L140
	ldrh	r3, [r5, #52]
	cmp	r3, #10
	bls	.L142
	ldr	r2, .L169
	ldr	r1, .L169+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #10
.L140:
	mov	r0, r6
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L142:
	ldr	r1, .L169+8
	movs	r3, #1
	add	r2, r5, #8
	mov	r0, r4
	bl	flipper_format_read_uint32
	ldrb	r1, [r5, #52]	@ zero_extendqisi2
	ldrh	r4, [r5, #52]
	ldrd	r8, lr, [r5, #32]
	subs	r1, r1, #1
	mov	r2, r6
	mov	r3, r6
.L143:
	adds	r0, r1, #1
	bne	.L146
	cmp	r4, #8
	beq	.L147
	cmp	r4, #9
	beq	.L148
	cmp	r4, #7
	bne	.L149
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
.L150:
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	strh	r3, [sp, #20]	@ movhi
	mov	r8, r3
.L151:
	mov	r2, r8
	movs	r3, #10
	add	r8, r8, #1
	add	r1, sp, #12
	movs	r0, #0
	bl	subghz_protocol_blocks_set_bit_array
	cmp	r8, #36
	bne	.L151
	ldrh	r3, [r5, #52]
	cmp	r3, #8
	beq	.L152
	cmp	r3, #9
	beq	.L157
	cmp	r3, #7
	bne	.L154
.L157:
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
	bne	.L157
.L154:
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
	b	.L140
.L146:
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
	b	.L143
.L147:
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
	b	.L150
.L148:
	lsls	r3, r3, #4
	orr	r3, r3, r2, lsr #28
	lsls	r2, r2, #4
	orr	r7, r2, #1
	orr	r4, r3, #256
	b	.L150
.L149:
	ldr	r2, .L169+12
	ldr	r1, .L169+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #11
	b	.L140
.L152:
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
	bne	.L152
	b	.L154
.L170:
	.align	2
.L169:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	subghz_protocol_encoder_chamb_code_deserialize, .-subghz_protocol_encoder_chamb_code_deserialize
	.global	subghz_protocol_chamb_code
	.section	.rodata.subghz_protocol_chamb_code,"a"
	.align	2
	.type	subghz_protocol_chamb_code, %object
	.size	subghz_protocol_chamb_code, 20
subghz_protocol_chamb_code:
	.word	.LC0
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
