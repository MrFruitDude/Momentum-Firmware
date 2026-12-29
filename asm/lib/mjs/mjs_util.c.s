@ Main firmware build of lib/mjs/mjs_util.c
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
	.file	"mjs_util.c"
	.text
	.section	.rodata.mjs_stringify_type.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"???\000"
	.section	.text.mjs_stringify_type,"ax",%progbits
	.align	1
	.global	mjs_stringify_type
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_stringify_type, %function
mjs_stringify_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #10
	itte	ls
	ldrls	r3, .L4
	ldrls	r0, [r3, r0, lsl #2]
	ldrhi	r0, .L4+4
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.77
	.word	.LC0
	.size	mjs_stringify_type, .-mjs_stringify_type
	.section	.text.mjs_typeof,"ax",%progbits
	.align	1
	.global	mjs_typeof
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_typeof, %function
mjs_typeof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	mjs_get_type
	pop	{r3, lr}
	b	mjs_stringify_type
	.size	mjs_typeof, .-mjs_typeof
	.section	.rodata.mjs_jprintf.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"true\000"
.LC2:
	.ascii	"false\000"
	.global	__aeabi_dcmpeq
	.global	__aeabi_d2lz
.LC3:
	.ascii	"%lld\000"
.LC4:
	.ascii	"%f\000"
.LC5:
	.ascii	"%s\000"
.LC6:
	.ascii	"%c\000"
.LC7:
	.ascii	"\\x\000"
.LC8:
	.ascii	"%s%02x\000"
.LC9:
	.ascii	"<array>\000"
.LC10:
	.ascii	"<object>\000"
.LC11:
	.ascii	"<foreign_ptr@\000"
.LC12:
	.ascii	"%s%lx%s\000"
.LC13:
	.ascii	">\000"
.LC14:
	.ascii	"<function@\000"
.LC15:
	.ascii	"%s%d%s\000"
.LC16:
	.ascii	"null\000"
.LC17:
	.ascii	"undefined\000"
.LC18:
	.ascii	"<???\000"
.LC19:
	.ascii	"%s%lld%s\000"
	.section	.text.mjs_jprintf,"ax",%progbits
	.align	1
	.global	mjs_jprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_jprintf, %function
mjs_jprintf:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #36
	strd	r0, [sp, #16]
	mov	r6, r2
	mov	r4, r3
	bl	mjs_is_number
	cbz	r0, .L8
	ldrd	r2, [sp, #16]
	mov	r0, r6
	bl	mjs_get_double
	add	r0, sp, #24
	vmov	r8, r9, d0
	bl	modf
	movs	r2, #0
	vmov	r0, r1, d0
	movs	r3, #0
	bl	__aeabi_dcmpeq
	cbz	r0, .L28
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_d2lz
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	ldr	r1, .L31
	bl	json_printf
.L7:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L28:
	ldrd	r2, [sp, #16]
	mov	r0, r6
	bl	mjs_get_double
	ldr	r1, .L31+4
	vmov	r2, r3, d0
	mov	r0, r4
	bl	json_printf
	b	.L7
.L8:
	ldrd	r0, [sp, #16]
	bl	mjs_is_boolean
	mov	r5, r0
	cbz	r0, .L13
	ldrd	r2, [sp, #16]
	mov	r0, r6
	bl	mjs_get_bool
	ldr	r2, .L31+8
	ldr	r3, .L31+12
	cmp	r0, #0
	it	ne
	movne	r2, r3
.L29:
	ldr	r1, .L31+16
	mov	r0, r4
	bl	json_printf
	b	.L7
.L13:
	ldrd	r0, [sp, #16]
	bl	mjs_is_string
	cbz	r0, .L15
	mov	r0, r6
	add	r2, sp, #24
	add	r1, sp, #16
	bl	mjs_get_string
	ldr	r7, .L31+20
	ldr	r8, .L31+72
	ldr	r9, .L31+76
	mov	r6, r0
.L16:
	ldr	r3, [sp, #24]
	cmp	r3, r5
	bls	.L7
	ldrb	r3, [r6, r5]	@ zero_extendqisi2
	ldrb	r2, [r7, r3]	@ zero_extendqisi2
	tst	r2, #151
	beq	.L17
	ldr	r1, .L31+24
	mov	r2, r3
	mov	r0, r4
	bl	json_printf
.L18:
	adds	r5, r5, #1
	b	.L16
.L17:
	mov	r2, r8
	mov	r1, r9
	mov	r0, r4
	bl	json_printf
	b	.L18
.L15:
	ldrd	r0, [sp, #16]
	bl	mjs_is_array
	cbz	r0, .L20
	ldr	r2, .L31+28
	b	.L29
.L20:
	ldrd	r0, [sp, #16]
	bl	mjs_is_object
	cbz	r0, .L21
	ldr	r2, .L31+32
	b	.L29
.L21:
	ldrd	r0, [sp, #16]
	bl	mjs_is_foreign
	cbz	r0, .L22
	ldrd	r2, [sp, #16]
	mov	r0, r6
	bl	mjs_get_ptr
	ldr	r2, .L31+36
	str	r2, [sp]
	ldr	r1, .L31+40
	ldr	r2, .L31+44
	mov	r3, r0
.L30:
	mov	r0, r4
	bl	json_printf
	b	.L7
.L22:
	ldrd	r0, [sp, #16]
	bl	mjs_is_function
	cbz	r0, .L23
	ldrd	r0, [sp, #16]
	bl	mjs_get_func_addr
	ldr	r2, .L31+36
	str	r2, [sp]
	ldr	r1, .L31+48
	ldr	r2, .L31+52
	mov	r3, r0
	b	.L30
.L23:
	ldrd	r0, [sp, #16]
	bl	mjs_is_null
	cbz	r0, .L24
	ldr	r2, .L31+56
	b	.L29
.L24:
	ldrd	r0, [sp, #16]
	bl	mjs_is_undefined
	cbz	r0, .L25
	ldr	r2, .L31+60
	b	.L29
.L25:
	ldr	r3, .L31+36
	str	r3, [sp, #8]
	ldrd	r2, [sp, #16]
	ldr	r1, .L31+64
	strd	r2, [sp]
	mov	r0, r4
	ldr	r2, .L31+68
	bl	json_printf
	b	.L7
.L32:
	.align	2
.L31:
	.word	.LC3
	.word	.LC4
	.word	.LC2
	.word	.LC1
	.word	.LC5
	.word	_ctype_+1
	.word	.LC6
	.word	.LC9
	.word	.LC10
	.word	.LC13
	.word	.LC12
	.word	.LC11
	.word	.LC15
	.word	.LC14
	.word	.LC16
	.word	.LC17
	.word	.LC19
	.word	.LC18
	.word	.LC7
	.word	.LC8
	.size	mjs_jprintf, .-mjs_jprintf
	.section	.text.mjs_sprintf,"ax",%progbits
	.align	1
	.global	mjs_sprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_sprintf, %function
mjs_sprintf:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r4, .L34
	strd	r4, r3, [sp]
	ldr	r3, [sp, #24]
	str	r3, [sp, #8]
	movs	r3, #0
	str	r3, [sp, #12]
	mov	r3, sp
	bl	mjs_jprintf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L35:
	.align	2
.L34:
	.word	json_printer_buf
	.size	mjs_sprintf, .-mjs_sprintf
	.section	.rodata.mjs_dump_obj_stack.str1.1,"aMS",%progbits,1
.LC20:
	.ascii	"%12s (%d elems): \000"
.LC21:
	.ascii	"%34s\000"
	.section	.text.mjs_dump_obj_stack,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dump_obj_stack, %function
mjs_dump_obj_stack:
	@ args = 4, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #68
	mov	r8, r0
	mov	r0, r2
	mov	r5, r1
	mov	r7, r3
	ldr	r9, [sp, #104]
	ldr	fp, .L39+4
	mov	r6, r2
	bl	mjs_stack_size
	mov	r2, r5
	mov	r3, r0
	ldr	r1, .L39
	mov	r4, r0
	mov	r0, r9
	blx	r7
	movs	r5, #0
	mov	r10, #50
.L37:
	cmp	r5, r4
	bne	.L38
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L38:
	ldr	r3, [r6]
	str	r10, [sp]
	add	r1, r3, r5, lsl #3
	ldrd	r0, [r1]
	add	r3, sp, #12
	mov	r2, r8
	bl	mjs_sprintf
	add	r2, sp, #12
	mov	r1, fp
	mov	r0, r9
	blx	r7
	adds	r5, r5, #1
	b	.L37
.L40:
	.align	2
.L39:
	.word	.LC20
	.word	.LC21
	.size	mjs_dump_obj_stack, .-mjs_dump_obj_stack
	.section	.text.mjs_fprintf,"ax",%progbits
	.align	1
	.global	mjs_fprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_fprintf, %function
mjs_fprintf:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r4, .L42
	strd	r4, r3, [sp]
	movs	r3, #0
	strd	r3, r3, [sp, #8]
	mov	r3, sp
	bl	mjs_jprintf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L43:
	.align	2
.L42:
	.word	json_printer_file
	.size	mjs_fprintf, .-mjs_fprintf
	.section	.text.opcodetostr,"ax",%progbits
	.align	1
	.global	opcodetostr
	.syntax unified
	.thumb
	.thumb_func
	.type	opcodetostr, %function
opcodetostr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #38
	itte	ls
	ldrls	r3, .L47
	ldrls	r0, [r3, r0, lsl #2]
	ldrhi	r0, .L47+4
	bx	lr
.L48:
	.align	2
.L47:
	.word	names.0
	.word	.LC0
	.size	opcodetostr, .-opcodetostr
	.section	.rodata.mjs_disasm_single.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"%-3u\011%-8s\000"
.LC23:
	.ascii	"%s %04u\000"
.LC24:
	.ascii	"%s\011%lu\000"
.LC25:
	.ascii	"%s\011[%.*s] %u\000"
.LC26:
	.ascii	"%s\011[%.*s]\000"
.LC27:
	.ascii	"%s\011%u\000"
.LC28:
	.ascii	"%s\011B:%lu C:%lu (%d)\000"
.LC29:
	.ascii	"%s\011%s\000"
.LC30:
	.ascii	"%s\011[%s] end:%lu map_offset: %lu\000"
	.section	.text.mjs_disasm_single,"ax",%progbits
	.align	1
	.global	mjs_disasm_single
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_disasm_single, %function
mjs_disasm_single:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	sub	sp, sp, #76
	adds	r5, r0, r1
	ldrb	r0, [r0, r1]	@ zero_extendqisi2
	mov	r8, r3
	bl	opcodetostr
	mov	r4, r1
	mov	r3, r1
	str	r0, [sp]
	mov	r7, r2
	movs	r1, #40
	ldr	r2, .L68
	add	r0, sp, #32
	bl	snprintf
	ldrb	r3, [r6, r4]	@ zero_extendqisi2
	cmp	r3, #26
	bhi	.L50
	cmp	r3, #3
	bls	.L51
	subs	r3, r3, #4
	cmp	r3, #22
	bhi	.L51
	tbb	[pc, r3]
.L53:
	.byte	(.L58-.L53)/2
	.byte	(.L58-.L53)/2
	.byte	(.L58-.L53)/2
	.byte	(.L58-.L53)/2
	.byte	(.L58-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L56-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L57-.L53)/2
	.byte	(.L56-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L55-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L54-.L53)/2
	.byte	(.L51-.L53)/2
	.byte	(.L52-.L53)/2
	.p2align 1
.L50:
	cmp	r3, #31
	beq	.L59
	cmp	r3, #36
	beq	.L60
.L51:
	ldr	r1, .L68+4
	add	r2, sp, #32
	mov	r0, r8
	blx	r7
	mov	r5, r4
	b	.L61
.L55:
	adds	r0, r4, #1
	add	r3, sp, #8
	add	r2, sp, #16
	mov	r1, #-1
	add	r0, r0, r6
	bl	cs_varint_decode
	ldr	r3, [sp, #16]
	ldr	r1, .L68+8
	subs	r3, r4, r3
	add	r2, sp, #32
.L65:
	mov	r0, r8
	blx	r7
	ldr	r5, [sp, #8]
.L66:
	add	r5, r5, r4
.L61:
	subs	r0, r5, r4
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L57:
	adds	r0, r4, #1
	add	r3, sp, #8
	add	r2, sp, #16
	mov	r1, #-1
	add	r0, r0, r6
	bl	cs_varint_decode
	ldr	r3, [sp, #16]
	ldr	r1, .L68+12
	add	r2, sp, #32
	b	.L65
.L52:
	adds	r0, r4, #1
	add	r3, sp, #8
	add	r2, sp, #24
	mov	r1, #-1
	add	r0, r0, r6
	bl	cs_varint_decode
	ldr	r0, [sp, #8]
	adds	r0, r0, #1
	add	r0, r0, r4
	add	r3, sp, #12
	add	r2, sp, #16
	mov	r1, #-1
	add	r0, r0, r6
	bl	cs_varint_decode
	ldr	r3, [sp, #24]
	str	r3, [sp, #4]
	ldrd	r3, r2, [sp, #8]
	add	r3, r3, r2
	adds	r3, r3, #1
	add	r3, r3, r4
	add	r3, r3, r6
	str	r3, [sp]
	ldr	r1, .L68+16
	ldr	r3, [sp, #16]
	add	r2, sp, #32
	mov	r0, r8
	blx	r7
	ldrd	r5, r3, [sp, #8]
	add	r5, r5, r3
	ldr	r3, [sp, #16]
.L67:
	add	r5, r5, r3
	b	.L66
.L56:
	adds	r0, r4, #1
	add	r3, sp, #8
	add	r2, sp, #16
	mov	r1, #-1
	add	r0, r0, r6
	bl	cs_varint_decode
	ldr	r3, [sp, #8]
	ldr	r1, .L68+20
	adds	r3, r3, #1
	add	r3, r3, r4
	add	r3, r3, r6
	str	r3, [sp]
	add	r2, sp, #32
	ldr	r3, [sp, #16]
	mov	r0, r8
	blx	r7
	ldr	r5, [sp, #16]
	ldr	r3, [sp, #8]
	b	.L67
.L58:
	adds	r0, r4, #1
	add	r3, sp, #8
	add	r2, sp, #16
	mov	r1, #-1
	add	r0, r0, r6
	bl	cs_varint_decode
	ldr	r3, [sp, #8]
	ldr	r2, [sp, #16]
	ldr	r1, .L68+24
	adds	r3, r3, #1
	add	r3, r3, r2
	add	r3, r3, r4
	add	r2, sp, #32
	b	.L65
.L59:
	adds	r0, r4, #1
	add	r3, sp, #8
	add	r2, sp, #16
	mov	r1, #-1
	add	r0, r0, r6
	bl	cs_varint_decode
	ldr	r0, [sp, #8]
	adds	r0, r0, #1
	add	r0, r0, r4
	add	r3, sp, #12
	add	r2, sp, #24
	mov	r1, #-1
	add	r0, r0, r6
	bl	cs_varint_decode
	ldr	r2, [sp, #12]
	ldr	r0, [sp, #24]
	ldr	r1, [sp, #8]
	ldr	r3, [sp, #16]
	str	r4, [sp, #4]
	adds	r2, r2, #1
	add	r1, r1, r4
	add	r2, r2, r0
	add	r2, r2, r1
	adds	r3, r3, #1
	add	r3, r3, r1
	str	r2, [sp]
	ldr	r1, .L68+28
	add	r2, sp, #32
	mov	r0, r8
	blx	r7
	ldrd	r5, r3, [sp, #8]
	b	.L67
.L54:
	adds	r5, r4, #1
	ldr	r1, .L68+32
	ldrb	r3, [r6, r5]	@ zero_extendqisi2
	subs	r3, r3, #5
	uxtb	r3, r3
	cmp	r3, #222
	itet	ls
	ldrls	r2, .L68+36
	ldrhi	r3, .L68+40
	ldrls	r3, [r2, r3, lsl #2]
	mov	r0, r8
	add	r2, sp, #32
	blx	r7
	b	.L61
.L60:
	ldr	r2, [r5, #9]	@ unaligned
	ldr	r1, .L68+44
	add	r2, r2, r4
	str	r2, [sp, #4]
	ldr	r2, [r5, #1]	@ unaligned
	add	r9, r4, #13
	add	r6, r6, r9
	add	r2, r2, r4
	str	r2, [sp]
	mov	r3, r6
	add	r2, sp, #32
	mov	r0, r8
	blx	r7
	mov	r0, r6
	bl	strlen
	add	r5, r9, r0
	b	.L61
.L69:
	.align	2
.L68:
	.word	.LC22
	.word	.LC5
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	CSWTCH.85
	.word	.LC0
	.word	.LC30
	.size	mjs_disasm_single, .-mjs_disasm_single
	.section	.text.mjs_disasm,"ax",%progbits
	.align	1
	.global	mjs_disasm
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_disasm, %function
mjs_disasm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r5, #0
	mov	r6, r0
	mov	r7, r1
	mov	r10, r2
	mov	fp, r3
	mov	r9, r5
	mov	r8, r5
	mov	r4, r5
.L71:
	cmp	r4, r7
	bcc	.L74
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L74:
	mov	r3, fp
	mov	r1, r4
	mov	r2, r10
	mov	r0, r6
	bl	mjs_disasm_single
	ldrb	r3, [r6, r4]	@ zero_extendqisi2
	cmp	r3, #36
	itttt	eq
	addeq	r3, r6, r4
	moveq	r8, r4
	ldreq	r9, [r3, #9]	@ unaligned
	ldreq	r5, [r3, #1]	@ unaligned
	add	r4, r4, r0
	cmp	r9, #0
	beq	.L73
	add	r3, r8, r9
	cmp	r3, r4
	itt	eq
	addeq	r4, r8, r5
	addeq	r4, r4, #-1
.L73:
	adds	r4, r4, #1
	b	.L71
	.size	mjs_disasm, .-mjs_disasm
	.section	.text.mjs_disasm_all,"ax",%progbits
	.align	1
	.global	mjs_disasm_all
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_disasm_all, %function
mjs_disasm_all:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r7, r1
	mov	r8, r2
	bl	mjs_bcode_parts_cnt
	movs	r4, #0
	mov	r5, r0
.L79:
	cmp	r4, r5
	blt	.L80
	pop	{r4, r5, r6, r7, r8, pc}
.L80:
	mov	r1, r4
	mov	r0, r6
	bl	mjs_bcode_part_get
	mov	r3, r8
	ldrd	r0, r1, [r0, #4]
	mov	r2, r7
	bl	mjs_disasm
	adds	r4, r4, #1
	b	.L79
	.size	mjs_disasm_all, .-mjs_disasm_all
	.section	.rodata.mjs_dump.str1.1,"aMS",%progbits,1
.LC31:
	.ascii	"------- MJS VM DUMP BEGIN\000"
.LC32:
	.ascii	"DATA_STACK\000"
.LC33:
	.ascii	"CALL_STACK\000"
.LC34:
	.ascii	"SCOPES\000"
.LC35:
	.ascii	"LOOP_OFFSETS\000"
.LC36:
	.ascii	"ARG_STACK\000"
.LC37:
	.ascii	"------- MJS VM DUMP END\000"
.LC38:
	.ascii	"CODE:\000"
.LC39:
	.ascii	"%23s\000"
	.section	.text.mjs_dump,"ax",%progbits
	.align	1
	.global	mjs_dump
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dump, %function
mjs_dump:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r3
	mov	r0, r3
	mov	r7, r1
	ldr	r1, .L86
	blx	r2
	ldr	r1, .L86+4
	str	r6, [sp]
	mov	r3, r5
	add	r2, r4, #28
	mov	r0, r4
	bl	mjs_dump_obj_stack
	ldr	r1, .L86+8
	str	r6, [sp]
	mov	r3, r5
	add	r2, r4, #40
	mov	r0, r4
	bl	mjs_dump_obj_stack
	ldr	r1, .L86+12
	str	r6, [sp]
	mov	r3, r5
	add	r2, r4, #64
	mov	r0, r4
	bl	mjs_dump_obj_stack
	ldr	r1, .L86+16
	str	r6, [sp]
	mov	r3, r5
	add	r2, r4, #76
	mov	r0, r4
	bl	mjs_dump_obj_stack
	ldr	r1, .L86+20
	str	r6, [sp]
	mov	r3, r5
	add	r2, r4, #52
	mov	r0, r4
	bl	mjs_dump_obj_stack
	cbnz	r7, .L82
.L85:
	ldr	r1, .L86+24
	mov	r0, r6
	mov	r3, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L82:
	mov	r0, r4
	bl	mjs_bcode_parts_cnt
	ldr	r2, .L86+28
	ldr	r1, .L86+32
	mov	r8, r0
	mov	r0, r6
	blx	r5
	movs	r7, #0
.L83:
	cmp	r7, r8
	bge	.L85
	mov	r1, r7
	mov	r0, r4
	bl	mjs_bcode_part_get
	mov	r3, r6
	ldrd	r0, r1, [r0, #4]
	mov	r2, r5
	bl	mjs_disasm
	adds	r7, r7, #1
	b	.L83
.L87:
	.align	2
.L86:
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.size	mjs_dump, .-mjs_dump
	.section	.rodata.mjs_check_arg.str1.1,"aMS",%progbits,1
.LC40:
	.ascii	"missing argument %s\000"
.LC41:
	.ascii	"%s should be a %s, %s given\000"
	.section	.text.mjs_check_arg,"ax",%progbits
	.align	1
	.global	mjs_check_arg
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_check_arg, %function
mjs_check_arg:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	subs	r5, r1, #0
	ldr	r9, [sp, #40]
	mov	r4, r0
	mov	r7, r2
	mov	r8, r3
	blt	.L89
	bl	mjs_nargs
	cmp	r5, r0
	blt	.L90
	ldr	r2, .L97
	mov	r3, r7
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
.L91:
	movs	r0, #0
.L88:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L90:
	mov	r1, r5
	mov	r0, r4
	bl	mjs_arg
	mov	r6, r0
	mov	r5, r1
.L92:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_get_type
	cmp	r0, r8
	mov	r2, r0
	beq	.L93
	mov	r0, r8
	bl	mjs_stringify_type
	mov	r1, r0
	mov	r0, r2
	bl	mjs_stringify_type
	ldr	r2, .L97+4
	strd	r1, r0, [sp]
	mov	r3, r7
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	b	.L91
.L89:
	ldrd	r6, r5, [r0, #152]
	b	.L92
.L93:
	cmp	r9, #0
	bne	.L95
.L96:
	movs	r0, #1
	b	.L88
.L95:
	strd	r6, r5, [r9]
	b	.L96
.L98:
	.align	2
.L97:
	.word	.LC40
	.word	.LC41
	.size	mjs_check_arg, .-mjs_check_arg
	.section	.text.mjs_normalize_idx,"ax",%progbits
	.align	1
	.global	mjs_normalize_idx
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_normalize_idx, %function
mjs_normalize_idx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #0
	itt	lt
	addlt	r0, r0, r1
	biclt	r0, r0, r0, asr #31
	cmp	r0, r1
	it	ge
	movge	r0, r1
	bx	lr
	.size	mjs_normalize_idx, .-mjs_normalize_idx
	.section	.text.mjs_get_bcode_filename,"ax",%progbits
	.align	1
	.global	mjs_get_bcode_filename
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_bcode_filename, %function
mjs_get_bcode_filename:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r1, #4]
	adds	r0, r0, #13
	bx	lr
	.size	mjs_get_bcode_filename, .-mjs_get_bcode_filename
	.section	.text.mjs_get_bcode_filename_by_offset,"ax",%progbits
	.align	1
	.global	mjs_get_bcode_filename_by_offset
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_bcode_filename_by_offset, %function
mjs_get_bcode_filename_by_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	mjs_bcode_part_get_by_offset
	cbz	r0, .L102
	ldr	r0, [r0, #4]
	adds	r0, r0, #13
.L102:
	pop	{r3, pc}
	.size	mjs_get_bcode_filename_by_offset, .-mjs_get_bcode_filename_by_offset
	.section	.text.mjs_get_lineno_by_offset,"ax",%progbits
	.align	1
	.global	mjs_get_lineno_by_offset
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_lineno_by_offset, %function
mjs_get_lineno_by_offset:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #32
	mov	r5, r1
	bl	mjs_bcode_part_get_by_offset
	cbnz	r0, .L108
.L113:
	movs	r7, #1
.L107:
	mov	r0, r7
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L108:
	ldr	r4, [r0, #4]
	ldr	r3, [r0]
	subs	r5, r5, #1
	subs	r5, r5, r3
	ldr	r3, [r4, #5]	@ unaligned
	subs	r5, r5, r3
	ldr	r3, [r4, #9]	@ unaligned
	adds	r3, r3, #1
	add	r4, r4, r3
	mov	r0, r4
	add	r3, sp, #4
	add	r2, sp, #8
	mov	r1, #-1
	bl	cs_varint_decode
	ldr	r3, [sp, #4]
	add	r4, r4, r3
	ldr	r3, [sp, #8]
	movs	r7, #1
	add	r8, r4, r3
.L110:
	cmp	r4, r8
	bcs	.L113
	add	r3, sp, #4
	add	r2, sp, #16
	mov	r1, #-1
	mov	r0, r4
	bl	cs_varint_decode
	ldr	r6, [sp, #4]
	add	r6, r6, r4
	add	r3, sp, #4
	add	r2, sp, #24
	mov	r1, #-1
	mov	r0, r6
	bl	cs_varint_decode
	ldr	r2, [sp, #16]
	ldr	r4, [sp, #4]
	cmp	r2, r5
	ldr	r2, [sp, #20]
	asr	r3, r5, #31
	sbcs	r2, r2, r3
	add	r4, r4, r6
	bcs	.L107
	ldr	r7, [sp, #24]
	b	.L110
	.size	mjs_get_lineno_by_offset, .-mjs_get_lineno_by_offset
	.section	.text.mjs_get_offset_by_call_frame_num,"ax",%progbits
	.align	1
	.global	mjs_get_offset_by_call_frame_num
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_offset_by_call_frame_num, %function
mjs_get_offset_by_call_frame_num:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #0
	push	{r4, lr}
	mov	r4, r0
	bne	.L115
	ldr	r0, [r0, #200]
.L114:
	pop	{r4, pc}
.L115:
	ble	.L118
	ldr	r2, [r0, #44]
	movs	r3, #40
	muls	r3, r1, r3
	cmp	r2, r3
	bcc	.L118
	subs	r1, r1, #1
	add	r1, r1, r1, lsl #2
	rsb	r1, r1, #-16711936
	add	r1, r1, #16711680
	adds	r1, r1, #252
	adds	r0, r0, #40
	bl	vptr
	ldrd	r2, [r0]
	mov	r0, r4
	pop	{r4, lr}
	b	mjs_get_int
.L118:
	mov	r0, #-1
	b	.L114
	.size	mjs_get_offset_by_call_frame_num, .-mjs_get_offset_by_call_frame_num
	.section	.rodata.mjs_to_string.str1.1,"aMS",%progbits,1
.LC42:
	.ascii	"conversion from object to string is not supported\000"
.LC43:
	.ascii	"TODO_foreign\000"
.LC44:
	.ascii	"TODO_typed_array\000"
.LC45:
	.ascii	"unknown type to convert to string\000"
	.section	.text.mjs_to_string,"ax",%progbits
	.align	1
	.global	mjs_to_string
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_to_string, %function
mjs_to_string:
	@ args = 4, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #72
	mov	r5, r3
	ldr	r9, [sp, #104]
	movs	r3, #0
	str	r3, [r2]
	mov	r7, r0
	str	r3, [r5]
	mov	r4, r1
	str	r3, [r9]
	ldrd	r0, [r1]
	mov	r6, r2
	bl	mjs_is_string
	mov	r10, r0
	cbz	r0, .L120
	mov	r2, r5
	mov	r1, r4
	mov	r0, r7
	bl	mjs_get_string
	str	r0, [r6]
.L121:
	movs	r0, #0
	b	.L124
.L120:
	ldrd	r0, [r4]
	bl	mjs_is_number
	cbz	r0, .L122
	movs	r2, #46
	mov	r1, r10
	add	r0, sp, #24
	str	r10, [sp, #20]
	bl	memset
	ldr	r3, .L136
	str	r3, [sp, #4]
	movs	r3, #50
	ldrd	r0, [r4]
	mov	r2, r7
	strd	r3, r10, [sp, #12]
	add	r8, sp, #20
	add	r3, sp, #4
	str	r8, [sp, #8]
	bl	mjs_jprintf
	mov	r0, r8
	bl	strlen
	adds	r4, r0, #1
	str	r0, [r5]
	mov	r0, r4
	bl	malloc
	str	r0, [r6]
	cbnz	r0, .L123
	movs	r0, #4
.L124:
	add	sp, sp, #72
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L123:
	mov	r2, r4
	mov	r1, r8
	bl	memcpy
	movs	r3, #1
	str	r3, [r9]
	b	.L121
.L122:
	ldrd	r0, [r4]
	bl	mjs_is_boolean
	cbz	r0, .L125
	ldrd	r2, [r4]
	mov	r0, r7
	bl	mjs_get_bool
	cbz	r0, .L126
	ldr	r3, .L136+4
.L134:
	str	r3, [r6]
	movs	r3, #4
	b	.L133
.L126:
	ldr	r3, .L136+8
	str	r3, [r6]
	movs	r3, #5
.L133:
	str	r3, [r5]
	b	.L121
.L125:
	ldrd	r0, [r4]
	bl	mjs_is_undefined
	cbz	r0, .L127
	ldr	r3, .L136+12
	str	r3, [r6]
	movs	r3, #9
	b	.L133
.L127:
	ldrd	r0, [r4]
	bl	mjs_is_null
	cbz	r0, .L128
	ldr	r3, .L136+16
	b	.L134
.L128:
	ldrd	r0, [r4]
	bl	mjs_is_object
	cbz	r0, .L129
	ldr	r2, .L136+20
.L135:
	movs	r1, #3
	mov	r0, r7
	bl	mjs_set_errorf
	movs	r0, #3
	b	.L124
.L129:
	ldrd	r0, [r4]
	bl	mjs_is_foreign
	cbz	r0, .L131
	ldr	r3, .L136+24
	str	r3, [r6]
	movs	r3, #12
	b	.L133
.L131:
	ldrd	r0, [r4]
	bl	mjs_is_typed_array
	cbz	r0, .L132
	ldr	r3, .L136+28
	str	r3, [r6]
	movs	r3, #16
	b	.L133
.L132:
	ldr	r2, .L136+32
	b	.L135
.L137:
	.align	2
.L136:
	.word	json_printer_buf
	.word	.LC1
	.word	.LC2
	.word	.LC17
	.word	.LC16
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.size	mjs_to_string, .-mjs_to_string
	.section	.text.mjs_to_boolean_v,"ax",%progbits
	.align	1
	.global	mjs_to_boolean_v
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_to_boolean_v, %function
mjs_to_boolean_v:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	mov	r1, r3
	mov	r0, r2
	strd	r2, [sp]
	bl	mjs_is_boolean
	cbnz	r0, .L139
.L142:
	ldrd	r0, [sp]
	bl	mjs_is_number
	cbnz	r0, .L140
.L141:
	ldrd	r0, [sp]
	bl	mjs_is_string
	cbnz	r0, .L144
.L145:
	ldrd	r0, [sp]
	bl	mjs_is_function
	cbnz	r0, .L146
	ldrd	r0, [sp]
	bl	mjs_is_foreign
	cbnz	r0, .L146
	ldrd	r0, [sp]
	bl	mjs_is_object
	mov	r1, r0
	cbnz	r0, .L146
	b	.L143
.L139:
	ldrd	r2, [sp]
	mov	r0, r4
	bl	mjs_get_bool
	cmp	r0, #0
	beq	.L142
.L146:
	ldr	r3, [sp, #4]
	ldr	r2, [sp]
	add	r3, r3, #720896
	orrs	r2, r2, r3
	ite	ne
	movne	r1, #1
	moveq	r1, #0
.L143:
	mov	r0, r4
	bl	mjs_mk_boolean
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L140:
	ldrd	r2, [sp]
	mov	r0, r4
	bl	mjs_get_double
	movs	r2, #0
	vmov	r0, r1, d0
	movs	r3, #0
	bl	__aeabi_dcmpeq
	cmp	r0, #0
	beq	.L146
	b	.L141
.L144:
	add	r2, sp, #12
	mov	r1, sp
	mov	r0, r4
	bl	mjs_get_string
	cmp	r0, #0
	beq	.L145
	ldr	r3, [sp, #12]
	cmp	r3, #0
	bne	.L146
	b	.L145
	.size	mjs_to_boolean_v, .-mjs_to_boolean_v
	.section	.text.mjs_is_truthy,"ax",%progbits
	.align	1
	.global	mjs_is_truthy
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_truthy, %function
mjs_is_truthy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	mjs_to_boolean_v
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	pop	{r4, lr}
	b	mjs_get_bool
	.size	mjs_is_truthy, .-mjs_is_truthy
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC46:
	.ascii	"=\000"
.LC47:
	.ascii	"*\000"
.LC48:
	.ascii	"+\000"
.LC49:
	.ascii	"-\000"
.LC50:
	.ascii	"/\000"
.LC51:
	.ascii	"%\000"
.LC52:
	.ascii	"&\000"
.LC53:
	.ascii	"|\000"
.LC54:
	.ascii	"^\000"
.LC55:
	.ascii	".\000"
.LC56:
	.ascii	"!\000"
.LC57:
	.ascii	"~\000"
.LC58:
	.ascii	"<\000"
.LC59:
	.ascii	"<<\000"
.LC60:
	.ascii	">>\000"
.LC61:
	.ascii	"--\000"
.LC62:
	.ascii	"++\000"
.LC63:
	.ascii	"+=\000"
.LC64:
	.ascii	"-=\000"
.LC65:
	.ascii	"*=\000"
.LC66:
	.ascii	"/=\000"
.LC67:
	.ascii	"&=\000"
.LC68:
	.ascii	"|=\000"
.LC69:
	.ascii	"%=\000"
.LC70:
	.ascii	"^=\000"
.LC71:
	.ascii	"==\000"
.LC72:
	.ascii	"!=\000"
.LC73:
	.ascii	"<=\000"
.LC74:
	.ascii	">=\000"
.LC75:
	.ascii	"&&\000"
.LC76:
	.ascii	"||\000"
.LC77:
	.ascii	"===\000"
.LC78:
	.ascii	"!==\000"
.LC79:
	.ascii	"<<=\000"
.LC80:
	.ascii	">>=\000"
.LC81:
	.ascii	">>>\000"
.LC82:
	.ascii	">>>=\000"
.LC83:
	.ascii	"+ (unary)\000"
.LC84:
	.ascii	"- (unary)\000"
.LC85:
	.ascii	"++ (postfix)\000"
.LC86:
	.ascii	"-- (postfix)\000"
.LC87:
	.ascii	"typeof\000"
	.section	.rodata.CSWTCH.85,"a"
	.align	2
	.type	CSWTCH.85, %object
	.size	CSWTCH.85, 892
CSWTCH.85:
	.word	.LC46
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	.LC55
	.word	.LC0
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	.LC13
	.word	.LC59
	.word	.LC60
	.word	.LC61
	.word	.LC62
	.word	.LC63
	.word	.LC64
	.word	.LC65
	.word	.LC66
	.word	.LC67
	.word	.LC68
	.word	.LC69
	.word	.LC70
	.word	.LC71
	.word	.LC72
	.word	.LC73
	.word	.LC74
	.word	.LC75
	.word	.LC76
	.word	.LC77
	.word	.LC78
	.word	.LC79
	.word	.LC80
	.word	.LC81
	.word	.LC82
	.word	.LC83
	.word	.LC84
	.word	.LC85
	.word	.LC86
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC87
	.section	.rodata.str1.1
.LC88:
	.ascii	"boolean\000"
.LC89:
	.ascii	"number\000"
.LC90:
	.ascii	"string\000"
.LC91:
	.ascii	"foreign_ptr\000"
.LC92:
	.ascii	"array_buf\000"
.LC93:
	.ascii	"data_view\000"
.LC94:
	.ascii	"object\000"
.LC95:
	.ascii	"array\000"
.LC96:
	.ascii	"function\000"
	.section	.rodata.CSWTCH.77,"a"
	.align	2
	.type	CSWTCH.77, %object
	.size	CSWTCH.77, 44
CSWTCH.77:
	.word	.LC17
	.word	.LC16
	.word	.LC88
	.word	.LC89
	.word	.LC90
	.word	.LC91
	.word	.LC92
	.word	.LC93
	.word	.LC94
	.word	.LC95
	.word	.LC96
	.section	.rodata.str1.1
.LC97:
	.ascii	"NOP\000"
.LC98:
	.ascii	"DROP\000"
.LC99:
	.ascii	"DUP\000"
.LC100:
	.ascii	"SWAP\000"
.LC101:
	.ascii	"JMP\000"
.LC102:
	.ascii	"JMP_TRUE\000"
.LC103:
	.ascii	"JMP_NEUTRAL_TRUE\000"
.LC104:
	.ascii	"JMP_FALSE\000"
.LC105:
	.ascii	"JMP_NEUTRAL_FALSE\000"
.LC106:
	.ascii	"FIND_SCOPE\000"
.LC107:
	.ascii	"PUSH_SCOPE\000"
.LC108:
	.ascii	"PUSH_STR\000"
.LC109:
	.ascii	"PUSH_TRUE\000"
.LC110:
	.ascii	"PUSH_FALSE\000"
.LC111:
	.ascii	"PUSH_INT\000"
.LC112:
	.ascii	"PUSH_DBL\000"
.LC113:
	.ascii	"PUSH_NULL\000"
.LC114:
	.ascii	"PUSH_UNDEF\000"
.LC115:
	.ascii	"PUSH_OBJ\000"
.LC116:
	.ascii	"PUSH_ARRAY\000"
.LC117:
	.ascii	"PUSH_FUNC\000"
.LC118:
	.ascii	"PUSH_THIS\000"
.LC119:
	.ascii	"GET\000"
.LC120:
	.ascii	"CREATE\000"
.LC121:
	.ascii	"EXPR\000"
.LC122:
	.ascii	"APPEND\000"
.LC123:
	.ascii	"SET_ARG\000"
.LC124:
	.ascii	"NEW_SCOPE\000"
.LC125:
	.ascii	"DEL_SCOPE\000"
.LC126:
	.ascii	"CALL\000"
.LC127:
	.ascii	"RETURN\000"
.LC128:
	.ascii	"LOOP\000"
.LC129:
	.ascii	"BREAK\000"
.LC130:
	.ascii	"CONTINUE\000"
.LC131:
	.ascii	"SETRETVAL\000"
.LC132:
	.ascii	"EXIT\000"
.LC133:
	.ascii	"BCODE_HDR\000"
.LC134:
	.ascii	"ARGS\000"
.LC135:
	.ascii	"FOR_IN_NEXT\000"
	.section	.rodata.names.0,"a"
	.align	2
	.type	names.0, %object
	.size	names.0, 156
names.0:
	.word	.LC97
	.word	.LC98
	.word	.LC99
	.word	.LC100
	.word	.LC101
	.word	.LC102
	.word	.LC103
	.word	.LC104
	.word	.LC105
	.word	.LC106
	.word	.LC107
	.word	.LC108
	.word	.LC109
	.word	.LC110
	.word	.LC111
	.word	.LC112
	.word	.LC113
	.word	.LC114
	.word	.LC115
	.word	.LC116
	.word	.LC117
	.word	.LC118
	.word	.LC119
	.word	.LC120
	.word	.LC121
	.word	.LC122
	.word	.LC123
	.word	.LC124
	.word	.LC125
	.word	.LC126
	.word	.LC127
	.word	.LC128
	.word	.LC129
	.word	.LC130
	.word	.LC131
	.word	.LC132
	.word	.LC133
	.word	.LC134
	.word	.LC135
