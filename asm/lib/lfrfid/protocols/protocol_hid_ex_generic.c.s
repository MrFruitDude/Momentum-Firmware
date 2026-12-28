@ Main firmware build of lib/lfrfid/protocols/protocol_hid_ex_generic.c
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
	.file	"protocol_hid_ex_generic.c"
	.text
	.section	.text.protocol_hid_ex_generic_get_data,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_get_data, %function
protocol_hid_ex_generic_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #41
	bx	lr
	.size	protocol_hid_ex_generic_get_data, .-protocol_hid_ex_generic_get_data
	.section	.text.protocol_hid_ex_generic_alloc,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_alloc, %function
protocol_hid_ex_generic_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #60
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
	.size	protocol_hid_ex_generic_alloc, .-protocol_hid_ex_generic_alloc
	.section	.text.protocol_hid_ex_generic_free,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_free, %function
protocol_hid_ex_generic_free:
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
	.size	protocol_hid_ex_generic_free, .-protocol_hid_ex_generic_free
	.section	.text.protocol_hid_ex_generic_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_decoder_start, %function
protocol_hid_ex_generic_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #25
	movs	r1, #0
	adds	r0, r0, #16
	b	memset
	.size	protocol_hid_ex_generic_decoder_start, .-protocol_hid_ex_generic_decoder_start
	.section	.text.protocol_hid_ex_generic_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_decode, %function
protocol_hid_ex_generic_decode:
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
	cmp	r8, #92
	add	r4, r4, #1
	bne	.L6
	pop	{r4, r5, r6, r7, r8, pc}
.L7:
	cmp	r3, #2
	bne	.L8
	movs	r2, #1
	b	.L12
	.size	protocol_hid_ex_generic_decode, .-protocol_hid_ex_generic_decode
	.section	.text.protocol_hid_ex_generic_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_decoder_feed, %function
protocol_hid_ex_generic_decoder_feed:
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
	movs	r1, #25
	mov	r0, r8
	bl	bit_lib_push_bit
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #29
	bne	.L16
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	cmp	r3, #29
	bne	.L16
	mov	r1, r8
	add	ip, r4, #39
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
	add	r1, r4, #41
	mov	r0, r8
	bl	protocol_hid_ex_generic_decode
	movs	r5, #1
	b	.L16
.L21:
	movs	r6, #0
	mov	r5, r6
	add	r8, r4, #16
	movs	r7, #9
	b	.L14
	.size	protocol_hid_ex_generic_decoder_feed, .-protocol_hid_ex_generic_decoder_feed
	.section	.text.protocol_hid_ex_generic_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_encoder_yield, %function
protocol_hid_ex_generic_encoder_yield:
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
	movs	r2, #192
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
	.size	protocol_hid_ex_generic_encoder_yield, .-protocol_hid_ex_generic_encoder_yield
	.section	.rodata.protocol_hid_ex_generic_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Type: Generic HID Extended\012Data: Unknown\000"
	.section	.text.protocol_hid_ex_generic_render_data,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_render_data, %function
protocol_hid_ex_generic_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	ldr	r1, .L33
	b	furi_string_set_str
.L34:
	.align	2
.L33:
	.word	.LC0
	.size	protocol_hid_ex_generic_render_data, .-protocol_hid_ex_generic_render_data
	.section	.text.protocol_hid_ex_generic_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_encoder_start, %function
protocol_hid_ex_generic_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r3, #29
	movs	r5, #0
	strb	r5, [r0, #8]
	str	r5, [r0, #12]
	strb	r3, [r0, #16]
	movs	r6, #8
	add	r8, r0, #41
	add	r4, r0, #16
.L38:
	mov	r1, r5
	mov	r0, r8
	bl	bit_lib_get_bit
	adds	r7, r6, #1
	mov	r2, r0
	cbz	r0, .L36
	movs	r2, #1
	mov	r1, r6
	mov	r0, r4
	bl	bit_lib_set_bit
	movs	r2, #0
.L40:
	mov	r1, r7
	mov	r0, r4
	adds	r5, r5, #1
	bl	bit_lib_set_bit
	cmp	r5, #92
	add	r6, r6, #2
	bne	.L38
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}
.L36:
	mov	r1, r6
	mov	r0, r4
	bl	bit_lib_set_bit
	movs	r2, #1
	b	.L40
	.size	protocol_hid_ex_generic_encoder_start, .-protocol_hid_ex_generic_encoder_start
	.section	.text.protocol_hid_ex_generic_write_data,"ax",%progbits
	.align	1
	.global	protocol_hid_ex_generic_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_hid_ex_generic_write_data, %function
protocol_hid_ex_generic_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	add	r5, r6, #16
	mov	r4, r1
	bl	protocol_hid_ex_generic_encoder_start
	add	r1, r6, #41
	mov	r0, r5
	bl	protocol_hid_ex_generic_decode
	mov	r0, r6
	bl	protocol_hid_ex_generic_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L43
	ldr	r3, .L44
	str	r3, [r4, #4]
	movs	r2, #32
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r1, r2
	str	r0, [r4, #8]
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #12]
	movs	r1, #64
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #16]
	movs	r1, #96
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #20]
	movs	r1, #128
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #24]
	movs	r1, #160
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r3, #7
	str	r0, [r4, #28]
	str	r3, [r4, #36]
	movs	r0, #1
.L42:
	pop	{r4, r5, r6, pc}
.L43:
	movs	r0, #0
	b	.L42
.L45:
	.align	2
.L44:
	.word	1077440
	.size	protocol_hid_ex_generic_write_data, .-protocol_hid_ex_generic_write_data
	.global	protocol_hid_ex_generic
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"HIDExt\000"
.LC2:
	.ascii	"Generic\000"
	.section	.rodata.protocol_hid_ex_generic,"a"
	.align	2
	.type	protocol_hid_ex_generic, %object
	.size	protocol_hid_ex_generic, 64
protocol_hid_ex_generic:
	.word	12
	.word	.LC1
	.word	.LC2
	.word	1
	.byte	3
	.space	3
	.word	protocol_hid_ex_generic_alloc
	.word	protocol_hid_ex_generic_free
	.word	protocol_hid_ex_generic_get_data
	.word	protocol_hid_ex_generic_decoder_start
	.word	protocol_hid_ex_generic_decoder_feed
	.word	protocol_hid_ex_generic_encoder_start
	.word	protocol_hid_ex_generic_encoder_yield
	.space	4
	.word	protocol_hid_ex_generic_render_data
	.word	protocol_hid_ex_generic_render_data
	.word	protocol_hid_ex_generic_write_data
