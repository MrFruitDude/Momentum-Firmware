@ Main firmware build of lib/toolbox/cli/shell/cli_shell_completions.c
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
	.file	"cli_shell_completions.c"
	.text
	.section	.text.CommandCompletions_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	CommandCompletions_reset, %function
CommandCompletions_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
.L2:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L3
	movs	r3, #0
	str	r3, [r4]
	pop	{r3, r4, r5, pc}
.L3:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r5, lsl #2]
	bl	furi_string_free
	adds	r5, r5, #1
	b	.L2
	.size	CommandCompletions_reset, .-CommandCompletions_reset
	.section	.text.cli_shell_completions_alloc,"ax",%progbits
	.align	1
	.global	cli_shell_completions_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_completions_alloc, %function
cli_shell_completions_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #32
	mov	r4, r2
	mov	r5, r1
	bl	malloc
	movs	r2, #0
	strd	r6, r5, [r0]
	strd	r2, r2, [r0, #12]
	str	r4, [r0, #8]
	str	r2, [r0, #20]
	pop	{r4, r5, r6, pc}
	.size	cli_shell_completions_alloc, .-cli_shell_completions_alloc
	.section	.text.cli_shell_completions_free,"ax",%progbits
	.align	1
	.global	cli_shell_completions_free
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_completions_free, %function
cli_shell_completions_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #12
	bl	CommandCompletions_reset
	ldr	r0, [r4, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	cli_shell_completions_free, .-cli_shell_completions_free
	.section	.text.cli_shell_completions_segment,"ax",%progbits
	.align	1
	.global	cli_shell_completions_segment
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_completions_segment, %function
cli_shell_completions_segment:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	ldr	r0, [r1, #8]
	mov	r4, r1
	bl	cli_shell_line_get_editing
	bl	furi_string_alloc_set
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	cli_shell_line_get_line_position
	mov	r1, r0
	mov	r0, r5
	bl	furi_string_left
	movs	r4, #0
.L8:
	mov	r2, r4
	movs	r1, #32
	mov	r0, r5
	bl	furi_string_search_char
	adds	r3, r0, #1
	beq	.L7
	subs	r0, r0, r4
	cmp	r0, #1
	bhi	.L7
	adds	r4, r4, #1
	b	.L8
.L7:
	mov	r2, r4
	movs	r1, #32
	mov	r0, r5
	bl	furi_string_search_char
	adds	r0, r0, #1
	bne	.L10
	mov	r0, r5
	bl	furi_string_size
	mov	r8, #0
	subs	r7, r0, r4
.L9:
	mov	r0, r5
	bl	furi_string_free
	strd	r4, r7, [r6, #4]
	strb	r8, [r6]
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L10:
	movs	r4, #0
	mov	r7, r4
	mov	r8, #1
	b	.L9
	.size	cli_shell_completions_segment, .-cli_shell_completions_segment
	.section	.text.cli_shell_completions_fill_variants,"ax",%progbits
	.align	1
	.global	cli_shell_completions_fill_variants
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_completions_fill_variants, %function
cli_shell_completions_fill_variants:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #28
	adds	r0, r0, #12
	bl	CommandCompletions_reset
	mov	r1, r4
	add	r0, sp, #12
	bl	cli_shell_completions_segment
	ldr	r0, [r4, #8]
	bl	cli_shell_line_get_editing
	bl	furi_string_alloc_set
	ldr	r1, [sp, #16]
	mov	r8, r0
	bl	furi_string_right
	ldr	r1, [sp, #20]
	mov	r0, r8
	bl	furi_string_left
	ldrb	r5, [sp, #12]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L15
	ldr	r9, [r4]
	mov	r0, r9
	bl	cli_registry_lock
	mov	r0, r9
	bl	cli_registry_get_commands
	ldr	r3, [r0, #20]
	ldr	r6, [r3]
	mov	r7, r0
.L16:
	cbz	r6, .L18
.L19:
	ldr	r10, [r6, #4]
	mov	r1, r8
	mov	r0, r10
	bl	furi_string_start_with
	cbz	r0, .L28
	ldrd	r2, r3, [r4, #12]
	cmp	r2, r3
	bcc	.L20
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	fp, r1, #1
	bcc	.L21
.L23:
	bl	abort
.L18:
	ldr	r2, [r7, #12]
	adds	r5, r5, #1
	cmp	r5, r2
	bcs	.L17
	ldr	r6, [r3, r5, lsl #2]
	b	.L16
.L21:
	cmp	fp, #1073741824
	bcs	.L23
	ldr	r0, [r4, #20]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L23
	strd	fp, r0, [r4, #16]
.L20:
	ldr	fp, [r4, #12]
	ldr	r3, [r4, #20]
	str	r3, [sp, #4]
	add	r2, fp, #1
	str	r2, [r4, #12]
	mov	r0, r10
	bl	furi_string_alloc_set
	ldr	r3, [sp, #4]
	str	r0, [r3, fp, lsl #2]
.L28:
	ldr	r6, [r6]
.L25:
	cmp	r6, #0
	bne	.L19
	ldr	r3, [r7, #12]
	adds	r5, r5, #1
	cmp	r5, r3
	bcs	.L17
	ldr	r3, [r7, #20]
	ldr	r6, [r3, r5, lsl #2]
	b	.L25
.L17:
	mov	r0, r9
	bl	cli_registry_unlock
.L15:
	mov	r0, r8
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
	.size	cli_shell_completions_fill_variants, .-cli_shell_completions_fill_variants
	.section	.rodata.cli_shell_completions_render.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\033[%zuG\033[0J\033[%zuG\000"
.LC1:
	.ascii	"\012\015\000"
.LC2:
	.ascii	"\033[7m\000"
.LC3:
	.ascii	"%-30s\000"
.LC4:
	.ascii	"\033[0m\000"
.LC5:
	.ascii	"\015\000"
.LC6:
	.ascii	"\033[31mno completions\033[0m\000"
.LC7:
	.ascii	"\033[0J\033[%zuA\033[%zuG\000"
.LC8:
	.ascii	"\033[%zuB\000"
.LC9:
	.ascii	"\033[%zuG\000"
.LC10:
	.ascii	"\033[%zuA\000"
.LC11:
	.ascii	"\033[1G\000"
.LC12:
	.ascii	"\033[7m%-30s\033[0m\000"
.LC13:
	.ascii	"\033[%zuG%s\033[0K\000"
	.section	.text.cli_shell_completions_render,"ax",%progbits
	.align	1
	.global	cli_shell_completions_render
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_completions_render, %function
cli_shell_completions_render:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	sub	sp, sp, #80
	mov	r5, r1
	cbnz	r1, .L33
	ldrb	r5, [r0, #28]	@ zero_extendqisi2
	cmp	r5, #0
	beq	.L34
.L74:
	mov	ip, #2
.L75:
	.syntax unified
	sukima283:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r1, #1
	beq	.L35
	ldr	r0, [r0, #8]
	movs	r2, #64
	add	r1, sp, #16
	bl	cli_shell_line_format_prompt
	subs	r3, r5, #2
	cmp	r3, #5
	bhi	.L36
	tbh	[pc, r3, lsl #1]
.L38:
	.2byte	(.L40-.L38)/2
	.2byte	(.L40-.L38)/2
	.2byte	(.L40-.L38)/2
	.2byte	(.L40-.L38)/2
	.2byte	(.L39-.L38)/2
	.2byte	(.L37-.L38)/2
	.p2align 1
.L35:
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L74
	movs	r2, #64
	add	r1, sp, #16
	ldr	r0, [r0, #8]
	bl	cli_shell_line_format_prompt
	add	r0, sp, #16
	bl	strlen
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	cli_shell_line_get_selected
	bl	furi_string_size
	mov	r7, r0
	add	r0, sp, #16
	bl	strlen
	mov	r6, r0
	ldr	r0, [r4, #8]
	bl	cli_shell_line_get_line_position
	adds	r1, r5, r7
	adds	r2, r6, r0
	adds	r2, r2, #1
	ldr	r0, .L76
	adds	r1, r1, #1
	bl	printf
	movs	r3, #0
.L73:
	strb	r3, [r4, #28]
.L42:
	ldr	r3, .L76+4
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	b	.L32
.L34:
	ldr	r0, [r0, #8]
	movs	r2, #64
	add	r1, sp, #16
	bl	cli_shell_line_format_prompt
	mov	r0, r4
	bl	cli_shell_completions_fill_variants
	ldr	r3, [r4, #12]
	str	r5, [r4, #24]
	cmp	r3, #1
	bne	.L43
	movs	r1, #7
	mov	r0, r4
	bl	cli_shell_completions_render
.L32:
	add	sp, sp, #80
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L43:
	ldr	r0, .L76+8
	ldr	r6, .L76+12
	ldr	r7, .L76+16
	ldr	r8, .L76+60
	bl	printf
.L45:
	ldr	r3, [r4, #12]
	cmp	r5, r3
	bcs	.L48
	ldrd	r10, r3, [r4, #20]
	cmp	r3, r5
	lsl	r9, r5, #2
	bne	.L50
	mov	r0, r6
	bl	printf
.L50:
	ldr	r0, [r10, r9]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	printf
	ldr	r3, [r4, #24]
	cmp	r3, r5
	bne	.L46
	mov	r0, r8
	bl	printf
.L46:
	ldr	r3, .L76+20
	muls	r3, r5, r3
	add	r3, r3, #-1431655766
	cmp	r3, #1431655765
	bcs	.L47
	ldr	r3, [r4, #12]
	cmp	r5, r3
	beq	.L47
	ldr	r0, .L76+24
	bl	puts
.L47:
	adds	r5, r5, #1
	b	.L45
.L48:
	cbnz	r5, .L51
	ldr	r0, .L76+28
	bl	printf
.L51:
	add	r0, sp, #16
	bl	strlen
	mov	r6, r0
	ldr	r0, [r4, #8]
	bl	cli_shell_line_get_line_position
	adds	r2, r6, r0
	movs	r3, #3
	ldr	r0, .L76+32
	udiv	r1, r5, r3
	adds	r2, r2, #1
	adds	r1, r1, #1
	bl	printf
	movs	r3, #1
	b	.L73
.L40:
	ldr	r2, [r4, #12]
	cmp	r2, #0
	beq	.L32
	cmp	r5, #4
	ldr	r6, [r4, #24]
	bne	.L52
	subs	r5, r6, #1
.L53:
	subs	r2, r2, #1
	cmp	r5, r2
	bgt	.L69
	bics	r5, r5, r5, asr #32
	it	cs
	movcs	r5, r2
	b	.L60
.L52:
	cmp	r5, #5
	bne	.L54
	adds	r5, r6, #1
	b	.L53
.L54:
	cmp	r2, #3
	mov	r7, r2
	mov	r0, #3
	it	cs
	movcs	r7, #3
	udiv	r0, r6, r0
	cmp	r5, #2
	add	r3, r0, r0, lsl #1
	sub	r3, r6, r3
	bne	.L55
	subs	r5, r0, #1
	cmp	r0, #0
	beq	.L56
.L57:
	movs	r1, #3
	udiv	r1, r2, r1
	add	r0, r1, r1, lsl #1
	subs	r0, r2, r0
	cmp	r3, r0
	it	cs
	subcs	r1, r1, #1
	cmp	r1, r5
	bcs	.L59
	adds	r5, r3, #1
	cmp	r7, r5
	ble	.L69
	cmp	r5, r2
	it	ge
	movge	r5, #0
.L60:
	cmp	r6, r5
	str	r5, [r4, #24]
	beq	.L42
	mov	r8, #3
	udiv	r7, r6, r8
	udiv	r8, r5, r8
	add	r2, r7, r7, lsl #1
	add	r3, r8, r8, lsl #1
	movs	r1, #30
	subs	r2, r6, r2
	subs	r3, r5, r3
	ldr	r0, .L76+8
	mul	r9, r1, r2
	mul	r10, r1, r3
	bl	printf
	cmp	r6, #2
	bls	.L61
	ldr	r0, .L76+36
	mov	r1, r7
	bl	printf
.L61:
	add	r1, r9, #1
	ldr	r0, .L76+40
	bl	printf
	ldr	r3, [r4, #20]
	ldr	r0, [r3, r6, lsl #2]
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L76+16
	bl	printf
	cmp	r6, #2
	bls	.L62
	ldr	r0, .L76+44
	mov	r1, r7
	bl	printf
.L62:
	ldr	r0, .L76+48
	bl	printf
	cmp	r5, #2
	bls	.L63
	ldr	r0, .L76+36
	mov	r1, r8
	bl	printf
.L63:
	add	r1, r10, #1
	ldr	r0, .L76+40
	bl	printf
	ldr	r3, [r4, #20]
	ldr	r0, [r3, r5, lsl #2]
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L76+52
	bl	printf
	add	r1, r8, #1
	ldr	r0, .L76+44
	bl	printf
	add	r0, sp, #16
	bl	strlen
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	cli_shell_line_get_selected
	bl	furi_string_size
	adds	r1, r5, r0
	adds	r1, r1, #1
	ldr	r0, .L76+40
	bl	printf
	b	.L42
.L55:
	adds	r5, r0, #1
	b	.L57
.L56:
	cmp	r7, r3
	blt	.L66
	subs	r3, r3, #1
	bcs	.L58
	subs	r3, r7, #1
.L58:
	movs	r5, #3
	udiv	r5, r2, r5
	add	r1, r5, r5, lsl #1
	subs	r1, r2, r1
	cmp	r3, r1
	it	cs
	subcs	r5, r5, #1
.L59:
	add	r5, r5, r5, lsl #1
	add	r5, r5, r3
	b	.L53
.L66:
	movs	r3, #0
	b	.L58
.L69:
	movs	r5, #0
	b	.L60
.L37:
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L32
	mov	r1, r4
	add	r0, sp, #4
	bl	cli_shell_completions_segment
	ldr	r0, [r4, #8]
	ldr	r7, [sp, #12]
	bl	cli_shell_line_get_selected
	ldrd	r3, r2, [r4, #20]
	ldr	r8, [r3, r2, lsl #2]
	ldr	r5, [sp, #8]
	mov	r6, r0
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r2, r7
	mov	r3, r0
	mov	r1, r5
	mov	r0, r6
	bl	furi_string_replace_at
	add	r0, sp, #16
	bl	strlen
	mov	r5, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	adds	r1, r5, #1
	mov	r2, r0
	ldr	r0, .L76+56
	bl	printf
	mov	r0, r8
	bl	furi_string_size
	ldr	r4, [r4, #8]
	subs	r7, r0, r7
	mov	r0, r4
	bl	cli_shell_line_get_line_position
	adds	r1, r0, r7
	bic	r1, r1, r1, asr #31
	mov	r0, r4
	bl	cli_shell_line_set_line_position
	b	.L42
.L39:
	mov	r0, r4
	movs	r1, #7
	bl	cli_shell_completions_render
	movs	r1, #1
	mov	r0, r4
	bl	cli_shell_completions_render
	b	.L42
.L36:
	mov	ip, #0
	b	.L75
.L77:
	.align	2
.L76:
	.word	.LC0
	.word	_impure_ptr
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	-1431655765
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC4
	.size	cli_shell_completions_render, .-cli_shell_completions_render
	.section	.text.key_combo_esc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	key_combo_esc, %function
key_combo_esc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r4, [r1, #28]	@ zero_extendqisi2
	mov	r0, r1
	cbz	r4, .L79
	movs	r1, #1
	bl	cli_shell_completions_render
.L79:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	key_combo_esc, .-key_combo_esc
	.section	.text.key_combo_tab,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	key_combo_tab, %function
key_combo_tab:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r1, #28]	@ zero_extendqisi2
	push	{r0, r1, r2, lr}
	cmp	r3, #0
	mov	r0, r1
	ite	ne
	movne	r1, #5
	moveq	r1, #0
	bl	cli_shell_completions_render
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	key_combo_tab, .-key_combo_tab
	.section	.text.key_combo_left_right,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	key_combo_left_right, %function
key_combo_left_right:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r4, [r1, #28]	@ zero_extendqisi2
	strh	r0, [sp, #4]	@ movhi
	mov	r0, r1
	cbz	r4, .L87
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	cmp	r3, #129
	ite	ne
	movne	r1, #5
	moveq	r1, #4
	bl	cli_shell_completions_render
.L87:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	key_combo_left_right, .-key_combo_left_right
	.section	.text.key_combo_up_down,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	key_combo_up_down, %function
key_combo_up_down:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r4, [r1, #28]	@ zero_extendqisi2
	strh	r0, [sp, #4]	@ movhi
	mov	r0, r1
	cbz	r4, .L94
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	cmp	r3, #131
	ite	ne
	movne	r1, #3
	moveq	r1, #2
	bl	cli_shell_completions_render
.L94:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	key_combo_up_down, .-key_combo_up_down
	.section	.text.key_combo_cr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	key_combo_cr, %function
key_combo_cr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r4, [r1, #28]	@ zero_extendqisi2
	mov	r0, r1
	cbz	r4, .L101
	movs	r1, #6
	bl	cli_shell_completions_render
.L101:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	key_combo_cr, .-key_combo_cr
	.section	.text.hide_if_open_and_continue_handling,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hide_if_open_and_continue_handling, %function
hide_if_open_and_continue_handling:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r1, #28]	@ zero_extendqisi2
	push	{r0, r1, r2, lr}
	mov	r0, r1
	cbz	r3, .L106
	movs	r1, #1
	bl	cli_shell_completions_render
.L106:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	hide_if_open_and_continue_handling, .-hide_if_open_and_continue_handling
	.global	cli_shell_completions_key_combo_set
	.section	.data.cli_shell_completions_key_combo_set,"aw"
	.align	2
	.type	cli_shell_completions_key_combo_set, %object
	.size	cli_shell_completions_key_combo_set, 64
cli_shell_completions_key_combo_set:
	.word	hide_if_open_and_continue_handling
	.word	7
	.byte	0
	.byte	13
	.space	2
	.word	key_combo_cr
	.byte	0
	.byte	-125
	.space	2
	.word	key_combo_up_down
	.byte	0
	.byte	-124
	.space	2
	.word	key_combo_up_down
	.byte	0
	.byte	-127
	.space	2
	.word	key_combo_left_right
	.byte	0
	.byte	-126
	.space	2
	.word	key_combo_left_right
	.byte	0
	.byte	9
	.space	2
	.word	key_combo_tab
	.byte	0
	.byte	27
	.space	2
	.word	key_combo_esc
