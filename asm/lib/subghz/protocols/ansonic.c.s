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
	.section	.text.subghz_protocol_encoder_ansonic_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ansonic_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ansonic_stop, %function
subghz_protocol_encoder_ansonic_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_ansonic_stop, .-subghz_protocol_encoder_ansonic_stop
	.section	.text.subghz_protocol_encoder_ansonic_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ansonic_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ansonic_yield, %function
subghz_protocol_encoder_ansonic_yield:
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
	.size	subghz_protocol_encoder_ansonic_yield, .-subghz_protocol_encoder_ansonic_yield
	.section	.text.subghz_protocol_decoder_ansonic_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ansonic_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ansonic_reset, %function
subghz_protocol_decoder_ansonic_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_ansonic_reset, .-subghz_protocol_decoder_ansonic_reset
	.section	.rodata.subghz_protocol_encoder_ansonic_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Ansonic\000"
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
	.word	subghz_protocol_ansonic
	.word	.LC0
	.size	subghz_protocol_encoder_ansonic_alloc, .-subghz_protocol_encoder_ansonic_alloc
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
	.word	subghz_protocol_ansonic
	.word	.LC0
	.size	subghz_protocol_decoder_ansonic_alloc, .-subghz_protocol_decoder_ansonic_alloc
	.section	.text.subghz_protocol_encoder_ansonic_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_ansonic_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_ansonic_free, %function
subghz_protocol_encoder_ansonic_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_ansonic_free, .-subghz_protocol_encoder_ansonic_free
	.section	.text.subghz_protocol_decoder_ansonic_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ansonic_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ansonic_free, %function
subghz_protocol_decoder_ansonic_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_ansonic_free, .-subghz_protocol_decoder_ansonic_free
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
	movw	r3, #19424
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #19328
	subhi	r2, r2, #19328
	addls	r2, r2, #97
	subhi	r2, r2, #97
	movw	r3, #4199
	cmp	r2, r3
	bhi	.L23
	movs	r3, #1
