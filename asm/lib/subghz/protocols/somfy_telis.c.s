@ Main firmware build of lib/subghz/protocols/somfy_telis.c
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
	.file	"somfy_telis.c"
	.text
	.section	.text.subghz_protocol_encoder_somfy_telis_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_telis_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_telis_stop, %function
subghz_protocol_encoder_somfy_telis_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_somfy_telis_stop, .-subghz_protocol_encoder_somfy_telis_stop
	.section	.text.subghz_protocol_encoder_somfy_telis_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_telis_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_telis_yield, %function
subghz_protocol_encoder_somfy_telis_yield:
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
	.size	subghz_protocol_encoder_somfy_telis_yield, .-subghz_protocol_encoder_somfy_telis_yield
	.section	.rodata.subghz_protocol_encoder_somfy_telis_alloc.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"Somfy Telis\000"
	.section	.text.subghz_protocol_encoder_somfy_telis_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_telis_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_telis_alloc, %function
subghz_protocol_encoder_somfy_telis_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L14
	str	r3, [r0]
	ldr	r3, .L14+4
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
	mov	r0, r4
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	subghz_protocol_somfy_telis
	.word	.LC17
	.size	subghz_protocol_encoder_somfy_telis_alloc, .-subghz_protocol_encoder_somfy_telis_alloc
	.section	.text.subghz_protocol_decoder_somfy_telis_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_alloc, %function
subghz_protocol_decoder_somfy_telis_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L17
	str	r2, [r0]
	ldr	r2, .L17+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L18:
	.align	2
.L17:
	.word	subghz_protocol_somfy_telis
	.word	.LC17
	.size	subghz_protocol_decoder_somfy_telis_alloc, .-subghz_protocol_decoder_somfy_telis_alloc
	.section	.text.subghz_protocol_encoder_somfy_telis_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_telis_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_telis_free, %function
subghz_protocol_encoder_somfy_telis_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_somfy_telis_free, .-subghz_protocol_encoder_somfy_telis_free
	.section	.text.subghz_protocol_decoder_somfy_telis_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_free, %function
subghz_protocol_decoder_somfy_telis_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_somfy_telis_free, .-subghz_protocol_decoder_somfy_telis_free
	.section	.text.subghz_protocol_decoder_somfy_telis_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_serialize, %function
subghz_protocol_decoder_somfy_telis_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_somfy_telis_serialize, .-subghz_protocol_decoder_somfy_telis_serialize
	.section	.rodata.subghz_protocol_somfy_telis_gen_data.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC19:
	.ascii	"SubGhzProtocolSomfyTelis\000"
	.section	.text.subghz_protocol_somfy_telis_gen_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_somfy_telis_gen_data, %function
