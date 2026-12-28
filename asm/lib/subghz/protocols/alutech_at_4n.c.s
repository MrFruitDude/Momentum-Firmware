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
	.section	.text.subghz_protocol_encoder_alutech_at_4n_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_alutech_at_4n_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_alutech_at_4n_stop, %function
subghz_protocol_encoder_alutech_at_4n_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_alutech_at_4n_stop, .-subghz_protocol_encoder_alutech_at_4n_stop
	.section	.text.subghz_protocol_encoder_alutech_at_4n_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_alutech_at_4n_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_alutech_at_4n_yield, %function
subghz_protocol_encoder_alutech_at_4n_yield:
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
	.size	subghz_protocol_encoder_alutech_at_4n_yield, .-subghz_protocol_encoder_alutech_at_4n_yield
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
	.section	.text.subghz_protocol_decoder_alutech_at_4n_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_reset, %function
subghz_protocol_decoder_alutech_at_4n_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_alutech_at_4n_reset, .-subghz_protocol_decoder_alutech_at_4n_reset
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
.LC0:
	.ascii	"Alutech AT-4N\000"
.LC1:
	.ascii	"Loading rainbow table from %s\000"
.LC2:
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
	mov	r5, r0
	movs	r0, #80
	bl	malloc
	ldr	r3, .L33
	str	r3, [r0]
	ldr	r3, .L33+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	mov	r3, #512
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #2048
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r5
	bl	subghz_environment_get_alutech_at_4n_rainbow_table_file_name
	mov	r3, r0
	str	r0, [r4, #72]
	cbz	r0, .L28
	ldr	r2, .L33+8
	ldr	r1, .L33+12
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
	.word	.LC2
	.size	subghz_protocol_encoder_alutech_at_4n_alloc, .-subghz_protocol_encoder_alutech_at_4n_alloc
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
	mov	r5, r0
	movs	r0, #104
	bl	malloc
	ldr	r3, .L40
	str	r3, [r0]
	ldr	r3, .L40+4
	str	r3, [r0, #40]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_alutech_at_4n_rainbow_table_file_name
	mov	r3, r0
	str	r0, [r4, #96]
	cbz	r0, .L35
	ldr	r2, .L40+8
	ldr	r1, .L40+12
	movs	r0, #4
	bl	furi_log_print_format
.L35:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L41:
	.align	2
.L40:
	.word	subghz_protocol_alutech_at_4n
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_decoder_alutech_at_4n_alloc, .-subghz_protocol_decoder_alutech_at_4n_alloc
	.section	.text.subghz_protocol_encoder_alutech_at_4n_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_alutech_at_4n_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_alutech_at_4n_free, %function
subghz_protocol_encoder_alutech_at_4n_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_alutech_at_4n_free, .-subghz_protocol_encoder_alutech_at_4n_free
	.section	.text.subghz_protocol_decoder_alutech_at_4n_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_free, %function
subghz_protocol_decoder_alutech_at_4n_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_alutech_at_4n_free, .-subghz_protocol_decoder_alutech_at_4n_free
	.section	.rodata.subghz_protocol_decoder_alutech_at_4n_serialize.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Rewind error\000"
.LC4:
	.ascii	"CRC\000"
.LC5:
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
	cbnz	r0, .L45
	ldr	r2, .L49
.L48:
	ldr	r1, .L49+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L44:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L45:
	cmp	r4, #0
	bne	.L44
	ldr	r1, .L49+8
	movs	r3, #1
	add	r2, r6, #88
	mov	r0, r5
	bl	flipper_format_insert_or_update_uint32
	cmp	r0, #0
	bne	.L44
	ldr	r2, .L49+12
	b	.L48
.L50:
	.align	2
.L49:
	.word	.LC3
	.word	.LC2
	.word	.LC4
	.word	.LC5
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
	cbnz	r2, .L52
.L54:
	mov	r0, #-1
	mov	r1, r0
.L51:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L52:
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
	beq	.L54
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
.L55:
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
	bne	.L55
	rev	r0, r4
	rev	r1, r5
	b	.L51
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
	mov	r4, r0
	sub	sp, sp, #44
	movs	r2, #64
	mov	r7, r1
	ldrd	r0, [r0, #32]
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [r4, #72]
	bl	subghz_protocol_alutech_at_4n_decrypt
	lsrs	r5, r0, #8
	orr	r5, r5, r1, lsl #24
	mov	r6, r0
	uxtb	r0, r5
	bl	subghz_protocol_alutech_at_4n_decrypt_data_crc
	cmp	r0, r1, lsr #24
	bne	.L61
	strb	r6, [r4, #54]
	lsrs	r6, r6, #24
	uxth	r5, r5
	orr	r6, r6, r1, lsl #8
	str	r5, [r4, #56]
	str	r6, [r4, #48]
.L61:
	ldr	r3, .L100
	ldr	r5, .L100+4
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	cbz	r3, .L62
	movs	r3, #1
	strb	r3, [r5]
.L62:
	ldr	r3, .L100+8
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbz	r2, .L63
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L64
.L63:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L100+12
	cmp	r0, r3
	bne	.L65
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L66
.L65:
	movs	r3, #0
	add	r0, r4, #56
	strb	r3, [r5]
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L67
	ldr	r5, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r5
	cmp	r0, #65536
	bcc	.L68
.L69:
	movs	r3, #0
.L94:
	str	r3, [r4, #56]
	b	.L67
.L68:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L94
.L66:
	ldr	r3, [r4, #56]
.L99:
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L69
	cbz	r3, .L72
	movw	r1, #65534
	cmp	r3, r1
	beq	.L72
	movw	r3, #65534
	b	.L94
.L64:
	cmp	r2, #1
	ldr	r3, [r4, #56]
	beq	.L99
	cmp	r3, #4
	bhi	.L69
	adds	r3, r3, #1
	b	.L94
.L72:
	str	r2, [r4, #56]
.L67:
	ldr	r5, [r4, #56]
	uxtb	r0, r5
	bl	subghz_protocol_alutech_at_4n_decrypt_data_crc
	ldr	r3, [r4, #48]
	ldr	r8, [r4, #72]
	lsls	r5, r5, #8
	orr	r5, r5, r3, lsl #24
	orrs	r5, r5, r7
	lsls	r7, r0, #24
	movs	r6, #0
	orr	r7, r7, r3, lsr #8
	cmp	r8, #0
	bne	.L74
.L76:
	mov	r5, #-1
	mov	r6, r5
.L75:
	mov	r1, r6
	mov	r0, r5
	bl	subghz_protocol_alutech_at_4n_crc
	movs	r2, #64
	mov	r7, r0
	mov	r1, r6
	mov	r0, r5
	bl	subghz_protocol_blocks_reverse_key
	movs	r2, #8
	strd	r0, [r4, #32]
	mov	r0, r7
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	str	r0, [r4, #76]
	movs	r0, #1
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L74:
	movs	r2, #28
	mov	r1, r6
	add	r0, sp, #12
	str	r6, [sp, #8]
	bl	memset
	movs	r3, #32
	add	r2, sp, #8
	mov	r1, r6
	mov	r0, r8
	bl	subghz_keystore_raw_get_data
	cmp	r0, #0
	beq	.L76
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
	mov	r1, r6
	mov	r8, r0
	add	r0, sp, #8
	bl	subghz_protocol_alutech_at_4n_get_magic_data_from_buffer
	ldr	r3, [sp, #4]
	rev	r5, r5
	rev	r7, r7
.L77:
	add	r6, r6, r3
	add	r1, r10, r7, lsr #5
	add	r2, fp, r7, lsl #4
	eors	r2, r2, r1
	adds	r1, r6, r7
	eors	r2, r2, r1
	add	r5, r5, r2
	add	r1, r8, r5, lsr #5
	add	r2, r9, r5, lsl #4
	eors	r2, r2, r1
	adds	r1, r6, r5
	eors	r2, r2, r1
	cmp	r0, r6
	add	r7, r7, r2
	bne	.L77
	rev	r5, r5
	rev	r6, r7
	b	.L75
.L101:
	.align	2
.L100:
	.word	subghz_block_generic_global
	.word	bypass
	.word	alutech_at4n_counter_mode
	.word	-2147483647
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
	beq	.L103
	strb	r8, [r4, #30]
	str	r8, [r4, #32]
	str	r8, [r4, #24]
.L104:
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L105
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L105:
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r0, #4
	b	subghz_custom_btn_set_max
.L103:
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
	bne	.L104
	strb	r5, [r4, #30]
	lsrs	r5, r5, #24
	uxth	r6, r6
	orr	r5, r5, r1, lsl #8
	str	r6, [r4, #32]
	str	r5, [r4, #24]
	b	.L104
	.size	subghz_protocol_alutech_at_4n_remote_controller, .-subghz_protocol_alutech_at_4n_remote_controller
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
	bhi	.L106
	tbb	[pc, r3]
.L109:
	.byte	(.L112-.L109)/2
	.byte	(.L111-.L109)/2
	.byte	(.L110-.L109)/2
	.byte	(.L108-.L109)/2
	.p2align 1
.L112:
	cbz	r1, .L106
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #139
	bhi	.L106
	movs	r3, #1
	str	r3, [r4, #16]
	ldrh	r3, [r4, #92]
	adds	r3, r3, #1
.L153:
	strh	r3, [r4, #92]	@ movhi
	b	.L106
.L111:
	cbnz	r1, .L117
	cmp	r2, #400
	bcs	.L118
	rsb	r2, r2, #400
	cmp	r2, #139
	bls	.L119
.L120:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L153
.L118:
	sub	r3, r2, #400
	cmp	r3, #139
	bhi	.L117
.L119:
	movs	r3, #0
.L152:
	str	r3, [r4, #16]
	b	.L106
.L117:
	ldrh	r3, [r4, #92]
	cmp	r3, #9
	bls	.L120
	cmp	r2, #4000
	ite	cc
	rsbcc	r2, r2, #4000
	subcs	r2, r2, #4000
	cmp	r2, #1400
	bcs	.L120
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L106:
	pop	{r3, r4, r5, pc}
.L110:
	cmp	r1, #0
	beq	.L106
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L152
.L108:
	cmp	r1, #0
	bne	.L120
	cmp	r2, #940
	ldr	r3, [r4, #20]
	bcc	.L123
	cmp	r3, #400
	bcs	.L124
	rsb	r3, r3, #400
	cmp	r3, #139
	bhi	.L126
.L125:
	movs	r1, #1
.L150:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L126
.L124:
	sub	r2, r3, #400
	cmp	r2, #139
	bls	.L125
	cmp	r3, #1080
	bcc	.L150
.L126:
	movs	r3, #0
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #72
	bne	.L106
	ldrd	r1, r2, [r4, #56]
	ldrd	r5, r0, [r4, #48]
	cmp	r0, r2
	it	eq
	cmpeq	r5, r1
	beq	.L129
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #24]
	str	r3, [r4, #88]
	ldr	r3, [r4, #4]
	strd	r1, r2, [r4, #48]
	cbz	r3, .L129
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L129:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L153
.L123:
	cmp	r3, #400
	bcs	.L131
	rsb	r3, r3, #400
	cmp	r3, #139
	bhi	.L120
	cmp	r2, #800
	bcs	.L134
	rsb	r2, r2, #800
	cmp	r2, #280
	bcs	.L120
	b	.L134
.L131:
	sub	r1, r3, #400
	cmp	r1, #139
	bhi	.L133
	cmp	r2, #800
	bcs	.L134
	rsb	r1, r2, #800
	cmp	r1, #280
	bcs	.L135
.L134:
	movs	r1, #1
.L155:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #64
	bne	.L137
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #56]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
.L137:
	movs	r3, #2
	b	.L152
.L133:
	cmp	r3, #800
	bcs	.L138
.L135:
	rsb	r3, r3, #800
.L139:
	cmp	r3, #280
	bcs	.L120
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #139
	bhi	.L120
	movs	r1, #0
	b	.L155
.L138:
	sub	r3, r3, #800
	b	.L139
	.size	subghz_protocol_decoder_alutech_at_4n_feed, .-subghz_protocol_decoder_alutech_at_4n_feed
	.section	.rodata.subghz_protocol_decoder_alutech_at_4n_deserialize.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Missing CRC\000"
.LC7:
	.ascii	"CounterMode\000"
	.section	.text.subghz_protocol_decoder_alutech_at_4n_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_alutech_at_4n_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_alutech_at_4n_deserialize, %function
subghz_protocol_decoder_alutech_at_4n_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #72
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L156
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L158
	ldr	r2, .L166
.L165:
	ldr	r1, .L166+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L156:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L158:
	ldr	r1, .L166+8
	movs	r3, #1
	add	r2, r6, #88
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbnz	r0, .L160
	ldr	r2, .L166+12
	b	.L165
.L160:
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L161
	ldr	r2, .L166
	ldr	r1, .L166+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L156
.L161:
	ldr	r1, .L166+16
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L164
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
.L162:
	ldr	r2, .L166+20
	strb	r3, [r2]
	b	.L156
.L164:
	mov	r3, r4
	b	.L162
.L167:
	.align	2
.L166:
	.word	.LC3
	.word	.LC2
	.word	.LC4
	.word	.LC6
	.word	.LC7
	.word	alutech_at4n_counter_mode
	.size	subghz_protocol_decoder_alutech_at_4n_deserialize, .-subghz_protocol_decoder_alutech_at_4n_deserialize
	.section	.rodata.subghz_protocol_decoder_alutech_at_4n_get_string.str1.1,"aMS",%progbits,1
.LC8:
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
	ldr	r3, .L169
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
	ldr	r1, .L169+4
	strd	r0, r3, [sp]
	mov	r0, r5
	ldr	r3, [r4, #52]
	ldr	r2, [r4, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L170:
	.align	2
.L169:
	.word	subghz_block_generic_global
	.word	.LC8
	.size	subghz_protocol_decoder_alutech_at_4n_get_string, .-subghz_protocol_decoder_alutech_at_4n_get_string
	.section	.rodata.subghz_protocol_encoder_alutech_at_4n_deserialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Deserialize error\000"
.LC10:
	.ascii	"Repeat\000"
.LC11:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC12:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC13:
	.ascii	"Key\000"
.LC14:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_alutech_at_4n_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_alutech_at_4n_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_alutech_at_4n_deserialize, %function
subghz_protocol_encoder_alutech_at_4n_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	add	r8, r0, #24
	mov	r4, r0
	mov	r0, r8
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	mov	r6, r0
	cbz	r0, .L172
	ldr	r2, .L248
.L247:
	ldr	r1, .L248+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r6, #-1
.L171:
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L172:
	add	r7, r4, #76
	ldr	r1, .L248+8
	movs	r3, #1
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbnz	r0, .L174
	ldr	r2, .L248+12
	b	.L247
.L174:
	ldr	r1, .L248+16
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L175
.L196:
	ldr	r2, .L248+20
	b	.L247
.L175:
	ldr	r1, .L248+24
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L201
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
.L176:
	ldr	r2, .L248+28
	ldrb	r1, [r4, #76]	@ zero_extendqisi2
	strb	r3, [r2]
	mov	r0, r8
	ldr	r2, [r4, #72]
	bl	subghz_protocol_alutech_at_4n_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #8]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L177
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L177:
	bl	subghz_custom_btn_get
	mov	r8, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cmp	r8, #0
	beq	.L178
	add	r8, r8, #-1
	cmp	r8, #3
	bhi	.L178
	tbb	[pc, r8]
.L180:
	.byte	(.L183-.L180)/2
	.byte	(.L182-.L180)/2
	.byte	(.L181-.L180)/2
	.byte	(.L179-.L180)/2
	.p2align 1
.L201:
	mov	r3, r6
	b	.L176
.L183:
	cmp	r0, #34
	beq	.L205
	bhi	.L184
	cmp	r0, #17
.L245:
	it	eq
	moveq	r3, #34
	b	.L178
.L184:
	cmp	r0, #68
	beq	.L205
	cmp	r0, #255
	beq	.L205
	cmp	r0, #51
	it	eq
	moveq	r3, #17
.L178:
	add	r0, sp, #8
	strb	r3, [sp, #8]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L188
	ldr	r3, .L248+32
	ldr	r1, .L248+4
	movs	r2, #1
	strb	r2, [r3]
	movs	r0, #5
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	ldr	r2, .L248+36
	bl	furi_log_print_format
.L188:
	ldrb	r1, [sp, #8]	@ zero_extendqisi2
	mov	r0, r4
	bl	subghz_protocol_alutech_at_4n_gen_data
	cmp	r0, #0
	beq	.L189
	ldr	r3, [r4, #20]
	ldr	ip, .L248+60
	ldr	r0, .L248+40
	mov	r2, r3
	add	r1, r3, #96
.L190:
	strd	ip, r0, [r2]
	adds	r2, r2, #8
	cmp	r1, r2
	bne	.L190
	ldr	r2, [r3, #92]
	ubfx	r0, r2, #0, #30
	add	r0, r0, #3600
	ldrd	r9, lr, [r4, #32]
	bfi	r2, r0, #0, #30
	str	r2, [r3, #92]
	movs	r2, #63
.L192:
	rsb	r10, r2, #32
	sub	ip, r2, #32
	lsr	r0, r9, r2
	lsl	r10, lr, r10
	lsr	ip, lr, ip
	orr	r0, r0, r10
	orr	r0, r0, ip
	lsls	r0, r0, #31
	add	r8, r1, #4
	ittee	pl
	movpl	ip, #800
	movpl	r0, #400
	movmi	ip, #400
	movmi	r0, #800
	orr	ip, ip, #-2147483648
	orr	r0, r0, #1073741824
	subs	r2, r2, #1
	str	ip, [r1], #8
	str	r0, [r8]
	bcs	.L192
	ldr	lr, [r4, #76]
	add	r1, r3, #608
	movs	r2, #7
.L194:
	lsr	r0, lr, r2
	and	r0, r0, #1
	cmp	r0, #0
	itete	ne
	movne	r0, #800
	moveq	r0, #400
	movne	ip, #400
	moveq	ip, #800
	orr	r0, r0, #1073741824
	subs	r2, r2, #1
	str	r0, [r1, #4]
	orr	ip, ip, #-2147483648
	adds	r0, r2, #1
	str	ip, [r1]
	add	r1, r1, #8
	bne	.L194
	ldr	r2, [r3, #668]
	ubfx	r1, r2, #0, #30
	add	r1, r1, #16000
	bfi	r2, r1, #0, #30
	str	r2, [r3, #668]
	ldr	r3, [r4, #16]
	cmp	r3, #167
	bhi	.L195
	ldr	r2, .L248+44
	ldr	r1, .L248+4
	movs	r0, #2
	bl	furi_log_print_format
.L189:
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L196
	movs	r3, #0
	strd	r3, r3, [sp, #8]
	ldrd	r8, lr, [r4, #32]
	add	ip, sp, #16
.L197:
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
	bne	.L197
	movs	r3, #8
	ldr	r1, .L248+48
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L198
	ldr	r2, .L248+52
	b	.L247
.L182:
	cmp	r0, #68
	beq	.L219
	bhi	.L185
	cmp	r0, #34
	beq	.L209
	cmp	r0, #51
	beq	.L209
	cmp	r0, #17
.L246:
	it	eq
	moveq	r3, #68
	b	.L178
.L185:
	cmp	r0, #255
	b	.L246
.L181:
	cmp	r0, #51
	beq	.L217
	bhi	.L186
	cmp	r0, #17
	beq	.L215
	cmp	r0, #34
.L244:
	it	eq
	moveq	r3, #51
	b	.L178
.L186:
	cmp	r0, #68
	beq	.L215
	cmp	r0, #255
	b	.L244
.L179:
	cmp	r0, #68
	beq	.L217
	bhi	.L187
	cmp	r0, #34
	beq	.L219
	cmp	r0, #51
	beq	.L219
	cmp	r0, #17
	it	eq
	moveq	r3, #255
	b	.L178
.L187:
	cmp	r0, #255
	b	.L245
.L205:
	movs	r3, #17
	b	.L178
.L209:
	movs	r3, #68
	b	.L178
.L215:
	movs	r3, #51
	b	.L178
.L217:
	movs	r3, #34
	b	.L178
.L219:
	movs	r3, #255
	b	.L178
.L195:
	movs	r3, #168
	str	r3, [r4, #16]
	b	.L189
.L198:
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L196
	ldr	r1, .L248+8
	movs	r3, #1
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_update_uint32
	cbnz	r0, .L199
	ldr	r2, .L248+56
	b	.L247
.L199:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L171
.L249:
	.align	2
.L248:
	.word	.LC9
	.word	.LC2
	.word	.LC4
	.word	.LC6
	.word	.LC10
	.word	.LC3
	.word	.LC7
	.word	alutech_at4n_counter_mode
	.word	bypass
	.word	.LC11
	.word	1073742224
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC5
	.word	-2147483248
	.size	subghz_protocol_encoder_alutech_at_4n_deserialize, .-subghz_protocol_encoder_alutech_at_4n_deserialize
	.section	.rodata.subghz_protocol_alutech_at_4n_create_data.str1.1,"aMS",%progbits,1
.LC15:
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
	cbnz	r0, .L251
.L256:
	movs	r0, #1
.L252:
	pop	{r3, r4, r5, pc}
.L251:
	ldr	r2, [sp, #20]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	cbz	r0, .L253
	ldr	r2, .L258
.L257:
	ldr	r1, .L258+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r0, #0
	b	.L252
.L253:
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L255
	ldr	r2, .L258+8
	b	.L257
.L255:
	ldr	r1, .L258+12
	movs	r3, #1
	add	r2, r4, #76
	mov	r0, r5
	bl	flipper_format_insert_or_update_uint32
	cmp	r0, #0
	bne	.L256
	ldr	r2, .L258+16
	b	.L257
.L259:
	.align	2
.L258:
	.word	.LC15
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	subghz_protocol_alutech_at_4n_create_data, .-subghz_protocol_alutech_at_4n_create_data
	.global	subghz_protocol_alutech_at_4n
	.section	.rodata.subghz_protocol_alutech_at_4n,"a"
	.align	2
	.type	subghz_protocol_alutech_at_4n, %object
	.size	subghz_protocol_alutech_at_4n, 20
subghz_protocol_alutech_at_4n:
	.word	.LC0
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
