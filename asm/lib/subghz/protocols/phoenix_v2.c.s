@ Main firmware build of lib/subghz/protocols/phoenix_v2.c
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
	.file	"phoenix_v2.c"
	.text
	.section	.text.subghz_protocol_encoder_phoenix_v2_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_phoenix_v2_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_phoenix_v2_stop, %function
subghz_protocol_encoder_phoenix_v2_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_phoenix_v2_stop, .-subghz_protocol_encoder_phoenix_v2_stop
	.section	.text.subghz_protocol_encoder_phoenix_v2_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_phoenix_v2_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_phoenix_v2_yield, %function
subghz_protocol_encoder_phoenix_v2_yield:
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
	.size	subghz_protocol_encoder_phoenix_v2_yield, .-subghz_protocol_encoder_phoenix_v2_yield
	.section	.text.subghz_protocol_decoder_phoenix_v2_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_reset, %function
subghz_protocol_decoder_phoenix_v2_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_phoenix_v2_reset, .-subghz_protocol_decoder_phoenix_v2_reset
	.section	.text.subghz_protocol_phoenix_v2_encrypt_counter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_phoenix_v2_encrypt_counter, %function
subghz_protocol_phoenix_v2_encrypt_counter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	lsrs	r3, r2, #8
	lsrs	r6, r0, #24
	uxtb	r2, r2
	ubfx	r0, r0, #16, #8
	movs	r1, #16
.L16:
	lsls	r5, r3, #24
	and	r4, r3, #128
	itt	pl
	eorpl	r3, r3, r0
	eorpl	r2, r2, r6
	lsls	r3, r3, #1
	and	r5, r2, #1
	uxtb	r3, r3
	subs	r1, r1, #1
	orr	r3, r3, r5
	orr	r2, r4, r2, lsr #1
	bne	.L16
	orr	r0, r3, r2, lsl #8
	uxth	r0, r0
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_phoenix_v2_encrypt_counter, .-subghz_protocol_phoenix_v2_encrypt_counter
	.section	.rodata.subghz_protocol_encoder_phoenix_v2_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Phoenix_V2\000"
	.section	.text.subghz_protocol_encoder_phoenix_v2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_phoenix_v2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_phoenix_v2_alloc, %function
subghz_protocol_encoder_phoenix_v2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L19
	str	r3, [r0]
	ldr	r3, .L19+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	movs	r3, #128
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #512
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L20:
	.align	2
.L19:
	.word	subghz_protocol_phoenix_v2
	.word	.LC0
	.size	subghz_protocol_encoder_phoenix_v2_alloc, .-subghz_protocol_encoder_phoenix_v2_alloc
	.section	.text.subghz_protocol_decoder_phoenix_v2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_alloc, %function
subghz_protocol_decoder_phoenix_v2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #88
	bl	malloc
	ldr	r2, .L22
	str	r2, [r0]
	ldr	r2, .L22+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L23:
	.align	2
.L22:
	.word	subghz_protocol_phoenix_v2
	.word	.LC0
	.size	subghz_protocol_decoder_phoenix_v2_alloc, .-subghz_protocol_decoder_phoenix_v2_alloc
	.section	.text.subghz_protocol_encoder_phoenix_v2_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_phoenix_v2_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_phoenix_v2_free, %function
subghz_protocol_encoder_phoenix_v2_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_phoenix_v2_free, .-subghz_protocol_encoder_phoenix_v2_free
	.section	.text.subghz_protocol_decoder_phoenix_v2_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_free, %function
subghz_protocol_decoder_phoenix_v2_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_phoenix_v2_free, .-subghz_protocol_decoder_phoenix_v2_free
	.section	.text.subghz_protocol_decoder_phoenix_v2_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_serialize, %function
subghz_protocol_decoder_phoenix_v2_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_phoenix_v2_serialize, .-subghz_protocol_decoder_phoenix_v2_serialize
	.section	.text.subghz_protocol_phoenix_v2_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_phoenix_v2_check_remote_controller, %function
