@ Main firmware build of lib/subghz/protocols/secplus_v2.c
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
	.file	"secplus_v2.c"
	.text
	.section	.text.subghz_protocol_encoder_secplus_v2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v2_alloc, %function
subghz_protocol_encoder_secplus_v2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	mov	r2, #256
	movs	r1, #80
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_secplus_v2
	.size	subghz_protocol_encoder_secplus_v2_alloc, .-subghz_protocol_encoder_secplus_v2_alloc
	.section	.rodata.subghz_protocol_secplus_v2_mix_invet.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Invert FAIL\000"
.LC1:
	.ascii	"SubGhzProtocoSecPlusV2\000"
	.section	.text.subghz_protocol_secplus_v2_mix_invet,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_secplus_v2_mix_invet, %function
subghz_protocol_secplus_v2_mix_invet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cmp	r0, #10
	bhi	.L20
	tbb	[pc, r0]
.L22:
	.byte	(.L29-.L22)/2
	.byte	(.L32-.L22)/2
	.byte	(.L33-.L22)/2
	.byte	(.L20-.L22)/2
	.byte	(.L26-.L22)/2
	.byte	(.L21-.L22)/2
	.byte	(.L34-.L22)/2
	.byte	(.L20-.L22)/2
	.byte	(.L24-.L22)/2
	.byte	(.L23-.L22)/2
	.byte	(.L21-.L22)/2
	.p2align 1
.L29:
	ldrh	r3, [r1]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1]	@ movhi
.L32:
	ldrh	r3, [r1, #2]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1, #2]	@ movhi
.L23:
	movs	r0, #1
.L30:
	pop	{r3, pc}
.L26:
	ldrh	r3, [r1]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1]	@ movhi
.L34:
	ldrh	r3, [r1, #2]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1, #2]	@ movhi
.L33:
	ldrh	r3, [r1, #4]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1, #4]	@ movhi
	b	.L23
.L21:
	ldrh	r3, [r1]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1]	@ movhi
	b	.L33
.L24:
	ldrh	r3, [r1]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1]	@ movhi
	b	.L23
.L20:
	movs	r0, #2
	ldr	r2, .L35
	ldr	r1, .L35+4
	bl	furi_log_print_format
	movs	r0, #0
	b	.L30
.L36:
	.align	2
.L35:
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_secplus_v2_mix_invet, .-subghz_protocol_secplus_v2_mix_invet
	.section	.rodata.subghz_protocol_secplus_v2_decode_half.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Order FAIL\000"
@ Furi log format
.LC3:
	.ascii	"Roll_Array FAIL\000"
	.section	.text.subghz_protocol_secplus_v2_decode_half,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_secplus_v2_decode_half, %function
subghz_protocol_secplus_v2_decode_half:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	lsrs	r5, r0, #30
	orr	r5, r5, r1, lsl #2
	mov	r7, r2
	movs	r2, #0
	mov	r4, r1
	mov	r8, r3
	and	r5, r5, #15
	mov	lr, r2
	mov	ip, r2
	movs	r1, #29
