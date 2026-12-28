@ Main firmware build of lib/subghz/protocols/marantec.c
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
	.file	"marantec.c"
	.text
	.section	.text.subghz_protocol_encoder_marantec_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec_stop, %function
subghz_protocol_encoder_marantec_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_marantec_stop, .-subghz_protocol_encoder_marantec_stop
	.section	.text.subghz_protocol_encoder_marantec_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec_yield, %function
subghz_protocol_encoder_marantec_yield:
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
	.size	subghz_protocol_encoder_marantec_yield, .-subghz_protocol_encoder_marantec_yield
	.section	.rodata.subghz_protocol_encoder_marantec_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Marantec\000"
	.section	.text.subghz_protocol_encoder_marantec_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec_alloc, %function
subghz_protocol_encoder_marantec_alloc:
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
	.word	subghz_protocol_marantec
	.word	.LC0
	.size	subghz_protocol_encoder_marantec_alloc, .-subghz_protocol_encoder_marantec_alloc
	.section	.text.subghz_protocol_decoder_marantec_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_alloc, %function
subghz_protocol_decoder_marantec_alloc:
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
	.word	subghz_protocol_marantec
	.word	.LC0
	.size	subghz_protocol_decoder_marantec_alloc, .-subghz_protocol_decoder_marantec_alloc
	.section	.text.subghz_protocol_encoder_marantec_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec_free, %function
subghz_protocol_encoder_marantec_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_marantec_free, .-subghz_protocol_encoder_marantec_free
	.section	.text.subghz_protocol_decoder_marantec_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_free, %function
subghz_protocol_decoder_marantec_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_marantec_free, .-subghz_protocol_decoder_marantec_free
	.section	.text.subghz_protocol_decoder_marantec_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_deserialize, %function
subghz_protocol_decoder_marantec_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #49
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_marantec_deserialize, .-subghz_protocol_decoder_marantec_deserialize
	.section	.text.subghz_protocol_decoder_marantec_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_reset, %function
subghz_protocol_decoder_marantec_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	add	r2, r0, #88
	movs	r1, #8
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	b	manchester_advance
	.size	subghz_protocol_decoder_marantec_reset, .-subghz_protocol_decoder_marantec_reset
	.section	.text.subghz_protocol_decoder_marantec_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_feed, %function
subghz_protocol_decoder_marantec_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	mov	r4, r0
	cbz	r3, .L24
	cmp	r3, #2
	beq	.L25
