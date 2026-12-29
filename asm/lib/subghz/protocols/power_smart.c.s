@ Main firmware build of lib/subghz/protocols/power_smart.c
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
	.file	"power_smart.c"
	.text
	.section	.text.subghz_protocol_power_smart_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_power_smart_remote_controller, %function
subghz_protocol_power_smart_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #12]
	lsrs	r2, r3, #22
	ubfx	r1, r3, #8, #1
	and	r2, r2, #2
	orrs	r2, r2, r1
	strb	r2, [r0, #30]
	ldr	r2, .L2
	uxtb	r1, r3
	and	r2, r2, r3, lsr #1
	orrs	r2, r2, r1
	ubfx	r3, r3, #17, #6
	str	r2, [r0, #24]
	str	r3, [r0, #32]
	bx	lr
.L3:
	.align	2
.L2:
	.word	4194048
	.size	subghz_protocol_power_smart_remote_controller, .-subghz_protocol_power_smart_remote_controller
	.section	.text.subghz_protocol_encoder_power_smart_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_power_smart_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_power_smart_alloc, %function
subghz_protocol_encoder_power_smart_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L17
	movs	r3, #3
	mov	r2, #1024
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L18:
	.align	2
.L17:
	.word	subghz_protocol_power_smart
	.size	subghz_protocol_encoder_power_smart_alloc, .-subghz_protocol_encoder_power_smart_alloc
	.section	.text.subghz_protocol_decoder_power_smart_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_alloc, %function
subghz_protocol_decoder_power_smart_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L23:
	.align	2
.L22:
	.word	subghz_protocol_power_smart
	.size	subghz_protocol_decoder_power_smart_alloc, .-subghz_protocol_decoder_power_smart_alloc
	.section	.text.subghz_protocol_decoder_power_smart_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_reset, %function
subghz_protocol_decoder_power_smart_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r2, r0, #88
	movs	r3, #0
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	movs	r1, #8
	b	manchester_advance
	.size	subghz_protocol_decoder_power_smart_reset, .-subghz_protocol_decoder_power_smart_reset
	.section	.text.subghz_protocol_decoder_power_smart_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_deserialize, %function
subghz_protocol_decoder_power_smart_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #64
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_power_smart_deserialize, .-subghz_protocol_decoder_power_smart_deserialize
	.section	.rodata.subghz_protocol_decoder_power_smart_get_string.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"%s %db\015\012Key:0x%lX%08lX\015\012Sn:0x%07lX \015"
	.ascii	"\012Btn:%s\015\012Channel:%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_power_smart_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_get_string, %function
subghz_protocol_decoder_power_smart_get_string:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #56
	adds	r0, r0, #40
	mov	r8, r1
	bl	subghz_protocol_power_smart_remote_controller
	ldr	r3, .L41
	ldrb	ip, [r4, #70]	@ zero_extendqisi2
	strb	ip, [r3, #11]
	movs	r2, #2
	strh	r2, [r3, #14]	@ movhi
	ldr	r3, .L41+4
	ldm	r3, {r0, r1, r2, r3}
	add	r5, sp, #56
	stmdb	r5, {r0, r1, r2, r3}
	ldr	r3, [r4, #72]
	tst	r3, #1
	ite	ne
	movne	r1, #42
	moveq	r1, #45
	tst	r3, #2
	ite	ne
	movne	r0, #42
	moveq	r0, #45
	and	ip, ip, #3
	tst	r3, #4
	add	ip, r5, ip, lsl #2
	ite	ne
	movne	r5, #42
	moveq	r5, #45
	tst	r3, #8
	ite	ne
	movne	r6, #42
	moveq	r6, #45
	tst	r3, #16
	ite	ne
	movne	r7, #42
	moveq	r7, #45
	tst	r3, #32
	ite	eq
	moveq	r3, #45
	movne	r3, #42
	ldr	r2, [ip, #-16]
	str	r2, [sp, #12]
	strd	r1, r0, [sp, #16]
	strd	r7, r3, [sp, #32]
	strd	r5, r6, [sp, #24]
	ldr	r3, [r4, #64]
	str	r3, [sp, #8]
	ldr	r3, [r4, #48]
	str	r3, [sp, #4]
	ldr	r3, [r4, #52]
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L41+8
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L42:
	.align	2
.L41:
	.word	subghz_block_generic_global
	.word	.LANCHOR0
	.word	.LC6
	.size	subghz_protocol_decoder_power_smart_get_string, .-subghz_protocol_decoder_power_smart_get_string
	.section	.text.subghz_protocol_encoder_power_smart_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_power_smart_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_power_smart_deserialize, %function
subghz_protocol_encoder_power_smart_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	movs	r2, #64
	mov	r4, r0
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbnz	r0, .L43
	add	r0, r4, #24
	bl	subghz_protocol_power_smart_remote_controller
	ldr	r7, [r4, #20]
	movs	r6, #8
	movs	r1, #2
	mov	r8, #225
.L45:
	str	r8, [sp, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	str	r3, [sp]
	mov	r0, r7
	ldrd	r2, [r4, #32]
	bl	subghz_block_upload_manchester
	subs	r6, r6, #1
	mov	r7, r0
	mov	r1, #3
	bne	.L45
	ldr	r1, .L47
	bl	subghz_block_upload_pause
	ldr	r3, [r4, #20]
	subs	r3, r0, r3
	asrs	r3, r3, #2
	strd	r6, r3, [r4, #12]
	movs	r3, #1
	strb	r3, [r4, #4]
.L43:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L48:
	.align	2
.L47:
	.word	499950
	.size	subghz_protocol_encoder_power_smart_deserialize, .-subghz_protocol_encoder_power_smart_deserialize
	.section	.text.subghz_protocol_power_smart_check_valid,"ax",%progbits
	.align	1
	.global	subghz_protocol_power_smart_check_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_power_smart_check_valid, %function
subghz_protocol_power_smart_check_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mvns	r3, r0
	eors	r3, r3, r1
	ubfx	r3, r3, #8, #16
	cbnz	r3, .L51
	rsb	r0, r0, #254
	uxtb	r1, r1
	uxtb	r0, r0
	subs	r3, r1, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
.L51:
	movs	r0, #0
	bx	lr
	.size	subghz_protocol_power_smart_check_valid, .-subghz_protocol_power_smart_check_valid
	.section	.text.subghz_protocol_decoder_power_smart_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_feed, %function
subghz_protocol_decoder_power_smart_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r4, r0
	str	r2, [sp, #4]
	ldr	r3, [sp, #4]
	add	r2, r0, #88
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	cbnz	r1, .L53
	cmp	r3, #224
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #225
	subhi	r3, r3, #225
	cmp	r3, #99
	bls	.L68
	ldr	r3, [sp, #4]
	cmp	r3, #450
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #450
	subcs	r3, r3, #450
	cmp	r3, #199
	bls	.L69
.L59:
	movs	r6, #0
	movs	r7, #0
	movs	r3, #0
	movs	r1, #8
	strd	r6, [r4, #24]
	strb	r3, [r4, #32]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	manchester_advance
.L53:
	cmp	r3, #224
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #225
	subhi	r3, r3, #225
	cmp	r3, #99
	bls	.L70
	ldr	r3, [sp, #4]
	cmp	r3, #450
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #450
	subcs	r3, r3, #450
	cmp	r3, #199
	bhi	.L59
	movs	r1, #6
.L56:
	add	r3, sp, #15
	bl	manchester_advance
	cbz	r0, .L64
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #15]	@ zero_extendqisi2
	adds	r3, r3, r3
	eor	r1, r1, #1
	adcs	r2, r2, r2
	orrs	r3, r3, r1
	strd	r3, r2, [r4, #24]
.L64:
	ldrd	r5, r2, [r4, #24]
	and	r1, r5, #-16777216
	and	r3, r2, #-16777216
	cmp	r3, #-50331648
	it	eq
	cmpeq	r1, #-1442840576
	bne	.L52
	mov	r0, r5
	mov	r1, r2
	bl	subghz_protocol_power_smart_check_valid
	cbz	r0, .L52
	movs	r3, #64
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r5, r2, [r4, #48]
	cbz	r3, .L66
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L66:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L52:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L68:
	movs	r1, #0
	b	.L56
.L69:
	movs	r1, #4
	b	.L56
.L70:
	movs	r1, #2
	b	.L56
	.size	subghz_protocol_decoder_power_smart_feed, .-subghz_protocol_decoder_power_smart_feed
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC1:
	.ascii	"Down\000"
.LC2:
	.ascii	"Up\000"
.LC3:
	.ascii	"Stop\000"
	.global	subghz_protocol_power_smart
.LC7:
	.ascii	"Power Smart\000"
	.section	.rodata.subghz_protocol_power_smart,"a"
	.align	2
	.type	subghz_protocol_power_smart, %object
	.size	subghz_protocol_power_smart, 20
subghz_protocol_power_smart:
	.word	.LC7
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_power_smart_encoder
	.word	subghz_protocol_power_smart_decoder
	.space	4
	.global	subghz_protocol_power_smart_encoder
	.section	.rodata.subghz_protocol_power_smart_encoder,"a"
	.align	2
	.type	subghz_protocol_power_smart_encoder, %object
	.size	subghz_protocol_power_smart_encoder, 20
subghz_protocol_power_smart_encoder:
	.word	subghz_protocol_encoder_power_smart_alloc
	.word	subghz_protocol_encoder_power_smart_free
	.word	subghz_protocol_encoder_power_smart_deserialize
	.word	subghz_protocol_encoder_power_smart_stop
	.word	subghz_protocol_encoder_power_smart_yield
	.global	subghz_protocol_power_smart_decoder
	.section	.rodata.subghz_protocol_power_smart_decoder,"a"
	.align	2
	.type	subghz_protocol_power_smart_decoder, %object
	.size	subghz_protocol_power_smart_decoder, 40
subghz_protocol_power_smart_decoder:
	.word	subghz_protocol_decoder_power_smart_alloc
	.word	subghz_protocol_decoder_power_smart_free
	.word	subghz_protocol_decoder_power_smart_feed
	.word	subghz_protocol_decoder_power_smart_reset
	.word	0
	.word	subghz_protocol_decoder_power_smart_get_string
	.word	subghz_protocol_decoder_power_smart_serialize
	.word	subghz_protocol_decoder_power_smart_deserialize
	.word	subghz_protocol_decoder_power_smart_get_hash_data
	.word	0
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC5:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
@ The same code is also used as:
	.global	subghz_protocol_decoder_revers_rb2_deserialize
	.thumb_set	subghz_protocol_decoder_revers_rb2_deserialize, subghz_protocol_decoder_power_smart_deserialize