.L63:
	str	r3, [r4, #16]
	b	.L23
.L28:
	cbz	r1, .L23
	movw	r3, #554
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #552
	addls	r2, r2, #3
	subwhi	r2, r2, #555
	cmp	r2, #119
	bhi	.L36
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
	cbnz	r1, .L36
	movw	r3, #2219
	cmp	r2, r3
	bls	.L37
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #11
	bls	.L23
	str	r1, [r4, #64]
	strb	r1, [r4, #70]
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
.L37:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L63
.L25:
	cbz	r1, .L36
	ldr	r3, [r4, #20]
	movw	r1, #554
	cmp	r3, r1
	bhi	.L38
	rsb	r3, r3, #552
	adds	r3, r3, #3
	cmp	r3, #119
	bls	.L39
.L36:
	movs	r3, #0
	b	.L63
.L38:
	subw	r1, r3, #555
	cmp	r1, #119
	movw	r1, #1110
	bhi	.L40
	cmp	r2, r1
.L64:
	bhi	.L41
	rsb	r2, r2, #1104
	adds	r2, r2, #7
.L59:
	cmp	r2, #119
	bhi	.L36
	movs	r1, #1
.L62:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L63
.L39:
	movw	r3, #1110
	cmp	r2, r3
	b	.L64
.L41:
	subw	r2, r2, #1111
	b	.L59
.L40:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1104
	addls	r3, r3, #7
	subwhi	r3, r3, #1111
	cmp	r3, #119
	bhi	.L36
	movw	r3, #554
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #552
	addls	r2, r2, #3
	subwhi	r2, r2, #555
	cmp	r2, #119
	bhi	.L36
	movs	r1, #0
	b	.L62
	.size	subghz_protocol_decoder_ansonic_feed, .-subghz_protocol_decoder_ansonic_feed
	.section	.text.subghz_protocol_decoder_ansonic_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ansonic_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ansonic_get_hash_data, %function
subghz_protocol_decoder_ansonic_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_ansonic_get_hash_data, .-subghz_protocol_decoder_ansonic_get_hash_data
	.section	.text.subghz_protocol_decoder_ansonic_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ansonic_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ansonic_serialize, %function
subghz_protocol_decoder_ansonic_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_ansonic_serialize, .-subghz_protocol_decoder_ansonic_serialize
	.section	.rodata.subghz_protocol_decoder_ansonic_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:%03lX\015\012Btn:%X\015\012DIP:"
	.ascii	"%c%c%c%c%c%c%c%c%c%c\015\012\000"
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
	mov	r2, r0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r2, #48]
	ldr	r4, .L86
	movs	r5, #2
	tst	r3, #2048
	strh	r5, [r4, #14]	@ movhi
	ite	ne
	movne	r5, #49
	moveq	r5, #48
	tst	r3, #1024
	ite	ne
	movne	r6, #49
	moveq	r6, #48
	tst	r3, #512
	ite	ne
	movne	r7, #49
	moveq	r7, #48
	tst	r3, #256
	ite	ne
	movne	ip, #49
	moveq	ip, #48
	tst	r3, #128
	ite	ne
	movne	lr, #49
	moveq	lr, #48
	tst	r3, #64
	ite	ne
	movne	r8, #49
	moveq	r8, #48
	mov	r0, r1
	tst	r3, #32
	ubfx	r1, r3, #0, #12
	str	r1, [r2, #72]
	it	ne
	movne	r9, #49
	ubfx	r1, r3, #1, #2
	it	eq
	moveq	r9, #48
	tst	r3, #16
	strb	r1, [r4, #11]
	ite	ne
	movne	r10, #49
	moveq	r10, #48
	and	r4, r3, #1
	tst	r3, #8
	sub	sp, sp, #52
	ite	ne
	movne	fp, #49
	moveq	fp, #48
	adds	r4, r4, #48
	strb	r1, [r2, #70]
	strd	r3, r1, [sp]
	strd	r4, fp, [sp, #40]
	strd	r9, r10, [sp, #32]
	strd	lr, r8, [sp, #24]
	strd	r7, ip, [sp, #16]
	strd	r5, r6, [sp, #8]
	ldr	r1, .L86+4
	ldrh	r3, [r2, #68]
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L87:
	.align	2
.L86:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_ansonic_get_string, .-subghz_protocol_decoder_ansonic_get_string
	.section	.rodata.subghz_protocol_encoder_ansonic_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Deserialize error\000"
.LC3:
	.ascii	"SubGhzProtocolAnsonic\000"
.LC4:
	.ascii	"Repeat\000"
.LC5:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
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
	push	{r3, r4, r5, r6, r7, lr}
	movs	r2, #12
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbz	r0, .L89
	ldr	r2, .L97
	ldr	r1, .L97+4
	movs	r0, #2
	bl	furi_log_print_format
.L88:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L89:
	ldr	r1, .L97+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L91
	ldr	r2, .L97+12
	ldr	r1, .L97+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L88
.L91:
	ldr	r2, [r4, #20]
	str	r1, [r4, #16]
	ldr	r0, .L97+16
	ldr	r1, .L97+20
	uxtb	r3, r3
	strd	r0, r1, [r2]
	adds	r2, r2, #8
.L96:
	subs	r3, r3, #1
	bcs	.L94
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L88
.L94:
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
	movwpl	r0, #1111
	movwpl	r1, #555
	movwmi	r0, #555
	movwmi	r1, #1111
	orr	r0, r0, #1073741824
	orr	r1, r1, #-2147483648
	str	r0, [r2], #8
	str	r1, [ip]
	b	.L96
.L98:
	.align	2
.L97:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	1073761249
	.word	-2147483093
	.size	subghz_protocol_encoder_ansonic_deserialize, .-subghz_protocol_encoder_ansonic_deserialize
	.global	subghz_protocol_ansonic
	.section	.rodata.subghz_protocol_ansonic,"a"
	.align	2
	.type	subghz_protocol_ansonic, %object
	.size	subghz_protocol_ansonic, 20
subghz_protocol_ansonic:
	.word	.LC0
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
