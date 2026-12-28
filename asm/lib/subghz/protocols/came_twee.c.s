@ Main firmware build of lib/subghz/protocols/came_twee.c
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
	.file	"came_twee.c"
	.text
	.section	.text.subghz_protocol_encoder_came_twee_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_twee_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_stop, %function
subghz_protocol_encoder_came_twee_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_came_twee_stop, .-subghz_protocol_encoder_came_twee_stop
	.section	.text.subghz_protocol_encoder_came_twee_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_twee_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_yield, %function
subghz_protocol_encoder_came_twee_yield:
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
	.size	subghz_protocol_encoder_came_twee_yield, .-subghz_protocol_encoder_came_twee_yield
	.section	.rodata.subghz_protocol_encoder_came_twee_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"CAME TWEE\000"
	.section	.text.subghz_protocol_encoder_came_twee_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_twee_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_alloc, %function
subghz_protocol_encoder_came_twee_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L14
	str	r3, [r0]
	ldr	r3, .L14+4
	str	r3, [r0, #24]
	movs	r3, #1
	str	r3, [r0, #8]
	mov	r3, #1536
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #6144
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	subghz_protocol_came_twee
	.word	.LC0
	.size	subghz_protocol_encoder_came_twee_alloc, .-subghz_protocol_encoder_came_twee_alloc
	.section	.text.subghz_protocol_decoder_came_twee_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_alloc, %function
subghz_protocol_decoder_came_twee_alloc:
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
	.word	subghz_protocol_came_twee
	.word	.LC0
	.size	subghz_protocol_decoder_came_twee_alloc, .-subghz_protocol_decoder_came_twee_alloc
	.section	.text.subghz_protocol_encoder_came_twee_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_twee_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_free, %function
subghz_protocol_encoder_came_twee_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_came_twee_free, .-subghz_protocol_encoder_came_twee_free
	.section	.text.subghz_protocol_decoder_came_twee_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_free, %function
subghz_protocol_decoder_came_twee_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_came_twee_free, .-subghz_protocol_decoder_came_twee_free
	.section	.text.subghz_protocol_decoder_came_twee_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_deserialize, %function
subghz_protocol_decoder_came_twee_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #54
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_came_twee_deserialize, .-subghz_protocol_decoder_came_twee_deserialize
	.section	.text.subghz_protocol_came_twee_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_came_twee_remote_controller, %function
subghz_protocol_came_twee_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	ldr	r3, .L23
	and	r2, r0, #15
	movs	r1, #0
	ldr	r3, [r3, r2, lsl #2]
	eors	r0, r0, r3
	ubfx	r3, r0, #6, #4
	str	r0, [r4, #24]
	strb	r3, [r4, #30]
	movs	r2, #16
	lsrs	r0, r0, #18
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r0, r0, #6, #10
	str	r0, [r4, #32]
	pop	{r4, pc}
.L24:
	.align	2
.L23:
	.word	came_twee_magic_numbers_xor
	.size	subghz_protocol_came_twee_remote_controller, .-subghz_protocol_came_twee_remote_controller
	.section	.text.subghz_protocol_decoder_came_twee_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_reset, %function
subghz_protocol_decoder_came_twee_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	add	r2, r0, #88
	movs	r1, #8
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	b	manchester_advance
	.size	subghz_protocol_decoder_came_twee_reset, .-subghz_protocol_decoder_came_twee_reset
	.section	.text.subghz_protocol_decoder_came_twee_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_feed, %function
subghz_protocol_decoder_came_twee_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	cbz	r3, .L27
	cmp	r3, #1
	beq	.L28
.L26:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L27:
	cmp	r1, #0
	bne	.L26
	movw	r3, #50999
	cmp	r2, r3
	movw	r1, #4999
	bhi	.L30
	rsb	r3, r2, #50944
	adds	r3, r3, #56
	cmp	r3, r1
	bhi	.L59
.L31:
	movs	r3, #1
	str	r3, [r4, #16]
.L41:
	movs	r5, #0
	add	r6, r4, #88
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	strb	r5, [r4, #32]
	mov	r3, r5
	mov	r2, r6
	movs	r1, #4
	bl	manchester_advance
	mov	r3, r5
	mov	r2, r6
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	movs	r1, #6
	bl	manchester_advance
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	mov	r1, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	manchester_advance
.L30:
	sub	r2, r2, #50944
	subs	r2, r2, #56
	cmp	r2, r1
.L61:
	bls	.L31
	b	.L26
.L59:
	movw	r3, #11999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #11968
	subhi	r2, r2, #11968
	addls	r2, r2, #32
	subhi	r2, r2, #32
	movw	r3, #2499
	cmp	r2, r3
	b	.L61
.L28:
	cbnz	r1, .L35
	cmp	r2, #500
	bcs	.L36
	rsb	r2, r2, #500
	cmp	r2, #249
	bls	.L37
.L38:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L26
.L36:
	sub	r3, r2, #500
	cmp	r3, #249
	bls	.L37
	cmp	r2, #1000
	bcs	.L39
	rsb	r2, r2, #1000
	cmp	r2, #250
	beq	.L38
.L50:
	movs	r1, #4
	b	.L37
.L39:
	sub	r3, r2, #1000
	cmp	r3, #249
	bls	.L50
	movw	r3, #2249
	cmp	r2, r3
	bls	.L38
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #54
	bne	.L41
	ldrd	r0, [r0, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L41
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L41
.L35:
	cmp	r2, #500
	bcs	.L43
	rsb	r2, r2, #500
	cmp	r2, #249
	bhi	.L38
.L52:
	movs	r1, #2
	b	.L37
.L43:
	sub	r3, r2, #500
	cmp	r3, #249
	bls	.L52
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #249
	bhi	.L38
	movs	r1, #6
.L37:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L26
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	adds	r3, r3, r3
	eor	r1, r1, #1
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #32]
	b	.L26
	.size	subghz_protocol_decoder_came_twee_feed, .-subghz_protocol_decoder_came_twee_feed
	.section	.text.subghz_protocol_decoder_came_twee_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_get_hash_data, %function
subghz_protocol_decoder_came_twee_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_came_twee_get_hash_data, .-subghz_protocol_decoder_came_twee_get_hash_data
	.section	.text.subghz_protocol_decoder_came_twee_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_serialize, %function
subghz_protocol_decoder_came_twee_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_came_twee_serialize, .-subghz_protocol_decoder_came_twee_serialize
	.section	.rodata.subghz_protocol_decoder_came_twee_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %db\015\012Key:0x%lX%08lX\015\012Btn:%X\015\012D"
	.ascii	"IP:%c%c%c%c%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_came_twee_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_get_string, %function
subghz_protocol_decoder_came_twee_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #60
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_came_twee_remote_controller
	ldr	r3, .L83
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	movs	r0, #4
	strh	r0, [r3, #14]	@ movhi
	ldr	r3, [r4, #72]
	str	r2, [sp, #8]
	tst	r3, #512
	ite	ne
	movne	r0, #49
	moveq	r0, #48
	tst	r3, #256
	ite	ne
	movne	r6, #49
	moveq	r6, #48
	tst	r3, #128
	ite	ne
	movne	r7, #49
	moveq	r7, #48
	tst	r3, #64
	ite	ne
	movne	r1, #49
	moveq	r1, #48
	tst	r3, #32
	ite	ne
	movne	lr, #49
	moveq	lr, #48
	tst	r3, #16
	ite	ne
	movne	r8, #49
	moveq	r8, #48
	tst	r3, #8
	ite	ne
	movne	r9, #49
	moveq	r9, #48
	tst	r3, #4
	ite	ne
	movne	r10, #49
	moveq	r10, #48
	tst	r3, #2
	and	r3, r3, #1
	ite	ne
	movne	fp, #49
	moveq	fp, #48
	adds	r3, r3, #48
	strd	r7, r1, [sp, #20]
	strd	r0, r6, [sp, #12]
	strd	fp, r3, [sp, #44]
	strd	r9, r10, [sp, #36]
	strd	lr, r8, [sp, #28]
	ldr	r3, [r4, #48]
	str	r3, [sp, #4]
	ldr	r3, [r4, #52]
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L83+4
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L84:
	.align	2
.L83:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_came_twee_get_string, .-subghz_protocol_decoder_came_twee_get_string
	.section	.rodata.subghz_protocol_encoder_came_twee_add_duration_to_upload.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"SubGhz: ManchesterEncoderResult is incorrect.\000"
	.section	.text.subghz_protocol_encoder_came_twee_add_duration_to_upload,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_add_duration_to_upload, %function
subghz_protocol_encoder_came_twee_add_duration_to_upload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bls	.L90
	ldr	ip, .L91+8
	.syntax unified
	sukima541:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	ldr	r2, .L91
	ldr	r3, .L91+4
	ldrb	r2, [r2, r0]	@ zero_extendqisi2
	ldrh	r3, [r3, r0, lsl #1]
	cmp	r2, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #2
	orr	r0, r3, r0, lsl #30
	pop	{r3, pc}
.L92:
	.align	2
.L91:
	.word	CSWTCH.45
	.word	CSWTCH.44
	.word	.LC2
	.size	subghz_protocol_encoder_came_twee_add_duration_to_upload, .-subghz_protocol_encoder_came_twee_add_duration_to_upload
	.section	.rodata.subghz_protocol_encoder_came_twee_deserialize.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_came_twee_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_twee_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_deserialize, %function
subghz_protocol_encoder_came_twee_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r6, r0, #24
	sub	sp, sp, #20
	mov	r4, r0
	movs	r2, #54
	mov	r0, r6
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r8, r0
	cmp	r0, #0
	bne	.L93
	ldr	r1, .L103
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r0, r6
	bl	subghz_protocol_came_twee_remote_controller
	add	r0, sp, #12
	bl	manchester_encoder_reset
	mov	r5, r8
	mov	r9, #14
.L99:
	ldr	r3, .L103+4
	ldr	r2, [r4, #48]
	ldr	r3, [r3, r9, lsl #2]
	ldrb	r7, [r4, #52]	@ zero_extendqisi2
	ldr	fp, .L103+12
	eors	r3, r3, r2
	str	r3, [sp, #4]
	subs	r7, r7, #1
.L95:
	lsls	r3, r5, #2
	str	r3, [sp]
	adds	r3, r7, #1
	add	r10, r5, #1
	bne	.L97
	add	r0, sp, #12
	bl	manchester_encoder_finish
	bl	subghz_protocol_encoder_came_twee_add_duration_to_upload
	ldr	r6, [r4, #20]
	ldr	r3, .L103+8
	str	r0, [r6, r5, lsl #2]
	ubfx	r0, r0, #24, #8
	and	r0, r0, #192
	cmp	r0, #128
	it	ne
	movne	r10, r5
	subs	r9, r9, #1
	str	r3, [r6, r10, lsl #2]
	add	r5, r10, #1
	bcs	.L99
	movs	r3, #0
	str	r3, [r4, #12]
	movs	r3, #1
	str	r5, [r4, #16]
	strb	r3, [r4, #4]
.L93:
	mov	r0, r8
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L97:
	ldr	r3, [sp, #4]
	rsb	r1, r7, #32
	lsl	r1, fp, r1
	sub	r2, r7, #32
	lsr	r6, r3, r7
	orrs	r6, r6, r1
	lsr	r2, fp, r2
	orrs	r6, r6, r2
	mvns	r6, r6
	and	r6, r6, #1
	add	r2, sp, #11
	mov	r1, r6
	add	r0, sp, #12
	bl	manchester_encoder_advance
	cbnz	r0, .L96
	ldrb	r0, [sp, #11]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_came_twee_add_duration_to_upload
	ldr	r2, [r4, #20]
	ldr	r3, [sp]
	mov	r1, r6
	str	r0, [r2, r3]
	add	r2, sp, #11
	add	r0, sp, #12
	bl	manchester_encoder_advance
	mov	r5, r10
.L96:
	ldrb	r0, [sp, #11]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_came_twee_add_duration_to_upload
	ldr	r3, [r4, #20]
	adds	r6, r5, #1
	str	r0, [r3, r5, lsl #2]
	subs	r7, r7, #1
	mov	r5, r6
	b	.L95
.L104:
	.align	2
.L103:
	.word	.LC3
	.word	came_twee_magic_numbers_xor
	.word	1073792824
	.word	4194162
	.size	subghz_protocol_encoder_came_twee_deserialize, .-subghz_protocol_encoder_came_twee_deserialize
	.section	.rodata.CSWTCH.45,"a"
	.type	CSWTCH.45, %object
	.size	CSWTCH.45, 4
CSWTCH.45:
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.section	.rodata.CSWTCH.44,"a"
	.align	1
	.type	CSWTCH.44, %object
	.size	CSWTCH.44, 8
CSWTCH.44:
	.short	500
	.short	1000
	.short	1000
	.short	500
	.global	subghz_protocol_came_twee
	.section	.rodata.subghz_protocol_came_twee,"a"
	.align	2
	.type	subghz_protocol_came_twee, %object
	.size	subghz_protocol_came_twee, 20
subghz_protocol_came_twee:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_came_twee_encoder
	.word	subghz_protocol_came_twee_decoder
	.space	4
	.global	subghz_protocol_came_twee_encoder
	.section	.rodata.subghz_protocol_came_twee_encoder,"a"
	.align	2
	.type	subghz_protocol_came_twee_encoder, %object
	.size	subghz_protocol_came_twee_encoder, 20
subghz_protocol_came_twee_encoder:
	.word	subghz_protocol_encoder_came_twee_alloc
	.word	subghz_protocol_encoder_came_twee_free
	.word	subghz_protocol_encoder_came_twee_deserialize
	.word	subghz_protocol_encoder_came_twee_stop
	.word	subghz_protocol_encoder_came_twee_yield
	.global	subghz_protocol_came_twee_decoder
	.section	.rodata.subghz_protocol_came_twee_decoder,"a"
	.align	2
	.type	subghz_protocol_came_twee_decoder, %object
	.size	subghz_protocol_came_twee_decoder, 40
subghz_protocol_came_twee_decoder:
	.word	subghz_protocol_decoder_came_twee_alloc
	.word	subghz_protocol_decoder_came_twee_free
	.word	subghz_protocol_decoder_came_twee_feed
	.word	subghz_protocol_decoder_came_twee_reset
	.word	0
	.word	subghz_protocol_decoder_came_twee_get_string
	.word	subghz_protocol_decoder_came_twee_serialize
	.word	subghz_protocol_decoder_came_twee_deserialize
	.word	subghz_protocol_decoder_came_twee_get_hash_data
	.word	0
	.section	.rodata.came_twee_magic_numbers_xor,"a"
	.align	2
	.type	came_twee_magic_numbers_xor, %object
	.size	came_twee_magic_numbers_xor, 60
came_twee_magic_numbers_xor:
	.word	235802112
	.word	488447249
	.word	741092386
	.word	993737523
	.word	1246382660
	.word	1499027797
	.word	1751672934
	.word	2004318071
	.word	-2038004088
	.word	-1785358951
	.word	-1532713814
	.word	-1280068677
	.word	-1027423540
	.word	-774778403
	.word	-522133266
