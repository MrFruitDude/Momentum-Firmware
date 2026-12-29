@ Main firmware build of lib/subghz/protocols/alutech_at_4n.c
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
	.file	"alutech_at_4n.c"
	.text
	.section	.text.subghz_protocol_alutech_at_4n_get_magic_data_from_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer, %function
subghz_protocol_alutech_at_4n_get_magic_data_from_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r2, r1, #2
	adds	r3, r2, #1
	adds	r2, r2, #4
	add	r1, r0, r1, lsl #2
	cmp	r3, r2
	ite	hi
	movhi	r3, #1
	movls	r3, #4
	add	r3, r3, r1
	movs	r0, #0
.L14:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	cmp	r1, r3
	orr	r0, r2, r0, lsl #8
	bne	.L14
	bx	lr
	.size	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer, .-subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	.section	.text.subghz_protocol_alutech_at_4n_crc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_alutech_at_4n_crc, %function
subghz_protocol_alutech_at_4n_crc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r3, #8
	strd	r0, [sp]
	mov	r1, sp
	movs	r0, #255
.L19:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	eors	r0, r0, r2
	movs	r2, #8
.L18:
	sxtb	r4, r0
	lsls	r0, r0, #1
	cmp	r4, #0
	uxtb	r0, r0
	add	r2, r2, #-1
	it	lt
	eorlt	r0, r0, #49
	ands	r2, r2, #255
	bne	.L18
	subs	r3, r3, #1
	ands	r3, r3, #255
	bne	.L19
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	subghz_protocol_alutech_at_4n_crc, .-subghz_protocol_alutech_at_4n_crc
	.section	.text.subghz_protocol_alutech_at_4n_decrypt_data_crc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_alutech_at_4n_decrypt_data_crc, %function
subghz_protocol_alutech_at_4n_decrypt_data_crc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
.L24:
	sxtb	r2, r0
	lsls	r0, r0, #1
	cmp	r2, #0
	uxtb	r0, r0
	add	r3, r3, #-1
	it	lt
	eorlt	r0, r0, #49
	ands	r3, r3, #255
	bne	.L24
	mvns	r0, r0
	uxtb	r0, r0
	bx	lr
	.size	subghz_protocol_alutech_at_4n_decrypt_data_crc, .-subghz_protocol_alutech_at_4n_decrypt_data_crc
	.section	.text.subghz_protocol_decoder_alutech_at_4n_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_get_hash_data, %function
subghz_protocol_decoder_alutech_at_4n_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #88]
	bx	lr
	.size	subghz_protocol_decoder_alutech_at_4n_get_hash_data, .-subghz_protocol_decoder_alutech_at_4n_get_hash_data
	.section	.rodata.subghz_protocol_encoder_alutech_at_4n_alloc.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Loading rainbow table from %s\000"
.LC1:
	.ascii	"SubGhzProtocoAlutech_at_4n\000"
	.section	.text.subghz_protocol_encoder_alutech_at_4n_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_alutech_at_4n_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_alutech_at_4n_alloc, %function
