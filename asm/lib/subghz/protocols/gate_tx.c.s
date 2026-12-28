@ Main firmware build of lib/subghz/protocols/gate_tx.c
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
	.file	"gate_tx.c"
	.text
	.section	.text.subghz_protocol_encoder_gate_tx_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gate_tx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gate_tx_stop, %function
subghz_protocol_encoder_gate_tx_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_gate_tx_stop, .-subghz_protocol_encoder_gate_tx_stop
	.section	.text.subghz_protocol_encoder_gate_tx_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gate_tx_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gate_tx_yield, %function
subghz_protocol_encoder_gate_tx_yield:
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
	.size	subghz_protocol_encoder_gate_tx_yield, .-subghz_protocol_encoder_gate_tx_yield
	.section	.text.subghz_protocol_decoder_gate_tx_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_reset, %function
subghz_protocol_decoder_gate_tx_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_gate_tx_reset, .-subghz_protocol_decoder_gate_tx_reset
	.section	.rodata.subghz_protocol_encoder_gate_tx_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"GateTX\000"
	.section	.text.subghz_protocol_encoder_gate_tx_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gate_tx_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gate_tx_alloc, %function
subghz_protocol_encoder_gate_tx_alloc:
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
	.word	subghz_protocol_gate_tx
	.word	.LC0
	.size	subghz_protocol_encoder_gate_tx_alloc, .-subghz_protocol_encoder_gate_tx_alloc
	.section	.text.subghz_protocol_decoder_gate_tx_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_alloc, %function
subghz_protocol_decoder_gate_tx_alloc:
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
	.word	subghz_protocol_gate_tx
	.word	.LC0
	.size	subghz_protocol_decoder_gate_tx_alloc, .-subghz_protocol_decoder_gate_tx_alloc
	.section	.text.subghz_protocol_encoder_gate_tx_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gate_tx_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gate_tx_free, %function
subghz_protocol_encoder_gate_tx_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_gate_tx_free, .-subghz_protocol_encoder_gate_tx_free
	.section	.text.subghz_protocol_decoder_gate_tx_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_free, %function
subghz_protocol_decoder_gate_tx_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_gate_tx_free, .-subghz_protocol_decoder_gate_tx_free
	.section	.text.subghz_protocol_decoder_gate_tx_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_deserialize, %function
subghz_protocol_decoder_gate_tx_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #24
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_gate_tx_deserialize, .-subghz_protocol_decoder_gate_tx_deserialize
	.section	.text.subghz_protocol_decoder_gate_tx_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_feed, %function
subghz_protocol_decoder_gate_tx_feed:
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
	movw	r3, #16449
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #16384
	subhi	r2, r2, #16384
	addls	r2, r2, #66
	subhi	r2, r2, #66
	movw	r3, #4699
	cmp	r2, r3
	bhi	.L23
	movs	r3, #1
