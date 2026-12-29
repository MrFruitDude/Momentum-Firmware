@ Main firmware build of lib/subghz/protocols/jarolift.c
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
	.file	"jarolift.c"
	.text
	.section	.text.subghz_protocol_decoder_jarolift_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_get_hash_data, %function
subghz_protocol_decoder_jarolift_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrd	r3, r2, [r0, #52]
	eors	r3, r3, r2
	ldr	r2, [r0, #60]
	ldr	r0, [r0, #48]
	eors	r3, r3, r2
	eors	r0, r0, r3
	bx	lr
	.size	subghz_protocol_decoder_jarolift_get_hash_data, .-subghz_protocol_decoder_jarolift_get_hash_data
	.section	.text.subghz_protocol_encoder_jarolift_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_jarolift_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_jarolift_alloc, %function
subghz_protocol_encoder_jarolift_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, #256
	mov	r5, r0
	movs	r3, #3
	movs	r1, #80
	ldr	r0, .L16
	bl	subghz_block_encoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	str	r0, [r4, #72]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L17:
	.align	2
.L16:
	.word	subghz_protocol_jarolift
	.size	subghz_protocol_encoder_jarolift_alloc, .-subghz_protocol_encoder_jarolift_alloc
	.section	.text.subghz_protocol_jarolift_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_jarolift_remote_controller, %function
subghz_protocol_jarolift_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r2, #8
	mov	r4, r0
	mov	r8, r1
	ldrd	r0, [r0, #16]
	bl	subghz_protocol_blocks_reverse_key
	movs	r2, #64
	mov	r5, r0
	ldrd	r0, [r4, #8]
	bl	subghz_protocol_blocks_reverse_key
	bic	r3, r1, #-268435456
	mov	r7, r0
	str	r3, [r4, #24]
	mov	r0, r8
	mov	r6, r1
	bl	subghz_keystore_get_data
	ldr	lr, [r0]
	movs	r2, #0
	mov	ip, #24
.L22:
	cmp	r2, lr
	beq	.L23
	ldr	r3, [r0, #8]
	mla	r3, ip, r2, r3
	adds	r2, r2, #1
	ldrh	r1, [r3, #16]
	cmp	r1, #11
	bne	.L22
	ldrd	r2, [r3, #8]
	ldr	r0, [r4, #24]
	bl	subghz_protocol_keeloq_common_normal_learning
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	bl	subghz_protocol_keeloq_common_decrypt
	ldr	r3, [r4, #24]
	eor	r3, r3, r0, lsr #16
	uxtb	r3, r3
	cbnz	r3, .L23
	lsrs	r3, r0, #24
	lsrs	r5, r5, #8
	lsrs	r6, r6, #28
	orr	r5, r5, r3, lsl #8
	uxth	r0, r0
	strb	r6, [r4, #30]
	str	r5, [r4, #40]
	str	r0, [r4, #32]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L25
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L25:
	pop	{r4, r5, r6, r7, r8, lr}
	movs	r0, #3
	b	subghz_custom_btn_set_max
.L23:
	movs	r3, #0
	strb	r3, [r4, #30]
	str	r3, [r4, #24]
	str	r3, [r4, #32]
	str	r3, [r4, #40]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	subghz_protocol_jarolift_remote_controller, .-subghz_protocol_jarolift_remote_controller
	.section	.text.subghz_protocol_decoder_jarolift_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_alloc, %function
subghz_protocol_decoder_jarolift_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #96
	mov	r5, r0
	ldr	r0, .L29
	bl	subghz_block_decoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	str	r0, [r4, #92]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L30:
	.align	2
.L29:
	.word	subghz_protocol_jarolift
	.size	subghz_protocol_decoder_jarolift_alloc, .-subghz_protocol_decoder_jarolift_alloc
	.section	.text.subghz_protocol_decoder_jarolift_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_feed, %function
subghz_protocol_decoder_jarolift_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L31
	tbb	[pc, r3]
.L34:
	.byte	(.L37-.L34)/2
	.byte	(.L36-.L34)/2
	.byte	(.L35-.L34)/2
	.byte	(.L33-.L34)/2
	.p2align 1
.L37:
	cmp	r1, #0
	beq	.L31
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #166
	bhi	.L31
	movs	r3, #1
	str	r3, [r4, #16]
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
.L75:
	strh	r3, [r4, #88]	@ movhi
	b	.L31
.L36:
	cbnz	r1, .L47
	cmp	r2, #400
	bcs	.L41
	rsb	r2, r2, #400
	cmp	r2, #166
	bls	.L42
.L47:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L75
.L41:
	sub	r3, r2, #400
	cmp	r3, #166
	bhi	.L43
.L42:
	movs	r3, #0
.L76:
	str	r3, [r4, #16]
	b	.L31
.L43:
	ldrh	r3, [r4, #88]
	cmp	r3, #8
	bne	.L47
	cmp	r2, #4000
	ite	cc
	rsbcc	r2, r2, #4000
	subcs	r2, r2, #4000
	movw	r3, #1001
	cmp	r2, r3
	bhi	.L47
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
.L77:
	strb	r3, [r4, #32]
	b	.L75
.L35:
	cbz	r1, .L46
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L76
.L46:
	strh	r1, [r4, #88]	@ movhi
	str	r1, [r4, #16]
.L31:
	pop	{r4, pc}
.L33:
	cmp	r1, #0
	bne	.L47
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #64
	bne	.L48
	ldrd	r0, [r4, #24]
	strd	r0, [r4, #48]
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #24]
.L48:
	ldr	r3, [r4, #20]
	cmp	r3, #400
	bcs	.L49
	rsb	r1, r3, #400
	cmp	r1, #166
	bls	.L50
	cmp	r2, #2400
	bcc	.L47
.L51:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #72
	bne	.L64
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #56]
	cbz	r3, .L64
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L64:
	movs	r3, #0
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #24]
	str	r3, [r4, #16]
	b	.L77
.L49:
	sub	r1, r3, #400
	cmp	r1, #166
	bhi	.L52
.L50:
	cmp	r2, #800
	ite	cc
	rsbcc	r0, r2, #800
	subcs	r0, r2, #800
	cmp	r0, #166
	bhi	.L52
	movs	r1, #1
.L74:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L76
.L52:
	cmp	r3, #800
	ite	cc
	rsbcc	r3, r3, #800
	subcs	r3, r3, #800
	cmp	r3, #166
	bhi	.L57
	cmp	r2, #400
	bcs	.L58
	rsb	r2, r2, #400
	cmp	r2, #166
	bhi	.L47
.L59:
	movs	r1, #0
	b	.L74
.L58:
	sub	r3, r2, #400
	cmp	r3, #166
	bls	.L59
	cmp	r2, #2400
	bcc	.L47
	movs	r1, #0
.L73:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L51
.L57:
	cmp	r2, #2400
	bcc	.L47
	cmp	r1, #166
	bhi	.L51
	movs	r1, #1
	b	.L73
	.size	subghz_protocol_decoder_jarolift_feed, .-subghz_protocol_decoder_jarolift_feed
	.section	.text.subghz_protocol_decoder_jarolift_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_deserialize, %function
subghz_protocol_decoder_jarolift_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r5, r0, #40
	movs	r2, #72
	mov	r0, r5
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L78
	mov	r1, r6
	mov	r0, r5
	bl	subghz_block_read_data_2
	cmp	r0, #0
	it	eq
	mvneq	r4, #9
.L78:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_decoder_jarolift_deserialize, .-subghz_protocol_decoder_jarolift_deserialize
	.section	.rodata.subghz_protocol_decoder_jarolift_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unkn\000"
.LC1:
	.ascii	"%s %dbit\015\012Key:%0llX\015\012Sn:%07lX  Btn:%01X"
	.ascii	" - %s\015\012Cnt:%04lX Group:%04lX\015\012\000"
	.section	.text.subghz_protocol_decoder_jarolift_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_get_string, %function
subghz_protocol_decoder_jarolift_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	sub	sp, sp, #36
	adds	r0, r0, #40
	mov	r6, r1
	ldr	r1, [r0, #52]
	bl	subghz_protocol_jarolift_remote_controller
	ldrb	r1, [r4, #70]	@ zero_extendqisi2
	ldr	r3, .L84
	ldr	r7, [r4, #72]
	ldr	ip, [r4, #64]
	str	r7, [r3]
	subs	r5, r1, #1
	uxtb	r5, r5
	cmp	r5, #7
	mov	r2, #1
	strb	r2, [r3, #10]
	it	ls
	ldrls	r0, .L84+4
	strb	r1, [r3, #11]
	mov	r2, #16
	ldrd	r8, [r4, #48]
	strb	r2, [r3, #9]
	mov	r2, #260
	strh	r2, [r3, #14]	@ movhi
	it	ls
	ldrls	r0, [r0, r5, lsl #2]
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	it	hi
	ldrhi	r0, .L84+8
	ldr	r4, [r4, #80]
	str	ip, [sp, #8]
	strd	r1, r0, [sp, #12]
	strd	r7, r4, [sp, #20]
	strd	r8, [sp]
	ldr	r1, .L84+12
	mov	r0, r6
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L85:
	.align	2
.L84:
	.word	subghz_block_generic_global
	.word	CSWTCH.31
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_decoder_jarolift_get_string, .-subghz_protocol_decoder_jarolift_get_string
	.section	.rodata.subghz_protocol_encoder_jarolift_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC3:
	.ascii	"SubGhzProtocolJarolift\000"
.LC4:
	.ascii	"Key\000"
.LC5:
	.ascii	"Data\000"
	.section	.text.subghz_protocol_encoder_jarolift_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_jarolift_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_jarolift_deserialize, %function
subghz_protocol_encoder_jarolift_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #0
	sub	sp, sp, #20
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r7, r0
	cbz	r0, .L87
.L89:
	mov	r7, #-1
.L86:
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L87:
	add	r5, r4, #24
	mov	r1, r6
	mov	r0, r5
	bl	subghz_block_read_data_2
	cmp	r0, #0
	beq	.L89
	ldr	r1, [r4, #72]
	mov	r0, r5
	bl	subghz_protocol_jarolift_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #15]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L90
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L90:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L91
	cmp	r5, #1
	bne	.L92
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L91
	tbb	[pc, r2]
.L95:
	.byte	(.L106-.L95)/2
	.byte	(.L94-.L95)/2
	.byte	(.L91-.L95)/2
	.byte	(.L94-.L95)/2
	.byte	(.L91-.L95)/2
	.byte	(.L91-.L95)/2
	.byte	(.L91-.L95)/2
	.byte	(.L94-.L95)/2
	.p2align 1
.L92:
	cmp	r5, #2
	bne	.L96
	cmp	r0, #4
	beq	.L106
	bhi	.L97
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #4
.L91:
	add	r0, sp, #15
	strb	r3, [sp, #15]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L99
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	ldr	r2, .L132
	ldr	r1, .L132+4
	movs	r0, #5
	bl	furi_log_print_format
.L99:
	movs	r3, #0
	movw	r2, #65535
	mov	r1, r3
	add	r0, r4, #56
	bl	subghz_block_counter_next
	ldr	r0, [r4, #72]
	ldr	r9, [r4, #64]
	ldr	r5, [r4, #48]
	ldr	r8, [r4, #56]
	bl	subghz_keystore_get_data
	ldr	lr, [r0]
	movs	r2, #0
	mov	ip, #24
.L100:
	cmp	lr, r2
	beq	.L105
	ldr	r3, [r0, #8]
	mla	r3, ip, r2, r3
	adds	r2, r2, #1
	ldrh	r1, [r3, #16]
	cmp	r1, #11
	bne	.L100
	ldrd	r2, [r3, #8]
	ldr	r0, [r4, #48]
	bl	subghz_protocol_keeloq_common_normal_learning
	lsls	r5, r5, #16
	lsr	r9, r9, #8
	and	r5, r5, #16711680
	mov	r2, r0
	orr	r5, r5, r9, lsl #24
	uxth	r0, r8
	mov	r3, r1
	orrs	r0, r0, r5
	bl	subghz_protocol_keeloq_common_encrypt
	cbnz	r0, .L130
.L105:
	mov	r0, r6
	bl	subghz_block_rewind
	cmp	r0, #0
	beq	.L89
	ldrd	r2, [r4, #32]
	ldr	r1, .L132+8
	mov	r0, r6
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L89
	ldrd	r2, [r4, #40]
	ldr	r1, .L132+12
	mov	r0, r6
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L89
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L86
.L97:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L91
.L96:
	cmp	r5, #3
	bne	.L91
	cmp	r0, #4
	beq	.L109
	bhi	.L98
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #8
	b	.L91
.L98:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L91
.L94:
	movs	r3, #1
	b	.L91
.L106:
	movs	r3, #2
	b	.L91
.L109:
	movs	r3, #8
	b	.L91
.L130:
	ldr	r1, [r4, #48]
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	bic	r1, r1, #-268435456
	orr	r1, r1, r3, lsl #28
	movs	r2, #64
	bl	subghz_protocol_blocks_reverse_key
	movs	r2, #8
	strd	r0, [r4, #32]
	ldrb	r0, [r4, #64]	@ zero_extendqisi2
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	ldr	r3, [r4, #20]
	ldr	r2, .L132+16
	strd	r0, [r4, #40]
	mov	r0, r3
	ldr	r1, .L132+20
	str	r2, [r0], #12
	ldr	r2, .L132+24
	strd	r1, r2, [r3, #4]
	mov	r2, #400
	movs	r1, #8
	bl	subghz_block_upload_pairs
	ldr	r2, [r0, #-4]
	movw	r1, #3800
	bfi	r2, r1, #0, #30
	movs	r3, #64
	movs	r5, #1
	str	r2, [r0, #-4]
	strd	r3, r5, [sp]
	ldr	r1, .L132+28
	ldrd	r2, [r4, #32]
	bl	subghz_block_upload_bits
	movs	r3, #8
	str	r5, [sp, #4]
	str	r3, [sp]
	ldrd	r2, [r4, #40]
	ldr	r1, .L132+28
	bl	subghz_block_upload_bits
	ldr	r3, [r4, #20]
	subs	r0, r0, r3
	asrs	r0, r0, #2
	str	r0, [r4, #16]
	b	.L105
.L133:
	.align	2
.L132:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	1073756224
	.word	-2147482148
	.word	1073742224
	.word	subghz_protocol_jarolift_bits
	.size	subghz_protocol_encoder_jarolift_deserialize, .-subghz_protocol_encoder_jarolift_deserialize
	.section	.text.subghz_protocol_jarolift_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_jarolift_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_jarolift_create_data, %function
subghz_protocol_jarolift_create_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	bic	r2, r2, #-268435456
	strb	r3, [r0, #54]
	mov	r3, #256
	bic	r2, r2, #255
	str	r3, [r0, #64]
	ldrh	r6, [sp, #24]
	str	r2, [r0, #48]
	movs	r3, #72
	str	r6, [r0, #56]
	strh	r3, [r0, #52]	@ movhi
	mov	r4, r0
	ldr	r0, [r0, #72]
	mov	r5, r1
	bl	subghz_keystore_get_data
	ldr	ip, [r0]
	movs	r2, #0
	movs	r7, #24
.L135:
	cmp	ip, r2
	beq	.L138
	ldr	r3, [r0, #8]
	mla	r3, r7, r2, r3
	adds	r2, r2, #1
	ldrh	r1, [r3, #16]
	cmp	r1, #11
	bne	.L135
	ldrd	r2, [r3, #8]
	ldr	r0, [r4, #48]
	bl	subghz_protocol_keeloq_common_normal_learning
	mov	r2, r0
	mov	r3, r1
	orr	r0, r6, #16777216
	bl	subghz_protocol_keeloq_common_encrypt
.L136:
	ldr	r1, [r4, #48]
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	bic	r1, r1, #-268435456
	orr	r1, r1, r3, lsl #28
	movs	r2, #64
	bl	subghz_protocol_blocks_reverse_key
	movs	r2, #8
	strd	r0, [r4, #32]
	ldrb	r0, [r4, #64]	@ zero_extendqisi2
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [sp, #28]
	strd	r0, [r4, #40]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize_data_2
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, r6, r7, pc}
.L138:
	movs	r0, #0
	b	.L136
	.size	subghz_protocol_jarolift_create_data, .-subghz_protocol_jarolift_create_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Learn\000"
.LC7:
	.ascii	"Down\000"
.LC8:
	.ascii	"Stop\000"
.LC9:
	.ascii	"Up\000"
	.section	.rodata.CSWTCH.31,"a"
	.align	2
	.type	CSWTCH.31, %object
	.size	CSWTCH.31, 32
CSWTCH.31:
	.word	.LC6
	.word	.LC7
	.word	.LC0
	.word	.LC8
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC9
	.section	.rodata.subghz_protocol_jarolift_bits,"a"
	.align	1
	.type	subghz_protocol_jarolift_bits, %object
	.size	subghz_protocol_jarolift_bits, 10
subghz_protocol_jarolift_bits:
	.short	800
	.short	400
	.short	400
	.short	800
	.byte	1
	.space	1
	.global	subghz_protocol_jarolift
	.section	.rodata.str1.1
.LC10:
	.ascii	"Jarolift\000"
	.section	.rodata.subghz_protocol_jarolift,"a"
	.align	2
	.type	subghz_protocol_jarolift, %object
	.size	subghz_protocol_jarolift, 20
subghz_protocol_jarolift:
	.word	.LC10
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_jarolift_encoder
	.word	subghz_protocol_jarolift_decoder
	.space	4
	.global	subghz_protocol_jarolift_encoder
	.section	.rodata.subghz_protocol_jarolift_encoder,"a"
	.align	2
	.type	subghz_protocol_jarolift_encoder, %object
	.size	subghz_protocol_jarolift_encoder, 20
subghz_protocol_jarolift_encoder:
	.word	subghz_protocol_encoder_jarolift_alloc
	.word	subghz_protocol_encoder_jarolift_free
	.word	subghz_protocol_encoder_jarolift_deserialize
	.word	subghz_protocol_encoder_jarolift_stop
	.word	subghz_protocol_encoder_jarolift_yield
	.global	subghz_protocol_jarolift_decoder
	.section	.rodata.subghz_protocol_jarolift_decoder,"a"
	.align	2
	.type	subghz_protocol_jarolift_decoder, %object
	.size	subghz_protocol_jarolift_decoder, 40
subghz_protocol_jarolift_decoder:
	.word	subghz_protocol_decoder_jarolift_alloc
	.word	subghz_protocol_decoder_jarolift_free
	.word	subghz_protocol_decoder_jarolift_feed
	.word	subghz_protocol_decoder_jarolift_reset
	.word	0
	.word	subghz_protocol_decoder_jarolift_get_string
	.word	subghz_protocol_decoder_jarolift_serialize
	.word	subghz_protocol_decoder_jarolift_deserialize
	.word	subghz_protocol_decoder_jarolift_get_hash_data
	.word	0
