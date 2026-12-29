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
