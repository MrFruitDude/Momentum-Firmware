@ Main firmware build of lib/subghz/protocols/ansonic.c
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
	.file	"ansonic.c"
	.text
	.section	.text.subghz_protocol_encoder_ansonic_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ansonic_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ansonic_alloc, %function
subghz_protocol_encoder_ansonic_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #52
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_ansonic
	.size	subghz_protocol_encoder_ansonic_alloc, .-subghz_protocol_encoder_ansonic_alloc
	.section	.text.subghz_protocol_encoder_ansonic_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ansonic_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ansonic_deserialize, %function
subghz_protocol_encoder_ansonic_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_ansonic_pwm
	.size	subghz_protocol_encoder_ansonic_deserialize, .-subghz_protocol_encoder_ansonic_deserialize
	.section	.text.subghz_protocol_decoder_ansonic_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ansonic_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ansonic_alloc, %function
subghz_protocol_decoder_ansonic_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_ansonic
	.size	subghz_protocol_decoder_ansonic_alloc, .-subghz_protocol_decoder_ansonic_alloc
	.section	.text.subghz_protocol_decoder_ansonic_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ansonic_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ansonic_feed, %function
subghz_protocol_decoder_ansonic_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L25
	tbb	[pc, r3]
.L28:
	.byte	(.L31-.L28)/2
	.byte	(.L30-.L28)/2
	.byte	(.L29-.L28)/2
	.byte	(.L27-.L28)/2
	.p2align 1
.L31:
	cbnz	r1, .L25
	movw	r3, #19424
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #19328
	subhi	r2, r2, #19328
	addls	r2, r2, #97
	subhi	r2, r2, #97
	movw	r3, #4199
	cmp	r2, r3
	bhi	.L25
	movs	r3, #1
.L65:
	str	r3, [r4, #16]
	b	.L25
.L30:
	cbz	r1, .L25
	movw	r3, #554
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #552
	addls	r2, r2, #3
	subwhi	r2, r2, #555
	cmp	r2, #119
	bhi	.L38
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L25:
	pop	{r4, pc}
.L29:
	cbnz	r1, .L38
	movw	r3, #2219
	cmp	r2, r3
	bls	.L39
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #11
	bls	.L25
	str	r1, [r4, #64]
	strb	r1, [r4, #70]
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L25
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L39:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L65
.L27:
	cbz	r1, .L38
	ldr	r3, [r4, #20]
	movw	r1, #554
	cmp	r3, r1
	bhi	.L40
	rsb	r3, r3, #552
	adds	r3, r3, #3
	cmp	r3, #119
	bls	.L41
.L38:
	movs	r3, #0
	b	.L65
.L40:
	subw	r1, r3, #555
	cmp	r1, #119
	movw	r1, #1110
	bhi	.L42
	cmp	r2, r1
.L66:
	bhi	.L43
	rsb	r2, r2, #1104
	adds	r2, r2, #7
.L61:
	cmp	r2, #119
	bhi	.L38
	movs	r1, #1
.L64:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L65
.L41:
	movw	r3, #1110
	cmp	r2, r3
	b	.L66
.L43:
	subw	r2, r2, #1111
	b	.L61
.L42:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1104
	addls	r3, r3, #7
	subwhi	r3, r3, #1111
	cmp	r3, #119
	bhi	.L38
	movw	r3, #554
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #552
	addls	r2, r2, #3
	subwhi	r2, r2, #555
	cmp	r2, #119
	bhi	.L38
	movs	r1, #0
	b	.L64
	.size	subghz_protocol_decoder_ansonic_feed, .-subghz_protocol_decoder_ansonic_feed
	.section	.text.subghz_protocol_decoder_ansonic_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ansonic_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ansonic_deserialize, %function
subghz_protocol_decoder_ansonic_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #12
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_ansonic_deserialize, .-subghz_protocol_decoder_ansonic_deserialize
	.section	.rodata.subghz_protocol_decoder_ansonic_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:%03lX\015\012Btn:%X\015\012\000"
.LC1:
	.ascii	"DIP:lkjihgfead\015\012\000"
	.section	.text.subghz_protocol_decoder_ansonic_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ansonic_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ansonic_get_string, %function
subghz_protocol_decoder_ansonic_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0, #48]
	ubfx	r2, r3, #0, #12
	mov	r5, r1
	str	r2, [r0, #72]
	ldr	r1, .L71
	ubfx	r2, r3, #1, #2
	mov	r4, r0
	strb	r2, [r0, #70]
	movs	r0, #2
	strb	r2, [r1, #11]
	strh	r0, [r1, #14]	@ movhi
	strd	r3, r2, [sp]
	ldr	r1, .L71+4
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r2, .L71+8
	ldr	r1, [r4, #72]
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	subghz_block_cat_dip
.L72:
	.align	2
.L71:
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_decoder_ansonic_get_string, .-subghz_protocol_decoder_ansonic_get_string
	.section	.rodata.subghz_protocol_ansonic_pwm,"a"
	.align	1
	.type	subghz_protocol_ansonic_pwm, %object
	.size	subghz_protocol_ansonic_pwm, 26
subghz_protocol_ansonic_pwm:
	.short	1111
	.short	555
	.short	555
	.short	1111
	.space	2
	.byte	12
	.byte	2
	.space	6
	.short	19425
	.short	555
	.space	4
	.global	subghz_protocol_ansonic
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Ansonic\000"
	.section	.rodata.subghz_protocol_ansonic,"a"
	.align	2
	.type	subghz_protocol_ansonic, %object
	.size	subghz_protocol_ansonic, 20
subghz_protocol_ansonic:
	.word	.LC2
	.byte	1
	.space	1
	.short	974
	.word	subghz_protocol_ansonic_encoder
	.word	subghz_protocol_ansonic_decoder
	.space	4
	.global	subghz_protocol_ansonic_encoder
	.section	.rodata.subghz_protocol_ansonic_encoder,"a"
	.align	2
	.type	subghz_protocol_ansonic_encoder, %object
	.size	subghz_protocol_ansonic_encoder, 20
subghz_protocol_ansonic_encoder:
	.word	subghz_protocol_encoder_ansonic_alloc
	.word	subghz_protocol_encoder_ansonic_free
	.word	subghz_protocol_encoder_ansonic_deserialize
	.word	subghz_protocol_encoder_ansonic_stop
	.word	subghz_protocol_encoder_ansonic_yield
	.global	subghz_protocol_ansonic_decoder
	.section	.rodata.subghz_protocol_ansonic_decoder,"a"
	.align	2
	.type	subghz_protocol_ansonic_decoder, %object
	.size	subghz_protocol_ansonic_decoder, 40
subghz_protocol_ansonic_decoder:
	.word	subghz_protocol_decoder_ansonic_alloc
	.word	subghz_protocol_decoder_ansonic_free
	.word	subghz_protocol_decoder_ansonic_feed
	.word	subghz_protocol_decoder_ansonic_reset
	.word	0
	.word	subghz_protocol_decoder_ansonic_get_string
	.word	subghz_protocol_decoder_ansonic_serialize
	.word	subghz_protocol_decoder_ansonic_deserialize
	.word	subghz_protocol_decoder_ansonic_get_hash_data
	.word	0
