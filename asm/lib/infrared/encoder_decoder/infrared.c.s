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
	ldr	r3, [r5, #12]
	mov	r0, r6
	blx	r3
	cbz	r0, .L2
	mov	r0, r4
.L1:
	pop	{r4, r5, r6, pc}
.L2:
	adds	r4, r4, #1
	cmp	r4, #8
	add	r5, r5, #16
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
	add	r3, r2, r3, lsl #4
	mov	r0, r4
	ldr	r3, [r3, #12]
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
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r8, r2
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima92:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	subs	r6, r0, #4
	add	r4, r0, #28
	movs	r5, #0
.L19:
	ldr	r0, [r6, #4]!
	mov	r2, r8
	mov	r1, r7
	bl	infrared_common_decode
	cmp	r5, #0
	it	eq
	moveq	r5, r0
	cmp	r6, r4
	bne	.L19
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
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
	cbnz	r0, .L22
	mov	ip, #2
	.syntax unified
	sukima128:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	subs	r5, r0, #4
	add	r6, r0, #28
.L23:
	ldr	r0, [r5, #4]!
	bl	infrared_common_decoder_free
	cmp	r5, r6
	bne	.L23
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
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
	push	{r3, r4, r5, lr}
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima157:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	subs	r5, r0, #4
	add	r4, r0, #28
.L27:
	ldr	r0, [r5, #4]!
	bl	infrared_common_decoder_reset
	cmp	r5, r4
	bne	.L27
	pop	{r3, r4, r5, pc}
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
	push	{r4, r5, r6, lr}
	movs	r0, #32
	bl	malloc
	ldr	r6, .L32
	mov	r4, r0
	movs	r5, #0
.L30:
	ldr	r0, [r6, r5, lsl #2]
	bl	infrared_common_decoder_alloc
	str	r0, [r4, r5]
	adds	r5, r5, #4
	cmp	r5, #32
	bne	.L30
	mov	r0, r4
	bl	infrared_reset_decoder
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L33:
	.align	2
.L32:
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
	push	{r4, r5, r6, lr}
	cbnz	r0, .L35
	mov	ip, #2
	.syntax unified
	sukima218:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	subs	r6, r0, #4
	add	r4, r0, #28
	movs	r5, #0
.L37:
	ldr	r0, [r6, #4]!
	bl	infrared_common_decoder_check_ready
	cmp	r5, #0
	it	eq
	moveq	r5, r0
	cmp	r6, r4
	bne	.L37
	mov	r0, r5
	pop	{r4, r5, r6, pc}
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
	cbnz	r0, .L41
	mov	ip, #2
	.syntax unified
	sukima266:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	ldr	r0, [r0]
	cbz	r0, .L42
	bl	infrared_common_encoder_free
.L42:
	mov	r0, r4
	pop	{r4, lr}
	b	free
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
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L47
.L56:
	mov	ip, #2
	.syntax unified
	sukima296:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	cmp	r1, #0
	beq	.L56
	ldrsb	r0, [r1]
	bl	infrared_find_index_by_protocol
	subs	r5, r0, #0
	blt	.L56
	ldr	r7, .L57
	ldr	r3, [r4, #4]
	lsl	r8, r5, #4
	add	r5, r7, r5, lsl #4
	cmp	r3, r5
	beq	.L50
	ldr	r0, [r4]
	cbz	r0, .L51
	bl	infrared_common_encoder_free
.L51:
	ldr	r0, [r7, r8]
	str	r5, [r4, #4]
	bl	infrared_common_encoder_alloc
	str	r0, [r4]
.L50:
	add	r7, r7, r8
	ldr	r0, [r4]
	ldr	r3, [r7, #4]
	mov	r1, r6
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L58:
	.align	2
.L57:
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
	cbnz	r0, .L60
.L66:
	mov	ip, #2
	.syntax unified
	sukima357:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	cmp	r1, #0
	beq	.L66
	cmp	r2, #0
	beq	.L66
	ldr	r3, [r0, #4]
	cmp	r3, #0
	beq	.L66
	ldr	r3, [r3, #8]
	ldr	r0, [r0]
	blx	r3
	cmp	r0, #0
	beq	.L66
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
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima425:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	movs	r4, #0
.L70:
	sxtb	r6, r4
	mov	r0, r6
	bl	infrared_get_protocol_name
	mov	r1, r5
	bl	strcmp
	cbz	r0, .L71
	adds	r4, r4, #1
	cmp	r4, #14
	bne	.L70
	mov	r6, #-1
.L71:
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
	.size	infrared_encoder_decoder, 128
infrared_encoder_decoder:
	.word	infrared_protocol_nec
	.word	infrared_encoder_nec_reset
	.word	infrared_common_encode
	.word	infrared_protocol_nec_get_variant
	.word	infrared_protocol_samsung32
	.word	infrared_encoder_samsung32_reset
	.word	infrared_common_encode
	.word	infrared_protocol_samsung32_get_variant
	.word	infrared_protocol_rc5
	.word	infrared_encoder_rc5_reset
	.word	infrared_common_encode
	.word	infrared_protocol_rc5_get_variant
	.word	infrared_protocol_rc6
	.word	infrared_encoder_rc6_reset
	.word	infrared_common_encode
	.word	infrared_protocol_rc6_get_variant
	.word	infrared_protocol_sirc
	.word	infrared_encoder_sirc_reset
	.word	infrared_encoder_sirc_encode
	.word	infrared_protocol_sirc_get_variant
	.word	infrared_protocol_pioneer
	.word	infrared_encoder_pioneer_reset
	.word	infrared_encoder_pioneer_encode
	.word	infrared_protocol_pioneer_get_variant
	.word	infrared_protocol_kaseikyo
	.word	infrared_encoder_kaseikyo_reset
	.word	infrared_common_encode
	.word	infrared_protocol_kaseikyo_get_variant
	.word	infrared_protocol_rca
	.word	infrared_encoder_rca_reset
	.word	infrared_common_encode
	.word	infrared_protocol_rca_get_variant