subghz_protocol_somfy_telis_gen_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r4, r0
	strb	r1, [sp, #7]
	ldrd	r1, r5, [r0, #32]
	lsrs	r3, r1, #8
	orr	r3, r3, r5, lsl #24
	eors	r3, r3, r1
	eor	r5, r5, r5, lsr #8
	mov	r7, r2
	cbnz	r2, .L23
	ubfx	r2, r5, #12, #4
	strb	r2, [r0, #54]
	strb	r2, [sp, #7]
	lsrs	r2, r3, #24
	orr	r2, r2, r5, lsl #8
	uxth	r2, r2
	bic	r3, r3, #-16777216
	str	r2, [r0, #56]
	str	r3, [r0, #48]
.L23:
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L24
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L24:
	bl	subghz_custom_btn_get
	mov	r6, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r6, .L25
	cmp	r6, #1
	bne	.L26
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L25
	tbb	[pc, r2]
.L29:
	.byte	(.L43-.L29)/2
	.byte	(.L28-.L29)/2
	.byte	(.L25-.L29)/2
	.byte	(.L28-.L29)/2
	.byte	(.L25-.L29)/2
	.byte	(.L25-.L29)/2
	.byte	(.L25-.L29)/2
	.byte	(.L28-.L29)/2
	.p2align 1
.L26:
	cmp	r6, #2
	bne	.L30
	cmp	r0, #4
	beq	.L43
	bhi	.L31
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #4
.L25:
	add	r0, sp, #7
	strb	r3, [sp, #7]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L33
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L63
	ldr	r1, .L63+4
	movs	r0, #5
	bl	furi_log_print_format
.L33:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L63+8
	cmp	r0, r3
	beq	.L34
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L35
	ldr	r6, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r6
	cmp	r0, #65536
	bcc	.L36
.L37:
	movs	r3, #0
.L62:
	str	r3, [r4, #56]
.L35:
	cmp	r7, #0
	bne	.L48
	ubfx	r5, r5, #16, #8
.L39:
	ldrh	r2, [r4, #56]
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	strb	r5, [sp, #8]
	rev16	r2, r2
	strh	r2, [sp, #10]	@ movhi
	ldr	r2, [r4, #48]
	strb	r2, [sp, #14]
	lsrs	r1, r2, #16
	lsls	r3, r3, #4
	uxtb	r3, r3
	strb	r1, [sp, #12]
	add	r0, sp, #8
	lsrs	r1, r2, #8
	movs	r2, #0
	strb	r1, [sp, #13]
	strb	r3, [sp, #9]
	mov	r6, r0
	mov	r1, r2
.L40:
	ldrb	r5, [r6], #1	@ zero_extendqisi2
	adds	r2, r2, #1
	uxtb	r2, r2
	eor	r5, r5, r5, lsr #4
	cmp	r2, #7
	eor	r1, r1, r5
	bne	.L40
	and	r1, r1, #15
	orrs	r3, r3, r1
	strb	r3, [sp, #9]
	mov	r2, r0
	movs	r3, #1
.L41:
	ldrb	r1, [r2, #1]	@ zero_extendqisi2
	ldrb	r5, [r2]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	eors	r1, r1, r5
	cmp	r3, #7
	strb	r1, [r2, #1]!
	bne	.L41
	movs	r2, #0
	mov	r1, r2
	mov	r3, r2
.L42:
	adds	r2, r2, #1
	ldrb	r5, [r0], #1	@ zero_extendqisi2
	uxtb	r2, r2
	lsls	r3, r3, #8
	cmp	r2, #7
	orr	r3, r3, r1, lsr #24
	orr	r1, r5, r1, lsl #8
	bne	.L42
	movs	r0, #1
	strd	r1, r3, [r4, #32]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L31:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L25
.L30:
	cmp	r6, #3
	bne	.L25
	cmp	r0, #4
	beq	.L46
	bhi	.L32
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #8
	b	.L25
.L32:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L25
.L28:
	movs	r3, #1
	b	.L25
.L43:
	movs	r3, #2
	b	.L25
.L46:
	movs	r3, #8
	b	.L25
.L36:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L62
.L34:
	ldr	r3, [r4, #56]
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L37
	cbz	r3, .L38
	movw	r1, #65534
	cmp	r3, r1
	beq	.L38
	str	r1, [r4, #56]
	b	.L35
.L38:
	str	r2, [r4, #56]
	b	.L35
.L48:
	movs	r5, #167
	b	.L39
.L64:
	.align	2
.L63:
	.word	.LC18
	.word	.LC19
	.word	-2147483647
	.size	subghz_protocol_somfy_telis_gen_data, .-subghz_protocol_somfy_telis_gen_data
	.section	.text.subghz_protocol_decoder_somfy_telis_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_reset, %function
subghz_protocol_decoder_somfy_telis_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	add	r2, r0, #90
	movs	r1, #8
	ldrb	r0, [r0, #90]	@ zero_extendqisi2
	b	manchester_advance
	.size	subghz_protocol_decoder_somfy_telis_reset, .-subghz_protocol_decoder_somfy_telis_reset
	.section	.text.subghz_protocol_decoder_somfy_telis_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_feed, %function
subghz_protocol_decoder_somfy_telis_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	cmp	r3, #4
	bhi	.L66
	tbb	[pc, r3]
.L69:
	.byte	(.L72-.L69)/2
	.byte	(.L71-.L69)/2
	.byte	(.L70-.L69)/2
	.byte	(.L66-.L69)/2
	.byte	(.L68-.L69)/2
	.p2align 1
.L72:
	cbz	r1, .L66
	cmp	r2, #2560
	ite	cc
	rsbcc	r2, r2, #2560
	subcs	r2, r2, #2560
	cmp	r2, #1000
	bcs	.L66
	movs	r3, #2
	str	r3, [r4, #16]
	ldrh	r3, [r4, #88]
.L116:
	adds	r3, r3, #1
	strh	r3, [r4, #88]	@ movhi
	b	.L66
.L70:
	cbnz	r1, .L75
	cmp	r2, #2560
	ite	cc
	rsbcc	r2, r2, #2560
	subcs	r2, r2, #2560
	cmp	r2, #1000
	bcs	.L75
	movs	r3, #1
.L117:
	str	r3, [r4, #16]
	b	.L66
.L75:
	movs	r3, #0
	strh	r3, [r4, #88]	@ movhi
	b	.L117
.L71:
	cbz	r1, .L66
	cmp	r2, #2560
	ldrh	r3, [r4, #88]
	bcs	.L78
	rsb	r2, r2, #2560
	cmp	r2, #1000
	bcc	.L79
.L66:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L78:
	sub	r1, r2, #2560
	cmp	r1, #1000
	bcs	.L80
.L79:
	movs	r2, #2
	str	r2, [r4, #16]
	b	.L116
.L80:
	cmp	r3, #1
	bls	.L66
	cmp	r2, #4480
	ite	cc
	rsbcc	r2, r2, #4480
	subcs	r2, r2, #4480
	cmp	r2, #1000
	bcs	.L66
	movs	r3, #4
	movs	r5, #0
	str	r3, [r4, #16]
	add	r6, r4, #90
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	strb	r5, [r4, #32]
	mov	r3, r5
	mov	r2, r6
	strh	r5, [r4, #88]	@ movhi
	movs	r1, #8
	bl	manchester_advance
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	movs	r1, #6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	manchester_advance
.L68:
	cmp	r1, #0
	bne	.L83
	cmp	r2, #640
	bcs	.L84
	rsb	r2, r2, #640
	cmp	r2, #249
	bls	.L85
.L86:
	movs	r3, #0
	b	.L117
.L84:
	sub	r3, r2, #640
	cmp	r3, #249
	bls	.L85
	cmp	r2, #1280
	bcs	.L87
	rsb	r2, r2, #1280
	cmp	r2, #249
	bhi	.L86
.L99:
	movs	r1, #4
	b	.L85
.L87:
	sub	r2, r2, #1280
	cmp	r2, #249
	bls	.L99
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #56
	bne	.L89
	ldrd	lr, ip, [r4, #24]
	eor	r0, ip, ip, lsr #8
	lsr	r5, lr, #8
	orr	r5, r5, ip, lsl #24
	ubfx	r8, r0, #8, #4
	bic	r0, r0, #-16777216
	eor	r5, r5, lr
	bic	r0, r0, #3840
	mov	r2, r1
	mov	r6, r1
.L90:
	adds	r3, r2, #4
	rsb	r9, r2, #28
	sub	r7, r2, #28
	lsl	r9, r0, r9
	lsr	r3, r5, r3
	orr	r3, r3, r9
	lsr	r7, r0, r7
	rsb	r10, r2, #32
	orrs	r3, r3, r7
	sub	r9, r2, #32
	lsr	r7, r5, r2
	lsl	r10, r0, r10
	orr	r7, r7, r10
	lsr	r9, r0, r9
	orr	r7, r7, r9
	eors	r3, r3, r7
	adds	r2, r2, #8
	eors	r3, r3, r6
	cmp	r2, #56
	uxtb	r6, r3
	bne	.L90
	and	r6, r6, #15
	cmp	r1, #0
	it	eq
	cmpeq	r8, r6
	bne	.L89
	ldr	r3, [r4, #4]
	strh	r2, [r4, #68]	@ movhi
	strd	lr, ip, [r4, #48]
	cbz	r3, .L89
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L89:
	movs	r5, #0
	movs	r2, #0
	movs	r3, #0
	add	r6, r4, #90
	strd	r2, [r4, #24]
	movs	r1, #8
	mov	r3, r5
	mov	r2, r6
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	strb	r5, [r4, #32]
	bl	manchester_advance
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	movs	r1, #6
	bl	manchester_advance
	str	r5, [r4, #16]
	b	.L66
.L83:
	cmp	r2, #640
	bcs	.L92
	rsb	r2, r2, #640
	cmp	r2, #249
	bhi	.L86
.L101:
	movs	r1, #2
	b	.L85
.L92:
	sub	r3, r2, #640
	cmp	r3, #249
	bls	.L101
	cmp	r2, #1280
	ite	cc
	rsbcc	r2, r2, #1280
	subcs	r2, r2, #1280
	cmp	r2, #249
	bhi	.L86
	movs	r1, #6
.L85:
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #90
	bl	manchester_advance
	cmp	r0, #0
	beq	.L66
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	adds	r3, r3, r3
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #32]
	b	.L66
	.size	subghz_protocol_decoder_somfy_telis_feed, .-subghz_protocol_decoder_somfy_telis_feed
	.section	.text.subghz_protocol_decoder_somfy_telis_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_get_hash_data, %function
subghz_protocol_decoder_somfy_telis_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_somfy_telis_get_hash_data, .-subghz_protocol_decoder_somfy_telis_get_hash_data
	.section	.text.subghz_protocol_decoder_somfy_telis_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_deserialize, %function
subghz_protocol_decoder_somfy_telis_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #56
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_somfy_telis_deserialize, .-subghz_protocol_decoder_somfy_telis_deserialize
	.section	.rodata.subghz_protocol_decoder_somfy_telis_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC21:
	.ascii	"%s %db\015\012Key:0x%lX%08lX\015\012Sn:0x%06lX \015"
	.ascii	"\012Cnt:%04lX\015\012Btn:%X - %s\015\012\000"
	.section	.text.subghz_protocol_decoder_somfy_telis_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_telis_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_telis_get_string, %function
subghz_protocol_decoder_somfy_telis_get_string:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	ldrd	r1, r2, [r0, #48]
	lsrs	r3, r1, #8
	orr	r3, r3, r2, lsl #24
	eor	r2, r2, r2, lsr #8
	eors	r3, r3, r1
	ubfx	r1, r2, #12, #4
	strb	r1, [r0, #70]
	lsrs	r1, r3, #24
	orr	r1, r1, r2, lsl #8
	uxth	r1, r1
	bic	r3, r3, #-16777216
	sub	sp, sp, #92
	str	r1, [r0, #72]
	str	r3, [r0, #64]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L121
	ldrb	r0, [r4, #70]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L121:
	movs	r0, #3
	bl	subghz_custom_btn_set_max
	ldr	r3, .L124
	ldr	r5, .L124+4
	ldrb	r7, [r4, #70]	@ zero_extendqisi2
	ldr	ip, [r4, #72]
	str	ip, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	mov	r2, #260
	strb	r7, [r3, #11]
	strh	r2, [r3, #14]	@ movhi
	ldmia	r5!, {r0, r1, r2, r3}
	ldr	lr, [r4, #40]
	ldrh	r8, [r4, #68]
	ldr	fp, [r4, #64]
	ldrd	r10, r9, [r4, #48]
	add	r4, sp, #24
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	cmp	r7, #15
	ittet	ls
	addls	r3, sp, #88
	addls	r3, r3, r7, lsl #2
	ldrhi	r3, .L124+8
	ldrls	r3, [r3, #-64]
	ldr	r1, .L124+12
	strd	r7, r3, [sp, #16]
	strd	fp, ip, [sp, #8]
	strd	r9, r10, [sp]
	mov	r3, r8
	mov	r2, lr
	mov	r0, r6
	bl	furi_string_cat_printf
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L125:
	.align	2
.L124:
	.word	subghz_block_generic_global
	.word	.LANCHOR0
	.word	.LC0
	.word	.LC21
	.size	subghz_protocol_decoder_somfy_telis_get_string, .-subghz_protocol_decoder_somfy_telis_get_string
	.section	.rodata.subghz_protocol_encoder_somfy_telis_deserialize.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"Deserialize error\000"
.LC23:
	.ascii	"Repeat\000"
.LC24:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC25:
	.ascii	"Rewind error\000"
.LC26:
	.ascii	"Key\000"
.LC27:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_somfy_telis_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_telis_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_telis_deserialize, %function
subghz_protocol_encoder_somfy_telis_deserialize:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r4, r0
	adds	r0, r0, #24
	str	r1, [sp, #8]
	bl	subghz_block_generic_deserialize
	mov	fp, r0
	cbz	r0, .L127
	ldr	r2, .L162
.L161:
	ldr	r1, .L162+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	fp, #-1
.L126:
	mov	r0, fp
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L127:
	ldr	r1, .L162+8
	ldr	r0, [sp, #8]
	add	r2, r4, #8
	movs	r3, #1
	bl	flipper_format_read_uint32
	ldrb	r1, [r4, #54]	@ zero_extendqisi2
	mov	r2, fp
	mov	r0, r4
	bl	subghz_protocol_somfy_telis_gen_data
	cmp	r0, #0
	beq	.L129
	ldr	r3, [r4, #20]
	ldr	r2, .L162+12
	ldr	r0, .L162+16
	ldr	r1, .L162+20
	ldr	r8, .L162+56
	str	r8, [r3, #28]
	strd	r0, r2, [r3]
	ldr	r2, .L162+24
	strd	r1, r2, [r3, #8]
	strd	r1, r2, [r3, #16]
	add	r2, r2, #1073741824
	addw	r2, r2, #1990
	str	r2, [r3, #24]
	ldrb	r2, [r4, #52]	@ zero_extendqisi2
	subs	r2, r2, #1
	str	r2, [sp, #12]
	mov	r6, r2
	movs	r5, #8
.L130:
	add	r0, r5, #1073741824
	subs	r0, r0, #1
	add	r2, r3, r0, lsl #2
	lsl	ip, r0, #2
	ldrb	r7, [r2, #3]	@ zero_extendqisi2
	adds	r1, r6, #1
	add	lr, ip, #4
	and	r7, r7, #192
	add	r2, r5, #1
	add	ip, ip, #8
	bne	.L136
	cmp	r7, #64
	bne	.L137
	ldr	r2, [r3, r0, lsl #2]
	ubfx	r1, r2, #0, #30
	add	r1, r1, #30336
	adds	r1, r1, #79
	bfi	r2, r1, #0, #30
	str	r2, [r3, r0, lsl #2]
	mov	r2, r5
.L138:
	ldr	lr, .L162+56
	mov	r10, #2
.L139:
	add	r1, r3, r2, lsl #2
	add	r0, r3, #56
	add	r0, r0, r2, lsl #2
	mov	r5, r1
.L140:
	ldr	r6, .L162+20
	str	r6, [r1]
	add	r6, r6, #-1073741824
	str	r6, [r1, #4]
	adds	r1, r1, #8
	cmp	r0, r1
	bne	.L140
	ldr	r1, .L162+28
	str	r1, [r5, #56]
	str	lr, [r5, #60]
	ldr	r5, [sp, #12]
	adds	r2, r2, #16
.L141:
	add	r0, r2, #1073741824
	subs	r0, r0, #1
	add	ip, r3, r0, lsl #2
	adds	r1, r5, #1
	ldrb	r6, [ip, #3]	@ zero_extendqisi2
	lsl	r7, r0, #2
	and	r6, r6, #192
	bne	.L147
	cmp	r6, #64
	bne	.L148
	ldr	r1, [r3, r0, lsl #2]
	ubfx	r5, r1, #0, #30
	add	r5, r5, #30336
	adds	r5, r5, #79
	bfi	r1, r5, #0, #30
	str	r1, [r3, r0, lsl #2]
.L149:
	cmp	r10, #1
	beq	.L150
	mov	r10, #1
	b	.L139
.L136:
	ldr	r1, [r4, #32]
	lsrs	r1, r1, r6
	str	r1, [sp, #4]
	ldr	r1, [r4, #36]
	rsb	r10, r6, #32
	lsl	r10, r1, r10
	ldr	r1, [sp, #4]
	orr	r1, r1, r10
	str	r1, [sp, #4]
	ldr	r1, [r4, #36]
	sub	r9, r6, #32
	lsr	r9, r1, r9
	ldr	r1, [sp, #4]
	orr	r1, r1, r9
	str	r1, [sp, #4]
	lsls	r1, r1, #31
	bpl	.L131
	cmp	r7, #64
	bne	.L132
	ldr	r1, [r3, r0, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	movs	r5, #2
.L135:
	ldr	r7, [r3, r0, lsl #2]
	lsls	r5, r5, #30
	bfi	r7, r1, #0, #30
	orr	r5, r5, #640
	str	r7, [r3, r0, lsl #2]
	str	r5, [r3, lr]
.L133:
	subs	r6, r6, #1
	mov	r5, r2
	b	.L130
.L132:
	ldr	r1, .L162+32
	str	r8, [r3, lr]
	adds	r2, r5, #2
	str	r1, [r3, ip]
	b	.L133
.L131:
	cmp	r7, #128
	bne	.L134
	ldr	r1, [r3, r0, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	movs	r5, #1
	b	.L135
.L134:
	ldr	r2, .L162+32
	str	r2, [r3, lr]
	str	r8, [r3, ip]
	adds	r2, r5, #2
	b	.L133
.L137:
	ldr	r1, .L162+36
	str	r1, [r3, lr]
	b	.L138
.L147:
	ldr	r1, [r4, #32]
	lsrs	r1, r1, r5
	str	r1, [sp, #4]
	ldr	r1, [r4, #36]
	rsb	r9, r5, #32
	lsl	r9, r1, r9
	ldr	r1, [sp, #4]
	orr	r1, r1, r9
	str	r1, [sp, #4]
	ldr	r1, [r4, #36]
	sub	r8, r5, #32
	lsr	r8, r1, r8
	ldr	r1, [sp, #4]
	orr	r1, r1, r8
	str	r1, [sp, #4]
	lsls	r1, r1, #31
	add	r7, r7, #4
	bpl	.L142
	cmp	r6, #64
	bne	.L143
	ldr	r1, [r3, r0, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	movs	r6, #2
.L146:
	ldr	ip, [r3, r0, lsl #2]
	lsls	r6, r6, #30
	bfi	ip, r1, #0, #30
	orr	r6, r6, #640
	str	ip, [r3, r0, lsl #2]
	str	r6, [r3, r7]
	adds	r2, r2, #1
.L144:
	subs	r5, r5, #1
	b	.L141
.L143:
	ldr	r1, .L162+32
	str	lr, [r3, r7]
	adds	r2, r2, #2
	str	r1, [ip, #8]
	b	.L144
.L142:
	cmp	r6, #128
	bne	.L145
	ldr	r1, [r3, r0, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	movs	r6, #1
	b	.L146
.L145:
	ldr	r1, .L162+32
	str	r1, [r3, r7]
	adds	r2, r2, #2
	str	lr, [ip, #8]
	b	.L144
.L148:
	ldr	r1, .L162+36
	str	r1, [ip, #4]
	adds	r2, r2, #1
	b	.L149
.L150:
	ldr	r3, [r4, #16]
	cmp	r3, r2
	bcs	.L151
	ldr	r2, .L162+40
	ldr	r1, .L162+4
	movs	r0, #2
	bl	furi_log_print_format
.L129:
	ldr	r0, [sp, #8]
	bl	flipper_format_rewind
	cbnz	r0, .L152
	ldr	r2, .L162+44
	b	.L161
.L151:
	str	r2, [r4, #16]
	b	.L129
.L152:
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	ldrd	r7, r6, [r4, #32]
	add	r5, sp, #24
.L153:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, r7, r3
	lsl	r0, r6, r0
	orrs	r2, r2, r0
	lsr	r1, r6, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r5, #-1]!
	bne	.L153
	ldr	r1, .L162+48
	ldr	r0, [sp, #8]
	movs	r3, #8
	add	r2, sp, #16
	bl	flipper_format_update_hex
	cbnz	r0, .L154
	ldr	r2, .L162+52
	b	.L161
.L154:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L126
.L163:
	.align	2
.L162:
	.word	.LC22
	.word	.LC19
	.word	.LC23
	.word	1073831389
	.word	-2147474233
	.word	-2147481088
	.word	1073744384
	.word	-2147479098
	.word	-2147483008
	.word	1073772239
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	1073742464
	.size	subghz_protocol_encoder_somfy_telis_deserialize, .-subghz_protocol_encoder_somfy_telis_deserialize
	.section	.text.subghz_protocol_somfy_telis_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_somfy_telis_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_somfy_telis_create_data, %function
subghz_protocol_somfy_telis_create_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	str	r2, [r0, #48]
	ldrh	r2, [sp, #16]
	str	r2, [r0, #56]
	movs	r2, #56
	mov	r5, r1
	strh	r2, [r0, #52]	@ movhi
	mov	r1, r3
	movs	r2, #1
	mov	r4, r0
	bl	subghz_protocol_somfy_telis_gen_data
	cbz	r0, .L165
	ldr	r2, [sp, #20]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
.L165:
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_somfy_telis_create_data, .-subghz_protocol_somfy_telis_create_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"My\000"
.LC2:
	.ascii	"Up\000"
.LC3:
	.ascii	"My+Up\000"
.LC4:
	.ascii	"Down\000"
.LC5:
	.ascii	"My+Down\000"
.LC6:
	.ascii	"Up+Down\000"
.LC7:
	.ascii	"0x07\000"
.LC8:
	.ascii	"Prog\000"
.LC9:
	.ascii	"Sun+Flag\000"
.LC10:
	.ascii	"Flag\000"
.LC11:
	.ascii	"0x0B\000"
.LC12:
	.ascii	"0x0C\000"
.LC13:
	.ascii	"0x0D\000"
.LC14:
	.ascii	"0x0E\000"
.LC15:
	.ascii	"0x0F\000"
	.global	subghz_protocol_somfy_telis
	.section	.rodata.subghz_protocol_somfy_telis,"a"
	.align	2
	.type	subghz_protocol_somfy_telis, %object
	.size	subghz_protocol_somfy_telis, 20
subghz_protocol_somfy_telis:
	.word	.LC17
	.byte	2
	.space	1
	.short	698
	.word	subghz_protocol_somfy_telis_encoder
	.word	subghz_protocol_somfy_telis_decoder
	.space	4
	.global	subghz_protocol_somfy_telis_encoder
	.section	.rodata.subghz_protocol_somfy_telis_encoder,"a"
	.align	2
	.type	subghz_protocol_somfy_telis_encoder, %object
	.size	subghz_protocol_somfy_telis_encoder, 20
subghz_protocol_somfy_telis_encoder:
	.word	subghz_protocol_encoder_somfy_telis_alloc
	.word	subghz_protocol_encoder_somfy_telis_free
	.word	subghz_protocol_encoder_somfy_telis_deserialize
	.word	subghz_protocol_encoder_somfy_telis_stop
	.word	subghz_protocol_encoder_somfy_telis_yield
	.global	subghz_protocol_somfy_telis_decoder
	.section	.rodata.subghz_protocol_somfy_telis_decoder,"a"
	.align	2
	.type	subghz_protocol_somfy_telis_decoder, %object
	.size	subghz_protocol_somfy_telis_decoder, 40
subghz_protocol_somfy_telis_decoder:
	.word	subghz_protocol_decoder_somfy_telis_alloc
	.word	subghz_protocol_decoder_somfy_telis_free
	.word	subghz_protocol_decoder_somfy_telis_feed
	.word	subghz_protocol_decoder_somfy_telis_reset
	.word	0
	.word	subghz_protocol_decoder_somfy_telis_get_string
	.word	subghz_protocol_decoder_somfy_telis_serialize
	.word	subghz_protocol_decoder_somfy_telis_deserialize
	.word	subghz_protocol_decoder_somfy_telis_get_hash_data
	.word	0
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC20:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
