@ Main firmware build of lib/subghz/protocols/allstar_firefly.c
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
	.file	"allstar_firefly.c"
	.text
	.section	.text.subghz_protocol_encoder_allstar_firefly_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_stop, %function
subghz_protocol_encoder_allstar_firefly_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_allstar_firefly_stop, .-subghz_protocol_encoder_allstar_firefly_stop
	.section	.text.subghz_protocol_encoder_allstar_firefly_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_yield, %function
subghz_protocol_encoder_allstar_firefly_yield:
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
	.size	subghz_protocol_encoder_allstar_firefly_yield, .-subghz_protocol_encoder_allstar_firefly_yield
	.section	.text.subghz_protocol_decoder_allstar_firefly_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_reset, %function
subghz_protocol_decoder_allstar_firefly_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_allstar_firefly_reset, .-subghz_protocol_decoder_allstar_firefly_reset
	.section	.rodata.subghz_protocol_encoder_allstar_firefly_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Allstar Firefly\000"
	.section	.text.subghz_protocol_encoder_allstar_firefly_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_alloc, %function
subghz_protocol_encoder_allstar_firefly_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #5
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
	.word	subghz_protocol_allstar_firefly
	.word	.LC0
	.size	subghz_protocol_encoder_allstar_firefly_alloc, .-subghz_protocol_encoder_allstar_firefly_alloc
	.section	.text.subghz_protocol_decoder_allstar_firefly_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_alloc, %function
subghz_protocol_decoder_allstar_firefly_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #88
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_allstar_firefly
	.word	.LC0
	.size	subghz_protocol_decoder_allstar_firefly_alloc, .-subghz_protocol_decoder_allstar_firefly_alloc
	.section	.text.subghz_protocol_encoder_allstar_firefly_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_free, %function
subghz_protocol_encoder_allstar_firefly_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_allstar_firefly_free, .-subghz_protocol_encoder_allstar_firefly_free
	.section	.text.subghz_protocol_decoder_allstar_firefly_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_free, %function
subghz_protocol_decoder_allstar_firefly_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_allstar_firefly_free, .-subghz_protocol_decoder_allstar_firefly_free
	.section	.text.subghz_protocol_decoder_allstar_firefly_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_deserialize, %function
subghz_protocol_decoder_allstar_firefly_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #18
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_allstar_firefly_deserialize, .-subghz_protocol_decoder_allstar_firefly_deserialize
	.section	.text.subghz_protocol_decoder_allstar_firefly_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_feed, %function
