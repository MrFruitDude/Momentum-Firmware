@ Main firmware build of lib/subghz/protocols/secplus_v1.c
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
	.file	"secplus_v1.c"
	.text
	.section	.text.subghz_protocol_encoder_secplus_v1_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v1_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v1_stop, %function
subghz_protocol_encoder_secplus_v1_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_secplus_v1_stop, .-subghz_protocol_encoder_secplus_v1_stop
	.section	.text.subghz_protocol_encoder_secplus_v1_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v1_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v1_yield, %function
subghz_protocol_encoder_secplus_v1_yield:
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
	.size	subghz_protocol_encoder_secplus_v1_yield, .-subghz_protocol_encoder_secplus_v1_yield
	.section	.text.subghz_protocol_decoder_secplus_v1_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_reset, %function
subghz_protocol_decoder_secplus_v1_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	subghz_protocol_decoder_secplus_v1_reset, .-subghz_protocol_decoder_secplus_v1_reset
	.section	.rodata.subghz_protocol_encoder_secplus_v1_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Security+ 1.0\000"
	.section	.text.subghz_protocol_encoder_secplus_v1_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v1_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v1_alloc, %function
subghz_protocol_encoder_secplus_v1_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #120
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	movs	r3, #128
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #512
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_secplus_v1
	.word	.LC0
	.size	subghz_protocol_encoder_secplus_v1_alloc, .-subghz_protocol_encoder_secplus_v1_alloc
	.section	.text.subghz_protocol_decoder_secplus_v1_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_alloc, %function
subghz_protocol_decoder_secplus_v1_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #136
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_secplus_v1
	.word	.LC0
	.size	subghz_protocol_decoder_secplus_v1_alloc, .-subghz_protocol_decoder_secplus_v1_alloc
	.section	.text.subghz_protocol_encoder_secplus_v1_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v1_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v1_free, %function
subghz_protocol_encoder_secplus_v1_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_secplus_v1_free, .-subghz_protocol_encoder_secplus_v1_free
	.section	.text.subghz_protocol_decoder_secplus_v1_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_free, %function
subghz_protocol_decoder_secplus_v1_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_secplus_v1_free, .-subghz_protocol_decoder_secplus_v1_free
	.section	.text.subghz_protocol_decoder_secplus_v1_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_deserialize, %function
subghz_protocol_decoder_secplus_v1_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #42
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_secplus_v1_deserialize, .-subghz_protocol_decoder_secplus_v1_deserialize
	.section	.rodata.subghz_protocol_encoder_secplus_v1_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Repeat\000"
.LC2:
	.ascii	"Encode wrong fixed data\000"
.LC3:
	.ascii	"SubGhzProtocoSecPlusV1\000"
.LC4:
	.ascii	"Encoder size upload exceeds allocated encoder buffe"
	.ascii	"r.\000"
.LC5:
	.ascii	"Encoder error, wrong bit type\000"
.LC6:
	.ascii	"Encoder error, wrong bit type.\000"
.LC7:
	.ascii	"Key\000"
