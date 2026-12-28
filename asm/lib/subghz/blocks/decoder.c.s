@ Main firmware build of lib/subghz/blocks/decoder.c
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
	.file	"decoder.c"
	.text
	.section	.text.subghz_protocol_blocks_add_bit,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_add_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_add_bit, %function
subghz_protocol_blocks_add_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrd	r3, r2, [r0, #8]
	adds	r3, r3, r3
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r0, #8]
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_blocks_add_bit, .-subghz_protocol_blocks_add_bit
	.section	.text.subghz_protocol_blocks_add_to_128_bit,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_add_to_128_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_add_to_128_bit, %function
subghz_protocol_blocks_add_to_128_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #64
	push	{r4, r5, lr}
	strb	r3, [r0, #16]
	bls	.L3
	ldrd	r3, r4, [r2]
	ldr	r5, [r0, #12]
	adds	r3, r3, r3
	adcs	r4, r4, r4
	orr	r3, r3, r5, lsr #31
	strd	r3, r4, [r2]
.L3:
	ldrd	r3, r2, [r0, #8]
	adds	r3, r3, r3
	adcs	r2, r2, r2
	orrs	r1, r1, r3
	strd	r1, r2, [r0, #8]
	pop	{r4, r5, pc}
	.size	subghz_protocol_blocks_add_to_128_bit, .-subghz_protocol_blocks_add_to_128_bit
	.section	.text.subghz_protocol_blocks_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_get_hash_data, %function
subghz_protocol_blocks_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r1, r1, #7
	adds	r2, r0, #7
	adds	r3, r0, r1
	movs	r0, #0
.L5:
	cmp	r2, r3
	bne	.L6
	bx	lr
.L6:
	ldrb	r1, [r2, #1]!	@ zero_extendqisi2
	eors	r0, r0, r1
	b	.L5
	.size	subghz_protocol_blocks_get_hash_data, .-subghz_protocol_blocks_get_hash_data
	.section	.text.subghz_protocol_blocks_get_hash_data_long,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_get_hash_data_long
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_get_hash_data_long, %function
subghz_protocol_blocks_get_hash_data_long:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	str	r3, [sp, #4]
	adds	r0, r0, #7
.L8:
	cmp	r3, r1
	bne	.L9
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L9:
	and	r2, r3, #3
	adds	r2, r2, #8
	add	r2, sp, r2
	ldrb	r5, [r0, #1]!	@ zero_extendqisi2
	ldrb	r4, [r2, #-4]	@ zero_extendqisi2
	eors	r4, r4, r5
	strb	r4, [r2, #-4]
	adds	r3, r3, #1
	b	.L8
	.size	subghz_protocol_blocks_get_hash_data_long, .-subghz_protocol_blocks_get_hash_data_long
