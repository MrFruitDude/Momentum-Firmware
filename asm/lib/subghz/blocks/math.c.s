@ Main firmware build of lib/subghz/blocks/math.c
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
	.file	"math.c"
	.text
	.section	.text.subghz_protocol_blocks_reverse_key,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_reverse_key
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_reverse_key, %function
subghz_protocol_blocks_reverse_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r5, r1
	mov	r0, r3
	mov	r1, r3
.L2:
	uxtb	r4, r3
	cmp	r2, r4
	bhi	.L3
	pop	{r4, r5, r6, r7, pc}
.L3:
	rsb	ip, r3, #32
	sub	r7, r3, #32
	lsr	r4, r6, r3
	lsl	ip, r5, ip
	orr	r4, r4, ip
	lsr	r7, r5, r7
	orrs	r4, r4, r7
	adds	r0, r0, r0
	and	r4, r4, #1
	adcs	r1, r1, r1
	orrs	r0, r0, r4
	adds	r3, r3, #1
	b	.L2
	.size	subghz_protocol_blocks_reverse_key, .-subghz_protocol_blocks_reverse_key
	.section	.text.subghz_protocol_blocks_get_parity,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_get_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_get_parity, %function
subghz_protocol_blocks_get_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r3
.L5:
	uxtb	r4, r3
	cmp	r2, r4
	bhi	.L6
	and	r0, r5, #1
	pop	{r4, r5, r6, r7, pc}
.L6:
	rsb	r7, r3, #32
	sub	r6, r3, #32
	lsr	r4, r0, r3
	lsl	r7, r1, r7
	orrs	r4, r4, r7
	lsr	r6, r1, r6
	orrs	r4, r4, r6
	and	r4, r4, #1
	add	r5, r5, r4
	uxtb	r5, r5
	adds	r3, r3, #1
	b	.L5
	.size	subghz_protocol_blocks_get_parity, .-subghz_protocol_blocks_get_parity
	.section	.text.subghz_protocol_blocks_crc4,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_crc4
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_crc4, %function
subghz_protocol_blocks_crc4:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	lsls	r3, r3, #4
	lsls	r2, r2, #4
	uxtb	r3, r3
	uxtb	r2, r2
	add	r1, r1, r0
.L8:
	cmp	r1, r0
	bne	.L12
	lsrs	r0, r3, #4
	pop	{r4, pc}
.L12:
	ldrb	r4, [r0], #1	@ zero_extendqisi2
	eors	r3, r3, r4
	movs	r4, #8
.L11:
	tst	r3, #128
	lsl	r3, r3, #1
	uxtb	r3, r3
	add	r4, r4, #-1
	it	ne
	eorne	r3, r3, r2
	ands	r4, r4, #255
	bne	.L11
	b	.L8
	.size	subghz_protocol_blocks_crc4, .-subghz_protocol_blocks_crc4
	.section	.text.subghz_protocol_blocks_crc7,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_crc7
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_crc7, %function
subghz_protocol_blocks_crc7:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	lsls	r3, r3, #1
	lsls	r2, r2, #1
	uxtb	r3, r3
	uxtb	r2, r2
	add	r1, r1, r0
.L15:
	cmp	r0, r1
	bne	.L19
	lsrs	r0, r3, #1
	pop	{r4, pc}
.L19:
	ldrb	r4, [r0], #1	@ zero_extendqisi2
	eors	r3, r3, r4
	movs	r4, #8
.L18:
	tst	r3, #128
	lsl	r3, r3, #1
	uxtb	r3, r3
	add	r4, r4, #-1
	it	ne
	eorne	r3, r3, r2
	ands	r4, r4, #255
	bne	.L18
	b	.L15
	.size	subghz_protocol_blocks_crc7, .-subghz_protocol_blocks_crc7
	.section	.text.subghz_protocol_blocks_crc8,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_crc8
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_crc8, %function
subghz_protocol_blocks_crc8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	add	r1, r1, r0
	mov	r4, r0
	mov	r0, r3
.L22:
	cmp	r4, r1
	bne	.L26
	pop	{r4, r5, pc}
