@ Main firmware build of lib/subghz/protocols/beninca_arc.c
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
	.file	"beninca_arc.c"
	.text
	.section	.text.subghz_protocol_encoder_beninca_arc_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_beninca_arc_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_beninca_arc_alloc, %function
subghz_protocol_encoder_beninca_arc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, #800
	mov	r5, r0
	movs	r3, #1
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
	.word	subghz_protocol_beninca_arc
	.size	subghz_protocol_encoder_beninca_arc_alloc, .-subghz_protocol_encoder_beninca_arc_alloc
	.section	.text.subghz_protocol_decoder_beninca_arc_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_serialize, %function
subghz_protocol_decoder_beninca_arc_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize_data_2
	.size	subghz_protocol_decoder_beninca_arc_serialize, .-subghz_protocol_decoder_beninca_arc_serialize
	.section	.text.get_subghz_protocol_beninca_arc_aes_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_subghz_protocol_beninca_arc_aes_key, %function
get_subghz_protocol_beninca_arc_aes_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	bl	subghz_keystore_get_data
	ldr	r6, [r0]
	movs	r3, #0
	movs	r5, #24
.L21:
	cmp	r3, r6
	beq	.L26
	ldr	r2, [r0, #8]
	mla	r2, r5, r3, r2
	adds	r3, r3, #1
	ldrh	r1, [r2, #16]
	cmp	r1, #9
	bne	.L21
	ldrd	r3, r2, [r2, #8]
.L22:
	subs	r7, r4, #1
	movs	r1, #56
.L24:
	rsb	r6, r1, #32
	sub	r5, r1, #32
	lsr	r0, r3, r1
	lsl	r6, r2, r6
	orrs	r0, r0, r6
	lsr	r5, r2, r5
	subs	r1, r1, #8
	orrs	r0, r0, r5
	cmn	r1, #8
	strb	r0, [r7, #1]!
	bne	.L24
	rev	r1, r2
	rev	r3, r3
	adds	r4, r4, #7
	movs	r2, #56
.L25:
	rsb	r6, r2, #32
	sub	r5, r2, #32
	lsr	r0, r1, r2
	lsl	r6, r3, r6
	orrs	r0, r0, r6
	lsr	r5, r3, r5
	subs	r2, r2, #8
	orrs	r0, r0, r5
	cmn	r2, #8
	strb	r0, [r4, #1]!
	bne	.L25
	pop	{r3, r4, r5, r6, r7, pc}
.L26:
	movs	r3, #0
	mov	r2, r3
	b	.L22
	.size	get_subghz_protocol_beninca_arc_aes_key, .-get_subghz_protocol_beninca_arc_aes_key
	.section	.text.subghz_protocol_beninca_arc_encrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_beninca_arc_encrypt, %function
subghz_protocol_beninca_arc_encrypt:
	@ args = 0, pretend = 0, frame = 208
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #212
	ldr	r3, [r4, #24]
	strb	r2, [sp, #9]
	rev	r3, r3
	str	r3, [sp]
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	strb	r3, [sp, #4]
	ldr	r3, [r4, #32]
	ldrh	r2, [r4, #32]
	mov	r0, r1
	lsrs	r1, r3, #24
	lsrs	r3, r3, #16
	strb	r3, [sp, #11]
	ldrh	r3, [r4, #40]
	strb	r1, [sp, #10]
	rev16	r2, r2
	rev16	r3, r3
	movs	r5, #0
	add	r1, sp, #16
	strh	r2, [sp, #12]	@ movhi
	strh	r3, [sp, #14]	@ movhi
	strb	r5, [sp, #5]
	strh	r5, [sp, #6]	@ movhi
	strb	r5, [sp, #8]
	bl	get_subghz_protocol_beninca_arc_aes_key
	add	r1, sp, #32
	add	r0, sp, #16
	bl	aes_key_expansion
	mov	r1, sp
	add	r0, sp, #32
	bl	aes128_encrypt
	movs	r1, #16
	mov	r0, sp
	bl	reverse_bits_in_bytes
	ldrd	r6, r2, [r4, #8]
	ldrd	r0, r3, [r4, #16]
	mov	r1, sp
.L31:
	ldrb	r7, [r1], #1	@ zero_extendqisi2
	lsls	r2, r2, #8
	adds	r5, r5, #1
	orr	r2, r2, r6, lsr #24
	uxtb	r5, r5
	orr	r6, r7, r6, lsl #8
	ldrb	r7, [r1, #7]	@ zero_extendqisi2
	lsls	r3, r3, #8
	cmp	r5, #8
	orr	r3, r3, r0, lsr #24
	orr	r0, r7, r0, lsl #8
	bne	.L31
	strd	r6, r2, [r4, #8]
	strd	r0, r3, [r4, #16]
	add	sp, sp, #212
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	subghz_protocol_beninca_arc_encrypt, .-subghz_protocol_beninca_arc_encrypt
	.section	.text.subghz_protocol_beninca_arc_decrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_beninca_arc_decrypt, %function
subghz_protocol_beninca_arc_decrypt:
	@ args = 0, pretend = 0, frame = 208
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrd	r9, lr, [r0, #8]
	sub	sp, sp, #212
	ldrd	r8, ip, [r0, #16]
	mov	r5, sp
	mov	r4, r0
	mov	r6, r1
	movs	r3, #56
	mov	r7, r5
.L34:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, r9, r3
	lsl	r0, lr, r0
	orrs	r2, r2, r0
	lsr	r1, lr, r1
	orrs	r2, r2, r1
	rsb	r0, r3, #32
	strb	r2, [r5], #1
	sub	r1, r3, #32
	lsr	r2, r8, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	subs	r3, r3, #8
	orrs	r2, r2, r1
	cmn	r3, #8
	strb	r2, [r5, #7]
	bne	.L34
	movs	r1, #16
	mov	r0, r7
	bl	reverse_bits_in_bytes
	mov	r0, r6
	add	r1, sp, #16
	bl	get_subghz_protocol_beninca_arc_aes_key
	add	r1, sp, #32
	add	r0, sp, #16
	bl	aes_key_expansion
	mov	r1, r7
	add	r0, sp, #32
	bl	aes128_decrypt
	ldr	r3, [sp]
	ldrb	r5, [sp, #9]	@ zero_extendqisi2
	ldrb	r6, [sp, #5]	@ zero_extendqisi2
	rev	r3, r3
	str	r3, [r4, #24]
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	strb	r3, [r4, #30]
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	orr	r5, r5, r3, lsl #24
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	orr	r5, r5, r3, lsl #16
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	orr	r5, r5, r3, lsl #8
	ldr	r3, [sp, #10]	@ unaligned
	rev	r3, r3
	str	r3, [r4, #32]
	ldrh	r3, [sp, #14]
	rev16	r3, r3
	uxth	r3, r3
	str	r3, [r4, #40]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L35
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L35:
	movs	r0, #2
	bl	subghz_custom_btn_set_max
	mov	r0, r5
	mov	r1, r6
	add	sp, sp, #212
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	subghz_protocol_beninca_arc_decrypt, .-subghz_protocol_beninca_arc_decrypt
	.section	.rodata.subghz_protocol_encoder_beninca_arc_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC1:
	.ascii	"BenincaARC\000"
.LC2:
	.ascii	"Key\000"
.LC3:
	.ascii	"Data\000"
	.section	.text.subghz_protocol_encoder_beninca_arc_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_beninca_arc_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_beninca_arc_deserialize, %function
subghz_protocol_encoder_beninca_arc_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #0
	mov	r4, r0
	mov	r8, r1
	bl	subghz_block_encoder_deserialize
	mov	r7, r0
	cbz	r0, .L38
.L40:
	mov	r7, #-1
.L37:
	mov	r0, r7
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L38:
	add	fp, r4, #24
	mov	r1, r8
	mov	r0, fp
	bl	subghz_block_read_data_2
	cmp	r0, #0
	beq	.L40
	ldr	r1, [r4, #72]
	mov	r0, fp
	bl	subghz_protocol_beninca_arc_decrypt
	mov	r3, r7
	mov	r2, #-1
	mov	r1, r7
	add	r0, r4, #56
	bl	subghz_block_counter_add
	cbnz	r0, .L41
	ldr	r3, [r4, #56]
	adds	r3, r3, #1
	str	r3, [r4, #56]
.L41:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L42
	cmp	r5, #1
	bne	.L43
	cmp	r0, #2
	beq	.L46
	cmp	r0, #4
	beq	.L47
	cmp	r0, #0
	it	eq
	moveq	r3, #4
.L42:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L44
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L71
	ldr	r1, .L71+4
	movs	r0, #5
	bl	furi_log_print_format
.L44:
	mov	r9, #0
	movs	r6, #2
	mov	r5, r9
.L45:
	mov	r2, r6
	mov	r3, r9
	ldr	r1, [r4, #72]
	mov	r0, fp
	bl	subghz_protocol_beninca_arc_encrypt
	mov	r10, #1
	movs	r3, #64
	ldr	r0, [r4, #20]
	ldr	r1, .L71+8
	strd	r3, r10, [sp]
	add	r0, r0, r5, lsl #2
	ldrd	r2, [r4, #32]
	bl	subghz_block_upload_bits
	movs	r3, #64
	str	r10, [sp, #4]
	str	r3, [sp]
	ldrd	r2, [r4, #40]
	ldr	r1, .L71+8
	bl	subghz_block_upload_bits
	ldr	r3, .L71+12
	ldr	r2, .L71+16
	strd	r2, r3, [r0]
	ldr	r3, [r4, #20]
	adds	r6, r6, #2
	add	r5, r0, #8
	sub	r5, r5, r3
	adc	r9, r9, #0
	sub	r3, r6, #8
	orrs	r3, r3, r9
	asr	r5, r5, #2
	bne	.L45
	str	r5, [r4, #16]
	mov	r0, r8
	bl	subghz_block_rewind
	cmp	r0, #0
	beq	.L40
	ldrd	r2, [r4, #32]
	ldr	r1, .L71+20
	mov	r0, r8
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L40
	ldrd	r2, [r4, #40]
	ldr	r1, .L71+24
	mov	r0, r8
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L40
	strb	r10, [r4, #4]
	b	.L37
.L43:
	cmp	r5, #2
	bne	.L42
	cmp	r0, #2
	beq	.L50
	cmp	r0, #4
	beq	.L50
	cmp	r0, #0
	it	eq
	moveq	r3, #2
	b	.L42
.L46:
	movs	r3, #4
	b	.L42
.L47:
	movs	r3, #2
	b	.L42
.L50:
	movs	r3, #0
	b	.L42
.L72:
	.align	2
.L71:
	.word	.LC0
	.word	.LC1
	.word	subghz_protocol_beninca_arc_bits
	.word	1073750824
	.word	-2147483348
	.word	.LC2
	.word	.LC3
	.size	subghz_protocol_encoder_beninca_arc_deserialize, .-subghz_protocol_encoder_beninca_arc_deserialize
	.section	.text.subghz_protocol_decoder_beninca_arc_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_alloc, %function
subghz_protocol_decoder_beninca_arc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #96
	mov	r5, r0
	ldr	r0, .L74
	bl	subghz_block_decoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	movs	r3, #0
	str	r0, [r4, #88]
	str	r3, [r4, #16]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L75:
	.align	2
.L74:
	.word	subghz_protocol_beninca_arc
	.size	subghz_protocol_decoder_beninca_arc_alloc, .-subghz_protocol_decoder_beninca_arc_alloc
	.section	.text.subghz_protocol_decoder_beninca_arc_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_feed, %function
subghz_protocol_decoder_beninca_arc_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, r6, r7, lr}
	mov	r4, r0
	beq	.L77
	cmp	r3, #2
	beq	.L78
	cbnz	r3, .L76
	cbnz	r1, .L76
	cmp	r2, #9600
	ite	cc
	rsbcc	r2, r2, #9600
	subcs	r2, r2, #9600
	movw	r3, #2324
	cmp	r2, r3
	bhi	.L76
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L108:
	movs	r3, #1
	b	.L106
.L77:
	cbz	r1, .L84
	movs	r3, #2
	str	r3, [r0, #16]
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	str	r2, [r0, #20]
	cmp	r3, #64
	bne	.L85
	ldrd	r2, r3, [r0, #24]
	orrs	r1, r2, r3
	beq	.L76
	strd	r2, r3, [r0, #48]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
.L76:
	pop	{r4, r6, r7, pc}
.L85:
	cmp	r3, #128
	bne	.L76
	ldrd	r6, [r0, #24]
	strh	r3, [r0, #68]	@ movhi
	movs	r3, #0
	str	r3, [r0, #16]
	ldr	r3, [r0, #4]
	strd	r6, [r0, #56]
	cmp	r3, #0
	beq	.L76
	pop	{r4, r6, r7, lr}
	ldr	r1, [r0, #8]
	bx	r3	@ indirect register sibling call
.L78:
	cbnz	r1, .L84
	ldr	r3, [r0, #20]
	cmp	r3, #300
	bcs	.L86
	rsb	r3, r3, #300
	cmp	r3, #154
	bls	.L87
.L84:
	movs	r3, #0
.L106:
	str	r3, [r4, #16]
	b	.L76
.L86:
	sub	r1, r3, #300
	cmp	r1, #154
	bhi	.L88
	cmp	r2, #600
	bcs	.L89
	rsb	r1, r2, #600
	cmp	r1, #154
	bhi	.L91
.L90:
	movs	r1, #1
.L107:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L108
.L87:
	cmp	r2, #600
	bcs	.L89
	rsb	r2, r2, #600
.L104:
	cmp	r2, #154
	bhi	.L84
	b	.L90
.L89:
	sub	r2, r2, #600
	b	.L104
.L88:
	cmp	r3, #600
	bcs	.L93
.L91:
	rsb	r3, r3, #600
.L94:
	cmp	r3, #154
	bhi	.L84
	cmp	r2, #300
	ite	cc
	rsbcc	r2, r2, #300
	subcs	r2, r2, #300
	cmp	r2, #154
	bhi	.L84
	movs	r1, #0
	b	.L107
.L93:
	sub	r3, r3, #600
	b	.L94
	.size	subghz_protocol_decoder_beninca_arc_feed, .-subghz_protocol_decoder_beninca_arc_feed
	.section	.text.subghz_protocol_decoder_beninca_arc_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_deserialize, %function
subghz_protocol_decoder_beninca_arc_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r5, r0, #40
	movs	r2, #128
	mov	r0, r5
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L110
	mov	r1, r6
	mov	r0, r5
	bl	subghz_block_read_data_2
	cmp	r0, #0
	it	eq
	mvneq	r4, #9
.L110:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_decoder_beninca_arc_deserialize, .-subghz_protocol_decoder_beninca_arc_deserialize
	.section	.rodata.subghz_protocol_decoder_beninca_arc_get_string.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"%s %db\015\012Key1:%08llX\015\012Key2:%08llX\015\012"
	.ascii	"Sn:%08lX Btn:%02X\015\012Mc:%0lX Cnt:%0lX\015\012Fx"
	.ascii	":%04lX\000"
	.section	.text.subghz_protocol_decoder_beninca_arc_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_get_string, %function
subghz_protocol_decoder_beninca_arc_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	sp, sp, #40
	mov	r5, r1
	adds	r0, r0, #40
	ldr	r1, [r0, #48]
	bl	subghz_protocol_beninca_arc_decrypt
	ldr	r3, .L114
	ldr	r1, [r4, #72]
	str	r1, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #32
	strb	r2, [r3, #9]
	mov	r6, #264
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	strh	r6, [r3, #14]	@ movhi
	ldrh	r3, [r4, #80]
	ldr	r6, [r4]
	strd	r1, r3, [sp, #28]
	strd	r2, r0, [sp, #20]
	ldr	r3, [r4, #64]
	str	r3, [sp, #16]
	ldrd	r2, [r4, #56]
	strd	r2, [sp, #8]
	ldrd	r2, [r4, #48]
	strd	r2, [sp]
	ldr	r1, .L114+4
	ldrh	r3, [r4, #68]
	ldr	r2, [r6]
	mov	r0, r5
	bl	furi_string_printf
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L115:
	.align	2
.L114:
	.word	subghz_block_generic_global
	.word	.LC4
	.size	subghz_protocol_decoder_beninca_arc_get_string, .-subghz_protocol_decoder_beninca_arc_get_string
	.section	.text.subghz_protocol_beninca_arc_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_beninca_arc_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_beninca_arc_create_data, %function
subghz_protocol_beninca_arc_create_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	strb	r3, [r0, #54]
	ldr	r3, [sp, #16]
	str	r3, [r0, #56]
	movw	r3, #43605
	str	r3, [r0, #64]
	add	r6, r0, #24
	movs	r3, #128
	mov	r5, r1
	str	r2, [r0, #48]
	ldr	r1, [r0, #72]
	strh	r3, [r0, #52]	@ movhi
	movs	r2, #1
	movs	r3, #0
	mov	r0, r6
	bl	subghz_protocol_beninca_arc_encrypt
	ldr	r2, [sp, #20]
	mov	r1, r5
	mov	r0, r6
	bl	subghz_block_generic_serialize_data_2
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_beninca_arc_create_data, .-subghz_protocol_beninca_arc_create_data
	.section	.rodata.subghz_protocol_beninca_arc_bits,"a"
	.align	1
	.type	subghz_protocol_beninca_arc_bits, %object
	.size	subghz_protocol_beninca_arc_bits, 10
subghz_protocol_beninca_arc_bits:
	.short	600
	.short	300
	.short	300
	.short	600
	.byte	1
	.space	1
	.global	subghz_protocol_beninca_arc
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Beninca ARC\000"
	.section	.rodata.subghz_protocol_beninca_arc,"a"
	.align	2
	.type	subghz_protocol_beninca_arc, %object
	.size	subghz_protocol_beninca_arc, 20
subghz_protocol_beninca_arc:
	.word	.LC5
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_beninca_arc_encoder
	.word	subghz_protocol_beninca_arc_decoder
	.space	4
	.global	subghz_protocol_beninca_arc_encoder
	.section	.rodata.subghz_protocol_beninca_arc_encoder,"a"
	.align	2
	.type	subghz_protocol_beninca_arc_encoder, %object
	.size	subghz_protocol_beninca_arc_encoder, 20
subghz_protocol_beninca_arc_encoder:
	.word	subghz_protocol_encoder_beninca_arc_alloc
	.word	subghz_protocol_encoder_beninca_arc_free
	.word	subghz_protocol_encoder_beninca_arc_deserialize
	.word	subghz_protocol_encoder_beninca_arc_stop
	.word	subghz_protocol_encoder_beninca_arc_yield
	.global	subghz_protocol_beninca_arc_decoder
	.section	.rodata.subghz_protocol_beninca_arc_decoder,"a"
	.align	2
	.type	subghz_protocol_beninca_arc_decoder, %object
	.size	subghz_protocol_beninca_arc_decoder, 40
subghz_protocol_beninca_arc_decoder:
	.word	subghz_protocol_decoder_beninca_arc_alloc
	.word	subghz_protocol_decoder_beninca_arc_free
	.word	subghz_protocol_decoder_beninca_arc_feed
	.word	subghz_protocol_decoder_beninca_arc_reset
	.word	0
	.word	subghz_protocol_decoder_beninca_arc_get_string
	.word	subghz_protocol_decoder_beninca_arc_serialize
	.word	subghz_protocol_decoder_beninca_arc_deserialize
	.word	subghz_protocol_decoder_beninca_arc_get_hash_data
	.word	0
@ The same code is also used as:
	.global	subghz_protocol_decoder_jarolift_serialize
	.thumb_set	subghz_protocol_decoder_jarolift_serialize, subghz_protocol_decoder_beninca_arc_serialize
	.global	subghz_protocol_decoder_kinggates_stylo_4k_serialize
	.thumb_set	subghz_protocol_decoder_kinggates_stylo_4k_serialize, subghz_protocol_decoder_beninca_arc_serialize
