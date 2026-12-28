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
	.section	.text.subghz_protocol_encoder_jarolift_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_jarolift_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_jarolift_stop, %function
subghz_protocol_encoder_jarolift_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_jarolift_stop, .-subghz_protocol_encoder_jarolift_stop
	.section	.text.subghz_protocol_encoder_jarolift_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_jarolift_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_jarolift_yield, %function
subghz_protocol_encoder_jarolift_yield:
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
	.size	subghz_protocol_encoder_jarolift_yield, .-subghz_protocol_encoder_jarolift_yield
	.section	.text.subghz_protocol_decoder_jarolift_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_reset, %function
subghz_protocol_decoder_jarolift_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_jarolift_reset, .-subghz_protocol_decoder_jarolift_reset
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
	.section	.rodata.subghz_protocol_encoder_jarolift_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Jarolift\000"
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
	mov	r5, r0
	movs	r0, #80
	bl	malloc
	ldr	r3, .L16
	str	r3, [r0]
	ldr	r3, .L16+4
	str	r3, [r0, #24]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	movs	r3, #3
	str	r3, [r4, #8]
	mov	r3, #256
	str	r0, [r4, #72]
	str	r3, [r4, #16]
	mov	r0, #1024
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L17:
	.align	2
.L16:
	.word	subghz_protocol_jarolift
	.word	.LC0
	.size	subghz_protocol_encoder_jarolift_alloc, .-subghz_protocol_encoder_jarolift_alloc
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
	mov	r5, r0
	movs	r0, #96
	bl	malloc
	ldr	r3, .L19
	str	r3, [r0]
	ldr	r3, .L19+4
	str	r3, [r0, #40]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	str	r0, [r4, #92]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L20:
	.align	2
.L19:
	.word	subghz_protocol_jarolift
	.word	.LC0
	.size	subghz_protocol_decoder_jarolift_alloc, .-subghz_protocol_decoder_jarolift_alloc
	.section	.text.subghz_protocol_encoder_jarolift_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_jarolift_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_jarolift_free, %function
subghz_protocol_encoder_jarolift_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_jarolift_free, .-subghz_protocol_encoder_jarolift_free
	.section	.text.subghz_protocol_decoder_jarolift_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_free, %function
subghz_protocol_decoder_jarolift_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_jarolift_free, .-subghz_protocol_decoder_jarolift_free
	.section	.rodata.subghz_protocol_decoder_jarolift_serialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Rewind error\000"
.LC2:
	.ascii	"SubGhzProtocolJarolift\000"
.LC3:
	.ascii	"Data\000"
.LC4:
	.ascii	"Unable to add Data\000"
	.section	.text.subghz_protocol_decoder_jarolift_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_serialize, %function
subghz_protocol_decoder_jarolift_serialize:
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
.L24:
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
	bne	.L24
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L25
	ldr	r2, .L30
.L29:
	ldr	r1, .L30+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L23:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L25:
	cmp	r4, #0
	bne	.L23
	ldr	r1, .L30+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_insert_or_update_hex
	cmp	r0, #0
	bne	.L23
	ldr	r2, .L30+12
	b	.L29
.L31:
	.align	2
.L30:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_decoder_jarolift_serialize, .-subghz_protocol_decoder_jarolift_serialize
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
.L33:
	cmp	r2, lr
	beq	.L34
	ldr	r3, [r0, #8]
	mla	r3, ip, r2, r3
	adds	r2, r2, #1
	ldrh	r1, [r3, #16]
	cmp	r1, #11
	bne	.L33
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
	cbnz	r3, .L34
	lsrs	r3, r0, #24
	lsrs	r5, r5, #8
	lsrs	r6, r6, #28
	orr	r5, r5, r3, lsl #8
	uxth	r0, r0
	strb	r6, [r4, #30]
	str	r5, [r4, #40]
	str	r0, [r4, #32]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L36
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L36:
	pop	{r4, r5, r6, r7, r8, lr}
	movs	r0, #3
	b	subghz_custom_btn_set_max
.L34:
	movs	r3, #0
	strb	r3, [r4, #30]
	str	r3, [r4, #24]
	str	r3, [r4, #32]
	str	r3, [r4, #40]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	subghz_protocol_jarolift_remote_controller, .-subghz_protocol_jarolift_remote_controller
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
	bhi	.L39
	tbb	[pc, r3]
.L42:
	.byte	(.L45-.L42)/2
	.byte	(.L44-.L42)/2
	.byte	(.L43-.L42)/2
	.byte	(.L41-.L42)/2
	.p2align 1
.L45:
	cmp	r1, #0
	beq	.L39
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #166
	bhi	.L39
	movs	r3, #1
	str	r3, [r4, #16]
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
.L83:
	strh	r3, [r4, #88]	@ movhi
	b	.L39
.L44:
	cbnz	r1, .L55
	cmp	r2, #400
	bcs	.L49
	rsb	r2, r2, #400
	cmp	r2, #166
	bls	.L50
.L55:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L83
.L49:
	sub	r3, r2, #400
	cmp	r3, #166
	bhi	.L51
.L50:
	movs	r3, #0
.L84:
	str	r3, [r4, #16]
	b	.L39
.L51:
	ldrh	r3, [r4, #88]
	cmp	r3, #8
	bne	.L55
	cmp	r2, #4000
	ite	cc
	rsbcc	r2, r2, #4000
	subcs	r2, r2, #4000
	movw	r3, #1001
	cmp	r2, r3
	bhi	.L55
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
.L85:
	strb	r3, [r4, #32]
	b	.L83
.L43:
	cbz	r1, .L54
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L84
.L54:
	strh	r1, [r4, #88]	@ movhi
	str	r1, [r4, #16]
.L39:
	pop	{r4, pc}
.L41:
	cmp	r1, #0
	bne	.L55
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #64
	bne	.L56
	ldrd	r0, [r4, #24]
	strd	r0, [r4, #48]
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #24]
.L56:
	ldr	r3, [r4, #20]
	cmp	r3, #400
	bcs	.L57
	rsb	r1, r3, #400
	cmp	r1, #166
	bls	.L58
	cmp	r2, #2400
	bcc	.L55
.L59:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #72
	bne	.L72
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #56]
	cbz	r3, .L72
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L72:
	movs	r3, #0
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #24]
	str	r3, [r4, #16]
	b	.L85
.L57:
	sub	r1, r3, #400
	cmp	r1, #166
	bhi	.L60
.L58:
	cmp	r2, #800
	ite	cc
	rsbcc	r0, r2, #800
	subcs	r0, r2, #800
	cmp	r0, #166
	bhi	.L60
	movs	r1, #1
.L82:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L84
.L60:
	cmp	r3, #800
	ite	cc
	rsbcc	r3, r3, #800
	subcs	r3, r3, #800
	cmp	r3, #166
	bhi	.L65
	cmp	r2, #400
	bcs	.L66
	rsb	r2, r2, #400
	cmp	r2, #166
	bhi	.L55
.L67:
	movs	r1, #0
	b	.L82
.L66:
	sub	r3, r2, #400
	cmp	r3, #166
	bls	.L67
	cmp	r2, #2400
	bcc	.L55
	movs	r1, #0
.L81:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L59
.L65:
	cmp	r2, #2400
	bcc	.L55
	cmp	r1, #166
	bhi	.L59
	movs	r1, #1
	b	.L81
	.size	subghz_protocol_decoder_jarolift_feed, .-subghz_protocol_decoder_jarolift_feed
	.section	.rodata.subghz_protocol_decoder_jarolift_deserialize.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Missing Data\000"
	.section	.text.subghz_protocol_decoder_jarolift_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_jarolift_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_jarolift_deserialize, %function
subghz_protocol_decoder_jarolift_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #72
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L86
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L88
	ldr	r2, .L95
.L94:
	ldr	r1, .L95+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L86:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L88:
	ldr	r1, .L95+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	strd	r4, r4, [sp]
	bl	flipper_format_read_hex
	cbnz	r0, .L90
	ldr	r2, .L95+12
	b	.L94
.L90:
	ldrd	r0, r3, [r5, #56]
	mov	r1, sp
	mov	r2, r4
.L91:
	adds	r2, r2, #1
	ldrb	r6, [r1], #1	@ zero_extendqisi2
	uxtb	r2, r2
	lsls	r3, r3, #8
	cmp	r2, #8
	orr	r3, r3, r0, lsr #24
	orr	r0, r6, r0, lsl #8
	bne	.L91
	strd	r0, r3, [r5, #56]
	b	.L86
.L96:
	.align	2
.L95:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC5
	.size	subghz_protocol_decoder_jarolift_deserialize, .-subghz_protocol_decoder_jarolift_deserialize
	.section	.rodata.subghz_protocol_decoder_jarolift_get_string.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Unkn\000"
.LC7:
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
	ldr	r3, .L100
	ldr	r7, [r4, #72]
	ldr	ip, [r4, #64]
	str	r7, [r3]
	subs	r5, r1, #1
	uxtb	r5, r5
	cmp	r5, #7
	mov	r2, #1
	strb	r2, [r3, #10]
	it	ls
	ldrls	r0, .L100+4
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
	ldrhi	r0, .L100+8
	ldr	r4, [r4, #80]
	str	ip, [sp, #8]
	strd	r1, r0, [sp, #12]
	strd	r7, r4, [sp, #20]
	strd	r8, [sp]
	ldr	r1, .L100+12
	mov	r0, r6
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L101:
	.align	2
.L100:
	.word	subghz_block_generic_global
	.word	CSWTCH.46
	.word	.LC6
	.word	.LC7
	.size	subghz_protocol_decoder_jarolift_get_string, .-subghz_protocol_decoder_jarolift_get_string
	.section	.rodata.subghz_protocol_encoder_jarolift_deserialize.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Deserialize error\000"
.LC9:
	.ascii	"Repeat\000"
.LC10:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC11:
	.ascii	"Key\000"
.LC12:
	.ascii	"Unable to update Key\000"
.LC13:
	.ascii	"Unable to update Data\000"
	.section	.text.subghz_protocol_encoder_jarolift_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_jarolift_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_jarolift_deserialize, %function
subghz_protocol_encoder_jarolift_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r7, r0, #24
	sub	sp, sp, #20
	mov	r4, r0
	mov	r0, r7
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	mov	r6, r0
	cbz	r0, .L103
	ldr	r2, .L170
.L169:
	ldr	r1, .L170+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r6, #-1
.L102:
	mov	r0, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L103:
	ldr	r1, .L170+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L105
.L134:
	ldr	r2, .L170+12
	b	.L169
.L105:
	movs	r3, #8
	ldr	r1, .L170+16
	add	r2, sp, r3
	mov	r0, r5
	strd	r6, r6, [sp, #8]
	bl	flipper_format_read_hex
	cbnz	r0, .L106
	ldr	r2, .L170+20
	b	.L169
.L106:
	ldrd	r1, r3, [r4, #40]
	add	r0, sp, #8
	movs	r2, #8
.L107:
	ldrb	ip, [r0], #1	@ zero_extendqisi2
	subs	r2, r2, #1
	lsls	r3, r3, #8
	ands	r2, r2, #255
	orr	r3, r3, r1, lsr #24
	orr	r1, ip, r1, lsl #8
	bne	.L107
	strd	r1, r3, [r4, #40]
	mov	r0, r7
	ldr	r1, [r4, #72]
	bl	subghz_protocol_jarolift_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #7]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L108
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L108:
	bl	subghz_custom_btn_get
	mov	r7, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r7, .L109
	cmp	r7, #1
	bne	.L110
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L109
	tbb	[pc, r2]
.L112:
	.byte	(.L113-.L112)/2
	.byte	(.L140-.L112)/2
	.byte	(.L109-.L112)/2
	.byte	(.L140-.L112)/2
	.byte	(.L109-.L112)/2
	.byte	(.L109-.L112)/2
	.byte	(.L109-.L112)/2
	.byte	(.L140-.L112)/2
	.p2align 1
.L113:
	movs	r3, #2
.L109:
	add	r0, sp, #7
	strb	r3, [sp, #7]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L117
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L170+24
	ldr	r1, .L170+4
	movs	r0, #5
	bl	furi_log_print_format
.L117:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L170+28
	cmp	r0, r3
	beq	.L118
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L119
	ldr	r7, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r7
	cmp	r0, #65536
	bcc	.L120
.L121:
	movs	r3, #0
.L168:
	str	r3, [r4, #56]
.L119:
	ldr	r0, [r4, #72]
	ldr	r9, [r4, #64]
	ldr	r7, [r4, #48]
	ldr	r8, [r4, #56]
	bl	subghz_keystore_get_data
	ldr	lr, [r0]
	movs	r2, #0
	mov	ip, #24
.L123:
	cmp	lr, r2
	beq	.L128
	ldr	r3, [r0, #8]
	mla	r3, ip, r2, r3
	adds	r2, r2, #1
	ldrh	r1, [r3, #16]
	cmp	r1, #11
	bne	.L123
	ldrd	r2, [r3, #8]
	ldr	r0, [r4, #48]
	bl	subghz_protocol_keeloq_common_normal_learning
	lsls	r7, r7, #16
	lsr	r9, r9, #8
	and	r7, r7, #16711680
	mov	r2, r0
	orr	r7, r7, r9, lsl #24
	uxth	r0, r8
	mov	r3, r1
	orrs	r0, r0, r7
	bl	subghz_protocol_keeloq_common_encrypt
	cmp	r0, #0
	bne	.L166
.L128:
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L134
	ldrd	r8, lr, [r4, #32]
	add	r7, sp, #16
	mov	ip, r7
	movs	r3, #0
.L135:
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
	bne	.L135
	movs	r3, #8
	ldr	r1, .L170+32
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_update_hex
	cmp	r0, #0
	bne	.L136
	ldr	r2, .L170+36
	b	.L169
.L110:
	cmp	r7, #2
	bne	.L114
	cmp	r0, #4
	beq	.L113
	bhi	.L115
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #4
	b	.L109
.L115:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L109
.L114:
	cmp	r7, #3
	bne	.L109
	cmp	r0, #4
	beq	.L143
	bhi	.L116
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #8
	b	.L109
.L116:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L109
.L140:
	movs	r3, #1
	b	.L109
.L143:
	movs	r3, #8
	b	.L109
.L120:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L168
.L118:
	ldr	r3, [r4, #56]
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L121
	cbz	r3, .L122
	movw	r1, #65534
	cmp	r3, r1
	beq	.L122
	str	r1, [r4, #56]
	b	.L119
.L122:
	str	r2, [r4, #56]
	b	.L119
.L171:
	.align	2
.L170:
	.word	.LC8
	.word	.LC2
	.word	.LC9
	.word	.LC1
	.word	.LC3
	.word	.LC5
	.word	.LC10
	.word	-2147483647
	.word	.LC11
	.word	.LC12
.L166:
	ldr	r1, [r4, #48]
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r7, .L172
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
	ldr	r2, .L172+4
	ldr	lr, .L172+20
	strd	r0, r1, [r4, #40]
	strd	r7, r2, [r3]
	ldr	r7, .L172+8
	str	r7, [r3, #8]
	add	r2, r3, #12
	add	ip, r3, #76
.L129:
	strd	lr, r7, [r2]
	adds	r2, r2, #8
	cmp	ip, r2
	bne	.L129
	ldr	r2, [r3, #72]
	movw	r7, #3800
	ldrd	r9, lr, [r4, #32]
	bfi	r2, r7, #0, #30
	str	r2, [r3, #72]
	movs	r7, #63
.L131:
	rsb	fp, r7, #32
	sub	r10, r7, #32
	lsr	r2, r9, r7
	lsl	fp, lr, fp
	lsr	r10, lr, r10
	orr	r2, r2, fp
	orr	r2, r2, r10
	lsls	r2, r2, #31
	add	r8, ip, #4
	ittee	pl
	movpl	r10, #800
	movpl	r2, #400
	movmi	r10, #400
	movmi	r2, #800
	orr	r10, r10, #-2147483648
	orr	r2, r2, #1073741824
	subs	r7, r7, #1
	str	r10, [ip], #8
	str	r2, [r8]
	bcs	.L131
	add	lr, r3, #588
	movs	r2, #7
.L133:
	rsb	ip, r2, #32
	lsl	ip, r1, ip
	sub	r3, r2, #32
	lsr	r7, r0, r2
	orr	r7, r7, ip
	lsr	r3, r1, r3
	orrs	r7, r7, r3
	lsls	r3, r7, #31
	add	r8, lr, #4
	ittee	pl
	movpl	ip, #800
	movpl	r7, #400
	movmi	ip, #400
	movmi	r7, #800
	orr	r3, ip, #-2147483648
	orr	r7, r7, #1073741824
	subs	r2, r2, #1
	str	r3, [lr], #8
	str	r7, [r8]
	bcs	.L133
	movs	r3, #163
	str	r3, [r4, #16]
	b	.L128
.L136:
	ldrd	lr, ip, [r4, #40]
	movs	r3, #0
.L137:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, lr, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r7, #-1]!
	bne	.L137
	movs	r3, #8
	ldr	r1, .L172+12
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L138
	ldr	r2, .L172+16
	b	.L169
.L138:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L102
.L173:
	.align	2
.L172:
	.word	1073756224
	.word	-2147482148
	.word	1073742224
	.word	.LC3
	.word	.LC13
	.word	-2147483248
	.size	subghz_protocol_encoder_jarolift_deserialize, .-subghz_protocol_encoder_jarolift_deserialize
	.section	.rodata.subghz_protocol_jarolift_create_data.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"Unable to add Data2\000"
	.section	.text.subghz_protocol_jarolift_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_jarolift_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_jarolift_create_data, %function
subghz_protocol_jarolift_create_data:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	strb	r3, [r0, #54]
	bic	r2, r2, #-268435456
	mov	r3, #256
	bic	r2, r2, #255
	str	r3, [r0, #64]
	ldrh	r5, [sp, #32]
	str	r2, [r0, #48]
	movs	r3, #72
	str	r5, [r0, #56]
	strh	r3, [r0, #52]	@ movhi
	mov	r4, r0
	ldr	r0, [r0, #72]
	mov	r7, r1
	bl	subghz_keystore_get_data
	ldr	ip, [r0]
	movs	r2, #0
	movs	r6, #24
.L175:
	cmp	r2, ip
	beq	.L182
	ldr	r3, [r0, #8]
	mla	r3, r6, r2, r3
	adds	r2, r2, #1
	ldrh	r1, [r3, #16]
	cmp	r1, #11
	bne	.L175
	ldrd	r2, [r3, #8]
	ldr	r0, [r4, #48]
	bl	subghz_protocol_keeloq_common_normal_learning
	mov	r2, r0
	mov	r3, r1
	orr	r0, r5, #16777216
	bl	subghz_protocol_keeloq_common_encrypt
.L176:
	ldr	r1, [r4, #48]
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	bic	r1, r1, #-268435456
	orr	r1, r1, r3, lsl #28
	movs	r2, #64
	bl	subghz_protocol_blocks_reverse_key
	movs	r5, #0
	strd	r0, [r4, #32]
	movs	r2, #8
	ldrb	r0, [r4, #64]	@ zero_extendqisi2
	mov	r1, r5
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [sp, #36]
	strd	r0, [r4, #40]
	add	r0, r4, #24
	mov	r1, r7
	bl	subghz_block_generic_serialize
	strd	r5, r5, [sp]
	ldrd	lr, ip, [r4, #40]
	mov	r6, r0
	add	r4, sp, #8
	mov	r3, r5
.L178:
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
	bne	.L178
	mov	r0, r7
	bl	flipper_format_rewind
	cbnz	r0, .L179
	ldr	r2, .L186
.L185:
	ldr	r1, .L186+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #9
.L180:
	clz	r0, r6
	lsrs	r0, r0, #5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L182:
	movs	r0, #0
	b	.L176
.L179:
	cmp	r6, #0
	bne	.L180
	ldr	r1, .L186+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r7
	bl	flipper_format_insert_or_update_hex
	cmp	r0, #0
	bne	.L180
	ldr	r2, .L186+12
	b	.L185
.L187:
	.align	2
.L186:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC14
	.size	subghz_protocol_jarolift_create_data, .-subghz_protocol_jarolift_create_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"Learn\000"
.LC16:
	.ascii	"Down\000"
.LC17:
	.ascii	"Stop\000"
.LC18:
	.ascii	"Up\000"
	.section	.rodata.CSWTCH.46,"a"
	.align	2
	.type	CSWTCH.46, %object
	.size	CSWTCH.46, 32
CSWTCH.46:
	.word	.LC15
	.word	.LC16
	.word	.LC6
	.word	.LC17
	.word	.LC6
	.word	.LC6
	.word	.LC6
	.word	.LC18
	.global	subghz_protocol_jarolift
	.section	.rodata.subghz_protocol_jarolift,"a"
	.align	2
	.type	subghz_protocol_jarolift, %object
	.size	subghz_protocol_jarolift, 20
subghz_protocol_jarolift:
	.word	.LC0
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
