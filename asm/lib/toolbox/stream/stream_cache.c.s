@ Main firmware build of lib/toolbox/stream/stream_cache.c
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
	.file	"stream_cache.c"
	.text
	.section	.text.stream_cache_alloc,"ax",%progbits
	.align	1
	.global	stream_cache_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_alloc, %function
stream_cache_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, #1032
	bl	malloc
	movs	r2, #0
	str	r2, [r0, #1024]
	str	r2, [r0, #1028]
	pop	{r3, pc}
	.size	stream_cache_alloc, .-stream_cache_alloc
	.section	.text.stream_cache_free,"ax",%progbits
	.align	1
	.global	stream_cache_free
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_free, %function
stream_cache_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	stream_cache_free, .-stream_cache_free
	.section	.text.stream_cache_drop,"ax",%progbits
	.align	1
	.global	stream_cache_drop
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_drop, %function
stream_cache_drop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #1024]
	str	r3, [r0, #1028]
	bx	lr
	.size	stream_cache_drop, .-stream_cache_drop
	.section	.text.stream_cache_at_end,"ax",%progbits
	.align	1
	.global	stream_cache_at_end
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_at_end, %function
stream_cache_at_end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0, #1024]
	ldr	r0, [r0, #1028]
	subs	r3, r2, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
	.size	stream_cache_at_end, .-stream_cache_at_end
	.section	.text.stream_cache_size,"ax",%progbits
	.align	1
	.global	stream_cache_size
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_size, %function
stream_cache_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #1024]
	bx	lr
	.size	stream_cache_size, .-stream_cache_size
	.section	.text.stream_cache_pos,"ax",%progbits
	.align	1
	.global	stream_cache_pos
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_pos, %function
stream_cache_pos:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #1028]
	bx	lr
	.size	stream_cache_pos, .-stream_cache_pos
	.section	.text.stream_cache_fill,"ax",%progbits
	.align	1
	.global	stream_cache_fill
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_fill, %function
stream_cache_fill:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r2, #1024
	mov	r0, r1
	mov	r1, r4
	bl	stream_read
	movs	r3, #0
	str	r0, [r4, #1024]
	str	r3, [r4, #1028]
	pop	{r4, pc}
	.size	stream_cache_fill, .-stream_cache_fill
	.section	.text.stream_cache_flush,"ax",%progbits
	.align	1
	.global	stream_cache_flush
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_flush, %function
stream_cache_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	ldr	r2, [r4, #1024]
	mov	r1, r4
	bl	stream_write
	ldr	r2, [r4, #1024]
	movs	r3, #0
	str	r3, [r4, #1024]
	str	r3, [r4, #1028]
	subs	r3, r2, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r4, pc}
	.size	stream_cache_flush, .-stream_cache_flush
	.section	.text.stream_cache_read,"ax",%progbits
	.align	1
	.global	stream_cache_read
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_read, %function
stream_cache_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, r1
	ldr	r4, [r5, #1024]
	ldr	r1, [r5, #1028]
	subs	r4, r4, r1
	cmp	r4, r2
	it	cs
	movcs	r4, r2
	cbz	r4, .L9
	mov	r2, r4
	add	r1, r1, r5
	bl	memcpy
	ldr	r3, [r5, #1028]
	add	r3, r3, r4
	str	r3, [r5, #1028]
.L9:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	stream_cache_read, .-stream_cache_read
	.section	.text.stream_cache_write,"ax",%progbits
	.align	1
	.global	stream_cache_write
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_write, %function
stream_cache_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #1028]
	rsb	r5, r0, #1024
	cmp	r5, r2
	it	cs
	movcs	r5, r2
	cbz	r5, .L14
	mov	r2, r5
	add	r0, r0, r4
	bl	memcpy
	ldr	r3, [r4, #1028]
	ldr	r2, [r4, #1024]
	add	r3, r3, r5
	cmp	r3, r2
	str	r3, [r4, #1028]
	it	hi
	strhi	r3, [r4, #1024]
.L14:
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	stream_cache_write, .-stream_cache_write
	.section	.text.stream_cache_seek,"ax",%progbits
	.align	1
	.global	stream_cache_seek
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_cache_seek, %function
stream_cache_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, [r0, #1028]
	ldr	r4, [r0, #1024]
	mov	r3, r0
	subs	r0, r1, #0
	ble	.L19
	subs	r4, r4, r2
	cmp	r0, r4
	it	cs
	movcs	r0, r4
.L20:
	add	r2, r2, r0
	str	r2, [r3, #1028]
	pop	{r4, pc}
.L19:
	beq	.L20
	rsbs	r1, r2, #0
	cmp	r0, r1
	it	lt
	movlt	r0, r1
	b	.L20
	.size	stream_cache_seek, .-stream_cache_seek
