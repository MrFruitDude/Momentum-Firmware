@ Main firmware build of lib/subghz/protocols/magellan.c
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
	.file	"magellan.c"
	.text
	.section	.text.subghz_protocol_encoder_magellan_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_magellan_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_magellan_stop, %function
subghz_protocol_encoder_magellan_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_magellan_stop, .-subghz_protocol_encoder_magellan_stop
	.section	.text.subghz_protocol_encoder_magellan_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_magellan_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_magellan_yield, %function
subghz_protocol_encoder_magellan_yield:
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
	.size	subghz_protocol_encoder_magellan_yield, .-subghz_protocol_encoder_magellan_yield
	.section	.text.subghz_protocol_decoder_magellan_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_reset, %function
subghz_protocol_decoder_magellan_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_magellan_reset, .-subghz_protocol_decoder_magellan_reset
	.section	.rodata.subghz_protocol_encoder_magellan_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Magellan\000"
	.section	.text.subghz_protocol_encoder_magellan_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_magellan_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_magellan_alloc, %function
subghz_protocol_encoder_magellan_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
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
	.word	subghz_protocol_magellan
	.word	.LC0
	.size	subghz_protocol_encoder_magellan_alloc, .-subghz_protocol_encoder_magellan_alloc
	.section	.text.subghz_protocol_decoder_magellan_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_alloc, %function
subghz_protocol_decoder_magellan_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_magellan
	.word	.LC0
	.size	subghz_protocol_decoder_magellan_alloc, .-subghz_protocol_decoder_magellan_alloc
	.section	.text.subghz_protocol_encoder_magellan_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_magellan_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_magellan_free, %function
subghz_protocol_encoder_magellan_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_magellan_free, .-subghz_protocol_encoder_magellan_free
	.section	.text.subghz_protocol_decoder_magellan_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_free, %function
subghz_protocol_decoder_magellan_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_magellan_free, .-subghz_protocol_decoder_magellan_free
	.section	.text.subghz_protocol_decoder_magellan_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_deserialize, %function
subghz_protocol_decoder_magellan_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #32
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_magellan_deserialize, .-subghz_protocol_decoder_magellan_deserialize
	.section	.text.subghz_protocol_decoder_magellan_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_get_hash_data, %function
subghz_protocol_decoder_magellan_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_magellan_get_hash_data, .-subghz_protocol_decoder_magellan_get_hash_data
	.section	.text.subghz_protocol_decoder_magellan_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_serialize, %function
subghz_protocol_decoder_magellan_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_magellan_serialize, .-subghz_protocol_decoder_magellan_serialize
	.section	.rodata.subghz_protocol_decoder_magellan_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Nothing\000"
.LC2:
	.ascii	"Door\000"
.LC3:
	.ascii	"Motion\000"
.LC4:
	.ascii	"Smoke Alarm\000"
.LC5:
	.ascii	"REM1\000"
.LC6:
	.ascii	"Unknown\000"
.LC7:
	.ascii	"Reset\000"
.LC8:
	.ascii	"Arm1\000"
.LC9:
	.ascii	"Sealed\000"
.LC10:
	.ascii	"Btn1\000"
.LC11:
	.ascii	"Alarm\000"
.LC12:
	.ascii	"Btn2\000"
.LC13:
	.ascii	"Tamper\000"
.LC14:
	.ascii	"Btn3\000"
.LC15:
	.ascii	"Alarm + Tamper\000"
.LC16:
	.ascii	"LowBatt\000"
.LC17:
	.ascii	"BattOk\000"
.LC18:
	.ascii	"Learn\000"
.LC19:
	.ascii	"%s %dbit\015\012Key:0x%08lX\015\012Sn:%03ld%03ld, E"
	.ascii	"vent:0x%02X\015\012Stat:\000"
.LC20:
	.ascii	"Off1\000"
.LC21:
	.ascii	"%s - %s\000"
.LC22:
	.ascii	"REM2\000"
	.section	.text.subghz_protocol_decoder_magellan_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_get_string, %function
