@ Main firmware build of lib/subghz/protocols/came.c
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
	.file	"came.c"
	.text
	.section	.text.subghz_protocol_encoder_came_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_stop, %function
subghz_protocol_encoder_came_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_came_stop, .-subghz_protocol_encoder_came_stop
	.section	.text.subghz_protocol_encoder_came_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_yield, %function
subghz_protocol_encoder_came_yield:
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
	.size	subghz_protocol_encoder_came_yield, .-subghz_protocol_encoder_came_yield
	.section	.text.subghz_protocol_decoder_came_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_reset, %function
subghz_protocol_decoder_came_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_came_reset, .-subghz_protocol_decoder_came_reset
	.section	.rodata.subghz_protocol_encoder_came_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"CAME\000"
	.section	.text.subghz_protocol_encoder_came_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_alloc, %function
subghz_protocol_encoder_came_alloc:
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
	.word	subghz_protocol_came
	.word	.LC0
	.size	subghz_protocol_encoder_came_alloc, .-subghz_protocol_encoder_came_alloc
	.section	.text.subghz_protocol_decoder_came_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_alloc, %function
subghz_protocol_decoder_came_alloc:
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
	.word	subghz_protocol_came
	.word	.LC0
	.size	subghz_protocol_decoder_came_alloc, .-subghz_protocol_decoder_came_alloc
	.section	.text.subghz_protocol_encoder_came_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_free, %function
subghz_protocol_encoder_came_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_came_free, .-subghz_protocol_encoder_came_free
	.section	.text.subghz_protocol_decoder_came_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_free, %function
subghz_protocol_decoder_came_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_came_free, .-subghz_protocol_decoder_came_free
	.section	.text.subghz_protocol_decoder_came_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_feed, %function
subghz_protocol_decoder_came_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L22
	tbb	[pc, r3]
.L25:
	.byte	(.L28-.L25)/2
	.byte	(.L27-.L25)/2
	.byte	(.L26-.L25)/2
	.byte	(.L24-.L25)/2
	.p2align 1
.L28:
	cbnz	r1, .L22
	cmp	r2, #17920
	ite	cc
	rsbcc	r2, r2, #17920
	subcs	r2, r2, #17920
	movw	r3, #9449
	cmp	r2, r3
	bhi	.L22
	movs	r3, #1
