@ Main firmware build of applications/services/desktop/helpers/slideshow.c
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
	.file	"slideshow.c"
	.text
	.section	.text.slideshow_alloc,"ax",%progbits
	.align	1
	.global	slideshow_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	slideshow_alloc, %function
slideshow_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #20
	bl	malloc
	movs	r2, #0
	strb	r2, [r0, #16]
	pop	{r3, pc}
	.size	slideshow_alloc, .-slideshow_alloc
	.section	.text.slideshow_free,"ax",%progbits
	.align	1
	.global	slideshow_free
	.syntax unified
	.thumb
	.thumb_func
	.type	slideshow_free, %function
slideshow_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L6
.L4:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L5:
	ldr	r0, [r0, r5, lsl #2]
	bl	free
	adds	r5, r5, #1
.L3:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	cmp	r3, r5
	bgt	.L5
	bl	free
	b	.L4
.L6:
	movs	r5, #0
	b	.L3
	.size	slideshow_free, .-slideshow_free
	.section	.rodata.slideshow_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
	.section	.text.slideshow_load,"ax",%progbits
	.align	1
	.global	slideshow_load
	.syntax unified
	.thumb
	.thumb_func
	.type	slideshow_load, %function
slideshow_load:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, .L16
	mov	r6, r1
	bl	furi_record_open
	bl	storage_file_alloc
	movs	r5, #0
	movs	r3, #1
	strb	r5, [r4, #16]
	mov	r2, r3
	mov	r1, r6
	mov	r7, r0
	bl	storage_file_open
	cbz	r0, .L11
	movs	r2, #8
	add	r1, sp, r2
	mov	r0, r7
	bl	storage_file_read
	cmp	r0, #8
	bne	.L11
	ldr	r3, .L16+4
	ldr	r2, [sp, #8]
	cmp	r2, r3
	bne	.L11
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L11
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	strh	r3, [r4]	@ movhi
	ldrb	r3, [sp, #14]	@ zero_extendqisi2
	strb	r0, [r4, #4]
	strh	r3, [r4, #2]	@ movhi
	lsls	r0, r0, #2
	bl	malloc
	str	r0, [r4, #8]
.L9:
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	cmp	r3, r5
	bgt	.L12
.L11:
	mov	r0, r7
	bl	storage_file_free
	ldr	r0, .L16
	bl	furi_record_close
	ldrb	r0, [r4, #16]	@ zero_extendqisi2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L12:
	movs	r2, #2
	add	r1, sp, #4
	mov	r0, r7
	bl	storage_file_read
	cmp	r0, #2
	bne	.L11
	ldrh	r6, [sp, #4]
	ldr	r8, [r4, #8]
	mov	r0, r6
	bl	malloc
	str	r0, [r8, r5, lsl #2]
	ldr	r3, [r4, #8]
	mov	r2, r6
	ldr	r1, [r3, r5, lsl #2]
	mov	r0, r7
	bl	storage_file_read
	ldrh	r3, [sp, #4]
	cmp	r0, r3
	bne	.L11
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	adds	r5, r5, #1
	subs	r2, r3, r5
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
	strb	r3, [r4, #16]
	b	.L9
.L17:
	.align	2
.L16:
	.word	.LC0
	.word	1919378536
	.size	slideshow_load, .-slideshow_load
	.section	.text.slideshow_is_loaded,"ax",%progbits
	.align	1
	.global	slideshow_is_loaded
	.syntax unified
	.thumb
	.thumb_func
	.type	slideshow_is_loaded, %function
slideshow_is_loaded:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #16]	@ zero_extendqisi2
	bx	lr
	.size	slideshow_is_loaded, .-slideshow_is_loaded
	.section	.text.slideshow_is_one_page,"ax",%progbits
	.align	1
	.global	slideshow_is_one_page
	.syntax unified
	.thumb
	.thumb_func
	.type	slideshow_is_one_page, %function
slideshow_is_one_page:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldrb	r0, [r0, #16]	@ zero_extendqisi2
	cbz	r0, .L20
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L20:
	bx	lr
	.size	slideshow_is_one_page, .-slideshow_is_one_page
	.section	.text.slideshow_advance,"ax",%progbits
	.align	1
	.global	slideshow_advance
	.syntax unified
	.thumb
	.thumb_func
	.type	slideshow_advance, %function
slideshow_advance:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #12]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r2, r3
	itte	hi
	strhi	r3, [r0, #12]
	movhi	r0, #1
	movls	r0, #0
	bx	lr
	.size	slideshow_advance, .-slideshow_advance
	.section	.text.slideshow_goback,"ax",%progbits
	.align	1
	.global	slideshow_goback
	.syntax unified
	.thumb
	.thumb_func
	.type	slideshow_goback, %function
slideshow_goback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #12]
	cbz	r3, .L25
	subs	r3, r3, #1
	str	r3, [r0, #12]
.L25:
	bx	lr
	.size	slideshow_goback, .-slideshow_goback
	.section	.text.slideshow_draw,"ax",%progbits
	.align	1
	.global	slideshow_draw
	.syntax unified
	.thumb
	.thumb_func
	.type	slideshow_draw, %function
slideshow_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrd	r3, r5, [r4, #8]
	ldr	r3, [r3, r5, lsl #2]
	str	r3, [sp, #4]
	ldrh	r3, [r4, #2]
	str	r3, [sp]
	ldrh	r3, [r4]
	bl	canvas_draw_bitmap
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	slideshow_draw, .-slideshow_draw
