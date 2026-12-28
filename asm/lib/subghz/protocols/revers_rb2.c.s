@ Main firmware build of lib/subghz/protocols/revers_rb2.c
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
	.file	"revers_rb2.c"
	.text
	.section	.text.subghz_protocol_encoder_revers_rb2_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_revers_rb2_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_revers_rb2_stop, %function
subghz_protocol_encoder_revers_rb2_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_revers_rb2_stop, .-subghz_protocol_encoder_revers_rb2_stop
	.section	.text.subghz_protocol_encoder_revers_rb2_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_revers_rb2_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_revers_rb2_yield, %function
subghz_protocol_encoder_revers_rb2_yield:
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
	.size	subghz_protocol_encoder_revers_rb2_yield, .-subghz_protocol_encoder_revers_rb2_yield
	.section	.rodata.subghz_protocol_encoder_revers_rb2_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Revers_RB2\000"
	.section	.text.subghz_protocol_encoder_revers_rb2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_revers_rb2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_revers_rb2_alloc, %function
subghz_protocol_encoder_revers_rb2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L14
	str	r3, [r0]
	ldr	r3, .L14+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	mov	r3, #256
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #1024
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	subghz_protocol_revers_rb2
	.word	.LC0
	.size	subghz_protocol_encoder_revers_rb2_alloc, .-subghz_protocol_encoder_revers_rb2_alloc
	.section	.text.subghz_protocol_decoder_revers_rb2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_alloc, %function
subghz_protocol_decoder_revers_rb2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L17
	str	r2, [r0]
	ldr	r2, .L17+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L18:
	.align	2
.L17:
	.word	subghz_protocol_revers_rb2
	.word	.LC0
	.size	subghz_protocol_decoder_revers_rb2_alloc, .-subghz_protocol_decoder_revers_rb2_alloc
	.section	.text.subghz_protocol_encoder_revers_rb2_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_revers_rb2_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_revers_rb2_free, %function
subghz_protocol_encoder_revers_rb2_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_revers_rb2_free, .-subghz_protocol_encoder_revers_rb2_free
	.section	.text.subghz_protocol_decoder_revers_rb2_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_free, %function
subghz_protocol_decoder_revers_rb2_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_revers_rb2_free, .-subghz_protocol_decoder_revers_rb2_free
	.section	.text.subghz_protocol_decoder_revers_rb2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_deserialize, %function
subghz_protocol_decoder_revers_rb2_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #64
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_revers_rb2_deserialize, .-subghz_protocol_decoder_revers_rb2_deserialize
	.section	.text.subghz_protocol_decoder_revers_rb2_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_reset, %function
