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
	.section	.text.subghz_protocol_encoder_secplus_v2_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v2_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v2_stop, %function
subghz_protocol_encoder_secplus_v2_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_secplus_v2_stop, .-subghz_protocol_encoder_secplus_v2_stop
	.section	.text.subghz_protocol_encoder_secplus_v2_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v2_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v2_yield, %function
subghz_protocol_encoder_secplus_v2_yield:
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
	.size	subghz_protocol_encoder_secplus_v2_yield, .-subghz_protocol_encoder_secplus_v2_yield
	.section	.text.subghz_protocol_decoder_secplus_v2_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v2_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v2_reset, %function
subghz_protocol_decoder_secplus_v2_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	subghz_protocol_decoder_secplus_v2_reset, .-subghz_protocol_decoder_secplus_v2_reset
	.section	.rodata.subghz_protocol_encoder_secplus_v2_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Security+ 2.0\000"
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
	push	{r4, lr}
	movs	r0, #80
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	mov	r3, #256
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #1024
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_secplus_v2
	.word	.LC0
	.size	subghz_protocol_encoder_secplus_v2_alloc, .-subghz_protocol_encoder_secplus_v2_alloc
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
	push	{r3, lr}
	movs	r0, #104
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_secplus_v2
	.word	.LC0
	.size	subghz_protocol_decoder_secplus_v2_alloc, .-subghz_protocol_decoder_secplus_v2_alloc
	.section	.text.subghz_protocol_encoder_secplus_v2_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v2_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v2_free, %function
subghz_protocol_encoder_secplus_v2_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_secplus_v2_free, .-subghz_protocol_encoder_secplus_v2_free
	.section	.text.subghz_protocol_decoder_secplus_v2_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v2_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v2_free, %function
subghz_protocol_decoder_secplus_v2_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_secplus_v2_free, .-subghz_protocol_decoder_secplus_v2_free
	.section	.rodata.subghz_protocol_secplus_v2_mix_invet.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Invert FAIL\000"
.LC2:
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
	bhi	.L23
	tbb	[pc, r0]
.L25:
	.byte	(.L32-.L25)/2
	.byte	(.L35-.L25)/2
	.byte	(.L36-.L25)/2
	.byte	(.L23-.L25)/2
	.byte	(.L29-.L25)/2
	.byte	(.L24-.L25)/2
	.byte	(.L37-.L25)/2
	.byte	(.L23-.L25)/2
	.byte	(.L27-.L25)/2
	.byte	(.L26-.L25)/2
	.byte	(.L24-.L25)/2
	.p2align 1
.L32:
	ldrh	r3, [r1]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1]	@ movhi
.L35:
	ldrh	r3, [r1, #2]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1, #2]	@ movhi
.L26:
	movs	r0, #1
.L33:
	pop	{r3, pc}
.L29:
	ldrh	r3, [r1]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1]	@ movhi