subghz_protocol_encoder_alutech_at_4n_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, #512
	movs	r3, #3
	mov	r5, r0
	movs	r1, #80
	ldr	r0, .L33
	bl	subghz_block_encoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_alutech_at_4n_rainbow_table_file_name
	mov	r3, r0
	str	r0, [r4, #72]
	cbz	r0, .L28
	ldr	r2, .L33+4
	ldr	r1, .L33+8
	movs	r0, #4
	bl	furi_log_print_format
.L28:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L34:
	.align	2
.L33:
	.word	subghz_protocol_alutech_at_4n
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_encoder_alutech_at_4n_alloc, .-subghz_protocol_encoder_alutech_at_4n_alloc
	.section	.rodata.subghz_protocol_decoder_alutech_at_4n_serialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Rewind error\000"
.LC3:
	.ascii	"CRC\000"
@ Furi log format
.LC4:
	.ascii	"Unable to add CRC\000"
	.section	.text.subghz_protocol_decoder_alutech_at_4n_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_serialize, %function
subghz_protocol_decoder_alutech_at_4n_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L38
	ldr	r2, .L42
.L41:
	ldr	r1, .L42+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L37:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L38:
	cmp	r4, #0
	bne	.L37
	ldr	r1, .L42+8
	movs	r3, #1
	add	r2, r6, #88
	mov	r0, r5
	bl	flipper_format_insert_or_update_uint32
	cmp	r0, #0
	bne	.L37
	ldr	r2, .L42+12
	b	.L41
.L43:
	.align	2
.L42:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_decoder_alutech_at_4n_serialize, .-subghz_protocol_decoder_alutech_at_4n_serialize
	.section	.text.subghz_protocol_alutech_at_4n_decrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_alutech_at_4n_decrypt, %function
subghz_protocol_alutech_at_4n_decrypt:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	sub	sp, sp, #32
	mov	r5, r1
	mov	r7, r2
	cbnz	r2, .L45
.L47:
	mov	r0, #-1
	mov	r1, r0
.L44:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L45:
	movs	r6, #0
	movs	r2, #28
	mov	r1, r6
	add	r0, sp, #4
	str	r6, [sp]
	bl	memset
	movs	r3, #32
	mov	r2, sp
	mov	r1, r6
	mov	r0, r7
	bl	subghz_keystore_raw_get_data
	cmp	r0, #0
	beq	.L47
	mov	r1, r6
	mov	r0, sp
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #1
	mov	r6, r0
	mov	r0, sp
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #2
	mov	r10, r0
	mov	r0, sp
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #3
	mov	r9, r0
	mov	r0, sp
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #4
	mov	r7, r0
	mov	r0, sp
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #5
	mov	r8, r0
	mov	r0, sp
	rev	r4, r4
	rev	r5, r5
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
.L48:
	add	r2, r9, r4, lsr #5
	add	r3, r10, r4, lsl #4
	eors	r3, r3, r2
	adds	r2, r4, r6
	eors	r3, r3, r2
	subs	r5, r5, r3
	add	r3, r8, r5, lsl #4
	add	r1, r0, r5, lsr #5
	adds	r2, r6, r5
	eors	r3, r3, r1
	eors	r3, r3, r2
	adds	r6, r6, r7
	sub	r4, r4, r3
	bne	.L48
	rev	r0, r4
	rev	r1, r5
	b	.L44
	.size	subghz_protocol_alutech_at_4n_decrypt, .-subghz_protocol_alutech_at_4n_decrypt
	.section	.text.subghz_protocol_alutech_at_4n_gen_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_alutech_at_4n_gen_data, %function
subghz_protocol_alutech_at_4n_gen_data:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r0
	sub	sp, sp, #44
	movs	r2, #64
	mov	r7, r1
	ldrd	r0, [r0, #32]
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [r6, #72]
	bl	subghz_protocol_alutech_at_4n_decrypt
	lsrs	r4, r0, #8
	orr	r4, r4, r1, lsl #24
	mov	r5, r0
	uxtb	r0, r4
	bl	subghz_protocol_alutech_at_4n_decrypt_data_crc
	cmp	r0, r1, lsr #24
	bne	.L54
	strb	r5, [r6, #54]
	lsrs	r5, r5, #24
	uxth	r4, r4
	orr	r5, r5, r1, lsl #8
	str	r4, [r6, #56]
	str	r5, [r6, #48]
.L54:
	ldr	r3, .L75
	ldr	r4, .L75+4
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	cbz	r3, .L55
	movs	r3, #1
	strb	r3, [r4]
.L55:
	ldr	r3, .L75+8
	ldrb	r2, [r3]	@ zero_extendqisi2
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r2, .L56
	cbz	r3, .L57
.L56:
	movw	r2, #65535
	movs	r1, #0
	add	r0, r6, #56
	bl	subghz_block_counter_next
	movs	r3, #0
	strb	r3, [r4]
.L58:
	ldr	r4, [r6, #56]
	uxtb	r0, r4
	bl	subghz_protocol_alutech_at_4n_decrypt_data_crc
	ldr	r3, [r6, #48]
	ldr	r8, [r6, #72]
	lsls	r4, r4, #8
	orr	r4, r4, r3, lsl #24
	orrs	r4, r4, r7
	lsls	r7, r0, #24
	movs	r5, #0
	orr	r7, r7, r3, lsr #8
	cmp	r8, #0
	bne	.L61
.L63:
	mov	r4, #-1
	mov	r5, r4
.L62:
	mov	r1, r5
	mov	r0, r4
	bl	subghz_protocol_alutech_at_4n_crc
	movs	r2, #64
	mov	r7, r0
	mov	r1, r5
	mov	r0, r4
	bl	subghz_protocol_blocks_reverse_key
	movs	r2, #8
	strd	r0, [r6, #32]
	mov	r0, r7
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	str	r0, [r6, #76]
	movs	r0, #1
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L57:
	cmp	r2, #1
	bne	.L59
	movw	r2, #65535
	mov	r1, r3
	add	r0, r6, #56
	bl	subghz_block_counter_jump
	b	.L58
.L59:
	ldr	r2, [r6, #56]
	cmp	r2, #4
	itet	ls
	addls	r2, r2, #1
	strhi	r3, [r6, #56]
	strls	r2, [r6, #56]
	b	.L58
.L61:
	movs	r2, #28
	mov	r1, r5
	add	r0, sp, #12
	str	r5, [sp, #8]
	bl	memset
	movs	r3, #32
	add	r2, sp, #8
	mov	r1, r5
	mov	r0, r8
	bl	subghz_keystore_raw_get_data
	cmp	r0, #0
	beq	.L63
	movs	r1, #6
	add	r0, sp, #8
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #4
	str	r0, [sp, #4]
	add	r0, sp, #8
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #5
	mov	fp, r0
	add	r0, sp, #8
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #1
	mov	r10, r0
	add	r0, sp, #8
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	movs	r1, #2
	mov	r9, r0
	add	r0, sp, #8
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	mov	r1, r5
	mov	r8, r0
	add	r0, sp, #8
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	ldr	r3, [sp, #4]
	rev	r4, r4
	rev	r7, r7
.L64:
	add	r5, r5, r3
	add	r1, r10, r7, lsr #5
	add	r2, fp, r7, lsl #4
	eors	r2, r2, r1
	adds	r1, r5, r7
	eors	r2, r2, r1
	add	r4, r4, r2
	add	r1, r8, r4, lsr #5
	add	r2, r9, r4, lsl #4
	eors	r2, r2, r1
	adds	r1, r5, r4
	eors	r2, r2, r1
	cmp	r0, r5
	add	r7, r7, r2
	bne	.L64
	rev	r4, r4
	rev	r5, r7
	b	.L62
.L76:
	.align	2
.L75:
	.word	subghz_block_generic_global
	.word	bypass
	.word	alutech_at4n_counter_mode
	.size	subghz_protocol_alutech_at_4n_gen_data, .-subghz_protocol_alutech_at_4n_gen_data
	.section	.text.subghz_protocol_alutech_at_4n_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_alutech_at_4n_remote_controller, %function
subghz_protocol_alutech_at_4n_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	mov	r4, r0
	mov	r9, r2
	ldrd	r0, [r0, #8]
	movs	r2, #64
	bl	subghz_protocol_blocks_reverse_key
	mov	r8, #0
	mov	r7, r0
	mov	r6, r1
	movs	r2, #8
	mov	r0, r5
	mov	r1, r8
	bl	subghz_protocol_blocks_reverse_key
	mov	r1, r6
	mov	r5, r0
	mov	r0, r7
	bl	subghz_protocol_alutech_at_4n_crc
	uxtb	r5, r5
	cmp	r0, r5
	beq	.L78
	strb	r8, [r4, #30]
	str	r8, [r4, #32]
	str	r8, [r4, #24]
.L79:
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L80
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L80:
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r0, #4
	b	subghz_custom_btn_set_max
.L78:
	mov	r2, r9
	mov	r1, r6
	mov	r0, r7
	bl	subghz_protocol_alutech_at_4n_decrypt
	lsrs	r6, r0, #8
	orr	r6, r6, r1, lsl #24
	mov	r5, r0
	uxtb	r0, r6
	bl	subghz_protocol_alutech_at_4n_decrypt_data_crc
	cmp	r0, r1, lsr #24
	bne	.L79
	strb	r5, [r4, #30]
	lsrs	r5, r5, #24
	uxth	r6, r6
	orr	r5, r5, r1, lsl #8
	str	r6, [r4, #32]
	str	r5, [r4, #24]
	b	.L79
	.size	subghz_protocol_alutech_at_4n_remote_controller, .-subghz_protocol_alutech_at_4n_remote_controller
	.section	.text.subghz_protocol_decoder_alutech_at_4n_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_alloc, %function
subghz_protocol_decoder_alutech_at_4n_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #104
	mov	r5, r0
	ldr	r0, .L86
	bl	subghz_block_decoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_alutech_at_4n_rainbow_table_file_name
	mov	r3, r0
	str	r0, [r4, #96]
	cbz	r0, .L81
	ldr	r2, .L86+4
	ldr	r1, .L86+8
	movs	r0, #4
	bl	furi_log_print_format
.L81:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L87:
	.align	2
.L86:
	.word	subghz_protocol_alutech_at_4n
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_decoder_alutech_at_4n_alloc, .-subghz_protocol_decoder_alutech_at_4n_alloc
	.section	.text.subghz_protocol_decoder_alutech_at_4n_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_feed, %function
subghz_protocol_decoder_alutech_at_4n_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	mov	r4, r0
	cmp	r3, #3
	bhi	.L88
	tbb	[pc, r3]
.L91:
	.byte	(.L94-.L91)/2
	.byte	(.L93-.L91)/2
	.byte	(.L92-.L91)/2
	.byte	(.L90-.L91)/2
	.p2align 1
.L94:
	cbz	r1, .L88
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #139
	bhi	.L88
	movs	r3, #1
	str	r3, [r4, #16]
	ldrh	r3, [r4, #92]
	adds	r3, r3, #1
.L135:
	strh	r3, [r4, #92]	@ movhi
	b	.L88
.L93:
	cbnz	r1, .L99
	cmp	r2, #400
	bcs	.L100
	rsb	r2, r2, #400
	cmp	r2, #139
	bls	.L101
.L102:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L135
.L100:
	sub	r3, r2, #400
	cmp	r3, #139
	bhi	.L99
.L101:
	movs	r3, #0
.L134:
	str	r3, [r4, #16]
	b	.L88
.L99:
	ldrh	r3, [r4, #92]
	cmp	r3, #9
	bls	.L102
	cmp	r2, #4000
	ite	cc
	rsbcc	r2, r2, #4000
	subcs	r2, r2, #4000
	cmp	r2, #1400
	bcs	.L102
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L88:
	pop	{r3, r4, r5, pc}
.L92:
	cmp	r1, #0
	beq	.L88
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L134
.L90:
	cmp	r1, #0
	bne	.L102
	cmp	r2, #940
	ldr	r3, [r4, #20]
	bcc	.L105
	cmp	r3, #400
	bcs	.L106
	rsb	r3, r3, #400
	cmp	r3, #139
	bhi	.L108
.L107:
	movs	r1, #1
.L132:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L108
.L106:
	sub	r2, r3, #400
	cmp	r2, #139
	bls	.L107
	cmp	r3, #1080
	bcc	.L132
.L108:
	movs	r3, #0
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #72
	bne	.L88
	ldrd	r1, r2, [r4, #56]
	ldrd	r5, r0, [r4, #48]
	cmp	r0, r2
	it	eq
	cmpeq	r5, r1
	beq	.L111
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #24]
	str	r3, [r4, #88]
	ldr	r3, [r4, #4]
	strd	r1, r2, [r4, #48]
	cbz	r3, .L111
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L111:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L135
.L105:
	cmp	r3, #400
	bcs	.L113
	rsb	r3, r3, #400
	cmp	r3, #139
	bhi	.L102
	cmp	r2, #800
	bcs	.L116
	rsb	r2, r2, #800
	cmp	r2, #280
	bcs	.L102
	b	.L116
.L113:
	sub	r1, r3, #400
	cmp	r1, #139
	bhi	.L115
	cmp	r2, #800
	bcs	.L116
	rsb	r1, r2, #800
	cmp	r1, #280
	bcs	.L117
.L116:
	movs	r1, #1
.L137:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #64
	bne	.L119
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #56]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
.L119:
	movs	r3, #2
	b	.L134
.L115:
	cmp	r3, #800
	bcs	.L120
.L117:
	rsb	r3, r3, #800
.L121:
	cmp	r3, #280
	bcs	.L102
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #139
	bhi	.L102
	movs	r1, #0
	b	.L137
.L120:
	sub	r3, r3, #800
	b	.L121
	.size	subghz_protocol_decoder_alutech_at_4n_feed, .-subghz_protocol_decoder_alutech_at_4n_feed
	.section	.rodata.subghz_protocol_decoder_alutech_at_4n_get_string.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"%s\015\012Key:0x%08lX%08lX\012CRC:%02X  %dbit\015\012"
	.ascii	"Sn:0x%08lX  Btn:0x%01X\015\012Cnt:%04lX\015\012\000"
	.section	.text.subghz_protocol_decoder_alutech_at_4n_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_get_string, %function
subghz_protocol_decoder_alutech_at_4n_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r2, [r0, #96]
	mov	r4, r0
	sub	sp, sp, #24
	mov	r5, r1
	adds	r0, r0, #40
	ldrb	r1, [r0, #48]	@ zero_extendqisi2
	bl	subghz_protocol_alutech_at_4n_remote_controller
	ldr	r3, .L139
	ldr	r1, [r4, #72]
	ldr	r0, [r4, #48]
	str	r1, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	mov	r6, #264
	strh	r6, [r3, #14]	@ movhi
	strd	r2, r1, [sp, #16]
	ldr	r3, [r4, #64]
	str	r3, [sp, #12]
	ldrh	r3, [r4, #68]
	str	r3, [sp, #8]
	ldrb	r3, [r4, #88]	@ zero_extendqisi2
	ldr	r1, .L139+4
	strd	r0, r3, [sp]
	mov	r0, r5
	ldr	r3, [r4, #52]
	ldr	r2, [r4, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L140:
	.align	2
.L139:
	.word	subghz_block_generic_global
	.word	.LC5
	.size	subghz_protocol_decoder_alutech_at_4n_get_string, .-subghz_protocol_decoder_alutech_at_4n_get_string
	.section	.rodata.subghz_protocol_decoder_alutech_at_4n_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Missing CRC\000"
	.section	.text.subghz_protocol_decoder_alutech_at_4n_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_deserialize, %function
subghz_protocol_decoder_alutech_at_4n_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #72
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L141
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L143
	ldr	r2, .L147
.L146:
	ldr	r1, .L147+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L141:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L143:
	ldr	r1, .L147+8
	movs	r3, #1
	add	r2, r6, #88
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbnz	r0, .L145
	ldr	r2, .L147+12
	b	.L146
.L145:
	ldr	r1, .L147+16
	mov	r0, r5
	bl	subghz_block_read_counter_mode
	b	.L141
.L148:
	.align	2
.L147:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC6
	.word	alutech_at4n_counter_mode
	.size	subghz_protocol_decoder_alutech_at_4n_deserialize, .-subghz_protocol_decoder_alutech_at_4n_deserialize
	.section	.rodata.subghz_protocol_encoder_alutech_at_4n_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Deserialize error\000"
@ Furi log format
.LC8:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC9:
	.ascii	"Key\000"
	.section	.text.subghz_protocol_encoder_alutech_at_4n_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_alutech_at_4n_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_alutech_at_4n_deserialize, %function
subghz_protocol_encoder_alutech_at_4n_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r8, r0, #24
	mov	r4, r0
	mov	r0, r8
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	mov	r6, r0
	cbz	r0, .L150
	ldr	r2, .L211
.L207:
	ldr	r1, .L211+4
	movs	r0, #2
	bl	furi_log_print_format
.L151:
	mov	r6, #-1
.L149:
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L150:
	add	r7, r4, #76
	ldr	r1, .L211+8
	movs	r3, #1
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbnz	r0, .L152
	ldr	r2, .L211+12
	b	.L207
.L152:
	mov	r1, r5
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	ldr	r1, .L211+16
	mov	r0, r5
	bl	subghz_block_read_counter_mode
	cmp	r0, #0
	beq	.L151
	ldr	r2, [r4, #72]
	ldrb	r1, [r4, #76]	@ zero_extendqisi2
	mov	r0, r8
	bl	subghz_protocol_alutech_at_4n_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #15]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L155
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L155:
	bl	subghz_custom_btn_get
	mov	r8, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cmp	r8, #0
	beq	.L156
	add	r8, r8, #-1
	cmp	r8, #3
	bhi	.L156
	tbb	[pc, r8]
.L158:
	.byte	(.L161-.L158)/2
	.byte	(.L160-.L158)/2
	.byte	(.L159-.L158)/2
	.byte	(.L157-.L158)/2
	.p2align 1
.L161:
	cmp	r0, #34
	beq	.L174
	bhi	.L162
	cmp	r0, #17
.L208:
	it	eq
	moveq	r3, #34
	b	.L156
.L162:
	cmp	r0, #68
	beq	.L174
	cmp	r0, #255
	beq	.L174
	cmp	r0, #51
	it	eq
	moveq	r3, #17
.L156:
	add	r0, sp, #15
	strb	r3, [sp, #15]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L166
	ldr	r3, .L211+20
	ldr	r1, .L211+4
	movs	r2, #1
	strb	r2, [r3]
	movs	r0, #5
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	ldr	r2, .L211+24
	bl	furi_log_print_format
.L166:
	ldrb	r1, [sp, #15]	@ zero_extendqisi2
	mov	r0, r4
	bl	subghz_protocol_alutech_at_4n_gen_data
	cbz	r0, .L167
	mov	r2, #400
	movs	r1, #12
	ldr	r0, [r4, #20]
	bl	subghz_block_upload_pairs
	ldr	r3, [r0, #-4]
	ubfx	r1, r3, #0, #30
	add	r1, r1, #3600
	bfi	r3, r1, #0, #30
	str	r3, [r0, #-4]
	mov	r8, #1
	movs	r3, #64
	strd	r3, r8, [sp]
	ldr	r1, .L211+28
	ldrd	r2, [r4, #32]
	bl	subghz_block_upload_bits
	movs	r3, #8
	str	r3, [sp]
	str	r8, [sp, #4]
	ldr	r2, [r4, #76]
	ldr	r1, .L211+28
	movs	r3, #0
	bl	subghz_block_upload_bits
	ldr	r3, [r0, #-4]
	ubfx	r2, r3, #0, #30
	add	r2, r2, #16000
	bfi	r3, r2, #0, #30
	str	r3, [r0, #-4]
	ldr	r3, [r4, #20]
	subs	r0, r0, r3
	asrs	r0, r0, #2
	str	r0, [r4, #16]
.L167:
	mov	r0, r5
	bl	subghz_block_rewind
	cmp	r0, #0
	beq	.L151
	ldrd	r2, [r4, #32]
	ldr	r1, .L211+32
	mov	r0, r5
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L151
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L169
	ldr	r2, .L211+36
	b	.L207
.L160:
	cmp	r0, #68
	beq	.L188
	bhi	.L163
	cmp	r0, #34
	beq	.L178
	cmp	r0, #51
	beq	.L178
	cmp	r0, #17
.L210:
	it	eq
	moveq	r3, #68
	b	.L156
.L163:
	cmp	r0, #255
	b	.L210
.L159:
	cmp	r0, #51
	beq	.L186
	bhi	.L164
	cmp	r0, #17
	beq	.L184
	cmp	r0, #34
.L209:
	it	eq
	moveq	r3, #51
	b	.L156
.L164:
	cmp	r0, #68
	beq	.L184
	cmp	r0, #255
	b	.L209
.L157:
	cmp	r0, #68
	beq	.L186
	bhi	.L165
	cmp	r0, #34
	beq	.L188
	cmp	r0, #51
	beq	.L188
	cmp	r0, #17
	it	eq
	moveq	r3, #255
	b	.L156
.L165:
	cmp	r0, #255
	b	.L208
.L174:
	movs	r3, #17
	b	.L156
.L178:
	movs	r3, #68
	b	.L156
.L184:
	movs	r3, #51
	b	.L156
.L186:
	movs	r3, #34
	b	.L156
.L188:
	movs	r3, #255
	b	.L156
.L169:
	ldr	r1, .L211+8
	movs	r3, #1
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_update_uint32
	cbnz	r0, .L170
	ldr	r2, .L211+40
	b	.L207
.L170:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L149
.L212:
	.align	2
.L211:
	.word	.LC7
	.word	.LC1
	.word	.LC3
	.word	.LC6
	.word	alutech_at4n_counter_mode
	.word	bypass
	.word	.LC8
	.word	subghz_protocol_alutech_at_4n_bits
	.word	.LC9
	.word	.LC2
	.word	.LC4
	.size	subghz_protocol_encoder_alutech_at_4n_deserialize, .-subghz_protocol_encoder_alutech_at_4n_deserialize
	.section	.rodata.subghz_protocol_alutech_at_4n_create_data.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Serialize error\000"
	.section	.text.subghz_protocol_alutech_at_4n_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_alutech_at_4n_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_alutech_at_4n_create_data, %function
subghz_protocol_alutech_at_4n_create_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	str	r2, [r0, #48]
	ldrh	r2, [sp, #16]
	str	r2, [r0, #56]
	movs	r2, #72
	mov	r5, r1
	strh	r2, [r0, #52]	@ movhi
	mov	r1, r3
	mov	r4, r0
	bl	subghz_protocol_alutech_at_4n_gen_data
	cbnz	r0, .L214
.L219:
	movs	r0, #1
.L215:
	pop	{r3, r4, r5, pc}
.L214:
	ldr	r2, [sp, #20]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	cbz	r0, .L216
	ldr	r2, .L221
.L220:
	ldr	r1, .L221+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r0, #0
	b	.L215
.L216:
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L218
	ldr	r2, .L221+8
	b	.L220
.L218:
	ldr	r1, .L221+12
	movs	r3, #1
	add	r2, r4, #76
	mov	r0, r5
	bl	flipper_format_insert_or_update_uint32
	cmp	r0, #0
	bne	.L219
	ldr	r2, .L221+16
	b	.L220
.L222:
	.align	2
.L221:
	.word	.LC10
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_alutech_at_4n_create_data, .-subghz_protocol_alutech_at_4n_create_data
	.section	.rodata.subghz_protocol_alutech_at_4n_bits,"a"
	.align	1
	.type	subghz_protocol_alutech_at_4n_bits, %object
	.size	subghz_protocol_alutech_at_4n_bits, 10
subghz_protocol_alutech_at_4n_bits:
	.short	800
	.short	400
	.short	400
	.short	800
	.byte	1
	.space	1
	.global	subghz_protocol_alutech_at_4n
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"Alutech AT-4N\000"
	.section	.rodata.subghz_protocol_alutech_at_4n,"a"
	.align	2
	.type	subghz_protocol_alutech_at_4n, %object
	.size	subghz_protocol_alutech_at_4n, 20
subghz_protocol_alutech_at_4n:
	.word	.LC11
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_alutech_at_4n_encoder
	.word	subghz_protocol_alutech_at_4n_decoder
	.space	4
	.global	subghz_protocol_alutech_at_4n_encoder
	.section	.rodata.subghz_protocol_alutech_at_4n_encoder,"a"
	.align	2
	.type	subghz_protocol_alutech_at_4n_encoder, %object
	.size	subghz_protocol_alutech_at_4n_encoder, 20
subghz_protocol_alutech_at_4n_encoder:
	.word	subghz_protocol_encoder_alutech_at_4n_alloc
	.word	subghz_protocol_encoder_alutech_at_4n_free
	.word	subghz_protocol_encoder_alutech_at_4n_deserialize
	.word	subghz_protocol_encoder_alutech_at_4n_stop
	.word	subghz_protocol_encoder_alutech_at_4n_yield
	.global	subghz_protocol_alutech_at_4n_decoder
	.section	.rodata.subghz_protocol_alutech_at_4n_decoder,"a"
	.align	2
	.type	subghz_protocol_alutech_at_4n_decoder, %object
	.size	subghz_protocol_alutech_at_4n_decoder, 40
subghz_protocol_alutech_at_4n_decoder:
	.word	subghz_protocol_decoder_alutech_at_4n_alloc
	.word	subghz_protocol_decoder_alutech_at_4n_free
	.word	subghz_protocol_decoder_alutech_at_4n_feed
	.word	subghz_protocol_decoder_alutech_at_4n_reset
	.word	0
	.word	subghz_protocol_decoder_alutech_at_4n_get_string
	.word	subghz_protocol_decoder_alutech_at_4n_serialize
	.word	subghz_protocol_decoder_alutech_at_4n_deserialize
	.word	subghz_protocol_decoder_alutech_at_4n_get_hash_data
	.word	0
	.section	.bss.alutech_at4n_counter_mode,"aw",%nobits
	.type	alutech_at4n_counter_mode, %object
	.size	alutech_at4n_counter_mode, 1
alutech_at4n_counter_mode:
	.space	1
	.section	.bss.bypass,"aw",%nobits
	.type	bypass, %object
	.size	bypass, 1
bypass:
	.space	1
