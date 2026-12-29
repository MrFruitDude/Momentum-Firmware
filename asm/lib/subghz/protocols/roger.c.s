@ Main firmware build of lib/subghz/protocols/roger.c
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
	.file	"roger.c"
	.text
	.section	.text.subghz_protocol_encoder_roger_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_roger_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_roger_alloc, %function
subghz_protocol_encoder_roger_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #128
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_roger
	.size	subghz_protocol_encoder_roger_alloc, .-subghz_protocol_encoder_roger_alloc
	.section	.text.subghz_protocol_roger_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_roger_check_remote_controller, %function
subghz_protocol_roger_check_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r1, [r0, #8]
	lsrs	r2, r3, #12
	orr	r2, r2, r1, lsl #20
	ubfx	r3, r3, #8, #4
	push	{r4, lr}
	str	r2, [r0, #24]
	strb	r3, [r0, #30]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L20
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L20:
	pop	{r4, lr}
	movs	r0, #3
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_roger_check_remote_controller, .-subghz_protocol_roger_check_remote_controller
	.section	.text.subghz_protocol_decoder_roger_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_alloc, %function
subghz_protocol_decoder_roger_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L23:
	.align	2
.L22:
	.word	subghz_protocol_roger
	.size	subghz_protocol_decoder_roger_alloc, .-subghz_protocol_decoder_roger_alloc
	.section	.text.subghz_protocol_decoder_roger_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_feed, %function
subghz_protocol_decoder_roger_feed:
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
	movw	r3, #9499
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #9472
	subhi	r3, r3, #9472
	addls	r3, r3, #28
	subhi	r3, r3, #28
	movw	r2, #1349
	cmp	r3, r2
	bhi	.L24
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
	cmp	r3, #1000
	bcs	.L31
	rsb	r1, r3, #1000
	cmp	r1, #270
	bcc	.L32
.L33:
	cmp	r3, #500
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #270
	bcs	.L34
	ldr	r3, [sp, #4]
	cmp	r3, #1000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #270
	bcs	.L34
	movs	r1, #0
	b	.L57
.L31:
	sub	r1, r3, #1000
	cmp	r1, #270
	bcs	.L34
.L32:
	ldr	r2, [sp, #4]
	cmp	r2, #500
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #270
	bcs	.L33
	movs	r1, #1
.L57:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L58
.L34:
	ldr	r2, [sp, #4]
	movw	r3, #9499
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #9472
	subhi	r3, r3, #9472
	addls	r3, r3, #28
	subhi	r3, r3, #28
	movw	r2, #1349
	cmp	r3, r2
	bhi	.L30
	cmp	r1, #270
	bcs	.L43
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L43:
	ldr	r3, [r4, #20]
	cmp	r3, #500
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #270
	bcs	.L46
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L46:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #28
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
	.size	subghz_protocol_decoder_roger_feed, .-subghz_protocol_decoder_roger_feed
	.section	.text.subghz_protocol_decoder_roger_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_deserialize, %function
subghz_protocol_decoder_roger_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #28
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_roger_deserialize, .-subghz_protocol_decoder_roger_deserialize
	.section	.rodata.subghz_protocol_decoder_roger_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key: 0x%07lX\015\012Serial: 0x%04lX\015"
	.ascii	"\012End: 0x%02lX\015\012Btn: %01X\000"
	.section	.text.subghz_protocol_decoder_roger_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_get_string, %function
subghz_protocol_decoder_roger_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_roger_check_remote_controller
	ldr	r3, .L63
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	mov	r1, #260
	strh	r1, [r3, #14]	@ movhi
	ldr	r3, [r4, #48]
	str	r2, [sp, #12]
	uxtb	r2, r3
	str	r2, [sp, #8]
	ldr	r2, [r4, #64]
	str	r2, [sp, #4]
	bic	r3, r3, #-268435456
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L63+4
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L64:
	.align	2
.L63:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_roger_get_string, .-subghz_protocol_decoder_roger_get_string
	.section	.rodata.subghz_protocol_encoder_roger_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC2:
	.ascii	"SubGhzProtocolRoger\000"
.LC3:
	.ascii	"Key\000"
	.section	.text.subghz_protocol_encoder_roger_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_roger_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_roger_deserialize, %function
subghz_protocol_encoder_roger_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movs	r2, #28
	mov	r4, r0
	mov	r7, r1
	bl	subghz_block_encoder_deserialize
	mov	r6, r0
	cmp	r0, #0
	bne	.L65
	add	r0, r4, #24
	bl	subghz_protocol_roger_check_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #7]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L68
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L68:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L69
	cmp	r5, #1
	bne	.L70
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L69
	tbb	[pc, r2]
.L72:
	.byte	(.L73-.L72)/2
	.byte	(.L82-.L72)/2
	.byte	(.L69-.L72)/2
	.byte	(.L82-.L72)/2
	.byte	(.L69-.L72)/2
	.byte	(.L69-.L72)/2
	.byte	(.L69-.L72)/2
	.byte	(.L82-.L72)/2
	.p2align 1
.L73:
	movs	r3, #2
.L69:
	add	r0, sp, #7
	strb	r3, [sp, #7]
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L77
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L98
	ldr	r1, .L98+4
	movs	r0, #5
	bl	furi_log_print_format
.L77:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	ldrb	r2, [r4, #54]	@ zero_extendqisi2
	cmp	r3, r2
	bne	.L78
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, [r4, #48]
	movw	r1, #257
	umull	r3, r1, r3, r1
	orr	r3, r3, r2, lsl #12
	lsrs	r2, r2, #20
.L97:
	strd	r3, r2, [r4, #32]
.L79:
	ldr	r1, .L98+8
	movs	r2, #1
	mov	r0, r4
	bl	subghz_block_encoder_upload
	ldrd	r2, [r4, #32]
	ldr	r1, .L98+12
	mov	r0, r7
	bl	subghz_block_update_hex64
	cbz	r0, .L65
	movs	r3, #1
	strb	r3, [r4, #4]
.L65:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L70:
	cmp	r5, #2
	bne	.L74
	cmp	r0, #4
	beq	.L73
	bhi	.L75
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #4
	b	.L69
.L75:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L69
.L74:
	cmp	r5, #3
	bne	.L69
	cmp	r0, #4
	beq	.L85
	bhi	.L76
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #8
	b	.L69
.L76:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L69
.L82:
	movs	r3, #1
	b	.L69
.L85:
	movs	r3, #8
	b	.L69
.L78:
	cmp	r3, #35
	bne	.L80
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L79
	ldr	r3, [r4, #48]
	lsrs	r2, r3, #20
	lsls	r3, r3, #12
	orr	r3, r3, #288
	b	.L97
.L80:
	cmp	r3, #32
	bne	.L79
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L79
	ldr	r2, [r4, #48]
	movw	r3, #547
	lsrs	r1, r2, #20
	orr	r3, r3, r2, lsl #12
	strd	r3, r1, [r4, #32]
	b	.L79
.L99:
	.align	2
.L98:
	.word	.LC1
	.word	.LC2
	.word	subghz_protocol_roger_pwm
	.word	.LC3
	.size	subghz_protocol_encoder_roger_deserialize, .-subghz_protocol_encoder_roger_deserialize
	.global	subghz_protocol_roger
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Roger\000"
	.section	.rodata.subghz_protocol_roger,"a"
	.align	2
	.type	subghz_protocol_roger, %object
	.size	subghz_protocol_roger, 20
subghz_protocol_roger:
	.word	.LC4
	.byte	1
	.space	1
	.short	954
	.word	subghz_protocol_roger_encoder
	.word	subghz_protocol_roger_decoder
	.space	4
	.global	subghz_protocol_roger_encoder
	.section	.rodata.subghz_protocol_roger_encoder,"a"
	.align	2
	.type	subghz_protocol_roger_encoder, %object
	.size	subghz_protocol_roger_encoder, 20
subghz_protocol_roger_encoder:
	.word	subghz_protocol_encoder_roger_alloc
	.word	subghz_protocol_encoder_roger_free
	.word	subghz_protocol_encoder_roger_deserialize
	.word	subghz_protocol_encoder_roger_stop
	.word	subghz_protocol_encoder_roger_yield
	.global	subghz_protocol_roger_decoder
	.section	.rodata.subghz_protocol_roger_decoder,"a"
	.align	2
	.type	subghz_protocol_roger_decoder, %object
	.size	subghz_protocol_roger_decoder, 40
subghz_protocol_roger_decoder:
	.word	subghz_protocol_decoder_roger_alloc
	.word	subghz_protocol_decoder_roger_free
	.word	subghz_protocol_decoder_roger_feed
	.word	subghz_protocol_decoder_roger_reset
	.word	subghz_protocol_decoder_roger_get_hash_data
	.word	subghz_protocol_decoder_roger_get_string
	.word	subghz_protocol_decoder_roger_serialize
	.word	subghz_protocol_decoder_roger_deserialize
	.space	8
	.section	.rodata.subghz_protocol_roger_pwm,"a"
	.align	1
	.type	subghz_protocol_roger_pwm, %object
	.size	subghz_protocol_roger_pwm, 26
subghz_protocol_roger_pwm:
	.short	500
	.short	1000
	.short	1000
	.short	500
	.byte	1
	.space	1
	.byte	28
	.space	3
	.short	9500
	.short	9500
	.space	8
