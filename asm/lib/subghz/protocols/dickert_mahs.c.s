@ Main firmware build of lib/subghz/protocols/dickert_mahs.c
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
	.file	"dickert_mahs.c"
	.text
	.section	.text.subghz_protocol_encoder_dickert_mahs_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dickert_mahs_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dickert_mahs_stop, %function
subghz_protocol_encoder_dickert_mahs_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_dickert_mahs_stop, .-subghz_protocol_encoder_dickert_mahs_stop
	.section	.text.subghz_protocol_encoder_dickert_mahs_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dickert_mahs_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dickert_mahs_yield, %function
subghz_protocol_encoder_dickert_mahs_yield:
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
	.size	subghz_protocol_encoder_dickert_mahs_yield, .-subghz_protocol_encoder_dickert_mahs_yield
	.section	.text.subghz_protocol_decoder_dickert_mahs_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dickert_mahs_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dickert_mahs_reset, %function
subghz_protocol_decoder_dickert_mahs_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_dickert_mahs_reset, .-subghz_protocol_decoder_dickert_mahs_reset
	.section	.rodata.subghz_protocol_encoder_dickert_mahs_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Dickert_MAHS\000"
	.section	.text.subghz_protocol_encoder_dickert_mahs_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dickert_mahs_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dickert_mahs_alloc, %function
subghz_protocol_encoder_dickert_mahs_alloc:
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
	.word	subghz_protocol_dickert_mahs
	.word	.LC0
	.size	subghz_protocol_encoder_dickert_mahs_alloc, .-subghz_protocol_encoder_dickert_mahs_alloc
	.section	.text.subghz_protocol_decoder_dickert_mahs_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dickert_mahs_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dickert_mahs_alloc, %function
