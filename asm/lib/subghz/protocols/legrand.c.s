@ Main firmware build of lib/subghz/protocols/legrand.c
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
	.file	"legrand.c"
	.text
	.section	.text.subghz_protocol_encoder_legrand_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_legrand_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_legrand_stop, %function
subghz_protocol_encoder_legrand_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_legrand_stop, .-subghz_protocol_encoder_legrand_stop
	.section	.text.subghz_protocol_encoder_legrand_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_legrand_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_legrand_yield, %function
subghz_protocol_encoder_legrand_yield:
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
	.size	subghz_protocol_encoder_legrand_yield, .-subghz_protocol_encoder_legrand_yield
	.section	.text.subghz_protocol_decoder_legrand_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_reset, %function
subghz_protocol_decoder_legrand_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	str	r3, [r0, #92]
	bx	lr
	.size	subghz_protocol_decoder_legrand_reset, .-subghz_protocol_decoder_legrand_reset
	.section	.rodata.subghz_protocol_encoder_legrand_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Legrand\000"
	.section	.text.subghz_protocol_encoder_legrand_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_legrand_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_legrand_alloc, %function
subghz_protocol_encoder_legrand_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #80
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	movs	r3, #37
	mov	r4, r0
	str	r3, [r0, #16]
	movs	r0, #148
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_legrand
	.word	.LC0
	.size	subghz_protocol_encoder_legrand_alloc, .-subghz_protocol_encoder_legrand_alloc
	.section	.text.subghz_protocol_decoder_legrand_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_alloc, %function
subghz_protocol_decoder_legrand_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_legrand
	.word	.LC0
	.size	subghz_protocol_decoder_legrand_alloc, .-subghz_protocol_decoder_legrand_alloc
	.section	.text.subghz_protocol_encoder_legrand_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_legrand_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_legrand_free, %function
subghz_protocol_encoder_legrand_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_legrand_free, .-subghz_protocol_encoder_legrand_free
	.section	.text.subghz_protocol_decoder_legrand_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_free, %function
subghz_protocol_decoder_legrand_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_legrand_free, .-subghz_protocol_decoder_legrand_free
	.section	.text.subghz_protocol_decoder_legrand_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_feed, %function
subghz_protocol_decoder_legrand_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	mov	r5, r0
	mov	r4, r2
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
	movw	r3, #5999
	cmp	r4, r3
	itete	ls
	rsbls	r4, r4, #5984
	subhi	r4, r4, #5984
	addls	r4, r4, #16
	subhi	r4, r4, #16
	cmp	r4, #1200
	bcs	.L22
	movs	r3, #1
	str	r3, [r0, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
	str	r3, [r0, #88]
.L22:
	pop	{r3, r4, r5, pc}
.L27:
	cmp	r1, #0
	beq	.L39
	cmp	r4, #374
	bhi	.L32
	rsb	r3, r4, #374
	adds	r3, r3, #1
	cmp	r3, #149
	bhi	.L34
.L33:
	movs	r1, #0
	add	r0, r5, #16
	bl	subghz_protocol_blocks_add_bit
	ldr	r3, [r5, #88]
	add	r3, r3, r4, lsl #2
	str	r3, [r5, #88]
.L36:
	rsb	r3, r4, #1120
	adds	r3, r3, #5
.L38:
	cmp	r3, #450
	bcs	.L34
	movs	r1, #1
	add	r0, r5, #16
	bl	subghz_protocol_blocks_add_bit
	ldr	r3, [r5, #88]
	movs	r2, #3
	udiv	r2, r4, r2
	add	r3, r3, r2, lsl #2
	str	r3, [r5, #88]
.L34:
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L39
.L56:
	movs	r3, #2
.L82:
	str	r3, [r5, #16]
	b	.L22
.L32:
	mvn	r1, #374
	adds	r3, r4, r1
	cmp	r3, #149
	bls	.L33
	movw	r3, #1124
	cmp	r4, r3
	bls	.L36
	subw	r3, r4, #1125
	b	.L38
.L26:
	cmp	r1, #0
	bne	.L39
	ldr	r3, [r0, #88]
	str	r4, [r0, #20]
	add	r3, r3, r4
	str	r3, [r0, #88]
	movs	r3, #3
	b	.L82
.L24:
	cmp	r1, #0
	beq	.L39
	ldr	r3, [r0, #20]
	movw	r2, #1124
	cmp	r3, r2
	bhi	.L40
	rsb	r1, r3, #1120
	adds	r1, r1, #5
	cmp	r1, #450
	bcc	.L41
	cmp	r3, #374
	bhi	.L44
	rsb	r3, r3, #374
	adds	r3, r3, #1
.L84:
	cmp	r3, #149
	bhi	.L39
	cmp	r4, r2
.L75:
	bhi	.L45
	rsb	r3, r4, #1120
	adds	r3, r3, #5
.L77:
	cmp	r3, #450
	bcs	.L39
.L47:
	movs	r1, #1
	add	r0, r5, #16
	bl	subghz_protocol_blocks_add_bit
.L46:
	ldr	r3, [r5, #88]
	add	r4, r4, r3
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	str	r4, [r5, #88]
	cmp	r3, #17
	bls	.L56
	ldr	r0, [r5, #92]
	ldrd	r1, r2, [r5, #24]
	cbz	r0, .L58
	cmp	r2, #0
	it	eq
	cmpeq	r0, r1
	bne	.L58
	lsls	r0, r3, #2
	strh	r3, [r5, #68]	@ movhi
	ldr	r3, [r5, #4]
	udiv	r4, r4, r0
	strd	r1, r2, [r5, #48]
	str	r4, [r5, #88]
	cbz	r3, .L58
	ldr	r1, [r5, #8]
	mov	r0, r5
	blx	r3
.L58:
	ldr	r3, [r5, #24]
	str	r3, [r5, #92]
	b	.L39
.L40:
	subw	r2, r3, #1125
	cmp	r2, #450
	bcc	.L41
.L39:
	movs	r3, #0
	b	.L82
.L45:
	subw	r3, r4, #1125
	b	.L77
.L41:
	cmp	r4, #374
	itete	ls
	rsbls	r2, r4, #374
	mvnhi	r2, #374
	addls	r2, r2, #1
	addhi	r2, r4, r2
	cmp	r2, #149
	bls	.L49
	mvn	ip, #374
	add	r3, r3, ip
	cmp	r3, #149
	bhi	.L39
	movw	r3, #1124
	cmp	r4, r3
	b	.L75
.L49:
	movs	r1, #0
	add	r0, r5, #16
	bl	subghz_protocol_blocks_add_bit
	ldr	r3, [r5, #20]
	cmp	r3, #374
	bhi	.L53
	rsb	r3, r3, #374
	adds	r3, r3, #1
.L87:
	cmp	r3, #149
	bhi	.L46
	movw	r3, #1124
	cmp	r4, r3
	itte	ls
	rsbls	r3, r4, #1120
	addls	r3, r3, #5
	subwhi	r3, r4, #1125
	cmp	r3, #450
	bcs	.L46
	b	.L47
.L53:
	mvn	r0, #374
	add	r3, r3, r0
	b	.L87
.L44:
	mvn	r1, #374
	add	r3, r3, r1
	b	.L84
	.size	subghz_protocol_decoder_legrand_feed, .-subghz_protocol_decoder_legrand_feed
	.section	.text.subghz_protocol_decoder_legrand_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_get_hash_data, %function
subghz_protocol_decoder_legrand_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_legrand_get_hash_data, .-subghz_protocol_decoder_legrand_get_hash_data
	.section	.rodata.subghz_protocol_decoder_legrand_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:0x%05lX\015\012Te:%luus\015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_legrand_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_get_string, %function
subghz_protocol_decoder_legrand_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r2, r0
	mov	r0, r1
	ldr	r3, [r2, #88]
	str	r3, [sp, #4]
	ldr	r3, [r2, #48]
	ldr	r1, .L91
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r2, #68]
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L92:
	.align	2
.L91:
	.word	.LC1
	.size	subghz_protocol_decoder_legrand_get_string, .-subghz_protocol_decoder_legrand_get_string
	.section	.rodata.subghz_protocol_encoder_legrand_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Rewind error\000"
.LC3:
	.ascii	"SubGhzProtocolLegrand\000"
.LC4:
	.ascii	"TE\000"
.LC5:
	.ascii	"Missing TE\000"
.LC6:
	.ascii	"Repeat\000"
.LC7:
	.ascii	"Invalid data bit count\000"
	.section	.text.subghz_protocol_encoder_legrand_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_legrand_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_legrand_deserialize, %function
subghz_protocol_encoder_legrand_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #18
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L93
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L95
	ldr	r2, .L102
	ldr	r1, .L102+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L93:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L95:
	ldr	r1, .L102+8
	movs	r3, #1
	add	r2, r4, #72
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L96
	ldr	r2, .L102+12
	ldr	r1, .L102+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #8
	b	.L93
.L96:
	ldr	r1, .L102+16
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	lsls	r2, r3, #1
	adds	r2, r2, #1
	cmp	r2, r1
	beq	.L97
	ldr	r2, .L102+20
	ldr	r1, .L102+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L93
.L97:
	ldr	r0, [r4, #72]
	ldr	r6, [r4, #20]
	lsls	r2, r0, #4
	bic	r2, r2, #-1073741824
	orr	r2, r2, #1073741824
	add	r7, r0, r0, lsl #1
	uxtb	r3, r3
	str	r2, [r6], #4
	bic	r7, r7, #-1073741824
	subs	r3, r3, #1
	bic	r0, r0, #-1073741824
.L98:
	adds	r2, r3, #1
	bne	.L100
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L93
.L100:
	ldrd	r2, r9, [r4, #32]
	rsb	r8, r3, #32
	sub	ip, r3, #32
	lsrs	r2, r2, r3
	lsl	r8, r9, r8
	orr	r2, r2, r8
	lsr	ip, r9, ip
	orr	r2, r2, ip
	lsls	r2, r2, #31
	add	lr, r6, #4
	mov	r1, r0
	itte	pl
	movpl	r2, r0
	movpl	r1, r7
	movmi	r2, r7
	orr	r1, r1, #1073741824
	orr	r2, r2, #-2147483648
	str	r1, [r6], #8
	subs	r3, r3, #1
	str	r2, [lr]
	b	.L98
.L103:
	.align	2
.L102:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	subghz_protocol_encoder_legrand_deserialize, .-subghz_protocol_encoder_legrand_deserialize
	.section	.text.subghz_protocol_decoder_legrand_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_deserialize, %function
subghz_protocol_decoder_legrand_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #18
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L104
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L106
	ldr	r2, .L107
	ldr	r1, .L107+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L104:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L106:
	ldr	r1, .L107+8
	movs	r3, #1
	add	r2, r6, #88
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	bne	.L104
	ldr	r2, .L107+12
	ldr	r1, .L107+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
	b	.L104
.L108:
	.align	2
.L107:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	subghz_protocol_decoder_legrand_deserialize, .-subghz_protocol_decoder_legrand_deserialize
	.section	.rodata.subghz_protocol_decoder_legrand_serialize.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Unable to add TE\000"
	.section	.text.subghz_protocol_decoder_legrand_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_serialize, %function
subghz_protocol_decoder_legrand_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	cbnz	r0, .L109
	ldr	r1, .L111
	movs	r3, #1
	add	r2, r5, #88
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L109
	ldr	r2, .L111+4
	ldr	r1, .L111+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
.L109:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L112:
	.align	2
.L111:
	.word	.LC4
	.word	.LC8
	.word	.LC3
	.size	subghz_protocol_decoder_legrand_serialize, .-subghz_protocol_decoder_legrand_serialize
	.global	subghz_protocol_legrand
	.section	.rodata.subghz_protocol_legrand,"a"
	.align	2
	.type	subghz_protocol_legrand, %object
	.size	subghz_protocol_legrand, 20
subghz_protocol_legrand:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_legrand_encoder
	.word	subghz_protocol_legrand_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_legrand_encoder
	.section	.rodata.subghz_protocol_legrand_encoder,"a"
	.align	2
	.type	subghz_protocol_legrand_encoder, %object
	.size	subghz_protocol_legrand_encoder, 20
subghz_protocol_legrand_encoder:
	.word	subghz_protocol_encoder_legrand_alloc
	.word	subghz_protocol_encoder_legrand_free
	.word	subghz_protocol_encoder_legrand_deserialize
	.word	subghz_protocol_encoder_legrand_stop
	.word	subghz_protocol_encoder_legrand_yield
	.global	subghz_protocol_legrand_decoder
	.section	.rodata.subghz_protocol_legrand_decoder,"a"
	.align	2
	.type	subghz_protocol_legrand_decoder, %object
	.size	subghz_protocol_legrand_decoder, 40
subghz_protocol_legrand_decoder:
	.word	subghz_protocol_decoder_legrand_alloc
	.word	subghz_protocol_decoder_legrand_free
	.word	subghz_protocol_decoder_legrand_feed
	.word	subghz_protocol_decoder_legrand_reset
	.word	0
	.word	subghz_protocol_decoder_legrand_get_string
	.word	subghz_protocol_decoder_legrand_serialize
	.word	subghz_protocol_decoder_legrand_deserialize
	.word	subghz_protocol_decoder_legrand_get_hash_data
	.word	0
