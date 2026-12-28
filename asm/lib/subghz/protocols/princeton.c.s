@ Main firmware build of lib/subghz/protocols/princeton.c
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
	.file	"princeton.c"
	.text
	.section	.text.subghz_protocol_encoder_princeton_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_princeton_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_princeton_stop, %function
subghz_protocol_encoder_princeton_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_princeton_stop, .-subghz_protocol_encoder_princeton_stop
	.section	.text.subghz_protocol_encoder_princeton_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_princeton_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_princeton_yield, %function
subghz_protocol_encoder_princeton_yield:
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
	.size	subghz_protocol_encoder_princeton_yield, .-subghz_protocol_encoder_princeton_yield
	.section	.text.subghz_protocol_decoder_princeton_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_reset, %function
subghz_protocol_decoder_princeton_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	str	r3, [r0, #92]
	bx	lr
	.size	subghz_protocol_decoder_princeton_reset, .-subghz_protocol_decoder_princeton_reset
	.section	.rodata.subghz_protocol_encoder_princeton_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Princeton\000"
	.section	.text.subghz_protocol_encoder_princeton_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_princeton_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_princeton_alloc, %function
subghz_protocol_encoder_princeton_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #80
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
	.word	subghz_protocol_princeton
	.word	.LC0
	.size	subghz_protocol_encoder_princeton_alloc, .-subghz_protocol_encoder_princeton_alloc
	.section	.text.subghz_protocol_decoder_princeton_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_alloc, %function
subghz_protocol_decoder_princeton_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #104
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_princeton
	.word	.LC0
	.size	subghz_protocol_decoder_princeton_alloc, .-subghz_protocol_decoder_princeton_alloc
	.section	.text.subghz_protocol_encoder_princeton_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_princeton_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_princeton_free, %function
subghz_protocol_encoder_princeton_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_princeton_free, .-subghz_protocol_encoder_princeton_free
	.section	.text.subghz_protocol_decoder_princeton_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_free, %function
subghz_protocol_decoder_princeton_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_princeton_free, .-subghz_protocol_decoder_princeton_free
	.section	.text.subghz_protocol_princeton_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_princeton_check_remote_controller, %function
subghz_protocol_princeton_check_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r2, [r0, #8]
	push	{r4, lr}
	mov	r4, r0
	and	r0, r3, #255
	cmp	r0, #48
	uxtb	r1, r3
	beq	.L23
	cmp	r0, #192
	bne	.L24
.L23:
	lsrs	r3, r3, #8
	orr	r3, r3, r2, lsl #24
.L25:
	str	r3, [r4, #24]
	strb	r1, [r4, #30]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L28
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L28:
	pop	{r4, lr}
	movs	r0, #4
	b	subghz_custom_btn_set_max
.L24:
	cmp	r0, #3
	beq	.L26
	cmp	r0, #12
	bne	.L27
.L26:
	lsrs	r3, r3, #8
	orr	r3, r3, r2, lsl #24
	orr	r1, r1, #240
	b	.L25
.L27:
	lsrs	r3, r3, #4
	orr	r3, r3, r2, lsl #28
	and	r1, r1, #15
	b	.L25
	.size	subghz_protocol_princeton_check_remote_controller, .-subghz_protocol_princeton_check_remote_controller
	.section	.rodata.subghz_protocol_encoder_princeton_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Rewind error\000"
.LC2:
	.ascii	"SubGhzProtocolPrinceton\000"
.LC3:
	.ascii	"TE\000"
.LC4:
	.ascii	"Missing TE\000"
.LC5:
	.ascii	"Guard_time\000"
.LC6:
	.ascii	"Repeat\000"
.LC7:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC8:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC9:
	.ascii	"Key\000"
.LC10:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_princeton_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_princeton_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_princeton_deserialize, %function
subghz_protocol_encoder_princeton_deserialize:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r5, r0, #24
	sub	sp, sp, #28
	mov	r4, r0
	movs	r2, #24
	mov	r0, r5
	mov	r7, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r8, r0
	cbnz	r0, .L29
	mov	r0, r7
	bl	flipper_format_rewind
	cbnz	r0, .L31
	ldr	r2, .L111
	ldr	r1, .L111+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r8, #9
.L29:
	mov	r0, r8
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L31:
	ldr	r1, .L111+8
	movs	r3, #1
	add	r2, r4, #72
	mov	r0, r7
	bl	flipper_format_read_uint32
	cbnz	r0, .L32
	ldr	r2, .L111+12
	ldr	r1, .L111+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r8, #8
	b	.L29
.L32:
	ldr	r1, .L111+16
	movs	r3, #1
	add	r2, r4, #76
	mov	r0, r7
	bl	flipper_format_read_uint32
	cbnz	r0, .L33
.L35:
	movs	r3, #30
	str	r3, [r4, #76]
.L34:
	movs	r3, #1
	ldr	r1, .L111+20
	add	r2, r4, #8
	mov	r0, r7
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	subghz_protocol_princeton_check_remote_controller
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L36
	subs	r2, r5, #1
	cmp	r2, #3
	bhi	.L36
	tbb	[pc, r2]
.L38:
	.byte	(.L41-.L38)/2
	.byte	(.L40-.L38)/2
	.byte	(.L39-.L38)/2
	.byte	(.L37-.L38)/2
	.p2align 1
.L33:
	ldr	r3, [r4, #76]
	subs	r3, r3, #15
	cmp	r3, #57
	bhi	.L35
	b	.L34
.L41:
	cmp	r0, #15
	bhi	.L42
	cbz	r0, .L36
	movs	r2, #1
	lsls	r2, r2, r0
	movw	r1, #33042
	tst	r2, r1
	bne	.L70
	cmp	r0, #2
	it	eq
	moveq	r3, r5
.L36:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L55
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L111+24
	ldr	r1, .L111+4
	movs	r0, #5
	bl	furi_log_print_format
.L55:
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, [r4, #48]
	cmp	r3, #48
	beq	.L109
	cmp	r3, #192
	bne	.L57
.L109:
	orr	r3, r3, r2, lsl #8
	lsrs	r2, r2, #24
.L58:
	ldrh	r5, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r1, r5, #1
	cmp	r0, r1, lsl #1
	strd	r3, r2, [r4, #32]
	lsl	r6, r1, #1
	bcs	.L61
	ldr	r2, .L111+28
	ldr	r1, .L111+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r8, #11
	b	.L29
.L42:
	cmp	r0, #192
	beq	.L83
	bhi	.L43
	cmp	r0, #48
.L108:
	it	eq
	moveq	r3, #192
	b	.L36
.L43:
	cmp	r0, #243
	beq	.L74
	cmp	r0, #252
	b	.L108
.L40:
	cmp	r0, #48
	beq	.L79
	bhi	.L44
	subs	r2, r0, #1
	uxtb	r1, r2
	cmp	r1, #14
	bhi	.L36
	cmp	r2, #14
	bhi	.L36
	adr	r1, .L47
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L47:
	.word	.L82+1
	.word	.L82+1
	.word	.L36+1
	.word	.L46+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L46+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L46+1
	.p2align 1
.L46:
	movs	r3, #1
	b	.L36
.L44:
	cmp	r0, #243
	beq	.L83
	cmp	r0, #252
	beq	.L79
	cmp	r0, #192
	it	eq
	moveq	r3, #243
	b	.L36
.L39:
	cmp	r0, #48
	beq	.L84
	bhi	.L48
	subs	r2, r0, #1
	uxtb	r1, r2
	cmp	r1, #14
	bhi	.L36
	cmp	r2, #14
	bhi	.L36
	adr	r1, .L50
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L50:
	.word	.L53+1
	.word	.L53+1
	.word	.L36+1
	.word	.L53+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L82+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L82+1
	.p2align 1
.L48:
	cmp	r0, #252
	beq	.L83
	bhi	.L36
	cmp	r0, #192
	beq	.L84
	cmp	r0, #243
	it	eq
	moveq	r3, #252
	b	.L36
.L37:
	subs	r2, r0, #1
	cmp	r2, #14
	bhi	.L36
	adr	r1, .L54
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L54:
	.word	.L86+1
	.word	.L86+1
	.word	.L36+1
	.word	.L86+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L86+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L36+1
	.word	.L53+1
	.p2align 1
.L53:
	movs	r3, #8
	b	.L36
.L70:
	movs	r3, #2
	b	.L36
.L74:
	movs	r3, #192
	b	.L36
.L79:
	movs	r3, #243
	b	.L36
.L82:
	movs	r3, #4
	b	.L36
.L83:
	movs	r3, #48
	b	.L36
.L84:
	movs	r3, #252
	b	.L36
.L86:
	movs	r3, #15
	b	.L36
.L57:
	cmp	r3, #243
	beq	.L59
	cmp	r3, #252
	bne	.L60
.L59:
	and	r3, r3, #15
	b	.L109
.L60:
	orr	r3, r3, r2, lsl #4
	lsrs	r2, r2, #28
	b	.L58
.L61:
	ldr	r1, [r4, #72]
	str	r1, [sp, #4]
	bic	r9, r1, #-1073741824
	add	r1, r1, r1, lsl #1
	bic	r1, r1, #-1073741824
	uxtb	r5, r5
	ldr	r0, [r4, #20]
	str	r1, [sp, #8]
	str	r6, [r4, #16]
	subs	r5, r5, #1
	movs	r1, #0
.L62:
	adds	r6, r1, #4
	str	r6, [sp, #12]
	adds	r6, r5, #1
	add	lr, r0, r1
	bne	.L64
	ldr	r3, [r0, r1]
	ldr	r6, [sp, #4]
	bfi	r3, r9, #0, #30
	str	r3, [r0, r1]
	ldrb	r3, [lr, #3]	@ zero_extendqisi2
	movs	r5, #2
	bfi	r3, r5, #6, #2
	strb	r3, [lr, #3]
	ldr	r3, [r4, #76]
	muls	r6, r3, r6
	bic	r6, r6, #-1073741824
	ldr	r3, [sp, #12]
	orr	r6, r6, #1073741824
	str	r6, [r0, r3]
	mov	r0, r7
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L65
	ldr	r2, .L111
.L110:
	ldr	r1, .L111+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L29
.L112:
	.align	2
.L111:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
.L64:
	rsb	fp, r5, #32
	sub	r10, r5, #32
	lsr	ip, r3, r5
	lsl	fp, r2, fp
	lsr	r10, r2, r10
	orr	ip, ip, fp
	orr	ip, ip, r10
	tst	ip, #1
	ite	eq
	ldreq	ip, [sp, #8]
	ldrne	r10, [sp, #8]
	ldr	r6, [sp, #12]
	ite	eq
	moveq	r10, r9
	movne	ip, r9
	orr	r10, r10, #-2147483648
	orr	ip, ip, #1073741824
	str	r10, [lr]
	adds	r1, r1, #8
	str	ip, [r0, r6]
	subs	r5, r5, #1
	b	.L62
.L65:
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	ldrd	ip, r6, [r4, #32]
	add	r5, sp, #24
.L67:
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
	bne	.L67
	ldr	r1, .L113
	movs	r3, #8
	add	r2, sp, #16
	mov	r0, r7
	bl	flipper_format_update_hex
	cbnz	r0, .L68
	ldr	r2, .L113+4
	b	.L110
.L68:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L29
.L114:
	.align	2
.L113:
	.word	.LC9
	.word	.LC10
	.size	subghz_protocol_encoder_princeton_deserialize, .-subghz_protocol_encoder_princeton_deserialize
	.section	.text.subghz_protocol_decoder_princeton_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_feed, %function
subghz_protocol_decoder_princeton_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	beq	.L116
	cmp	r3, #2
	beq	.L117
	cbnz	r3, .L115
	cbnz	r1, .L115
	movw	r3, #14039
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #14016
	subhi	r2, r2, #14016
	addls	r2, r2, #24
	subhi	r2, r2, #24
	movw	r3, #10799
	cmp	r2, r3
	bhi	.L115
	movs	r3, #1
	str	r3, [r0, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
	str	r3, [r0, #88]
	movs	r3, #30
	str	r3, [r0, #96]
.L115:
	pop	{r4, r5, r6, pc}
.L116:
	cmp	r1, #0
	beq	.L115
	ldr	r3, [r0, #88]
	str	r2, [r0, #20]
	add	r3, r3, r2
	str	r3, [r0, #88]
	movs	r3, #2
.L151:
	str	r3, [r4, #16]
	b	.L115
.L117:
	cmp	r1, #0
	bne	.L121
	movw	r3, #2339
	cmp	r2, r3
	bls	.L122
	movs	r3, #1
	str	r3, [r0, #16]
	ldrb	r0, [r0, #32]	@ zero_extendqisi2
	cmp	r0, #24
	bne	.L123
	ldrd	r6, r5, [r4, #24]
	ldr	r3, [r4, #92]
	cmp	r1, r5
	it	eq
	cmpeq	r3, r6
	bne	.L125
	cbz	r3, .L125
	vmov	s15, r2	@ int
	ldr	r3, [r4, #88]
	strh	r0, [r4, #68]	@ movhi
	movs	r1, #97
	udiv	r3, r3, r1
	vmov	s14, r3	@ int
	vcvt.f32.u32	s15, s15
	vcvt.f32.s32	s0, s14
	str	r3, [r4, #88]
	vdiv.f32	s0, s15, s0
	strd	r6, r5, [r4, #48]
	bl	roundf
	vcvt.u32.f32	s15, s0
	vmov	r3, s15	@ int
	sub	r2, r3, #15
	cmp	r2, #58
	it	cs
	movcs	r3, #30
	str	r3, [r4, #96]
	ldr	r3, [r4, #4]
	cbz	r3, .L125
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L125:
	ldr	r3, [r4, #24]
	str	r3, [r4, #92]
.L123:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	str	r3, [r4, #88]
	b	.L115
.L122:
	ldr	r3, [r0, #88]
	add	r3, r3, r2
	str	r3, [r0, #88]
	ldr	r3, [r0, #20]
	cmp	r3, #390
	bcs	.L128
	rsb	r1, r3, #390
	cmp	r1, #300
	bcc	.L129
.L130:
	rsb	r3, r3, #1168
	adds	r3, r3, #2
.L137:
	cmp	r3, #900
	bcs	.L121
	cmp	r2, #390
	bcs	.L138
.L134:
	rsb	r2, r2, #390
.L139:
	cmp	r2, #300
	bcs	.L121
	movs	r1, #1
	b	.L152
.L128:
	sub	r1, r3, #390
	cmp	r1, #300
	movw	r1, #1169
	bcs	.L131
	cmp	r2, r1
	bls	.L132
.L150:
	subw	r2, r2, #1170
	cmp	r2, #900
	bcs	.L121
	b	.L133
.L132:
	rsb	r3, r2, #1168
	adds	r3, r3, #2
	cmp	r3, #900
	bcs	.L134
.L133:
	movs	r1, #0
.L152:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L151
.L129:
	movw	r1, #1169
	cmp	r2, r1
	bhi	.L150
	movw	r1, #1170
	subs	r0, r1, r2
	cmp	r0, #900
	bcc	.L133
	subs	r1, r1, r3
	cmp	r1, #900
	bcc	.L134
.L121:
	movs	r3, #0
	b	.L151
.L131:
	cmp	r3, r1
	bls	.L130
	subw	r3, r3, #1170
	b	.L137
.L138:
	sub	r2, r2, #390
	b	.L139
	.size	subghz_protocol_decoder_princeton_feed, .-subghz_protocol_decoder_princeton_feed
	.section	.text.subghz_protocol_decoder_princeton_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_get_hash_data, %function
subghz_protocol_decoder_princeton_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_princeton_get_hash_data, .-subghz_protocol_decoder_princeton_get_hash_data
	.section	.rodata.subghz_protocol_decoder_princeton_get_string.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"%s %dbit\015\012Key:0x%08lX\015\012Yek:0x%08lX\015\012"
	.ascii	"Sn:0x%05lX Btn:%02X (8b)\015\012Te:%luus  GT:Te*%lu"
	.ascii	"\015\012\000"
.LC12:
	.ascii	"%s %dbit\015\012Key:0x%08lX\015\012Yek:0x%08lX\015\012"
	.ascii	"Sn:0x%05lX Btn:%01X (4b)\015\012Te:%luus  GT:Te*%lu"
	.ascii	"\015\012\000"
	.section	.text.subghz_protocol_decoder_princeton_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_get_string, %function
subghz_protocol_decoder_princeton_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #24
	adds	r0, r0, #40
	mov	r8, r1
	bl	subghz_protocol_princeton_check_remote_controller
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	ldr	r7, .L166
	ldrd	r0, [r4, #48]
	bl	subghz_protocol_blocks_reverse_key
	ldrb	r5, [r4, #70]	@ zero_extendqisi2
	ldr	r2, [r4, #40]
	ldr	r6, [r4, #48]
	strb	r5, [r7, #11]
	movs	r3, #1
	cmp	r5, #48
	strb	r3, [r7, #15]
	ldrh	r3, [r4, #68]
	bne	.L155
	movs	r1, #8
	strb	r1, [r7, #14]
	ldr	r1, [r4, #64]
	bic	r6, r6, #-16777216
.L160:
	ldr	r7, [r4, #96]
	str	r7, [sp, #20]
	ldr	r4, [r4, #88]
	str	r6, [sp]
	strd	r5, r4, [sp, #12]
	strd	r0, r1, [sp, #4]
	ldr	r1, .L166+4
.L165:
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L155:
	cmp	r5, #192
	ldr	r1, [r4, #64]
	ldr	ip, [r4, #88]
	ldr	lr, [r4, #96]
	bic	r6, r6, #-16777216
	beq	.L157
	cmp	r5, #243
	beq	.L158
	cmp	r5, #252
	bne	.L159
.L158:
	mov	ip, #8
	strb	ip, [r7, #14]
	and	r5, r5, #15
	b	.L160
.L157:
	mov	ip, #8
	strb	ip, [r7, #14]
	b	.L160
.L159:
	movs	r4, #4
	strb	r4, [r7, #14]
	strd	r1, r5, [sp, #8]
	strd	ip, lr, [sp, #16]
	strd	r6, r0, [sp]
	ldr	r1, .L166+8
	b	.L165
.L167:
	.align	2
.L166:
	.word	subghz_block_generic_global
	.word	.LC11
	.word	.LC12
	.size	subghz_protocol_decoder_princeton_get_string, .-subghz_protocol_decoder_princeton_get_string
	.section	.text.subghz_protocol_decoder_princeton_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_deserialize, %function
subghz_protocol_decoder_princeton_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #24
	mov	r4, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L168
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L170
	ldr	r2, .L175
	ldr	r1, .L175+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L168:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L170:
	ldr	r1, .L175+8
	movs	r3, #1
	add	r2, r4, #88
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L171
	ldr	r2, .L175+12
	ldr	r1, .L175+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #8
	b	.L168
.L171:
	ldr	r1, .L175+16
	movs	r3, #1
	add	r2, r4, #96
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L172
.L174:
	movs	r3, #30
	str	r3, [r4, #96]
	b	.L168
.L172:
	ldr	r3, [r4, #96]
	subs	r3, r3, #15
	cmp	r3, #57
	bhi	.L174
	b	.L168
.L176:
	.align	2
.L175:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	subghz_protocol_decoder_princeton_deserialize, .-subghz_protocol_decoder_princeton_deserialize
	.section	.rodata.subghz_protocol_decoder_princeton_serialize.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Unable to add TE\000"
.LC14:
	.ascii	"Unable to add Guard_time\000"
	.section	.text.subghz_protocol_decoder_princeton_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_serialize, %function
subghz_protocol_decoder_princeton_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	cbnz	r0, .L177
	ldr	r1, .L180
	movs	r3, #1
	add	r2, r5, #88
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L179
	ldr	r2, .L180+4
	ldr	r1, .L180+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
.L177:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L179:
	ldr	r1, .L180+12
	movs	r3, #1
	add	r2, r5, #96
	mov	r0, r6
	bl	flipper_format_write_uint32
	cmp	r0, #0
	bne	.L177
	ldr	r2, .L180+16
	ldr	r1, .L180+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
	b	.L177
.L181:
	.align	2
.L180:
	.word	.LC3
	.word	.LC13
	.word	.LC2
	.word	.LC5
	.word	.LC14
	.size	subghz_protocol_decoder_princeton_serialize, .-subghz_protocol_decoder_princeton_serialize
	.global	subghz_protocol_princeton
	.section	.rodata.subghz_protocol_princeton,"a"
	.align	2
	.type	subghz_protocol_princeton, %object
	.size	subghz_protocol_princeton, 20
subghz_protocol_princeton:
	.word	.LC0
	.byte	1
	.space	1
	.short	958
	.word	subghz_protocol_princeton_encoder
	.word	subghz_protocol_princeton_decoder
	.byte	8
	.space	3
	.global	subghz_protocol_princeton_encoder
	.section	.rodata.subghz_protocol_princeton_encoder,"a"
	.align	2
	.type	subghz_protocol_princeton_encoder, %object
	.size	subghz_protocol_princeton_encoder, 20
subghz_protocol_princeton_encoder:
	.word	subghz_protocol_encoder_princeton_alloc
	.word	subghz_protocol_encoder_princeton_free
	.word	subghz_protocol_encoder_princeton_deserialize
	.word	subghz_protocol_encoder_princeton_stop
	.word	subghz_protocol_encoder_princeton_yield
	.global	subghz_protocol_princeton_decoder
	.section	.rodata.subghz_protocol_princeton_decoder,"a"
	.align	2
	.type	subghz_protocol_princeton_decoder, %object
	.size	subghz_protocol_princeton_decoder, 40
subghz_protocol_princeton_decoder:
	.word	subghz_protocol_decoder_princeton_alloc
	.word	subghz_protocol_decoder_princeton_free
	.word	subghz_protocol_decoder_princeton_feed
	.word	subghz_protocol_decoder_princeton_reset
	.word	0
	.word	subghz_protocol_decoder_princeton_get_string
	.word	subghz_protocol_decoder_princeton_serialize
	.word	subghz_protocol_decoder_princeton_deserialize
	.word	subghz_protocol_decoder_princeton_get_hash_data
	.word	0
