@ Main firmware build of lib/subghz/protocols/elplast.c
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
	.file	"elplast.c"
	.text
	.section	.text.subghz_protocol_encoder_elplast_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_elplast_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_elplast_stop, %function
subghz_protocol_encoder_elplast_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_elplast_stop, .-subghz_protocol_encoder_elplast_stop
	.section	.text.subghz_protocol_encoder_elplast_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_elplast_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_elplast_yield, %function
subghz_protocol_encoder_elplast_yield:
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
	.size	subghz_protocol_encoder_elplast_yield, .-subghz_protocol_encoder_elplast_yield
	.section	.text.subghz_protocol_decoder_elplast_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_reset, %function
subghz_protocol_decoder_elplast_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_elplast_reset, .-subghz_protocol_decoder_elplast_reset
	.section	.rodata.subghz_protocol_encoder_elplast_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Elplast\000"
	.section	.text.subghz_protocol_encoder_elplast_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_elplast_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_elplast_alloc, %function
subghz_protocol_encoder_elplast_alloc:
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
	movs	r3, #64
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #256
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_elplast
	.word	.LC0
	.size	subghz_protocol_encoder_elplast_alloc, .-subghz_protocol_encoder_elplast_alloc
	.section	.text.subghz_protocol_decoder_elplast_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_alloc, %function
subghz_protocol_decoder_elplast_alloc:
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
	.word	subghz_protocol_elplast
	.word	.LC0
	.size	subghz_protocol_decoder_elplast_alloc, .-subghz_protocol_decoder_elplast_alloc
	.section	.text.subghz_protocol_encoder_elplast_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_elplast_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_elplast_free, %function
subghz_protocol_encoder_elplast_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_elplast_free, .-subghz_protocol_encoder_elplast_free
	.section	.text.subghz_protocol_decoder_elplast_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_free, %function
subghz_protocol_decoder_elplast_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_elplast_free, .-subghz_protocol_decoder_elplast_free
	.section	.text.subghz_protocol_decoder_elplast_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_deserialize, %function
subghz_protocol_decoder_elplast_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #18
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_elplast_deserialize, .-subghz_protocol_decoder_elplast_deserialize
	.section	.text.subghz_protocol_decoder_elplast_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_feed, %function