.L37:
	ldrh	r3, [r1, #2]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1, #2]	@ movhi
.L36:
	ldrh	r3, [r1, #4]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1, #4]	@ movhi
	b	.L26
.L24:
	ldrh	r3, [r1]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1]	@ movhi
	b	.L36
.L27:
	ldrh	r3, [r1]
	mvns	r3, r3
	ubfx	r3, r3, #0, #10
	strh	r3, [r1]	@ movhi
	b	.L26
.L23:
	movs	r0, #2
	ldr	r2, .L38
	ldr	r1, .L38+4
	bl	furi_log_print_format
	movs	r0, #0
	b	.L33
.L39:
	.align	2
.L38:
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_secplus_v2_mix_invet, .-subghz_protocol_secplus_v2_mix_invet
	.section	.rodata.subghz_protocol_secplus_v2_decode_half.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Order FAIL\000"
.LC4:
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
.L41:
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
	bne	.L41
	mov	r1, sp
	mov	r0, r5
	strh	ip, [sp]	@ movhi
	strh	lr, [sp, #2]	@ movhi
	strh	r2, [sp, #4]	@ movhi
	bl	subghz_protocol_secplus_v2_mix_invet
	cmp	r0, #0
	beq	.L42
	ubfx	r1, r4, #2, #4
	ldrh	r2, [sp]
	ldrh	r3, [sp, #2]
	ldrh	r4, [sp, #4]
	cmp	r1, #10
	bhi	.L43
	tbb	[pc, r1]
.L45:
	.byte	(.L50-.L45)/2
	.byte	(.L49-.L45)/2
	.byte	(.L44-.L45)/2
	.byte	(.L43-.L45)/2
	.byte	(.L47-.L45)/2
	.byte	(.L48-.L45)/2
	.byte	(.L46-.L45)/2
	.byte	(.L43-.L45)/2
	.byte	(.L47-.L45)/2
	.byte	(.L46-.L45)/2
	.byte	(.L44-.L45)/2
	.p2align 1
.L46:
	strh	r2, [sp, #4]	@ movhi
.L72:
	strh	r4, [sp]	@ movhi
.L44:
	orr	r5, r5, r1, lsl #4
	movs	r3, #0
	lsrs	r1, r1, #2
	b	.L51
.L47:
	strh	r2, [sp, #2]	@ movhi
	strh	r3, [sp, #4]	@ movhi
	b	.L72
.L49:
	strh	r3, [sp]	@ movhi
	movs	r3, #0
	strh	r2, [sp, #4]	@ movhi
	strh	r4, [sp, #2]	@ movhi
	orr	r5, r5, #16
	mov	r1, r3
.L51:
	mov	r4, r7
	movs	r6, #1
	strb	r1, [r4], #1
	mvn	lr, #1
.L54:
	mul	r2, lr, r6
	adds	r6, r6, #1
	cmp	r6, #5
	add	r1, r2, #6
	bne	.L55
	ldrh	r1, [sp, #4]
	ubfx	r3, r1, #8, #2
	cmp	r3, #3
	strb	r3, [r4]
	beq	.L53
	adds	r7, r7, #5
	movs	r3, #8
.L56:
	subs	r3, r3, #2
	adds	r2, r3, #2
	bne	.L57
	ldrh	r2, [sp]
	ldrh	r3, [sp, #2]
	orr	r3, r3, r2, lsl #10
	str	r3, [r8]
	b	.L52
.L50:
	strh	r3, [sp, #4]	@ movhi
	strh	r4, [sp, #2]	@ movhi
	movs	r3, #0
	b	.L51
.L48:
	strh	r3, [sp]	@ movhi
	strh	r2, [sp, #2]	@ movhi
	orr	r5, r5, #80
	movs	r3, #0
	movs	r1, #1
	b	.L51
.L43:
	ldr	r2, .L73
.L71:
	ldr	r1, .L73+4
	movs	r0, #2
	bl	furi_log_print_format
.L42:
	movs	r0, #0
.L52:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L55:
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
	bne	.L54
.L53:
	ldr	r2, .L73+8
	b	.L71
.L57:
	asr	r2, r1, r3
	and	r2, r2, #3
	cmp	r2, #3
	strb	r2, [r7], #1
	bne	.L56
	b	.L53
.L74:
	.align	2
.L73:
	.word	.LC3
	.word	.LC2
	.word	.LC4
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
	bhi	.L76
	tbb	[pc, r5]
.L78:
	.byte	(.L83-.L78)/2
	.byte	(.L82-.L78)/2
	.byte	(.L77-.L78)/2
	.byte	(.L76-.L78)/2
	.byte	(.L80-.L78)/2
	.byte	(.L81-.L78)/2
	.byte	(.L79-.L78)/2
	.byte	(.L76-.L78)/2
	.byte	(.L80-.L78)/2
	.byte	(.L79-.L78)/2
	.byte	(.L77-.L78)/2
	.p2align 1
.L80:
	mov	r2, r3
	mov	r3, r1
	mov	r1, r6
.L92:
	mov	r6, r2
.L82:
	strh	r1, [sp, #4]	@ movhi
	mov	r0, r4
	mov	r1, sp
	strh	r3, [sp]	@ movhi
	strh	r6, [sp, #2]	@ movhi
	bl	subghz_protocol_secplus_v2_mix_invet
	cbz	r0, .L84
	movs	r0, #0
	ldrh	ip, [sp]
	ldrh	r7, [sp, #2]
	ldrh	r6, [sp, #4]
	movs	r1, #9
	mov	r3, r0
.L87:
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
	bcs	.L87
	lsrs	r1, r4, #2
	orr	r1, r1, r5, lsl #2
	orr	r0, r0, r4, lsl #30
	orrs	r1, r1, r2
	b	.L75
.L83:
	mov	r2, r3
	mov	r3, r6
	b	.L92
.L81:
	mov	r2, r3
	mov	r3, r1
.L91:
	mov	r1, r2
	b	.L82
.L77:
	mov	r2, r3
	mov	r3, r6
.L90:
	mov	r6, r1
	b	.L91
.L76:
	ldr	r2, .L93
	ldr	r1, .L93+4
	movs	r0, #2
	bl	furi_log_print_format
.L84:
	movs	r0, #0
	mov	r1, r0
.L75:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L79:
	mov	r2, r6
	b	.L90
.L94:
	.align	2
.L93:
	.word	.LC3
	.word	.LC2
	.size	subghz_protocol_secplus_v2_encode_half, .-subghz_protocol_secplus_v2_encode_half
	.section	.rodata.subghz_protocol_secplus_v2_remote_controller.str1.1,"aMS",%progbits,1
.LC5:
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
	beq	.L99
	ldrd	r0, [r5, #8]
	add	r3, sp, #8
	add	r2, sp, #24
	bl	subghz_protocol_secplus_v2_decode_half
	cbz	r0, .L99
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
.L97:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	adds	r4, r4, #1
	add	r0, r0, r0, lsl #1
	cmp	r4, #18
	add	r0, r0, r2
	bne	.L97
	cmp	r0, #268435456
	bcc	.L98
	ldr	r2, .L109
	ldr	r1, .L109+4
	movs	r0, #2
	bl	furi_log_print_format
.L99:
	movs	r3, #0
	str	r3, [r5, #32]
	strb	r3, [r5, #30]
	b	.L100
.L98:
	movs	r2, #28
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [sp, #4]
	str	r0, [r5, #32]
	lsrs	r3, r2, #12
	strb	r3, [r5, #30]
	ldr	r3, [sp, #8]
	orr	r3, r3, r2, lsl #20
.L100:
	str	r3, [r5, #24]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L101
	ldrb	r0, [r5, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L101:
	movs	r0, #4
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	subghz_custom_btn_set_max
.L110:
	.align	2
.L109:
	.word	.LC5
	.word	.LC2
	.size	subghz_protocol_secplus_v2_remote_controller, .-subghz_protocol_secplus_v2_remote_controller
	.section	.rodata.subghz_protocol_secplus_v2_encode.str1.1,"aMS",%progbits,1
.LC6:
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
	cbnz	r0, .L112
	ldrb	r0, [r4, #54]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L112:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L113
	subs	r5, r5, #1
	cmp	r5, #3
	bhi	.L113
	tbb	[pc, r5]
.L115:
	.byte	(.L118-.L115)/2
	.byte	(.L117-.L115)/2
	.byte	(.L116-.L115)/2
	.byte	(.L114-.L115)/2
	.p2align 1
.L118:
	cmp	r0, #128
	beq	.L142
	bhi	.L119
	and	r2, r0, #239
	cmp	r2, #104
.L156:
	it	eq
	moveq	r3, #128
.L113:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L124
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L157
	ldr	r1, .L157+4
	movs	r0, #5
	bl	furi_log_print_format
.L124:
	ldr	r6, [r4, #48]
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	movs	r5, #0
	lsrs	r7, r6, #20
	movs	r2, #14
	mov	r1, r5
	add	r0, sp, #32
	orr	r7, r7, r3, lsl #12
	str	r5, [sp, #28]
	bl	memset
	strd	r5, r5, [sp, #4]
	strd	r5, r5, [sp, #16]
	strb	r5, [sp, #12]
	strb	r5, [sp, #24]
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L157+8
	cmp	r0, r3
	ubfx	r6, r6, #0, #20
	beq	.L125
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	cmp	r0, #0
	bne	.L126
	ldr	r5, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r5
	cmp	r0, #268435456
	bcc	.L127
.L129:
	mov	r3, #240123904
	str	r3, [r4, #56]
.L128:
	ldr	r0, [r4, #56]
	movs	r2, #28
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	movs	r3, #17
	add	r1, sp, #28
	mov	ip, #3
.L131:
	udiv	r2, r0, ip
	add	r5, r2, r2, lsl #1
	subs	r0, r0, r5
	strb	r0, [r3, r1]
	subs	r3, r3, #1
	mov	r0, r2
	bcs	.L131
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
	mov	r1, r6
	add	r0, sp, #16
	bl	subghz_protocol_secplus_v2_encode_half
	orr	r1, r1, #15616
	strd	r0, r1, [r4, #32]
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L119:
	cmp	r0, #129
	beq	.L134
	cmp	r0, #226
	b	.L156
.L117:
	cmp	r0, #129
	beq	.L142
	bhi	.L120
	and	r2, r0, #239
	cmp	r2, #104
	beq	.L137
	cmp	r0, #128
.L155:
	it	eq
	moveq	r3, #129
	b	.L113
.L120:
	cmp	r0, #226
	b	.L155
.L116:
	cmp	r0, #129
	bhi	.L121
	cmp	r0, #103
	bls	.L113
	ldr	r2, .L157+12
	sub	r1, r0, #104
	uxtb	r1, r1
	lsrs	r2, r2, r1
	tst	r2, #1
	it	ne
	movne	r3, #226
	b	.L113
.L121:
	cmp	r0, #226
	it	eq
	moveq	r3, #104
	b	.L113
.L114:
	cmp	r0, #120
	beq	.L142
	bhi	.L122
	cmp	r0, #104
.L154:
	it	eq
	moveq	r3, #120
	b	.L113
.L122:
	cmp	r0, #129
	bhi	.L123
	tst	r0, #128
	it	ne
	movne	r3, #120
	b	.L113
.L123:
	cmp	r0, #226
	b	.L154
.L134:
	movs	r3, #128
	b	.L113
.L137:
	movs	r3, #129
	b	.L113
.L142:
	movs	r3, #104
	b	.L113
.L127:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	str	r3, [r4, #56]
.L126:
	ldr	r3, [r4, #56]
	cmp	r3, #240123904
	bcc	.L129
	b	.L128
.L125:
	ldr	r3, [r4, #56]
	adds	r2, r3, #1
	cmp	r2, #268435456
	bcs	.L129
	cmp	r3, #240123904
	bcc	.L130
	ldr	r1, .L157+16
	cmp	r3, r1
	beq	.L130
	str	r1, [r4, #56]
	b	.L128
.L130:
	str	r2, [r4, #56]
	b	.L128
.L158:
	.align	2
.L157:
	.word	.LC6
	.word	.LC2
	.word	-2147483647
	.word	50397185
	.word	268435454
	.size	subghz_protocol_secplus_v2_encode, .-subghz_protocol_secplus_v2_encode
	.section	.rodata.subghz_protocol_decoder_secplus_v2_serialize.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Secplus_packet_1\000"
.LC8:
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
.L160:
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
	bne	.L160
	cbnz	r4, .L159
	ldr	r1, .L163
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L159
	ldr	r2, .L163+4
	ldr	r1, .L163+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L159:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L164:
	.align	2
.L163:
	.word	.LC7
	.word	.LC8
	.word	.LC2
	.size	subghz_protocol_decoder_secplus_v2_serialize, .-subghz_protocol_decoder_secplus_v2_serialize
	.section	.text.subghz_protocol_decoder_secplus_v2_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_secplus_v2_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_secplus_v2_get_hash_data, %function
subghz_protocol_decoder_secplus_v2_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_secplus_v2_get_hash_data, .-subghz_protocol_decoder_secplus_v2_get_hash_data
	.section	.rodata.subghz_protocol_decoder_secplus_v2_deserialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Rewind error\000"
.LC10:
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
	cbnz	r0, .L166
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L168
	ldr	r2, .L175
.L174:
	ldr	r1, .L175+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L166:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L168:
	ldr	r1, .L175+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	strd	r4, r4, [sp]
	bl	flipper_format_read_hex
	cbnz	r0, .L170
	ldr	r2, .L175+12
	b	.L174
.L170:
	ldrd	r0, r3, [r5, #96]
	mov	r1, sp
	mov	r2, r4
.L171:
	adds	r2, r2, #1
	ldrb	r6, [r1], #1	@ zero_extendqisi2
	uxtb	r2, r2
	lsls	r3, r3, #8
	cmp	r2, #8
	orr	r3, r3, r0, lsr #24
	orr	r0, r6, r0, lsl #8
	bne	.L171
	strd	r0, r3, [r5, #96]
	b	.L166
.L176:
	.align	2
.L175:
	.word	.LC9
	.word	.LC2
	.word	.LC7
	.word	.LC10
	.size	subghz_protocol_decoder_secplus_v2_deserialize, .-subghz_protocol_decoder_secplus_v2_deserialize
	.section	.rodata.subghz_protocol_decoder_secplus_v2_get_string.str1.1,"aMS",%progbits,1
.LC11:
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
	ldr	r3, .L178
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
	ldr	r1, .L178+4
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L179:
	.align	2
.L178:
	.word	subghz_block_generic_global
	.word	.LC11
	.size	subghz_protocol_decoder_secplus_v2_get_string, .-subghz_protocol_decoder_secplus_v2_get_string
	.section	.rodata.subghz_protocol_encoder_secplus_v2_add_duration_to_upload.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"SubGhz: ManchesterEncoderResult is incorrect.\000"
	.section	.text.subghz_protocol_encoder_secplus_v2_add_duration_to_upload,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v2_add_duration_to_upload, %function
subghz_protocol_encoder_secplus_v2_add_duration_to_upload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bls	.L185
	ldr	ip, .L186+8
	.syntax unified
	sukima1280:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L185:
	ldr	r2, .L186
	ldr	r3, .L186+4
	ldrb	r2, [r2, r0]	@ zero_extendqisi2
	ldrh	r3, [r3, r0, lsl #1]
	cmp	r2, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #2
	orr	r0, r3, r0, lsl #30
	pop	{r3, pc}
.L187:
	.align	2
.L186:
	.word	CSWTCH.60
	.word	CSWTCH.59
	.word	.LC12
	.size	subghz_protocol_encoder_secplus_v2_add_duration_to_upload, .-subghz_protocol_encoder_secplus_v2_add_duration_to_upload
	.section	.rodata.subghz_protocol_encoder_secplus_v2_deserialize.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Repeat\000"
.LC14:
	.ascii	"Key\000"
.LC15:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_secplus_v2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_secplus_v2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_secplus_v2_deserialize, %function
subghz_protocol_encoder_secplus_v2_deserialize:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r5, r0, #24
	sub	sp, sp, #28
	mov	r4, r0
	movs	r2, #62
	mov	r0, r5
	mov	r8, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r6, r0
	cmp	r0, #0
	bne	.L188
	strd	r0, r0, [sp, #16]
	ldr	r1, .L214
	movs	r3, #8
	add	r2, sp, #16
	mov	r0, r8
	bl	flipper_format_read_hex
	cbnz	r0, .L190
	ldr	r2, .L214
.L213:
	ldr	r1, .L214+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #9
	b	.L188
.L190:
	ldrd	r2, r3, [r4, #72]
	add	r0, sp, #16
	mov	r1, r6
.L192:
	adds	r1, r1, #1
	ldrb	r7, [r0], #1	@ zero_extendqisi2
	uxtb	r1, r1
	lsls	r3, r3, #8
	cmp	r1, #8
	orr	r3, r3, r2, lsr #24
	orr	r2, r7, r2, lsl #8
	bne	.L192
	strd	r2, r3, [r4, #72]
	mov	r0, r5
	bl	subghz_protocol_secplus_v2_remote_controller
	mov	r0, r4
	bl	subghz_protocol_secplus_v2_encode
	ldr	r1, .L214+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r8
	bl	flipper_format_read_uint32
	add	r0, sp, #12
	bl	manchester_encoder_reset
	ldrb	r5, [r4, #52]	@ zero_extendqisi2
	movs	r7, #0
	subs	r5, r5, #1
.L193:
	adds	r2, r5, #1
	add	r10, r7, #1
	lsl	r9, r7, #2
	bne	.L195
	add	r0, sp, #12
	bl	manchester_encoder_finish
	bl	subghz_protocol_encoder_secplus_v2_add_duration_to_upload
	ldr	r5, [r4, #20]
	ldr	r9, .L214+24
	str	r0, [r5, r7, lsl #2]
	ubfx	r0, r0, #24, #8
	and	r0, r0, #192
	cmp	r0, #128
	it	ne
	movne	r10, r7
	add	r0, sp, #12
	str	r9, [r5, r10, lsl #2]
	bl	manchester_encoder_reset
	ldrb	r5, [r4, #52]	@ zero_extendqisi2
	add	r7, r10, #1
	subs	r5, r5, #1
.L197:
	adds	r3, r5, #1
	add	r10, r7, #1
	lsl	fp, r7, #2
	bne	.L199
	add	r0, sp, #12
	bl	manchester_encoder_finish
	bl	subghz_protocol_encoder_secplus_v2_add_duration_to_upload
	ldr	r5, [r4, #20]
	str	r0, [r5, r7, lsl #2]
	ubfx	r0, r0, #24, #8
	and	r3, r0, #192
	cmp	r3, #128
	it	ne
	movne	r10, r7
	ldrd	lr, ip, [r4, #32]
	str	r9, [r5, r10, lsl #2]
	add	r3, r10, #1
	add	r5, sp, #24
	str	r3, [r4, #16]
	mov	r7, r5
	movs	r3, #0
.L201:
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
	bne	.L201
	ldr	r1, .L214+12
	movs	r3, #8
	add	r2, sp, #16
	mov	r0, r8
	bl	flipper_format_update_hex
	cmp	r0, #0
	bne	.L202
	ldr	r2, .L214+16
	ldr	r1, .L214+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #7
.L188:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L195:
	ldrd	r1, r0, [r4, #72]
	rsb	r2, r5, #32
	lsl	r2, r0, r2
	sub	r3, r5, #32
	lsrs	r1, r1, r5
	lsr	r3, r0, r3
	orrs	r1, r1, r2
	orrs	r1, r1, r3
	add	r2, sp, #11
	and	r1, r1, #1
	add	r0, sp, #12
	bl	manchester_encoder_advance
	rsb	fp, r5, #32
	cbnz	r0, .L194
	ldrb	r0, [sp, #11]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_secplus_v2_add_duration_to_upload
	ldrd	r1, r2, [r4, #72]
	ldr	r3, [r4, #20]
	lsl	fp, r2, fp
	str	r0, [r3, r9]
	lsrs	r1, r1, r5
	sub	r3, r5, #32
	lsr	r3, r2, r3
	orr	r1, r1, fp
	orrs	r1, r1, r3
	add	r2, sp, #11
	and	r1, r1, #1
	add	r0, sp, #12
	bl	manchester_encoder_advance
	mov	r7, r10
.L194:
	ldrb	r0, [sp, #11]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_secplus_v2_add_duration_to_upload
	ldr	r3, [r4, #20]
	add	r9, r7, #1
	str	r0, [r3, r7, lsl #2]
	subs	r5, r5, #1
	mov	r7, r9
	b	.L193
.L199:
	ldrd	r1, r0, [r4, #32]
	rsb	r2, r5, #32
	lsl	r2, r0, r2
	sub	r3, r5, #32
	lsrs	r1, r1, r5
	lsr	r3, r0, r3
	orrs	r1, r1, r2
	orrs	r1, r1, r3
	add	r2, sp, #11
	and	r1, r1, #1
	add	r0, sp, #12
	bl	manchester_encoder_advance
	rsb	r3, r5, #32
	cbnz	r0, .L198
	ldrb	r0, [sp, #11]	@ zero_extendqisi2
	str	r3, [sp, #4]
	bl	subghz_protocol_encoder_secplus_v2_add_duration_to_upload
	ldr	r2, [r4, #20]
	ldr	r3, [sp, #4]
	str	r0, [r2, fp]
	ldrd	r1, r0, [r4, #32]
	sub	r2, r5, #32
	lsl	r3, r0, r3
	lsrs	r1, r1, r5
	lsr	r2, r0, r2
	orrs	r1, r1, r3
	orrs	r1, r1, r2
	and	r1, r1, #1
	add	r2, sp, #11
	add	r0, sp, #12
	bl	manchester_encoder_advance
	mov	r7, r10
.L198:
	ldrb	r0, [sp, #11]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_secplus_v2_add_duration_to_upload
	ldr	r3, [r4, #20]
	add	r10, r7, #1
	str	r0, [r3, r7, lsl #2]
	subs	r5, r5, #1
	mov	r7, r10
	b	.L197
.L202:
	ldrd	ip, r7, [r4, #72]
	movs	r3, #0
.L203:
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
	bne	.L203
	ldr	r1, .L214
	movs	r3, #8
	add	r2, sp, #16
	mov	r0, r8
	bl	flipper_format_update_hex
	cbnz	r0, .L204
	ldr	r2, .L214+20
	b	.L213
.L204:
	movs	r3, #0
	str	r3, [r4, #12]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L188
.L215:
	.align	2
.L214:
	.word	.LC7
	.word	.LC2
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC8
	.word	1073809824
	.size	subghz_protocol_encoder_secplus_v2_deserialize, .-subghz_protocol_encoder_secplus_v2_deserialize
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
	cbz	r3, .L217
	cmp	r3, #1
	beq	.L218
.L216:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L217:
	cmp	r1, #0
	bne	.L216
	movw	r3, #64999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #64768
	subhi	r2, r2, #64768
	addls	r2, r2, #232
	subhi	r2, r2, #232
	movw	r3, #10999
	cmp	r2, r3
	bhi	.L216
	movs	r3, #1
	movs	r2, #0
	str	r3, [r0, #16]
	movs	r3, #0
	strd	r2, [r0, #24]
	strd	r2, [r0, #96]
	movs	r5, #0
	strb	r5, [r0, #32]
.L248:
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
.L218:
	cmp	r1, #0
	bne	.L222
	cmp	r2, #249
	bhi	.L223
	rsb	r2, r2, #250
	cmp	r2, #109
	bls	.L224
.L225:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L216
.L223:
	sub	r3, r2, #250
	cmp	r3, #109
	bls	.L224
	cmp	r2, #500
	bcs	.L226
	rsb	r2, r2, #500
	cmp	r2, #109
	bhi	.L225
.L239:
	movs	r1, #4
	b	.L224
.L226:
	sub	r3, r2, #500
	cmp	r3, #109
	bls	.L239
	movw	r3, #1109
	cmp	r2, r3
	bls	.L225
	ldrb	r2, [r0, #32]	@ zero_extendqisi2
	cmp	r2, #62
	bne	.L228
	ldrd	r1, r3, [r0, #24]
	strh	r2, [r0, #68]	@ movhi
	bic	r2, r3, #49920
	bic	r2, r2, #255
	cmp	r2, #15360
	strd	r1, r3, [r0, #48]
	bne	.L228
	ands	r2, r3, #768
	bne	.L230
	strd	r1, r3, [r0, #96]
.L228:
	movs	r2, #0
	movs	r3, #0
	movs	r5, #0
	strd	r2, [r4, #24]
	strb	r5, [r4, #32]
	b	.L248
.L230:
	cmp	r2, #256
	bne	.L228
	ldrd	r3, r2, [r0, #96]
	orrs	r3, r3, r2
	beq	.L228
	ldr	r3, [r0, #4]
	cbz	r3, .L231
	ldr	r1, [r0, #8]
	blx	r3
.L231:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L228
.L222:
	cmp	r2, #249
	bhi	.L232
	rsb	r2, r2, #250
	cmp	r2, #109
	bhi	.L225
.L241:
	movs	r1, #2
	b	.L224
.L232:
	sub	r3, r2, #250
	cmp	r3, #109
	bls	.L241
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #109
	bhi	.L225
	movs	r1, #6
.L224:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L216
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	adds	r3, r3, r3
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #32]
	b	.L216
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
	cbnz	r0, .L250
	mov	ip, #2
	.syntax unified
	sukima1854:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L250:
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
.L251:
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
	bne	.L251
	cbnz	r5, .L252
	ldr	r1, .L254
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L252
	ldr	r2, .L254+4
	ldr	r1, .L254+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L252:
	clz	r0, r5
	lsrs	r0, r0, #5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L255:
	.align	2
.L254:
	.word	.LC7
	.word	.LC8
	.word	.LC2
	.size	subghz_protocol_secplus_v2_create_data, .-subghz_protocol_secplus_v2_create_data
	.section	.rodata.CSWTCH.60,"a"
	.type	CSWTCH.60, %object
	.size	CSWTCH.60, 4
CSWTCH.60:
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.section	.rodata.CSWTCH.59,"a"
	.align	1
	.type	CSWTCH.59, %object
	.size	CSWTCH.59, 8
CSWTCH.59:
	.short	250
	.short	500
	.short	500
	.short	250
	.global	subghz_protocol_secplus_v2
	.section	.rodata.subghz_protocol_secplus_v2,"a"
	.align	2
	.type	subghz_protocol_secplus_v2, %object
	.size	subghz_protocol_secplus_v2, 20
subghz_protocol_secplus_v2:
	.word	.LC0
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
