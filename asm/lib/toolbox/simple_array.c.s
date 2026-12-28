@ Main firmware build of lib/toolbox/simple_array.c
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
	.file	"simple_array.c"
	.text
	.section	.text.simple_array_get.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_get.part.0, %function
simple_array_get.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima7:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	simple_array_get.part.0, .-simple_array_get.part.0
	.thumb_set simple_array_get_data.part.0,simple_array_get.part.0
	.thumb_set simple_array_cget.part.0,simple_array_get.part.0
	.section	.text.simple_array_alloc,"ax",%progbits
	.align	1
	.global	simple_array_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_alloc, %function
simple_array_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r0, #12
	bl	malloc
	str	r4, [r0]
	pop	{r4, pc}
	.size	simple_array_alloc, .-simple_array_alloc
	.section	.text.simple_array_is_equal,"ax",%progbits
	.align	1
	.global	simple_array_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_is_equal, %function
simple_array_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L4
.L14:
	mov	ip, #2
	.syntax unified
	sukima36:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	cmp	r1, #0
	beq	.L14
	cmp	r0, r1
	beq	.L8
	ldr	r2, [r0]
	ldr	r3, [r1]
	cmp	r2, r3
	bne	.L10
	ldr	r3, [r1, #8]
	ldr	r2, [r0, #8]
	cmp	r2, r3
	bne	.L10
	ldr	r0, [r0, #4]
	ldr	r1, [r1, #4]
	cmp	r0, r1
	beq	.L8
	cbz	r0, .L8
	cbz	r1, .L8
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
.L6:
	pop	{r3, pc}
.L10:
	movs	r0, #0
	b	.L6
.L8:
	movs	r0, #1
	b	.L6
	.size	simple_array_is_equal, .-simple_array_is_equal
	.section	.text.simple_array_get_count,"ax",%progbits
	.align	1
	.global	simple_array_get_count
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_get_count, %function
simple_array_get_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L16
	mov	ip, #2
	.syntax unified
	sukima99:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	ldr	r0, [r0, #8]
	pop	{r3, pc}
	.size	simple_array_get_count, .-simple_array_get_count
	.section	.text.simple_array_get,"ax",%progbits
	.align	1
	.global	simple_array_get
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_get, %function
simple_array_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L18
	mov	ip, #2
	.syntax unified
	sukima120:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	ldr	r3, [r0, #8]
	cmp	r3, r1
	bhi	.L19
	bl	simple_array_get.part.0
.L19:
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	ldr	r2, [r3, #12]
	mla	r0, r2, r1, r0
	pop	{r3, pc}
	.size	simple_array_get, .-simple_array_get
	.section	.text.simple_array_reset,"ax",%progbits
	.align	1
	.global	simple_array_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_reset, %function
simple_array_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L21
	mov	ip, #2
	.syntax unified
	sukima154:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	ldr	r3, [r0, #4]
	cbz	r3, .L20
	ldr	r3, [r0]
	ldr	r6, [r3, #4]
	cbnz	r6, .L26
.L25:
	ldr	r0, [r4, #4]
	bl	free
	movs	r3, #0
	strd	r3, r3, [r4, #4]
.L20:
	pop	{r4, r5, r6, pc}
.L24:
	mov	r1, r5
	mov	r0, r4
	bl	simple_array_get
	blx	r6
	adds	r5, r5, #1
.L23:
	ldr	r3, [r4, #8]
	cmp	r5, r3
	bcc	.L24
	b	.L25
.L26:
	movs	r5, #0
	b	.L23
	.size	simple_array_reset, .-simple_array_reset
	.section	.text.simple_array_free,"ax",%progbits
	.align	1
	.global	simple_array_free
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_free, %function
simple_array_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	bl	simple_array_reset
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	simple_array_free, .-simple_array_free
	.section	.text.simple_array_init,"ax",%progbits
	.align	1
	.global	simple_array_init
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_init, %function
simple_array_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L33
.L39:
	mov	ip, #2
	.syntax unified
	sukima233:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r1, #0
	beq	.L39
	bl	simple_array_reset
	ldr	r6, [r4]
	ldr	r0, [r6, #12]
	muls	r0, r5, r0
	bl	malloc
	ldr	r6, [r6]
	strd	r0, r5, [r4, #4]
	cbnz	r6, .L38
.L32:
	pop	{r4, r5, r6, pc}
.L36:
	mov	r1, r5
	mov	r0, r4
	bl	simple_array_get
	blx	r6
	adds	r5, r5, #1
.L35:
	ldr	r3, [r4, #8]
	cmp	r3, r5
	bhi	.L36
	b	.L32
.L38:
	movs	r5, #0
	b	.L35
	.size	simple_array_init, .-simple_array_init
	.section	.text.simple_array_cget,"ax",%progbits
	.align	1
	.global	simple_array_cget
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_cget, %function
simple_array_cget:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L41
	bl	simple_array_cget.part.0
.L41:
	pop	{r3, lr}
	b	simple_array_get
	.size	simple_array_cget, .-simple_array_cget
	.section	.text.simple_array_copy,"ax",%progbits
	.align	1
	.global	simple_array_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_copy, %function
simple_array_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L43
.L55:
	mov	ip, #2
	.syntax unified
	sukima308:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	cmp	r1, #0
	beq	.L55
	ldr	r2, [r0]
	ldr	r3, [r1]
	cmp	r2, r3
	bne	.L55
	bl	simple_array_reset
	ldr	r1, [r4, #8]
	cbz	r1, .L42
	mov	r0, r5
	bl	simple_array_init
	ldr	r3, [r5]
	ldr	r8, [r3, #8]
	cmp	r8, #0
	bne	.L52
	ldr	r2, [r4, #8]
	ldr	r3, [r3, #12]
	ldr	r1, [r4, #4]
	ldr	r0, [r5, #4]
	muls	r2, r3, r2
	pop	{r4, r5, r6, r7, r8, lr}
	b	memcpy
.L50:
	mov	r1, r6
	mov	r0, r5
	bl	simple_array_get
	mov	r1, r6
	mov	r7, r0
	mov	r0, r4
	bl	simple_array_cget
	mov	r1, r0
	mov	r0, r7
	blx	r8
	adds	r6, r6, #1
.L48:
	ldr	r3, [r4, #8]
	cmp	r3, r6
	bhi	.L50
.L42:
	pop	{r4, r5, r6, r7, r8, pc}
.L52:
	movs	r6, #0
	b	.L48
	.size	simple_array_copy, .-simple_array_copy
	.section	.text.simple_array_get_data,"ax",%progbits
	.align	1
	.global	simple_array_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_get_data, %function
simple_array_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L57
	mov	ip, #2
	.syntax unified
	sukima384:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	ldr	r0, [r0, #4]
	cbnz	r0, .L56
	bl	simple_array_get_data.part.0
.L56:
	pop	{r3, pc}
	.size	simple_array_get_data, .-simple_array_get_data
	.section	.text.simple_array_cget_data,"ax",%progbits
	.align	1
	.global	simple_array_cget_data
	.syntax unified
	.thumb
	.thumb_func
	.type	simple_array_cget_data, %function
simple_array_cget_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima412:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	pop	{r3, lr}
	b	simple_array_get_data
	.size	simple_array_cget_data, .-simple_array_cget_data
	.global	simple_array_config_uint8_t
	.section	.rodata.simple_array_config_uint8_t,"a"
	.align	2
	.type	simple_array_config_uint8_t, %object
	.size	simple_array_config_uint8_t, 16
simple_array_config_uint8_t:
	.word	0
	.word	0
	.word	0
	.word	1