subghz_protocol_decoder_revers_rb2_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	strh	r3, [r0, #90]	@ movhi
	add	r2, r0, #88
	movs	r1, #8
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	b	manchester_advance
	.size	subghz_protocol_decoder_revers_rb2_reset, .-subghz_protocol_decoder_revers_rb2_reset
	.section	.text.subghz_protocol_decoder_revers_rb2_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_get_hash_data, %function
subghz_protocol_decoder_revers_rb2_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data
	.size	subghz_protocol_decoder_revers_rb2_get_hash_data, .-subghz_protocol_decoder_revers_rb2_get_hash_data
	.section	.text.subghz_protocol_decoder_revers_rb2_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_serialize, %function
subghz_protocol_decoder_revers_rb2_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_revers_rb2_serialize, .-subghz_protocol_decoder_revers_rb2_serialize
	.section	.rodata.subghz_protocol_encoder_revers_rb2_add_duration_to_upload.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"SubGhz: ManchesterEncoderResult is incorrect.\000"
	.section	.text.subghz_protocol_encoder_revers_rb2_add_duration_to_upload,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_revers_rb2_add_duration_to_upload, %function
subghz_protocol_encoder_revers_rb2_add_duration_to_upload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bls	.L30
	ldr	ip, .L31+8
	.syntax unified
	sukima207:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldr	r2, .L31
	ldr	r3, .L31+4
	ldrb	r2, [r2, r0]	@ zero_extendqisi2
	ldrh	r3, [r3, r0, lsl #1]
	cmp	r2, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #2
	orr	r0, r3, r0, lsl #30
	pop	{r3, pc}
.L32:
	.align	2
.L31:
	.word	CSWTCH.57
	.word	CSWTCH.56
	.word	.LC1
	.size	subghz_protocol_encoder_revers_rb2_add_duration_to_upload, .-subghz_protocol_encoder_revers_rb2_add_duration_to_upload
	.section	.rodata.subghz_protocol_encoder_revers_rb2_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_revers_rb2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_revers_rb2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_revers_rb2_deserialize, %function
subghz_protocol_encoder_revers_rb2_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	movs	r2, #64
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r7, r0
	cbnz	r0, .L33
	ldr	r1, .L41
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	ldrd	r3, r2, [r4, #32]
	lsrs	r3, r3, #10
	orr	r3, r3, r2, lsl #22
	str	r3, [r4, #48]
	add	r0, sp, #4
	bl	manchester_encoder_reset
	ldrb	r5, [r4, #52]	@ zero_extendqisi2
	mov	r6, r7
	subs	r5, r5, #1
.L35:
	adds	r3, r5, #1
	add	r8, r6, #1
	lsl	r9, r6, #2
	bne	.L37
	add	r0, sp, #4
	bl	manchester_encoder_finish
	bl	subghz_protocol_encoder_revers_rb2_add_duration_to_upload
	ubfx	r3, r0, #24, #8
	and	r3, r3, #192
	cmp	r3, #128
	it	ne
	movne	r8, r6
	ldr	r5, [r4, #20]
	ldr	r3, .L41+4
	str	r0, [r5, r6, lsl #2]
	str	r3, [r5, r8, lsl #2]
	add	r3, r8, #1
	str	r3, [r4, #16]
	movs	r3, #1
	strb	r3, [r4, #4]
.L33:
	mov	r0, r7
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L37:
	ldrd	r1, r0, [r4, #32]
	rsb	r2, r5, #32
	lsl	r2, r0, r2
	sub	r3, r5, #32
	lsrs	r1, r1, r5
	lsr	r3, r0, r3
	orrs	r1, r1, r2
	orrs	r1, r1, r3
	add	r2, sp, #3
	and	r1, r1, #1
	add	r0, sp, #4
	bl	manchester_encoder_advance
	rsb	r10, r5, #32
	sub	fp, r5, #32
	cbnz	r0, .L36
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_revers_rb2_add_duration_to_upload
	ldr	r3, [r4, #20]
	str	r0, [r3, r9]
	ldrd	r1, r3, [r4, #32]
	lsl	r10, r3, r10
	lsrs	r1, r1, r5
	lsr	r3, r3, fp
	orr	r1, r1, r10
	orrs	r1, r1, r3
	add	r2, sp, #3
	and	r1, r1, #1
	add	r0, sp, #4
	bl	manchester_encoder_advance
	mov	r6, r8
.L36:
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_revers_rb2_add_duration_to_upload
	ldr	r3, [r4, #20]
	add	r8, r6, #1
	str	r0, [r3, r6, lsl #2]
	subs	r5, r5, #1
	mov	r6, r8
	b	.L35
.L42:
	.align	2
.L41:
	.word	.LC2
	.word	1073742144
	.size	subghz_protocol_encoder_revers_rb2_deserialize, .-subghz_protocol_encoder_revers_rb2_deserialize
	.section	.rodata.subghz_protocol_decoder_revers_rb2_get_string.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"%s %db\015\012Key:%lX%08lX\015\012Sn:0x%08lX \015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_revers_rb2_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_get_string, %function
subghz_protocol_decoder_revers_rb2_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r2, r0
	mov	r0, r1
	ldrd	r4, r1, [r2, #48]
	lsrs	r3, r4, #10
	orr	r3, r3, r1, lsl #22
	str	r3, [r2, #64]
	strd	r4, r3, [sp, #4]
	str	r1, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L44
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L45:
	.align	2
.L44:
	.word	.LC3
	.size	subghz_protocol_decoder_revers_rb2_get_string, .-subghz_protocol_decoder_revers_rb2_get_string
	.section	.text.subghz_protocol_decoder_revers_rb2_addbit,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_addbit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_addbit, %function
subghz_protocol_decoder_revers_rb2_addbit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r3, r5, [r0, #24]
	ldrb	r2, [r0, #32]	@ zero_extendqisi2
	adds	r2, r2, #1
	adds	r3, r3, r3
	uxtb	r2, r2
	adcs	r5, r5, r5
	orrs	r3, r3, r1
	cmp	r2, #64
	strd	r3, r5, [r0, #24]
	mov	r4, r0
	strb	r2, [r0, #32]
	bls	.L47
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L46:
	pop	{r4, r5, r6, pc}
.L47:
	bne	.L46
	ubfx	r1, r5, #16, #8
	cmp	r1, #255
	bne	.L46
	ubfx	r1, r3, #0, #10
	cmp	r1, #512
	bne	.L46
	strd	r3, r5, [r0, #48]
	ldr	r3, [r0, #4]
	strh	r2, [r0, #68]	@ movhi
	cbz	r3, .L49
	ldr	r1, [r0, #8]
	blx	r3
.L49:
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r2, r4, #88
	movs	r1, #8
	pop	{r4, r5, r6, lr}
	b	manchester_advance
	.size	subghz_protocol_decoder_revers_rb2_addbit, .-subghz_protocol_decoder_revers_rb2_addbit
	.section	.text.subghz_protocol_decoder_revers_rb2_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_feed, %function
subghz_protocol_decoder_revers_rb2_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	str	r2, [sp, #4]
	ldr	r2, [r0, #16]
	cmp	r2, #1
	mov	r4, r0
	beq	.L54
	cmp	r2, #2
	beq	.L55
	cmp	r2, #0
	bne	.L53
	cmp	r1, #0
	bne	.L53
	ldr	r3, [sp, #4]
	cmp	r3, #600
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #600
	subcs	r3, r3, #600
	cmp	r3, #159
	bhi	.L53
	movs	r3, #1
	str	r3, [r0, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
	add	r2, r0, #88
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	movs	r1, #8
	add	sp, sp, #16
	@ sp needed
	pop	{r4, lr}
	b	manchester_advance
.L54:
	ldr	r3, [sp, #4]
	cbnz	r1, .L60
	cmp	r3, #249
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #250
	subhi	r3, r3, #250
	cmp	r3, #159
	bhi	.L63
	ldr	r3, [r0, #20]
	cmp	r3, #1
	ittt	eq
	ldrheq	r3, [r0, #90]
	addeq	r3, r3, #1
	strheq	r3, [r0, #90]	@ movhi
	movs	r2, #0
.L65:
	ldrh	r3, [r4, #90]
	str	r2, [r4, #20]
	cmp	r3, #4
	bne	.L53
	movs	r2, #0
	movs	r0, #15
	movs	r1, #0
	strb	r3, [r4, #32]
	strd	r0, [r4, #24]
	strh	r2, [r4, #90]	@ movhi
	movs	r3, #2
	b	.L87
.L63:
	movs	r3, #0
	strh	r3, [r4, #90]	@ movhi
	str	r3, [r4, #20]
.L87:
	str	r3, [r4, #16]
.L53:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L60:
	cmp	r3, #249
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #250
	subhi	r3, r3, #250
	cmp	r3, #159
	bhi	.L63
	ldr	r3, [r0, #20]
	cmp	r3, #0
	bne	.L65
	ldrh	r3, [r0, #90]
	adds	r3, r3, #1
	strh	r3, [r0, #90]	@ movhi
	b	.L65
.L55:
	ldr	r3, [sp, #4]
	cbnz	r1, .L69
	cmp	r3, #249
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #250
	subhi	r3, r3, #250
	cmp	r3, #159
	bls	.L81
	ldr	r3, [sp, #4]
	cmp	r3, #500
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #159
	bls	.L82
.L79:
	movs	r3, #0
	b	.L87
.L69:
	cmp	r3, #249
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #250
	subhi	r3, r3, #250
	cmp	r3, #159
	bls	.L83
	ldr	r3, [sp, #4]
	cmp	r3, #500
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #159
	bhi	.L79
	movs	r1, #6
.L72:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #15
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L53
	ldrb	r1, [sp, #15]	@ zero_extendqisi2
	mov	r0, r4
	bl	subghz_protocol_decoder_revers_rb2_addbit
	b	.L53
.L81:
	movs	r1, #0
	b	.L72
.L82:
	movs	r1, #4
	b	.L72
.L83:
	movs	r1, #2
	b	.L72
	.size	subghz_protocol_decoder_revers_rb2_feed, .-subghz_protocol_decoder_revers_rb2_feed
	.section	.rodata.CSWTCH.57,"a"
	.type	CSWTCH.57, %object
	.size	CSWTCH.57, 4
CSWTCH.57:
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.section	.rodata.CSWTCH.56,"a"
	.align	1
	.type	CSWTCH.56, %object
	.size	CSWTCH.56, 8
CSWTCH.56:
	.short	250
	.short	500
	.short	500
	.short	250
	.global	subghz_protocol_revers_rb2
	.section	.rodata.subghz_protocol_revers_rb2,"a"
	.align	2
	.type	subghz_protocol_revers_rb2, %object
	.size	subghz_protocol_revers_rb2, 20
subghz_protocol_revers_rb2:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_revers_rb2_encoder
	.word	subghz_protocol_revers_rb2_decoder
	.byte	1
	.space	3
	.global	subghz_protocol_revers_rb2_encoder
	.section	.rodata.subghz_protocol_revers_rb2_encoder,"a"
	.align	2
	.type	subghz_protocol_revers_rb2_encoder, %object
	.size	subghz_protocol_revers_rb2_encoder, 20
subghz_protocol_revers_rb2_encoder:
	.word	subghz_protocol_encoder_revers_rb2_alloc
	.word	subghz_protocol_encoder_revers_rb2_free
	.word	subghz_protocol_encoder_revers_rb2_deserialize
	.word	subghz_protocol_encoder_revers_rb2_stop
	.word	subghz_protocol_encoder_revers_rb2_yield
	.global	subghz_protocol_revers_rb2_decoder
	.section	.rodata.subghz_protocol_revers_rb2_decoder,"a"
	.align	2
	.type	subghz_protocol_revers_rb2_decoder, %object
	.size	subghz_protocol_revers_rb2_decoder, 40
subghz_protocol_revers_rb2_decoder:
	.word	subghz_protocol_decoder_revers_rb2_alloc
	.word	subghz_protocol_decoder_revers_rb2_free
	.word	subghz_protocol_decoder_revers_rb2_feed
	.word	subghz_protocol_decoder_revers_rb2_reset
	.word	subghz_protocol_decoder_revers_rb2_get_hash_data
	.word	subghz_protocol_decoder_revers_rb2_get_string
	.word	subghz_protocol_decoder_revers_rb2_serialize
	.word	subghz_protocol_decoder_revers_rb2_deserialize
	.space	8
