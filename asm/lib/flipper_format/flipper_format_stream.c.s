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
	ldr	r1, .L47
	movs	r2, #1
	bl	stream_write
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
.L48:
	.align	2
.L47:
	.word	flipper_format_eoln
	.size	flipper_format_stream_write_eol, .-flipper_format_stream_write_eol
	.section	.rodata.flipper_format_stream_write_value_line.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"true\000"
.LC1:
	.ascii	"false\000"
.LC2:
	.ascii	" \000"
.LC3:
	.ascii	"%s\000"
.LC4:
	.ascii	"%02X\000"
	.global	__aeabi_f2d
.LC5:
	.ascii	"%f\000"
.LC6:
	.ascii	"%li\000"
.LC7:
	.ascii	"%lu\000"
.LC8:
	.ascii	"%08lX%08lX\000"
.LC9:
	.ascii	"Unknown FF type\000"
	.section	.text.flipper_format_stream_write_value_line,"ax",%progbits
	.align	1
	.global	flipper_format_stream_write_value_line
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_stream_write_value_line, %function
flipper_format_stream_write_value_line:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	mov	r7, r0
	mov	r4, r1
	cmp	r3, #0
	beq	.L70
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
	beq	.L51
.L53:
	movs	r4, #0
.L52:
	mov	r0, r5
	bl	furi_string_free
