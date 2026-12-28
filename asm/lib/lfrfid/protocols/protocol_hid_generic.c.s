@ Main firmware build of lib/lfrfid/protocols/protocol_hid_generic.c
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
	.file	"protocol_hid_generic.c"
	.text
	.section	.text.protocol_hid_generic_get_data,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_get_data, %function
protocol_hid_generic_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #29
	bx	lr
	.size	protocol_hid_generic_get_data, .-protocol_hid_generic_get_data
	.section	.text.protocol_hid_generic_alloc,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_alloc, %function
protocol_hid_generic_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #36
	bl	malloc
	movs	r3, #5
	mov	r4, r0
	movs	r2, #100
	movs	r1, #6
	movs	r0, #44
	bl	fsk_demod_alloc
	movs	r2, #50
	str	r0, [r4]
	movs	r1, #10
	movs	r0, #8
	bl	fsk_osc_alloc
	str	r0, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
	.size	protocol_hid_generic_alloc, .-protocol_hid_generic_alloc
	.section	.text.protocol_hid_generic_free,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_free, %function
protocol_hid_generic_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	fsk_demod_free
	ldr	r0, [r4, #4]
	bl	fsk_osc_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	protocol_hid_generic_free, .-protocol_hid_generic_free
	.section	.text.protocol_hid_generic_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_decoder_start, %function
protocol_hid_generic_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #13
	movs	r1, #0
	adds	r0, r0, #16
	b	memset
	.size	protocol_hid_generic_decoder_start, .-protocol_hid_generic_decoder_start
	.section	.text.protocol_hid_generic_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_decode, %function
protocol_hid_generic_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	adds	r4, r0, #1
	mov	r8, #0
.L6:
	mov	r6, r8
	movs	r5, #6
.L9:
	ldrb	r3, [r4]	@ zero_extendqisi2
	asrs	r3, r3, r5
	and	r3, r3, #3
	cmp	r3, #1
	bne	.L7
	movs	r2, #0
.L12:
	mov	r1, r6
	mov	r0, r7
	bl	bit_lib_set_bit
.L8:
	subs	r5, r5, #2
	adds	r3, r5, #2
	add	r6, r6, #1
	bne	.L9
	add	r8, r8, #4
	cmp	r8, #44
	add	r4, r4, #1
	bne	.L6
	pop	{r4, r5, r6, r7, r8, pc}
.L7:
	cmp	r3, #2
	bne	.L8
	movs	r2, #1
	b	.L12
	.size	protocol_hid_generic_decode, .-protocol_hid_generic_decode
	.section	.text.protocol_hid_generic_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_decoder_feed, %function
protocol_hid_generic_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r3, sp, #12
	str	r3, [sp]
	mov	r4, r0
	add	r3, sp, #11
	ldr	r0, [r0]
	bl	fsk_demod_feed
	ldr	r5, [sp, #12]
	cbnz	r5, .L21
.L24:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L20:
	ldrb	r2, [sp, #11]	@ zero_extendqisi2
	movs	r1, #13
	mov	r0, r8
	bl	bit_lib_push_bit
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #29
	bne	.L16
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cmp	r3, #29
	bne	.L16
	mov	r1, r8
	add	ip, r4, #27
.L17:
	ldrb	r0, [r1, #1]!	@ zero_extendqisi2
	and	r3, r0, #3
	lsr	r3, r7, r3
	lsls	r3, r3, #31
	bpl	.L22
.L16:
	adds	r6, r6, #1
.L14:
	ldr	r3, [sp, #12]
	cmp	r3, r6
	bhi	.L20
	b	.L24
.L22:
	movs	r2, #2
.L18:
	asr	r3, r0, r2
	and	r3, r3, #3
	lsr	r3, r7, r3
	lsls	r3, r3, #31
	add	r2, r2, #2
	bmi	.L16
	cmp	r2, #8
	bne	.L18
	cmp	ip, r1
	bne	.L17
	add	r1, r4, #29
	mov	r0, r8
	bl	protocol_hid_generic_decode
	movs	r5, #1
	b	.L16
.L21:
	movs	r6, #0
	mov	r5, r6
	add	r8, r4, #16
	movs	r7, #9
	b	.L14
	.size	protocol_hid_generic_decoder_feed, .-protocol_hid_generic_decoder_feed
	.section	.text.protocol_hid_generic_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_encoder_yield, %function
protocol_hid_generic_encoder_yield:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #12]
	movs	r2, #0
	mov	r4, r0
	str	r2, [sp, #4]
	cbnz	r3, .L28
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	adds	r0, r0, #16
	bl	bit_lib_get_bit
	add	r2, sp, #4
	mov	r1, r0
	ldr	r0, [r4, #4]
	bl	fsk_osc_next
	cbz	r0, .L27
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	movs	r2, #96
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r4, #8]
.L27:
	ldr	r3, [sp, #4]
	lsrs	r3, r3, #1
	mov	r2, r3
	movs	r0, #2
.L26:
	bic	r3, r3, #-1073741824
	orr	r0, r3, r0, lsl #30
	str	r2, [r4, #12]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L28:
	movs	r0, #1
	b	.L26
	.size	protocol_hid_generic_encoder_yield, .-protocol_hid_generic_encoder_yield
	.section	.rodata.protocol_hid_generic_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Generic HID Proximity\012Data: %02X%02X%02X%02X%02X"
	.ascii	"%X\000"
.LC1:
	.ascii	"%hhu-bit HID Proximity\012Data: \000"
.LC2:
	.ascii	"%X\000"
	.section	.text.protocol_hid_generic_render_data,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_render_data, %function
protocol_hid_generic_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r0
	sub	sp, sp, #20
	mov	r6, r1
	movs	r4, #0
	add	r5, r0, #29
.L35:
	mov	r1, r4
	mov	r0, r5
	bl	bit_lib_get_bit
	cbz	r0, .L33
	rsb	r4, r4, #43
	uxtb	r4, r4
.L34:
	mov	r2, r4
	ldr	r1, .L44
	ldr	r9, .L44+8
	rsb	r7, r4, #44
	mov	r0, r6
	bl	furi_string_printf
	uxtb	r7, r7
	ands	r2, r4, #3
	it	eq
	moveq	r2, #4
	mov	r1, r7
	mov	r0, r5
	bl	bit_lib_get_bits
	add	r8, r4, #3
	ubfx	r8, r8, #2, #6
	movs	r4, #0
.L41:
	and	r2, r0, #15
	mov	r1, r9
	mov	r0, r6
	adds	r4, r4, #1
	bl	furi_string_cat_printf
	cmp	r4, r8
	beq	.L32
	movs	r2, #4
	add	r1, r7, r4, lsl #2
	mov	r0, r5
	bl	bit_lib_get_bits
	b	.L41
.L33:
	adds	r4, r4, #1
	cmp	r4, #6
	bne	.L35
	mov	r1, r4
	mov	r0, r5
	bl	bit_lib_get_bit
	cbnz	r0, .L42
	movs	r4, #37
	b	.L34
.L38:
	adds	r4, r4, #1
.L36:
	mov	r1, r4
	mov	r0, r5
	bl	bit_lib_get_bit
	cbnz	r0, .L37
	cmp	r4, #18
	bne	.L38
.L39:
	ldrb	r3, [r7, #34]	@ zero_extendqisi2
	ldr	r1, .L44+4
	lsrs	r3, r3, #4
	str	r3, [sp, #12]
	ldrb	r3, [r7, #33]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [r7, #32]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [r7, #31]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r7, #30]	@ zero_extendqisi2
	ldrb	r2, [r7, #29]	@ zero_extendqisi2
	mov	r0, r6
	bl	furi_string_printf
.L32:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L42:
	movs	r4, #7
	b	.L36
.L37:
	rsb	r4, r4, #43
	uxtb	r4, r4
	cmp	r4, #25
	bne	.L34
	b	.L39
.L45:
	.align	2
.L44:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.size	protocol_hid_generic_render_data, .-protocol_hid_generic_render_data
	.section	.text.protocol_hid_generic_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_encoder_start, %function
protocol_hid_generic_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r3, #29
	movs	r5, #0
	strb	r5, [r0, #8]
	str	r5, [r0, #12]
	strb	r3, [r0, #16]
	movs	r6, #8
	add	r8, r0, r3
	add	r4, r0, #16
.L49:
	mov	r1, r5
	mov	r0, r8
	bl	bit_lib_get_bit
	adds	r7, r6, #1
	mov	r2, r0
	cbz	r0, .L47
	movs	r2, #1
	mov	r1, r6
	mov	r0, r4
	bl	bit_lib_set_bit
	movs	r2, #0
.L51:
	mov	r1, r7
	mov	r0, r4
	adds	r5, r5, #1
	bl	bit_lib_set_bit
	cmp	r5, #44
	add	r6, r6, #2
	bne	.L49
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}
.L47:
	mov	r1, r6
	mov	r0, r4
	bl	bit_lib_set_bit
	movs	r2, #1
	b	.L51
	.size	protocol_hid_generic_encoder_start, .-protocol_hid_generic_encoder_start
	.section	.text.protocol_hid_generic_write_data,"ax",%progbits
	.align	1
	.global	protocol_hid_generic_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_generic_write_data, %function
protocol_hid_generic_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	add	r6, r5, #16
	mov	r4, r1
	bl	protocol_hid_generic_encoder_start
	add	r1, r5, #29
	mov	r0, r6
	bl	protocol_hid_generic_decode
	mov	r0, r5
	bl	protocol_hid_generic_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L54
	ldr	r3, .L55
	str	r3, [r4, #4]
	movs	r2, #32
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r1, r2
	str	r0, [r4, #8]
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #12]
	movs	r1, #64
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r3, #4
	str	r0, [r4, #16]
	str	r3, [r4, #36]
	movs	r0, #1
.L53:
	pop	{r4, r5, r6, pc}
.L54:
	movs	r0, #0
	b	.L53
.L56:
	.align	2
.L55:
	.word	1077344
	.size	protocol_hid_generic_write_data, .-protocol_hid_generic_write_data
	.global	protocol_hid_generic
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"HIDProx\000"
.LC4:
	.ascii	"Generic\000"
	.section	.rodata.protocol_hid_generic,"a"
	.align	2
	.type	protocol_hid_generic, %object
	.size	protocol_hid_generic, 64
protocol_hid_generic:
	.word	6
	.word	.LC3
	.word	.LC4
	.word	1
	.byte	6
	.space	3
	.word	protocol_hid_generic_alloc
	.word	protocol_hid_generic_free
	.word	protocol_hid_generic_get_data
	.word	protocol_hid_generic_decoder_start
	.word	protocol_hid_generic_decoder_feed
	.word	protocol_hid_generic_encoder_start
	.word	protocol_hid_generic_encoder_yield
	.space	4
	.word	protocol_hid_generic_render_data
	.word	protocol_hid_generic_render_data
	.word	protocol_hid_generic_write_data
