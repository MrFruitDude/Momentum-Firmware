@ Main firmware build of lib/subghz/protocols/honeywell_wdb.c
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
	.file	"honeywell_wdb.c"
	.text
	.section	.text.subghz_protocol_encoder_honeywell_wdb_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_wdb_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_wdb_stop, %function
subghz_protocol_encoder_honeywell_wdb_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_honeywell_wdb_stop, .-subghz_protocol_encoder_honeywell_wdb_stop
	.section	.text.subghz_protocol_encoder_honeywell_wdb_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_wdb_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_wdb_yield, %function
subghz_protocol_encoder_honeywell_wdb_yield:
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
	.size	subghz_protocol_encoder_honeywell_wdb_yield, .-subghz_protocol_encoder_honeywell_wdb_yield
	.section	.text.subghz_protocol_decoder_honeywell_wdb_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_reset, %function
subghz_protocol_decoder_honeywell_wdb_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_honeywell_wdb_reset, .-subghz_protocol_decoder_honeywell_wdb_reset
	.section	.rodata.subghz_protocol_encoder_honeywell_wdb_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Honeywell\000"
	.section	.text.subghz_protocol_encoder_honeywell_wdb_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_wdb_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_wdb_alloc, %function
subghz_protocol_encoder_honeywell_wdb_alloc:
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
	.word	subghz_protocol_honeywell_wdb
	.word	.LC0
	.size	subghz_protocol_encoder_honeywell_wdb_alloc, .-subghz_protocol_encoder_honeywell_wdb_alloc
	.section	.text.subghz_protocol_decoder_honeywell_wdb_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_alloc, %function
subghz_protocol_decoder_honeywell_wdb_alloc:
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
	.word	subghz_protocol_honeywell_wdb
	.word	.LC0
	.size	subghz_protocol_decoder_honeywell_wdb_alloc, .-subghz_protocol_decoder_honeywell_wdb_alloc
	.section	.text.subghz_protocol_encoder_honeywell_wdb_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_wdb_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_wdb_free, %function
subghz_protocol_encoder_honeywell_wdb_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_honeywell_wdb_free, .-subghz_protocol_encoder_honeywell_wdb_free
	.section	.text.subghz_protocol_decoder_honeywell_wdb_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_free, %function
subghz_protocol_decoder_honeywell_wdb_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_honeywell_wdb_free, .-subghz_protocol_decoder_honeywell_wdb_free
	.section	.text.subghz_protocol_decoder_honeywell_wdb_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_deserialize, %function
subghz_protocol_decoder_honeywell_wdb_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #48
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_honeywell_wdb_deserialize, .-subghz_protocol_decoder_honeywell_wdb_deserialize
	.section	.text.subghz_protocol_decoder_honeywell_wdb_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_feed, %function
