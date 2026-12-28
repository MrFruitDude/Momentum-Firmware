@ Main firmware build of lib/subghz/protocols/treadmill37.c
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
	.file	"treadmill37.c"
	.text
	.section	.text.subghz_protocol_encoder_treadmill37_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_treadmill37_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_treadmill37_stop, %function
subghz_protocol_encoder_treadmill37_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_treadmill37_stop, .-subghz_protocol_encoder_treadmill37_stop
	.section	.text.subghz_protocol_encoder_treadmill37_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_treadmill37_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_treadmill37_yield, %function
subghz_protocol_encoder_treadmill37_yield:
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
	.size	subghz_protocol_encoder_treadmill37_yield, .-subghz_protocol_encoder_treadmill37_yield
	.section	.text.subghz_protocol_decoder_treadmill37_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_reset, %function
subghz_protocol_decoder_treadmill37_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_treadmill37_reset, .-subghz_protocol_decoder_treadmill37_reset
	.section	.rodata.subghz_protocol_encoder_treadmill37_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Treadmill37\000"
	.section	.text.subghz_protocol_encoder_treadmill37_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_treadmill37_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_treadmill37_alloc, %function
subghz_protocol_encoder_treadmill37_alloc:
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
.L16:
	.align	2
.L15:
	.word	subghz_protocol_treadmill37
	.word	.LC0
	.size	subghz_protocol_encoder_treadmill37_alloc, .-subghz_protocol_encoder_treadmill37_alloc
	.section	.text.subghz_protocol_decoder_treadmill37_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_alloc, %function
subghz_protocol_decoder_treadmill37_alloc:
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
	.word	subghz_protocol_treadmill37
	.word	.LC0
	.size	subghz_protocol_decoder_treadmill37_alloc, .-subghz_protocol_decoder_treadmill37_alloc
	.section	.text.subghz_protocol_encoder_treadmill37_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_treadmill37_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_treadmill37_free, %function
subghz_protocol_encoder_treadmill37_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_treadmill37_free, .-subghz_protocol_encoder_treadmill37_free
	.section	.text.subghz_protocol_decoder_treadmill37_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_free, %function
subghz_protocol_decoder_treadmill37_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_treadmill37_free, .-subghz_protocol_decoder_treadmill37_free
	.section	.text.subghz_protocol_decoder_treadmill37_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_deserialize, %function
subghz_protocol_decoder_treadmill37_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #37
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_treadmill37_deserialize, .-subghz_protocol_decoder_treadmill37_deserialize
	.section	.rodata.subghz_protocol_encoder_treadmill37_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_treadmill37_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_treadmill37_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_treadmill37_deserialize, %function
