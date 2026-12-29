@ Main firmware build of furi/core/memmgr_heap.c
@ hand-written: pvPortMalloc vPortFree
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
@ void* pvPortMalloc(size_t xWantedSize)
@
@ Takes the first free block that is big enough and splits it, exactly as the C
@ version does. The usual way runs straight through. The first call, tracing and
@ errors are at the end.
@
@ The search for the thread in the trace list is left out while no thread is
@ traced, because an empty list has no match.
@
@ ip = address of xFreeBytesRemaining. The other variables are in the same section
@ (PRIVILEGED_DATA) at fixed distances. vTaskSuspendAll is built in.
	.section	.text.pvPortMalloc,"ax",%progbits
	.align	3
	.global	pvPortMalloc
	.syntax unified
	.thumb
	.thumb_func
	.type	pvPortMalloc, %function
pvPortMalloc:
	mrs	r3, ipsr
	cmp	r3, #0
	bne	10f
	push	{r4, r5, r6, lr}
	mov	r5, r0			@ r5 = bytes to clear
	cmp	r0, #0
	beq	11f
	adds	r4, r0, #15		@ r4 = size with header, multiple of 8, 0 if it can't be
	bcs	11f
	bic	r4, r4, #7
1:	movw	r2, #:lower16:uxSchedulerSuspended
	movt	r2, #:upper16:uxSchedulerSuspended
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
2:	movw	ip, #:lower16:xFreeBytesRemaining
	movt	ip, #:upper16:xFreeBytesRemaining
	ldr	r3, [ip, #pxEnd-xFreeBytesRemaining]
	cmp	r3, #0
	beq	20f
	ldr	r0, [ip]		@ r0 = free bytes, always below 2^31
	subs	r3, r4, #1
	cmp	r3, r0
	bhs	12f			@ size is 0 or more than there is
	ldr	r1, [ip, #xHeapCanary-xFreeBytesRemaining]	@ r1 = canary
	ldr	r3, [ip, #xStart-xFreeBytesRemaining]
	add	r2, ip, #xStart-xFreeBytesRemaining
	eors	r3, r3, r1		@ r2 = block before, r3 = block
3:	ldr	r6, [r3, #4]
	cmp	r6, r4
	bhs	4f
	ldr	lr, [r3]
	cmp	lr, r1
	beq	13f			@ the last one
	mov	r2, r3
	eor	r3, lr, r1
	b	3b

	@ Only the end marker has size 0, so this is a real block
4:	ldr	lr, [r3]		@ lr = protected link to the next one
	subs	r6, r6, r4
	cmp	r6, #16
	bls	5f
	str	lr, [r3, r4]		@ the rest becomes a free block
	add	lr, r3, r4
	str	r6, [lr, #4]
	mov	r6, r4
	eor	lr, lr, r1
6:	str	lr, [r2]
	subs	r0, r0, r6		@ r6 = size of the block
	str	r0, [ip]
	ldr	r2, [ip, #xMinimumEverFreeBytesRemaining-xFreeBytesRemaining]
	cmp	r0, r2
	it	lo
	strlo	r0, [ip, #xMinimumEverFreeBytesRemaining-xFreeBytesRemaining]
	orr	r2, r6, #0x80000000
	strd	r1, r2, [r3]		@ allocated, link is a protected NULL
	ldr	r0, [ip, #xNumberOfSuccessfulAllocations-xFreeBytesRemaining]
	mov	r2, r6
	adds	r0, r0, #1
	str	r0, [ip, #xNumberOfSuccessfulAllocations-xFreeBytesRemaining]
	add	r6, r3, #8		@ r6 = result
7:	ldr	r3, [ip, #memmgr_heap_thread_dict-xFreeBytesRemaining]	@ number of traced threads
	cmp	r3, #0
	bne	30f
8:	bl	xTaskResumeAll
	cbz	r6, 14f
	mov	r2, r5
	mov	r0, r6
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	memset

10:	ldr	ip, =97f
	bl	__furi_crash_implementation
11:	movs	r4, #0
	b	1b
5:	add	r6, r6, r4		@ too little left, the block is used as it is
	b	6b
13:	ldr	lr, [ip, #pxEnd-xFreeBytesRemaining]
	cmp	lr, r3
	bne	4b
12:	movs	r6, #0			@ no block
	movs	r2, #0
	b	7b
14:	cmp	r4, #0
	ite	ne
	ldrne	ip, =98f
	ldreq	ip, =99f
	bl	__furi_crash_implementation

	@ First call: one free block, and the end marker behind it
20:	ldr	r3, =ucHeap
	add	r0, ip, #xHeapCanary-xFreeBytesRemaining
	ldr	r6, [r3]
	bl	vApplicationGetRandomHeapCanary
	movw	ip, #:lower16:xFreeBytesRemaining
	movt	ip, #:upper16:xFreeBytesRemaining
	ldr	r1, =__heap_end__
	ldr	r2, =__heap_start__
	ldr	r3, [ip, #xHeapCanary-xFreeBytesRemaining]	@ r3 = canary
	subs	r1, r1, r2
	add	r1, r1, r6
	subs	r1, r1, #8
	bic	r1, r1, #7		@ r1 = end marker
	adds	r6, r6, #7
	bic	r6, r6, #7		@ r6 = first block
	movs	r0, #0
	strd	r3, r0, [r1]
	str	r1, [ip, #pxEnd-xFreeBytesRemaining]
	str	r0, [ip, #xStart+4-xFreeBytesRemaining]
	eor	r0, r6, r3
	str	r0, [ip, #xStart-xFreeBytesRemaining]
	subs	r2, r1, r6
	eors	r1, r1, r3
	strd	r1, r2, [r6]
	str	r2, [ip, #xMinimumEverFreeBytesRemaining-xFreeBytesRemaining]
	str	r2, [ip]
	bl	memmgr_heap_init
	b	2b

	@ A thread is traced: note the block if it is this thread.
	@ r6 = result, r7 = trace of the thread, r9 = 0, r10 = size of the block
30:	push	{r7, r8, r9, r10, r11}
	sub	sp, sp, #20
	mov	r10, r2
	bl	furi_thread_get_current_id
	cmp	r0, #0
	beq	45f
	ldr	r3, =memmgr_heap_thread_trace_depth
	ldr	r9, [r3]
	cmp	r9, #0
	bne	45f
	ldr	r2, [r3]
	adds	r2, r2, #1
	str	r2, [r3]
	bl	MemmgrHeapThreadDict_get.constprop.0
	mov	r7, r0
	cmp	r0, #0
	beq	44f
	ldr	r8, [r0, #12]
	eor	r3, r6, r6, lsl #11
	add	r2, r8, #-1
	ands	r3, r3, r2
	ldr	r2, [r0, #20]
	ldr	r1, [r2, r3, lsl #2]
	mov	r11, r1
31:	cmp	r11, #0
	beq	32f
	ldr	r0, [r11, #4]
	cmp	r6, r0
	itt	eq
	streq	r10, [r11, #8]
	beq	44f
	ldr	r11, [r11]
	b	31b
32:	movs	r0, #12
	strd	r3, r2, [sp, #4]
	str	r1, [sp]
	bl	malloc
	ldrd	r1, r3, [sp]
	ldr	r2, [sp, #8]
	cbnz	r0, 34f
33:	bl	abort
34:	str	r1, [r0]
	str	r0, [r2, r3, lsl #2]
	ldr	r3, [r7]
	ldr	r2, [r7, #8]
	adds	r3, r3, #1
	cmp	r3, r2
	strd	r6, r10, [r0, #4]
	str	r3, [r7]
	bls	44f
	cmp	r8, r8, lsl #1		@ many entries: double the size
	lsl	r10, r8, #1
	bhs	33b
	mov	r1, r10
	add	r0, r7, #12
	bl	MemmgrHeapAllocDict_array_list_pair_resize
	lsl	r3, r8, #2
	add	r2, r10, #-1
	str	r3, [sp, #4]
	mov	ip, r3
	str	r2, [sp, #12]
	mov	r3, r11
35:	cmp	r8, r3
	beq	43f
	ldr	r0, [r7, #20]
	add	r2, r0, r3, lsl #2
	str	r2, [sp, #8]
	ldr	r2, [r0, r3, lsl #2]
	cbz	r2, 42f
	add	r1, r0, ip
	str	r1, [sp]
	mov	lr, #0
36:	ldr	r1, [r2, #4]
	ldr	r0, [sp, #12]
	eor	r1, r1, r1, lsl #11
	ands	r1, r1, r0
	cmp	r8, r1
	mov	r11, r2
	ldr	r2, [r2]
	bhi	40f
	cmp	lr, #0
	bne	37f
	ldr	r1, [sp, #8]
	str	r2, [r1]
	b	38f
37:	str	r2, [lr]
38:	ldr	r1, [sp]
	ldr	r1, [r1]
	str	r1, [r11]
	ldr	r1, [sp]
	str	r11, [r1]
	b	41f
40:	mov	lr, r11
41:	cmp	r2, #0
	bne	36b
42:	adds	r3, r3, #1
	add	ip, ip, #4
	b	35b
43:	cmp	r10, #16
	it	hi
	lsrhi	r9, r10, #2
	ldr	r2, [sp, #4]
	str	r9, [r7, #4]
	movs	r3, #3
	udiv	r3, r2, r3
	str	r3, [r7, #8]
44:	ldr	r2, =memmgr_heap_thread_trace_depth
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
45:	add	sp, sp, #20
	pop	{r7, r8, r9, r10, r11}
	b	8b
	.ltorg
	.size	pvPortMalloc, .-pvPortMalloc
	.section	.rodata.str1.1,"aMS",%progbits,1
97:	.asciz	"memmgt in ISR"
98:	.asciz	"out of memory"
99:	.asciz	"malloc(0)"
@ void vPortFree(void* pv)
@
@ Most of the time goes into finding the place in the list of free blocks. That
@ loop does two blocks per round and swaps the roles of two registers, so
@ nothing has to be moved. Blocks are joined exactly as in the C version.
@
@ The search for the thread in the trace list is left out while no thread is
@ traced, because an empty list has no match. Tracing is at the end.
@
@ r5 = address of memmgr_heap_thread_dict. The other variables are in the same section
@ (PRIVILEGED_DATA) at fixed distances. vTaskSuspendAll is built in.
	.section	.text.vPortFree,"ax",%progbits
	.align	3
	.global	vPortFree
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortFree, %function
vPortFree:
	mrs	r1, ipsr
	cmp	r1, #0
	bne	8f
	cmp	r0, #0
	beq	9f
	ldr	r3, [r0, #-4]		@ xBlockSize, the top bit is set while allocated
	cmp	r3, #0
	bge	9f
	movw	r2, #:lower16:xHeapCanary
	movt	r2, #:upper16:xHeapCanary
	ldr	r2, [r2]
	ldr	r1, [r0, #-8]		@ pxNextFreeBlock, a protected NULL while allocated
	cmp	r1, r2
	bne	9f
	push	{r4, r5, r6, lr}
	sub	r4, r0, #8		@ r4 = the block
	bic	r2, r3, #0x80000000
	str	r2, [r4, #4]
	subs	r2, r2, #8
	blo	1f			@ damaged size, nothing to clear
	movs	r1, #0
	bl	memset
1:	movw	r2, #:lower16:uxSchedulerSuspended
	movt	r2, #:upper16:uxSchedulerSuspended
	ldr	r3, [r2]
	movw	r5, #:lower16:memmgr_heap_thread_dict
	movt	r5, #:upper16:memmgr_heap_thread_dict
	adds	r3, r3, #1
	str	r3, [r2]
	ldr	r3, [r4, #4]
	ldr.n	r2, [r5, #xFreeBytesRemaining-memmgr_heap_thread_dict]
	add	r2, r2, r3
	ldr	r3, [r5]	@ number of traced threads
	str.n	r2, [r5, #xFreeBytesRemaining-memmgr_heap_thread_dict]
	cmp	r3, #0
	bne	10f

	@ r0 = canary, r1 and r2 = block before and after, r3 = r1's protected link
2:	ldr.n	r0, [r5, #xHeapCanary-memmgr_heap_thread_dict]
	ldr.n	r3, [r5, #xStart-memmgr_heap_thread_dict]
	add	r1, r5, #xStart-memmgr_heap_thread_dict
	eor	r2, r3, r0
	cmp	r2, r4
	bhs	4f
	.p2align 3
3:	ldr	r3, [r2]		@ the list ends above every block, so this stops
	eor	r1, r3, r0
	cmp	r1, r4
	bhs	7f			@ found, with r1 and r2 swapped
	ldr	r3, [r1]
	eor	r2, r3, r0
	cmp	r2, r4
	blo	3b

4:	ldr	lr, [r1, #4]
	ldr	r6, [r4, #4]
	add	ip, r1, lr
	cmp	ip, r4
	ittt	eq			@ touches the block before: becomes part of it
	addeq	r6, r6, lr
	moveq	r4, r1
	streq	r6, [r1, #4]
	add	ip, r4, r6		@ r4 = block, r6 = its size
	cmp	ip, r2
	bne	5f
	ldr	ip, [r5, #pxEnd-memmgr_heap_thread_dict]
	cmp	r2, ip
	beq	5f			@ r3 already is the protected pxEnd
	ldrd	r3, ip, [r2]		@ touches the block after: takes it in
	add	r6, r6, ip
	str	r6, [r4, #4]
5:	str	r3, [r4]
	cmp	r1, r4
	itt	ne
	eorne	r0, r0, r4
	strne	r0, [r1]
	ldr.n	r3, [r5, #xNumberOfSuccessfulFrees-memmgr_heap_thread_dict]
	adds	r3, r3, #1
	str.n	r3, [r5, #xNumberOfSuccessfulFrees-memmgr_heap_thread_dict]
	pop	{r4, r5, r6, lr}
	b	xTaskResumeAll

7:	mov	ip, r1
	mov	r1, r2
	mov	r2, ip
	b	4b

8:	ldr	ip, =97f
	bl	__furi_crash_implementation
9:	bx	lr

	@ A thread is traced: forget the block if it belongs to this thread.
	@ r4 = trace of the thread, r5 = pv, r7 = 0, r8 = trace depth
10:	push	{r3, r7, r8, r9, r10, r11}
	add	r5, r4, #8
	bl	furi_thread_get_current_id
	cmp	r0, #0
	beq	20f
	ldr	r8, =memmgr_heap_thread_trace_depth
	ldr	r7, [r8]
	cmp	r7, #0
	bne	20f
	ldr	r3, [r8]
	adds	r3, r3, #1
	str	r3, [r8]
	bl	MemmgrHeapThreadDict_get.constprop.0
	mov	r4, r0
	cmp	r0, #0
	beq	19f
	ldr	r2, [r0, #12]
	eor	r3, r5, r5, lsl #11
	subs	r2, r2, #1
	ands	r3, r3, r2
	ldr	r2, [r0, #20]
	ldr	r0, [r2, r3, lsl #2]
	mov	r1, r7
11:	cbz	r0, 14f
	ldrd	ip, r6, [r0]
	cmp	r5, r6
	beq	12f
	mov	r1, r0
	mov	r0, ip
	b	11b
12:	cmp	r1, #0
	ite	ne
	strne	ip, [r1]
	streq	ip, [r2, r3, lsl #2]
	bl	free
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
14:	ldrd	r2, r3, [r4]
	cmp	r2, r3
	bhs	19f
	ldr	r9, [r4, #12]		@ few left: half the size
	lsr	r1, r9, #1
	movs	r0, #0
	mov	r3, r1
15:	cmp	r9, r3
	bls	18f
	ldr	ip, [r4, #20]
	ldr	r10, [ip, r3, lsl #2]
	lsl	r11, r3, #2
	cmp	r10, #0
	beq	17f
	ldr	r2, [ip, r0]
	add	lr, ip, r0
16:	cmp	r2, #0
	itt	ne
	movne	lr, r2
	ldrne	r2, [r2]
	bne	16b
	str	r10, [lr]
	str	r2, [ip, r11]
17:	adds	r3, r3, #1
	adds	r0, r0, #4
	b	15b
18:	add	r0, r4, #12
	bl	MemmgrHeapAllocDict_array_list_pair_resize
	movs	r2, #3
	cmp	r9, #33
	it	hi
	lsrhi	r7, r9, r2
	bic	r3, r9, #1
	str	r7, [r4, #4]
	udiv	r3, r3, r2
	str	r3, [r4, #8]
19:	ldr	r3, [r8]
	subs	r3, r3, #1
	str	r3, [r8]
20:	sub	r4, r5, #8
	pop	{r3, r7, r8, r9, r10, r11}
	movw	r5, #:lower16:memmgr_heap_thread_dict
	movt	r5, #:upper16:memmgr_heap_thread_dict
	b	2b
	.ltorg
	.size	vPortFree, .-vPortFree
	.section	.rodata.str1.1,"aMS",%progbits,1
97:	.asciz	"memmgt in ISR"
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
	.section	.bss.kernel,"aw",%nobits
	.align	2
	.type	memmgr_heap_thread_trace_depth, %object
	.size	memmgr_heap_thread_trace_depth, 4
memmgr_heap_thread_trace_depth:
	.space	4
	.align	2
	.type	memmgr_heap_thread_dict, %object
	.size	memmgr_heap_thread_dict, 24
memmgr_heap_thread_dict:
	.space	24
	.align	2
	.type	xNumberOfSuccessfulFrees, %object
	.size	xNumberOfSuccessfulFrees, 4
xNumberOfSuccessfulFrees:
	.space	4
	.align	2
	.type	xNumberOfSuccessfulAllocations, %object
	.size	xNumberOfSuccessfulAllocations, 4
xNumberOfSuccessfulAllocations:
	.space	4
	.align	2
	.type	xMinimumEverFreeBytesRemaining, %object
	.size	xMinimumEverFreeBytesRemaining, 4
xMinimumEverFreeBytesRemaining:
	.space	4
	.align	2
	.type	xFreeBytesRemaining, %object
	.size	xFreeBytesRemaining, 4
xFreeBytesRemaining:
	.space	4
	.align	2
	.type	pxEnd, %object
	.size	pxEnd, 4
pxEnd:
	.space	4
	.align	2
	.type	xStart, %object
	.size	xStart, 8
xStart:
	.space	8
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
