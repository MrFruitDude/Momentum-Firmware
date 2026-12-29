@ Main firmware build of lib/subghz/protocols/keeloq.c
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
	.file	"keeloq.c"
	.text
	.section	.rodata.subghz_protocol_decoder_keeloq_reset.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_keeloq_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keeloq_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keeloq_reset, %function
subghz_protocol_decoder_keeloq_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0, #92]
	ldr	r1, .L14
	movs	r3, #0
	str	r3, [r0, #16]
	str	r1, [r2, #12]
	strb	r3, [r2, #16]
	str	r3, [r0, #80]
	bx	lr
.L15:
	.align	2
.L14:
	.word	.LC0
	.size	subghz_protocol_decoder_keeloq_reset, .-subghz_protocol_decoder_keeloq_reset
	.section	.text.subghz_protocol_encoder_keeloq_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keeloq_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keeloq_alloc, %function
subghz_protocol_encoder_keeloq_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movw	r2, #1100
	movs	r3, #3
	movs	r1, #88
	mov	r5, r0
	ldr	r0, .L17
	bl	subghz_block_encoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	str	r0, [r4, #72]
	bl	furi_string_alloc
	str	r0, [r4, #80]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L18:
	.align	2
.L17:
	.word	subghz_protocol_keeloq
	.size	subghz_protocol_encoder_keeloq_alloc, .-subghz_protocol_encoder_keeloq_alloc
	.section	.text.subghz_protocol_encoder_keeloq_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keeloq_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keeloq_free, %function
subghz_protocol_encoder_keeloq_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #80]
	bl	furi_string_free
	ldr	r0, [r4, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_keeloq_free, .-subghz_protocol_encoder_keeloq_free
	.section	.text.subghz_protocol_decoder_keeloq_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keeloq_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keeloq_free, %function
subghz_protocol_decoder_keeloq_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #100]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_decoder_keeloq_free, .-subghz_protocol_decoder_keeloq_free
	.section	.text.subghz_protocol_decoder_keeloq_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keeloq_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keeloq_alloc, %function
subghz_protocol_decoder_keeloq_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #104
	mov	r5, r0
	ldr	r0, .L22
	bl	subghz_block_decoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	str	r0, [r4, #92]
	bl	furi_string_alloc
	str	r0, [r4, #100]
	movs	r0, #0
	bl	subghz_custom_btn_set_prog_mode
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L23:
	.align	2
.L22:
	.word	subghz_protocol_keeloq
	.size	subghz_protocol_decoder_keeloq_alloc, .-subghz_protocol_decoder_keeloq_alloc
	.section	.text.subghz_protocol_decoder_keeloq_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keeloq_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keeloq_feed, %function
subghz_protocol_decoder_keeloq_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L24
	tbb	[pc, r3]
.L27:
	.byte	(.L30-.L27)/2
	.byte	(.L29-.L27)/2
	.byte	(.L28-.L27)/2
	.byte	(.L26-.L27)/2
	.p2align 1
.L30:
	cbz	r1, .L24
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #179
	bhi	.L24
	movs	r3, #1
	str	r3, [r4, #16]
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
.L66:
	strh	r3, [r4, #88]	@ movhi
	b	.L24
.L29:
	cbnz	r1, .L35
	cmp	r2, #400
	bcs	.L36
	rsb	r2, r2, #400
	cmp	r2, #179
	bls	.L37
.L38:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L66
.L36:
	sub	r3, r2, #400
	cmp	r3, #179
	bhi	.L35
.L37:
	movs	r3, #0
.L65:
	str	r3, [r4, #16]
	b	.L24
.L35:
	ldrh	r3, [r4, #88]
	cmp	r3, #2
	bls	.L38
	cmp	r2, #4000
	ite	cc
	rsbcc	r2, r2, #4000
	subcs	r2, r2, #4000
	cmp	r2, #1800
	bcs	.L38
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L24:
	pop	{r4, pc}
.L28:
	cmp	r1, #0
	beq	.L24
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L65
.L26:
	cmp	r1, #0
	bne	.L38
	cmp	r2, #980
	bcc	.L41
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	str	r1, [r4, #16]
	subs	r3, r3, #64
	cmp	r3, #2
	bhi	.L24
	ldrd	r2, r3, [r4, #24]
	ldrd	r0, r1, [r4, #48]
	cmp	r1, r3
	it	eq
	cmpeq	r0, r2
	beq	.L43
	strd	r2, r3, [r4, #48]
	movs	r3, #64
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	cbz	r3, .L43
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L43:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L66
.L41:
	ldr	r3, [r4, #20]
	cmp	r3, #400
	bcs	.L45
	rsb	r3, r3, #400
	cmp	r3, #179
	bhi	.L38
	cmp	r2, #800
	bcs	.L48
	rsb	r2, r2, #800
	cmp	r2, #360
	bcs	.L38
	b	.L48
.L45:
	sub	r1, r3, #400
	cmp	r1, #179
	bhi	.L47
	cmp	r2, #800
	bcs	.L48
	rsb	r1, r2, #800
	cmp	r1, #360
	bcs	.L49
.L48:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #63
	bhi	.L50
	movs	r1, #1
.L64:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L51
.L50:
	adds	r3, r3, #1
	strb	r3, [r4, #32]
.L51:
	movs	r3, #2
	b	.L65
.L47:
	cmp	r3, #800
	bcs	.L52
.L49:
	rsb	r3, r3, #800
.L53:
	cmp	r3, #360
	bcs	.L38
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #179
	bhi	.L38
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #63
	bhi	.L50
	movs	r1, #0
	b	.L64
.L52:
	sub	r3, r3, #800
	b	.L53
	.size	subghz_protocol_decoder_keeloq_feed, .-subghz_protocol_decoder_keeloq_feed
	.section	.rodata.subghz_protocol_decoder_keeloq_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Deserialize error\000"
.LC2:
	.ascii	"SubGhzProtocolKeeloq\000"
@ Furi log format
.LC3:
	.ascii	"Wrong number of bits in key\000"
.LC4:
	.ascii	"Seed\000"
@ Furi log format
.LC5:
	.ascii	"DECODER: Missing Seed\000"
@ Furi log format
.LC6:
	.ascii	"Rewind error\000"
.LC7:
	.ascii	"Manufacture\000"
.LC8:
	.ascii	"Sommer(fsk476)\000"
.LC9:
	.ascii	"Sommer\000"
@ Furi log format
.LC10:
	.ascii	"DECODER: Unable to fix Sommer manufactu"
	.ascii	"re name\000"
@ Furi log format
.LC11:
	.ascii	"DECODER: Missing Manufacture\000"
	.section	.text.subghz_protocol_decoder_keeloq_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keeloq_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keeloq_deserialize, %function
subghz_protocol_decoder_keeloq_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	mov	r6, r0
	cbz	r0, .L69
	ldr	r2, .L87
.L86:
	ldr	r1, .L87+4
	movs	r0, #2
	bl	furi_log_print_format
.L70:
	mov	r6, #-1
	b	.L68
.L69:
	ldrh	r3, [r4, #68]
	cmp	r3, #64
	beq	.L71
	ldr	r2, .L87+8
	b	.L86
.L71:
	ldr	r3, [r4, #80]
	ldr	r1, .L87+12
	rev	r3, r3
	str	r3, [sp, #4]
	movs	r3, #4
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L72
	ldr	r2, .L87+16
	ldr	r1, .L87+4
	movs	r0, #5
	bl	furi_log_print_format
.L72:
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [r4, #80]
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L73
.L77:
	ldr	r2, .L87+20
	b	.L86
.L73:
	ldr	r2, [r4, #100]
	ldr	r1, .L87+24
	mov	r0, r5
	bl	flipper_format_read_string
	cbz	r0, .L74
	ldr	r0, [r4, #100]
	bl	furi_string_get_cstr
	ldr	r7, [r4, #92]
	str	r0, [r4, #96]
	ldr	r1, .L87+28
	str	r0, [r7, #12]
	bl	strcmp
	cbnz	r0, .L76
	ldr	r3, .L87+32
	str	r3, [r4, #96]
	mov	r0, r5
	str	r3, [r7, #12]
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L77
	ldr	r2, [r4, #96]
	ldr	r1, .L87+24
	mov	r0, r5
	bl	flipper_format_update_string_cstr
	cbnz	r0, .L76
	ldr	r2, .L87+36
	b	.L86
.L74:
	ldr	r2, .L87+40
	ldr	r1, .L87+4
	movs	r0, #5
	bl	furi_log_print_format
.L76:
	ldr	r1, .L87+44
	mov	r0, r5
	bl	subghz_block_read_counter_mode
	cmp	r0, #0
	beq	.L70
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L77
.L68:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L88:
	.align	2
.L87:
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
	.word	keeloq_counter_mode
	.size	subghz_protocol_decoder_keeloq_deserialize, .-subghz_protocol_decoder_keeloq_deserialize
	.section	.text.subghz_protocol_keeloq_check_decrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_check_decrypt, %function
subghz_protocol_keeloq_check_decrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r2, r1, lsr #28
	bne	.L93
	ubfx	r2, r1, #16, #8
	cmp	r3, r2
	beq	.L91
	cbnz	r2, .L93
.L91:
	uxth	r1, r1
	str	r1, [r0, #32]
	movs	r0, #1
	bx	lr
.L93:
	movs	r0, #0
	bx	lr
	.size	subghz_protocol_keeloq_check_decrypt, .-subghz_protocol_keeloq_check_decrypt
	.section	.rodata.subghz_protocol_keeloq_check_remote_controller_selector.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"Unknown\000"
.LC13:
	.ascii	"Centurion\000"
.LC14:
	.ascii	"BFT\000"
	.section	.text.subghz_protocol_keeloq_check_remote_controller_selector,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_check_remote_controller_selector, %function
subghz_protocol_keeloq_check_remote_controller_selector:
	@ args = 4, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r3
	ldr	r3, [r3, #12]
	sub	sp, sp, #52
	strd	r2, r1, [sp, #12]
	mov	r6, r0
	ldr	r1, .L205
	ldr	fp, [sp, #88]
	str	r3, [sp, #32]
	mov	r0, r3
	bl	strcmp
	cmp	r0, #0
	beq	.L95
	ldr	r3, [sp, #16]
	ldrb	r10, [sp, #16]	@ zero_extendqisi2
	lsrs	r3, r3, #28
	str	r3, [sp, #40]
	ldr	r3, [sp, #16]
	lsrs	r3, r3, #28
	str	r3, [sp, #8]
	ldr	r3, [sp, #32]
	mov	r0, r5
	ldrb	r3, [r3]	@ zero_extendqisi2
	str	r3, [sp, #44]
	bl	subghz_keystore_get_data
	movs	r3, #0
	str	r0, [sp, #36]
.L183:
	str	r3, [sp, #28]
	ldr	r3, [sp, #36]
	ldr	r2, [sp, #28]
	ldr	r3, [r3]
	cmp	r2, r3
	bcs	.L129
	mov	r3, r2
	movs	r2, #24
	mul	r7, r2, r3
	ldr	r3, [sp, #36]
	ldr	r8, [r3, #8]
	ldr	r3, [sp, #44]
	add	r9, r8, r7
	cbz	r3, .L130
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	ldr	r1, [sp, #32]
	bl	strcmp
	cmp	r0, #0
	bne	.L98
.L130:
	ldrh	r3, [r9, #16]
	cmp	r3, #15
	bhi	.L98
	tbh	[pc, r3, lsl #1]
.L100:
	.2byte	(.L111-.L100)/2
	.2byte	(.L99-.L100)/2
	.2byte	(.L109-.L100)/2
	.2byte	(.L108-.L100)/2
	.2byte	(.L107-.L100)/2
	.2byte	(.L98-.L100)/2
	.2byte	(.L106-.L100)/2
	.2byte	(.L105-.L100)/2
	.2byte	(.L104-.L100)/2
	.2byte	(.L98-.L100)/2
	.2byte	(.L98-.L100)/2
	.2byte	(.L98-.L100)/2
	.2byte	(.L103-.L100)/2
	.2byte	(.L102-.L100)/2
	.2byte	(.L101-.L100)/2
	.2byte	(.L99-.L100)/2
	.p2align 1
.L109:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_normal_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r4, r0
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	ldr	r1, .L205+4
	bl	strcmp
	cmp	r0, #0
	bne	.L203
	ldr	r3, [sp, #40]
	cmp	r3, r4, lsr #28
	bne	.L98
	ubfx	r3, r4, #16, #10
	cmp	r3, #462
	bne	.L98
	uxth	r3, r4
	str	r3, [r6, #32]
.L191:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	str	r0, [fp]
	str	r0, [r5, #12]
.L94:
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L108:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	ldr	r1, .L205+8
	bl	strcmp
	cmp	r0, #0
	bne	.L133
	ldrd	r2, [r9, #8]
	ldr	r1, [r6, #40]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_secure_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L191
	ldr	r3, [sp, #16]
	bic	r3, r3, #-268435456
	str	r3, [r6, #40]
	movs	r3, #1
.L182:
	str	r3, [sp, #20]
	ldr	r1, [r6, #40]
	ldr	r0, [sp, #16]
	ldrd	r2, [r9, #8]
	bl	subghz_protocol_keeloq_common_secure_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L191
	ldr	r3, [sp, #20]
	cbz	r3, .L118
	str	r0, [r6, #40]
.L118:
	ldrd	r2, [r9, #8]
	ldr	r1, [r6, #40]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_secure_learning
.L204:
	mov	r2, r0
	mov	r3, r1
.L193:
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r4, r0
.L203:
	ldr	r2, [sp, #8]
	mov	r3, r10
	mov	r1, r4
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L191
.L98:
	ldr	r3, [sp, #28]
	adds	r3, r3, #1
	b	.L183
.L133:
	movs	r3, #0
	b	.L182
.L107:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_xor_type1_learning
	b	.L204
.L106:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_serial_type1_learning
	b	.L204
.L105:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_serial_type2_learning
	b	.L204
.L104:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_serial_type3_learning
	b	.L204
.L101:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_learning_aerf
	mov	r3, #576
	mov	r2, r0
	str	r0, [sp, #20]
	str	r3, [sp]
	ldr	r0, [sp, #12]
	mov	r3, r1
	mov	r9, r1
	bl	subghz_protocol_keeloq_common_decrypt_derived
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L191
	mov	r3, #528
	ldr	r2, [sp, #20]
	str	r3, [sp]
	ldr	r0, [sp, #12]
	mov	r3, r9
	bl	subghz_protocol_keeloq_common_decrypt_derived
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L191
	ldr	r2, [sp, #20]
	mov	r3, r9
	b	.L193
.L103:
	ldrd	r2, [r9, #8]
	ldr	r1, [r6, #40]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_learning_erreka
	b	.L204
.L102:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_learning_pujol
	b	.L204
.L99:
	ldrd	r2, [r9, #8]
	b	.L193
.L111:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cbz	r0, .L121
.L188:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	movs	r3, #1
	str	r0, [fp]
	str	r0, [r5, #12]
.L186:
	strb	r3, [r5, #16]
	b	.L94
.L206:
	.align	2
.L205:
	.word	.LC12
	.word	.LC13
	.word	.LC14
.L121:
	ldrd	lr, r4, [r9, #8]
	strd	r0, r0, [sp, #20]
.L122:
	rsb	r1, r0, #32
	sub	r2, r0, #32
	lsr	r3, lr, r0
	lsl	r1, r4, r1
	orrs	r3, r3, r1
	lsr	r2, r4, r2
	orrs	r3, r3, r2
	and	r3, r3, #255
	rsb	r1, r0, #24
	sub	r2, r0, #24
	lsl	r1, r3, r1
	lsr	r2, r3, r2
	rsb	ip, r0, #56
	orrs	r2, r2, r1
	ldr	r1, [sp, #20]
	lsl	r3, r3, ip
	orrs	r1, r1, r3
	ldr	r3, [sp, #24]
	str	r1, [sp, #20]
	adds	r0, r0, #8
	orrs	r3, r3, r2
	cmp	r0, #64
	str	r3, [sp, #24]
	bne	.L122
	mov	r2, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L188
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_normal_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cbz	r0, .L124
.L189:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	movs	r3, #2
	str	r0, [fp]
	str	r0, [r5, #12]
	b	.L186
.L124:
	ldrd	r2, r3, [sp, #20]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_normal_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L189
	ldrd	r2, [r9, #8]
	ldr	r1, [r6, #40]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_secure_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cbz	r0, .L126
.L187:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	movs	r3, #3
	str	r0, [fp]
	str	r0, [r5, #12]
	b	.L186
.L126:
	ldrd	r2, r3, [sp, #20]
	ldr	r1, [r6, #40]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_secure_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L187
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_xor_type1_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cbz	r0, .L128
.L185:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	movs	r3, #4
	str	r0, [fp]
	str	r0, [r5, #12]
	b	.L186
.L128:
	ldrd	r2, r3, [sp, #20]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_xor_type1_learning
	mov	r2, r0
	mov	r3, r1
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	beq	.L98
	b	.L185
.L129:
	ldr	r3, .L207
	str	r3, [fp]
	str	r3, [r5, #12]
	movs	r3, #0
	str	r3, [r6, #32]
.L95:
	movs	r4, #0
	b	.L94
.L208:
	.align	2
.L207:
	.word	.LC12
	.size	subghz_protocol_keeloq_check_remote_controller_selector, .-subghz_protocol_keeloq_check_remote_controller_selector
	.section	.rodata.subghz_protocol_keeloq_check_remote_controller.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"AN-Motors\000"
.LC16:
	.ascii	"HCS101\000"
.LC17:
	.ascii	"Aprimatic\000"
.LC18:
	.ascii	"Dea_Mio\000"
.LC19:
	.ascii	"Unsupported Prog Mode\000"
	.section	.text.subghz_protocol_keeloq_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_check_remote_controller, %function
subghz_protocol_keeloq_check_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	mov	r6, r1
	mov	r7, r2
	ldrb	r2, [r0, #28]	@ zero_extendqisi2
	ldr	r9, .L234+24
	ldrd	r0, [r0, #8]
	bl	subghz_protocol_blocks_reverse_key
	mov	r8, r1
	mov	r5, r0
	bl	subghz_custom_btn_get_prog_mode
	lsr	r10, r8, #28
	cmp	r0, #0
	bne	.L210
	ldr	r3, [r6, #12]
	cbnz	r3, .L211
	ldr	r3, .L234
	str	r3, [r6, #12]
.L211:
	ldr	r3, [r7]
	cbnz	r3, .L212
	ldr	r3, .L234
	str	r3, [r7]
.L212:
	ldr	fp, [r6, #12]
	ldrb	r3, [fp]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L213
	ubfx	r2, r5, #16, #8
	cmp	r2, r5, lsr #24
	lsr	r1, r5, #16
	ubfx	r3, r5, #0, #12
	bne	.L214
	ubfx	r2, r5, #12, #4
	cmp	r2, r10
	bne	.L220
	movw	r2, #1028
	cmp	r3, r2
	bne	.L230
.L227:
	ldr	r3, .L234+4
.L232:
	str	r3, [r7]
	movs	r5, #0
	str	r3, [r6, #12]
	str	r1, [r4, #32]
.L218:
	ldr	r3, [r4, #32]
	strh	r3, [r9]	@ movhi
.L221:
	bic	r3, r8, #-268435456
	str	r3, [r4, #24]
	strb	r10, [r4, #30]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L226
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L226:
	movs	r0, #4
	bl	subghz_custom_btn_set_max
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L214:
	cbnz	r3, .L220
	ubfx	r3, r5, #12, #4
	cmp	r3, r10
	beq	.L229
.L220:
	mov	r2, r5
	str	r7, [sp]
	mov	r3, r6
	mov	r1, r8
	mov	r0, r4
	bl	subghz_protocol_keeloq_check_remote_controller_selector
	mov	r5, r0
	b	.L218
.L213:
	ldr	r1, .L234+4
	mov	r0, fp
	bl	strcmp
	cbnz	r0, .L219
	lsrs	r1, r5, #16
	b	.L227
.L219:
	ldr	r1, .L234+8
	mov	r0, fp
	bl	strcmp
	cmp	r0, #0
	bne	.L220
	lsrs	r1, r5, #16
.L229:
	ldr	r3, .L234+8
	b	.L232
.L210:
	cmp	r0, #1
	bne	.L222
	ldr	r3, .L234+12
.L233:
	str	r3, [r7]
	str	r3, [r6, #12]
	ldrh	r3, [r9]
	str	r3, [r4, #32]
	movs	r5, #0
	b	.L221
.L222:
	cmp	r0, #2
	bne	.L224
	ldr	r3, .L234+16
	b	.L233
.L224:
	cmp	r0, #3
	bne	.L225
	ldr	r3, .L234+20
	b	.L233
.L225:
	ldr	ip, .L234+28
	.syntax unified
	sukima1322:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L230:
	cmp	r3, #0
	beq	.L229
	b	.L220
.L235:
	.align	2
.L234:
	.word	.LC0
	.word	.LC15
	.word	.LC16
	.word	.LC14
	.word	.LC17
	.word	.LC18
	.word	temp_counter.0
	.word	.LC19
	.size	subghz_protocol_keeloq_check_remote_controller, .-subghz_protocol_keeloq_check_remote_controller
	.section	.rodata.subghz_protocol_decoder_keeloq_serialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC20:
	.ascii	"DECODER Serialize: Unable to add Seed\000"
@ Furi log format
.LC21:
	.ascii	"DECODER Serialize: Unable to add manufa"
	.ascii	"cture name\000"
	.section	.text.subghz_protocol_decoder_keeloq_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keeloq_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keeloq_serialize, %function
subghz_protocol_decoder_keeloq_serialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	add	r7, r0, #40
	mov	r4, r0
	mov	r0, r7
	mov	r6, r1
	bl	subghz_block_generic_serialize
	ldr	r1, [r4, #92]
	mov	r5, r0
	add	r2, r4, #96
	mov	r0, r7
	bl	subghz_protocol_keeloq_check_remote_controller
	ldr	r1, .L248
	ldr	r0, [r4, #96]
	bl	strcmp
	cbnz	r0, .L237
	ldr	r3, [r4, #80]
	rev	r3, r3
	str	r3, [sp, #4]
	cbz	r5, .L238
	rev	r3, r3
	str	r3, [r4, #80]
.L236:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L238:
	movs	r3, #4
	ldr	r1, .L248+4
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L240
	ldr	r2, .L248+8
	ldr	r1, .L248+12
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [r4, #80]
.L241:
	mov	r5, #-1
	b	.L236
.L240:
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [r4, #80]
.L242:
	ldr	r2, [r4, #96]
	ldr	r1, .L248+16
	mov	r0, r6
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L244
	ldr	r2, .L248+20
	ldr	r1, .L248+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L241
.L237:
	cmp	r5, #0
	beq	.L242
	b	.L236
.L244:
	movs	r5, #0
	b	.L236
.L249:
	.align	2
.L248:
	.word	.LC14
	.word	.LC4
	.word	.LC20
	.word	.LC2
	.word	.LC7
	.word	.LC21
	.size	subghz_protocol_decoder_keeloq_serialize, .-subghz_protocol_decoder_keeloq_serialize
	.section	.rodata.subghz_protocol_decoder_keeloq_get_string.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX P"
	.ascii	"sCn:%04lX\015\012Hop:0x%08lX    Btn:%01X\015\012MF:"
	.ascii	"%s\000"
.LC23:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX  "
	.ascii	"  Cnt:%04lX\015\012Hop:0x%08lX    Btn:%01X\015\012M"
	.ascii	"F:%s\000"
.LC24:
	.ascii	"Erreka\000"
.LC25:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX  "
	.ascii	"  Cnt:%04lX\015\012Hop:0x%08lX    Btn:%01X\015\012M"
	.ascii	"F:%s PRG Sd:%08lX\000"
.LC26:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX  "
	.ascii	"  Cnt:%04lX\015\012Hop:0x%08lX    Btn:%01X\015\012M"
	.ascii	"F:%s Sd:%08lX\000"
.LC27:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX  "
	.ascii	"  Cnt:????\015\012Hop:0x%08lX    Btn:%01X\015\012MF"
	.ascii	":%s\000"
	.section	.text.subghz_protocol_decoder_keeloq_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keeloq_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keeloq_get_string, %function
subghz_protocol_decoder_keeloq_get_string:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r2, r0, #96
	sub	sp, sp, #44
	mov	r4, r0
	mov	r6, r1
	adds	r0, r0, #40
	ldr	r1, [r0, #52]
	ldr	r10, .L264+40
	bl	subghz_protocol_keeloq_check_remote_controller
	ldrd	r9, r8, [r4, #48]
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	str	r0, [sp, #36]
	mov	r1, r8
	mov	r0, r9
	bl	subghz_protocol_blocks_reverse_key
	ldr	r5, [r4, #96]
	ldrb	fp, [r4, #70]	@ zero_extendqisi2
	str	r0, [sp, #32]
	mov	r7, r1
	mov	r2, #260
	ldr	r1, .L264
	strb	fp, [r10, #11]
	mov	r0, r5
	strh	r2, [r10, #14]	@ movhi
	bl	strcmp
	cbnz	r0, .L251
	strb	r0, [r10, #10]
	strd	fp, r5, [sp, #20]
	ldr	r3, [sp, #32]
	str	r3, [sp, #16]
	ldr	r3, [r4, #72]
	ldr	r1, .L264+4
	strd	r7, r3, [sp, #8]
	strd	r8, r9, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
.L261:
	mov	r0, r6
	bl	furi_string_cat_printf
	b	.L250
.L251:
	ldr	r1, .L264+8
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L253
	movs	r2, #1
	strb	r2, [r10, #10]
	movs	r2, #16
	strb	r2, [r10, #9]
	ldr	r3, [sp, #32]
	ldr	r2, [r4, #72]
	str	r2, [r10]
	strd	fp, r5, [sp, #20]
	strd	r2, r3, [sp, #12]
	strd	r9, r7, [sp, #4]
	str	r8, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
.L262:
	ldr	r1, .L264+12
	b	.L261
.L253:
	ldr	r1, .L264+16
	mov	r0, r5
	bl	strcmp
	cbz	r0, .L254
	ldr	r1, .L264+20
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L255
.L254:
	movs	r2, #1
	strb	r2, [r10, #10]
	movs	r2, #16
	strb	r2, [r10, #9]
	ldr	r2, [r4, #72]
	str	r2, [r10]
	bl	subghz_custom_btn_get_prog_mode
	ldr	r5, [r4, #80]
	ldrb	r1, [r4, #70]	@ zero_extendqisi2
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #72]
	cmp	r0, #1
	ldr	r0, [r4, #96]
	str	r1, [sp, #20]
	strd	r0, r5, [sp, #24]
	bne	.L256
	ldr	r1, [sp, #32]
	str	r8, [sp]
	strd	r2, r1, [sp, #12]
	strd	r9, r7, [sp, #4]
	ldr	r1, .L264+24
	ldr	r2, [r4, #40]
.L263:
	mov	r0, r6
	bl	furi_string_cat_printf
.L250:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L256:
	ldr	r1, [sp, #36]
	str	r8, [sp]
	strd	r2, r1, [sp, #12]
	strd	r9, r7, [sp, #4]
	ldr	r1, .L264+28
	ldr	r2, [r4, #40]
	b	.L263
.L255:
	ldr	r1, .L264+32
	mov	r0, r5
	bl	strcmp
	ldr	r2, [r4, #40]
	ldrh	r1, [r4, #68]
	cbnz	r0, .L257
	ldr	r3, [sp, #32]
	str	r0, [r4, #72]
	strb	r0, [r10, #10]
	strd	r7, r3, [sp, #8]
	strd	fp, r5, [sp, #16]
	mov	r3, r1
	strd	r8, r9, [sp]
	ldr	r1, .L264+36
	mov	r0, r6
	bl	furi_string_cat_printf
	b	.L250
.L257:
	movs	r0, #1
	strb	r0, [r10, #10]
	movs	r0, #16
	strb	r0, [r10, #9]
	ldr	r3, [sp, #36]
	ldr	r0, [r4, #72]
	str	r0, [r10]
	strd	r0, r3, [sp, #12]
	strd	fp, r5, [sp, #20]
	strd	r9, r7, [sp, #4]
	str	r8, [sp]
	mov	r3, r1
	b	.L262
.L265:
	.align	2
.L264:
	.word	.LC15
	.word	.LC22
	.word	.LC16
	.word	.LC23
	.word	.LC14
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC12
	.word	.LC27
	.word	subghz_block_generic_global
	.size	subghz_protocol_decoder_keeloq_get_string, .-subghz_protocol_decoder_keeloq_get_string
	.section	.rodata.subghz_protocol_keeloq_gen_data.str1.1,"aMS",%progbits,1
@ Furi log format
.LC28:
	.ascii	"Button sucessfully changed to 0x%X\000"
	.global	__paritysi2
	.section	.text.subghz_protocol_keeloq_gen_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_gen_data, %function
subghz_protocol_keeloq_gen_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r3
	ldr	r3, [r0, #76]
	strb	r1, [sp, #7]
	mov	r5, r0
	mov	r4, r2
	cbnz	r3, .L267
	ldr	r3, .L380
	str	r3, [r0, #76]
.L267:
	bl	subghz_custom_btn_get_prog_mode
	mov	r8, r0
	cbnz	r6, .L269
	ldr	r3, .L380+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #7
	beq	.L269
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L271
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L271:
	cmp	r8, #1
	bne	.L272
	ldr	r3, .L380+8
.L374:
	str	r3, [r5, #76]
.L269:
	ldr	r9, [r5, #76]
	ldr	r7, .L380+12
.L274:
	ldrb	r10, [r7]	@ zero_extendqisi2
	cmp	r10, #0
	bne	.L276
	mov	r10, #160
.L275:
	and	r7, r10, #15
	cmp	r6, #0
	bne	.L277
	ldr	r3, .L380+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #7
	beq	.L277
	bl	subghz_custom_btn_get
	mov	r9, r0
	bl	subghz_custom_btn_get_original
	lsr	r6, r10, #4
	cmp	r6, #0
	mov	r3, r0
	it	eq
	moveq	r6, #10
	cmp	r9, #0
	beq	.L334
	add	r2, r9, #-1
	cmp	r2, #3
	bhi	.L334
	tbb	[pc, r2]
.L281:
	.byte	(.L284-.L281)/2
	.byte	(.L283-.L281)/2
	.byte	(.L282-.L281)/2
	.byte	(.L280-.L281)/2
	.p2align 1
.L272:
	cmp	r8, #2
	bne	.L273
	ldr	r3, .L380+16
	b	.L374
.L273:
	cmp	r8, #3
	bne	.L269
	ldr	r3, .L380+20
	b	.L374
.L276:
	mov	r1, r9
	adds	r0, r7, #1
	bl	strcmp
	cmp	r0, #0
	beq	.L275
	mov	r0, r7
	bl	strlen
	adds	r0, r0, #1
	add	r7, r7, r0
	b	.L274
.L284:
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #8
	bhi	.L335
	movw	r6, #289
	lsrs	r6, r6, r3
	and	r6, r6, #1
	adds	r6, r6, #1
.L279:
	strb	r6, [sp, #7]
.L277:
	add	r0, sp, #7
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L285
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L380+24
	ldr	r1, .L380+28
	movs	r0, #5
	bl	furi_log_print_format
.L285:
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	ldr	r6, [r5, #48]
	subs	r3, r7, #6
	cmp	r3, #2
	orr	r6, r6, r2, lsl #28
	bhi	.L286
	subs	r3, r7, #5
	cmp	r2, #15
	uxtb	r3, r3
	beq	.L341
	cmp	r8, r3
	bne	.L286
	movs	r0, #0
	bl	subghz_custom_btn_set_prog_mode
	cmp	r4, #0
	bne	.L287
	ldr	r8, [r5, #48]
	ldr	r4, [r5, #56]
.L288:
	subs	r7, r7, #1
	cmp	r7, #7
	bhi	.L308
	tbh	[pc, r7, lsl #1]
.L310:
	.2byte	(.L316-.L310)/2
	.2byte	(.L315-.L310)/2
	.2byte	(.L314-.L310)/2
	.2byte	(.L347-.L310)/2
	.2byte	(.L312-.L310)/2
	.2byte	(.L308-.L310)/2
	.2byte	(.L311-.L310)/2
	.2byte	(.L309-.L310)/2
	.p2align 1
.L283:
	cmp	r0, #4
	it	ne
	movne	r6, #4
	b	.L279
.L282:
	cmp	r0, #8
	beq	.L337
	cmp	r0, #9
	beq	.L338
	cmp	r0, #6
	ite	eq
	moveq	r6, #9
	movne	r6, #8
	b	.L279
.L280:
	cmp	r0, #15
	bhi	.L279
	movw	r2, #33808
	lsr	r3, r2, r0
	tst	r3, #1
	it	ne
	movne	r6, #2
	b	.L279
.L334:
	mov	r6, r3
	b	.L279
.L335:
	mov	r6, r9
	b	.L279
.L337:
	movs	r6, #2
	b	.L279
.L338:
	movs	r6, #6
	b	.L279
.L341:
	mov	r8, r3
.L286:
	mov	r0, r8
	bl	subghz_custom_btn_set_prog_mode
	cmp	r8, #1
	bne	.L289
	ldr	r0, [r5, #64]
.L290:
	ldrb	r2, [r5, #52]	@ zero_extendqisi2
	mov	r1, r6
	bl	subghz_protocol_blocks_reverse_key
	strd	r0, [r5, #32]
	b	.L292
.L289:
	cmp	r8, #2
	beq	.L342
	cbz	r4, .L291
	cmp	r8, #0
	beq	.L287
	cmp	r8, #3
	bne	.L292
	movs	r0, #0
	b	.L290
.L291:
	cmp	r8, #0
	beq	.L293
	cmp	r8, #3
	bne	.L292
	mov	r0, r4
	b	.L290
.L287:
	ldr	r3, .L380+4
	ldr	r4, .L380+32
	ldrb	r1, [r3]	@ zero_extendqisi2
	ldr	r2, [r5, #56]
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r1, .L295
	cbz	r3, .L296
.L295:
	movw	r2, #65535
	movs	r1, #0
	add	r0, r5, #56
	bl	subghz_block_counter_next
	movs	r3, #0
	strb	r3, [r4]
.L293:
	cmp	r7, #9
	ldr	r8, [r5, #48]
	ldr	r4, [r5, #56]
	bne	.L306
	ldrd	r0, [r5, #32]
	ldrb	r2, [r5, #52]	@ zero_extendqisi2
	bl	subghz_protocol_blocks_reverse_key
.L379:
	cmp	r0, #0
	bne	.L290
	b	.L292
.L296:
	subs	r3, r1, #1
	cmp	r3, #5
	bhi	.L297
	adr	r0, .L298
	ldr	pc, [r0, r3, lsl #2]
	.p2align 2
.L298:
	.word	.L301+1
	.word	.L297+1
	.word	.L300+1
	.word	.L300+1
	.word	.L299+1
	.word	.L293+1
	.p2align 1
.L297:
	add	r3, r2, #13056
	adds	r3, r3, #51
	cmp	r3, #65536
.L375:
	it	cs
	movcs	r3, #0
	b	.L376
.L301:
	movw	r2, #65535
	movs	r1, #0
	add	r0, r5, #56
	bl	subghz_block_counter_jump
	b	.L293
.L300:
	cmp	r1, #3
	ite	ne
	movne	r3, #123
	moveq	r3, #6
	add	r1, r3, #32768
	adds	r1, r1, #1
	cmp	r1, r2
	beq	.L376
	cmp	r3, r2
	beq	.L305
	add	r3, r3, #32768
	cmp	r3, r2
	bne	.L376
.L305:
	adds	r3, r2, #1
.L376:
	str	r3, [r5, #56]
	b	.L293
.L299:
	adds	r3, r2, #1
	cmp	r3, #65536
	movw	r3, #65535
	b	.L375
.L306:
	cmp	r7, #10
	bne	.L307
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	lsls	r3, r4, #16
	lsls	r0, r0, #12
	uxth	r0, r0
	and	r3, r3, #16711680
	orrs	r0, r0, r3
	orr	r0, r0, r4, lsl #24
	orr	r0, r0, #1024
	orr	r0, r0, #4
	b	.L290
.L307:
	cmp	r7, #11
	bne	.L288
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	lsls	r3, r3, #12
	uxth	r3, r3
	orrs	r0, r3, r4, lsl #16
	bne	.L290
.L292:
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L381:
	.align	2
.L380:
	.word	.LC0
	.word	keeloq_counter_mode
	.word	.LC14
	.word	keeloq_manufacturers
	.word	.LC17
	.word	.LC18
	.word	.LC28
	.word	.LC2
	.word	bypass
.L312:
	mov	r7, #256
.L313:
	ldr	r0, [r5, #72]
	bl	subghz_keystore_get_data
	mov	r9, #0
	mov	fp, r0
	movs	r2, #24
.L331:
	ldr	r3, [fp]
	cmp	r3, r9
	bls	.L292
	mul	r3, r2, r9
	ldr	r1, [fp, #8]
	ldr	r0, [r1, r3]
	add	r10, r1, r3
	bl	furi_string_get_cstr
	ldr	r1, [r5, #76]
	bl	strcmp
	add	r9, r9, #1
	movs	r2, #24
	cmp	r0, #0
	bne	.L331
	ldrh	r1, [r10, #16]
	cbnz	r1, .L317
	ldr	r3, [r5, #72]
	ldrb	r1, [r3, #16]	@ zero_extendqisi2
	cmp	r1, #4
	bhi	.L292
.L317:
	subs	r1, r1, #1
	ldrd	r2, r3, [r10, #8]
	cmp	r1, #14
	bhi	.L292
	adr	r0, .L321
	ldr	pc, [r0, r1, lsl #2]
	.p2align 2
.L321:
	.word	.L329+1
	.word	.L328+1
	.word	.L327+1
	.word	.L326+1
	.word	.L292+1
	.word	.L325+1
	.word	.L292+1
	.word	.L292+1
	.word	.L292+1
	.word	.L292+1
	.word	.L292+1
	.word	.L324+1
	.word	.L323+1
	.word	.L322+1
	.word	.L320+1
	.p2align 1
.L316:
	ubfx	r7, r8, #0, #12
	b	.L313
.L315:
	uxtb	r7, r8
	b	.L313
.L311:
	ubfx	r7, r8, #0, #10
	mov	r0, r7
	bl	__paritysi2
	cmp	r0, #0
	bne	.L313
.L378:
	orr	r7, r7, #3072
	b	.L313
.L309:
	ubfx	r7, r8, #0, #10
	b	.L378
.L308:
	ubfx	r7, r8, #0, #10
	b	.L313
.L328:
	mov	r0, r6
	bl	subghz_protocol_keeloq_common_normal_learning
.L377:
	mov	r2, r0
	mov	r3, r1
.L329:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	orr	r0, r4, r0, lsl #28
	orr	r0, r0, r7, lsl #16
	bl	subghz_protocol_keeloq_common_encrypt
	b	.L379
.L327:
	ldr	r1, [r5, #64]
	mov	r0, r6
	bl	subghz_protocol_keeloq_common_secure_learning
	b	.L377
.L326:
	mov	r0, r8
	bl	subghz_protocol_keeloq_common_magic_xor_type1_learning
	b	.L377
.L325:
	mov	r0, r6
	bl	subghz_protocol_keeloq_common_magic_serial_type1_learning
	b	.L377
.L322:
	mov	r0, r6
	bl	subghz_protocol_keeloq_common_learning_aerf
	b	.L377
.L324:
	ldr	r1, [r5, #64]
	mov	r0, r6
	bl	subghz_protocol_keeloq_common_learning_erreka
	b	.L377
.L323:
	mov	r0, r6
	bl	subghz_protocol_keeloq_common_learning_pujol
	b	.L377
.L320:
	uxtb	r7, r8
	b	.L329
.L314:
	movs	r7, #0
	b	.L313
.L347:
	mov	r7, #462
	b	.L313
.L342:
	ldr	r0, .L382
	b	.L290
.L383:
	.align	2
.L382:
	.word	439041101
	.size	subghz_protocol_keeloq_gen_data, .-subghz_protocol_keeloq_gen_data
	.section	.text.subghz_protocol_encoder_keeloq_encode_to_timings,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keeloq_encode_to_timings, %function
subghz_protocol_encoder_keeloq_encode_to_timings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r3
	movs	r3, #0
	mov	r4, r0
	bl	subghz_protocol_keeloq_gen_data
	cbz	r0, .L384
	ldr	r1, .L389
	ldr	r0, [r4, #76]
	bl	strcmp
	cmp	r0, #0
	ldr	r0, [r4, #20]
	mov	r2, #400
	mov	r1, #12
	add	r0, r0, r6, lsl #2
	movw	r5, #11600
	it	ne
	movne	r5, #16000
	bl	subghz_block_upload_pairs
	ldr	r2, [r0, #-4]
	mov	r1, #4000
	bfi	r2, r1, #0, #30
	movs	r3, #1
	str	r2, [r0, #-4]
	str	r3, [sp, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r2, [r4, #32]
	ldr	r1, .L389+4
	bl	subghz_block_upload_bits
	ldr	r3, .L389+8
	ldr	r2, .L389+12
	str	r3, [r0, #8]
	strd	r3, r2, [r0]
	orr	r5, r5, #1073741824
	ldr	r3, [r4, #20]
	str	r5, [r0, #12]
	adds	r0, r0, #16
	subs	r0, r0, r3
	asrs	r0, r0, #2
.L384:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L390:
	.align	2
.L389:
	.word	.LC9
	.word	subghz_protocol_keeloq_bits
	.word	-2147483248
	.word	1073742624
	.size	subghz_protocol_encoder_keeloq_encode_to_timings, .-subghz_protocol_encoder_keeloq_encode_to_timings
	.section	.rodata.subghz_protocol_encoder_keeloq_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC29:
	.ascii	"ENCODER: Missing Seed\000"
@ Furi log format
.LC30:
	.ascii	"ENCODER: Missing Manufacture\000"
.LC31:
	.ascii	"Key\000"
	.section	.text.subghz_protocol_encoder_keeloq_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keeloq_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keeloq_deserialize, %function
subghz_protocol_encoder_keeloq_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	add	r6, r0, #24
	mov	r4, r0
	movs	r2, #64
	mov	r0, r6
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r7, r0
	cbnz	r0, .L391
	ldrh	r3, [r4, #52]
	cmp	r3, #64
	beq	.L393
	ldr	r2, .L430
.L429:
	ldr	r1, .L430+4
	movs	r0, #2
	bl	furi_log_print_format
.L391:
	mov	r0, r7
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L393:
	ldr	r3, [r4, #64]
	ldr	r1, .L430+8
	rev	r3, r3
	str	r3, [sp, #4]
	movs	r3, #4
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L395
	ldr	r2, .L430+12
	ldr	r1, .L430+4
	movs	r0, #5
	bl	furi_log_print_format
.L395:
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [r4, #64]
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L396
.L400:
	ldr	r2, .L430+16
	b	.L429
.L396:
	ldr	r2, [r4, #80]
	ldr	r1, .L430+20
	mov	r0, r5
	bl	flipper_format_read_string
	cbz	r0, .L397
	ldr	r0, [r4, #80]
	bl	furi_string_get_cstr
	ldr	r8, [r4, #72]
	str	r0, [r4, #76]
	ldr	r1, .L430+24
	str	r0, [r8, #12]
	bl	strcmp
	cbnz	r0, .L399
	ldr	r3, .L430+28
	str	r3, [r4, #76]
	mov	r0, r5
	str	r3, [r8, #12]
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L400
	ldr	r2, [r4, #76]
	ldr	r1, .L430+20
	mov	r0, r5
	bl	flipper_format_update_string_cstr
	cbnz	r0, .L399
	ldr	r2, .L430+32
	ldr	r1, .L430+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r7, #-1
	b	.L391
.L397:
	ldr	r2, .L430+36
	ldr	r1, .L430+4
	movs	r0, #5
	bl	furi_log_print_format
.L399:
	ldr	r1, .L430+40
	mov	r0, r5
	bl	subghz_block_read_counter_mode
	cmp	r0, #0
	beq	.L391
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L400
	add	r2, r4, #76
	ldr	r1, [r4, #72]
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_remote_controller
	mov	r1, r5
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	movs	r3, #0
	str	r3, [r4, #16]
	ldr	r3, .L430+44
	ldrb	r9, [r4, #54]	@ zero_extendqisi2
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	cbnz	r2, .L402
	ldrb	r3, [r3, #13]	@ zero_extendqisi2
	cbz	r3, .L403
.L402:
	ldr	r3, .L430+48
	movs	r2, #1
	strb	r2, [r3]
.L403:
	ldr	r3, .L430+40
	ldrb	r6, [r3]	@ zero_extendqisi2
	cmp	r6, #7
	bne	.L404
	ldr	r3, .L430+48
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L404
	movs	r2, #1
	ldr	r8, [r4, #56]
	str	r2, [r4, #8]
.L410:
	cmp	r6, #3
	bne	.L405
	movs	r2, #0
	str	r2, [r4, #56]
	mov	r1, r2
	mov	r0, r4
	bl	subghz_protocol_encoder_keeloq_encode_to_timings
	mov	r3, r0
.L426:
	uxth	r2, r8
	str	r2, [r4, #56]
	mov	r1, r9
	movs	r2, #0
	mov	r0, r4
	bl	subghz_protocol_encoder_keeloq_encode_to_timings
	mov	r3, r0
.L427:
	uxth	r8, r8
	add	r2, r8, #1
	str	r2, [r4, #56]
	movs	r2, #0
.L428:
	mov	r1, r9
	mov	r0, r4
	bl	subghz_protocol_encoder_keeloq_encode_to_timings
	str	r0, [r4, #16]
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L411
	ldr	r2, .L430+16
	ldr	r1, .L430+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r7, #9
	b	.L391
.L405:
	cmp	r6, #2
	beq	.L426
	cmp	r6, #1
	beq	.L427
	movs	r2, #1
	movs	r1, #0
	mov	r0, r4
	bl	subghz_protocol_encoder_keeloq_encode_to_timings
	subs	r6, r6, #1
	mov	r3, r0
	uxtb	r6, r6
	b	.L410
.L404:
	movs	r3, #3
	str	r3, [r4, #8]
	movs	r2, #1
	movs	r3, #0
	b	.L428
.L411:
	ldrd	r2, [r4, #32]
	ldr	r1, .L430+52
	mov	r0, r5
	bl	subghz_block_update_hex64
	cbz	r0, .L413
	movs	r3, #0
	str	r3, [r4, #12]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L391
.L413:
	mvn	r7, #7
	b	.L391
.L431:
	.align	2
.L430:
	.word	.LC3
	.word	.LC2
	.word	.LC4
	.word	.LC29
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC30
	.word	keeloq_counter_mode
	.word	subghz_block_generic_global
	.word	bypass
	.word	.LC31
	.size	subghz_protocol_encoder_keeloq_deserialize, .-subghz_protocol_encoder_keeloq_deserialize
	.section	.text.subghz_protocol_keeloq_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_create_data, %function
subghz_protocol_keeloq_create_data:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	mov	r1, r3
	cbnz	r0, .L433
	mov	ip, #2
	.syntax unified
	sukima2613:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L433:
	ldrh	r3, [sp, #16]
	str	r3, [r0, #56]
	ldr	r3, [sp, #20]
	str	r3, [r0, #76]
	movs	r3, #64
	str	r2, [r0, #48]
	strh	r3, [r0, #52]	@ movhi
	movs	r2, #0
	movs	r3, #1
	bl	subghz_protocol_keeloq_gen_data
	cbz	r0, .L434
	ldr	r2, [sp, #24]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
.L434:
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_keeloq_create_data, .-subghz_protocol_keeloq_create_data
	.section	.text.subghz_protocol_keeloq_seed_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_seed_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_seed_create_data, %function
subghz_protocol_keeloq_seed_create_data:
	@ args = 16, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	strb	r3, [r0, #54]
	mov	r1, r3
	ldrh	r3, [sp, #16]
	str	r3, [r0, #56]
	ldr	r3, [sp, #20]
	str	r3, [r0, #64]
	ldr	r3, [sp, #24]
	str	r3, [r0, #76]
	movs	r3, #64
	str	r2, [r0, #48]
	strh	r3, [r0, #52]	@ movhi
	movs	r2, #0
	movs	r3, #1
	mov	r4, r0
	bl	subghz_protocol_keeloq_gen_data
	cbz	r0, .L439
	ldr	r2, [sp, #28]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
.L439:
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_keeloq_seed_create_data, .-subghz_protocol_keeloq_seed_create_data
	.section	.bss.temp_counter.0,"aw",%nobits
	.align	1
	.type	temp_counter.0, %object
	.size	temp_counter.0, 2
temp_counter.0:
	.space	2
	.section	.rodata.subghz_protocol_keeloq_bits,"a"
	.align	1
	.type	subghz_protocol_keeloq_bits, %object
	.size	subghz_protocol_keeloq_bits, 10
subghz_protocol_keeloq_bits:
	.short	800
	.short	400
	.short	400
	.short	800
	.byte	1
	.space	1
	.section	.rodata.keeloq_manufacturers,"a"
	.type	keeloq_manufacturers, %object
	.size	keeloq_manufacturers, 344
keeloq_manufacturers:
	.ascii	"\366BFT\000\367Aprimatic\000\370Dea_Mio\000\241DTM_"
	.ascii	"Neo\000\241Came_Space\000\241Rosh\000\241Rossi\000\241"
	.ascii	"Pecinin\000\241Fadini\000\261FAAC_RC,XT\000\241Clem"
	.ascii	"sa_Mutancode\000\261Genius_Bravo\000\241GSN\000\241"
	.ascii	"Steelmate\000\321Cardin_S449\000\221Stilmatic\000\241"
	.ascii	"Wisniowski\000\241ATA_PTX4\000\241Seav\000\262NICE_"
	.ascii	"Smilo\000\362NICE_MHOUSE\000\242JCM_Tech\000\242Puj"
	.ascii	"ol_Vario\000\242Pujol\000\242Erreka\000\243Beninca\000"
	.ascii	"\243Merlin\000\244Centurion\000\265Monarch\000\220N"
	.ascii	"ovoferm\000`EcoStar\000`Sommer\000\251Unknown\000\312"
	.ascii	"AN-Motors\000\253HCS101\000\000"
	.global	subghz_protocol_keeloq
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC32:
	.ascii	"KeeLoq\000"
	.section	.rodata.subghz_protocol_keeloq,"a"
	.align	2
	.type	subghz_protocol_keeloq, %object
	.size	subghz_protocol_keeloq, 20
subghz_protocol_keeloq:
	.word	.LC32
	.byte	2
	.space	1
	.short	958
	.word	subghz_protocol_keeloq_encoder
	.word	subghz_protocol_keeloq_decoder
	.space	4
	.global	subghz_protocol_keeloq_encoder
	.section	.rodata.subghz_protocol_keeloq_encoder,"a"
	.align	2
	.type	subghz_protocol_keeloq_encoder, %object
	.size	subghz_protocol_keeloq_encoder, 20
subghz_protocol_keeloq_encoder:
	.word	subghz_protocol_encoder_keeloq_alloc
	.word	subghz_protocol_encoder_keeloq_free
	.word	subghz_protocol_encoder_keeloq_deserialize
	.word	subghz_protocol_encoder_keeloq_stop
	.word	subghz_protocol_encoder_keeloq_yield
	.global	subghz_protocol_keeloq_decoder
	.section	.rodata.subghz_protocol_keeloq_decoder,"a"
	.align	2
	.type	subghz_protocol_keeloq_decoder, %object
	.size	subghz_protocol_keeloq_decoder, 40
subghz_protocol_keeloq_decoder:
	.word	subghz_protocol_decoder_keeloq_alloc
	.word	subghz_protocol_decoder_keeloq_free
	.word	subghz_protocol_decoder_keeloq_feed
	.word	subghz_protocol_decoder_keeloq_reset
	.word	0
	.word	subghz_protocol_decoder_keeloq_get_string
	.word	subghz_protocol_decoder_keeloq_serialize
	.word	subghz_protocol_decoder_keeloq_deserialize
	.word	subghz_protocol_decoder_keeloq_get_hash_data
	.word	0
	.section	.bss.keeloq_counter_mode,"aw",%nobits
	.type	keeloq_counter_mode, %object
	.size	keeloq_counter_mode, 1
keeloq_counter_mode:
	.space	1
	.section	.bss.bypass,"aw",%nobits
	.type	bypass, %object
	.size	bypass, 1
bypass:
	.space	1