subghz_protocol_decoder_elplast_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L24
	cmp	r3, #2
	beq	.L25
	cbnz	r3, .L23
	cbnz	r1, .L23
	ldr	r2, [sp, #4]
	movw	r3, #12399
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #12352
	subhi	r3, r3, #12352
	addls	r3, r3, #48
	subhi	r3, r3, #48
	cmp	r3, #2080
	bcs	.L23
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L57:
	movs	r3, #1
	b	.L55
.L24:
	cbz	r1, .L29
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L55:
	str	r3, [r4, #16]
.L23:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L29:
	movs	r3, #0
	b	.L55
.L25:
	cmp	r1, #0
	bne	.L29
	ldr	r3, [r0, #20]
	movw	r2, #1549
	cmp	r3, r2
	bhi	.L30
	rsb	r2, r3, #1544
	adds	r2, r2, #6
	cmp	r2, #159
	bls	.L31
.L32:
	cmp	r3, #229
	ite	ls
	rsbls	r3, r3, #230
	subhi	r3, r3, #230
	cmp	r3, #159
	bhi	.L33
	ldr	r1, [sp, #4]
	movw	r3, #1549
	cmp	r1, r3
	ldr	r3, [sp, #4]
	itte	ls
	rsbls	r3, r3, #1544
	addls	r3, r3, #6
	subwhi	r3, r3, #1550
	cmp	r3, #159
	bhi	.L33
	movs	r1, #0
	b	.L56
.L30:
	subw	r2, r3, #1550
	cmp	r2, #159
	bhi	.L33
.L31:
	ldr	r1, [sp, #4]
	cmp	r1, #229
	ldr	r1, [sp, #4]
	ite	ls
	rsbls	r1, r1, #230
	subhi	r1, r1, #230
	cmp	r1, #159
	bhi	.L32
	movs	r1, #1
.L56:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L57
.L33:
	ldr	r1, [sp, #4]
	movw	r3, #12399
	cmp	r1, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #12352
	subhi	r3, r3, #12352
	addls	r3, r3, #48
	subhi	r3, r3, #48
	cmp	r3, #2080
	bcs	.L29
	cmp	r2, #159
	bhi	.L42
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L42:
	ldr	r3, [r4, #20]
	cmp	r3, #229
	ite	ls
	rsbls	r3, r3, #230
	subhi	r3, r3, #230
	cmp	r3, #159
	bhi	.L45
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L45:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L47
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L47
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L47:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L55
	.size	subghz_protocol_decoder_elplast_feed, .-subghz_protocol_decoder_elplast_feed
	.section	.text.subghz_protocol_decoder_elplast_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_get_hash_data, %function
subghz_protocol_decoder_elplast_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_elplast_get_hash_data, .-subghz_protocol_decoder_elplast_get_hash_data
	.section	.text.subghz_protocol_decoder_elplast_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_serialize, %function
subghz_protocol_decoder_elplast_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_elplast_serialize, .-subghz_protocol_decoder_elplast_serialize
	.section	.rodata.subghz_protocol_decoder_elplast_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %db\015\012Key: 0x%05lX\015\012Yek: 0x%05lX\000"
	.section	.text.subghz_protocol_decoder_elplast_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_get_string, %function
subghz_protocol_decoder_elplast_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	mov	r5, r1
	ldrd	r0, [r0, #48]
	bl	subghz_protocol_blocks_reverse_key
	str	r0, [sp, #4]
	ldr	r3, [r4, #48]
	ldr	r1, .L61
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L62:
	.align	2
.L61:
	.word	.LC1
	.size	subghz_protocol_decoder_elplast_get_string, .-subghz_protocol_decoder_elplast_get_string
	.section	.rodata.subghz_protocol_encoder_elplast_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_elplast_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_elplast_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_elplast_deserialize, %function
subghz_protocol_encoder_elplast_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #18
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L63
	movs	r3, #1
	add	r2, r4, #8
	ldr	r1, .L73
	ldr	fp, .L73+4
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrb	r0, [r4, #52]	@ zero_extendqisi2
	mov	r2, r5
	mov	r3, r0
.L65:
	cbnz	r3, .L69
	lsls	r0, r0, #1
	movs	r3, #1
	str	r0, [r4, #16]
	strb	r3, [r4, #4]
.L63:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L66:
	cmp	r3, #1
	beq	.L71
	movs	r1, #230
	movw	r3, #1550
.L68:
	orr	r3, r3, #1073741824
	orr	r1, r1, #-2147483648
	str	r1, [r9]
	str	r3, [r7, r8]
	mov	r3, r6
.L69:
	ldrd	r1, r10, [r4, #32]
	subs	r6, r3, #1
	rsb	lr, r3, #33
	sub	ip, r3, #33
	lsrs	r1, r1, r6
	lsl	lr, r10, lr
	orr	r1, r1, lr
	lsr	ip, r10, ip
	ldr	r7, [r4, #20]
	orr	r1, r1, ip
	tst	r1, #1
	add	r9, r7, r2
	add	r8, r2, #4
	uxtb	r3, r3
	add	r2, r2, #8
	beq	.L66
	cmp	r3, #1
	beq	.L70
	movw	r1, #1550
	movs	r3, #230
	b	.L68
.L70:
	movw	r3, #1550
.L67:
	orr	r3, r3, #-2147483648
	str	r3, [r9]
	str	fp, [r7, r8]
	mov	r3, r6
	b	.L65
.L71:
	movs	r3, #230
	b	.L67
.L74:
	.align	2
.L73:
	.word	.LC2
	.word	1073754224
	.size	subghz_protocol_encoder_elplast_deserialize, .-subghz_protocol_encoder_elplast_deserialize
	.global	subghz_protocol_elplast
	.section	.rodata.subghz_protocol_elplast,"a"
	.align	2
	.type	subghz_protocol_elplast, %object
	.size	subghz_protocol_elplast, 20
subghz_protocol_elplast:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_elplast_encoder
	.word	subghz_protocol_elplast_decoder
	.space	4
	.global	subghz_protocol_elplast_encoder
	.section	.rodata.subghz_protocol_elplast_encoder,"a"
	.align	2
	.type	subghz_protocol_elplast_encoder, %object
	.size	subghz_protocol_elplast_encoder, 20
subghz_protocol_elplast_encoder:
	.word	subghz_protocol_encoder_elplast_alloc
	.word	subghz_protocol_encoder_elplast_free
	.word	subghz_protocol_encoder_elplast_deserialize
	.word	subghz_protocol_encoder_elplast_stop
	.word	subghz_protocol_encoder_elplast_yield
	.global	subghz_protocol_elplast_decoder
	.section	.rodata.subghz_protocol_elplast_decoder,"a"
	.align	2
	.type	subghz_protocol_elplast_decoder, %object
	.size	subghz_protocol_elplast_decoder, 40
subghz_protocol_elplast_decoder:
	.word	subghz_protocol_decoder_elplast_alloc
	.word	subghz_protocol_decoder_elplast_free
	.word	subghz_protocol_decoder_elplast_feed
	.word	subghz_protocol_decoder_elplast_reset
	.word	0
	.word	subghz_protocol_decoder_elplast_get_string
	.word	subghz_protocol_decoder_elplast_serialize
	.word	subghz_protocol_decoder_elplast_deserialize
	.word	subghz_protocol_decoder_elplast_get_hash_data
	.word	0
