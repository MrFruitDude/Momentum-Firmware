@ Main firmware build of furi/core/thread_list.c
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
	.file	"thread_list.c"
	.text
	.section	.text.FuriThreadListItemDict_array_list_pair_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FuriThreadListItemDict_array_list_pair_resize, %function
FuriThreadListItemDict_array_list_pair_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	cmp	r3, r1
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	bhi	.L14
	bcs	.L1
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L8
	cmp	r1, #1073741824
	bcc	.L9
.L10:
	bl	abort
.L6:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r6, lsl #2]
	str	r7, [r3, r6, lsl #2]
.L4:
	cbnz	r0, .L5
	adds	r6, r6, #1
.L2:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L6
.L13:
	str	r5, [r4]
.L1:
	pop	{r4, r5, r6, r7, r8, pc}
.L5:
	ldr	r8, [r0]
	bl	free
	mov	r0, r8
	b	.L4
.L14:
	mov	r6, r1
	movs	r7, #0
	b	.L2
.L9:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L10
	strd	r5, r0, [r4, #4]
.L8:
	ldr	r3, [r4]
	movs	r2, #0
.L11:
	cmp	r5, r3
	bls	.L13
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L11
	.size	FuriThreadListItemDict_array_list_pair_resize, .-FuriThreadListItemDict_array_list_pair_resize
	.section	.text.furi_thread_list_alloc,"ax",%progbits
	.align	1
	.global	furi_thread_list_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_list_alloc, %function
furi_thread_list_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #52
	bl	malloc
	movs	r5, #0
	mov	r4, r0
	str	r5, [r0, #32]
	strd	r5, r5, [r0]
	strd	r5, r5, [r0, #8]
	strd	r5, r5, [r0, #24]
	movs	r1, #16
	adds	r0, r0, #24
	bl	FuriThreadListItemDict_array_list_pair_resize
	movs	r3, #10
	str	r5, [r4, #16]
	str	r3, [r4, #20]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	furi_thread_list_alloc, .-furi_thread_list_alloc
	.section	.text.furi_thread_list_free,"ax",%progbits
	.align	1
	.global	furi_thread_list_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_list_free, %function
furi_thread_list_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima122:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r5, lsl #2]
	bl	free
	adds	r5, r5, #1
.L21:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L22
	movs	r5, #0
	mov	r6, r5
.L23:
	ldr	r3, [r4, #24]
	ldr	r0, [r4, #32]
	cmp	r5, r3
	bcc	.L26
	bl	free
	ldr	r0, [r4, #8]
	bl	free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L27:
	movs	r5, #0
	b	.L21
.L26:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L24:
	cbnz	r3, .L25
	adds	r5, r5, #1
	b	.L23
.L25:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L24
	.size	furi_thread_list_free, .-furi_thread_list_free
	.section	.text.furi_thread_list_size,"ax",%progbits
	.align	1
	.global	furi_thread_list_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_list_size, %function
furi_thread_list_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L29
	mov	ip, #2
	.syntax unified
	sukima189:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	furi_thread_list_size, .-furi_thread_list_size
	.section	.text.furi_thread_list_get_at,"ax",%progbits
	.align	1
	.global	furi_thread_list_get_at
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_list_get_at, %function
furi_thread_list_get_at:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L31
.L33:
	mov	ip, #2
	.syntax unified
	sukima213:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	bl	furi_thread_list_size
	cmp	r0, r4
	bls	.L33
	ldr	r3, [r5, #8]
	ldr	r0, [r3, r4, lsl #2]
	pop	{r3, r4, r5, pc}
	.size	furi_thread_list_get_at, .-furi_thread_list_get_at
	.section	.text.furi_thread_list_get_or_insert,"ax",%progbits
	.align	1
	.global	furi_thread_list_get_or_insert
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_list_get_or_insert, %function
furi_thread_list_get_or_insert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L35
	mov	ip, #2
	.syntax unified
	sukima242:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	ldr	r3, [r0, #24]
	ldr	r2, [r0, #32]
	eor	r8, r1, r1, lsl #11
	subs	r3, r3, #1
	and	r3, r3, r8
	ldr	r3, [r2, r3, lsl #2]
.L36:
	cbnz	r3, .L39
	movs	r0, #52
	bl	malloc
	ldrd	r2, r3, [r4]
	cmp	r2, r3
	mov	r5, r0
	bcc	.L40
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r7, r1, #1
	bcc	.L41
.L43:
	bl	abort
.L39:
	ldr	r2, [r3, #4]
	cmp	r6, r2
	bne	.L37
	ldr	r5, [r3, #8]
.L34:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L37:
	ldr	r3, [r3]
	b	.L36
.L41:
	cmp	r7, #1073741824
	bcs	.L43
	ldr	r0, [r4, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L43
	strd	r7, r0, [r4, #4]
.L40:
	ldr	r7, [r4, #24]
	ldr	r3, [r4]
	ldr	r10, [r4, #32]
	ldr	r2, [r4, #8]
	add	r9, r7, #-1
	and	r9, r9, r8
	adds	r1, r3, #1
	ldr	fp, [r10, r9, lsl #2]
	str	r1, [r4]
	str	r5, [r2, r3, lsl #2]
	mov	r8, fp
.L45:
	cmp	r8, #0
	bne	.L48
	movs	r0, #12
	bl	malloc
	cmp	r0, #0
	beq	.L43
	ldr	r3, [r4, #12]
	ldr	r2, [r4, #20]
	str	fp, [r0]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r0, [r10, r9, lsl #2]
	strd	r6, r5, [r0, #4]
	str	r3, [r4, #12]
	bls	.L34
	cmp	r7, r7, lsl #1
	lsl	r6, r7, #1
	bcs	.L43
	mov	r1, r6
	add	r0, r4, #24
	bl	FuriThreadListItemDict_array_list_pair_resize
	lsl	ip, r7, #2
	mov	lr, ip
	mov	r3, r8
	add	r10, r6, #-1
.L50:
	cmp	r7, r3
	bne	.L57
	cmp	r6, #16
	ite	hi
	lsrhi	r6, r6, #2
	movls	r6, #0
	movs	r3, #3
	str	r6, [r4, #16]
	udiv	r3, ip, r3
	str	r3, [r4, #20]
	b	.L34
.L48:
	ldr	r3, [r8, #4]
	cmp	r6, r3
	bne	.L46
	str	r5, [r8, #8]
	b	.L34
.L46:
	ldr	r8, [r8]
	b	.L45
.L57:
	ldr	r1, [r4, #32]
	ldr	r2, [r1, r3, lsl #2]
	add	fp, r1, r3, lsl #2
	cbnz	r2, .L51
.L56:
	adds	r3, r3, #1
	add	lr, lr, #4
	b	.L50
.L51:
	add	r1, r1, lr
	mov	r8, #0
.L55:
	ldr	r0, [r2, #4]
	eor	r0, r0, r0, lsl #11
	and	r0, r0, r10
	cmp	r7, r0
	mov	r9, r2
	ldr	r2, [r2]
	bhi	.L59
	cmp	r8, #0
	bne	.L53
	str	r2, [fp]
.L54:
	ldr	r0, [r1]
	str	r0, [r9]
	str	r9, [r1]
.L52:
	cmp	r2, #0
	bne	.L55
	b	.L56
.L53:
	str	r2, [r8]
	b	.L54
.L59:
	mov	r8, r9
	b	.L52
	.size	furi_thread_list_get_or_insert, .-furi_thread_list_get_or_insert
	.section	.text.furi_thread_list_process,"ax",%progbits
	.align	1
	.global	furi_thread_list_process
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_list_process, %function
furi_thread_list_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r0, #40]
	strd	r3, r1, [r0, #36]
	ldr	r3, [r0, #48]
	str	r3, [r0, #44]
	mov	r4, r0
	mov	r8, r2
	bl	furi_hal_interrupt_get_time_in_isr_total
	ldrd	r2, r3, [r4, #36]
	str	r0, [r4, #48]
	sub	r9, r3, r2
	movs	r6, #0
.L69:
	ldr	r2, [r4]
	cmp	r2, r6
	bhi	.L85
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L85:
	ldr	r1, [r4, #8]
	ldr	r7, [r1, r6, lsl #2]
	ldr	r3, [r7, #48]
	cmp	r3, r8
	lsl	r5, r6, #2
	add	r0, r1, r6, lsl #2
	beq	.L70
	subs	r2, r2, #1
	adds	r5, r5, #4
	subs	r2, r2, r6
	add	r1, r1, r5
	lsls	r2, r2, #2
	bl	memmove
	ldr	r3, [r4]
	ldr	r1, [r7]
	ldr	r2, [r4, #24]
	subs	r3, r3, #1
	subs	r2, r2, #1
	str	r3, [r4]
	eor	r3, r1, r1, lsl #11
	and	lr, r3, r2
	ldr	r2, [r4, #32]
	ldr	r0, [r2, lr, lsl #2]
	movs	r5, #0
.L71:
	cbz	r0, .L74
	ldrd	ip, r3, [r0]
	cmp	r1, r3
	bne	.L86
	cbnz	r5, .L72
	str	ip, [r2, lr, lsl #2]
.L73:
	bl	free
	ldr	r3, [r4, #12]
	subs	r3, r3, #1
	str	r3, [r4, #12]
.L74:
	ldrd	r2, r3, [r4, #12]
	cmp	r2, r3
	bcs	.L76
	ldr	r5, [r4, #24]
	lsrs	r1, r5, #1
	mov	r3, r1
	movs	r0, #0
.L77:
	cmp	r5, r3
	bhi	.L81
	add	r0, r4, #24
	bl	FuriThreadListItemDict_array_list_pair_resize
	movs	r2, #3
	cmp	r5, #33
	bic	r3, r5, #1
	ite	hi
	lsrhi	r5, r5, r2
	movls	r5, #0
	udiv	r3, r3, r2
	str	r5, [r4, #16]
	str	r3, [r4, #20]
.L76:
	mov	r0, r7
	bl	free
	b	.L69
.L72:
	str	ip, [r5]
	b	.L73
.L86:
	mov	r5, r0
	mov	r0, ip
	b	.L71
.L81:
	ldr	ip, [r4, #32]
	ldr	r10, [ip, r3, lsl #2]
	lsl	fp, r3, #2
	cmp	r10, #0
	beq	.L78
	ldr	r2, [ip, r0]
	add	lr, ip, r0
.L79:
	cbnz	r2, .L80
	str	r10, [lr]
	str	r2, [ip, fp]
.L78:
	adds	r3, r3, #1
	adds	r0, r0, #4
	b	.L77
.L80:
	mov	lr, r2
	ldr	r2, [r2]
	b	.L79
.L70:
	ldrd	r2, r3, [r7, #40]
	subs	r1, r3, r2
	vmov	s14, r1	@ int
	beq	.L90
	cbz	r2, .L90
	cbz	r3, .L90
	vmov	s15, r9	@ int
	vcvt.f32.u32	s14, s14
	vcvt.f32.u32	s13, s15
	vdiv.f32	s15, s14, s13
	vldr.32	s14, .L95
	vmul.f32	s15, s15, s14
	vldr.32	s14, .L95+4
	vcmp.f32	s15, s14
	vldr.32	s14, .L95+8
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s15, s14
.L84:
	adds	r6, r6, #1
	vstr.32	s15, [r7, #36]
	b	.L69
.L90:
	vldr.32	s15, .L95+8
	b	.L84
.L96:
	.align	2
.L95:
	.word	1120403456
	.word	1128792064
	.word	0
	.size	furi_thread_list_process, .-furi_thread_list_process
	.section	.text.furi_thread_list_get_isr_time,"ax",%progbits
	.align	1
	.global	furi_thread_list_get_isr_time
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_list_get_isr_time, %function
furi_thread_list_get_isr_time:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrd	r2, r3, [r0, #44]
	subs	r3, r3, r2
	vmov	s0, r3	@ int
	ldrd	r2, r3, [r0, #36]
	subs	r3, r3, r2
	vmov	s15, r3	@ int
	vcvt.f32.u32	s0, s0
	vcvt.f32.u32	s15, s15
	vdiv.f32	s0, s0, s15
	bx	lr
	.size	furi_thread_list_get_isr_time, .-furi_thread_list_get_isr_time