subghz_protocol_decoder_magellan_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r0, #48]
	lsrs	r0, r0, #8
	movs	r2, #24
	orr	r0, r0, r1, lsl #24
	lsrs	r1, r1, #8
	bl	subghz_protocol_blocks_reverse_key
	movs	r6, #8
	ldr	r1, .L52
	uxth	r3, r0
	str	r3, [r4, #64]
	ubfx	r2, r0, #16, #8
	lsrs	r3, r3, r6
	uxtb	r0, r0
	strb	r2, [r1, #11]
	strb	r2, [r4, #70]
	strh	r6, [r1, #14]	@ movhi
	str	r0, [sp, #8]
	str	r2, [sp, #12]
	str	r3, [sp, #4]
	ldr	r3, [r4, #48]
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r1, .L52+4
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	ldrb	r1, [r4, #70]	@ zero_extendqisi2
	lsrs	r3, r1, #4
	cmp	r3, #6
	bhi	.L26
	tbb	[pc, r3]
.L28:
	.byte	(.L45-.L28)/2
	.byte	(.L33-.L28)/2
	.byte	(.L32-.L28)/2
	.byte	(.L31-.L28)/2
	.byte	(.L30-.L28)/2
	.byte	(.L29-.L28)/2
	.byte	(.L27-.L28)/2
	.p2align 1
.L33:
	ldr	r2, .L52+8
.L34:
	and	r1, r1, #15
	cmp	r1, #11
	bhi	.L35
	tbb	[pc, r1]
.L37:
	.byte	(.L44-.L37)/2
	.byte	(.L43-.L37)/2
	.byte	(.L42-.L37)/2
	.byte	(.L41-.L37)/2
	.byte	(.L35-.L37)/2
	.byte	(.L35-.L37)/2
	.byte	(.L35-.L37)/2
	.byte	(.L35-.L37)/2
	.byte	(.L40-.L37)/2
	.byte	(.L46-.L37)/2
	.byte	(.L38-.L37)/2
	.byte	(.L36-.L37)/2
	.p2align 1
.L32:
	ldr	r2, .L52+12
	b	.L34
.L31:
	ldr	r2, .L52+16
	b	.L34
.L30:
	ldr	r2, .L52+20
	b	.L34
.L29:
	ldr	r3, .L52+24
	ldr	r2, .L52+20
.L39:
	ldr	r1, .L52+28
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_printf
.L27:
	ldr	r3, .L52+24
	ldr	r2, .L52+32
	b	.L39
.L26:
	ldr	r2, .L52+36
	b	.L34
.L45:
	ldr	r2, .L52+40
	b	.L34
.L40:
	ldr	r3, .L52+44
	b	.L39
.L44:
	tst	r3, #12
	ldr	r1, .L52+48
	ldr	r3, .L52+52
.L51:
	it	ne
	movne	r3, r1
	b	.L39
.L43:
	tst	r3, #12
	ldr	r1, .L52+56
	ldr	r3, .L52+60
	b	.L51
.L42:
	tst	r3, #12
	ldr	r1, .L52+64
	ldr	r3, .L52+68
	b	.L51
.L41:
	tst	r3, #12
	ldr	r1, .L52+72
	ldr	r3, .L52+76
	b	.L51
.L38:
	ldr	r3, .L52+80
	b	.L39
.L36:
	ldr	r3, .L52+84
	b	.L39
.L35:
	ldr	r3, .L52+36
	b	.L39
.L46:
	ldr	r3, .L52+88
	b	.L39
.L53:
	.align	2
.L52:
	.word	subghz_block_generic_global
	.word	.LC19
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC6
	.word	.LC1
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC17
	.word	.LC18
	.word	.LC16
	.size	subghz_protocol_decoder_magellan_get_string, .-subghz_protocol_decoder_magellan_get_string
	.section	.rodata.subghz_protocol_encoder_magellan_deserialize.str1.1,"aMS",%progbits,1
.LC23:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_magellan_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_magellan_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_magellan_deserialize, %function
subghz_protocol_encoder_magellan_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r2, #32
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cmp	r0, #0
	bne	.L54
	ldr	r1, .L62
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldr	r3, [r4, #20]
	ldr	r2, .L62+4
	ldr	r0, .L62+8
	ldr	r1, .L62+12
	strd	r2, r0, [r3]
	add	r6, r3, #104
	add	r2, r3, #8
.L56:
	strd	r1, r0, [r2]
	adds	r2, r2, #8
	cmp	r2, r6
	bne	.L56
	ldr	r2, .L62+16
	str	r1, [r3, #104]
	ldr	r1, .L62+20
	str	r2, [r3, #116]
	strd	r2, r1, [r3, #108]
	ldrb	r2, [r4, #52]	@ zero_extendqisi2
	add	r7, r3, #120
	subs	r0, r2, #1
.L57:
	adds	r1, r0, #1
	add	ip, r7, #4
	bne	.L59
	lsls	r2, r2, #1
	add	r1, r2, #30
	ldr	r0, .L62+12
	str	r0, [r3, r1, lsl #2]
	add	r1, r2, #31
	ldr	r0, .L62+24
	str	r0, [r3, r1, lsl #2]
	adds	r2, r2, #32
	movs	r3, #1
	str	r2, [r4, #16]
	strb	r3, [r4, #4]
.L54:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L59:
	ldrd	r1, r8, [r4, #32]
	rsb	lr, r0, #32
	sub	r6, r0, #32
	lsrs	r1, r1, r0
	lsl	lr, r8, lr
	lsr	r6, r8, r6
	orr	r1, r1, lr
	orrs	r1, r1, r6
	lsls	r6, r1, #31
	ittee	pl
	movpl	r6, #400
	movpl	r1, #200
	movmi	r6, #200
	movmi	r1, #400
	orr	r6, r6, #-2147483648
	orr	r1, r1, #1073741824
	str	r6, [r7], #8
	subs	r0, r0, #1
	str	r1, [ip]
	b	.L57
.L63:
	.align	2
.L62:
	.word	.LC23
	.word	-2147482848
	.word	1073742024
	.word	-2147483448
	.word	1073742224
	.word	-2147482448
	.word	1073781824
	.size	subghz_protocol_encoder_magellan_deserialize, .-subghz_protocol_encoder_magellan_deserialize
	.section	.text.subghz_protocol_magellan_crc8,"ax",%progbits
	.align	1
	.global	subghz_protocol_magellan_crc8
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_magellan_crc8, %function
subghz_protocol_magellan_crc8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	add	r1, r1, r0
	movs	r0, #0
.L65:
	cmp	r2, r1
	bne	.L69
	pop	{r4, pc}
.L69:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	movs	r4, #8
	eors	r0, r0, r3
.L68:
	tst	r0, #128
	lsl	r3, r0, #1
	it	ne
	eorne	r3, r3, #49
	subs	r4, r4, #1
	uxtb	r0, r3
	bne	.L68
	b	.L65
	.size	subghz_protocol_magellan_crc8, .-subghz_protocol_magellan_crc8
	.section	.text.subghz_protocol_decoder_magellan_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_feed, %function
subghz_protocol_decoder_magellan_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	cmp	r3, #4
	bhi	.L71
	tbb	[pc, r3]
.L74:
	.byte	(.L78-.L74)/2
	.byte	(.L77-.L74)/2
	.byte	(.L76-.L74)/2
	.byte	(.L75-.L74)/2
	.byte	(.L73-.L74)/2
	.p2align 1
.L78:
	cbz	r1, .L71
	cmp	r2, #199
	ite	ls
	rsbls	r3, r2, #200
	subhi	r3, r2, #200
	cmp	r3, #99
	bhi	.L71
	movs	r3, #1
	strd	r3, r2, [r4, #16]
	movs	r3, #0
.L123:
	strh	r3, [r4, #88]	@ movhi
	b	.L71
.L77:
	cbz	r1, .L81
.L90:
	str	r2, [r4, #20]
.L71:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L81:
	ldr	r3, [r4, #20]
	cmp	r3, #199
	ite	ls
	rsbls	r3, r3, #200
	subhi	r3, r3, #200
	cmp	r3, #99
	bhi	.L84
	cmp	r2, #199
	bhi	.L85
	rsb	r2, r2, #200
	cmp	r2, #99
	bls	.L86
.L84:
	movs	r3, #0
	b	.L122
.L85:
	sub	r3, r2, #200
	cmp	r3, #99
	bhi	.L87
.L86:
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
	b	.L123
.L87:
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #199
	bhi	.L84
	ldrh	r3, [r4, #88]
	cmp	r3, #10
	bls	.L84
	movs	r3, #2
.L122:
	str	r3, [r4, #16]
	b	.L71
.L76:
	cmp	r1, #0
	bne	.L90
	ldr	r3, [r4, #20]
	cmp	r3, #1200
	ite	cc
	rsbcc	r3, r3, #1200
	subcs	r3, r3, #1200
	cmp	r3, #300
	bcs	.L84
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #199
	bhi	.L84
	movs	r3, #3
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L71
.L75:
	cmp	r1, #0
	beq	.L84
	str	r2, [r4, #20]
	movs	r3, #4
	b	.L122
.L73:
	cmp	r1, #0
	bne	.L84
	ldr	r3, [r4, #20]
	cmp	r3, #199
	bhi	.L95
	rsb	r3, r3, #200
	cmp	r3, #99
	bls	.L96
.L97:
	cmp	r2, #1200
	bcc	.L84
	ldrb	r6, [r4, #32]	@ zero_extendqisi2
	cmp	r6, #32
	bne	.L107
	ldrd	r5, r7, [r4, #24]
	lsrs	r3, r5, #24
	strb	r3, [sp, #4]
	lsrs	r3, r5, #16
	strb	r3, [sp, #5]
	movs	r1, #3
	lsrs	r3, r5, #8
	add	r0, sp, #4
	strb	r3, [sp, #6]
	bl	subghz_protocol_magellan_crc8
	and	r3, r5, #255
	cmp	r3, r0
	bne	.L107
	ldr	r3, [r4, #4]
	strh	r6, [r4, #68]	@ movhi
	strd	r5, r7, [r4, #48]
	cbz	r3, .L107
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L107:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L122
.L95:
	sub	r1, r3, #200
	cmp	r1, #99
	bhi	.L98
.L96:
	cmp	r2, #400
	bcs	.L99
	rsb	r2, r2, #400
	cmp	r2, #99
	bhi	.L84
.L100:
	movs	r1, #1
.L125:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #3
	b	.L122
.L99:
	sub	r3, r2, #400
	cmp	r3, #99
	bhi	.L97
	b	.L100
.L98:
	cmp	r3, #400
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #99
	bhi	.L97
	cmp	r2, #199
	bhi	.L104
	rsb	r2, r2, #200
	cmp	r2, #99
	bhi	.L84
.L105:
	movs	r1, #0
	b	.L125
.L104:
	sub	r3, r2, #200
	cmp	r3, #99
	bhi	.L97
	b	.L105
	.size	subghz_protocol_decoder_magellan_feed, .-subghz_protocol_decoder_magellan_feed
	.global	subghz_protocol_magellan
	.section	.rodata.subghz_protocol_magellan,"a"
	.align	2
	.type	subghz_protocol_magellan, %object
	.size	subghz_protocol_magellan, 20
subghz_protocol_magellan:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_magellan_encoder
	.word	subghz_protocol_magellan_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_magellan_encoder
	.section	.rodata.subghz_protocol_magellan_encoder,"a"
	.align	2
	.type	subghz_protocol_magellan_encoder, %object
	.size	subghz_protocol_magellan_encoder, 20
subghz_protocol_magellan_encoder:
	.word	subghz_protocol_encoder_magellan_alloc
	.word	subghz_protocol_encoder_magellan_free
	.word	subghz_protocol_encoder_magellan_deserialize
	.word	subghz_protocol_encoder_magellan_stop
	.word	subghz_protocol_encoder_magellan_yield
	.global	subghz_protocol_magellan_decoder
	.section	.rodata.subghz_protocol_magellan_decoder,"a"
	.align	2
	.type	subghz_protocol_magellan_decoder, %object
	.size	subghz_protocol_magellan_decoder, 40
subghz_protocol_magellan_decoder:
	.word	subghz_protocol_decoder_magellan_alloc
	.word	subghz_protocol_decoder_magellan_free
	.word	subghz_protocol_decoder_magellan_feed
	.word	subghz_protocol_decoder_magellan_reset
	.word	0
	.word	subghz_protocol_decoder_magellan_get_string
	.word	subghz_protocol_decoder_magellan_serialize
	.word	subghz_protocol_decoder_magellan_deserialize
	.word	subghz_protocol_decoder_magellan_get_hash_data
	.word	0
