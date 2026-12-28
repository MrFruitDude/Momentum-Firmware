@ Main firmware build of lib/subghz/protocols/honeywell.c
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
	.file	"honeywell.c"
	.text
	.section	.text.subghz_protocol_encoder_honeywell_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_stop, %function
subghz_protocol_encoder_honeywell_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #56]
	bx	lr
	.size	subghz_protocol_encoder_honeywell_stop, .-subghz_protocol_encoder_honeywell_stop
	.section	.text.subghz_protocol_encoder_honeywell_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_yield, %function
subghz_protocol_encoder_honeywell_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #60]
	push	{r4, lr}
	cbz	r1, .L3
	ldrb	r3, [r0, #56]	@ zero_extendqisi2
	cbnz	r3, .L4
.L3:
	movs	r3, #0
	strb	r3, [r0, #56]
	mov	r0, r3
	bfi	r0, r3, #30, #2
.L5:
	pop	{r4, pc}
.L4:
	ldr	r2, [r0, #64]
	ldr	r3, [r0, #72]
	ldr	r4, [r0, #68]
	ldr	r3, [r3, r2, lsl #2]
	adds	r2, r2, #1
	cmp	r2, r4
	str	r2, [r0, #64]
	bne	.L6
	ldr	r2, .L11
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	cbnz	r2, .L7
	subs	r1, r1, #1
	str	r1, [r0, #60]
.L7:
	movs	r2, #0
	str	r2, [r0, #64]
.L6:
	mov	r0, r3
	b	.L5
.L12:
	.align	2
.L11:
	.word	subghz_block_generic_global
	.size	subghz_protocol_encoder_honeywell_yield, .-subghz_protocol_encoder_honeywell_yield
	.section	.text.subghz_protocol_decoder_honeywell_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_reset, %function
subghz_protocol_decoder_honeywell_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #72]
	movs	r3, #0
	strb	r3, [r0, #80]
	bx	lr
	.size	subghz_protocol_decoder_honeywell_reset, .-subghz_protocol_decoder_honeywell_reset
	.section	.rodata.subghz_protocol_decoder_honeywell_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Honeywell Sec\000"
	.section	.text.subghz_protocol_decoder_honeywell_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_alloc, %function
subghz_protocol_decoder_honeywell_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L15
	str	r2, [r0]
	ldr	r2, .L15+4
	str	r2, [r0, #16]
	pop	{r3, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_honeywell
	.word	.LC0
	.size	subghz_protocol_decoder_honeywell_alloc, .-subghz_protocol_decoder_honeywell_alloc
	.section	.text.subghz_protocol_encoder_honeywell_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_alloc, %function
subghz_protocol_encoder_honeywell_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #80
	bl	malloc
	ldr	r3, .L18
	str	r3, [r0]
	ldr	r3, .L18+4
	str	r3, [r0, #8]
	movs	r3, #4
	str	r3, [r0, #60]
	movs	r3, #138
	mov	r4, r0
	str	r3, [r0, #68]
	mov	r0, #552
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #72]
	strb	r3, [r4, #56]
	mov	r0, r4
	pop	{r4, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_honeywell
	.word	.LC0
	.size	subghz_protocol_encoder_honeywell_alloc, .-subghz_protocol_encoder_honeywell_alloc
	.section	.text.subghz_protocol_encoder_honeywell_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_free, %function
subghz_protocol_encoder_honeywell_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #72]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_honeywell_free, .-subghz_protocol_encoder_honeywell_free
	.section	.text.subghz_protocol_decoder_honeywell_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_free, %function
subghz_protocol_decoder_honeywell_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_honeywell_free, .-subghz_protocol_decoder_honeywell_free
	.section	.text.subghz_protocol_decoder_honeywell_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_get_hash_data, %function
subghz_protocol_decoder_honeywell_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #80]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #64
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_honeywell_get_hash_data, .-subghz_protocol_decoder_honeywell_get_hash_data
	.section	.text.subghz_protocol_decoder_honeywell_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_serialize, %function
subghz_protocol_decoder_honeywell_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #16
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_honeywell_serialize, .-subghz_protocol_decoder_honeywell_serialize
	.section	.rodata.subghz_protocol_decoder_honeywell_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"open\000"
.LC2:
	.ascii	"closed\000"
.LC3:
	.ascii	"%s\015\012%dbit  Sn:%07lu  Ch:%u\015\012LowBat:%d  "
	.ascii	"HB: %d  Cont: %s\015\012Key:%08lX%08lX\015\012State"
	.ascii	": L1:%u  L2:%u  L3:%u  L4:%u\000"
	.section	.text.subghz_protocol_decoder_honeywell_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_get_string, %function
subghz_protocol_decoder_honeywell_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrd	r3, r5, [r2, #24]
	mov	r0, r1
	lsrs	r1, r3, #24
	orr	r1, r1, r5, lsl #8
	ldr	fp, .L27+8
	ubfx	r4, r1, #0, #20
	tst	r3, #8388608
	ldr	r1, .L27
	str	r4, [r2, #40]
	sub	sp, sp, #52
	ubfx	lr, r3, #23, #1
	ubfx	ip, r3, #18, #1
	it	eq
	moveq	r1, fp
	ubfx	r10, r3, #22, #1
	ubfx	r8, r3, #21, #1
	ubfx	r9, r3, #20, #1
	ubfx	r7, r3, #19, #1
	ubfx	r6, r5, #12, #4
	strd	ip, r1, [sp, #12]
	strd	r9, r10, [sp, #36]
	strd	lr, r8, [sp, #28]
	strd	r5, r3, [sp, #20]
	strd	r6, r7, [sp, #4]
	str	r4, [sp]
	ldrh	r3, [r2, #44]
	ldr	r1, .L27+4
	ldr	r2, [r2, #16]
	bl	furi_string_cat_printf
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L28:
	.align	2
.L27:
	.word	.LC1
	.word	.LC3
	.word	.LC2
	.size	subghz_protocol_decoder_honeywell_get_string, .-subghz_protocol_decoder_honeywell_get_string
	.section	.text.subghz_protocol_decoder_honeywell_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_deserialize, %function
subghz_protocol_decoder_honeywell_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	adds	r0, r0, #16
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L29
	ldrh	r3, [r4, #44]
	cmp	r3, #64
	beq	.L29
	cmp	r3, #61
	bls	.L32
	ldrd	r2, r3, [r4, #24]
	lsrs	r5, r2, #24
	orr	r5, r5, r3, lsl #8
	ubfx	r1, r2, #8, #16
	bic	r3, r3, #-16777216
	orr	r1, r1, r5, lsl #16
	bic	r3, r3, #255
	orr	r3, r3, r1, lsr #24
	and	r2, r2, #255
	orr	r3, r3, #-16777216
	orr	r2, r2, r1, lsl #8
	strd	r2, r3, [r4, #24]
	movs	r3, #64
	strh	r3, [r4, #44]	@ movhi
.L29:
	pop	{r3, r4, r5, pc}
.L32:
	mvn	r0, #10
	b	.L29
	.size	subghz_protocol_decoder_honeywell_deserialize, .-subghz_protocol_decoder_honeywell_deserialize
	.section	.rodata.subghz_protocol_encoder_honeywell_add_duration_to_upload.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"SubGhz: ManchesterEncoderResult is incorrect.\000"
	.section	.text.subghz_protocol_encoder_honeywell_add_duration_to_upload,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_add_duration_to_upload, %function
subghz_protocol_encoder_honeywell_add_duration_to_upload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bls	.L41
	ldr	ip, .L42+8
	.syntax unified
	sukima316:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	ldr	r2, .L42
	ldr	r3, .L42+4
	ldrb	r2, [r2, r0]	@ zero_extendqisi2
	ldrh	r3, [r3, r0, lsl #1]
	cmp	r2, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #2
	orr	r0, r3, r0, lsl #30
	pop	{r3, pc}
.L43:
	.align	2
.L42:
	.word	CSWTCH.37
	.word	CSWTCH.36
	.word	.LC4
	.size	subghz_protocol_encoder_honeywell_add_duration_to_upload, .-subghz_protocol_encoder_honeywell_add_duration_to_upload
	.section	.rodata.subghz_protocol_encoder_honeywell_deserialize.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Deserialize error\000"
.LC6:
	.ascii	"SubGhzProtocolHoneywell\000"
.LC7:
	.ascii	"Repeat\000"
.LC8:
	.ascii	"Rewind error\000"
	.section	.text.subghz_protocol_encoder_honeywell_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_deserialize, %function
subghz_protocol_encoder_honeywell_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	adds	r0, r0, #8
	mov	r8, r1
	bl	subghz_block_generic_deserialize
	mov	r7, r0
	cbz	r0, .L45
	ldr	r2, .L55
.L54:
	ldr	r1, .L55+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r7, #-1
.L44:
	mov	r0, r7
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L45:
	ldr	r1, .L55+8
	movs	r3, #1
	add	r2, r4, #60
	mov	r0, r8
	bl	flipper_format_read_uint32
	add	r0, sp, #4
	bl	manchester_encoder_reset
	movs	r6, #62
	mov	r5, r7
.L48:
	ldrd	r1, r0, [r4, #16]
	rsb	r2, r6, #32
	lsl	r2, r0, r2
	sub	r3, r6, #32
	lsrs	r1, r1, r6
	lsr	r3, r0, r3
	orrs	r1, r1, r2
	orrs	r1, r1, r3
	add	r2, sp, #3
	and	r1, r1, #1
	add	r0, sp, #4
	bl	manchester_encoder_advance
	rsb	r10, r6, #32
	sub	fp, r6, #32
	cmp	r0, #0
	bne	.L52
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_honeywell_add_duration_to_upload
	ldr	r3, [r4, #72]
	str	r0, [r3, r5, lsl #2]
	ldrd	r1, r3, [r4, #16]
	lsl	r10, r3, r10
	lsrs	r1, r1, r6
	orr	r1, r1, r10
	lsr	r3, r3, fp
	orrs	r1, r1, r3
	add	r2, sp, #3
	and	r1, r1, #1
	add	r0, sp, #4
	add	r9, r5, #1
	bl	manchester_encoder_advance
.L47:
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_honeywell_add_duration_to_upload
	ldr	r3, [r4, #72]
	subs	r6, r6, #1
	str	r0, [r3, r9, lsl #2]
	add	r5, r9, #1
	lsl	r10, r9, #2
	bcs	.L48
	add	r0, sp, #4
	bl	manchester_encoder_finish
	bl	subghz_protocol_encoder_honeywell_add_duration_to_upload
	ldr	r6, [r4, #72]
	add	r10, r10, #4
	str	r0, [r6, r10]
	ubfx	r0, r0, #24, #8
	and	r3, r0, #192
	cmp	r3, #128
	it	eq
	addeq	r5, r9, #2
	ldr	r3, .L55+12
	str	r3, [r6, r5, lsl #2]
	adds	r5, r5, #1
	str	r5, [r4, #68]
	mov	r0, r8
	bl	flipper_format_rewind
	cbnz	r0, .L50
	ldr	r2, .L55+16
	b	.L54
.L52:
	mov	r9, r5
	b	.L47
.L50:
	movs	r3, #1
	strb	r3, [r4, #56]
	b	.L44
.L56:
	.align	2
.L55:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	1073825824
	.word	.LC8
	.size	subghz_protocol_encoder_honeywell_deserialize, .-subghz_protocol_encoder_honeywell_deserialize
	.section	.text.subghz_protocol_honeywell_crc16,"ax",%progbits
	.align	1
	.global	subghz_protocol_honeywell_crc16
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_honeywell_crc16, %function
subghz_protocol_honeywell_crc16:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	add	r1, r1, r0
	mov	r4, r0
	mov	r0, r3
.L58:
	cmp	r4, r1
	bne	.L62
	pop	{r4, r5, pc}
.L62:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	movs	r5, #8
	eor	r0, r0, r3, lsl #8
.L61:
	tst	r0, #32768
	lsl	r3, r0, #1
	itte	ne
	uxthne	r3, r3
	eorne	r0, r3, r2
	uxtheq	r0, r3
	subs	r5, r5, #1
	bne	.L61
	b	.L58
	.size	subghz_protocol_honeywell_crc16, .-subghz_protocol_honeywell_crc16
	.section	.text.subghz_protocol_decoder_honeywell_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_feed, %function
subghz_protocol_decoder_honeywell_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbnz	r1, .L65
	cmp	r2, #142
	bhi	.L66
	rsb	r2, r2, #143
	cmp	r2, #50
	bls	.L67
.L68:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #72]
	movs	r3, #0
	strb	r3, [r4, #80]
	b	.L64
.L66:
	sub	r3, r2, #143
	cmp	r3, #50
	bls	.L67
	cmp	r2, #280
	ite	cc
	rsbcc	r2, r2, #280
	subcs	r2, r2, #280
	cmp	r2, #101
	bhi	.L68
	movs	r1, #4
	b	.L67
.L65:
	cmp	r2, #142
	bhi	.L71
	rsb	r2, r2, #143
	cmp	r2, #50
	bhi	.L68
.L88:
	movs	r1, #2
	b	.L67
.L71:
	sub	r3, r2, #143
	cmp	r3, #50
	bls	.L88
	cmp	r2, #280
	ite	cc
	rsbcc	r2, r2, #280
	subcs	r2, r2, #280
	cmp	r2, #101
	bhi	.L68
	movs	r1, #6
.L67:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #3
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L64
	ldrd	r5, r3, [r4, #72]
	ldrb	r2, [sp, #3]	@ zero_extendqisi2
	adds	r5, r5, r5
	orr	r5, r5, r2
	ldrb	r2, [r4, #80]	@ zero_extendqisi2
	add	r2, r2, #1
	uxtb	r2, r2
	adcs	r3, r3, r3
	cmp	r2, #61
	strd	r5, r3, [r4, #72]
	strb	r2, [r4, #80]
	bls	.L64
	lsrs	r1, r3, #16
	bic	r6, r1, #16384
	movw	r0, #16382
	cmp	r6, r0
	beq	.L77
	movw	r0, #65534
	cmp	r1, r0
	bne	.L78
.L77:
	lsrs	r2, r5, #16
	lsrs	r7, r5, #24
	lsrs	r6, r3, #8
	orr	r7, r7, r3, lsl #8
	strb	r3, [sp, #5]
	strb	r2, [sp, #7]
	ubfx	r2, r3, #12, #4
	movw	r3, #1044
	lsrs	r3, r3, r2
	ands	r3, r3, #1
	strb	r6, [sp, #4]
	strb	r7, [sp, #6]
	beq	.L79
	movs	r3, #0
	movw	r2, #32848
.L92:
	movs	r1, #4
	add	r0, sp, r1
	bl	subghz_protocol_honeywell_crc16
	uxth	r3, r5
	cmp	r3, r0
	bne	.L68
	ubfx	r2, r5, #8, #16
	uxth	r3, r6
	orr	r2, r2, r7, lsl #16
	lsls	r3, r3, #8
	orr	r3, r3, r2, lsr #24
	and	r5, r5, #255
	orr	r3, r3, #-16777216
	orr	r5, r5, r2, lsl #8
	strd	r5, r3, [r4, #24]
	movs	r3, #64
	strh	r3, [r4, #44]	@ movhi
	ldr	r3, [r4, #4]
	cmp	r3, #0
	beq	.L68
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L68
.L79:
	cmp	r2, #8
	bne	.L68
	movw	r2, #32773
	b	.L92
.L78:
	cmp	r2, #63
	bhi	.L68
.L64:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	subghz_protocol_decoder_honeywell_feed, .-subghz_protocol_decoder_honeywell_feed
	.section	.rodata.CSWTCH.37,"a"
	.type	CSWTCH.37, %object
	.size	CSWTCH.37, 4
CSWTCH.37:
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.section	.rodata.CSWTCH.36,"a"
	.align	1
	.type	CSWTCH.36, %object
	.size	CSWTCH.36, 8
CSWTCH.36:
	.short	143
	.short	280
	.short	280
	.short	143
	.global	subghz_protocol_honeywell
	.section	.rodata.subghz_protocol_honeywell,"a"
	.align	2
	.type	subghz_protocol_honeywell, %object
	.size	subghz_protocol_honeywell, 20
subghz_protocol_honeywell:
	.word	.LC0
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_honeywell_encoder
	.word	subghz_protocol_honeywell_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_honeywell_encoder
	.section	.rodata.subghz_protocol_honeywell_encoder,"a"
	.align	2
	.type	subghz_protocol_honeywell_encoder, %object
	.size	subghz_protocol_honeywell_encoder, 20
subghz_protocol_honeywell_encoder:
	.word	subghz_protocol_encoder_honeywell_alloc
	.word	subghz_protocol_encoder_honeywell_free
	.word	subghz_protocol_encoder_honeywell_deserialize
	.word	subghz_protocol_encoder_honeywell_stop
	.word	subghz_protocol_encoder_honeywell_yield
	.global	subghz_protocol_honeywell_decoder
	.section	.rodata.subghz_protocol_honeywell_decoder,"a"
	.align	2
	.type	subghz_protocol_honeywell_decoder, %object
	.size	subghz_protocol_honeywell_decoder, 40
subghz_protocol_honeywell_decoder:
	.word	subghz_protocol_decoder_honeywell_alloc
	.word	subghz_protocol_decoder_honeywell_free
	.word	subghz_protocol_decoder_honeywell_feed
	.word	subghz_protocol_decoder_honeywell_reset
	.word	0
	.word	subghz_protocol_decoder_honeywell_get_string
	.word	subghz_protocol_decoder_honeywell_serialize
	.word	subghz_protocol_decoder_honeywell_deserialize
	.word	subghz_protocol_decoder_honeywell_get_hash_data
	.word	0
