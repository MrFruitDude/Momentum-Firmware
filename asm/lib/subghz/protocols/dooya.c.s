@ Main firmware build of lib/subghz/protocols/dooya.c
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
	.file	"dooya.c"
	.text
	.section	.text.subghz_protocol_encoder_dooya_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dooya_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dooya_stop, %function
subghz_protocol_encoder_dooya_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_dooya_stop, .-subghz_protocol_encoder_dooya_stop
	.section	.text.subghz_protocol_encoder_dooya_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dooya_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dooya_yield, %function
subghz_protocol_encoder_dooya_yield:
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
	.size	subghz_protocol_encoder_dooya_yield, .-subghz_protocol_encoder_dooya_yield
	.section	.text.subghz_protocol_decoder_dooya_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_reset, %function
subghz_protocol_decoder_dooya_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_dooya_reset, .-subghz_protocol_decoder_dooya_reset
	.section	.rodata.subghz_protocol_encoder_dooya_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Dooya\000"
	.section	.text.subghz_protocol_encoder_dooya_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dooya_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dooya_alloc, %function
subghz_protocol_encoder_dooya_alloc:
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
	.word	subghz_protocol_dooya
	.word	.LC0
	.size	subghz_protocol_encoder_dooya_alloc, .-subghz_protocol_encoder_dooya_alloc
	.section	.text.subghz_protocol_decoder_dooya_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_alloc, %function
subghz_protocol_decoder_dooya_alloc:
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
	.word	subghz_protocol_dooya
	.word	.LC0
	.size	subghz_protocol_decoder_dooya_alloc, .-subghz_protocol_decoder_dooya_alloc
	.section	.text.subghz_protocol_encoder_dooya_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dooya_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dooya_free, %function
subghz_protocol_encoder_dooya_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_dooya_free, .-subghz_protocol_encoder_dooya_free
	.section	.text.subghz_protocol_decoder_dooya_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_free, %function
subghz_protocol_decoder_dooya_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_dooya_free, .-subghz_protocol_decoder_dooya_free
	.section	.text.subghz_protocol_decoder_dooya_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_deserialize, %function
subghz_protocol_decoder_dooya_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #40
	add	r0, r0, r2
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_dooya_deserialize, .-subghz_protocol_decoder_dooya_deserialize
	.section	.text.subghz_protocol_decoder_dooya_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_feed, %function
subghz_protocol_decoder_dooya_feed:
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
	movw	r3, #8795
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #8768
	subhi	r2, r2, #8768
	addls	r2, r2, #28
	subhi	r2, r2, #28
	cmp	r2, #2400
	bcs	.L23
	movs	r3, #1
.L70:
	str	r3, [r4, #16]
	b	.L23
.L28:
	cbnz	r1, .L34
	movw	r3, #1465
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1464
	addls	r2, r2, #2
	subwhi	r2, r2, #1466
	cmp	r2, #360
	bcs	.L37
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r4, pc}
.L34:
	movw	r3, #4757
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #4736
	subhi	r2, r2, #4736
	addls	r2, r2, #22
	subhi	r2, r2, #22
	cmp	r2, #600
	bcc	.L23
.L37:
	movs	r3, #0
	b	.L70
