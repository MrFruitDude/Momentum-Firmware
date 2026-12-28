@ Main firmware build of lib/mjs/mjs_core.c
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
	.file	"mjs_core.c"
	.text
	.section	.rodata.mjs_append_stack_trace_line.part.0.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"<unknown-filename>\000"
.LC11:
	.ascii	"\011at %s:%d\015\012\000"
.LC12:
	.ascii	"%s%s\000"
	.section	.text.mjs_append_stack_trace_line.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_append_stack_trace_line.part.0, %function
mjs_append_stack_trace_line.part.0:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	bl	mjs_get_bcode_filename_by_offset
	mov	r1, r6
	mov	r5, r0
	mov	r0, r4
	bl	mjs_get_lineno_by_offset
	ldr	r3, .L5
	str	r0, [sp]
	movs	r6, #0
	cmp	r5, r6
	it	ne
	movne	r3, r5
	ldr	r2, .L5+4
	str	r6, [sp, #12]
	mov	r1, r6
	add	r0, sp, #12
	bl	mg_asprintf
	ldr	r5, [r4, #180]
	ldr	r3, [sp, #12]
	cbz	r5, .L3
	ldr	r2, .L5+8
	str	r3, [sp]
	mov	r1, r6
	mov	r3, r5
	add	r0, r4, #180
	bl	mg_asprintf
	mov	r0, r5
	bl	free
	ldr	r0, [sp, #12]
	bl	free
.L1:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L3:
	str	r3, [r4, #180]
	b	.L1
.L6:
	.align	2
.L5:
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.size	mjs_append_stack_trace_line.part.0, .-mjs_append_stack_trace_line.part.0
	.section	.text.mjs_destroy,"ax",%progbits
	.align	1
	.global	mjs_destroy
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_destroy, %function
mjs_destroy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bl	mjs_bcode_parts_cnt
	movs	r5, #0
	mov	r6, r0
.L8:
	cmp	r5, r6
	blt	.L10
	mov	r0, r4
	bl	mbuf_free
	add	r0, r4, #12
	bl	mbuf_free
	add	r0, r4, #28
	bl	mbuf_free
	add	r0, r4, #40
	bl	mbuf_free
	add	r0, r4, #52
	bl	mbuf_free
	add	r0, r4, #88
	bl	mbuf_free
	add	r0, r4, #100
	bl	mbuf_free
	add	r0, r4, #112
	bl	mbuf_free
	add	r0, r4, #64
	bl	mbuf_free
	add	r0, r4, #76
	bl	mbuf_free
	add	r0, r4, #124
	bl	mbuf_free
	add	r0, r4, #136
	bl	mbuf_free
	ldr	r0, [r4, #176]
	bl	free
	ldr	r0, [r4, #180]
	bl	free
	mov	r0, r4
	bl	mjs_ffi_args_free_list
	add	r1, r4, #212
	mov	r0, r4
	bl	gc_arena_destroy
	add	r1, r4, #232
	mov	r0, r4
	bl	gc_arena_destroy
	mov	r0, r4
	add	r1, r4, #252
	bl	gc_arena_destroy
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
.L10:
	mov	r1, r5
	mov	r0, r4
	bl	mjs_bcode_part_get
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bmi	.L9
	ldr	r0, [r0, #4]
	bl	free
.L9:
	adds	r5, r5, #1
	b	.L8
	.size	mjs_destroy, .-mjs_destroy
	.section	.text.mjs_create,"ax",%progbits
	.align	1
	.global	mjs_create
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_create, %function
mjs_create:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r1, #280
	movs	r0, #1
	bl	calloc
	movs	r1, #0
	mov	r4, r0
	str	r5, [r0, #208]
	adds	r0, r0, #28
	bl	mbuf_init
	add	r0, r4, #40
	movs	r1, #0
	bl	mbuf_init
	add	r5, r4, #88
	add	r0, r4, #52
	movs	r1, #0
	bl	mbuf_init
	mov	r0, r5
	movs	r1, #0
	bl	mbuf_init
	add	r0, r4, #100
	movs	r1, #0
	bl	mbuf_init
	mov	r0, r4
	movs	r1, #0
	bl	mbuf_init
	add	r0, r4, #12
	movs	r1, #0
	bl	mbuf_init
	add	r8, r4, #64
	add	r0, r4, #112
	movs	r1, #0
	bl	mbuf_init
	mov	r0, r8
	movs	r1, #0
	bl	mbuf_init
	add	r0, r4, #76
	movs	r1, #0
	bl	mbuf_init
	add	r0, r4, #124
	movs	r1, #0
	bl	mbuf_init
	movs	r7, #0
	add	r0, r4, #136
	movs	r1, #0
	bl	mbuf_init
	mov	r1, sp
	str	r7, [r4, #24]
	movs	r2, #1
	mov	r0, r5
	strb	r7, [sp]
	bl	mbuf_append
	add	r0, r4, #212
	movs	r3, #10
	movs	r2, #20
	movs	r1, #4
	bl	gc_arena_init
	ldr	r3, .L12
	str	r3, [r4, #228]
	add	r0, r4, #232
	movs	r3, #10
	movs	r2, #20
	movs	r1, #24
	bl	gc_arena_init
	movs	r2, #20
	mov	r1, r2
	add	r0, r4, #252
	movs	r3, #10
	bl	gc_arena_init
	ldr	r3, .L12+4
	str	r3, [r4, #268]
	mov	r0, r4
	bl	mjs_mk_object
	mov	r3, r1
	mov	r6, r0
	mov	r2, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_init_builtin
	mov	r2, r7
	mov	r1, r7
	mov	r0, r4
	bl	mjs_set_ffi_resolver
	movs	r2, #8
	mov	r1, sp
	mov	r0, r8
	strd	r6, r5, [sp]
	bl	mbuf_append
	ldr	r3, .L12+8
	movs	r2, #0
	mov	r0, r4
	strd	r2, [r4, #152]
	strd	r2, [r4, #160]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L13:
	.align	2
.L12:
	.word	mjs_obj_destructor
	.word	mjs_ffi_sig_destructor
	.word	-851968
	.size	mjs_create, .-mjs_create
	.section	.text.mjs_set_errorf,"ax",%progbits
	.align	1
	.global	mjs_set_errorf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_set_errorf, %function
mjs_set_errorf:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r4, r5, r6, lr}
	add	r3, sp, #24
	mov	r4, r0
	ldr	r6, [r3], #4
	ldr	r0, [r0, #176]
	str	r3, [sp, #4]
	mov	r5, r1
	bl	free
	movs	r1, #0
	str	r1, [r4, #176]
	strb	r5, [r4, #184]
	cbz	r6, .L15
	ldr	r3, [sp, #4]
	mov	r2, r6
	add	r0, r4, #176
	bl	mg_avprintf
.L15:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	add	sp, sp, #8
	bx	lr
	.size	mjs_set_errorf, .-mjs_set_errorf
	.section	.text.mjs_exit,"ax",%progbits
	.align	1
	.global	mjs_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_exit, %function
mjs_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #176]
	bl	free
	movs	r3, #0
	str	r3, [r4, #176]
	movs	r3, #9
	strb	r3, [r4, #184]
	pop	{r4, pc}
	.size	mjs_exit, .-mjs_exit
	.section	.text.mjs_set_exec_flags_poller,"ax",%progbits
	.align	1
	.global	mjs_set_exec_flags_poller
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_set_exec_flags_poller, %function
mjs_set_exec_flags_poller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #204]
	bx	lr
	.size	mjs_set_exec_flags_poller, .-mjs_set_exec_flags_poller
	.section	.text.mjs_get_context,"ax",%progbits
	.align	1
	.global	mjs_get_context
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_context, %function
mjs_get_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #208]
	bx	lr
	.size	mjs_get_context, .-mjs_get_context
	.section	.rodata.mjs_prepend_errorf.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"%s: %s\000"
	.section	.text.mjs_prepend_errorf,"ax",%progbits
	.align	1
	.global	mjs_prepend_errorf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_prepend_errorf, %function
mjs_prepend_errorf:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r3, sp, #32
	mov	r5, r1
	ldr	r2, [r3], #4
	ldr	r6, [r0, #176]
	movs	r1, #0
	strd	r1, r3, [sp, #8]
	ldrb	r3, [r0, #184]	@ zero_extendqisi2
	str	r1, [r0, #176]
	mov	r4, r0
	cbnz	r3, .L23
	strb	r5, [r0, #184]
.L23:
	ldr	r3, [sp, #12]
	movs	r1, #0
	add	r0, sp, #8
	bl	mg_avprintf
	cbz	r6, .L24
	ldr	r3, [sp, #8]
	ldr	r2, .L26
	str	r6, [sp]
	movs	r1, #0
	add	r0, r4, #176
	bl	mg_asprintf
	ldr	r0, [sp, #8]
	bl	free
	mov	r0, r6
	bl	free
.L25:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	add	sp, sp, #8
	bx	lr
.L24:
	ldr	r3, [sp, #8]
	str	r3, [r4, #176]
	b	.L25
.L27:
	.align	2
.L26:
	.word	.LC13
	.size	mjs_prepend_errorf, .-mjs_prepend_errorf
	.section	.text.mjs_print_error,"ax",%progbits
	.align	1
	.global	mjs_print_error
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_print_error, %function
mjs_print_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	mjs_print_error, .-mjs_print_error
	.section	.text.mjs_strerror,"ax",%progbits
	.align	1
	.global	mjs_strerror
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_strerror, %function
mjs_strerror:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r5, .L35
	mov	r7, r0
	mov	r6, r1
	ldmia	r5!, {r0, r1, r2, r3}
	sub	sp, sp, #44
	add	r4, sp, #4
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldr	r0, [r7, #176]
	ldr	r3, [r5]
	str	r3, [r4]
	cbz	r0, .L30
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L29
.L30:
	add	r3, sp, #40
	add	r6, r3, r6, lsl #2
	ldr	r0, [r6, #-36]
.L29:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L36:
	.align	2
.L35:
	.word	.LANCHOR0
	.size	mjs_strerror, .-mjs_strerror
	.section	.text.mjs_get_stack_trace,"ax",%progbits
	.align	1
	.global	mjs_get_stack_trace
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_stack_trace, %function
mjs_get_stack_trace:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #180]
	bx	lr
	.size	mjs_get_stack_trace, .-mjs_get_stack_trace
	.section	.text.mjs_get_func_addr,"ax",%progbits
	.align	1
	.global	mjs_get_func_addr
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_func_addr, %function
mjs_get_func_addr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	mjs_get_func_addr, .-mjs_get_func_addr
	.section	.text.mjs_get_type,"ax",%progbits
	.align	1
	.global	mjs_get_type
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_type, %function
mjs_get_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	bl	mjs_is_number
	cmp	r0, #0
	bne	.L51
	cmn	r4, #983040
	lsr	r3, r4, #16
	bcs	.L41
	movw	r2, #32753
	cmp	r3, r2
	beq	.L52
	movw	r2, #32754
	cmp	r3, r2
	beq	.L53
.L42:
	bl	abort
.L41:
	sub	r3, r3, #65280
	subs	r3, r3, #241
	cmp	r3, #14
	bhi	.L42
	adr	r2, .L44
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L44:
	.word	.L50+1
	.word	.L49+1
	.word	.L54+1
	.word	.L48+1
	.word	.L42+1
	.word	.L47+1
	.word	.L47+1
	.word	.L47+1
	.word	.L47+1
	.word	.L42+1
	.word	.L47+1
	.word	.L46+1
	.word	.L45+1
	.word	.L42+1
	.word	.L43+1
	.p2align 1
.L49:
	movs	r0, #5
.L40:
	pop	{r4, pc}
.L50:
	movs	r0, #8
	b	.L40
.L46:
	movs	r0, #9
	b	.L40
.L45:
	movs	r0, #10
	b	.L40
.L47:
	movs	r0, #4
	b	.L40
.L48:
	movs	r0, #2
	b	.L40
.L43:
	movs	r0, #1
	b	.L40
.L51:
	movs	r0, #3
	b	.L40
.L52:
	movs	r0, #6
	b	.L40
.L53:
	movs	r0, #7
	b	.L40
.L54:
	movs	r0, #0
	b	.L40
	.size	mjs_get_type, .-mjs_get_type
	.section	.text.mjs_own,"ax",%progbits
	.align	1
	.global	mjs_own
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_own, %function
mjs_own:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r2, #4
	str	r1, [sp, #4]
	adds	r0, r0, #112
	add	r1, sp, r2
	bl	mbuf_append
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	mjs_own, .-mjs_own
	.section	.text.mjs_disown,"ax",%progbits
	.align	1
	.global	mjs_disown
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_disown, %function
mjs_disown:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r4, r3, [r0, #112]
	subs	r3, r3, #4
	adds	r2, r4, r3
.L58:
	cmp	r4, r2
	mov	r5, r2
	bls	.L60
	movs	r0, #0
	b	.L57
.L60:
	ldr	r6, [r5]
	cmp	r6, r1
	sub	r2, r2, #4
	bne	.L58
	ldr	r2, [r4, r3]
	str	r2, [r5]
	str	r3, [r0, #116]
	movs	r0, #1
.L57:
	pop	{r4, r5, r6, pc}
	.size	mjs_disown, .-mjs_disown
	.section	.text.mjs_stack_size,"ax",%progbits
	.align	1
	.global	mjs_stack_size
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_stack_size, %function
mjs_stack_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	lsrs	r0, r0, #3
	bx	lr
	.size	mjs_stack_size, .-mjs_stack_size
	.section	.text.vptr,"ax",%progbits
	.align	1
	.global	vptr
	.syntax unified
	.thumb
	.thumb_func
	.type	vptr, %function
vptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #4]
	cmp	r1, #0
	lsr	r3, r3, #3
	bge	.L64
	adds	r1, r1, r3
	bpl	.L65
.L67:
	movs	r0, #0
	bx	lr
.L64:
	cmp	r3, r1
	ble	.L67
.L65:
	ldr	r0, [r0]
	add	r0, r0, r1, lsl #3
	bx	lr
	.size	vptr, .-vptr
	.section	.text.mjs_get_global,"ax",%progbits
	.align	1
	.global	mjs_get_global
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_global, %function
mjs_get_global:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r1, #0
	adds	r0, r0, #64
	bl	vptr
	ldrd	r0, [r0]
	pop	{r3, pc}
	.size	mjs_get_global, .-mjs_get_global
	.section	.text.mjs_getretvalpos,"ax",%progbits
	.align	1
	.global	mjs_getretvalpos
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_getretvalpos, %function
mjs_getretvalpos:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r1, #-1
	mov	r4, r0
	adds	r0, r0, #40
	bl	vptr
	ldrd	r2, [r0]
	mov	r0, r4
	bl	mjs_get_int
	subs	r0, r0, #1
	pop	{r4, pc}
	.size	mjs_getretvalpos, .-mjs_getretvalpos
	.section	.text.mjs_nargs,"ax",%progbits
	.align	1
	.global	mjs_nargs
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_nargs, %function
mjs_nargs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0, #32]
	bl	mjs_getretvalpos
	adds	r3, r0, #1
	cmp	r3, #0
	ble	.L73
	cmp	r3, r4, lsr #3
	lsr	r0, r4, #3
	bge	.L73
	subs	r0, r0, r3
.L70:
	pop	{r4, pc}
.L73:
	movs	r0, #0
	b	.L70
	.size	mjs_nargs, .-mjs_nargs
	.section	.text.mjs_arg,"ax",%progbits
	.align	1
	.global	mjs_arg
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_arg, %function
mjs_arg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, [r0, #32]
	mov	r4, r0
	mov	r5, r1
	bl	mjs_getretvalpos
	adds	r3, r0, #1
	cmp	r3, #0
	ble	.L77
	adds	r1, r3, r5
	cmp	r1, r6, lsr #3
	bge	.L77
	add	r0, r4, #28
	bl	vptr
	ldrd	r0, [r0]
.L74:
	pop	{r4, r5, r6, pc}
.L77:
	ldr	r1, .L78
	movs	r0, #0
	b	.L74
.L79:
	.align	2
.L78:
	.word	-851968
	.size	mjs_arg, .-mjs_arg
	.section	.text.vtop,"ax",%progbits
	.align	1
	.global	vtop
	.syntax unified
	.thumb
	.thumb_func
	.type	vtop, %function
vtop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #4]
	lsrs	r1, r1, #3
	push	{r3, lr}
	beq	.L82
	subs	r1, r1, #1
	bl	vptr
	ldrd	r0, [r0]
.L80:
	pop	{r3, pc}
.L82:
	ldr	r1, .L83
	movs	r0, #0
	b	.L80
.L84:
	.align	2
.L83:
	.word	-851968
	.size	vtop, .-vtop
	.section	.text.push_mjs_val,"ax",%progbits
	.align	1
	.global	push_mjs_val
	.syntax unified
	.thumb
	.thumb_func
	.type	push_mjs_val, %function
push_mjs_val:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	strd	r2, [sp]
	mov	r1, sp
	movs	r2, #8
	bl	mbuf_append
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	push_mjs_val, .-push_mjs_val
	.section	.text.mjs_pop_val,"ax",%progbits
	.align	1
	.global	mjs_pop_val
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_pop_val, %function
mjs_pop_val:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #4]
	cmp	r3, #7
	bls	.L88
	ldr	r2, [r0]
	subs	r3, r3, #8
	adds	r1, r2, r3
	ldr	r2, [r2, r3]	@ unaligned
	ldr	r1, [r1, #4]	@ unaligned
	str	r3, [r0, #4]
	mov	r0, r2
	bx	lr
.L88:
	ldr	r1, .L89
	movs	r0, #0
	bx	lr
.L90:
	.align	2
.L89:
	.word	-851968
	.size	mjs_pop_val, .-mjs_pop_val
	.section	.text.mjs_gen_stack_trace,"ax",%progbits
	.align	1
	.global	mjs_gen_stack_trace
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_gen_stack_trace, %function
mjs_gen_stack_trace:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mvn	r3, #-2147483648
	cmp	r1, r3
	mov	r4, r0
	beq	.L92
	bl	mjs_append_stack_trace_line.part.0
.L92:
	add	r5, r4, #40
.L93:
	mvn	r7, #-2147483648
.L94:
	ldr	r3, [r4, #44]
	cmp	r3, #39
	bhi	.L95
	pop	{r3, r4, r5, r6, r7, pc}
.L95:
	mvn	r1, #3
	mov	r0, r5
	bl	vptr
	ldrd	r2, [r0]
	mov	r0, r4
	bl	mjs_get_int
	mov	r6, r0
	mov	r0, r5
	bl	mjs_pop_val
	mov	r0, r5
	bl	mjs_pop_val
	mov	r0, r5
	bl	mjs_pop_val
	mov	r0, r5
	bl	mjs_pop_val
	mov	r0, r5
	bl	mjs_pop_val
	cmp	r6, r7
	beq	.L94
	mov	r1, r6
	mov	r0, r4
	bl	mjs_append_stack_trace_line.part.0
	b	.L93
	.size	mjs_gen_stack_trace, .-mjs_gen_stack_trace
	.section	.rodata.mjs_pop.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"stack underflow\000"
	.section	.text.mjs_pop,"ax",%progbits
	.align	1
	.global	mjs_pop
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_pop, %function
mjs_pop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #32]
	push	{r3, lr}
	cbz	r2, .L101
	pop	{r3, lr}
	adds	r0, r0, #28
	b	mjs_pop_val
.L101:
	ldr	r2, .L102
	movs	r1, #5
	bl	mjs_set_errorf
	ldr	r1, .L102+4
	movs	r0, #0
	pop	{r3, pc}
.L103:
	.align	2
.L102:
	.word	.LC15
	.word	-851968
	.size	mjs_pop, .-mjs_pop
	.section	.text.mjs_push,"ax",%progbits
	.align	1
	.global	mjs_push
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_push, %function
mjs_push:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	adds	r0, r0, #28
	strd	r2, [sp]
	mov	r1, sp
	movs	r2, #8
	bl	mbuf_append
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	mjs_push, .-mjs_push
	.section	.text.mjs_return,"ax",%progbits
	.align	1
	.global	mjs_return
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_return, %function
mjs_return:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r3
	bl	mjs_getretvalpos
	lsls	r0, r0, #3
	str	r0, [r4, #32]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	mjs_push
	.size	mjs_return, .-mjs_return
	.section	.rodata.mjs_die.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"msg\000"
.LC17:
	.ascii	"%.*s\000"
	.section	.text.mjs_die,"ax",%progbits
	.align	1
	.global	mjs_die
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_die, %function
mjs_die:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, .L111
	sub	sp, sp, #28
	movs	r2, #0
	add	r5, sp, #16
	strd	r2, [sp, #16]
	movs	r1, #0
	ldr	r2, .L111+4
	str	r5, [sp]
	movs	r3, #4
	mov	r4, r0
	str	r1, [sp, #12]
	bl	mjs_check_arg
	cbz	r0, .L107
	add	r2, sp, #12
	mov	r1, r5
	mov	r0, r4
	bl	mjs_get_string
	ldr	r3, [sp, #12]
	str	r0, [sp]
	ldr	r2, .L111+8
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
.L107:
	ldr	r3, .L111
	movs	r2, #0
	mov	r0, r4
	bl	mjs_return
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L112:
	.align	2
.L111:
	.word	-851968
	.word	.LC16
	.word	.LC17
	.size	mjs_die, .-mjs_die
	.section	.text.mjs_set_generate_jsc,"ax",%progbits
	.align	1
	.global	mjs_set_generate_jsc
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_set_generate_jsc, %function
mjs_set_generate_jsc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #272]	@ zero_extendqisi2
	bfi	r3, r1, #2, #1
	strb	r3, [r0, #272]
	bx	lr
	.size	mjs_set_generate_jsc, .-mjs_set_generate_jsc
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"NO_ERROR\000"
.LC1:
	.ascii	"SYNTAX_ERROR\000"
.LC2:
	.ascii	"REFERENCE_ERROR\000"
.LC3:
	.ascii	"TYPE_ERROR\000"
.LC4:
	.ascii	"OUT_OF_MEMORY\000"
.LC5:
	.ascii	"INTERNAL_ERROR\000"
.LC6:
	.ascii	"NOT_IMPLEMENTED\000"
.LC7:
	.ascii	"FILE_OPEN_ERROR\000"
.LC8:
	.ascii	"BAD_ARGUMENTS\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC14:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
