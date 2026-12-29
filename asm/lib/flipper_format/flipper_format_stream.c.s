@ Main firmware build of lib/flipper_format/flipper_format_stream.c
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
	.file	"flipper_format_stream.c"
	.text
	.section	.text.flipper_format_stream_is_space,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_is_space, %function
flipper_format_stream_is_space:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r3, r0, #9
	uxtb	r3, r3
	cmp	r3, #23
	ittte	ls
	ldrls	r0, .L4
	lsrls	r0, r0, r3
	andls	r0, r0, #1
	movhi	r0, #0
	bx	lr
.L5:
	.align	2
.L4:
	.word	8388625
	.size	flipper_format_stream_is_space, .-flipper_format_stream_is_space
	.section	.text.flipper_format_stream_read_value,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_read_value, %function
flipper_format_stream_read_value:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	mov	r7, r0
	mov	r0, r1
	str	r1, [sp, #4]
	mov	r9, r2
	bl	furi_string_reset
	mov	fp, #0
.L29:
	movs	r2, #32
	add	r1, sp, #8
	mov	r0, r7
	bl	stream_read
	mov	r5, r0
	cbnz	r0, .L30
	cmp	fp, #0
	bne	.L8
.L9:
	mov	r10, #1
	movs	r6, #0
.L7:
	mov	r8, #0
.L10:
	uxth	r1, r8
	cmp	r5, r1
	bls	.L20
	add	r3, r1, #40
	add	r2, sp, r3
	ldrb	r4, [r2, #-32]	@ zero_extendqisi2
	cmp	fp, #0
	bne	.L22
	mov	r0, r4
	bl	flipper_format_stream_is_space
	cmp	r0, #0
	bne	.L12
	cmp	r4, #10
	bne	.L13
	mov	r2, fp
	subs	r1, r1, r5
	mov	r0, r7
	bl	stream_seek
.L14:
	mov	r0, r6
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L8:
	mov	r0, r7
	bl	stream_eof
	mov	r6, r0
	cmp	r0, #0
	beq	.L9
	movs	r3, #1
	strb	r3, [r9]
	mov	r10, r5
	b	.L7
.L30:
	mov	r10, #0
	mov	r6, r10
	b	.L7
.L13:
	mov	r1, r4
	ldr	r0, [sp, #4]
	add	r8, r8, #1
	bl	furi_string_push_back
	uxth	r1, r8
	cmp	r5, r1
	bhi	.L15
.L16:
	mov	fp, #1
.L20:
	cmp	r10, #0
	bne	.L14
	cmp	r6, #0
	beq	.L29
	b	.L18
.L17:
	mov	r1, r4
	ldr	r0, [sp, #4]
	add	r8, r8, #1
	bl	furi_string_push_back
	uxth	r1, r8
	cmp	r1, r5
	bcs	.L16
	add	r3, r1, #40
	add	r2, sp, r3
	ldrb	r4, [r2, #-32]	@ zero_extendqisi2
.L21:
	mov	r0, r4
	bl	flipper_format_stream_is_space
	mov	r2, r0
	cmp	r0, #0
	bne	.L31
	cmp	r4, #10
	bne	.L17
	subs	r1, r1, r5
	mov	r0, r7
	bl	stream_seek
	cmp	r0, #0
	beq	.L14
	movs	r3, #1
	strb	r3, [r9]
.L18:
	movs	r6, #1
	b	.L14
.L15:
	add	r3, r1, #40
	add	r2, sp, r3
	mov	fp, #1
	ldrb	r4, [r2, #-32]	@ zero_extendqisi2
.L22:
	cmp	fp, #1
	beq	.L21
	cmp	fp, #2
	bne	.L23
.L45:
	mov	r0, r4
	bl	flipper_format_stream_is_space
	mov	r2, r0
	cbnz	r0, .L24
	subs	r1, r1, r5
	mov	r0, r7
	bl	stream_seek
	cmp	r0, #0
	beq	.L14
	sub	r3, r4, #10
	rsbs	r4, r3, #0
	adcs	r4, r4, r3
	strb	r4, [r9]
	b	.L18
.L24:
	add	r8, r8, #1
	uxth	r1, r8
	cmp	r5, r1
	bls	.L20
	add	r3, r1, #40
	add	r2, sp, r3
	ldrb	r4, [r2, #-32]	@ zero_extendqisi2
	b	.L45
.L23:
	add	r8, r8, #1
	uxth	r1, r8
	cmp	r5, r1
	bls	.L20
	add	r3, r1, #40
	add	r2, sp, r3
	ldrb	r4, [r2, #-32]	@ zero_extendqisi2
	b	.L22
.L31:
	mov	fp, #2
.L12:
	add	r8, r8, #1
	b	.L10
	.size	flipper_format_stream_read_value, .-flipper_format_stream_read_value
	.section	.text.flipper_format_stream_set_hex,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_set_hex, %function
flipper_format_stream_set_hex:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	lsls	r4, r2, #1
	sub	sp, sp, #28
	mov	r2, r4
	mov	r5, r0
	mov	r0, r1
	add	r1, sp, #4
	bl	uint8_to_hex_chars
	add	r3, r4, #24
	add	r4, sp, r3
	add	r1, sp, #4
	movs	r3, #0
	mov	r0, r5
	strb	r3, [r4, #-20]
	bl	furi_string_set_str
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
	.size	flipper_format_stream_set_hex, .-flipper_format_stream_set_hex
	.section	.text.flipper_format_stream_write_eol,"ax",%progbits
	.align	1
	.global	flipper_format_stream_write_eol
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_write_eol, %function
flipper_format_stream_write_eol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r1, .L48
	movs	r2, #1
	bl	stream_write
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
.L49:
	.align	2
.L48:
	.word	flipper_format_eoln
	.size	flipper_format_stream_write_eol, .-flipper_format_stream_write_eol
	.section	.rodata.flipper_format_stream_write_value_line.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"true\000"
.LC1:
	.ascii	"false\000"
.LC2:
	.ascii	" \000"
	.global	__aeabi_f2d
.LC3:
	.ascii	"%f\000"
.LC4:
	.ascii	"%li\000"
.LC5:
	.ascii	"%lu\000"
.LC6:
	.ascii	"Unknown FF type\000"
	.section	.text.flipper_format_stream_write_value_line,"ax",%progbits
	.align	1
	.global	flipper_format_stream_write_value_line
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_write_value_line, %function
flipper_format_stream_write_value_line:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	sub	sp, sp, #20
	mov	r7, r0
	mov	r4, r1
	cmp	r3, #0
	beq	.L71
	bl	furi_string_alloc
	ldr	r8, [r4]
	mov	r5, r0
	mov	r0, r8
	bl	strlen
	mov	r1, r8
	mov	r6, r0
	mov	r2, r0
	mov	r0, r7
	bl	stream_write
	cmp	r6, r0
	beq	.L52
.L54:
	movs	r4, #0
.L53:
	mov	r0, r5
	bl	furi_string_free
.L75:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L52:
	movs	r2, #1
	ldr	r1, .L79
	mov	r0, r7
	bl	stream_write
	cmp	r0, #1
	mov	r2, r0
	bne	.L54
	ldr	r1, .L79+4
	mov	r0, r7
	bl	stream_write
	cmp	r0, #1
	bne	.L54
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L55
	str	r3, [r4, #12]
.L55:
	ldr	r9, .L79+16
	ldr	r10, .L79+20
	ldr	fp, .L79+24
	mov	r8, #0
	b	.L68
.L69:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #6
	bhi	.L56
	tbb	[pc, r3]
.L58:
	.byte	(.L64-.L58)/2
	.byte	(.L63-.L58)/2
	.byte	(.L62-.L58)/2
	.byte	(.L61-.L58)/2
	.byte	(.L60-.L58)/2
	.byte	(.L59-.L58)/2
	.byte	(.L57-.L58)/2
	.p2align 1
.L64:
	ldr	r1, [r4, #8]
.L76:
	mov	r0, r5
	bl	furi_string_set_str
	b	.L65
.L63:
	ldr	r1, [r4, #8]
	movs	r2, #1
	add	r1, r1, r6
.L77:
	mov	r0, r5
	bl	flipper_format_stream_set_hex
	b	.L65
.L62:
	ldr	r3, [r4, #8]
	add	r3, r3, r6, lsl #2
	ldr	r0, [r3]	@ float
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	ldr	r1, .L79+8
	bl	furi_string_printf
.L65:
	ldr	r3, [r4, #12]
	adds	r6, r6, #1
	cmp	r6, r3
	bcs	.L67
	ldr	r1, .L79+4
	mov	r0, r5
	bl	furi_string_cat_str
.L67:
	mov	r0, r5
	bl	furi_string_get_cstr
	str	r0, [sp, #4]
	mov	r0, r5
	bl	furi_string_size
	ldr	r1, [sp, #4]
	mov	r6, r0
	mov	r2, r0
	mov	r0, r7
	bl	stream_write
	cmp	r6, r0
	add	r8, r8, #1
	bne	.L54
.L68:
	ldr	r3, [r4, #12]
	uxth	r6, r8
	cmp	r6, r3
	bcc	.L69
	mov	r0, r7
	bl	flipper_format_stream_write_eol
	mov	r4, r0
	b	.L53
.L61:
	ldr	r3, [r4, #8]
	ldr	r1, .L79+12
	ldr	r2, [r3, r6, lsl #2]
.L78:
	mov	r0, r5
	bl	furi_string_printf
	b	.L65
.L60:
	ldr	r3, [r4, #8]
	mov	r1, fp
	ldr	r2, [r3, r6, lsl #2]
	b	.L78
.L59:
	ldr	r3, [r4, #8]
	add	r2, r3, r6, lsl #3
	ldr	r3, [r3, r6, lsl #3]
	ldr	r2, [r2, #4]
	rev	r3, r3
	rev	r2, r2
	strd	r2, r3, [sp, #8]
	movs	r2, #8
	add	r1, sp, r2
	b	.L77
.L57:
	ldr	r3, [r4, #8]
	ldrb	r1, [r3, r6]	@ zero_extendqisi2
	cmp	r1, #0
	ite	eq
	moveq	r1, r9
	movne	r1, r10
	b	.L76
.L56:
	ldr	ip, .L79+28
	.syntax unified
	sukima497:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	movs	r4, #1
	b	.L75
.L80:
	.align	2
.L79:
	.word	flipper_format_delimiter
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC1
	.word	.LC0
	.word	.LC5
	.word	.LC6
	.size	flipper_format_stream_write_value_line, .-flipper_format_stream_write_value_line
	.section	.text.flipper_format_stream_seek_to_key,"ax",%progbits
	.align	1
	.global	flipper_format_stream_seek_to_key
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_seek_to_key, %function
flipper_format_stream_seek_to_key:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	add	r7, sp, #0
	strd	r2, r1, [r7]
	mov	r8, r0
	bl	furi_string_alloc
	mov	r5, r0
.L82:
	mov	r0, r8
	bl	stream_eof
	mov	r6, r0
	cmp	r0, #0
	bne	.L95
	mov	r0, r5
	str	sp, [r7, #8]
	movs	r4, #1
	bl	furi_string_reset
	sub	sp, sp, #32
	str	sp, [r7, #12]
	mov	fp, r4
.L91:
	ldr	r1, [r7, #12]
	movs	r2, #32
	mov	r0, r8
	bl	stream_read
	mov	r10, r0
	cbz	r0, .L83
	mov	r9, #0
.L90:
	ldr	r3, [r7, #12]
	ldrb	r1, [r3, r9]	@ zero_extendqisi2
	cmp	r1, #10
	bne	.L84
	mov	r0, r5
	bl	furi_string_reset
	movs	r4, #1
.L111:
	mov	fp, r4
.L85:
	add	r9, r9, #1
	cmp	r10, r9
	bne	.L90
	b	.L91
.L84:
	cmp	r1, #13
	beq	.L85
	cmp	r1, #35
	bne	.L86
	cbnz	r4, .L87
.L88:
	cmp	fp, #0
	beq	.L87
	mov	r0, r5
	bl	furi_string_push_back
	movs	r4, #0
	b	.L85
.L86:
	cmp	r1, #58
	bne	.L88
	cbz	r4, .L89
	mov	r0, r5
	bl	furi_string_reset
.L87:
	movs	r4, #0
	b	.L111
.L89:
	cmp	fp, #0
	beq	.L87
	mov	r2, r4
	sub	r1, r9, r10
	mov	r0, r8
	bl	stream_seek
	mov	r6, r0
.L83:
	ldr	sp, [r7, #8]
	cbnz	r6, .L92
.L95:
	movs	r4, #0
.L93:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	adds	r7, r7, #20
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L92:
	ldr	r1, [r7, #4]
	mov	r0, r5
	bl	furi_string_cmp_str
	mov	r2, r0
	cbnz	r0, .L94
	movs	r1, #2
	mov	r0, r8
	bl	stream_seek
	mov	r4, r0
	b	.L93
.L94:
	ldr	r3, [r7]
	cmp	r3, #0
	beq	.L82
	b	.L95
	.size	flipper_format_stream_seek_to_key, .-flipper_format_stream_seek_to_key
	.section	.text.flipper_format_stream_read_value_line,"ax",%progbits
	.align	1
	.global	flipper_format_stream_read_value_line
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_read_value_line, %function
flipper_format_stream_read_value_line:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	add	r7, sp, #0
	mov	fp, r2
	ldrb	r2, [r7, #60]	@ zero_extendqisi2
	mov	r10, r0
	mov	r5, r3
	bl	flipper_format_stream_seek_to_key
	mov	r6, r0
	cbz	r0, .L113
	cmp	fp, #1
	bne	.L114
	mov	r0, r5
	bl	furi_string_reset
	mov	r9, sp
	sub	sp, sp, #32
	mov	r8, sp
.L119:
	movs	r2, #32
	mov	r1, r8
	mov	r0, r10
	bl	stream_read
	mov	r6, r0
	cbz	r0, .L115
	movs	r4, #0
.L118:
	ldrb	r1, [r8, r4]	@ zero_extendqisi2
	cmp	r1, #10
	bne	.L116
	movs	r2, #0
	subs	r1, r4, r6
	mov	r0, r10
	bl	stream_seek
.L115:
	mov	r0, r5
	bl	furi_string_size
	subs	r6, r0, #0
	mov	sp, r9
	it	ne
	movne	r6, #1
.L113:
	mov	r0, r6
	adds	r7, r7, #20
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L116:
	cmp	r1, #13
	beq	.L117
	mov	r0, r5
	bl	furi_string_push_back
.L117:
	adds	r4, r4, #1
	cmp	r6, r4
	bne	.L118
	b	.L119
.L114:
	bl	furi_string_alloc
	mov	r9, r5
	mov	r4, r0
	mov	r8, #0
.L120:
	ldr	r3, [r7, #56]
	cmp	r8, r3
	beq	.L135
	mov	r3, #0
	add	r2, r7, #11
	mov	r1, r4
	mov	r0, r10
	strb	r3, [r7, #11]
	bl	flipper_format_stream_read_value
	cbz	r0, .L133
	sub	r3, fp, #2
	cmp	r3, #5
	bhi	.L122
	tbb	[pc, r3]
.L124:
	.byte	(.L129-.L124)/2
	.byte	(.L128-.L124)/2
	.byte	(.L127-.L124)/2
	.byte	(.L126-.L124)/2
	.byte	(.L125-.L124)/2
	.byte	(.L123-.L124)/2
	.p2align 1
.L129:
	mov	r0, r4
	bl	furi_string_size
	cmp	r0, #1
	bls	.L133
	movs	r1, #0
	mov	r0, r4
	bl	furi_string_get_char
	movs	r1, #1
	str	r0, [r7, #4]
	mov	r0, r4
	bl	furi_string_get_char
	add	r2, r5, r8
	mov	r1, r0
	ldr	r0, [r7, #4]
	bl	hex_char_to_uint8
.L159:
	cbnz	r0, .L132
	b	.L133
.L128:
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r1, r7, #12
	bl	strtof
	ldr	r3, [r7, #12]
	vstr.32	s0, [r9]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L132
.L133:
	movs	r6, #0
.L135:
	mov	r0, r4
	bl	furi_string_free
	b	.L113
.L127:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #10
	mov	r2, r9
	movs	r1, #0
	bl	strint_to_int32
.L160:
	cmp	r0, #0
	bne	.L133
.L132:
	ldrb	r3, [r7, #11]	@ zero_extendqisi2
	add	r8, r8, #1
	cbz	r3, .L134
	ldr	r3, [r7, #56]
	cmp	r3, r8
	bne	.L133
.L134:
	add	r9, r9, #4
	b	.L120
.L126:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #10
	mov	r2, r9
	movs	r1, #0
	bl	strint_to_uint32
	b	.L160
.L125:
	mov	r0, r4
	bl	furi_string_size
	cmp	r0, #15
	bls	.L133
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r1, r5, r8, lsl #3
	bl	hex_chars_to_uint64
	b	.L159
.L123:
	ldr	r1, .L161
	mov	r0, r4
	bl	furi_string_cmpi_str
	clz	r0, r0
	lsrs	r0, r0, #5
	strb	r0, [r5, r8]
	b	.L132
.L122:
	ldr	ip, .L161+4
	.syntax unified
	sukima908:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L162:
	.align	2
.L161:
	.word	.LC0
	.word	.LC6
	.size	flipper_format_stream_read_value_line, .-flipper_format_stream_read_value_line
	.section	.text.flipper_format_stream_get_value_count,"ax",%progbits
	.align	1
	.global	flipper_format_stream_get_value_count
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_get_value_count, %function
flipper_format_stream_get_value_count:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r10, #0
	mov	r4, r0
	mov	r7, r1
	mov	r5, r2
	mov	r9, r3
	strb	r10, [sp, #7]
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r4
	bl	stream_tell
	mov	r2, r9
	mov	r8, r0
	mov	r1, r7
	mov	r0, r4
	bl	flipper_format_stream_seek_to_key
	cbz	r0, .L164
	str	r10, [r5]
.L166:
	add	r2, sp, #7
	mov	r1, r6
	mov	r0, r4
	bl	flipper_format_stream_read_value
	cbz	r0, .L164
	ldr	r3, [r5]
	ldrb	r7, [sp, #7]	@ zero_extendqisi2
	adds	r3, r3, #1
	str	r3, [r5]
	cmp	r7, #0
	beq	.L166
.L165:
	movs	r2, #1
	mov	r1, r8
	mov	r0, r4
	bl	stream_seek
	subs	r4, r0, #0
	mov	r0, r6
	it	ne
	movne	r4, r7
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L164:
	movs	r7, #0
	b	.L165
	.size	flipper_format_stream_get_value_count, .-flipper_format_stream_get_value_count
	.section	.text.flipper_format_stream_delete_key_and_write,"ax",%progbits
	.align	1
	.global	flipper_format_stream_delete_key_and_write
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_delete_key_and_write, %function
flipper_format_stream_delete_key_and_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	add	r7, sp, #0
	mov	r4, r0
	mov	r8, r1
	mov	r5, r2
	bl	stream_size
	mov	r9, r0
	cbnz	r0, .L177
.L179:
	movs	r0, #0
.L178:
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L177:
	mov	r0, r4
	bl	stream_rewind
	cmp	r0, #0
	beq	.L179
	ldr	r1, [r8]
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_stream_seek_to_key
	cmp	r0, #0
	beq	.L179
	mov	r0, r4
	bl	stream_tell
	mov	r5, r0
	ldr	r0, [r8]
	bl	strlen
	subs	r5, r5, r0
	cmp	r5, #1
	bls	.L179
	mov	r6, sp
	sub	sp, sp, #32
	mov	r10, sp
.L183:
	movs	r2, #32
	mov	r1, r10
	mov	r0, r4
	bl	stream_read
	cbnz	r0, .L185
	mov	r0, r4
	bl	stream_eof
.L181:
	mov	sp, r6
	cmp	r0, #0
	beq	.L179
	mov	r0, r4
	bl	stream_tell
	subs	r5, r5, #2
	cmp	r9, r0
	mov	r6, r0
	mov	r2, #1
	mov	r1, r5
	mov	r0, r4
	it	hi
	addhi	r6, r6, #1
	bl	stream_seek
	cmp	r0, #0
	beq	.L179
	ldr	r2, .L199
	mov	r3, r8
	subs	r1, r6, r5
	mov	r0, r4
	bl	stream_delete_and_insert
	b	.L178
.L185:
	movs	r1, #0
.L180:
	ldrb	r2, [r10, r1]	@ zero_extendqisi2
	cmp	r2, #10
	bne	.L182
	subs	r1, r1, r0
	movs	r2, #0
	mov	r0, r4
	bl	stream_seek
	b	.L181
.L182:
	adds	r1, r1, #1
	cmp	r0, r1
	bne	.L180
	b	.L183
.L200:
	.align	2
.L199:
	.word	flipper_format_stream_write_value_line
	.size	flipper_format_stream_delete_key_and_write, .-flipper_format_stream_delete_key_and_write
	.section	.text.flipper_format_stream_write_comment_cstr,"ax",%progbits
	.align	1
	.global	flipper_format_stream_write_comment_cstr
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_write_comment_cstr, %function
flipper_format_stream_write_comment_cstr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movw	r3, #8227
	mov	r6, r1
	movs	r2, #2
	add	r1, sp, #4
	mov	r4, r0
	strh	r3, [sp, #4]	@ movhi
	bl	stream_write
	cmp	r0, #2
	bne	.L202
	mov	r0, r6
	bl	strlen
	mov	r1, r6
	mov	r5, r0
	mov	r2, r0
	mov	r0, r4
	bl	stream_write
	cmp	r5, r0
	bne	.L202
	mov	r0, r4
	bl	flipper_format_stream_write_eol
.L203:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L202:
	movs	r0, #0
	b	.L203
	.size	flipper_format_stream_write_comment_cstr, .-flipper_format_stream_write_comment_cstr
	.section	.rodata.flipper_format_eoln,"a"
	.type	flipper_format_eoln, %object
	.size	flipper_format_eoln, 1
flipper_format_eoln:
	.byte	10
	.section	.rodata.flipper_format_delimiter,"a"
	.type	flipper_format_delimiter, %object
	.size	flipper_format_delimiter, 1
flipper_format_delimiter:
	.byte	58
