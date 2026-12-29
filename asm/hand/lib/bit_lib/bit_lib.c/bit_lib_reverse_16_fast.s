@ uint16_t bit_lib_reverse_16_fast(uint16_t data)
@
@ The low half ends up reversed in the top half.
	.section	.text.bit_lib_reverse_16_fast,"ax",%progbits
	.align	2
	.global	bit_lib_reverse_16_fast
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_reverse_16_fast, %function

bit_lib_reverse_16_fast:
	rbit	r0, r0
	lsrs	r0, r0, #16
	bx	lr
	.size	bit_lib_reverse_16_fast, .-bit_lib_reverse_16_fast
