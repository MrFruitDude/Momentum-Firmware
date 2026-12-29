@ Main firmware build of lib/flipper_application/plugins/composite_resolver.c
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
	.file	"composite_resolver.c"
	.text
	.section	.text.composite_api_resolver_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	composite_api_resolver_callback, %function
composite_api_resolver_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #8]
	mov	r5, r1
	mov	r6, r2
.L2:
	cbz	r4, .L5
	ldr	r0, [r4, #4]
	mov	r2, r6
	ldr	r3, [r0, #4]
	mov	r1, r5
	blx	r3
	cbz	r0, .L4
.L3:
	pop	{r4, r5, r6, pc}
.L4:
	ldr	r4, [r4]
	b	.L2
.L5:
	mov	r0, r4
	b	.L3
	.size	composite_api_resolver_callback, .-composite_api_resolver_callback
	.section	.text.composite_api_resolver_alloc,"ax",%progbits
	.align	1
	.global	composite_api_resolver_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	composite_api_resolver_alloc, %function
composite_api_resolver_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #12
	bl	malloc
	ldr	r1, .L7
	movs	r2, #0
	strd	r1, r2, [r0, #4]
	str	r2, [r0]
	pop	{r3, pc}
.L8:
	.align	2
.L7:
	.word	composite_api_resolver_callback
	.size	composite_api_resolver_alloc, .-composite_api_resolver_alloc
	.section	.text.composite_api_resolver_free,"ax",%progbits
	.align	1
	.global	composite_api_resolver_free
	.syntax unified
	.thumb
	.thumb_func
	.type	composite_api_resolver_free, %function
composite_api_resolver_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L10
	mov	ip, #2
	.syntax unified
	sukima71:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	movs	r3, #0
	ldr	r0, [r0, #8]
	str	r3, [r4, #8]
.L11:
	cbnz	r0, .L12
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L12:
	ldr	r5, [r0]
	bl	free
	mov	r0, r5
	b	.L11
	.size	composite_api_resolver_free, .-composite_api_resolver_free
	.section	.text.composite_api_resolver_add,"ax",%progbits
	.align	1
	.global	composite_api_resolver_add
	.syntax unified
	.thumb
	.thumb_func
	.type	composite_api_resolver_add, %function
composite_api_resolver_add:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L14
.L18:
	mov	ip, #2
	.syntax unified
	sukima109:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	cmp	r1, #0
	beq	.L18
	ldr	r6, [r0, #8]
	cbnz	r6, .L16
	ldrh	r3, [r1]
	strh	r3, [r0]	@ movhi
	ldrh	r3, [r1, #2]
	strh	r3, [r0, #2]	@ movhi
.L16:
	movs	r0, #8
	bl	malloc
	cbnz	r0, .L17
	bl	abort
.L17:
	str	r5, [r0, #4]
	str	r6, [r0]
	str	r0, [r4, #8]
	pop	{r4, r5, r6, pc}
	.size	composite_api_resolver_add, .-composite_api_resolver_add
	.section	.text.composite_api_resolver_get,"ax",%progbits
	.align	1
	.global	composite_api_resolver_get
	.syntax unified
	.thumb
	.thumb_func
	.type	composite_api_resolver_get, %function
composite_api_resolver_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L20
	mov	ip, #2
	.syntax unified
	sukima153:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	pop	{r3, pc}
	.size	composite_api_resolver_get, .-composite_api_resolver_get
