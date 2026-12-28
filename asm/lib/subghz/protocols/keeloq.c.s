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
	.section	.text.subghz_protocol_encoder_keeloq_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keeloq_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keeloq_stop, %function
subghz_protocol_encoder_keeloq_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_keeloq_stop, .-subghz_protocol_encoder_keeloq_stop
	.section	.text.subghz_protocol_encoder_keeloq_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keeloq_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keeloq_yield, %function
subghz_protocol_encoder_keeloq_yield:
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
	.size	subghz_protocol_encoder_keeloq_yield, .-subghz_protocol_encoder_keeloq_yield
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
	.section	.rodata.subghz_protocol_encoder_keeloq_alloc.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"KeeLoq\000"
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
	mov	r5, r0
	movs	r0, #88
	bl	malloc
	ldr	r3, .L17
	str	r3, [r0]
	ldr	r3, .L17+4
	str	r3, [r0, #24]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	movs	r3, #3
	str	r3, [r4, #8]
	movw	r3, #1100
	str	r0, [r4, #72]
	str	r3, [r4, #16]
	movw	r0, #4400
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	bl	furi_string_alloc
	str	r0, [r4, #80]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L18:
	.align	2
.L17:
	.word	subghz_protocol_keeloq
	.word	.LC1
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
	mov	r5, r0
	movs	r0, #104
	bl	malloc
	ldr	r3, .L22
	str	r3, [r0]
	ldr	r3, .L22+4
	str	r3, [r0, #40]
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
	.word	.LC1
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
	.section	.text.subghz_protocol_decoder_keeloq_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keeloq_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keeloq_get_hash_data, %function
subghz_protocol_decoder_keeloq_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_keeloq_get_hash_data, .-subghz_protocol_decoder_keeloq_get_hash_data
	.section	.rodata.subghz_protocol_decoder_keeloq_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Deserialize error\000"
.LC3:
	.ascii	"SubGhzProtocolKeeloq\000"
.LC4:
	.ascii	"Wrong number of bits in key\000"
.LC5:
	.ascii	"Seed\000"
.LC6:
	.ascii	"DECODER: Missing Seed\000"
.LC7:
	.ascii	"Rewind error\000"
.LC8:
	.ascii	"Manufacture\000"
.LC9:
	.ascii	"Sommer(fsk476)\000"
.LC10:
	.ascii	"Sommer\000"
.LC11:
	.ascii	"DECODER: Unable to fix Sommer manufacture name\000"
.LC12:
	.ascii	"DECODER: Missing Manufacture\000"
.LC13:
	.ascii	"CounterMode\000"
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
	ldr	r2, .L89
.L88:
	ldr	r1, .L89+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r6, #-1
.L68:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L69:
	ldrh	r3, [r4, #68]
	cmp	r3, #64
	beq	.L71
	ldr	r2, .L89+8
	b	.L88
.L71:
	ldr	r3, [r4, #80]
	ldr	r1, .L89+12
	rev	r3, r3
	str	r3, [sp]
	mov	r2, sp
	movs	r3, #4
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L72
	ldr	r2, .L89+16
	ldr	r1, .L89+4
	movs	r0, #5
	bl	furi_log_print_format
.L72:
	ldr	r3, [sp]
	rev	r3, r3
	str	r3, [r4, #80]
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L73
.L77:
	ldr	r2, .L89+20
	b	.L88
.L73:
	ldr	r2, [r4, #100]
	ldr	r1, .L89+24
	mov	r0, r5
	bl	flipper_format_read_string
	cbz	r0, .L74
	ldr	r0, [r4, #100]
	bl	furi_string_get_cstr
	ldr	r7, [r4, #92]
	str	r0, [r4, #96]
	ldr	r1, .L89+28
	str	r0, [r7, #12]
	bl	strcmp
	cbnz	r0, .L76
	ldr	r3, .L89+32
	str	r3, [r4, #96]
	mov	r0, r5
	str	r3, [r7, #12]
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L77
	ldr	r2, [r4, #96]
	ldr	r1, .L89+24
	mov	r0, r5
	bl	flipper_format_update_string_cstr
	cbnz	r0, .L76
	ldr	r2, .L89+36
	b	.L88
.L74:
	ldr	r2, .L89+40
	ldr	r1, .L89+4
	movs	r0, #5
	bl	furi_log_print_format
.L76:
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L77
	movs	r3, #1
	ldr	r1, .L89+44
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r3, r0
	cbz	r0, .L79
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
.L79:
	ldr	r2, .L89+48
	mov	r0, r5
	strb	r3, [r2]
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L68
	b	.L77
.L90:
	.align	2
.L89:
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
	bne	.L95
	ubfx	r2, r1, #16, #8
	cmp	r3, r2
	beq	.L93
	cbnz	r2, .L95
.L93:
	uxth	r1, r1
	str	r1, [r0, #32]
	movs	r0, #1
	bx	lr
.L95:
	movs	r0, #0
	bx	lr
	.size	subghz_protocol_keeloq_check_decrypt, .-subghz_protocol_keeloq_check_decrypt
	.section	.rodata.subghz_protocol_keeloq_check_remote_controller_selector.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"Unknown\000"
.LC15:
	.ascii	"Centurion\000"
.LC16:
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
	ldr	r1, .L207
	ldr	fp, [sp, #88]
	str	r3, [sp, #32]
	mov	r0, r3
	bl	strcmp
	cmp	r0, #0
	beq	.L97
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
.L185:
	str	r3, [sp, #28]
	ldr	r3, [sp, #36]
	ldr	r2, [sp, #28]
	ldr	r3, [r3]
	cmp	r2, r3
	bcs	.L131
	mov	r3, r2
	movs	r2, #24
	mul	r7, r2, r3
	ldr	r3, [sp, #36]
	ldr	r8, [r3, #8]
	ldr	r3, [sp, #44]
	add	r9, r8, r7
	cbz	r3, .L132
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	ldr	r1, [sp, #32]
	bl	strcmp
	cmp	r0, #0
	bne	.L100
.L132:
	ldrh	r3, [r9, #16]
	cmp	r3, #15
	bhi	.L100
	tbh	[pc, r3, lsl #1]
.L102:
	.2byte	(.L113-.L102)/2
	.2byte	(.L101-.L102)/2
	.2byte	(.L111-.L102)/2
	.2byte	(.L110-.L102)/2
	.2byte	(.L109-.L102)/2
	.2byte	(.L100-.L102)/2
	.2byte	(.L108-.L102)/2
	.2byte	(.L107-.L102)/2
	.2byte	(.L106-.L102)/2
	.2byte	(.L100-.L102)/2
	.2byte	(.L100-.L102)/2
	.2byte	(.L100-.L102)/2
	.2byte	(.L105-.L102)/2
	.2byte	(.L104-.L102)/2
	.2byte	(.L103-.L102)/2
	.2byte	(.L101-.L102)/2
	.p2align 1
.L111:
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
	ldr	r1, .L207+4
	bl	strcmp
	cmp	r0, #0
	bne	.L205
	ldr	r3, [sp, #40]
	cmp	r3, r4, lsr #28
	bne	.L100
	ubfx	r3, r4, #16, #10
	cmp	r3, #462
	bne	.L100
	uxth	r3, r4
	str	r3, [r6, #32]
.L193:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	str	r0, [fp]
	str	r0, [r5, #12]
.L96:
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L110:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	ldr	r1, .L207+8
	bl	strcmp
	cmp	r0, #0
	bne	.L135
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
	bne	.L193
	ldr	r3, [sp, #16]
	bic	r3, r3, #-268435456
	str	r3, [r6, #40]
	movs	r3, #1
.L184:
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
	bne	.L193
	ldr	r3, [sp, #20]
	cbz	r3, .L120
	str	r0, [r6, #40]
.L120:
	ldrd	r2, [r9, #8]
	ldr	r1, [r6, #40]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_secure_learning
.L206:
	mov	r2, r0
	mov	r3, r1
.L195:
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r4, r0
.L205:
	ldr	r2, [sp, #8]
	mov	r3, r10
	mov	r1, r4
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cmp	r0, #0
	bne	.L193
.L100:
	ldr	r3, [sp, #28]
	adds	r3, r3, #1
	b	.L185
.L135:
	movs	r3, #0
	b	.L184
.L109:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_xor_type1_learning
	b	.L206
.L108:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_serial_type1_learning
	b	.L206
.L107:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_serial_type2_learning
	b	.L206
.L106:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_magic_serial_type3_learning
	b	.L206
.L103:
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
	bne	.L193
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
	bne	.L193
	ldr	r2, [sp, #20]
	mov	r3, r9
	b	.L195
.L105:
	ldrd	r2, [r9, #8]
	ldr	r1, [r6, #40]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_learning_erreka
	b	.L206
.L104:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #16]
	bl	subghz_protocol_keeloq_common_learning_pujol
	b	.L206
.L101:
	ldrd	r2, [r9, #8]
	b	.L195
.L113:
	ldrd	r2, [r9, #8]
	ldr	r0, [sp, #12]
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r2, [sp, #8]
	mov	r4, r0
	mov	r1, r0
	mov	r3, r10
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_decrypt
	cbz	r0, .L123
.L190:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	movs	r3, #1
	str	r0, [fp]
	str	r0, [r5, #12]
.L188:
	strb	r3, [r5, #16]
	b	.L96
.L208:
	.align	2
.L207:
	.word	.LC14
	.word	.LC15
	.word	.LC16
.L123:
	ldrd	lr, r4, [r9, #8]
	strd	r0, r0, [sp, #20]
.L124:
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
	bne	.L124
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
	bne	.L190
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
	cbz	r0, .L126
.L191:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	movs	r3, #2
	str	r0, [fp]
	str	r0, [r5, #12]
	b	.L188
.L126:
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
	bne	.L191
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
	cbz	r0, .L128
.L189:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	movs	r3, #3
	str	r0, [fp]
	str	r0, [r5, #12]
	b	.L188
.L128:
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
	bne	.L189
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
	cbz	r0, .L130
.L187:
	ldr	r0, [r8, r7]
	bl	furi_string_get_cstr
	movs	r3, #4
	str	r0, [fp]
	str	r0, [r5, #12]
	b	.L188
.L130:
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
	beq	.L100
	b	.L187
.L131:
	ldr	r3, .L209
	str	r3, [fp]
	str	r3, [r5, #12]
	movs	r3, #0
	str	r3, [r6, #32]
.L97:
	movs	r4, #0
	b	.L96
.L210:
	.align	2
.L209:
	.word	.LC14
	.size	subghz_protocol_keeloq_check_remote_controller_selector, .-subghz_protocol_keeloq_check_remote_controller_selector
	.section	.rodata.subghz_protocol_keeloq_check_remote_controller.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"AN-Motors\000"
.LC18:
	.ascii	"HCS101\000"
.LC19:
	.ascii	"Aprimatic\000"
.LC20:
	.ascii	"Dea_Mio\000"
.LC21:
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
	ldr	r9, .L236+24
	ldrd	r0, [r0, #8]
	bl	subghz_protocol_blocks_reverse_key
	mov	r8, r1
	mov	r5, r0
	bl	subghz_custom_btn_get_prog_mode
	lsr	r10, r8, #28
	cmp	r0, #0
	bne	.L212
	ldr	r3, [r6, #12]
	cbnz	r3, .L213
	ldr	r3, .L236
	str	r3, [r6, #12]
.L213:
	ldr	r3, [r7]
	cbnz	r3, .L214
	ldr	r3, .L236
	str	r3, [r7]
.L214:
	ldr	fp, [r6, #12]
	ldrb	r3, [fp]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L215
	ubfx	r2, r5, #16, #8
	cmp	r2, r5, lsr #24
	lsr	r1, r5, #16
	ubfx	r3, r5, #0, #12
	bne	.L216
	ubfx	r2, r5, #12, #4
	cmp	r2, r10
	bne	.L222
	movw	r2, #1028
	cmp	r3, r2
	bne	.L232
.L229:
	ldr	r3, .L236+4
.L234:
	str	r3, [r7]
	movs	r5, #0
	str	r3, [r6, #12]
	str	r1, [r4, #32]
.L220:
	ldr	r3, [r4, #32]
	strh	r3, [r9]	@ movhi
.L223:
	bic	r3, r8, #-268435456
	str	r3, [r4, #24]
	strb	r10, [r4, #30]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L228
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L228:
	movs	r0, #4
	bl	subghz_custom_btn_set_max
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L216:
	cbnz	r3, .L222
	ubfx	r3, r5, #12, #4
	cmp	r3, r10
	beq	.L231
.L222:
	mov	r2, r5
	str	r7, [sp]
	mov	r3, r6
	mov	r1, r8
	mov	r0, r4
	bl	subghz_protocol_keeloq_check_remote_controller_selector
	mov	r5, r0
	b	.L220
.L215:
	ldr	r1, .L236+4
	mov	r0, fp
	bl	strcmp
	cbnz	r0, .L221
	lsrs	r1, r5, #16
	b	.L229
.L221:
	ldr	r1, .L236+8
	mov	r0, fp
	bl	strcmp
	cmp	r0, #0
	bne	.L222
	lsrs	r1, r5, #16
.L231:
	ldr	r3, .L236+8
	b	.L234
.L212:
	cmp	r0, #1
	bne	.L224
	ldr	r3, .L236+12
.L235:
	str	r3, [r7]
	str	r3, [r6, #12]
	ldrh	r3, [r9]
	str	r3, [r4, #32]
	movs	r5, #0
	b	.L223
.L224:
	cmp	r0, #2
	bne	.L226
	ldr	r3, .L236+16
	b	.L235
.L226:
	cmp	r0, #3
	bne	.L227
	ldr	r3, .L236+20
	b	.L235
.L227:
	ldr	ip, .L236+28
	.syntax unified
	sukima1350:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L232:
	cmp	r3, #0
	beq	.L231
	b	.L222
.L237:
	.align	2
.L236:
	.word	.LC0
	.word	.LC17
	.word	.LC18
	.word	.LC16
	.word	.LC19
	.word	.LC20
	.word	temp_counter.0
	.word	.LC21
	.size	subghz_protocol_keeloq_check_remote_controller, .-subghz_protocol_keeloq_check_remote_controller
	.section	.rodata.subghz_protocol_decoder_keeloq_serialize.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"DECODER Serialize: Unable to add Seed\000"
.LC23:
	.ascii	"DECODER Serialize: Unable to add manufacture name\000"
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
	ldr	r1, .L250
	ldr	r0, [r4, #96]
	bl	strcmp
	cbnz	r0, .L239
	ldr	r3, [r4, #80]
	rev	r3, r3
	str	r3, [sp, #4]
	cbz	r5, .L240
	rev	r3, r3
	str	r3, [r4, #80]
.L238:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L240:
	movs	r3, #4
	ldr	r1, .L250+4
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L242
	ldr	r2, .L250+8
	ldr	r1, .L250+12
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [r4, #80]
.L243:
	mov	r5, #-1
	b	.L238
.L242:
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [r4, #80]
.L244:
	ldr	r2, [r4, #96]
	ldr	r1, .L250+16
	mov	r0, r6
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L246
	ldr	r2, .L250+20
	ldr	r1, .L250+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L243
.L239:
	cmp	r5, #0
	beq	.L244
	b	.L238
.L246:
	movs	r5, #0
	b	.L238
.L251:
	.align	2
.L250:
	.word	.LC16
	.word	.LC5
	.word	.LC22
	.word	.LC3
	.word	.LC8
	.word	.LC23
	.size	subghz_protocol_decoder_keeloq_serialize, .-subghz_protocol_decoder_keeloq_serialize
	.section	.rodata.subghz_protocol_decoder_keeloq_get_string.str1.1,"aMS",%progbits,1
.LC24:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX P"
	.ascii	"sCn:%04lX\015\012Hop:0x%08lX    Btn:%01X\015\012MF:"
	.ascii	"%s\000"
.LC25:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX  "
	.ascii	"  Cnt:%04lX\015\012Hop:0x%08lX    Btn:%01X\015\012M"
	.ascii	"F:%s\000"
.LC26:
	.ascii	"Erreka\000"
.LC27:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX  "
	.ascii	"  Cnt:%04lX\015\012Hop:0x%08lX    Btn:%01X\015\012M"
	.ascii	"F:%s PRG Sd:%08lX\000"
.LC28:
	.ascii	"%s %dbit\015\012Key:%08lX%08lX\015\012Fix:0x%08lX  "
	.ascii	"  Cnt:%04lX\015\012Hop:0x%08lX    Btn:%01X\015\012M"
	.ascii	"F:%s Sd:%08lX\000"
.LC29:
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
	ldr	r10, .L266+40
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
	ldr	r1, .L266
	strb	fp, [r10, #11]
	mov	r0, r5
	strh	r2, [r10, #14]	@ movhi
	bl	strcmp
	cbnz	r0, .L253
	strb	r0, [r10, #10]
	strd	fp, r5, [sp, #20]
	ldr	r3, [sp, #32]
	str	r3, [sp, #16]
	ldr	r3, [r4, #72]
	ldr	r1, .L266+4
	strd	r7, r3, [sp, #8]
	strd	r8, r9, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
.L263:
	mov	r0, r6
	bl	furi_string_cat_printf
	b	.L252
.L253:
	ldr	r1, .L266+8
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L255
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
.L264:
	ldr	r1, .L266+12
	b	.L263
.L255:
	ldr	r1, .L266+16
	mov	r0, r5
	bl	strcmp
	cbz	r0, .L256
	ldr	r1, .L266+20
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L257
.L256:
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
	bne	.L258
	ldr	r1, [sp, #32]
	str	r8, [sp]
	strd	r2, r1, [sp, #12]
	strd	r9, r7, [sp, #4]
	ldr	r1, .L266+24
	ldr	r2, [r4, #40]
.L265:
	mov	r0, r6
	bl	furi_string_cat_printf
.L252:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L258:
	ldr	r1, [sp, #36]
	str	r8, [sp]
	strd	r2, r1, [sp, #12]
	strd	r9, r7, [sp, #4]
	ldr	r1, .L266+28
	ldr	r2, [r4, #40]
	b	.L265
.L257:
	ldr	r1, .L266+32
	mov	r0, r5
	bl	strcmp
	ldr	r2, [r4, #40]
	ldrh	r1, [r4, #68]
	cbnz	r0, .L259
	ldr	r3, [sp, #32]
	str	r0, [r4, #72]
	strb	r0, [r10, #10]
	strd	r7, r3, [sp, #8]
	strd	fp, r5, [sp, #16]
	mov	r3, r1
	strd	r8, r9, [sp]
	ldr	r1, .L266+36
	mov	r0, r6
	bl	furi_string_cat_printf
	b	.L252
.L259:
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
	b	.L264
.L267:
	.align	2
.L266:
	.word	.LC17
	.word	.LC24
	.word	.LC18
	.word	.LC25
	.word	.LC16
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC14
	.word	.LC29
	.word	subghz_block_generic_global
	.size	subghz_protocol_decoder_keeloq_get_string, .-subghz_protocol_decoder_keeloq_get_string
	.section	.rodata.subghz_protocol_keeloq_gen_data.str1.1,"aMS",%progbits,1
.LC30:
	.ascii	"NICE_MHOUSE\000"
.LC31:
	.ascii	"FAAC_RC,XT\000"
.LC32:
	.ascii	"Monarch\000"
.LC33:
	.ascii	"NICE_Smilo\000"
.LC34:
	.ascii	"Genius_Bravo\000"
.LC35:
	.ascii	"Novoferm\000"
.LC36:
	.ascii	"Stilmatic\000"
.LC37:
	.ascii	"EcoStar\000"
.LC38:
	.ascii	"Cardin_S449\000"
.LC39:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC40:
	.ascii	"DTM_Neo\000"
.LC41:
	.ascii	"Clemsa_Mutancode\000"
.LC42:
	.ascii	"Came_Space\000"
.LC43:
	.ascii	"GSN\000"
.LC44:
	.ascii	"Rosh\000"
.LC45:
	.ascii	"Rossi\000"
.LC46:
	.ascii	"Pecinin\000"
.LC47:
	.ascii	"Steelmate\000"
.LC48:
	.ascii	"Wisniowski\000"
.LC49:
	.ascii	"ATA_PTX4\000"
.LC50:
	.ascii	"Fadini\000"
.LC51:
	.ascii	"Seav\000"
.LC52:
	.ascii	"JCM_Tech\000"
.LC53:
	.ascii	"Pujol_Vario\000"
.LC54:
	.ascii	"Pujol\000"
.LC55:
	.ascii	"Beninca\000"
.LC56:
	.ascii	"Merlin\000"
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
	mov	r4, r3
	ldr	r3, [r0, #76]
	strb	r1, [sp, #7]
	mov	r5, r0
	mov	r7, r2
	cbnz	r3, .L269
	ldr	r3, .L526
	str	r3, [r0, #76]
.L269:
	bl	subghz_custom_btn_get_prog_mode
	mov	r6, r0
	cmp	r4, #0
	bne	.L270
	ldr	r3, .L526+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #7
	beq	.L270
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L271
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L271:
	cmp	r6, #1
	bne	.L272
	ldr	r3, .L526+8
.L508:
	str	r3, [r5, #76]
.L273:
	ldr	r4, [r5, #76]
	ldr	r1, .L526+8
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L364
	ldr	r1, .L526+12
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L364
	ldr	r1, .L526+16
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L364
	ldr	r1, .L526+20
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L364
	ldr	r1, .L526+24
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L368
	ldr	r1, .L526+28
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L368
	ldr	r1, .L526+32
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L368
	ldr	r1, .L526+36
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L368
	ldr	r1, .L526+40
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L370
	ldr	r1, .L526+44
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L370
	ldr	r1, .L526+48
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L372
	ldr	r1, .L526+52
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L372
	ldr	r1, .L526+56
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L373
	mov	r0, r4
	ldr	r1, .L526+60
	bl	strcmp
	cmp	r0, #0
	ite	eq
	moveq	r4, #13
	movne	r4, #10
.L275:
	bl	subghz_custom_btn_get
	mov	r8, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cmp	r8, #0
	beq	.L376
	add	r2, r8, #-1
	cmp	r2, #3
	bhi	.L376
	tbb	[pc, r2]
.L278:
	.byte	(.L281-.L278)/2
	.byte	(.L280-.L278)/2
	.byte	(.L279-.L278)/2
	.byte	(.L277-.L278)/2
	.p2align 1
.L272:
	cmp	r6, #2
	bne	.L274
	ldr	r3, .L526+12
	b	.L508
.L274:
	cmp	r6, #3
	bne	.L273
	ldr	r3, .L526+16
	b	.L508
.L364:
	movs	r4, #15
	b	.L275
.L368:
	movs	r4, #11
	b	.L275
.L370:
	movs	r4, #9
	b	.L275
.L372:
	movs	r4, #6
	b	.L275
.L373:
	movs	r4, #12
	b	.L275
.L281:
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #8
	bhi	.L377
	movw	r4, #289
	lsrs	r4, r4, r3
	and	r4, r4, #1
	adds	r4, r4, #1
.L276:
	strb	r4, [sp, #7]
.L270:
	add	r0, sp, #7
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L282
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L526+64
	ldr	r1, .L526+68
	movs	r0, #5
	bl	furi_log_print_format
.L282:
	ldr	r9, [r5, #76]
	ldrb	r4, [sp, #7]	@ zero_extendqisi2
	ldr	r3, [r5, #48]
	ldr	r1, .L526+8
	mov	r0, r9
	orr	r8, r3, r4, lsl #28
	bl	strcmp
	cmp	r0, #0
	bne	.L283
	cmp	r4, #15
	beq	.L284
	cmp	r6, #1
	bne	.L285
.L296:
	movs	r0, #0
	bl	subghz_custom_btn_set_prog_mode
	cmp	r7, #0
	bne	.L286
.L287:
	ldr	r7, [r5, #76]
	ldr	r1, .L526+72
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	bne	.L326
	ldrd	r0, [r5, #32]
	ldrb	r2, [r5, #52]	@ zero_extendqisi2
	bl	subghz_protocol_blocks_reverse_key
.L522:
	mov	r4, r0
.L343:
	cbnz	r4, .L295
	b	.L303
.L280:
	cmp	r0, #4
	it	ne
	movne	r4, #4
	b	.L276
.L279:
	cmp	r0, #8
	beq	.L379
	cmp	r0, #9
	beq	.L380
	cmp	r0, #6
	ite	eq
	moveq	r4, #9
	movne	r4, #8
	b	.L276
.L277:
	cmp	r0, #15
	bhi	.L276
	movw	r2, #33808
	lsr	r3, r2, r0
	tst	r3, #1
	it	ne
	movne	r4, #2
	b	.L276
.L376:
	mov	r4, r3
	b	.L276
.L377:
	mov	r4, r8
	b	.L276
.L379:
	movs	r4, #2
	b	.L276
.L380:
	movs	r4, #6
	b	.L276
.L285:
	mov	r0, r6
	bl	subghz_custom_btn_set_prog_mode
.L292:
	cmp	r6, #2
	beq	.L300
	b	.L301
.L283:
	ldr	r1, .L526+12
	mov	r0, r9
	bl	strcmp
	cbnz	r0, .L293
	cmp	r4, #15
	bne	.L294
	movs	r0, #2
	bl	subghz_custom_btn_set_prog_mode
.L300:
	ldr	r4, .L526+76
.L295:
	ldrb	r2, [r5, #52]	@ zero_extendqisi2
	mov	r0, r4
	mov	r1, r8
	bl	subghz_protocol_blocks_reverse_key
	strd	r0, [r5, #32]
	b	.L303
.L294:
	cmp	r6, #2
	beq	.L296
	mov	r0, r6
	bl	subghz_custom_btn_set_prog_mode
	cmp	r6, #1
	beq	.L291
.L301:
	cbnz	r7, .L289
	cbnz	r6, .L510
	b	.L287
.L293:
	ldr	r1, .L526+16
	mov	r0, r9
	bl	strcmp
	cbnz	r0, .L298
	cmp	r4, #15
	beq	.L299
	cmp	r6, #3
	beq	.L296
.L298:
	mov	r0, r6
	bl	subghz_custom_btn_set_prog_mode
	cmp	r6, #1
	bne	.L292
	b	.L291
.L299:
	movs	r0, #3
	bl	subghz_custom_btn_set_prog_mode
.L302:
	movs	r4, #0
	b	.L295
.L284:
	movs	r0, #1
	bl	subghz_custom_btn_set_prog_mode
.L291:
	ldr	r4, [r5, #64]
	b	.L295
.L289:
	cbz	r6, .L286
.L510:
	cmp	r6, #3
	beq	.L302
.L303:
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L527:
	.align	2
.L526:
	.word	.LC0
	.word	keeloq_counter_mode
	.word	.LC16
	.word	.LC19
	.word	.LC20
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC10
	.word	.LC17
	.word	.LC38
	.word	.LC39
	.word	.LC3
	.word	.LC14
	.word	439041101
.L286:
	ldr	r3, .L528
	ldr	r4, .L528+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L306
	ldrb	r2, [r4]	@ zero_extendqisi2
	cbz	r2, .L307
.L306:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L528+8
	cmp	r0, r3
	bne	.L308
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L309
.L308:
	movs	r3, #0
	add	r0, r5, #56
	strb	r3, [r4]
	bl	subghz_block_generic_global_counter_override_get
	cmp	r0, #0
	bne	.L287
	ldr	r4, [r5, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r4
	cmp	r0, #65536
	bcc	.L310
.L311:
	movs	r3, #0
.L511:
	str	r3, [r5, #56]
	b	.L287
.L310:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r5, #56]
	add	r3, r3, r0
	b	.L511
.L309:
	ldr	r3, [r5, #56]
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L311
	cbz	r3, .L320
	movw	r1, #65534
	cmp	r3, r1
	beq	.L320
	movw	r3, #65534
	b	.L511
.L307:
	subs	r3, r3, #1
	cmp	r3, #5
	bhi	.L313
	adr	r2, .L314
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L314:
	.word	.L309+1
	.word	.L313+1
	.word	.L317+1
	.word	.L316+1
	.word	.L315+1
	.word	.L287+1
	.p2align 1
.L320:
	str	r2, [r5, #56]
	b	.L287
.L317:
	ldr	r3, [r5, #56]
	sub	r2, r3, #32768
	subs	r2, r2, #6
	cmp	r2, #1
	bls	.L322
	cmp	r3, #6
	beq	.L325
	movw	r3, #32774
	b	.L511
.L322:
	movw	r2, #32775
	cmp	r3, r2
	bne	.L325
	movs	r3, #6
	b	.L511
.L316:
	ldr	r3, [r5, #56]
	sub	r2, r3, #32768
	subs	r2, r2, #123
	cmp	r2, #1
	bls	.L324
	cmp	r3, #123
	beq	.L325
	movw	r3, #32891
	b	.L511
.L324:
	movw	r2, #32892
	cmp	r3, r2
	bne	.L325
	movs	r3, #123
	b	.L511
.L325:
	adds	r3, r3, #1
	b	.L511
.L315:
	ldr	r3, [r5, #56]
	adds	r3, r3, #1
	cmp	r3, #65536
	bcs	.L311
	movw	r3, #65535
	b	.L511
.L313:
	ldr	r3, [r5, #56]
	add	r3, r3, #13056
	adds	r3, r3, #51
	cmp	r3, #65536
	bcs	.L311
	b	.L511
.L326:
	ldr	r1, .L528+12
	mov	r0, r7
	bl	strcmp
	ldrb	r4, [sp, #7]	@ zero_extendqisi2
	ldr	r6, [r5, #56]
	cbnz	r0, .L327
	lsls	r3, r6, #16
	lsls	r4, r4, #12
	uxth	r4, r4
	and	r3, r3, #16711680
	orrs	r3, r3, r4
	orr	r6, r3, r6, lsl #24
	orr	r4, r6, #1024
	orr	r4, r4, #4
	b	.L295
.L327:
	ldr	r1, .L528+16
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L328
	lsls	r4, r4, #12
	uxth	r4, r4
	orrs	r4, r4, r6, lsl #16
	bne	.L295
	b	.L303
.L328:
	ldr	r1, .L528+20
	ldr	r9, [r5, #48]
	mov	r0, r7
	orr	r6, r6, r4, lsl #28
	bl	strcmp
	cmp	r0, #0
	bne	.L329
	movs	r2, #10
	movs	r3, #1
.L331:
	tst	r3, r9
	itt	ne
	addne	r0, r0, #1
	uxtbne	r0, r0
	lsls	r3, r3, #1
	subs	r2, r2, #1
	uxth	r3, r3
	bne	.L331
	ubfx	r9, r9, #0, #10
	lsls	r3, r0, #31
	it	pl
	orrpl	r9, r9, #3072
	orr	r6, r6, r9, lsl #16
.L333:
	ldr	r0, [r5, #72]
	ldrb	r9, [r0, #16]	@ zero_extendqisi2
	bl	subghz_keystore_get_data
	movs	r4, #0
	mov	fp, #24
	mov	r3, r0
	mov	r10, r4
.L342:
	ldr	r2, [r3]
	cmp	r2, r10
	bls	.L343
	ldr	r1, [r3, #8]
	str	r3, [sp]
	mul	r2, fp, r10
	adds	r7, r1, r2
	ldr	r0, [r1, r2]
	bl	furi_string_get_cstr
	ldr	r1, [r5, #76]
	bl	strcmp
	add	r10, r10, #1
	ldr	r3, [sp]
	cmp	r0, #0
	bne	.L342
	ldrh	r3, [r7, #16]
	cmp	r3, #15
	bhi	.L343
	adr	r2, .L345
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L345:
	.word	.L354+1
	.word	.L521+1
	.word	.L520+1
	.word	.L519+1
	.word	.L516+1
	.word	.L343+1
	.word	.L349+1
	.word	.L343+1
	.word	.L343+1
	.word	.L343+1
	.word	.L343+1
	.word	.L343+1
	.word	.L348+1
	.word	.L347+1
	.word	.L346+1
	.word	.L344+1
	.p2align 1
.L529:
	.align	2
.L528:
	.word	keeloq_counter_mode
	.word	bypass
	.word	-2147483647
	.word	.LC17
	.word	.LC18
	.word	.LC19
.L329:
	ldr	r1, .L530
	mov	r0, r7
	lsl	r4, r9, #16
	bl	strcmp
	cmp	r0, #0
	beq	.L334
	ldr	r1, .L530+4
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	beq	.L334
	ldr	r1, .L530+8
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	beq	.L334
	ldr	r1, .L530+12
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	beq	.L334
	ldr	r1, .L530+16
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	beq	.L334
	ldr	r1, .L530+20
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+24
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+28
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+32
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+36
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+40
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+44
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+48
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+52
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+56
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L334
	ldr	r1, .L530+60
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L335
.L334:
	ldr	r3, .L530+64
.L512:
	ands	r3, r3, r4
	orrs	r6, r6, r3
	b	.L333
.L335:
	ldr	r1, .L530+68
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L336
	ldr	r1, .L530+72
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L336
	ldr	r1, .L530+76
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L336
	ldr	r1, .L530+80
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L336
	ldr	r1, .L530+84
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L336
	ldr	r1, .L530+88
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L337
.L336:
	and	r4, r4, #16711680
	orrs	r6, r6, r4
	b	.L333
.L337:
	ldr	r1, .L530+92
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	beq	.L333
	ldr	r1, .L530+96
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	beq	.L333
	ldr	r1, .L530+100
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L338
	orr	r6, r6, #30277632
	b	.L333
.L338:
	ldr	r1, .L530+104
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L339
	orr	r6, r6, #16777216
	b	.L333
.L339:
	ldr	r1, .L530+108
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L340
	ldr	r3, .L530+112
	b	.L512
.L340:
	and	r3, r9, #768
	add	r3, r3, #3072
	uxtb	r9, r9
	orr	r3, r3, r9
	orr	r6, r6, r3, lsl #16
	b	.L333
.L349:
	ldrd	r2, [r7, #8]
	mov	r0, r8
	bl	subghz_protocol_keeloq_common_magic_serial_type1_learning
.L513:
	mov	r2, r0
	mov	r3, r1
	b	.L514
.L346:
	ldrd	r2, [r7, #8]
	mov	r0, r8
	bl	subghz_protocol_keeloq_common_learning_aerf
	b	.L513
.L348:
	ldrd	r2, [r7, #8]
	ldr	r1, [r5, #64]
	mov	r0, r8
	bl	subghz_protocol_keeloq_common_learning_erreka
	b	.L513
.L347:
	ldrd	r2, [r7, #8]
	mov	r0, r8
	bl	subghz_protocol_keeloq_common_learning_pujol
	b	.L513
.L344:
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r0, [r5, #56]
	orr	r1, r0, r3, lsl #28
	ldr	r3, [r5, #48]
	lsls	r3, r3, #16
	and	r0, r3, #16711680
	ldrd	r2, [r7, #8]
	orrs	r0, r0, r1
.L515:
	bl	subghz_protocol_keeloq_common_encrypt
	b	.L522
.L354:
	cmp	r9, #1
	bne	.L356
.L521:
	ldrd	r2, [r7, #8]
.L514:
	mov	r0, r6
	b	.L515
.L356:
	cmp	r9, #2
	bne	.L357
.L520:
	ldrd	r2, [r7, #8]
	mov	r0, r8
	bl	subghz_protocol_keeloq_common_normal_learning
	b	.L513
.L357:
	cmp	r9, #3
	bne	.L358
.L519:
	ldrd	r2, [r7, #8]
	ldr	r1, [r5, #64]
	mov	r0, r8
	bl	subghz_protocol_keeloq_common_secure_learning
	b	.L513
.L358:
	cmp	r9, #4
	bne	.L343
.L516:
	ldrd	r2, [r7, #8]
	ldr	r0, [r5, #48]
	bl	subghz_protocol_keeloq_common_magic_xor_type1_learning
	b	.L513
.L531:
	.align	2
.L530:
	.word	.LC40
	.word	.LC31
	.word	.LC41
	.word	.LC42
	.word	.LC34
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC38
	.word	.LC36
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	268369920
	.word	.LC33
	.word	.LC30
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	.LC26
	.word	.LC55
	.word	.LC56
	.word	.LC15
	.word	.LC32
	.word	.LC20
	.word	67043328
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
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r3
	movs	r3, #0
	mov	r5, r0
	bl	subghz_protocol_keeloq_gen_data
	cmp	r0, #0
	beq	.L532
	ldr	r1, .L543
	ldr	r0, [r5, #76]
	ldr	r6, .L543+4
	ldr	r8, .L543+16
	bl	strcmp
	ldr	r3, [r5, #20]
	lsls	r2, r4, #2
	cmp	r0, #0
	add	r1, r3, r4, lsl #2
	add	r0, r2, #88
	movw	r7, #11600
	add	lr, r3, r0
	it	ne
	movne	r7, #16000
	mov	ip, r1
.L535:
	strd	r6, r8, [r1]
	adds	r1, r1, #8
	cmp	lr, r1
	bne	.L535
	ldrb	lr, [r5, #52]	@ zero_extendqisi2
	str	r6, [r3, r0]
	adds	r2, r2, #96
	ldr	r0, .L543+8
	str	r0, [ip, #92]
	add	r1, r4, #24
	add	r2, r2, r3
	add	r6, lr, #-1
.L536:
	adds	r0, r6, #1
	add	r8, r2, #4
	bne	.L538
	add	r4, r4, lr, lsl #1
	add	r2, r1, lr, lsl #1
	add	r0, r4, #25
	ldr	r1, .L543+4
	ldr	r5, .L543+12
	str	r1, [r3, r2, lsl #2]
	adds	r4, r4, #26
	str	r5, [r3, r0, lsl #2]
	adds	r0, r2, #4
	adds	r2, r2, #3
	orr	r7, r7, #1073741824
	str	r1, [r3, r4, lsl #2]
	str	r7, [r3, r2, lsl #2]
.L532:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L538:
	ldrd	r0, r10, [r5, #32]
	rsb	r9, r6, #32
	sub	ip, r6, #32
	lsrs	r0, r0, r6
	lsl	r9, r10, r9
	lsr	ip, r10, ip
	orr	r0, r0, r9
	orr	r0, r0, ip
	lsls	r0, r0, #31
	ittee	pl
	movpl	ip, #800
	movpl	r0, #400
	movmi	ip, #400
	movmi	r0, #800
	orr	ip, ip, #-2147483648
	orr	r0, r0, #1073741824
	str	ip, [r2], #8
	subs	r6, r6, #1
	str	r0, [r8]
	b	.L536
.L544:
	.align	2
.L543:
	.word	.LC10
	.word	-2147483248
	.word	1073745824
	.word	1073742624
	.word	1073742224
	.size	subghz_protocol_encoder_keeloq_encode_to_timings, .-subghz_protocol_encoder_keeloq_encode_to_timings
	.section	.rodata.subghz_protocol_encoder_keeloq_deserialize.str1.1,"aMS",%progbits,1
.LC57:
	.ascii	"ENCODER: Missing Seed\000"
.LC58:
	.ascii	"ENCODER: Missing Manufacture\000"
.LC59:
	.ascii	"Repeat\000"
.LC60:
	.ascii	"Key\000"
.LC61:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_keeloq_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keeloq_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keeloq_deserialize, %function
subghz_protocol_encoder_keeloq_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	add	r6, r0, #24
	sub	sp, sp, #20
	mov	r4, r0
	movs	r2, #64
	mov	r0, r6
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r7, r0
	cbnz	r0, .L545
	ldrh	r3, [r4, #52]
	cmp	r3, #64
	beq	.L547
	ldr	r2, .L588
.L587:
	ldr	r1, .L588+4
	movs	r0, #2
	bl	furi_log_print_format
.L545:
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L547:
	ldr	r3, [r4, #64]
	ldr	r1, .L588+8
	rev	r3, r3
	str	r3, [sp]
	mov	r2, sp
	movs	r3, #4
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L549
	ldr	r2, .L588+12
	ldr	r1, .L588+4
	movs	r0, #5
	bl	furi_log_print_format
.L549:
	ldr	r3, [sp]
	rev	r3, r3
	str	r3, [r4, #64]
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L550
.L554:
	ldr	r2, .L588+16
	b	.L587
.L550:
	ldr	r2, [r4, #80]
	ldr	r1, .L588+20
	mov	r0, r5
	bl	flipper_format_read_string
	cbz	r0, .L551
	ldr	r0, [r4, #80]
	bl	furi_string_get_cstr
	ldr	r8, [r4, #72]
	str	r0, [r4, #76]
	ldr	r1, .L588+24
	str	r0, [r8, #12]
	bl	strcmp
	cbnz	r0, .L553
	ldr	r3, .L588+28
	str	r3, [r4, #76]
	mov	r0, r5
	str	r3, [r8, #12]
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L554
	ldr	r2, [r4, #76]
	ldr	r1, .L588+20
	mov	r0, r5
	bl	flipper_format_update_string_cstr
	cbnz	r0, .L553
	ldr	r2, .L588+32
	ldr	r1, .L588+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r7, #-1
	b	.L545
.L551:
	ldr	r2, .L588+36
	ldr	r1, .L588+4
	movs	r0, #5
	bl	furi_log_print_format
.L553:
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L554
	ldr	r1, .L588+40
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L556
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
.L556:
	ldr	r8, .L588+64
	strb	r0, [r8]
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L554
	ldr	r1, [r4, #72]
	add	r2, r4, #76
	mov	r0, r6
	bl	subghz_protocol_keeloq_check_remote_controller
	movs	r3, #1
	add	r2, r4, #8
	ldr	r1, .L588+44
	mov	r0, r5
	bl	flipper_format_read_uint32
	movs	r3, #0
	str	r3, [r4, #16]
	ldr	r3, .L588+48
	ldrb	r9, [r4, #54]	@ zero_extendqisi2
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	cbnz	r2, .L557
	ldrb	r3, [r3, #13]	@ zero_extendqisi2
	cbz	r3, .L558
.L557:
	ldr	r3, .L588+52
	movs	r2, #1
	strb	r2, [r3]
.L558:
	ldrb	r6, [r8]	@ zero_extendqisi2
	cmp	r6, #7
	bne	.L559
	ldr	r3, .L588+52
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L559
	movs	r2, #1
	ldr	r8, [r4, #56]
	str	r2, [r4, #8]
.L565:
	cmp	r6, #3
	bne	.L560
	movs	r2, #0
	str	r2, [r4, #56]
	mov	r1, r2
	mov	r0, r4
	bl	subghz_protocol_encoder_keeloq_encode_to_timings
	mov	r3, r0
.L584:
	uxth	r2, r8
	str	r2, [r4, #56]
	mov	r1, r9
	movs	r2, #0
	mov	r0, r4
	bl	subghz_protocol_encoder_keeloq_encode_to_timings
	mov	r3, r0
.L585:
	uxth	r8, r8
	add	r2, r8, #1
	str	r2, [r4, #56]
	movs	r2, #0
.L586:
	mov	r1, r9
	mov	r0, r4
	bl	subghz_protocol_encoder_keeloq_encode_to_timings
	str	r0, [r4, #16]
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L566
	ldr	r2, .L588+16
	ldr	r1, .L588+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r7, #9
	b	.L545
.L560:
	cmp	r6, #2
	beq	.L584
	cmp	r6, #1
	beq	.L585
	movs	r2, #1
	movs	r1, #0
	mov	r0, r4
	bl	subghz_protocol_encoder_keeloq_encode_to_timings
	subs	r6, r6, #1
	mov	r3, r0
	uxtb	r6, r6
	b	.L565
.L559:
	movs	r3, #3
	str	r3, [r4, #8]
	movs	r2, #1
	movs	r3, #0
	b	.L586
.L566:
	movs	r3, #0
	strd	r3, r3, [sp, #8]
	ldrd	lr, ip, [r4, #32]
	add	r6, sp, #16
.L567:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, lr, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r6, #-1]!
	bne	.L567
	movs	r3, #8
	ldr	r1, .L588+56
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L568
	ldr	r2, .L588+60
	ldr	r1, .L588+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r7, #7
	b	.L545
.L568:
	movs	r3, #0
	str	r3, [r4, #12]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L545
.L589:
	.align	2
.L588:
	.word	.LC4
	.word	.LC3
	.word	.LC5
	.word	.LC57
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC58
	.word	.LC13
	.word	.LC59
	.word	subghz_block_generic_global
	.word	bypass
	.word	.LC60
	.word	.LC61
	.word	keeloq_counter_mode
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
	cbnz	r0, .L591
	mov	ip, #2
	.syntax unified
	sukima3244:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L591:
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
	cbz	r0, .L592
	ldr	r2, [sp, #24]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
.L592:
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
	cbz	r0, .L597
	ldr	r2, [sp, #28]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
.L597:
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_keeloq_seed_create_data, .-subghz_protocol_keeloq_seed_create_data
	.section	.bss.temp_counter.0,"aw",%nobits
	.align	1
	.type	temp_counter.0, %object
	.size	temp_counter.0, 2
temp_counter.0:
	.space	2
	.global	subghz_protocol_keeloq
	.section	.rodata.subghz_protocol_keeloq,"a"
	.align	2
	.type	subghz_protocol_keeloq, %object
	.size	subghz_protocol_keeloq, 20
subghz_protocol_keeloq:
	.word	.LC1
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
