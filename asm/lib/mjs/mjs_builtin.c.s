@ Main firmware build of lib/mjs/mjs_builtin.c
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
	.file	"mjs_builtin.c"
	.text
	.section	.text.mjs_s2o,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_s2o, %function
mjs_s2o:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r1, #0
	mov	r4, r0
	bl	mjs_arg
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_ptr
	movs	r1, #1
	mov	r5, r0
	mov	r0, r4
	bl	mjs_arg
	mov	r3, r1
	mov	r2, r0
	mov	r0, r4
	bl	mjs_get_ptr
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	bl	mjs_struct_to_obj
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	mjs_return
	.size	mjs_s2o, .-mjs_s2o
	.section	.text.mjs_chr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_chr, %function
mjs_chr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movs	r1, #0
	mov	r4, r0
	bl	mjs_arg
	mov	r7, r0
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r6, r1
	bl	mjs_get_int
	mov	r1, r6
	mov	r5, r0
	mov	r0, r7
	bl	mjs_is_number
	cbz	r0, .L5
	cmp	r5, #255
	bhi	.L5
	movs	r3, #1
	mov	r2, r3
	add	r1, sp, #7
	mov	r0, r4
	strb	r5, [sp, #7]
	bl	mjs_mk_string
	mov	r2, r0
	mov	r3, r1
.L3:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	mjs_return
.L5:
	ldr	r3, .L6
	movs	r2, #0
	b	.L3
.L7:
	.align	2
.L6:
	.word	-65536
	.size	mjs_chr, .-mjs_chr
	.section	.text.mjs_do_gc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_do_gc, %function
mjs_do_gc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r1, #0
	mov	r4, r0
	bl	mjs_arg
	mov	r5, r1
	mov	r6, r0
	bl	mjs_is_boolean
	mov	r1, r0
	cbz	r0, .L9
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_bool
	mov	r1, r0
.L9:
	mov	r0, r4
	bl	mjs_gc
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	mjs_return
	.size	mjs_do_gc, .-mjs_do_gc
	.section	.text.mjs_get_mjs,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_mjs, %function
mjs_get_mjs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r1, r0
	mov	r4, r0
	bl	mjs_mk_foreign
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	pop	{r4, lr}
	b	mjs_return
	.size	mjs_get_mjs, .-mjs_get_mjs
	.section	.rodata.mjs_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"failed to exec file \"%s\"\000"
	.section	.text.mjs_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_load, %function
mjs_load:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, .L43
	sub	sp, sp, #20
	movs	r2, #0
	movs	r1, #0
	strd	r2, [sp]
	mov	r4, r0
	bl	mjs_arg
	strd	r0, [sp, #8]
	movs	r1, #1
	mov	r0, r4
	bl	mjs_arg
	mov	r8, r0
	mov	r5, r1
	ldrd	r0, [sp, #8]
	bl	mjs_is_string
	cbz	r0, .L16
	add	r1, sp, #8
	mov	r0, r4
	bl	mjs_get_cstring
	mov	r1, r5
	mov	r7, r0
	mov	r0, r8
	bl	mjs_is_object
	mov	r6, r0
	cbz	r0, .L17
	mov	r2, r8
	mov	r3, r5
	add	r0, r4, #64
	bl	push_mjs_val
	movs	r6, #1
.L17:
	mov	r0, r4
	bl	mjs_bcode_parts_cnt
	mov	r9, r0
	cbnz	r7, .L26
.L22:
	mov	r2, sp
	mov	r1, r7
	mov	r0, r4
	bl	mjs_exec_file
.L42:
	mov	r5, r0
	cbz	r0, .L25
	movs	r1, #0
	mov	r0, r4
	bl	mjs_arg
	strd	r0, [sp, #8]
	add	r1, sp, #8
	mov	r0, r4
	bl	mjs_get_cstring
	ldr	r2, .L43+4
	mov	r3, r0
	mov	r1, r5
	mov	r0, r4
	bl	mjs_prepend_errorf
.L25:
	cbz	r6, .L16
	add	r0, r4, #64
	bl	mjs_pop_val
.L16:
	ldrd	r2, [sp]
	mov	r0, r4
	bl	mjs_return
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L21:
	mov	r1, r8
	mov	r0, r4
	bl	mjs_bcode_part_get
	mov	r1, r0
	mov	r5, r0
	mov	r0, r4
	bl	mjs_get_bcode_filename
	mov	r1, r0
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L20
	add	r8, r8, #1
.L18:
	cmp	r9, r8
	bgt	.L21
	b	.L22
.L26:
	mov	r8, #0
	b	.L18
.L20:
	cmp	r5, #0
	beq	.L22
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	lsls	r3, r3, #28
	bne	.L23
	cmp	r6, #0
	beq	.L16
.L23:
	ldr	r1, [r5]
	mov	r2, sp
	mov	r0, r4
	bl	mjs_execute
	b	.L42
.L44:
	.align	2
.L43:
	.word	-851968
	.word	.LC0
	.size	mjs_load, .-mjs_load
	.section	.rodata.mjs_init_builtin.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"global\000"
.LC2:
	.ascii	"load\000"
.LC3:
	.ascii	"ffi\000"
.LC4:
	.ascii	"ffi_cb_free\000"
.LC5:
	.ascii	"mkstr\000"
.LC6:
	.ascii	"getMJS\000"
.LC7:
	.ascii	"die\000"
.LC8:
	.ascii	"gc\000"
.LC9:
	.ascii	"chr\000"
.LC10:
	.ascii	"s2o\000"
.LC11:
	.ascii	"create\000"
.LC12:
	.ascii	"defineProperty\000"
.LC13:
	.ascii	"Object\000"
.LC14:
	.ascii	"NaN\000"
.LC15:
	.ascii	"isNaN\000"
	.section	.text.mjs_init_builtin,"ax",%progbits
	.align	1
	.global	mjs_init_builtin
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_init_builtin, %function
mjs_init_builtin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	mov	r7, #-1
	ldr	r1, .L46
	str	r1, [sp]
	mov	r4, r0
	strd	r2, r3, [sp, #8]
	str	r7, [sp, #4]
	mov	r5, r3
	mov	r6, r2
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+4
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+8
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+12
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+16
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+20
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+24
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+28
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+32
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+36
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+40
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+44
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+48
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+52
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+56
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+60
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+64
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+68
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+72
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r5
	strd	r0, [sp, #8]
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	bl	mjs_mk_object
	mov	r9, r0
	mov	r8, r1
	mov	r0, r4
	ldr	r1, .L46+76
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+80
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r9
	mov	r3, r8
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+84
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+88
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r9
	mov	r3, r8
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	ldr	r3, .L46+92
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r5
	strd	r9, r8, [sp, #8]
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	ldr	r3, .L46+96
	str	r7, [sp, #4]
	movs	r2, #0
	strd	r2, [sp, #8]
	ldr	r3, .L46+100
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L46+104
	bl	mjs_mk_foreign_func
	ldr	r3, .L46+108
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	mjs_init_builtin_array_buf
.L47:
	.align	2
.L46:
	.word	.LC1
	.word	mjs_load
	.word	.LC2
	.word	mjs_ffi_call
	.word	.LC3
	.word	mjs_ffi_cb_free
	.word	.LC4
	.word	mjs_mkstr
	.word	.LC5
	.word	mjs_get_mjs
	.word	.LC6
	.word	mjs_die
	.word	.LC7
	.word	mjs_do_gc
	.word	.LC8
	.word	mjs_chr
	.word	.LC9
	.word	mjs_s2o
	.word	.LC10
	.word	mjs_op_create_object
	.word	.LC11
	.word	mjs_op_object_define_property
	.word	.LC12
	.word	.LC13
	.word	-720896
	.word	.LC14
	.word	mjs_op_isnan
	.word	.LC15
	.size	mjs_init_builtin, .-mjs_init_builtin