.L70:
	str	r3, [r4, #16]
	b	.L22
.L27:
	cbz	r1, .L22
	cmp	r2, #320
	ite	cc
	rsbcc	r2, r2, #320
	subcs	r2, r2, #320
	cmp	r2, #149
	bhi	.L36
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L22:
	pop	{r4, pc}
.L26:
	cbnz	r1, .L36
	cmp	r2, #1280
	bcc	.L37
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	movs	r3, #1
	cmp	r2, #12
	str	r3, [r4, #16]
	beq	.L38
	sub	r3, r2, #18
	uxtb	r3, r3
	cmp	r3, #24
	bhi	.L22
	ldr	r1, .L72
	lsr	r3, r1, r3
	lsls	r3, r3, #31
	bpl	.L22
.L38:
	movs	r3, #0
	ldrd	r0, [r4, #24]
	str	r3, [r4, #64]
	strb	r3, [r4, #70]
	ldr	r3, [r4, #4]
	strh	r2, [r4, #68]	@ movhi
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L22
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L37:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L70
.L24:
	cbz	r1, .L36
	ldr	r3, [r4, #20]
	cmp	r3, #320
	bcs	.L39
	rsb	r3, r3, #320
	cmp	r3, #149
	bls	.L71
.L36:
	movs	r3, #0
	b	.L70
.L39:
	sub	r1, r3, #320
	cmp	r1, #149
	bhi	.L41
.L71:
	cmp	r2, #640
	ite	cc
	rsbcc	r2, r2, #640
	subcs	r2, r2, #640
	cmp	r2, #149
	bhi	.L36
	movs	r1, #0
.L69:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L70
.L41:
	cmp	r3, #640
	ite	cc
	rsbcc	r3, r3, #640
	subcs	r3, r3, #640
	cmp	r3, #149
	bhi	.L36
	cmp	r2, #320
	ite	cc
	rsbcc	r2, r2, #320
	subcs	r2, r2, #320
	cmp	r2, #149
	bhi	.L36
	movs	r1, #1
	b	.L69
.L73:
	.align	2
.L72:
	.word	16777409
	.size	subghz_protocol_decoder_came_feed, .-subghz_protocol_decoder_came_feed
	.section	.text.subghz_protocol_decoder_came_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_get_hash_data, %function
subghz_protocol_decoder_came_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_came_get_hash_data, .-subghz_protocol_decoder_came_get_hash_data
	.section	.text.subghz_protocol_decoder_came_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_serialize, %function
subghz_protocol_decoder_came_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_came_serialize, .-subghz_protocol_decoder_came_serialize
	.section	.rodata.subghz_protocol_decoder_came_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Prastel\000"
.LC2:
	.ascii	"Airforce\000"
.LC3:
	.ascii	"%s %dbit\015\012Key:0x%08lX\015\012Yek:0x%08lX\015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_came_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_get_string, %function
subghz_protocol_decoder_came_get_string:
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
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	cmp	r3, #25
	beq	.L79
	cmp	r3, #42
	beq	.L79
	ldr	r1, .L81
	cmp	r3, #18
	it	eq
	moveq	r2, r1
.L77:
	strd	r6, r0, [sp]
	ldr	r1, .L81+4
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L79:
	ldr	r2, .L81+8
	b	.L77
.L82:
	.align	2
.L81:
	.word	.LC2
	.word	.LC3
	.word	.LC1
	.size	subghz_protocol_decoder_came_get_string, .-subghz_protocol_decoder_came_get_string
	.section	.rodata.subghz_protocol_encoder_came_deserialize.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Wrong number of bits in key\000"
.LC5:
	.ascii	"SubGhzProtocolCame\000"
.LC6:
	.ascii	"Repeat\000"
.LC7:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
	.section	.text.subghz_protocol_encoder_came_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_deserialize, %function
subghz_protocol_encoder_came_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize
	mov	r5, r0
	cbnz	r0, .L83
	ldrh	r3, [r4, #52]
	cmp	r3, #42
	bls	.L85
	ldr	r2, .L94
	ldr	r1, .L94+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #10
.L83:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L85:
	ldr	r1, .L94+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L86
	ldr	r2, .L94+12
	ldr	r1, .L94+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L83
.L86:
	sub	r2, r3, #12
	uxth	r2, r2
	cmp	r2, #30
	str	r1, [r4, #16]
	itt	ls
	ldrls	r1, .L94+16
	ldrbls	r1, [r1, r2]	@ zero_extendqisi2
	ldr	r2, [r4, #20]
	it	hi
	movhi	r1, #16
	mov	r0, #320
	muls	r1, r0, r1
	orr	r1, r1, #1073741824
	str	r1, [r2]
	ldr	r1, .L94+20
	str	r1, [r2, #4]
	uxtb	r3, r3
	adds	r2, r2, #8
.L93:
	subs	r3, r3, #1
	bcs	.L90
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L83
.L90:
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
	movpl	r0, #320
	movpl	r1, #640
	movmi	r0, #640
	movmi	r1, #320
	orr	r0, r0, #1073741824
	orr	r1, r1, #-2147483648
	str	r0, [r2], #8
	str	r1, [ip]
	b	.L93
.L95:
	.align	2
.L94:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	CSWTCH.52
	.word	-2147483328
	.size	subghz_protocol_encoder_came_deserialize, .-subghz_protocol_encoder_came_deserialize
	.section	.text.subghz_protocol_decoder_came_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_deserialize, %function
subghz_protocol_decoder_came_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L96
	ldrh	r3, [r4, #68]
	cmp	r3, #42
	bls	.L96
	movs	r0, #2
	ldr	r2, .L98
	ldr	r1, .L98+4
	bl	furi_log_print_format
	mvn	r0, #10
.L96:
	pop	{r4, pc}
.L99:
	.align	2
.L98:
	.word	.LC4
	.word	.LC5
	.size	subghz_protocol_decoder_came_deserialize, .-subghz_protocol_decoder_came_deserialize
	.section	.rodata.CSWTCH.52,"a"
	.type	CSWTCH.52, %object
	.size	CSWTCH.52, 31
CSWTCH.52:
	.byte	47
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	47
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	76
	.byte	36
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	76
	.global	subghz_protocol_came
	.section	.rodata.subghz_protocol_came,"a"
	.align	2
	.type	subghz_protocol_came, %object
	.size	subghz_protocol_came, 20
subghz_protocol_came:
	.word	.LC0
	.byte	1
	.space	1
	.short	942
	.word	subghz_protocol_came_encoder
	.word	subghz_protocol_came_decoder
	.space	4
	.global	subghz_protocol_came_encoder
	.section	.rodata.subghz_protocol_came_encoder,"a"
	.align	2
	.type	subghz_protocol_came_encoder, %object
	.size	subghz_protocol_came_encoder, 20
subghz_protocol_came_encoder:
	.word	subghz_protocol_encoder_came_alloc
	.word	subghz_protocol_encoder_came_free
	.word	subghz_protocol_encoder_came_deserialize
	.word	subghz_protocol_encoder_came_stop
	.word	subghz_protocol_encoder_came_yield
	.global	subghz_protocol_came_decoder
	.section	.rodata.subghz_protocol_came_decoder,"a"
	.align	2
	.type	subghz_protocol_came_decoder, %object
	.size	subghz_protocol_came_decoder, 40
subghz_protocol_came_decoder:
	.word	subghz_protocol_decoder_came_alloc
	.word	subghz_protocol_decoder_came_free
	.word	subghz_protocol_decoder_came_feed
	.word	subghz_protocol_decoder_came_reset
	.word	0
	.word	subghz_protocol_decoder_came_get_string
	.word	subghz_protocol_decoder_came_serialize
	.word	subghz_protocol_decoder_came_deserialize
	.word	subghz_protocol_decoder_came_get_hash_data
	.word	0
