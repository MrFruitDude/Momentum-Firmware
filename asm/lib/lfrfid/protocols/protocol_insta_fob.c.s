@ Main firmware build of lib/lfrfid/protocols/protocol_insta_fob.c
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
	.file	"protocol_insta_fob.c"
	.text
	.section	.text.protocol_insta_fob_get_data,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_get_data, %function
protocol_insta_fob_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	protocol_insta_fob_get_data, .-protocol_insta_fob_get_data
	.section	.text.protocol_insta_fob_manchester_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_manchester_event, %function
protocol_insta_fob_manchester_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #77
	bls	.L6
	cmp	r1, #178
	bhi	.L4
	eor	r0, r0, #1
	lsls	r0, r0, #1
	uxtb	r0, r0
	bx	lr
.L4:
	subs	r1, r1, #206
	cmp	r1, #100
	bhi	.L6
	cmp	r0, #0
	ite	ne
	movne	r0, #4
	moveq	r0, #6
	bx	lr
.L6:
	movs	r0, #8
	bx	lr
	.size	protocol_insta_fob_manchester_event, .-protocol_insta_fob_manchester_event
	.section	.text.protocol_insta_fob_alloc,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_alloc, %function
protocol_insta_fob_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #48
	bl	malloc
	movs	r2, #4
	mov	r4, r0
	mov	r3, r0
	movs	r1, #0
	ldr	r0, .L9
	bl	bit_lib_num_to_bytes_be
	bl	furi_string_alloc
	str	r0, [r4, #40]
	mov	r0, r4
	pop	{r4, pc}
.L10:
	.align	2
.L9:
	.word	1077344
	.size	protocol_insta_fob_alloc, .-protocol_insta_fob_alloc
	.section	.text.protocol_insta_fob_free,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_free, %function
protocol_insta_fob_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #40]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	protocol_insta_fob_free, .-protocol_insta_fob_free
	.section	.text.protocol_insta_fob_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_decoder_start, %function
protocol_insta_fob_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r5, #0
	mov	r4, r0
	str	r5, [r0]	@ unaligned
	str	r5, [r0, #4]	@ unaligned
	movs	r2, #29
	mov	r1, r5
	adds	r0, r0, #8
	bl	memset
	ldrb	r0, [r4, #44]	@ zero_extendqisi2
	mov	r3, r5
	add	r2, r4, #44
	movs	r1, #8
	bl	manchester_advance
	strh	r5, [r4, #38]	@ movhi
	pop	{r3, r4, r5, pc}
	.size	protocol_insta_fob_decoder_start, .-protocol_insta_fob_decoder_start
	.section	.rodata.protocol_insta_fob_encoder_start.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Block 1 has wrong data (%08lx). Updating to %08lx.\000"
.LC1:
	.ascii	"InstaFob\000"
	.section	.text.protocol_insta_fob_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_encoder_start, %function
protocol_insta_fob_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #32
	movs	r1, #0
	mov	r4, r0
	bl	bit_lib_get_bits_32
	ldr	r2, .L15
	cmp	r0, r2
	mov	r3, r0
	beq	.L14
	ldr	r1, .L15+4
	str	r2, [sp]
	movs	r0, #2
	ldr	r2, .L15+8
	bl	furi_log_print_format
	ldr	r0, .L15
	mov	r3, r4
	movs	r2, #4
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
.L14:
	add	r6, r4, #8
	movs	r5, #0
	movs	r2, #29
	movs	r1, #0
	mov	r0, r6
	bl	memset
	mov	r0, r6
	str	r5, [sp]
	mov	r3, r4
	movs	r2, #64
	mov	r1, r5
	bl	bit_lib_copy_bits
	movs	r0, #1
	strb	r5, [r4, #37]
	strh	r0, [r4, #38]	@ movhi
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L16:
	.align	2
.L15:
	.word	1077344
	.word	.LC1
	.word	.LC0
	.size	protocol_insta_fob_encoder_start, .-protocol_insta_fob_encoder_start
	.section	.text.protocol_insta_fob_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_encoder_yield, %function
protocol_insta_fob_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldrb	r1, [r0, #37]	@ zero_extendqisi2
	adds	r0, r0, #8
	bl	bit_lib_get_bit
	ldrb	r2, [r4, #39]	@ zero_extendqisi2
	mov	r3, r0
	cbnz	r2, .L18
	ldrb	r1, [r4, #38]	@ zero_extendqisi2
	cbz	r1, .L19
	strb	r2, [r4, #38]
.L26:
	movs	r0, #16
.L20:
	adds	r3, r3, #1
	orr	r0, r0, r3, lsl #30
	pop	{r4, pc}
.L19:
	ldrb	r2, [r4, #37]	@ zero_extendqisi2
	movs	r1, #1
	add	r2, r2, r1
	uxtb	r2, r2
	cmp	r2, #224
	eor	r3, r0, #1
	strb	r1, [r4, #38]
	strb	r2, [r4, #37]
	it	eq
	strbeq	r1, [r4, #39]
	uxtb	r3, r3
	b	.L26
.L18:
	subs	r1, r2, #1
	uxtb	r1, r1
	adds	r2, r2, #1
	cmp	r1, #5
	uxtb	r2, r2
	bls	.L22
	strb	r2, [r4, #39]
	b	.L26
.L22:
	cmp	r2, #7
	it	eq
	moveq	r2, #0
	ldr	r3, .L27
	ldr	r0, .L27+4
	itt	eq
	strbeq	r2, [r4, #37]
	moveq	r2, #1
	ldrb	r3, [r3, r1]	@ zero_extendqisi2
	ldrb	r0, [r0, r1]	@ zero_extendqisi2
	ite	ne
	strbne	r2, [r4, #39]
	strheq	r2, [r4, #38]	@ movhi
	b	.L20
.L28:
	.align	2
.L27:
	.word	CSWTCH.21
	.word	CSWTCH.22
	.size	protocol_insta_fob_encoder_yield, .-protocol_insta_fob_encoder_yield
	.section	.rodata.protocol_insta_fob_get_encoded_data.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"1\000"
.LC3:
	.ascii	"0\000"
	.section	.text.protocol_insta_fob_get_encoded_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_get_encoded_data, %function
protocol_insta_fob_get_encoded_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [r0, #40]
	ldr	r8, .L34+4
	ldr	r7, .L34
	bl	furi_string_reset
	movs	r5, #0
	add	r9, r4, #8
.L31:
	mov	r1, r5
	mov	r0, r9
	ldr	r6, [r4, #40]
	bl	bit_lib_get_bit
	adds	r5, r5, #1
	cmp	r0, #0
	ite	eq
	moveq	r1, r8
	movne	r1, r7
	mov	r0, r6
	bl	furi_string_cat_str
	cmp	r5, #225
	bne	.L31
	ldr	r0, [r4, #40]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	furi_string_get_cstr
.L35:
	.align	2
.L34:
	.word	.LC2
	.word	.LC3
	.size	protocol_insta_fob_get_encoded_data, .-protocol_insta_fob_get_encoded_data
	.section	.rodata.protocol_insta_fob_decoder_feed.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Decoded %s\000"
.LC5:
	.ascii	"Failed decoding %s\000"
	.section	.text.protocol_insta_fob_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_decoder_feed, %function
protocol_insta_fob_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r3, r1
	mov	r4, r0
	mov	r1, r2
	sub	sp, sp, #20
	mov	r0, r3
	bl	protocol_insta_fob_manchester_event
	ldrb	r5, [r4, #39]	@ zero_extendqisi2
	mov	r1, r0
	cbnz	r5, .L37
	cmp	r0, #8
	bne	.L38
	cbz	r3, .L39
	sub	r2, r2, #350
	cmp	r2, #100
	bls	.L40
.L39:
	movs	r0, #0
	b	.L47
.L37:
	cbz	r3, .L41
	sub	r2, r2, #350
	cmp	r2, #100
	bhi	.L41
.L40:
	movs	r3, #3
.L59:
	strb	r3, [r4, #39]
	b	.L39
.L41:
	cmp	r5, #3
	bne	.L42
	cmp	r1, #2
	bne	.L43
	movs	r3, #4
	b	.L59
.L43:
	movs	r3, #0
	b	.L59
.L42:
	cmp	r5, #4
	bne	.L44
	cmp	r1, #4
	bne	.L43
	movs	r3, #6
	b	.L59
.L44:
	cmp	r5, #6
	bne	.L39
	add	r5, r4, #8
	movs	r2, #32
	movs	r1, #7
	mov	r0, r5
	bl	bit_lib_get_bits_32
	ldr	r3, .L60
	cmp	r0, r3
	bne	.L45
	movs	r3, #7
	movs	r2, #64
	movs	r1, #0
	str	r3, [sp]
	mov	r0, r4
	mov	r3, r5
	bl	bit_lib_copy_bits
	mov	r0, r4
	bl	protocol_insta_fob_get_encoded_data
	ldr	r2, .L60+4
	ldr	r1, .L60+8
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	movs	r2, #29
	movs	r1, #0
	mov	r0, r5
	bl	memset
	movs	r3, #0
	strb	r3, [r4, #38]
	movs	r0, #1
.L46:
	movs	r3, #0
	strb	r3, [r4, #39]
.L47:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L45:
	mov	r0, r4
	bl	protocol_insta_fob_get_encoded_data
	ldr	r2, .L60+12
	ldr	r1, .L60+8
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #0
	b	.L46
.L38:
	ldrb	r0, [r4, #44]	@ zero_extendqisi2
	add	r3, sp, #15
	add	r2, r4, #44
	bl	manchester_advance
	mov	r1, r0
	cbz	r0, .L48
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	strb	r5, [r4, #38]
	movs	r1, #29
	add	r0, r4, #8
	bl	bit_lib_push_bit
	b	.L39
.L48:
	ldrb	r3, [r4, #38]	@ zero_extendqisi2
	cbz	r3, .L49
	add	r3, r4, #8
	movs	r2, #29
	mov	r0, r3
	bl	memset
	movs	r2, #1
	movs	r1, #29
	bl	bit_lib_push_bit
.L49:
	movs	r3, #1
	strb	r3, [r4, #38]
	b	.L39
.L61:
	.align	2
.L60:
	.word	1077344
	.word	.LC4
	.word	.LC1
	.word	.LC5
	.size	protocol_insta_fob_decoder_feed, .-protocol_insta_fob_decoder_feed
	.section	.rodata.protocol_insta_fob_render_data.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"InstaFob\012Blk[1]: %08lX\012Blk[2]: %08lX\000"
	.section	.text.protocol_insta_fob_render_data,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_render_data, %function
protocol_insta_fob_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #32
	mov	r4, r1
	movs	r1, #0
	mov	r6, r0
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r5, r0
	mov	r1, r2
	mov	r0, r6
	bl	bit_lib_get_bits_32
	mov	r2, r5
	mov	r3, r0
	ldr	r1, .L63
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	furi_string_printf
.L64:
	.align	2
.L63:
	.word	.LC6
	.size	protocol_insta_fob_render_data, .-protocol_insta_fob_render_data
	.section	.rodata.protocol_insta_fob_render_brief_data.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Fob %08lX %08lX\000"
	.section	.text.protocol_insta_fob_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_render_brief_data, %function
protocol_insta_fob_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #32
	mov	r4, r1
	movs	r1, #0
	mov	r6, r0
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r5, r0
	mov	r1, r2
	mov	r0, r6
	bl	bit_lib_get_bits_32
	mov	r2, r5
	mov	r3, r0
	ldr	r1, .L66
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	furi_string_printf
.L67:
	.align	2
.L66:
	.word	.LC7
	.size	protocol_insta_fob_render_brief_data, .-protocol_insta_fob_render_brief_data
	.section	.rodata.protocol_insta_fob_write_data.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"block[0]: %08lx block[1]: %08lx block[2]: %08lx\000"
	.section	.text.protocol_insta_fob_write_data,"ax",%progbits
	.align	1
	.global	protocol_insta_fob_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_insta_fob_write_data, %function
protocol_insta_fob_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r0
	bl	protocol_insta_fob_encoder_start
	ldrb	r5, [r4]	@ zero_extendqisi2
	cbnz	r5, .L70
	ldr	r3, .L71
	str	r3, [r4, #4]
	adds	r6, r6, #8
	movs	r2, #32
	mov	r1, r5
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r1, r2
	str	r0, [r4, #8]
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r3, #8
	strd	r0, r5, [r4, #12]
	str	r3, [r4, #36]
	strd	r5, r5, [r4, #20]
	strd	r5, r5, [r4, #28]
	str	r0, [sp, #4]
	ldr	r3, [r4, #8]
	str	r3, [sp]
	movs	r0, #5
	ldr	r3, [r4, #4]
	ldr	r2, .L71+4
	ldr	r1, .L71+8
	bl	furi_log_print_format
	movs	r0, #1
.L69:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L70:
	movs	r0, #0
	b	.L69
.L72:
	.align	2
.L71:
	.word	557288
	.word	.LC8
	.word	.LC1
	.size	protocol_insta_fob_write_data, .-protocol_insta_fob_write_data
	.section	.rodata.CSWTCH.22,"a"
	.type	CSWTCH.22, %object
	.size	CSWTCH.22, 6
CSWTCH.22:
	.byte	16
	.byte	16
	.byte	50
	.byte	16
	.byte	16
	.byte	16
	.section	.rodata.CSWTCH.21,"a"
	.type	CSWTCH.21, %object
	.size	CSWTCH.21, 6
CSWTCH.21:
	.byte	1
	.byte	0
	.byte	1
	.byte	0
	.byte	1
	.byte	1
	.global	protocol_insta_fob
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Hillman Group\000"
	.section	.rodata.protocol_insta_fob,"a"
	.align	2
	.type	protocol_insta_fob, %object
	.size	protocol_insta_fob, 64
protocol_insta_fob:
	.word	8
	.word	.LC1
	.word	.LC9
	.word	1
	.byte	3
	.space	3
	.word	protocol_insta_fob_alloc
	.word	protocol_insta_fob_free
	.word	protocol_insta_fob_get_data
	.word	protocol_insta_fob_decoder_start
	.word	protocol_insta_fob_decoder_feed
	.word	protocol_insta_fob_encoder_start
	.word	protocol_insta_fob_encoder_yield
	.space	4
	.word	protocol_insta_fob_render_data
	.word	protocol_insta_fob_render_brief_data
	.word	protocol_insta_fob_write_data
