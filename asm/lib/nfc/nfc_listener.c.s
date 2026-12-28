@ Main firmware build of lib/nfc/nfc_listener.c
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
	.file	"nfc_listener.c"
	.text
	.section	.text.nfc_listener_start_callback,"ax",%progbits
	.align	1
	.global	nfc_listener_start_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_start_callback, %function
nfc_listener_start_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	mov	r3, sp
	stm	r3, {r0, r1}
	movs	r1, #16
	strb	r1, [sp, #12]
	ldr	r1, [r2, #4]
	strd	r1, r3, [sp, #16]
	ldr	r3, [r2, #8]
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #4]
	ldr	r4, [r2, #12]
	add	r2, sp, #24
	ldmdb	r2, {r0, r1, r2}
	blx	r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	nfc_listener_start_callback, .-nfc_listener_start_callback
	.section	.text.nfc_listener_alloc,"ax",%progbits
	.align	1
	.global	nfc_listener_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_alloc, %function
nfc_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r8, r0
	cbnz	r0, .L3
.L12:
	mov	ip, #2
	.syntax unified
	sukima42:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	cmp	r1, #14
	bhi	.L12
	cmp	r2, #0
	beq	.L12
	ldr	r6, .L13
	ldr	r3, [r6, r1, lsl #2]
	cmp	r3, #0
	beq	.L12
	movs	r0, #20
	bl	malloc
	str	r8, [r0, #4]
	strb	r5, [r0]
	mov	r4, r0
	bl	nfc_device_alloc
	mov	r2, r7
	str	r0, [r4, #16]
	mov	r1, r5
	bl	nfc_device_set_data
	movs	r0, #16
	bl	malloc
	ldrb	r3, [r4]	@ zero_extendqisi2
	strb	r3, [r0]
	ldr	r3, [r6, r3, lsl #2]
	str	r3, [r0, #8]
	movs	r3, #0
	str	r0, [r4, #8]
	str	r3, [r0, #12]
	str	r0, [r4, #12]
.L8:
	ldr	r3, [r4, #8]
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	nfc_protocol_get_parent
	cmp	r0, #16
	mov	r5, r0
	beq	.L7
	movs	r0, #16
	bl	malloc
	ldr	r3, [r6, r5, lsl #2]
	str	r3, [r0, #8]
	ldr	r3, [r4, #8]
	strb	r5, [r0]
	str	r3, [r0, #12]
	str	r0, [r4, #8]
	b	.L8
.L7:
	ldr	r5, [r4, #8]
	ldr	r0, [r4, #16]
	ldrb	r1, [r5]	@ zero_extendqisi2
	bl	nfc_device_get_data_ptr
	ldr	r3, [r5, #8]
	mov	r1, r0
	ldr	r3, [r3]
	ldr	r0, [r4, #4]
	blx	r3
	str	r0, [r5, #4]
.L10:
	ldr	r3, [r5, #12]
	cbz	r3, .L2
	ldrb	r1, [r3]	@ zero_extendqisi2
	ldr	r0, [r4, #16]
	bl	nfc_device_get_data_ptr
	ldr	r6, [r5, #12]
	ldr	r3, [r6, #8]
	mov	r1, r0
	ldr	r3, [r3]
	ldr	r0, [r5, #4]
	blx	r3
	ldr	r3, [r5, #12]
	ldr	r2, [r5, #8]
	ldr	r1, [r3, #8]
	str	r0, [r6, #4]
	ldr	r0, [r5, #4]
	ldr	r6, [r2, #8]
	ldr	r1, [r1, #12]
	ldr	r2, [r3, #4]
	blx	r6
	ldr	r5, [r5, #12]
	b	.L10
.L2:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L14:
	.align	2
.L13:
	.word	nfc_listeners_api
	.size	nfc_listener_alloc, .-nfc_listener_alloc
	.section	.text.nfc_listener_free,"ax",%progbits
	.align	1
	.global	nfc_listener_free
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_free, %function
nfc_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L16
	mov	ip, #2
	.syntax unified
	sukima168:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	ldr	r3, [r4, #8]
	ldr	r2, [r3, #8]
	ldr	r0, [r3, #4]
	ldr	r2, [r2, #4]
	blx	r2
	ldr	r0, [r4, #8]
	ldr	r5, [r0, #12]
	bl	free
	cbz	r5, .L17
	str	r5, [r4, #8]
	b	.L16
.L17:
	ldr	r0, [r4, #16]
	bl	nfc_device_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	nfc_listener_free, .-nfc_listener_free
	.section	.text.nfc_listener_start,"ax",%progbits
	.align	1
	.global	nfc_listener_start
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_start, %function
nfc_listener_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L20
	mov	ip, #2
	.syntax unified
	sukima207:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	ldr	r3, [r0, #12]
	ldr	r0, [r3, #8]
	ldr	r5, [r0, #8]
	ldr	r0, [r3, #4]
	blx	r5
	ldr	r0, [r4, #4]
	ldr	r1, .L21
	mov	r2, r4
	pop	{r3, r4, r5, lr}
	b	nfc_start
.L22:
	.align	2
.L21:
	.word	nfc_listener_start_callback
	.size	nfc_listener_start, .-nfc_listener_start
	.section	.text.nfc_listener_stop,"ax",%progbits
	.align	1
	.global	nfc_listener_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_stop, %function
nfc_listener_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L24
	mov	ip, #2
	.syntax unified
	sukima240:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	pop	{r3, lr}
	ldr	r0, [r0, #4]
	b	nfc_stop
	.size	nfc_listener_stop, .-nfc_listener_stop
	.section	.text.nfc_listener_get_protocol,"ax",%progbits
	.align	1
	.global	nfc_listener_get_protocol
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_get_protocol, %function
nfc_listener_get_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima260:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldrb	r0, [r0]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	nfc_listener_get_protocol, .-nfc_listener_get_protocol
	.section	.text.nfc_listener_get_data,"ax",%progbits
	.align	1
	.global	nfc_listener_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_get_data, %function
nfc_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L28
.L30:
	mov	ip, #2
	.syntax unified
	sukima283:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, r1
	bne	.L30
	ldr	r3, [r0, #12]
	ldr	r2, [r3, #8]
	ldr	r0, [r3, #4]
	ldr	r2, [r2, #16]
	pop	{r4, lr}
	bx	r2
	.size	nfc_listener_get_data, .-nfc_listener_get_data