.L64:
	str	r3, [r4, #16]
	b	.L23
.L28:
	cmp	r1, #0
	beq	.L32
	cmp	r2, #700
	ite	cc
	rsbcc	r2, r2, #700
	subcs	r2, r2, #700
	cmp	r2, #300
	bcs	.L32
	movs	r3, #2
	str	r3, [r4, #16]
.L37:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r4, pc}
.L27:
	cmp	r1, #0
	bne	.L23
	cmp	r2, #3600
	bcc	.L35
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #24
	bne	.L37
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L37
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L37
.L35:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L64
.L25:
	cbz	r1, .L32
	ldr	r3, [r4, #20]
	cmp	r3, #350
	bcs	.L39
	rsb	r3, r3, #350
	cmp	r3, #99
	bls	.L40
.L32:
	movs	r3, #0
	b	.L64
.L39:
	sub	r1, r3, #350
	cmp	r1, #99
	bhi	.L41
	cmp	r2, #700
	bcs	.L42
	rsb	r1, r2, #700
	cmp	r1, #300
	bcs	.L44
.L43:
	movs	r1, #0
.L63:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L64
.L40:
	cmp	r2, #700
	bcs	.L42
	rsb	r2, r2, #700
.L61:
	cmp	r2, #300
	bcs	.L32
	b	.L43
.L42:
	sub	r2, r2, #700
	b	.L61
.L41:
	cmp	r3, #700
	bcs	.L46
.L44:
	rsb	r3, r3, #700
.L47:
	cmp	r3, #300
	bcs	.L32
	cmp	r2, #350
	ite	cc
	rsbcc	r2, r2, #350
	subcs	r2, r2, #350
	cmp	r2, #99
	bhi	.L32
	movs	r1, #1
	b	.L63
.L46:
	sub	r3, r3, #700
	b	.L47
	.size	subghz_protocol_decoder_gate_tx_feed, .-subghz_protocol_decoder_gate_tx_feed
	.section	.text.subghz_protocol_decoder_gate_tx_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_get_hash_data, %function
subghz_protocol_decoder_gate_tx_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_gate_tx_get_hash_data, .-subghz_protocol_decoder_gate_tx_get_hash_data
	.section	.text.subghz_protocol_decoder_gate_tx_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_serialize, %function
subghz_protocol_decoder_gate_tx_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_gate_tx_serialize, .-subghz_protocol_decoder_gate_tx_serialize
	.section	.rodata.subghz_protocol_decoder_gate_tx_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:%06lX\015\012Sn:%05lX  Btn:%X\015"
	.ascii	"\012\000"
	.section	.text.subghz_protocol_decoder_gate_tx_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_get_string, %function
subghz_protocol_decoder_gate_tx_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	sub	sp, sp, #20
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, [r0, #48]
	bl	subghz_protocol_blocks_reverse_key
	lsls	r2, r0, #12
	ubfx	r3, r0, #20, #4
	and	r2, r2, #1044480
	orrs	r2, r2, r3
	lsrs	r3, r0, #4
	ldr	r1, .L68
	and	r3, r3, #4080
	orrs	r2, r2, r3
	ubfx	r3, r0, #16, #4
	movs	r0, #4
	str	r2, [r4, #64]
	strb	r3, [r4, #70]
	strb	r3, [r1, #11]
	strh	r0, [r1, #14]	@ movhi
	strd	r2, r3, [sp, #4]
	ldr	r3, [r4, #48]
	ldr	r1, .L68+4
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L69:
	.align	2
.L68:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_gate_tx_get_string, .-subghz_protocol_decoder_gate_tx_get_string
	.section	.rodata.subghz_protocol_encoder_gate_tx_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolGateTx\000"
	.section	.text.subghz_protocol_encoder_gate_tx_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gate_tx_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gate_tx_deserialize, %function
subghz_protocol_encoder_gate_tx_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #24
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	add	r0, r0, r2
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L70
	ldr	r1, .L78
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L72
	ldr	r2, .L78+4
	ldr	r1, .L78+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L70:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L72:
	ldr	r2, [r4, #20]
	str	r1, [r4, #16]
	ldr	r0, .L78+12
	ldr	r1, .L78+16
	uxtb	r3, r3
	strd	r0, r1, [r2]
	adds	r2, r2, #8
.L77:
	subs	r3, r3, #1
	bcs	.L75
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L70
.L75:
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
	movpl	r0, #350
	movpl	r1, #700
	movmi	r0, #700
	movmi	r1, #350
	orr	r0, r0, #1073741824
	orr	r1, r1, #-2147483648
	str	r0, [r2], #8
	str	r1, [ip]
	b	.L77
.L79:
	.align	2
.L78:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	1073758974
	.word	-2147482948
	.size	subghz_protocol_encoder_gate_tx_deserialize, .-subghz_protocol_encoder_gate_tx_deserialize
	.global	subghz_protocol_gate_tx
	.section	.rodata.subghz_protocol_gate_tx,"a"
	.align	2
	.type	subghz_protocol_gate_tx, %object
	.size	subghz_protocol_gate_tx, 20
subghz_protocol_gate_tx:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_gate_tx_encoder
	.word	subghz_protocol_gate_tx_decoder
	.space	4
	.global	subghz_protocol_gate_tx_encoder
	.section	.rodata.subghz_protocol_gate_tx_encoder,"a"
	.align	2
	.type	subghz_protocol_gate_tx_encoder, %object
	.size	subghz_protocol_gate_tx_encoder, 20
subghz_protocol_gate_tx_encoder:
	.word	subghz_protocol_encoder_gate_tx_alloc
	.word	subghz_protocol_encoder_gate_tx_free
	.word	subghz_protocol_encoder_gate_tx_deserialize
	.word	subghz_protocol_encoder_gate_tx_stop
	.word	subghz_protocol_encoder_gate_tx_yield
	.global	subghz_protocol_gate_tx_decoder
	.section	.rodata.subghz_protocol_gate_tx_decoder,"a"
	.align	2
	.type	subghz_protocol_gate_tx_decoder, %object
	.size	subghz_protocol_gate_tx_decoder, 40
subghz_protocol_gate_tx_decoder:
	.word	subghz_protocol_decoder_gate_tx_alloc
	.word	subghz_protocol_decoder_gate_tx_free
	.word	subghz_protocol_decoder_gate_tx_feed
	.word	subghz_protocol_decoder_gate_tx_reset
	.word	0
	.word	subghz_protocol_decoder_gate_tx_get_string
	.word	subghz_protocol_decoder_gate_tx_serialize
	.word	subghz_protocol_decoder_gate_tx_deserialize
	.word	subghz_protocol_decoder_gate_tx_get_hash_data
	.word	0
