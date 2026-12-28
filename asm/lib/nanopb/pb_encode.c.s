@ Main firmware build of lib/nanopb/pb_encode.c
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
	.file	"pb_encode.c"
	.text
	.section	.text.buf_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buf_write, %function
buf_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	ldr	r0, [r0, #4]
	adds	r4, r0, r2
	str	r4, [r3, #4]
	bl	memcpy
	movs	r0, #1
	pop	{r4, pc}
	.size	buf_write, .-buf_write
	.section	.text.pb_check_proto3_default_value,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_check_proto3_default_value, %function
pb_check_proto3_default_value:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	ldrb	r3, [r0, #22]	@ zero_extendqisi2
	cmp	r3, #63
	sub	sp, sp, #44
	mov	r1, r0
	bhi	.L3
	ands	r0, r3, #48
	beq	.L4
	cmp	r0, #32
	bne	.L5
.L36:
	ldr	r3, [r1, #32]
.L38:
	ldrh	r0, [r3]
	b	.L37
.L5:
	cmp	r0, #48
	beq	.L36
	cmp	r0, #16
	bne	.L7
	ldr	r2, [r1, #32]
	cbz	r2, .L7
	ldrb	r0, [r2]	@ zero_extendqisi2
.L37:
	clz	r0, r0
	lsrs	r0, r0, #5
	b	.L4
.L7:
	ldr	r2, [r1]
	ldr	r0, [r2, #8]
	cbnz	r0, .L24
	and	r2, r3, #15
	cmp	r2, #5
	bhi	.L8
	ldr	r3, [r1, #28]
	ldrh	r2, [r1, #18]
	add	r2, r2, r3
.L9:
	cmp	r3, r2
	bne	.L10
.L14:
	movs	r0, #1
.L4:
	add	sp, sp, #44
	@ sp needed
	ldr	pc, [sp], #4
.L10:
	ldrb	r1, [r3], #1	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L9
.L24:
	movs	r0, #0
	b	.L4
.L8:
	cmp	r2, #6
	bne	.L11
	ldr	r3, [r1, #28]
	b	.L38
.L11:
	cmp	r2, #7
	bne	.L12
	ldr	r3, [r1, #28]
	ldrb	r0, [r3]	@ zero_extendqisi2
	b	.L37
.L12:
	cmp	r2, #11
	bne	.L13
	ldrh	r0, [r1, #18]
	b	.L37
.L13:
	and	r3, r3, #14
	cmp	r3, #8
	bne	.L4
	ldr	r2, [r1, #28]
	ldr	r1, [r1, #36]
	mov	r0, sp
	bl	pb_field_iter_begin
.L35:
	cmp	r0, #0
	beq	.L14
	mov	r0, sp
	bl	pb_check_proto3_default_value
	cmp	r0, #0
	beq	.L4
	mov	r0, sp
	bl	pb_field_iter_next
	b	.L35
.L3:
	and	r2, r3, #192
	cmp	r2, #128
	bne	.L17
	ldr	r0, [r0, #28]
	b	.L37
.L17:
	cmp	r2, #64
	bne	.L24
	and	r3, r3, #15
	cmp	r3, #10
	bne	.L18
.L39:
	ldr	r3, [r1, #28]
	ldr	r0, [r3]
	b	.L37
.L18:
	ldr	r3, [r0]
	ldr	r2, .L40
	ldr	r0, [r3, #12]
	cmp	r0, r2
	bne	.L37
	b	.L39
.L41:
	.align	2
.L40:
	.word	pb_default_field_callback
	.size	pb_check_proto3_default_value, .-pb_check_proto3_default_value
	.section	.text.pb_ostream_from_buffer,"ax",%progbits
	.align	1
	.global	pb_ostream_from_buffer
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_ostream_from_buffer, %function
pb_ostream_from_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L43
	str	r2, [r0, #8]
	movs	r2, #0
	strd	r4, r1, [r0]
	strd	r2, r2, [r0, #12]
	pop	{r4, pc}
.L44:
	.align	2
.L43:
	.word	buf_write
	.size	pb_ostream_from_buffer, .-pb_ostream_from_buffer
	.section	.rodata.pb_write.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"stream full\000"
.LC1:
	.ascii	"io error\000"
	.section	.text.pb_write,"ax",%progbits
	.align	1
	.global	pb_write
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_write, %function
pb_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, [r0, #12]
	mov	r4, r0
	mov	r5, r2
	cbz	r2, .L46
	ldr	r6, [r0]
	cbz	r6, .L46
	adds	r3, r2, r3
	bcs	.L49
	ldr	r7, [r0, #8]
	cmp	r7, r3
	bcs	.L50
.L49:
	ldr	r3, [r4, #16]
	ldr	r2, .L64
.L63:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #16]
	movs	r0, #0
.L54:
	pop	{r3, r4, r5, r6, r7, pc}
.L50:
	blx	r6
	cbnz	r0, .L46
	ldr	r3, [r4, #16]
	ldr	r2, .L64+4
	b	.L63
.L46:
	ldr	r3, [r4, #12]
	add	r3, r3, r5
	str	r3, [r4, #12]
	movs	r0, #1
	b	.L54
.L65:
	.align	2
.L64:
	.word	.LC0
	.word	.LC1
	.size	pb_write, .-pb_write
	.section	.text.pb_encode_varint,"ax",%progbits
	.align	1
	.global	pb_encode_varint
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_varint, %function
pb_encode_varint:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	cmp	r2, #128
	sub	sp, sp, #20
	sbcs	r1, r3, #0
	mov	r6, r0
	uxtb	r4, r2
	add	r1, sp, #4
	bcs	.L67
	strb	r4, [sp, #4]
	movs	r2, #1
.L79:
	bl	pb_write
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L67:
	lsrs	r5, r2, #7
	and	r4, r4, #127
	mov	r0, r1
	movs	r2, #0
.L69:
	orrs	ip, r3, r5
	mov	r7, r2
	add	r2, r2, #1
	bne	.L71
	mov	r2, r7
.L72:
	add	r3, r2, #16
	add	r3, sp, r3
	adds	r2, r2, #1
	strb	r4, [r3, #-12]
	mov	r0, r6
	b	.L79
.L71:
	orn	r4, r4, #127
	cmp	r2, #4
	strb	r4, [r0], #1
	and	r4, r5, #127
	lsr	r5, r5, #7
	bne	.L69
	cmp	r3, #0
	beq	.L72
	lsls	r0, r3, #4
	and	r0, r0, #112
	orrs	r4, r4, r0
	lsrs	r3, r3, #3
.L73:
	cmp	r3, #0
	beq	.L72
	orn	r4, r4, #127
	strb	r4, [r2, r1]
	and	r4, r3, #127
	adds	r2, r2, #1
	lsrs	r3, r3, #7
	b	.L73
	.size	pb_encode_varint, .-pb_encode_varint
	.section	.text.pb_encode_svarint,"ax",%progbits
	.align	1
	.global	pb_encode_svarint
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_svarint, %function
pb_encode_svarint:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r2, r2, r2
	adc	r1, r3, r3
	eor	r2, r2, r3, asr #31
	eor	r3, r1, r3, asr #31
	b	pb_encode_varint
	.size	pb_encode_svarint, .-pb_encode_svarint
	.section	.rodata.pb_enc_varint.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"invalid data_size\000"
	.section	.text.pb_enc_varint,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_enc_varint, %function
pb_enc_varint:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldrb	r4, [r1, #22]	@ zero_extendqisi2
	ldrh	r3, [r1, #18]
	and	r4, r4, #15
	cmp	r4, #2
	bne	.L82
	cmp	r3, #1
	bne	.L83
	ldr	r3, [r1, #28]
	ldrb	r2, [r3]	@ zero_extendqisi2
.L101:
	movs	r3, #0
.L97:
	ldr	r4, [sp], #4
	b	pb_encode_varint
.L83:
	cmp	r3, #2
	bne	.L85
	ldr	r3, [r1, #28]
	ldrh	r2, [r3]
	b	.L101
.L85:
	cmp	r3, #4
	bne	.L86
	ldr	r3, [r1, #28]
	ldr	r2, [r3]
	b	.L101
.L86:
	cmp	r3, #8
	bne	.L94
	ldr	r3, [r1, #28]
	ldrd	r2, r3, [r3]
	b	.L97
.L82:
	cmp	r3, #1
	bne	.L90
	ldr	r3, [r1, #28]
	ldrsb	r2, [r3]
.L102:
	asrs	r3, r2, #31
.L91:
	cmp	r4, #3
	bne	.L97
	ldr	r4, [sp], #4
	b	pb_encode_svarint
.L90:
	cmp	r3, #2
	bne	.L92
	ldr	r3, [r1, #28]
	ldrsh	r2, [r3]
	b	.L102
.L92:
	cmp	r3, #4
	bne	.L93
	ldr	r3, [r1, #28]
	ldr	r2, [r3]
	b	.L102
.L93:
	cmp	r3, #8
	bne	.L94
	ldr	r3, [r1, #28]
	ldrd	r2, r3, [r3]
	b	.L91
.L94:
	ldr	r3, [r0, #16]
	ldr	r2, .L103
	ldr	r4, [sp], #4
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r0, #16]
	movs	r0, #0
	bx	lr
.L104:
	.align	2
.L103:
	.word	.LC2
	.size	pb_enc_varint, .-pb_enc_varint
	.section	.text.pb_encode_fixed32,"ax",%progbits
	.align	1
	.global	pb_encode_fixed32
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_fixed32, %function
pb_encode_fixed32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #4
	b	pb_write
	.size	pb_encode_fixed32, .-pb_encode_fixed32
	.section	.text.pb_encode_fixed64,"ax",%progbits
	.align	1
	.global	pb_encode_fixed64
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_fixed64, %function
pb_encode_fixed64:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #8
	b	pb_write
	.size	pb_encode_fixed64, .-pb_encode_fixed64
	.section	.text.pb_enc_fixed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_enc_fixed, %function
pb_enc_fixed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r2, [r1, #18]
	cmp	r2, #4
	bne	.L108
	ldr	r1, [r1, #28]
	b	pb_encode_fixed32
.L108:
	cmp	r2, #8
	bne	.L109
	ldr	r1, [r1, #28]
	b	pb_encode_fixed64
.L109:
	ldr	r2, [r0, #16]
	ldr	r1, .L112
	cmp	r2, #0
	it	eq
	moveq	r2, r1
	str	r2, [r0, #16]
	movs	r0, #0
	bx	lr
.L113:
	.align	2
.L112:
	.word	.LC2
	.size	pb_enc_fixed, .-pb_enc_fixed
	.section	.text.pb_encode_tag,"ax",%progbits
	.align	1
	.global	pb_encode_tag
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_tag, %function
pb_encode_tag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r2
	lsrs	r3, r3, #29
	orr	r2, r1, r2, lsl #3
	b	pb_encode_varint
	.size	pb_encode_tag, .-pb_encode_tag
	.section	.rodata.pb_encode_tag_for_field.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"invalid field type\000"
	.section	.text.pb_encode_tag_for_field,"ax",%progbits
	.align	1
	.global	pb_encode_tag_for_field
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_tag_for_field, %function
pb_encode_tag_for_field:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r1, #22]	@ zero_extendqisi2
	and	r2, r2, #15
	mov	r3, r1
	cmp	r2, #11
	bhi	.L116
	tbb	[pc, r2]
.L118:
	.byte	(.L121-.L118)/2
	.byte	(.L121-.L118)/2
	.byte	(.L121-.L118)/2
	.byte	(.L121-.L118)/2
	.byte	(.L124-.L118)/2
	.byte	(.L119-.L118)/2
	.byte	(.L117-.L118)/2
	.byte	(.L117-.L118)/2
	.byte	(.L117-.L118)/2
	.byte	(.L117-.L118)/2
	.byte	(.L116-.L118)/2
	.byte	(.L117-.L118)/2
	.p2align 1
.L119:
	movs	r1, #1
.L120:
	ldrh	r2, [r3, #16]
	b	pb_encode_tag
.L117:
	movs	r1, #2
	b	.L120
.L121:
	movs	r1, #0
	b	.L120
.L124:
	movs	r1, #5
	b	.L120
.L116:
	ldr	r3, [r0, #16]
	ldr	r2, .L127
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r0, #16]
	movs	r0, #0
	bx	lr
.L128:
	.align	2
.L127:
	.word	.LC3
	.size	pb_encode_tag_for_field, .-pb_encode_tag_for_field
	.section	.text.pb_encode_string,"ax",%progbits
	.align	1
	.global	pb_encode_string
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_string, %function
pb_encode_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r3, #0
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	bl	pb_encode_varint
	cbz	r0, .L130
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	pb_write
.L130:
	pop	{r4, r5, r6, pc}
	.size	pb_encode_string, .-pb_encode_string
	.section	.rodata.pb_encode_submessage.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"submsg size changed\000"
	.section	.text.pb_encode_submessage,"ax",%progbits
	.align	1
	.global	pb_encode_submessage
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_submessage, %function
pb_encode_submessage:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #24
	mov	r6, r1
	mov	r7, r2
	movs	r1, #0
	movs	r2, #20
	mov	r4, r0
	add	r0, sp, #4
	bl	memset
	mov	r2, r7
	mov	r1, r6
	add	r0, sp, #4
	bl	pb_encode
	cbnz	r0, .L132
	ldr	r3, [sp, #20]
.L143:
	str	r3, [r4, #16]
	b	.L133
.L132:
	ldr	r5, [sp, #16]
	mov	r8, #0
	mov	r2, r5
	mov	r3, r8
	mov	r0, r4
	bl	pb_encode_varint
	cbnz	r0, .L134
.L133:
	movs	r0, #0
.L135:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L134:
	ldr	r1, [r4]
	cbnz	r1, .L136
	mov	r2, r5
	mov	r0, r4
	bl	pb_write
	b	.L135
.L136:
	ldr	r3, [r4, #12]
	ldr	r2, [r4, #8]
	add	r3, r3, r5
	cmp	r3, r2
	bls	.L137
	ldr	r3, [r4, #16]
	ldr	r2, .L145
.L144:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	b	.L143
.L137:
	ldr	r3, [r4, #4]
	str	r1, [sp, #4]
	mov	r2, r7
	mov	r1, r6
	add	r0, sp, #4
	strd	r3, r5, [sp, #8]
	strd	r8, r8, [sp, #16]
	bl	pb_encode
	ldr	r2, [sp, #16]
	ldr	r3, [r4, #12]
	add	r3, r3, r2
	str	r3, [r4, #12]
	cmp	r2, r5
	ldr	r3, [sp, #8]
	str	r3, [r4, #4]
	ldr	r3, [sp, #20]
	bne	.L139
	str	r3, [r4, #16]
	b	.L135
.L139:
	ldr	r2, .L145+4
	b	.L144
.L146:
	.align	2
.L145:
	.word	.LC0
	.word	.LC4
	.size	pb_encode_submessage, .-pb_encode_submessage
	.section	.rodata.encode_basic_field.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"bytes size exceeded\000"
.LC6:
	.ascii	"zero-length string\000"
.LC7:
	.ascii	"unterminated string\000"
.LC8:
	.ascii	"invalid field descriptor\000"
	.section	.text.encode_basic_field,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	encode_basic_field, %function
encode_basic_field:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r1, #28]
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	cmp	r3, #0
	beq	.L177
	bl	pb_encode_tag_for_field
	cmp	r0, #0
	beq	.L150
	ldrb	r0, [r5, #22]	@ zero_extendqisi2
	and	r3, r0, #15
	cmp	r3, #11
	bhi	.L151
	tbb	[pc, r3]
.L153:
	.byte	(.L159-.L153)/2
	.byte	(.L158-.L153)/2
	.byte	(.L158-.L153)/2
	.byte	(.L158-.L153)/2
	.byte	(.L157-.L153)/2
	.byte	(.L157-.L153)/2
	.byte	(.L156-.L153)/2
	.byte	(.L155-.L153)/2
	.byte	(.L154-.L153)/2
	.byte	(.L154-.L153)/2
	.byte	(.L151-.L153)/2
	.byte	(.L152-.L153)/2
	.p2align 1
.L159:
	ldr	r3, [r5, #28]
	ldrb	r2, [r3]	@ zero_extendqisi2
	subs	r2, r2, #0
	mov	r0, r4
	it	ne
	movne	r2, #1
	pop	{r4, r5, r6, lr}
	movs	r3, #0
	b	pb_encode_varint
.L158:
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	pb_enc_varint
.L157:
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	pb_enc_fixed
.L156:
	ldr	r1, [r5, #28]
	cbnz	r1, .L160
.L181:
	mov	r2, r1
	b	.L196
.L160:
	cmp	r0, #63
	ldrh	r2, [r1]
	bhi	.L161
	ldrh	r3, [r5, #18]
	subs	r3, r3, #2
	cmp	r3, r2
	bcs	.L161
	ldr	r3, [r4, #16]
	ldr	r2, .L197
.L195:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #16]
	b	.L150
.L161:
	adds	r1, r1, #2
.L196:
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	pb_encode_string
.L155:
	and	r0, r0, #192
	cmp	r0, #128
	ldrh	r3, [r5, #18]
	ldr	r1, [r5, #28]
	beq	.L179
	cbnz	r3, .L164
	ldr	r3, [r4, #16]
	ldr	r2, .L197+4
	b	.L195
.L164:
	subs	r3, r3, #1
.L163:
	cmp	r1, #0
	beq	.L181
	movs	r2, #0
.L167:
	cmp	r2, r3
	ldrb	r0, [r1, r2]	@ zero_extendqisi2
	beq	.L168
	cmp	r0, #0
	beq	.L196
	adds	r2, r2, #1
	b	.L167
.L179:
	mov	r3, #-1
	b	.L163
.L168:
	cmp	r0, #0
	beq	.L196
	ldr	r3, [r4, #16]
	ldr	r2, .L197+8
	b	.L195
.L154:
	ldr	r2, [r5, #36]
	cbnz	r2, .L171
	ldr	r3, [r4, #16]
	ldr	r2, .L197+12
	b	.L195
.L171:
	cmp	r3, #9
	beq	.L173
.L174:
	ldr	r2, [r5, #28]
	ldr	r1, [r5, #36]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	pb_encode_submessage
.L173:
	ldr	r2, [r5, #32]
	cmp	r2, #0
	beq	.L174
	ldr	r3, [r2, #-8]
	cmp	r3, #0
	beq	.L174
	subs	r2, r2, #4
	mov	r1, r5
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	bne	.L174
.L150:
	movs	r0, #0
.L148:
	pop	{r4, r5, r6, pc}
.L152:
	ldrh	r2, [r5, #18]
	ldr	r1, [r5, #28]
	b	.L196
.L151:
	ldr	r3, [r4, #16]
	ldr	r2, .L197+16
	b	.L195
.L177:
	movs	r0, #1
	b	.L148
.L198:
	.align	2
.L197:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC3
	.size	encode_basic_field, .-encode_basic_field
	.section	.rodata.encode_field.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"missing required field\000"
.LC10:
	.ascii	"callback error\000"
.LC11:
	.ascii	"array max size exceeded\000"
.LC12:
	.ascii	"(none)\000"
	.section	.text.encode_field,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	encode_field, %function
encode_field:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrb	r3, [r1, #22]	@ zero_extendqisi2
	and	r2, r3, #48
	cmp	r2, #48
	sub	sp, sp, #28
	mov	r5, r0
	mov	r4, r1
	bne	.L200
	ldr	r3, [r1, #32]
	ldrh	r2, [r3]
	ldrh	r3, [r1, #16]
	cmp	r2, r3
	bne	.L201
.L205:
	ldr	r2, [r4, #28]
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	cbnz	r2, .L259
	tst	r3, #48
	bne	.L201
	ldr	r3, [r5, #16]
	ldr	r2, .L268
.L264:
	cmp	r3, #0
	it	eq
	moveq	r3, r2
.L222:
	str	r3, [r5, #16]
.L208:
	movs	r0, #0
	b	.L204
.L200:
	cmp	r2, #16
	bne	.L205
	ldr	r2, [r1, #32]
	cbz	r2, .L206
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L205
.L201:
	movs	r0, #1
.L204:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L206:
	cmp	r3, #63
	bhi	.L205
	mov	r0, r1
	bl	pb_check_proto3_default_value
	cmp	r0, #0
	beq	.L205
	b	.L201
.L259:
	and	r2, r3, #192
	cmp	r2, #64
	bne	.L209
	ldr	r3, [r4]
	ldr	r3, [r3, #12]
	cmp	r3, #0
	beq	.L201
	mov	r2, r4
	mov	r1, r5
	movs	r0, #0
	blx	r3
	cmp	r0, #0
	bne	.L201
	ldr	r3, [r5, #16]
	ldr	r2, .L268+4
	b	.L264
.L209:
	and	r1, r3, #48
	cmp	r1, #32
	bne	.L211
	ldr	r1, [r4, #32]
	ldrh	r6, [r1]
	cmp	r6, #0
	beq	.L201
	cmp	r2, #128
	bne	.L212
.L215:
	and	r3, r3, #15
	cmp	r3, #5
	bhi	.L238
	ldrh	r2, [r4, #16]
	movs	r1, #2
	mov	r0, r5
	bl	pb_encode_tag
	cmp	r0, #0
	beq	.L208
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #4
	bne	.L218
	lsls	r7, r6, #2
.L219:
	mov	r2, r7
	movs	r3, #0
	mov	r0, r5
	bl	pb_encode_varint
	cmp	r0, #0
	beq	.L208
	ldr	r1, [r5]
	cbnz	r1, .L240
	mov	r2, r7
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	pb_write
.L212:
	ldrh	r2, [r4, #20]
	cmp	r2, r6
	bcs	.L215
	ldr	r3, [r5, #16]
	ldr	r2, .L268+8
	b	.L264
.L218:
	cmp	r3, #5
	bne	.L220
	lsls	r7, r6, #3
	b	.L219
.L220:
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #4
	bl	memset
	ldr	r8, [r4, #28]
	movs	r7, #0
.L223:
	mov	r1, r4
	add	r0, sp, #4
	bl	pb_enc_varint
	cbnz	r0, .L221
	ldr	r3, [r5, #16]
	cmp	r3, #0
	bne	.L222
	ldr	r3, [sp, #20]
	ldr	r2, .L268+12
	b	.L264
.L221:
	ldr	r3, [r4, #28]
	ldrh	r2, [r4, #18]
	adds	r7, r7, #1
	add	r3, r3, r2
	str	r3, [r4, #28]
	uxth	r3, r7
	cmp	r6, r3
	bhi	.L223
	ldr	r7, [sp, #16]
	str	r8, [r4, #28]
	b	.L219
.L240:
	movs	r7, #0
.L225:
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	and	r3, r3, #14
	cmp	r3, #4
	mov	r1, r4
	mov	r0, r5
	bne	.L226
	bl	pb_enc_fixed
.L260:
	cmp	r0, #0
	beq	.L208
	ldr	r3, [r4, #28]
	ldrh	r2, [r4, #18]
	adds	r7, r7, #1
	add	r3, r3, r2
	str	r3, [r4, #28]
	uxth	r3, r7
	cmp	r6, r3
	bhi	.L225
	b	.L201
.L226:
	bl	pb_enc_varint
	b	.L260
.L238:
	mov	r8, #0
.L234:
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	and	r3, r3, #206
	cmp	r3, #134
	bne	.L228
	ldr	r7, [r4, #28]
	ldr	r9, [r7]
	str	r9, [r4, #28]
	mov	r1, r4
	mov	r0, r5
	cmp	r9, #0
	bne	.L229
	bl	pb_encode_tag_for_field
	cbnz	r0, .L230
	str	r7, [r4, #28]
	b	.L208
.L230:
	movs	r2, #1
	add	r1, sp, #4
	mov	r0, r5
	strb	r9, [sp, #4]
	bl	pb_write
.L267:
	str	r7, [r4, #28]
.L263:
	cmp	r0, #0
	beq	.L208
	ldr	r3, [r4, #28]
	ldrh	r2, [r4, #18]
	add	r8, r8, #1
	add	r3, r3, r2
	str	r3, [r4, #28]
	uxth	r3, r8
	cmp	r6, r3
	bhi	.L234
	b	.L201
.L229:
	bl	encode_basic_field
	b	.L267
.L228:
	mov	r1, r4
	mov	r0, r5
	bl	encode_basic_field
	b	.L263
.L211:
	mov	r1, r4
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	encode_basic_field
.L269:
	.align	2
.L268:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.size	encode_field, .-encode_field
	.section	.rodata.pb_encode.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"invalid extension\000"
	.section	.text.pb_encode,"ax",%progbits
	.align	1
	.global	pb_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode, %function
pb_encode:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #84
	mov	r4, r0
	mov	r0, sp
	bl	pb_field_iter_begin_const
.L290:
	cbz	r0, .L271
	ldrb	r3, [sp, #22]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #10
	bne	.L272
	ldr	r3, [sp, #28]
	ldr	r5, [r3]
.L273:
	cbnz	r5, .L281
.L283:
	mov	r0, sp
	bl	pb_field_iter_next
	b	.L290
.L281:
	ldr	r3, [r5]
	ldr	r3, [r3, #4]
	mov	r1, r5
	cbz	r3, .L274
	mov	r0, r4
	blx	r3
.L275:
	cbz	r0, .L280
	ldr	r5, [r5, #8]
	b	.L273
.L274:
	add	r0, sp, #40
	bl	pb_field_iter_begin_extension_const
	cbnz	r0, .L276
	ldr	r3, [r4, #16]
	ldr	r2, .L291
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	str	r3, [r4, #16]
.L280:
	movs	r0, #0
.L278:
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, pc}
.L276:
	add	r1, sp, #40
	mov	r0, r4
	bl	encode_field
	b	.L275
.L272:
	mov	r1, sp
	mov	r0, r4
	bl	encode_field
	cmp	r0, #0
	bne	.L283
	b	.L280
.L271:
	movs	r0, #1
	b	.L278
.L292:
	.align	2
.L291:
	.word	.LC13
	.size	pb_encode, .-pb_encode
	.section	.text.pb_get_encoded_size,"ax",%progbits
	.align	1
	.global	pb_get_encoded_size
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_get_encoded_size, %function
pb_get_encoded_size:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #24
	mov	r5, r1
	mov	r6, r2
	movs	r1, #0
	movs	r2, #20
	mov	r4, r0
	add	r0, sp, #4
	bl	memset
	mov	r2, r6
	mov	r1, r5
	add	r0, sp, #4
	bl	pb_encode
	cbz	r0, .L294
	ldr	r3, [sp, #16]
	str	r3, [r4]
.L294:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	pb_get_encoded_size, .-pb_get_encoded_size
	.section	.text.pb_encode_ex,"ax",%progbits
	.align	1
	.global	pb_encode_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_encode_ex, %function
pb_encode_ex:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ands	r5, r3, #2
	mov	r4, r0
	beq	.L299
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	pb_encode_submessage
.L299:
	lsls	r3, r3, #29
	bpl	.L300
	strb	r5, [sp, #7]
	bl	pb_encode
	cbz	r0, .L302
	movs	r2, #1
	add	r1, sp, #7
	mov	r0, r4
	bl	pb_write
.L302:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L300:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	pb_encode
	.size	pb_encode_ex, .-pb_encode_ex
