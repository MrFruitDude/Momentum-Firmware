@ Main firmware build of lib/subghz/protocols/hollarm.c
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
	.file	"hollarm.c"
	.text
	.section	.text.subghz_protocol_encoder_hollarm_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hollarm_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hollarm_alloc, %function
subghz_protocol_encoder_hollarm_alloc:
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
	.word	subghz_protocol_hollarm
	.size	subghz_protocol_encoder_hollarm_alloc, .-subghz_protocol_encoder_hollarm_alloc
	.section	.text.subghz_protocol_hollarm_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_hollarm_remote_controller, %function
subghz_protocol_hollarm_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r2, [r0, #8]
	ubfx	r1, r3, #8, #4
	lsrs	r3, r3, #16
	orr	r3, r3, r2, lsl #16
	bic	r3, r3, #-268435456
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
	.size	subghz_protocol_hollarm_remote_controller, .-subghz_protocol_hollarm_remote_controller
	.section	.text.subghz_protocol_decoder_hollarm_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_alloc, %function
subghz_protocol_decoder_hollarm_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L23:
	.align	2
.L22:
	.word	subghz_protocol_hollarm
	.size	subghz_protocol_decoder_hollarm_alloc, .-subghz_protocol_decoder_hollarm_alloc
	.section	.text.subghz_protocol_decoder_hollarm_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_feed, %function
subghz_protocol_decoder_hollarm_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L25
	cmp	r3, #2
	beq	.L26
	cmp	r3, #0
	bne	.L24
	cmp	r1, #0
	bne	.L24
	ldr	r3, [sp, #4]
	cmp	r3, #2400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2400
	subcs	r3, r3, #2400
	cmp	r3, #400
	bcs	.L24
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L52:
	movs	r3, #1
	b	.L51
.L25:
	cbz	r1, .L30
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L51:
	str	r3, [r4, #16]
	b	.L24
.L30:
	movs	r3, #0
	b	.L51
.L26:
	cmp	r1, #0
	bne	.L30
	ldr	r3, [r0, #20]
	cmp	r3, #199
	ite	ls
	rsbls	r3, r3, #200
	subhi	r3, r3, #200
	cmp	r3, #199
	bhi	.L33
	ldr	r3, [sp, #4]
	cmp	r3, #1000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bhi	.L36
	movs	r1, #0
.L53:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L52
.L36:
	ldr	r3, [sp, #4]
	cmp	r3, #1600
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1600
	subcs	r3, r3, #1600
	cmp	r3, #199
	bhi	.L33
	movs	r1, #1
	b	.L53
.L33:
	ldr	r3, [sp, #4]
	cmp	r3, #2400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2400
	subcs	r3, r3, #2400
	cmp	r3, #199
	bhi	.L30
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	ldrb	r5, [r4, #32]	@ zero_extendqisi2
	cmp	r5, #42
	bne	.L42
	ldrd	r1, r0, [r4, #24]
	strh	r5, [r4, #68]	@ movhi
	lsrs	r2, r1, #2
	lsrs	r5, r1, #26
	orr	r2, r2, r0, lsl #30
	lsrs	r3, r0, #2
	orr	r5, r5, r0, lsl #6
	strd	r2, r3, [r4, #48]
	add	r3, r3, r5
	lsrs	r5, r1, #18
	orr	r5, r5, r0, lsl #14
	add	r3, r3, r5
	add	r3, r3, r1, lsr #10
	and	r3, r3, #255
	movs	r1, #0
	and	r2, r2, #255
	cmp	r1, r1
	it	eq
	cmpeq	r3, r2
	beq	.L43
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #48]
	strd	r2, [r4, #24]
	strh	r1, [r4, #68]	@ movhi
	strb	r1, [r4, #32]
	str	r1, [r4, #16]
.L24:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L43:
	ldr	r3, [r4, #4]
	cbz	r3, .L42
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L42:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L51
	.size	subghz_protocol_decoder_hollarm_feed, .-subghz_protocol_decoder_hollarm_feed
	.section	.text.subghz_protocol_decoder_hollarm_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_deserialize, %function
subghz_protocol_decoder_hollarm_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #42
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_hollarm_deserialize, .-subghz_protocol_decoder_hollarm_deserialize
	.section	.rodata.subghz_protocol_decoder_hollarm_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC18:
	.ascii	"%s %db\015\012Key: 0x%02lX%08lX\015\012Serial: 0x%0"
	.ascii	"6lX  Sum: %02X\015\012Btn: 0x%01X - %s\015\012\000"
	.section	.text.subghz_protocol_decoder_hollarm_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_get_string, %function
subghz_protocol_decoder_hollarm_get_string:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #92
	adds	r0, r0, #40
	mov	r8, r1
	bl	subghz_protocol_hollarm_remote_controller
	ldrd	r7, r6, [r4, #48]
	ldr	r3, .L60
	ldrb	ip, [r4, #70]	@ zero_extendqisi2
	strb	ip, [r3, #11]
	mov	r2, #260
	strh	r2, [r3, #14]	@ movhi
	lsrs	r3, r7, #24
	orr	r3, r3, r6, lsl #8
	add	fp, r3, r6
	ldr	r5, .L60+4
	ldr	lr, [r4, #40]
	ldrh	r9, [r4, #68]
	ldr	r10, [r4, #64]
	lsrs	r3, r7, #16
	orr	r3, r3, r6, lsl #16
	add	fp, fp, r3
	ldmia	r5!, {r0, r1, r2, r3}
	add	r4, sp, #24
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	cmp	ip, #15
	ittet	ls
	addls	r3, sp, #88
	addls	r3, r3, ip, lsl #2
	ldrhi	r3, .L60+8
	ldrls	r3, [r3, #-64]
	ldr	r1, .L60+12
	add	fp, fp, r7, lsr #8
	and	fp, fp, #255
	strd	ip, r3, [sp, #16]
	strd	r10, fp, [sp, #8]
	strd	r6, r7, [sp]
	mov	r3, r9
	mov	r2, lr
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L61:
	.align	2
.L60:
	.word	subghz_block_generic_global
	.word	.LANCHOR0
	.word	.LC0
	.word	.LC18
	.size	subghz_protocol_decoder_hollarm_get_string, .-subghz_protocol_decoder_hollarm_get_string
	.section	.rodata.subghz_protocol_encoder_hollarm_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC19:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC20:
	.ascii	"SubGhzProtocolHollarm\000"
	.section	.text.subghz_protocol_encoder_hollarm_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hollarm_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hollarm_deserialize, %function
subghz_protocol_encoder_hollarm_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movs	r2, #42
	mov	r4, r0
	mov	r7, r1
	bl	subghz_block_encoder_deserialize
	mov	r6, r0
	cmp	r0, #0
	bne	.L62
	add	r0, r4, #24
	bl	subghz_protocol_hollarm_remote_controller
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L64
	cmp	r5, #1
	bne	.L65
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L64
	tbb	[pc, r2]
.L68:
	.byte	(.L73-.L68)/2
	.byte	(.L67-.L68)/2
	.byte	(.L64-.L68)/2
	.byte	(.L67-.L68)/2
	.byte	(.L64-.L68)/2
	.byte	(.L64-.L68)/2
	.byte	(.L64-.L68)/2
	.byte	(.L67-.L68)/2
	.p2align 1
.L65:
	cmp	r5, #2
	bne	.L69
	cmp	r0, #4
	beq	.L73
	bhi	.L70
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #4
.L64:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L72
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L85
	ldr	r1, .L85+4
	movs	r0, #5
	bl	furi_log_print_format
.L72:
	ldr	r1, [r4, #32]
	ldr	r3, [r4, #36]
	ldrb	r0, [r4, #54]	@ zero_extendqisi2
	bic	r1, r1, #4080
	bic	r1, r1, #15
	lsrs	r2, r1, #24
	orr	r0, r1, r0, lsl #8
	orr	r2, r2, r3, lsl #8
	lsrs	r1, r1, #16
	adds	r5, r3, r2
	orr	r1, r1, r3, lsl #16
	add	r5, r5, r1
	add	r5, r5, r0, lsr #8
	and	r5, r5, #255
	orrs	r5, r5, r0
	movs	r2, #1
	str	r5, [r4, #32]
	str	r2, [sp, #4]
	ldrb	r2, [r4, #52]	@ zero_extendqisi2
	str	r2, [sp]
	lsls	r3, r3, #2
	ldr	r1, .L85+8
	ldr	r0, [r4, #20]
	lsls	r2, r5, #2
	orr	r3, r3, r5, lsr #30
	bl	subghz_block_upload_bits
	ldr	r3, [r0, #-4]
	mov	r2, #2400
	bfi	r3, r2, #0, #30
	str	r3, [r0, #-4]
	ldr	r3, [r4, #20]
	subs	r0, r0, r3
	asrs	r0, r0, #2
	str	r0, [r4, #16]
	mov	r1, r7
	mov	r0, r4
	bl	subghz_block_encoder_save
.L62:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L70:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L64
.L69:
	cmp	r5, #3
	bne	.L64
	cmp	r0, #4
	beq	.L76
	bhi	.L71
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #8
	b	.L64
.L71:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L64
.L67:
	movs	r3, #1
	b	.L64
.L73:
	movs	r3, #2
	b	.L64
.L76:
	movs	r3, #8
	b	.L64
.L86:
	.align	2
.L85:
	.word	.LC19
	.word	.LC20
	.word	subghz_protocol_hollarm_bits
	.size	subghz_protocol_encoder_hollarm_deserialize, .-subghz_protocol_encoder_hollarm_deserialize
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Disarm\000"
.LC2:
	.ascii	"Arm\000"
.LC3:
	.ascii	"0x3\000"
.LC4:
	.ascii	"Ringtone/Alarm\000"
.LC5:
	.ascii	"0x5\000"
.LC6:
	.ascii	"0x6\000"
.LC7:
	.ascii	"0x7\000"
.LC8:
	.ascii	"Ring\000"
.LC9:
	.ascii	"Settings mode\000"
.LC10:
	.ascii	"Exit settings\000"
.LC11:
	.ascii	"Vibro sens. setting\000"
.LC12:
	.ascii	"Not used\012(in settings)\000"
.LC13:
	.ascii	"Volume setting\000"
.LC14:
	.ascii	"0xE\000"
.LC15:
	.ascii	"0xF\000"
	.section	.rodata.subghz_protocol_hollarm_bits,"a"
	.align	1
	.type	subghz_protocol_hollarm_bits, %object
	.size	subghz_protocol_hollarm_bits, 10
subghz_protocol_hollarm_bits:
	.short	200
	.short	1000
	.short	200
	.short	1600
	.byte	1
	.space	1
	.global	subghz_protocol_hollarm
	.section	.rodata.str1.1
.LC21:
	.ascii	"Hollarm\000"
	.section	.rodata.subghz_protocol_hollarm,"a"
	.align	2
	.type	subghz_protocol_hollarm, %object
	.size	subghz_protocol_hollarm, 20
subghz_protocol_hollarm:
	.word	.LC21
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_hollarm_encoder
	.word	subghz_protocol_hollarm_decoder
	.byte	2
	.space	3
	.global	subghz_protocol_hollarm_encoder
	.section	.rodata.subghz_protocol_hollarm_encoder,"a"
	.align	2
	.type	subghz_protocol_hollarm_encoder, %object
	.size	subghz_protocol_hollarm_encoder, 20
subghz_protocol_hollarm_encoder:
	.word	subghz_protocol_encoder_hollarm_alloc
	.word	subghz_protocol_encoder_hollarm_free
	.word	subghz_protocol_encoder_hollarm_deserialize
	.word	subghz_protocol_encoder_hollarm_stop
	.word	subghz_protocol_encoder_hollarm_yield
	.global	subghz_protocol_hollarm_decoder
	.section	.rodata.subghz_protocol_hollarm_decoder,"a"
	.align	2
	.type	subghz_protocol_hollarm_decoder, %object
	.size	subghz_protocol_hollarm_decoder, 40
subghz_protocol_hollarm_decoder:
	.word	subghz_protocol_decoder_hollarm_alloc
	.word	subghz_protocol_decoder_hollarm_free
	.word	subghz_protocol_decoder_hollarm_feed
	.word	subghz_protocol_decoder_hollarm_reset
	.word	0
	.word	subghz_protocol_decoder_hollarm_get_string
	.word	subghz_protocol_decoder_hollarm_serialize
	.word	subghz_protocol_decoder_hollarm_deserialize
	.word	subghz_protocol_decoder_hollarm_get_hash_data
	.word	0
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
@ The same code is also used as:
	.global	subghz_protocol_decoder_secplus_v1_deserialize
	.thumb_set	subghz_protocol_decoder_secplus_v1_deserialize, subghz_protocol_decoder_hollarm_deserialize