.L26:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	movs	r5, #8
	eors	r0, r0, r3
.L25:
	tst	r0, #128
	lsl	r3, r0, #1
	itte	ne
	uxtbne	r3, r3
	eorne	r0, r3, r2
	uxtbeq	r0, r3
	subs	r3, r5, #1
	ands	r5, r3, #255
	bne	.L25
	b	.L22
	.size	subghz_protocol_blocks_crc8, .-subghz_protocol_blocks_crc8
	.section	.text.subghz_protocol_blocks_crc8le,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_crc8le
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_crc8le, %function
subghz_protocol_blocks_crc8le:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	mov	r0, r3
	movs	r2, #8
	movs	r1, #0
	bl	subghz_protocol_blocks_reverse_key
	movs	r1, #0
	uxtb	r4, r0
	mov	r0, r7
	bl	subghz_protocol_blocks_reverse_key
	add	r6, r6, r5
	uxtb	r2, r0
	mov	r0, r5
.L29:
	cmp	r0, r6
	bne	.L32
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L32:
	ldrb	r3, [r0], #1	@ zero_extendqisi2
	eors	r4, r4, r3
	movs	r3, #8
.L31:
	and	r1, r4, #1
	lsrs	r4, r4, #1
	cbz	r1, .L30
	eors	r4, r4, r2
	uxtb	r4, r4
.L30:
	subs	r3, r3, #1
	ands	r3, r3, #255
	bne	.L31
	b	.L29
	.size	subghz_protocol_blocks_crc8le, .-subghz_protocol_blocks_crc8le
	.section	.text.subghz_protocol_blocks_crc16lsb,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_crc16lsb
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_crc16lsb, %function
subghz_protocol_blocks_crc16lsb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	add	r1, r1, r0
	mov	r4, r0
	mov	r0, r3
.L38:
	cmp	r4, r1
	bne	.L41
	pop	{r4, r5, pc}
.L41:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	movs	r5, #8
	eors	r0, r0, r3
.L40:
	and	r3, r0, #1
	lsrs	r0, r0, #1
	cbz	r3, .L39
	eor	r3, r2, r0
	uxth	r0, r3
.L39:
	subs	r3, r5, #1
	ands	r5, r3, #255
	bne	.L40
	b	.L38
	.size	subghz_protocol_blocks_crc16lsb, .-subghz_protocol_blocks_crc16lsb
	.section	.text.subghz_protocol_blocks_crc16,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_crc16
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_crc16, %function
subghz_protocol_blocks_crc16:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	add	r1, r1, r0
	mov	r4, r0
	mov	r0, r3
.L47:
	cmp	r4, r1
	bne	.L51
	pop	{r4, r5, pc}
.L51:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	movs	r5, #8
	eor	r0, r0, r3, lsl #8
.L50:
	tst	r0, #32768
	lsl	r3, r0, #1
	itte	ne
	uxthne	r3, r3
	eorne	r0, r3, r2
	uxtheq	r0, r3
	subs	r3, r5, #1
	ands	r5, r3, #255
	bne	.L50
	b	.L47
	.size	subghz_protocol_blocks_crc16, .-subghz_protocol_blocks_crc16
	.section	.text.subghz_protocol_blocks_lfsr_digest8,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_lfsr_digest8
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_lfsr_digest8, %function
subghz_protocol_blocks_lfsr_digest8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	add	r1, r1, r0
	mov	r4, r0
	movs	r0, #0
.L54:
	cmp	r4, r1
	bne	.L58
	pop	{r4, r5, r6, r7, pc}
.L58:
	ldrb	r6, [r4], #1	@ zero_extendqisi2
	movs	r5, #7
.L57:
	asr	r7, r6, r5
	lsls	r7, r7, #31
	and	r7, r3, #1
	it	mi
	eormi	r0, r0, r3
	lsrs	r3, r3, #1
	cbz	r7, .L56
	eors	r3, r3, r2
	uxtb	r3, r3
