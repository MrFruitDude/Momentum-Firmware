@ uint8_t bit_lib_reverse_8_fast(uint8_t byte)
@
@ The low byte ends up reversed in the top byte.
	.section	.text.bit_lib_reverse_8_fast,"ax",%progbits
	.align	2
	.global	bit_lib_reverse_8_fast
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_reverse_8_fast, %function

bit_lib_reverse_8_fast:
	rbit	r0, r0
	lsrs	r0, r0, #24
	bx	lr
	.size	bit_lib_reverse_8_fast, .-bit_lib_reverse_8_fast
