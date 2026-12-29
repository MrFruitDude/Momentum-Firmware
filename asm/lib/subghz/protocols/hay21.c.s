@ Main firmware build of lib/subghz/protocols/hay21.c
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
	.file	"hay21.c"
	.text
	.section	.text.subghz_protocol_encoder_hay21_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hay21_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hay21_alloc, %function
subghz_protocol_encoder_hay21_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #64
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_hay21
	.size	subghz_protocol_encoder_hay21_alloc, .-subghz_protocol_encoder_hay21_alloc
	.section	.text.subghz_protocol_hay21_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_hay21_remote_controller, %function
subghz_protocol_hay21_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	lsrs	r2, r3, #13
	push	{r4, lr}
	strb	r2, [r0, #30]
	ubfx	r2, r3, #5, #8
	ubfx	r3, r3, #1, #4
	str	r2, [r0, #24]
	str	r3, [r0, #32]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L20
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L20:
	pop	{r4, lr}
	movs	r0, #2
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_hay21_remote_controller, .-subghz_protocol_hay21_remote_controller
	.section	.text.subghz_protocol_decoder_hay21_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_alloc, %function
subghz_protocol_decoder_hay21_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L23:
	.align	2
.L22:
	.word	subghz_protocol_hay21
	.size	subghz_protocol_decoder_hay21_alloc, .-subghz_protocol_decoder_hay21_alloc
	.section	.text.subghz_protocol_decoder_hay21_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_feed, %function
subghz_protocol_decoder_hay21_feed:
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
	ldr	r2, [sp, #4]
	movw	r3, #4199
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #4192
	subhi	r3, r3, #4192
	addls	r3, r3, #8
	subhi	r3, r3, #8
	cmp	r3, #450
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
	cmp	r3, #700
	bcs	.L31
	rsb	r1, r3, #700
	cmp	r1, #149
	bls	.L32
.L33:
	cmp	r3, #300
	ite	cc
	rsbcc	r3, r3, #300
	subcs	r3, r3, #300
	cmp	r3, #149
	bhi	.L34
	ldr	r3, [sp, #4]
	cmp	r3, #700
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #700
	subcs	r3, r3, #700
	cmp	r3, #149
	bhi	.L34
	movs	r1, #0
	b	.L57
.L31:
	sub	r1, r3, #700
	cmp	r1, #149
	bhi	.L34
.L32:
	ldr	r2, [sp, #4]
	cmp	r2, #300
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #300
	subcs	r2, r2, #300
	cmp	r2, #149
	bhi	.L33
	movs	r1, #1
.L57:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L58
.L34:
	ldr	r2, [sp, #4]
	movw	r3, #4199
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #4192
	subhi	r3, r3, #4192
	addls	r3, r3, #8
	subhi	r3, r3, #8
	cmp	r3, #300
	bcs	.L30
	cmp	r1, #149
	bhi	.L43
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L43:
	ldr	r3, [r4, #20]
	cmp	r3, #300
	ite	cc
	rsbcc	r3, r3, #300
	subcs	r3, r3, #300
	cmp	r3, #149
	bhi	.L46
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L46:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #21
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
	.size	subghz_protocol_decoder_hay21_feed, .-subghz_protocol_decoder_hay21_feed
	.section	.text.subghz_protocol_decoder_hay21_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_deserialize, %function
subghz_protocol_decoder_hay21_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #21
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_hay21_deserialize, .-subghz_protocol_decoder_hay21_deserialize
	.section	.rodata.subghz_protocol_decoder_hay21_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"On/Off\000"
.LC1:
	.ascii	"Mode\000"
.LC2:
	.ascii	"Hold\000"
.LC3:
	.ascii	"Unknown\000"
.LC4:
	.ascii	"%s - %dbit\015\012Key:0x%06lX\015\012Serial:0x%02X\015"
	.ascii	"\012Btn:0x%01X - %s\015\012Cnt:%01X\015\012\000"
	.section	.text.subghz_protocol_decoder_hay21_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_get_string, %function
subghz_protocol_decoder_hay21_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #28
	adds	r0, r0, #40
	mov	r7, r1
	bl	subghz_protocol_hay21_remote_controller
	ldr	r3, .L67
	ldrb	r5, [r4, #70]	@ zero_extendqisi2
	ldr	r6, [r4, #72]
	str	r6, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #8
	strb	r2, [r3, #9]
	cmp	r5, #136
	mov	r2, #264
	strh	r2, [r3, #14]	@ movhi
	strb	r5, [r3, #11]
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	ldr	r1, [r4, #48]
	ldrb	r0, [r4, #64]	@ zero_extendqisi2
	beq	.L64
	cmp	r5, #195
	beq	.L65
	ldr	r4, .L67+4
	ldr	ip, .L67+20
	cmp	r5, #90
	it	ne
	movne	r4, ip
.L63:
	and	r6, r6, #15
	strd	r0, r5, [sp, #4]
	str	r1, [sp]
	strd	r4, r6, [sp, #12]
	ldr	r1, .L67+8
	mov	r0, r7
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L64:
	ldr	r4, .L67+12
	b	.L63
.L65:
	ldr	r4, .L67+16
	b	.L63
.L68:
	.align	2
.L67:
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC4
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.size	subghz_protocol_decoder_hay21_get_string, .-subghz_protocol_decoder_hay21_get_string
	.section	.rodata.subghz_protocol_encoder_hay21_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC6:
	.ascii	"SubGhzProtocolHay21\000"
	.section	.text.subghz_protocol_encoder_hay21_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hay21_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hay21_deserialize, %function
subghz_protocol_encoder_hay21_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r2, #21
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cmp	r0, #0
	bne	.L69
	add	r0, r4, #24
	bl	subghz_protocol_hay21_remote_controller
	bl	subghz_custom_btn_get
	mov	r7, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r7, .L71
	cmp	r7, #1
	bne	.L72
	cmp	r0, #136
	beq	.L75
	cmp	r0, #195
	beq	.L75
	cmp	r0, #90
	it	eq
	moveq	r3, #195
.L71:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L73
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L86
	ldr	r1, .L86+4
	movs	r0, #5
	bl	furi_log_print_format
.L73:
	movs	r3, #0
	mov	r1, r3
	movs	r2, #15
	add	r0, r4, #56
	bl	subghz_block_counter_next
	ldr	r3, [r4, #56]
	ldrb	r2, [r4, #54]	@ zero_extendqisi2
	ldr	r1, .L86+8
	lsls	r3, r3, #1
	orr	r3, r3, r2, lsl #13
	ldr	r2, [r4, #48]
	orr	r3, r3, r2, lsl #5
	orr	r3, r3, #1
	lsrs	r2, r2, #27
	strd	r3, r2, [r4, #32]
	mov	r0, r4
	movs	r2, #1
	bl	subghz_block_encoder_upload
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_save
.L69:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L72:
	cmp	r7, #2
	bne	.L71
	cmp	r0, #136
	beq	.L77
	cmp	r0, #195
	beq	.L78
	cmp	r0, #90
	it	eq
	moveq	r3, #136
	b	.L71
.L75:
	movs	r3, #90
	b	.L71
.L77:
	movs	r3, #195
	b	.L71
.L78:
	movs	r3, #136
	b	.L71
.L87:
	.align	2
.L86:
	.word	.LC5
	.word	.LC6
	.word	subghz_protocol_hay21_pwm
	.size	subghz_protocol_encoder_hay21_deserialize, .-subghz_protocol_encoder_hay21_deserialize
	.global	subghz_protocol_hay21
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Hay21\000"
	.section	.rodata.subghz_protocol_hay21,"a"
	.align	2
	.type	subghz_protocol_hay21, %object
	.size	subghz_protocol_hay21, 20
subghz_protocol_hay21:
	.word	.LC7
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_hay21_encoder
	.word	subghz_protocol_hay21_decoder
	.space	4
	.global	subghz_protocol_hay21_encoder
	.section	.rodata.subghz_protocol_hay21_encoder,"a"
	.align	2
	.type	subghz_protocol_hay21_encoder, %object
	.size	subghz_protocol_hay21_encoder, 20
subghz_protocol_hay21_encoder:
	.word	subghz_protocol_encoder_hay21_alloc
	.word	subghz_protocol_encoder_hay21_free
	.word	subghz_protocol_encoder_hay21_deserialize
	.word	subghz_protocol_encoder_hay21_stop
	.word	subghz_protocol_encoder_hay21_yield
	.global	subghz_protocol_hay21_decoder
	.section	.rodata.subghz_protocol_hay21_decoder,"a"
	.align	2
	.type	subghz_protocol_hay21_decoder, %object
	.size	subghz_protocol_hay21_decoder, 40
subghz_protocol_hay21_decoder:
	.word	subghz_protocol_decoder_hay21_alloc
	.word	subghz_protocol_decoder_hay21_free
	.word	subghz_protocol_decoder_hay21_feed
	.word	subghz_protocol_decoder_hay21_reset
	.word	0
	.word	subghz_protocol_decoder_hay21_get_string
	.word	subghz_protocol_decoder_hay21_serialize
	.word	subghz_protocol_decoder_hay21_deserialize
	.word	subghz_protocol_decoder_hay21_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_hay21_pwm,"a"
	.align	1
	.type	subghz_protocol_hay21_pwm, %object
	.size	subghz_protocol_hay21_pwm, 26
subghz_protocol_hay21_pwm:
	.short	300
	.short	700
	.short	700
	.short	300
	.byte	1
	.space	1
	.byte	21
	.space	3
	.short	4200
	.short	4200
	.space	8
