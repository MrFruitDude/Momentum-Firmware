@ Main firmware build of lib/mjs/mjs_parser.c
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
	.file	"mjs_parser.c"
	.text
	.section	.text.findtok,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	findtok, %function
findtok:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r3, r0, #4
.L3:
	ldr	r0, [r3, #4]!
	cmp	r0, r1
	beq	.L1
	cmp	r0, #0
	bne	.L3
.L1:
	bx	lr
	.size	findtok, .-findtok
	.section	.text.emit_op,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emit_op, %function
emit_op:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	movs	r1, #24
	bl	emit_byte
	uxtb	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	emit_byte
	.size	emit_op, .-emit_op
	.section	.text.emit_init_offset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emit_init_offset, %function
emit_init_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	emit_byte
	.size	emit_init_offset, .-emit_init_offset
	.section	.text.ptest,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ptest, %function
ptest:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r4, r0
	ldmia	r6!, {r0, r1, r2, r3}
	sub	sp, sp, #64
	mov	r5, sp
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	mov	r0, r4
	bl	pnext
	mov	r5, sp
	mov	r6, r0
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	mov	r0, r6
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	ptest, .-ptest
	.section	.text.parse_block_or_stmt.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_block_or_stmt.constprop.0, %function
parse_block_or_stmt.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	ptest
	cmp	r0, #6
	bne	.L10
	mov	r0, r4
	movs	r1, #1
	pop	{r4, lr}
	b	parse_block
.L10:
	mov	r0, r4
	pop	{r4, lr}
	b	parse_statement
	.size	parse_block_or_stmt.constprop.0, .-parse_block_or_stmt.constprop.0
	.section	.rodata.parse_statement.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"parse error at line %d: [%.*s]\000"
.LC5:
	.ascii	"[%.*s] is not implemented\000"
	.section	.text.parse_statement,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_statement, %function
parse_statement:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r0, #36]
	cmp	r3, #221
	sub	sp, sp, #84
	mov	r4, r0
	bgt	.L12
	cmp	r3, #202
	bgt	.L13
	cmp	r3, #3
	beq	.L14
	cmp	r3, #6
	beq	.L15
.L58:
	mov	r0, r4
	bl	parse_expr
	cmp	r0, #0
	bne	.L39
	ldr	r3, [r4, #36]
	cmp	r3, #4
	bne	.L57
	mov	r0, r4
	movs	r1, #1
	bl	emit_byte
	mov	r0, r4
	bl	pnext
	b	.L58
.L13:
	subs	r3, r3, #203
	cmp	r3, #18
	bhi	.L58
	adr	r2, .L21
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L21:
	.word	.L25+1
	.word	.L17+1
	.word	.L17+1
	.word	.L24+1
	.word	.L58+1
	.word	.L58+1
	.word	.L17+1
	.word	.L17+1
	.word	.L58+1
	.word	.L58+1
	.word	.L58+1
	.word	.L23+1
	.word	.L58+1
	.word	.L22+1
	.word	.L58+1
	.word	.L17+1
	.word	.L17+1
	.word	.L58+1
	.word	.L20+1
	.p2align 1
.L12:
	subs	r3, r3, #222
	cmp	r3, #11
	bhi	.L58
	movs	r7, #1
	lsl	r1, r7, r3
	movw	r2, #661
	tst	r1, r2
	bne	.L17
	ands	r5, r1, #3136
	bne	.L18
	cmp	r3, #8
	bne	.L58
	bl	pnext
	ldr	r3, [r4, #36]
	cmp	r3, #8
	bne	.L69
	mov	r0, r4
	bl	pnext
	movs	r1, #27
	mov	r0, r4
	bl	emit_byte
	movs	r1, #31
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r6, [r4, #56]
	bl	emit_init_offset
	mov	r0, r4
	mov	r1, r5
	bl	emit_byte
	mov	r0, r4
	bl	parse_expr
	cmp	r0, #0
	bne	.L39
	ldr	r3, [r4, #36]
	cmp	r3, #9
	bne	.L69
	mov	r0, r4
	bl	pnext
	movs	r1, #7
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r5, [r4, #56]
	bl	emit_init_offset
	ldr	r3, [r4, #36]
	cmp	r3, #6
	bne	.L51
	movs	r1, #7
	mov	r0, r4
	bl	parse_statement_list
	cmp	r0, #0
	bne	.L39
	mov	r0, r4
	bl	pnext
.L52:
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	movs	r1, #33
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	subs	r3, r3, r5
	mov	r2, r5
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	movs	r1, #32
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #56]
	subs	r3, r3, #1
	subs	r3, r3, r6
	mov	r2, r6
	b	.L73
.L14:
	movs	r1, #17
.L71:
	bl	emit_byte
	mov	r0, r4
	bl	pnext
	b	.L57
.L18:
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	parse_let
.L15:
	movs	r1, #1
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	parse_block
.L20:
	mov	r6, r4
	bl	pnext
	ldmia	r6!, {r0, r1, r2, r3}
	add	r5, sp, #16
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	ldr	r3, [r4, #8]
	ldr	r2, [r4, #48]
	str	r3, [sp, #12]
	mov	r0, r4
	ldrd	fp, r10, [r4, #12]
	ldrd	r6, r5, [r4, #56]
	ldr	r9, [r4, #24]
	ldr	r8, [r4, #32]
	ldr	r7, [r2, #4]
	bl	parse_expr
	ldr	r3, [sp, #12]
	cbz	r0, .L28
	add	r2, sp, #52
	ldm	r2, {r0, r1, r2}
	strd	r3, fp, [r4, #8]
	add	r3, r4, #36
	str	r10, [r4, #16]
	str	r9, [r4, #24]
	str	r8, [r4, #32]
	stm	r3, {r0, r1, r2}
	ldr	r3, [r4, #48]
	movs	r1, #17
	str	r7, [r3, #4]
	mov	r0, r4
	strd	r6, r5, [r4, #56]
	bl	emit_byte
.L28:
	movs	r1, #34
	mov	r0, r4
	bl	emit_byte
	movs	r1, #30
.L72:
	mov	r0, r4
	bl	emit_byte
.L57:
	movs	r0, #0
	b	.L39
.L23:
	bl	pnext
	ldr	r3, [r4, #36]
	cmp	r3, #8
	beq	.L29
.L69:
	ldr	r3, [r4, #44]
	str	r3, [sp, #4]
	movs	r3, #10
	str	r3, [sp]
	ldr	r3, [r4, #12]
	ldr	r2, .L75
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
.L30:
	movs	r0, #1
	b	.L39
.L29:
	mov	r0, r4
	mov	r6, r4
	bl	pnext
	ldmia	r6!, {r0, r1, r2, r3}
	add	r5, sp, #16
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	ldr	r3, [r4, #36]
	cmp	r3, #232
	bne	.L31
	mov	r0, r4
	bl	pnext
.L31:
	ldr	r3, [r4, #36]
	cmp	r3, #202
	bne	.L59
	mov	r0, r4
	bl	pnext
	ldr	r7, [r4, #36]
	sub	r3, r7, #217
	rsbs	r7, r3, #0
	adcs	r7, r7, r3
.L32:
	add	r6, sp, #16
	ldmia	r6!, {r0, r1, r2, r3}
	mov	r5, r4
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	movs	r1, #27
	mov	r0, r4
	cmp	r7, #0
	beq	.L33
	bl	emit_byte
	ldr	r3, [r4, #36]
	cmp	r3, #232
	bne	.L34
	mov	r0, r4
	bl	pnext
	movs	r1, #11
	mov	r0, r4
	bl	emit_byte
	ldrd	r2, r1, [r4, #40]
	mov	r0, r4
	bl	emit_str
	movs	r1, #10
	mov	r0, r4
	bl	emit_byte
	movs	r1, #23
	mov	r0, r4
	bl	emit_byte
.L34:
	movs	r1, #11
	mov	r0, r4
	bl	emit_byte
	ldrd	r2, r1, [r4, #40]
	mov	r0, r4
	bl	emit_str
	ldr	r3, [r4, #36]
	cmp	r3, #202
	bne	.L69
	mov	r0, r4
	bl	pnext
	ldr	r3, [r4, #36]
	cmp	r3, #217
	bne	.L69
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_expr
	ldr	r3, [r4, #36]
	cmp	r3, #9
	bne	.L69
	mov	r0, r4
	bl	pnext
	movs	r1, #17
	mov	r0, r4
	bl	emit_byte
	movs	r1, #31
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r5, [r4, #56]
	bl	emit_init_offset
	movs	r1, #0
	mov	r0, r4
	bl	emit_byte
	movs	r1, #38
	mov	r0, r4
	bl	emit_byte
	movs	r1, #2
	mov	r0, r4
	bl	emit_byte
	movs	r1, #7
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r6, [r4, #56]
	bl	emit_init_offset
	ldr	r3, [r4, #36]
	cmp	r3, #6
	bne	.L38
	movs	r1, #7
	mov	r0, r4
	bl	parse_statement_list
	cbnz	r0, .L39
	mov	r0, r4
	bl	pnext
.L40:
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	movs	r1, #33
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	subs	r3, r3, r6
	mov	r2, r6
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	movs	r1, #32
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	subs	r3, r3, r5
	mov	r2, r5
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
.L74:
	movs	r1, #28
	b	.L72
.L59:
	movs	r7, #0
	b	.L32
.L38:
	mov	r0, r4
	bl	parse_statement
	cmp	r0, #0
	beq	.L40
.L39:
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L33:
	bl	emit_byte
	movs	r1, #31
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r7, [r4, #56]
	bl	emit_init_offset
	mov	r0, r4
	ldr	r8, [r4, #56]
	bl	emit_init_offset
	ldr	r3, [r4, #36]
	cmp	r3, #232
	mov	r0, r4
	bne	.L41
	bl	parse_let
.L67:
	cmp	r0, #0
	bne	.L39
	ldr	r3, [r4, #36]
	cmp	r3, #3
	bne	.L69
	mov	r0, r4
	bl	pnext
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	movs	r1, #4
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r9, [r4, #56]
	bl	emit_init_offset
	mov	r0, r4
	ldr	r5, [r4, #56]
	bl	parse_expr
	cmp	r0, #0
	bne	.L39
	ldr	r3, [r4, #36]
	cmp	r3, #3
	bne	.L69
	mov	r0, r4
	bl	pnext
	ldr	r10, [r4, #56]
	str	r5, [r4, #56]
	mov	r0, r4
	bl	parse_expr
	cmp	r0, #0
	bne	.L39
	ldr	r3, [r4, #36]
	cmp	r3, #9
	bne	.L69
	mov	r0, r4
	bl	pnext
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	ldr	r6, [r4, #56]
	subs	r3, r6, r5
	add	r3, r3, r10
	str	r3, [r4, #56]
	movs	r1, #7
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r10, [r4, #56]
	bl	emit_init_offset
	ldr	r3, [r4, #36]
	cmp	r3, #6
	bne	.L47
	movs	r1, #7
	mov	r0, r4
	bl	parse_statement_list
	cmp	r0, #0
	bne	.L39
	mov	r0, r4
	bl	pnext
.L48:
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	movs	r1, #33
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	sub	r3, r3, r10
	mov	r2, r10
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	subs	r3, r6, #1
	ldr	r1, [r4, #48]
	sub	r3, r3, r9
	mov	r2, r9
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	subs	r5, r5, #1
	sub	r5, r5, r8
	adds	r3, r5, r0
	mov	r2, r8
	ldr	r1, [r4, #48]
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	movs	r1, #32
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #56]
	subs	r3, r3, #1
	subs	r3, r3, r7
	mov	r2, r7
.L73:
	ldr	r1, [r4, #48]
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	b	.L74
.L41:
	bl	parse_expr
	b	.L67
.L47:
	mov	r0, r4
	bl	parse_statement
	cmp	r0, #0
	beq	.L48
	b	.L39
.L51:
	mov	r0, r4
	bl	parse_statement
	cmp	r0, #0
	beq	.L52
	b	.L39
.L25:
	movs	r1, #17
	bl	emit_byte
	movs	r1, #32
.L70:
	mov	r0, r4
	b	.L71
.L24:
	movs	r1, #33
	b	.L70
.L76:
	.align	2
.L75:
	.word	.LC4
.L22:
	bl	pnext
	ldr	r3, [r4, #36]
	cmp	r3, #8
	bne	.L69
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_expr
	cmp	r0, #0
	bne	.L39
	movs	r1, #7
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r5, [r4, #56]
	bl	emit_init_offset
	ldr	r3, [r4, #36]
	cmp	r3, #9
	bne	.L69
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_block_or_stmt.constprop.0
	cmp	r0, #0
	bne	.L39
	ldr	r3, [r4, #36]
	cmp	r3, #211
	bne	.L55
	mov	r0, r4
	bl	pnext
	movs	r1, #4
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r7, [r4, #56]
	bl	emit_init_offset
	mov	r0, r4
	movs	r1, #1
	ldr	r6, [r4, #56]
	bl	emit_byte
	mov	r0, r4
	bl	parse_block_or_stmt.constprop.0
	cmp	r0, #0
	bne	.L39
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	subs	r3, r3, r7
	mov	r2, r7
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	add	r0, r0, r6
.L56:
	subs	r0, r0, r5
	subs	r3, r0, #1
	ldr	r1, [r4, #48]
	mov	r2, r5
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	b	.L57
.L55:
	ldr	r0, [r4, #56]
	b	.L56
.L17:
	ldr	r3, [r4, #44]
	str	r3, [sp]
	ldr	r3, [r4, #40]
	ldr	r2, .L77
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	b	.L30
.L78:
	.align	2
.L77:
	.word	.LC5
	.size	parse_statement, .-parse_statement
	.section	.text.parse_statement_list,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_statement_list, %function
parse_statement_list:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	bl	pnext
	ldr	r3, [r4, #36]
	cbnz	r3, .L80
.L81:
	movs	r1, #17
	mov	r0, r4
	bl	emit_byte
	movs	r5, #0
	b	.L88
.L85:
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
.L86:
	mov	r0, r4
	bl	parse_statement
	mov	r5, r0
.L82:
	ldr	r3, [r4, #36]
	cmp	r3, #3
	beq	.L83
	cbnz	r5, .L88
	cbz	r3, .L88
	cmp	r3, r6
	bne	.L85
.L88:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L83:
	mov	r0, r4
	bl	pnext
	b	.L82
.L80:
	cmp	r3, r6
	bne	.L86
	b	.L81
	.size	parse_statement_list, .-parse_statement_list
	.section	.rodata.parse_block.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"parser stack overflow\000"
	.section	.text.parse_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_block, %function
parse_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	str	r3, [r0, #60]
	ble	.L94
	ldr	r2, .L104
	ldr	r0, [r0, #48]
	movs	r1, #1
	bl	mjs_set_errorf
.L95:
	movs	r5, #1
.L98:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L94:
	cbz	r1, .L96
	movs	r1, #27
	bl	emit_byte
.L96:
	movs	r1, #7
	mov	r0, r4
	bl	parse_statement_list
	ldr	r3, [r4, #36]
	cmp	r3, #7
	mov	r5, r0
	beq	.L97
	ldr	r3, [r4, #44]
	str	r3, [sp, #4]
	movs	r3, #10
	str	r3, [sp]
	ldr	r3, [r4, #12]
	ldr	r2, .L104+4
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	b	.L95
.L97:
	mov	r0, r4
	bl	pnext
	cmp	r6, #0
	beq	.L98
	movs	r1, #28
	mov	r0, r4
	bl	emit_byte
	b	.L98
.L105:
	.align	2
.L104:
	.word	.LC6
	.word	.LC4
	.size	parse_block, .-parse_block
	.global	__aeabi_ui2d
	.global	__aeabi_dcmpeq
	.global	__aeabi_d2lz
	.section	.text.parse_call_dot_mem.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_call_dot_mem.constprop.0, %function
parse_call_dot_mem.constprop.0:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r3, .L180
	mov	r4, r0
	ldm	r3, {r0, r1, r2, r3}
	sub	sp, sp, #32
	add	r8, sp, #16
	stm	r8, {r0, r1, r2, r3}
	ldr	r3, [r4, #36]
	ldr	r5, [r4, #48]
	cmp	r3, #225
	bgt	.L107
	cmp	r3, #211
	bgt	.L108
	cmp	r3, #200
	beq	.L109
	bgt	.L110
	cmp	r3, #8
	beq	.L111
	cmp	r3, #10
	beq	.L112
	cmp	r3, #6
	beq	.L113
.L114:
	ldr	r3, [r4, #44]
	str	r3, [sp, #4]
	movs	r3, #10
	str	r3, [sp]
	ldr	r3, [r4, #12]
	ldr	r2, .L180+4
	movs	r1, #1
	mov	r0, r5
.L175:
	bl	mjs_set_errorf
	b	.L138
.L108:
	subs	r3, r3, #212
	cmp	r3, #13
	bhi	.L114
	adr	r2, .L116
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L116:
	.word	.L120+1
	.word	.L114+1
	.word	.L114+1
	.word	.L119+1
	.word	.L114+1
	.word	.L114+1
	.word	.L114+1
	.word	.L114+1
	.word	.L118+1
	.word	.L114+1
	.word	.L114+1
	.word	.L117+1
	.word	.L114+1
	.word	.L115+1
	.p2align 1
.L110:
	cmp	r3, #201
	beq	.L121
	cmp	r3, #202
	bne	.L114
	mov	r0, r4
	ldr	r6, [r4, #32]
	bl	ptest
	movs	r1, #11
	mov	r5, r0
	mov	r0, r4
	bl	emit_byte
	ldrd	r2, r1, [r4, #40]
	mov	r0, r4
	bl	emit_str
	cmp	r6, #20
	ite	eq
	moveq	r1, #3
	movne	r1, #9
	mov	r0, r4
	bl	emit_byte
	ldr	r0, .L180+8
	mov	r1, r5
	bl	findtok
	cbnz	r0, .L126
	ldr	r0, .L180+12
	bl	findtok
	cbnz	r0, .L126
	ldr	r0, .L180+12
	mov	r1, r6
	bl	findtok
	cbnz	r0, .L126
	movs	r1, #22
	b	.L179
.L107:
	cmp	r3, #234
	bne	.L114
	movs	r1, #17
	b	.L179
.L120:
	movs	r1, #13
.L179:
	mov	r0, r4
	bl	emit_byte
.L126:
	mov	r0, r4
	bl	pnext
	b	.L124
.L115:
	movs	r1, #12
	b	.L179
.L118:
	movs	r1, #16
	b	.L179
.L109:
	ldr	r0, [r4, #44]
	movs	r1, #0
	bl	strtod
	ldr	r0, [r4, #44]
	movs	r2, #16
	movs	r1, #0
	adds	r0, r0, #2
	vmov	r6, r7, d0
	bl	strtoul
	ldr	r3, [r4, #44]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #48
	bne	.L127
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	cmp	r3, #120
	bne	.L127
	bl	__aeabi_ui2d
	mov	r6, r0
	mov	r7, r1
.L127:
	add	r0, sp, #8
	vmov	d0, r6, r7
	bl	modf
	movs	r2, #0
	vmov	r0, r1, d0
	movs	r3, #0
	bl	__aeabi_dcmpeq
	cbz	r0, .L173
	mov	r0, r4
	movs	r1, #14
	bl	emit_byte
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_d2lz
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	emit_int
	b	.L126
.L173:
	mov	r0, r4
	movs	r1, #15
	bl	emit_byte
	ldrd	r2, r1, [r4, #40]
	mov	r0, r4
	bl	emit_str
	b	.L126
.L121:
	movs	r1, #11
	mov	r0, r4
	bl	emit_byte
	movs	r3, #2
	ldr	r6, [r5, #4]
	str	r3, [sp]
	ldrd	r3, r2, [r4, #40]
	ldr	r1, [r4, #56]
	mov	r0, r5
	bl	embed_string
	ldr	r3, [r4, #56]
	ldr	r2, [r5, #4]
	add	r3, r3, r2
	subs	r3, r3, r6
	str	r3, [r4, #56]
	b	.L126
.L112:
	mov	r0, r4
	bl	pnext
	movs	r1, #19
	mov	r0, r4
	bl	emit_byte
.L133:
	ldr	r3, [r4, #36]
	cmp	r3, #11
	beq	.L126
	movs	r1, #2
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	bl	parse_expr
	mov	r5, r0
	cmp	r0, #0
	bne	.L132
	movs	r1, #25
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #36]
	cmp	r3, #4
	bne	.L133
	mov	r0, r4
	bl	pnext
	b	.L133
.L113:
	mov	r0, r4
	bl	pnext
	movs	r1, #18
	mov	r0, r4
	bl	emit_byte
.L136:
	ldr	r3, [r4, #36]
	cmp	r3, #7
	beq	.L126
	subs	r3, r3, #201
	cmp	r3, #1
	bls	.L137
.L178:
	ldr	r3, [r4, #44]
	str	r3, [sp, #4]
	movs	r3, #10
	str	r3, [sp]
	ldr	r3, [r4, #12]
	ldr	r2, .L180+4
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	mov	r0, r4
	bl	pnext
.L138:
	movs	r5, #1
	b	.L151
.L137:
	movs	r1, #2
	mov	r0, r4
	bl	emit_byte
	movs	r1, #11
	mov	r0, r4
	bl	emit_byte
	ldrd	r2, r1, [r4, #40]
	mov	r0, r4
	bl	emit_str
	movs	r1, #3
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	bl	pnext
	ldr	r3, [r4, #36]
	cmp	r3, #2
	bne	.L178
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_expr
	mov	r5, r0
	cmp	r0, #0
	bne	.L132
	movs	r1, #5
	mov	r0, r4
	bl	emit_op
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #36]
	cmp	r3, #4
	bne	.L140
	mov	r0, r4
	bl	pnext
	b	.L136
.L140:
	cmp	r3, #7
	beq	.L136
	b	.L178
.L111:
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_expr
	ldr	r3, [r4, #36]
	cmp	r3, #9
	mov	r5, r0
	beq	.L144
.L177:
	ldr	r3, [r4, #44]
	str	r3, [sp, #4]
	movs	r3, #10
	str	r3, [sp]
	b	.L176
.L181:
	.align	2
.L180:
	.word	.LANCHOR0
	.word	.LC4
	.word	s_assign_ops
	.word	s_postfix_ops
.L119:
	mov	r0, r4
	bl	pnext
	ldr	r3, [r4, #36]
	cmp	r3, #202
	bne	.L166
	ldrd	r6, r5, [r4, #40]
	movs	r1, #11
	mov	r0, r4
	bl	emit_byte
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	emit_str
	movs	r1, #10
	mov	r0, r4
	bl	emit_byte
	movs	r1, #23
	mov	r0, r4
	bl	emit_byte
	movs	r1, #11
	mov	r0, r4
	bl	emit_byte
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	emit_str
	movs	r1, #9
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	bl	pnext
	movs	r6, #1
.L145:
	movs	r1, #4
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r9, [r4, #56]
	bl	emit_init_offset
	ldr	r3, [r4, #36]
	ldr	r7, [r4, #56]
	cmp	r3, #8
	bne	.L177
	mov	r0, r4
	bl	pnext
	movs	r1, #27
	mov	r0, r4
	bl	emit_byte
	movs	r5, #0
	mov	r10, r5
.L147:
	ldr	r3, [r4, #36]
	cmp	r3, #9
	bne	.L150
	mov	r0, r4
	bl	pnext
	movs	r1, #0
	mov	r0, r4
	bl	parse_block
	mov	r5, r0
	cmp	r0, #0
	bne	.L151
	movs	r1, #30
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	sub	r3, r3, r9
	mov	r2, r9
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	movs	r1, #20
	mov	r9, r0
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #56]
	subs	r3, r3, #1
	subs	r3, r3, r7
	sub	r2, r3, r9
	mov	r0, r4
	mov	r3, r5
	bl	emit_int
	cbz	r6, .L124
	movs	r1, #5
	mov	r0, r4
	bl	emit_op
.L124:
	ldr	r7, .L182
	ldr	r9, .L182+8
.L153:
	ldr	r6, [r4, #36]
	mov	r0, r8
	mov	r1, r6
	bl	findtok
	mov	r5, r0
	cmp	r0, #0
	beq	.L151
	cmp	r6, #10
	bne	.L154
	mov	r0, r4
	ldr	r10, [r4, #32]
	bl	pnext
	mov	r0, r4
	bl	parse_expr
	mov	r5, r0
	cbnz	r0, .L151
	movs	r1, #3
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #36]
	cmp	r3, #11
	beq	.L155
	ldr	r3, [r4, #44]
	strd	r6, r3, [sp]
.L176:
	ldr	r3, [r4, #12]
	ldr	r2, .L182+4
	ldr	r0, [r4, #48]
	movs	r1, #1
	b	.L175
.L166:
	movs	r6, #0
	b	.L145
.L150:
	cmp	r3, #202
	bne	.L177
	movs	r1, #26
	mov	r0, r4
	bl	emit_byte
	mov	r3, r10
	mov	r2, r5
	mov	r0, r4
	bl	emit_int
	ldrd	r2, r1, [r4, #40]
	mov	r0, r4
	bl	emit_str
	mov	r0, r4
	bl	ptest
	cmp	r0, #4
	bne	.L149
	mov	r0, r4
	bl	pnext
.L149:
	mov	r0, r4
	bl	pnext
	adds	r5, r5, #1
	adc	r10, r10, #0
	b	.L147
.L117:
	movs	r1, #21
	b	.L179
.L132:
	mov	r0, r4
	bl	pnext
.L151:
	mov	r0, r5
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L144:
	mov	r0, r4
	bl	pnext
	cmp	r5, #0
	bne	.L151
	b	.L124
.L155:
	mov	r0, r4
	bl	pnext
	ldr	r1, [r4, #36]
	mov	r0, r7
	bl	findtok
	cmp	r0, #0
	bne	.L153
	mov	r0, r9
	bl	findtok
	cmp	r0, #0
	bne	.L153
	ldr	r0, .L182+8
	mov	r1, r10
	bl	findtok
	cmp	r0, #0
	bne	.L153
	movs	r1, #22
	mov	r0, r4
	bl	emit_byte
	b	.L153
.L154:
	cmp	r6, #8
	bne	.L159
	mov	r0, r4
	bl	pnext
	movs	r1, #37
	mov	r0, r4
	bl	emit_byte
.L161:
	ldr	r3, [r4, #36]
	cmp	r3, #9
	bne	.L162
	movs	r1, #29
	mov	r0, r4
	bl	emit_byte
	ldr	r3, [r4, #36]
	cmp	r3, #9
	bne	.L177
	mov	r0, r4
	bl	pnext
	b	.L153
.L162:
	mov	r0, r4
	bl	parse_expr
	mov	r5, r0
	cmp	r0, #0
	bne	.L151
	ldr	r3, [r4, #36]
	cmp	r3, #4
	bne	.L161
	mov	r0, r4
	bl	pnext
	b	.L161
.L159:
	cmp	r6, #20
	bne	.L153
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_call_dot_mem.constprop.0
	mov	r5, r0
	cmp	r0, #0
	beq	.L153
	b	.L151
.L183:
	.align	2
.L182:
	.word	s_assign_ops
	.word	.LC4
	.word	s_postfix_ops
	.size	parse_call_dot_mem.constprop.0, .-parse_call_dot_mem.constprop.0
	.section	.text.parse_unary.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_unary.constprop.0, %function
parse_unary.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, [r0, #36]
	mov	r4, r0
	mov	r1, r5
	ldr	r0, .L200
	bl	findtok
	cbz	r0, .L194
	mov	r0, r4
	bl	pnext
	ldr	r1, [r4, #36]
	ldr	r0, .L200
	bl	findtok
	cbz	r0, .L185
	mov	r0, r4
	bl	parse_unary.constprop.0
	cbz	r0, .L187
.L186:
	pop	{r3, r4, r5, pc}
.L194:
	mov	r5, r0
.L185:
	mov	r0, r4
	bl	parse_call_dot_mem.constprop.0
	cmp	r0, #0
	bne	.L186
	ldr	r3, [r4, #36]
	sub	r2, r3, #28
	cmp	r2, #1
	bhi	.L187
	cmp	r3, #29
	mov	r0, r4
	ite	ne
	movne	r1, #53
	moveq	r1, #52
	bl	emit_op
	mov	r0, r4
	bl	pnext
.L187:
	cbnz	r5, .L191
.L193:
	movs	r0, #0
	b	.L186
.L191:
	cmp	r5, #14
	beq	.L196
	cmp	r5, #13
	it	eq
	moveq	r5, #50
.L192:
	mov	r1, r5
	mov	r0, r4
	bl	emit_op
	b	.L193
.L196:
	movs	r5, #51
	b	.L192
.L201:
	.align	2
.L200:
	.word	s_unary_ops
	.size	parse_unary.constprop.0, .-parse_unary.constprop.0
	.section	.text.parse_mul_div_rem,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_mul_div_rem, %function
parse_mul_div_rem:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r3, .L212
	mov	r4, r0
	mov	r7, r1
	ldm	r3, {r0, r1, r2, r3}
	sub	sp, sp, #20
	mov	r6, sp
	stm	r6, {r0, r1, r2, r3}
	ldr	r3, [r4, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	str	r3, [r4, #60]
	ble	.L203
	ldr	r2, .L212+4
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L204:
	ldr	r3, [r4, #60]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [r4, #60]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L203:
	mov	r0, r4
	bl	parse_unary.constprop.0
	mov	r5, r0
	cmp	r0, #0
	bne	.L204
	cbz	r7, .L205
	mov	r1, r7
	mov	r0, r4
	bl	emit_op
.L205:
	ldr	r7, [r4, #36]
	mov	r0, r6
	mov	r1, r7
	bl	findtok
	cmp	r0, #0
	beq	.L204
	mov	r0, r4
	bl	pnext
	mov	r1, r7
	mov	r0, r4
	bl	parse_mul_div_rem
	mov	r5, r0
	b	.L204
.L213:
	.align	2
.L212:
	.word	.LANCHOR0+16
	.word	.LC6
	.size	parse_mul_div_rem, .-parse_mul_div_rem
	.section	.text.parse_plus_minus,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_plus_minus, %function
parse_plus_minus:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r3, .L224
	mov	r4, r0
	mov	r7, r1
	ldm	r3, {r0, r1, r2}
	ldr	r3, [r4, #60]
	sub	sp, sp, #20
	adds	r3, r3, #1
	add	r6, sp, #4
	cmp	r3, #512
	stm	r6, {r0, r1, r2}
	str	r3, [r4, #60]
	ble	.L215
	ldr	r2, .L224+4
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L216:
	ldr	r3, [r4, #60]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [r4, #60]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L215:
	movs	r1, #0
	mov	r0, r4
	bl	parse_mul_div_rem
	mov	r5, r0
	cmp	r0, #0
	bne	.L216
	cbz	r7, .L217
	mov	r1, r7
	mov	r0, r4
	bl	emit_op
.L217:
	ldr	r7, [r4, #36]
	mov	r0, r6
	mov	r1, r7
	bl	findtok
	cmp	r0, #0
	beq	.L216
	mov	r0, r4
	bl	pnext
	mov	r1, r7
	mov	r0, r4
	bl	parse_plus_minus
	mov	r5, r0
	b	.L216
.L225:
	.align	2
.L224:
	.word	.LANCHOR0+32
	.word	.LC6
	.size	parse_plus_minus, .-parse_plus_minus
	.section	.text.parse_shifts,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_shifts, %function
parse_shifts:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r3, .L236
	mov	r4, r0
	mov	r7, r1
	ldm	r3, {r0, r1, r2, r3}
	sub	sp, sp, #20
	mov	r6, sp
	stm	r6, {r0, r1, r2, r3}
	ldr	r3, [r4, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	str	r3, [r4, #60]
	ble	.L227
	ldr	r2, .L236+4
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L228:
	ldr	r3, [r4, #60]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [r4, #60]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L227:
	movs	r1, #0
	mov	r0, r4
	bl	parse_plus_minus
	mov	r5, r0
	cmp	r0, #0
	bne	.L228
	cbz	r7, .L229
	mov	r1, r7
	mov	r0, r4
	bl	emit_op
.L229:
	ldr	r7, [r4, #36]
	mov	r0, r6
	mov	r1, r7
	bl	findtok
	cmp	r0, #0
	beq	.L228
	mov	r0, r4
	bl	pnext
	mov	r1, r7
	mov	r0, r4
	bl	parse_shifts
	mov	r5, r0
	b	.L228
.L237:
	.align	2
.L236:
	.word	.LANCHOR0+44
	.word	.LC6
	.size	parse_shifts, .-parse_shifts
	.section	.text.parse_comparison,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_comparison, %function
parse_comparison:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	str	r3, [r0, #60]
	ble	.L239
	ldr	r2, .L248
	ldr	r0, [r0, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L240:
	ldr	r3, [r4, #60]
	subs	r3, r3, #1
	str	r3, [r4, #60]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L239:
	movs	r1, #0
	bl	parse_shifts
	mov	r5, r0
	cmp	r0, #0
	bne	.L240
	cbz	r6, .L241
	mov	r1, r6
	mov	r0, r4
	bl	emit_op
.L241:
	ldr	r6, [r4, #36]
	ldr	r0, .L248+4
	mov	r1, r6
	bl	findtok
	cmp	r0, #0
	beq	.L240
	mov	r0, r4
	bl	pnext
	mov	r1, r6
	mov	r0, r4
	bl	parse_comparison
	mov	r5, r0
	b	.L240
.L249:
	.align	2
.L248:
	.word	.LC6
	.word	s_comparison_ops
	.size	parse_comparison, .-parse_comparison
	.section	.text.parse_equality,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_equality, %function
parse_equality:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	str	r3, [r0, #60]
	ble	.L251
	ldr	r2, .L260
	ldr	r0, [r0, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L252:
	ldr	r3, [r4, #60]
	subs	r3, r3, #1
	str	r3, [r4, #60]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L251:
	movs	r1, #0
	bl	parse_comparison
	mov	r5, r0
	cmp	r0, #0
	bne	.L252
	cbz	r6, .L253
	mov	r1, r6
	mov	r0, r4
	bl	emit_op
.L253:
	ldr	r6, [r4, #36]
	ldr	r0, .L260+4
	mov	r1, r6
	bl	findtok
	cmp	r0, #0
	beq	.L252
	mov	r0, r4
	bl	pnext
	mov	r1, r6
	mov	r0, r4
	bl	parse_equality
	mov	r5, r0
	b	.L252
.L261:
	.align	2
.L260:
	.word	.LC6
	.word	s_equality_ops
	.size	parse_equality, .-parse_equality
	.section	.text.parse_bitwise_and,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_bitwise_and, %function
parse_bitwise_and:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #17
	mov	r6, r1
	movs	r1, #0
	strd	r3, r1, [sp]
	ldr	r3, [r0, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	mov	r4, r0
	str	r3, [r0, #60]
	ble	.L263
	ldr	r2, .L272
	ldr	r0, [r0, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L264:
	ldr	r3, [r4, #60]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [r4, #60]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L263:
	bl	parse_equality
	mov	r5, r0
	cmp	r0, #0
	bne	.L264
	cbz	r6, .L265
	mov	r1, r6
	mov	r0, r4
	bl	emit_op
.L265:
	ldr	r6, [r4, #36]
	mov	r0, sp
	mov	r1, r6
	bl	findtok
	cmp	r0, #0
	beq	.L264
	mov	r0, r4
	bl	pnext
	mov	r1, r6
	mov	r0, r4
	bl	parse_bitwise_and
	mov	r5, r0
	b	.L264
.L273:
	.align	2
.L272:
	.word	.LC6
	.size	parse_bitwise_and, .-parse_bitwise_and
	.section	.text.parse_bitwise_xor,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_bitwise_xor, %function
parse_bitwise_xor:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #19
	mov	r6, r1
	movs	r1, #0
	strd	r3, r1, [sp]
	ldr	r3, [r0, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	mov	r4, r0
	str	r3, [r0, #60]
	ble	.L275
	ldr	r2, .L284
	ldr	r0, [r0, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L276:
	ldr	r3, [r4, #60]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [r4, #60]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L275:
	bl	parse_bitwise_and
	mov	r5, r0
	cmp	r0, #0
	bne	.L276
	cbz	r6, .L277
	mov	r1, r6
	mov	r0, r4
	bl	emit_op
.L277:
	ldr	r6, [r4, #36]
	mov	r0, sp
	mov	r1, r6
	bl	findtok
	cmp	r0, #0
	beq	.L276
	mov	r0, r4
	bl	pnext
	mov	r1, r6
	mov	r0, r4
	bl	parse_bitwise_xor
	mov	r5, r0
	b	.L276
.L285:
	.align	2
.L284:
	.word	.LC6
	.size	parse_bitwise_xor, .-parse_bitwise_xor
	.section	.text.parse_bitwise_or,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_bitwise_or, %function
parse_bitwise_or:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #18
	mov	r6, r1
	movs	r1, #0
	strd	r3, r1, [sp]
	ldr	r3, [r0, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	mov	r4, r0
	str	r3, [r0, #60]
	ble	.L287
	ldr	r2, .L296
	ldr	r0, [r0, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L288:
	ldr	r3, [r4, #60]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [r4, #60]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L287:
	bl	parse_bitwise_xor
	mov	r5, r0
	cmp	r0, #0
	bne	.L288
	cbz	r6, .L289
	mov	r1, r6
	mov	r0, r4
	bl	emit_op
.L289:
	ldr	r6, [r4, #36]
	mov	r0, sp
	mov	r1, r6
	bl	findtok
	cmp	r0, #0
	beq	.L288
	mov	r0, r4
	bl	pnext
	mov	r1, r6
	mov	r0, r4
	bl	parse_bitwise_or
	mov	r5, r0
	b	.L288
.L297:
	.align	2
.L296:
	.word	.LC6
	.size	parse_bitwise_or, .-parse_bitwise_or
	.section	.text.parse_logical_and.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_logical_and.constprop.0, %function
parse_logical_and.constprop.0:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #42
	movs	r1, #0
	strd	r3, r1, [sp]
	ldr	r3, [r0, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	mov	r4, r0
	str	r3, [r0, #60]
	ble	.L299
	ldr	r2, .L308
	ldr	r0, [r0, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L300:
	ldr	r3, [r4, #60]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [r4, #60]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L299:
	bl	parse_bitwise_or
	mov	r5, r0
	cmp	r0, #0
	bne	.L300
	ldr	r1, [r4, #36]
	mov	r0, sp
	bl	findtok
	cmp	r0, #0
	beq	.L300
	movs	r1, #8
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r6, [r4, #56]
	bl	emit_init_offset
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_logical_and.constprop.0
	cbnz	r0, .L304
	cmp	r6, #0
	beq	.L300
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	subs	r3, r3, r6
	mov	r2, r6
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	b	.L300
.L304:
	mov	r5, r0
	b	.L300
.L309:
	.align	2
.L308:
	.word	.LC6
	.size	parse_logical_and.constprop.0, .-parse_logical_and.constprop.0
	.section	.text.parse_logical_or.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_logical_or.constprop.0, %function
parse_logical_or.constprop.0:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #0
	movs	r2, #43
	strd	r2, r3, [sp]
	ldr	r3, [r0, #60]
	adds	r3, r3, #1
	cmp	r3, #512
	mov	r4, r0
	str	r3, [r0, #60]
	ble	.L311
	ldr	r2, .L320
	ldr	r0, [r0, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L312:
	ldr	r3, [r4, #60]
	mov	r0, r5
	subs	r3, r3, #1
	str	r3, [r4, #60]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L311:
	bl	parse_logical_and.constprop.0
	mov	r5, r0
	cmp	r0, #0
	bne	.L312
	ldr	r1, [r4, #36]
	mov	r0, sp
	bl	findtok
	cmp	r0, #0
	beq	.L312
	movs	r1, #6
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r6, [r4, #56]
	bl	emit_init_offset
	movs	r1, #1
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_logical_or.constprop.0
	cbnz	r0, .L316
	cmp	r6, #0
	beq	.L312
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	subs	r3, r3, r6
	mov	r2, r6
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	b	.L312
.L316:
	mov	r5, r0
	b	.L312
.L321:
	.align	2
.L320:
	.word	.LC6
	.size	parse_logical_or.constprop.0, .-parse_logical_or.constprop.0
	.section	.text.parse_ternary.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_ternary.constprop.0, %function
parse_ternary.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	bl	parse_logical_or.constprop.0
	mov	r5, r0
	cbnz	r0, .L323
	ldr	r3, [r4, #36]
	cmp	r3, #21
	bne	.L323
	mov	r0, r4
	bl	pnext
	movs	r1, #7
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r7, [r4, #56]
	bl	emit_init_offset
	mov	r0, r4
	bl	parse_ternary.constprop.0
	cmp	r0, #0
	bne	.L327
	movs	r1, #4
	mov	r0, r4
	bl	emit_byte
	mov	r0, r4
	ldr	r8, [r4, #56]
	bl	emit_init_offset
	movs	r1, #1
	mov	r0, r4
	ldr	r6, [r4, #56]
	bl	emit_byte
	ldr	r3, [r4, #36]
	cmp	r3, #2
	beq	.L325
	ldr	r3, [r4, #44]
	str	r3, [sp, #4]
	movs	r3, #10
	str	r3, [sp]
	ldr	r3, [r4, #12]
	ldr	r2, .L328
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r5, #1
.L323:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L325:
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_ternary.constprop.0
	cbnz	r0, .L327
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #48]
	subs	r3, r3, #1
	sub	r3, r3, r8
	mov	r2, r8
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	subs	r6, r6, #1
	subs	r6, r6, r7
	adds	r3, r6, r0
	ldr	r1, [r4, #48]
	mov	r2, r7
	mov	r0, r4
	bl	mjs_bcode_insert_offset
	b	.L323
.L327:
	mov	r5, r0
	b	.L323
.L329:
	.align	2
.L328:
	.word	.LC4
	.size	parse_ternary.constprop.0, .-parse_ternary.constprop.0
	.section	.text.parse_assignment.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_assignment.constprop.0, %function
parse_assignment.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bl	parse_ternary.constprop.0
	mov	r5, r0
	cbnz	r0, .L331
	ldr	r6, [r4, #36]
	ldr	r0, .L337
	mov	r1, r6
	bl	findtok
	cbz	r0, .L331
	mov	r0, r4
	bl	pnext
	mov	r0, r4
	bl	parse_assignment.constprop.0
	cbnz	r0, .L333
	mov	r1, r6
	mov	r0, r4
	bl	emit_op
.L331:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L333:
	mov	r5, r0
	b	.L331
.L338:
	.align	2
.L337:
	.word	s_assign_ops
	.size	parse_assignment.constprop.0, .-parse_assignment.constprop.0
	.section	.text.parse_expr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_expr, %function
parse_expr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	parse_assignment.constprop.0
	.size	parse_expr, .-parse_expr
	.section	.text.parse_let,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_let, %function
parse_let:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #36]
	cmp	r3, #228
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	beq	.L341
	subs	r3, r3, #232
	cmp	r3, #1
	bls	.L341
	ldr	r3, [r0, #44]
	str	r3, [sp, #4]
.L354:
	movs	r3, #10
	str	r3, [sp]
	ldr	r3, [r4, #12]
	ldr	r2, .L355
	ldr	r0, [r4, #48]
	movs	r1, #1
	bl	mjs_set_errorf
	movs	r0, #1
.L342:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L341:
	mov	r0, r4
	bl	pnext
.L348:
	ldr	r3, [r4, #36]
	cmp	r3, #202
	ldrd	r7, r5, [r4, #40]
	beq	.L343
	str	r5, [sp, #4]
	b	.L354
.L343:
	mov	r0, r4
	bl	pnext
	movs	r1, #11
	mov	r0, r4
	bl	emit_byte
	mov	r2, r7
	mov	r1, r5
	mov	r0, r4
	bl	emit_str
	movs	r1, #10
	mov	r0, r4
	bl	emit_byte
	movs	r1, #23
	mov	r0, r4
	bl	emit_byte
	ldr	r6, [r4, #36]
	cmp	r6, #5
	bne	.L345
	mov	r0, r4
	bl	pnext
	movs	r1, #11
	mov	r0, r4
	bl	emit_byte
	mov	r2, r7
	mov	r1, r5
	mov	r0, r4
	bl	emit_str
	mov	r0, r4
	movs	r1, #9
	bl	emit_byte
	mov	r0, r4
	bl	parse_expr
	cmp	r0, #0
	bne	.L342
	mov	r1, r6
	mov	r0, r4
	bl	emit_op
.L346:
	ldr	r3, [r4, #36]
	cmp	r3, #4
	bne	.L347
	mov	r0, r4
	movs	r1, #1
	bl	emit_byte
	mov	r0, r4
	bl	pnext
.L347:
	ldr	r0, [r4, #36]
	cmp	r0, #3
	beq	.L349
	cmp	r0, #0
	bne	.L348
	b	.L342
.L345:
	movs	r1, #17
	mov	r0, r4
	bl	emit_byte
	b	.L346
.L349:
	movs	r0, #0
	b	.L342
.L356:
	.align	2
.L355:
	.word	.LC4
	.size	parse_let, .-parse_let
	.section	.text.mjs_parse,"ax",%progbits
	.align	1
	.global	mjs_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_parse, %function
mjs_parse:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r2
	sub	sp, sp, #68
	mov	r2, sp
	mov	r6, r0
	bl	pinit
	ldr	r3, [r4, #4]
	str	r3, [sp, #56]
	movs	r1, #36
	mov	r0, sp
	str	r4, [sp, #48]
	bl	emit_byte
	ldr	r0, [sp, #48]
	movs	r2, #12
	movs	r1, #0
	ldr	r5, [r0, #4]
	bl	mbuf_append
	mov	r0, r6
	bl	strlen
	mov	r1, r6
	adds	r2, r0, #1
	ldr	r0, [sp, #48]
	bl	mbuf_append
	ldr	r1, [sp, #48]
	ldr	r3, [r1, #4]
	subs	r2, r3, r5
	ldr	r3, [r1]
	add	r3, r3, r5
	movs	r1, #0
	str	r2, [r3, #4]	@ unaligned
	ldr	r3, [sp, #48]
	ldr	r3, [r3, #4]
	mov	r0, sp
	strd	r3, r3, [sp, #52]
	bl	parse_statement_list
	movs	r1, #35
	mov	r7, r0
	mov	r0, sp
	bl	emit_byte
	ldr	r1, [sp, #48]
	ldr	r3, [r1, #4]
	subs	r2, r3, r5
	ldr	r3, [r1]
	add	r3, r3, r5
	str	r2, [r3, #8]	@ unaligned
	ldr	r8, [sp, #24]
	asr	r9, r8, #31
	mov	r1, r9
	mov	r0, r8
	bl	cs_varint_llen
	mov	r6, r0
	ldr	r0, [sp, #48]
	ldr	r1, [r0, #8]
	add	r1, r1, r6
	bl	mbuf_resize
	ldr	r3, [sp, #48]
	ldrd	r1, r2, [r3]
	mov	r0, r8
	add	r2, r2, r1
	mov	r3, r6
	mov	r1, r9
	bl	cs_varint_encode
	ldr	r0, [sp, #48]
	ldr	r3, [r0, #4]
	add	r3, r3, r6
	ldrd	r1, r2, [sp, #20]
	str	r3, [r0, #4]
	bl	mbuf_append
	ldr	r2, [sp, #48]
	ldr	r3, [r2, #4]
	ldr	r2, [r2]
	subs	r3, r3, r5
	add	r0, sp, #20
	str	r3, [r2, r5]	@ unaligned
	bl	mbuf_free
	mov	r0, r4
	cbnz	r7, .L358
	bl	mjs_bcode_commit
.L359:
	mov	r0, r7
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L358:
	bl	mbuf_free
	b	.L359
	.size	mjs_parse, .-mjs_parse
	.section	.rodata.s_assign_ops,"a"
	.align	2
	.type	s_assign_ops, %object
	.size	s_assign_ops, 52
s_assign_ops:
	.word	5
	.word	30
	.word	31
	.word	32
	.word	33
	.word	36
	.word	46
	.word	47
	.word	49
	.word	34
	.word	37
	.word	35
	.word	0
	.section	.rodata.s_equality_ops,"a"
	.align	2
	.type	s_equality_ops, %object
	.size	s_equality_ops, 20
s_equality_ops:
	.word	38
	.word	39
	.word	44
	.word	45
	.word	0
	.section	.rodata.s_postfix_ops,"a"
	.align	2
	.type	s_postfix_ops, %object
	.size	s_postfix_ops, 12
s_postfix_ops:
	.word	29
	.word	28
	.word	0
	.section	.rodata.s_comparison_ops,"a"
	.align	2
	.type	s_comparison_ops, %object
	.size	s_comparison_ops, 20
s_comparison_ops:
	.word	24
	.word	40
	.word	25
	.word	41
	.word	0
	.section	.rodata.s_unary_ops,"a"
	.align	2
	.type	s_unary_ops, %object
	.size	s_unary_ops, 32
s_unary_ops:
	.word	22
	.word	23
	.word	29
	.word	28
	.word	227
	.word	14
	.word	13
	.word	0
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC3:
	.word	20
	.word	8
	.word	10
	.word	0
.LC2:
	.word	12
	.word	15
	.word	16
	.word	0
.LC1:
	.word	13
	.word	14
	.word	0
.LC0:
	.word	26
	.word	27
	.word	48
	.word	0
