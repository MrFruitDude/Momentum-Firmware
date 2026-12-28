@ Main firmware build of lib/nfc/protocols/mf_classic/mf_classic_listener.c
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
	.file	"mf_classic_listener.c"
	.text
	.section	.text.mf_classic_listener_set_callback,"ax",%progbits
	.align	1
	.global	mf_classic_listener_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_set_callback, %function
mf_classic_listener_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #108]
	bx	lr
	.size	mf_classic_listener_set_callback, .-mf_classic_listener_set_callback
	.section	.text.mf_classic_listener_get_data,"ax",%progbits
	.align	1
	.global	mf_classic_listener_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_get_data, %function
mf_classic_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	mf_classic_listener_get_data, .-mf_classic_listener_get_data
	.section	.text.mf_classic_listener_halt_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_halt_handler, %function
mf_classic_listener_halt_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r1
	movs	r1, #1
	bl	bit_buffer_get_byte
	cmp	r0, #0
	ite	eq
	moveq	r0, #4
	movne	r0, #2
	pop	{r3, pc}
	.size	mf_classic_listener_halt_handler, .-mf_classic_listener_halt_handler
	.section	.text.mf_classic_listener_value_transfer_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_value_transfer_handler, %function
mf_classic_listener_value_transfer_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r6, #0
	strb	r6, [r0, #116]
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	beq	.L7
.L9:
	movs	r0, #2
.L8:
	pop	{r4, r5, r6, pc}
.L7:
	mov	r1, r6
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r0, #176
	bne	.L9
	movs	r1, #1
	mov	r0, r5
	bl	bit_buffer_get_byte
	ldrb	r2, [r4, #35]	@ zero_extendqisi2
	mov	r5, r0
	mov	r1, r0
	movs	r3, #3
	ldr	r0, [r4, #8]
	bl	mf_classic_is_allowed_access
	cmp	r0, #0
	beq	.L9
	movs	r2, #56
	movs	r3, #16
	smlabb	r3, r3, r5, r2
	ldr	r2, [r4, #8]
	ldr	r0, [r4, #56]
	add	r2, r2, r3
	mov	r1, r5
	bl	mf_classic_value_to_block
	str	r6, [r4, #56]
	strb	r6, [r4, #60]
	movs	r0, #1
	b	.L8
	.size	mf_classic_listener_value_transfer_handler, .-mf_classic_listener_value_transfer_handler
	.section	.text.mf_classic_listener_write_block_first_part_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_write_block_first_part_handler, %function
mf_classic_listener_write_block_first_part_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r1
	ldrb	r5, [r4, #4]	@ zero_extendqisi2
	cmp	r5, #1
	beq	.L14
.L16:
	movs	r5, #2
.L15:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L14:
	mov	r1, r5
	bl	bit_buffer_get_byte
	ldr	r3, [r4, #128]
	cmp	r0, r3
	mov	r6, r0
	bcs	.L16
	cmp	r0, #0
	beq	.L16
	bl	mf_classic_get_sector_by_block
	mov	r7, r0
	ldrb	r0, [r4, #28]	@ zero_extendqisi2
	bl	mf_classic_get_sector_by_block
	cmp	r7, r0
	bne	.L16
	ldr	r3, [r4, #124]
	strb	r6, [r4, #52]
	adds	r3, r3, #1
	strb	r5, [r4, #116]
	str	r3, [r4, #124]
	b	.L15
	.size	mf_classic_listener_write_block_first_part_handler, .-mf_classic_listener_write_block_first_part_handler
	.section	.text.mf_classic_listener_value_cmd_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_value_cmd_handler, %function
mf_classic_listener_value_cmd_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldrb	r5, [r0, #4]	@ zero_extendqisi2
	cmp	r5, #1
	mov	r4, r0
	mov	r7, r1
	beq	.L21
.L23:
	movs	r5, #2
.L22:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L21:
	mov	r1, r5
	mov	r0, r7
	bl	bit_buffer_get_byte
	ldr	r3, [r4, #128]
	cmp	r0, r3
	mov	r6, r0
	bcs	.L23
	bl	mf_classic_get_sector_by_block
	mov	r8, r0
	ldrb	r0, [r4, #28]	@ zero_extendqisi2
	bl	mf_classic_get_sector_by_block
	cmp	r8, r0
	bne	.L23
	movs	r1, #0
	mov	r0, r7
	bl	bit_buffer_get_byte
	cmp	r0, #192
	beq	.L25
	cmp	r0, #193
	beq	.L26
	cmp	r0, #194
	bne	.L23
	movs	r2, #2
.L33:
	movs	r3, #3
.L24:
	strb	r2, [r4, #61]
	ldr	r0, [r4, #8]
	ldrb	r2, [r4, #35]	@ zero_extendqisi2
	mov	r1, r6
	bl	mf_classic_is_allowed_access
	cmp	r0, #0
	beq	.L23
	movs	r2, #56
	ldr	r0, [r4, #8]
	movs	r3, #16
	smlabb	r3, r3, r6, r2
	add	r1, r4, #56
	movs	r2, #0
	add	r0, r0, r3
	bl	mf_classic_block_to_value
	cmp	r0, #0
	beq	.L23
	movs	r3, #1
	strb	r3, [r4, #60]
	strb	r3, [r4, #116]
	ldr	r3, [r4, #124]
	adds	r3, r3, #1
	str	r3, [r4, #124]
	b	.L22
.L25:
	mov	r2, r5
	b	.L33
.L26:
	movs	r2, #0
	movs	r3, #2
	b	.L24
	.size	mf_classic_listener_value_cmd_handler, .-mf_classic_listener_value_cmd_handler
	.section	.text.mf_classic_listener_value_dec_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_value_dec_handler, %function
mf_classic_listener_value_dec_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	mf_classic_listener_value_cmd_handler
	.size	mf_classic_listener_value_dec_handler, .-mf_classic_listener_value_dec_handler
	.section	.text.mf_classic_listener_write_block_second_part_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_write_block_second_part_handler, %function
mf_classic_listener_write_block_second_part_handler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r3, #0
	strb	r3, [r0, #116]
	sub	sp, sp, #20
	mov	r4, r0
	mov	r0, r1
	mov	r7, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #16
	mov	r10, r0
	bne	.L36
	ldrb	r6, [r4, #52]	@ zero_extendqisi2
	ldr	r2, [r4, #8]
	ldrb	r8, [r4, #35]	@ zero_extendqisi2
	add	r2, r2, r6, lsl #4
	adds	r2, r2, #56
	ldm	r2, {r0, r1, r2, r3}
	mov	r5, sp
	stm	r5, {r0, r1, r2, r3}
	mov	r0, r6
	bl	mf_classic_is_sector_trailer
	lsl	r9, r6, #4
	mov	fp, r0
	cmp	r0, #0
	beq	.L37
	ldr	r0, [r4, #8]
	movs	r3, #5
	mov	r2, r8
	mov	r1, r6
	bl	mf_classic_is_allowed_access
	cbz	r0, .L38
.L41:
	ldr	r0, [r4, #8]
	movs	r3, #5
	mov	r2, r8
	mov	r1, r6
	bl	mf_classic_is_allowed_access
	cbz	r0, .L40
	movs	r3, #6
	movs	r2, #0
	mov	r1, r5
	mov	r0, r7
	bl	bit_buffer_write_bytes_mid
.L40:
	ldr	r0, [r4, #8]
	movs	r3, #7
	mov	r2, r8
	mov	r1, r6
	bl	mf_classic_is_allowed_access
	cbz	r0, .L42
	movs	r2, #10
	movs	r3, #6
	add	r1, sp, r2
	mov	r0, r7
	bl	bit_buffer_write_bytes_mid
.L42:
	ldr	r0, [r4, #8]
	movs	r3, #9
	mov	r2, r8
	mov	r1, r6
	bl	mf_classic_is_allowed_access
	cbz	r0, .L43
	movs	r2, #6
	movs	r3, #4
	add	r1, sp, r2
.L54:
	mov	r0, r7
	bl	bit_buffer_write_bytes_mid
.L43:
	ldm	r5, {r0, r1, r2, r3}
	ldr	r4, [r4, #8]
	add	r4, r4, r9
	adds	r4, r4, #56
	stm	r4, {r0, r1, r2, r3}
	movs	r0, #1
.L44:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L38:
	ldr	r0, [r4, #8]
	movs	r3, #7
	mov	r2, r8
	mov	r1, r6
	bl	mf_classic_is_allowed_access
	cmp	r0, #0
	bne	.L41
	ldr	r0, [r4, #8]
	movs	r3, #9
	mov	r2, r8
	mov	r1, r6
	bl	mf_classic_is_allowed_access
	cmp	r0, #0
	bne	.L41
.L36:
	movs	r0, #2
	b	.L44
.L37:
	ldr	r0, [r4, #8]
	movs	r3, #1
	mov	r2, r8
	mov	r1, r6
	bl	mf_classic_is_allowed_access
	cmp	r0, #0
	beq	.L36
	mov	r3, r10
	mov	r2, fp
	mov	r1, r5
	b	.L54
	.size	mf_classic_listener_write_block_second_part_handler, .-mf_classic_listener_write_block_second_part_handler
	.section	.text.mf_classic_listener_read_block_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_read_block_handler, %function
mf_classic_listener_read_block_handler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	ldrb	r1, [r4, #4]	@ zero_extendqisi2
	cmp	r1, #1
	bne	.L56
	bl	bit_buffer_get_byte
	mov	r5, r0
	bl	mf_classic_get_sector_by_block
	mov	r6, r0
	ldrb	r0, [r4, #28]	@ zero_extendqisi2
	bl	mf_classic_get_sector_by_block
	cmp	r6, r0
	bne	.L56
	ldr	r3, [r4, #8]
	add	r3, r3, r5, lsl #4
	adds	r3, r3, #56
	ldm	r3, {r0, r1, r2, r3}
	mov	r6, sp
	stm	r6, {r0, r1, r2, r3}
	mov	r0, r5
	bl	mf_classic_is_sector_trailer
	ldrb	r2, [r4, #35]	@ zero_extendqisi2
	mov	r3, r0
	cbz	r0, .L57
	ldr	r0, [r4, #8]
	movs	r3, #4
	mov	r1, r5
	bl	mf_classic_is_allowed_access
	cbnz	r0, .L58
	str	r0, [sp]
	strh	r0, [r6, #4]	@ movhi
.L58:
	ldrb	r2, [r4, #35]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	movs	r3, #6
	mov	r1, r5
	bl	mf_classic_is_allowed_access
	cbnz	r0, .L59
	str	r0, [sp, #10]	@ unaligned
	strh	r0, [sp, #14]	@ movhi
.L59:
	ldrb	r2, [r4, #35]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	movs	r3, #8
	mov	r1, r5
	bl	mf_classic_is_allowed_access
	cbnz	r0, .L61
	str	r0, [sp, #6]	@ unaligned
.L61:
	movs	r2, #16
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #12]
	movs	r0, #0
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #12]
	ldr	r0, [r4, #24]
	movs	r1, #0
	bl	crypto1_encrypt
	ldr	r1, [r4, #16]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_tx_with_custom_parity
	movs	r0, #0
.L63:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L57:
	ldr	r0, [r4, #8]
	mov	r1, r5
	bl	mf_classic_is_allowed_access
	cmp	r0, #0
	bne	.L61
.L56:
	movs	r0, #2
	b	.L63
	.size	mf_classic_listener_read_block_handler, .-mf_classic_listener_read_block_handler
	.section	.rodata.mf_classic_listener_auth_second_part_handler.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Wrong reader key: %08lX != %08lX\000"
.LC1:
	.ascii	"MfClassicListener\000"
	.section	.text.mf_classic_listener_auth_second_part_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_auth_second_part_handler, %function
mf_classic_listener_auth_second_part_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	movs	r6, #0
	strb	r6, [r0, #116]
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #8
	bne	.L65
	add	r8, r4, #40
	movs	r3, #4
	mov	r2, r6
	mov	r1, r8
	mov	r0, r5
	bl	bit_buffer_write_bytes_mid
	add	r7, r4, #44
	movs	r3, #4
	mov	r2, r3
	mov	r1, r7
	mov	r0, r5
	bl	bit_buffer_write_bytes_mid
	ldr	r9, [r4, #108]
	cmp	r9, #0
	beq	.L66
	strb	r6, [r4, #76]
	add	r6, r4, #28
	ldmia	r6!, {r0, r1, r2, r3}
	add	r5, r4, #84
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1}
	add	r2, r4, #64
	stm	r5, {r0, r1}
	ldr	r3, [r4, #112]
	ldm	r2, {r0, r1, r2}
	blx	r9
.L66:
	movs	r1, #4
	mov	r0, r8
	bl	bit_lib_bytes_to_num_be
	movs	r1, #4
	mov	r5, r0
	mov	r0, r7
	bl	bit_lib_bytes_to_num_be
	movs	r2, #1
	mov	r1, r5
	mov	r6, r0
	ldr	r0, [r4, #24]
	bl	crypto1_word
	movs	r1, #4
	add	r0, r4, #36
	bl	bit_lib_bytes_to_num_be
	movs	r2, #0
	mov	r1, r2
	mov	r5, r0
	ldr	r0, [r4, #24]
	bl	crypto1_word
	movs	r1, #64
	eors	r6, r6, r0
	mov	r0, r5
	bl	crypto1_prng_successor
	cmp	r0, r6
	beq	.L67
	movs	r1, #64
	mov	r0, r5
	bl	crypto1_prng_successor
	ldr	r2, .L76
	str	r0, [sp]
	ldr	r1, .L76+4
	mov	r3, r6
	movs	r0, #6
	bl	furi_log_print_format
.L65:
	movs	r0, #4
.L68:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L67:
	movs	r1, #96
	mov	r0, r5
	add	r5, r4, #48
	bl	crypto1_prng_successor
	mov	r3, r5
	movs	r2, #4
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	ldr	r0, [r4, #12]
	movs	r2, #4
	mov	r1, r5
	bl	bit_buffer_copy_bytes
	ldrd	r2, r3, [r4, #12]
	ldr	r0, [r4, #24]
	movs	r1, #0
	bl	crypto1_encrypt
	ldr	r1, [r4, #16]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_tx_with_custom_parity
	ldr	r7, [r4, #108]
	movw	r3, #257
	strh	r3, [r4, #4]	@ movhi
	cbz	r7, .L69
	movs	r3, #1
	strb	r3, [r4, #76]
	add	r6, r4, #28
	ldmia	r6!, {r0, r1, r2, r3}
	add	r5, r4, #84
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1}
	ldr	r3, [r4, #112]
	adds	r4, r4, #64
	stm	r5, {r0, r1}
	ldm	r4, {r0, r1, r2}
	blx	r7
.L69:
	movs	r0, #0
	b	.L68
.L77:
	.align	2
.L76:
	.word	.LC0
	.word	.LC1
	.size	mf_classic_listener_auth_second_part_handler, .-mf_classic_listener_auth_second_part_handler
	.section	.text.mf_classic_listener_send_short_frame,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_send_short_frame, %function
mf_classic_listener_send_short_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, [r0, #12]
	mov	r4, r0
	mov	r6, r1
	mov	r0, r5
	movs	r1, #4
	bl	bit_buffer_set_size
	ldr	r0, [r4, #12]
	mov	r2, r6
	movs	r1, #0
	bl	bit_buffer_set_byte
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L79
	ldrd	r2, r3, [r4, #12]
	ldr	r0, [r4, #24]
	movs	r1, #0
	bl	crypto1_encrypt
	ldr	r5, [r4, #16]
.L79:
	ldr	r0, [r4]
	mov	r1, r5
	pop	{r4, r5, r6, lr}
	b	iso14443_3a_listener_tx_with_custom_parity
	.size	mf_classic_listener_send_short_frame, .-mf_classic_listener_send_short_frame
	.section	.text.mf_classic_listener_reset_state,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_reset_state, %function
mf_classic_listener_reset_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #24]
	bl	crypto1_reset
	movs	r2, #24
	movs	r1, #0
	add	r0, r4, #28
	bl	memset
	movs	r3, #0
	strh	r3, [r4, #4]	@ movhi
	strb	r3, [r4, #116]
	str	r3, [r4, #124]
	strb	r3, [r4, #52]
	str	r3, [r4, #56]
	mov	r3, #768
	strh	r3, [r4, #60]	@ movhi
	pop	{r4, pc}
	.size	mf_classic_listener_reset_state, .-mf_classic_listener_reset_state
	.section	.text.mf_classic_listener_run,"ax",%progbits
	.align	1
	.global	mf_classic_listener_run
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_run, %function
mf_classic_listener_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cbnz	r3, .L82
.L105:
	mov	r0, r4
	bl	mf_classic_listener_reset_state
	movs	r0, #3
.L96:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L82:
	subs	r1, r3, #2
	cmp	r1, #1
	bhi	.L84
	ldr	r3, [r2, #4]
	ldr	r6, [r3]
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L85
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L85
	mov	r1, r6
	ldr	r0, [r4, #24]
	ldr	r2, [r4, #20]
	bl	crypto1_decrypt
	ldr	r6, [r4, #20]
	movs	r0, #0
	mov	r1, r6
	bl	iso14443_crc_check
	cbz	r0, .L85
	mov	r0, r6
	bl	iso14443_crc_trim
.L85:
	ldrb	r5, [r4, #116]	@ zero_extendqisi2
	ldr	r8, .L106
	cbz	r5, .L88
	ldr	r3, [r4, #120]
	ldr	r2, [r4, #124]
	add	r3, r8, r3, lsl #4
	ldr	r3, [r3, #12]
	ldr	r3, [r3, r2, lsl #2]
.L104:
	mov	r1, r6
	mov	r0, r4
	blx	r3
	cmp	r0, #1
	bne	.L93
	movs	r1, #10
	mov	r0, r4
	bl	mf_classic_listener_send_short_frame
.L94:
	movs	r0, #0
	b	.L96
.L88:
	mov	r7, r8
.L91:
	mov	r0, r6
	bl	bit_buffer_get_size
	ldr	r3, [r7, #4]
	cmp	r0, r3
	bne	.L90
	movs	r1, #0
	mov	r0, r6
	bl	bit_buffer_get_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	cmp	r3, r0
	bne	.L90
	str	r5, [r4, #120]
	add	r5, r8, r5, lsl #4
	movs	r3, #0
	str	r3, [r4, #124]
	ldr	r3, [r5, #12]
	ldr	r3, [r3]
	b	.L104
.L90:
	adds	r5, r5, #1
	cmp	r5, #9
	add	r7, r7, #16
	bne	.L91
.L92:
	ldrb	r1, [r4, #60]	@ zero_extendqisi2
	eor	r1, r1, #1
	lsls	r1, r1, #2
	and	r1, r1, #252
	mov	r0, r4
	bl	mf_classic_listener_send_short_frame
	b	.L105
.L93:
	cmp	r0, #2
	beq	.L92
	cmp	r0, #3
	beq	.L99
	cmp	r0, #4
	bne	.L94
	b	.L105
.L84:
	cmp	r3, #1
	bne	.L94
	mov	r0, r4
	bl	mf_classic_listener_reset_state
	b	.L94
.L99:
	movs	r0, #1
	b	.L96
.L107:
	.align	2
.L106:
	.word	mf_classic_listener_cmd_handlers
	.size	mf_classic_listener_run, .-mf_classic_listener_run
	.section	.text.mf_classic_listener_alloc,"ax",%progbits
	.align	1
	.global	mf_classic_listener_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_alloc, %function
mf_classic_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #132
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	str	r6, [r0]
	str	r5, [r0, #8]
	ldrb	r0, [r5, #4]	@ zero_extendqisi2
	bl	mf_classic_get_total_block_num
	str	r0, [r4, #128]
	bl	crypto1_alloc
	str	r0, [r4, #24]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #12]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #16]
	movs	r0, #64
	bl	bit_buffer_alloc
	add	r3, r4, #84
	str	r3, [r4, #80]
	movs	r3, #7
	strb	r3, [r4, #64]
	add	r3, r4, #76
	str	r0, [r4, #20]
	strd	r4, r3, [r4, #68]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	mf_classic_listener_alloc, .-mf_classic_listener_alloc
	.section	.text.mf_classic_listener_free,"ax",%progbits
	.align	1
	.global	mf_classic_listener_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_free, %function
mf_classic_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #24]
	bl	crypto1_free
	ldr	r0, [r4, #20]
	bl	bit_buffer_free
	ldr	r0, [r4, #16]
	bl	bit_buffer_free
	ldr	r0, [r4, #12]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_classic_listener_free, .-mf_classic_listener_free
	.section	.text.mf_classic_listener_value_data_receive_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_value_data_receive_handler, %function
mf_classic_listener_value_data_receive_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #4
	mov	r3, r0
	bne	.L115
	movs	r2, #0
	add	r1, sp, #4
	mov	r0, r5
	bl	bit_buffer_write_bytes_mid
	ldr	r3, [sp, #4]
	cmp	r3, #0
	itt	lt
	rsblt	r3, r3, #0
	strlt	r3, [sp, #4]
	ldrb	r3, [r4, #61]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L113
	ldr	r3, [sp, #4]
	rsbs	r3, r3, #0
.L116:
	str	r3, [sp, #4]
.L114:
	ldr	r3, [r4, #56]
	ldr	r2, [sp, #4]
	add	r3, r3, r2
	str	r3, [r4, #56]
	movs	r3, #1
	strb	r3, [r4, #60]
	strb	r3, [r4, #116]
	ldr	r3, [r4, #124]
	adds	r3, r3, #1
	str	r3, [r4, #124]
	movs	r0, #3
.L111:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L113:
	cmp	r3, #2
	bne	.L114
	movs	r3, #0
	b	.L116
.L115:
	movs	r0, #2
	b	.L111
	.size	mf_classic_listener_value_data_receive_handler, .-mf_classic_listener_value_data_receive_handler
	.section	.text.mf_classic_listener_auth_first_part_handler.part.0.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_auth_first_part_handler.part.0.constprop.0, %function
mf_classic_listener_auth_first_part_handler.part.0.constprop.0:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r0, r2
	mov	r7, r1
	mov	r5, r2
	bl	mf_classic_get_sector_by_block
	mov	r1, r0
	ldr	r0, [r4, #8]
	bl	mf_classic_get_sector_trailer_by_sector
	cbz	r7, .L119
	adds	r0, r0, #10
.L119:
	movs	r1, #6
	bl	bit_lib_bytes_to_num_be
	ldr	r3, [r4, #8]
	mov	r9, r0
	ldr	r0, [r3]
	mov	r8, r1
	bl	iso14443_3a_get_cuid
	strb	r5, [r4, #28]
	add	r5, r4, #36
	mov	r6, r0
	strb	r7, [r4, #35]
	movs	r1, #4
	mov	r0, r5
	bl	furi_hal_random_fill_buf
	movs	r1, #4
	mov	r0, r5
	bl	bit_lib_bytes_to_num_be
	mov	r2, r9
	mov	r7, r0
	mov	r3, r8
	ldr	r0, [r4, #24]
	bl	crypto1_init
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	eor	r0, r6, r7
	cbnz	r2, .L120
	mov	r1, r0
	ldr	r0, [r4, #24]
	bl	crypto1_word
	ldr	r0, [r4, #16]
	mov	r1, r5
	movs	r2, #4
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #16]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_tx
.L121:
	movs	r3, #1
	strb	r3, [r4, #116]
	ldr	r3, [r4, #124]
	movs	r0, #0
	adds	r3, r3, #1
	str	r3, [r4, #124]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L120:
	add	r3, sp, #4
	movs	r1, #0
	movs	r2, #4
	str	r1, [sp, #4]
	bl	bit_lib_num_to_bytes_be
	ldr	r0, [r4, #12]
	mov	r1, r5
	movs	r2, #4
	bl	bit_buffer_copy_bytes
	ldr	r0, [r4, #24]
	add	r1, sp, #4
	ldrd	r2, r3, [r4, #12]
	bl	crypto1_encrypt
	ldr	r1, [r4, #16]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_tx_with_custom_parity
	b	.L121
	.size	mf_classic_listener_auth_first_part_handler.part.0.constprop.0, .-mf_classic_listener_auth_first_part_handler.part.0.constprop.0
	.section	.text.mf_classic_listener_auth_key_b_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_auth_key_b_handler, %function
mf_classic_listener_auth_key_b_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	movs	r1, #1
	bl	bit_buffer_get_byte
	movs	r3, #0
	strb	r3, [r4, #4]
	ldr	r3, [r4, #128]
	cmp	r0, r3
	mov	r2, r0
	bcs	.L123
	mov	r0, r4
	movs	r1, #1
	pop	{r4, lr}
	b	mf_classic_listener_auth_first_part_handler.part.0.constprop.0
.L123:
	movs	r0, #2
	pop	{r4, pc}
	.size	mf_classic_listener_auth_key_b_handler, .-mf_classic_listener_auth_key_b_handler
	.section	.text.mf_classic_listener_value_restore_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_value_restore_handler, %function
mf_classic_listener_value_restore_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	mf_classic_listener_value_cmd_handler
	.size	mf_classic_listener_value_restore_handler, .-mf_classic_listener_value_restore_handler
	.section	.text.mf_classic_listener_value_inc_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_value_inc_handler, %function
mf_classic_listener_value_inc_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	mf_classic_listener_value_cmd_handler
	.size	mf_classic_listener_value_inc_handler, .-mf_classic_listener_value_inc_handler
	.section	.text.mf_classic_listener_auth_key_a_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_listener_auth_key_a_handler, %function
mf_classic_listener_auth_key_a_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	movs	r1, #1
	bl	bit_buffer_get_byte
	ldr	r3, [r4, #128]
	movs	r1, #0
	cmp	r0, r3
	mov	r2, r0
	strb	r1, [r4, #4]
	bcs	.L127
	mov	r0, r4
	pop	{r4, lr}
	b	mf_classic_listener_auth_first_part_handler.part.0.constprop.0
.L127:
	movs	r0, #2
	pop	{r4, pc}
	.size	mf_classic_listener_auth_key_a_handler, .-mf_classic_listener_auth_key_a_handler
	.global	mf_classic_listener
	.section	.rodata.mf_classic_listener,"a"
	.align	2
	.type	mf_classic_listener, %object
	.size	mf_classic_listener, 20
mf_classic_listener:
	.word	mf_classic_listener_alloc
	.word	mf_classic_listener_free
	.word	mf_classic_listener_set_callback
	.word	mf_classic_listener_run
	.word	mf_classic_listener_get_data
	.section	.rodata.mf_classic_listener_cmd_handlers,"a"
	.align	2
	.type	mf_classic_listener_cmd_handlers, %object
	.size	mf_classic_listener_cmd_handlers, 144
mf_classic_listener_cmd_handlers:
	.byte	80
	.space	3
	.word	16
	.word	1
	.word	mf_classic_listener_halt_handlers
	.byte	80
	.space	3
	.word	15
	.word	1
	.word	mf_classic_listener_halt_handlers
	.byte	96
	.space	3
	.word	16
	.word	2
	.word	mf_classic_listener_auth_key_a_handlers
	.byte	97
	.space	3
	.word	16
	.word	2
	.word	mf_classic_listener_auth_key_b_handlers
	.byte	48
	.space	3
	.word	16
	.word	1
	.word	mf_classic_listener_read_block_handlers
	.byte	-96
	.space	3
	.word	16
	.word	2
	.word	mf_classic_listener_write_block_handlers
	.byte	-64
	.space	3
	.word	16
	.word	3
	.word	mf_classic_listener_value_dec_handlers
	.byte	-63
	.space	3
	.word	16
	.word	3
	.word	mf_classic_listener_value_inc_handlers
	.byte	-62
	.space	3
	.word	16
	.word	3
	.word	mf_classic_listener_value_restore_handlers
	.section	.rodata.mf_classic_listener_value_restore_handlers,"a"
	.align	2
	.type	mf_classic_listener_value_restore_handlers, %object
	.size	mf_classic_listener_value_restore_handlers, 12
mf_classic_listener_value_restore_handlers:
	.word	mf_classic_listener_value_restore_handler
	.word	mf_classic_listener_value_data_receive_handler
	.word	mf_classic_listener_value_transfer_handler
	.section	.rodata.mf_classic_listener_value_inc_handlers,"a"
	.align	2
	.type	mf_classic_listener_value_inc_handlers, %object
	.size	mf_classic_listener_value_inc_handlers, 12
mf_classic_listener_value_inc_handlers:
	.word	mf_classic_listener_value_inc_handler
	.word	mf_classic_listener_value_data_receive_handler
	.word	mf_classic_listener_value_transfer_handler
	.section	.rodata.mf_classic_listener_value_dec_handlers,"a"
	.align	2
	.type	mf_classic_listener_value_dec_handlers, %object
	.size	mf_classic_listener_value_dec_handlers, 12
mf_classic_listener_value_dec_handlers:
	.word	mf_classic_listener_value_dec_handler
	.word	mf_classic_listener_value_data_receive_handler
	.word	mf_classic_listener_value_transfer_handler
	.section	.rodata.mf_classic_listener_write_block_handlers,"a"
	.align	2
	.type	mf_classic_listener_write_block_handlers, %object
	.size	mf_classic_listener_write_block_handlers, 8
mf_classic_listener_write_block_handlers:
	.word	mf_classic_listener_write_block_first_part_handler
	.word	mf_classic_listener_write_block_second_part_handler
	.section	.rodata.mf_classic_listener_read_block_handlers,"a"
	.align	2
	.type	mf_classic_listener_read_block_handlers, %object
	.size	mf_classic_listener_read_block_handlers, 4
mf_classic_listener_read_block_handlers:
	.word	mf_classic_listener_read_block_handler
	.section	.rodata.mf_classic_listener_auth_key_b_handlers,"a"
	.align	2
	.type	mf_classic_listener_auth_key_b_handlers, %object
	.size	mf_classic_listener_auth_key_b_handlers, 8
mf_classic_listener_auth_key_b_handlers:
	.word	mf_classic_listener_auth_key_b_handler
	.word	mf_classic_listener_auth_second_part_handler
	.section	.rodata.mf_classic_listener_auth_key_a_handlers,"a"
	.align	2
	.type	mf_classic_listener_auth_key_a_handlers, %object
	.size	mf_classic_listener_auth_key_a_handlers, 8
mf_classic_listener_auth_key_a_handlers:
	.word	mf_classic_listener_auth_key_a_handler
	.word	mf_classic_listener_auth_second_part_handler
	.section	.rodata.mf_classic_listener_halt_handlers,"a"
	.align	2
	.type	mf_classic_listener_halt_handlers, %object
	.size	mf_classic_listener_halt_handlers, 4
mf_classic_listener_halt_handlers:
	.word	mf_classic_listener_halt_handler
