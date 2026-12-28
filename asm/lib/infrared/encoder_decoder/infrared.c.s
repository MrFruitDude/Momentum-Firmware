@ Main firmware build of lib/infrared/encoder_decoder/infrared.c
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
	.file	"infrared.c"
	.text
	.section	.text.infrared_find_index_by_protocol,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_find_index_by_protocol, %function
infrared_find_index_by_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L6
	mov	r6, r0
	movs	r4, #0
.L4:
	ldr	r3, [r5, #36]
	mov	r0, r6
	blx	r3
	cbz	r0, .L2
	mov	r0, r4
.L1:
	pop	{r4, r5, r6, pc}
.L2:
	adds	r4, r4, #1
	cmp	r4, #8
	add	r5, r5, #40
	bne	.L4
	mov	r0, #-1
	b	.L1
.L7:
	.align	2
.L6:
	.word	infrared_encoder_decoder
	.size	infrared_find_index_by_protocol, .-infrared_find_index_by_protocol
	.section	.text.infrared_get_variant_by_protocol,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_variant_by_protocol, %function
infrared_get_variant_by_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	infrared_find_index_by_protocol
	subs	r3, r0, #0
	bge	.L9
.L10:
	mov	ip, #2
	.syntax unified
	sukima55:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldr	r2, .L14
	movs	r1, #40
	mla	r3, r1, r3, r2
	mov	r0, r4
	ldr	r3, [r3, #36]
	blx	r3
	cmp	r0, #0
	beq	.L10
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	infrared_encoder_decoder
	.size	infrared_get_variant_by_protocol, .-infrared_get_variant_by_protocol
	.section	.text.infrared_decode,"ax",%progbits
	.align	1
	.global	infrared_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decode, %function
infrared_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r1
	mov	r9, r2
	mov	r6, r0
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima94:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	movs	r4, #0
	ldr	r7, .L26
	mov	r5, r4
.L20:
	ldr	r3, [r7, #20]
	cbz	r3, .L19
	ldr	r0, [r6]
	mov	r2, r9
	ldr	r0, [r0, r4]
	mov	r1, r8
	blx	r3
	cmp	r5, #0
	it	eq
	moveq	r5, r0
.L19:
	adds	r4, r4, #4
	cmp	r4, #32
	add	r7, r7, #40
	bne	.L20
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L27:
	.align	2
.L26:
	.word	infrared_encoder_decoder
	.size	infrared_decode, .-infrared_decode
	.section	.text.infrared_free_decoder,"ax",%progbits
	.align	1
	.global	infrared_free_decoder
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_free_decoder, %function
infrared_free_decoder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L29
.L37:
	mov	ip, #2
	.syntax unified
	sukima146:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L37
	ldr	r6, .L38
	movs	r5, #0
.L32:
	ldr	r3, [r6, #28]
	cbz	r3, .L31
	ldr	r2, [r4]
	ldr	r0, [r2, r5]
	blx	r3
.L31:
	adds	r5, r5, #4
	cmp	r5, #32
	add	r6, r6, #40
	bne	.L32
	ldr	r0, [r4]
	bl	free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
.L39:
	.align	2
.L38:
	.word	infrared_encoder_decoder
	.size	infrared_free_decoder, .-infrared_free_decoder
	.section	.text.infrared_reset_decoder,"ax",%progbits
	.align	1
	.global	infrared_reset_decoder
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_reset_decoder, %function
infrared_reset_decoder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L41
	mov	ip, #2
	.syntax unified
	sukima197:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	ldr	r6, .L48
	movs	r4, #0
.L43:
	ldr	r3, [r6, #24]
	cbz	r3, .L42
	ldr	r2, [r5]
	ldr	r0, [r2, r4]
	blx	r3
.L42:
	adds	r4, r4, #4
	cmp	r4, #32
	add	r6, r6, #40
	bne	.L43
	pop	{r4, r5, r6, pc}
.L49:
	.align	2
.L48:
	.word	infrared_encoder_decoder
	.size	infrared_reset_decoder, .-infrared_reset_decoder
	.section	.text.infrared_alloc_decoder,"ax",%progbits
	.align	1
	.global	infrared_alloc_decoder
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_alloc_decoder, %function
infrared_alloc_decoder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r0, #4
	bl	malloc
	mov	r4, r0
	movs	r0, #32
	bl	malloc
	movs	r5, #0
	ldr	r6, .L57
	str	r0, [r4]
	mov	r8, r5
.L52:
	ldr	r7, [r4]
	ldr	r3, [r6, #16]
	str	r8, [r7, r5]
	cbz	r3, .L51
	blx	r3
	str	r0, [r7, r5]
.L51:
	adds	r5, r5, #4
	cmp	r5, #32
	add	r6, r6, #40
	bne	.L52
	mov	r0, r4
	bl	infrared_reset_decoder
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L58:
	.align	2
.L57:
	.word	infrared_encoder_decoder
	.size	infrared_alloc_decoder, .-infrared_alloc_decoder
	.section	.text.infrared_check_decoder_ready,"ax",%progbits
	.align	1
	.global	infrared_check_decoder_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_check_decoder_ready, %function
infrared_check_decoder_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima287:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	movs	r4, #0
	ldr	r7, .L69
	mov	r5, r4
.L63:
	ldr	r3, [r7, #32]
	cbz	r3, .L62
	ldr	r2, [r6]
	ldr	r0, [r2, r4]
	blx	r3
	cmp	r5, #0
	it	eq
	moveq	r5, r0
.L62:
	adds	r4, r4, #4
	cmp	r4, #32
	add	r7, r7, #40
	bne	.L63
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L70:
	.align	2
.L69:
	.word	infrared_encoder_decoder
	.size	infrared_check_decoder_ready, .-infrared_check_decoder_ready
	.section	.text.infrared_alloc_encoder,"ax",%progbits
	.align	1
	.global	infrared_alloc_encoder
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_alloc_encoder, %function
infrared_alloc_encoder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #8
	bl	malloc
	movs	r2, #0
	strd	r2, r2, [r0]
	pop	{r3, pc}
	.size	infrared_alloc_encoder, .-infrared_alloc_encoder
	.section	.text.infrared_free_encoder,"ax",%progbits
	.align	1
	.global	infrared_free_encoder
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_free_encoder, %function
infrared_free_encoder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L73
.L82:
	mov	ip, #2
	.syntax unified
	sukima351:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	ldrd	r0, r3, [r0]
	cbnz	r3, .L74
	cmp	r0, #0
	bne	.L82
.L75:
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L74:
	cmp	r0, #0
	beq	.L82
	ldr	r3, [r3, #12]
	cmp	r3, #0
	beq	.L82
	blx	r3
	b	.L75
	.size	infrared_free_encoder, .-infrared_free_encoder
	.section	.text.infrared_reset_encoder,"ax",%progbits
	.align	1
	.global	infrared_reset_encoder
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_reset_encoder, %function
infrared_reset_encoder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L84
.L96:
	mov	ip, #2
	.syntax unified
	sukima394:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	cmp	r1, #0
	beq	.L96
	ldrsb	r0, [r1]
	bl	infrared_find_index_by_protocol
	cmp	r0, #0
	blt	.L96
	movs	r3, #40
	muls	r0, r3, r0
	ldr	r3, .L97
	adds	r6, r0, r3
	ldr	r2, [r6, #8]
	cmp	r2, #0
	beq	.L96
	ldr	r7, [r3, r0]
	cmp	r7, #0
	beq	.L96
	ldrd	r0, r3, [r4]
	cmp	r3, r6
	beq	.L89
	cbz	r0, .L90
	ldr	r3, [r3, #12]
	cmp	r3, #0
	beq	.L96
	blx	r3
.L90:
	str	r6, [r4, #4]
	blx	r7
	str	r0, [r4]
.L89:
	ldr	r3, [r4, #4]
	ldr	r0, [r4]
	ldr	r3, [r3, #8]
	mov	r1, r5
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L98:
	.align	2
.L97:
	.word	infrared_encoder_decoder
	.size	infrared_reset_encoder, .-infrared_reset_encoder
	.section	.text.infrared_encode,"ax",%progbits
	.align	1
	.global	infrared_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encode, %function
infrared_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L100
.L107:
	mov	ip, #2
	.syntax unified
	sukima466:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	cmp	r1, #0
	beq	.L107
	cmp	r2, #0
	beq	.L107
	ldr	r3, [r0, #4]
	cmp	r3, #0
	beq	.L107
	ldr	r3, [r3, #4]
	cmp	r3, #0
	beq	.L107
	ldr	r0, [r0]
	blx	r3
	cmp	r0, #0
	beq	.L107
	pop	{r4, pc}
	.size	infrared_encode, .-infrared_encode
	.section	.text.infrared_is_protocol_valid,"ax",%progbits
	.align	1
	.global	infrared_is_protocol_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_is_protocol_valid, %function
infrared_is_protocol_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	infrared_find_index_by_protocol
	mvns	r0, r0
	lsrs	r0, r0, #31
	pop	{r3, pc}
	.size	infrared_is_protocol_valid, .-infrared_is_protocol_valid
	.section	.text.infrared_get_protocol_name,"ax",%progbits
	.align	1
	.global	infrared_get_protocol_name
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_protocol_name, %function
infrared_get_protocol_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	infrared_get_variant_by_protocol
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	infrared_get_protocol_name, .-infrared_get_protocol_name
	.section	.text.infrared_get_protocol_by_name,"ax",%progbits
	.align	1
	.global	infrared_get_protocol_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_protocol_by_name, %function
infrared_get_protocol_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L113
	mov	ip, #2
	.syntax unified
	sukima537:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L113:
	movs	r4, #0
.L111:
	sxtb	r6, r4
	mov	r0, r6
	bl	infrared_get_protocol_name
	mov	r1, r5
	bl	strcmp
	cbz	r0, .L112
	adds	r4, r4, #1
	cmp	r4, #14
	bne	.L111
	mov	r6, #-1
.L112:
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	infrared_get_protocol_by_name, .-infrared_get_protocol_by_name
	.section	.text.infrared_get_protocol_address_length,"ax",%progbits
	.align	1
	.global	infrared_get_protocol_address_length
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_protocol_address_length, %function
infrared_get_protocol_address_length:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	infrared_get_variant_by_protocol
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	infrared_get_protocol_address_length, .-infrared_get_protocol_address_length
	.section	.text.infrared_get_protocol_command_length,"ax",%progbits
	.align	1
	.global	infrared_get_protocol_command_length
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_protocol_command_length, %function
infrared_get_protocol_command_length:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	infrared_get_variant_by_protocol
	ldrb	r0, [r0, #5]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	infrared_get_protocol_command_length, .-infrared_get_protocol_command_length
	.section	.text.infrared_get_protocol_frequency,"ax",%progbits
	.align	1
	.global	infrared_get_protocol_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_protocol_frequency, %function
infrared_get_protocol_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	infrared_get_variant_by_protocol
	ldr	r0, [r0, #8]
	pop	{r3, pc}
	.size	infrared_get_protocol_frequency, .-infrared_get_protocol_frequency
	.section	.text.infrared_get_protocol_duty_cycle,"ax",%progbits
	.align	1
	.global	infrared_get_protocol_duty_cycle
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_protocol_duty_cycle, %function
infrared_get_protocol_duty_cycle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	infrared_get_variant_by_protocol
	vldr.32	s0, [r0, #12]
	pop	{r3, pc}
	.size	infrared_get_protocol_duty_cycle, .-infrared_get_protocol_duty_cycle
	.section	.text.infrared_get_protocol_min_repeat_count,"ax",%progbits
	.align	1
	.global	infrared_get_protocol_min_repeat_count
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_get_protocol_min_repeat_count, %function
infrared_get_protocol_min_repeat_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	infrared_get_variant_by_protocol
	ldr	r0, [r0, #16]
	pop	{r3, pc}
	.size	infrared_get_protocol_min_repeat_count, .-infrared_get_protocol_min_repeat_count
	.section	.rodata.infrared_encoder_decoder,"a"
	.align	2
	.type	infrared_encoder_decoder, %object
	.size	infrared_encoder_decoder, 320
infrared_encoder_decoder:
	.word	infrared_encoder_nec_alloc
	.word	infrared_encoder_nec_encode
	.word	infrared_encoder_nec_reset
	.word	infrared_encoder_nec_free
	.word	infrared_decoder_nec_alloc
	.word	infrared_decoder_nec_decode
	.word	infrared_decoder_nec_reset
	.word	infrared_decoder_nec_free
	.word	infrared_decoder_nec_check_ready
	.word	infrared_protocol_nec_get_variant
	.word	infrared_encoder_samsung32_alloc
	.word	infrared_encoder_samsung32_encode
	.word	infrared_encoder_samsung32_reset
	.word	infrared_encoder_samsung32_free
	.word	infrared_decoder_samsung32_alloc
	.word	infrared_decoder_samsung32_decode
	.word	infrared_decoder_samsung32_reset
	.word	infrared_decoder_samsung32_free
	.word	infrared_decoder_samsung32_check_ready
	.word	infrared_protocol_samsung32_get_variant
	.word	infrared_encoder_rc5_alloc
	.word	infrared_encoder_rc5_encode
	.word	infrared_encoder_rc5_reset
	.word	infrared_encoder_rc5_free
	.word	infrared_decoder_rc5_alloc
	.word	infrared_decoder_rc5_decode
	.word	infrared_decoder_rc5_reset
	.word	infrared_decoder_rc5_free
	.word	infrared_decoder_rc5_check_ready
	.word	infrared_protocol_rc5_get_variant
	.word	infrared_encoder_rc6_alloc
	.word	infrared_encoder_rc6_encode
	.word	infrared_encoder_rc6_reset
	.word	infrared_encoder_rc6_free
	.word	infrared_decoder_rc6_alloc
	.word	infrared_decoder_rc6_decode
	.word	infrared_decoder_rc6_reset
	.word	infrared_decoder_rc6_free
	.word	infrared_decoder_rc6_check_ready
	.word	infrared_protocol_rc6_get_variant
	.word	infrared_encoder_sirc_alloc
	.word	infrared_encoder_sirc_encode
	.word	infrared_encoder_sirc_reset
	.word	infrared_encoder_sirc_free
	.word	infrared_decoder_sirc_alloc
	.word	infrared_decoder_sirc_decode
	.word	infrared_decoder_sirc_reset
	.word	infrared_decoder_sirc_free
	.word	infrared_decoder_sirc_check_ready
	.word	infrared_protocol_sirc_get_variant
	.word	infrared_encoder_pioneer_alloc
	.word	infrared_encoder_pioneer_encode
	.word	infrared_encoder_pioneer_reset
	.word	infrared_encoder_pioneer_free
	.word	infrared_decoder_pioneer_alloc
	.word	infrared_decoder_pioneer_decode
	.word	infrared_decoder_pioneer_reset
	.word	infrared_decoder_pioneer_free
	.word	infrared_decoder_pioneer_check_ready
	.word	infrared_protocol_pioneer_get_variant
	.word	infrared_encoder_kaseikyo_alloc
	.word	infrared_encoder_kaseikyo_encode
	.word	infrared_encoder_kaseikyo_reset
	.word	infrared_encoder_kaseikyo_free
	.word	infrared_decoder_kaseikyo_alloc
	.word	infrared_decoder_kaseikyo_decode
	.word	infrared_decoder_kaseikyo_reset
	.word	infrared_decoder_kaseikyo_free
	.word	infrared_decoder_kaseikyo_check_ready
	.word	infrared_protocol_kaseikyo_get_variant
	.word	infrared_encoder_rca_alloc
	.word	infrared_encoder_rca_encode
	.word	infrared_encoder_rca_reset
	.word	infrared_encoder_rca_free
	.word	infrared_decoder_rca_alloc
	.word	infrared_decoder_rca_decode
	.word	infrared_decoder_rca_reset
	.word	infrared_decoder_rca_free
	.word	infrared_decoder_rca_check_ready
	.word	infrared_protocol_rca_get_variant