subghz_protocol_decoder_dickert_mahs_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #104
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	movs	r2, #0
	strb	r2, [r0, #96]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_dickert_mahs
	.word	.LC0
	.size	subghz_protocol_decoder_dickert_mahs_alloc, .-subghz_protocol_decoder_dickert_mahs_alloc
	.section	.text.subghz_protocol_encoder_dickert_mahs_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dickert_mahs_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dickert_mahs_free, %function
subghz_protocol_encoder_dickert_mahs_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_dickert_mahs_free, .-subghz_protocol_encoder_dickert_mahs_free
	.section	.text.subghz_protocol_decoder_dickert_mahs_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dickert_mahs_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dickert_mahs_free, %function
subghz_protocol_decoder_dickert_mahs_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_dickert_mahs_free, .-subghz_protocol_decoder_dickert_mahs_free
	.section	.text.subghz_protocol_decoder_dickert_mahs_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dickert_mahs_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dickert_mahs_feed, %function
subghz_protocol_decoder_dickert_mahs_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, r5, r6, r8, r9, lr}
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	beq	.L23
	cmp	r3, #2
	beq	.L24
	cmp	r3, #0
	bne	.L22
	ldrb	r2, [r0, #32]	@ zero_extendqisi2
	cmp	r2, #35
	bls	.L26
	ldrd	r8, [r0, #24]
	str	r3, [r0, #64]
	strb	r3, [r0, #70]
	ldr	r3, [r0, #4]
	strh	r2, [r0, #68]	@ movhi
	strd	r8, [r0, #48]
	cbz	r3, .L27
	ldr	r1, [r0, #8]
	blx	r3
.L27:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L26:
	cbnz	r6, .L22
	movw	r3, #39999
	cmp	r5, r3
	itete	ls
	rsbls	r5, r5, #39936
	subhi	r5, r5, #39936
	addls	r5, r5, #64
	subhi	r5, r5, #64
	movw	r3, #6999
	cmp	r5, r3
	bhi	.L22
	movs	r3, #1
.L57:
	str	r3, [r4, #16]
	b	.L22
.L23:
	cbz	r1, .L22
	cmp	r2, #400
	ite	cc
	rsbcc	r5, r2, #400
	subcs	r5, r5, #400
	cmp	r5, #99
	bhi	.L34
	movs	r3, #2
	str	r3, [r0, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L22:
	pop	{r4, r5, r6, r8, r9, pc}
.L34:
	movs	r3, #0
	b	.L57
.L24:
	ldrb	r2, [r0, #96]	@ zero_extendqisi2
	cbnz	r1, .L35
	cbz	r2, .L36
.L37:
	movs	r3, #0
	strb	r3, [r4, #96]
	b	.L57
.L35:
	cmp	r2, #1
	bne	.L37
	strb	r3, [r0, #96]
	ldr	r3, [r0, #88]
	str	r5, [r0, #92]
	add	r5, r5, r3
	cmp	r5, #1200
	bcc	.L38
	sub	r5, r5, #1200
	b	.L40
.L36:
	str	r5, [r0, #88]
	movs	r3, #1
.L56:
	strb	r3, [r4, #96]
	b	.L22
.L38:
	rsb	r5, r5, #1200
.L40:
	cmp	r5, #99
	bhi	.L37
	cmp	r3, #800
	bcs	.L41
	rsb	r2, r3, #800
	cmp	r2, #99
	bhi	.L54
.L42:
	movs	r1, #1
.L55:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L44
.L41:
	sub	r3, r3, #800
	cmp	r3, #99
	bls	.L42
.L44:
	movs	r3, #0
	b	.L56
.L54:
	cmp	r3, #400
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #99
	bhi	.L44
	movs	r1, #0
	b	.L55
	.size	subghz_protocol_decoder_dickert_mahs_feed, .-subghz_protocol_decoder_dickert_mahs_feed
	.section	.text.subghz_protocol_decoder_dickert_mahs_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dickert_mahs_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dickert_mahs_get_hash_data, %function
subghz_protocol_decoder_dickert_mahs_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_dickert_mahs_get_hash_data, .-subghz_protocol_decoder_dickert_mahs_get_hash_data
	.section	.text.subghz_protocol_decoder_dickert_mahs_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dickert_mahs_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dickert_mahs_serialize, %function
subghz_protocol_decoder_dickert_mahs_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_dickert_mahs_serialize, .-subghz_protocol_decoder_dickert_mahs_serialize
	.section	.rodata.subghz_protocol_decoder_dickert_mahs_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"0\000"
.LC2:
	.ascii	"-\000"
.LC3:
	.ascii	"+\000"
.LC4:
	.ascii	"?\000"
.LC5:
	.ascii	"%s\015\012User-Dips:\011%s\015\012Fac-Code:\011%s\015"
	.ascii	"\012\000"
	.section	.text.subghz_protocol_decoder_dickert_mahs_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dickert_mahs_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dickert_mahs_get_string, %function
subghz_protocol_decoder_dickert_mahs_get_string:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	ldrd	r4, r6, [r0, #48]
	movs	r2, #32
	mov	r5, r0
	mov	r7, r1
	add	r0, sp, #16
	movs	r1, #0
	str	r1, [sp, #12]
	bl	memset
	movs	r3, #35
	add	r2, sp, #12
	movs	r1, #1
.L62:
	lsls	r0, r4, #31
	it	mi
	strbmi	r1, [r3, r2]
	lsrs	r4, r4, #1
	subs	r3, r3, #1
	orr	r4, r4, r6, lsl #31
	lsr	r6, r6, #1
	bcs	.L62
	bl	furi_string_alloc
	ldr	r9, .L71+8
	ldr	r10, .L71+12
	ldr	fp, .L71+16
	mov	r4, r0
	add	r6, sp, #12
	mov	r8, #0
.L67:
	ldrb	r2, [r6]	@ zero_extendqisi2
	ldrb	r3, [r6, #1]	@ zero_extendqisi2
	add	r3, r3, r2, lsl #1
	uxtb	r3, r3
	cmp	r3, #1
	bne	.L63
	ldr	r1, .L71
.L70:
	mov	r0, r4
	add	r8, r8, #2
	bl	furi_string_cat_str
	cmp	r8, #36
	add	r6, r6, #2
	bne	.L67
	bl	furi_string_alloc
	mov	r8, r0
	bl	furi_string_alloc
	mov	r1, r4
	mov	r6, r0
	movs	r3, #10
	mov	r0, r8
	movs	r2, #0
	bl	furi_string_set_n
	mov	r1, r4
	movs	r3, #8
	movs	r2, #10
	mov	r0, r6
	bl	furi_string_set_n
	mov	r0, r8
	ldr	r9, [r5, #40]
	bl	furi_string_get_cstr
	mov	r5, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r1, .L71+4
	str	r0, [sp]
	mov	r3, r5
	mov	r2, r9
	mov	r0, r7
	bl	furi_string_cat_printf
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L63:
	cbnz	r3, .L65
	mov	r1, fp
	b	.L70
.L65:
	cmp	r3, #3
	ite	eq
	moveq	r1, r10
	movne	r1, r9
	b	.L70
.L72:
	.align	2
.L71:
	.word	.LC1
	.word	.LC5
	.word	.LC4
	.word	.LC3
	.word	.LC2
	.size	subghz_protocol_decoder_dickert_mahs_get_string, .-subghz_protocol_decoder_dickert_mahs_get_string
	.section	.rodata.subghz_protocol_encoder_dickert_mahs_deserialize.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Wrong number of bits in key\000"
.LC7:
	.ascii	"SubGhzProtocolDicketMAHS\000"
.LC8:
	.ascii	"Repeat\000"
.LC9:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
	.section	.text.subghz_protocol_encoder_dickert_mahs_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dickert_mahs_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dickert_mahs_deserialize, %function
subghz_protocol_encoder_dickert_mahs_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize
	mov	r5, r0
	cbnz	r0, .L73
	ldrh	r3, [r4, #52]
	cmp	r3, #35
	bhi	.L75
	ldr	r2, .L82
	ldr	r1, .L82+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #10
.L73:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L75:
	ldr	r1, .L82+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L76
	ldr	r2, .L82+12
	ldr	r1, .L82+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L73
.L76:
	ldr	r2, [r4, #20]
	str	r1, [r4, #16]
	ldr	r0, .L82+16
	ldr	r1, .L82+20
	uxtb	r3, r3
	strd	r0, r1, [r2]
	adds	r2, r2, #8
.L81:
	subs	r3, r3, #1
	bcs	.L79
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L73
.L79:
	ldrd	r1, r7, [r4, #32]
	rsb	r6, r3, #32
	sub	r0, r3, #32
	lsrs	r1, r1, r3
	lsl	r6, r7, r6
	lsr	r0, r7, r0
	orrs	r1, r1, r6
	orrs	r1, r1, r0
	lsls	r1, r1, #31
	add	ip, r2, #4
	ittee	pl
	movpl	r0, #400
	movpl	r1, #800
	movmi	r0, #800
	movmi	r1, #400
	orr	r0, r0, #1073741824
	orr	r1, r1, #-2147483648
	str	r0, [r2], #8
	str	r1, [ip]
	b	.L81
.L83:
	.align	2
.L82:
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	1073786624
	.word	-2147483248
	.size	subghz_protocol_encoder_dickert_mahs_deserialize, .-subghz_protocol_encoder_dickert_mahs_deserialize
	.section	.text.subghz_protocol_decoder_dickert_mahs_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dickert_mahs_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dickert_mahs_deserialize, %function
subghz_protocol_decoder_dickert_mahs_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L84
	ldrh	r3, [r4, #68]
	cmp	r3, #35
	bhi	.L84
	movs	r0, #2
	ldr	r2, .L86
	ldr	r1, .L86+4
	bl	furi_log_print_format
	mvn	r0, #10
.L84:
	pop	{r4, pc}
.L87:
	.align	2
.L86:
	.word	.LC6
	.word	.LC7
	.size	subghz_protocol_decoder_dickert_mahs_deserialize, .-subghz_protocol_decoder_dickert_mahs_deserialize
	.global	subghz_protocol_dickert_mahs
	.section	.rodata.subghz_protocol_dickert_mahs,"a"
	.align	2
	.type	subghz_protocol_dickert_mahs, %object
	.size	subghz_protocol_dickert_mahs, 20
subghz_protocol_dickert_mahs:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_dickert_mahs_encoder
	.word	subghz_protocol_dickert_mahs_decoder
	.space	4
	.global	subghz_protocol_dickert_mahs_encoder
	.section	.rodata.subghz_protocol_dickert_mahs_encoder,"a"
	.align	2
	.type	subghz_protocol_dickert_mahs_encoder, %object
	.size	subghz_protocol_dickert_mahs_encoder, 20
subghz_protocol_dickert_mahs_encoder:
	.word	subghz_protocol_encoder_dickert_mahs_alloc
	.word	subghz_protocol_encoder_dickert_mahs_free
	.word	subghz_protocol_encoder_dickert_mahs_deserialize
	.word	subghz_protocol_encoder_dickert_mahs_stop
	.word	subghz_protocol_encoder_dickert_mahs_yield
	.global	subghz_protocol_dickert_mahs_decoder
	.section	.rodata.subghz_protocol_dickert_mahs_decoder,"a"
	.align	2
	.type	subghz_protocol_dickert_mahs_decoder, %object
	.size	subghz_protocol_dickert_mahs_decoder, 40
subghz_protocol_dickert_mahs_decoder:
	.word	subghz_protocol_decoder_dickert_mahs_alloc
	.word	subghz_protocol_decoder_dickert_mahs_free
	.word	subghz_protocol_decoder_dickert_mahs_feed
	.word	subghz_protocol_decoder_dickert_mahs_reset
	.word	0
	.word	subghz_protocol_decoder_dickert_mahs_get_string
	.word	subghz_protocol_decoder_dickert_mahs_serialize
	.word	subghz_protocol_decoder_dickert_mahs_deserialize
	.word	subghz_protocol_decoder_dickert_mahs_get_hash_data
	.word	0
