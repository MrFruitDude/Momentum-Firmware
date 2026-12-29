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