.L74:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L51:
	movs	r2, #1
	ldr	r1, .L76
	mov	r0, r7
	bl	stream_write
	cmp	r0, #1
	mov	r2, r0
	bne	.L53
	ldr	r1, .L76+4
	mov	r0, r7
	bl	stream_write
	cmp	r0, #1
	bne	.L53
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L54
	str	r3, [r4, #12]
.L54:
	ldr	r9, .L76+28
	ldr	r10, .L76+32
	ldr	fp, .L76+36
	mov	r8, #0
	b	.L67
.L68:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #6
	bhi	.L55
	tbb	[pc, r3]
.L57:
	.byte	(.L63-.L57)/2
	.byte	(.L62-.L57)/2
	.byte	(.L61-.L57)/2
	.byte	(.L60-.L57)/2
	.byte	(.L59-.L57)/2
	.byte	(.L58-.L57)/2
	.byte	(.L56-.L57)/2
	.p2align 1
.L63:
	ldr	r2, [r4, #8]
	ldr	r1, .L76+8
.L75:
	mov	r0, r5
	bl	furi_string_printf
.L64:
	ldr	r3, [r4, #12]
	adds	r6, r6, #1
	cmp	r6, r3
	bcs	.L66
	ldr	r1, .L76+4
	mov	r0, r5
	bl	furi_string_cat_str
.L66:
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
	bne	.L53
.L67:
	ldr	r3, [r4, #12]
	uxth	r6, r8
	cmp	r6, r3
	bcc	.L68
	mov	r0, r7
	bl	flipper_format_stream_write_eol
	mov	r4, r0
	b	.L52
.L62:
	ldr	r3, [r4, #8]
	ldr	r1, .L76+12
	ldrb	r2, [r3, r6]	@ zero_extendqisi2
	b	.L75
.L61:
	ldr	r3, [r4, #8]
	add	r3, r3, r6, lsl #2
	ldr	r0, [r3]	@ float
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	ldr	r1, .L76+16
	bl	furi_string_printf
	b	.L64
.L60:
	ldr	r3, [r4, #8]
	ldr	r1, .L76+20
	ldr	r2, [r3, r6, lsl #2]
	b	.L75
.L59:
	ldr	r3, [r4, #8]
	ldr	r1, .L76+24
	ldr	r2, [r3, r6, lsl #2]
	b	.L75
.L58:
	ldr	r3, [r4, #8]
	add	r2, r3, r6, lsl #3
	mov	r1, fp
	ldr	r3, [r3, r6, lsl #3]
	ldr	r2, [r2, #4]
	mov	r0, r5
	bl	furi_string_printf
	b	.L64
.L56:
	ldr	r3, [r4, #8]
	ldrb	r1, [r3, r6]	@ zero_extendqisi2
	mov	r0, r5
	cmp	r1, #0
	ite	eq
	moveq	r1, r9
	movne	r1, r10
	bl	furi_string_printf
	b	.L64
.L55:
	ldr	ip, .L76+40
	.syntax unified
	sukima461:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	movs	r4, #1
	b	.L74
.L77:
	.align	2
.L76:
	.word	flipper_format_delimiter
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC1
	.word	.LC0
	.word	.LC8
	.word	.LC9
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
.L79:
	mov	r0, r8
	bl	stream_eof
	mov	r6, r0
	cmp	r0, #0
	bne	.L92
	mov	r0, r5
	str	sp, [r7, #8]
	movs	r4, #1
	bl	furi_string_reset
	sub	sp, sp, #32
	str	sp, [r7, #12]
	mov	fp, r4
.L88:
	ldr	r1, [r7, #12]
	movs	r2, #32
	mov	r0, r8
	bl	stream_read
	mov	r10, r0
	cbz	r0, .L80
	mov	r9, #0
.L87:
	ldr	r3, [r7, #12]
	ldrb	r1, [r3, r9]	@ zero_extendqisi2
	cmp	r1, #10
	bne	.L81
	mov	r0, r5
	bl	furi_string_reset
	movs	r4, #1
.L108:
	mov	fp, r4
.L82:
	add	r9, r9, #1
	cmp	r10, r9
	bne	.L87
	b	.L88
.L81:
	cmp	r1, #13
	beq	.L82
	cmp	r1, #35
	bne	.L83
	cbnz	r4, .L84
.L85:
	cmp	fp, #0
	beq	.L84
	mov	r0, r5
	bl	furi_string_push_back
	movs	r4, #0
	b	.L82
.L83:
	cmp	r1, #58
	bne	.L85
	cbz	r4, .L86
	mov	r0, r5
	bl	furi_string_reset
.L84:
	movs	r4, #0
	b	.L108
.L86:
	cmp	fp, #0
	beq	.L84
	mov	r2, r4
	sub	r1, r9, r10
	mov	r0, r8
	bl	stream_seek
	mov	r6, r0
.L80:
	ldr	sp, [r7, #8]
	cbnz	r6, .L89
.L92:
	movs	r4, #0
.L90:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	adds	r7, r7, #20
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L89:
	ldr	r1, [r7, #4]
	mov	r0, r5
	bl	furi_string_cmp_str
	mov	r2, r0
	cbnz	r0, .L91
	movs	r1, #2
	mov	r0, r8
	bl	stream_seek
	mov	r4, r0
	b	.L90
.L91:
	ldr	r3, [r7]
	cmp	r3, #0
	beq	.L79
	b	.L92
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
	cbz	r0, .L110
	cmp	fp, #1
	bne	.L111
	mov	r0, r5
	bl	furi_string_reset
	mov	r9, sp
	sub	sp, sp, #32
	mov	r8, sp
.L116:
	movs	r2, #32
	mov	r1, r8
	mov	r0, r10
	bl	stream_read
	mov	r6, r0
	cbz	r0, .L112
	movs	r4, #0
.L115:
	ldrb	r1, [r8, r4]	@ zero_extendqisi2
	cmp	r1, #10
	bne	.L113
	movs	r2, #0
	subs	r1, r4, r6
	mov	r0, r10
	bl	stream_seek
.L112:
	mov	r0, r5
	bl	furi_string_size
	subs	r6, r0, #0
	mov	sp, r9
	it	ne
	movne	r6, #1
.L110:
	mov	r0, r6
	adds	r7, r7, #20
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L113:
	cmp	r1, #13
	beq	.L114
	mov	r0, r5
	bl	furi_string_push_back
.L114:
	adds	r4, r4, #1
	cmp	r6, r4
	bne	.L115
	b	.L116
.L111:
	bl	furi_string_alloc
	mov	r9, r5
	mov	r4, r0
	mov	r8, #0
.L117:
	ldr	r3, [r7, #56]
	cmp	r8, r3
	beq	.L132
	mov	r3, #0
	add	r2, r7, #11
	mov	r1, r4
	mov	r0, r10
	strb	r3, [r7, #11]
	bl	flipper_format_stream_read_value
	cbz	r0, .L130
	sub	r3, fp, #2
	cmp	r3, #5
	bhi	.L119
	tbb	[pc, r3]
.L121:
	.byte	(.L126-.L121)/2
	.byte	(.L125-.L121)/2
	.byte	(.L124-.L121)/2
	.byte	(.L123-.L121)/2
	.byte	(.L122-.L121)/2
	.byte	(.L120-.L121)/2
	.p2align 1
.L126:
	mov	r0, r4
	bl	furi_string_size
	cmp	r0, #1
	bls	.L130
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
.L156:
	cbnz	r0, .L129
	b	.L130
.L125:
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r1, r7, #12
	bl	strtof
	ldr	r3, [r7, #12]
	vstr.32	s0, [r9]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L129
.L130:
	movs	r6, #0
.L132:
	mov	r0, r4
	bl	furi_string_free
	b	.L110
.L124:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #10
	mov	r2, r9
	movs	r1, #0
	bl	strint_to_int32
.L157:
	cmp	r0, #0
	bne	.L130
.L129:
	ldrb	r3, [r7, #11]	@ zero_extendqisi2
	add	r8, r8, #1
	cbz	r3, .L131
	ldr	r3, [r7, #56]
	cmp	r3, r8
	bne	.L130
.L131:
	add	r9, r9, #4
	b	.L117
.L123:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #10
	mov	r2, r9
	movs	r1, #0
	bl	strint_to_uint32
	b	.L157
.L122:
	mov	r0, r4
	bl	furi_string_size
	cmp	r0, #15
	bls	.L130
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r1, r5, r8, lsl #3
	bl	hex_chars_to_uint64
	b	.L156
.L120:
	ldr	r1, .L158
	mov	r0, r4
	bl	furi_string_cmpi_str
	clz	r0, r0
	lsrs	r0, r0, #5
	strb	r0, [r5, r8]
	b	.L129
.L119:
	ldr	ip, .L158+4
	.syntax unified
	sukima875:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L159:
	.align	2
.L158:
	.word	.LC0
	.word	.LC9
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
	cbz	r0, .L161
	str	r10, [r5]
.L163:
	add	r2, sp, #7
	mov	r1, r6
	mov	r0, r4
	bl	flipper_format_stream_read_value
	cbz	r0, .L161
	ldr	r3, [r5]
	ldrb	r7, [sp, #7]	@ zero_extendqisi2
	adds	r3, r3, #1
	str	r3, [r5]
	cmp	r7, #0
	beq	.L163
.L162:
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
.L161:
	movs	r7, #0
	b	.L162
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
	cbnz	r0, .L174
.L176:
	movs	r0, #0
.L175:
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L174:
	mov	r0, r4
	bl	stream_rewind
	cmp	r0, #0
	beq	.L176
	ldr	r1, [r8]
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_stream_seek_to_key
	cmp	r0, #0
	beq	.L176
	mov	r0, r4
	bl	stream_tell
	mov	r5, r0
	ldr	r0, [r8]
	bl	strlen
	subs	r5, r5, r0
	cmp	r5, #1
	bls	.L176
	mov	r6, sp
	sub	sp, sp, #32
	mov	r10, sp
.L180:
	movs	r2, #32
	mov	r1, r10
	mov	r0, r4
	bl	stream_read
	cbnz	r0, .L182
	mov	r0, r4
	bl	stream_eof
.L178:
	mov	sp, r6
	cmp	r0, #0
	beq	.L176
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
	beq	.L176
	ldr	r2, .L196
	mov	r3, r8
	subs	r1, r6, r5
	mov	r0, r4
	bl	stream_delete_and_insert
	b	.L175
.L182:
	movs	r1, #0
.L177:
	ldrb	r2, [r10, r1]	@ zero_extendqisi2
	cmp	r2, #10
	bne	.L179
	subs	r1, r1, r0
	movs	r2, #0
	mov	r0, r4
	bl	stream_seek
	b	.L178
.L179:
	adds	r1, r1, #1
	cmp	r0, r1
	bne	.L177
	b	.L180
.L197:
	.align	2
.L196:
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
	bne	.L199
	mov	r0, r6
	bl	strlen
	mov	r1, r6
	mov	r5, r0
	mov	r2, r0
	mov	r0, r4
	bl	stream_write
	cmp	r5, r0
	bne	.L199
	mov	r0, r4
	bl	flipper_format_stream_write_eol
.L200:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L199:
	movs	r0, #0
	b	.L200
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