subghz_protocol_decoder_honeywell_wdb_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	cmp	r3, #2
	mov	r4, r0
	beq	.L24
	cmp	r3, #3
	beq	.L25
	cmp	r3, #0
	bne	.L23
	cmp	r1, #0
	bne	.L23
	cmp	r2, #480
	ite	cc
	rsbcc	r2, r2, #480
	subcs	r2, r2, #480
	cmp	r2, #59
	bhi	.L23
	movs	r3, #0
	strb	r3, [r0, #32]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
.L57:
	movs	r3, #2
	b	.L55
.L24:
	cbz	r1, .L29
	cmp	r2, #480
	ite	cc
	rsbcc	r3, r2, #480
	subcs	r3, r2, #480
	cmp	r3, #59
	bhi	.L32
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #48
	bne	.L29
	ldrd	r5, r1, [r0, #24]
	lsrs	r0, r5, #1
	orr	r0, r0, r1, lsl #31
	movs	r2, #47
	lsrs	r1, r1, #1
	bl	subghz_protocol_blocks_get_parity
	and	r5, r5, #1
	cmp	r5, r0
	bne	.L29
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #48]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	cbz	r3, .L29
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L29:
	movs	r3, #0
.L55:
	str	r3, [r4, #16]
.L23:
	pop	{r3, r4, r5, pc}
.L32:
	str	r2, [r0, #20]
	movs	r3, #3
	b	.L55
.L25:
	cmp	r1, #0
	bne	.L29
	ldr	r3, [r0, #20]
	cmp	r3, #159
	bhi	.L35
	rsb	r3, r3, #160
	cmp	r3, #59
	bhi	.L29
.L58:
	cmp	r2, #320
	ite	cc
	rsbcc	r2, r2, #320
	subcs	r2, r2, #320
	cmp	r2, #59
	bhi	.L29
	movs	r1, #0
.L56:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L57
.L35:
	sub	r1, r3, #160
	cmp	r1, #59
	bls	.L58
	cmp	r3, #320
	ite	cc
	rsbcc	r3, r3, #320
	subcs	r3, r3, #320
	cmp	r3, #59
	bhi	.L29
	cmp	r2, #159
	ite	ls
	rsbls	r2, r2, #160
	subhi	r2, r2, #160
	cmp	r2, #59
	bhi	.L29
	movs	r1, #1
	b	.L56
	.size	subghz_protocol_decoder_honeywell_wdb_feed, .-subghz_protocol_decoder_honeywell_wdb_feed
	.section	.text.subghz_protocol_decoder_honeywell_wdb_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_get_hash_data, %function
subghz_protocol_decoder_honeywell_wdb_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_honeywell_wdb_get_hash_data, .-subghz_protocol_decoder_honeywell_wdb_get_hash_data
	.section	.text.subghz_protocol_decoder_honeywell_wdb_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_serialize, %function
subghz_protocol_decoder_honeywell_wdb_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_honeywell_wdb_serialize, .-subghz_protocol_decoder_honeywell_wdb_serialize
	.section	.rodata.subghz_protocol_decoder_honeywell_wdb_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Doorbell\000"
.LC2:
	.ascii	"PIR-Motion\000"
.LC3:
	.ascii	"Unknown\000"
.LC4:
	.ascii	"Normal\000"
.LC5:
	.ascii	"High\000"
.LC6:
	.ascii	"Full\000"
.LC7:
	.ascii	"%s %dbit\015\012Key:0x%lX%08lX\015\012Sn:0x%05lX\015"
	.ascii	"\012DT:%s  Al:%s\015\012SK:%01X R:%01X LBat:%01X\015"
	.ascii	"\012\000"
	.section	.text.subghz_protocol_decoder_honeywell_wdb_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_get_string, %function
subghz_protocol_decoder_honeywell_wdb_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	mov	r0, r1
	ldrd	r3, r1, [r2, #48]
	push	{r4, r5, r6, r7, lr}
	lsrs	r4, r3, #28
	orr	r4, r4, r1, lsl #4
	ubfx	r6, r4, #0, #20
	ubfx	r4, r3, #20, #2
	cmp	r4, #1
	sub	sp, sp, #36
	beq	.L64
	ldr	r5, .L68
	cmp	r4, #2
	ldr	r4, .L68+4
	it	ne
	movne	r4, r5
.L62:
	ubfx	r5, r3, #16, #2
	cmp	r5, #3
	str	r6, [r2, #64]
	str	r4, [r2, #88]
	beq	.L66
	ldr	r7, .L68+8
	cmp	r5, #0
	ldr	r5, .L68+12
	it	eq
	moveq	r5, r7
.L63:
	ubfx	ip, r3, #3, #1
	ubfx	lr, r3, #1, #1
	ubfx	r7, r3, #4, #1
	str	r5, [r2, #92]
	strb	r7, [r2, #96]
	strb	ip, [r2, #97]
	strb	lr, [r2, #98]
	strd	r1, r3, [sp]
	strd	ip, lr, [sp, #24]
	strd	r5, r7, [sp, #16]
	strd	r6, r4, [sp, #8]
	ldr	r1, .L68+16
	ldrh	r3, [r2, #68]
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L64:
	ldr	r4, .L68+20
	b	.L62
.L66:
	ldr	r5, .L68+24
	b	.L63
.L69:
	.align	2
.L68:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.word	.LC5
	.word	.LC7
	.word	.LC2
	.word	.LC6
	.size	subghz_protocol_decoder_honeywell_wdb_get_string, .-subghz_protocol_decoder_honeywell_wdb_get_string
	.section	.rodata.subghz_protocol_encoder_honeywell_wdb_deserialize.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Repeat\000"
.LC9:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC10:
	.ascii	"SubGhzProtocolHoneywellWdb\000"
	.section	.text.subghz_protocol_encoder_honeywell_wdb_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_wdb_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_wdb_deserialize, %function
subghz_protocol_encoder_honeywell_wdb_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r2, #48
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L70
	ldr	r1, .L77
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r1, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r3, r1, #1
	cmp	r0, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L72
	ldr	r2, .L77+4
	ldr	r1, .L77+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L70:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L72:
	ldr	r6, [r4, #20]
	ldr	r3, .L77+12
	str	r2, [r4, #16]
	mov	r0, r6
	uxtb	r1, r1
	str	r3, [r0], #4
	subs	r2, r1, #1
.L73:
	adds	r3, r2, #1
	bne	.L75
	add	r6, r6, r1, lsl #3
	ldr	r3, .L77+16
	str	r3, [r6, #4]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L70
.L75:
	ldrd	r3, r8, [r4, #32]
	rsb	lr, r2, #32
	sub	r7, r2, #32
	lsrs	r3, r3, r2
	lsl	lr, r8, lr
	lsr	r7, r8, r7
	orr	r3, r3, lr
	orrs	r3, r3, r7
	lsls	r7, r3, #31
	add	ip, r0, #4
	ittee	pl
	movpl	r7, #160
	movpl	r3, #320
	movmi	r7, #320
	movmi	r3, #160
	orr	r7, r7, #-2147483648
	orr	r3, r3, #1073741824
	str	r7, [r0], #8
	subs	r2, r2, #1
	str	r3, [ip]
	b	.L73
.L78:
	.align	2
.L77:
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	1073742304
	.word	-2147483168
	.size	subghz_protocol_encoder_honeywell_wdb_deserialize, .-subghz_protocol_encoder_honeywell_wdb_deserialize
	.global	subghz_protocol_honeywell_wdb
	.section	.rodata.subghz_protocol_honeywell_wdb,"a"
	.align	2
	.type	subghz_protocol_honeywell_wdb, %object
	.size	subghz_protocol_honeywell_wdb, 20
subghz_protocol_honeywell_wdb:
	.word	.LC0
	.byte	1
	.space	1
	.short	942
	.word	subghz_protocol_honeywell_wdb_encoder
	.word	subghz_protocol_honeywell_wdb_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_honeywell_wdb_encoder
	.section	.rodata.subghz_protocol_honeywell_wdb_encoder,"a"
	.align	2
	.type	subghz_protocol_honeywell_wdb_encoder, %object
	.size	subghz_protocol_honeywell_wdb_encoder, 20
subghz_protocol_honeywell_wdb_encoder:
	.word	subghz_protocol_encoder_honeywell_wdb_alloc
	.word	subghz_protocol_encoder_honeywell_wdb_free
	.word	subghz_protocol_encoder_honeywell_wdb_deserialize
	.word	subghz_protocol_encoder_honeywell_wdb_stop
	.word	subghz_protocol_encoder_honeywell_wdb_yield
	.global	subghz_protocol_honeywell_wdb_decoder
	.section	.rodata.subghz_protocol_honeywell_wdb_decoder,"a"
	.align	2
	.type	subghz_protocol_honeywell_wdb_decoder, %object
	.size	subghz_protocol_honeywell_wdb_decoder, 40
subghz_protocol_honeywell_wdb_decoder:
	.word	subghz_protocol_decoder_honeywell_wdb_alloc
	.word	subghz_protocol_decoder_honeywell_wdb_free
	.word	subghz_protocol_decoder_honeywell_wdb_feed
	.word	subghz_protocol_decoder_honeywell_wdb_reset
	.word	0
	.word	subghz_protocol_decoder_honeywell_wdb_get_string
	.word	subghz_protocol_decoder_honeywell_wdb_serialize
	.word	subghz_protocol_decoder_honeywell_wdb_deserialize
	.word	subghz_protocol_decoder_honeywell_wdb_get_hash_data
	.word	0
