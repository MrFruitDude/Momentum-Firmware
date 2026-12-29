@ Main firmware build of lib/mjs/common/frozen/frozen.c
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
	.file	"frozen.c"
	.text
	.section	.text.json_skip_whitespaces,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_skip_whitespaces, %function
json_skip_whitespaces:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r1, [r0]
	ldr	r4, .L7
.L3:
	ldr	r2, [r0, #4]
	cmp	r2, r1
	bcs	.L1
	ldrb	r3, [r2]	@ zero_extendqisi2
	subs	r3, r3, #9
	uxtb	r3, r3
	cmp	r3, #23
	bhi	.L1
	lsr	r3, r4, r3
	lsls	r3, r3, #31
	bpl	.L1
	adds	r2, r2, #1
	str	r2, [r0, #4]
	b	.L3
.L1:
	pop	{r4, pc}
.L8:
	.align	2
.L7:
	.word	8388627
	.size	json_skip_whitespaces, .-json_skip_whitespaces
	.section	.text.json_cur,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_cur, %function
json_cur:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	json_skip_whitespaces
	ldrd	r2, r3, [r0]
	cmp	r3, r2
	ite	cc
	ldrbcc	r0, [r3]	@ zero_extendqisi2
	movcs	r0, #-1
	pop	{r4, pc}
	.size	json_cur, .-json_cur
	.section	.text.json_test_and_skip,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_test_and_skip, %function
json_test_and_skip:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	bl	json_cur
	cmp	r0, r5
	bne	.L13
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	str	r3, [r4, #4]
	movs	r0, #0
.L12:
	pop	{r3, r4, r5, pc}
.L13:
	adds	r3, r0, #1
	ite	ne
	movne	r0, #-1
	mvneq	r0, #1
	b	.L12
	.size	json_test_and_skip, .-json_test_and_skip
	.section	.text.json_isalpha,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_isalpha, %function
json_isalpha:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bic	r0, r0, #32
	subs	r0, r0, #65
	cmp	r0, #25
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
	.size	json_isalpha, .-json_isalpha
	.section	.text.json_isxdigit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_isxdigit, %function
json_isxdigit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r3, r0, #48
	cmp	r3, #9
	bls	.L19
	bic	r0, r0, #32
	subs	r0, r0, #65
	cmp	r0, #5
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L19:
	movs	r0, #1
	bx	lr
	.size	json_isxdigit, .-json_isxdigit
	.section	.text.hexdec,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hexdec, %function
hexdec:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0]	@ zero_extendqisi2
	ldr	r1, .L28
	ldrb	r2, [r1, r3]	@ zero_extendqisi2
	and	r2, r2, #3
	cmp	r2, #1
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	ldrb	r1, [r1, r2]	@ zero_extendqisi2
	it	eq
	addeq	r3, r3, #32
	and	r1, r1, #3
	cmp	r1, #1
	sub	r1, r3, #48
	it	eq
	addeq	r2, r2, #32
	cmp	r1, #9
	itt	hi
	subhi	r0, r3, #87
	lslhi	r0, r0, #4
	uxtb	r3, r2
	it	ls
	lslls	r1, r1, #4
	sub	r2, r2, #48
	ite	ls
	sxtbls	r0, r1
	sxtbhi	r0, r0
	cmp	r2, #9
	ite	ls
	subls	r3, r3, #48
	subhi	r3, r3, #87
	sxtb	r3, r3
	orrs	r0, r0, r3
	uxtb	r0, r0
	bx	lr
.L29:
	.align	2
.L28:
	.word	_ctype_+1
	.size	hexdec, .-hexdec
	.section	.rodata.indent.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"  \000"
	.section	.text.indent,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	indent, %function
indent:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L33
	mov	r5, r0
	mov	r4, r1
.L31:
	cmp	r4, #0
	bgt	.L32
	pop	{r4, r5, r6, pc}
.L32:
	ldr	r3, [r5]
	movs	r2, #2
	mov	r1, r6
	mov	r0, r5
	blx	r3
	subs	r4, r4, #1
	b	.L31
.L34:
	.align	2
.L33:
	.word	.LC0
	.size	indent, .-indent
	.section	.text.json_append_to_path,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_append_to_path, %function
json_append_to_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, [r0, #272]
	rsb	r5, r6, #255
	cmp	r5, r2
	mov	r4, r0
	it	ge
	movge	r5, r2
	adds	r0, r0, #16
	mov	r2, r5
	add	r0, r0, r6
	bl	memcpy
	adds	r3, r4, r5
	add	r3, r3, r6
	movs	r2, #0
	strb	r2, [r3, #16]
	ldr	r3, [r4, #272]
	add	r3, r3, r5
	str	r3, [r4, #272]
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	json_append_to_path, .-json_append_to_path
	.section	.rodata.json_expect.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"\000"
	.section	.text.json_expect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_expect, %function
json_expect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r3
	ldrd	r3, r8, [r0]
	sub	sp, sp, #28
	sub	fp, r3, r8
	mov	r10, r1
	mov	r6, r2
	ldr	r1, .L52
	ldr	r9, [r0, #272]
	movs	r2, #0
	mov	r4, r0
	bl	json_append_to_path
	cmp	fp, #0
	ble	.L43
	ldr	r0, [r4, #4]
	movs	r5, #0
.L38:
	ldrb	r2, [r0, r5]	@ zero_extendqisi2
	ldrb	r3, [r10, r5]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L44
	adds	r5, r5, #1
	cmp	r6, r5
	bne	.L39
	add	r3, r4, r9
	adds	r2, r0, r6
	movs	r1, #0
	str	r2, [r4, #4]
	str	r9, [r4, #272]
	strb	r1, [r3, #16]
	ldr	r5, [r4, #280]
	cbz	r5, .L40
	cmp	r9, #0
	beq	.L41
	ldrb	r3, [r3, #15]	@ zero_extendqisi2
	cmp	r3, #46
	bne	.L41
.L40:
	movs	r0, #0
.L36:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L39:
	cmp	r5, fp
	bne	.L38
.L43:
	mvn	r0, #1
	b	.L36
.L41:
	add	r3, sp, #12
	str	r3, [sp]
	sub	r2, r2, r8
	str	r2, [sp, #16]
	add	r3, r4, #16
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4, #276]
	str	r8, [sp, #12]
	strb	r7, [sp, #20]
	blx	r5
	movs	r3, #0
	strd	r3, r3, [r4, #8]
	b	.L40
.L44:
	mov	r0, #-1
	b	.L36
.L53:
	.align	2
.L52:
	.word	.LC1
	.size	json_expect, .-json_expect
	.section	.text.json_printer_file,"ax",%progbits
	.align	1
	.weak	json_printer_file
	.syntax unified
	.thumb
	.thumb_func
	.type	json_printer_file, %function
json_printer_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	ldr	r3, [r3, #4]
	movs	r1, #1
	b	fwrite
	.size	json_printer_file, .-json_printer_file
	.section	.rodata.print_key.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	",\000"
.LC3:
	.ascii	"\012\000"
.LC4:
	.ascii	"\"\000"
.LC5:
	.ascii	": \000"
	.section	.text.print_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	print_key, %function
print_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	ldr	r3, [r0, #8]
	mov	r6, r2
	bics	r2, r3, #8
	mov	r4, r0
	mov	r5, r1
	beq	.L56
	cmp	r3, #6
	beq	.L56
	ldr	r0, [r0]
	ldr	r1, .L74
	ldr	r3, [r0]
	movs	r2, #1
	blx	r3
.L56:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L57
	ldr	r0, [r4]
	ldr	r1, .L74+4
	ldr	r3, [r0]
	movs	r2, #1
	blx	r3
.L57:
	ldrd	r0, r1, [r4]
	bl	indent
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L55
	mov	r0, r5
	bl	strlen
	add	r5, r5, r0
	ldrb	r3, [r5, #-1]	@ zero_extendqisi2
	cmp	r3, #93
	beq	.L55
	ldr	r0, [r4]
	ldr	r1, .L74+8
	ldr	r3, [r0]
	movs	r2, #1
	blx	r3
	ldr	r0, [r4]
	mov	r2, r7
	mov	r1, r6
	ldr	r3, [r0]
	blx	r3
	ldr	r0, [r4]
	ldr	r1, .L74+8
	ldr	r3, [r0]
	movs	r2, #1
	blx	r3
	ldr	r0, [r4]
	ldr	r1, .L74+12
	ldr	r3, [r0]
	pop	{r4, r5, r6, r7, r8, lr}
	movs	r2, #2
	bx	r3
.L55:
	pop	{r4, r5, r6, r7, r8, pc}
.L75:
	.align	2
.L74:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	print_key, .-print_key
	.section	.rodata.prettify_cb.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"[\000"
.LC7:
	.ascii	"{\000"
.LC8:
	.ascii	"]\000"
.LC9:
	.ascii	"}\000"
	.section	.text.prettify_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prettify_cb, %function
prettify_cb:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, [sp, #24]
	mov	r4, r0
	mov	r0, r1
	mov	r1, r3
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #8
	bhi	.L77
	tbb	[pc, r3]
.L79:
	.byte	(.L81-.L79)/2
	.byte	(.L81-.L79)/2
	.byte	(.L81-.L79)/2
	.byte	(.L81-.L79)/2
	.byte	(.L81-.L79)/2
	.byte	(.L80-.L79)/2
	.byte	(.L78-.L79)/2
	.byte	(.L80-.L79)/2
	.byte	(.L78-.L79)/2
	.p2align 1
.L80:
	mov	r3, r2
	mov	r2, r0
	mov	r0, r4
	bl	print_key
	ldr	r6, .L96
	ldr	r0, [r4]
	ldrb	r7, [r5, #8]	@ zero_extendqisi2
	ldr	r1, .L96+4
	ldr	r3, [r0]
	movs	r2, #1
	cmp	r7, #8
	it	eq
	moveq	r1, r6
	blx	r3
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	str	r3, [r4, #4]
.L77:
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	str	r3, [r4, #8]
	pop	{r3, r4, r5, r6, r7, pc}
.L78:
	ldr	r3, [r4, #4]
	subs	r3, r3, #1
	str	r3, [r4, #4]
	ldr	r3, [r4, #8]
	bics	r2, r3, #8
	beq	.L83
	cmp	r3, #6
	beq	.L83
	ldr	r0, [r4]
	ldr	r1, .L96+8
	ldr	r3, [r0]
	movs	r2, #1
	blx	r3
	ldrd	r0, r1, [r4]
	bl	indent
.L83:
	ldr	r0, [r4]
	ldrb	r7, [r5, #8]	@ zero_extendqisi2
	ldr	r1, .L96+12
	ldr	r6, .L96+16
	ldr	r3, [r0]
	movs	r2, #1
	cmp	r7, #9
	it	eq
	moveq	r1, r6
.L95:
	blx	r3
	b	.L77
.L81:
	mov	r3, r2
	mov	r2, r0
	mov	r0, r4
	bl	print_key
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L85
	ldr	r0, [r4]
	ldr	r1, .L96+20
	ldr	r3, [r0]
	blx	r3
.L85:
	ldr	r0, [r4]
	ldrd	r1, r2, [r5]
	ldr	r3, [r0]
	blx	r3
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L77
	ldr	r0, [r4]
	ldr	r1, .L96+20
	ldr	r3, [r0]
	b	.L95
.L97:
	.align	2
.L96:
	.word	.LC6
	.word	.LC7
	.word	.LC3
	.word	.LC9
	.word	.LC8
	.word	.LC4
	.size	prettify_cb, .-prettify_cb
	.section	.text.json_vsetf_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_vsetf_cb, %function
json_vsetf_cb:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r6, [sp, #24]
	ldr	r1, [r4]
	mov	r0, r3
	movs	r2, #0
.L99:
	ldrb	r5, [r0, r2]	@ zero_extendqisi2
	cbz	r5, .L100
	ldrb	r3, [r1, r2]	@ zero_extendqisi2
	cbz	r3, .L100
	cmp	r5, r3
	beq	.L101
.L100:
	ldr	r7, [r6]
	cmp	r7, #0
	beq	.L98
	ldr	r3, [r4, #8]
	ldr	r5, [r4, #4]
	cmp	r3, r2
	sub	r5, r7, r5
	bge	.L104
	str	r2, [r4, #8]
.L105:
	bl	strcmp
	cbnz	r0, .L107
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	cmp	r3, #6
	beq	.L107
	cmp	r3, #8
	itttt	ne
	ldrne	r3, [r6, #4]
	strne	r5, [r4, #12]
	addne	r3, r3, r5
	strne	r3, [r4, #16]
.L107:
	ldr	r2, [r4, #12]
	cbnz	r2, .L108
	ldr	r3, [r6, #4]
	add	r3, r3, r5
.L125:
	str	r3, [r4, #20]
	b	.L98
.L101:
	adds	r2, r2, #1
	b	.L99
.L104:
	ble	.L105
	ldr	r3, [r4, #12]
	cmp	r3, #0
	bne	.L105
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	cmp	r3, #7
	beq	.L106
	cmp	r3, #9
	bne	.L105
.L106:
	ldr	r3, [r4, #20]
	strd	r3, r3, [r4, #12]
	b	.L105
.L108:
	ldrb	r3, [r7]	@ zero_extendqisi2
	and	r3, r3, #223
	cmp	r3, #91
	bne	.L98
	adds	r3, r5, #1
	cmp	r2, r3
	ble	.L98
	ldr	r2, [r4, #20]
	cmp	r2, r5
	ble	.L125
.L98:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	json_vsetf_cb, .-json_vsetf_cb
	.section	.text.json_sprinter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_sprinter, %function
json_sprinter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [r0, #4]
	mov	r7, r0
	mov	r8, r1
	mov	r5, r2
	cbz	r4, .L129
	mov	r0, r4
	bl	strlen
	mov	r6, r0
.L127:
	add	r9, r6, r5
	mov	r0, r4
	add	r1, r9, #1
	bl	realloc
	mov	r4, r0
	cbz	r0, .L128
	mov	r2, r5
	mov	r1, r8
	add	r0, r0, r6
	bl	memcpy
	movs	r3, #0
	strb	r3, [r4, r9]
	str	r4, [r7, #4]
.L128:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L129:
	mov	r6, r4
	b	.L127
	.size	json_sprinter, .-json_sprinter
	.section	.text.json_get_utf8_char_len,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_get_utf8_char_len, %function
json_get_utf8_char_len:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r0, #24
	bpl	.L135
	and	r0, r0, #240
	cmp	r0, #224
	beq	.L136
	cmp	r0, #240
	ite	eq
	moveq	r0, #4
	movne	r0, #2
	bx	lr
.L135:
	movs	r0, #1
	bx	lr
.L136:
	movs	r0, #3
	bx	lr
	.size	json_get_utf8_char_len, .-json_get_utf8_char_len
	.section	.text.b64idx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	b64idx, %function
b64idx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #25
	bgt	.L139
	adds	r0, r0, #65
	bx	lr
.L139:
	cmp	r0, #51
	bgt	.L141
	adds	r0, r0, #71
	bx	lr
.L141:
	cmp	r0, #61
	bgt	.L142
	subs	r0, r0, #4
	bx	lr
.L142:
	cmp	r0, #62
	ite	ne
	movne	r0, #47
	moveq	r0, #43
	bx	lr
	.size	b64idx, .-b64idx
	.section	.text.b64rev,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	b64rev, %function
b64rev:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r3, r0, #65
	cmp	r3, #25
	bhi	.L145
	mov	r0, r3
	bx	lr
.L145:
	sub	r3, r0, #97
	cmp	r3, #25
	bhi	.L147
	subs	r0, r0, #71
	bx	lr
.L147:
	sub	r3, r0, #48
	cmp	r3, #9
	bhi	.L148
	adds	r0, r0, #4
	bx	lr
.L148:
	cmp	r0, #43
	beq	.L149
	cmp	r0, #47
	ite	ne
	movne	r0, #64
	moveq	r0, #63
	bx	lr
.L149:
	movs	r0, #62
	bx	lr
	.size	b64rev, .-b64rev
	.section	.text.json_parse_string,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_parse_string, %function
json_parse_string:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r1, #34
	sub	sp, sp, #24
	mov	r4, r0
	bl	json_test_and_skip
	cmp	r0, #0
	blt	.L151
	ldr	r1, .L190
	ldr	r8, [r4, #4]
	ldr	r6, [r4, #272]
	ldr	r10, .L190+4
	movs	r2, #0
	mov	r0, r4
	bl	json_append_to_path
	ldr	r7, [r4]
	movs	r5, #0
	mov	r9, #1
.L153:
	ldr	r2, [r4, #4]
	cmp	r2, r7
	bcc	.L162
	cmp	r5, #34
	beq	.L161
.L174:
	mvn	r0, #1
	b	.L151
.L162:
	ldrb	r5, [r2]	@ zero_extendqisi2
	mov	r0, r5
	bl	json_get_utf8_char_len
	cmp	r5, #31
	mov	r1, r0
	ble	.L171
	cmp	r0, #0
	ble	.L171
	sub	ip, r7, r2
	cmp	r0, ip
	bgt	.L174
	cmp	r5, #92
	bne	.L154
	ldrb	r3, [r2, #1]	@ zero_extendqisi2
	cmp	r3, #117
	bhi	.L171
	cmp	r3, #91
	bhi	.L155
	cmp	r3, #34
	beq	.L156
	cmp	r3, #47
	beq	.L156
.L171:
	mov	r0, #-1
	b	.L151
.L155:
	sub	r0, r3, #92
	uxtb	r0, r0
	lsl	r0, r9, r0
	tst	r0, r10
	bne	.L156
	cmp	r3, #117
	bne	.L171
	cmp	ip, #5
	ble	.L174
	ldrb	r0, [r2, #2]	@ zero_extendqisi2
	bl	json_isxdigit
	cmp	r0, #0
	beq	.L171
	ldrb	r0, [r2, #3]	@ zero_extendqisi2
	bl	json_isxdigit
	cmp	r0, #0
	beq	.L171
	ldrb	r0, [r2, #4]	@ zero_extendqisi2
	bl	json_isxdigit
	cmp	r0, #0
	beq	.L171
	ldrb	r0, [r2, #5]	@ zero_extendqisi2
	bl	json_isxdigit
	cmp	r0, #0
	beq	.L171
	movs	r3, #5
	b	.L157
.L156:
	cmp	ip, #1
	beq	.L174
	movs	r3, #1
.L157:
	add	r1, r1, r3
.L158:
	add	r1, r1, r2
	str	r1, [r4, #4]
	b	.L153
.L154:
	cmp	r5, #34
	bne	.L158
	adds	r3, r4, r6
	movs	r1, #0
	str	r6, [r4, #272]
	strb	r1, [r3, #16]
	ldr	r5, [r4, #280]
	cbz	r5, .L159
	cbz	r6, .L160
	ldrb	r3, [r3, #15]	@ zero_extendqisi2
	cmp	r3, #46
	beq	.L159
.L160:
	movs	r3, #1
	strb	r3, [sp, #20]
	add	r3, sp, #12
	str	r3, [sp]
	sub	r2, r2, r8
	str	r2, [sp, #16]
	add	r3, r4, #16
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4, #276]
	str	r8, [sp, #12]
	blx	r5
	movs	r3, #0
	strd	r3, r3, [r4, #8]
.L159:
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	str	r3, [r4, #4]
.L161:
	movs	r0, #0
.L151:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L191:
	.align	2
.L190:
	.word	.LC1
	.word	21234753
	.size	json_parse_string, .-json_parse_string
	.section	.rodata.json_parse_value.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	".\000"
.LC11:
	.ascii	"[%d]\000"
.LC12:
	.ascii	"null\000"
.LC13:
	.ascii	"true\000"
.LC14:
	.ascii	"false\000"
	.section	.text.json_parse_value,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_parse_value, %function
json_parse_value:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r4, r0
	bl	json_cur
	cmp	r0, #102
	beq	.L193
	bgt	.L194
	cmp	r0, #57
	bgt	.L195
	cmp	r0, #47
	bgt	.L196
	cmp	r0, #34
	beq	.L197
	cmp	r0, #45
	beq	.L196
	adds	r0, r0, #1
	b	.L324
.L195:
	cmp	r0, #91
	beq	.L199
.L200:
	mov	r0, #-1
.L192:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L194:
	cmp	r0, #116
	beq	.L201
	cmp	r0, #123
	beq	.L202
	cmp	r0, #110
	bne	.L200
	ldr	r1, .L329
	movs	r3, #5
	movs	r2, #4
.L327:
	mov	r0, r4
	bl	json_expect
	b	.L328
.L197:
	mov	r0, r4
	bl	json_parse_string
.L328:
	and	r0, r0, r0, asr #31
	b	.L192
.L202:
	ldr	r6, [r4, #280]
	cbz	r6, .L205
	ldr	r3, [r4, #272]
	cbz	r3, .L206
	add	r3, r3, r4
	ldrb	r3, [r3, #15]	@ zero_extendqisi2
	cmp	r3, #46
	beq	.L205
.L206:
	movs	r3, #6
	strb	r3, [sp, #36]
	add	r3, sp, #28
	str	r3, [sp]
	movs	r5, #0
	strd	r5, r5, [sp, #28]
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4, #276]
	add	r3, r4, #16
	blx	r6
	strd	r5, r5, [r4, #8]
.L205:
	movs	r1, #123
	mov	r0, r4
	bl	json_test_and_skip
	cmp	r0, #0
	blt	.L192
	ldr	r3, [r4, #4]
	ldr	r1, .L329+4
	ldr	r8, [r4, #272]
	str	r3, [sp, #12]
	movs	r2, #1
	mov	r0, r4
	bl	json_append_to_path
	mov	fp, #1
.L207:
	movs	r7, #0
.L220:
	mov	r0, r4
	bl	json_cur
	mov	r1, r0
	cmp	r1, #125
	mov	r0, r4
	bne	.L221
	bl	json_test_and_skip
	cmp	r0, #0
	blt	.L192
	add	r3, r4, r8
	movs	r2, #0
	str	r8, [r4, #272]
	strb	r2, [r3, #16]
	ldr	r5, [r4, #280]
	cmp	r5, #0
	bne	.L222
.L225:
	movs	r0, #0
	b	.L192
.L221:
	bl	json_skip_whitespaces
	ldr	r5, [r4, #4]
	bl	json_cur
	mov	r3, r0
	bl	json_isalpha
	cmp	r0, #0
	beq	.L208
	mov	r0, r4
	bl	json_cur
	bl	json_isalpha
	cmp	r0, #0
	beq	.L200
	ldr	r1, .L329+8
	ldr	r10, [r4, #4]
	ldr	r6, [r4, #272]
	movs	r2, #0
	mov	r0, r4
	bl	json_append_to_path
	ldr	r3, [r4]
.L210:
	ldr	r2, [r4, #4]
	cmp	r2, r3
	bcs	.L211
	ldrb	r1, [r2]	@ zero_extendqisi2
	cmp	r1, #95
	beq	.L212
	mov	r0, r1
	bl	json_isalpha
	cmp	r0, #0
	bne	.L212
	subs	r1, r1, #48
	cmp	r1, #9
	bls	.L212
.L211:
	adds	r1, r4, r6
	str	r6, [r4, #272]
	strb	r7, [r1, #16]
	ldr	r9, [r4, #280]
	cmp	r9, #0
	beq	.L215
	cbz	r6, .L214
	ldrb	r3, [r1, #15]	@ zero_extendqisi2
	cmp	r3, #46
	beq	.L215
.L214:
	add	r3, sp, #28
	str	r3, [sp]
	sub	r2, r2, r10
	str	r2, [sp, #32]
	ldr	r0, [r4, #276]
	str	r10, [sp, #28]
	ldrd	r1, r2, [r4, #8]
	strb	fp, [sp, #36]
	add	r3, r4, #16
	blx	r9
	strd	r7, r7, [r4, #8]
.L215:
	ldrb	r3, [r5]	@ zero_extendqisi2
	ldr	r2, [r4, #4]
	cmp	r3, #34
	ite	eq
	addeq	r1, r5, #1
	movne	r1, r5
	str	r1, [r4, #8]
	ldrb	r3, [r5]	@ zero_extendqisi2
	subs	r2, r2, r5
	cmp	r3, #34
	it	eq
	subeq	r2, r2, #2
	str	r2, [r4, #12]
	mov	r0, r4
	bl	json_append_to_path
	movs	r1, #58
	mov	r5, r0
	mov	r0, r4
	bl	json_test_and_skip
	cmp	r0, #0
	blt	.L192
	mov	r0, r4
	bl	json_parse_value
	cmp	r0, #0
	blt	.L192
	str	r5, [r4, #272]
	add	r5, r5, r4
	mov	r0, r4
	strb	r7, [r5, #16]
	bl	json_cur
	cmp	r0, #44
	bne	.L220
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	str	r3, [r4, #4]
	b	.L207
.L212:
	adds	r2, r2, #1
	str	r2, [r4, #4]
	b	.L210
.L208:
	cmp	r3, #34
	bne	.L216
	mov	r0, r4
	bl	json_parse_string
	cmp	r0, #0
	bge	.L215
	b	.L192
.L216:
	adds	r3, r3, #1
.L324:
	bne	.L200
.L237:
	mvn	r0, #1
	b	.L192
.L222:
	cmp	r8, #0
	beq	.L223
	ldrb	r3, [r3, #15]	@ zero_extendqisi2
	cmp	r3, #46
	beq	.L225
.L223:
	ldr	r3, [sp, #12]
	subs	r6, r3, #1
	ldr	r3, [r4, #4]
	str	r6, [sp, #28]
	subs	r3, r3, r6
	str	r3, [sp, #32]
	movs	r3, #7
	strb	r3, [sp, #36]
	add	r3, sp, #28
.L325:
	str	r3, [sp]
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4, #276]
	add	r3, r4, #16
	blx	r5
.L326:
	movs	r3, #0
	strd	r3, r3, [r4, #8]
	b	.L225
.L199:
	ldr	r6, [r4, #280]
	cbz	r6, .L226
	ldr	r3, [r4, #272]
	cbz	r3, .L227
	add	r3, r3, r4
	ldrb	r3, [r3, #15]	@ zero_extendqisi2
	cmp	r3, #46
	beq	.L226
.L227:
	movs	r3, #8
	strb	r3, [sp, #36]
	add	r3, sp, #28
	str	r3, [sp]
	movs	r5, #0
	strd	r5, r5, [sp, #28]
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4, #276]
	add	r3, r4, #16
	blx	r6
	strd	r5, r5, [r4, #8]
.L226:
	movs	r1, #91
	mov	r0, r4
	bl	json_test_and_skip
	cmp	r0, #0
	blt	.L192
	ldr	r1, .L329+8
	ldr	r6, [r4, #4]
	ldr	r7, [r4, #272]
	ldr	r9, .L329+12
	movs	r2, #0
	mov	r0, r4
	bl	json_append_to_path
	mov	r8, #0
.L229:
	mov	r0, r4
	bl	json_cur
	cmp	r0, #93
	mov	r1, r0
	bne	.L232
	mov	r0, r4
	bl	json_test_and_skip
	cmp	r0, #0
	blt	.L192
	adds	r3, r4, r7
	movs	r2, #0
	str	r7, [r4, #272]
	strb	r2, [r3, #16]
	ldr	r5, [r4, #280]
	cmp	r5, #0
	beq	.L225
	cbz	r7, .L235
	ldrb	r3, [r3, #15]	@ zero_extendqisi2
	cmp	r3, #46
	beq	.L225
.L235:
	ldr	r3, [r4, #4]
	subs	r6, r6, #1
	subs	r3, r3, r6
	str	r3, [sp, #20]
	movs	r3, #9
	strb	r3, [sp, #24]
	str	r6, [sp, #16]
	add	r3, sp, #16
	b	.L325
.L330:
	.align	2
.L329:
	.word	.LC12
	.word	.LC10
	.word	.LC1
	.word	.LC11
.L232:
	mov	r3, r8
	mov	r2, r9
	movs	r1, #20
	add	r0, sp, #28
	bl	snprintf
	add	r0, sp, #28
	bl	strlen
	add	r1, sp, #28
	mov	r2, r0
	mov	r0, r4
	bl	json_append_to_path
	add	fp, r4, #16
	mov	r10, r0
	mov	r0, fp
	bl	strlen
	mov	r5, r0
	add	r0, sp, #28
	bl	strlen
	adds	r5, r5, #1
	subs	r5, r5, r0
	add	r5, r5, fp
	str	r5, [r4, #8]
	add	r0, sp, #28
	bl	strlen
	subs	r0, r0, #2
	str	r0, [r4, #12]
	mov	r0, r4
	bl	json_parse_value
	cmp	r0, #0
	add	r8, r8, #1
	blt	.L192
	str	r10, [r4, #272]
	add	r10, r10, r4
	movs	r3, #0
	strb	r3, [r10, #16]
	mov	r0, r4
	bl	json_cur
	cmp	r0, #44
	ittt	eq
	ldreq	r3, [r4, #4]
	addeq	r3, r3, #1
	streq	r3, [r4, #4]
	b	.L229
.L201:
	ldr	r1, .L331
	movs	r3, #3
	movs	r2, #4
	b	.L327
.L193:
	ldr	r1, .L331+4
	movs	r3, #4
	movs	r2, #5
	b	.L327
.L196:
	mov	r0, r4
	bl	json_cur
	movs	r2, #0
	mov	r7, r0
	ldr	r1, .L331+8
	ldr	r6, [r4, #4]
	ldr	r5, [r4, #272]
	mov	r0, r4
	bl	json_append_to_path
	cmp	r7, #45
	ittt	eq
	ldreq	r3, [r4, #4]
	addeq	r3, r3, #1
	streq	r3, [r4, #4]
	ldrd	r2, r3, [r4]
	cmp	r3, r2
	bcs	.L237
	mov	r0, r3
	ldrb	r1, [r0], #1	@ zero_extendqisi2
	cmp	r2, r0
	bls	.L238
	cmp	r1, #48
	bne	.L238
	ldrb	r1, [r3, #1]	@ zero_extendqisi2
	cmp	r1, #120
	bne	.L245
	adds	r1, r3, #2
	cmp	r2, r1
	str	r1, [r4, #4]
	bls	.L237
	ldrb	r0, [r3, #2]	@ zero_extendqisi2
	bl	json_isxdigit
	cmp	r0, #0
	beq	.L200
.L240:
	ldr	r1, [r4, #4]
	cmp	r2, r1
	bhi	.L241
.L244:
	adds	r3, r4, r5
	movs	r2, #0
	str	r5, [r4, #272]
	strb	r2, [r3, #16]
	ldr	r7, [r4, #280]
	cmp	r7, #0
	beq	.L225
	cbz	r5, .L256
	ldrb	r3, [r3, #15]	@ zero_extendqisi2
	cmp	r3, #46
	beq	.L225
.L256:
	ldr	r3, [r4, #4]
	str	r6, [sp, #28]
	subs	r3, r3, r6
	str	r3, [sp, #32]
	movs	r3, #2
	strb	r3, [sp, #36]
	add	r3, sp, #28
	str	r3, [sp]
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4, #276]
	add	r3, r4, #16
	blx	r7
	b	.L326
.L241:
	ldrb	r0, [r1]	@ zero_extendqisi2
	bl	json_isxdigit
	cmp	r0, #0
	beq	.L244
	adds	r1, r1, #1
	str	r1, [r4, #4]
	b	.L240
.L238:
	subs	r1, r1, #48
	cmp	r1, #9
	bhi	.L200
.L245:
	ldr	r3, [r4, #4]
	cmp	r2, r3
	bls	.L246
	ldrb	r1, [r3]	@ zero_extendqisi2
	sub	r0, r1, #48
	cmp	r0, #9
	bls	.L247
	cmp	r1, #46
	bne	.L246
	adds	r1, r3, #1
	cmp	r2, r1
	str	r1, [r4, #4]
	bls	.L237
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	subs	r3, r3, #48
	cmp	r3, #9
	bhi	.L200
.L250:
	ldr	r3, [r4, #4]
	cmp	r2, r3
	bls	.L246
	ldrb	r1, [r3]	@ zero_extendqisi2
	subs	r1, r1, #48
	cmp	r1, #9
	bls	.L251
.L246:
	ldr	r3, [r4, #4]
	cmp	r2, r3
	bls	.L244
	ldrb	r1, [r3]	@ zero_extendqisi2
	and	r1, r1, #223
	cmp	r1, #69
	bne	.L244
	adds	r1, r3, #1
	cmp	r2, r1
	str	r1, [r4, #4]
	bls	.L237
	ldrb	r1, [r3, #1]	@ zero_extendqisi2
	cmp	r1, #43
	beq	.L252
	cmp	r1, #45
	bne	.L253
.L252:
	adds	r3, r3, #2
	str	r3, [r4, #4]
.L253:
	ldr	r3, [r4, #4]
	cmp	r2, r3
	bls	.L237
	ldrb	r3, [r3]	@ zero_extendqisi2
	subs	r3, r3, #48
	cmp	r3, #9
	bhi	.L200
.L254:
	ldr	r3, [r4, #4]
	cmp	r2, r3
	bls	.L244
	ldrb	r1, [r3]	@ zero_extendqisi2
	subs	r1, r1, #48
	cmp	r1, #9
	bhi	.L244
	adds	r3, r3, #1
	str	r3, [r4, #4]
	b	.L254
.L247:
	adds	r3, r3, #1
	str	r3, [r4, #4]
	b	.L245
.L251:
	adds	r3, r3, #1
	str	r3, [r4, #4]
	b	.L250
.L332:
	.align	2
.L331:
	.word	.LC13
	.word	.LC14
	.word	.LC1
	.size	json_parse_value, .-json_parse_value
	.section	.text.json_scanf_array_elem_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_scanf_array_elem_cb, %function
json_scanf_array_elem_cb:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	adds	r1, r0, #4
	mov	r4, r0
	mov	r0, r3
	ldr	r5, [sp, #16]
	bl	strcmp
	cbnz	r0, .L333
	ldm	r5, {r0, r1, r2}
	ldr	r3, [r4, #260]
	stm	r3, {r0, r1, r2}
	movs	r3, #1
	str	r3, [r4]
.L333:
	pop	{r3, r4, r5, pc}
	.size	json_scanf_array_elem_cb, .-json_scanf_array_elem_cb
	.section	.text.next_set_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	next_set_key, %function
next_set_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, r1
	ldr	r4, [r5, #16]
	ldr	r5, [r5, #24]
	cbz	r3, .L336
	cbz	r4, .L337
	movs	r3, #0
	strd	r3, r3, [r4]
.L337:
	cbz	r5, .L335
	bl	atoi
	str	r0, [r5]
.L335:
	pop	{r3, r4, r5, pc}
.L336:
	cbz	r4, .L340
	strd	r1, r2, [r4]
.L340:
	cmp	r5, #0
	beq	.L335
	mov	r3, #-1
	str	r3, [r5]
	b	.L335
	.size	next_set_key, .-next_set_key
	.section	.text.json_next_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_next_cb, %function
json_next_cb:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r3
	ldr	r3, [r0, #12]
	ldr	r6, [sp, #32]
	mov	r4, r0
	mov	r8, r1
	mov	r9, r2
	cmp	r3, #0
	bne	.L351
	ldr	r7, [r0, #8]
	mov	r0, r5
	bl	strlen
	cmp	r7, r0
	bge	.L351
	ldr	r0, [r4, #4]
	mov	r2, r7
	mov	r1, r5
	bl	strncmp
	cmp	r0, #0
	bne	.L351
	add	r10, r5, r7
	add	r10, r10, #1
	movs	r1, #46
	mov	r0, r10
	bl	strchr
	cbnz	r0, .L351
	movs	r1, #91
	mov	r0, r10
	bl	strchr
	cbnz	r0, .L351
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	cmp	r3, #6
	beq	.L353
	cmp	r3, #8
	bne	.L354
.L353:
	ldrb	r3, [r5, r7]	@ zero_extendqisi2
	sub	r1, r3, #91
	rsbs	r3, r1, #0
	adcs	r3, r3, r1
	mov	r2, r9
	mov	r1, r8
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	next_set_key
.L354:
	ldr	r2, [r4]
	cbz	r2, .L355
	ldr	r1, [r6]
	cmp	r2, r1
	bcs	.L351
.L355:
	cmp	r3, #7
	beq	.L356
	cmp	r3, #9
	beq	.L356
	ldrb	r3, [r5, r7]	@ zero_extendqisi2
	sub	r2, r3, #91
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
	mov	r1, r8
	mov	r2, r9
	mov	r0, r4
	bl	next_set_key
.L356:
	ldr	r3, [r4, #20]
	cbz	r3, .L357
	ldm	r6, {r0, r1, r2}
	stm	r3, {r0, r1, r2}
.L357:
	ldr	r3, [r6]
	str	r3, [r4]
	movs	r3, #1
	str	r3, [r4, #12]
.L351:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	json_next_cb, .-json_next_cb
	.section	.rodata.json_escape.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"\\\000"
.LC16:
	.ascii	"btnvfr\000"
.LC17:
	.ascii	"\\u00\000"
.LC18:
	.ascii	"0123456789abcdef\000"
	.section	.text.json_escape,"ax",%progbits
	.align	1
	.weak	json_escape
	.syntax unified
	.thumb
	.thumb_func
	.type	json_escape, %function
json_escape:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r5, #0
	mov	r4, r0
	mov	fp, r1
	str	r2, [sp, #4]
	mov	r7, r5
.L374:
	ldr	r3, [sp, #4]
	cmp	r7, r3
	bcc	.L381
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L381:
	ldrb	r6, [fp, r7]	@ zero_extendqisi2
	ldr	r10, [r4]
	cmp	r6, #34
	add	r9, fp, r7
	beq	.L375
	cmp	r6, #92
	bne	.L376
.L375:
	ldr	r1, .L387
	movs	r2, #1
	mov	r0, r4
	blx	r10
	ldr	r3, [r4]
	mov	r6, r0
	movs	r2, #1
	mov	r1, r9
.L385:
	mov	r0, r4
	blx	r3
	add	r6, r6, r0
	add	r5, r5, r6
.L377:
	adds	r7, r7, #1
	b	.L374
.L376:
	sub	r8, r6, #8
	uxtb	r3, r8
	cmp	r3, #5
	bhi	.L378
	ldr	r1, .L387
	movs	r2, #1
	mov	r0, r4
	blx	r10
	ldr	r1, .L387+4
	ldr	r3, [r4]
	mov	r6, r0
	movs	r2, #1
	add	r1, r1, r8
	b	.L385
.L378:
	ldr	r3, .L387+8
	ldrb	r3, [r3, r6]	@ zero_extendqisi2
	tst	r3, #151
	beq	.L379
	movs	r2, #1
	mov	r1, r9
	mov	r0, r4
	blx	r10
.L386:
	add	r5, r5, r0
	b	.L377
.L379:
	mov	r0, r6
	bl	json_get_utf8_char_len
	cmp	r0, #1
	mov	r8, r0
	bne	.L380
	ldr	r1, .L387+12
	movs	r2, #4
	mov	r0, r4
	blx	r10
	lsrs	r1, r6, #4
	mov	r10, #15
	udiv	r3, r1, r10
	rsb	r3, r3, r3, lsl #4
	subs	r1, r1, r3
	ldr	r3, .L387+16
	mov	r2, r8
	uxtab	r1, r3, r1
	mov	r9, r0
	ldr	r3, [r4]
	mov	r0, r4
	blx	r3
	udiv	r10, r6, r10
	ldr	r3, .L387+16
	rsb	r10, r10, r10, lsl #4
	sub	r1, r6, r10
	add	r9, r9, r0
	ldr	r6, [r4]
	mov	r2, r8
	uxtab	r1, r3, r1
	mov	r0, r4
	add	r5, r5, r9
	blx	r6
	b	.L386
.L380:
	mov	r2, r0
	mov	r1, r9
	mov	r0, r4
	blx	r10
	subs	r7, r7, #1
	add	r5, r5, r0
	add	r7, r7, r8
	b	.L377
.L388:
	.align	2
.L387:
	.word	.LC15
	.word	.LC16
	.word	_ctype_+1
	.word	.LC17
	.word	.LC18
	.size	json_escape, .-json_escape
	.section	.text.json_printer_buf,"ax",%progbits
	.align	1
	.weak	json_printer_buf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_printer_buf, %function
json_printer_buf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldrd	r3, r0, [r0, #8]
	subs	r3, r3, r0
	cmp	r3, r2
	it	cs
	movcs	r3, r2
	mov	r4, r3
	ldr	r3, [r5, #4]
	mov	r6, r2
	add	r0, r0, r3
	mov	r2, r4
	bl	memcpy
	ldr	r3, [r5, #12]
	ldr	r2, [r5, #8]
	add	r3, r3, r4
	str	r3, [r5, #12]
	cbz	r2, .L390
	cmp	r3, r2
	it	cs
	addcs	r3, r2, #-1
	ldr	r2, [r5, #4]
	movs	r1, #0
	strb	r1, [r2, r3]
.L390:
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	json_printer_buf, .-json_printer_buf
	.section	.rodata.json_vprintf.str1.1,"aMS",%progbits,1
.LC19:
	.ascii	"%llu\000"
.LC20:
	.ascii	"%lld\000"
.LC21:
	.ascii	":, \015\012\011[]{}\"\000"
.LC22:
	.ascii	"%lu\000"
.LC23:
	.ascii	"sdfFeEgGlhuIcx.*-0123456789\000"
.LC24:
	.ascii	"%.*s\000"
	.section	.text.json_vprintf,"ax",%progbits
	.align	1
	.weak	json_vprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_vprintf, %function
json_vprintf:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #76
	mov	r4, r0
	mov	r6, r1
	str	r2, [sp, #20]
	mov	r8, #0
.L396:
	ldrb	r7, [r6]	@ zero_extendqisi2
	cbnz	r7, .L444
	mov	r0, r8
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L444:
	ldr	r0, .L471
	mov	r1, r7
	bl	strchr
	mov	r5, r0
	cbz	r0, .L397
	ldr	r3, [r4]
	movs	r2, #1
.L441:
	mov	r1, r6
	mov	r0, r4
	blx	r3
	adds	r6, r6, #1
	add	r8, r8, r0
	b	.L396
.L397:
	cmp	r7, #37
	bne	.L399
	ldrb	r3, [r6, #1]	@ zero_extendqisi2
	cmp	r3, #108
	bne	.L400
	ldrb	r3, [r6, #2]	@ zero_extendqisi2
	cmp	r3, #108
	bne	.L401
	ldrb	r3, [r6, #3]	@ zero_extendqisi2
	cmp	r3, #100
	beq	.L402
	cmp	r3, #117
	bne	.L401
	ldr	r3, [sp, #20]
	adds	r3, r3, #7
	bic	r3, r3, #7
	add	r2, r3, #8
	ldrd	r0, [r3]
	str	r2, [sp, #20]
	ldr	r2, .L471+4
.L403:
	strd	r0, [sp]
	movs	r1, #21
	add	r0, sp, #48
	bl	snprintf
	add	r0, sp, #48
	bl	strlen
	ldr	r3, [r4]
	mov	r2, r0
	add	r1, sp, #48
	mov	r0, r4
	blx	r3
	mov	r9, #4
	add	r8, r8, r0
.L404:
	add	r6, r6, r9
	b	.L396
.L402:
	ldr	r3, [sp, #20]
	adds	r3, r3, #7
	bic	r3, r3, #7
	add	r2, r3, #8
	str	r2, [sp, #20]
	ldrd	r0, [r3]
	ldr	r2, .L471+8
	b	.L403
.L400:
	cmp	r3, #122
	bne	.L405
	ldrb	r3, [r6, #2]	@ zero_extendqisi2
	cmp	r3, #117
	bne	.L401
	ldr	r3, [sp, #20]
	adds	r2, r3, #4
	movs	r1, #21
	ldr	r3, [r3]
	str	r2, [sp, #20]
	add	r0, sp, #48
	ldr	r2, .L471+12
	bl	snprintf
	add	r0, sp, #48
	bl	strlen
	ldr	r3, [r4]
	mov	r2, r0
	add	r1, sp, #48
	mov	r0, r4
	blx	r3
	mov	r9, #3
	add	r8, r8, r0
	b	.L404
.L405:
	cmp	r3, #77
	beq	.L406
	bhi	.L407
	cmp	r3, #66
	beq	.L408
	cmp	r3, #72
	beq	.L409
	cmp	r3, #46
	beq	.L410
.L401:
	ldr	r1, .L471+16
	adds	r0, r6, #1
	bl	strspn
	add	r10, sp, #48
	movs	r2, #20
	mov	r1, r6
	mov	r9, r0
	add	r0, sp, #28
	bl	strlcpy
	ldr	r3, [sp, #20]
	str	r3, [sp, #24]
	add	r2, sp, #28
	movs	r1, #21
	mov	r0, r10
	bl	vsnprintf
	subs	r7, r0, #0
	bge	.L424
	movs	r7, #21
.L426:
	mov	r0, r5
	lsls	r7, r7, #1
	bl	free
	mov	r0, r7
	bl	malloc
	mov	r5, r0
	cmp	r0, #0
	beq	.L425
	ldr	r3, [sp, #20]
	str	r3, [sp, #24]
	add	r2, sp, #28
	mov	r1, r7
	bl	vsnprintf
	cmp	r0, #0
	blt	.L426
.L427:
	cmp	r9, #3
	ldr	r7, [sp, #20]
	bne	.L431
	ldr	r1, .L471+8
	add	r0, sp, #28
	bl	strcmp
	cbz	r0, .L467
	ldr	r1, .L471+4
	add	r0, sp, #28
	bl	strcmp
	cmp	r0, #0
	bne	.L431
.L467:
	adds	r7, r7, #7
	bic	r7, r7, #7
	b	.L468
.L407:
	cmp	r3, #81
	beq	.L445
	cmp	r3, #86
	bne	.L401
	ldr	r3, [sp, #20]
	ldr	r1, .L471+20
	ldr	r9, [r3, #4]
	adds	r2, r3, #4
	str	r2, [sp, #20]
	mov	r2, r3
	mov	r0, r4
	ldr	r7, [r2], #8
	ldr	r3, [r4]
	str	r2, [sp, #20]
	movs	r2, #1
	blx	r3
	add	r3, r8, r0
	str	r3, [sp, #12]
	mov	r8, #2
.L416:
	sub	r3, r8, #2
	cmp	r3, r9
	ldr	r10, [r4]
	blt	.L421
	ldr	r3, [sp, #12]
	ldr	r1, .L471+20
	add	r3, r3, r5
	movs	r2, #1
	mov	r0, r4
	mov	r8, r3
	blx	r10
	b	.L469
.L406:
	ldr	r3, [sp, #20]
	adds	r2, r3, #4
	str	r2, [sp, #20]
	ldr	r3, [r3]
	add	r1, sp, #20
	mov	r0, r4
	blx	r3
.L469:
	add	r8, r8, r0
.L470:
	mov	r9, #2
	b	.L404
.L408:
	ldr	r3, [sp, #20]
	ldr	r5, .L471+24
	adds	r2, r3, #4
	str	r2, [sp, #20]
	ldr	r2, [r3]
	ldr	r3, .L471+28
	cmp	r2, #0
	it	ne
	movne	r5, r3
	mov	r0, r5
	bl	strlen
	ldr	r3, [r4]
	mov	r2, r0
	mov	r1, r5
	mov	r0, r4
	blx	r3
	b	.L469
.L409:
	ldr	r2, [sp, #20]
	ldr	r1, .L471+20
	ldr	r10, [r2, #4]
	mov	r3, r2
	mov	r0, r4
	ldr	r5, [r3], #8
	str	r3, [sp, #20]
	movs	r2, #1
	ldr	r3, [r4]
	blx	r3
	add	fp, r8, r0
	ldr	r8, .L471+32
	add	r7, r10, #-1
	rsb	r10, r10, #1
.L414:
	add	r2, r10, r7
	cmp	r5, r2
	ldr	r3, [r4]
	bgt	.L415
	ldr	r1, .L471+20
	movs	r2, #1
	mov	r0, r4
	blx	r3
	add	r8, fp, r0
	b	.L470
.L415:
	ldrb	r1, [r7, #1]!	@ zero_extendqisi2
	movs	r2, #1
	add	r1, r8, r1, lsr #4
	mov	r0, r4
	blx	r3
	ldrb	r1, [r7]	@ zero_extendqisi2
	ldr	r3, [r4]
	and	r1, r1, #15
	add	fp, fp, r0
	movs	r2, #1
	add	r1, r1, r8
	mov	r0, r4
	blx	r3
	add	fp, fp, r0
	b	.L414
.L421:
	ldrb	r2, [r7]	@ zero_extendqisi2
	add	fp, r8, #-1
	cmp	fp, r9
	ite	lt
	ldrblt	r3, [r7, #1]	@ zero_extendqisi2
	movge	r3, #0
	lsrs	r0, r2, #2
	cmp	r8, r9
	ite	lt
	ldrblt	r1, [r7, #2]	@ zero_extendqisi2
	movge	r1, #0
	bl	b64idx
	strb	r0, [sp, #48]
	lsls	r0, r2, #4
	and	r0, r0, #48
	orr	r0, r0, r3, lsr #4
	bl	b64idx
	cmp	fp, r9
	strb	r0, [sp, #49]
	bge	.L449
	lsls	r0, r3, #2
	and	r0, r0, #60
	orr	r0, r0, r1, lsr #6
	bl	b64idx
	uxtb	r0, r0
.L419:
	cmp	r8, r9
	strb	r0, [sp, #50]
	bge	.L450
	and	r0, r1, #63
	bl	b64idx
	uxtb	r0, r0
.L420:
	strb	r0, [sp, #51]
	movs	r2, #4
	add	r1, sp, #48
	mov	r0, r4
	blx	r10
	add	r8, r8, #3
	add	r5, r5, r0
	adds	r7, r7, #3
	b	.L416
.L449:
	movs	r0, #61
	b	.L419
.L450:
	movs	r0, #61
	b	.L420
.L472:
	.align	2
.L471:
	.word	.LC21
	.word	.LC19
	.word	.LC20
	.word	.LC22
	.word	.LC23
	.word	.LC4
	.word	.LC14
	.word	.LC13
	.word	.LC18
.L410:
	ldrb	r2, [r6, #2]	@ zero_extendqisi2
	cmp	r2, #42
	bne	.L401
	ldrb	r2, [r6, #3]	@ zero_extendqisi2
	cmp	r2, #81
	bne	.L401
	ldr	r2, [sp, #20]
	adds	r1, r2, #4
	ldr	r5, [r2]
	str	r1, [sp, #20]
	mov	r9, #4
.L411:
	ldr	r2, [sp, #20]
	ldr	r7, [r4]
	adds	r1, r2, #4
	str	r1, [sp, #20]
	ldr	r10, [r2]
	cmp	r10, #0
	bne	.L422
	ldr	r1, .L473
	movs	r2, #4
	mov	r0, r4
	blx	r7
	add	r8, r8, r0
	b	.L404
.L445:
	mov	r9, #2
	b	.L411
.L422:
	cmp	r3, #81
	bne	.L423
	mov	r0, r10
	bl	strlen
	mov	r5, r0
.L423:
	ldr	r1, .L473+4
	movs	r2, #1
	mov	r0, r4
	blx	r7
	mov	r2, r5
	add	r7, r8, r0
	mov	r1, r10
	mov	r0, r4
	bl	json_escape
	ldr	r3, [r4]
	ldr	r1, .L473+4
	add	r7, r7, r0
	movs	r2, #1
	mov	r0, r4
	blx	r3
	add	r8, r7, r0
	b	.L404
.L424:
	cmp	r7, #20
	bgt	.L428
.L430:
	mov	r5, r10
	b	.L427
.L428:
	adds	r7, r7, #1
	mov	r0, r7
	bl	malloc
	mov	r5, r0
	cbnz	r0, .L429
.L425:
	movs	r3, #0
	strb	r3, [sp, #48]
	b	.L430
.L429:
	ldr	r3, [sp, #20]
	str	r3, [sp, #24]
	add	r2, sp, #28
	mov	r1, r7
	bl	vsnprintf
	b	.L427
.L431:
	ldr	r1, .L473+8
	add	r0, sp, #28
	bl	strcmp
	cbnz	r0, .L434
.L468:
	adds	r7, r7, #8
.L433:
	mov	r0, r5
	str	r7, [sp, #20]
	bl	strlen
	ldr	r3, [r4]
	mov	r2, r0
	mov	r1, r5
	mov	r0, r4
	blx	r3
	cmp	r5, r10
	add	r8, r8, r0
	add	r9, r9, #1
	beq	.L404
	mov	r0, r5
	bl	free
	b	.L404
.L434:
	add	r3, r9, #72
	add	r3, sp, r3
	ldrb	r3, [r3, #-44]	@ zero_extendqisi2
	cmp	r3, #112
	beq	.L438
	bhi	.L438
	cmp	r3, #100
	beq	.L438
	subs	r3, r3, #102
	cmp	r3, #1
	bls	.L467
.L438:
	adds	r7, r7, #4
	b	.L433
.L399:
	cmp	r7, #95
	ldr	r3, [r4]
	mov	r2, #1
	beq	.L440
	mov	r0, r7
	bl	json_isalpha
	cmp	r0, #0
	beq	.L441
.L440:
	ldr	r1, .L473+4
	mov	r0, r4
	blx	r3
	add	r5, r8, r0
	mov	r8, r6
.L442:
	ldrb	r3, [r8]	@ zero_extendqisi2
	ldr	r7, [r4]
	cmp	r3, #95
	mov	r6, r8
	add	r8, r8, #1
	beq	.L443
	mov	r0, r3
	bl	json_isalpha
	cbnz	r0, .L443
	subs	r3, r3, #48
	cmp	r3, #9
	bls	.L443
	ldr	r1, .L473+4
	movs	r2, #1
	mov	r0, r4
	blx	r7
	add	r8, r5, r0
	b	.L396
.L443:
	movs	r2, #1
	mov	r1, r6
	mov	r0, r4
	blx	r7
	add	r5, r5, r0
	b	.L442
.L474:
	.align	2
.L473:
	.word	.LC12
	.word	.LC4
	.word	.LC24
	.size	json_vprintf, .-json_vprintf
	.section	.text.json_printf,"ax",%progbits
	.align	1
	.weak	json_printf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_printf, %function
json_printf:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, lr}
	add	r2, sp, #12
	ldr	r1, [r2], #4
	str	r2, [sp, #4]
	bl	json_vprintf
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
	.size	json_printf, .-json_printf
	.section	.rodata.json_printf_array.str1.1,"aMS",%progbits,1
.LC25:
	.ascii	", \000"
.LC26:
	.ascii	"efg\000"
	.section	.text.json_printf_array,"ax",%progbits
	.align	1
	.weak	json_printf_array
	.syntax unified
	.thumb
	.thumb_func
	.type	json_printf_array, %function
json_printf_array:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r1]
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	adds	r2, r3, #4
	str	r2, [r1]
	add	r2, r3, #16
	ldrd	r6, r10, [r3]
	ldr	r8, [r3, #8]
	str	r2, [r1]
	ldr	r1, .L488
	ldr	r9, [r3, #12]
	movs	r2, #1
	mov	r5, r0
	bl	json_printf
	mov	r4, r0
	cbnz	r6, .L483
.L478:
	ldr	r1, .L488+4
	movs	r2, #1
	mov	r0, r5
	bl	json_printf
	add	r0, r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L482:
	mov	r2, fp
	mov	r1, r6
	mov	r0, sp
	bl	memcpy
	cbz	r7, .L479
	ldr	r1, .L488+8
	mov	r0, r5
	bl	json_printf
	add	r4, r4, r0
.L479:
	ldr	r1, .L488+12
	mov	r0, r9
	bl	strpbrk
	ldrd	r2, [sp]
	mov	r1, r9
	cbz	r0, .L480
	mov	r0, r5
	bl	json_printf
.L487:
	add	r4, r4, r0
	adds	r7, r7, #1
	add	r6, r6, r8
.L477:
	udiv	r3, r10, r8
	cmp	r3, r7
	bhi	.L482
	b	.L478
.L480:
	mov	r0, r5
	bl	json_printf
	b	.L487
.L483:
	cmp	r8, #8
	mov	fp, r8
	mov	r7, #0
	it	cs
	movcs	fp, #8
	b	.L477
.L489:
	.align	2
.L488:
	.word	.LC6
	.word	.LC8
	.word	.LC25
	.word	.LC26
	.size	json_printf_array, .-json_printf_array
	.section	.text.json_walk,"ax",%progbits
	.align	1
	.weak	json_walk
	.syntax unified
	.thumb
	.thumb_func
	.type	json_walk, %function
json_walk:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #292
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	mov	r2, #284
	movs	r1, #0
	add	r0, sp, #4
	add	r5, r5, r4
	bl	memset
	strd	r5, r4, [sp, #4]
	strd	r7, r6, [sp, #280]
	cbz	r4, .L493
	cmp	r5, r4
	bcc	.L493
	beq	.L494
	add	r0, sp, #4
	bl	json_parse_value
	cmp	r0, #0
	blt	.L490
	ldr	r0, [sp, #8]
	subs	r0, r0, r4
.L490:
	add	sp, sp, #292
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L493:
	mov	r0, #-1
	b	.L490
.L494:
	mvn	r0, #1
	b	.L490
	.size	json_walk, .-json_walk
	.section	.rodata.json_scanf_array_elem.str1.1,"aMS",%progbits,1
.LC27:
	.ascii	"%s[%d]\000"
	.section	.text.json_scanf_array_elem,"ax",%progbits
	.align	1
	.weak	json_scanf_array_elem
	.syntax unified
	.thumb
	.thumb_func
	.type	json_scanf_array_elem, %function
json_scanf_array_elem:
	@ args = 4, pretend = 0, frame = 264
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #276
	movs	r5, #0
	ldr	r4, [sp, #296]
	str	r4, [sp, #268]
	mov	r6, r0
	mov	r7, r1
	str	r5, [r4]	@ unaligned
	str	r5, [r4, #4]	@ unaligned
	str	r5, [r4, #8]	@ unaligned
	mov	r1, #256
	str	r3, [sp]
	add	r0, sp, #12
	mov	r3, r2
	ldr	r2, .L498
	str	r5, [sp, #8]
	bl	snprintf
	add	r3, sp, #8
	ldr	r2, .L498+4
	mov	r1, r7
	mov	r0, r6
	bl	json_walk
	ldr	r3, [sp, #8]
	cbz	r3, .L497
	ldr	r0, [r4, #4]
.L495:
	add	sp, sp, #276
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L497:
	mov	r0, #-1
	b	.L495
.L499:
	.align	2
.L498:
	.word	.LC27
	.word	json_scanf_array_elem_cb
	.size	json_scanf_array_elem, .-json_scanf_array_elem
	.section	.rodata.json_unescape.str1.1,"aMS",%progbits,1
.LC28:
	.ascii	"\"\\/bfnrt\000"
.LC29:
	.ascii	"\"\\/\010\014\012\015\011\000"
	.section	.text.json_unescape,"ax",%progbits
	.align	1
	.weak	json_unescape
	.syntax unified
	.thumb
	.thumb_func
	.type	json_unescape, %function
json_unescape:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r8, .L516
	ldr	r9, .L516+4
	mov	r5, r0
	mov	r7, r2
	add	r10, r0, r1
	add	fp, r2, r3
	mov	r4, r2
.L501:
	cmp	r5, r10
	bcc	.L510
	subs	r0, r4, r7
.L500:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L510:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #92
	bne	.L502
	adds	r6, r5, #1
	cmp	r6, r10
	bcs	.L512
	ldrb	r1, [r5, #1]	@ zero_extendqisi2
	cmp	r1, #117
	bne	.L504
	sub	r6, r10, r6
	cmp	r6, #4
	ble	.L512
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	cmp	r3, #48
	bne	.L515
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	cmp	r3, #48
	bne	.L515
	cmp	r4, fp
	bcs	.L505
	adds	r0, r5, #4
	bl	hexdec
	strb	r0, [r4]
.L505:
	adds	r6, r5, #5
.L506:
	adds	r4, r4, #1
	adds	r5, r6, #1
	b	.L501
.L504:
	ldr	r0, .L516
	bl	strchr
	cbz	r0, .L515
	cmp	r4, fp
	bcs	.L506
	sub	r0, r0, r8
	ldrb	r3, [r9, r0]	@ zero_extendqisi2
	strb	r3, [r4]
	b	.L506
.L502:
	cmp	r4, fp
	it	cc
	strbcc	r3, [r4]
	mov	r6, r5
	b	.L506
.L512:
	mvn	r0, #1
	b	.L500
.L515:
	mov	r0, #-1
	b	.L500
.L517:
	.align	2
.L516:
	.word	.LC28
	.word	.LC29
	.size	json_unescape, .-json_unescape
	.section	.text.json_scanf_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	json_scanf_cb, %function
json_scanf_cb:
	@ args = 4, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r4, r0
	ldr	r5, [sp, #88]
	ldr	r8, [r5]
	mov	r0, r3
	cmp	r8, #0
	beq	.L518
	ldr	r1, [r4, #4]
	bl	strcmp
	mov	r6, r0
	cbnz	r0, .L518
	ldr	r3, [r4, #20]
	cmp	r3, #66
	beq	.L520
	subs	r3, r3, #72
	cmp	r3, #14
	bhi	.L521
	cmp	r3, #14
	bhi	.L521
	tbb	[pc, r3]
.L523:
	.byte	(.L527-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L526-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L525-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L524-.L523)/2
	.byte	(.L521-.L523)/2
	.byte	(.L522-.L523)/2
	.p2align 1
.L520:
	ldr	r3, [r4]
	ldr	r2, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4]
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	subs	r1, r3, #3
	rsbs	r3, r1, #0
	adcs	r3, r3, r1
	strb	r3, [r2]
.L518:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L526:
	ldr	r3, [r4]
	ldr	r6, [r4, #12]
	ldr	r2, [r4, #16]
	ldr	r1, [r5, #4]
	adds	r3, r3, #1
	str	r3, [r4]
	mov	r0, r8
	mov	r3, r6
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	r3	@ indirect register sibling call
.L525:
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	ldr	r7, [r4, #12]
	cmp	r3, #5
	mov	r3, #0
	bne	.L529
	str	r3, [r7]
	b	.L518
.L529:
	ldr	r1, [r5, #4]
	mov	r2, r3
	mov	r0, r8
	bl	json_unescape
	subs	r6, r0, #0
	blt	.L518
	adds	r0, r6, #1
	bl	malloc
	mov	r2, r0
	str	r0, [r7]
	cmp	r0, #0
	beq	.L518
	ldr	r3, [r4]
	adds	r3, r3, #1
	str	r3, [r4]
	ldrd	r0, r1, [r5]
	mov	r3, r6
	bl	json_unescape
	cmp	r0, r6
	mov	r4, #0
	bne	.L530
	ldr	r3, [r7]
	strb	r4, [r3, r0]
	b	.L518
.L530:
	ldr	r0, [r7]
	bl	free
	str	r4, [r7]
	b	.L518
.L527:
	ldr	r7, [r5, #4]
	ldr	r3, [r4, #12]
	ldr	r8, [r4, #16]
	add	r7, r7, r7, lsr #31
	asrs	r7, r7, #1
	str	r7, [r3]
	adds	r0, r7, #1
	bl	malloc
	str	r0, [r8]
	cmp	r0, #0
	beq	.L518
.L531:
	cmp	r6, r7
	ldr	r9, [r8]
	blt	.L532
	movs	r3, #0
	strb	r3, [r9, r7]
.L546:
	ldr	r3, [r4]
	adds	r3, r3, #1
.L576:
	str	r3, [r4]
	b	.L518
.L532:
	ldr	r0, [r5]
	add	r0, r0, r6, lsl #1
	bl	hexdec
	strb	r0, [r9, r6]
	adds	r6, r6, #1
	b	.L531
.L522:
	ldr	r7, [r5, #4]
	ldr	r8, [r4, #12]
	movs	r3, #3
	lsls	r0, r7, #2
	sdiv	r0, r0, r3
	add	r0, r0, r3
	bl	malloc
	mov	r1, r0
	str	r0, [r8]
	cmp	r0, #0
	beq	.L518
	ldr	r2, [r5]
	adds	r5, r2, r7
	adds	r2, r2, #4
.L533:
	subs	r3, r2, #1
	cmp	r5, r3
	bhi	.L535
	ldr	r3, [r8]
	movs	r2, #0
	strb	r2, [r3, r6]
	ldr	r3, [r4, #16]
	str	r6, [r3]
	b	.L546
.L535:
	ldrb	r0, [r2, #-4]	@ zero_extendqisi2
	bl	b64rev
	mov	r9, r0
	ldrb	r0, [r2, #-3]	@ zero_extendqisi2
	bl	b64rev
	ldrb	r3, [r2, #-1]	@ zero_extendqisi2
	str	r3, [sp, #4]
	mov	r10, r0
	asr	r3, r10, #4
	orr	r3, r3, r9, lsl #2
	ldrb	r0, [r2, #-2]	@ zero_extendqisi2
	strb	r3, [r1, r6]
	ldrb	r3, [r2, #-2]	@ zero_extendqisi2
	cmp	r3, #61
	add	r7, r6, #1
	beq	.L534
	bl	b64rev
	mov	r9, r0
	asrs	r0, r0, #2
	orr	r0, r0, r10, lsl #4
	strb	r0, [r1, r7]
	ldrb	r0, [r2, #-1]	@ zero_extendqisi2
	cmp	r0, #61
	add	fp, r6, #2
	beq	.L547
	ldr	r0, [sp, #4]
	bl	b64rev
	orr	r0, r0, r9, lsl #6
	strb	r0, [r1, fp]
	adds	r7, r6, #3
.L534:
	adds	r2, r2, #4
	mov	r6, r7
	b	.L533
.L547:
	mov	r7, fp
	b	.L534
.L524:
	ldr	r3, [r4]
	ldm	r5, {r0, r1, r2}
	adds	r3, r3, #1
	str	r3, [r4]
	ldr	r3, [r4, #12]
	stm	r3, {r0, r1, r2}
	b	.L518
.L521:
	ldr	r5, [r5, #4]
	cmp	r5, #31
	bgt	.L518
	mov	r2, r5
	mov	r1, r8
	add	r0, sp, #16
	bl	memcpy
	add	r3, r5, #48
	add	r5, sp, r3
	ldr	r1, [r4, #8]
	movs	r3, #0
	strb	r3, [r5, #-32]
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	cmp	r3, #100
	beq	.L536
	cmp	r3, #108
	bne	.L537
	ldrb	r3, [r1, #2]	@ zero_extendqisi2
	cmp	r3, #100
.L578:
	beq	.L536
	cmp	r3, #117
	bne	.L540
	movs	r2, #0
	add	r1, sp, #12
	add	r0, sp, #16
	str	r2, [sp, #12]
	bl	strtoul
	b	.L581
.L537:
	cmp	r3, #105
	b	.L578
.L536:
	movs	r2, #0
	add	r1, sp, #12
	add	r0, sp, #16
	str	r2, [sp, #12]
	bl	strtol
.L581:
	ldr	r3, [sp, #12]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L518
	ldr	r3, [r4, #12]
	str	r0, [r3]
	b	.L546
.L540:
	ldr	r2, [r4, #12]
	add	r0, sp, #16
	bl	sscanf
	ldr	r3, [r4]
	add	r3, r3, r0
	b	.L576
	.size	json_scanf_cb, .-json_scanf_cb
	.section	.rodata.json_vscanf.str1.1,"aMS",%progbits,1
.LC30:
	.ascii	", \011\015\012]}\000"
.LC31:
	.ascii	": \015\012\011\000"
	.section	.text.json_vscanf,"ax",%progbits
	.align	1
	.weak	json_vscanf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_vscanf, %function
json_vscanf:
	@ args = 0, pretend = 0, frame = 312
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #316
	movs	r4, #0
	strd	r0, r1, [sp]
	add	r8, sp, #56
	mov	r5, r2
	mov	r1, r4
	movs	r2, #252
	add	r0, sp, #60
	add	r7, sp, #12
	mov	r9, r3
	str	r4, [r8]
	bl	memset
	strd	r4, r8, [sp, #32]
	strd	r7, r4, [sp, #40]
	strd	r4, r4, [sp, #48]
	ldr	fp, .L603+20
.L583:
	ldrb	r3, [r5, r4]	@ zero_extendqisi2
	add	r10, r5, r4
	cbnz	r3, .L596
	ldr	r0, [sp, #32]
	add	sp, sp, #316
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L596:
	cmp	r3, #123
	bne	.L584
	ldr	r1, .L603
	mov	r2, #256
	mov	r0, r8
	bl	strlcat
.L594:
	adds	r4, r4, #1
	b	.L583
.L584:
	cmp	r3, #125
	bne	.L586
	movs	r1, #46
	mov	r0, r8
	bl	strrchr
	cmp	r0, #0
	beq	.L594
	movs	r3, #0
	strb	r3, [r0]
	b	.L594
.L586:
	cmp	r3, #37
	bne	.L588
	mov	r6, r9
	ldr	r3, [r6], #4
	str	r3, [sp, #44]
	adds	r3, r4, #1
	adds	r0, r5, r3
	ldrb	r3, [r5, r3]	@ zero_extendqisi2
	str	r3, [sp, #52]
	subs	r3, r3, #66
	uxtb	r3, r3
	cmp	r3, #20
	bhi	.L589
	movs	r2, #1
	lsl	r3, r2, r3
	ldr	r2, .L603+4
	tst	r3, r2
	bne	.L590
	ldr	r2, .L603+8
	tst	r3, r2
	beq	.L589
.L591:
	adds	r4, r4, #2
.L592:
	ldrd	r0, r1, [sp]
	ldr	r2, .L603+12
	add	r3, sp, #32
	bl	json_walk
	mov	r9, r6
	b	.L583
.L590:
	ldr	r3, [r9, #4]
	str	r3, [sp, #48]
	add	r6, r9, #8
	b	.L591
.L589:
	ldr	r1, .L603+16
	bl	strcspn
	add	r9, r0, #1
	mov	r2, r9
	mov	r1, r10
	add	r4, r4, r9
	mov	r0, r7
	bl	memcpy
	movs	r3, #0
	adds	r0, r5, r4
	ldr	r1, .L603+16
	strb	r3, [r7, r9]
	bl	strspn
	add	r4, r4, r0
	b	.L592
.L588:
	mov	r0, r3
	bl	json_isalpha
	cbnz	r0, .L593
	mov	r0, r3
	bl	json_get_utf8_char_len
	cmp	r0, #1
	ble	.L594
.L593:
	mov	r1, fp
	mov	r0, r10
	bl	strcspn
	movs	r1, #46
	mov	r6, r0
	mov	r0, r8
	bl	strrchr
	cbz	r0, .L595
	movs	r3, #0
	strb	r3, [r0, #1]
.L595:
	mov	r0, r8
	bl	strlen
	add	r3, r8, r0
	mov	r2, r6
	mov	r1, r10
	mov	r0, r3
	bl	memcpy
	add	r4, r4, r6
	movs	r2, #0
	strb	r2, [r0, r6]
	mov	r1, fp
	adds	r0, r5, r4
	bl	strspn
	add	r4, r4, r0
	b	.L583
.L604:
	.align	2
.L603:
	.word	.LC10
	.word	1050688
	.word	294913
	.word	json_scanf_cb
	.word	.LC30
	.word	.LC31
	.size	json_vscanf, .-json_vscanf
	.section	.text.json_scanf,"ax",%progbits
	.align	1
	.weak	json_scanf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_scanf, %function
json_scanf:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, lr}
	add	r3, sp, #16
	ldr	r2, [r3], #4
	str	r3, [sp, #4]
	bl	json_vscanf
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
	.size	json_scanf, .-json_scanf
	.section	.rodata.json_vfprintf.str1.1,"aMS",%progbits,1
.LC32:
	.ascii	"wb\000"
	.section	.text.json_vfprintf,"ax",%progbits
	.align	1
	.weak	json_vfprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_vfprintf, %function
json_vfprintf:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r1
	ldr	r1, .L609
	mov	r6, r2
	bl	fopen
	mov	r4, r0
	cbz	r0, .L608
	ldr	r3, .L609+4
	mov	r1, r5
	strd	r3, r0, [sp]
	mov	r2, r6
	movs	r3, #0
	mov	r0, sp
	strd	r3, r3, [sp, #8]
	bl	json_vprintf
	mov	r1, r4
	mov	r5, r0
	movs	r0, #10
	bl	fputc
	mov	r0, r4
	bl	fclose
.L606:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L608:
	mov	r5, #-1
	b	.L606
.L610:
	.align	2
.L609:
	.word	.LC32
	.word	json_printer_file
	.size	json_vfprintf, .-json_vfprintf
	.section	.text.json_fprintf,"ax",%progbits
	.align	1
	.weak	json_fprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_fprintf, %function
json_fprintf:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, lr}
	add	r2, sp, #12
	ldr	r1, [r2], #4
	str	r2, [sp, #4]
	bl	json_vfprintf
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
	.size	json_fprintf, .-json_fprintf
	.section	.rodata.json_fread.str1.1,"aMS",%progbits,1
.LC33:
	.ascii	"rb\000"
	.section	.text.json_fread,"ax",%progbits
	.align	1
	.weak	json_fread
	.syntax unified
	.thumb
	.thumb_func
	.type	json_fread, %function
json_fread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r1, .L627
	bl	fopen
	mov	r5, r0
	cbz	r0, .L613
	movs	r2, #2
	movs	r1, #0
	bl	fseek
	mov	r7, r0
	mov	r0, r5
	cbz	r7, .L614
	bl	fclose
.L613:
	movs	r4, #0
.L612:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L614:
	bl	ftell
	subs	r6, r0, #0
	ble	.L617
	adds	r0, r6, #1
	bl	malloc
	mov	r4, r0
	cbz	r0, .L617
	mov	r2, r7
	mov	r1, r7
	mov	r0, r5
	bl	fseek
	mov	r3, r5
	mov	r2, r6
	movs	r1, #1
	mov	r0, r4
	bl	fread
	cmp	r6, r0
	beq	.L619
	mov	r0, r4
	bl	free
.L617:
	movs	r4, #0
.L620:
	mov	r0, r5
	bl	fclose
	b	.L612
.L619:
	strb	r7, [r4, r6]
	b	.L620
.L628:
	.align	2
.L627:
	.word	.LC33
	.size	json_fread, .-json_fread
	.section	.rodata.json_vsetf.str1.1,"aMS",%progbits,1
.LC34:
	.ascii	"%.*Q:\000"
.LC35:
	.ascii	"%c\000"
.LC36:
	.ascii	".[\000"
.LC37:
	.ascii	"%s\000"
	.section	.text.json_vsetf,"ax",%progbits
	.align	1
	.weak	json_vsetf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_vsetf, %function
json_vsetf:
	@ args = 8, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r5, r0
	mov	r7, r1
	mov	r4, r2
	movs	r1, #0
	movs	r2, #16
	add	r0, sp, #8
	mov	r8, r3
	bl	memset
	mov	r3, sp
	ldr	r2, .L661
	str	r7, [sp, #16]
	mov	r1, r7
	mov	r0, r5
	strd	r8, r5, [sp]
	bl	json_walk
	ldr	r3, [sp, #64]
	cmp	r3, #0
	bne	.L630
	mov	r3, r5
	ldr	r2, [sp, #20]
	ldr	r1, .L661+4
	mov	r0, r4
	bl	json_printf
	ldr	r3, [sp, #20]
	add	r3, r3, r5
	ldrb	r3, [r3, #-1]	@ zero_extendqisi2
	and	r3, r3, #223
	cmp	r3, #91
	bne	.L660
	ldr	r3, [sp, #16]
	ldr	r0, .L661+8
.L633:
	ldrb	r1, [r5, r3]	@ zero_extendqisi2
	cmp	r3, r7
	bge	.L632
	sub	r2, r1, #9
	uxtb	r2, r2
	cmp	r2, #23
	bhi	.L632
	lsr	r2, r0, r2
	lsls	r2, r2, #31
	bpl	.L660
	adds	r3, r3, #1
	b	.L633
.L632:
	cmp	r1, #44
	bne	.L660
	adds	r3, r3, #1
	str	r3, [sp, #16]
.L660:
	ldr	r2, [sp, #16]
	ldr	r1, .L661+4
	adds	r3, r5, r2
	mov	r0, r4
	subs	r2, r7, r2
	bl	json_printf
	ldrd	r3, r0, [sp, #12]
	cmp	r0, r3
	ite	le
	movle	r0, #0
	movgt	r0, #1
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L630:
	ldr	r2, [sp, #12]
	ldr	r1, .L661+4
	ldr	r6, [sp, #8]
	mov	r3, r5
	mov	r0, r4
	bl	json_printf
	mov	r10, #0
.L639:
	add	fp, r8, r6
	ldr	r1, .L661+12
	mov	r0, fp
	bl	strcspn
	subs	r9, r0, #0
	ble	.L642
	ldr	r2, [sp, #20]
	add	r2, r2, r5
	ldrb	r2, [r2, #-1]	@ zero_extendqisi2
	and	r2, r2, #223
	cmp	r2, #91
	beq	.L636
	cmp	r10, #0
	bne	.L636
	ldr	r1, .L661+16
	mov	r0, r4
	bl	json_printf
.L636:
	cmp	r6, #0
	ble	.L637
	ldrb	r2, [fp, #-1]	@ zero_extendqisi2
	cmp	r2, #46
	beq	.L637
.L642:
	ldrd	r1, r2, [sp, #64]
	mov	r0, r4
	bl	json_vprintf
	ldr	r9, .L661+32
	ldr	r10, .L661+36
	ldr	fp, .L661+40
.L638:
	ldr	r3, [sp, #8]
	cmp	r3, r6
	bge	.L660
	ldrb	r3, [r8, r6]	@ zero_extendqisi2
	cmp	r3, #46
	beq	.L646
	cmp	r3, #91
	ite	ne
	movne	r2, r10
	moveq	r2, fp
.L643:
	ldr	r1, .L661+20
	mov	r0, r4
	bl	json_printf
	subs	r6, r6, #1
	b	.L638
.L637:
	add	r6, r6, r9
	mov	r3, fp
	ldr	r1, .L661+24
	mov	r2, r9
	mov	r0, r4
	bl	json_printf
	ldrb	r3, [r8, r6]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L639
	cmp	r3, #46
	ldr	r1, .L661+28
	ite	ne
	movne	r2, #91
	moveq	r2, #123
	mov	r0, r4
	bl	json_printf
	add	r10, r10, #1
	adds	r6, r6, #1
	b	.L639
.L646:
	mov	r2, r9
	b	.L643
.L662:
	.align	2
.L661:
	.word	json_vsetf_cb
	.word	.LC24
	.word	8388627
	.word	.LC36
	.word	.LC2
	.word	.LC37
	.word	.LC34
	.word	.LC35
	.word	.LC9
	.word	.LC1
	.word	.LC8
	.size	json_vsetf, .-json_vsetf
	.section	.text.json_setf,"ax",%progbits
	.align	1
	.weak	json_setf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_setf, %function
json_setf:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r4, r5, lr}
	sub	sp, sp, #20
	add	r4, sp, #32
	ldr	r5, [r4], #4
	str	r4, [sp, #12]
	strd	r5, r4, [sp]
	bl	json_vsetf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	json_setf, .-json_setf
	.section	.text.json_prettify,"ax",%progbits
	.align	1
	.weak	json_prettify
	.syntax unified
	.thumb
	.thumb_func
	.type	json_prettify, %function
json_prettify:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #0
	strd	r3, r3, [sp, #8]
	str	r2, [sp, #4]
	add	r3, sp, #4
	ldr	r2, .L665
	bl	json_walk
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L666:
	.align	2
.L665:
	.word	prettify_cb
	.size	json_prettify, .-json_prettify
	.section	.text.json_prettify_file,"ax",%progbits
	.align	1
	.weak	json_prettify_file
	.syntax unified
	.thumb
	.thumb_func
	.type	json_prettify_file, %function
json_prettify_file:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	bl	json_fread
	mov	r8, r0
	cbnz	r0, .L668
.L670:
	mov	r5, #-1
.L669:
	mov	r0, r8
	bl	free
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L668:
	ldr	r1, .L676
	mov	r0, r6
	bl	fopen
	mov	r4, r0
	cmp	r0, #0
	beq	.L670
	ldr	r3, .L676+4
	movs	r7, #0
	strd	r3, r0, [sp]
	mov	r0, r8
	strd	r7, r7, [sp, #8]
	bl	strlen
	mov	r2, sp
	mov	r1, r0
	mov	r0, r8
	bl	json_prettify
	subs	r5, r0, #0
	bge	.L671
	mov	r0, r4
	bl	fclose
	ldr	r1, .L676
	mov	r0, r6
	bl	fopen
	mov	r2, r7
	mov	r1, r7
	mov	r4, r0
	bl	fseek
	mov	r0, r8
	bl	strlen
	mov	r3, r4
	mov	r2, r0
	movs	r1, #1
	mov	r0, r8
	bl	fwrite
.L672:
	mov	r0, r4
	bl	fclose
	b	.L669
.L671:
	mov	r1, r4
	movs	r0, #10
	bl	fputc
	b	.L672
.L677:
	.align	2
.L676:
	.word	.LC32
	.word	json_printer_file
	.size	json_prettify_file, .-json_prettify_file
	.section	.text.json_next_key,"ax",%progbits
	.align	1
	.weak	json_next_key
	.syntax unified
	.thumb
	.thumb_func
	.type	json_next_key, %function
json_next_key:
	@ args = 8, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #60
	ldrd	r7, r6, [sp, #80]
	mov	r4, r0
	mov	r5, r1
	mov	r0, r3
	cbnz	r6, .L679
	add	r6, sp, #4
.L679:
	cbnz	r7, .L680
	add	r7, sp, #16
.L680:
	strd	r2, r0, [sp, #28]
	bl	strlen
	movs	r3, #0
	strd	r3, r7, [sp, #40]
	str	r0, [sp, #36]
	ldr	r2, .L685
	str	r6, [sp, #48]
	add	r3, sp, #28
	mov	r1, r5
	mov	r0, r4
	str	sp, [sp, #52]
	bl	json_walk
	ldr	r0, [sp, #40]
	cbz	r0, .L678
	ldr	r0, [sp, #28]
.L678:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L686:
	.align	2
.L685:
	.word	json_next_cb
	.size	json_next_key, .-json_next_key
	.section	.text.json_next_elem,"ax",%progbits
	.align	1
	.weak	json_next_elem
	.syntax unified
	.thumb
	.thumb_func
	.type	json_next_elem, %function
json_next_elem:
	@ args = 8, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #60
	ldrd	r6, r7, [sp, #80]
	mov	r4, r0
	mov	r5, r1
	mov	r0, r3
	cbnz	r7, .L688
	add	r7, sp, #4
.L688:
	cbnz	r6, .L689
	mov	r6, sp
.L689:
	strd	r2, r0, [sp, #28]
	bl	strlen
	movs	r3, #0
	str	r3, [sp, #40]
	add	r3, sp, #16
	strd	r3, r7, [sp, #44]
	str	r0, [sp, #36]
	ldr	r2, .L694
	str	r6, [sp, #52]
	add	r3, sp, #28
	mov	r1, r5
	mov	r0, r4
	bl	json_walk
	ldr	r0, [sp, #40]
	cbz	r0, .L687
	ldr	r0, [sp, #28]
.L687:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L695:
	.align	2
.L694:
	.word	json_next_cb
	.size	json_next_elem, .-json_next_elem
	.section	.text.json_vasprintf,"ax",%progbits
	.align	1
	.weak	json_vasprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_vasprintf, %function
json_vasprintf:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #0
	strd	r3, r3, [sp, #4]
	mov	r2, r1
	str	r3, [sp, #12]
	mov	r1, r0
	ldr	r3, .L697
	str	r3, [sp]
	mov	r0, sp
	bl	json_vprintf
	ldr	r0, [sp, #4]
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L698:
	.align	2
.L697:
	.word	json_sprinter
	.size	json_vasprintf, .-json_vasprintf
	.section	.text.json_asprintf,"ax",%progbits
	.align	1
	.weak	json_asprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_asprintf, %function
json_asprintf:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r0, r1, r2, lr}
	add	r1, sp, #16
	ldr	r0, [r1], #4
	str	r1, [sp, #4]
	bl	json_vasprintf
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #16
	bx	lr
	.size	json_asprintf, .-json_asprintf
