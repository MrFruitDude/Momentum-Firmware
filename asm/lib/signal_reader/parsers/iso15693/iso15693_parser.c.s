@ Main firmware build of lib/signal_reader/parsers/iso15693/iso15693_parser.c
@ hand-written: -
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 23, 1
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"iso15693_parser.c"
	.text
	.section	.text.signal_reader_callback,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_callback, %function
signal_reader_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	sub	sp, sp, #12
	add	r3, sp, #8
	stmdb	r3, {r0, r1}
	ldr	r1, [r1]
	ldrb	r0, [r2]	@ zero_extendqisi2
	ldrb	r3, [r1]	@ zero_extendqisi2
	cbnz	r0, .L2
	cmp	r3, #33
	beq	.L14
	cmp	r3, #129
	beq	.L15
	ldrd	r4, r1, [r2, #72]
	cmp	r3, #1
	itet	ne
	movne	r3, #2
	strbeq	r3, [r2, #68]
	strbne	r3, [r2]
	mov	r3, r4
.L12:
	add	sp, sp, #12
	@ sp needed
	ldr	r4, [sp], #4
	bx	r3	@ indirect register sibling call
.L2:
	ldrb	r0, [r2, #1]	@ zero_extendqisi2
	cbnz	r0, .L7
	cmp	r3, #4
	beq	.L16
	ldr	r1, [r2, #52]
	adds	r4, r2, r1
	adds	r1, r1, #1
	cmp	r1, #32
	strb	r3, [r4, #8]
	str	r1, [r2, #52]
	bne	.L1
	ldrd	r3, r1, [r2, #72]
	b	.L12
.L7:
	ldr	r4, [r2, #52]
	adds	r0, r2, r4
	adds	r4, r4, #1
	cmp	r4, #32
	strb	r3, [r0, #8]
	str	r4, [r2, #52]
	beq	.L17
.L1:
	add	sp, sp, #12
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
.L14:
	movs	r3, #1
	strh	r3, [r2]	@ movhi
	add	sp, sp, #12
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
.L16:
	mov	ip, #1
	ldrd	r3, r1, [r2, #72]
	strb	ip, [r2, #68]
	b	.L12
.L17:
	ldrd	r3, r1, [r2, #72]
	movs	r0, #0
	b	.L12
.L15:
	movw	r0, #257
	strh	r0, [r2]	@ movhi
	add	sp, sp, #12
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
	.size	signal_reader_callback, .-signal_reader_callback
	.section	.text.iso15693_parser_parse_1_out_of_256,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_parse_1_out_of_256, %function
iso15693_parser_parse_1_out_of_256:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	ldrd	r7, r0, [r0, #48]
	cmp	r7, r0
	bcs	.L35
	adds	r7, r7, #7
	ldrh	r1, [r6, #58]
	add	r7, r7, r6
	movs	r5, #1
	b	.L34
.L63:
	cmp	r3, #0
	bne	.L61
.L23:
	subs	r4, r4, #6
	adds	r1, r1, #1
	subs	r3, r4, r6
	and	r1, r1, #63
	cmp	r0, r3
	strh	r1, [r6, #58]	@ movhi
	bls	.L35
.L34:
	mov	r4, r7
	ldrb	r3, [r7, #1]!	@ zero_extendqisi2
	cbnz	r1, .L21
	cmp	r3, #4
	beq	.L62
.L21:
	ldrb	r2, [r6, #60]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L63
	cbnz	r3, .L64
	strb	r5, [r6, #60]
	b	.L23
.L64:
	lsls	r2, r3, #31
	bmi	.L65
	lsls	r0, r3, #30
	bmi	.L66
.L27:
	lsls	r2, r3, #29
	bmi	.L67
.L28:
	lsls	r0, r3, #28
	bmi	.L68
.L29:
	lsls	r2, r3, #27
	bmi	.L69
.L30:
	lsls	r0, r3, #26
	bmi	.L70
.L31:
	lsls	r2, r3, #25
	bmi	.L71
.L32:
	lsrs	r3, r3, #7
	bne	.L58
.L60:
	ldr	r0, [r6, #52]
	b	.L23
.L65:
	lsls	r1, r1, #2
	ldr	r0, [r6, #64]
	and	r1, r1, #252
	bl	bit_buffer_append_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	ldrh	r1, [r6, #58]
	lsls	r0, r3, #30
	bpl	.L27
.L66:
	lsls	r0, r1, #2
	and	r1, r0, #252
	ldr	r0, [r6, #64]
	bl	bit_buffer_append_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	ldrh	r1, [r6, #58]
	lsls	r2, r3, #29
	bpl	.L28
.L67:
	lsls	r3, r1, #2
	adds	r3, r3, #1
	uxtb	r1, r3
	ldr	r0, [r6, #64]
	bl	bit_buffer_append_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	ldrh	r1, [r6, #58]
	lsls	r0, r3, #28
	bpl	.L29
.L68:
	lsls	r2, r1, #2
	adds	r2, r2, #1
	uxtb	r1, r2
	ldr	r0, [r6, #64]
	bl	bit_buffer_append_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	ldrh	r1, [r6, #58]
	lsls	r2, r3, #27
	bpl	.L30
.L69:
	lsls	r1, r1, #2
	adds	r1, r1, #2
	ldr	r0, [r6, #64]
	and	r1, r1, #254
	bl	bit_buffer_append_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	ldrh	r1, [r6, #58]
	lsls	r0, r3, #26
	bpl	.L31
.L70:
	lsls	r0, r1, #2
	adds	r0, r0, #2
	and	r1, r0, #254
	ldr	r0, [r6, #64]
	bl	bit_buffer_append_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	ldrh	r1, [r6, #58]
	lsls	r2, r3, #25
	bpl	.L32
.L71:
	lsls	r3, r1, #2
	adds	r3, r3, #3
	uxtb	r1, r3
	ldr	r0, [r6, #64]
	bl	bit_buffer_append_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	ldrh	r1, [r6, #58]
	lsrs	r3, r3, #7
	beq	.L60
.L58:
	lsls	r2, r1, #2
	adds	r2, r2, #3
	uxtb	r1, r2
	ldr	r0, [r6, #64]
	bl	bit_buffer_append_byte
	ldrh	r1, [r6, #58]
	b	.L60
.L35:
	movs	r5, #0
	movs	r0, #1
	str	r5, [r6, #48]	@ unaligned
	str	r5, [r6, #52]	@ unaligned
	pop	{r3, r4, r5, r6, r7, pc}
.L62:
	movs	r5, #0
	movs	r7, #1
	strb	r7, [r6, #69]
	movs	r0, #3
	str	r5, [r6, #48]	@ unaligned
	str	r5, [r6, #52]	@ unaligned
	pop	{r3, r4, r5, r6, r7, pc}
.L61:
	movs	r5, #0
	movs	r0, #2
	str	r5, [r6, #48]	@ unaligned
	str	r5, [r6, #52]	@ unaligned
	pop	{r3, r4, r5, r6, r7, pc}
	.size	iso15693_parser_parse_1_out_of_256, .-iso15693_parser_parse_1_out_of_256
	.section	.text.iso15693_parser_parse_1_out_of_4,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_parse_1_out_of_4, %function
iso15693_parser_parse_1_out_of_4:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r0, #52]
	cbz	r0, .L73
	adds	r4, r5, #7
.L74:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	cmp	r3, #2
	add	r6, r4, #1
	beq	.L81
	cmp	r3, #8
	beq	.L82
	cmp	r3, #32
	beq	.L83
	cmp	r3, #128
	beq	.L84
	movs	r1, #0
	movs	r0, #2
	str	r1, [r5, #52]
	pop	{r3, r4, r5, r6, r7, pc}
.L81:
	movs	r2, #0
.L80:
	ldrh	r7, [r5, #58]
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	lsls	r1, r7, #1
	lsls	r2, r2, r1
	adds	r7, r7, #1
	orrs	r3, r3, r2
	uxth	r7, r7
	uxtb	r1, r3
	cmp	r7, #4
	strb	r1, [r5, #56]
	beq	.L77
	subs	r4, r4, #6
	subs	r1, r4, r5
	cmp	r0, r1
	strh	r7, [r5, #58]	@ movhi
	bhi	.L78
.L73:
	ldrb	r6, [r5, #68]	@ zero_extendqisi2
	cbnz	r6, .L75
	movs	r1, #0
	movs	r0, #1
	str	r1, [r5, #52]
	pop	{r3, r4, r5, r6, r7, pc}
.L77:
	movs	r7, #0
	ldr	r0, [r5, #64]
	strh	r7, [r5, #58]	@ movhi
	bl	bit_buffer_append_byte
	ldr	r0, [r5, #52]
	strb	r7, [r5, #56]
	subs	r2, r4, #6
	subs	r3, r2, r5
	cmp	r3, r0
	bcs	.L73
.L78:
	mov	r4, r6
	b	.L74
.L82:
	movs	r2, #1
	b	.L80
.L83:
	movs	r2, #2
	b	.L80
.L84:
	movs	r2, #3
	b	.L80
.L75:
	movs	r4, #1
	movs	r1, #0
	strb	r4, [r5, #69]
	movs	r0, #3
	str	r1, [r5, #52]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	iso15693_parser_parse_1_out_of_4, .-iso15693_parser_parse_1_out_of_4
	.section	.text.iso15693_parser_alloc,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_parser_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_alloc, %function
iso15693_parser_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	movs	r0, #80
	mov	r6, r1
	bl	malloc
	mov	r4, r0
	mov	r0, r6
	bl	bit_buffer_alloc
	mov	r3, r0
	str	r3, [r4, #64]
	movs	r1, #2
	mov	r0, r5
	bl	signal_reader_alloc
	movw	r2, #603
	str	r0, [r4, #4]
	movs	r1, #0
	bl	signal_reader_set_sample_rate
	ldr	r0, [r4, #4]
	movs	r1, #2
	bl	signal_reader_set_pull
	ldr	r0, [r4, #4]
	movs	r1, #0
	bl	signal_reader_set_polarity
	ldr	r0, [r4, #4]
	movs	r1, #1
	bl	signal_reader_set_trigger
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	iso15693_parser_alloc, .-iso15693_parser_alloc
	.section	.text.iso15693_parser_free,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_parser_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_free, %function
iso15693_parser_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #64]
	bl	bit_buffer_free
	ldr	r0, [r4, #4]
	bl	signal_reader_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso15693_parser_free, .-iso15693_parser_free
	.section	.text.iso15693_parser_reset,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_parser_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_reset, %function
iso15693_parser_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
	movs	r2, #32
	mov	r1, r5
	strh	r5, [r0], #8	@ movhi
	bl	memset
	strd	r5, r5, [r4, #40]
	strd	r5, r5, [r4, #48]
	ldr	r0, [r4, #64]
	strh	r5, [r4, #58]	@ movhi
	strb	r5, [r4, #56]
	strb	r5, [r4, #60]
	strb	r5, [r4, #68]
	bl	bit_buffer_reset
	strb	r5, [r4, #69]
	pop	{r3, r4, r5, pc}
	.size	iso15693_parser_reset, .-iso15693_parser_reset
	.section	.text.iso15693_parser_start,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_parser_start
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_start, %function
iso15693_parser_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
	strd	r1, r2, [r0, #72]
	mov	r1, r5
	movs	r2, #32
	strh	r5, [r0], #8	@ movhi
	bl	memset
	ldr	r0, [r4, #64]
	strh	r5, [r4, #58]	@ movhi
	strd	r5, r5, [r4, #40]
	strd	r5, r5, [r4, #48]
	strb	r5, [r4, #56]
	strb	r5, [r4, #60]
	strb	r5, [r4, #68]
	bl	bit_buffer_reset
	ldr	r0, [r4, #4]
	strb	r5, [r4, #69]
	mov	r2, r4
	ldr	r1, .L97
	pop	{r3, r4, r5, lr}
	b	signal_reader_start
.L98:
	.align	2
.L97:
	.word	signal_reader_callback
	.size	iso15693_parser_start, .-iso15693_parser_start
	.section	.text.iso15693_parser_stop,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_parser_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_stop, %function
iso15693_parser_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	b	signal_reader_stop
	.size	iso15693_parser_stop, .-iso15693_parser_stop
	.section	.rodata.iso15693_parser_run.str1.4,"aMS",%progbits,1
	.align	2
@ Furi log format
.LC0:
	.ascii	"Frame parse failed\000"
	.align	2
.LC1:
	.ascii	"Iso15693Parser\000"
	.section	.text.iso15693_parser_run,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_parser_run
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_run, %function
iso15693_parser_run:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r4, r0
	beq	.L115
	cbnz	r3, .L103
	ldrb	r0, [r0, #68]	@ zero_extendqisi2
	cbz	r0, .L103
	mov	ip, #1
	strb	ip, [r4, #69]
	pop	{r3, r4, r5, pc}
.L103:
	ldr	r0, [r4, #52]
	cbz	r0, .L114
	ldr	r5, .L116
.L104:
	ldrb	r1, [r4, #1]	@ zero_extendqisi2
	mov	r0, r4
	ldr	r2, [r5, r1, lsl #2]
	blx	r2
	cmp	r0, #0
	beq	.L104
	cmp	r0, #2
	beq	.L105
.L114:
	ldrb	r0, [r4, #69]	@ zero_extendqisi2
	pop	{r3, r4, r5, pc}
.L115:
	ldr	r0, [r0, #4]
	bl	signal_reader_stop
	mov	r0, r4
	movs	r5, #0
	mov	r1, r5
	movs	r2, #32
	strh	r5, [r0], #8	@ movhi
	bl	memset
	ldr	r0, [r4, #64]
	strh	r5, [r4, #58]	@ movhi
	strd	r5, r5, [r4, #40]
	strd	r5, r5, [r4, #48]
	strb	r5, [r4, #56]
	strb	r5, [r4, #60]
	strb	r5, [r4, #68]
	bl	bit_buffer_reset
	ldr	r0, [r4, #4]
	ldr	r1, .L116+4
	strb	r5, [r4, #69]
	mov	r2, r4
	bl	signal_reader_start
	ldrb	r0, [r4, #69]	@ zero_extendqisi2
	pop	{r3, r4, r5, pc}
.L105:
	ldr	r0, [r4, #4]
	bl	signal_reader_stop
	mov	r0, r4
	movs	r5, #0
	mov	r1, r5
	movs	r2, #32
	strh	r5, [r0], #8	@ movhi
	bl	memset
	ldr	r0, [r4, #64]
	strh	r5, [r4, #58]	@ movhi
	strd	r5, r5, [r4, #40]
	strd	r5, r5, [r4, #48]
	strb	r5, [r4, #56]
	strb	r5, [r4, #60]
	strb	r5, [r4, #68]
	bl	bit_buffer_reset
	ldr	r0, [r4, #4]
	ldr	r1, .L116+4
	strb	r5, [r4, #69]
	mov	r2, r4
	bl	signal_reader_start
	ldr	r2, .L116+8
	ldr	r1, .L116+12
	movs	r0, #5
	bl	furi_log_print_format
	b	.L114
.L117:
	.align	2
.L116:
	.word	iso15693_parser_state_handlers
	.word	signal_reader_callback
	.word	.LC0
	.word	.LC1
	.size	iso15693_parser_run, .-iso15693_parser_run
	.section	.text.iso15693_parser_get_data_size_bytes,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_parser_get_data_size_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_get_data_size_bytes, %function
iso15693_parser_get_data_size_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #64]
	b	bit_buffer_get_size_bytes
	.size	iso15693_parser_get_data_size_bytes, .-iso15693_parser_get_data_size_bytes
	.section	.text.iso15693_parser_get_data,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	iso15693_parser_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_parser_get_data, %function
iso15693_parser_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #64]
	mov	r5, r3
	bl	bit_buffer_write_bytes
	ldr	r0, [r4, #64]
	bl	bit_buffer_get_size
	str	r0, [r5]
	pop	{r3, r4, r5, pc}
	.size	iso15693_parser_get_data, .-iso15693_parser_get_data
	.section	.rodata.iso15693_parser_state_handlers,"a"
	.align	2
	.type	iso15693_parser_state_handlers, %object
	.size	iso15693_parser_state_handlers, 8
iso15693_parser_state_handlers:
	.word	iso15693_parser_parse_1_out_of_4
	.word	iso15693_parser_parse_1_out_of_256
