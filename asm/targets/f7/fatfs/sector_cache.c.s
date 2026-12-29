@ Main firmware build of targets/f7/fatfs/sector_cache.c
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
	.file	"sector_cache.c"
	.text
	.section	.text.sector_cache_set_last_used,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_set_last_used, %function
sector_cache_set_last_used:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L2
	ldr	r1, [r3]
	push	{r4, lr}
	mov	r3, #286331153
	ldr	r4, [r1]
	muls	r3, r0, r3
	eors	r3, r3, r4
	sub	r2, r3, #286331153
	bic	r2, r2, r3
	and	r2, r2, #-2004318072
	rsbs	r3, r2, #0
	ands	r3, r3, r2
	lsrs	r3, r3, #3
	subs	r3, r3, #1
	lsls	r2, r3, #4
	orr	r2, r2, #15
	bic	r2, r4, r2
	ands	r4, r4, r3
	orr	r0, r0, r4, lsl #4
	orrs	r0, r0, r2
	str	r0, [r1]
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	cache
	.size	sector_cache_set_last_used, .-sector_cache_set_last_used
	.section	.text.sector_cache_open,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_open, %function
sector_cache_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L5
	ldr	r3, [r4]
	add	r2, r3, r0, lsl #2
	add	r3, r3, #4096
	str	r1, [r2, #4]
	ldr	r2, [r3, #36]
	adds	r2, r2, #1
	str	r2, [r3, #36]
	ldr	r3, [r4]
	lsls	r0, r0, #9
	adds	r0, r0, #36
	add	r0, r0, r3
	pop	{r4, pc}
.L6:
	.align	2
.L5:
	.word	cache
	.size	sector_cache_open, .-sector_cache_open
	.section	.text.sector_cache_find_oldest,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_find_oldest, %function
sector_cache_find_oldest:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L11
	push	{r4, lr}
	ldr	r1, [r2]
	ldr	r2, [r1]
	mov	r3, r0
.L10:
	lsrs	r0, r2, #28
	add	r4, r1, r0, lsl #2
	ldr	r4, [r4, #4]
	adds	r4, r4, #17
	bhi	.L8
	cbz	r3, .L7
	subs	r3, r3, #1
.L8:
	lsls	r2, r2, #4
	b	.L10
.L7:
	pop	{r4, pc}
.L12:
	.align	2
.L11:
	.word	cache
	.size	sector_cache_find_oldest, .-sector_cache_find_oldest
	.section	.text.sector_cache_init,"ax",%progbits
	.align	1
	.global	sector_cache_init
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_init, %function
sector_cache_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L21
	ldr	r3, [r4]
	cbnz	r3, .L14
	movw	r0, #4136
	bl	memmgr_alloc_from_pool
	str	r0, [r4]
	cbz	r0, .L13
	ldr	r3, .L21+4
	str	r3, [r0]
.L14:
	movs	r4, #0
.L16:
	mov	r0, r4
	movs	r1, #0
	adds	r4, r4, #1
	bl	sector_cache_open
	cmp	r4, #8
	bne	.L16
.L13:
	pop	{r4, pc}
.L22:
	.align	2
.L21:
	.word	cache
	.word	19088743
	.size	sector_cache_init, .-sector_cache_init
	.section	.text.sector_cache_get,"ax",%progbits
	.align	1
	.global	sector_cache_get
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_get, %function
sector_cache_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, .L32
	ldr	r2, [r3]
	mov	r4, r0
	mov	r0, r1
	cbz	r2, .L24
	subs	r3, r4, #1
	adds	r3, r3, #18
	bhi	.L24
	add	r5, r2, #4096
	adds	r7, r2, #4
	ldr	r6, [r5, #36]
	add	ip, r2, #36
	mov	r3, r7
.L27:
	ldr	r1, [r3]
	cmp	r1, r4
	add	r3, r3, #4
	bne	.L25
	subs	r4, r3, r7
	asrs	r4, r4, #2
	subs	r4, r4, #1
	add	r1, r2, r4, lsl #9
	adds	r1, r1, #36
	mov	r2, #512
	bl	memcpy
	ldr	r3, [r5, #36]
	cmp	r3, r6
	bne	.L24
	mov	r0, r4
	bl	sector_cache_set_last_used
	movs	r0, #1
.L26:
	pop	{r3, r4, r5, r6, r7, pc}
.L25:
	cmp	r3, ip
	bne	.L27
.L24:
	movs	r0, #0
	b	.L26
.L33:
	.align	2
.L32:
	.word	cache
	.size	sector_cache_get, .-sector_cache_get
	.section	.text.sector_cache_put,"ax",%progbits
	.align	1
	.global	sector_cache_put
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_put, %function
sector_cache_put:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, .L36
	ldr	r3, [r7]
	mov	r5, r0
	mov	r6, r1
	cbz	r3, .L34
	movs	r0, #0
	bl	sector_cache_find_oldest
	movs	r1, #0
	mov	r4, r0
	bl	sector_cache_open
	mov	r2, #512
	mov	r1, r6
	bl	memcpy
	ldr	r3, [r7]
	add	r3, r3, r4, lsl #2
	mov	r0, r4
	str	r5, [r3, #4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	sector_cache_set_last_used
.L34:
	pop	{r3, r4, r5, r6, r7, pc}
.L37:
	.align	2
.L36:
	.word	cache
	.size	sector_cache_put, .-sector_cache_put
	.section	.text.sector_cache_claim,"ax",%progbits
	.align	1
	.global	sector_cache_claim
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_claim, %function
sector_cache_claim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L40
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r3]
	cbz	r0, .L38
	subs	r0, r4, #1
	bl	sector_cache_find_oldest
	sub	r1, r4, #16
	pop	{r4, lr}
	b	sector_cache_open
.L38:
	pop	{r4, pc}
.L41:
	.align	2
.L40:
	.word	cache
	.size	sector_cache_claim, .-sector_cache_claim
	.section	.text.sector_cache_publish,"ax",%progbits
	.align	1
	.global	sector_cache_publish
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_publish, %function
sector_cache_publish:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L52
	ldr	r2, [r3]
	push	{r4, lr}
	cbz	r2, .L42
	adds	r4, r2, #4
	adds	r2, r2, #36
.L46:
	ldr	r3, [r4]
	cmn	r3, #17
	bls	.L44
	adds	r3, r3, #16
	cmp	r3, r1
	ite	ls
	subls	r3, r0, r3
	movhi	r3, #0
	str	r3, [r4]
.L44:
	adds	r4, r4, #4
	cmp	r4, r2
	bne	.L46
.L42:
	pop	{r4, pc}
.L53:
	.align	2
.L52:
	.word	cache
	.size	sector_cache_publish, .-sector_cache_publish
	.section	.text.sector_cache_update_range,"ax",%progbits
	.align	1
	.global	sector_cache_update_range
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_update_range, %function
sector_cache_update_range:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r8, .L65
	ldr	r3, [r8]
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	cbz	r3, .L54
	movs	r4, #0
.L57:
	ldr	r3, [r8]
	add	r3, r3, r4, lsl #2
	lsl	r10, r4, #2
	ldr	r9, [r3, #4]
	cmp	r9, #0
	beq	.L56
	sub	fp, r9, r5
	cmp	fp, r6
	bcs	.L56
	movs	r1, #0
	mov	r0, r4
	bl	sector_cache_open
	mov	r2, #512
	add	r1, r7, fp, lsl #9
	bl	memcpy
	ldr	r3, [r8]
	add	r3, r3, r10
	str	r9, [r3, #4]
.L56:
	adds	r4, r4, #1
	cmp	r4, #8
	bne	.L57
.L54:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L66:
	.align	2
.L65:
	.word	cache
	.size	sector_cache_update_range, .-sector_cache_update_range
	.section	.text.sector_cache_invalidate_range,"ax",%progbits
	.align	1
	.global	sector_cache_invalidate_range
	.syntax unified
	.thumb
	.thumb_func
	.type	sector_cache_invalidate_range, %function
sector_cache_invalidate_range:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L75
	ldr	r2, [r3]
	push	{r4, r5, r6, lr}
	cbz	r2, .L67
	movs	r3, #0
	mov	r6, r3
.L70:
	add	r4, r2, r3, lsl #2
	ldr	r5, [r4, #4]
	cmp	r5, r0
	bcc	.L69
	cmp	r5, r1
	it	ls
	strls	r6, [r4, #4]
.L69:
	adds	r3, r3, #1
	cmp	r3, #8
	bne	.L70
.L67:
	pop	{r4, r5, r6, pc}
.L76:
	.align	2
.L75:
	.word	cache
	.size	sector_cache_invalidate_range, .-sector_cache_invalidate_range
	.section	.bss.cache,"aw",%nobits
	.align	2
	.type	cache, %object
	.size	cache, 4
cache:
	.space	4
