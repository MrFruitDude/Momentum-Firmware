@ Main firmware build of lib/subghz/protocols/came_atomo.c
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
	.file	"came_atomo.c"
	.text
	.section	.text.subghz_protocol_encoder_came_atomo_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_atomo_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_atomo_stop, %function
subghz_protocol_encoder_came_atomo_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_came_atomo_stop, .-subghz_protocol_encoder_came_atomo_stop
	.section	.text.subghz_protocol_encoder_came_atomo_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_atomo_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_atomo_yield, %function
subghz_protocol_encoder_came_atomo_yield:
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
	.size	subghz_protocol_encoder_came_atomo_yield, .-subghz_protocol_encoder_came_atomo_yield
	.section	.rodata.subghz_protocol_encoder_came_atomo_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"CAME Atomo\000"
	.section	.text.subghz_protocol_encoder_came_atomo_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_atomo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_atomo_alloc, %function
subghz_protocol_encoder_came_atomo_alloc:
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
	mov	r3, #900
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #3600
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	subghz_protocol_came_atomo
	.word	.LC0
	.size	subghz_protocol_encoder_came_atomo_alloc, .-subghz_protocol_encoder_came_atomo_alloc
	.section	.text.subghz_protocol_decoder_came_atomo_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_alloc, %function
subghz_protocol_decoder_came_atomo_alloc:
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
	.word	subghz_protocol_came_atomo
	.word	.LC0
	.size	subghz_protocol_decoder_came_atomo_alloc, .-subghz_protocol_decoder_came_atomo_alloc
	.section	.text.subghz_protocol_encoder_came_atomo_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_atomo_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_atomo_free, %function
subghz_protocol_encoder_came_atomo_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_came_atomo_free, .-subghz_protocol_encoder_came_atomo_free
	.section	.text.subghz_protocol_decoder_came_atomo_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_free, %function
subghz_protocol_decoder_came_atomo_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_came_atomo_free, .-subghz_protocol_decoder_came_atomo_free
	.section	.text.subghz_protocol_decoder_came_atomo_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_serialize, %function
subghz_protocol_decoder_came_atomo_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_came_atomo_serialize, .-subghz_protocol_decoder_came_atomo_serialize
	.section	.rodata.subghz_protocol_encoder_came_atomo_add_duration_to_upload.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"SubGhz: ManchesterEncoderResult is incorrect.\000"
.LC2:
	.ascii	"SubGhzProtocoCameAtomo\000"
	.section	.text.subghz_protocol_encoder_came_atomo_add_duration_to_upload,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_atomo_add_duration_to_upload, %function