.LC8:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_secplus_v1_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v1_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v1_deserialize, %function
subghz_protocol_encoder_secplus_v1_deserialize:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #42
	sub	sp, sp, #52
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cmp	r0, #0
	bne	.L23
	ldr	r1, .L61
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrd	r3, r8, [r4, #32]
	movs	r2, #16
	mov	r1, r5
	add	r0, sp, #12
	strd	r3, r5, [sp, #4]
	bl	memset
	movs	r2, #16
	mov	r1, r5
	add	r0, sp, #32
	str	r5, [sp, #28]
	bl	memset
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L61+4
	cmp	r0, r3
	mov	r7, r8
	beq	.L25
	add	r0, sp, #4
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L26
	bl	furi_hal_subghz_get_rolling_counter_mult
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [sp, #4]
	add	r3, r3, r0
	str	r3, [sp, #4]
.L26:
	ldr	r3, [sp, #4]
	cmp	r3, #-436207616
	bcs	.L27
	mov	r3, #-436207616
.L57:
	str	r3, [sp, #4]
.L27:
	ldr	r3, .L61+8
	ldr	r0, [sp, #4]
	str	r0, [r4, #32]
	cmp	r8, r3
	bls	.L29
	ldr	r2, .L61+12
	ldr	r1, .L61+16
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L23:
	mov	r0, r5
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L25:
	ldr	r3, [sp, #4]
	cmp	r3, #-436207616
	bcc	.L28
	adds	r2, r3, #2
	beq	.L28
	mvn	r3, #1
	b	.L57
.L28:
	adds	r3, r3, #1
	b	.L57
.L29:
	movs	r2, #32
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	mov	r8, #3
	movs	r3, #19
	add	ip, sp, #8
	add	r2, sp, #28
.L30:
	udiv	r1, r0, r8
	add	lr, r1, r1, lsl #1
	sub	r0, r0, lr
	strb	r0, [r3, ip]
	mov	r0, r1
	udiv	r1, r7, r8
	add	lr, r1, r1, lsl #1
	sub	r7, r7, lr
	strb	r7, [r3, r2]
	subs	r3, r3, #1
	mov	r7, r1
	bcs	.L30
	movs	r3, #0
	movs	r1, #2
	strb	r3, [r4, #72]
	strb	r1, [r4, #93]
	mov	lr, r2
	add	r7, r4, #20
	mov	r0, r4
	mov	r8, #3
.L31:
	ldrb	r1, [ip], #1	@ zero_extendqisi2
	ldrb	r9, [lr], #1	@ zero_extendqisi2
	strb	r1, [r0, #73]
	add	r1, r1, r9
	add	r3, r3, r1
	udiv	r1, r3, r8
	add	r1, r1, r1, lsl #1
	subs	r1, r3, r1
	strb	r1, [r0, #74]
	adds	r0, r0, #2
	cmp	r0, r7
	bne	.L31
	add	lr, sp, #17
	add	ip, sp, #37
	mov	r1, r4
	movs	r0, #0
	mov	r8, #3
.L32:
	ldrb	r9, [lr, #1]!	@ zero_extendqisi2
	ldrb	r3, [ip, #1]!	@ zero_extendqisi2
	strb	r9, [r1, #94]
	add	r3, r3, r9
	add	r0, r0, r3
	udiv	r3, r0, r8
	add	r3, r3, r3, lsl #1
	subs	r3, r0, r3
	strb	r3, [r1, #95]
	adds	r1, r1, #2
	cmp	r1, r7
	bne	.L32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	cmp	r0, r3, lsl #1
	lsl	r1, r3, #1
	bcs	.L33
	ldr	r2, .L61+20
.L60:
	ldr	r1, .L61+16
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L23
.L33:
	ldr	r3, [r4, #20]
	ldr	r7, .L61+24
	str	r1, [r4, #16]
	ldr	r1, .L61+28
	add	lr, r4, #72
	strd	r7, r1, [r3]
	add	r0, r3, #8
	add	r1, r3, #12
	movs	r7, #4
.L39:
	ldrb	ip, [lr, #1]!	@ zero_extendqisi2
	cmp	ip, #1
	beq	.L35
	cmp	ip, #2
	beq	.L36
	cmp	ip, #0
	bne	.L37
	ldr	ip, .L61+40
	str	ip, [r0]
	ldr	ip, .L61+28
.L58:
	str	ip, [r1]
	adds	r7, r7, #2
	cmp	r7, #44
	add	r0, r0, #8
	add	r1, r1, #8
	bne	.L39
	ldr	r1, .L61+32
	ldr	r0, .L61+36
	add	r7, r4, #113
	strd	r0, r1, [r3, #168]
	add	r1, r4, #93
	adds	r3, r3, #176
.L44:
	ldrb	r0, [r1, #1]!	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L40
	cmp	r0, #2
	beq	.L41
	cmp	r0, #0
	bne	.L42
	ldr	r0, .L61+40
	str	r0, [r3]
	ldr	r0, .L61+28
.L59:
	str	r0, [r3, #4]
	cmp	r7, r1
	add	r3, r3, #8
	bne	.L44
	movs	r3, #0
	strd	r3, r3, [sp, #28]
	ldrd	r8, lr, [r4, #32]
	add	ip, sp, #36
.L45:
	rsb	r7, r3, #32
	sub	r0, r3, #32
	lsr	r1, r8, r3
	lsl	r7, lr, r7
	orrs	r1, r1, r7
	lsr	r0, lr, r0
	adds	r3, r3, #8
	orrs	r1, r1, r0
	cmp	r3, #64
	strb	r1, [ip, #-1]!
	bne	.L45
	ldr	r1, .L61+44
	movs	r3, #8
	mov	r0, r6
	bl	flipper_format_update_hex
	cbnz	r0, .L46
	ldr	r2, .L61+48
	ldr	r1, .L61+16
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #7
	b	.L23
.L35:
	ldr	ip, .L61+56
	str	ip, [r0]
	add	ip, ip, #1073741824
	b	.L58
.L36:
	ldr	ip, .L61+60
	str	ip, [r0]
	ldr	ip, .L61+32
	b	.L58
.L37:
	ldr	r2, .L61+52
	b	.L60
.L40:
	ldr	r0, .L61+56
	str	r0, [r3]
	add	r0, r0, #1073741824
	b	.L59
.L41:
	ldr	r0, .L61+60
	str	r0, [r3]
	ldr	r0, .L61+32
	b	.L59
.L42:
	ldr	r2, .L61+64
	b	.L60
.L46:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L23
.L62:
	.align	2
.L61:
	.word	.LC1
	.word	-2147483647
	.word	-808182896
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	1073801324
	.word	-2147483148
	.word	-2147482148
	.word	1073799824
	.word	1073743324
	.word	.LC7
	.word	.LC8
	.word	.LC5
	.word	1073742824
	.word	1073742324
	.word	.LC6
	.size	subghz_protocol_encoder_secplus_v1_deserialize, .-subghz_protocol_encoder_secplus_v1_deserialize
	.section	.text.subghz_protocol_decoder_secplus_v1_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_feed, %function
subghz_protocol_decoder_secplus_v1_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, [r0, #16]
	mov	r4, r0
	cmp	r3, #3
	bhi	.L63
	tbb	[pc, r3]
.L66:
	.byte	(.L69-.L66)/2
	.byte	(.L68-.L66)/2
	.byte	(.L67-.L66)/2
	.byte	(.L65-.L66)/2
	.p2align 1
.L69:
	cmp	r1, #0
	bne	.L63
	movw	r3, #59999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #59904
	subhi	r2, r2, #59904
	addls	r2, r2, #96
	subhi	r2, r2, #96
	movw	r3, #11999
	cmp	r2, r3
	bhi	.L63
	movs	r3, #1
	movs	r1, #0
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strb	r1, [r4, #32]
	strb	r1, [r4, #88]
	strd	r2, [r4, #24]
	add	r0, r4, #90
	movs	r2, #44
	pop	{r3, r4, r5, r6, r7, lr}
	b	memset
.L68:
	cbz	r1, .L72
	cmp	r2, #500
	bcs	.L73
	rsb	r2, r2, #500
	cmp	r2, #99
	bls	.L74
.L72:
	movs	r3, #0
.L131:
	str	r3, [r4, #16]
	b	.L63
.L73:
	sub	r3, r2, #500
	cmp	r3, #99
	bhi	.L75
.L74:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r1, r4, r3
	movs	r2, #0
	strb	r2, [r4, #89]
	adds	r3, r3, #1
	strb	r2, [r1, #90]
.L130:
	strb	r3, [r4, #32]
	movs	r3, #2
	b	.L131
.L75:
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #99
	bhi	.L72
	movs	r3, #21
	strb	r3, [r4, #89]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r1, r4, r3
	movs	r2, #2
	strb	r2, [r1, #111]
	adds	r3, r3, #1
.L132:
	strb	r3, [r4, #32]
	str	r2, [r4, #16]
	b	.L63
.L67:
	cmp	r1, #0
	bne	.L72
	movw	r3, #59999
	cmp	r2, r3
	itete	ls
	rsbls	r3, r2, #59904
	subhi	r3, r2, #59904
	addls	r3, r3, #96
	subhi	r3, r3, #96
	movw	r1, #11999
	cmp	r3, r1
	bhi	.L80
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #21
	bne	.L82
	ldrb	r2, [r4, #89]	@ zero_extendqisi2
	ldrb	r3, [r4, #88]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L83
	orr	r3, r3, #1
.L128:
	strb	r3, [r4, #88]
.L84:
	ldrb	ip, [r4, #88]	@ zero_extendqisi2
	cmp	ip, #3
	bne	.L82
	movs	r5, #0
	mov	r2, r4
	add	r1, r4, #20
	mov	r7, r4
	mov	r3, r5
	mov	r0, r5
.L86:
	ldrb	r6, [r7, #91]	@ zero_extendqisi2
	add	lr, r6, r3
	ldrb	r3, [r7, #92]	@ zero_extendqisi2
	add	r0, r0, r0, lsl #1
	adds	r3, r3, #60
	sub	r3, r3, lr
	add	r0, r0, r6
	adds	r7, r7, #2
	udiv	r6, r3, ip
	add	r6, r6, r6, lsl #1
	subs	r3, r3, r6
	add	r5, r5, r5, lsl #1
	cmp	r1, r7
	add	r5, r5, r3
	add	r3, r3, lr
	bne	.L86
	movs	r3, #0
	mov	ip, #3
.L87:
	ldrb	r6, [r2, #112]	@ zero_extendqisi2
	add	r0, r0, r0, lsl #1
	add	r0, r0, r6
	add	r6, r6, r3
	ldrb	r3, [r2, #113]	@ zero_extendqisi2
	adds	r3, r3, #60
	subs	r3, r3, r6
	adds	r2, r2, #2
	udiv	r7, r3, ip
	add	r7, r7, r7, lsl #1
	subs	r3, r3, r7
	add	r5, r5, r5, lsl #1
	cmp	r1, r2
	add	r5, r5, r3
	add	r3, r3, r6
	bne	.L87
	movs	r2, #32
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	movs	r3, #42
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, r5, [r4, #48]
	cbz	r3, .L82
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L82:
	movs	r3, #1
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L63:
	pop	{r3, r4, r5, r6, r7, pc}
.L83:
	cmp	r2, #21
	bne	.L84
	orr	r3, r3, #2
	b	.L128
.L80:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L131
.L65:
	cmp	r1, #0
	beq	.L72
	ldrb	r1, [r4, #32]	@ zero_extendqisi2
	cmp	r1, #21
	bhi	.L72
	ldr	r3, [r4, #20]
	movw	r0, #1499
	cmp	r3, r0
	bhi	.L88
	rsb	r0, r3, #1496
	adds	r0, r0, #4
	cmp	r0, #300
	bcs	.L89
.L133:
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #99
	bhi	.L72
	ldrb	r2, [r4, #89]	@ zero_extendqisi2
	adds	r3, r4, r1
	add	r3, r3, r2
	movs	r2, #0
	strb	r2, [r3, #90]
	adds	r3, r1, #1
	b	.L130
.L88:
	subw	r3, r3, #1500
	cmp	r3, #300
	bcs	.L72
	b	.L133
.L89:
	cmp	r3, #1000
	bcs	.L93
	rsb	r0, r3, #1000
	cmp	r0, #199
	bls	.L94
	cmp	r3, #500
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #99
	bhi	.L72
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #300
	bcs	.L72
	ldrb	r2, [r4, #89]	@ zero_extendqisi2
	adds	r3, r4, r1
	add	r3, r3, r2
	movs	r2, #2
	strb	r2, [r3, #90]
	adds	r3, r1, #1
	b	.L132
.L93:
	cmp	r3, #1200
	beq	.L72
.L94:
	cmp	r2, #1000
	bcs	.L96
	rsb	r2, r2, #1000
	b	.L120
.L96:
	sub	r2, r2, #1000
.L120:
	cmp	r2, #199
	bhi	.L72
	ldrb	r2, [r4, #89]	@ zero_extendqisi2
	adds	r3, r4, r1
	add	r3, r3, r2
	movs	r2, #1
	strb	r2, [r3, #90]
	adds	r3, r1, r2
	b	.L130
	.size	subghz_protocol_decoder_secplus_v1_feed, .-subghz_protocol_decoder_secplus_v1_feed
	.section	.text.subghz_protocol_decoder_secplus_v1_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_get_hash_data, %function
subghz_protocol_decoder_secplus_v1_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_secplus_v1_get_hash_data, .-subghz_protocol_decoder_secplus_v1_get_hash_data
	.section	.text.subghz_protocol_decoder_secplus_v1_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_serialize, %function
subghz_protocol_decoder_secplus_v1_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_secplus_v1_serialize, .-subghz_protocol_decoder_secplus_v1_serialize
	.section	.rodata.subghz_protocol_decoder_secplus_v1_get_string.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"%s %db\015\012Key:%lX%08lX\015\012id1:%d id0:%d\000"
.LC10:
	.ascii	" pin:%d\000"
.LC11:
	.ascii	" pin:enter\000"
.LC12:
	.ascii	" #\015\012\000"
.LC13:
	.ascii	" *\015\012\000"
.LC14:
	.ascii	"\015\012\000"
.LC15:
	.ascii	"Sn:0x%08lX\015\012Cnt:%08lX SwID:0x%X\015\012\000"
.LC16:
	.ascii	" Btn:left\015\012\000"
.LC17:
	.ascii	" Btn:middle\015\012\000"
.LC18:
	.ascii	" Btn:right\015\012\000"
	.section	.text.subghz_protocol_decoder_secplus_v1_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v1_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v1_get_string, %function
subghz_protocol_decoder_secplus_v1_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrd	ip, r6, [r0, #48]
	movs	r3, #3
	mov	r5, r1
	udiv	r2, r6, r3
	add	r1, r2, r2, lsl #1
	subs	r1, r6, r1
	uxtb	r1, r1
	strb	r1, [r0, #70]
	str	ip, [r0, #72]
	mov	r4, r0
	movs	r7, #9
	udiv	r7, r6, r7
	udiv	r0, r7, r3
	add	r0, r0, r0, lsl #1
	subs	r7, r7, r0
	ldr	r0, .L150
	udiv	r3, r2, r3
	mov	lr, #1
	add	r3, r3, r3, lsl #1
	strb	lr, [r0, #10]
	strb	r1, [r0, #11]
	sub	sp, sp, #20
	subs	r2, r2, r3
	mov	lr, #32
	movs	r1, #2
	strh	r1, [r0, #14]	@ movhi
	strb	lr, [r0, #9]
	str	ip, [r0]
	strd	r7, r2, [sp, #8]
	strd	r6, ip, [sp]
	ldr	r1, .L150+4
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	movs	r3, #27
	udiv	r3, r6, r3
	cmp	r7, #0
	bne	.L138
	movw	r2, #2187
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	str	r3, [r4, #64]
	movw	r3, #19683
	movw	r2, #59049
	udiv	r2, r6, r2
	udiv	r1, r2, r3
	mls	r2, r3, r1, r2
	movw	r3, #9999
	cmp	r2, r3
	bhi	.L139
	ldr	r1, .L150+8
	mov	r0, r5
	bl	furi_string_cat_printf
.L140:
	ldr	r3, .L150+12
	udiv	r6, r6, r3
	movs	r3, #3
	udiv	r3, r6, r3
	add	r3, r3, r3, lsl #1
	subs	r6, r6, r3
	cmp	r6, #1
	bne	.L141
	ldr	r1, .L150+16
.L149:
	mov	r0, r5
	bl	furi_string_cat_printf
.L146:
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r3, [r4, #72]
	ldr	r2, [r4, #64]
	ldr	r1, .L150+20
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L139:
	movw	r3, #11029
	cmp	r2, r3
	bhi	.L140
	ldr	r1, .L150+24
	mov	r0, r5
	bl	furi_string_cat_printf
	b	.L140
.L141:
	cmp	r6, #2
	ite	eq
	ldreq	r1, .L150+28
	ldrne	r1, .L150+32
	b	.L149
.L138:
	str	r3, [r4, #64]
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L145
	ldr	r1, .L150+36
	b	.L149
.L145:
	cbnz	r3, .L147
	ldr	r1, .L150+40
	b	.L149
.L147:
	cmp	r3, #2
	bne	.L146
	ldr	r1, .L150+44
	b	.L149
.L151:
	.align	2
.L150:
	.word	subghz_block_generic_global
	.word	.LC9
	.word	.LC10
	.word	1162261467
	.word	.LC12
	.word	.LC15
	.word	.LC11
	.word	.LC13
	.word	.LC14
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.size	subghz_protocol_decoder_secplus_v1_get_string, .-subghz_protocol_decoder_secplus_v1_get_string
	.section	.text.subghz_protocol_secplus_v1_check_fixed,"ax",%progbits
	.align	1
	.global	subghz_protocol_secplus_v1_check_fixed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_secplus_v1_check_fixed, %function
subghz_protocol_secplus_v1_check_fixed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #9
	udiv	r0, r0, r3
	ldr	r3, .L153
	muls	r0, r3, r0
	cmp	r0, #1431655765
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	bx	lr
.L154:
	.align	2
.L153:
	.word	-1431655765
	.size	subghz_protocol_secplus_v1_check_fixed, .-subghz_protocol_secplus_v1_check_fixed
	.global	subghz_protocol_secplus_v1
	.section	.rodata.subghz_protocol_secplus_v1,"a"
	.align	2
	.type	subghz_protocol_secplus_v1, %object
	.size	subghz_protocol_secplus_v1, 20
subghz_protocol_secplus_v1:
	.word	.LC0
	.byte	2
	.space	1
	.short	934
	.word	subghz_protocol_secplus_v1_encoder
	.word	subghz_protocol_secplus_v1_decoder
	.space	4
	.global	subghz_protocol_secplus_v1_encoder
	.section	.rodata.subghz_protocol_secplus_v1_encoder,"a"
	.align	2
	.type	subghz_protocol_secplus_v1_encoder, %object
	.size	subghz_protocol_secplus_v1_encoder, 20
subghz_protocol_secplus_v1_encoder:
	.word	subghz_protocol_encoder_secplus_v1_alloc
	.word	subghz_protocol_encoder_secplus_v1_free
	.word	subghz_protocol_encoder_secplus_v1_deserialize
	.word	subghz_protocol_encoder_secplus_v1_stop
	.word	subghz_protocol_encoder_secplus_v1_yield
	.global	subghz_protocol_secplus_v1_decoder
	.section	.rodata.subghz_protocol_secplus_v1_decoder,"a"
	.align	2
	.type	subghz_protocol_secplus_v1_decoder, %object
	.size	subghz_protocol_secplus_v1_decoder, 40
subghz_protocol_secplus_v1_decoder:
	.word	subghz_protocol_decoder_secplus_v1_alloc
	.word	subghz_protocol_decoder_secplus_v1_free
	.word	subghz_protocol_decoder_secplus_v1_feed
	.word	subghz_protocol_decoder_secplus_v1_reset
	.word	0
	.word	subghz_protocol_decoder_secplus_v1_get_string
	.word	subghz_protocol_decoder_secplus_v1_serialize
	.word	subghz_protocol_decoder_secplus_v1_deserialize
	.word	subghz_protocol_decoder_secplus_v1_get_hash_data
	.word	0
