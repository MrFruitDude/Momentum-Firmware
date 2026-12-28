@ Main firmware build of lib/subghz/protocols/holtek.c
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
	.file	"holtek.c"
	.text
	.section	.text.subghz_protocol_encoder_holtek_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_stop, %function
subghz_protocol_encoder_holtek_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_holtek_stop, .-subghz_protocol_encoder_holtek_stop
	.section	.text.subghz_protocol_encoder_holtek_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_yield, %function
subghz_protocol_encoder_holtek_yield:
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
	.size	subghz_protocol_encoder_holtek_yield, .-subghz_protocol_encoder_holtek_yield
	.section	.text.subghz_protocol_decoder_holtek_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_reset, %function
subghz_protocol_decoder_holtek_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_holtek_reset, .-subghz_protocol_decoder_holtek_reset
	.section	.rodata.subghz_protocol_encoder_holtek_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Holtek\000"
	.section	.text.subghz_protocol_encoder_holtek_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_alloc, %function
subghz_protocol_encoder_holtek_alloc:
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
	.word	subghz_protocol_holtek
	.word	.LC0
	.size	subghz_protocol_encoder_holtek_alloc, .-subghz_protocol_encoder_holtek_alloc
	.section	.text.subghz_protocol_decoder_holtek_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_alloc, %function
subghz_protocol_decoder_holtek_alloc:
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
	.word	subghz_protocol_holtek
	.word	.LC0
	.size	subghz_protocol_decoder_holtek_alloc, .-subghz_protocol_decoder_holtek_alloc
	.section	.text.subghz_protocol_encoder_holtek_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_free, %function
subghz_protocol_encoder_holtek_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_holtek_free, .-subghz_protocol_encoder_holtek_free
	.section	.text.subghz_protocol_decoder_holtek_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_free, %function
subghz_protocol_decoder_holtek_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_holtek_free, .-subghz_protocol_decoder_holtek_free
	.section	.text.subghz_protocol_decoder_holtek_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_deserialize, %function
subghz_protocol_decoder_holtek_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #40
	add	r0, r0, r2
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_holtek_deserialize, .-subghz_protocol_decoder_holtek_deserialize
	.section	.text.subghz_protocol_decoder_holtek_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_feed, %function
subghz_protocol_decoder_holtek_feed:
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
	movw	r3, #15479
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #15424
	subhi	r2, r2, #15424
	addls	r2, r2, #56
	subhi	r2, r2, #56
	cmp	r2, #3600
	bcs	.L23
.L65:
	movs	r3, #1
	b	.L64
