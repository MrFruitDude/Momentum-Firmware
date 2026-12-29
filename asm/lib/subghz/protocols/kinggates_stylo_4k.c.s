@ Main firmware build of lib/subghz/protocols/kinggates_stylo_4k.c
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
	.file	"kinggates_stylo_4k.c"
	.text
	.section	.text.subghz_protocol_encoder_kinggates_stylo_4k_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_kinggates_stylo_4k_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_kinggates_stylo_4k_alloc, %function
subghz_protocol_encoder_kinggates_stylo_4k_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, #512
	mov	r5, r0
	movs	r3, #3
	movs	r1, #80
	ldr	r0, .L15
	bl	subghz_block_encoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	str	r0, [r4, #72]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_kinggates_stylo_4k
	.size	subghz_protocol_encoder_kinggates_stylo_4k_alloc, .-subghz_protocol_encoder_kinggates_stylo_4k_alloc
	.section	.text.subghz_protocol_kinggates_stylo_4k_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_kinggates_stylo_4k_remote_controller, %function
subghz_protocol_kinggates_stylo_4k_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	ldrd	r0, r1, [r0, #16]
	lsrs	r0, r0, #4
	movs	r2, #32
	orr	r0, r0, r1, lsl #28
	lsrs	r1, r1, #4
	bl	subghz_protocol_blocks_reverse_key
	movs	r2, #53
	mov	r5, r0
	ldrd	r0, [r4, #8]
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r3, r0, #17, #4
	strb	r3, [r4, #30]
	lsrs	r3, r0, #5
	orr	r3, r3, r1, lsl #27
	lsrs	r3, r3, #16
	uxth	r0, r0
	lsls	r3, r3, #16
	orrs	r3, r3, r0
	str	r3, [r4, #24]
	mov	r0, r6
	bl	subghz_keystore_get_data
	ldr	r7, [r0]
	movs	r2, #0
	movs	r6, #24
.L21:
	cmp	r2, r7
	beq	.L22
	ldr	r3, [r0, #8]
	mla	r3, r6, r2, r3
	adds	r2, r2, #1
	ldrh	r1, [r3, #16]
	cmp	r1, #10
	bne	.L21
	ldrd	r2, [r3, #8]
	mov	r0, r5
	bl	subghz_protocol_keeloq_common_decrypt
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	cmp	r3, r0, lsr #28
	bne	.L22
	ubfx	r3, r0, #24, #4
	cmp	r3, #12
	bne	.L22
	ldr	r3, [r4, #24]
	eor	r3, r3, r0, lsr #16
	uxtb	r3, r3
	cbz	r3, .L23
.L22:
	movs	r3, #0
	strb	r3, [r4, #30]
	str	r3, [r4, #24]
	str	r3, [r4, #32]
	pop	{r3, r4, r5, r6, r7, pc}
.L23:
	uxth	r0, r0
	str	r0, [r4, #32]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L25
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L25:
	pop	{r3, r4, r5, r6, r7, lr}
	movs	r0, #3
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_kinggates_stylo_4k_remote_controller, .-subghz_protocol_kinggates_stylo_4k_remote_controller
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_alloc, %function
subghz_protocol_decoder_kinggates_stylo_4k_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #96
	mov	r5, r0
	ldr	r0, .L28
	bl	subghz_block_decoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	str	r0, [r4, #92]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L29:
	.align	2
.L28:
	.word	subghz_protocol_kinggates_stylo_4k
	.size	subghz_protocol_decoder_kinggates_stylo_4k_alloc, .-subghz_protocol_decoder_kinggates_stylo_4k_alloc
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_feed, %function
subghz_protocol_decoder_kinggates_stylo_4k_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #4
	bhi	.L30
	tbb	[pc, r3]
.L33:
	.byte	(.L37-.L33)/2
	.byte	(.L36-.L33)/2
	.byte	(.L35-.L33)/2
	.byte	(.L34-.L33)/2
	.byte	(.L32-.L33)/2
	.p2align 1
.L37:
	cbz	r1, .L30
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #139
	bhi	.L30
	movs	r3, #1
	str	r3, [r4, #16]
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
.L81:
	strh	r3, [r4, #88]	@ movhi
.L30:
	pop	{r4, pc}
.L36:
	cbnz	r1, .L42
	cmp	r2, #400
	bcs	.L43
	rsb	r2, r2, #400
	cmp	r2, #139
	bls	.L44
.L45:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L81
.L43:
	sub	r3, r2, #400
	cmp	r3, #139
	bhi	.L42
.L44:
	movs	r3, #0
.L82:
	str	r3, [r4, #16]
	b	.L30
.L42:
	ldrh	r3, [r4, #88]
	cmp	r3, #2
	bls	.L45
	movw	r3, #2199
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #2192
	addls	r2, r2, #8
	subwhi	r2, r2, #2200
	cmp	r2, #280
	bcs	.L45
	movs	r3, #2
	b	.L82
.L35:
	cmp	r1, #0
	beq	.L30
	cmp	r2, #800
	ite	cc
	rsbcc	r2, r2, #800
	subcs	r2, r2, #800
	cmp	r2, #280
	bcs	.L30
	movs	r3, #3
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
.L83:
	strb	r3, [r4, #32]
	b	.L81
.L34:
	cmp	r1, #0
	bne	.L45
	movw	r3, #3299
	cmp	r2, r3
	bls	.L50
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #89
	bne	.L52
	ldrd	r0, [r4, #56]
	strd	r0, [r4, #48]
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #56]
	cbz	r3, .L52
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L52:
	movs	r3, #0
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #24]
	str	r3, [r4, #16]
	b	.L83
.L50:
	str	r2, [r4, #20]
	movs	r3, #4
	b	.L82
.L32:
	cmp	r1, #0
	beq	.L45
	ldr	r3, [r4, #20]
	cmp	r3, #400
	bcs	.L54
	rsb	r3, r3, #400
	cmp	r3, #139
	bls	.L55
.L56:
	movs	r3, #0
	str	r3, [r4, #16]
	strh	r3, [r4, #88]	@ movhi
	b	.L61
.L54:
	sub	r1, r3, #400
	cmp	r1, #139
	movw	r1, #1099
	bhi	.L57
	cmp	r2, r1
.L86:
	itte	ls
	rsbls	r2, r2, #1096
	addls	r2, r2, #4
	subwhi	r2, r2, #1100
	cmp	r2, #280
	bcs	.L56
	movs	r1, #1
.L80:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #3
	str	r3, [r4, #16]
.L61:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #53
	bne	.L30
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #56]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	b	.L30
.L55:
	movw	r3, #1099
	cmp	r2, r3
	b	.L86
.L57:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1096
	addls	r3, r3, #4
	subwhi	r3, r3, #1100
	cmp	r3, #280
	bcs	.L56
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #139
	bhi	.L56
	movs	r1, #0
	b	.L80
	.size	subghz_protocol_decoder_kinggates_stylo_4k_feed, .-subghz_protocol_decoder_kinggates_stylo_4k_feed
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_deserialize, %function
subghz_protocol_decoder_kinggates_stylo_4k_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r5, r0, #40
	movs	r2, #89
	mov	r0, r5
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L88
	mov	r1, r6
	mov	r0, r5
	bl	subghz_block_read_data_2
	cmp	r0, #0
	it	eq
	mvneq	r4, #9
.L88:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_decoder_kinggates_stylo_4k_deserialize, .-subghz_protocol_decoder_kinggates_stylo_4k_deserialize
	.section	.rodata.subghz_protocol_decoder_kinggates_stylo_4k_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s\015\012Key:0x%llX%07llX  %dbit\015\012Sn:0x%08lX"
	.ascii	"  Btn:0x%01X\015\012Cnt:%04lX\015\012\000"
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_get_string, %function
subghz_protocol_decoder_kinggates_stylo_4k_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #36
	mov	r5, r1
	adds	r0, r0, #40
	ldr	r1, [r0, #52]
	bl	subghz_protocol_kinggates_stylo_4k_remote_controller
	ldr	r3, .L92
	ldr	r1, [r4, #72]
	str	r1, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	mov	r0, #260
	strh	r0, [r3, #14]	@ movhi
	strd	r2, r1, [sp, #24]
	ldr	r3, [r4, #64]
	str	r3, [sp, #20]
	ldrh	r3, [r4, #68]
	str	r3, [sp, #16]
	ldrd	r2, [r4, #56]
	strd	r2, [sp, #8]
	ldrd	r2, [r4, #48]
	strd	r2, [sp]
	ldr	r1, .L92+4
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L93:
	.align	2
.L92:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_kinggates_stylo_4k_get_string, .-subghz_protocol_decoder_kinggates_stylo_4k_get_string
	.section	.rodata.subghz_protocol_encoder_kinggates_stylo_4k_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC2:
	.ascii	"SubGhzProtocoKingGatesStylo4k\000"
.LC3:
	.ascii	"Key\000"
.LC4:
	.ascii	"Data\000"
	.section	.text.subghz_protocol_encoder_kinggates_stylo_4k_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_kinggates_stylo_4k_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_kinggates_stylo_4k_deserialize, %function
subghz_protocol_encoder_kinggates_stylo_4k_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #0
	sub	sp, sp, #20
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r7, r0
	cbz	r0, .L95
.L97:
	mov	r7, #-1
.L94:
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L95:
	add	r5, r4, #24
	mov	r1, r6
	mov	r0, r5
	bl	subghz_block_read_data_2
	cmp	r0, #0
	beq	.L97
	ldr	r1, [r4, #72]
	mov	r0, r5
	bl	subghz_protocol_kinggates_stylo_4k_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #15]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L98
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L98:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L99
	cmp	r5, #1
	bne	.L100
	subs	r2, r0, #7
	cmp	r2, #7
	bhi	.L99
	tbb	[pc, r2]
.L103:
	.byte	(.L112-.L103)/2
	.byte	(.L99-.L103)/2
	.byte	(.L99-.L103)/2
	.byte	(.L99-.L103)/2
	.byte	(.L112-.L103)/2
	.byte	(.L99-.L103)/2
	.byte	(.L112-.L103)/2
	.byte	(.L113-.L103)/2
	.p2align 1
.L100:
	cmp	r5, #2
	bne	.L104
	cmp	r0, #11
	beq	.L113
	bhi	.L105
	cmp	r0, #7
	it	eq
	moveq	r3, #13
.L99:
	add	r0, sp, #15
	strb	r3, [sp, #15]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L107
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	ldr	r2, .L137
	ldr	r1, .L137+4
	movs	r0, #5
	bl	furi_log_print_format
.L107:
	movs	r3, #0
	mov	r1, r3
	movw	r2, #65535
	add	r0, r4, #56
	bl	subghz_block_counter_next
	ldr	r5, [r4, #48]
	ldrb	r9, [sp, #15]	@ zero_extendqisi2
	ldr	r8, [r4, #56]
	lsrs	r3, r5, #16
	lsl	r0, r9, #17
	orr	r0, r0, r3, lsl #21
	uxth	r3, r5
	orrs	r0, r0, r3
	movs	r2, #53
	orr	r0, r0, #65536
	lsrs	r1, r5, #27
	bl	subghz_protocol_blocks_reverse_key
	strd	r0, [r4, #32]
	ldr	r0, [r4, #72]
	bl	subghz_keystore_get_data
	ldr	lr, [r0]
	movs	r3, #0
	mov	ip, #24
.L108:
	cmp	lr, r3
	beq	.L109
	ldr	r2, [r0, #8]
	mla	r2, ip, r3, r2
	adds	r3, r3, #1
	ldrh	r1, [r2, #16]
	cmp	r1, #10
	bne	.L108
	lsls	r0, r5, #16
	and	r0, r0, #16711680
	orr	r0, r0, r9, lsl #28
	uxth	r8, r8
	orr	r0, r0, r8
	ldrd	r2, [r2, #8]
	orr	r0, r0, #201326592
	bl	subghz_protocol_keeloq_common_encrypt
	movs	r2, #32
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	lsls	r1, r1, #4
	orr	r1, r1, r0, lsr #28
	lsls	r0, r0, #4
	strd	r0, r1, [r4, #40]
	ldr	r0, [r4, #20]
	ldr	r3, .L137+8
	str	r3, [r0], #4
	mov	r2, #400
	movs	r1, #12
	bl	subghz_block_upload_pairs
	ldr	r3, [r0, #-4]
	ldr	r1, .L137+12
	movw	r2, #2200
	bfi	r3, r2, #0, #30
	str	r3, [r0, #-4]
	ldr	r3, .L137+16
	str	r3, [r0], #4
	movs	r5, #1
	movs	r3, #53
	strd	r3, r5, [sp]
	ldrd	r2, [r4, #32]
	bl	subghz_block_upload_bits
	movs	r3, #36
	str	r5, [sp, #4]
	str	r3, [sp]
	ldrd	r2, [r4, #40]
	ldr	r1, .L137+12
	bl	subghz_block_upload_bits
	ldr	r3, [r4, #20]
	subs	r0, r0, r3
	asrs	r0, r0, #2
	str	r0, [r4, #16]
.L109:
	mov	r0, r6
	bl	subghz_block_rewind
	cmp	r0, #0
	beq	.L97
	ldrd	r2, [r4, #32]
	ldr	r1, .L137+20
	mov	r0, r6
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L97
	ldrd	r2, [r4, #40]
	ldr	r1, .L137+24
	mov	r0, r6
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L97
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L94
.L105:
	sub	r2, r0, #13
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #11
	b	.L99
.L104:
	cmp	r5, #3
	bne	.L99
	cmp	r0, #11
	beq	.L115
	bhi	.L106
	cmp	r0, #7
	it	eq
	moveq	r3, #11
	b	.L99
.L106:
	sub	r2, r0, #13
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #7
	b	.L99
.L112:
	movs	r3, #14
	b	.L99
.L113:
	movs	r3, #13
	b	.L99
.L115:
	movs	r3, #7
	b	.L99
.L138:
	.align	2
.L137:
	.word	.LC1
	.word	.LC2
	.word	1073751324
	.word	subghz_protocol_kinggates_stylo_4k_bits
	.word	-2147482848
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_encoder_kinggates_stylo_4k_deserialize, .-subghz_protocol_encoder_kinggates_stylo_4k_deserialize
	.section	.text.subghz_protocol_kinggates_stylo_4k_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_kinggates_stylo_4k_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_kinggates_stylo_4k_create_data, %function
subghz_protocol_kinggates_stylo_4k_create_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	strb	r3, [r0, #54]
	ldrh	r8, [sp, #24]
	str	r2, [r0, #48]
	mov	r7, r3
	movs	r3, #89
	strh	r3, [r0, #52]	@ movhi
	str	r8, [r0, #56]
	mov	r4, r0
	ldr	r0, [r0, #72]
	mov	r6, r1
	mov	r5, r2
	bl	subghz_keystore_get_data
	ldr	lr, [r0]
	movs	r3, #0
	mov	ip, #24
.L140:
	cmp	lr, r3
	beq	.L141
	ldr	r2, [r0, #8]
	mla	r2, ip, r3, r2
	adds	r3, r3, #1
	ldrh	r1, [r2, #16]
	cmp	r1, #10
	bne	.L140
	lsls	r0, r5, #16
	and	r0, r0, #16711680
	orr	r7, r8, r7, lsl #28
	orrs	r0, r0, r7
	ldrd	r2, [r2, #8]
	orr	r0, r0, #201326592
	bl	subghz_protocol_keeloq_common_encrypt
	movs	r2, #32
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	lsls	r1, r1, #4
	orr	r1, r1, r0, lsr #28
	lsls	r0, r0, #4
	strd	r0, r1, [r4, #40]
.L141:
	ldr	r1, [r4, #48]
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	lsrs	r0, r1, #16
	lsls	r0, r0, #21
	orr	r0, r0, r3, lsl #17
	uxth	r3, r1
	orrs	r0, r0, r3
	movs	r2, #53
	orr	r0, r0, #65536
	lsrs	r1, r1, #27
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [sp, #28]
	strd	r0, [r4, #32]
	mov	r1, r6
	add	r0, r4, #24
	bl	subghz_block_generic_serialize_data_2
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, r5, r6, r7, r8, pc}
	.size	subghz_protocol_kinggates_stylo_4k_create_data, .-subghz_protocol_kinggates_stylo_4k_create_data
	.section	.rodata.subghz_protocol_kinggates_stylo_4k_bits,"a"
	.align	1
	.type	subghz_protocol_kinggates_stylo_4k_bits, %object
	.size	subghz_protocol_kinggates_stylo_4k_bits, 10
subghz_protocol_kinggates_stylo_4k_bits:
	.short	1100
	.short	400
	.short	400
	.short	1100
	.space	2
	.global	subghz_protocol_kinggates_stylo_4k
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"KingGates Stylo4k\000"
	.section	.rodata.subghz_protocol_kinggates_stylo_4k,"a"
	.align	2
	.type	subghz_protocol_kinggates_stylo_4k, %object
	.size	subghz_protocol_kinggates_stylo_4k, 20
subghz_protocol_kinggates_stylo_4k:
	.word	.LC5
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_kinggates_stylo_4k_encoder
	.word	subghz_protocol_kinggates_stylo_4k_decoder
	.space	4
	.global	subghz_protocol_kinggates_stylo_4k_encoder
	.section	.rodata.subghz_protocol_kinggates_stylo_4k_encoder,"a"
	.align	2
	.type	subghz_protocol_kinggates_stylo_4k_encoder, %object
	.size	subghz_protocol_kinggates_stylo_4k_encoder, 20
subghz_protocol_kinggates_stylo_4k_encoder:
	.word	subghz_protocol_encoder_kinggates_stylo_4k_alloc
	.word	subghz_protocol_encoder_kinggates_stylo_4k_free
	.word	subghz_protocol_encoder_kinggates_stylo_4k_deserialize
	.word	subghz_protocol_encoder_kinggates_stylo_4k_stop
	.word	subghz_protocol_encoder_kinggates_stylo_4k_yield
	.global	subghz_protocol_kinggates_stylo_4k_decoder
	.section	.rodata.subghz_protocol_kinggates_stylo_4k_decoder,"a"
	.align	2
	.type	subghz_protocol_kinggates_stylo_4k_decoder, %object
	.size	subghz_protocol_kinggates_stylo_4k_decoder, 40
subghz_protocol_kinggates_stylo_4k_decoder:
	.word	subghz_protocol_decoder_kinggates_stylo_4k_alloc
	.word	subghz_protocol_decoder_kinggates_stylo_4k_free
	.word	subghz_protocol_decoder_kinggates_stylo_4k_feed
	.word	subghz_protocol_decoder_kinggates_stylo_4k_reset
	.word	0
	.word	subghz_protocol_decoder_kinggates_stylo_4k_get_string
	.word	subghz_protocol_decoder_kinggates_stylo_4k_serialize
	.word	subghz_protocol_decoder_kinggates_stylo_4k_deserialize
	.word	subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data
	.word	0