.L56:
	subs	r5, r5, #1
	bcs	.L57
	b	.L54
	.size	subghz_protocol_blocks_lfsr_digest8, .-subghz_protocol_blocks_lfsr_digest8
	.section	.text.subghz_protocol_blocks_lfsr_digest8_reflect,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_lfsr_digest8_reflect
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_lfsr_digest8_reflect, %function
subghz_protocol_blocks_lfsr_digest8_reflect:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	subs	r1, r1, #1
	mov	r5, r0
	movs	r0, #0
.L67:
	cmp	r1, #0
	bge	.L72
	pop	{r4, r5, r6, r7, pc}
.L72:
	ldrb	r6, [r5, r1]	@ zero_extendqisi2
	movs	r4, #0
.L71:
	asr	r7, r6, r4
	lsls	r7, r7, #31
	it	mi
	eormi	r0, r0, r3
	tst	r3, #128
	lsl	r3, r3, #1
	uxtb	r3, r3
	add	r4, r4, #1
	it	ne
	eorne	r3, r3, r2
	cmp	r4, #8
	bne	.L71
	subs	r1, r1, #1
	b	.L67
	.size	subghz_protocol_blocks_lfsr_digest8_reflect, .-subghz_protocol_blocks_lfsr_digest8_reflect
	.section	.text.subghz_protocol_blocks_lfsr_digest16,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_lfsr_digest16
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_lfsr_digest16, %function
subghz_protocol_blocks_lfsr_digest16:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	add	r1, r1, r0
	mov	r4, r0
	movs	r0, #0
.L78:
	cmp	r4, r1
	bne	.L82
	pop	{r4, r5, r6, r7, pc}
.L82:
	ldrb	r6, [r4], #1	@ zero_extendqisi2
	movs	r5, #7
.L81:
	asr	r7, r6, r5
	lsls	r7, r7, #31
	and	r7, r3, #1
	it	mi
	eormi	r0, r0, r3
	lsrs	r3, r3, #1
	cbz	r7, .L80
	eors	r3, r3, r2
	uxth	r3, r3
.L80:
	subs	r5, r5, #1
	bcs	.L81
	b	.L78
	.size	subghz_protocol_blocks_lfsr_digest16, .-subghz_protocol_blocks_lfsr_digest16
	.section	.text.subghz_protocol_blocks_add_bytes,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_add_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_add_bytes, %function
subghz_protocol_blocks_add_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r1, r1, r0
	movs	r3, #0
.L91:
	cmp	r0, r1
	bne	.L92
	uxtb	r0, r3
	bx	lr
.L92:
	ldrb	r2, [r0], #1	@ zero_extendqisi2
	add	r3, r3, r2
	b	.L91
	.size	subghz_protocol_blocks_add_bytes, .-subghz_protocol_blocks_add_bytes
	.section	.text.subghz_protocol_blocks_parity8,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_parity8
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_parity8, %function
subghz_protocol_blocks_parity8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	eor	r0, r0, r0, lsr #4
	movw	r3, #27030
	and	r0, r0, #15
	asr	r0, r3, r0
	and	r0, r0, #1
	bx	lr
	.size	subghz_protocol_blocks_parity8, .-subghz_protocol_blocks_parity8
	.section	.text.subghz_protocol_blocks_parity_bytes,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_parity_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_parity_bytes, %function
subghz_protocol_blocks_parity_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	add	r1, r1, r0
	movs	r4, #0
.L95:
	cmp	r2, r1
	bne	.L96
	mov	r0, r4
	pop	{r4, pc}
.L96:
	ldrb	r0, [r2], #1	@ zero_extendqisi2
	bl	subghz_protocol_blocks_parity8
	eors	r4, r4, r0
	uxtb	r4, r4
	b	.L95
	.size	subghz_protocol_blocks_parity_bytes, .-subghz_protocol_blocks_parity_bytes
	.section	.text.subghz_protocol_blocks_xor_bytes,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_xor_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_xor_bytes, %function
subghz_protocol_blocks_xor_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	add	r1, r1, r0
	movs	r0, #0
.L98:
	cmp	r3, r1
	bne	.L99
	bx	lr
.L99:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	eors	r0, r0, r2
	b	.L98
	.size	subghz_protocol_blocks_xor_bytes, .-subghz_protocol_blocks_xor_bytes
