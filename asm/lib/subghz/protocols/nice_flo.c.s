@ Main firmware build of lib/subghz/protocols/nice_flo.c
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
	.file	"nice_flo.c"
	.text
	.section	.text.subghz_protocol_encoder_nice_flo_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flo_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flo_stop, %function
subghz_protocol_encoder_nice_flo_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_nice_flo_stop, .-subghz_protocol_encoder_nice_flo_stop
	.section	.text.subghz_protocol_encoder_nice_flo_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flo_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flo_yield, %function
subghz_protocol_encoder_nice_flo_yield:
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
	.size	subghz_protocol_encoder_nice_flo_yield, .-subghz_protocol_encoder_nice_flo_yield
	.section	.text.subghz_protocol_decoder_nice_flo_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_reset, %function
subghz_protocol_decoder_nice_flo_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_nice_flo_reset, .-subghz_protocol_decoder_nice_flo_reset
	.section	.rodata.subghz_protocol_encoder_nice_flo_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Nice FLO\000"
	.section	.text.subghz_protocol_encoder_nice_flo_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flo_alloc, %function
subghz_protocol_encoder_nice_flo_alloc:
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
	movs	r3, #52
	mov	r4, r0
	str	r3, [r0, #16]
	movs	r0, #208
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_nice_flo
	.word	.LC0
	.size	subghz_protocol_encoder_nice_flo_alloc, .-subghz_protocol_encoder_nice_flo_alloc
	.section	.text.subghz_protocol_decoder_nice_flo_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_alloc, %function
subghz_protocol_decoder_nice_flo_alloc:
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
	.word	subghz_protocol_nice_flo
	.word	.LC0
	.size	subghz_protocol_decoder_nice_flo_alloc, .-subghz_protocol_decoder_nice_flo_alloc
	.section	.text.subghz_protocol_encoder_nice_flo_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flo_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flo_free, %function
subghz_protocol_encoder_nice_flo_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_nice_flo_free, .-subghz_protocol_encoder_nice_flo_free
	.section	.text.subghz_protocol_decoder_nice_flo_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_free, %function
subghz_protocol_decoder_nice_flo_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_nice_flo_free, .-subghz_protocol_decoder_nice_flo_free
	.section	.text.subghz_protocol_decoder_nice_flo_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_feed, %function
subghz_protocol_decoder_nice_flo_feed:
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
	movw	r3, #25199
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #25088
	subhi	r2, r2, #25088
	addls	r2, r2, #112
	subhi	r2, r2, #112
	movw	r3, #7249
	cmp	r2, r3
	bhi	.L22
	movs	r3, #1
.L62:
	str	r3, [r4, #16]
	b	.L22
.L27:
	cbz	r1, .L22
	cmp	r2, #700
	ite	cc
	rsbcc	r2, r2, #700
	subcs	r2, r2, #700
	cmp	r2, #249
	bhi	.L35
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
	cbnz	r1, .L35
	cmp	r2, #2800
	bcc	.L36
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #11
	bls	.L22
	str	r1, [r4, #64]
	strb	r1, [r4, #70]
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
.L36:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L62
.L24:
	cbz	r1, .L35
	ldr	r3, [r4, #20]
	cmp	r3, #700
	bcs	.L37
	rsb	r3, r3, #700
	cmp	r3, #249
	bls	.L63
.L35:
	movs	r3, #0
	b	.L62
.L37:
	sub	r1, r3, #700
	cmp	r1, #249
	bhi	.L39
.L63:
	cmp	r2, #1400
	ite	cc
	rsbcc	r2, r2, #1400
	subcs	r2, r2, #1400
	cmp	r2, #249
	bhi	.L35
	movs	r1, #0
.L61:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L62
.L39:
	cmp	r3, #1400
	ite	cc
	rsbcc	r3, r3, #1400
	subcs	r3, r3, #1400
	cmp	r3, #249
	bhi	.L35
	cmp	r2, #700
	ite	cc
	rsbcc	r2, r2, #700
	subcs	r2, r2, #700
	cmp	r2, #249
	bhi	.L35
	movs	r1, #1
	b	.L61
	.size	subghz_protocol_decoder_nice_flo_feed, .-subghz_protocol_decoder_nice_flo_feed
	.section	.text.subghz_protocol_decoder_nice_flo_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_get_hash_data, %function
subghz_protocol_decoder_nice_flo_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_nice_flo_get_hash_data, .-subghz_protocol_decoder_nice_flo_get_hash_data
	.section	.text.subghz_protocol_decoder_nice_flo_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_serialize, %function
subghz_protocol_decoder_nice_flo_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_nice_flo_serialize, .-subghz_protocol_decoder_nice_flo_serialize
	.section	.rodata.subghz_protocol_decoder_nice_flo_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:0x%06lX\015\012Yek:0x%06lX\015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_nice_flo_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_get_string, %function
subghz_protocol_decoder_nice_flo_get_string:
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
	ldr	r1, .L67
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L68:
	.align	2
.L67:
	.word	.LC1
	.size	subghz_protocol_decoder_nice_flo_get_string, .-subghz_protocol_decoder_nice_flo_get_string
	.section	.rodata.subghz_protocol_decoder_nice_flo_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Wrong number of bits in key\000"
.LC3:
	.ascii	"SubGhzProtocolNiceFlo\000"
	.section	.text.subghz_protocol_decoder_nice_flo_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_deserialize, %function
subghz_protocol_decoder_nice_flo_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L69
	ldrh	r3, [r4, #68]
	subs	r3, r3, #12
	uxth	r3, r3
	cmp	r3, #12
	bls	.L69
	movs	r0, #2
	ldr	r2, .L71
	ldr	r1, .L71+4
	bl	furi_log_print_format
	mvn	r0, #10
.L69:
	pop	{r4, pc}
.L72:
	.align	2
.L71:
	.word	.LC2
	.word	.LC3
	.size	subghz_protocol_decoder_nice_flo_deserialize, .-subghz_protocol_decoder_nice_flo_deserialize
	.section	.rodata.subghz_protocol_encoder_nice_flo_deserialize.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Repeat\000"
.LC5:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
	.section	.text.subghz_protocol_encoder_nice_flo_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flo_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flo_deserialize, %function
subghz_protocol_encoder_nice_flo_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize
	mov	r5, r0
	cbnz	r0, .L73
	ldrh	r3, [r4, #52]
	subs	r3, r3, #12
	uxth	r3, r3
	cmp	r3, #12
	bls	.L75
	ldr	r2, .L82
	ldr	r1, .L82+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #10
.L73:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L75:
	ldr	r1, .L82+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L76
	ldr	r2, .L82+12
	ldr	r1, .L82+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L73
.L76:
	ldr	r2, [r4, #20]
	str	r1, [r4, #16]
	ldr	r0, .L82+16
	ldr	r1, .L82+20
	uxtb	r3, r3
	strd	r0, r1, [r2]
	adds	r2, r2, #8
.L81:
	subs	r3, r3, #1
	bcs	.L79
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L73
.L79:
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
	movpl	r0, #700
	movpl	r1, #1400
	movmi	r0, #1400
	movmi	r1, #700
	orr	r0, r0, #1073741824
	orr	r1, r1, #-2147483648
	str	r0, [r2], #8
	str	r1, [ip]
	b	.L81
.L83:
	.align	2
.L82:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	1073767024
	.word	-2147482948
	.size	subghz_protocol_encoder_nice_flo_deserialize, .-subghz_protocol_encoder_nice_flo_deserialize
	.global	subghz_protocol_nice_flo
	.section	.rodata.subghz_protocol_nice_flo,"a"
	.align	2
	.type	subghz_protocol_nice_flo, %object
	.size	subghz_protocol_nice_flo, 20
subghz_protocol_nice_flo:
	.word	.LC0
	.byte	1
	.space	1
	.short	942
	.word	subghz_protocol_nice_flo_encoder
	.word	subghz_protocol_nice_flo_decoder
	.space	4
	.global	subghz_protocol_nice_flo_encoder
	.section	.rodata.subghz_protocol_nice_flo_encoder,"a"
	.align	2
	.type	subghz_protocol_nice_flo_encoder, %object
	.size	subghz_protocol_nice_flo_encoder, 20
subghz_protocol_nice_flo_encoder:
	.word	subghz_protocol_encoder_nice_flo_alloc
	.word	subghz_protocol_encoder_nice_flo_free
	.word	subghz_protocol_encoder_nice_flo_deserialize
	.word	subghz_protocol_encoder_nice_flo_stop
	.word	subghz_protocol_encoder_nice_flo_yield
	.global	subghz_protocol_nice_flo_decoder
	.section	.rodata.subghz_protocol_nice_flo_decoder,"a"
	.align	2
	.type	subghz_protocol_nice_flo_decoder, %object
	.size	subghz_protocol_nice_flo_decoder, 40
subghz_protocol_nice_flo_decoder:
	.word	subghz_protocol_decoder_nice_flo_alloc
	.word	subghz_protocol_decoder_nice_flo_free
	.word	subghz_protocol_decoder_nice_flo_feed
	.word	subghz_protocol_decoder_nice_flo_reset
	.word	0
	.word	subghz_protocol_decoder_nice_flo_get_string
	.word	subghz_protocol_decoder_nice_flo_serialize
	.word	subghz_protocol_decoder_nice_flo_deserialize
	.word	subghz_protocol_decoder_nice_flo_get_hash_data
	.word	0
