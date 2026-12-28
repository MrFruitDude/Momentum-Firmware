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
	ldr	r4, .L4
	ldr	r3, [r4]
	cbnz	r3, .L2
	movw	r0, #4132
	bl	memmgr_alloc_from_pool
	str	r0, [r4]
.L2:
	ldr	r0, [r4]
	cbz	r0, .L1
	pop	{r4, lr}
	movw	r2, #4132
	movs	r1, #0
	b	memset
.L1:
	pop	{r4, pc}
.L5:
	.align	2
.L4:
	.word	cache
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
	ldr	r2, .L15
	mov	r3, r0
	ldr	r0, [r2]
	push	{r4, lr}
	cbz	r0, .L6
	cbz	r3, .L10
	mov	r1, r0
	movs	r2, #0
.L9:
	ldr	r4, [r1, #4]!
	cmp	r4, r3
	bne	.L8
	add	r0, r0, r2, lsl #9
	adds	r0, r0, #36
.L6:
	pop	{r4, pc}
.L8:
	adds	r2, r2, #1
	cmp	r2, #8
	bne	.L9
	movs	r0, #0
	b	.L6
.L10:
	mov	r0, r3
	b	.L6
.L16:
	.align	2
.L15:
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
	ldr	r3, .L22
	push	{r4, lr}
	ldr	r4, [r3]
	cbz	r4, .L17
	ldr	r3, [r4]
	and	r3, r3, #7
	add	r2, r4, r3, lsl #2
	str	r0, [r2, #4]
	add	r0, r4, r3, lsl #9
	mov	r2, #512
	adds	r0, r0, #36
	bl	memcpy
	ldr	r3, [r4]
	adds	r3, r3, #1
	str	r3, [r4]
.L17:
	pop	{r4, pc}
.L23:
	.align	2
.L22:
	.word	cache
	.size	sector_cache_put, .-sector_cache_put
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
	ldr	r3, .L32
	ldr	r3, [r3]
	push	{r4, r5, lr}
	cbz	r3, .L24
	add	r4, r3, #32
	movs	r5, #0
.L27:
	ldr	r2, [r3, #4]!
	cmp	r2, r0
	bcc	.L26
	cmp	r2, r1
	it	ls
	strls	r5, [r3]
.L26:
	cmp	r3, r4
	bne	.L27
.L24:
	pop	{r4, r5, pc}
.L33:
	.align	2
.L32:
	.word	cache
	.size	sector_cache_invalidate_range, .-sector_cache_invalidate_range
	.section	.bss.cache,"aw",%nobits
	.align	2
	.type	cache, %object
	.size	cache, 4
cache:
	.space	4
