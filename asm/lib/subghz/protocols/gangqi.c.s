@ Main firmware build of lib/subghz/protocols/gangqi.c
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
	.file	"gangqi.c"
	.text
	.section	.text.subghz_protocol_encoder_gangqi_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gangqi_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gangqi_alloc, %function
subghz_protocol_encoder_gangqi_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	mov	r2, #256
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_gangqi
	.size	subghz_protocol_encoder_gangqi_alloc, .-subghz_protocol_encoder_gangqi_alloc
	.section	.text.subghz_protocol_gangqi_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_gangqi_remote_controller, %function
subghz_protocol_gangqi_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r2, [r0, #8]
	ubfx	r1, r3, #10, #4
	lsrs	r3, r3, #16
	orr	r3, r3, r2, lsl #16
	ubfx	r3, r3, #0, #20
	push	{r4, lr}
	strb	r1, [r0, #30]
	str	r3, [r0, #24]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L20
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L20:
	pop	{r4, lr}
	movs	r0, #3
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_gangqi_remote_controller, .-subghz_protocol_gangqi_remote_controller
	.section	.text.subghz_protocol_decoder_gangqi_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_alloc, %function
subghz_protocol_decoder_gangqi_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L23:
	.align	2
.L22:
	.word	subghz_protocol_gangqi
	.size	subghz_protocol_decoder_gangqi_alloc, .-subghz_protocol_decoder_gangqi_alloc
	.section	.text.subghz_protocol_decoder_gangqi_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_feed, %function
subghz_protocol_decoder_gangqi_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L25
	cmp	r3, #2
	beq	.L26
	cbnz	r3, .L24
	cbnz	r1, .L24
	ldr	r3, [sp, #4]
	cmp	r3, #2400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2400
	subcs	r3, r3, #2400
	cmp	r3, #600
	bcs	.L24
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L58:
	movs	r3, #1
	b	.L56
.L25:
	cbz	r1, .L30
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L56:
	str	r3, [r4, #16]
.L24:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L30:
	movs	r3, #0
	b	.L56
.L26:
	cmp	r1, #0
	bne	.L30
	ldr	r3, [r0, #20]
	cmp	r3, #500
	bcs	.L31
	rsb	r1, r3, #500
	cmp	r1, #199
	bls	.L32
.L33:
	ldr	r3, [sp, #4]
	cmp	r3, #2400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2400
	subcs	r3, r3, #2400
	cmp	r3, #600
	bcs	.L30
	cmp	r1, #199
	bhi	.L43
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L43:
	ldr	r3, [r4, #20]
	cmp	r3, #1200
	ite	cc
	rsbcc	r3, r3, #1200
	subcs	r3, r3, #1200
	cmp	r3, #199
	bhi	.L46
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L46:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #34
	bne	.L48
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L48
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L48:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L56
.L31:
	sub	r1, r3, #500
	cmp	r1, #199
	bhi	.L34
.L32:
	ldr	r2, [sp, #4]
	cmp	r2, #1200
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #1200
	subcs	r2, r2, #1200
	cmp	r2, #199
	bhi	.L34
	movs	r1, #0
.L57:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L58
.L34:
	cmp	r3, #1200
	ite	cc
	rsbcc	r3, r3, #1200
	subcs	r3, r3, #1200
	cmp	r3, #199
	bhi	.L33
	ldr	r3, [sp, #4]
	cmp	r3, #500
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #199
	bhi	.L33
	movs	r1, #1
	b	.L57
	.size	subghz_protocol_decoder_gangqi_feed, .-subghz_protocol_decoder_gangqi_feed
	.section	.text.subghz_protocol_decoder_gangqi_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_deserialize, %function
subghz_protocol_decoder_gangqi_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #34
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_gangqi_deserialize, .-subghz_protocol_decoder_gangqi_deserialize
	.section	.rodata.subghz_protocol_decoder_gangqi_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC18:
	.ascii	"%s %db\015\012Key: 0x%X%08lX\015\012Serial: 0x%05lX"
	.ascii	"\015\012Sum: 0x%02X   Sum2: 0x%02X\015\012Btn: 0x%0"
	.ascii	"1X - %s\015\012\000"
	.section	.text.subghz_protocol_decoder_gangqi_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_get_string, %function
subghz_protocol_decoder_gangqi_get_string:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #108
	adds	r0, r0, #40
	mov	r8, r1
	bl	subghz_protocol_gangqi_remote_controller
	ldrd	lr, r2, [r4, #48]
	ldrb	r7, [r4, #70]	@ zero_extendqisi2
	ldr	r5, .L65
	ldrh	r10, [r4, #68]
	ldr	fp, [r4, #64]
	lsr	r3, lr, #18
	orr	r3, r3, r2, lsl #14
	orn	r6, r7, #47
	add	r6, r6, r3
	add	r6, r6, r3, lsr #8
	ldr	r3, .L65+4
	mov	r1, #260
	strb	r7, [r3, #11]
	strh	r1, [r3, #14]	@ movhi
	ldr	r3, [r4, #40]
	str	r3, [sp, #36]
	uxtb	r9, r2
	ldmia	r5!, {r0, r1, r2, r3}
	add	r4, sp, #40
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	cmp	r7, #15
	itt	ls
	addls	r3, sp, #104
	addls	r3, r3, r7, lsl #2
	and	r6, r6, #255
	ite	ls
	ldrls	r3, [r3, #-64]
	ldrhi	r3, .L65+8
	ldr	r2, [sp, #36]
	ldr	r1, .L65+12
	str	r9, [sp]
	rsb	ip, r6, #200
	adds	r6, r6, #2
	uxtb	ip, ip
	uxtb	r6, r6
	strd	r7, r3, [sp, #20]
	strd	ip, r6, [sp, #12]
	strd	lr, fp, [sp, #4]
	mov	r3, r10
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L66:
	.align	2
.L65:
	.word	.LANCHOR0
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC18
	.size	subghz_protocol_decoder_gangqi_get_string, .-subghz_protocol_decoder_gangqi_get_string
	.section	.rodata.subghz_protocol_encoder_gangqi_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC19:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC20:
	.ascii	"SubGhzProtocolGangQi\000"
	.section	.text.subghz_protocol_encoder_gangqi_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gangqi_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gangqi_deserialize, %function
subghz_protocol_encoder_gangqi_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r2, #34
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cmp	r0, #0
	bne	.L67
	add	r0, r4, #24
	bl	subghz_protocol_gangqi_remote_controller
	bl	subghz_custom_btn_get
	mov	r7, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r7, .L69
	cmp	r7, #1
	bne	.L70
	subs	r2, r0, #7
	cmp	r2, #7
	bhi	.L69
	tbb	[pc, r2]
.L72:
	.byte	(.L78-.L72)/2
	.byte	(.L69-.L72)/2
	.byte	(.L69-.L72)/2
	.byte	(.L69-.L72)/2
	.byte	(.L78-.L72)/2
	.byte	(.L69-.L72)/2
	.byte	(.L79-.L72)/2
	.byte	(.L78-.L72)/2
	.p2align 1
.L70:
	cmp	r7, #2
	bne	.L74
	cmp	r0, #11
	beq	.L79
	bhi	.L75
	cmp	r0, #7
	it	eq
	moveq	r3, #14
.L69:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L77
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L90
	ldr	r1, .L90+4
	movs	r0, #5
	bl	furi_log_print_format
.L77:
	ldrd	r3, r0, [r4, #32]
	ldrb	r7, [r4, #54]	@ zero_extendqisi2
	lsrs	r1, r3, #18
	orn	r2, r7, #47
	orr	r1, r1, r0, lsl #14
	rsb	r2, r2, #200
	subs	r2, r2, r1
	bic	r3, r3, #16320
	sub	r2, r2, r1, lsr #8
	bic	r3, r3, #63
	and	r2, r2, #255
	orr	r3, r3, r7, lsl #10
	orr	r3, r3, r2, lsl #2
	ldr	r1, .L90+8
	str	r3, [r4, #32]
	movs	r2, #1
	mov	r0, r4
	bl	subghz_block_encoder_upload
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_save
.L67:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L75:
	sub	r2, r0, #13
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #11
	b	.L69
.L74:
	cmp	r7, #3
	bne	.L69
	cmp	r0, #11
	beq	.L81
	bhi	.L76
	cmp	r0, #7
	it	eq
	moveq	r3, #11
	b	.L69
.L76:
	sub	r2, r0, #13
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #7
	b	.L69
.L78:
	movs	r3, #13
	b	.L69
.L79:
	movs	r3, #14
	b	.L69
.L81:
	movs	r3, #7
	b	.L69
.L91:
	.align	2
.L90:
	.word	.LC19
	.word	.LC20
	.word	subghz_protocol_gangqi_pwm
	.size	subghz_protocol_encoder_gangqi_deserialize, .-subghz_protocol_encoder_gangqi_deserialize
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Exit settings\000"
.LC2:
	.ascii	"Volume setting\000"
.LC3:
	.ascii	"0x3\000"
.LC4:
	.ascii	"Vibro sens. setting\000"
.LC5:
	.ascii	"Settings mode\000"
.LC6:
	.ascii	"Ringtone setting\000"
.LC7:
	.ascii	"Ring\000"
.LC8:
	.ascii	"0x8\000"
.LC9:
	.ascii	"0x9\000"
.LC10:
	.ascii	"0xA\000"
.LC11:
	.ascii	"Alarm\000"
.LC12:
	.ascii	"0xC\000"
.LC13:
	.ascii	"Arm\000"
.LC14:
	.ascii	"Disarm\000"
.LC15:
	.ascii	"0xF\000"
	.global	subghz_protocol_gangqi
.LC21:
	.ascii	"GangQi\000"
	.section	.rodata.subghz_protocol_gangqi,"a"
	.align	2
	.type	subghz_protocol_gangqi, %object
	.size	subghz_protocol_gangqi, 20
subghz_protocol_gangqi:
	.word	.LC21
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_gangqi_encoder
	.word	subghz_protocol_gangqi_decoder
	.byte	2
	.space	3
	.global	subghz_protocol_gangqi_encoder
	.section	.rodata.subghz_protocol_gangqi_encoder,"a"
	.align	2
	.type	subghz_protocol_gangqi_encoder, %object
	.size	subghz_protocol_gangqi_encoder, 20
subghz_protocol_gangqi_encoder:
	.word	subghz_protocol_encoder_gangqi_alloc
	.word	subghz_protocol_encoder_gangqi_free
	.word	subghz_protocol_encoder_gangqi_deserialize
	.word	subghz_protocol_encoder_gangqi_stop
	.word	subghz_protocol_encoder_gangqi_yield
	.global	subghz_protocol_gangqi_decoder
	.section	.rodata.subghz_protocol_gangqi_decoder,"a"
	.align	2
	.type	subghz_protocol_gangqi_decoder, %object
	.size	subghz_protocol_gangqi_decoder, 40
subghz_protocol_gangqi_decoder:
	.word	subghz_protocol_decoder_gangqi_alloc
	.word	subghz_protocol_decoder_gangqi_free
	.word	subghz_protocol_decoder_gangqi_feed
	.word	subghz_protocol_decoder_gangqi_reset
	.word	0
	.word	subghz_protocol_decoder_gangqi_get_string
	.word	subghz_protocol_decoder_gangqi_serialize
	.word	subghz_protocol_decoder_gangqi_deserialize
	.word	subghz_protocol_decoder_gangqi_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_gangqi_pwm,"a"
	.align	1
	.type	subghz_protocol_gangqi_pwm, %object
	.size	subghz_protocol_gangqi_pwm, 26
subghz_protocol_gangqi_pwm:
	.short	500
	.short	1200
	.short	1200
	.short	500
	.byte	1
	.space	1
	.byte	34
	.space	3
	.short	2200
	.short	2200
	.space	8
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC17:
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
