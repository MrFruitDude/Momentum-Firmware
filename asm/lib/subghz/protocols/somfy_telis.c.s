@ Main firmware build of lib/subghz/protocols/somfy_telis.c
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
	.file	"somfy_telis.c"
	.text
	.section	.text.subghz_protocol_encoder_somfy_telis_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_telis_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_telis_alloc, %function
subghz_protocol_encoder_somfy_telis_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L14
	movs	r3, #3
	mov	r2, #512
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L15:
	.align	2
.L14:
	.word	subghz_protocol_somfy_telis
	.size	subghz_protocol_encoder_somfy_telis_alloc, .-subghz_protocol_encoder_somfy_telis_alloc
	.section	.rodata.subghz_protocol_somfy_telis_gen_data.str1.1,"aMS",%progbits,1
@ Furi log format
.LC17:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC18:
	.ascii	"SubGhzProtocolSomfyTelis\000"
	.section	.text.subghz_protocol_somfy_telis_gen_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_somfy_telis_gen_data, %function
subghz_protocol_somfy_telis_gen_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r4, r0
	strb	r1, [sp, #7]
	ldrd	r1, r5, [r0, #32]
	lsrs	r3, r1, #8
	orr	r3, r3, r5, lsl #24
	eors	r3, r3, r1
	eor	r5, r5, r5, lsr #8
	mov	r7, r2
	cbnz	r2, .L20
	ubfx	r2, r5, #12, #4
	strb	r2, [r0, #54]
	strb	r2, [sp, #7]
	lsrs	r2, r3, #24
	orr	r2, r2, r5, lsl #8
	uxth	r2, r2
	bic	r3, r3, #-16777216
	str	r2, [r0, #56]
	str	r3, [r0, #48]
.L20:
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L21
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L21:
	bl	subghz_custom_btn_get
	mov	r6, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r6, .L22
	cmp	r6, #1
	bne	.L23
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L22
	tbb	[pc, r2]
.L26:
	.byte	(.L35-.L26)/2
	.byte	(.L25-.L26)/2
	.byte	(.L22-.L26)/2
	.byte	(.L25-.L26)/2
	.byte	(.L22-.L26)/2
	.byte	(.L22-.L26)/2
	.byte	(.L22-.L26)/2
	.byte	(.L25-.L26)/2
	.p2align 1
.L23:
	cmp	r6, #2
	bne	.L27
	cmp	r0, #4
	beq	.L35
	bhi	.L28
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #4
.L22:
	add	r0, sp, #7
	strb	r3, [sp, #7]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L30
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L51
	ldr	r1, .L51+4
	movs	r0, #5
	bl	furi_log_print_format
.L30:
	movs	r3, #0
	movw	r2, #65535
	mov	r1, r3
	add	r0, r4, #56
	bl	subghz_block_counter_next
	cmp	r7, #0
	bne	.L40
	ubfx	r5, r5, #16, #8
.L31:
	ldrh	r3, [r4, #56]
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	strb	r5, [sp, #8]
	rev16	r3, r3
	strh	r3, [sp, #10]	@ movhi
	ldr	r3, [r4, #48]
	strb	r3, [sp, #14]
	lsrs	r1, r3, #16
	lsls	r2, r2, #4
	uxtb	r2, r2
	strb	r1, [sp, #12]
	add	r0, sp, #8
	lsrs	r1, r3, #8
	strb	r1, [sp, #13]
	strb	r2, [sp, #9]
	mov	r6, r0
	movs	r3, #7
	movs	r1, #0
.L32:
	ldrb	r5, [r6], #1	@ zero_extendqisi2
	subs	r3, r3, #1
	eor	r5, r5, r5, lsr #4
	ands	r3, r3, #255
	eor	r1, r1, r5
	bne	.L32
	and	r1, r1, #15
	orrs	r2, r2, r1
	strb	r2, [sp, #9]
	mov	r1, r0
	movs	r2, #1
.L33:
	ldrb	r5, [r1, #1]	@ zero_extendqisi2
	ldrb	r6, [r1]	@ zero_extendqisi2
	adds	r2, r2, #1
	uxtb	r2, r2
	eors	r5, r5, r6
	cmp	r2, #7
	strb	r5, [r1, #1]!
	bne	.L33
	movs	r1, #0
	mov	r2, r1
.L34:
	adds	r3, r3, #1
	ldrb	r5, [r0], #1	@ zero_extendqisi2
	uxtb	r3, r3
	lsls	r2, r2, #8
	cmp	r3, #7
	orr	r2, r2, r1, lsr #24
	orr	r1, r5, r1, lsl #8
	bne	.L34
	movs	r0, #1
	strd	r1, r2, [r4, #32]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L28:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L22
.L27:
	cmp	r6, #3
	bne	.L22
	cmp	r0, #4
	beq	.L38
	bhi	.L29
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #8
	b	.L22
.L29:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L22
.L25:
	movs	r3, #1
	b	.L22
.L35:
	movs	r3, #2
	b	.L22
.L38:
	movs	r3, #8
	b	.L22
.L40:
	movs	r5, #167
	b	.L31
.L52:
	.align	2
.L51:
	.word	.LC17
	.word	.LC18
	.size	subghz_protocol_somfy_telis_gen_data, .-subghz_protocol_somfy_telis_gen_data
	.section	.text.subghz_protocol_decoder_somfy_telis_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_alloc, %function
subghz_protocol_decoder_somfy_telis_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L54
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L55:
	.align	2
.L54:
	.word	subghz_protocol_somfy_telis
	.size	subghz_protocol_decoder_somfy_telis_alloc, .-subghz_protocol_decoder_somfy_telis_alloc
	.section	.text.subghz_protocol_decoder_somfy_telis_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_feed, %function
subghz_protocol_decoder_somfy_telis_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	cmp	r3, #4
	bhi	.L57
	tbb	[pc, r3]
.L60:
	.byte	(.L63-.L60)/2
	.byte	(.L62-.L60)/2
	.byte	(.L61-.L60)/2
	.byte	(.L57-.L60)/2
	.byte	(.L59-.L60)/2
	.p2align 1
.L63:
	cbz	r1, .L57
	cmp	r2, #2560
	ite	cc
	rsbcc	r2, r2, #2560
	subcs	r2, r2, #2560
	cmp	r2, #1000
	bcs	.L57
	movs	r3, #2
	str	r3, [r4, #16]
	ldrh	r3, [r4, #88]
.L107:
	adds	r3, r3, #1
	strh	r3, [r4, #88]	@ movhi
	b	.L57
.L61:
	cbnz	r1, .L66
	cmp	r2, #2560
	ite	cc
	rsbcc	r2, r2, #2560
	subcs	r2, r2, #2560
	cmp	r2, #1000
	bcs	.L66
	movs	r3, #1
.L108:
	str	r3, [r4, #16]
	b	.L57
.L66:
	movs	r3, #0
	strh	r3, [r4, #88]	@ movhi
	b	.L108
.L62:
	cbz	r1, .L57
	cmp	r2, #2560
	ldrh	r3, [r4, #88]
	bcs	.L69
	rsb	r2, r2, #2560
	cmp	r2, #1000
	bcc	.L70
.L57:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L69:
	sub	r1, r2, #2560
	cmp	r1, #1000
	bcs	.L71
.L70:
	movs	r2, #2
	str	r2, [r4, #16]
	b	.L107
.L71:
	cmp	r3, #1
	bls	.L57
	cmp	r2, #4480
	ite	cc
	rsbcc	r2, r2, #4480
	subcs	r2, r2, #4480
	cmp	r2, #1000
	bcs	.L57
	movs	r3, #4
	movs	r5, #0
	str	r3, [r4, #16]
	add	r6, r4, #90
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	strb	r5, [r4, #32]
	mov	r3, r5
	mov	r2, r6
	strh	r5, [r4, #88]	@ movhi
	movs	r1, #8
	bl	manchester_advance
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	movs	r1, #6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	manchester_advance
.L59:
	cmp	r1, #0
	bne	.L74
	cmp	r2, #640
	bcs	.L75
	rsb	r2, r2, #640
	cmp	r2, #249
	bls	.L76
.L77:
	movs	r3, #0
	b	.L108
.L75:
	sub	r3, r2, #640
	cmp	r3, #249
	bls	.L76
	cmp	r2, #1280
	bcs	.L78
	rsb	r2, r2, #1280
	cmp	r2, #249
	bhi	.L77
.L90:
	movs	r1, #4
	b	.L76
.L78:
	sub	r2, r2, #1280
	cmp	r2, #249
	bls	.L90
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #56
	bne	.L80
	ldrd	lr, ip, [r4, #24]
	eor	r0, ip, ip, lsr #8
	lsr	r5, lr, #8
	orr	r5, r5, ip, lsl #24
	ubfx	r8, r0, #8, #4
	bic	r0, r0, #-16777216
	eor	r5, r5, lr
	bic	r0, r0, #3840
	mov	r2, r1
	mov	r6, r1
.L81:
	adds	r3, r2, #4
	rsb	r9, r2, #28
	sub	r7, r2, #28
	lsl	r9, r0, r9
	lsr	r3, r5, r3
	orr	r3, r3, r9
	lsr	r7, r0, r7
	rsb	r10, r2, #32
	orrs	r3, r3, r7
	sub	r9, r2, #32
	lsr	r7, r5, r2
	lsl	r10, r0, r10
	orr	r7, r7, r10
	lsr	r9, r0, r9
	orr	r7, r7, r9
	eors	r3, r3, r7
	adds	r2, r2, #8
	eors	r3, r3, r6
	cmp	r2, #56
	uxtb	r6, r3
	bne	.L81
	and	r6, r6, #15
	cmp	r1, #0
	it	eq
	cmpeq	r8, r6
	bne	.L80
	ldr	r3, [r4, #4]
	strh	r2, [r4, #68]	@ movhi
	strd	lr, ip, [r4, #48]
	cbz	r3, .L80
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L80:
	movs	r5, #0
	movs	r2, #0
	movs	r3, #0
	add	r6, r4, #90
	strd	r2, [r4, #24]
	movs	r1, #8
	mov	r3, r5
	mov	r2, r6
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	strb	r5, [r4, #32]
	bl	manchester_advance
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	movs	r1, #6
	bl	manchester_advance
	str	r5, [r4, #16]
	b	.L57
.L74:
	cmp	r2, #640
	bcs	.L83
	rsb	r2, r2, #640
	cmp	r2, #249
	bhi	.L77
.L92:
	movs	r1, #2
	b	.L76
.L83:
	sub	r3, r2, #640
	cmp	r3, #249
	bls	.L92
	cmp	r2, #1280
	ite	cc
	rsbcc	r2, r2, #1280
	subcs	r2, r2, #1280
	cmp	r2, #249
	bhi	.L77
	movs	r1, #6
.L76:
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #90
	bl	manchester_advance
	cmp	r0, #0
	beq	.L57
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	adds	r3, r3, r3
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #32]
	b	.L57
	.size	subghz_protocol_decoder_somfy_telis_feed, .-subghz_protocol_decoder_somfy_telis_feed
	.section	.text.subghz_protocol_decoder_somfy_telis_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_deserialize, %function
subghz_protocol_decoder_somfy_telis_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #56
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_somfy_telis_deserialize, .-subghz_protocol_decoder_somfy_telis_deserialize
	.section	.rodata.subghz_protocol_decoder_somfy_telis_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC20:
	.ascii	"%s %db\015\012Key:0x%lX%08lX\015\012Sn:0x%06lX \015"
	.ascii	"\012Cnt:%04lX\015\012Btn:%X - %s\015\012\000"
	.section	.text.subghz_protocol_decoder_somfy_telis_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_get_string, %function
subghz_protocol_decoder_somfy_telis_get_string:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	ldrd	r1, r2, [r0, #48]
	lsrs	r3, r1, #8
	orr	r3, r3, r2, lsl #24
	eor	r2, r2, r2, lsr #8
	eors	r3, r3, r1
	ubfx	r1, r2, #12, #4
	strb	r1, [r0, #70]
	lsrs	r1, r3, #24
	orr	r1, r1, r2, lsl #8
	uxth	r1, r1
	bic	r3, r3, #-16777216
	sub	sp, sp, #92
	str	r1, [r0, #72]
	str	r3, [r0, #64]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L112
	ldrb	r0, [r4, #70]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L112:
	movs	r0, #3
	bl	subghz_custom_btn_set_max
	ldr	r3, .L115
	ldr	r5, .L115+4
	ldrb	r7, [r4, #70]	@ zero_extendqisi2
	ldr	ip, [r4, #72]
	str	ip, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	mov	r2, #260
	strb	r7, [r3, #11]
	strh	r2, [r3, #14]	@ movhi
	ldmia	r5!, {r0, r1, r2, r3}
	ldr	lr, [r4, #40]
	ldrh	r8, [r4, #68]
	ldr	fp, [r4, #64]
	ldrd	r10, r9, [r4, #48]
	add	r4, sp, #24
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	cmp	r7, #15
	ittet	ls
	addls	r3, sp, #88
	addls	r3, r3, r7, lsl #2
	ldrhi	r3, .L115+8
	ldrls	r3, [r3, #-64]
	ldr	r1, .L115+12
	strd	r7, r3, [sp, #16]
	strd	fp, ip, [sp, #8]
	strd	r9, r10, [sp]
	mov	r3, r8
	mov	r2, lr
	mov	r0, r6
	bl	furi_string_cat_printf
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L116:
	.align	2
.L115:
	.word	subghz_block_generic_global
	.word	.LANCHOR0
	.word	.LC0
	.word	.LC20
	.size	subghz_protocol_decoder_somfy_telis_get_string, .-subghz_protocol_decoder_somfy_telis_get_string
	.section	.rodata.subghz_protocol_encoder_somfy_telis_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC21:
	.ascii	"Size upload exceeds allocated encoder b"
	.ascii	"uffer.\000"
	.section	.text.subghz_protocol_encoder_somfy_telis_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_telis_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_telis_deserialize, %function
subghz_protocol_encoder_somfy_telis_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	movs	r2, #0
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cmp	r0, #0
	bne	.L123
	mov	r2, r0
	ldrb	r1, [r4, #54]	@ zero_extendqisi2
	mov	r0, r4
	bl	subghz_protocol_somfy_telis_gen_data
	cmp	r0, #0
	beq	.L119
	ldr	r3, [r4, #20]
	ldr	r2, .L128
	ldr	r7, .L128+4
	ldr	r8, .L128+20
	mov	r0, r3
	movs	r1, #2
	str	r2, [r0], #8
	ldr	r2, .L128+8
	str	r2, [r3, #4]
.L121:
	mov	r2, #2560
	bl	subghz_block_upload_pairs
	mov	r3, r0
	str	r7, [r0], #8
	str	r8, [r3, #4]
	mov	r3, #640
	str	r3, [sp, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r2, [r4, #32]
	movs	r1, #1
	bl	subghz_block_upload_manchester
	ldrb	r3, [r0, #-1]	@ zero_extendqisi2
	and	r3, r3, #192
	cmp	r3, #128
	itt	eq
	moveq	r3, #1073741824
	streq	r3, [r0], #4
	ldr	r3, [r0, #-4]
	ubfx	r2, r3, #0, #30
	add	r2, r2, #30336
	adds	r2, r2, #79
	adds	r5, r5, #1
	bfi	r3, r2, #0, #30
	cmp	r5, #3
	str	r3, [r0, #-4]
	mov	r1, #7
	bne	.L121
	ldr	r3, [r4, #20]
	ldr	r1, [r4, #16]
	subs	r3, r0, r3
	cmp	r1, r3, asr #2
	asr	r2, r3, #2
	bcs	.L122
	ldr	r2, .L128+12
	ldr	r1, .L128+16
	movs	r0, #2
	bl	furi_log_print_format
.L119:
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_save
	subs	r0, r0, #1
.L117:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L122:
	str	r2, [r4, #16]
	b	.L119
.L123:
	mov	r0, #-1
	b	.L117
.L129:
	.align	2
.L128:
	.word	-2147474233
	.word	-2147479098
	.word	1073831389
	.word	.LC21
	.word	.LC18
	.word	1073742464
	.size	subghz_protocol_encoder_somfy_telis_deserialize, .-subghz_protocol_encoder_somfy_telis_deserialize
	.section	.text.subghz_protocol_somfy_telis_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_somfy_telis_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_somfy_telis_create_data, %function
subghz_protocol_somfy_telis_create_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	str	r2, [r0, #48]
	ldrh	r2, [sp, #16]
	str	r2, [r0, #56]
	movs	r2, #56
	mov	r5, r1
	strh	r2, [r0, #52]	@ movhi
	mov	r1, r3
	movs	r2, #1
	mov	r4, r0
	bl	subghz_protocol_somfy_telis_gen_data
	cbz	r0, .L131
	ldr	r2, [sp, #20]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
.L131:
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_somfy_telis_create_data, .-subghz_protocol_somfy_telis_create_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"My\000"
.LC2:
	.ascii	"Up\000"
.LC3:
	.ascii	"My+Up\000"
.LC4:
	.ascii	"Down\000"
.LC5:
	.ascii	"My+Down\000"
.LC6:
	.ascii	"Up+Down\000"
.LC7:
	.ascii	"0x07\000"
.LC8:
	.ascii	"Prog\000"
.LC9:
	.ascii	"Sun+Flag\000"
.LC10:
	.ascii	"Flag\000"
.LC11:
	.ascii	"0x0B\000"
.LC12:
	.ascii	"0x0C\000"
.LC13:
	.ascii	"0x0D\000"
.LC14:
	.ascii	"0x0E\000"
.LC15:
	.ascii	"0x0F\000"
	.global	subghz_protocol_somfy_telis
.LC22:
	.ascii	"Somfy Telis\000"
	.section	.rodata.subghz_protocol_somfy_telis,"a"
	.align	2
	.type	subghz_protocol_somfy_telis, %object
	.size	subghz_protocol_somfy_telis, 20
subghz_protocol_somfy_telis:
	.word	.LC22
	.byte	2
	.space	1
	.short	698
	.word	subghz_protocol_somfy_telis_encoder
	.word	subghz_protocol_somfy_telis_decoder
	.space	4
	.global	subghz_protocol_somfy_telis_encoder
	.section	.rodata.subghz_protocol_somfy_telis_encoder,"a"
	.align	2
	.type	subghz_protocol_somfy_telis_encoder, %object
	.size	subghz_protocol_somfy_telis_encoder, 20
subghz_protocol_somfy_telis_encoder:
	.word	subghz_protocol_encoder_somfy_telis_alloc
	.word	subghz_protocol_encoder_somfy_telis_free
	.word	subghz_protocol_encoder_somfy_telis_deserialize
	.word	subghz_protocol_encoder_somfy_telis_stop
	.word	subghz_protocol_encoder_somfy_telis_yield
	.global	subghz_protocol_somfy_telis_decoder
	.section	.rodata.subghz_protocol_somfy_telis_decoder,"a"
	.align	2
	.type	subghz_protocol_somfy_telis_decoder, %object
	.size	subghz_protocol_somfy_telis_decoder, 40
subghz_protocol_somfy_telis_decoder:
	.word	subghz_protocol_decoder_somfy_telis_alloc
	.word	subghz_protocol_decoder_somfy_telis_free
	.word	subghz_protocol_decoder_somfy_telis_feed
	.word	subghz_protocol_decoder_somfy_telis_reset
	.word	0
	.word	subghz_protocol_decoder_somfy_telis_get_string
	.word	subghz_protocol_decoder_somfy_telis_serialize
	.word	subghz_protocol_decoder_somfy_telis_deserialize
	.word	subghz_protocol_decoder_somfy_telis_get_hash_data
	.word	0
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC19:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