.L38:
	rsb	r9, r1, #32
	sub	r6, r1, #32
	lsr	r3, r0, r1
	lsl	r9, r4, r9
	orr	r3, r3, r9
	lsr	r6, r4, r6
	orrs	r3, r3, r6
	and	r3, r3, #1
	orr	r3, r3, ip, lsl #1
	rsb	r9, r1, #33
	uxth	ip, r3
	subs	r3, r1, #1
	sub	r6, r1, #33
	lsl	r9, r4, r9
	lsr	r3, r0, r3
	orr	r3, r3, r9
	lsr	r6, r4, r6
	orrs	r3, r3, r6
	and	r3, r3, #1
	orr	r3, r3, lr, lsl #1
	subs	r6, r1, #2
	rsb	r9, r1, #34
	uxth	lr, r3
	lsr	r6, r0, r6
	sub	r3, r1, #34
	lsl	r9, r4, r9
	orr	r6, r6, r9
	lsr	r3, r4, r3
	orrs	r6, r6, r3
	and	r6, r6, #1
	orr	r6, r6, r2, lsl #1
	subs	r1, r1, #3
	uxth	r2, r6
	adds	r6, r1, #1
	bne	.L38
	mov	r1, sp
	mov	r0, r5
	strh	ip, [sp]	@ movhi
	strh	lr, [sp, #2]	@ movhi
	strh	r2, [sp, #4]	@ movhi
	bl	subghz_protocol_secplus_v2_mix_invet
	cmp	r0, #0
	beq	.L39
	ubfx	r1, r4, #2, #4
	ldrh	r2, [sp]
	ldrh	r3, [sp, #2]
	ldrh	r4, [sp, #4]
	cmp	r1, #10
	bhi	.L40
	tbb	[pc, r1]
.L42:
	.byte	(.L47-.L42)/2
	.byte	(.L46-.L42)/2
	.byte	(.L41-.L42)/2
	.byte	(.L40-.L42)/2
	.byte	(.L44-.L42)/2
	.byte	(.L45-.L42)/2
	.byte	(.L43-.L42)/2
	.byte	(.L40-.L42)/2
	.byte	(.L44-.L42)/2
	.byte	(.L43-.L42)/2
	.byte	(.L41-.L42)/2
	.p2align 1
.L43:
	strh	r2, [sp, #4]	@ movhi
.L69:
	strh	r4, [sp]	@ movhi
.L41:
	orr	r5, r5, r1, lsl #4
	movs	r3, #0
	lsrs	r1, r1, #2
	b	.L48
.L44:
	strh	r2, [sp, #2]	@ movhi
	strh	r3, [sp, #4]	@ movhi
	b	.L69
.L46:
	strh	r3, [sp]	@ movhi
	movs	r3, #0
	strh	r2, [sp, #4]	@ movhi
	strh	r4, [sp, #2]	@ movhi
	orr	r5, r5, #16
	mov	r1, r3
.L48:
	mov	r4, r7
	movs	r6, #1
	strb	r1, [r4], #1
	mvn	lr, #1
.L51:
	mul	r2, lr, r6
	adds	r6, r6, #1
	cmp	r6, #5
	add	r1, r2, #6
	bne	.L52
	ldrh	r1, [sp, #4]
	ubfx	r3, r1, #8, #2
	cmp	r3, #3
	strb	r3, [r4]
	beq	.L50
	adds	r7, r7, #5
	movs	r3, #8
.L53:
	subs	r3, r3, #2
	adds	r2, r3, #2
	bne	.L54
	ldrh	r2, [sp]
	ldrh	r3, [sp, #2]
	orr	r3, r3, r2, lsl #10
	str	r3, [r8]
	b	.L49
.L47:
	strh	r3, [sp, #4]	@ movhi
	strh	r4, [sp, #2]	@ movhi
	movs	r3, #0
	b	.L48
.L45:
	strh	r3, [sp]	@ movhi
	strh	r2, [sp, #2]	@ movhi
	orr	r5, r5, #80
	movs	r3, #0
	movs	r1, #1
	b	.L48
.L40:
	ldr	r2, .L70
.L68:
	ldr	r1, .L70+4
	movs	r0, #2
	bl	furi_log_print_format
.L39:
	movs	r0, #0
.L49:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L52:
	rsb	ip, r1, #32
	subs	r2, r2, #26
	lsr	r1, r5, r1
	lsl	ip, r3, ip
	orr	r1, r1, ip
	lsr	r2, r3, r2
	orrs	r1, r1, r2
	and	r1, r1, #3
	cmp	r1, #3
	strb	r1, [r4], #1
	bne	.L51
.L50:
	ldr	r2, .L70+8
	b	.L68
.L54:
	asr	r2, r1, r3
	and	r2, r2, #3
	cmp	r2, #3
	strb	r2, [r7], #1
	bne	.L53
	b	.L50
.L71:
	.align	2
.L70:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.size	subghz_protocol_secplus_v2_decode_half, .-subghz_protocol_secplus_v2_decode_half
	.section	.text.subghz_protocol_secplus_v2_encode_half,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_secplus_v2_encode_half, %function
subghz_protocol_secplus_v2_encode_half:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	ldrb	r5, [r0, #1]	@ zero_extendqisi2
	ldrb	r4, [r0, #3]	@ zero_extendqisi2
	ldrb	r2, [r0, #5]	@ zero_extendqisi2
	orr	r5, r5, r3, lsl #2
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	orr	r4, r4, r3, lsl #2
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	lsls	r2, r2, #6
	orr	r2, r2, r3, lsl #8
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	orrs	r3, r3, r2
	ldrb	r2, [r0, #6]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #4
	ldrb	r2, [r0, #7]	@ zero_extendqisi2
	ubfx	r6, r1, #10, #16
	orr	r3, r3, r2, lsl #2
	ubfx	r1, r1, #0, #10
	uxtb	r5, r5
	strh	r1, [sp, #2]	@ movhi
	uxtb	r4, r4
	strh	r3, [sp, #4]	@ movhi
	cmp	r5, #10
	bhi	.L73
	tbb	[pc, r5]
.L75:
	.byte	(.L80-.L75)/2
	.byte	(.L79-.L75)/2
	.byte	(.L74-.L75)/2
	.byte	(.L73-.L75)/2
	.byte	(.L77-.L75)/2
	.byte	(.L78-.L75)/2
	.byte	(.L76-.L75)/2
	.byte	(.L73-.L75)/2
	.byte	(.L77-.L75)/2
	.byte	(.L76-.L75)/2
	.byte	(.L74-.L75)/2
	.p2align 1
.L77:
	mov	r2, r3
	mov	r3, r1
	mov	r1, r6
.L89:
	mov	r6, r2
.L79:
	strh	r1, [sp, #4]	@ movhi
	mov	r0, r4
	mov	r1, sp
	strh	r3, [sp]	@ movhi
	strh	r6, [sp, #2]	@ movhi
	bl	subghz_protocol_secplus_v2_mix_invet
	cbz	r0, .L81
	movs	r0, #0
	ldrh	ip, [sp]
	ldrh	r7, [sp, #2]
	ldrh	r6, [sp, #4]
	movs	r1, #9
	mov	r3, r0
.L84:
	lsls	r2, r3, #3
	asr	lr, r7, r1
	asr	r3, ip, r1
	lsls	r3, r3, #2
	lsl	lr, lr, #1
	and	lr, lr, #2
	and	r3, r3, #4
	orr	r3, r3, lr
	asr	lr, r6, r1
	and	lr, lr, #1
	orr	r2, r2, r0, lsr #29
	orr	r3, r3, lr
	subs	r1, r1, #1
	orr	r0, r3, r0, lsl #3
	mov	r3, r2
	bcs	.L84
	lsrs	r1, r4, #2
	orr	r1, r1, r5, lsl #2
	orr	r0, r0, r4, lsl #30
	orrs	r1, r1, r2
	b	.L72
.L80:
	mov	r2, r3
	mov	r3, r6
	b	.L89
.L78:
	mov	r2, r3
	mov	r3, r1
.L88:
	mov	r1, r2
	b	.L79
.L74:
	mov	r2, r3
	mov	r3, r6
.L87:
	mov	r6, r1
	b	.L88
.L73:
	ldr	r2, .L90
	ldr	r1, .L90+4
	movs	r0, #2
	bl	furi_log_print_format
.L81:
	movs	r0, #0
	mov	r1, r0
.L72:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L76:
	mov	r2, r6
	b	.L87
.L91:
	.align	2
.L90:
	.word	.LC2
	.word	.LC1
	.size	subghz_protocol_secplus_v2_encode_half, .-subghz_protocol_secplus_v2_encode_half
	.section	.rodata.subghz_protocol_secplus_v2_remote_controller.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Rolling FAIL\000"
	.section	.text.subghz_protocol_secplus_v2_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_secplus_v2_remote_controller, %function
subghz_protocol_secplus_v2_remote_controller:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r4, #0
	sub	sp, sp, #60
	mov	r6, r3
	mov	r7, r2
	mov	r1, r4
	movs	r2, #14
	mov	r5, r0
	add	r0, sp, #40
	strd	r4, r4, [sp, #12]
	strd	r4, r4, [sp, #24]
	strb	r4, [sp, #20]
	strb	r4, [sp, #32]
	str	r4, [sp, #36]
	bl	memset
	add	r3, sp, #4
	add	r2, sp, #12
	mov	r0, r7
	mov	r1, r6
	bl	subghz_protocol_secplus_v2_decode_half
	cmp	r0, #0
	beq	.L96
	ldrd	r0, [r5, #8]
	add	r3, sp, #8
	add	r2, sp, #24
	bl	subghz_protocol_secplus_v2_decode_half
	cbz	r0, .L96
	ldrb	r3, [sp, #32]	@ zero_extendqisi2
	strb	r3, [sp, #36]
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	strb	r3, [sp, #37]
	ldrh	r3, [sp, #28]
	strh	r3, [sp, #38]	@ movhi
	ldrh	r3, [sp, #30]
	strh	r3, [sp, #40]	@ movhi
	ldrh	r3, [sp, #16]
	strh	r3, [sp, #42]	@ movhi
	ldrh	r3, [sp, #18]
	strh	r3, [sp, #44]	@ movhi
	ldrh	r3, [sp, #24]
	strh	r3, [sp, #46]	@ movhi
	ldrh	r3, [sp, #26]
	strh	r3, [sp, #48]	@ movhi
	ldrh	r3, [sp, #12]
	strh	r3, [sp, #50]	@ movhi
	ldrh	r3, [sp, #14]
	strh	r3, [sp, #52]	@ movhi
	mov	r0, r4
	add	r3, sp, #36
.L94:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	adds	r4, r4, #1
	add	r0, r0, r0, lsl #1
	cmp	r4, #18
	add	r0, r0, r2
	bne	.L94
	cmp	r0, #268435456
	bcc	.L95
	ldr	r2, .L106
	ldr	r1, .L106+4
	movs	r0, #2
	bl	furi_log_print_format
.L96:
	movs	r3, #0
	str	r3, [r5, #32]
	strb	r3, [r5, #30]
	b	.L97
.L95:
	movs	r2, #28
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [sp, #4]
	str	r0, [r5, #32]
	lsrs	r3, r2, #12
	strb	r3, [r5, #30]
	ldr	r3, [sp, #8]
	orr	r3, r3, r2, lsl #20
.L97:
	str	r3, [r5, #24]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L98
	ldrb	r0, [r5, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L98:
	movs	r0, #4
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	subghz_custom_btn_set_max
.L107:
	.align	2
.L106:
	.word	.LC4
	.word	.LC1
	.size	subghz_protocol_secplus_v2_remote_controller, .-subghz_protocol_secplus_v2_remote_controller
	.section	.rodata.subghz_protocol_secplus_v2_encode.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Button sucessfully changed to 0x%X\000"
	.section	.text.subghz_protocol_secplus_v2_encode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_secplus_v2_encode, %function
subghz_protocol_secplus_v2_encode:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #52
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L109
	ldrb	r0, [r4, #54]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L109:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L110
	subs	r5, r5, #1
	cmp	r5, #3
	bhi	.L110
	tbb	[pc, r5]
.L112:
	.byte	(.L115-.L112)/2
	.byte	(.L114-.L112)/2
	.byte	(.L113-.L112)/2
	.byte	(.L111-.L112)/2
	.p2align 1
.L115:
	cmp	r0, #128
	beq	.L133
	bhi	.L116
	and	r2, r0, #239
	cmp	r2, #104
.L147:
	it	eq
	moveq	r3, #128
.L110:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L121
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L148
	ldr	r1, .L148+4
	movs	r0, #5
	bl	furi_log_print_format
.L121:
	ldr	r5, [r4, #48]
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	movs	r6, #0
	lsrs	r7, r5, #20
	movs	r2, #14
	mov	r1, r6
	add	r0, sp, #32
	orr	r7, r7, r3, lsl #12
	str	r6, [sp, #28]
	bl	memset
	mov	r3, r6
	mvn	r2, #-268435456
	mov	r1, #240123904
	add	r0, r4, #56
	bl	subghz_block_counter_next
	ldr	r0, [r4, #56]
	movs	r2, #28
	mov	r1, r6
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r5, r5, #0, #20
	movs	r3, #17
	add	r1, sp, #28
	mov	ip, #3
.L122:
	udiv	r2, r0, ip
	add	r6, r2, r2, lsl #1
	subs	r0, r0, r6
	strb	r0, [r3, r1]
	subs	r3, r3, #1
	mov	r0, r2
	bcs	.L122
	ldrb	r3, [sp, #28]	@ zero_extendqisi2
	strb	r3, [sp, #24]
	ldrb	r3, [sp, #29]	@ zero_extendqisi2
	strb	r3, [sp, #12]
	ldrh	r3, [sp, #30]
	strh	r3, [sp, #20]	@ movhi
	ldrh	r3, [sp, #32]
	strh	r3, [sp, #22]	@ movhi
	ldrh	r3, [sp, #34]
	strh	r3, [sp, #8]	@ movhi
	ldrh	r3, [sp, #36]
	strh	r3, [sp, #10]	@ movhi
	ldrh	r3, [sp, #38]
	strh	r3, [sp, #16]	@ movhi
	ldrh	r3, [sp, #40]
	strh	r3, [sp, #18]	@ movhi
	ldrh	r3, [sp, #42]
	strh	r3, [sp, #4]	@ movhi
	mov	r1, r7
	ldrh	r3, [sp, #44]
	strh	r3, [sp, #6]	@ movhi
	add	r0, sp, #4
	bl	subghz_protocol_secplus_v2_encode_half
	orr	r1, r1, #15360
	strd	r0, r1, [r4, #72]
	mov	r1, r5
	add	r0, sp, #16
	bl	subghz_protocol_secplus_v2_encode_half
	orr	r1, r1, #15616
	strd	r0, r1, [r4, #32]
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L116:
	cmp	r0, #129
	beq	.L125
	cmp	r0, #226
	b	.L147
.L114:
	cmp	r0, #129
	beq	.L133
	bhi	.L117
	and	r2, r0, #239
	cmp	r2, #104
	beq	.L128
	cmp	r0, #128
.L146:
	it	eq
	moveq	r3, #129
	b	.L110
.L117:
	cmp	r0, #226
	b	.L146
.L113:
	cmp	r0, #129
	bhi	.L118
	cmp	r0, #103
	bls	.L110
	ldr	r2, .L148+8
	sub	r1, r0, #104
	uxtb	r1, r1
	lsrs	r2, r2, r1
	tst	r2, #1
	it	ne
	movne	r3, #226
	b	.L110
.L118:
	cmp	r0, #226
	it	eq
	moveq	r3, #104
	b	.L110
.L111:
	cmp	r0, #120
	beq	.L133
	bhi	.L119
	cmp	r0, #104
.L145:
	it	eq
	moveq	r3, #120
	b	.L110
.L119:
	cmp	r0, #129
	bhi	.L120
	tst	r0, #128
	it	ne
	movne	r3, #120
	b	.L110
.L120:
	cmp	r0, #226
	b	.L145
.L125:
	movs	r3, #128
	b	.L110
.L128:
	movs	r3, #129
	b	.L110
.L133:
	movs	r3, #104
	b	.L110
.L149:
	.align	2
.L148:
	.word	.LC5
	.word	.LC1
	.word	50397185
	.size	subghz_protocol_secplus_v2_encode, .-subghz_protocol_secplus_v2_encode
	.section	.rodata.subghz_protocol_encoder_secplus_v2_deserialize.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Secplus_packet_1\000"
@ Furi log format
.LC7:
	.ascii	"Secplus_packet_1\000"
.LC8:
	.ascii	"Key\000"
	.section	.text.subghz_protocol_encoder_secplus_v2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v2_deserialize, %function
subghz_protocol_encoder_secplus_v2_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r8, r0, #24
	mov	r4, r0
	movs	r2, #62
	mov	r0, r8
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cmp	r0, #0
	bne	.L150
	movs	r3, #8
	strd	r0, r0, [sp, #8]
	ldr	r1, .L161
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_read_hex
	cbnz	r0, .L152
	ldr	r2, .L161+4
	ldr	r1, .L161+8
	movs	r0, #2
	bl	furi_log_print_format
.L153:
	mvn	r5, #9
	b	.L150
.L152:
	ldrd	r2, r3, [r4, #72]
	add	r0, sp, #8
	mov	r1, r5
	mov	r7, r5
.L154:
	adds	r1, r1, #1
	ldrb	ip, [r0], #1	@ zero_extendqisi2
	uxtb	r1, r1
	lsls	r3, r3, #8
	cmp	r1, #8
	orr	r3, r3, r2, lsr #24
	orr	r2, ip, r2, lsl #8
	bne	.L154
	strd	r2, r3, [r4, #72]
	mov	r0, r8
	bl	subghz_protocol_secplus_v2_remote_controller
	mov	r0, r4
	bl	subghz_protocol_secplus_v2_encode
	mov	r8, #250
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	str	r8, [sp, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r2, [r4, #72]
	movs	r1, #0
	ldr	r0, [r4, #20]
	bl	subghz_block_upload_manchester
	ldr	r1, .L161+12
	bl	subghz_block_upload_pause
	str	r8, [sp, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r2, [r4, #32]
	movs	r1, #0
	bl	subghz_block_upload_manchester
	ldr	r1, .L161+12
	bl	subghz_block_upload_pause
	ldr	r3, [r4, #20]
	ldr	r1, .L161+16
	subs	r0, r0, r3
	asrs	r0, r0, #2
	str	r0, [r4, #16]
	ldrd	r2, [r4, #32]
	mov	r0, r6
	bl	subghz_block_update_hex64
	cbz	r0, .L156
	ldrd	r2, [r4, #72]
	ldr	r1, .L161
	mov	r0, r6
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L153
	movs	r3, #1
	str	r7, [r4, #12]
	strb	r3, [r4, #4]
.L150:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L156:
	mvn	r5, #7
	b	.L150
.L162:
	.align	2
.L161:
	.word	.LC6
	.word	.LC7
	.word	.LC1
	.word	68000
	.word	.LC8
	.size	subghz_protocol_encoder_secplus_v2_deserialize, .-subghz_protocol_encoder_secplus_v2_deserialize
	.section	.rodata.subghz_protocol_decoder_secplus_v2_serialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC9:
	.ascii	"Unable to add Secplus_packet_1\000"
	.section	.text.subghz_protocol_decoder_secplus_v2_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v2_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v2_serialize, %function
subghz_protocol_decoder_secplus_v2_serialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	movs	r3, #0
	strd	r3, r3, [sp]
	ldrd	ip, r7, [r5, #96]
	mov	r4, r0
	add	r5, sp, #8
.L164:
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
	bne	.L164
	cbnz	r4, .L163
	ldr	r1, .L167
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L163
	ldr	r2, .L167+4
	ldr	r1, .L167+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L163:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L168:
	.align	2
.L167:
	.word	.LC6
	.word	.LC9
	.word	.LC1
	.size	subghz_protocol_decoder_secplus_v2_serialize, .-subghz_protocol_decoder_secplus_v2_serialize
	.section	.text.subghz_protocol_decoder_secplus_v2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v2_alloc, %function
subghz_protocol_decoder_secplus_v2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L170
	movs	r1, #104
	b	subghz_block_decoder_alloc
.L171:
	.align	2
.L170:
	.word	subghz_protocol_secplus_v2
	.size	subghz_protocol_decoder_secplus_v2_alloc, .-subghz_protocol_decoder_secplus_v2_alloc
	.section	.rodata.subghz_protocol_decoder_secplus_v2_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Rewind error\000"
@ Furi log format
.LC11:
	.ascii	"Missing Secplus_packet_1\000"
	.section	.text.subghz_protocol_decoder_secplus_v2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v2_deserialize, %function
subghz_protocol_decoder_secplus_v2_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #62
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L173
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L175
	ldr	r2, .L182
.L181:
	ldr	r1, .L182+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L173:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L175:
	ldr	r1, .L182+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	strd	r4, r4, [sp]
	bl	flipper_format_read_hex
	cbnz	r0, .L177
	ldr	r2, .L182+12
	b	.L181
.L177:
	ldrd	r0, r3, [r5, #96]
	mov	r1, sp
	mov	r2, r4
.L178:
	adds	r2, r2, #1
	ldrb	r6, [r1], #1	@ zero_extendqisi2
	uxtb	r2, r2
	lsls	r3, r3, #8
	cmp	r2, #8
	orr	r3, r3, r0, lsr #24
	orr	r0, r6, r0, lsl #8
	bne	.L178
	strd	r0, r3, [r5, #96]
	b	.L173
.L183:
	.align	2
.L182:
	.word	.LC10
	.word	.LC1
	.word	.LC6
	.word	.LC11
	.size	subghz_protocol_decoder_secplus_v2_deserialize, .-subghz_protocol_decoder_secplus_v2_deserialize
	.section	.rodata.subghz_protocol_decoder_secplus_v2_get_string.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"%s %db\015\012Pk1:0x%lX%08lX\015\012Pk2:0x%lX%08lX\015"
	.ascii	"\012Sn:0x%08lX  Btn:0x%01X\015\012Cnt:%07lX\015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_secplus_v2_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v2_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v2_get_string, %function
subghz_protocol_decoder_secplus_v2_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrd	r2, [r0, #96]
	sub	sp, sp, #36
	mov	r4, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_secplus_v2_remote_controller
	ldr	r3, .L185
	ldr	r1, [r4, #72]
	str	r1, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #28
	strb	r2, [r3, #9]
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	mov	r0, #264
	ldrd	r7, r6, [r4, #48]
	strh	r0, [r3, #14]	@ movhi
	ldrd	r0, r3, [r4, #96]
	strd	r2, r1, [sp, #20]
	ldr	r2, [r4, #64]
	str	r3, [sp]
	strd	r0, r6, [sp, #4]
	strd	r7, r2, [sp, #12]
	ldr	r1, .L185+4
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L186:
	.align	2
.L185:
	.word	subghz_block_generic_global
	.word	.LC12
	.size	subghz_protocol_decoder_secplus_v2_get_string, .-subghz_protocol_decoder_secplus_v2_get_string
	.section	.text.subghz_protocol_decoder_secplus_v2_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v2_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v2_feed, %function
subghz_protocol_decoder_secplus_v2_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	cbz	r3, .L188
	cmp	r3, #1
	beq	.L189
.L187:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L188:
	cmp	r1, #0
	bne	.L187
	movw	r3, #64999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #64768
	subhi	r2, r2, #64768
	addls	r2, r2, #232
	subhi	r2, r2, #232
	movw	r3, #10999
	cmp	r2, r3
	bhi	.L187
	movs	r3, #1
	movs	r2, #0
	str	r3, [r0, #16]
	movs	r3, #0
	strd	r2, [r0, #24]
	strd	r2, [r0, #96]
	movs	r5, #0
	strb	r5, [r0, #32]
.L219:
	add	r6, r4, #88
	mov	r3, r5
	mov	r2, r6
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	movs	r1, #8
	bl	manchester_advance
	mov	r3, r5
	mov	r2, r6
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	movs	r1, #6
	bl	manchester_advance
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	mov	r1, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	manchester_advance
.L189:
	cmp	r1, #0
	bne	.L193
	cmp	r2, #249
	bhi	.L194
	rsb	r2, r2, #250
	cmp	r2, #109
	bls	.L195
.L196:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L187
.L194:
	sub	r3, r2, #250
	cmp	r3, #109
	bls	.L195
	cmp	r2, #500
	bcs	.L197
	rsb	r2, r2, #500
	cmp	r2, #109
	bhi	.L196
.L210:
	movs	r1, #4
	b	.L195
.L197:
	sub	r3, r2, #500
	cmp	r3, #109
	bls	.L210
	movw	r3, #1109
	cmp	r2, r3
	bls	.L196
	ldrb	r2, [r0, #32]	@ zero_extendqisi2
	cmp	r2, #62
	bne	.L199
	ldrd	r1, r3, [r0, #24]
	strh	r2, [r0, #68]	@ movhi
	bic	r2, r3, #49920
	bic	r2, r2, #255
	cmp	r2, #15360
	strd	r1, r3, [r0, #48]
	bne	.L199
	ands	r2, r3, #768
	bne	.L201
	strd	r1, r3, [r0, #96]
.L199:
	movs	r2, #0
	movs	r3, #0
	movs	r5, #0
	strd	r2, [r4, #24]
	strb	r5, [r4, #32]
	b	.L219
.L201:
	cmp	r2, #256
	bne	.L199
	ldrd	r3, r2, [r0, #96]
	orrs	r3, r3, r2
	beq	.L199
	ldr	r3, [r0, #4]
	cbz	r3, .L202
	ldr	r1, [r0, #8]
	blx	r3
.L202:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L199
.L193:
	cmp	r2, #249
	bhi	.L203
	rsb	r2, r2, #250
	cmp	r2, #109
	bhi	.L196
.L212:
	movs	r1, #2
	b	.L195
.L203:
	sub	r3, r2, #250
	cmp	r3, #109
	bls	.L212
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #109
	bhi	.L196
	movs	r1, #6
.L195:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L187
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	adds	r3, r3, r3
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #32]
	b	.L187
	.size	subghz_protocol_decoder_secplus_v2_feed, .-subghz_protocol_decoder_secplus_v2_feed
	.section	.text.subghz_protocol_secplus_v2_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_secplus_v2_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_secplus_v2_create_data, %function
subghz_protocol_secplus_v2_create_data:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L221
	mov	ip, #2
	.syntax unified
	sukima1540:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L221:
	str	r2, [r0, #48]
	strb	r3, [r0, #54]
	ldr	r2, [sp, #32]
	str	r2, [r0, #56]
	movs	r3, #62
	strh	r3, [r0, #52]	@ movhi
	bl	subghz_protocol_secplus_v2_encode
	add	r0, r4, #24
	ldr	r2, [sp, #36]
	mov	r1, r6
	bl	subghz_block_generic_serialize
	movs	r3, #0
	strd	r3, r3, [sp]
	ldrd	ip, r7, [r4, #72]
	mov	r5, r0
	add	r4, sp, #8
.L222:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, ip, r3
	lsl	r0, r7, r0
	orrs	r2, r2, r0
	lsr	r1, r7, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r4, #-1]!
	bne	.L222
	cbnz	r5, .L223
	ldr	r1, .L225
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L223
	ldr	r2, .L225+4
	ldr	r1, .L225+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L223:
	clz	r0, r5
	lsrs	r0, r0, #5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L226:
	.align	2
.L225:
	.word	.LC6
	.word	.LC9
	.word	.LC1
	.size	subghz_protocol_secplus_v2_create_data, .-subghz_protocol_secplus_v2_create_data
	.global	subghz_protocol_secplus_v2
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Security+ 2.0\000"
	.section	.rodata.subghz_protocol_secplus_v2,"a"
	.align	2
	.type	subghz_protocol_secplus_v2, %object
	.size	subghz_protocol_secplus_v2, 20
subghz_protocol_secplus_v2:
	.word	.LC13
	.byte	2
	.space	1
	.short	934
	.word	subghz_protocol_secplus_v2_encoder
	.word	subghz_protocol_secplus_v2_decoder
	.space	4
	.global	subghz_protocol_secplus_v2_encoder
	.section	.rodata.subghz_protocol_secplus_v2_encoder,"a"
	.align	2
	.type	subghz_protocol_secplus_v2_encoder, %object
	.size	subghz_protocol_secplus_v2_encoder, 20
subghz_protocol_secplus_v2_encoder:
	.word	subghz_protocol_encoder_secplus_v2_alloc
	.word	subghz_protocol_encoder_secplus_v2_free
	.word	subghz_protocol_encoder_secplus_v2_deserialize
	.word	subghz_protocol_encoder_secplus_v2_stop
	.word	subghz_protocol_encoder_secplus_v2_yield
	.global	subghz_protocol_secplus_v2_decoder
	.section	.rodata.subghz_protocol_secplus_v2_decoder,"a"
	.align	2
	.type	subghz_protocol_secplus_v2_decoder, %object
	.size	subghz_protocol_secplus_v2_decoder, 40
subghz_protocol_secplus_v2_decoder:
	.word	subghz_protocol_decoder_secplus_v2_alloc
	.word	subghz_protocol_decoder_secplus_v2_free
	.word	subghz_protocol_decoder_secplus_v2_feed
	.word	subghz_protocol_decoder_secplus_v2_reset
	.word	0
	.word	subghz_protocol_decoder_secplus_v2_get_string
	.word	subghz_protocol_decoder_secplus_v2_serialize
	.word	subghz_protocol_decoder_secplus_v2_deserialize
	.word	subghz_protocol_decoder_secplus_v2_get_hash_data
	.word	0