subghz_protocol_phoenix_v2_check_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r2, [r0, #28]
	adds	r2, r2, #4
	push	{r3, r4, r5, r6, r7, lr}
	uxtb	r2, r2
	mov	r4, r0
	ldrd	r0, [r0, #8]
	bl	subghz_protocol_blocks_reverse_key
	movs	r6, #16
	str	r0, [r4, #24]
	lsr	ip, r0, #24
	ubfx	r3, r1, #16, #8
	ubfx	r2, r1, #8, #8
	ubfx	r0, r0, #16, #8
.L29:
	bic	r7, r3, #127
	and	r5, r2, #1
	orr	r2, r7, r2, lsr #1
	lsls	r7, r3, #1
	uxtb	r7, r7
	lsls	r3, r3, #24
	orr	r5, r5, r7
	ittte	pl
	eorpl	r2, r2, r0
	eorpl	r3, ip, r5
	andpl	r2, r2, #127
	movmi	r3, r5
	subs	r6, r6, #1
	bne	.L29
	orr	r3, r3, r2, lsl #8
	and	r1, r1, #15
	str	r3, [r4, #32]
	strb	r1, [r4, #30]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L30
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L30:
	pop	{r3, r4, r5, r6, r7, lr}
	movs	r0, #4
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_phoenix_v2_check_remote_controller, .-subghz_protocol_phoenix_v2_check_remote_controller
	.section	.rodata.subghz_protocol_encoder_phoenix_v2_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Repeat\000"
.LC2:
	.ascii	"Rewind error\000"
.LC3:
	.ascii	"SubGhzProtocolPhoenixV2\000"
.LC4:
	.ascii	"CounterMode\000"
.LC5:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC6:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC7:
	.ascii	"Key\000"
.LC8:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_phoenix_v2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_phoenix_v2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_phoenix_v2_deserialize, %function
subghz_protocol_encoder_phoenix_v2_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r7, r0, #24
	mov	r4, r0
	movs	r2, #52
	mov	r0, r7
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r6, r0
	cbnz	r0, .L33
	ldr	r1, .L113
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L35
.L68:
	ldr	r2, .L113+4
.L107:
	ldr	r1, .L113+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L33
.L35:
	ldr	r1, .L113+12
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L72
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
.L37:
	ldr	r8, .L113+48
	mov	r0, r7
	strb	r3, [r8]
	bl	subghz_protocol_phoenix_v2_check_remote_controller
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	adds	r3, r3, #1
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L38
	ldr	r2, .L113+16
	ldr	r1, .L113+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r6, #11
.L33:
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L72:
	mov	r3, r6
	b	.L37
.L38:
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	str	r2, [r4, #16]
	strb	r3, [sp, #8]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L39
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L39:
	bl	subghz_custom_btn_get
	mov	r7, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r7, .L40
	subs	r2, r7, #1
	cmp	r2, #3
	bhi	.L40
	tbb	[pc, r2]
.L42:
	.byte	(.L45-.L42)/2
	.byte	(.L44-.L42)/2
	.byte	(.L43-.L42)/2
	.byte	(.L41-.L42)/2
	.p2align 1
.L45:
	cmp	r0, #4
	bhi	.L46
	cmp	r0, #1
	bhi	.L76
	beq	.L74
.L40:
	add	r0, sp, #8
	strb	r3, [sp, #8]
	bl	subghz_block_generic_global_button_override_get
	ldr	r7, .L113+20
	cbz	r0, .L52
	movs	r3, #1
	strb	r3, [r7]
	ldr	r2, .L113+24
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	ldr	r1, .L113+8
	movs	r0, #5
	bl	furi_log_print_format
.L52:
	ldr	r3, .L113+28
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	cbz	r3, .L53
	movs	r3, #1
	strb	r3, [r7]
.L53:
	ldrb	r2, [r8]	@ zero_extendqisi2
	cbz	r2, .L54
	ldrb	r3, [r7]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L55
.L54:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L113+32
	cmp	r0, r3
	bne	.L56
	ldrb	r3, [r7]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L57
.L56:
	movs	r3, #0
	add	r0, r4, #56
	strb	r3, [r7]
	bl	subghz_block_generic_global_counter_override_get
	cmp	r0, #0
	bne	.L58
	ldr	r7, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r7
	cmp	r0, #65536
	bcc	.L59
.L60:
	movs	r3, #0
.L105:
	str	r3, [r4, #56]
	b	.L58
.L46:
	cmp	r0, #8
	it	eq
	moveq	r3, r7
	b	.L40
.L44:
	cmp	r0, #4
	beq	.L76
	bhi	.L47
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #2
	it	ls
	movls	r3, #4
	b	.L40
.L47:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L40
.L43:
	cmp	r0, #4
	bhi	.L48
	subs	r3, r0, #0
	it	ne
	movne	r3, #1
	lsls	r3, r3, #3
	b	.L40
.L48:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L40
.L41:
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L40
	adr	r1, .L50
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L50:
	.word	.L79+1
	.word	.L79+1
	.word	.L74+1
	.word	.L79+1
	.word	.L40+1
	.word	.L40+1
	.word	.L40+1
	.word	.L79+1
	.p2align 1
.L74:
	movs	r3, #2
	b	.L40
.L76:
	mov	r3, r7
	b	.L40
.L79:
	movs	r3, #3
	b	.L40
.L59:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L105
.L57:
	ldr	r3, [r4, #56]
.L112:
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L60
	cbz	r3, .L63
	movw	r1, #65534
	cmp	r3, r1
	beq	.L63
	movw	r3, #65534
	b	.L105
.L55:
	cmp	r2, #1
	ldr	r3, [r4, #56]
	beq	.L112
	cmp	r3, #3
	bhi	.L60
	adds	r3, r3, #1
	b	.L105
.L63:
	str	r2, [r4, #56]
.L58:
	ldrh	r2, [r4, #52]
	adds	r2, r2, #4
	uxtb	r2, r2
	ldrd	r0, [r4, #32]
	bl	subghz_protocol_blocks_reverse_key
	ldrh	r2, [r4, #56]
	bl	subghz_protocol_phoenix_v2_encrypt_counter
	ldrh	r2, [r4, #52]
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	mov	r1, r0
	adds	r2, r2, #4
	uxtb	r2, r2
	orr	r1, r3, r1, lsl #8
	ldr	r0, [r4, #48]
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [r4, #20]
	ldr	r3, .L113+36
	ldr	ip, .L113+52
	strd	r0, r1, [r4, #32]
	strd	ip, r3, [r2]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	adds	r2, r2, #8
.L106:
	subs	r3, r3, #1
	bcs	.L67
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L68
	movs	r3, #0
	strd	r3, r3, [sp, #8]
	ldrd	lr, ip, [r4, #32]
	add	r7, sp, #16
.L69:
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
	bne	.L69
	movs	r3, #8
	ldr	r1, .L113+40
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L70
	ldr	r2, .L113+44
	b	.L107
.L67:
	rsb	r8, r3, #32
	sub	ip, r3, #32
	lsr	r7, r0, r3
	lsl	r8, r1, r8
	lsr	ip, r1, ip
	orr	r7, r7, r8
	orr	r7, r7, ip
	lsls	r7, r7, #31
	add	lr, r2, #4
	ittee	mi
	movwmi	ip, #427
	movwmi	r7, #853
	movwpl	ip, #853
	movwpl	r7, #427
	orr	ip, ip, #1073741824
	orr	r7, r7, #-2147483648
	str	ip, [r2], #8
	str	r7, [lr]
	b	.L106
.L70:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L33
.L114:
	.align	2
.L113:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	bypass
	.word	.LC6
	.word	subghz_block_generic_global
	.word	-2147483647
	.word	-2147481086
	.word	.LC7
	.word	.LC8
	.word	v2_phoenix_counter_mode
	.word	1073767444
	.size	subghz_protocol_encoder_phoenix_v2_deserialize, .-subghz_protocol_encoder_phoenix_v2_deserialize
	.section	.text.subghz_protocol_decoder_phoenix_v2_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_feed, %function
subghz_protocol_decoder_phoenix_v2_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L115
	tbb	[pc, r3]
.L118:
	.byte	(.L121-.L118)/2
	.byte	(.L120-.L118)/2
	.byte	(.L119-.L118)/2
	.byte	(.L117-.L118)/2
	.p2align 1
.L121:
	cbnz	r1, .L115
	movw	r3, #25619
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #25600
	subhi	r2, r2, #25600
	addls	r2, r2, #20
	subhi	r2, r2, #20
	movw	r3, #2999
	cmp	r2, r3
	bhi	.L115
	movs	r3, #1
.L156:
	str	r3, [r4, #16]
	b	.L115
.L120:
	cmp	r1, #0
	beq	.L124
	movw	r3, #2561
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #2560
	addls	r2, r2, #2
	subwhi	r2, r2, #2562
	cmp	r2, #400
	bcs	.L124
	movs	r3, #2
	str	r3, [r4, #16]
.L129:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L115:
	pop	{r4, pc}
.L119:
	cmp	r1, #0
	bne	.L115
	movw	r3, #4369
	cmp	r2, r3
	bls	.L127
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #52
	bne	.L129
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L129
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L129
.L127:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L156
.L117:
	cbz	r1, .L124
	ldr	r3, [r4, #20]
	cmp	r3, #426
	bhi	.L131
	rsb	r3, r3, #426
	adds	r3, r3, #1
	cmp	r3, #99
	bls	.L157
.L124:
	movs	r3, #0
	b	.L156
.L131:
	mvn	ip, #426
	add	r1, r3, ip
	cmp	r1, #99
	bhi	.L133
.L157:
	cmp	r2, #852
	itete	ls
	rsbls	r2, r2, #852
	mvnhi	r0, #852
	addls	r2, r2, #1
	addhi	r2, r2, r0
	cmp	r2, #300
	bcs	.L124
	movs	r1, #1
.L155:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L156
.L133:
	cmp	r3, #852
	itete	ls
	rsbls	r3, r3, #852
	mvnhi	r1, #852
	addls	r3, r3, #1
	addhi	r3, r3, r1
	cmp	r3, #300
	bcs	.L124
	cmp	r2, #426
	itete	ls
	rsbls	r2, r2, #426
	mvnhi	r3, #426
	addls	r2, r2, #1
	addhi	r2, r2, r3
	cmp	r2, #99
	bhi	.L124
	movs	r1, #0
	b	.L155
	.size	subghz_protocol_decoder_phoenix_v2_feed, .-subghz_protocol_decoder_phoenix_v2_feed
	.section	.text.subghz_protocol_decoder_phoenix_v2_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_get_hash_data, %function
subghz_protocol_decoder_phoenix_v2_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_phoenix_v2_get_hash_data, .-subghz_protocol_decoder_phoenix_v2_get_hash_data
	.section	.rodata.subghz_protocol_decoder_phoenix_v2_get_string.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"V2 Phoenix %dbit\015\012Key:%05lX%08lX\015\012Sn:0x"
	.ascii	"%07lX \015\012Cnt:%04lX\015\012Btn:%X\015\012\000"
	.section	.text.subghz_protocol_decoder_phoenix_v2_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_get_string, %function
subghz_protocol_decoder_phoenix_v2_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_phoenix_v2_check_remote_controller
	ldr	r3, .L160
	ldrb	r1, [r4, #70]	@ zero_extendqisi2
	strb	r1, [r3, #11]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	ldr	r2, [r4, #72]
	str	r2, [r3]
	mov	r0, #260
	strh	r0, [r3, #14]	@ movhi
	ldr	r3, [r4, #48]
	strd	r2, r1, [sp, #8]
	ldr	r2, [r4, #64]
	ldr	r1, .L160+4
	strd	r3, r2, [sp]
	mov	r0, r5
	ldr	r3, [r4, #52]
	ldrh	r2, [r4, #68]
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L161:
	.align	2
.L160:
	.word	subghz_block_generic_global
	.word	.LC9
	.size	subghz_protocol_decoder_phoenix_v2_get_string, .-subghz_protocol_decoder_phoenix_v2_get_string
	.section	.text.subghz_protocol_decoder_phoenix_v2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_deserialize, %function
subghz_protocol_decoder_phoenix_v2_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r2, #52
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L163
	ldr	r2, .L167
	ldr	r1, .L167+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r4, #-1
.L162:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L163:
	movs	r3, #1
	ldr	r1, .L167+8
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r3, r0
	cbz	r0, .L165
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
.L165:
	ldr	r2, .L167+12
	strb	r3, [r2]
	b	.L162
.L168:
	.align	2
.L167:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	v2_phoenix_counter_mode
	.size	subghz_protocol_decoder_phoenix_v2_deserialize, .-subghz_protocol_decoder_phoenix_v2_deserialize
	.section	.text.subghz_protocol_phoenix_v2_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_phoenix_v2_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_phoenix_v2_create_data, %function
subghz_protocol_phoenix_v2_create_data:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r2, r3
	movs	r3, #1
	mov	r6, r1
	strb	r3, [r0, #54]
	lsls	r1, r2, #8
	movs	r3, #52
	strh	r3, [r0, #52]	@ movhi
	mov	r4, r0
	str	r5, [r0, #48]
	str	r2, [r0, #56]
	orr	r1, r1, #1
	mov	r0, r5
	bl	subghz_protocol_phoenix_v2_encrypt_counter
	lsls	r1, r0, #8
	movs	r2, #56
	mov	r0, r5
	orr	r1, r1, #1
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r1, r1, #0, #20
	strd	r0, r1, [r4, #32]
	ldr	r2, [sp, #16]
	mov	r1, r6
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_phoenix_v2_create_data, .-subghz_protocol_phoenix_v2_create_data
	.section	.bss.v2_phoenix_counter_mode,"aw",%nobits
	.type	v2_phoenix_counter_mode, %object
	.size	v2_phoenix_counter_mode, 1
v2_phoenix_counter_mode:
	.space	1
	.global	subghz_protocol_phoenix_v2
	.section	.rodata.subghz_protocol_phoenix_v2,"a"
	.align	2
	.type	subghz_protocol_phoenix_v2, %object
	.size	subghz_protocol_phoenix_v2, 20
subghz_protocol_phoenix_v2:
	.word	.LC0
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_phoenix_v2_encoder
	.word	subghz_protocol_phoenix_v2_decoder
	.space	4
	.global	subghz_protocol_phoenix_v2_encoder
	.section	.rodata.subghz_protocol_phoenix_v2_encoder,"a"
	.align	2
	.type	subghz_protocol_phoenix_v2_encoder, %object
	.size	subghz_protocol_phoenix_v2_encoder, 20
subghz_protocol_phoenix_v2_encoder:
	.word	subghz_protocol_encoder_phoenix_v2_alloc
	.word	subghz_protocol_encoder_phoenix_v2_free
	.word	subghz_protocol_encoder_phoenix_v2_deserialize
	.word	subghz_protocol_encoder_phoenix_v2_stop
	.word	subghz_protocol_encoder_phoenix_v2_yield
	.global	subghz_protocol_phoenix_v2_decoder
	.section	.rodata.subghz_protocol_phoenix_v2_decoder,"a"
	.align	2
	.type	subghz_protocol_phoenix_v2_decoder, %object
	.size	subghz_protocol_phoenix_v2_decoder, 40
subghz_protocol_phoenix_v2_decoder:
	.word	subghz_protocol_decoder_phoenix_v2_alloc
	.word	subghz_protocol_decoder_phoenix_v2_free
	.word	subghz_protocol_decoder_phoenix_v2_feed
	.word	subghz_protocol_decoder_phoenix_v2_reset
	.word	0
	.word	subghz_protocol_decoder_phoenix_v2_get_string
	.word	subghz_protocol_decoder_phoenix_v2_serialize
	.word	subghz_protocol_decoder_phoenix_v2_deserialize
	.word	subghz_protocol_decoder_phoenix_v2_get_hash_data
	.word	0
	.section	.bss.bypass,"aw",%nobits
	.type	bypass, %object
	.size	bypass, 1
bypass:
	.space	1
