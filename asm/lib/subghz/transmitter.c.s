@ Main firmware build of lib/subghz/transmitter.c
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
	.file	"transmitter.c"
	.text
	.section	.text.subghz_transmitter_alloc_init,"ax",%progbits
	.align	1
	.global	subghz_transmitter_alloc_init
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_transmitter_alloc_init, %function
subghz_transmitter_alloc_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r7, r0
	bl	subghz_environment_get_protocol_registry
	mov	r1, r4
	bl	subghz_protocol_registry_get_by_name
	mov	r5, r0
	cbz	r0, .L3
	ldr	r4, [r0, #8]
	cbz	r4, .L1
	ldr	r6, [r4]
	cbz	r6, .L4
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	str	r5, [r0]
	mov	r0, r7
	blx	r6
	str	r0, [r4, #4]
.L1:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L3:
	mov	r4, r0
	b	.L1
.L4:
	mov	r4, r6
	b	.L1
	.size	subghz_transmitter_alloc_init, .-subghz_transmitter_alloc_init
	.section	.text.subghz_transmitter_free,"ax",%progbits
	.align	1
	.global	subghz_transmitter_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_transmitter_free, %function
subghz_transmitter_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima59:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	ldr	r3, [r3, #8]
	ldr	r3, [r3, #4]
	blx	r3
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_transmitter_free, .-subghz_transmitter_free
	.section	.text.subghz_transmitter_get_protocol_instance,"ax",%progbits
	.align	1
	.global	subghz_transmitter_get_protocol_instance
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_transmitter_get_protocol_instance, %function
subghz_transmitter_get_protocol_instance:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L11
	mov	ip, #2
	.syntax unified
	sukima84:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	ldr	r0, [r0, #4]
	pop	{r3, pc}
	.size	subghz_transmitter_get_protocol_instance, .-subghz_transmitter_get_protocol_instance
	.section	.text.subghz_transmitter_stop,"ax",%progbits
	.align	1
	.global	subghz_transmitter_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_transmitter_stop, %function
subghz_transmitter_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r0
	cbnz	r0, .L13
	mov	ip, #2
	.syntax unified
	sukima106:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	ldr	r0, [r0]
	cbz	r0, .L14
	ldr	r0, [r0, #8]
	cbz	r0, .L14
	ldr	r3, [r0, #12]
	cbz	r3, .L17
	ldr	r0, [r2, #4]
	blx	r3
	movs	r0, #1
.L14:
	pop	{r3, pc}
.L17:
	mov	r0, r3
	b	.L14
	.size	subghz_transmitter_stop, .-subghz_transmitter_stop
	.section	.text.subghz_transmitter_deserialize,"ax",%progbits
	.align	1
	.global	subghz_transmitter_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_transmitter_deserialize, %function
subghz_transmitter_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L19
	mov	ip, #2
	.syntax unified
	sukima147:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	ldr	r3, [r0]
	cbz	r3, .L18
	ldr	r3, [r3, #8]
	cbz	r3, .L18
	ldr	r3, [r3, #8]
	cbz	r3, .L18
	pop	{r4, lr}
	ldr	r0, [r0, #4]
	bx	r3
.L18:
	mov	r0, #-1
	pop	{r4, pc}
	.size	subghz_transmitter_deserialize, .-subghz_transmitter_deserialize
	.section	.text.subghz_transmitter_yield,"ax",%progbits
	.align	1
	.global	subghz_transmitter_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_transmitter_yield, %function
subghz_transmitter_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	ldr	r3, [r3, #8]
	ldr	r3, [r3, #16]
	bx	r3
	.size	subghz_transmitter_yield, .-subghz_transmitter_yield
