@ Main firmware build of lib/lfrfid/protocols/protocol_fdx_b.c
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
	.file	"protocol_fdx_b.c"
	.text
	.section	.text.protocol_fdx_b_get_data,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_get_data, %function
protocol_fdx_b_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #26
	bx	lr
	.size	protocol_fdx_b_get_data, .-protocol_fdx_b_get_data
	.section	.text.protocol_fdx_b_alloc,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_alloc, %function
protocol_fdx_b_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #40
	b	malloc
	.size	protocol_fdx_b_alloc, .-protocol_fdx_b_alloc
	.section	.text.protocol_fdx_b_free,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_free, %function
protocol_fdx_b_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_fdx_b_free, .-protocol_fdx_b_free
	.section	.text.protocol_fdx_b_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_decoder_start, %function
protocol_fdx_b_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #18
	mov	r4, r0
	movs	r1, #0
	adds	r0, r0, #8
	bl	memset
	movs	r3, #0
	strb	r3, [r4]
	pop	{r4, pc}
	.size	protocol_fdx_b_decoder_start, .-protocol_fdx_b_decoder_start
	.section	.text.protocol_fdx_b_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_encoder_start, %function
protocol_fdx_b_encoder_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	add	r6, r0, #8
	sub	sp, sp, #28
	mov	r7, r0
	movs	r2, #18
	movs	r1, #0
	mov	r0, r6
	bl	memset
	movs	r2, #1
	movs	r1, #0
	mov	r0, r6
	bl	bit_lib_set_bit
	movs	r5, #11
	movs	r4, #0
	add	r8, r7, #26
.L10:
	movs	r2, #1
	mov	r1, r5
	mov	r0, r6
	bl	bit_lib_set_bit
	sub	r3, r4, #8
	cmp	r3, #1
	add	r9, r4, #1
	bhi	.L6
.L12:
	mov	r4, r9
.L11:
	adds	r5, r5, #9
	b	.L10
.L6:
	cmp	r4, #7
	add	r1, r5, #1
	lsl	r4, r4, #3
	bhi	.L8
	str	r4, [sp]
	mov	r3, r8
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_copy_bits
	b	.L12