.L28:
	cmp	r1, #0
	beq	.L32
	cmp	r2, #430
	ite	cc
	rsbcc	r2, r2, #430
	subcs	r2, r2, #430
	cmp	r2, #99
	bhi	.L32
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r4, pc}
.L27:
	cbnz	r1, .L32
	movw	r3, #4399
	cmp	r2, r3
	bls	.L35
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #40
	bne	.L37
	ldrd	r1, r2, [r4, #24]
	and	r0, r2, #240
	cmp	r0, #80
	bne	.L37
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r1, r2, [r4, #48]
	cbz	r3, .L37
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L37:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L65
.L35:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L64
.L25:
	cbz	r1, .L32
	ldr	r3, [r4, #20]
	cmp	r3, #430
	bcs	.L39
	rsb	r3, r3, #430
	cmp	r3, #99
	bls	.L40
.L32:
	movs	r3, #0
.L64:
	str	r3, [r4, #16]
	b	.L23
.L39:
	sub	r1, r3, #430
	cmp	r1, #99
	movw	r1, #869
	bhi	.L41
	cmp	r2, r1
.L66:
	bhi	.L42
	rsb	r2, r2, #868
	adds	r2, r2, #2
.L60:
	cmp	r2, #199
	bhi	.L32
	movs	r1, #0
.L63:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L64
.L40:
	movw	r3, #869
	cmp	r2, r3
	b	.L66
.L42:
	subw	r2, r2, #870
	b	.L60
.L41:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #868
	addls	r3, r3, #2
	subwhi	r3, r3, #870
	cmp	r3, #199
	bhi	.L32
	cmp	r2, #430
	ite	cc
	rsbcc	r2, r2, #430
	subcs	r2, r2, #430
	cmp	r2, #99
	bhi	.L32
	movs	r1, #1
	b	.L63
	.size	subghz_protocol_decoder_holtek_feed, .-subghz_protocol_decoder_holtek_feed
	.section	.text.subghz_protocol_decoder_holtek_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_get_hash_data, %function
subghz_protocol_decoder_holtek_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_holtek_get_hash_data, .-subghz_protocol_decoder_holtek_get_hash_data
	.section	.text.subghz_protocol_decoder_holtek_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_serialize, %function
subghz_protocol_decoder_holtek_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_holtek_serialize, .-subghz_protocol_decoder_holtek_serialize
	.section	.rodata.subghz_protocol_decoder_holtek_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:0x%lX%08lX\015\012Sn:0x%05lX Bt"
	.ascii	"n:%X \000"
.LC2:
	.ascii	"ON\015\012\000"
.LC3:
	.ascii	"OFF\015\012\000"
	.section	.text.subghz_protocol_decoder_holtek_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_get_string, %function
subghz_protocol_decoder_holtek_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	ldrd	r0, r3, [r0, #48]
	and	r2, r3, #240
	cmp	r2, #80
	mov	r5, r1
	mov	r6, #0
	bne	.L70
	lsrs	r0, r0, #16
	orr	r0, r0, r3, lsl #16
	movs	r2, #20
	ubfx	r0, r0, #0, #20
	mov	r1, r6
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [r4, #48]
	str	r0, [r4, #64]
	and	r1, r2, #15
	cmp	r1, #10
	uxth	r3, r2
	beq	.L71
	orr	r2, r1, #16
	strb	r2, [r4, #70]
.L72:
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	ldr	r2, .L80
	movs	r1, #4
	strb	r3, [r2, #11]
	lsrs	r3, r3, #4
	strh	r1, [r2, #14]	@ movhi
	ldrd	r1, r2, [r4, #48]
	str	r3, [sp, #12]
	ldr	r3, [r4, #64]
	str	r2, [sp]
	strd	r1, r3, [sp, #4]
	mov	r0, r5
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L80+4
	bl	furi_string_cat_printf
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #14
	bne	.L76
	ldr	r1, .L80+8
.L79:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_printf
.L71:
	ubfx	r2, r3, #4, #4
	cmp	r2, #10
	beq	.L73
	orr	r3, r2, #32
.L78:
	strb	r3, [r4, #70]
	b	.L72
.L73:
	ubfx	r2, r3, #8, #4
	cmp	r2, #10
	beq	.L74
	orr	r3, r2, #48
	b	.L78
.L74:
	lsrs	r3, r3, #12
	cmp	r3, #10
	beq	.L75
	orr	r3, r3, #64
	b	.L78
.L75:
	strb	r6, [r4, #70]
	b	.L72
.L70:
	str	r6, [r4, #64]
	strb	r6, [r4, #70]
	str	r6, [r4, #72]
	b	.L72
.L76:
	cmp	r3, #11
	bne	.L69
	ldr	r1, .L80+12
	b	.L79
.L69:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L81:
	.align	2
.L80:
	.word	subghz_block_generic_global
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	subghz_protocol_decoder_holtek_get_string, .-subghz_protocol_decoder_holtek_get_string
	.section	.rodata.subghz_protocol_encoder_holtek_deserialize.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Repeat\000"
.LC5:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC6:
	.ascii	"SubGhzProtocolHoltek\000"
	.section	.text.subghz_protocol_encoder_holtek_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_deserialize, %function
subghz_protocol_encoder_holtek_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r2, #40
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L82
	ldr	r1, .L90
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L84
	ldr	r2, .L90+4
	ldr	r1, .L90+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L82:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L84:
	ldr	r2, [r4, #20]
	str	r1, [r4, #16]
	ldr	r0, .L90+12
	ldr	r1, .L90+16
	uxtb	r3, r3
	strd	r0, r1, [r2]
	adds	r2, r2, #8
.L89:
	subs	r3, r3, #1
	bcs	.L87
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L82
.L87:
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
	movpl	r0, #430
	movwpl	r1, #870
	movwmi	r0, #870
	movmi	r1, #430
	orr	r0, r0, #1073741824
	orr	r1, r1, #-2147483648
	str	r0, [r2], #8
	str	r1, [ip]
	b	.L89
.L91:
	.align	2
.L90:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	1073757304
	.word	-2147483218
	.size	subghz_protocol_encoder_holtek_deserialize, .-subghz_protocol_encoder_holtek_deserialize
	.global	subghz_protocol_holtek
	.section	.rodata.subghz_protocol_holtek,"a"
	.align	2
	.type	subghz_protocol_holtek, %object
	.size	subghz_protocol_holtek, 20
subghz_protocol_holtek:
	.word	.LC0
	.byte	1
	.space	1
	.short	958
	.word	subghz_protocol_holtek_encoder
	.word	subghz_protocol_holtek_decoder
	.space	4
	.global	subghz_protocol_holtek_encoder
	.section	.rodata.subghz_protocol_holtek_encoder,"a"
	.align	2
	.type	subghz_protocol_holtek_encoder, %object
	.size	subghz_protocol_holtek_encoder, 20
subghz_protocol_holtek_encoder:
	.word	subghz_protocol_encoder_holtek_alloc
	.word	subghz_protocol_encoder_holtek_free
	.word	subghz_protocol_encoder_holtek_deserialize
	.word	subghz_protocol_encoder_holtek_stop
	.word	subghz_protocol_encoder_holtek_yield
	.global	subghz_protocol_holtek_decoder
	.section	.rodata.subghz_protocol_holtek_decoder,"a"
	.align	2
	.type	subghz_protocol_holtek_decoder, %object
	.size	subghz_protocol_holtek_decoder, 40
subghz_protocol_holtek_decoder:
	.word	subghz_protocol_decoder_holtek_alloc
	.word	subghz_protocol_decoder_holtek_free
	.word	subghz_protocol_decoder_holtek_feed
	.word	subghz_protocol_decoder_holtek_reset
	.word	0
	.word	subghz_protocol_decoder_holtek_get_string
	.word	subghz_protocol_decoder_holtek_serialize
	.word	subghz_protocol_decoder_holtek_deserialize
	.word	subghz_protocol_decoder_holtek_get_hash_data
	.word	0