subghz_protocol_decoder_allstar_firefly_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L24
	cmp	r3, #2
	beq	.L25
	cbnz	r3, .L23
	cbnz	r1, .L23
	ldr	r2, [sp, #4]
	movw	r3, #29999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #29952
	subhi	r3, r3, #29952
	addls	r3, r3, #48
	subhi	r3, r3, #48
	movw	r2, #1499
	cmp	r3, r2
	bhi	.L23
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L57:
	movs	r3, #1
	b	.L55
.L24:
	cbz	r1, .L29
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L55:
	str	r3, [r4, #16]
.L23:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L29:
	movs	r3, #0
	b	.L55
.L25:
	cmp	r1, #0
	bne	.L29
	ldr	r3, [r0, #20]
	cmp	r3, #4000
	bcs	.L30
	rsb	r1, r3, #4000
	cmp	r1, #300
	bcc	.L31
.L32:
	cmp	r3, #600
	ite	cc
	rsbcc	r3, r3, #600
	subcs	r3, r3, #600
	cmp	r3, #300
	bcs	.L33
	ldr	r3, [sp, #4]
	cmp	r3, #4000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #4000
	subcs	r3, r3, #4000
	cmp	r3, #300
	bcs	.L33
	movs	r1, #0
	b	.L56
.L30:
	sub	r1, r3, #4000
	cmp	r1, #300
	bcs	.L33
.L31:
	ldr	r2, [sp, #4]
	cmp	r2, #600
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #600
	subcs	r2, r2, #600
	cmp	r2, #300
	bcs	.L32
	movs	r1, #1
.L56:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L57
.L33:
	ldr	r2, [sp, #4]
	movw	r3, #29999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #29952
	subhi	r3, r3, #29952
	addls	r3, r3, #48
	subhi	r3, r3, #48
	movw	r2, #1499
	cmp	r3, r2
	bhi	.L29
	cmp	r1, #300
	bcs	.L42
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L42:
	ldr	r3, [r4, #20]
	cmp	r3, #600
	ite	cc
	rsbcc	r3, r3, #600
	subcs	r3, r3, #600
	cmp	r3, #300
	bcs	.L45
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L45:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L47
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L47
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L47:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L55
	.size	subghz_protocol_decoder_allstar_firefly_feed, .-subghz_protocol_decoder_allstar_firefly_feed
	.section	.text.subghz_protocol_decoder_allstar_firefly_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_get_hash_data, %function
subghz_protocol_decoder_allstar_firefly_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_allstar_firefly_get_hash_data, .-subghz_protocol_decoder_allstar_firefly_get_hash_data
	.section	.text.subghz_protocol_decoder_allstar_firefly_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_serialize, %function
subghz_protocol_decoder_allstar_firefly_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_allstar_firefly_serialize, .-subghz_protocol_decoder_allstar_firefly_serialize
	.section	.rodata.subghz_protocol_decoder_allstar_firefly_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %db\015\012Key:0x%05lX Yek:0x%05lX\015\012  +:  "
	.ascii	" %c%c%c%c%c%c%c%c%c\015\012  o:   %c%c%c%c%c%c%c%c%"
	.ascii	"c\015\012  -:   %c%c%c%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_allstar_firefly_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_get_string, %function
subghz_protocol_decoder_allstar_firefly_get_string:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #140
	mov	r4, r0
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	str	r1, [sp, #132]
	ldrd	r0, [r0, #48]
	bl	subghz_protocol_blocks_reverse_key
	ldr	r3, [r4, #40]
	str	r3, [sp, #124]
	ldrh	r3, [r4, #68]
	str	r3, [sp, #128]
	ldr	r3, [r4, #48]
	ubfx	ip, r3, #16, #2
	ubfx	r2, r3, #0, #20
	ubfx	r7, r3, #14, #2
	cmp	ip, #3
	str	r2, [sp]
	ubfx	r2, r0, #0, #20
	str	r2, [sp, #4]
	ubfx	r6, r3, #12, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r7, #3
	str	r2, [sp, #8]
	ubfx	r5, r3, #10, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r6, #3
	str	r2, [sp, #12]
	ubfx	r4, r3, #8, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r5, #3
	str	r2, [sp, #16]
	ubfx	r0, r3, #6, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r4, #3
	str	r2, [sp, #20]
	ubfx	r1, r3, #4, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r0, #3
	str	r2, [sp, #24]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r1, #3
	str	r2, [sp, #28]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	str	r2, [sp, #32]
	ubfx	r2, r3, #2, #2
	cmp	r2, #3
	and	r3, r3, #3
	str	r2, [sp, #120]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r3, #3
	str	r2, [sp, #36]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	ip, #2
	str	r2, [sp, #40]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r7, #2
	str	r2, [sp, #44]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r6, #2
	str	r2, [sp, #48]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r5, #2
	str	r2, [sp, #52]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r4, #2
	ite	eq
	moveq	lr, #42
	movne	lr, #95
	str	r2, [sp, #56]
	cmp	r0, #2
	ldr	r2, [sp, #120]
	ite	eq
	moveq	r8, #42
	movne	r8, #95
	cmp	r1, #2
	ite	eq
	moveq	r9, #42
	movne	r9, #95
	cmp	r2, #2
	ite	eq
	moveq	r10, #42
	movne	r10, #95
	cmp	r3, #2
	ite	eq
	moveq	fp, #42
	movne	fp, #95
	cmp	ip, #0
	ite	ne
	movne	ip, #95
	moveq	ip, #42
	cmp	r7, #0
	ite	ne
	movne	r7, #95
	moveq	r7, #42
	cmp	r6, #0
	ite	ne
	movne	r6, #95
	moveq	r6, #42
	cmp	r5, #0
	ite	ne
	movne	r5, #95
	moveq	r5, #42
	cmp	r4, #0
	ite	ne
	movne	r4, #95
	moveq	r4, #42
	cmp	r0, #0
	ite	ne
	movne	r0, #95
	moveq	r0, #42
	cmp	r1, #0
	ite	ne
	movne	r1, #95
	moveq	r1, #42
	cmp	r2, #0
	ite	ne
	movne	r2, #95
	moveq	r2, #42
	cmp	r3, #0
	ite	ne
	movne	r3, #95
	moveq	r3, #42
	strd	r0, r1, [sp, #100]
	strd	r2, r3, [sp, #108]
	strd	fp, ip, [sp, #76]
	strd	r5, r4, [sp, #92]
	strd	r7, r6, [sp, #84]
	ldr	r1, .L115
	strd	r9, r10, [sp, #68]
	strd	lr, r8, [sp, #60]
	ldrd	r2, r3, [sp, #124]
	ldr	r0, [sp, #132]
	bl	furi_string_cat_printf
	add	sp, sp, #140
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L116:
	.align	2
.L115:
	.word	.LC1
	.size	subghz_protocol_decoder_allstar_firefly_get_string, .-subghz_protocol_decoder_allstar_firefly_get_string
	.section	.rodata.subghz_protocol_encoder_allstar_firefly_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_allstar_firefly_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_deserialize, %function
subghz_protocol_encoder_allstar_firefly_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #18
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L117
	movs	r3, #1
	add	r2, r4, #8
	ldr	r1, .L127
	ldr	fp, .L127+4
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrb	r0, [r4, #52]	@ zero_extendqisi2
	mov	r2, r5
	mov	r3, r0
.L119:
	cbnz	r3, .L123
	lsls	r0, r0, #1
	movs	r3, #1
	str	r0, [r4, #16]
	strb	r3, [r4, #4]
.L117:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L120:
	cmp	r3, #1
	beq	.L125
	mov	r1, #600
	mov	r3, #4000
.L122:
	orr	r3, r3, #1073741824
	orr	r1, r1, #-2147483648
	str	r1, [r9]
	str	r3, [r7, r8]
	mov	r3, r6
.L123:
	ldrd	r1, r10, [r4, #32]
	subs	r6, r3, #1
	rsb	lr, r3, #33
	sub	ip, r3, #33
	lsrs	r1, r1, r6
	lsl	lr, r10, lr
	orr	r1, r1, lr
	lsr	ip, r10, ip
	ldr	r7, [r4, #20]
	orr	r1, r1, ip
	tst	r1, #1
	add	r9, r7, r2
	add	r8, r2, #4
	uxtb	r3, r3
	add	r2, r2, #8
	beq	.L120
	cmp	r3, #1
	beq	.L124
	mov	r1, #4000
	mov	r3, #600
	b	.L122
.L124:
	mov	r3, #4000
.L121:
	orr	r3, r3, #-2147483648
	str	r3, [r9]
	str	fp, [r7, r8]
	mov	r3, r6
	b	.L119
.L125:
	mov	r3, #600
	b	.L121
.L128:
	.align	2
.L127:
	.word	.LC2
	.word	1073772224
	.size	subghz_protocol_encoder_allstar_firefly_deserialize, .-subghz_protocol_encoder_allstar_firefly_deserialize
	.global	subghz_protocol_allstar_firefly
	.section	.rodata.subghz_protocol_allstar_firefly,"a"
	.align	2
	.type	subghz_protocol_allstar_firefly, %object
	.size	subghz_protocol_allstar_firefly, 20
subghz_protocol_allstar_firefly:
	.word	.LC0
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_allstar_firefly_encoder
	.word	subghz_protocol_allstar_firefly_decoder
	.space	4
	.global	subghz_protocol_allstar_firefly_encoder
	.section	.rodata.subghz_protocol_allstar_firefly_encoder,"a"
	.align	2
	.type	subghz_protocol_allstar_firefly_encoder, %object
	.size	subghz_protocol_allstar_firefly_encoder, 20
subghz_protocol_allstar_firefly_encoder:
	.word	subghz_protocol_encoder_allstar_firefly_alloc
	.word	subghz_protocol_encoder_allstar_firefly_free
	.word	subghz_protocol_encoder_allstar_firefly_deserialize
	.word	subghz_protocol_encoder_allstar_firefly_stop
	.word	subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_allstar_firefly_decoder
	.section	.rodata.subghz_protocol_allstar_firefly_decoder,"a"
	.align	2
	.type	subghz_protocol_allstar_firefly_decoder, %object
	.size	subghz_protocol_allstar_firefly_decoder, 40
subghz_protocol_allstar_firefly_decoder:
	.word	subghz_protocol_decoder_allstar_firefly_alloc
	.word	subghz_protocol_decoder_allstar_firefly_free
	.word	subghz_protocol_decoder_allstar_firefly_feed
	.word	subghz_protocol_decoder_allstar_firefly_reset
	.word	0
	.word	subghz_protocol_decoder_allstar_firefly_get_string
	.word	subghz_protocol_decoder_allstar_firefly_serialize
	.word	subghz_protocol_decoder_allstar_firefly_deserialize
	.word	subghz_protocol_decoder_allstar_firefly_get_hash_data
	.word	0
