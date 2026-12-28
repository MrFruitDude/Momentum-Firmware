@ Main firmware build of lib/subghz/protocols/clemsa.c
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
	.file	"clemsa.c"
	.text
	.section	.text.subghz_protocol_encoder_clemsa_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_clemsa_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_clemsa_stop, %function
subghz_protocol_encoder_clemsa_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_clemsa_stop, .-subghz_protocol_encoder_clemsa_stop
	.section	.text.subghz_protocol_encoder_clemsa_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_clemsa_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_clemsa_yield, %function
subghz_protocol_encoder_clemsa_yield:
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
	.size	subghz_protocol_encoder_clemsa_yield, .-subghz_protocol_encoder_clemsa_yield
	.section	.text.subghz_protocol_decoder_clemsa_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_reset, %function
subghz_protocol_decoder_clemsa_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_clemsa_reset, .-subghz_protocol_decoder_clemsa_reset
	.section	.rodata.subghz_protocol_encoder_clemsa_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Clemsa\000"
	.section	.text.subghz_protocol_encoder_clemsa_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_clemsa_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_clemsa_alloc, %function
subghz_protocol_encoder_clemsa_alloc:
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
	.word	subghz_protocol_clemsa
	.word	.LC0
	.size	subghz_protocol_encoder_clemsa_alloc, .-subghz_protocol_encoder_clemsa_alloc
	.section	.text.subghz_protocol_decoder_clemsa_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_alloc, %function
subghz_protocol_decoder_clemsa_alloc:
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
	.word	subghz_protocol_clemsa
	.word	.LC0
	.size	subghz_protocol_decoder_clemsa_alloc, .-subghz_protocol_decoder_clemsa_alloc
	.section	.text.subghz_protocol_encoder_clemsa_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_clemsa_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_clemsa_free, %function
subghz_protocol_encoder_clemsa_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_clemsa_free, .-subghz_protocol_encoder_clemsa_free
	.section	.text.subghz_protocol_decoder_clemsa_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_free, %function
subghz_protocol_decoder_clemsa_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_clemsa_free, .-subghz_protocol_decoder_clemsa_free
	.section	.text.subghz_protocol_decoder_clemsa_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_deserialize, %function
subghz_protocol_decoder_clemsa_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #18
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_clemsa_deserialize, .-subghz_protocol_decoder_clemsa_deserialize
	.section	.text.subghz_protocol_decoder_clemsa_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_feed, %function
subghz_protocol_decoder_clemsa_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, lr}
	mov	r4, r0
	beq	.L24
	cmp	r3, #2
	beq	.L25
	cbnz	r3, .L23
	cbnz	r1, .L23
	movw	r3, #19634
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #19584
	subhi	r2, r2, #19584
	addls	r2, r2, #51
	subhi	r2, r2, #51
	movw	r3, #3749
	cmp	r2, r3
	bhi	.L23
