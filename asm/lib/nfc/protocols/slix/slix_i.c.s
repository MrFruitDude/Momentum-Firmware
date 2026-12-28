@ Main firmware build of lib/nfc/protocols/slix/slix_i.c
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
	.file	"slix_i.c"
	.text
	.section	.text.slix_process_iso15693_3_error,"ax",%progbits
	.align	1
	.global	slix_process_iso15693_3_error
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_process_iso15693_3_error, %function
slix_process_iso15693_3_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #13
	itte	ls
	ldrls	r3, .L4
	ldrbls	r0, [r3, r0]	@ zero_extendqisi2
	movhi	r0, #7
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.2
	.size	slix_process_iso15693_3_error, .-slix_process_iso15693_3_error
	.section	.text.slix_error_response_parse,"ax",%progbits
	.align	1
	.global	slix_error_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_error_response_parse, %function
slix_error_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	add	r0, sp, #7
	bl	iso15693_3_error_response_parse
	mov	r2, r0
	cbz	r0, .L7
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	slix_process_iso15693_3_error
	strb	r0, [r4]
.L7:
	mov	r0, r2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	slix_error_response_parse, .-slix_error_response_parse
	.section	.text.slix_get_nxp_system_info_response_parse,"ax",%progbits
	.align	1
	.global	slix_get_nxp_system_info_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_nxp_system_info_response_parse, %function
slix_get_nxp_system_info_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	mov	r4, r0
	add	r0, sp, #7
	mov	r5, r1
	strb	r3, [sp, #7]
	bl	slix_error_response_parse
	cbnz	r0, .L12
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	cmp	r0, #8
	beq	.L13
	movs	r3, #2
	strb	r3, [sp, #7]
.L12:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L13:
	mov	r0, r5
	bl	bit_buffer_get_data
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	strb	r3, [r4, #4]
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	strb	r3, [r4, #5]
	ldrb	r3, [r0, #3]	@ zero_extendqisi2
	ldr	r2, [r4]
	ubfx	r1, r3, #2, #1
	strb	r1, [r2, #16]
	and	r1, r3, #1
	strb	r1, [r2, #17]
	ubfx	r2, r3, #1, #1
	ubfx	r3, r3, #3, #1
	strb	r2, [r4, #6]
	strb	r3, [r4, #7]
	b	.L12
	.size	slix_get_nxp_system_info_response_parse, .-slix_get_nxp_system_info_response_parse
	.section	.text.slix_read_signature_response_parse,"ax",%progbits
	.align	1
	.global	slix_read_signature_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_read_signature_response_parse, %function
slix_read_signature_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	mov	r4, r0
	add	r0, sp, #7
	mov	r5, r1
	strb	r3, [sp, #7]
	bl	slix_error_response_parse
	cbnz	r0, .L15
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	cmp	r0, #33
	beq	.L16
	movs	r3, #2
	strb	r3, [sp, #7]
.L15:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L16:
	mov	r0, r5
	bl	bit_buffer_get_data
	mov	r3, r4
	adds	r2, r0, #1
	adds	r0, r0, #33
.L17:
	ldr	r1, [r2], #4	@ unaligned
	str	r1, [r3], #4	@ unaligned
	cmp	r2, r0
	bne	.L17
	b	.L15
	.size	slix_read_signature_response_parse, .-slix_read_signature_response_parse
	.section	.text.slix_get_random_number_response_parse,"ax",%progbits
	.align	1
	.global	slix_get_random_number_response_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_random_number_response_parse, %function
slix_get_random_number_response_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	mov	r5, r0
	add	r0, sp, #7
	mov	r4, r1
	strb	r3, [sp, #7]
	bl	slix_error_response_parse
	cbnz	r0, .L20
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	cmp	r0, #3
	beq	.L21
	movs	r3, #2
	strb	r3, [sp, #7]
.L20:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L21:
	mov	r0, r4
	bl	bit_buffer_get_data
	ldrh	r3, [r0, #1]	@ unaligned
	strh	r3, [r5]	@ movhi
	b	.L20
	.size	slix_get_random_number_response_parse, .-slix_get_random_number_response_parse
	.section	.text.slix_set_password,"ax",%progbits
	.align	1
	.global	slix_set_password
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_set_password, %function
slix_set_password:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r1, r1, #10
	str	r2, [r0, r1, lsl #2]
	bx	lr
	.size	slix_set_password, .-slix_set_password
	.section	.text.slix_set_privacy_mode,"ax",%progbits
	.align	1
	.global	slix_set_privacy_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_set_privacy_mode, %function
slix_set_privacy_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #60]
	bx	lr
	.size	slix_set_privacy_mode, .-slix_set_privacy_mode
	.section	.text.slix_increment_counter,"ax",%progbits
	.align	1
	.global	slix_increment_counter
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_increment_counter, %function
slix_increment_counter:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	movs	r1, #79
	ldr	r0, [r0]
	bl	iso15693_3_get_block_data
	ldr	r3, [r0]	@ unaligned
	str	r3, [sp, #4]
	adds	r3, r3, #1
	strh	r3, [sp, #4]	@ movhi
	movs	r3, #4
	ldr	r0, [r4]
	add	r2, sp, r3
	movs	r1, #79
	bl	iso15693_3_set_block_data
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	slix_increment_counter, .-slix_increment_counter
	.section	.rodata.CSWTCH.2,"a"
	.type	CSWTCH.2, %object
	.size	CSWTCH.2, 14
CSWTCH.2:
	.byte	0
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	1
	.byte	2
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	4