.L8:
	subs	r4, r4, #16
	str	r4, [sp]
	mov	r3, r8
	movs	r2, #8
	mov	r0, r6
	mov	r4, r9
	bl	bit_lib_copy_bits
	cmp	r4, #13
	bne	.L11
	movs	r4, #0
	mov	r3, r4
	strd	r4, r4, [sp, #4]
	str	r4, [sp]
	movw	r2, #4129
	movs	r1, #8
	mov	r0, r8
	bl	bit_lib_crc16
	movs	r5, #8
	strh	r0, [sp, #22]	@ movhi
	add	r3, sp, #22
	mov	r2, r5
	mov	r0, r6
	str	r5, [sp]
	movs	r1, #84
	bl	bit_lib_copy_bits
	mov	r0, r6
	str	r4, [sp]
	add	r3, sp, #22
	mov	r2, r5
	movs	r1, #93
	bl	bit_lib_copy_bits
	movs	r0, #1
	str	r4, [r7, #4]
	strh	r4, [r7]	@ movhi
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	protocol_fdx_b_encoder_start, .-protocol_fdx_b_encoder_start
	.section	.text.protocol_fdx_b_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_encoder_yield, %function
protocol_fdx_b_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	ldr	r1, [r0, #4]
	eor	r3, r3, #1
	push	{r4, lr}
	mov	r4, r0
	strb	r3, [r0, #1]
	adds	r0, r0, #8
	bl	bit_lib_get_bit
	cbz	r0, .L14
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	and	r3, r3, #127
	str	r3, [r4, #4]
	movs	r0, #32
.L15:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	adds	r3, r3, #1
	orr	r0, r0, r3, lsl #30
	pop	{r4, pc}
.L14:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L17
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	and	r3, r3, #127
	str	r3, [r4, #4]
.L16:
	strb	r0, [r4]
	movs	r0, #16
	b	.L15
.L17:
	movs	r0, #1
	b	.L16
	.size	protocol_fdx_b_encoder_yield, .-protocol_fdx_b_encoder_yield
	.section	.text.protocol_fdx_b_get_national_code,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_get_national_code, %function
protocol_fdx_b_get_national_code:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r2, #32
	movs	r1, #0
	mov	r4, r0
	bl	bit_lib_get_bits_32
	movs	r5, #0
	strd	r5, r0, [sp]
	movs	r2, #6
	movs	r1, #32
	mov	r0, r4
	bl	bit_lib_get_bits_32
	ldr	r3, [sp]
	orr	r2, r3, r0, lsl #26
	ldr	r3, [sp, #4]
	orr	r3, r3, r0, lsr #6
	strd	r2, r3, [sp]
	mov	r1, r5
	mov	r0, sp
	movs	r2, #64
	bl	bit_lib_reverse_bits
	ldrd	r0, [sp]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	protocol_fdx_b_get_national_code, .-protocol_fdx_b_get_national_code
	.section	.text.protocol_fdx_b_get_country_code,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_get_country_code, %function
protocol_fdx_b_get_country_code:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r2, #10
	movs	r1, #38
	bl	bit_lib_get_bits_16
	lsls	r0, r0, #6
	strh	r0, [sp, #6]	@ movhi
	movs	r2, #16
	add	r0, sp, #6
	movs	r1, #0
	bl	bit_lib_reverse_bits
	ldrh	r0, [sp, #6]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	protocol_fdx_b_get_country_code, .-protocol_fdx_b_get_country_code
	.section	.text.protocol_fdx_b_get_temp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_get_temp, %function
protocol_fdx_b_get_temp:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #24
	mov	r6, r1
	movs	r1, #64
	bl	bit_lib_get_bits_32
	lsls	r0, r0, #8
	str	r0, [sp, #4]
	movs	r2, #32
	movs	r1, #0
	add	r0, sp, #4
	bl	bit_lib_reverse_bits
	ldr	r5, [sp, #4]
	uxtb	r4, r5
	movs	r1, #1
	mov	r0, r4
	bl	bit_lib_test_parity_32
	ubfx	r5, r5, #8, #1
	cmp	r5, r0
	bne	.L23
	ldr	r3, [sp, #4]
	tst	r3, #3584
	bne	.L23
	vmov	s15, r4	@ int
	vldr.32	s13, .L24
	vldr.32	s14, .L24+4
	vcvt.f32.s32	s15, s15
	movs	r0, #1
	vfma.f32	s14, s15, s13
	vstr.32	s14, [r6]
.L21:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L23:
	movs	r0, #0
	b	.L21
.L25:
	.align	2
.L24:
	.word	1045220557
	.word	1116995584
	.size	protocol_fdx_b_get_temp, .-protocol_fdx_b_get_temp
	.section	.rodata.protocol_fdx_b_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC1:
	.ascii	"Yes\000"
.LC2:
	.ascii	"No\000"
.LC3:
	.ascii	"Present\000"
.LC4:
	.ascii	"Absent\000"
.LC5:
	.ascii	"storage\000"
.LC6:
	.ascii	"ID: %03hu-%012llu\012Country Code: %hu\012Country: "
	.ascii	"%s\012Temperature: \000"
	.global	__aeabi_f2d
.LC7:
	.ascii	"%.2fC\000"
.LC8:
	.ascii	"%.2fF\000"
.LC9:
	.ascii	"---\000"
.LC10:
	.ascii	"\012Animal: %s\012Visual Start Digit: %hu\012Replac"
	.ascii	"ement Number: %hu\012User Info: %hhX\012Data Block:"
	.ascii	" %s\012RUDI Bit: %s\012RFU: %hhX\012\000"
	.section	.text.protocol_fdx_b_render_data,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_render_data, %function
protocol_fdx_b_render_data:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r4, r0, #26
	sub	sp, sp, #60
	mov	r0, r4
	mov	r5, r1
	bl	protocol_fdx_b_get_national_code
	strd	r0, r1, [sp, #40]
	mov	r0, r4
	bl	protocol_fdx_b_get_country_code
	movs	r1, #48
	mov	r7, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #49
	mov	r10, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r2, #3
	movs	r1, #50
	mov	r9, r0
	mov	r0, r4
	bl	bit_lib_get_bits
	lsls	r0, r0, #5
	and	r0, r0, #224
	bl	bit_lib_reverse_8_fast
	movs	r2, #2
	movs	r1, #53
	str	r0, [sp, #24]
	mov	r0, r4
	bl	bit_lib_get_bits
	lsls	r0, r0, #6
	and	r0, r0, #192
	bl	bit_lib_reverse_8_fast
	movs	r2, #5
	movs	r1, #55
	str	r0, [sp, #28]
	mov	r0, r4
	bl	bit_lib_get_bits
	lsls	r0, r0, #3
	and	r0, r0, #248
	bl	bit_lib_reverse_8_fast
	movs	r2, #3
	movs	r1, #60
	str	r0, [sp, #32]
	mov	r0, r4
	bl	bit_lib_get_bits
	lsls	r0, r0, #5
	and	r0, r0, #224
	bl	bit_lib_reverse_8_fast
	movs	r1, #63
	str	r0, [sp, #36]
	mov	r0, r4
	bl	bit_lib_get_bit
	mov	r8, r0
	ldr	r0, .L39
	bl	furi_record_open
	mov	fp, r0
	bl	furi_string_alloc
	mov	r1, r7
	mov	r2, r0
	mov	r6, r0
	mov	r0, fp
	bl	iso_3166_get_full_name
	mov	fp, r0
	ldr	r0, .L39
	bl	furi_record_close
	cmp	fp, #0
	beq	.L34
	mov	r0, r6
	bl	furi_string_get_cstr
.L27:
	ldr	r3, [sp, #40]
	str	r3, [sp]
	ldr	r3, [sp, #44]
	ldr	r1, .L39+4
	str	r3, [sp, #4]
	strd	r7, r0, [sp, #8]
	mov	r2, r7
	mov	r0, r5
	bl	furi_string_printf
	add	r1, sp, #52
	mov	r0, r4
	bl	protocol_fdx_b_get_temp
	cmp	r0, #0
	beq	.L28
	bl	furi_hal_rtc_get_locale_units
	vldr.32	s15, [sp, #52]
	cmp	r0, #0
	bne	.L29
	vldr.32	s14, .L39+8
	vsub.f32	s15, s15, s14
	vldr.32	s14, .L39+12
	vdiv.f32	s15, s15, s14
	vmov	r0, s15
	bl	__aeabi_f2d
	mov	r3, r1
	ldr	r1, .L39+16
	mov	r2, r0
.L38:
	mov	r0, r5
	bl	furi_string_cat_printf
.L30:
	ldr	r0, .L39+20
	ldr	r3, .L39+24
	ldr	r1, .L39+28
	ldr	r2, .L39+32
	ldr	r4, [sp, #28]
	cmp	r10, #0
	it	ne
	movne	r3, r0
	str	r3, [sp, #8]
	ldr	r3, [sp, #32]
	str	r3, [sp, #4]
	cmp	r9, #0
	ite	eq
	moveq	r0, r1
	movne	r0, r2
	ldr	r3, [sp, #36]
	str	r3, [sp]
	strd	r0, r4, [sp, #12]
	cmp	r8, #0
	it	eq
	moveq	r2, r1
	ldr	r3, [sp, #24]
	ldr	r1, .L39+36
	mov	r0, r5
	bl	furi_string_cat_printf
	mov	r0, r6
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L34:
	ldr	r0, .L39+40
	b	.L27
.L29:
	vmov	r0, s15
	bl	__aeabi_f2d
	mov	r3, r1
	mov	r2, r0
	ldr	r1, .L39+44
	b	.L38
.L28:
	ldr	r1, .L39+48
	mov	r0, r5
	bl	furi_string_cat_str
	b	.L30
.L40:
	.align	2
.L39:
	.word	.LC5
	.word	.LC6
	.word	1107296256
	.word	1072064102
	.word	.LC7
	.word	.LC3
	.word	.LC4
	.word	.LC2
	.word	.LC1
	.word	.LC10
	.word	.LC0
	.word	.LC8
	.word	.LC9
	.size	protocol_fdx_b_render_data, .-protocol_fdx_b_render_data
	.section	.rodata.protocol_fdx_b_render_brief_data.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"ID: %03hu-%012llu\012Country: %hu %s; Temp.: \000"
	.section	.text.protocol_fdx_b_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_render_brief_data, %function
protocol_fdx_b_render_brief_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	add	r6, r0, #26
	sub	sp, sp, #24
	mov	r0, r6
	mov	r4, r1
	bl	protocol_fdx_b_get_national_code
	mov	r9, r0
	mov	r0, r6
	mov	r8, r1
	bl	protocol_fdx_b_get_country_code
	mov	r7, r0
	ldr	r0, .L48
	bl	furi_record_open
	mov	r10, r0
	bl	furi_string_alloc
	mov	r1, r7
	mov	r2, r0
	mov	r5, r0
	mov	r0, r10
	bl	iso_3166_get_two_letter
	mov	r10, r0
	ldr	r0, .L48
	bl	furi_record_close
	cmp	r10, #0
	beq	.L46
	mov	r0, r5
	bl	furi_string_get_cstr
.L42:
	strd	r7, r0, [sp, #8]
	ldr	r1, .L48+4
	strd	r9, r8, [sp]
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	add	r1, sp, #20
	mov	r0, r6
	bl	protocol_fdx_b_get_temp
	cbz	r0, .L43
	bl	furi_hal_rtc_get_locale_units
	vldr.32	s15, [sp, #20]
	cbnz	r0, .L44
	vldr.32	s14, .L48+8
	vsub.f32	s15, s15, s14
	vldr.32	s14, .L48+12
	vdiv.f32	s15, s15, s14
	vmov	r0, s15
	bl	__aeabi_f2d
	mov	r3, r1
	ldr	r1, .L48+16
	mov	r2, r0
.L47:
	mov	r0, r4
	bl	furi_string_cat_printf
.L45:
	mov	r0, r5
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_string_free
.L46:
	ldr	r0, .L48+20
	b	.L42
.L44:
	vmov	r0, s15
	bl	__aeabi_f2d
	mov	r3, r1
	mov	r2, r0
	ldr	r1, .L48+24
	b	.L47
.L43:
	ldr	r1, .L48+28
	mov	r0, r4
	bl	furi_string_cat_str
	b	.L45
.L49:
	.align	2
.L48:
	.word	.LC5
	.word	.LC11
	.word	1107296256
	.word	1072064102
	.word	.LC7
	.word	.LC0
	.word	.LC8
	.word	.LC9
	.size	protocol_fdx_b_render_brief_data, .-protocol_fdx_b_render_brief_data
	.section	.text.protocol_fdx_b_decode,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_decode, %function
protocol_fdx_b_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r6, r0, #8
	mov	r4, r0
	movs	r3, #9
	movs	r2, #126
	movs	r1, #3
	mov	r0, r6
	bl	bit_lib_remove_bit_every_nth
	movs	r5, #11
.L51:
	movs	r2, #0
	movs	r1, #18
	mov	r0, r6
	bl	bit_lib_push_bit
	subs	r5, r5, #1
	bne	.L51
	adds	r4, r4, #26
	mov	r3, r6
	mov	r1, r5
	mov	r0, r4
	str	r5, [sp]
	movs	r2, #64
	bl	bit_lib_copy_bits
	movs	r3, #80
	str	r3, [sp]
	movs	r2, #24
	mov	r3, r6
	movs	r1, #64
	mov	r0, r4
	bl	bit_lib_copy_bits
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	protocol_fdx_b_decode, .-protocol_fdx_b_decode
	.section	.text.protocol_fdx_b_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_decoder_feed, %function
protocol_fdx_b_decoder_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	r3, r2, #68
	cmp	r3, #120
	sub	sp, sp, #36
	mov	r4, r0
	bhi	.L54
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L55
	movs	r3, #1
.L66:
	strb	r3, [r4]
.L56:
	mov	r8, #0
	b	.L61
.L55:
	movs	r2, #0
	movs	r1, #18
	adds	r0, r0, #8
	bl	bit_lib_push_bit
	movs	r3, #0
	strb	r3, [r4]
.L57:
	add	r7, r4, #8
	movs	r2, #11
	movs	r1, #0
	mov	r0, r7
	bl	bit_lib_get_bits_16
	cmp	r0, #1024
	bne	.L56
	movs	r2, #11
	movs	r1, #128
	mov	r0, r7
	bl	bit_lib_get_bits_16
	cmp	r0, #1024
	bne	.L56
	movs	r3, #9
	str	r3, [sp]
	movs	r3, #3
	movs	r2, #117
	mov	r1, r3
	mov	r0, r7
	bl	bit_lib_test_parity
	mov	r8, r0
	cmp	r0, #0
	beq	.L56
	movs	r5, #0
.L60:
	add	r3, r5, r5, lsl #3
	adds	r3, r3, #12
	str	r3, [sp]
	lsls	r1, r5, #3
	mov	r3, r7
	movs	r2, #8
	add	r0, sp, #24
	adds	r5, r5, #1
	bl	bit_lib_copy_bits
	cmp	r5, #8
	bne	.L60
	movs	r6, #0
	mov	r3, r6
	movw	r2, #4129
	mov	r1, r5
	strd	r6, r6, [sp, #4]
	str	r6, [sp]
	add	r0, sp, #24
	bl	bit_lib_crc16
	movs	r3, #84
	mov	r9, r0
	str	r3, [sp]
	mov	r2, r5
	mov	r3, r7
	mov	r1, r5
	add	r0, sp, #22
	strh	r6, [sp, #22]	@ movhi
	bl	bit_lib_copy_bits
	movs	r3, #93
	str	r3, [sp]
	mov	r2, r5
	mov	r3, r7
	mov	r1, r6
	add	r0, sp, #22
	bl	bit_lib_copy_bits
	ldrh	r3, [sp, #22]
	cmp	r3, r9
	bne	.L56
	mov	r0, r4
	bl	protocol_fdx_b_decode
.L61:
	mov	r0, r8
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L54:
	subs	r2, r2, #196
	cmp	r2, #120
	bhi	.L58
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L58
	movs	r2, #1
	movs	r1, #18
	adds	r0, r0, #8
	bl	bit_lib_push_bit
	b	.L57
.L58:
	movs	r3, #0
	b	.L66
	.size	protocol_fdx_b_decoder_feed, .-protocol_fdx_b_decoder_feed
	.section	.text.protocol_fdx_b_write_data,"ax",%progbits
	.align	1
	.global	protocol_fdx_b_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_b_write_data, %function
protocol_fdx_b_write_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r4, r1
	bl	protocol_fdx_b_encoder_start
	mov	r0, r5
	bl	protocol_fdx_b_decode
	mov	r0, r5
	bl	protocol_fdx_b_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L68
	ldr	r3, .L74
	str	r3, [r4, #4]
	adds	r5, r5, #8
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
	movs	r3, #5
	str	r0, [r4, #20]
	str	r3, [r4, #36]
.L69:
	movs	r0, #1
.L70:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L68:
	cmp	r1, #1
	bne	.L72
	ldr	r3, .L74+4
	str	r3, [r4, #20]
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r6, #0
	adds	r5, r5, #8
.L71:
	ubfx	r7, r6, #5, #3
	add	r3, sp, #16
	add	r7, r3, r7, lsl #2
	rsb	r1, r6, #127
	ldr	r3, [r7, #-16]
	mov	r0, r5
	lsl	r8, r3, #1
	bl	bit_lib_get_bit
	adds	r6, r6, #1
	orr	r0, r0, r8
	cmp	r6, #128
	str	r0, [r7, #-16]
	bne	.L71
	ldr	r3, [sp, #12]
	str	r3, [r4, #24]
	ldr	r3, [sp, #8]
	str	r3, [r4, #28]
	ldr	r3, [sp, #4]
	str	r3, [r4, #32]
	ldr	r3, [sp]
	str	r3, [r4, #36]
	mov	r3, #496
	strh	r3, [r4, #68]	@ movhi
	b	.L69
.L72:
	movs	r0, #0
	b	.L70
.L75:
	.align	2
.L74:
	.word	622720
	.word	131215
	.size	protocol_fdx_b_write_data, .-protocol_fdx_b_write_data
	.global	protocol_fdx_b
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"FDX-B\000"
.LC13:
	.ascii	"ISO\000"
	.section	.rodata.protocol_fdx_b,"a"
	.align	2
	.type	protocol_fdx_b, %object
	.size	protocol_fdx_b, 64
protocol_fdx_b:
	.word	11
	.word	.LC12
	.word	.LC13
	.word	1
	.byte	3
	.space	3
	.word	protocol_fdx_b_alloc
	.word	protocol_fdx_b_free
	.word	protocol_fdx_b_get_data
	.word	protocol_fdx_b_decoder_start
	.word	protocol_fdx_b_decoder_feed
	.word	protocol_fdx_b_encoder_start
	.word	protocol_fdx_b_encoder_yield
	.space	4
	.word	protocol_fdx_b_render_data
	.word	protocol_fdx_b_render_brief_data
	.word	protocol_fdx_b_write_data