subghz_protocol_encoder_treadmill37_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #37
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L23
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	ldr	r1, .L33
	bl	flipper_format_read_uint32
	ldrd	r6, r7, [r4, #32]
	lsrs	r3, r6, #17
	orr	r3, r3, r7, lsl #15
	ldrb	r0, [r4, #52]	@ zero_extendqisi2
	str	r3, [r4, #48]
	ubfx	r3, r6, #1, #16
	str	r3, [r4, #56]
	mov	r2, r5
	mov	r3, r0
.L25:
	cbnz	r3, .L29
	lsls	r0, r0, #1
	movs	r3, #1
	str	r0, [r4, #16]
	strb	r3, [r4, #4]
.L23:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L26:
	cmp	r3, #1
	beq	.L31
	mov	r1, #300
	mov	r3, #900
.L28:
	orr	r3, r3, #1073741824
	orr	r1, r1, #-2147483648
	str	r1, [fp]
	str	r3, [lr, r10]
	mov	r3, ip
.L29:
	add	ip, r3, #-1
	rsb	r9, r3, #33
	sub	r8, r3, #33
	lsr	r1, r6, ip
	lsl	r9, r7, r9
	orr	r1, r1, r9
	lsr	r8, r7, r8
	ldr	lr, [r4, #20]
	orr	r1, r1, r8
	tst	r1, #1
	add	fp, lr, r2
	add	r10, r2, #4
	uxtb	r3, r3
	add	r2, r2, #8
	beq	.L26
	cmp	r3, #1
	beq	.L30
	mov	r1, #900
	mov	r3, #300
	b	.L28
.L30:
	mov	r3, #900
.L27:
	orr	r3, r3, #-2147483648
	str	r3, [fp]
	ldr	r3, .L33+4
	str	r3, [lr, r10]
	mov	r3, ip
	b	.L25
.L31:
	mov	r3, #300
	b	.L27
.L34:
	.align	2
.L33:
	.word	.LC1
	.word	1073747824
	.size	subghz_protocol_encoder_treadmill37_deserialize, .-subghz_protocol_encoder_treadmill37_deserialize
	.section	.text.subghz_protocol_decoder_treadmill37_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_feed, %function
subghz_protocol_decoder_treadmill37_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L36
	cmp	r3, #2
	beq	.L37
	cbnz	r3, .L35
	cbnz	r1, .L35
	ldr	r2, [sp, #4]
	movw	r3, #5999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #5984
	subhi	r3, r3, #5984
	addls	r3, r3, #16
	subhi	r3, r3, #16
	cmp	r3, #600
	bcs	.L35
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L69:
	movs	r3, #1
	b	.L67
.L36:
	cbz	r1, .L41
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L67:
	str	r3, [r4, #16]
.L35:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L41:
	movs	r3, #0
	b	.L67
.L37:
	cmp	r1, #0
	bne	.L41
	ldr	r3, [r0, #20]
	cmp	r3, #300
	bcs	.L42
	rsb	r1, r3, #300
	cmp	r1, #149
	bls	.L43
.L44:
	ldr	r2, [sp, #4]
	movw	r3, #5999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #5984
	subhi	r3, r3, #5984
	addls	r3, r3, #16
	subhi	r3, r3, #16
	cmp	r3, #600
	bcs	.L41
	cmp	r1, #149
	bhi	.L54
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L54:
	ldr	r3, [r4, #20]
	cmp	r3, #900
	ite	cc
	rsbcc	r3, r3, #900
	subcs	r3, r3, #900
	cmp	r3, #149
	bhi	.L57
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L57:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #37
	bne	.L59
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L59
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L59:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L67
.L42:
	sub	r1, r3, #300
	cmp	r1, #149
	bhi	.L45
.L43:
	ldr	r2, [sp, #4]
	cmp	r2, #900
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #900
	subcs	r2, r2, #900
	cmp	r2, #149
	bhi	.L45
	movs	r1, #0
.L68:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L69
.L45:
	cmp	r3, #900
	ite	cc
	rsbcc	r3, r3, #900
	subcs	r3, r3, #900
	cmp	r3, #149
	bhi	.L44
	ldr	r3, [sp, #4]
	cmp	r3, #300
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #300
	subcs	r3, r3, #300
	cmp	r3, #149
	bhi	.L44
	movs	r1, #1
	b	.L68
	.size	subghz_protocol_decoder_treadmill37_feed, .-subghz_protocol_decoder_treadmill37_feed
	.section	.text.subghz_protocol_decoder_treadmill37_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_get_hash_data, %function
subghz_protocol_decoder_treadmill37_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_treadmill37_get_hash_data, .-subghz_protocol_decoder_treadmill37_get_hash_data
	.section	.text.subghz_protocol_decoder_treadmill37_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_serialize, %function
subghz_protocol_decoder_treadmill37_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_treadmill37_serialize, .-subghz_protocol_decoder_treadmill37_serialize
	.section	.rodata.subghz_protocol_decoder_treadmill37_get_string.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"%s %db\015\012Key: 0x%08llX\015\012Yek: 0x%08llX\015"
	.ascii	"\012Serial: 0x%06lX\015\012Btn: %04lX\000"
	.section	.text.subghz_protocol_decoder_treadmill37_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_get_string, %function
subghz_protocol_decoder_treadmill37_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r0, #48]
	lsrs	r3, r0, #17
	orr	r3, r3, r1, lsl #15
	str	r3, [r4, #64]
	ubfx	r3, r0, #1, #16
	sub	sp, sp, #28
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	str	r3, [r4, #72]
	bl	subghz_protocol_blocks_reverse_key
	ldr	r3, [r4, #72]
	str	r3, [sp, #20]
	uxtb	r1, r1
	ldr	r3, [r4, #64]
	str	r3, [sp, #16]
	strd	r0, r1, [sp, #8]
	ldr	r2, [r4, #48]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	ldr	r1, .L73
	strd	r2, r3, [sp]
	mov	r0, r5
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L74:
	.align	2
.L73:
	.word	.LC2
	.size	subghz_protocol_decoder_treadmill37_get_string, .-subghz_protocol_decoder_treadmill37_get_string
	.global	subghz_protocol_treadmill37
	.section	.rodata.subghz_protocol_treadmill37,"a"
	.align	2
	.type	subghz_protocol_treadmill37, %object
	.size	subghz_protocol_treadmill37, 20
subghz_protocol_treadmill37:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_treadmill37_encoder
	.word	subghz_protocol_treadmill37_decoder
	.space	4
	.global	subghz_protocol_treadmill37_encoder
	.section	.rodata.subghz_protocol_treadmill37_encoder,"a"
	.align	2
	.type	subghz_protocol_treadmill37_encoder, %object
	.size	subghz_protocol_treadmill37_encoder, 20
subghz_protocol_treadmill37_encoder:
	.word	subghz_protocol_encoder_treadmill37_alloc
	.word	subghz_protocol_encoder_treadmill37_free
	.word	subghz_protocol_encoder_treadmill37_deserialize
	.word	subghz_protocol_encoder_treadmill37_stop
	.word	subghz_protocol_encoder_treadmill37_yield
	.global	subghz_protocol_treadmill37_decoder
	.section	.rodata.subghz_protocol_treadmill37_decoder,"a"
	.align	2
	.type	subghz_protocol_treadmill37_decoder, %object
	.size	subghz_protocol_treadmill37_decoder, 40
subghz_protocol_treadmill37_decoder:
	.word	subghz_protocol_decoder_treadmill37_alloc
	.word	subghz_protocol_decoder_treadmill37_free
	.word	subghz_protocol_decoder_treadmill37_feed
	.word	subghz_protocol_decoder_treadmill37_reset
	.word	0
	.word	subghz_protocol_decoder_treadmill37_get_string
	.word	subghz_protocol_decoder_treadmill37_serialize
	.word	subghz_protocol_decoder_treadmill37_deserialize
	.word	subghz_protocol_decoder_treadmill37_get_hash_data
	.word	0
