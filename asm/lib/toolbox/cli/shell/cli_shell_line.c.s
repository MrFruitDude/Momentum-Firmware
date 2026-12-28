@ Main firmware build of lib/toolbox/cli/shell/cli_shell_line.c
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
	.file	"cli_shell_line.c"
	.text
	.section	.rodata.cli_shell_line_input_left_right.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\033[1C\000"
.LC1:
	.ascii	"\033[1D\000"
.LC2:
	.ascii	"%s\000"
	.section	.text.cli_shell_line_input_left_right,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_left_right, %function
cli_shell_line_input_left_right:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r1]
	strh	r0, [sp, #4]	@ movhi
	adds	r3, r3, #2
	mov	r4, r1
	ubfx	r0, r0, #8, #8
	cmp	r0, #130
	ldr	r0, [r1, r3, lsl #2]
	ite	ne
	movne	r5, #-1
	moveq	r5, #1
	bl	furi_string_size
	ldr	r2, [r4, #4]
	adds	r3, r2, r5
	bic	r3, r3, r3, asr #31
	cmp	r3, r0
	it	ge
	movge	r3, r0
	cmp	r2, r3
	beq	.L3
	str	r3, [r4, #4]
	ldr	r1, .L7
	ldr	r3, .L7+4
	ldr	r0, .L7+8
	cmp	r5, #1
	it	eq
	moveq	r1, r3
	bl	printf
	ldr	r3, .L7+12
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
.L3:
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L8:
	.align	2
.L7:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.word	_impure_ptr
	.size	cli_shell_line_input_left_right, .-cli_shell_line_input_left_right
	.section	.text.cli_shell_line_alloc,"ax",%progbits
	.align	1
	.global	cli_shell_line_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_alloc, %function
cli_shell_line_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #60
	bl	malloc
	str	r5, [r0, #52]
	mov	r4, r0
	bl	furi_string_alloc
	movs	r3, #1
	str	r0, [r4, #8]
	str	r3, [r4, #48]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	cli_shell_line_alloc, .-cli_shell_line_alloc
	.section	.text.cli_shell_line_free,"ax",%progbits
	.align	1
	.global	cli_shell_line_free
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_free, %function
cli_shell_line_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	adds	r6, r0, #4
	movs	r5, #0
.L11:
	ldr	r3, [r4, #48]
	cmp	r3, r5
	bhi	.L12
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
.L12:
	ldr	r0, [r6, #4]!
	bl	furi_string_free
	adds	r5, r5, #1
	b	.L11
	.size	cli_shell_line_free, .-cli_shell_line_free
	.section	.text.cli_shell_line_get_selected,"ax",%progbits
	.align	1
	.global	cli_shell_line_get_selected
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_get_selected, %function
cli_shell_line_get_selected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	adds	r3, r3, #2
	ldr	r0, [r0, r3, lsl #2]
	bx	lr
	.size	cli_shell_line_get_selected, .-cli_shell_line_get_selected
	.section	.text.cli_shell_line_get_editing,"ax",%progbits
	.align	1
	.global	cli_shell_line_get_editing
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_get_editing, %function
cli_shell_line_get_editing:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	cli_shell_line_get_editing, .-cli_shell_line_get_editing
	.section	.rodata.cli_shell_line_format_prompt.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"\000"
.LC4:
	.ascii	"%s>: \000"
	.section	.text.cli_shell_line_format_prompt,"ax",%progbits
	.align	1
	.global	cli_shell_line_format_prompt
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_format_prompt, %function
cli_shell_line_format_prompt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r0, [r0, #52]
	mov	r4, r1
	mov	r5, r2
	bl	cli_shell_get_prompt
	ldr	r3, .L17
	ldr	r2, .L17+4
	cmp	r0, #0
	it	ne
	movne	r3, r0
	subs	r1, r5, #1
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	snprintf
.L18:
	.align	2
.L17:
	.word	.LC3
	.word	.LC4
	.size	cli_shell_line_format_prompt, .-cli_shell_line_format_prompt
	.section	.rodata.cli_shell_line_input_ctrl_l.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"\033[2J\033[3J\033[1;1H%s%s\033[%zuG\000"
	.section	.text.cli_shell_line_input_ctrl_l,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_ctrl_l, %function
cli_shell_line_input_ctrl_l:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, [r1]
	adds	r3, r3, #2
	sub	sp, sp, #76
	ldr	r5, [r1, r3, lsl #2]
	strh	r0, [sp, #4]	@ movhi
	mov	r4, r1
	movs	r2, #64
	add	r1, sp, #8
	mov	r0, r4
	bl	cli_shell_line_format_prompt
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r5, r0
	add	r0, sp, #8
	bl	strlen
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	add	r3, r3, r0
	mov	r2, r5
	add	r1, sp, #8
	ldr	r0, .L20
	bl	printf
	ldr	r3, .L20+4
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	movs	r0, #1
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, pc}
.L21:
	.align	2
.L20:
	.word	.LC5
	.word	_impure_ptr
	.size	cli_shell_line_input_ctrl_l, .-cli_shell_line_input_ctrl_l
	.section	.rodata.cli_shell_line_input_up_down.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"\033[1G%s%s\033[0K\000"
	.section	.text.cli_shell_line_input_up_down,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_up_down, %function
cli_shell_line_input_up_down:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #76
	ldr	r2, [r1]
	strh	r0, [sp, #4]	@ movhi
	ubfx	r0, r0, #8, #8
	cmp	r0, #131
	ite	ne
	movne	r3, #-1
	moveq	r3, #1
	ldr	r4, [r1, #48]
	add	r3, r3, r2
	subs	r4, r4, #1
	bic	r3, r3, r3, asr #31
	cmp	r4, r3
	it	ge
	movge	r4, r3
	cmp	r2, r4
	mov	r5, r1
	beq	.L24
	movs	r2, #64
	add	r1, sp, #8
	mov	r0, r5
	bl	cli_shell_line_format_prompt
	str	r4, [r5]
	adds	r4, r4, #2
	ldr	r4, [r5, r4, lsl #2]
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r1, sp, #8
	mov	r2, r0
	ldr	r0, .L26
	bl	printf
	ldr	r3, .L26+4
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	mov	r0, r4
	bl	furi_string_size
	str	r0, [r5, #4]
.L24:
	movs	r0, #1
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, pc}
.L27:
	.align	2
.L26:
	.word	.LC6
	.word	_impure_ptr
	.size	cli_shell_line_input_up_down, .-cli_shell_line_input_up_down
	.section	.text.cli_shell_line_prompt_length,"ax",%progbits
	.align	1
	.global	cli_shell_line_prompt_length
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_prompt_length, %function
cli_shell_line_prompt_length:
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #132
	movs	r2, #128
	mov	r1, sp
	bl	cli_shell_line_format_prompt
	mov	r0, sp
	bl	strlen
	add	sp, sp, #132
	@ sp needed
	ldr	pc, [sp], #4
	.size	cli_shell_line_prompt_length, .-cli_shell_line_prompt_length
	.section	.rodata.cli_shell_line_input_end.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"\033[%zuG\000"
	.section	.text.cli_shell_line_input_end,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_end, %function
cli_shell_line_input_end:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r1]
	strh	r0, [sp, #4]	@ movhi
	adds	r3, r3, #2
	mov	r4, r1
	ldr	r0, [r1, r3, lsl #2]
	bl	furi_string_size
	str	r0, [r4, #4]
	mov	r0, r4
	bl	cli_shell_line_prompt_length
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	adds	r1, r3, r0
	ldr	r0, .L30
	bl	printf
	ldr	r3, .L30+4
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	movs	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L31:
	.align	2
.L30:
	.word	.LC7
	.word	_impure_ptr
	.size	cli_shell_line_input_end, .-cli_shell_line_input_end
	.section	.text.cli_shell_line_input_home,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_home, %function
cli_shell_line_input_home:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #0
	str	r3, [r1, #4]
	strh	r0, [sp, #4]	@ movhi
	mov	r0, r1
	bl	cli_shell_line_prompt_length
	adds	r1, r0, #1
	ldr	r0, .L33
	bl	printf
	ldr	r3, .L33+4
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L34:
	.align	2
.L33:
	.word	.LC7
	.word	_impure_ptr
	.size	cli_shell_line_input_home, .-cli_shell_line_input_home
	.section	.rodata.cli_shell_line_prompt.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"\015\012%s\000"
	.section	.text.cli_shell_line_prompt,"ax",%progbits
	.align	1
	.global	cli_shell_line_prompt
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_prompt, %function
cli_shell_line_prompt:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #36
	movs	r2, #32
	mov	r1, sp
	bl	cli_shell_line_format_prompt
	mov	r1, sp
	ldr	r0, .L36
	bl	printf
	ldr	r3, .L36+4
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	add	sp, sp, #36
	@ sp needed
	ldr	pc, [sp], #4
.L37:
	.align	2
.L36:
	.word	.LC8
	.word	_impure_ptr
	.size	cli_shell_line_prompt, .-cli_shell_line_prompt
	.section	.rodata.cli_shell_line_input_cr.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"  \012\015\011\000"
.LC10:
	.ascii	"\015\000"
	.section	.text.cli_shell_line_input_cr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_cr, %function
cli_shell_line_input_cr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r1]
	adds	r3, r3, #2
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldr	r5, [r1, r3, lsl #2]
	mov	r4, r1
	mov	r0, r5
	ldr	r1, .L55
	bl	furi_string_trim
	mov	r0, r5
	bl	furi_string_empty
	cbz	r0, .L39
.L48:
	mov	r0, r4
	bl	cli_shell_line_prompt
.L40:
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L39:
	mov	r0, r5
	mov	r8, r4
	bl	furi_string_alloc_set
	ldr	r3, [r8], #8
	mov	r7, r0
	cbnz	r3, .L44
	mov	r9, r8
	movs	r6, #1
.L42:
	ldr	r3, [r4, #48]
	cmp	r3, r6
	bls	.L44
	ldr	r0, [r9, #4]!
	mov	r1, r5
	bl	furi_string_cmp
	cmp	r0, #0
	bne	.L43
	str	r6, [r4]
	adds	r6, r6, #2
	ldr	r1, .L55
	ldr	r5, [r4, r6, lsl #2]
	mov	r0, r5
	bl	furi_string_trim
.L44:
	ldr	r3, [r4]
	cbz	r3, .L46
	ldr	r2, [r4, #48]
	adds	r0, r3, #2
	lsls	r0, r0, #2
	subs	r2, r2, #1
	subs	r2, r2, r3
	adds	r1, r0, #4
	lsls	r2, r2, #2
	add	r1, r1, r4
	add	r0, r0, r4
	bl	memmove
	ldr	r0, [r4, #8]
	mov	r1, r5
	bl	furi_string_move
	ldr	r3, [r4, #48]
	subs	r3, r3, #1
	str	r3, [r4, #48]
.L46:
	ldr	r3, [r4, #48]
	cmp	r3, #10
	bne	.L47
	ldr	r0, [r4, #44]
	bl	furi_string_free
	ldr	r3, [r4, #48]
	subs	r3, r3, #1
	str	r3, [r4, #48]
.L47:
	ldr	r2, [r4, #48]
	mov	r1, r8
	lsls	r2, r2, #2
	add	r0, r4, #12
	bl	memmove
	bl	furi_string_alloc
	ldr	r3, [r4, #48]
	str	r0, [r4, #8]
	adds	r3, r3, #1
	str	r3, [r4, #48]
	movs	r3, #0
	strd	r3, r3, [r4]
	ldr	r0, .L55+4
	bl	puts
	ldr	r0, [r4, #52]
	mov	r1, r7
	bl	cli_shell_execute_command
	mov	r0, r7
	bl	furi_string_free
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L40
	b	.L48
.L43:
	adds	r6, r6, #1
	b	.L42
.L56:
	.align	2
.L55:
	.word	.LC9
	.word	.LC10
	.size	cli_shell_line_input_cr, .-cli_shell_line_input_cr
	.section	.rodata.cli_shell_line_input_ctrl_c.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"^C\000"
	.section	.text.cli_shell_line_input_ctrl_c,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_ctrl_c, %function
cli_shell_line_input_ctrl_c:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r0, [r1, #8]
	mov	r4, r1
	bl	furi_string_reset
	movs	r3, #0
	strd	r3, r3, [r4]
	ldr	r0, .L58
	bl	printf
	mov	r0, r4
	bl	cli_shell_line_prompt
	movs	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L59:
	.align	2
.L58:
	.word	.LC11
	.size	cli_shell_line_input_ctrl_c, .-cli_shell_line_input_ctrl_c
	.section	.text.cli_shell_line_ensure_not_overwriting_history,"ax",%progbits
	.align	1
	.global	cli_shell_line_ensure_not_overwriting_history
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_ensure_not_overwriting_history, %function
cli_shell_line_ensure_not_overwriting_history:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L60
	adds	r3, r3, #2
	ldr	r1, [r0, r3, lsl #2]
	ldr	r0, [r0, #8]
	bl	furi_string_set
	movs	r3, #0
	str	r3, [r4]
.L60:
	pop	{r4, pc}
	.size	cli_shell_line_ensure_not_overwriting_history, .-cli_shell_line_ensure_not_overwriting_history
	.section	.rodata.cli_shell_line_input_bksp.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"\033[1D%s\033[0K\000"
.LC13:
	.ascii	"\033[%zuD\000"
	.section	.text.cli_shell_line_input_bksp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_bksp, %function
cli_shell_line_input_bksp:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	strh	r0, [sp, #4]	@ movhi
	mov	r0, r1
	bl	cli_shell_line_ensure_not_overwriting_history
	ldrd	r1, r6, [r4, #4]
	ldr	r5, .L72
	cbnz	r1, .L66
	ldr	r3, [r5]
	movs	r0, #7
	ldr	r1, [r3, #8]
	bl	putc
.L68:
	ldr	r3, [r5]
	ldr	r0, [r3, #8]
	bl	fflush
	movs	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L66:
	subs	r1, r1, #1
	ldr	r3, .L72+4
	str	r1, [r4, #4]
	movs	r2, #1
	mov	r0, r6
	bl	furi_string_replace_at
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r1, [r4, #4]
	add	r1, r1, r0
	ldr	r0, .L72+8
	bl	printf
	mov	r0, r6
	bl	furi_string_size
	ldr	r1, [r4, #4]
	subs	r1, r0, r1
	beq	.L68
	ldr	r0, .L72+12
	bl	printf
	b	.L68
.L73:
	.align	2
.L72:
	.word	_impure_ptr
	.word	.LC3
	.word	.LC12
	.word	.LC13
	.size	cli_shell_line_input_bksp, .-cli_shell_line_input_bksp
	.section	.rodata.cli_shell_line_input_normal.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"\033[4h%c\033[4l\000"
	.section	.text.cli_shell_line_input_normal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_normal, %function
cli_shell_line_input_normal:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	uxtb	r4, r0
	strh	r0, [sp, #4]	@ movhi
	mov	r5, r1
	cbnz	r4, .L78
	ldrb	r6, [sp, #5]	@ zero_extendqisi2
	sub	r3, r6, #32
	cmp	r3, #94
	bhi	.L79
	mov	r0, r1
	bl	cli_shell_line_ensure_not_overwriting_history
	ldrd	r8, r7, [r5, #4]
	mov	r0, r7
	bl	furi_string_size
	cmp	r8, r0
	bne	.L76
	mov	r0, r7
	mov	r1, r6
	bl	furi_string_push_back
	mov	r0, r6
	bl	putchar
.L77:
	ldr	r3, .L80
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	ldr	r3, [r5, #4]
	adds	r3, r3, #1
	str	r3, [r5, #4]
	movs	r0, #1
.L75:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L76:
	ldr	r1, [r5, #4]
	strb	r6, [sp, #12]
	mov	r0, r7
	add	r3, sp, #12
	mov	r2, r4
	strb	r4, [sp, #13]
	bl	furi_string_replace_at
	mov	r1, r6
	ldr	r0, .L80+4
	bl	printf
	b	.L77
.L78:
	movs	r0, #0
	b	.L75
.L79:
	mov	r0, r4
	b	.L75
.L81:
	.align	2
.L80:
	.word	_impure_ptr
	.word	.LC14
	.size	cli_shell_line_input_normal, .-cli_shell_line_input_normal
	.section	.text.cli_shell_line_set_about_to_exit,"ax",%progbits
	.align	1
	.global	cli_shell_line_set_about_to_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_set_about_to_exit, %function
cli_shell_line_set_about_to_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0, #56]
	bx	lr
	.size	cli_shell_line_set_about_to_exit, .-cli_shell_line_set_about_to_exit
	.section	.text.cli_shell_line_get_line_position,"ax",%progbits
	.align	1
	.global	cli_shell_line_get_line_position
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_get_line_position, %function
cli_shell_line_get_line_position:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	cli_shell_line_get_line_position, .-cli_shell_line_get_line_position
	.section	.text.cli_shell_line_set_line_position,"ax",%progbits
	.align	1
	.global	cli_shell_line_set_line_position
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_set_line_position, %function
cli_shell_line_set_line_position:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #4]
	bx	lr
	.size	cli_shell_line_set_line_position, .-cli_shell_line_set_line_position
	.section	.text.cli_shell_line_char_class,"ax",%progbits
	.align	1
	.global	cli_shell_line_char_class
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_char_class, %function
cli_shell_line_char_class:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bic	r3, r0, #32
	subs	r3, r3, #65
	cmp	r3, #25
	bls	.L89
	sub	r3, r0, #48
	cmp	r3, #9
	bls	.L89
	cmp	r0, #95
	beq	.L89
	cmp	r0, #32
	ite	ne
	movne	r0, #2
	moveq	r0, #1
	bx	lr
.L89:
	movs	r0, #0
	bx	lr
	.size	cli_shell_line_char_class, .-cli_shell_line_char_class
	.section	.text.cli_shell_line_skip_run,"ax",%progbits
	.align	1
	.global	cli_shell_line_skip_run
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_skip_run, %function
cli_shell_line_skip_run:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	mov	r4, r1
	mov	r6, r2
	bl	furi_string_size
	cbz	r0, .L93
	cbnz	r6, .L94
	cbz	r4, .L93
	mov	r8, #-1
	mov	r7, r8
.L95:
	add	r1, r4, r8
	mov	r0, r5
	bl	furi_string_get_char
	bl	cli_shell_line_char_class
	adds	r6, r4, r7
	mov	r9, r0
	add	r6, r6, r8
.L100:
	adds	r4, r4, r7
	bmi	.L99
	mov	r0, r5
	bl	furi_string_size
	cmp	r4, r0
	bge	.L99
	mov	r1, r6
	mov	r0, r5
	bl	furi_string_get_char
	bl	cli_shell_line_char_class
	cmp	r9, r0
	add	r6, r6, r7
	beq	.L100
.L99:
	bic	r4, r4, r4, asr #31
	b	.L93
.L94:
	cmp	r6, #1
	beq	.L96
.L98:
	mov	r8, #0
	movs	r7, #1
	b	.L95
.L96:
	mov	r0, r5
	bl	furi_string_size
	cmp	r0, r4
	bne	.L98
.L93:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	cli_shell_line_skip_run, .-cli_shell_line_skip_run
	.section	.rodata.cli_shell_line_input_ctrl_bksp.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"\033[%zuG%s\033[0K\033[%zuG\000"
	.section	.text.cli_shell_line_input_ctrl_bksp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_ctrl_bksp, %function
cli_shell_line_input_ctrl_bksp:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r1
	strh	r0, [sp, #4]	@ movhi
	mov	r0, r1
	bl	cli_shell_line_ensure_not_overwriting_history
	ldr	r3, [r4]
	ldr	r1, [r4, #4]
	adds	r3, r3, #2
	movs	r2, #0
	ldr	r7, [r4, r3, lsl #2]
	mov	r0, r7
	bl	cli_shell_line_skip_run
	ldr	r2, [r4, #4]
	ldr	r3, .L106
	subs	r2, r2, r0
	mov	r1, r0
	mov	r5, r0
	mov	r0, r7
	bl	furi_string_replace_at
	str	r5, [r4, #4]
	mov	r0, r4
	bl	cli_shell_line_prompt_length
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	adds	r6, r3, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	adds	r7, r0, r5
	mov	r0, r4
	bl	cli_shell_line_prompt_length
	adds	r3, r0, r5
	mov	r2, r7
	mov	r1, r6
	adds	r3, r3, #1
	ldr	r0, .L106+4
	bl	printf
	ldr	r3, .L106+8
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L107:
	.align	2
.L106:
	.word	.LC3
	.word	.LC15
	.word	_impure_ptr
	.size	cli_shell_line_input_ctrl_bksp, .-cli_shell_line_input_ctrl_bksp
	.section	.text.cli_shell_line_input_ctrl_left_right,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_line_input_ctrl_left_right, %function
cli_shell_line_input_ctrl_left_right:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r1]
	strh	r0, [sp, #4]	@ movhi
	mov	r4, r1
	adds	r3, r3, #2
	ubfx	r2, r0, #8, #8
	subs	r2, r2, #129
	it	ne
	movne	r2, #1
	ldr	r0, [r4, r3, lsl #2]
	ldr	r1, [r1, #4]
	bl	cli_shell_line_skip_run
	str	r0, [r4, #4]
	mov	r0, r4
	bl	cli_shell_line_prompt_length
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	adds	r1, r3, r0
	ldr	r0, .L109
	bl	printf
	ldr	r3, .L109+4
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	movs	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L110:
	.align	2
.L109:
	.word	.LC7
	.word	_impure_ptr
	.size	cli_shell_line_input_ctrl_left_right, .-cli_shell_line_input_ctrl_left_right
	.global	cli_shell_line_key_combo_set
	.section	.data.cli_shell_line_key_combo_set,"aw"
	.align	2
	.type	cli_shell_line_key_combo_set, %object
	.size	cli_shell_line_key_combo_set, 120
cli_shell_line_key_combo_set:
	.word	cli_shell_line_input_normal
	.word	14
	.byte	0
	.byte	3
	.space	2
	.word	cli_shell_line_input_ctrl_c
	.byte	0
	.byte	13
	.space	2
	.word	cli_shell_line_input_cr
	.byte	0
	.byte	-125
	.space	2
	.word	cli_shell_line_input_up_down
	.byte	0
	.byte	-124
	.space	2
	.word	cli_shell_line_input_up_down
	.byte	0
	.byte	-127
	.space	2
	.word	cli_shell_line_input_left_right
	.byte	0
	.byte	-126
	.space	2
	.word	cli_shell_line_input_left_right
	.byte	0
	.byte	-123
	.space	2
	.word	cli_shell_line_input_home
	.byte	0
	.byte	-122
	.space	2
	.word	cli_shell_line_input_end
	.byte	0
	.byte	8
	.space	2
	.word	cli_shell_line_input_bksp
	.byte	0
	.byte	127
	.space	2
	.word	cli_shell_line_input_bksp
	.byte	0
	.byte	12
	.space	2
	.word	cli_shell_line_input_ctrl_l
	.byte	4
	.byte	-127
	.space	2
	.word	cli_shell_line_input_ctrl_left_right
	.byte	4
	.byte	-126
	.space	2
	.word	cli_shell_line_input_ctrl_left_right
	.byte	0
	.byte	23
	.space	2
	.word	cli_shell_line_input_ctrl_bksp