.L46:
	movs	r3, #1
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r4, pc}
.L24:
	cbz	r1, .L29
	str	r2, [r0, #20]
	movs	r3, #2
.L56:
	str	r3, [r4, #16]
	b	.L23
.L29:
	movs	r3, #0
	b	.L56
.L25:
	cmp	r1, #0
	bne	.L29
	ldr	r3, [r0, #20]
	cmp	r3, #384
	bhi	.L30
	rsb	r1, r3, #384
	adds	r1, r1, #1
	cmp	r1, #149
	bls	.L31
	rsb	r3, r3, #2688
	adds	r3, r3, #7
.L32:
	movw	r0, #19634
	cmp	r2, r0
	itete	ls
	rsbls	r2, r2, #19584
	subhi	r2, r2, #19584
	addls	r2, r2, #51
	subhi	r2, r2, #51
	movw	r0, #3749
	cmp	r2, r0
	bhi	.L29
	cmp	r1, #149
	bhi	.L42
	movs	r1, #0
.L54:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L43:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L46
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L46
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L46
.L30:
	mvn	ip, #384
	add	r1, r3, ip
	cmp	r1, #149
	bhi	.L33
.L31:
	movw	r0, #2694
	cmp	r2, r0
	itte	ls
	rsbls	r0, r2, #2688
	addls	r0, r0, #7
	subwhi	r0, r2, #2695
	cmp	r0, #450
	bcs	.L33
	movs	r1, #0
.L55:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L56
.L33:
	movw	r0, #2694
	cmp	r3, r0
	itte	ls
	rsbls	r3, r3, #2688
	addls	r3, r3, #7
	subwhi	r3, r3, #2695
	cmp	r3, #450
	bcs	.L32
	cmp	r2, #384
	bhi	.L38
	rsb	r2, r2, #384
	adds	r2, r2, #1
	cmp	r2, #149
	bhi	.L29
.L39:
	movs	r1, #1
	b	.L55
.L38:
	mvn	r0, #384
	adds	r0, r2, r0
	cmp	r0, #149
	bhi	.L32
	b	.L39
.L42:
	cmp	r3, #450
	bcs	.L44
	movs	r1, #1
	b	.L54
.L44:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L43
	.size	subghz_protocol_decoder_clemsa_feed, .-subghz_protocol_decoder_clemsa_feed
	.section	.text.subghz_protocol_decoder_clemsa_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_get_hash_data, %function
subghz_protocol_decoder_clemsa_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_clemsa_get_hash_data, .-subghz_protocol_decoder_clemsa_get_hash_data
	.section	.text.subghz_protocol_decoder_clemsa_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_serialize, %function
subghz_protocol_decoder_clemsa_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_clemsa_serialize, .-subghz_protocol_decoder_clemsa_serialize
	.section	.rodata.subghz_protocol_decoder_clemsa_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:%05lX   Btn:%X\015\012  +:   %c"
	.ascii	"%c%c%c%c%c%c%c\015\012  o:   %c%c%c%c%c%c%c%c\015\012"
	.ascii	"  -:   %c%c%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_clemsa_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_get_string, %function
subghz_protocol_decoder_clemsa_get_string:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r2, [r0, #48]
	ldr	r4, .L108
	sub	sp, sp, #148
	ubfx	r3, r2, #2, #16
	lsr	lr, r3, #14
	str	r1, [sp, #140]
	movs	r5, #2
	and	r1, r2, #3
	strb	r1, [r4, #11]
	strh	r5, [r4, #14]	@ movhi
	ubfx	ip, r3, #12, #2
	ubfx	r4, r2, #0, #18
	cmp	lr, #3
	str	r4, [sp, #108]
	ubfx	r7, r3, #10, #2
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	ip, #3
	str	r4, [sp, #112]
	ubfx	r6, r3, #8, #2
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	r7, #3
	str	r4, [sp, #116]
	ubfx	r5, r3, #6, #2
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	r6, #3
	str	r4, [sp, #120]
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	r5, #3
	str	r4, [sp, #124]
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	str	r4, [sp, #128]
	ubfx	r4, r3, #4, #2
	str	r3, [r0, #64]
	cmp	r4, #3
	ubfx	r3, r3, #2, #2
	strb	r1, [r0, #70]
	str	r1, [sp, #104]
	ubfx	r2, r2, #2, #2
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r3, #3
	str	r1, [sp, #132]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r2, #3
	str	r1, [sp, #136]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	lr, #2
	str	r1, [sp, #36]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	ip, #2
	str	r1, [sp, #40]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r7, #2
	str	r1, [sp, #44]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r6, #2
	str	r1, [sp, #48]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r5, #2
	ite	eq
	moveq	r8, #42
	movne	r8, #95
	cmp	r4, #2
	ite	eq
	moveq	r9, #42
	movne	r9, #95
	cmp	r3, #2
	ite	eq
	moveq	r10, #42
	movne	r10, #95
	cmp	r2, #2
	ite	eq
	moveq	fp, #42
	movne	fp, #95
	cmp	lr, #0
	ite	ne
	movne	lr, #95
	moveq	lr, #42
	cmp	ip, #0
	ite	ne
	movne	ip, #95
	moveq	ip, #42
	cmp	r7, #0
	ite	ne
	movne	r7, #95
	moveq	r7, #42
	cmp	r6, #0
	ite	ne
	movne	r6, #95
	moveq	r6, #42
	cmp	r5, #0
	ite	ne
	movne	r5, #95
	moveq	r5, #42
	cmp	r4, #0
	ite	ne
	movne	r4, #95
	moveq	r4, #42
	cmp	r3, #0
	ite	ne
	movne	r3, #95
	moveq	r3, #42
	cmp	r2, #0
	ite	ne
	movne	r2, #95
	moveq	r2, #42
	strd	r3, r2, [sp, #96]
	strd	lr, ip, [sp, #72]
	str	r1, [sp, #52]
	strd	r5, r4, [sp, #88]
	strd	r7, r6, [sp, #80]
	strd	r10, fp, [sp, #64]
	strd	r8, r9, [sp, #56]
	ldr	r3, [sp, #136]
	str	r3, [sp, #32]
	ldr	r3, [sp, #132]
	str	r3, [sp, #28]
	ldr	r3, [sp, #128]
	str	r3, [sp, #24]
	ldr	r3, [sp, #124]
	str	r3, [sp, #20]
	ldr	r3, [sp, #120]
	str	r3, [sp, #16]
	ldr	r3, [sp, #116]
	str	r3, [sp, #12]
	ldr	r3, [sp, #112]
	str	r3, [sp, #8]
	ldr	r3, [sp, #104]
	str	r3, [sp, #4]
	ldr	r3, [sp, #108]
	str	r3, [sp]
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L108+4
	ldr	r0, [sp, #140]
	bl	furi_string_cat_printf
	add	sp, sp, #148
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L109:
	.align	2
.L108:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_clemsa_get_string, .-subghz_protocol_decoder_clemsa_get_string
	.section	.rodata.subghz_protocol_encoder_clemsa_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolClemsa\000"
	.section	.text.subghz_protocol_encoder_clemsa_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_clemsa_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_clemsa_deserialize, %function
subghz_protocol_encoder_clemsa_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #18
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L110
	ldr	r1, .L119
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L112
	ldr	r2, .L119+4
	ldr	r1, .L119+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L110:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L112:
	ldrd	lr, r8, [r4, #32]
	ldr	r6, [r4, #20]
	str	r2, [r4, #16]
	uxtb	r3, r3
	mov	r1, r5
.L113:
	uxtb	r2, r3
	cmp	r2, #1
	add	ip, r6, r1
	add	r7, r1, #4
	bhi	.L115
	tst	lr, #1
	ittee	eq
	movweq	r2, #385
	movweq	r3, #21560
	movwne	r2, #2695
	movwne	r3, #19250
	orr	r3, r3, #1073741824
	orr	r2, r2, #-2147483648
	str	r2, [ip]
	str	r3, [r6, r7]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L110
.L115:
	subs	r3, r3, #1
	rsb	r9, r3, #32
	sub	r0, r3, #32
	lsr	r2, lr, r3
	lsl	r9, r8, r9
	lsr	r0, r8, r0
	orr	r2, r2, r9
	orrs	r2, r2, r0
	lsls	r2, r2, #31
	ittee	pl
	movwpl	r0, #385
	movwpl	r2, #2695
	movwmi	r0, #2695
	movwmi	r2, #385
	orr	r0, r0, #-2147483648
	orr	r2, r2, #1073741824
	str	r0, [ip]
	adds	r1, r1, #8
	str	r2, [r6, r7]
	b	.L113
.L120:
	.align	2
.L119:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_encoder_clemsa_deserialize, .-subghz_protocol_encoder_clemsa_deserialize
	.global	subghz_protocol_clemsa
	.section	.rodata.subghz_protocol_clemsa,"a"
	.align	2
	.type	subghz_protocol_clemsa, %object
	.size	subghz_protocol_clemsa, 20
subghz_protocol_clemsa:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_clemsa_encoder
	.word	subghz_protocol_clemsa_decoder
	.space	4
	.global	subghz_protocol_clemsa_encoder
	.section	.rodata.subghz_protocol_clemsa_encoder,"a"
	.align	2
	.type	subghz_protocol_clemsa_encoder, %object
	.size	subghz_protocol_clemsa_encoder, 20
subghz_protocol_clemsa_encoder:
	.word	subghz_protocol_encoder_clemsa_alloc
	.word	subghz_protocol_encoder_clemsa_free
	.word	subghz_protocol_encoder_clemsa_deserialize
	.word	subghz_protocol_encoder_clemsa_stop
	.word	subghz_protocol_encoder_clemsa_yield
	.global	subghz_protocol_clemsa_decoder
	.section	.rodata.subghz_protocol_clemsa_decoder,"a"
	.align	2
	.type	subghz_protocol_clemsa_decoder, %object
	.size	subghz_protocol_clemsa_decoder, 40
subghz_protocol_clemsa_decoder:
	.word	subghz_protocol_decoder_clemsa_alloc
	.word	subghz_protocol_decoder_clemsa_free
	.word	subghz_protocol_decoder_clemsa_feed
	.word	subghz_protocol_decoder_clemsa_reset
	.word	0
	.word	subghz_protocol_decoder_clemsa_get_string
	.word	subghz_protocol_decoder_clemsa_serialize
	.word	subghz_protocol_decoder_clemsa_deserialize
	.word	subghz_protocol_decoder_clemsa_get_hash_data
	.word	0
