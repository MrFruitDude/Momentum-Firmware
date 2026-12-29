@ void bit_lib_push_bit(uint8_t* data, size_t data_size, bool bit)
@
@ Shifts the whole array left by one bit, the new bit is the last one. Does 4 bytes at
@ a time from the end, with the bit between two steps in the carry flag. So nothing in
@ the loops may change it: teq without a shift doesn't. Works for any address (ldr/str).
@
@ r0 data     r2 word     r3 position, going down     r12 end of the first 0 to 3 bytes
	.section	.text.bit_lib_push_bit,"ax",%progbits
	.align	3
	.global	bit_lib_push_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_push_bit, %function
bit_lib_push_bit:
	add	r3, r0, r1
	and	r12, r1, #3
	add	r12, r12, r0
	lsrs	r2, r2, #1		@ carry = bit
	teq	r3, r12
	beq	2f
1:	ldr	r2, [r3, #-4]!
	rev	r2, r2
	adcs	r2, r2, r2
	rev	r2, r2
	str	r2, [r3]
	teq	r3, r12
	bne	1b
2:	teq	r3, r0
	beq	4f
3:	ldrb	r2, [r3, #-1]!
	adc	r2, r2, r2
	strb	r2, [r3]
	lsls	r2, r2, #24		@ carry = bit 8
	teq	r3, r0
	bne	3b
4:	bx	lr
	.size	bit_lib_push_bit, .-bit_lib_push_bit