subghz_protocol_encoder_came_atomo_add_duration_to_upload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bhi	.L23
	ldr	r2, .L26
	ldr	r3, .L26+4
	ldrb	r2, [r2, r0]	@ zero_extendqisi2
	ldrh	r3, [r3, r0, lsl #1]
	cmp	r2, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #2
.L24:
	orr	r0, r3, r0, lsl #30
	pop	{r3, pc}
.L23:
	movs	r0, #2
	ldr	r2, .L26+8
	ldr	r1, .L26+12
	bl	furi_log_print_format
	movs	r3, #0
	movs	r0, #1
	b	.L24
.L27:
	.align	2
.L26:
	.word	CSWTCH.61
	.word	CSWTCH.60
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_encoder_came_atomo_add_duration_to_upload, .-subghz_protocol_encoder_came_atomo_add_duration_to_upload
	.section	.rodata.subghz_protocol_decoder_came_atomo_deserialize.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Deserialize error\000"
.LC4:
	.ascii	"Wrong number of bits in key\000"
.LC5:
	.ascii	"Rewind error\000"
.LC6:
	.ascii	"CounterMode\000"
	.section	.text.subghz_protocol_decoder_came_atomo_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_deserialize, %function
subghz_protocol_decoder_came_atomo_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	mov	r4, r0
	cbz	r0, .L29
	ldr	r2, .L35
	ldr	r1, .L35+4
	movs	r0, #2
	bl	furi_log_print_format
.L28:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L29:
	ldrh	r3, [r6, #68]
	cmp	r3, #62
	beq	.L31
	ldr	r2, .L35+8
	ldr	r1, .L35+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #10
	b	.L28
.L31:
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L32
	ldr	r2, .L35+12
	ldr	r1, .L35+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r4, #-1
	b	.L28
.L32:
	ldr	r1, .L35+16
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L34
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
.L33:
	ldr	r2, .L35+20
	strb	r3, [r2]
	b	.L28
.L34:
	mov	r3, r4
	b	.L33
.L36:
	.align	2
.L35:
	.word	.LC3
	.word	.LC2
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	came_atomo_counter_mode
	.size	subghz_protocol_decoder_came_atomo_deserialize, .-subghz_protocol_decoder_came_atomo_deserialize
	.section	.text.subghz_protocol_decoder_came_atomo_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_reset, %function
subghz_protocol_decoder_came_atomo_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	add	r2, r0, #88
	movs	r1, #8
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	b	manchester_advance
	.size	subghz_protocol_decoder_came_atomo_reset, .-subghz_protocol_decoder_came_atomo_reset
	.section	.text.subghz_protocol_decoder_came_atomo_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_feed, %function
subghz_protocol_decoder_came_atomo_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbz	r3, .L39
	cmp	r3, #1
	beq	.L40
.L38:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L39:
	cmp	r1, #0
	bne	.L38
	movw	r3, #11999
	cmp	r2, r3
	bhi	.L42
	rsb	r2, r2, #11968
	adds	r2, r2, #32
	movw	r3, #4999
.L71:
	cmp	r2, r3
	bhi	.L38
.L43:
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #24]
	movs	r3, #1
	str	r3, [r4, #16]
.L72:
	add	r5, r4, #88
	strb	r3, [r4, #32]
	mov	r2, r5
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #8
	bl	manchester_advance
	movs	r3, #0
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	mov	r2, r5
	mov	r1, r3
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	manchester_advance
.L42:
	movw	r3, #21699
	cmp	r2, r3
	bls	.L43
	ldr	r3, .L73
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #71680
	subhi	r2, r2, #71680
	addls	r2, r2, #320
	subhi	r2, r2, #320
	movw	r3, #9999
	b	.L71
.L40:
	cbnz	r1, .L46
	cmp	r2, #600
	bcs	.L47
	rsb	r2, r2, #600
	cmp	r2, #249
	bls	.L48
.L49:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L38
.L47:
	sub	r3, r2, #600
	cmp	r3, #249
	bls	.L48
	cmp	r2, #1200
	bcs	.L50
	rsb	r2, r2, #1200
	cmp	r2, #249
	bhi	.L49
.L61:
	movs	r1, #4
	b	.L48
.L50:
	sub	r3, r2, #1200
	cmp	r3, #249
	bls	.L61
	movw	r3, #2649
	cmp	r2, r3
	bls	.L49
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #62
	bne	.L52
	ldrd	r0, [r0, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L52
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L52:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #1
	b	.L72
.L46:
	cmp	r2, #600
	bcs	.L54
	rsb	r2, r2, #600
	cmp	r2, #249
	bhi	.L49
.L63:
	movs	r1, #2
	b	.L48
.L54:
	sub	r3, r2, #600
	cmp	r3, #249
	bls	.L63
	cmp	r2, #1200
	ite	cc
	rsbcc	r2, r2, #1200
	subcs	r2, r2, #1200
	cmp	r2, #249
	bhi	.L49
	movs	r1, #6
.L48:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L38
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
	b	.L38
.L74:
	.align	2
.L73:
	.word	71999
	.size	subghz_protocol_decoder_came_atomo_feed, .-subghz_protocol_decoder_came_atomo_feed
	.section	.text.subghz_protocol_decoder_came_atomo_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_get_hash_data, %function
subghz_protocol_decoder_came_atomo_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_came_atomo_get_hash_data, .-subghz_protocol_decoder_came_atomo_get_hash_data
	.section	.text.atomo_encrypt,"ax",%progbits
	.align	1
	.global	atomo_encrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	atomo_encrypt, %function
atomo_encrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0]	@ zero_extendqisi2
	rsbs	r3, r3, #0
	push	{r4, r5, r6, lr}
	and	r3, r3, #127
	movs	r2, #8
	movs	r5, #128
.L80:
	tst	r3, #24
	lsl	r1, r3, #1
	beq	.L77
	ubfx	r3, r3, #3, #2
	cmp	r3, #3
	it	ne
	orrne	r1, r1, #1
.L77:
	uxtb	r3, r1
	lsls	r1, r3, #24
	bpl	.L79
	lsrs	r4, r2, #3
	and	r1, r2, #7
	ldrb	r6, [r0, r4]	@ zero_extendqisi2
	asr	r1, r5, r1
	eors	r1, r1, r6
	strb	r1, [r0, r4]
.L79:
	adds	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #59
	bne	.L80
	ldrb	r3, [r0]	@ zero_extendqisi2
	eor	r3, r3, #5
	and	r3, r3, #127
	strb	r3, [r0]
	pop	{r4, r5, r6, pc}
	.size	atomo_encrypt, .-atomo_encrypt
	.section	.text.subghz_protocol_came_atomo_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_came_atomo_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_came_atomo_create_data, %function
subghz_protocol_came_atomo_create_data:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	movs	r1, #1
	strb	r1, [r0, #54]
	movs	r1, #62
	str	r2, [r0, #48]
	str	r3, [r0, #56]
	movs	r0, #126
	strh	r1, [r4, #52]	@ movhi
	lsrs	r1, r2, #24
	lsls	r2, r2, #8
	strb	r0, [r4, #60]
	strb	r0, [sp]
	strb	r3, [sp, #2]
	lsrs	r0, r3, #8
	orr	r1, r1, r3, lsl #8
	lsrs	r3, r2, #24
	orr	r1, r1, #2113929216
	strb	r3, [sp, #4]
	lsrs	r3, r2, #16
	strd	r2, r1, [r4, #40]
	strb	r0, [sp, #1]
	strb	r3, [sp, #5]
	lsrs	r2, r2, #8
	movs	r3, #0
	mov	r0, sp
	strb	r1, [sp, #3]
	strb	r2, [sp, #6]
	strb	r3, [sp, #7]
	bl	atomo_encrypt
	ldr	r3, [sp, #4]
	ldr	r2, [sp]
	rev	r3, r3
	rev	r2, r2
	mvns	r3, r3
	mvns	r2, r2
	lsrs	r3, r3, #4
	orr	r3, r3, r2, lsl #28
	lsrs	r2, r2, #4
	strd	r3, r2, [r4, #32]
	mov	r1, r5
	ldr	r2, [sp, #24]
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	subghz_protocol_came_atomo_create_data, .-subghz_protocol_came_atomo_create_data
	.section	.text.atomo_decrypt,"ax",%progbits
	.align	1
	.global	atomo_decrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	atomo_decrypt, %function
atomo_decrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0]	@ zero_extendqisi2
	eor	r3, r3, #5
	and	r3, r3, #127
	strb	r3, [r0]
	rsbs	r3, r3, #0
	push	{r4, r5, r6, lr}
	and	r3, r3, #127
	movs	r2, #8
	movs	r5, #128
.L93:
	tst	r3, #24
	lsl	r1, r3, #1
	beq	.L90
	ubfx	r3, r3, #3, #2
	cmp	r3, #3
	it	ne
	orrne	r1, r1, #1
.L90:
	uxtb	r3, r1
	lsls	r1, r3, #24
	bpl	.L92
	lsrs	r4, r2, #3
	and	r1, r2, #7
	ldrb	r6, [r0, r4]	@ zero_extendqisi2
	asr	r1, r5, r1
	eors	r1, r1, r6
	strb	r1, [r0, r4]
.L92:
	adds	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #59
	bne	.L93
	pop	{r4, r5, r6, pc}
	.size	atomo_decrypt, .-atomo_decrypt
	.section	.text.subghz_protocol_came_atomo_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_came_atomo_remote_controller, %function
subghz_protocol_came_atomo_remote_controller:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r2, r3, [r0, #8]
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mvns	r3, r3
	mvns	r2, r2
	lsls	r3, r3, #4
	orr	r3, r3, r2, lsr #28
	lsrs	r1, r3, #24
	lsls	r2, r2, #4
	strb	r1, [sp]
	lsrs	r1, r3, #16
	strd	r2, r3, [r0, #8]
	mov	r4, r0
	rev	r2, r2
	strb	r1, [sp, #1]
	mov	r0, sp
	lsrs	r1, r3, #8
	strb	r1, [sp, #2]
	strb	r3, [sp, #3]
	str	r2, [sp, #4]
	bl	atomo_decrypt
	ldrh	r2, [sp, #1]	@ unaligned
	ldr	r1, [sp, #3]	@ unaligned
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	ldrb	ip, [sp]	@ zero_extendqisi2
	ldrb	r3, [sp, #1]	@ zero_extendqisi2
	ldrb	r6, [sp, #2]	@ zero_extendqisi2
	ldrb	lr, [sp, #3]	@ zero_extendqisi2
	ldrb	r7, [sp, #4]	@ zero_extendqisi2
	ldrb	r5, [sp, #6]	@ zero_extendqisi2
	strb	ip, [r4, #36]
	rev	r1, r1
	rev16	r2, r2
	uxth	r2, r2
	str	r1, [r4, #24]
	lsrs	r1, r0, #4
	str	r2, [r4, #32]
	ldrb	r2, [sp, #5]	@ zero_extendqisi2
	bne	.L102
	movs	r1, #1
.L112:
	strb	r1, [r4, #30]
.L103:
	lsls	r3, r3, #16
	lsls	r2, r2, #16
	orr	r3, r3, ip, lsl #24
	orr	r2, r2, r7, lsl #24
	orr	r3, r3, lr
	orrs	r2, r2, r0
	orr	r3, r3, r6, lsl #8
	orr	r2, r2, r5, lsl #8
	strd	r2, r3, [r4, #16]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L110
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L110:
	movs	r0, #4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	subghz_custom_btn_set_max
.L102:
	subs	r1, r1, #2
	cmp	r1, #12
	bhi	.L103
	adr	r8, .L105
	ldr	pc, [r8, r1, lsl #2]
	.p2align 2
.L105:
	.word	.L109+1
	.word	.L103+1
	.word	.L108+1
	.word	.L103+1
	.word	.L107+1
	.word	.L103+1
	.word	.L103+1
	.word	.L103+1
	.word	.L103+1
	.word	.L103+1
	.word	.L106+1
	.word	.L103+1
	.word	.L104+1
	.p2align 1
.L109:
	movs	r1, #2
	b	.L112
.L108:
	movs	r1, #3
	b	.L112
.L107:
	movs	r1, #4
	b	.L112
.L106:
	movs	r1, #5
	b	.L112
.L104:
	movs	r1, #6
	b	.L112
	.size	subghz_protocol_came_atomo_remote_controller, .-subghz_protocol_came_atomo_remote_controller
	.section	.rodata.subghz_protocol_encoder_came_atomo_deserialize.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Repeat\000"
.LC8:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC9:
	.ascii	"Key\000"
.LC10:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_came_atomo_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_atomo_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_atomo_deserialize, %function
subghz_protocol_encoder_came_atomo_deserialize:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r5, r0, #24
	sub	sp, sp, #28
	mov	r4, r0
	mov	r0, r5
	mov	r7, r1
	bl	subghz_block_generic_deserialize
	mov	r8, r0
	cbz	r0, .L114
	ldr	r2, .L234
.L229:
	ldr	r1, .L234+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r8, #-1
.L113:
	mov	r0, r8
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L114:
	ldr	r1, .L234+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r7
	bl	flipper_format_read_uint32
	mov	r0, r7
	bl	flipper_format_rewind
	cbnz	r0, .L116
.L173:
	ldr	r2, .L234+12
	b	.L229
.L116:
	ldr	r1, .L234+16
	movs	r3, #1
	add	r2, sp, #12
	mov	r0, r7
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L177
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
.L117:
	ldr	r6, .L234+20
	mov	r0, r5
	strb	r3, [r6]
	bl	subghz_protocol_came_atomo_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #6]
	add	r0, sp, #8
	bl	manchester_encoder_reset
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	ldr	r3, .L234+24
	ldr	r5, .L234+28
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	cbnz	r2, .L118
	ldrb	r3, [r3, #13]	@ zero_extendqisi2
	cbz	r3, .L119
.L118:
	movs	r3, #1
	strb	r3, [r5]
.L119:
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L120
	ldrb	r2, [r5]	@ zero_extendqisi2
	cbz	r2, .L121
.L120:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L234+32
	cmp	r0, r3
	bne	.L122
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L123
.L122:
	movs	r3, #0
	add	r0, r4, #56
	strb	r3, [r5]
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L125
	ldr	r5, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r5
	cmp	r0, #65536
	bcc	.L126
.L127:
	movs	r3, #0
.L226:
	str	r3, [r4, #56]
	b	.L125
.L177:
	mov	r3, r8
	b	.L117
.L126:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L226
.L121:
	cmp	r3, #1
	bne	.L129
.L123:
	ldr	r3, [r4, #56]
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L127
	cbz	r3, .L130
	movw	r1, #65534
	cmp	r3, r1
	beq	.L130
	movw	r3, #65534
	b	.L226
.L130:
	str	r2, [r4, #56]
.L125:
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L135
	ldrb	r0, [sp, #6]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L135:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	cmp	r5, #0
	beq	.L136
	subs	r5, r5, #1
	cmp	r5, #3
	bhi	.L136
	tbb	[pc, r5]
.L138:
	.byte	(.L141-.L138)/2
	.byte	(.L140-.L138)/2
	.byte	(.L139-.L138)/2
	.byte	(.L137-.L138)/2
	.p2align 1
.L129:
	cmp	r3, #2
	bne	.L125
	ldr	r3, [r4, #56]
	sub	r2, r3, #32768
	subs	r2, r2, #123
	cmp	r2, #1
	bls	.L133
	cmp	r3, #123
	beq	.L134
	movw	r3, #32891
	b	.L226
.L133:
	movw	r2, #32892
	cmp	r3, r2
	bne	.L134
	movs	r3, #123
	b	.L226
.L134:
	adds	r3, r3, #1
	b	.L226
.L141:
	cmp	r0, #1
	beq	.L142
	subs	r2, r0, #2
	uxtb	r2, r2
	cmp	r2, #4
	bls	.L144
.L154:
	strb	r0, [sp, #6]
.L145:
	add	r0, sp, #6
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L158
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	ldr	r2, .L234+36
	ldr	r1, .L234+4
	movs	r0, #5
	bl	furi_log_print_format
.L158:
	ldr	r3, [r4, #20]
	ldr	r1, .L234+40
	ldr	r2, .L234+44
	strd	r1, r2, [r3]
	mov	r9, #0
	movs	r5, #2
.L172:
	ldr	r3, [r4, #56]
	strb	r3, [sp, #18]
	lsrs	r2, r3, #8
	strb	r2, [sp, #17]
	ldrd	r3, r2, [r4, #40]
	strb	r2, [sp, #19]
	lsrs	r2, r3, #24
	strb	r2, [sp, #20]
	lsrs	r2, r3, #16
	strb	r2, [sp, #21]
	lsrs	r3, r3, #8
	ldrb	r2, [sp, #6]	@ zero_extendqisi2
	strb	r3, [sp, #22]
	uxtb	r3, r9
	lsls	r2, r2, #4
	subs	r3, r3, #1
	uxtb	r2, r2
	cmp	r3, #6
	bhi	.L178
	tbh	[pc, r3, lsl #1]
.L161:
	.2byte	(.L167-.L161)/2
	.2byte	(.L166-.L161)/2
	.2byte	(.L165-.L161)/2
	.2byte	(.L164-.L161)/2
	.2byte	(.L163-.L161)/2
	.2byte	(.L162-.L161)/2
	.2byte	(.L160-.L161)/2
	.p2align 1
.L140:
	cmp	r0, #2
	bhi	.L146
	cmp	r0, #0
	beq	.L154
.L147:
	movs	r3, #4
	b	.L228
.L146:
	subs	r2, r0, #3
	uxtb	r2, r2
	cmp	r2, #3
	bhi	.L154
.L142:
	movs	r3, #2
.L228:
	strb	r3, [sp, #6]
	b	.L145
.L139:
	cmp	r0, #4
	beq	.L147
	bhi	.L149
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #2
.L227:
	bhi	.L154
.L151:
	movs	r3, #6
	b	.L228
.L149:
	subs	r2, r0, #5
	uxtb	r2, r2
	cmp	r2, #1
	b	.L227
.L137:
	cmp	r0, #5
	beq	.L152
	bhi	.L153
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #3
	bhi	.L154
.L155:
	movs	r3, #12
	b	.L228
.L153:
	cmp	r0, #6
	beq	.L155
	b	.L154
.L136:
	cmp	r0, #1
	strb	r0, [sp, #6]
	bne	.L156
.L144:
	movs	r3, #0
	b	.L228
.L156:
	subs	r3, r0, #2
	cmp	r3, #4
	bhi	.L145
	adr	r2, .L157
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L157:
	.word	.L142+1
	.word	.L147+1
	.word	.L151+1
	.word	.L155+1
	.word	.L152+1
	.p2align 1
.L152:
	movs	r3, #14
	b	.L228
.L235:
	.align	2
.L234:
	.word	.LC3
	.word	.LC2
	.word	.LC7
	.word	.LC5
	.word	.LC6
	.word	came_atomo_counter_mode
	.word	subghz_block_generic_global
	.word	bypass
	.word	-2147483647
	.word	.LC8
	.word	-2147465648
	.word	1073813824
.L167:
	movs	r3, #30
.L159:
	add	r0, sp, #16
	strb	r2, [sp, #23]
	strb	r3, [sp, #16]
	bl	atomo_encrypt
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #16]
	rev	r3, r3
	rev	r2, r2
	mvns	r3, r3
	mvns	r2, r2
	lsrs	r3, r3, #4
	orr	r3, r3, r2, lsl #28
	lsrs	r2, r2, #4
	strd	r3, r2, [r4, #32]
	ldr	r3, [r4, #20]
	ldr	r2, .L236
	str	r2, [r3, r5, lsl #2]
	adds	r6, r5, #2
	add	r3, r3, r5, lsl #2
	ldrh	r5, [r4, #52]
	ldr	r2, .L236+4
	str	r2, [r3, #4]
	subs	r5, r5, #2
	uxtb	r5, r5
	subs	r5, r5, #1
.L168:
	adds	r3, r5, #1
	add	r10, r6, #1
	lsl	fp, r6, #2
	bne	.L170
	add	r0, sp, #8
	bl	manchester_encoder_finish
	bl	subghz_protocol_encoder_came_atomo_add_duration_to_upload
	ldr	r2, [r4, #20]
	ldr	r1, [r4, #20]
	str	r0, [r2, r6, lsl #2]
	ldr	r2, [r1, r6, lsl #2]
	ldr	r3, .L236+8
	ubfx	r2, r2, #24, #8
	and	r2, r2, #192
	cmp	r2, #128
	it	ne
	movne	r10, r6
	add	r9, r9, #1
	cmp	r9, #8
	str	r3, [r1, r10, lsl #2]
	add	r5, r10, #1
	bne	.L172
	ldrb	r3, [r4, #60]	@ zero_extendqisi2
	str	r5, [r4, #16]
	adds	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r4, #60]
	strb	r3, [sp, #16]
	ldr	r3, [r4, #56]
	strb	r3, [sp, #18]
	lsrs	r2, r3, #8
	strb	r2, [sp, #17]
	ldrd	r3, r2, [r4, #40]
	strb	r2, [sp, #19]
	lsrs	r2, r3, #24
	strb	r2, [sp, #20]
	lsrs	r2, r3, #16
	lsrs	r3, r3, #8
	strb	r3, [sp, #22]
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	strb	r2, [sp, #21]
	lsls	r3, r3, #4
	add	r0, sp, #16
	strb	r3, [sp, #23]
	bl	atomo_encrypt
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #16]
	rev	r3, r3
	rev	r2, r2
	mvns	r3, r3
	mvns	r2, r2
	lsrs	r3, r3, #4
	orr	r3, r3, r2, lsl #28
	lsrs	r2, r2, #4
	strd	r3, r2, [r4, #32]
	mov	r0, r7
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L173
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	ldrd	ip, r6, [r4, #32]
	add	r5, sp, #24
.L174:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, ip, r3
	lsl	r0, r6, r0
	orrs	r2, r2, r0
	lsr	r1, r6, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r5, #-1]!
	bne	.L174
	ldr	r1, .L236+12
	movs	r3, #8
	add	r2, sp, #16
	mov	r0, r7
	bl	flipper_format_update_hex
	cmp	r0, #0
	bne	.L175
	ldr	r2, .L236+16
	b	.L229
.L166:
	movs	r3, #125
	b	.L159
.L165:
	movs	r3, #126
	b	.L159
.L164:
	movs	r3, #127
	b	.L159
.L163:
	movs	r3, #0
	b	.L159
.L162:
	movs	r3, #1
	b	.L159
.L160:
	movs	r3, #3
	b	.L159
.L178:
	movs	r3, #10
	b	.L159
.L170:
	ldrd	r1, r3, [r4, #32]
	rsb	r0, r5, #32
	lsl	r0, r3, r0
	sub	r2, r5, #32
	lsrs	r1, r1, r5
	orrs	r1, r1, r0
	lsr	r2, r3, r2
	orrs	r1, r1, r2
	mvns	r1, r1
	add	r2, sp, #7
	and	r1, r1, #1
	add	r0, sp, #8
	bl	manchester_encoder_advance
	cbnz	r0, .L169
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_came_atomo_add_duration_to_upload
	ldrd	r1, r6, [r4, #32]
	ldr	r2, [r4, #20]
	str	r0, [r2, fp]
	rsb	r0, r5, #32
	lsl	r0, r6, r0
	sub	r2, r5, #32
	lsrs	r1, r1, r5
	lsr	r2, r6, r2
	orrs	r1, r1, r0
	orrs	r1, r1, r2
	mvns	r1, r1
	add	r2, sp, #7
	and	r1, r1, #1
	add	r0, sp, #8
	bl	manchester_encoder_advance
	mov	r6, r10
.L169:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_came_atomo_add_duration_to_upload
	ldr	r3, [r4, #20]
	add	fp, r6, #1
	str	r0, [r3, r6, lsl #2]
	subs	r5, r5, #1
	mov	r6, fp
	b	.L168
.L175:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L113
.L237:
	.align	2
.L236:
	.word	-2147482448
	.word	1073742424
	.word	1073809824
	.word	.LC9
	.word	.LC10
	.size	subghz_protocol_encoder_came_atomo_deserialize, .-subghz_protocol_encoder_came_atomo_deserialize
	.section	.rodata.subghz_protocol_decoder_came_atomo_get_string.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"%s %db\015\012Key:%08lX%08lX\015\012Sn:0x%08lX     "
	.ascii	"  Btn:%01X\015\012Cnt:%04lX\015\012Btn_Cnt:0x%02X\000"
	.section	.text.subghz_protocol_decoder_came_atomo_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_get_string, %function
subghz_protocol_decoder_came_atomo_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #28
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_came_atomo_remote_controller
	ldr	r3, .L239
	ldr	r1, [r4, #72]
	str	r1, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	mov	r7, #260
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	strh	r7, [r3, #14]	@ movhi
	ldrb	r3, [r4, #76]	@ zero_extendqisi2
	ldrd	r6, r0, [r4, #48]
	strd	r1, r3, [sp, #16]
	str	r2, [sp, #12]
	ldr	r3, [r4, #64]
	str	r0, [sp]
	strd	r6, r3, [sp, #4]
	ldr	r1, .L239+4
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L240:
	.align	2
.L239:
	.word	subghz_block_generic_global
	.word	.LC11
	.size	subghz_protocol_decoder_came_atomo_get_string, .-subghz_protocol_decoder_came_atomo_get_string
	.section	.rodata.CSWTCH.61,"a"
	.type	CSWTCH.61, %object
	.size	CSWTCH.61, 4
CSWTCH.61:
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.section	.rodata.CSWTCH.60,"a"
	.align	1
	.type	CSWTCH.60, %object
	.size	CSWTCH.60, 8
CSWTCH.60:
	.short	600
	.short	1200
	.short	1200
	.short	600
	.global	subghz_protocol_came_atomo
	.section	.rodata.subghz_protocol_came_atomo,"a"
	.align	2
	.type	subghz_protocol_came_atomo, %object
	.size	subghz_protocol_came_atomo, 20
subghz_protocol_came_atomo:
	.word	.LC0
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_came_atomo_encoder
	.word	subghz_protocol_came_atomo_decoder
	.space	4
	.global	subghz_protocol_came_atomo_encoder
	.section	.rodata.subghz_protocol_came_atomo_encoder,"a"
	.align	2
	.type	subghz_protocol_came_atomo_encoder, %object
	.size	subghz_protocol_came_atomo_encoder, 20
subghz_protocol_came_atomo_encoder:
	.word	subghz_protocol_encoder_came_atomo_alloc
	.word	subghz_protocol_encoder_came_atomo_free
	.word	subghz_protocol_encoder_came_atomo_deserialize
	.word	subghz_protocol_encoder_came_atomo_stop
	.word	subghz_protocol_encoder_came_atomo_yield
	.global	subghz_protocol_came_atomo_decoder
	.section	.rodata.subghz_protocol_came_atomo_decoder,"a"
	.align	2
	.type	subghz_protocol_came_atomo_decoder, %object
	.size	subghz_protocol_came_atomo_decoder, 40
subghz_protocol_came_atomo_decoder:
	.word	subghz_protocol_decoder_came_atomo_alloc
	.word	subghz_protocol_decoder_came_atomo_free
	.word	subghz_protocol_decoder_came_atomo_feed
	.word	subghz_protocol_decoder_came_atomo_reset
	.word	0
	.word	subghz_protocol_decoder_came_atomo_get_string
	.word	subghz_protocol_decoder_came_atomo_serialize
	.word	subghz_protocol_decoder_came_atomo_deserialize
	.word	subghz_protocol_decoder_came_atomo_get_hash_data
	.word	0
	.section	.bss.came_atomo_counter_mode,"aw",%nobits
	.type	came_atomo_counter_mode, %object
	.size	came_atomo_counter_mode, 1
came_atomo_counter_mode:
	.space	1
	.section	.bss.bypass,"aw",%nobits
	.type	bypass, %object
	.size	bypass, 1
bypass:
	.space	1
