@ Main firmware build of lib/mjs/mjs_gc.c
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
	.file	"mjs_gc.c"
	.text
	.section	.text.gc_new_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_new_block, %function
gc_new_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r4, r1
	movs	r0, #1
	movs	r1, #12
	bl	calloc
	mov	r5, r0
	cbnz	r0, .L2
.L3:
	bl	abort
.L2:
	ldrh	r7, [r6, #12]
	str	r4, [r0, #8]
	mov	r1, r4
	mov	r0, r7
	bl	calloc
	str	r0, [r5, #4]
	cmp	r0, #0
	beq	.L3
	mla	r4, r4, r7, r0
.L4:
	cmp	r4, r0
	bhi	.L5
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L5:
	ldr	r2, [r6, #8]
	str	r2, [r0]
	str	r0, [r6, #8]
	add	r0, r0, r7
	b	.L4
	.size	gc_new_block, .-gc_new_block
	.section	.text.gc_arena_init,"ax",%progbits
	.align	1
	.global	gc_arena_init
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_arena_init, %function
gc_arena_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r3
	mov	r7, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #20
	bl	memset
	strh	r7, [r4, #12]	@ movhi
	strh	r6, [r4, #14]	@ movhi
	mov	r1, r5
	mov	r0, r4
	bl	gc_new_block
	str	r0, [r4]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	gc_arena_init, .-gc_arena_init
	.global	__aeabi_ui2d
	.global	__aeabi_ddiv
	.global	__aeabi_dcmpgt
	.section	.text.gc_strings_is_gc_needed,"ax",%progbits
	.align	1
	.global	gc_strings_is_gc_needed
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_strings_is_gc_needed, %function
gc_strings_is_gc_needed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #92]
	bl	__aeabi_ui2d
	mov	r6, r0
	ldr	r0, [r4, #96]
	mov	r7, r1
	bl	__aeabi_ui2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_ddiv
	adr	r3, .L12
	ldrd	r2, [r3]
	bl	__aeabi_dcmpgt
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r4, r6, r7, pc}
.L13:
	.align	3
.L12:
	.word	-1073741824
	.word	1072483532
	.size	gc_strings_is_gc_needed, .-gc_strings_is_gc_needed
	.section	.text.gc_alloc_cell,"ax",%progbits
	.align	1
	.global	gc_alloc_cell
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_alloc_cell, %function
gc_alloc_cell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r1, #8]
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r4, r1
	cbnz	r3, .L15
	ldrh	r1, [r1, #14]
	mov	r0, r4
	bl	gc_new_block
	ldr	r3, [r4]
	str	r3, [r0]
	str	r0, [r4]
.L15:
	ldr	r5, [r4, #8]
	ldr	r3, [r5]
	bic	r3, r3, #1
	str	r3, [r5]
	str	r3, [r4, #8]
	cbz	r3, .L16
	ldr	r3, [r3]
	cbz	r3, .L16
	ldr	r3, [r3]
	cbnz	r3, .L17
.L16:
	ldrb	r3, [r6, #272]	@ zero_extendqisi2
	orr	r3, r3, #2
	strb	r3, [r6, #272]
.L17:
	ldrh	r2, [r4, #12]
	movs	r1, #0
	mov	r0, r5
	bl	memset
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	.size	gc_alloc_cell, .-gc_alloc_cell
	.section	.text.new_object,"ax",%progbits
	.align	1
	.global	new_object
	.syntax unified
	.thumb
	.thumb_func
	.type	new_object, %function
new_object:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r1, r0, #212
	b	gc_alloc_cell
	.size	new_object, .-new_object
	.section	.text.new_property,"ax",%progbits
	.align	1
	.global	new_property
	.syntax unified
	.thumb
	.thumb_func
	.type	new_property, %function
new_property:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r1, r0, #232
	b	gc_alloc_cell
	.size	new_property, .-new_property
	.section	.text.new_ffi_sig,"ax",%progbits
	.align	1
	.global	new_ffi_sig
	.syntax unified
	.thumb
	.thumb_func
	.type	new_ffi_sig, %function
new_ffi_sig:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r1, r0, #252
	b	gc_alloc_cell
	.size	new_ffi_sig, .-new_ffi_sig
	.section	.text.gc_sweep,"ax",%progbits
	.align	1
	.global	gc_sweep
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_sweep, %function
gc_sweep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r3, #0
	str	r3, [r1, #4]
	ldr	r3, [r1, #8]
	mov	r8, r0
	mov	r4, r1
	mov	r9, r2
	mov	r7, r1
.L28:
	cbnz	r3, .L29
	ldr	r6, [r4]
	str	r3, [r4, #8]
.L30:
	cbnz	r6, .L39
.L27:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L29:
	ldr	r2, [r3]
	orr	r1, r2, #2
	str	r1, [r3]
	mov	r3, r2
	b	.L28
.L39:
	ldrh	r3, [r4, #12]
	ldr	r5, [r6, #4]
	ldr	r10, [r4, #8]
	mla	r5, r9, r3, r5
	mov	fp, #0
.L31:
	ldrd	r0, r2, [r6, #4]
	ldrh	r3, [r4, #12]
	mla	r3, r2, r3, r0
	cmp	r5, r3
	bcc	.L36
	ldr	r3, [r6]
	cmp	r3, #0
	beq	.L27
	cmp	r2, fp
	beq	.L38
	mov	r7, r6
	mov	r6, r3
	b	.L39
.L36:
	ldr	r3, [r5]
	lsls	r2, r3, #31
	bpl	.L32
	bic	r3, r3, #1
	str	r3, [r5]
.L33:
	ldrh	r3, [r4, #12]
	add	r5, r5, r3
	b	.L31
.L32:
	lsls	r3, r3, #30
	bmi	.L34
	ldr	r3, [r4, #16]
	cbz	r3, .L35
	mov	r1, r5
	mov	r0, r8
	blx	r3
.L35:
	ldrh	r2, [r4, #12]
	movs	r1, #0
	mov	r0, r5
	bl	memset
.L34:
	ldr	r3, [r4, #8]
	str	r3, [r5]
	add	fp, fp, #1
	str	r5, [r4, #8]
	b	.L33
.L38:
	str	r3, [r7]
	bl	free
	mov	r0, r6
	bl	free
	ldr	r6, [r7]
	str	r10, [r4, #8]
	b	.L30
	.size	gc_sweep, .-gc_sweep
	.section	.text.gc_arena_destroy,"ax",%progbits
	.align	1
	.global	gc_arena_destroy
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_arena_destroy, %function
gc_arena_destroy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r1]
	mov	r4, r1
	cbz	r3, .L47
	movs	r2, #0
	bl	gc_sweep
	ldr	r4, [r4]
.L49:
	cbnz	r4, .L50
.L47:
	pop	{r3, r4, r5, pc}
.L50:
	ldrd	r5, r0, [r4]
	bl	free
	mov	r0, r4
	bl	free
	mov	r4, r5
	b	.L49
	.size	gc_arena_destroy, .-gc_arena_destroy
	.section	.text.gc_string_mjs_val_to_offset,"ax",%progbits
	.align	1
	.global	gc_string_mjs_val_to_offset
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_string_mjs_val_to_offset, %function
gc_string_mjs_val_to_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	get_ptr
	movs	r1, #0
	pop	{r3, pc}
	.size	gc_string_mjs_val_to_offset, .-gc_string_mjs_val_to_offset
	.section	.text.gc_string_val_from_offset,"ax",%progbits
	.align	1
	.global	gc_string_val_from_offset
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_string_val_from_offset, %function
gc_string_val_from_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mvn	r1, r1, lsl #13
	mvn	r1, r1, lsr #13
	bx	lr
	.size	gc_string_val_from_offset, .-gc_string_val_from_offset
	.section	.text.gc_compact_strings,"ax",%progbits
	.align	1
	.global	gc_compact_strings
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_compact_strings, %function
gc_compact_strings:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r10, fp, lr}
	ldr	r4, [r0, #88]
	mov	r7, r0
	adds	r4, r4, #1
	movs	r6, #1
	mov	r8, #0
	mov	r10, #0
	mov	fp, #0
.L55:
	ldrd	r3, r2, [r7, #88]
	add	r3, r3, r2
	cmp	r4, r3
	bcc	.L61
	str	r6, [r7, #92]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r10, fp, pc}
.L61:
	ldrb	r3, [r4, #-1]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L56
	strd	r10, [sp, #8]
	ldr	r0, [r4]	@ unaligned
	str	r0, [sp, #8]
	ldrh	r3, [r4, #4]	@ unaligned
	ldr	ip, .L62
	strh	r3, [sp, #12]	@ unaligned
	mvn	r1, r8, lsl #13
	movs	r5, #0
	mvn	r1, r1, lsr #13
.L57:
	ldrd	r2, r3, [sp, #8]
	uxth	r0, r3
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	cmp	r3, ip
	it	eq
	cmpeq	r5, r5
	str	r0, [sp, #12]
	bne	.L58
	add	r1, sp, #4
	add	r0, sp, #8
	bl	cs_varint_decode_unsafe
	ldr	r5, [sp, #4]
	adds	r5, r5, #1
	add	r5, r5, r0
	ldr	r0, [sp, #8]
	str	r0, [r4]	@ unaligned
	ldrh	r3, [sp, #12]	@ unaligned
	strh	r3, [r4, #4]	@ unaligned
	ldr	r0, [r7, #88]
	add	r0, r0, r6
	cmp	r0, r4
	beq	.L59
	mov	r2, r5
	mov	r1, r4
	bl	memmove
.L59:
	ldr	r3, [r7, #88]
	add	r3, r3, r6
	movs	r2, #0
	adds	r6, r5, r6
	strb	r2, [r3, #-1]
	add	r4, r4, r5
	adc	r8, r8, r5, asr #31
	b	.L55
.L58:
	ldr	r0, [r2]	@ unaligned
	ldr	r3, [r2, #4]	@ unaligned
	strd	r6, r1, [r2]
	strd	r0, r3, [sp, #8]
	b	.L57
.L56:
	mov	r0, r4
	add	r1, sp, #4
	bl	cs_varint_decode_unsafe
	ldr	r3, [sp, #4]
	adds	r3, r3, #1
	add	r3, r3, r0
	add	r4, r4, r3
	b	.L55
.L63:
	.align	2
.L62:
	.word	-393216
	.size	gc_compact_strings, .-gc_compact_strings
	.section	.text.gc_check_ptr,"ax",%progbits
	.align	1
	.global	gc_check_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_check_ptr, %function
gc_check_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #4]
	push	{r4, r5, r6, lr}
	cbnz	r2, .L65
	ldr	r2, [r0]
.L65:
	mov	r3, r2
.L66:
	cbz	r3, .L72
.L70:
	ldr	r4, [r3, #4]
	cmp	r4, r1
	bhi	.L67
	ldrh	r5, [r0, #12]
	ldr	r6, [r3, #8]
	mla	r4, r6, r5, r4
	cmp	r1, r4
	bcs	.L67
	str	r3, [r0, #4]
	movs	r0, #1
.L64:
	pop	{r4, r5, r6, pc}
.L67:
	ldr	r3, [r3]
	cbz	r3, .L69
	cmp	r3, r2
	bne	.L70
.L72:
	movs	r0, #0
	b	.L64
.L69:
	ldr	r3, [r0]
	cmp	r2, r3
	bne	.L66
	b	.L72
	.size	gc_check_ptr, .-gc_check_ptr
	.section	.text.gc_check_val,"ax",%progbits
	.align	1
	.global	gc_check_val
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_check_val, %function
gc_check_val:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r1, r3
	mov	r6, r0
	mov	r0, r2
	mov	r5, r2
	mov	r4, r3
	bl	mjs_is_object_based
	cbz	r0, .L75
	mov	r1, r4
	mov	r0, r5
	bl	get_object_struct
	mov	r1, r0
	add	r0, r6, #212
.L77:
	pop	{r4, r5, r6, lr}
	b	gc_check_ptr
.L75:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_ffi_sig
	cbz	r0, .L76
	mov	r1, r4
	mov	r0, r5
	bl	mjs_get_ffi_sig_struct
	mov	r1, r0
	add	r0, r6, #252
	b	.L77
.L76:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
	.size	gc_check_val, .-gc_check_val
	.section	.text.gc_mark,"ax",%progbits
	.align	1
	.global	gc_mark
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_mark, %function
gc_mark:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	ldrd	r0, r1, [r1]
	ldr	r6, .L98
	lsrs	r3, r1, #16
	movs	r2, #0
	lsls	r3, r3, #16
	cmp	r3, r6
	it	eq
	cmpeq	r2, r2
	beq	.L79
	cmp	r2, r2
	sbcs	r6, r6, r3
	bcc	.L80
	ldr	r6, .L98+4
	cmp	r3, r6
	it	eq
	cmpeq	r2, r2
	beq	.L81
	cmn	r3, #983040
	beq	.L81
.L78:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L80:
	cmn	r3, #262144
	beq	.L81
	cmn	r3, #131072
	bne	.L78
	bl	mjs_get_ffi_sig_struct
	ldrd	r2, [r4]
	mov	r6, r0
	mov	r0, r5
	bl	gc_check_val
	cbz	r0, .L87
	ldr	r3, [r6]
	lsls	r2, r3, #31
	bmi	.L78
	orr	r3, r3, #1
	str	r3, [r6]
	b	.L78
.L81:
	bl	get_object_struct
	ldrd	r2, [r4]
	mov	r6, r0
	mov	r0, r5
	bl	gc_check_val
	cbnz	r0, .L84
.L87:
	bl	abort
.L84:
	ldr	r4, [r6]
	lsls	r1, r4, #31
	bmi	.L78
	orr	r3, r4, #1
	str	r3, [r6]
	add	r6, r5, #232
.L86:
	cmp	r4, #0
	beq	.L78
	mov	r1, r4
	mov	r0, r6
	bl	gc_check_ptr
	cmp	r0, #0
	beq	.L87
	add	r1, r4, #8
	mov	r0, r5
	bl	gc_mark
	add	r1, r4, #16
	mov	r0, r5
	bl	gc_mark
	ldr	r3, [r4]
	orr	r2, r3, #1
	str	r2, [r4]
	mov	r4, r3
	b	.L86
.L79:
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #8]
	ldr	r5, [r5, #88]
	bl	get_ptr
	adds	r1, r5, r0
	mov	r2, r0
	ldrb	r0, [r1, #-1]	@ zero_extendqisi2
	ldrh	r3, [r1, #4]	@ unaligned
	cbnz	r0, .L90
	strh	r3, [sp, #12]	@ unaligned
	ldr	r3, [sp, #12]
	ldr	r0, [r5, r2]	@ unaligned
	orr	r3, r3, #-16777216
	orr	r3, r3, #16384000
.L91:
	movs	r6, #0
	str	r6, [sp, #4]
	movs	r6, #1
	strb	r6, [r1, #-1]
	str	r4, [r5, r2]	@ unaligned
	ldrh	r2, [sp, #4]	@ unaligned
	strh	r2, [r1, #4]	@ unaligned
	str	r0, [r4]	@ unaligned
	str	r3, [r4, #4]	@ unaligned
	b	.L78
.L90:
	strh	r3, [sp, #12]	@ unaligned
	ldr	r3, [sp, #12]
	ldr	r0, [r5, r2]	@ unaligned
	orr	r3, r3, #-16777216
	orr	r3, r3, #15859712
	b	.L91
.L99:
	.align	2
.L98:
	.word	-524288
	.word	2146566144
	.size	gc_mark, .-gc_mark
	.section	.text.gc_mark_mbuf_val,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gc_mark_mbuf_val, %function
gc_mark_mbuf_val:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r5, r4, [r1]
	bic	r4, r4, #7
	mov	r6, r0
	add	r4, r4, r5
.L101:
	cmp	r5, r4
	bcc	.L102
	pop	{r4, r5, r6, pc}
.L102:
	mov	r1, r5
	mov	r0, r6
	bl	gc_mark
	adds	r5, r5, #8
	b	.L101
	.size	gc_mark_mbuf_val, .-gc_mark_mbuf_val
	.section	.text.mjs_gc,"ax",%progbits
	.align	1
	.global	mjs_gc
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_gc, %function
mjs_gc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	add	r5, r0, #152
	add	r7, r0, #176
.L104:
	cmp	r5, r7
	bne	.L105
	ldr	r5, [r4, #112]
.L106:
	ldrd	r3, r2, [r4, #112]
	add	r3, r3, r2
	cmp	r5, r3
	bcc	.L107
	add	r1, r4, #64
	mov	r0, r4
	bl	gc_mark_mbuf_val
	add	r1, r4, #28
	mov	r0, r4
	bl	gc_mark_mbuf_val
	add	r1, r4, #40
	mov	r0, r4
	bl	gc_mark_mbuf_val
	add	r1, r4, #52
	mov	r0, r4
	bl	gc_mark_mbuf_val
	ldr	r5, [r4, #196]
.L108:
	cbnz	r5, .L109
	mov	r0, r4
	bl	gc_compact_strings
	mov	r2, r5
	add	r1, r4, #212
	mov	r0, r4
	bl	gc_sweep
	mov	r2, r5
	add	r1, r4, #232
	mov	r0, r4
	bl	gc_sweep
	mov	r2, r5
	add	r1, r4, #252
	mov	r0, r4
	bl	gc_sweep
	cbz	r6, .L103
	ldr	r1, [r4, #92]
	ldr	r3, [r4, #96]
	adds	r1, r1, #100
	cmp	r3, r1
	bls	.L103
	add	r0, r4, #88
	pop	{r3, r4, r5, r6, r7, lr}
	b	mbuf_resize
.L105:
	mov	r1, r5
	mov	r0, r4
	bl	gc_mark
	adds	r5, r5, #8
	b	.L104
.L107:
	ldr	r1, [r5], #4
	mov	r0, r4
	bl	gc_mark
	b	.L106
.L109:
	add	r1, r5, #32
	mov	r0, r4
	bl	gc_mark
	add	r1, r5, #40
	mov	r0, r4
	bl	gc_mark
	ldr	r5, [r5]
	b	.L108
.L103:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mjs_gc, .-mjs_gc
	.section	.text.maybe_gc,"ax",%progbits
	.align	1
	.global	maybe_gc
	.syntax unified
	.thumb
	.thumb_func
	.type	maybe_gc, %function
maybe_gc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r1, [r0, #272]	@ zero_extendqisi2
	ands	r1, r1, #1
	push	{r3, lr}
	bne	.L116
	bl	mjs_gc
	movs	r0, #1
.L114:
	pop	{r3, pc}
.L116:
	movs	r0, #0
	b	.L114
	.size	maybe_gc, .-maybe_gc
