@ Main firmware build of furi/core/pubsub.c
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
	.file	"pubsub.c"
	.text
	.section	.text.furi_pubsub_alloc,"ax",%progbits
	.align	1
	.global	furi_pubsub_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_pubsub_alloc, %function
furi_pubsub_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	movs	r0, #0
	bl	furi_mutex_alloc
	movs	r3, #0
	str	r0, [r4, #4]
	str	r3, [r4]
	mov	r0, r4
	pop	{r4, pc}
	.size	furi_pubsub_alloc, .-furi_pubsub_alloc
	.section	.text.furi_pubsub_free,"ax",%progbits
	.align	1
	.global	furi_pubsub_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_pubsub_free, %function
furi_pubsub_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	movs	r3, #0
	mov	r2, r0
.L3:
	cbnz	r2, .L4
	cbz	r3, .L5
	mov	ip, #2
	.syntax unified
	sukima39:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	ldr	r2, [r2]
	adds	r3, r3, #1
	b	.L3
.L5:
	str	r3, [r4]
.L6:
	cbnz	r0, .L7
	ldr	r0, [r4, #4]
	bl	furi_mutex_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L7:
	ldr	r5, [r0]
	bl	free
	mov	r0, r5
	b	.L6
	.size	furi_pubsub_free, .-furi_pubsub_free
	.section	.text.furi_pubsub_subscribe,"ax",%progbits
	.align	1
	.global	furi_pubsub_subscribe
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_pubsub_subscribe, %function
furi_pubsub_subscribe:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r4, r0
	cbnz	r0, .L9
.L15:
	mov	ip, #2
	.syntax unified
	sukima84:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	cmp	r1, #0
	beq	.L15
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L15
	movs	r0, #12
	bl	malloc
	cbnz	r0, .L12
	bl	abort
.L12:
	mov	r6, r0
	ldr	r3, [r4]
	str	r3, [r6], #4
	str	r0, [r4]
	strd	r5, r7, [r0, #4]
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L15
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
	.size	furi_pubsub_subscribe, .-furi_pubsub_subscribe
	.section	.text.furi_pubsub_unsubscribe,"ax",%progbits
	.align	1
	.global	furi_pubsub_unsubscribe
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_pubsub_unsubscribe, %function
furi_pubsub_unsubscribe:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	mov	r3, r0
	cbz	r0, .L17
.L25:
	mov	ip, #2
	.syntax unified
	sukima141:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r0, [r4]
.L18:
	cbnz	r0, .L22
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	b	.L25
.L22:
	mov	r1, r0
	ldr	r2, [r1], #4
	cmp	r5, r1
	bne	.L24
	cbnz	r3, .L19
	str	r2, [r4]
.L20:
	bl	free
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L25
	pop	{r3, r4, r5, pc}
.L19:
	str	r2, [r3]
	b	.L20
.L24:
	mov	r3, r0
	mov	r0, r2
	b	.L18
	.size	furi_pubsub_unsubscribe, .-furi_pubsub_unsubscribe
	.section	.text.furi_pubsub_publish,"ax",%progbits
	.align	1
	.global	furi_pubsub_publish
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_pubsub_publish, %function
furi_pubsub_publish:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L27
.L33:
	mov	ip, #2
	.syntax unified
	sukima205:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L33
	ldr	r5, [r4]
.L29:
	cbnz	r5, .L30
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L33
	pop	{r4, r5, r6, pc}
.L30:
	ldrd	r3, r1, [r5, #4]
	mov	r0, r6
	blx	r3
	ldr	r5, [r5]
	b	.L29
	.size	furi_pubsub_publish, .-furi_pubsub_publish