.L23:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L24:
	cmp	r1, #0
	bne	.L23
	ldr	r2, [sp, #4]
	movw	r3, #9999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #9984
	subhi	r3, r3, #9984
	addls	r3, r3, #16
	subhi	r3, r3, #16
	cmp	r3, #1600
	bcs	.L23
	movs	r3, #2
	str	r3, [r0, #16]
.L37:
	movs	r2, #1
	movs	r3, #0
	strd	r2, [r4, #24]
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	movs	r3, #1
	strb	r3, [r4, #32]
	add	r2, r4, #88
	movs	r3, #0
	movs	r1, #8
	add	sp, sp, #16
	@ sp needed
	pop	{r4, lr}
	b	manchester_advance
.L25:
	ldr	r3, [sp, #4]
	cbnz	r1, .L29
	cmp	r3, #1000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bls	.L44
	ldr	r3, [sp, #4]
	cmp	r3, #2000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #199
	bls	.L45
	ldr	r2, [sp, #4]
	movw	r3, #4199
	cmp	r2, r3
	bls	.L35
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #49
	bne	.L37
	ldrd	r0, [r0, #24]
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
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L23
.L29:
	cmp	r3, #1000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bls	.L46
	ldr	r3, [sp, #4]
	cmp	r3, #2000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #199
	bhi	.L35
	movs	r1, #6
.L32:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #15
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L23
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #15]	@ zero_extendqisi2
	adds	r3, r3, r3
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #32]
	b	.L23
.L44:
	movs	r1, #0
	b	.L32
.L45:
	movs	r1, #4
	b	.L32
.L46:
	movs	r1, #2
	b	.L32
	.size	subghz_protocol_decoder_marantec_feed, .-subghz_protocol_decoder_marantec_feed
	.section	.text.subghz_protocol_decoder_marantec_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_get_hash_data, %function
subghz_protocol_decoder_marantec_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_marantec_get_hash_data, .-subghz_protocol_decoder_marantec_get_hash_data
	.section	.text.subghz_protocol_decoder_marantec_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_serialize, %function
subghz_protocol_decoder_marantec_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_marantec_serialize, .-subghz_protocol_decoder_marantec_serialize
	.section	.rodata.subghz_protocol_encoder_marantec_add_duration_to_upload.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"SubGhz: ManchesterEncoderResult is incorrect.\000"
	.section	.text.subghz_protocol_encoder_marantec_add_duration_to_upload,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec_add_duration_to_upload, %function
subghz_protocol_encoder_marantec_add_duration_to_upload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bls	.L60
	ldr	ip, .L61+8
	.syntax unified
	sukima374:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	ldr	r2, .L61
	ldr	r3, .L61+4
	ldrb	r2, [r2, r0]	@ zero_extendqisi2
	ldrh	r3, [r3, r0, lsl #1]
	cmp	r2, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #2
	orr	r0, r3, r0, lsl #30
	pop	{r3, pc}
.L62:
	.align	2
.L61:
	.word	CSWTCH.54
	.word	CSWTCH.53
	.word	.LC1
	.size	subghz_protocol_encoder_marantec_add_duration_to_upload, .-subghz_protocol_encoder_marantec_add_duration_to_upload
	.section	.rodata.subghz_protocol_encoder_marantec_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_marantec_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec_deserialize, %function
subghz_protocol_encoder_marantec_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r2, #49
	mov	r4, r0
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r7, r0
	cmp	r0, #0
	bne	.L63
	ldr	r1, .L71
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	ldrd	r2, r1, [r4, #32]
	ubfx	r3, r2, #16, #4
	strb	r3, [r4, #54]
	lsrs	r3, r2, #12
	orr	r3, r3, r1, lsl #20
	ubfx	r2, r2, #8, #8
	bic	r3, r3, #255
	orrs	r3, r3, r2
	str	r3, [r4, #48]
	add	r0, sp, #4
	bl	manchester_encoder_reset
	ldrd	r1, r0, [r4, #32]
	ldrh	r3, [r4, #52]
	subs	r5, r3, #1
	rsb	r2, r3, #33
	lsl	r2, r0, r2
	subs	r3, r3, #33
	lsrs	r1, r1, r5
	orrs	r1, r1, r2
	lsr	r3, r0, r3
	orrs	r1, r1, r3
	add	r2, sp, #3
	and	r1, r1, #1
	add	r0, sp, #4
	bl	manchester_encoder_advance
	cmp	r0, #0
	bne	.L70
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_marantec_add_duration_to_upload
	ldr	r3, [r4, #20]
	str	r0, [r3]
	ldrd	r1, r0, [r4, #32]
	ldrh	r3, [r4, #52]
	subs	r5, r3, #1
	rsb	r2, r3, #33
	lsl	r2, r0, r2
	subs	r3, r3, #33
	lsrs	r1, r1, r5
	lsr	r3, r0, r3
	orrs	r1, r1, r2
	orrs	r1, r1, r3
	add	r2, sp, #3
	and	r1, r1, #1
	add	r0, sp, #4
	bl	manchester_encoder_advance
	movs	r3, #1
.L65:
	ldrh	r5, [r4, #52]
	ldr	r2, [r4, #20]
	ldr	r1, .L71+4
	str	r1, [r2, r3, lsl #2]
	subs	r5, r5, #1
	uxtb	r5, r5
	adds	r6, r3, #1
	subs	r5, r5, #1
.L66:
	adds	r3, r5, #1
	lsl	r9, r6, #2
	bne	.L68
	add	r0, sp, #4
	bl	manchester_encoder_finish
	bl	subghz_protocol_encoder_marantec_add_duration_to_upload
	ubfx	r3, r0, #24, #8
	and	r3, r3, #192
	ldr	r5, [r4, #20]
	cmp	r3, #128
	mov	r3, #0
	str	r0, [r5, r6, lsl #2]
	it	eq
	addeq	r6, r6, #1
	str	r3, [r4, #12]
	movs	r3, #1
	str	r6, [r4, #16]
	strb	r3, [r4, #4]
.L63:
	mov	r0, r7
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L70:
	mov	r3, r7
	b	.L65
.L68:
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
	rsb	r8, r5, #32
	sub	r10, r5, #32
	cbnz	r0, .L67
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_marantec_add_duration_to_upload
	ldr	r3, [r4, #20]
	str	r0, [r3, r9]
	ldrd	r1, r3, [r4, #32]
	lsl	r8, r3, r8
	lsrs	r1, r1, r5
	orr	r1, r1, r8
	lsr	r3, r3, r10
	orrs	r1, r1, r3
	add	r2, sp, #3
	and	r1, r1, #1
	add	r0, sp, #4
	adds	r6, r6, #1
	bl	manchester_encoder_advance
.L67:
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_marantec_add_duration_to_upload
	ldr	r3, [r4, #20]
	add	r8, r6, #1
	str	r0, [r3, r6, lsl #2]
	subs	r5, r5, #1
	mov	r6, r8
	b	.L66
.L72:
	.align	2
.L71:
	.word	.LC2
	.word	1073751824
	.size	subghz_protocol_encoder_marantec_deserialize, .-subghz_protocol_encoder_marantec_deserialize
	.section	.text.subghz_protocol_marantec_crc8,"ax",%progbits
	.align	1
	.global	subghz_protocol_marantec_crc8
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_marantec_crc8, %function
subghz_protocol_marantec_crc8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	add	r1, r1, r0
	movs	r0, #1
.L74:
	cmp	r2, r1
	bne	.L78
	pop	{r4, pc}
.L78:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	movs	r4, #8
	eors	r0, r0, r3
.L77:
	tst	r0, #128
	lsl	r3, r0, #1
	it	ne
	eorne	r3, r3, #29
	subs	r4, r4, #1
	uxtb	r0, r3
	bne	.L77
	b	.L74
	.size	subghz_protocol_marantec_crc8, .-subghz_protocol_marantec_crc8
	.section	.rodata.subghz_protocol_decoder_marantec_get_string.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Valid\000"
.LC4:
	.ascii	"Invalid\000"
.LC5:
	.ascii	"%s %db\015\012Key: 0x%lX%08lX\015\012Sn: 0x%07lX \015"
	.ascii	"\012CRC: 0x%02X - %s\015\012Btn: %X\015\012\000"
	.section	.text.subghz_protocol_decoder_marantec_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_get_string, %function
subghz_protocol_decoder_marantec_get_string:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrd	r6, r7, [r0, #48]
	lsrs	r2, r6, #8
	lsrs	r3, r6, #12
	orr	r2, r2, r7, lsl #24
	ubfx	r9, r6, #16, #4
	orr	r3, r3, r7, lsl #20
	sub	sp, sp, #36
	mov	r4, r0
	strb	r9, [r0, #70]
	bic	r3, r3, #255
	uxtb	r0, r2
	orr	r5, r3, r0
	lsrs	r3, r7, #16
	mov	r8, r1
	strb	r3, [sp, #24]
	ubfx	r1, r6, #16, #8
	lsrs	r3, r7, #8
	str	r5, [r4, #64]
	strb	r3, [sp, #25]
	strb	r1, [sp, #28]
	lsrs	r3, r6, #24
	movs	r1, #6
	add	r0, sp, #24
	strb	r3, [sp, #27]
	strb	r2, [sp, #29]
	strb	r7, [sp, #26]
	bl	subghz_protocol_marantec_crc8
	ldr	r3, .L83
	movs	r2, #4
	strb	r9, [r3, #11]
	strh	r2, [r3, #14]	@ movhi
	and	r1, r6, #255
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	ldr	r4, .L83+4
	cmp	r0, r1
	ldr	r1, .L83+8
	it	eq
	moveq	r1, r4
	strd	r1, r9, [sp, #16]
	strd	r5, r0, [sp, #8]
	strd	r7, r6, [sp]
	ldr	r1, .L83+12
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L84:
	.align	2
.L83:
	.word	subghz_block_generic_global
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	subghz_protocol_decoder_marantec_get_string, .-subghz_protocol_decoder_marantec_get_string
	.section	.rodata.CSWTCH.54,"a"
	.type	CSWTCH.54, %object
	.size	CSWTCH.54, 4
CSWTCH.54:
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.section	.rodata.CSWTCH.53,"a"
	.align	1
	.type	CSWTCH.53, %object
	.size	CSWTCH.53, 8
CSWTCH.53:
	.short	1000
	.short	2000
	.short	2000
	.short	1000
	.global	subghz_protocol_marantec
	.section	.rodata.subghz_protocol_marantec,"a"
	.align	2
	.type	subghz_protocol_marantec, %object
	.size	subghz_protocol_marantec, 20
subghz_protocol_marantec:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_marantec_encoder
	.word	subghz_protocol_marantec_decoder
	.space	4
	.global	subghz_protocol_marantec_encoder
	.section	.rodata.subghz_protocol_marantec_encoder,"a"
	.align	2
	.type	subghz_protocol_marantec_encoder, %object
	.size	subghz_protocol_marantec_encoder, 20
subghz_protocol_marantec_encoder:
	.word	subghz_protocol_encoder_marantec_alloc
	.word	subghz_protocol_encoder_marantec_free
	.word	subghz_protocol_encoder_marantec_deserialize
	.word	subghz_protocol_encoder_marantec_stop
	.word	subghz_protocol_encoder_marantec_yield
	.global	subghz_protocol_marantec_decoder
	.section	.rodata.subghz_protocol_marantec_decoder,"a"
	.align	2
	.type	subghz_protocol_marantec_decoder, %object
	.size	subghz_protocol_marantec_decoder, 40
subghz_protocol_marantec_decoder:
	.word	subghz_protocol_decoder_marantec_alloc
	.word	subghz_protocol_decoder_marantec_free
	.word	subghz_protocol_decoder_marantec_feed
	.word	subghz_protocol_decoder_marantec_reset
	.word	0
	.word	subghz_protocol_decoder_marantec_get_string
	.word	subghz_protocol_decoder_marantec_serialize
	.word	subghz_protocol_decoder_marantec_deserialize
	.word	subghz_protocol_decoder_marantec_get_hash_data
	.word	0
