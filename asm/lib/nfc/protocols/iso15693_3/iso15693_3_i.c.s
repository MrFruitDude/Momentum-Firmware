@ Main firmware build of lib/nfc/protocols/iso15693_3/iso15693_3_i.c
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
	.file	"iso15693_3_i.c"
	.text
	.section	.text.iso15693_3_error_response_parse,"ax",%progbits
	.align	1
	.global	iso15693_3_error_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_error_response_parse, %function
iso15693_3_error_response_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r1
	bl	bit_buffer_get_size_bytes
	cbz	r0, .L6
	mov	r0, r4
	bl	bit_buffer_get_data
	ldrb	r3, [r0]	@ zero_extendqisi2
	mov	r6, r0
	ands	r0, r3, #1
	beq	.L3
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	bhi	.L4
	movs	r3, #12
.L2:
	strb	r3, [r5]
	movs	r0, #1
.L3:
	pop	{r4, r5, r6, pc}
.L6:
	movs	r3, #2
	b	.L2
.L8:
	movs	r3, #14
	b	.L2
.L10:
	movs	r3, #9
	b	.L2
.L4:
	ldrb	r3, [r6, #1]	@ zero_extendqisi2
	add	r2, r3, #96
	uxtb	r2, r2
	cmp	r2, #63
	bls	.L8
	cmp	r3, #3
	beq	.L10
	bhi	.L5
	cmp	r3, #1
	beq	.L10
	cmp	r3, #2
	ite	ne
	movne	r3, #15
	moveq	r3, #7
	b	.L2
.L5:
	subs	r3, r3, #16
	cmp	r3, #4
	ite	hi
	movhi	r3, #15
	movls	r3, #13
	b	.L2
	.size	iso15693_3_error_response_parse, .-iso15693_3_error_response_parse
	.section	.text.iso15693_3_inventory_response_parse,"ax",%progbits
	.align	1
	.global	iso15693_3_inventory_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_inventory_response_parse, %function
iso15693_3_inventory_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	mov	r4, r0
	add	r0, sp, #7
	mov	r5, r1
	strb	r3, [sp, #7]
	bl	iso15693_3_error_response_parse
	cbnz	r0, .L16
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	cmp	r0, #10
	beq	.L15
	movs	r3, #12
	strb	r3, [sp, #7]
.L16:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L15:
	mov	r0, r5
	bl	bit_buffer_get_data
	subs	r3, r4, #1
	add	r2, r0, #10
	adds	r0, r0, #2
.L17:
	ldrb	r1, [r2, #-1]!	@ zero_extendqisi2
	strb	r1, [r3, #1]!
	cmp	r2, r0
	bne	.L17
	b	.L16
	.size	iso15693_3_inventory_response_parse, .-iso15693_3_inventory_response_parse
	.section	.text.iso15693_3_system_info_response_parse,"ax",%progbits
	.align	1
	.global	iso15693_3_system_info_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_system_info_response_parse, %function
iso15693_3_system_info_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	movs	r3, #0
	mov	r4, r0
	add	r0, sp, #7
	mov	r7, r1
	strb	r3, [sp, #7]
	bl	iso15693_3_error_response_parse
	cbnz	r0, .L21
	mov	r0, r7
	bl	bit_buffer_get_size_bytes
	cmp	r0, #9
	bhi	.L22
.L23:
	movs	r3, #12
	strb	r3, [sp, #7]
.L21:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L22:
	mov	r0, r7
	bl	bit_buffer_get_data
	ldrb	r6, [r0, #1]	@ zero_extendqisi2
	mov	r5, r0
	lsr	r8, r6, #1
	mov	r0, r7
	bl	bit_buffer_get_size_bytes
	and	r3, r6, #1
	and	r2, r8, #1
	add	r3, r3, r2
	and	r8, r8, #2
	add	r3, r3, r8
	ubfx	r6, r6, #3, #1
	subs	r0, r0, #10
	add	r3, r3, r6
	cmp	r0, r3
	bne	.L23
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
	strb	r2, [r4]
	lsls	r6, r2, #31
	ittte	mi
	ldrbmi	r1, [r5, #10]	@ zero_extendqisi2
	strbmi	r1, [r4, #1]
	addmi	r3, r5, #11
	addpl	r3, r5, #10
	lsls	r0, r2, #30
	itt	mi
	ldrbmi	r1, [r3], #1	@ zero_extendqisi2
	strbmi	r1, [r4, #2]
	lsls	r1, r2, #29
	bpl	.L27
	mov	r1, r3
	ldrb	r0, [r1], #2	@ zero_extendqisi2
	adds	r0, r0, #1
	strh	r0, [r4, #4]	@ movhi
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	and	r3, r3, #31
	adds	r3, r3, #1
	strb	r3, [r4, #6]
	mov	r3, r1
.L27:
	lsls	r2, r2, #28
	itt	mi
	ldrbmi	r3, [r3]	@ zero_extendqisi2
	strbmi	r3, [r4, #3]
	b	.L21
	.size	iso15693_3_system_info_response_parse, .-iso15693_3_system_info_response_parse
	.section	.text.iso15693_3_read_block_response_parse,"ax",%progbits
	.align	1
	.global	iso15693_3_read_block_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_read_block_response_parse, %function
iso15693_3_read_block_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #0
	mov	r6, r0
	mov	r5, r1
	add	r0, sp, #7
	mov	r1, r2
	mov	r4, r2
	strb	r3, [sp, #7]
	bl	iso15693_3_error_response_parse
	cbnz	r0, .L39
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	bls	.L40
	subs	r3, r0, #1
	cmp	r5, r3
	beq	.L41
.L40:
	movs	r3, #12
	strb	r3, [sp, #7]
.L39:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L41:
	mov	r0, r4
	bl	bit_buffer_get_data
	mov	r2, r5
	adds	r1, r0, #1
	mov	r0, r6
	bl	memcpy
	b	.L39
	.size	iso15693_3_read_block_response_parse, .-iso15693_3_read_block_response_parse
	.section	.text.iso15693_3_write_block_response_parse,"ax",%progbits
	.align	1
	.global	iso15693_3_write_block_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_write_block_response_parse, %function
iso15693_3_write_block_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r3, #0
	mov	r4, r0
	mov	r1, r0
	add	r0, sp, #7
	strb	r3, [sp, #7]
	bl	iso15693_3_error_response_parse
	cbnz	r0, .L44
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	itt	ne
	movne	r3, #12
	strbne	r3, [sp, #7]
.L44:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	iso15693_3_write_block_response_parse, .-iso15693_3_write_block_response_parse
	.section	.text.iso15693_3_get_block_security_response_parse,"ax",%progbits
	.align	1
	.global	iso15693_3_get_block_security_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_get_block_security_response_parse, %function
iso15693_3_get_block_security_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #0
	mov	r6, r0
	mov	r5, r1
	add	r0, sp, #7
	mov	r1, r2
	mov	r4, r2
	strb	r3, [sp, #7]
	bl	iso15693_3_error_response_parse
	cbnz	r0, .L50
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	bls	.L51
	subs	r3, r0, #1
	cmp	r5, r3
	beq	.L52
.L51:
	movs	r3, #12
	strb	r3, [sp, #7]
.L50:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L52:
	mov	r0, r4
	bl	bit_buffer_get_data
	mov	r2, r5
	adds	r1, r0, #1
	mov	r0, r6
	bl	memcpy
	b	.L50
	.size	iso15693_3_get_block_security_response_parse, .-iso15693_3_get_block_security_response_parse
	.section	.text.iso15693_3_append_uid,"ax",%progbits
	.align	1
	.global	iso15693_3_append_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_append_uid, %function
iso15693_3_append_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	add	r5, r0, #8
.L54:
	ldrb	r1, [r5, #-1]!	@ zero_extendqisi2
	mov	r0, r6
	bl	bit_buffer_append_byte
	cmp	r5, r4
	bne	.L54
	pop	{r4, r5, r6, pc}
	.size	iso15693_3_append_uid, .-iso15693_3_append_uid
	.section	.text.iso15693_3_append_block,"ax",%progbits
	.align	1
	.global	iso15693_3_append_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_append_block, %function
iso15693_3_append_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #14]	@ zero_extendqisi2
	mov	r4, r0
	muls	r1, r3, r1
	ldr	r0, [r0, #20]
	mov	r5, r2
	bl	simple_array_cget
	ldrb	r2, [r4, #14]	@ zero_extendqisi2
	mov	r1, r0
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	bit_buffer_append_bytes
	.size	iso15693_3_append_block, .-iso15693_3_append_block
	.section	.text.iso15693_3_set_block_locked,"ax",%progbits
	.align	1
	.global	iso15693_3_set_block_locked
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_set_block_locked, %function
iso15693_3_set_block_locked:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r0, #24]
	mov	r4, r2
	bl	simple_array_get
	strb	r4, [r0]
	pop	{r4, pc}
	.size	iso15693_3_set_block_locked, .-iso15693_3_set_block_locked
	.section	.text.iso15693_3_set_block_data,"ax",%progbits
	.align	1
	.global	iso15693_3_set_block_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_set_block_data, %function
iso15693_3_set_block_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r3
	ldrb	r3, [r0, #14]	@ zero_extendqisi2
	ldr	r0, [r0, #20]
	mov	r4, r2
	muls	r1, r3, r1
	bl	simple_array_get
	mov	r2, r5
	mov	r1, r4
	pop	{r3, r4, r5, lr}
	b	memcpy
	.size	iso15693_3_set_block_data, .-iso15693_3_set_block_data
	.section	.text.iso15693_3_append_block_security,"ax",%progbits
	.align	1
	.global	iso15693_3_append_block_security
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_append_block_security, %function
iso15693_3_append_block_security:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r0, #24]
	mov	r4, r2
	bl	simple_array_cget
	ldrb	r1, [r0]	@ zero_extendqisi2
	mov	r0, r4
	pop	{r4, lr}
	b	bit_buffer_append_byte
	.size	iso15693_3_append_block_security, .-iso15693_3_append_block_security
	.section	.text.iso15693_3_is_equal_uid,"ax",%progbits
	.align	1
	.global	iso15693_3_is_equal_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_is_equal_uid, %function
iso15693_3_is_equal_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	subs	r0, r0, #1
	add	r3, r1, #8
.L62:
	ldrb	r4, [r0, #1]!	@ zero_extendqisi2
	ldrb	r2, [r3, #-1]!	@ zero_extendqisi2
	cmp	r4, r2
	bne	.L63
	cmp	r3, r1
	bne	.L62
	movs	r0, #1
.L61:
	pop	{r4, pc}
.L63:
	movs	r0, #0
	b	.L61
	.size	iso15693_3_is_equal_uid, .-iso15693_3_is_equal_uid
