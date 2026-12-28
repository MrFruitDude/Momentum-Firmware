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
	.section	.text.subghz_protocol_encoder_kinggates_stylo_4k_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_kinggates_stylo_4k_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_kinggates_stylo_4k_stop, %function
subghz_protocol_encoder_kinggates_stylo_4k_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_kinggates_stylo_4k_stop, .-subghz_protocol_encoder_kinggates_stylo_4k_stop
	.section	.text.subghz_protocol_encoder_kinggates_stylo_4k_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_kinggates_stylo_4k_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_kinggates_stylo_4k_yield, %function
subghz_protocol_encoder_kinggates_stylo_4k_yield:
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
	.size	subghz_protocol_encoder_kinggates_stylo_4k_yield, .-subghz_protocol_encoder_kinggates_stylo_4k_yield
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_reset, %function
subghz_protocol_decoder_kinggates_stylo_4k_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_kinggates_stylo_4k_reset, .-subghz_protocol_decoder_kinggates_stylo_4k_reset
	.section	.rodata.subghz_protocol_encoder_kinggates_stylo_4k_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"KingGates Stylo4k\000"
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
	mov	r5, r0
	movs	r0, #80
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	movs	r3, #3
	str	r3, [r4, #8]
	mov	r3, #512
	str	r0, [r4, #72]
	str	r3, [r4, #16]
	mov	r0, #2048
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_kinggates_stylo_4k
	.word	.LC0
	.size	subghz_protocol_encoder_kinggates_stylo_4k_alloc, .-subghz_protocol_encoder_kinggates_stylo_4k_alloc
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
	mov	r5, r0
	movs	r0, #96
	bl	malloc
	ldr	r3, .L18
	str	r3, [r0]
	ldr	r3, .L18+4
	str	r3, [r0, #40]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	str	r0, [r4, #92]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_kinggates_stylo_4k
	.word	.LC0
	.size	subghz_protocol_decoder_kinggates_stylo_4k_alloc, .-subghz_protocol_decoder_kinggates_stylo_4k_alloc
	.section	.text.subghz_protocol_encoder_kinggates_stylo_4k_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_kinggates_stylo_4k_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_kinggates_stylo_4k_free, %function
subghz_protocol_encoder_kinggates_stylo_4k_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_kinggates_stylo_4k_free, .-subghz_protocol_encoder_kinggates_stylo_4k_free
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_free, %function
subghz_protocol_decoder_kinggates_stylo_4k_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_kinggates_stylo_4k_free, .-subghz_protocol_decoder_kinggates_stylo_4k_free
	.section	.rodata.subghz_protocol_decoder_kinggates_stylo_4k_serialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Rewind error\000"
.LC2:
	.ascii	"SubGhzProtocoKingGatesStylo4k\000"
.LC3:
	.ascii	"Data\000"
.LC4:
	.ascii	"Unable to add Data\000"
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_serialize, %function
subghz_protocol_decoder_kinggates_stylo_4k_serialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	movs	r3, #0
	strd	r3, r3, [sp]
	ldrd	ip, r7, [r5, #56]
	mov	r4, r0
	add	r5, sp, #8
.L23:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, ip, r3
	lsl	r0, r7, r0
	orrs	r2, r2, r0
	lsr	r1, r7, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r5, #-1]!
	bne	.L23
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L24
	ldr	r2, .L29
.L28:
	ldr	r1, .L29+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L22:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L24:
	cmp	r4, #0
	bne	.L22
	ldr	r1, .L29+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_insert_or_update_hex
	cmp	r0, #0
	bne	.L22
	ldr	r2, .L29+12
	b	.L28
.L30:
	.align	2
.L29:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_decoder_kinggates_stylo_4k_serialize, .-subghz_protocol_decoder_kinggates_stylo_4k_serialize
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
.L32:
	cmp	r2, r7
	beq	.L33
	ldr	r3, [r0, #8]
	mla	r3, r6, r2, r3
	adds	r2, r2, #1
	ldrh	r1, [r3, #16]
	cmp	r1, #10
	bne	.L32
	ldrd	r2, [r3, #8]
	mov	r0, r5
	bl	subghz_protocol_keeloq_common_decrypt
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	cmp	r3, r0, lsr #28
	bne	.L33
	ubfx	r3, r0, #24, #4
	cmp	r3, #12
	bne	.L33
	ldr	r3, [r4, #24]
	eor	r3, r3, r0, lsr #16
	uxtb	r3, r3
	cbz	r3, .L34
.L33:
	movs	r3, #0
	strb	r3, [r4, #30]
	str	r3, [r4, #24]
	str	r3, [r4, #32]
	pop	{r3, r4, r5, r6, r7, pc}
.L34:
	uxth	r0, r0
	str	r0, [r4, #32]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L36
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L36:
	pop	{r3, r4, r5, r6, r7, lr}
	movs	r0, #3
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_kinggates_stylo_4k_remote_controller, .-subghz_protocol_kinggates_stylo_4k_remote_controller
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
	bhi	.L38
	tbb	[pc, r3]
.L41:
	.byte	(.L45-.L41)/2
	.byte	(.L44-.L41)/2
	.byte	(.L43-.L41)/2
	.byte	(.L42-.L41)/2
	.byte	(.L40-.L41)/2
	.p2align 1
.L45:
	cbz	r1, .L38
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #139
	bhi	.L38
	movs	r3, #1
	str	r3, [r4, #16]
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
.L89:
	strh	r3, [r4, #88]	@ movhi
.L38:
	pop	{r4, pc}
.L44:
	cbnz	r1, .L50
	cmp	r2, #400
	bcs	.L51
	rsb	r2, r2, #400
	cmp	r2, #139
	bls	.L52
.L53:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L89
.L51:
	sub	r3, r2, #400
	cmp	r3, #139
	bhi	.L50
.L52:
	movs	r3, #0
.L90:
	str	r3, [r4, #16]
	b	.L38
.L50:
	ldrh	r3, [r4, #88]
	cmp	r3, #2
	bls	.L53
	movw	r3, #2199
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #2192
	addls	r2, r2, #8
	subwhi	r2, r2, #2200
	cmp	r2, #280
	bcs	.L53
	movs	r3, #2
	b	.L90
.L43:
	cmp	r1, #0
	beq	.L38
	cmp	r2, #800
	ite	cc
	rsbcc	r2, r2, #800
	subcs	r2, r2, #800
	cmp	r2, #280
	bcs	.L38
	movs	r3, #3
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
.L91:
	strb	r3, [r4, #32]
	b	.L89
.L42:
	cmp	r1, #0
	bne	.L53
	movw	r3, #3299
	cmp	r2, r3
	bls	.L58
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #89
	bne	.L60
	ldrd	r0, [r4, #56]
	strd	r0, [r4, #48]
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #56]
	cbz	r3, .L60
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L60:
	movs	r3, #0
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #24]
	str	r3, [r4, #16]
	b	.L91
.L58:
	str	r2, [r4, #20]
	movs	r3, #4
	b	.L90
.L40:
	cmp	r1, #0
	beq	.L53
	ldr	r3, [r4, #20]
	cmp	r3, #400
	bcs	.L62
	rsb	r3, r3, #400
	cmp	r3, #139
	bls	.L63
.L64:
	movs	r3, #0
	str	r3, [r4, #16]
	strh	r3, [r4, #88]	@ movhi
	b	.L69
.L62:
	sub	r1, r3, #400
	cmp	r1, #139
	movw	r1, #1099
	bhi	.L65
	cmp	r2, r1
.L94:
	itte	ls
	rsbls	r2, r2, #1096
	addls	r2, r2, #4
	subwhi	r2, r2, #1100
	cmp	r2, #280
	bcs	.L64
	movs	r1, #1
.L88:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #3
	str	r3, [r4, #16]
.L69:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #53
	bne	.L38
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #56]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	b	.L38
.L63:
	movw	r3, #1099
	cmp	r2, r3
	b	.L94
.L65:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1096
	addls	r3, r3, #4
	subwhi	r3, r3, #1100
	cmp	r3, #280
	bcs	.L64
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #139
	bhi	.L64
	movs	r1, #0
	b	.L88
	.size	subghz_protocol_decoder_kinggates_stylo_4k_feed, .-subghz_protocol_decoder_kinggates_stylo_4k_feed
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data, %function
subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data, .-subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data
	.section	.rodata.subghz_protocol_decoder_kinggates_stylo_4k_deserialize.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Missing Data\000"
	.section	.text.subghz_protocol_decoder_kinggates_stylo_4k_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_kinggates_stylo_4k_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_kinggates_stylo_4k_deserialize, %function
subghz_protocol_decoder_kinggates_stylo_4k_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #89
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L96
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L98
	ldr	r2, .L105
.L104:
	ldr	r1, .L105+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L96:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L98:
	ldr	r1, .L105+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	strd	r4, r4, [sp]
	bl	flipper_format_read_hex
	cbnz	r0, .L100
	ldr	r2, .L105+12
	b	.L104
.L100:
	ldrd	r0, r3, [r5, #56]
	mov	r1, sp
	mov	r2, r4
.L101:
	adds	r2, r2, #1
	ldrb	r6, [r1], #1	@ zero_extendqisi2
	uxtb	r2, r2
	lsls	r3, r3, #8
	cmp	r2, #8
	orr	r3, r3, r0, lsr #24
	orr	r0, r6, r0, lsl #8
	bne	.L101
	strd	r0, r3, [r5, #56]
	b	.L96
.L106:
	.align	2
.L105:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC5
	.size	subghz_protocol_decoder_kinggates_stylo_4k_deserialize, .-subghz_protocol_decoder_kinggates_stylo_4k_deserialize
	.section	.rodata.subghz_protocol_decoder_kinggates_stylo_4k_get_string.str1.1,"aMS",%progbits,1
.LC6:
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
	ldr	r3, .L108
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
	ldr	r1, .L108+4
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L109:
	.align	2
.L108:
	.word	subghz_block_generic_global
	.word	.LC6
	.size	subghz_protocol_decoder_kinggates_stylo_4k_get_string, .-subghz_protocol_decoder_kinggates_stylo_4k_get_string
	.section	.rodata.subghz_protocol_encoder_kinggates_stylo_4k_deserialize.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Deserialize error\000"
.LC8:
	.ascii	"Repeat\000"
.LC9:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC10:
	.ascii	"Key\000"
.LC11:
	.ascii	"Unable to update Key\000"
.LC12:
	.ascii	"Unable to update Data\000"
	.section	.text.subghz_protocol_encoder_kinggates_stylo_4k_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_kinggates_stylo_4k_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_kinggates_stylo_4k_deserialize, %function
subghz_protocol_encoder_kinggates_stylo_4k_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r5, r0, #24
	sub	sp, sp, #20
	mov	r4, r0
	mov	r0, r5
	mov	r6, r1
	bl	subghz_block_generic_deserialize
	mov	r7, r0
	cbz	r0, .L111
	ldr	r2, .L175
.L174:
	ldr	r1, .L175+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r7, #-1
.L110:
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L111:
	ldr	r1, .L175+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L113
.L140:
	ldr	r2, .L175+12
	b	.L174
.L113:
	movs	r3, #8
	ldr	r1, .L175+16
	add	r2, sp, r3
	mov	r0, r6
	strd	r7, r7, [sp, #8]
	bl	flipper_format_read_hex
	cbnz	r0, .L114
	ldr	r2, .L175+20
	b	.L174
.L114:
	ldrd	r1, r3, [r4, #40]
	add	r0, sp, #8
	movs	r2, #8
.L115:
	ldrb	ip, [r0], #1	@ zero_extendqisi2
	subs	r2, r2, #1
	lsls	r3, r3, #8
	ands	r2, r2, #255
	orr	r3, r3, r1, lsr #24
	orr	r1, ip, r1, lsl #8
	bne	.L115
	strd	r1, r3, [r4, #40]
	mov	r0, r5
	ldr	r1, [r4, #72]
	bl	subghz_protocol_kinggates_stylo_4k_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #7]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L116
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L116:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L117
	cmp	r5, #1
	bne	.L118
	subs	r2, r0, #7
	cmp	r2, #7
	bhi	.L117
	tbh	[pc, r2, lsl #1]
.L121:
	.2byte	(.L146-.L121)/2
	.2byte	(.L117-.L121)/2
	.2byte	(.L117-.L121)/2
	.2byte	(.L117-.L121)/2
	.2byte	(.L146-.L121)/2
	.2byte	(.L117-.L121)/2
	.2byte	(.L146-.L121)/2
	.2byte	(.L147-.L121)/2
	.p2align 1
.L118:
	cmp	r5, #2
	bne	.L122
	cmp	r0, #11
	beq	.L147
	bhi	.L123
	cmp	r0, #7
	it	eq
	moveq	r3, #13
.L117:
	add	r0, sp, #7
	strb	r3, [sp, #7]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L125
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L175+24
	ldr	r1, .L175+4
	movs	r0, #5
	bl	furi_log_print_format
.L125:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L175+28
	cmp	r0, r3
	beq	.L126
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L127
	ldr	r5, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r5
	cmp	r0, #65536
	bcc	.L128
.L129:
	movs	r3, #0
.L173:
	str	r3, [r4, #56]
.L127:
	ldr	r5, [r4, #48]
	ldrb	r9, [sp, #7]	@ zero_extendqisi2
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
.L131:
	cmp	lr, r3
	beq	.L135
	ldr	r2, [r0, #8]
	mla	r2, ip, r3, r2
	adds	r3, r3, #1
	ldrh	r1, [r2, #16]
	cmp	r1, #10
	bne	.L131
	lsls	r5, r5, #16
	and	r5, r5, #16711680
	orr	r5, r5, r9, lsl #28
	uxth	r8, r8
	orr	r5, r5, r8
	ldrd	r2, [r2, #8]
	orr	r0, r5, #201326592
	bl	subghz_protocol_keeloq_common_encrypt
	movs	r2, #32
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [r4, #20]
	ldr	r5, .L175+32
	ldr	lr, .L175+48
	ldr	ip, .L175+52
	lsls	r1, r1, #4
	mov	r3, r2
	orr	r1, r1, r0, lsr #28
	lsls	r0, r0, #4
	strd	r0, r1, [r4, #40]
	str	r5, [r3], #4
	add	r5, r2, #100
.L132:
	strd	lr, ip, [r3]
	adds	r3, r3, #8
	cmp	r5, r3
	bne	.L132
	ldr	r3, [r2, #96]
	movw	r5, #2200
	bfi	r3, r5, #0, #30
	ldrd	r9, lr, [r4, #32]
	str	r3, [r2, #96]
	ldr	r3, .L175+36
	str	r3, [r2, #100]
	add	ip, r2, #104
	movs	r3, #52
.L137:
	rsb	fp, r3, #32
	sub	r10, r3, #32
	lsr	r5, r9, r3
	lsl	fp, lr, fp
	lsr	r10, lr, r10
	orr	r5, r5, fp
	orr	r5, r5, r10
	lsls	r5, r5, #31
	add	r8, ip, #4
	ittee	pl
	movwpl	r10, #1100
	movpl	r5, #400
	movmi	r10, #400
	movwmi	r5, #1100
	orr	r10, r10, #1073741824
	orr	r5, r5, #-2147483648
	subs	r3, r3, #1
	str	r10, [ip], #8
	str	r5, [r8]
	bcs	.L137
	add	lr, r2, #528
	movs	r3, #35
.L139:
	rsb	ip, r3, #32
	lsl	ip, r1, ip
	sub	r2, r3, #32
	lsr	r5, r0, r3
	orr	r5, r5, ip
	lsr	r2, r1, r2
	orrs	r5, r5, r2
	lsls	r2, r5, #31
	add	r8, lr, #4
	ittee	pl
	movwpl	ip, #1100
	movpl	r5, #400
	movmi	ip, #400
	movwmi	r5, #1100
	orr	r2, ip, #1073741824
	orr	r5, r5, #-2147483648
	subs	r3, r3, #1
	str	r2, [lr], #8
	str	r5, [r8]
	bcs	.L139
	movs	r3, #204
	str	r3, [r4, #16]
.L135:
	mov	r0, r6
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L140
	ldrd	r8, lr, [r4, #32]
	add	r5, sp, #16
	mov	ip, r5
	movs	r3, #0
.L141:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, r8, r3
	lsl	r0, lr, r0
	orrs	r2, r2, r0
	lsr	r1, lr, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [ip, #-1]!
	bne	.L141
	movs	r3, #8
	ldr	r1, .L175+40
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_update_hex
	cmp	r0, #0
	bne	.L142
	ldr	r2, .L175+44
	b	.L174
.L123:
	sub	r2, r0, #13
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #11
	b	.L117
.L122:
	cmp	r5, #3
	bne	.L117
	cmp	r0, #11
	beq	.L149
	bhi	.L124
	cmp	r0, #7
	it	eq
	moveq	r3, #11
	b	.L117
.L124:
	sub	r2, r0, #13
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #7
	b	.L117
.L146:
	movs	r3, #14
	b	.L117
.L147:
	movs	r3, #13
	b	.L117
.L149:
	movs	r3, #7
	b	.L117
.L128:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L173
.L176:
	.align	2
.L175:
	.word	.LC7
	.word	.LC2
	.word	.LC8
	.word	.LC1
	.word	.LC3
	.word	.LC5
	.word	.LC9
	.word	-2147483647
	.word	1073751324
	.word	-2147482848
	.word	.LC10
	.word	.LC11
	.word	-2147483248
	.word	1073742224
.L126:
	ldr	r3, [r4, #56]
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L129
	cbz	r3, .L130
	movw	r1, #65534
	cmp	r3, r1
	beq	.L130
	str	r1, [r4, #56]
	b	.L127
.L130:
	str	r2, [r4, #56]
	b	.L127
.L142:
	ldrd	lr, ip, [r4, #40]
	movs	r3, #0
.L143:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, lr, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r5, #-1]!
	bne	.L143
	movs	r3, #8
	ldr	r1, .L177
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_update_hex
	cbnz	r0, .L144
	ldr	r2, .L177+4
	b	.L174
.L144:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L110
.L178:
	.align	2
.L177:
	.word	.LC3
	.word	.LC12
	.size	subghz_protocol_encoder_kinggates_stylo_4k_deserialize, .-subghz_protocol_encoder_kinggates_stylo_4k_deserialize
	.section	.rodata.subghz_protocol_kinggates_stylo_4k_create_data.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Unable to add Data2\000"
	.section	.text.subghz_protocol_kinggates_stylo_4k_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_kinggates_stylo_4k_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_kinggates_stylo_4k_create_data, %function
subghz_protocol_kinggates_stylo_4k_create_data:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	strb	r3, [r0, #54]
	ldrh	r8, [sp, #32]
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
.L180:
	cmp	lr, r3
	beq	.L181
	ldr	r2, [r0, #8]
	mla	r2, ip, r3, r2
	adds	r3, r3, #1
	ldrh	r1, [r2, #16]
	cmp	r1, #10
	bne	.L180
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
.L181:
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
	ldr	r2, [sp, #36]
	strd	r0, [r4, #32]
	add	r0, r4, #24
	mov	r1, r6
	bl	subghz_block_generic_serialize
	movs	r5, #0
	strd	r5, r5, [sp]
	ldrd	lr, ip, [r4, #40]
	mov	r7, r0
	add	r4, sp, #8
	mov	r3, r5
.L183:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, lr, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r4, #-1]!
	bne	.L183
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L184
	ldr	r2, .L190
.L189:
	ldr	r1, .L190+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r7, #9
.L185:
	clz	r0, r7
	lsrs	r0, r0, #5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L184:
	cmp	r7, #0
	bne	.L185
	ldr	r1, .L190+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_insert_or_update_hex
	cmp	r0, #0
	bne	.L185
	ldr	r2, .L190+12
	b	.L189
.L191:
	.align	2
.L190:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC13
	.size	subghz_protocol_kinggates_stylo_4k_create_data, .-subghz_protocol_kinggates_stylo_4k_create_data
	.global	subghz_protocol_kinggates_stylo_4k
	.section	.rodata.subghz_protocol_kinggates_stylo_4k,"a"
	.align	2
	.type	subghz_protocol_kinggates_stylo_4k, %object
	.size	subghz_protocol_kinggates_stylo_4k, 20
subghz_protocol_kinggates_stylo_4k:
	.word	.LC0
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
