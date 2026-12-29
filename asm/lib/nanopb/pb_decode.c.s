@ Main firmware build of lib/nanopb/pb_decode.c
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
	.file	"pb_decode.c"
	.text
	.section	.rodata.pb_readbyte.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"end-of-stream\000"
.LC1:
	.ascii	"io error\000"
	.section	.text.pb_readbyte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_readbyte, %function
pb_readbyte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L2
	ldr	r3, [r0, #12]
	ldr	r2, .L11
.L10:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #12]
	movs	r0, #0
.L7:
	pop	{r4, pc}
.L2:
	ldr	r3, [r0]
	movs	r2, #1
	blx	r3
	cbnz	r0, .L5
	ldr	r3, [r4, #12]
	ldr	r2, .L11+4
	b	.L10
.L5:
	ldr	r3, [r4, #8]
	subs	r3, r3, #1
	str	r3, [r4, #8]
	b	.L7
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	.LC1
	.size	pb_readbyte, .-pb_readbyte
	.section	.rodata.pb_decode_varint32_eof.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"varint overflow\000"
	.section	.text.pb_decode_varint32_eof,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_varint32_eof, %function
pb_decode_varint32_eof:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	add	r1, sp, #7
	mov	r5, r0
	mov	r4, r2
	bl	pb_readbyte
	mov	r7, r0
	cbnz	r0, .L14
	ldr	r3, [r5, #8]
	cbz	r3, .L15
.L18:
	movs	r7, #0
.L16:
	mov	r0, r7
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L15:
	cmp	r4, #0
	beq	.L18
	movs	r3, #1
	strb	r3, [r4]
	b	.L18
.L14:
	ldrsb	r3, [sp, #7]
	ldrb	r4, [sp, #7]	@ zero_extendqisi2
	cmp	r3, #0
	bge	.L20
	and	r4, r4, #127
	mov	r8, #7
.L31:
	add	r1, sp, #7
	mov	r0, r5
	bl	pb_readbyte
	cmp	r0, #0
	beq	.L18
	cmp	r8, #31
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	bls	.L21
	cmp	r8, #62
	and	r2, r3, #127
	bhi	.L22
	cbz	r2, .L23
	cmp	r4, #0
	bge	.L52
	cmp	r3, #255
	bne	.L52
	add	r8, r8, #7
	b	.L31
.L22:
	cbz	r2, .L26
	cmp	r4, #0
	bge	.L52
	cmp	r3, #1
	bne	.L52
	cmp	r8, #63
	beq	.L20
.L52:
	ldr	r3, [r5, #12]
	ldr	r2, .L53
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r5, #12]
	b	.L18
.L26:
	cmp	r8, #63
	bne	.L52
.L23:
	lsls	r3, r3, #24
	add	r8, r8, #7
	bmi	.L31
.L20:
	str	r4, [r6]
	b	.L16
.L21:
	cmp	r8, #28
	bne	.L28
	tst	r3, #112
	beq	.L29
	and	r2, r3, #120
	cmp	r2, #120
	bne	.L52
.L29:
	orr	r4, r4, r3, lsl #28
	b	.L23
.L28:
	and	r2, r3, #127
	lsl	r2, r2, r8
	orrs	r4, r4, r2
	b	.L23
.L54:
	.align	2
.L53:
	.word	.LC2
	.size	pb_decode_varint32_eof, .-pb_decode_varint32_eof
	.section	.text.buf_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buf_read, %function
buf_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	mov	r0, r1
	ldr	r1, [r3, #4]
	push	{r4, lr}
	adds	r4, r1, r2
	str	r4, [r3, #4]
	cbz	r0, .L56
	bl	memcpy
.L56:
	movs	r0, #1
	pop	{r4, pc}
	.size	buf_read, .-buf_read
	.section	.rodata.allocate_field.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"invalid size\000"
.LC4:
	.ascii	"size too large\000"
.LC5:
	.ascii	"realloc failed\000"
	.section	.text.allocate_field,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	allocate_field, %function
allocate_field:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r1]
	cbnz	r2, .L61
	ldr	r3, [r4, #12]
	ldr	r2, .L78
.L77:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #12]
	movs	r0, #0
.L68:
	pop	{r4, r5, r6, pc}
.L61:
	orr	r1, r2, r3
	cmp	r1, #65536
	bcc	.L64
	umull	r6, r1, r3, r2
	cbz	r1, .L64
	ldr	r3, [r4, #12]
	ldr	r2, .L78+4
	b	.L77
.L64:
	mul	r1, r3, r2
	bl	realloc
	cbnz	r0, .L69
	ldr	r3, [r4, #12]
	ldr	r2, .L78+8
	b	.L77
.L69:
	str	r0, [r5]
	movs	r0, #1
	b	.L68
.L79:
	.align	2
.L78:
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	allocate_field, .-allocate_field
	.section	.text.initialize_pointer_field,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	initialize_pointer_field, %function
initialize_pointer_field:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r1, #22]	@ zero_extendqisi2
	and	r3, r3, #14
	cmp	r3, #6
	bne	.L81
	movs	r3, #0
	str	r3, [r0]
	bx	lr
.L81:
	cmp	r3, #8
	bne	.L80
	ldrh	r2, [r1, #18]
	movs	r1, #0
	b	memset
.L80:
	bx	lr
	.size	initialize_pointer_field, .-initialize_pointer_field
	.section	.text.pb_read,"ax",%progbits
	.align	1
	.global	pb_read
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_read, %function
pb_read:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	mov	r5, r2
	cmp	r2, #0
	beq	.L84
	cbnz	r1, .L85
	ldr	r2, [r0]
	ldr	r3, .L107
	cmp	r2, r3
	beq	.L85
.L86:
	cmp	r5, #16
	bhi	.L88
	mov	r2, r5
	mov	r1, sp
	mov	r0, r4
	bl	pb_read
.L89:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L88:
	movs	r2, #16
	mov	r1, sp
	mov	r0, r4
	bl	pb_read
	cmp	r0, #0
	beq	.L89
	subs	r5, r5, #16
	b	.L86
.L85:
	ldr	r3, [r4, #8]
	cmp	r3, r5
	bcs	.L90
	ldr	r3, [r4, #12]
	ldr	r2, .L107+4
.L105:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #12]
	movs	r0, #0
	b	.L89
.L90:
	ldr	r3, [r4]
	mov	r2, r5
	mov	r0, r4
	blx	r3
	cbnz	r0, .L93
	ldr	r3, [r4, #12]
	ldr	r2, .L107+8
	b	.L105
.L93:
	ldr	r3, [r4, #8]
	cmp	r3, r5
	ite	cc
	movcc	r3, #0
	subcs	r3, r3, r5
	str	r3, [r4, #8]
.L84:
	movs	r0, #1
	b	.L89
.L108:
	.align	2
.L107:
	.word	buf_read
	.word	.LC0
	.word	.LC1
	.size	pb_read, .-pb_read
	.section	.text.pb_istream_from_buffer,"ax",%progbits
	.align	1
	.global	pb_istream_from_buffer
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_istream_from_buffer, %function
pb_istream_from_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L110
	str	r2, [r0, #8]
	movs	r2, #0
	strd	r4, r1, [r0]
	str	r2, [r0, #12]
	pop	{r4, pc}
.L111:
	.align	2
.L110:
	.word	buf_read
	.size	pb_istream_from_buffer, .-pb_istream_from_buffer
	.section	.text.pb_decode_varint32,"ax",%progbits
	.align	1
	.global	pb_decode_varint32
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_varint32, %function
pb_decode_varint32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	pb_decode_varint32_eof
	.size	pb_decode_varint32, .-pb_decode_varint32
	.section	.text.pb_decode_varint,"ax",%progbits
	.align	1
	.global	pb_decode_varint
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_varint, %function
pb_decode_varint:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	movs	r6, #0
	mov	r7, r0
	mov	r8, r1
	mov	r5, r6
	mov	r4, r6
.L120:
	add	r1, sp, #7
	mov	r0, r7
	bl	pb_readbyte
	cbz	r0, .L114
	cmp	r4, #63
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	bne	.L115
	cmp	r1, #1
	bls	.L116
	ldr	r3, [r7, #12]
	ldr	r2, .L126
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r7, #12]
.L114:
	movs	r0, #0
.L118:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L116:
	orr	r5, r5, r1, lsl #31
.L119:
	strd	r6, r5, [r8]
	b	.L118
.L115:
	and	r2, r1, #127
	sub	r3, r4, #32
	rsb	ip, r4, #32
	lsl	r3, r2, r3
	lsr	ip, r2, ip
	orr	r3, r3, ip
	lsls	r2, r2, r4
	orrs	r5, r5, r3
	lsls	r3, r1, #24
	orr	r6, r6, r2
	add	r4, r4, #7
	bmi	.L120
	b	.L119
.L127:
	.align	2
.L126:
	.word	.LC2
	.size	pb_decode_varint, .-pb_decode_varint
	.section	.text.pb_decode_tag,"ax",%progbits
	.align	1
	.global	pb_decode_tag
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_tag, %function
pb_decode_tag:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r2
	mov	r2, r3
	movs	r3, #0
	strb	r3, [r2]
	mov	r4, r1
	strb	r3, [r1]
	str	r3, [r5]
	add	r1, sp, #4
	bl	pb_decode_varint32_eof
	cbz	r0, .L129
	ldr	r3, [sp, #4]
	lsrs	r2, r3, #3
	and	r3, r3, #7
	str	r2, [r5]
	strb	r3, [r4]
.L129:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	pb_decode_tag, .-pb_decode_tag
	.section	.rodata.pb_skip_field.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"invalid wire_type\000"
	.section	.text.pb_skip_field,"ax",%progbits
	.align	1
	.global	pb_skip_field
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_skip_field, %function
pb_skip_field:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cmp	r1, #5
	bhi	.L134
	tbb	[pc, r1]
.L136:
	.byte	(.L139-.L136)/2
	.byte	(.L138-.L136)/2
	.byte	(.L137-.L136)/2
	.byte	(.L134-.L136)/2
	.byte	(.L134-.L136)/2
	.byte	(.L135-.L136)/2
	.p2align 1
.L139:
	movs	r2, #1
	add	r1, sp, #4
	mov	r0, r4
	bl	pb_read
	cbz	r0, .L141
	ldrsb	r3, [sp, #4]
	cmp	r3, #0
	blt	.L139
.L141:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L138:
	movs	r2, #8
.L153:
	movs	r1, #0
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	pb_read
.L137:
	add	r1, sp, #4
	bl	pb_decode_varint32
	cmp	r0, #0
	beq	.L141
	ldr	r2, [sp, #4]
	b	.L153
.L135:
	movs	r2, #4
	b	.L153
.L134:
	ldr	r3, [r0, #12]
	ldr	r2, .L154
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r0, #12]
	movs	r0, #0
	b	.L141
.L155:
	.align	2
.L154:
	.word	.LC6
	.size	pb_skip_field, .-pb_skip_field
	.section	.rodata.pb_make_string_substream.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"parent stream too short\000"
	.section	.text.pb_make_string_substream,"ax",%progbits
	.align	1
	.global	pb_make_string_substream
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_make_string_substream, %function
pb_make_string_substream:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r1
	add	r1, sp, #4
	mov	r4, r0
	bl	pb_decode_varint32
	mov	r6, r0
	cbz	r0, .L157
	ldm	r4, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	ldr	r1, [sp, #4]
	cmp	r2, r1
	bcs	.L158
	ldr	r3, [r4, #12]
	ldr	r2, .L165
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #12]
.L157:
	movs	r6, #0
.L160:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L158:
	str	r1, [r5, #8]
	ldr	r3, [r4, #8]
	subs	r3, r3, r1
	str	r3, [r4, #8]
	b	.L160
.L166:
	.align	2
.L165:
	.word	.LC7
	.size	pb_make_string_substream, .-pb_make_string_substream
	.section	.text.pb_close_string_substream,"ax",%progbits
	.align	1
	.global	pb_close_string_substream
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_close_string_substream, %function
pb_close_string_substream:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r1, #8]
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	cbnz	r2, .L168
.L170:
	ldr	r3, [r4, #4]
	str	r3, [r5, #4]
	ldr	r3, [r4, #12]
	str	r3, [r5, #12]
	movs	r0, #1
.L169:
	pop	{r3, r4, r5, pc}
.L168:
	movs	r1, #0
	mov	r0, r4
	bl	pb_read
	cmp	r0, #0
	bne	.L170
	b	.L169
	.size	pb_close_string_substream, .-pb_close_string_substream
	.section	.text.pb_release,"ax",%progbits
	.align	1
	.global	pb_release
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_release, %function
pb_release:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	mov	r2, r1
	sub	sp, sp, #44
	cbz	r1, .L171
	mov	r1, r0
	mov	r0, sp
	bl	pb_field_iter_begin
.L182:
	cbz	r0, .L171
	mov	r0, sp
	bl	pb_release_single_field
	mov	r0, sp
	bl	pb_field_iter_next
	b	.L182
.L171:
	add	sp, sp, #44
	@ sp needed
	ldr	pc, [sp], #4
	.size	pb_release, .-pb_release
	.section	.text.pb_release_single_field,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_release_single_field, %function
pb_release_single_field:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldrb	r5, [r0, #22]	@ zero_extendqisi2
	and	r7, r5, #48
	cmp	r7, #48
	sub	sp, sp, #40
	mov	r4, r0
	bne	.L184
	ldr	r3, [r0, #32]
	ldrh	r2, [r3]
	ldrh	r3, [r0, #16]
	cmp	r2, r3
	bne	.L183
.L184:
	and	r3, r5, #15
	cmp	r3, #10
	and	r8, r5, #192
	bne	.L186
	ldr	r3, [r4, #28]
	ldr	r6, [r3]
.L187:
	cbnz	r6, .L189
.L192:
	cmp	r8, #128
	bne	.L183
.L190:
	and	r5, r5, #62
	cmp	r5, #38
	beq	.L200
.L207:
	cmp	r7, #32
	bne	.L201
	ldr	r3, [r4, #32]
	movs	r2, #0
	strh	r2, [r3]	@ movhi
.L201:
	ldr	r3, [r4, #24]
	ldr	r0, [r3]
	bl	free
	ldr	r3, [r4, #24]
	movs	r2, #0
	str	r2, [r3]
	b	.L183
.L189:
	mov	r1, r6
	mov	r0, sp
	bl	pb_field_iter_begin_extension
	cbz	r0, .L188
	mov	r0, sp
	bl	pb_release_single_field
.L188:
	ldr	r6, [r6, #8]
	b	.L187
.L186:
	and	r3, r5, #14
	cmp	r3, #8
	bne	.L192
	cmp	r8, #64
	beq	.L183
	cmp	r8, #128
	ldr	r3, [r4, #24]
	bne	.L193
	ldr	r3, [r3]
	str	r3, [r4, #28]
	cmp	r7, #32
	bne	.L194
	ldr	r2, [r4, #32]
	ldrh	r6, [r2]
	cmp	r3, #0
	beq	.L190
.L198:
	cmp	r6, #0
	beq	.L192
	ldr	r1, [r4, #28]
	ldr	r0, [r4, #36]
	bl	pb_release
	ldr	r3, [r4, #28]
	ldrh	r2, [r4, #18]
	subs	r6, r6, #1
	add	r3, r3, r2
	str	r3, [r4, #28]
	uxth	r6, r6
	b	.L198
.L193:
	cmp	r7, #32
	str	r3, [r4, #28]
	beq	.L196
	cbz	r3, .L183
.L199:
	movs	r6, #1
	b	.L198
.L196:
	ldr	r2, [r4, #32]
	cmp	r5, #63
	ldrh	r6, [r2]
	bhi	.L197
	ldrh	r2, [r4, #20]
	cbz	r3, .L183
	cmp	r6, r2
	it	cs
	movcs	r6, r2
	b	.L198
.L194:
	cmp	r3, #0
	bne	.L199
	and	r5, r5, #62
	cmp	r5, #38
	bne	.L201
.L200:
	ldr	r3, [r4, #24]
	ldr	r5, [r3]
	ldr	r3, [r4, #32]
	ldrh	r6, [r3]
	mov	r8, #0
	add	r6, r5, r6, lsl #2
.L202:
	cmp	r5, r6
	beq	.L207
	ldr	r0, [r5]
	bl	free
	str	r8, [r5], #4
	b	.L202
.L197:
	cmp	r3, #0
	bne	.L198
.L183:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	pb_release_single_field, .-pb_release_single_field
	.section	.text.pb_decode_bool,"ax",%progbits
	.align	1
	.global	pb_decode_bool
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_bool, %function
pb_decode_bool:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r1
	add	r1, sp, #4
	bl	pb_decode_varint32
	cbz	r0, .L230
	ldr	r3, [sp, #4]
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	strb	r3, [r4]
.L230:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	pb_decode_bool, .-pb_decode_bool
	.section	.text.pb_decode_svarint,"ax",%progbits
	.align	1
	.global	pb_decode_svarint
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_svarint, %function
pb_decode_svarint:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r1
	mov	r1, sp
	bl	pb_decode_varint
	cbz	r0, .L235
	ldrd	r1, r3, [sp]
	lsrs	r2, r1, #1
	orr	r2, r2, r3, lsl #31
	lsls	r1, r1, #31
	lsr	r3, r3, #1
	itt	mi
	mvnmi	r2, r2
	mvnmi	r3, r3
	strd	r2, r3, [r4]
.L235:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	pb_decode_svarint, .-pb_decode_svarint
	.section	.text.pb_decode_fixed32,"ax",%progbits
	.align	1
	.global	pb_decode_fixed32
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_fixed32, %function
pb_decode_fixed32:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r2, #4
	mov	r4, r1
	add	r1, sp, r2
	bl	pb_read
	cbz	r0, .L242
	ldr	r3, [sp, #4]
	str	r3, [r4]
.L242:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	pb_decode_fixed32, .-pb_decode_fixed32
	.section	.text.pb_decode_fixed64,"ax",%progbits
	.align	1
	.global	pb_decode_fixed64
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_fixed64, %function
pb_decode_fixed64:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r2, #8
	mov	r4, r1
	mov	r1, sp
	bl	pb_read
	cbz	r0, .L247
	ldrd	r2, [sp]
	strd	r2, [r4]
.L247:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	pb_decode_fixed64, .-pb_decode_fixed64
	.section	.rodata.decode_basic_field.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"wrong wire type\000"
.LC9:
	.ascii	"invalid data_size\000"
.LC10:
	.ascii	"integer too large\000"
.LC11:
	.ascii	"bytes overflow\000"
.LC12:
	.ascii	"string overflow\000"
.LC13:
	.ascii	"invalid field descriptor\000"
.LC14:
	.ascii	"incorrect fixed length bytes size\000"
.LC15:
	.ascii	"invalid field type\000"
	.section	.text.decode_basic_field,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	decode_basic_field, %function
decode_basic_field:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrb	r3, [r2, #22]	@ zero_extendqisi2
	and	r3, r3, #15
	sub	sp, sp, #28
	mov	r4, r0
	mov	r5, r2
	cmp	r3, #11
	bhi	.L252
	tbh	[pc, r3, lsl #1]
.L254:
	.2byte	(.L261-.L254)/2
	.2byte	(.L260-.L254)/2
	.2byte	(.L260-.L254)/2
	.2byte	(.L260-.L254)/2
	.2byte	(.L259-.L254)/2
	.2byte	(.L258-.L254)/2
	.2byte	(.L257-.L254)/2
	.2byte	(.L256-.L254)/2
	.2byte	(.L255-.L254)/2
	.2byte	(.L255-.L254)/2
	.2byte	(.L252-.L254)/2
	.2byte	(.L253-.L254)/2
	.p2align 1
.L261:
	subs	r1, r1, #1
	uxtb	r1, r1
	cmp	r1, #253
	bhi	.L262
.L408:
	ldr	r3, [r4, #12]
	ldr	r2, .L424
.L418:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #12]
	b	.L339
.L262:
	ldr	r1, [r5, #28]
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	pb_decode_bool
.L260:
	subs	r1, r1, #1
	uxtb	r1, r1
	cmp	r1, #253
	bls	.L408
	cmp	r3, #2
	bne	.L268
	add	r1, sp, #8
	bl	pb_decode_varint
	mov	r6, r0
	cmp	r0, #0
	beq	.L339
	ldrh	r3, [r5, #18]
	cmp	r3, #8
	bne	.L270
	ldrd	r0, [sp, #8]
	ldr	r3, [r5, #28]
	strd	r0, [r3]
.L267:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L270:
	cmp	r3, #4
	bne	.L272
	ldr	r2, [r5, #28]
	ldr	r3, [sp, #8]
	str	r3, [r2]
.L411:
	ldrd	r0, r1, [sp, #8]
	movs	r2, #0
	cmp	r1, r2
	it	eq
	cmpeq	r0, r3
	beq	.L267
.L422:
	ldr	r3, [r4, #12]
	ldr	r2, .L424+4
	b	.L418
.L272:
	cmp	r3, #2
	bne	.L274
	ldr	r3, [sp, #8]
	ldr	r2, [r5, #28]
	strh	r3, [r2]	@ movhi
	uxth	r3, r3
	b	.L411
.L274:
	cmp	r3, #1
	bne	.L275
	ldr	r3, [sp, #8]
	ldr	r2, [r5, #28]
	strb	r3, [r2]
	and	r3, r3, #255
	b	.L411
.L275:
	ldr	r3, [r4, #12]
	ldr	r2, .L424+8
	b	.L418
.L268:
	cmp	r3, #3
	bne	.L279
	add	r1, sp, #8
	bl	pb_decode_svarint
	cbnz	r0, .L280
.L339:
	movs	r6, #0
	b	.L267
.L279:
	mov	r1, sp
	bl	pb_decode_varint
	cmp	r0, #0
	beq	.L339
	ldrd	r3, r2, [sp]
	ldrh	r1, [r5, #18]
	cmp	r1, #8
	it	ne
	asrne	r2, r3, #31
	strd	r3, r2, [sp, #8]
.L280:
	ldrh	r3, [r5, #18]
	cmp	r3, #8
	bne	.L284
	ldrd	r0, [sp, #8]
	ldr	r3, [r5, #28]
	strd	r0, [r3]
.L285:
	movs	r6, #1
	b	.L267
.L284:
	cmp	r3, #4
	bne	.L286
	ldr	r2, [r5, #28]
	ldr	r3, [sp, #8]
	str	r3, [r2]
.L414:
	ldrd	r0, r1, [sp, #8]
	asrs	r2, r3, #31
	cmp	r1, r2
	it	eq
	cmpeq	r0, r3
	bne	.L422
	b	.L285
.L286:
	cmp	r3, #2
	bne	.L288
	ldr	r2, [r5, #28]
	ldrsh	r3, [sp, #8]
	strh	r3, [r2]	@ movhi
	b	.L414
.L288:
	cmp	r3, #1
	bne	.L275
	ldr	r2, [r5, #28]
	ldrsb	r3, [sp, #8]
	strb	r3, [r2]
	b	.L414
.L259:
	cmp	r1, #5
	beq	.L293
	cmp	r1, #255
	bne	.L408
.L293:
	ldr	r1, [r5, #28]
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	pb_decode_fixed32
.L258:
	cmp	r1, #1
	beq	.L295
	cmp	r1, #255
	bne	.L408
.L295:
	ldr	r1, [r5, #28]
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	pb_decode_fixed64
.L257:
	cmp	r1, #2
	bne	.L408
	add	r1, sp, #8
	bl	pb_decode_varint32
	cmp	r0, #0
	beq	.L339
	ldr	r6, [sp, #8]
	cmp	r6, #65536
	bcc	.L301
.L421:
	ldr	r3, [r4, #12]
	ldr	r2, .L424+12
	b	.L418
.L301:
	ldrb	r3, [r5, #22]	@ zero_extendqisi2
	and	r3, r3, #192
	cmp	r3, #128
	add	r2, r6, #2
	bne	.L304
	ldr	r3, [r4, #8]
	cmp	r6, r3
	bls	.L305
.L423:
	ldr	r3, [r4, #12]
	ldr	r2, .L424+16
	b	.L418
.L305:
	ldr	r1, [r5, #28]
	movs	r3, #1
	mov	r0, r4
	bl	allocate_field
	cmp	r0, #0
	beq	.L339
	ldr	r3, [r5, #28]
	ldr	r1, [r3]
.L308:
	strh	r6, [r1], #2	@ movhi
	mov	r2, r6
.L420:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	pb_read
.L304:
	ldrh	r3, [r5, #18]
	cmp	r2, r3
	bhi	.L421
	ldr	r1, [r5, #28]
	b	.L308
.L256:
	cmp	r1, #2
	bne	.L408
	add	r1, sp, #8
	ldr	r7, [r5, #28]
	bl	pb_decode_varint32
	cmp	r0, #0
	beq	.L339
	ldr	r6, [sp, #8]
	adds	r3, r6, #1
	bne	.L315
	ldr	r3, [r4, #12]
	ldr	r2, .L424+20
	b	.L418
.L315:
	ldrb	r3, [r5, #22]	@ zero_extendqisi2
	and	r3, r3, #192
	cmp	r3, #128
	add	r2, r6, #1
	bne	.L318
	ldr	r3, [r4, #8]
	cmp	r6, r3
	bhi	.L423
	ldr	r1, [r5, #28]
	movs	r3, #1
	mov	r0, r4
	bl	allocate_field
	cmp	r0, #0
	beq	.L339
	ldr	r3, [r5, #28]
	ldr	r7, [r3]
.L322:
	movs	r3, #0
	strb	r3, [r7, r6]
	mov	r2, r6
	mov	r1, r7
	b	.L420
.L318:
	ldrh	r3, [r5, #18]
	cmp	r2, r3
	bls	.L322
	ldr	r3, [r4, #12]
	ldr	r2, .L424+24
	b	.L418
.L255:
	cmp	r1, #2
	bne	.L408
	add	r1, sp, #8
	bl	pb_make_string_substream
	cmp	r0, #0
	beq	.L339
	ldr	r3, [r5, #36]
	cbnz	r3, .L328
	ldr	r3, [r4, #12]
	ldr	r2, .L424+28
	b	.L418
.L328:
	ldrb	r3, [r5, #22]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #9
	beq	.L331
.L334:
	ldrb	r3, [r5, #22]	@ zero_extendqisi2
	cmp	r3, #63
	bls	.L332
	movs	r3, #0
.L333:
	ldr	r2, [r5, #28]
	ldr	r1, [r5, #36]
	add	r0, sp, #8
	bl	pb_decode_inner
	mov	r6, r0
	b	.L335
.L331:
	ldr	r2, [r5, #32]
	cmp	r2, #0
	beq	.L334
	ldr	r3, [r2, #-8]
	cmp	r3, #0
	beq	.L334
	subs	r2, r2, #4
	mov	r1, r5
	add	r0, sp, #8
	blx	r3
	ldr	r3, [sp, #16]
	mov	r6, r0
	cbz	r3, .L335
	cmp	r0, #0
	bne	.L334
.L335:
	add	r1, sp, #8
	mov	r0, r4
	bl	pb_close_string_substream
	cmp	r0, #0
	bne	.L267
	b	.L339
.L332:
	and	r3, r3, #48
	subs	r3, r3, #32
	it	ne
	movne	r3, #1
	b	.L333
.L425:
	.align	2
.L424:
	.word	.LC8
	.word	.LC10
	.word	.LC9
	.word	.LC11
	.word	.LC0
	.word	.LC4
	.word	.LC12
	.word	.LC13
.L253:
	cmp	r1, #2
	bne	.L408
	add	r1, sp, #8
	bl	pb_decode_varint32
	mov	r6, r0
	cmp	r0, #0
	beq	.L339
	ldr	r1, [sp, #8]
	cmp	r1, #65536
	bcs	.L421
	ldrh	r2, [r5, #18]
	cbnz	r1, .L343
	ldr	r0, [r5, #28]
	bl	memset
	b	.L267
.L343:
	cmp	r2, r1
	beq	.L344
	ldr	r3, [r4, #12]
	ldr	r2, .L426
	b	.L418
.L344:
	ldr	r1, [r5, #28]
	b	.L420
.L252:
	ldr	r3, [r0, #12]
	ldr	r2, .L426+4
	b	.L418
.L427:
	.align	2
.L426:
	.word	.LC14
	.word	.LC15
	.size	decode_basic_field, .-decode_basic_field
	.section	.rodata.decode_field.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"invalid union tag\000"
.LC17:
	.ascii	"array overflow\000"
.LC18:
	.ascii	"failed to set defaults\000"
.LC19:
	.ascii	"too many array entries\000"
.LC20:
	.ascii	"callback failed\000"
	.section	.text.decode_field,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	decode_field, %function
decode_field:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrb	r3, [r2, #22]	@ zero_extendqisi2
	and	r3, r3, #48
	cmp	r3, #48
	sub	sp, sp, #60
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	bne	.L429
	mov	ip, r2
	ldmia	ip!, {r0, r1, r2, r3}
	add	r7, sp, #16
	stmia	r7!, {r0, r1, r2, r3}
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r7!, {r0, r1, r2, r3}
	ldm	ip, {r0, r1}
	stm	r7, {r0, r1}
	ldr	r3, [r4, #32]
	ldrh	r1, [r3]
	ldrh	r3, [r4, #16]
	cbz	r1, .L429
	cmp	r1, r3
	beq	.L429
	add	r0, sp, #16
	bl	pb_field_iter_find
	cbnz	r0, .L432
	ldr	r3, [r5, #12]
	ldr	r2, .L574
.L568:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
.L572:
	str	r3, [r5, #12]
	b	.L434
.L432:
	add	r0, sp, #16
	bl	pb_release_single_field
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	and	r3, r3, #192
	cmp	r3, #128
	itttt	eq
	ldreq	r2, [r4, #24]
	moveq	r3, #0
	streq	r3, [r2]
	streq	r3, [r4, #28]
.L429:
	ldrb	r2, [r4, #22]	@ zero_extendqisi2
	and	r1, r2, #192
	cmp	r1, #64
	beq	.L435
	cmp	r1, #128
	beq	.L436
	cbnz	r1, .L437
	and	r3, r2, #48
	cmp	r3, #32
	beq	.L438
	bhi	.L439
	cmp	r3, #0
	beq	.L570
	cmp	r3, #16
	beq	.L441
.L437:
	ldr	r3, [r5, #12]
	ldr	r2, .L574+4
	b	.L568
.L439:
	cmp	r3, #48
	bne	.L437
	and	r2, r2, #14
	cmp	r2, #8
	ldrh	r3, [r4, #16]
	ldr	r0, [r4, #32]
	bne	.L458
	ldrh	r2, [r0]
	cmp	r2, r3
	beq	.L458
	ldrh	r2, [r4, #18]
	ldr	r0, [r4, #28]
	bl	memset
	ldr	r1, [r4, #36]
	ldr	r3, [r1, #8]
	cbnz	r3, .L460
	ldr	r3, [r1, #12]
	cbnz	r3, .L460
	ldr	r3, [r1, #4]
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L458
.L460:
	ldr	r2, [r4, #28]
	add	r0, sp, #16
	bl	pb_field_iter_begin
	cmp	r0, #0
	beq	.L458
	add	r0, sp, #16
	bl	pb_message_set_to_defaults
	cmp	r0, #0
	bne	.L458
	ldr	r3, [r5, #12]
	ldr	r2, .L574+8
	b	.L568
.L441:
	ldr	r3, [r4, #32]
	cbz	r3, .L570
	movs	r2, #1
	strb	r2, [r3]
.L570:
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	decode_basic_field
.L438:
	ldr	r7, [r4, #32]
	ldrh	r0, [r4, #18]
	ldrh	r1, [r7]
	ldr	r3, [r4, #24]
	cmp	r6, #2
	mla	r3, r1, r0, r3
	str	r3, [r4, #28]
	bne	.L445
	and	r2, r2, #15
	cmp	r2, #5
	bhi	.L445
	add	r1, sp, #16
	mov	r0, r5
	bl	pb_make_string_substream
	mov	r6, r0
	cbnz	r0, .L446
.L434:
	movs	r6, #0
	b	.L454
.L449:
	mov	r2, r4
	movs	r1, #255
	add	r0, sp, #16
	bl	decode_basic_field
	cbz	r0, .L508
	ldrh	r3, [r7]
	adds	r3, r3, #1
	strh	r3, [r7]	@ movhi
	ldrh	r2, [r4, #18]
	ldr	r3, [r4, #28]
	add	r3, r3, r2
	str	r3, [r4, #28]
.L446:
	ldr	r3, [sp, #24]
	cbz	r3, .L448
	ldrh	r2, [r7]
	ldrh	r3, [r4, #20]
	cmp	r2, r3
	bcc	.L449
.L448:
	ldr	r3, [sp, #24]
	cmp	r3, #0
	beq	.L480
.L573:
	ldr	r3, [r5, #12]
	ldr	r2, .L574+12
	b	.L568
.L508:
	mov	r6, r0
	b	.L448
.L445:
	adds	r3, r1, #1
	strh	r3, [r7]	@ movhi
	ldrh	r3, [r4, #20]
	cmp	r3, r1
	bls	.L573
	b	.L570
.L458:
	ldr	r3, [r4, #32]
	ldrh	r2, [r4, #16]
	strh	r2, [r3]	@ movhi
	b	.L570
.L436:
	and	r3, r2, #48
	cmp	r3, #32
	beq	.L464
	bls	.L465
	cmp	r3, #48
	bne	.L437
.L465:
	and	r2, r2, #14
	cmp	r2, #8
	bne	.L467
	ldr	r3, [r4, #24]
	ldr	r3, [r3]
	cbz	r3, .L467
	mov	r0, r4
	bl	pb_release_single_field
.L467:
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	and	r2, r3, #48
	cmp	r2, #48
	ittt	eq
	ldreq	r2, [r4, #32]
	ldrheq	r1, [r4, #16]
	strheq	r1, [r2]	@ movhi
	and	r3, r3, #14
	cmp	r3, #6
	ldr	r1, [r4, #24]
	bne	.L469
	str	r1, [r4, #28]
	b	.L570
.L469:
	ldrh	r2, [r4, #18]
	movs	r3, #1
	mov	r0, r5
	bl	allocate_field
	cmp	r0, #0
	beq	.L434
	ldr	r3, [r4, #24]
	ldr	r0, [r3]
	str	r0, [r4, #28]
.L571:
	mov	r1, r4
	bl	initialize_pointer_field
	b	.L570
.L464:
	ldr	r8, [r4, #32]
	cmp	r6, #2
	ldrh	r7, [r8]
	bne	.L471
	and	r2, r2, #15
	cmp	r2, #5
	bhi	.L471
	add	r1, sp, #16
	mov	r0, r5
	bl	pb_make_string_substream
	mov	r6, r0
	cmp	r0, #0
	beq	.L434
	movw	r9, #65535
.L473:
	ldr	r3, [sp, #24]
	cbz	r3, .L480
	ldrh	r1, [r8]
	cmp	r1, r9
	bne	.L475
	ldr	r3, .L574+16
	str	r3, [r5, #12]
.L476:
	movs	r6, #0
.L480:
	add	r1, sp, #16
	mov	r0, r5
	bl	pb_close_string_substream
	cmp	r0, #0
	beq	.L434
.L454:
	mov	r0, r6
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L475:
	adds	r1, r1, #1
	uxth	r1, r1
	cmp	r1, r7
	ldrh	r2, [r4, #18]
	bls	.L477
	sub	r1, r9, r7
	subs	r3, r3, #1
	udiv	r3, r3, r2
	adds	r3, r3, #1
	cmp	r3, r1
	ite	cc
	addcc	r7, r7, r3
	addcs	r7, r7, #1
	ldr	r1, [r4, #24]
	mov	r3, r7
	add	r0, sp, #16
	bl	allocate_field
	cmp	r0, #0
	beq	.L476
.L477:
	ldr	r1, [r4, #24]
	ldrh	r2, [r8]
	ldr	r0, [r1]
	ldrh	r3, [r4, #18]
	mla	r0, r2, r3, r0
	str	r0, [r4, #28]
	cmp	r0, #0
	beq	.L476
	mov	r1, r4
	bl	initialize_pointer_field
	mov	r2, r4
	movs	r1, #255
	add	r0, sp, #16
	bl	decode_basic_field
	cmp	r0, #0
	beq	.L476
	ldrh	r3, [r8]
	adds	r3, r3, #1
	strh	r3, [r8]	@ movhi
	b	.L473
.L471:
	movw	r3, #65535
	cmp	r7, r3
	bne	.L483
	ldr	r3, [r5, #12]
	ldr	r2, .L574+16
	b	.L568
.L575:
	.align	2
.L574:
	.word	.LC16
	.word	.LC15
	.word	.LC18
	.word	.LC17
	.word	.LC19
.L483:
	adds	r7, r7, #1
	ldrh	r2, [r4, #18]
	ldr	r1, [r4, #24]
	uxth	r3, r7
	mov	r0, r5
	bl	allocate_field
	cmp	r0, #0
	beq	.L434
	ldr	r1, [r4, #24]
	ldrh	r3, [r8]
	ldr	r0, [r1]
	ldrh	r2, [r4, #18]
	mla	r0, r3, r2, r0
	adds	r3, r3, #1
	str	r0, [r4, #28]
	strh	r3, [r8]	@ movhi
	b	.L571
.L435:
	ldr	r3, [r4]
	ldr	r3, [r3, #12]
	cbnz	r3, .L487
	mov	r1, r6
	mov	r0, r5
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	pb_skip_field
.L487:
	cmp	r6, #2
	bne	.L488
	add	r1, sp, #16
	mov	r0, r5
	bl	pb_make_string_substream
	cmp	r0, #0
	beq	.L434
.L494:
	ldr	r3, [r4]
	ldr	r6, [sp, #24]
	ldr	r3, [r3, #12]
	mov	r2, r4
	movs	r1, #0
	add	r0, sp, #16
	blx	r3
	cbnz	r0, .L490
	ldr	r3, [r5, #12]
	cmp	r3, #0
	bne	.L572
	ldr	r3, [sp, #28]
	ldr	r2, .L576
	b	.L568
.L490:
	ldr	r3, [sp, #24]
	cbz	r3, .L493
	cmp	r6, r3
	bhi	.L494
.L493:
	add	r1, sp, #16
	mov	r0, r5
	bl	pb_close_string_substream
.L569:
	mov	r6, r0
	b	.L454
.L488:
	cmp	r6, #1
	beq	.L495
	cmp	r6, #5
	beq	.L496
	cbnz	r6, .L497
	add	r7, sp, #4
.L501:
	adds	r6, r6, #1
	cmp	r6, #11
	bne	.L498
	ldr	r3, [r5, #12]
	ldr	r2, .L576+4
	b	.L568
.L498:
	movs	r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	pb_read
	cmp	r0, #0
	beq	.L434
	ldrsb	r3, [r7], #1
	cmp	r3, #0
	blt	.L501
.L502:
	ldr	r3, .L576+8
	str	r3, [sp, #16]
	add	r3, sp, #4
	strd	r3, r6, [sp, #20]
	ldr	r3, [r4]
	movs	r1, #0
	ldr	r3, [r3, #12]
	str	r1, [sp, #28]
	mov	r2, r4
	add	r0, sp, #16
	blx	r3
	b	.L569
.L495:
	movs	r2, #8
	add	r1, sp, #4
	mov	r0, r5
	bl	pb_read
	movs	r6, #8
.L503:
	cmp	r0, #0
	bne	.L502
	b	.L434
.L496:
	movs	r2, #4
	add	r1, sp, r2
	mov	r0, r5
	bl	pb_read
	movs	r6, #4
	b	.L503
.L497:
	ldr	r3, [r5, #12]
	ldr	r2, .L576+12
	b	.L568
.L577:
	.align	2
.L576:
	.word	.LC20
	.word	.LC2
	.word	buf_read
	.word	.LC6
	.size	decode_field, .-decode_field
	.section	.text.pb_message_set_to_defaults,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_message_set_to_defaults, %function
pb_message_set_to_defaults:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #64
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	movs	r3, #0
	str	r3, [sp, #4]
	strb	r3, [sp, #2]
	ldr	r3, [r4]
	ldr	r3, [r3, #8]
	cbnz	r3, .L579
.L581:
	movs	r5, #0
.L580:
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	and	r2, r3, #15
	cmp	r2, #10
	bne	.L583
	ldr	r3, [r4, #28]
	ldr	r6, [r3]
.L584:
	cmp	r6, #0
	bne	.L587
.L588:
	ldr	r3, [sp, #4]
	cbz	r3, .L598
	ldrh	r2, [r4, #16]
	cmp	r3, r2
	bne	.L598
	ldrb	r1, [sp, #2]	@ zero_extendqisi2
	mov	r2, r4
	add	r0, sp, #8
	bl	decode_field
	cbz	r0, .L595
	add	r3, sp, #3
	add	r2, sp, #4
	add	r1, sp, #2
	add	r0, sp, #8
	bl	pb_decode_tag
	cbz	r0, .L595
	ldr	r3, [r4, #32]
	cbz	r3, .L598
	strb	r5, [r3]
.L598:
	mov	r0, r4
	bl	pb_field_iter_next
	cmp	r0, #0
	bne	.L580
	movs	r0, #1
	b	.L586
.L579:
	ldr	r2, .L629
	strd	r2, r3, [sp, #8]
	mov	r3, #-1
	str	r3, [sp, #16]
	add	r2, sp, #4
	add	r3, sp, #3
	add	r1, sp, #2
	add	r0, sp, #8
	bl	pb_decode_tag
	cmp	r0, #0
	bne	.L581
.L595:
	movs	r0, #0
.L586:
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, pc}
.L587:
	mov	r1, r6
	add	r0, sp, #24
	bl	pb_field_iter_begin_extension
	cbz	r0, .L585
	strb	r5, [r6, #12]
	add	r0, sp, #24
	bl	pb_message_set_to_defaults
	cmp	r0, #0
	beq	.L595
.L585:
	ldr	r6, [r6, #8]
	b	.L584
.L583:
	cmp	r3, #63
	bhi	.L589
	and	r2, r3, #48
	cmp	r2, #16
	bne	.L590
	ldr	r2, [r4, #32]
	cbz	r2, .L591
	strb	r5, [r2]
.L591:
	and	r3, r3, #14
	cmp	r3, #8
	bne	.L592
	ldr	r1, [r4, #36]
	ldr	r3, [r1, #8]
	cbnz	r3, .L593
	ldr	r3, [r1, #12]
	cbnz	r3, .L593
	ldr	r3, [r1, #4]
	ldr	r3, [r3]
	cbz	r3, .L592
.L593:
	ldr	r2, [r4, #28]
	add	r0, sp, #24
	bl	pb_field_iter_begin
	cmp	r0, #0
	beq	.L588
	add	r0, sp, #24
	bl	pb_message_set_to_defaults
	cmp	r0, #0
	bne	.L588
	b	.L595
.L590:
	lsls	r2, r3, #26
	bpl	.L591
.L628:
	ldr	r3, [r4, #32]
	strh	r5, [r3]	@ movhi
	b	.L588
.L592:
	ldrh	r2, [r4, #18]
	ldr	r0, [r4, #28]
	movs	r1, #0
	bl	memset
	b	.L588
.L589:
	and	r2, r3, #192
	cmp	r2, #128
	bne	.L588
	ldr	r2, [r4, #24]
	lsls	r3, r3, #26
	str	r5, [r2]
	bpl	.L588
	b	.L628
.L630:
	.align	2
.L629:
	.word	buf_read
	.size	pb_message_set_to_defaults, .-pb_message_set_to_defaults
	.section	.rodata.pb_decode_inner.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"zero tag\000"
.LC22:
	.ascii	"invalid extension\000"
.LC23:
	.ascii	"wrong size for fixed count field\000"
.LC24:
	.ascii	"missing required field\000"
	.section	.text.pb_decode_inner,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_inner, %function
pb_decode_inner:
	@ args = 0, pretend = 0, frame = 112
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #116
	mov	r4, r0
	mov	fp, r3
	add	r0, sp, #32
	movs	r3, #0
	strd	r3, r3, [sp, #24]
	strh	r3, [sp, #18]	@ movhi
	bl	pb_field_iter_begin
	cmp	r0, #0
	bne	.L632
.L634:
	movs	r3, #0
	str	r3, [sp, #4]
	movw	r9, #65535
	mov	r10, r3
	mov	r7, r3
.L633:
	ldr	r3, [r4, #8]
	cmp	r3, #0
	bne	.L670
.L668:
	movw	r3, #65535
	cmp	r9, r3
	beq	.L671
	ldrh	r3, [sp, #18]
	ldr	r2, [sp, #4]
	cmp	r3, r2
	bne	.L700
.L671:
	ldr	r3, [sp, #32]
	ldrh	r3, [r3, #18]
	cbz	r3, .L687
	cmp	r3, #64
	it	cs
	movcs	r3, #64
	lsrs	r1, r3, #5
	add	r0, sp, #24
	movs	r2, #0
.L673:
	uxth	r5, r2
	cmp	r1, r5
	bhi	.L675
	and	r2, r3, #31
	lsls	r3, r3, #27
	beq	.L687
	add	r3, sp, #112
	add	r1, r3, r1, lsl #2
	rsb	r3, r2, #32
	uxtb	r3, r3
	mov	r2, #-1
	lsr	r3, r2, r3
	ldr	r2, [r1, #-88]
	cmp	r2, r3
	bne	.L703
.L687:
	movs	r0, #1
	b	.L669
.L632:
	tst	fp, #1
	bne	.L634
	add	r0, sp, #32
	bl	pb_message_set_to_defaults
	cmp	r0, #0
	bne	.L634
	ldr	r3, [r4, #12]
	ldr	r2, .L704
.L701:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #12]
	b	.L636
.L670:
	add	r3, sp, #17
	add	r2, sp, #20
	add	r1, sp, #16
	mov	r0, r4
	bl	pb_decode_tag
	cbnz	r0, .L637
	ldrb	r3, [sp, #17]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L668
.L636:
	movs	r0, #0
.L669:
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L637:
	ldr	r8, [sp, #20]
	cmp	r8, #0
	bne	.L640
	tst	fp, #4
	bne	.L668
	ldr	r3, [r4, #12]
	ldr	r2, .L704+4
	b	.L701
.L640:
	mov	r1, r8
	add	r0, sp, #32
	bl	pb_field_iter_find
	cbz	r0, .L643
	ldrb	r3, [sp, #54]	@ zero_extendqisi2
	and	r2, r3, #15
	cmp	r2, #10
	bne	.L644
.L643:
	cbnz	r7, .L645
	add	r0, sp, #32
	bl	pb_field_iter_find_extension
	cbnz	r0, .L646
	cmp	r10, #0
	bne	.L647
.L680:
	mov	r7, #-1
	b	.L645
.L646:
	ldr	r3, [sp, #60]
	ldr	r10, [r3]
	cmp	r10, #0
	beq	.L680
	ldrh	r7, [sp, #48]
.L645:
	cmp	r8, r7
	bcc	.L648
.L647:
	ldr	r3, [r4, #8]
	str	r3, [sp, #12]
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	str	r3, [sp, #8]
	mov	r5, r10
.L649:
	ldr	r3, [r4, #8]
	ldr	r2, [sp, #12]
	cbz	r5, .L657
	cmp	r2, r3
	bne	.L633
	ldr	r3, [r5]
	ldr	r3, [r3]
	mov	r6, r3
	cbz	r3, .L650
	ldr	r3, [sp, #8]
	mov	r2, r8
	mov	r1, r5
	mov	r0, r4
	blx	r6
.L651:
	cmp	r0, #0
	beq	.L636
.L655:
	ldr	r5, [r5, #8]
	b	.L649
.L650:
	mov	r1, r5
	add	r0, sp, #72
	bl	pb_field_iter_begin_extension
	cbnz	r0, .L652
	ldr	r3, [r4, #12]
	ldr	r2, .L704+8
	b	.L701
.L652:
	ldrh	r3, [sp, #88]
	cmp	r8, r3
	bne	.L655
	ldr	r3, [sp, #76]
	cmp	r3, #0
	beq	.L655
	movs	r3, #1
	ldr	r1, [sp, #8]
	strb	r3, [r5, #12]
	add	r2, sp, #72
	mov	r0, r4
	bl	decode_field
	b	.L651
.L657:
	cmp	r2, r3
	bne	.L633
.L648:
	ldrb	r1, [sp, #16]	@ zero_extendqisi2
	mov	r0, r4
	bl	pb_skip_field
.L702:
	cmp	r0, #0
	bne	.L633
	b	.L636
.L644:
	and	r3, r3, #48
	cmp	r3, #32
	bne	.L660
	ldr	r2, [sp, #64]
	add	r3, sp, #52
	cmp	r2, r3
	bne	.L665
	ldrh	r3, [sp, #40]
	cmp	r3, r9
	beq	.L662
	movw	r2, #65535
	cmp	r9, r2
	beq	.L663
	ldrh	r2, [sp, #18]
	ldr	r1, [sp, #4]
	cmp	r2, r1
	beq	.L663
.L700:
	ldr	r3, [r4, #12]
	ldr	r2, .L704+12
	b	.L701
.L663:
	movs	r2, #0
	strh	r2, [sp, #18]	@ movhi
	ldrh	r2, [sp, #52]
	str	r2, [sp, #4]
	mov	r9, r3
.L662:
	add	r3, sp, #18
	str	r3, [sp, #64]
.L665:
	ldrb	r1, [sp, #16]	@ zero_extendqisi2
	add	r2, sp, #32
	mov	r0, r4
	bl	decode_field
	b	.L702
.L660:
	cmp	r3, #0
	bne	.L665
	ldrh	r3, [sp, #44]
	cmp	r3, #63
	bhi	.L665
	lsrs	r1, r3, #5
	add	r2, sp, #112
	add	r1, r2, r1, lsl #2
	and	r2, r3, #31
	movs	r3, #1
	lsls	r3, r3, r2
	ldr	r2, [r1, #-88]
	orrs	r3, r3, r2
	str	r3, [r1, #-88]
	b	.L665
.L675:
	ldr	r5, [r0], #4
	adds	r5, r5, #1
	add	r2, r2, #1
	beq	.L673
.L703:
	ldr	r3, [r4, #12]
	ldr	r2, .L704+16
	b	.L701
.L705:
	.align	2
.L704:
	.word	.LC18
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.size	pb_decode_inner, .-pb_decode_inner
	.section	.text.pb_decode_ex,"ax",%progbits
	.align	1
	.global	pb_decode_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode_ex, %function
pb_decode_ex:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	tst	r3, #2
	sub	sp, sp, #20
	mov	r7, r0
	mov	r5, r1
	mov	r6, r2
	mov	r4, r3
	bne	.L707
	bl	pb_decode_inner
	mov	r4, r0
.L708:
	cbnz	r4, .L710
	mov	r1, r6
	mov	r0, r5
	bl	pb_release
	b	.L711
.L707:
	mov	r1, sp
	bl	pb_make_string_substream
	cbz	r0, .L711
	mov	r3, r4
	mov	r1, r5
	mov	r2, r6
	mov	r0, sp
	bl	pb_decode_inner
	mov	r1, sp
	mov	r4, r0
	mov	r0, r7
	bl	pb_close_string_substream
	cmp	r0, #0
	bne	.L708
.L711:
	movs	r4, #0
.L710:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	pb_decode_ex, .-pb_decode_ex
	.section	.text.pb_decode,"ax",%progbits
	.align	1
	.global	pb_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_decode, %function
pb_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r3, #0
	mov	r5, r1
	mov	r6, r2
	bl	pb_decode_inner
	mov	r4, r0
	cbnz	r0, .L719
	mov	r1, r6
	mov	r0, r5
	bl	pb_release
.L719:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	pb_decode, .-pb_decode
