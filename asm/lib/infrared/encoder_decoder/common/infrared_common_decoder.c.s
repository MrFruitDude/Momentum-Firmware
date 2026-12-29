@ Main firmware build of lib/infrared/encoder_decoder/common/infrared_common_decoder.c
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
	.file	"infrared_common_decoder.c"
	.text
	.section	.text.consume_samples,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	consume_samples, %function
consume_samples:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	subs	r0, r1, r2
	add	r1, r3, r0, lsl #2
	add	r2, r3, r2, lsl #2
.L2:
	cmp	r3, r1
	bne	.L3
	pop	{r4, pc}
.L3:
	ldr	r4, [r2], #4
	str	r4, [r3], #4
	b	.L2
	.size	consume_samples, .-consume_samples
	.section	.text.accumulate_lsb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	accumulate_lsb, %function
accumulate_lsb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r0, #52]
	push	{r4, r5, lr}
	lsrs	r2, r3, #3
	ands	r5, r3, #7
	itt	eq
	addeq	r4, r0, r2
	strbeq	r5, [r4, #54]
	cbz	r1, .L6
	add	r2, r2, r0
	movs	r4, #1
	ldrb	r1, [r2, #54]	@ zero_extendqisi2
	lsls	r4, r4, r5
	orrs	r1, r1, r4
	strb	r1, [r2, #54]
.L6:
	adds	r3, r3, #1
	strh	r3, [r0, #52]	@ movhi
	pop	{r4, r5, pc}
	.size	accumulate_lsb, .-accumulate_lsb
	.section	.text.infrared_common_decoder_reset_state,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_decoder_reset_state, %function
infrared_common_decoder_reset_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, lr}
	strb	r3, [r0, #48]
	strh	r3, [r0, #52]	@ movhi
	strb	r3, [r0, #50]
	movs	r3, #255
	strb	r3, [r0, #32]
	ldr	r3, [r0]
	ldrh	r3, [r3, #8]
	mov	r4, r0
	cbnz	r3, .L10
	ldrb	r1, [r0, #49]	@ zero_extendqisi2
	cbz	r1, .L10
	movs	r2, #1
	adds	r0, r0, #8
	bl	consume_samples
	strb	r0, [r4, #49]
.L10:
	pop	{r4, pc}
	.size	infrared_common_decoder_reset_state, .-infrared_common_decoder_reset_state
	.section	.text.infrared_common_decode_pdwm,"ax",%progbits
	.align	1
	.global	infrared_common_decode_pdwm
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_decode_pdwm, %function
infrared_common_decode_pdwm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r6, [r0]
	ldr	r5, [r6, #24]
	ldrh	r3, [r6, #12]
	ldrh	r4, [r6, #14]
	ldrh	r7, [r6, #16]
	ldrh	r6, [r6, #18]
	cbz	r1, .L16
	cmp	r3, r7
	beq	.L17
	mov	r6, r7
	mov	r4, r3
.L21:
	adds	r3, r4, r5
	cmp	r3, r2
	bls	.L18
	subs	r4, r4, r5
	cmp	r4, r2
	bcs	.L18
	movs	r1, #1
.L26:
	bl	accumulate_lsb
	movs	r0, #1
.L25:
	pop	{r3, r4, r5, r6, r7, pc}
.L18:
	adds	r3, r6, r5
	cmp	r3, r2
	bls	.L24
	subs	r6, r6, r5
	cmp	r6, r2
	bcs	.L24
	movs	r1, #0
	b	.L26
.L24:
	movs	r0, #0
	b	.L25
.L16:
	cmp	r3, r7
	beq	.L21
	mov	r3, r4
.L17:
	adds	r1, r3, r5
	cmp	r1, r2
	bls	.L24
	subs	r0, r3, r5
	cmp	r0, r2
	ite	cs
	movcs	r0, #0
	movcc	r0, #1
	b	.L25
	.size	infrared_common_decode_pdwm, .-infrared_common_decode_pdwm
	.section	.text.infrared_common_decode_manchester,"ax",%progbits
	.align	1
	.global	infrared_common_decode_manchester
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_decode_manchester, %function
infrared_common_decode_manchester:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, [r0]
	mov	r6, r1
	ldrh	r5, [r7, #12]
	ldr	r1, [r7, #24]
	add	lr, r5, r1
	cmp	lr, r2
	mov	r4, r0
	lsl	r3, r5, #1
	add	ip, r1, r5, lsl #1
	bls	.L28
	subs	r5, r5, r1
	cmp	r5, r2
	bcs	.L28
	cmp	r2, ip
	ldrb	r5, [r7, #28]	@ zero_extendqisi2
	bcc	.L29
.L60:
	cbnz	r5, .L30
.L36:
	ldrb	r3, [r4, #50]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L31
.L41:
	movs	r3, #0
	strb	r3, [r4, #50]
.L47:
	movs	r0, #1
.L52:
	pop	{r3, r4, r5, r6, r7, pc}
.L28:
	cmp	r2, ip
	bcc	.L33
.L37:
	movs	r0, #0
	b	.L52
.L29:
	subs	r3, r3, r1
	cmp	r2, r3
	bls	.L60
	cbnz	r5, .L40
.L59:
	ldrb	r3, [r4, #50]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L37
	b	.L41
.L33:
	subs	r3, r3, r1
	cmp	r2, r3
	bls	.L37
	ldrb	r3, [r7, #28]	@ zero_extendqisi2
	cbnz	r3, .L38
.L57:
	ldrb	r3, [r4, #50]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L37
.L46:
	ldrb	r2, [r7, #29]	@ zero_extendqisi2
	ldrh	r3, [r4, #52]
	cmp	r2, r3
	beq	.L37
	mov	r1, r6
	mov	r0, r4
	bl	accumulate_lsb
	b	.L47
.L30:
	ldrh	r1, [r4, #52]
	cmp	r1, #0
	bne	.L36
.L42:
	bl	accumulate_lsb
	b	.L41
.L40:
	ldrh	r1, [r0, #52]
	cmp	r1, #0
	bne	.L59
	b	.L42
.L38:
	ldrh	r1, [r4, #52]
	cmp	r1, #0
	bne	.L57
	movs	r3, #1
	strb	r3, [r4, #50]
	mov	r0, r4
	bl	accumulate_lsb
	b	.L46
.L31:
	movs	r3, #1
	strb	r3, [r4, #50]
	b	.L46
	.size	infrared_common_decode_manchester, .-infrared_common_decode_manchester
	.section	.text.infrared_common_decoder_check_ready,"ax",%progbits
	.align	1
	.global	infrared_common_decoder_check_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_decoder_check_ready, %function
infrared_common_decoder_check_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0]
	mov	r4, r0
	add	r2, r3, #28
	add	r0, r3, #32
.L62:
	ldrb	r1, [r2, #1]!	@ zero_extendqisi2
	cbz	r1, .L64
	ldrh	r5, [r4, #52]
	cmp	r5, r1
	beq	.L63
	cmp	r2, r0
	bne	.L62
.L64:
	movs	r0, #0
.L61:
	pop	{r3, r4, r5, pc}
.L63:
	ldr	r3, [r3, #44]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	beq	.L64
	mov	r0, r4
	movs	r3, #0
	strh	r3, [r4, #52]	@ movhi
	ldr	r3, [r0], #32
	ldr	r3, [r3, #40]
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	lsls	r3, r3, #1
	strb	r3, [r4, #48]
	b	.L61
	.size	infrared_common_decoder_check_ready, .-infrared_common_decoder_check_ready
	.section	.text.infrared_common_decoder_alloc,"ax",%progbits
	.align	1
	.global	infrared_common_decoder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_decoder_alloc, %function
infrared_common_decoder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r2, [r0, #29]	@ zero_extendqisi2
	ands	r3, r2, #7
	it	ne
	movne	r3, #1
	add	r3, r3, r2, lsr #3
	mov	r4, r0
	add	r0, r3, #56
	bl	malloc
	movs	r2, #1
	str	r4, [r0]
	strb	r2, [r0, #51]
	pop	{r4, pc}
	.size	infrared_common_decoder_alloc, .-infrared_common_decoder_alloc
	.section	.text.infrared_common_decoder_free,"ax",%progbits
	.align	1
	.global	infrared_common_decoder_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_decoder_free, %function
infrared_common_decoder_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	infrared_common_decoder_free, .-infrared_common_decoder_free
	.section	.text.infrared_common_decoder_reset,"ax",%progbits
	.align	1
	.global	infrared_common_decoder_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_decoder_reset, %function
infrared_common_decoder_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	infrared_common_decoder_reset_state
	movs	r3, #0
	strb	r3, [r4, #49]
	pop	{r4, pc}
	.size	infrared_common_decoder_reset, .-infrared_common_decoder_reset
	.section	.text.infrared_common_decode,"ax",%progbits
	.align	1
	.global	infrared_common_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_decode, %function
infrared_common_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r3, [r0, #51]	@ zero_extendqisi2
	cmp	r3, r1
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	bne	.L73
	bl	infrared_common_decoder_reset
.L73:
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	strb	r5, [r4, #51]
	adds	r2, r3, #2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #24
	str	r6, [r4, r2, lsl #2]
	strb	r3, [r4, #49]
	bls	.L103
.L131:
	mov	ip, #2
	.syntax unified
	sukima431:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L103:
	movs	r6, #0
.L74:
	ldrb	r5, [r4, #48]	@ zero_extendqisi2
	cmp	r5, #1
	beq	.L75
	cmp	r5, #2
	beq	.L76
	cbnz	r5, .L72
	ldrb	r1, [r4, #49]	@ zero_extendqisi2
	ldrb	r3, [r4, #51]	@ zero_extendqisi2
	cbz	r1, .L72
	add	r3, r3, r1
	lsls	r3, r3, #31
	bpl	.L80
	movs	r2, #1
	add	r0, r4, #8
	bl	consume_samples
	strb	r0, [r4, #49]
.L80:
	ldr	r7, [r4]
	ldrh	r8, [r7, #8]
	cmp	r8, #0
	beq	.L81
	add	r5, r4, #8
.L82:
	ldrb	r1, [r4, #49]	@ zero_extendqisi2
	cmp	r1, #1
	bhi	.L87
.L72:
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L87:
	vldr.32	s13, [r4, #8]	@ int
	vldr.32	s15, [r7, #20]	@ int
	ldrh	r3, [r7, #10]
	vcvt.f32.u32	s12, s13
	vmov	s13, r8	@ int
	vcvt.f32.u32	s14, s15
	vcvt.f32.s32	s13, s13
	vmov	s15, r3	@ int
	vadd.f32	s11, s14, s13
	vcmpe.f32	s12, s11
	vmrs	APSR_nzcv, FPSCR
	bmi	.L83
.L130:
	movs	r2, #2
	mov	r0, r5
	bl	consume_samples
	strb	r0, [r4, #49]
	b	.L82
.L83:
	vsub.f32	s13, s13, s14
	vcmpe.f32	s12, s13
	vmrs	APSR_nzcv, FPSCR
	ble	.L130
	vldr.32	s13, [r4, #12]	@ int
	vcvt.f32.s32	s15, s15
	vcvt.f32.u32	s13, s13
	vadd.f32	s12, s14, s15
	vcmpe.f32	s13, s12
	vmrs	APSR_nzcv, FPSCR
	bpl	.L130
	vsub.f32	s15, s15, s14
	movs	r2, #2
	mov	r0, r5
	bl	consume_samples
	vcmpe.f32	s13, s15
	vmrs	APSR_nzcv, FPSCR
	strb	r0, [r4, #49]
	ble	.L82
.L81:
	movs	r3, #1
	strb	r3, [r4, #48]
	movs	r3, #0
	strh	r3, [r4, #52]	@ movhi
	strb	r3, [r4, #50]
	b	.L74
.L75:
	mov	r7, r4
	ldr	r8, [r7], #8
.L120:
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cbz	r3, .L97
	cmp	r5, #1
	beq	.L98
.L97:
	cmp	r5, #3
	bne	.L72
	b	.L102
.L98:
	ldrb	r1, [r4, #51]	@ zero_extendqisi2
	ldr	r0, [r8]
	ldr	r2, [r4, #8]
	add	r1, r1, r3
	adds	r1, r1, #1
	and	r9, r1, #1
	ldr	r3, [r4]
	mov	r1, r9
	cbz	r0, .L90
	cmp	r9, #0
	bne	.L90
	cmp	r2, r0
	ldrb	r5, [r3, #29]	@ zero_extendqisi2
	bls	.L91
	add	r0, r3, #28
	add	ip, r3, #32
.L92:
	ldrb	r5, [r0, #1]!	@ zero_extendqisi2
	cbz	r5, .L90
	ldrh	lr, [r4, #52]
	cmp	lr, r5
	beq	.L102
	cmp	r0, ip
	bne	.L92
.L90:
	ldr	r3, [r3, #36]
	mov	r0, r4
	blx	r3
	ldr	fp, [r4]
	ldrh	r10, [r4, #52]
	ldrb	r3, [fp, #29]	@ zero_extendqisi2
	cmp	r3, r10
	mov	r5, r0
	bcc	.L131
	cbz	r0, .L129
	ldrb	r1, [r4, #49]	@ zero_extendqisi2
	movs	r2, #1
	mov	r0, r7
	bl	consume_samples
	strb	r0, [r4, #49]
	cmp	r9, #0
	beq	.L120
	ldrb	r3, [fp, #29]	@ zero_extendqisi2
	cmp	r3, r10
	bne	.L120
	ldr	r3, [r8]
	cmp	r3, #0
	bne	.L120
.L102:
	mov	r0, r4
	bl	infrared_common_decoder_check_ready
	mov	r6, r0
	cmp	r0, #0
	bne	.L74
	ldr	r3, [r4]
	ldrb	r2, [r3, #29]	@ zero_extendqisi2
	ldrh	r3, [r4, #52]
	cmp	r2, r3
	bne	.L72
	strb	r0, [r4, #48]
	b	.L72
.L91:
	ldrh	r0, [r4, #52]
	cmp	r0, r5
	bne	.L90
.L129:
	mov	r0, r4
	bl	infrared_common_decoder_reset_state
	b	.L74
.L76:
	ldr	r3, [r4]
	mov	r0, r4
	ldr	r3, [r3, #40]
	blx	r3
	cmp	r0, #0
	beq	.L129
	cmp	r0, #3
	bne	.L72
	movs	r3, #1
	strb	r3, [r4, #44]
	add	r6, r4, #32
	b	.L72
	.size	infrared_common_decode, .-infrared_common_decode
@ The same code is also used as:
	.global	infrared_common_encoder_free
	.thumb_set	infrared_common_encoder_free, infrared_common_decoder_free
