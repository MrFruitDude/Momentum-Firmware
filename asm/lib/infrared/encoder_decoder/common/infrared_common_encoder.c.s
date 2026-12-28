@ Main firmware build of lib/infrared/encoder_decoder/common/infrared_common_encoder.c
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
	.file	"infrared_common_encoder.c"
	.text
	.section	.text.infrared_common_encode_manchester,"ax",%progbits
	.align	1
	.global	infrared_common_encode_manchester
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_encode_manchester, %function
infrared_common_encode_manchester:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrb	r3, [r0, #7]	@ zero_extendqisi2
	ldr	r7, [r0]
	add	r4, r0, r3, lsr #3
	and	r5, r3, #7
	ldrb	r4, [r4, #20]	@ zero_extendqisi2
	asrs	r4, r4, r5
	ldr	r5, [r0, #12]
	and	r5, r5, #1
	and	r4, r4, #1
	eor	r6, r5, #1
	eor	ip, r4, r6
	strb	ip, [r2]
	ldrh	r2, [r7, #12]
	str	r2, [r1]
	cbnz	r5, .L2
	adds	r3, r3, #1
.L4:
	strb	r3, [r0, #7]
	b	.L3
.L2:
	cmp	r4, r6
	beq	.L3
	ldrb	r2, [r0, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	cmp	r3, r2
	beq	.L4
.L3:
	movs	r0, #1
	pop	{r4, r5, r6, r7, pc}
	.size	infrared_common_encode_manchester, .-infrared_common_encode_manchester
	.section	.text.infrared_common_encode_pdwm,"ax",%progbits
	.align	1
	.global	infrared_common_encode_pdwm
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_encode_pdwm, %function
infrared_common_encode_pdwm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrb	r3, [r0, #7]	@ zero_extendqisi2
	ldr	r6, [r0]
	add	r4, r0, r3, lsr #3
	and	r5, r3, #7
	ldrb	r4, [r4, #20]	@ zero_extendqisi2
	ldrh	ip, [r6, #14]
	ldrh	r7, [r6, #18]
	asrs	r4, r4, r5
	ldr	r5, [r0, #12]
	ands	r5, r5, #1
	and	r4, r4, #1
	beq	.L6
	cbz	r4, .L7
	ldrh	r4, [r6, #12]
.L8:
	str	r4, [r1]
	cmp	ip, r7
	mov	r1, #1
	strb	r1, [r2]
	bne	.L10
	add	r3, r3, r1
.L14:
	strb	r3, [r0, #7]
.L10:
	movs	r0, #1
	pop	{r4, r5, r6, r7, pc}
.L7:
	ldrh	r4, [r6, #16]
	b	.L8
.L6:
	cmp	r4, #0
	ite	eq
	moveq	r6, r7
	movne	r6, ip
	cmp	ip, r7
	str	r6, [r1]
	strb	r5, [r2]
	beq	.L10
	adds	r3, r3, #1
	b	.L14
	.size	infrared_common_encode_pdwm, .-infrared_common_encode_pdwm
	.section	.text.infrared_common_encode,"ax",%progbits
	.align	1
	.global	infrared_common_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_encode, %function
infrared_common_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r2
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r3, [r0]
	mov	r4, r0
	mov	r5, r1
	cmp	r2, #3
	bhi	.L16
	tbb	[pc, r2]
.L18:
	.byte	(.L21-.L18)/2
	.byte	(.L20-.L18)/2
	.byte	(.L19-.L18)/2
	.byte	(.L17-.L18)/2
	.p2align 1
.L21:
	ldr	r3, [r3, #4]
	str	r3, [r5]
	movs	r2, #0
	movs	r3, #1
	strb	r2, [r6]
	strb	r3, [r0, #4]
	ldr	r3, [r0, #12]
	adds	r3, r3, #1
	strd	r2, r3, [r0, #8]
.L16:
	movs	r0, #1
.L22:
	pop	{r4, r5, r6, pc}
.L20:
	ldrh	r1, [r3, #8]
	cbz	r1, .L23
	ldr	r2, [r0, #12]
	cmp	r2, #1
	ittte	ne
	ldrhne	r3, [r3, #10]
	strne	r3, [r5]
	movne	r3, #0
	streq	r1, [r5]
	ittt	ne
	strbne	r3, [r6]
	movne	r3, #2
	strbne	r3, [r0, #4]
	ldr	r3, [r0, #12]
	it	eq
	strbeq	r2, [r6]
	adds	r3, r3, #1
	str	r3, [r0, #12]
	ldr	r2, [r5]
	ldr	r3, [r0, #8]
	add	r3, r3, r2
	str	r3, [r0, #8]
	b	.L16
.L23:
	movs	r2, #2
	strb	r2, [r0, #4]
.L19:
	ldr	r3, [r3, #48]
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	blx	r3
	ldr	r3, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4, #12]
	ldr	r2, [r5]
	ldr	r3, [r4, #8]
	add	r3, r3, r2
	str	r3, [r4, #8]
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L26
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbnz	r3, .L27
.L26:
	cmp	r0, #2
	bne	.L22
.L27:
	ldr	r3, [r4]
	ldr	r3, [r3, #52]
	cbnz	r3, .L29
	strd	r3, r3, [r4, #8]
	strb	r3, [r4, #7]
	strb	r3, [r4, #5]
.L28:
	strb	r3, [r4, #4]
	movs	r0, #2
	b	.L22
.L29:
	movs	r3, #3
	b	.L28
.L17:
	mov	r2, r6
	mov	r1, r5
	ldr	r3, [r3, #52]
	pop	{r4, r5, r6, lr}
	bx	r3
	.size	infrared_common_encode, .-infrared_common_encode
	.section	.text.infrared_common_encoder_alloc,"ax",%progbits
	.align	1
	.global	infrared_common_encoder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_encoder_alloc, %function
infrared_common_encoder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0, #29]	@ zero_extendqisi2
	ands	r2, r3, #7
	it	ne
	movne	r2, #1
	add	r2, r2, r3, lsr #3
	add	r4, r2, #56
	mov	r6, r0
	mov	r0, r4
	bl	malloc
	mov	r5, r0
	mov	r2, r4
	movs	r1, #0
	bl	memset
	str	r6, [r5]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	.size	infrared_common_encoder_alloc, .-infrared_common_encoder_alloc
	.section	.text.infrared_common_encoder_free,"ax",%progbits
	.align	1
	.global	infrared_common_encoder_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_encoder_free, %function
infrared_common_encoder_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	infrared_common_encoder_free, .-infrared_common_encoder_free
	.section	.text.infrared_common_encoder_reset,"ax",%progbits
	.align	1
	.global	infrared_common_encoder_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_common_encoder_reset, %function
infrared_common_encoder_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	movs	r1, #0
	strb	r1, [r0, #7]
	strh	r1, [r0, #4]	@ movhi
	strd	r1, r1, [r0, #8]
	ldr	r3, [r0], #20
	ldrb	r2, [r3, #30]	@ zero_extendqisi2
	ldrb	r4, [r3, #31]	@ zero_extendqisi2
	cmp	r2, r4
	it	cc
	movcc	r2, r4
	ldrb	r4, [r3, #32]	@ zero_extendqisi2
	ldrb	r3, [r3, #29]	@ zero_extendqisi2
	cmp	r2, r4
	it	cc
	movcc	r2, r4
	cmp	r2, r3
	it	cc
	movcc	r2, r3
	ands	r3, r2, #7
	it	ne
	movne	r3, #1
	ldr	r4, [sp], #4
	add	r2, r3, r2, lsr #3
	b	memset
	.size	infrared_common_encoder_reset, .-infrared_common_encoder_reset