.L27:
	cmp	r1, #0
	beq	.L37
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L70
.L25:
	cmp	r1, #0
	bne	.L37
	movw	r1, #2931
	cmp	r2, r1
	ldr	r3, [r4, #20]
	bls	.L40
	cmp	r3, #366
	bcs	.L41
	rsb	r3, r3, #366
	cmp	r3, #119
	bhi	.L37
.L42:
	movs	r1, #0
.L64:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #40
	bne	.L23
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L23
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L41:
	sub	r2, r3, #366
	cmp	r2, #119
	bls	.L42
	cmp	r3, #732
	itete	ls
	rsbls	r3, r3, #732
	mvnhi	ip, #732
	addls	r3, r3, #1
	addhi	r3, r3, ip
	cmp	r3, #239
	bhi	.L37
	movs	r1, #1
	b	.L64
.L40:
	cmp	r3, #366
	bcs	.L47
	rsb	r3, r3, #366
	cmp	r3, #119
	bhi	.L37
.L48:
	cmp	r2, #732
	itete	ls
	rsbls	r2, r2, #732
	mvnhi	r0, #732
	addls	r2, r2, #1
	addhi	r2, r2, r0
	cmp	r2, #239
	bhi	.L37
	movs	r1, #0
.L69:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L70
.L47:
	sub	r1, r3, #366
	cmp	r1, #119
	bls	.L48
	cmp	r3, #732
	itete	ls
	rsbls	r3, r3, #732
	mvnhi	r1, #732
	addls	r3, r3, #1
	addhi	r3, r3, r1
	cmp	r3, #239
	bhi	.L37
	cmp	r2, #366
	ite	cc
	rsbcc	r2, r2, #366
	subcs	r2, r2, #366
	cmp	r2, #119
	bhi	.L37
	movs	r1, #1
	b	.L69
	.size	subghz_protocol_decoder_dooya_feed, .-subghz_protocol_decoder_dooya_feed
	.section	.text.subghz_protocol_decoder_dooya_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_get_hash_data, %function
subghz_protocol_decoder_dooya_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_dooya_get_hash_data, .-subghz_protocol_decoder_dooya_get_hash_data
	.section	.text.subghz_protocol_decoder_dooya_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_serialize, %function
subghz_protocol_decoder_dooya_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_dooya_serialize, .-subghz_protocol_decoder_dooya_serialize
	.section	.rodata.subghz_protocol_decoder_dooya_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Up_Long\000"
.LC2:
	.ascii	"Up_Short\000"
.LC3:
	.ascii	"Down_Long\000"
.LC4:
	.ascii	"Down_Short\000"
.LC5:
	.ascii	"Stop\000"
.LC6:
	.ascii	"Up+Down\000"
.LC7:
	.ascii	"Up+Stop\000"
.LC8:
	.ascii	"Down+Stop\000"
.LC9:
	.ascii	"P2\000"
.LC10:
	.ascii	"Unknown\000"
.LC11:
	.ascii	"%s %dbit\015\012Key:0x%010llX\015\012Sn:0x%08lX\015"
	.ascii	"\012Btn:%X - %s\015\012\000"
.LC12:
	.ascii	"Ch:Single\015\012\000"
.LC13:
	.ascii	"Ch:%lu\015\012\000"
	.section	.text.subghz_protocol_decoder_dooya_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_get_string, %function
subghz_protocol_decoder_dooya_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	ldrd	r1, r3, [r0, #48]
	mov	r6, r0
	tst	r1, #61440
	ite	ne
	ubfxne	r2, r1, #8, #4
	moveq	r2, #255
	uxtb	r5, r1
	lsrs	r0, r1, #16
	str	r2, [r6, #72]
	ldr	r2, .L92
	ldrh	ip, [r6, #68]
	strb	r5, [r2, #11]
	orr	r0, r0, r3, lsl #16
	movs	r4, #8
	cmp	r5, #85
	strh	r4, [r2, #14]	@ movhi
	sub	sp, sp, #28
	ldr	r2, [r6, #40]
	str	r0, [r6, #64]
	strb	r5, [r6, #70]
	beq	.L83
	bhi	.L78
	cmp	r5, #51
	beq	.L84
	bhi	.L79
	cmp	r5, #17
	beq	.L85
	ldr	r4, .L92+4
	ldr	lr, .L92+52
	cmp	r5, #30
	it	ne
	movne	r4, lr
.L77:
	strd	r1, r3, [sp]
	str	r0, [sp, #8]
	strd	r5, r4, [sp, #12]
	ldr	r1, .L92+8
	mov	r3, ip
	mov	r0, r7
	bl	furi_string_cat_printf
	ldr	r2, [r6, #72]
	cmp	r2, #255
	bne	.L81
	ldr	r1, .L92+12
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_cat_printf
.L79:
	ldr	r4, .L92+16
	ldr	lr, .L92+52
	cmp	r5, #60
	it	ne
	movne	r4, lr
	b	.L77
.L78:
	cmp	r5, #129
	beq	.L88
	bhi	.L80
	cmp	r5, #121
	beq	.L89
	ldr	r4, .L92+20
	ldr	lr, .L92+52
	cmp	r5, #128
	it	ne
	movne	r4, lr
	b	.L77
.L80:
	ldr	r4, .L92+24
	ldr	lr, .L92+52
	cmp	r5, #204
	it	ne
	movne	r4, lr
	b	.L77
.L83:
	ldr	r4, .L92+28
	b	.L77
.L84:
	ldr	r4, .L92+32
	b	.L77
.L85:
	ldr	r4, .L92+36
	b	.L77
.L88:
	ldr	r4, .L92+40
	b	.L77
.L89:
	ldr	r4, .L92+44
	b	.L77
.L81:
	ldr	r1, .L92+48
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_cat_printf
.L93:
	.align	2
.L92:
	.word	subghz_block_generic_global
	.word	.LC2
	.word	.LC11
	.word	.LC12
	.word	.LC4
	.word	.LC7
	.word	.LC9
	.word	.LC5
	.word	.LC3
	.word	.LC1
	.word	.LC8
	.word	.LC6
	.word	.LC13
	.word	.LC10
	.size	subghz_protocol_decoder_dooya_get_string, .-subghz_protocol_decoder_dooya_get_string
	.section	.rodata.subghz_protocol_encoder_dooya_deserialize.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"Repeat\000"
.LC15:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC16:
	.ascii	"SubGhzProtocolDooya\000"
	.section	.text.subghz_protocol_encoder_dooya_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dooya_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dooya_deserialize, %function
subghz_protocol_encoder_dooya_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r2, #40
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L94
	ldr	r1, .L104
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L96
	ldr	r2, .L104+4
	ldr	r1, .L104+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L94:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L96:
	ldrd	r6, r7, [r4, #32]
	lsls	r2, r6, #31
	str	r1, [r4, #16]
	ldr	r0, [r4, #20]
	ldr	ip, .L104+16
	ite	pl
	movwpl	r1, #9162
	movwmi	r1, #9529
	orr	r1, r1, #1073741824
	str	r1, [r0]
	ldr	r1, .L104+12
	uxtb	r3, r3
	strd	ip, r1, [r0, #4]
	adds	r0, r0, #12
.L103:
	subs	r3, r3, #1
	bcs	.L100
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L94
.L100:
	rsb	ip, r3, #32
	sub	r1, r3, #32
	lsr	r2, r6, r3
	lsl	ip, r7, ip
	lsr	r1, r7, r1
	orr	r2, r2, ip
	orrs	r2, r2, r1
	lsls	r2, r2, #31
	add	lr, r0, #4
	ittee	pl
	movpl	r1, #366
	movwpl	r2, #733
	movwmi	r1, #733
	movmi	r2, #366
	orr	r1, r1, #-2147483648
	orr	r2, r2, #1073741824
	str	r1, [r0], #8
	str	r2, [lr]
	b	.L103
.L105:
	.align	2
.L104:
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	1073743290
	.word	-2147478890
	.size	subghz_protocol_encoder_dooya_deserialize, .-subghz_protocol_encoder_dooya_deserialize
	.global	subghz_protocol_dooya
	.section	.rodata.subghz_protocol_dooya,"a"
	.align	2
	.type	subghz_protocol_dooya, %object
	.size	subghz_protocol_dooya, 20
subghz_protocol_dooya:
	.word	.LC0
	.byte	1
	.space	1
	.short	942
	.word	subghz_protocol_dooya_encoder
	.word	subghz_protocol_dooya_decoder
	.space	4
	.global	subghz_protocol_dooya_encoder
	.section	.rodata.subghz_protocol_dooya_encoder,"a"
	.align	2
	.type	subghz_protocol_dooya_encoder, %object
	.size	subghz_protocol_dooya_encoder, 20
subghz_protocol_dooya_encoder:
	.word	subghz_protocol_encoder_dooya_alloc
	.word	subghz_protocol_encoder_dooya_free
	.word	subghz_protocol_encoder_dooya_deserialize
	.word	subghz_protocol_encoder_dooya_stop
	.word	subghz_protocol_encoder_dooya_yield
	.global	subghz_protocol_dooya_decoder
	.section	.rodata.subghz_protocol_dooya_decoder,"a"
	.align	2
	.type	subghz_protocol_dooya_decoder, %object
	.size	subghz_protocol_dooya_decoder, 40
subghz_protocol_dooya_decoder:
	.word	subghz_protocol_decoder_dooya_alloc
	.word	subghz_protocol_decoder_dooya_free
	.word	subghz_protocol_decoder_dooya_feed
	.word	subghz_protocol_decoder_dooya_reset
	.word	0
	.word	subghz_protocol_decoder_dooya_get_string
	.word	subghz_protocol_decoder_dooya_serialize
	.word	subghz_protocol_decoder_dooya_deserialize
	.word	subghz_protocol_decoder_dooya_get_hash_data
	.word	0
