@ Main firmware build of furi/core/memmgr.c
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
	.file	"memmgr.c"
	.text
	.section	.text.malloc,"ax",%progbits
	.align	1
	.global	malloc
	.syntax unified
	.thumb
	.thumb_func
	.type	malloc, %function
malloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	pvPortMalloc
	.size	malloc, .-malloc
	.section	.text.free,"ax",%progbits
	.align	1
	.global	free
	.syntax unified
	.thumb
	.thumb_func
	.type	free, %function
free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	vPortFree
	.size	free, .-free
	.section	.text.realloc,"ax",%progbits
	.align	1
	.global	realloc
	.syntax unified
	.thumb
	.thumb_func
	.type	realloc, %function
realloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	cbnz	r1, .L4
	bl	vPortFree
	mov	r6, r4
.L3:
	mov	r0, r6
	pop	{r4, r5, r6, pc}
.L4:
	mov	r0, r1
	bl	pvPortMalloc
	mov	r6, r0
	cmp	r5, #0
	beq	.L3
	mov	r2, r4
	mov	r1, r5
	bl	memcpy
	mov	r0, r5
	bl	vPortFree
	b	.L3
	.size	realloc, .-realloc
	.section	.text.calloc,"ax",%progbits
	.align	1
	.global	calloc
	.syntax unified
	.thumb
	.thumb_func
	.type	calloc, %function
calloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	muls	r0, r1, r0
	b	pvPortMalloc
	.size	calloc, .-calloc
	.section	.text.strdup,"ax",%progbits
	.align	1
	.global	strdup
	.syntax unified
	.thumb
	.thumb_func
	.type	strdup, %function
strdup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	lsls	r3, r0, #2
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bne	.L10
	mov	ip, #2
	.syntax unified
	sukima72:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	bl	strlen
	adds	r5, r0, #1
	mov	r0, r5
	bl	pvPortMalloc
	mov	r2, r5
	mov	r6, r0
	mov	r1, r4
	bl	memcpy
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	strdup, .-strdup
	.section	.text.memmgr_get_free_heap,"ax",%progbits
	.align	1
	.global	memmgr_get_free_heap
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_get_free_heap, %function
memmgr_get_free_heap:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	xPortGetFreeHeapSize
	.size	memmgr_get_free_heap, .-memmgr_get_free_heap
	.section	.text.memmgr_get_total_heap,"ax",%progbits
	.align	1
	.global	memmgr_get_total_heap
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_get_total_heap, %function
memmgr_get_total_heap:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L13
	ldr	r0, .L13+4
	subs	r0, r0, r3
	bx	lr
.L14:
	.align	2
.L13:
	.word	__heap_start__
	.word	__heap_end__
	.size	memmgr_get_total_heap, .-memmgr_get_total_heap
	.section	.text.memmgr_get_minimum_free_heap,"ax",%progbits
	.align	1
	.global	memmgr_get_minimum_free_heap
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_get_minimum_free_heap, %function
memmgr_get_minimum_free_heap:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	xPortGetMinimumEverFreeHeapSize
	.size	memmgr_get_minimum_free_heap, .-memmgr_get_minimum_free_heap
	.section	.text.__wrap__malloc_r,"ax",%progbits
	.align	1
	.global	__wrap__malloc_r
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap__malloc_r, %function
__wrap__malloc_r:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	b	pvPortMalloc
	.size	__wrap__malloc_r, .-__wrap__malloc_r
	.section	.text.__wrap__free_r,"ax",%progbits
	.align	1
	.global	__wrap__free_r
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap__free_r, %function
__wrap__free_r:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	b	vPortFree
	.size	__wrap__free_r, .-__wrap__free_r
	.section	.text.__wrap__calloc_r,"ax",%progbits
	.align	1
	.global	__wrap__calloc_r
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap__calloc_r, %function
__wrap__calloc_r:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mul	r0, r2, r1
	b	pvPortMalloc
	.size	__wrap__calloc_r, .-__wrap__calloc_r
	.section	.text.__wrap__realloc_r,"ax",%progbits
	.align	1
	.global	__wrap__realloc_r
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap__realloc_r, %function
__wrap__realloc_r:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	mov	r1, r2
	b	realloc
	.size	__wrap__realloc_r, .-__wrap__realloc_r
	.section	.text.memmgr_alloc_from_pool,"ax",%progbits
	.align	1
	.global	memmgr_alloc_from_pool
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_alloc_from_pool, %function
memmgr_alloc_from_pool:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_memory_alloc
	cbnz	r0, .L20
	mov	r0, r4
	pop	{r4, lr}
	b	pvPortMalloc
.L20:
	pop	{r4, pc}
	.size	memmgr_alloc_from_pool, .-memmgr_alloc_from_pool
	.section	.text.memmgr_pool_get_free,"ax",%progbits
	.align	1
	.global	memmgr_pool_get_free
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_pool_get_free, %function
memmgr_pool_get_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_memory_get_free
	.size	memmgr_pool_get_free, .-memmgr_pool_get_free
	.section	.text.memmgr_pool_get_max_block,"ax",%progbits
	.align	1
	.global	memmgr_pool_get_max_block
	.syntax unified
	.thumb
	.thumb_func
	.type	memmgr_pool_get_max_block, %function
memmgr_pool_get_max_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_memory_max_pool_block
	.size	memmgr_pool_get_max_block, .-memmgr_pool_get_max_block
	.section	.text.aligned_malloc,"ax",%progbits
	.align	1
	.global	aligned_malloc
	.syntax unified
	.thumb
	.thumb_func
	.type	aligned_malloc, %function
aligned_malloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	adds	r4, r1, #3
	add	r0, r0, r4
	mov	r5, r1
	bl	pvPortMalloc
	cbz	r0, .L24
	add	r4, r4, r0
	rsbs	r5, r5, #0
	ands	r4, r4, r5
	str	r0, [r4, #-4]
	mov	r0, r4
.L24:
	pop	{r3, r4, r5, pc}
	.size	aligned_malloc, .-aligned_malloc
	.section	.text.aligned_free,"ax",%progbits
	.align	1
	.global	aligned_free
	.syntax unified
	.thumb
	.thumb_func
	.type	aligned_free, %function
aligned_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L29
	ldr	r0, [r0, #-4]
	b	vPortFree
.L29:
	bx	lr
	.size	aligned_free, .-aligned_free
