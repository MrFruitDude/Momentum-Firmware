@ Main firmware build of furi/core/memmgr_heap.c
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
	.file	"memmgr_heap.c"
	.text
	.section	.text.MemmgrHeapAllocDict_list_pair_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	MemmgrHeapAllocDict_list_pair_reset, %function
MemmgrHeapAllocDict_list_pair_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	movs	r2, #0
	ldr	r0, [r0]
	str	r2, [r3]
.L2:
	cbnz	r0, .L3
	pop	{r4, pc}
.L3:
	ldr	r4, [r0]
	bl	free
	mov	r0, r4
	b	.L2
	.size	MemmgrHeapAllocDict_list_pair_reset, .-MemmgrHeapAllocDict_list_pair_reset
	.section	.text.MemmgrHeapAllocDict_array_list_pair_clear,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	MemmgrHeapAllocDict_array_list_pair_clear, %function
MemmgrHeapAllocDict_array_list_pair_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
.L5:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	cmp	r5, r3
	bcc	.L6
	movs	r5, #0
	str	r5, [r4]
	bl	free
	movs	r3, #1
	strd	r3, r5, [r4, #4]
	pop	{r3, r4, r5, pc}
.L6:
	add	r0, r0, r5, lsl #2
	bl	MemmgrHeapAllocDict_list_pair_reset
	adds	r5, r5, #1
	b	.L5
	.size	MemmgrHeapAllocDict_array_list_pair_clear, .-MemmgrHeapAllocDict_array_list_pair_clear
	.section	.text.MemmgrHeapAllocDict_array_list_pair_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	MemmgrHeapAllocDict_array_list_pair_resize, %function
MemmgrHeapAllocDict_array_list_pair_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	cmp	r3, r1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bhi	.L18
	bcs	.L7
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L12
	cmp	r1, #1073741824
	bcc	.L13
.L14:
	bl	abort
.L10:
	ldr	r0, [r4, #8]
	add	r0, r0, r6, lsl #2
	bl	MemmgrHeapAllocDict_list_pair_reset
	adds	r6, r6, #1
.L8:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L10
.L17:
	str	r5, [r4]
.L7:
	pop	{r4, r5, r6, pc}
.L18:
	mov	r6, r1
	b	.L8
.L13:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L14
	strd	r5, r0, [r4, #4]
.L12:
	ldr	r3, [r4]
	movs	r2, #0
.L15:
	cmp	r5, r3
	bls	.L17
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L15
	.size	MemmgrHeapAllocDict_array_list_pair_resize, .-MemmgrHeapAllocDict_array_list_pair_resize
	.section	.text.MemmgrHeapThreadDict_array_list_pair_resize.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	MemmgrHeapThreadDict_array_list_pair_resize.constprop.0, %function
MemmgrHeapThreadDict_array_list_pair_resize.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r5, .L39
	ldr	r3, [r5, #12]
	cmp	r3, r0
	mov	r4, r0
	bhi	.L34
	bcs	.L23
	ldr	r3, [r5, #16]
	cmp	r0, r3
	bls	.L30
	cmp	r0, #1073741824
	bcc	.L31
.L32:
	bl	abort
.L28:
	ldr	r3, [r5, #20]
	ldr	r7, [r3, r6, lsl #2]
	str	r8, [r3, r6, lsl #2]
.L26:
	cbnz	r7, .L27
	adds	r6, r6, #1
.L24:
	ldr	r3, [r5, #12]
	cmp	r6, r3
	bcc	.L28
.L33:
	str	r4, [r5, #12]
.L23:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L27:
	mov	r0, r7
	ldr	r9, [r0], #20
	bl	MemmgrHeapAllocDict_array_list_pair_clear
	mov	r0, r7
	bl	free
	mov	r7, r9
	b	.L26
.L34:
	mov	r6, r0
	mov	r8, #0
	b	.L24
.L31:
	lsls	r1, r0, #2
	ldr	r0, [r5, #20]
	bl	realloc
	cmp	r0, #0
	beq	.L32
	strd	r4, r0, [r5, #16]
.L30:
	ldr	r3, [r5, #12]
	ldr	r0, [r5, #20]
	subs	r2, r4, r3
	lsls	r2, r2, #2
	cmp	r4, r3
	it	cc
	movcc	r2, #0
	movs	r1, #0
	add	r0, r0, r3, lsl #2
	bl	memset
	b	.L33
.L40:
	.align	2
.L39:
	.word	memmgr_heap_thread_dict
	.size	MemmgrHeapThreadDict_array_list_pair_resize.constprop.0, .-MemmgrHeapThreadDict_array_list_pair_resize.constprop.0
	.section	.text.MemmgrHeapAllocDict_list_pair_init_set.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	MemmgrHeapAllocDict_list_pair_init_set.isra.0, %function
MemmgrHeapAllocDict_list_pair_init_set.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
.L42:
	cbnz	r4, .L44
	str	r4, [r5]
	pop	{r3, r4, r5, pc}
.L44:
	movs	r0, #12
	bl	malloc
	str	r0, [r5]
	cbnz	r0, .L43
	bl	abort
.L43:
	ldr	r3, [r4, #4]
	str	r3, [r0, #4]
	ldr	r3, [r4, #8]
	str	r3, [r0, #8]
	ldr	r4, [r4]
	mov	r5, r0
	b	.L42
	.size	MemmgrHeapAllocDict_list_pair_init_set.isra.0, .-MemmgrHeapAllocDict_list_pair_init_set.isra.0
	.section	.text.MemmgrHeapAllocDict_array_list_pair_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	MemmgrHeapAllocDict_array_list_pair_set, %function
MemmgrHeapAllocDict_array_list_pair_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, r1
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r6, r1
	beq	.L45
	ldr	r5, [r1]
	ldr	r3, [r0, #4]
	cmp	r5, r3
	bls	.L47
	cmp	r5, #1073741824
	bcc	.L48
.L49:
	bl	abort
.L48:
	ldr	r0, [r0, #8]
	lsls	r1, r5, #2
	bl	realloc
	cmp	r0, #0
	beq	.L49
	strd	r5, r0, [r4, #4]
.L47:
	ldr	r5, [r4]
	ldr	r3, [r6]
	cmp	r5, r3
	it	cs
	movcs	r5, r3
	movs	r7, #0
.L50:
	cmp	r7, r5
	bne	.L52
.L53:
	ldr	r3, [r6]
	cmp	r3, r5
	bhi	.L54
.L55:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L56
	ldr	r3, [r6]
	str	r3, [r4]
.L45:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L52:
	ldr	r0, [r4, #8]
	ldr	r9, [r6, #8]
	add	r8, r0, r7, lsl #2
	add	r3, r9, r7, lsl #2
	cmp	r8, r3
	beq	.L51
	mov	r0, r8
	bl	MemmgrHeapAllocDict_list_pair_reset
	ldr	r1, [r9, r7, lsl #2]
	mov	r0, r8
	bl	MemmgrHeapAllocDict_list_pair_init_set.isra.0
.L51:
	adds	r7, r7, #1
	b	.L50
.L54:
	ldr	r3, [r6, #8]
	ldr	r0, [r4, #8]
	ldr	r1, [r3, r5, lsl #2]
	add	r0, r0, r5, lsl #2
	bl	MemmgrHeapAllocDict_list_pair_init_set.isra.0
	adds	r5, r5, #1
	b	.L53
.L56:
	ldr	r0, [r4, #8]
	add	r0, r0, r5, lsl #2
	bl	MemmgrHeapAllocDict_list_pair_reset
	adds	r5, r5, #1
	b	.L55
	.size	MemmgrHeapAllocDict_array_list_pair_set, .-MemmgrHeapAllocDict_array_list_pair_set
	.section	.text.MemmgrHeapThreadDict_get.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	MemmgrHeapThreadDict_get.constprop.0, %function
MemmgrHeapThreadDict_get.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r0, .L65
	ldr	r1, [r0, #12]
	eor	r2, r3, r3, lsl #11
	subs	r1, r1, #1
	ands	r2, r2, r1
	ldr	r1, [r0, #20]
	ldr	r0, [r1, r2, lsl #2]
.L61:
	cbnz	r0, .L64
	bx	lr
.L64:
	ldr	r2, [r0, #4]
	cmp	r3, r2
	bne	.L62
	adds	r0, r0, #8
	bx	lr
.L62:
	ldr	r0, [r0]
	b	.L61
.L66:
	.align	2
.L65:
	.word	memmgr_heap_thread_dict
	.size	MemmgrHeapThreadDict_get.constprop.0, .-MemmgrHeapThreadDict_get.constprop.0
	.section	.text.memmgr_heap_init,"ax",%progbits
	.align	1
	.global	memmgr_heap_init
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_heap_init, %function
memmgr_heap_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L68
	movs	r5, #0
	movs	r0, #16
	strd	r5, r5, [r4, #12]
	str	r5, [r4]
	str	r5, [r4, #20]
	bl	MemmgrHeapThreadDict_array_list_pair_resize.constprop.0
	movs	r3, #10
	str	r5, [r4, #4]
	str	r3, [r4, #8]
	pop	{r3, r4, r5, pc}
.L69:
	.align	2
.L68:
	.word	memmgr_heap_thread_dict
	.size	memmgr_heap_init, .-memmgr_heap_init
	.section	.text.memmgr_heap_enable_thread_trace,"ax",%progbits
	.align	1
	.global	memmgr_heap_enable_thread_trace
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_heap_enable_thread_trace, %function
memmgr_heap_enable_thread_trace:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, .L91
	sub	sp, sp, #24
	mov	r7, r0
	bl	vTaskSuspendAll
	ldr	r3, [r6]
	mov	r0, r7
	adds	r3, r3, #1
	str	r3, [r6]
	bl	MemmgrHeapThreadDict_get.constprop.0
	mov	r4, r0
	cbz	r0, .L71
	mov	ip, #2
	.syntax unified
	sukima457:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	strd	r0, r0, [sp, #12]
	ldr	r5, .L91+4
	str	r0, [sp]
	str	r0, [sp, #20]
	movs	r1, #16
	add	r0, sp, #12
	bl	MemmgrHeapAllocDict_array_list_pair_resize
	movs	r3, #10
	str	r3, [sp, #8]
	ldr	r3, [r5, #12]
	ldr	r9, [r5, #20]
	str	r4, [sp, #4]
	eor	r8, r7, r7, lsl #11
	subs	r3, r3, #1
	and	r8, r8, r3
	ldr	r10, [r9, r8, lsl #2]
	mov	r4, r10
.L72:
	cbnz	r4, .L75
	movs	r0, #32
	bl	malloc
	cbnz	r0, .L76
.L78:
	bl	abort
.L75:
	ldr	r3, [r4, #4]
	cmp	r7, r3
	bne	.L73
	ldr	r3, [sp]
	str	r3, [r4, #8]
	movs	r2, #0
	movs	r3, #10
	strd	r2, r3, [r4, #12]
	add	r1, sp, #12
	add	r0, r4, #20
	bl	MemmgrHeapAllocDict_array_list_pair_set
.L74:
	add	r0, sp, #12
	bl	MemmgrHeapAllocDict_array_list_pair_clear
	ldr	r3, [r6]
	subs	r3, r3, #1
	str	r3, [r6]
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	xTaskResumeAll
.L73:
	ldr	r4, [r4]
	b	.L72
.L76:
	ldr	r3, [sp]
	str	r10, [r0]
	str	r0, [r9, r8, lsl #2]
	strd	r3, r4, [r0, #8]
	movs	r3, #10
	strd	r3, r4, [r0, #16]
	strd	r4, r4, [r0, #24]
	str	r7, [r0, #4]
	add	r1, sp, #12
	adds	r0, r0, #20
	bl	MemmgrHeapAllocDict_array_list_pair_set
	ldr	r3, [r5]
	ldr	r2, [r5, #8]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r3, [r5]
	bls	.L74
	ldr	r7, [r5, #12]
	cmp	r7, r7, lsl #1
	lsl	r4, r7, #1
	bcs	.L78
	mov	r0, r4
	bl	MemmgrHeapThreadDict_array_list_pair_resize.constprop.0
	ldr	r0, [r5, #20]
	lsl	ip, r7, #2
	sub	lr, r0, #4
	add	r1, r0, r7, lsl #2
	add	r10, r4, #-1
	add	r0, r0, r7, lsl #3
.L79:
	cmp	r0, r1
	bne	.L85
	cmp	r4, #16
	ite	hi
	lsrhi	r4, r4, #2
	movls	r4, #0
	movs	r3, #3
	str	r4, [r5, #4]
	udiv	r3, ip, r3
	str	r3, [r5, #8]
	b	.L74
.L85:
	ldr	r3, [lr, #4]!
	cbnz	r3, .L87
.L84:
	adds	r1, r1, #4
	b	.L79
.L87:
	mov	r8, #0
.L80:
	ldr	r2, [r3, #4]
	eor	r2, r2, r2, lsl #11
	and	r2, r2, r10
	cmp	r7, r2
	mov	r9, r3
	ldr	r3, [r3]
	bhi	.L88
	cmp	r8, #0
	bne	.L82
	str	r3, [lr]
.L83:
	ldr	r2, [r1]
	str	r2, [r9]
	str	r9, [r1]
.L81:
	cmp	r3, #0
	bne	.L80
	b	.L84
.L82:
	str	r3, [r8]
	b	.L83
.L88:
	mov	r8, r9
	b	.L81
.L92:
	.align	2
.L91:
	.word	memmgr_heap_thread_trace_depth
	.word	memmgr_heap_thread_dict
	.size	memmgr_heap_enable_thread_trace, .-memmgr_heap_enable_thread_trace
	.section	.text.memmgr_heap_disable_thread_trace,"ax",%progbits
	.align	1
	.global	memmgr_heap_disable_thread_trace
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_heap_disable_thread_trace, %function
memmgr_heap_disable_thread_trace:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, .L114
	ldr	r6, .L114+4
	mov	r5, r0
	bl	vTaskSuspendAll
	ldr	r3, [r7]
	ldr	r2, [r6, #12]
	ldr	r0, [r6, #20]
	adds	r3, r3, #1
	subs	r2, r2, #1
	str	r3, [r7]
	eor	r3, r5, r5, lsl #11
	and	ip, r3, r2
	movs	r2, #0
	ldr	r4, [r0, ip, lsl #2]
.L94:
	cbnz	r4, .L99
	ldrd	r2, r3, [r6]
	cmp	r2, r3
	bcs	.L100
	mov	r5, r4
	b	.L97
.L99:
	ldrd	r1, r3, [r4]
	cmp	r5, r3
	bne	.L107
	cbnz	r2, .L95
	str	r1, [r0, ip, lsl #2]
.L96:
	add	r0, r4, #20
	bl	MemmgrHeapAllocDict_array_list_pair_clear
	mov	r0, r4
	bl	free
	ldr	r3, [r6]
	ldr	r2, [r6, #4]
	subs	r3, r3, #1
	cmp	r3, r2
	str	r3, [r6]
	bcs	.L98
	movs	r5, #1
.L97:
	ldr	r4, [r6, #12]
	ldr	ip, [r6, #20]
	lsrs	r0, r4, #1
	mov	r1, ip
	mov	r3, r0
.L101:
	cmp	r4, r3
	bhi	.L105
	bl	MemmgrHeapThreadDict_array_list_pair_resize.constprop.0
	movs	r2, #3
	cmp	r4, #33
	bic	r3, r4, #1
	ite	hi
	lsrhi	r4, r4, r2
	movls	r4, #0
	udiv	r3, r3, r2
	str	r4, [r6, #4]
	str	r3, [r6, #8]
	cbnz	r5, .L98
.L100:
	mov	ip, #2
	.syntax unified
	sukima719:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
	str	r1, [r2]
	b	.L96
.L107:
	mov	r2, r4
	mov	r4, r1
	b	.L94
.L105:
	ldr	r8, [ip, r3, lsl #2]
	cmp	r8, #0
	beq	.L102
	ldr	r2, [r1]
	mov	lr, r1
.L103:
	cbnz	r2, .L104
	str	r8, [lr]
	str	r2, [ip, r3, lsl #2]
.L102:
	adds	r3, r3, #1
	adds	r1, r1, #4
	b	.L101
.L104:
	mov	lr, r2
	ldr	r2, [r2]
	b	.L103
.L98:
	ldr	r3, [r7]
	subs	r3, r3, #1
	str	r3, [r7]
	pop	{r4, r5, r6, r7, r8, lr}
	b	xTaskResumeAll
.L115:
	.align	2
.L114:
	.word	memmgr_heap_thread_trace_depth
	.word	memmgr_heap_thread_dict
	.size	memmgr_heap_disable_thread_trace, .-memmgr_heap_disable_thread_trace
	.section	.text.memmgr_heap_get_thread_memory,"ax",%progbits
	.align	1
	.global	memmgr_heap_get_thread_memory
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_heap_get_thread_memory, %function
memmgr_heap_get_thread_memory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, .L130
	mov	r4, r0
	bl	vTaskSuspendAll
	ldr	r3, [r5]
	mov	r0, r4
	adds	r3, r3, #1
	str	r3, [r5]
	bl	MemmgrHeapThreadDict_get.constprop.0
	cbz	r0, .L125
	ldr	r1, [r0, #20]
	ldr	r3, [r1]
	movs	r2, #0
.L118:
	cbz	r3, .L120
	movs	r4, #0
.L124:
	ldr	r6, [r3, #4]
	cbz	r6, .L121
	ldr	r7, [r6, #-4]
	cmp	r7, #0
	bge	.L121
	ldr	r6, [r6, #-8]
	cbnz	r6, .L121
	ldr	r6, [r3, #8]
	add	r4, r4, r6
.L121:
	ldr	r3, [r3]
.L122:
	cmp	r3, #0
	bne	.L124
	ldr	r3, [r0, #12]
	adds	r2, r2, #1
	cmp	r2, r3
	bcs	.L117
	ldr	r3, [r1, r2, lsl #2]
	b	.L122
.L120:
	ldr	r4, [r0, #12]
	adds	r2, r2, #1
	cmp	r2, r4
	bcs	.L126
	ldr	r3, [r1, r2, lsl #2]
	b	.L118
.L126:
	mov	r4, r3
.L117:
	ldr	r3, [r5]
	subs	r3, r3, #1
	str	r3, [r5]
	bl	xTaskResumeAll
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L125:
	mov	r4, #-1
	b	.L117
.L131:
	.align	2
.L130:
	.word	memmgr_heap_thread_trace_depth
	.size	memmgr_heap_get_thread_memory, .-memmgr_heap_get_thread_memory
	.section	.rodata.memmgr_heap_printf_free_blocks.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"A %p S %lu\015\012\000"
	.section	.text.memmgr_heap_printf_free_blocks,"ax",%progbits
	.align	1
	.global	memmgr_heap_printf_free_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_heap_printf_free_blocks, %function
memmgr_heap_printf_free_blocks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L135
	ldr	r5, .L135+4
	ldr	r4, [r3]
	ldr	r3, [r5]
	ldr	r6, .L135+8
	eors	r4, r4, r3
.L133:
	ldr	r2, [r4]
	ldr	r3, [r5]
	cmp	r2, r3
	bne	.L134
	pop	{r4, r5, r6, pc}
.L134:
	ldr	r2, [r4, #4]
	mov	r1, r4
	mov	r0, r6
	bl	printf
	ldr	r4, [r4]
	ldr	r3, [r5]
	eors	r4, r4, r3
	b	.L133
.L136:
	.align	2
.L135:
	.word	xStart
	.word	xHeapCanary
	.word	.LC0
	.size	memmgr_heap_printf_free_blocks, .-memmgr_heap_printf_free_blocks
	.section	.rodata.pvPortMalloc.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"out of memory\000"
.LC2:
	.ascii	"malloc(0)\000"
.LC3:
	.ascii	"memmgt in ISR\000"
	.section	.text.pvPortMalloc,"ax",%progbits
	.align	1
	.global	pvPortMalloc
	.syntax unified
	.thumb
	.thumb_func
	.type	pvPortMalloc, %function
pvPortMalloc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	sub	sp, sp, #20
	.syntax unified
	MRS r10, ipsr
	.thumb
	.syntax unified
	cmp	r10, #0
	beq	.L138
	ldr	ip, .L218+48
.L214:
	.syntax unified
	sukima925:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L138:
	subs	r3, r0, #1
	adds	r3, r3, #10
	ldr	r6, .L218
	bls	.L139
	bl	vTaskSuspendAll
	ldr	r3, [r6]
	cbz	r3, .L140
.L153:
	bl	furi_thread_get_current_id
	cmp	r0, #0
	bne	.L182
	bl	xTaskResumeAll
.L154:
	ldr	r3, .L218+4
	b	.L181
.L140:
	movs	r4, #0
.L143:
	ldr	r3, .L218+8
	ldr	r5, .L218+12
	ldr	r8, [r3]
	ldr	r2, .L218+16
	tst	r8, #7
	sub	r5, r5, r2
	beq	.L150
	add	r2, r8, #7
	bic	r2, r2, #7
	add	r5, r5, r8
	subs	r5, r5, r2
	mov	r8, r2
.L150:
	ldr	r9, .L218+36
	mov	r0, r9
	bl	vApplicationGetRandomHeapCanary
	ldr	r2, [r9]
	ldr	r3, .L218+20
	eor	r1, r2, r8
	str	r1, [r3]
	movs	r1, #0
	str	r1, [r3, #4]
	add	r3, r8, r5
	subs	r3, r3, #8
	bic	r3, r3, #7
	strd	r2, r1, [r3]
	str	r3, [r6]
	sub	r1, r3, r8
	eors	r2, r2, r3
	ldr	r3, .L218+24
	str	r1, [r8, #4]
	str	r1, [r3]
	ldr	r3, .L218+28
	str	r2, [r8]
	str	r1, [r3]
	bl	memmgr_heap_init
	b	.L149
.L139:
	ands	r3, r0, #7
	add	r4, r0, #8
	bne	.L144
	bl	vTaskSuspendAll
	ldr	r3, [r6]
	cmp	r3, #0
	beq	.L143
	cmp	r4, #0
	bge	.L145
.L217:
	bl	furi_thread_get_current_id
	cmp	r0, #0
	bne	.L186
	bl	xTaskResumeAll
.L146:
	ldr	r3, .L218+32
.L181:
	mov	ip, r3
	b	.L214
.L144:
	sub	r2, r3, #9
	cmp	r2, r4
	bcs	.L147
	bl	vTaskSuspendAll
	ldr	r3, [r6]
	cmp	r3, #0
	beq	.L140
	mov	r4, r10
	mov	r5, r10
.L148:
	bl	furi_thread_get_current_id
	cmp	r0, #0
	bne	.L141
.L162:
	bl	xTaskResumeAll
	cmp	r5, #0
	bne	.L180
	cmp	r4, #0
	beq	.L154
	b	.L146
.L147:
	add	r4, r0, #16
	subs	r4, r4, r3
	bl	vTaskSuspendAll
	ldr	r3, [r6]
	cmp	r3, #0
	beq	.L143
.L149:
	cmp	r4, #0
	blt	.L217
	beq	.L153
.L145:
	ldr	lr, .L218+28
	ldr	r0, [lr]
	cmp	r0, r4
	bcc	.L217
	ldr	r3, .L218+36
	ldr	r2, .L218+20
	ldr	r1, [r3]
	ldr	r3, [r2]
	eors	r3, r3, r1
.L156:
	ldr	ip, [r3, #4]
	cmp	ip, r4
	bcs	.L157
	ldr	r5, [r3]
	cmp	r5, r1
	bne	.L158
.L157:
	ldr	r5, [r6]
	cmp	r5, r3
	beq	.L217
	ldr	r5, [r2]
	ldr	r8, [r3]
	str	r8, [r2]
	sub	r6, ip, r4
	eors	r5, r5, r1
	cmp	r6, #16
	add	r5, r5, #8
	bls	.L160
	add	ip, r3, r4
	str	r6, [ip, #4]
	eor	r6, ip, r1
	str	r4, [r3, #4]
	str	r8, [r3, r4]
	str	r6, [r2]
.L160:
	ldr	r6, .L218+24
	ldr	r10, [r3, #4]
	ldr	r2, [r6]
	sub	r0, r0, r10
	cmp	r0, r2
	orr	r2, r10, #-2147483648
	strd	r1, r2, [r3]
	ldr	r2, .L218+40
	str	r0, [lr]
	ldr	r3, [r2]
	it	cc
	strcc	r0, [r6]
	adds	r3, r3, #1
	str	r3, [r2]
	b	.L148
.L158:
	mov	r2, r3
	eor	r3, r5, r1
	b	.L156
.L182:
	movs	r4, #0
.L186:
	movs	r5, #0
.L141:
	ldr	r3, .L218+44
	ldr	r9, [r3]
	cmp	r9, #0
	bne	.L162
	ldr	r2, [r3]
	adds	r2, r2, #1
	str	r2, [r3]
	bl	MemmgrHeapThreadDict_get.constprop.0
	mov	r6, r0
	cbz	r0, .L164
	ldr	r8, [r0, #12]
	eor	r3, r5, r5, lsl #11
	add	r2, r8, #-1
	ands	r3, r3, r2
	ldr	r2, [r0, #20]
	ldr	r1, [r2, r3, lsl #2]
	mov	fp, r1
.L165:
	cmp	fp, #0
	bne	.L167
	movs	r0, #12
	strd	r3, r2, [sp, #4]
	str	r1, [sp]
	bl	malloc
	ldrd	r1, r3, [sp]
	ldr	r2, [sp, #8]
	cbnz	r0, .L168
.L170:
	bl	abort
.L167:
	ldr	r0, [fp, #4]
	cmp	r5, r0
	bne	.L166
	str	r10, [fp, #8]
.L164:
	ldr	r2, .L218+44
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	b	.L162
.L166:
	ldr	fp, [fp]
	b	.L165
.L168:
	str	r1, [r0]
	str	r0, [r2, r3, lsl #2]
	ldr	r3, [r6]
	ldr	r2, [r6, #8]
	adds	r3, r3, #1
	cmp	r3, r2
	strd	r5, r10, [r0, #4]
	str	r3, [r6]
	bls	.L164
	cmp	r8, r8, lsl #1
	lsl	r10, r8, #1
	bcs	.L170
	mov	r1, r10
	add	r0, r6, #12
	bl	MemmgrHeapAllocDict_array_list_pair_resize
	lsl	r3, r8, #2
	add	r2, r10, #-1
	str	r3, [sp, #4]
	mov	ip, r3
	str	r2, [sp, #12]
	mov	r3, fp
.L171:
	cmp	r8, r3
	bne	.L177
	cmp	r10, #16
	it	hi
	lsrhi	r9, r10, #2
	ldr	r2, [sp, #4]
	str	r9, [r6, #4]
	movs	r3, #3
	udiv	r3, r2, r3
	str	r3, [r6, #8]
	b	.L164
.L177:
	ldr	r0, [r6, #20]
	add	r2, r0, r3, lsl #2
	str	r2, [sp, #8]
	ldr	r2, [r0, r3, lsl #2]
	cbz	r2, .L172
	add	r1, r0, ip
	str	r1, [sp]
	mov	lr, #0
.L173:
	ldr	r1, [r2, #4]
	ldr	r0, [sp, #12]
	eor	r1, r1, r1, lsl #11
	ands	r1, r1, r0
	cmp	r8, r1
	mov	fp, r2
	ldr	r2, [r2]
	bhi	.L187
	cmp	lr, #0
	bne	.L175
	ldr	r1, [sp, #8]
	str	r2, [r1]
.L176:
	ldr	r1, [sp]
	ldr	r1, [r1]
	str	r1, [fp]
	ldr	r1, [sp]
	str	fp, [r1]
.L174:
	cmp	r2, #0
	bne	.L173
.L172:
	adds	r3, r3, #1
	add	ip, ip, #4
	b	.L171
.L175:
	str	r2, [lr]
	b	.L176
.L187:
	mov	lr, fp
	b	.L174
.L180:
	mov	r2, r7
	movs	r1, #0
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	memset
.L219:
	.align	2
.L218:
	.word	pxEnd
	.word	.LC2
	.word	ucHeap
	.word	__heap_end__
	.word	__heap_start__
	.word	xStart
	.word	xMinimumEverFreeBytesRemaining
	.word	xFreeBytesRemaining
	.word	.LC1
	.word	xHeapCanary
	.word	xNumberOfSuccessfulAllocations
	.word	memmgr_heap_thread_trace_depth
	.word	.LC3
	.size	pvPortMalloc, .-pvPortMalloc
	.section	.text.vPortFree,"ax",%progbits
	.align	1
	.global	vPortFree
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortFree, %function
vPortFree:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	.syntax unified
	MRS r1, ipsr
	.thumb
	.syntax unified
	cbz	r1, .L221
	ldr	ip, .L263+20
	.syntax unified
	sukima1340:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L221:
	cmp	r0, #0
	beq	.L220
	ldr	r3, [r0, #-4]
	cmp	r3, #0
	bge	.L220
	ldr	r2, .L263
	ldr	r4, [r0, #-8]
	ldr	r2, [r2]
	cmp	r4, r2
	bne	.L220
	bic	r2, r3, #-2147483648
	bic	r3, r2, #7
	str	r2, [r0, #-4]
	cbz	r3, .L223
	subs	r2, r2, #8
	bl	memset
.L223:
	bl	vTaskSuspendAll
	ldr	r2, .L263+4
	ldr	r3, [r5, #-4]
	ldr	r1, [r2]
	add	r3, r3, r1
	str	r3, [r2]
	bl	furi_thread_get_current_id
	cmp	r0, #0
	beq	.L224
	ldr	r8, .L263+24
	ldr	r7, [r8]
	cmp	r7, #0
	bne	.L224
	ldr	r3, [r8]
	adds	r3, r3, #1
	str	r3, [r8]
	bl	MemmgrHeapThreadDict_get.constprop.0
	mov	r4, r0
	cbz	r0, .L225
	ldr	r2, [r0, #12]
	eor	r3, r5, r5, lsl #11
	subs	r2, r2, #1
	ands	r3, r3, r2
	ldr	r2, [r0, #20]
	ldr	r0, [r2, r3, lsl #2]
	mov	r1, r7
.L226:
	cbz	r0, .L229
	ldrd	ip, r6, [r0]
	cmp	r5, r6
	bne	.L243
	cmp	r1, #0
	bne	.L227
	str	ip, [r2, r3, lsl #2]
.L228:
	bl	free
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
.L229:
	ldrd	r2, r3, [r4]
	cmp	r2, r3
	bcs	.L225
	ldr	r9, [r4, #12]
	lsr	r1, r9, #1
	movs	r0, #0
	mov	r3, r1
.L232:
	cmp	r9, r3
	bhi	.L236
	add	r0, r4, #12
	bl	MemmgrHeapAllocDict_array_list_pair_resize
	movs	r2, #3
	cmp	r9, #33
	it	hi
	lsrhi	r7, r9, r2
	bic	r3, r9, #1
	str	r7, [r4, #4]
	udiv	r3, r3, r2
	str	r3, [r4, #8]
.L225:
	ldr	r3, [r8]
	subs	r3, r3, #1
	str	r3, [r8]
.L224:
	ldr	r2, .L263
	ldr	r0, [r2]
	ldr	r2, .L263+8
	sub	r3, r5, #8
.L238:
	ldr	r4, [r2]
	mov	r1, r2
	eor	r2, r4, r0
	cmp	r3, r2
	bhi	.L238
	ldr	r6, [r1, #4]
	adds	r7, r1, r6
	cmp	r3, r7
	itttt	eq
	ldreq	r3, [r5, #-4]
	addeq	r3, r3, r6
	streq	r3, [r1, #4]
	moveq	r3, r1
	ldr	r5, [r3, #4]
	adds	r6, r3, r5
	cmp	r2, r6
	bne	.L240
	ldr	r4, .L263+12
	ldr	r4, [r4]
	cmp	r2, r4
	itttt	ne
	ldrne	r4, [r2, #4]
	addne	r4, r4, r5
	strne	r4, [r3, #4]
	ldrne	r4, [r2]
	it	eq
	eoreq	r4, r0, r2
.L240:
	ldr	r2, .L263+16
	str	r4, [r3]
	cmp	r1, r3
	it	ne
	eorne	r0, r0, r3
	ldr	r3, [r2]
	it	ne
	strne	r0, [r1]
	adds	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	xTaskResumeAll
.L227:
	str	ip, [r1]
	b	.L228
.L243:
	mov	r1, r0
	mov	r0, ip
	b	.L226
.L236:
	ldr	ip, [r4, #20]
	ldr	r10, [ip, r3, lsl #2]
	lsl	fp, r3, #2
	cmp	r10, #0
	beq	.L233
	ldr	r2, [ip, r0]
	add	lr, ip, r0
.L234:
	cbnz	r2, .L235
	str	r10, [lr]
	str	r2, [ip, fp]
.L233:
	adds	r3, r3, #1
	adds	r0, r0, #4
	b	.L232
.L235:
	mov	lr, r2
	ldr	r2, [r2]
	b	.L234
.L220:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L264:
	.align	2
.L263:
	.word	xHeapCanary
	.word	xFreeBytesRemaining
	.word	xStart
	.word	pxEnd
	.word	xNumberOfSuccessfulFrees
	.word	.LC3
	.word	memmgr_heap_thread_trace_depth
	.size	vPortFree, .-vPortFree
	.section	.text.xPortGetFreeHeapSize,"ax",%progbits
	.align	1
	.global	xPortGetFreeHeapSize
	.syntax unified
	.thumb
	.thumb_func
	.type	xPortGetFreeHeapSize, %function
xPortGetFreeHeapSize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L266
	ldr	r0, [r3]
	bx	lr
.L267:
	.align	2
.L266:
	.word	xFreeBytesRemaining
	.size	xPortGetFreeHeapSize, .-xPortGetFreeHeapSize
	.section	.text.xPortGetMinimumEverFreeHeapSize,"ax",%progbits
	.align	1
	.global	xPortGetMinimumEverFreeHeapSize
	.syntax unified
	.thumb
	.thumb_func
	.type	xPortGetMinimumEverFreeHeapSize, %function
xPortGetMinimumEverFreeHeapSize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L269
	ldr	r0, [r3]
	bx	lr
.L270:
	.align	2
.L269:
	.word	xMinimumEverFreeBytesRemaining
	.size	xPortGetMinimumEverFreeHeapSize, .-xPortGetMinimumEverFreeHeapSize
	.section	.text.xPortResetHeapMinimumEverFreeHeapSize,"ax",%progbits
	.align	1
	.global	xPortResetHeapMinimumEverFreeHeapSize
	.syntax unified
	.thumb
	.thumb_func
	.type	xPortResetHeapMinimumEverFreeHeapSize, %function
xPortResetHeapMinimumEverFreeHeapSize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L272
	ldr	r2, [r3]
	ldr	r3, .L272+4
	str	r2, [r3]
	bx	lr
.L273:
	.align	2
.L272:
	.word	xFreeBytesRemaining
	.word	xMinimumEverFreeBytesRemaining
	.size	xPortResetHeapMinimumEverFreeHeapSize, .-xPortResetHeapMinimumEverFreeHeapSize
	.section	.text.vPortInitialiseBlocks,"ax",%progbits
	.align	1
	.global	vPortInitialiseBlocks
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortInitialiseBlocks, %function
vPortInitialiseBlocks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	vPortInitialiseBlocks, .-vPortInitialiseBlocks
	.section	.text.pvPortCalloc,"ax",%progbits
	.align	1
	.global	pvPortCalloc
	.syntax unified
	.thumb
	.thumb_func
	.type	pvPortCalloc, %function
pvPortCalloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbz	r0, .L276
	umull	r2, r3, r1, r0
	cbnz	r3, .L279
.L276:
	mul	r4, r1, r0
	mov	r0, r4
	bl	pvPortMalloc
	mov	r5, r0
	cbnz	r0, .L280
.L279:
	movs	r5, #0
.L275:
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L280:
	mov	r2, r4
	movs	r1, #0
	bl	memset
	b	.L275
	.size	pvPortCalloc, .-pvPortCalloc
	.section	.text.vPortGetHeapStats,"ax",%progbits
	.align	1
	.global	vPortGetHeapStats
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortGetHeapStats, %function
vPortGetHeapStats:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	bl	vTaskSuspendAll
	ldr	r3, .L292
	ldr	r2, .L292+4
	ldr	r3, [r3]
	ldr	r2, [r2]
	cmp	r3, r2
	beq	.L291
	ldr	r1, .L292+8
	movs	r5, #0
	ldr	r0, [r1]
	eors	r3, r3, r2
	mov	r7, #-1
	mov	r6, r5
.L289:
	cmp	r0, r3
	bne	.L290
.L288:
	bl	xTaskResumeAll
	strd	r5, r7, [r4, #4]
	str	r6, [r4, #12]
	bl	vPortEnterCritical
	ldr	r3, .L292+12
	ldr	r3, [r3]
	str	r3, [r4]
	ldr	r3, .L292+16
	ldr	r3, [r3]
	str	r3, [r4, #20]
	ldr	r3, .L292+20
	ldr	r3, [r3]
	str	r3, [r4, #24]
	ldr	r3, .L292+24
	ldr	r3, [r3]
	str	r3, [r4, #16]
	pop	{r3, r4, r5, r6, r7, lr}
	b	vPortExitCritical
.L290:
	ldr	r1, [r3, #4]
	ldr	r3, [r3]
	cmp	r5, r1
	it	cc
	movcc	r5, r1
	cmp	r7, r1
	add	r6, r6, #1
	it	cs
	movcs	r7, r1
	eors	r3, r3, r2
	b	.L289
.L291:
	movs	r5, #0
	mov	r7, #-1
	mov	r6, r5
	b	.L288
.L293:
	.align	2
.L292:
	.word	xStart
	.word	xHeapCanary
	.word	pxEnd
	.word	xFreeBytesRemaining
	.word	xNumberOfSuccessfulAllocations
	.word	xNumberOfSuccessfulFrees
	.word	xMinimumEverFreeBytesRemaining
	.size	vPortGetHeapStats, .-vPortGetHeapStats
	.section	.text.memmgr_heap_get_max_free_block,"ax",%progbits
	.align	1
	.global	memmgr_heap_get_max_free_block
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_heap_get_max_free_block, %function
memmgr_heap_get_max_free_block:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #36
	add	r0, sp, #4
	bl	vPortGetHeapStats
	ldr	r0, [sp, #8]
	add	sp, sp, #36
	@ sp needed
	ldr	pc, [sp], #4
	.size	memmgr_heap_get_max_free_block, .-memmgr_heap_get_max_free_block
	.section	.text.vPortHeapResetState,"ax",%progbits
	.align	1
	.global	vPortHeapResetState
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortHeapResetState, %function
vPortHeapResetState:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L296
	movs	r3, #0
	str	r3, [r2]
	ldr	r2, .L296+4
	str	r3, [r2]
	ldr	r2, .L296+8
	str	r3, [r2]
	ldr	r2, .L296+12
	str	r3, [r2]
	ldr	r2, .L296+16
	str	r3, [r2]
	bx	lr
.L297:
	.align	2
.L296:
	.word	pxEnd
	.word	xFreeBytesRemaining
	.word	xMinimumEverFreeBytesRemaining
	.word	xNumberOfSuccessfulAllocations
	.word	xNumberOfSuccessfulFrees
	.size	vPortHeapResetState, .-vPortHeapResetState
	.section	.bss.memmgr_heap_thread_trace_depth,"aw",%nobits
	.align	2
	.type	memmgr_heap_thread_trace_depth, %object
	.size	memmgr_heap_thread_trace_depth, 4
memmgr_heap_thread_trace_depth:
	.space	4
	.section	.bss.memmgr_heap_thread_dict,"aw",%nobits
	.align	2
	.type	memmgr_heap_thread_dict, %object
	.size	memmgr_heap_thread_dict, 24
memmgr_heap_thread_dict:
	.space	24
	.section	.bss.xNumberOfSuccessfulFrees,"aw",%nobits
	.align	2
	.type	xNumberOfSuccessfulFrees, %object
	.size	xNumberOfSuccessfulFrees, 4
xNumberOfSuccessfulFrees:
	.space	4
	.section	.bss.xNumberOfSuccessfulAllocations,"aw",%nobits
	.align	2
	.type	xNumberOfSuccessfulAllocations, %object
	.size	xNumberOfSuccessfulAllocations, 4
xNumberOfSuccessfulAllocations:
	.space	4
	.section	.bss.xMinimumEverFreeBytesRemaining,"aw",%nobits
	.align	2
	.type	xMinimumEverFreeBytesRemaining, %object
	.size	xMinimumEverFreeBytesRemaining, 4
xMinimumEverFreeBytesRemaining:
	.space	4
	.section	.bss.xFreeBytesRemaining,"aw",%nobits
	.align	2
	.type	xFreeBytesRemaining, %object
	.size	xFreeBytesRemaining, 4
xFreeBytesRemaining:
	.space	4
	.section	.bss.pxEnd,"aw",%nobits
	.align	2
	.type	pxEnd, %object
	.size	pxEnd, 4
pxEnd:
	.space	4
	.section	.bss.xStart,"aw",%nobits
	.align	2
	.type	xStart, %object
	.size	xStart, 8
xStart:
	.space	8
	.section	.bss.xHeapCanary,"aw",%nobits
	.align	2
	.type	xHeapCanary, %object
	.size	xHeapCanary, 4
xHeapCanary:
	.space	4
	.global	ucHeap
	.section	.data.ucHeap,"aw"
	.align	2
	.type	ucHeap, %object
	.size	ucHeap, 4
ucHeap:
	.word	__heap_start__
