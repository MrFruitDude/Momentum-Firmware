@ uint8_t bit_lib_get_bits(const uint8_t* data, size_t position, uint8_t length)
@
@ Reads the second byte only when the position is inside of a byte, like the C
@ version. A length of 0 or above 8 gives 0 there, and here too: shifts by a
@ register use its low 8 bits, and 32 or more clears everything.
	.section	.text.bit_lib_get_bits,"ax",%progbits
	.align	2
	.global	bit_lib_get_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_get_bits, %function

bit_lib_get_bits:
	add	r3, r0, r1, lsr #3
	ldrb	r0, [r3]
	rsb	r2, r2, #8
	ands	r1, r1, #7
	beq	1f
	ldrb	r3, [r3, #1]
	orr	r0, r3, r0, lsl #8
	lsls	r0, r0, r1
	ubfx	r0, r0, #8, #8
1:	lsrs	r0, r0, r2
	bx	lr
	.size	bit_lib_get_bits, .-bit_lib_get_bits
