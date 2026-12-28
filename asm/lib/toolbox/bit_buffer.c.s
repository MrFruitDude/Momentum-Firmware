@ Main firmware build of lib/toolbox/bit_buffer.c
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
	.file	"bit_buffer.c"
	.text
	.section	.text.bit_buffer_has_partial_byte.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_has_partial_byte.part.0, %function
bit_buffer_has_partial_byte.part.0:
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
	.size	bit_buffer_has_partial_byte.part.0, .-bit_buffer_has_partial_byte.part.0
	.thumb_set bit_buffer_get_size_bytes.part.0,bit_buffer_has_partial_byte.part.0
	.thumb_set bit_buffer_get_capacity_bytes.part.0,bit_buffer_has_partial_byte.part.0
	.section	.text.bit_buffer_alloc,"ax",%progbits
	.align	1
	.global	bit_buffer_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_alloc, %function
bit_buffer_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L3
	mov	ip, #2
	.syntax unified
	sukima21:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	movs	r0, #16
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	malloc
	str	r0, [r4]
	adds	r0, r5, #7
	lsrs	r0, r0, #3
	bl	malloc
	movs	r3, #0
	strd	r0, r5, [r4, #4]
	str	r3, [r4, #12]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	bit_buffer_alloc, .-bit_buffer_alloc
	.section	.text.bit_buffer_free,"ax",%progbits
	.align	1
	.global	bit_buffer_free
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_free, %function
bit_buffer_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L5
	mov	ip, #2
	.syntax unified
	sukima57:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	ldr	r0, [r0]
	bl	free
	ldr	r0, [r4, #4]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	bit_buffer_free, .-bit_buffer_free
	.section	.text.bit_buffer_reset,"ax",%progbits
	.align	1
	.global	bit_buffer_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_reset, %function
bit_buffer_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima82:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldr	r2, [r0, #8]
	ldr	r0, [r0]
	movs	r1, #0
	bl	memset
	ldr	r2, [r4, #8]
	ldr	r0, [r4, #4]
	adds	r2, r2, #7
	lsrs	r2, r2, #3
	movs	r1, #0
	bl	memset
	movs	r3, #0
	str	r3, [r4, #12]
	pop	{r4, pc}
	.size	bit_buffer_reset, .-bit_buffer_reset
	.section	.text.bit_buffer_copy_bytes,"ax",%progbits
	.align	1
	.global	bit_buffer_copy_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_copy_bytes, %function
bit_buffer_copy_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L9
.L13:
	mov	ip, #2
	.syntax unified
	sukima119:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	cmp	r1, #0
	beq	.L13
	ldr	r3, [r0, #8]
	cmp	r3, r2
	bcc	.L13
	ldr	r0, [r0]
	lsls	r5, r5, #3
	bl	memcpy
	str	r5, [r4, #12]
	pop	{r3, r4, r5, pc}
	.size	bit_buffer_copy_bytes, .-bit_buffer_copy_bytes
	.section	.text.bit_buffer_copy_bits,"ax",%progbits
	.align	1
	.global	bit_buffer_copy_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_copy_bits, %function
bit_buffer_copy_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L15
.L19:
	mov	ip, #2
	.syntax unified
	sukima152:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	cmp	r1, #0
	beq	.L19
	ldr	r3, [r0, #8]
	cmp	r2, r3, lsl #3
	bhi	.L19
	adds	r2, r2, #7
	ldr	r0, [r0]
	lsrs	r2, r2, #3
	bl	memcpy
	str	r5, [r4, #12]
	pop	{r3, r4, r5, pc}
	.size	bit_buffer_copy_bits, .-bit_buffer_copy_bits
	.section	.text.bit_buffer_copy_bytes_with_parity,"ax",%progbits
	.align	1
	.global	bit_buffer_copy_bytes_with_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_copy_bytes_with_parity, %function
bit_buffer_copy_bytes_with_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	cbnz	r0, .L21
.L33:
	mov	ip, #2
	.syntax unified
	sukima186:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	cmp	r1, #0
	beq	.L33
	cmp	r2, #8
	bhi	.L23
	str	r2, [r0, #12]
	ldr	r3, [r0]
	ldrb	r2, [r1]	@ zero_extendqisi2
	strb	r2, [r3]
.L20:
	pop	{r3, r4, r5, r6, r7, pc}
.L23:
	movs	r3, #9
	udiv	r3, r2, r3
	add	r3, r3, r3, lsl #3
	subs	r3, r2, r3
	bne	.L33
.L25:
	add	r5, r3, r3, lsl #3
	lsrs	r4, r5, #3
	ldr	r7, [r0]
	ldrb	ip, [r1, r4]	@ zero_extendqisi2
	and	r6, r5, #7
	asr	ip, ip, r6
	strb	ip, [r7, r3]
	adds	r4, r4, #1
	ldr	ip, [r0]
	ldrb	r7, [r1, r4]	@ zero_extendqisi2
	rsb	lr, r6, #8
	lsl	r7, r7, lr
	ldrb	lr, [ip, r3]	@ zero_extendqisi2
	orr	r7, r7, lr
	strb	r7, [ip, r3]
	ldrb	r4, [r1, r4]	@ zero_extendqisi2
	ldr	ip, [r0, #4]
	asrs	r4, r4, r6
	and	r4, r4, #1
	lsrs	r7, r3, #3
	cbnz	r6, .L26
.L31:
	adds	r5, r5, #9
	cmp	r2, r5
	strb	r4, [ip, r7]
	add	r3, r3, #1
	bhi	.L25
	lsls	r3, r3, #3
	str	r3, [r0, #12]
	b	.L20
.L26:
	lsls	r4, r4, r6
	ldrb	r6, [ip, r7]	@ zero_extendqisi2
	orrs	r4, r4, r6
	b	.L31
	.size	bit_buffer_copy_bytes_with_parity, .-bit_buffer_copy_bytes_with_parity
	.section	.text.bit_buffer_has_partial_byte,"ax",%progbits
	.align	1
	.global	bit_buffer_has_partial_byte
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_has_partial_byte, %function
bit_buffer_has_partial_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L35
	bl	bit_buffer_has_partial_byte.part.0
.L35:
	ldr	r0, [r0, #12]
	ands	r0, r0, #7
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	bit_buffer_has_partial_byte, .-bit_buffer_has_partial_byte
	.section	.text.bit_buffer_get_capacity_bytes,"ax",%progbits
	.align	1
	.global	bit_buffer_get_capacity_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_get_capacity_bytes, %function
bit_buffer_get_capacity_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L37
	bl	bit_buffer_get_capacity_bytes.part.0
.L37:
	ldr	r0, [r0, #8]
	pop	{r3, pc}
	.size	bit_buffer_get_capacity_bytes, .-bit_buffer_get_capacity_bytes
	.section	.text.bit_buffer_get_size,"ax",%progbits
	.align	1
	.global	bit_buffer_get_size
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_get_size, %function
bit_buffer_get_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima313:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	ldr	r0, [r0, #12]
	pop	{r3, pc}
	.size	bit_buffer_get_size, .-bit_buffer_get_size
	.section	.text.bit_buffer_get_size_bytes,"ax",%progbits
	.align	1
	.global	bit_buffer_get_size_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_get_size_bytes, %function
bit_buffer_get_size_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L41
	bl	bit_buffer_get_size_bytes.part.0
.L41:
	ldr	r0, [r0, #12]
	ands	r3, r0, #7
	it	ne
	movne	r3, #1
	add	r0, r3, r0, lsr #3
	pop	{r3, pc}
	.size	bit_buffer_get_size_bytes, .-bit_buffer_get_size_bytes
	.section	.text.bit_buffer_copy,"ax",%progbits
	.align	1
	.global	bit_buffer_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_copy, %function
bit_buffer_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L43
.L48:
	mov	ip, #2
	.syntax unified
	sukima362:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	cmp	r1, #0
	beq	.L48
	cmp	r0, r1
	beq	.L42
	ldr	r2, [r0, #8]
	ldr	r3, [r1, #12]
	cmp	r3, r2, lsl #3
	bhi	.L48
	ldr	r6, [r0]
	ldr	r7, [r1]
	mov	r0, r1
	bl	bit_buffer_get_size_bytes
	mov	r1, r7
	mov	r2, r0
	mov	r0, r6
	bl	memcpy
	ldr	r3, [r4, #12]
	str	r3, [r5, #12]
.L42:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	bit_buffer_copy, .-bit_buffer_copy
	.section	.text.bit_buffer_copy_right,"ax",%progbits
	.align	1
	.global	bit_buffer_copy_right
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_copy_right, %function
bit_buffer_copy_right:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L50
.L55:
	mov	ip, #2
	.syntax unified
	sukima409:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	cmp	r1, #0
	beq	.L55
	mov	r0, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, r5
	bls	.L55
	ldr	r3, [r4, #8]
	subs	r2, r0, r5
	cmp	r3, r2
	bcc	.L55
	ldr	r1, [r6]
	ldr	r0, [r4]
	add	r1, r1, r5
	bl	memcpy
	ldr	r3, [r6, #12]
	sub	r3, r3, r5, lsl #3
	str	r3, [r4, #12]
	pop	{r4, r5, r6, pc}
	.size	bit_buffer_copy_right, .-bit_buffer_copy_right
	.section	.text.bit_buffer_copy_left,"ax",%progbits
	.align	1
	.global	bit_buffer_copy_left
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_copy_left, %function
bit_buffer_copy_left:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L57
.L62:
	mov	ip, #2
	.syntax unified
	sukima454:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	cmp	r1, #0
	beq	.L62
	bl	bit_buffer_get_capacity_bytes
	cmp	r0, r4
	bcc	.L62
	mov	r0, r6
	bl	bit_buffer_get_size_bytes
	cmp	r0, r4
	bcc	.L62
	mov	r2, r4
	ldr	r1, [r6]
	ldr	r0, [r5]
	lsls	r4, r4, #3
	bl	memcpy
	str	r4, [r5, #12]
	pop	{r4, r5, r6, pc}
	.size	bit_buffer_copy_left, .-bit_buffer_copy_left
	.section	.text.bit_buffer_write_bytes,"ax",%progbits
	.align	1
	.global	bit_buffer_write_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_write_bytes, %function
bit_buffer_write_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L64
.L68:
	mov	ip, #2
	.syntax unified
	sukima498:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	cmp	r1, #0
	beq	.L68
	bl	bit_buffer_get_size_bytes
	cmp	r0, r6
	mov	r2, r0
	bhi	.L68
	ldr	r1, [r5]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	memcpy
	.size	bit_buffer_write_bytes, .-bit_buffer_write_bytes
	.section	.text.bit_buffer_write_bytes_with_parity,"ax",%progbits
	.align	1
	.global	bit_buffer_write_bytes_with_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_write_bytes_with_parity, %function
bit_buffer_write_bytes_with_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	mov	r4, r2
	mov	r7, r3
	mov	r6, r0
	cbnz	r0, .L70
.L79:
	mov	ip, #2
	.syntax unified
	sukima533:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	cmp	r1, #0
	beq	.L79
	cmp	r3, #0
	beq	.L79
	bl	bit_buffer_get_size_bytes
	add	r3, r0, r0, lsl #3
	add	r2, r3, #8
	cmp	r4, r2, lsr #3
	bcc	.L79
	movs	r4, #0
	b	.L73
.L76:
	lsr	ip, r4, #3
	ldr	r1, [r6, #4]
	ldr	r9, [r6]
	ldrb	r1, [r1, ip]	@ zero_extendqisi2
	and	ip, r4, #7
	asr	r1, r1, ip
	ands	lr, r2, #7
	and	r1, r1, #1
	lsr	r8, r2, #3
	add	ip, r5, r2, lsr #3
	bne	.L74
	adds	r2, r2, #8
	ubfx	r2, r2, #3, #13
	ldrb	ip, [r9, r4]	@ zero_extendqisi2
	strb	ip, [r5, r8]
	strb	r1, [r5, r2]
.L75:
	adds	r4, r4, #1
.L73:
	add	r2, r4, r4, lsl #3
	cmp	r4, r0
	uxth	r2, r2
	bne	.L76
	uxth	r3, r3
	str	r3, [r7]
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L74:
	ldrb	r2, [r9, r4]	@ zero_extendqisi2
	ldrb	r9, [r5, r8]	@ zero_extendqisi2
	lsl	r2, r2, lr
	orr	r2, r2, r9
	strb	r2, [r5, r8]
	ldr	r2, [r6]
	ldrb	r2, [r2, r4]	@ zero_extendqisi2
	rsb	r8, lr, #8
	asr	r2, r2, r8
	lsl	r1, r1, lr
	orrs	r1, r1, r2
	strb	r1, [ip, #1]
	b	.L75
	.size	bit_buffer_write_bytes_with_parity, .-bit_buffer_write_bytes_with_parity
	.section	.text.bit_buffer_write_bytes_mid,"ax",%progbits
	.align	1
	.global	bit_buffer_write_bytes_mid
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_write_bytes_mid, %function
bit_buffer_write_bytes_mid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r5, r2
	mov	r6, r3
	mov	r7, r0
	cbnz	r0, .L81
.L85:
	mov	ip, #2
	.syntax unified
	sukima627:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L81:
	cmp	r1, #0
	beq	.L85
	add	r8, r2, r3
	bl	bit_buffer_get_size_bytes
	cmp	r8, r0
	bhi	.L85
	ldr	r1, [r7]
	mov	r2, r6
	add	r1, r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	memcpy
	.size	bit_buffer_write_bytes_mid, .-bit_buffer_write_bytes_mid
	.section	.text.bit_buffer_starts_with_byte,"ax",%progbits
	.align	1
	.global	bit_buffer_starts_with_byte
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_starts_with_byte, %function
bit_buffer_starts_with_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L87
	mov	ip, #2
	.syntax unified
	sukima662:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	bl	bit_buffer_get_size_bytes
	cbz	r0, .L88
	ldr	r3, [r4]
	ldrb	r0, [r3]	@ zero_extendqisi2
	subs	r3, r0, r5
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L88:
	pop	{r3, r4, r5, pc}
	.size	bit_buffer_starts_with_byte, .-bit_buffer_starts_with_byte
	.section	.text.bit_buffer_get_byte,"ax",%progbits
	.align	1
	.global	bit_buffer_get_byte
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_get_byte, %function
bit_buffer_get_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L91
.L93:
	mov	ip, #2
	.syntax unified
	sukima696:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	ldr	r3, [r0, #8]
	cmp	r3, r1
	bls	.L93
	ldr	r3, [r0]
	ldrb	r0, [r3, r1]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	bit_buffer_get_byte, .-bit_buffer_get_byte
	.section	.text.bit_buffer_get_byte_from_bit,"ax",%progbits
	.align	1
	.global	bit_buffer_get_byte_from_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_get_byte_from_bit, %function
bit_buffer_get_byte_from_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L95
.L97:
	mov	ip, #2
	.syntax unified
	sukima724:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
	ldr	r3, [r0, #8]
	cmp	r1, r3, lsl #3
	bcs	.L97
	ldr	r3, [r0]
	and	r2, r1, #7
	lsrs	r4, r1, #3
	add	r1, r3, r1, lsr #3
	ldrb	r3, [r3, r4]	@ zero_extendqisi2
	ldrb	r0, [r1, #1]	@ zero_extendqisi2
	rsb	r1, r2, #8
	lsls	r0, r0, r1
	asrs	r3, r3, r2
	orrs	r0, r0, r3
	uxtb	r0, r0
	pop	{r4, pc}
	.size	bit_buffer_get_byte_from_bit, .-bit_buffer_get_byte_from_bit
	.section	.text.bit_buffer_get_data,"ax",%progbits
	.align	1
	.global	bit_buffer_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_get_data, %function
bit_buffer_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L99
	mov	ip, #2
	.syntax unified
	sukima760:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L99:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	bit_buffer_get_data, .-bit_buffer_get_data
	.section	.text.bit_buffer_get_parity,"ax",%progbits
	.align	1
	.global	bit_buffer_get_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_get_parity, %function
bit_buffer_get_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L101
	mov	ip, #2
	.syntax unified
	sukima781:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L101:
	ldr	r0, [r0, #4]
	pop	{r3, pc}
	.size	bit_buffer_get_parity, .-bit_buffer_get_parity
	.section	.text.bit_buffer_set_byte,"ax",%progbits
	.align	1
	.global	bit_buffer_set_byte
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_set_byte, %function
bit_buffer_set_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L103
.L105:
	mov	ip, #2
	.syntax unified
	sukima806:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L103:
	bl	bit_buffer_get_size_bytes
	cmp	r0, r4
	bls	.L105
	ldr	r3, [r5]
	strb	r6, [r3, r4]
	pop	{r4, r5, r6, pc}
	.size	bit_buffer_set_byte, .-bit_buffer_set_byte
	.section	.text.bit_buffer_set_byte_with_parity,"ax",%progbits
	.align	1
	.global	bit_buffer_set_byte_with_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_set_byte_with_parity, %function
bit_buffer_set_byte_with_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L107
.L112:
	mov	ip, #2
	.syntax unified
	sukima832:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L107:
	ldr	r4, [r0, #12]
	cmp	r1, r4, lsr #3
	bcs	.L112
	ldr	r4, [r0]
	strb	r2, [r4, r1]
	lsrs	r2, r1, #3
	ldr	r0, [r0, #4]
	ands	r1, r1, #7
	ittt	ne
	lslne	r3, r3, r1
	ldrbne	r1, [r0, r2]	@ zero_extendqisi2
	orrne	r3, r3, r1
	strb	r3, [r0, r2]
	pop	{r4, pc}
	.size	bit_buffer_set_byte_with_parity, .-bit_buffer_set_byte_with_parity
	.section	.text.bit_buffer_set_size,"ax",%progbits
	.align	1
	.global	bit_buffer_set_size
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_set_size, %function
bit_buffer_set_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L114
.L116:
	mov	ip, #2
	.syntax unified
	sukima866:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L114:
	ldr	r3, [r0, #8]
	cmp	r1, r3, lsl #3
	bhi	.L116
	str	r1, [r0, #12]
	pop	{r3, pc}
	.size	bit_buffer_set_size, .-bit_buffer_set_size
	.section	.text.bit_buffer_set_size_bytes,"ax",%progbits
	.align	1
	.global	bit_buffer_set_size_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_set_size_bytes, %function
bit_buffer_set_size_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L118
.L120:
	mov	ip, #2
	.syntax unified
	sukima891:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	ldr	r3, [r0, #8]
	cmp	r3, r1
	bcc	.L120
	lsls	r1, r1, #3
	str	r1, [r0, #12]
	pop	{r3, pc}
	.size	bit_buffer_set_size_bytes, .-bit_buffer_set_size_bytes
	.section	.text.bit_buffer_append_right,"ax",%progbits
	.align	1
	.global	bit_buffer_append_right
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_append_right, %function
bit_buffer_append_right:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L122
.L126:
	mov	ip, #2
	.syntax unified
	sukima919:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L122:
	cmp	r1, #0
	beq	.L126
	bl	bit_buffer_get_size_bytes
	mov	r7, r0
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	ldr	r1, [r4, #8]
	subs	r2, r0, r6
	adds	r3, r7, r2
	cmp	r1, r3
	bcc	.L126
	ldr	r0, [r4]
	ldr	r1, [r5]
	add	r0, r0, r7
	add	r1, r1, r6
	bl	memcpy
	ldr	r2, [r5, #12]
	ldr	r3, [r4, #12]
	sub	r2, r2, r6, lsl #3
	add	r3, r3, r2
	str	r3, [r4, #12]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	bit_buffer_append_right, .-bit_buffer_append_right
	.section	.text.bit_buffer_append,"ax",%progbits
	.align	1
	.global	bit_buffer_append
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_append, %function
bit_buffer_append:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	bit_buffer_append_right
	.size	bit_buffer_append, .-bit_buffer_append
	.section	.text.bit_buffer_append_byte,"ax",%progbits
	.align	1
	.global	bit_buffer_append_byte
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_append_byte, %function
bit_buffer_append_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L129
.L131:
	mov	ip, #2
	.syntax unified
	sukima975:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L129:
	bl	bit_buffer_get_size_bytes
	ldr	r2, [r4, #8]
	adds	r3, r0, #1
	cmp	r2, r3
	bcc	.L131
	ldr	r2, [r4]
	strb	r5, [r2, r0]
	lsls	r3, r3, #3
	str	r3, [r4, #12]
	pop	{r3, r4, r5, pc}
	.size	bit_buffer_append_byte, .-bit_buffer_append_byte
	.section	.text.bit_buffer_append_bytes,"ax",%progbits
	.align	1
	.global	bit_buffer_append_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_append_bytes, %function
bit_buffer_append_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L133
.L137:
	mov	ip, #2
	.syntax unified
	sukima1007:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L133:
	cmp	r1, #0
	beq	.L137
	bl	bit_buffer_get_size_bytes
	ldr	r2, [r4, #8]
	adds	r3, r0, r5
	cmp	r2, r3
	bcc	.L137
	ldr	r3, [r4]
	mov	r2, r5
	add	r0, r0, r3
	mov	r1, r6
	bl	memcpy
	ldr	r3, [r4, #12]
	add	r3, r3, r5, lsl #3
	str	r3, [r4, #12]
	pop	{r4, r5, r6, pc}
	.size	bit_buffer_append_bytes, .-bit_buffer_append_bytes
	.section	.text.bit_buffer_append_bit,"ax",%progbits
	.align	1
	.global	bit_buffer_append_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_buffer_append_bit, %function
bit_buffer_append_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L139
.L145:
	mov	ip, #2
	.syntax unified
	sukima1047:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L139:
	bl	bit_buffer_get_size_bytes
	mov	r7, r0
	mov	r0, r4
	bl	bit_buffer_has_partial_byte
	ldr	r6, [r4, #8]
	eor	r3, r0, #1
	uxtb	r3, r3
	subs	r6, r6, r3
	cmp	r7, r6
	bhi	.L145
	cbz	r5, .L141
	ldr	r2, [r4, #12]
	ldr	r0, [r4]
	lsrs	r1, r2, #3
	movs	r3, #1
	and	r2, r2, #7
	lsls	r3, r3, r2
	ldrb	r2, [r0, r1]	@ zero_extendqisi2
	orrs	r3, r3, r2
	strb	r3, [r0, r1]
.L141:
	ldr	r3, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4, #12]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	bit_buffer_append_bit, .-bit_buffer_append_bit
@ The same code is also used as:
	.global	folded_lib_toolbox_bit_buffer_c_bit_buffer_has_partial_byte_part_0
	.thumb_set	folded_lib_toolbox_bit_buffer_c_bit_buffer_has_partial_byte_part_0, bit_buffer_has_partial_byte.part.0
