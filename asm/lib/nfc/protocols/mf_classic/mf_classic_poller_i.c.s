@ Main firmware build of lib/nfc/protocols/mf_classic/mf_classic_poller_i.c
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
	.file	"mf_classic_poller_i.c"
	.text
	.section	.text.mf_classic_process_error,"ax",%progbits
	.align	1
	.global	mf_classic_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_process_error, %function
mf_classic_process_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #7
	itte	ls
	ldrls	r3, .L4
	ldrbls	r0, [r3, r0]	@ zero_extendqisi2
	movhi	r0, #2
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.3
	.size	mf_classic_process_error, .-mf_classic_process_error
	.section	.text.mf_classic_poller_get_nt,"ax",%progbits
	.align	1
	.global	mf_classic_poller_get_nt
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_get_nt, %function
mf_classic_poller_get_nt:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r3
	mov	r4, r0
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima33:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	cbnz	r3, .L8
	cmp	r2, #1
	ite	ne
	movne	r3, #96
	moveq	r3, #97
.L9:
	ldr	r0, [r4, #112]
	strb	r1, [sp, #5]
	movs	r2, #2
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldr	r2, [r4, #120]
	ldr	r1, [r4, #112]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	cmp	r0, #6
	beq	.L10
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	mf_classic_process_error
.L8:
	cmp	r2, #1
	ite	ne
	movne	r3, #100
	moveq	r3, #101
	b	.L9
.L10:
	ldr	r0, [r4, #120]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #4
	mov	r2, r0
	bne	.L11
	cbz	r5, .L12
	ldr	r0, [r4, #120]
	mov	r1, r5
	bl	bit_buffer_write_bytes
.L12:
	movs	r0, #0
.L13:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L11:
	movs	r0, #2
	b	.L13
	.size	mf_classic_poller_get_nt, .-mf_classic_poller_get_nt
	.section	.text.mf_classic_poller_get_nt_nested,"ax",%progbits
	.align	1
	.global	mf_classic_poller_get_nt_nested
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_get_nt_nested, %function
mf_classic_poller_get_nt_nested:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r3
	mov	r4, r0
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cbnz	r0, .L20
	mov	ip, #2
	.syntax unified
	sukima120:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	cbnz	r3, .L21
	cmp	r2, #1
	ite	ne
	movne	r3, #96
	moveq	r3, #97
.L22:
	movs	r2, #2
	ldr	r0, [r4, #112]
	strb	r1, [sp, #5]
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #112]
	movs	r0, #0
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #112]
	ldr	r0, [r4, #108]
	movs	r1, #0
	bl	crypto1_encrypt
	ldrd	r1, r2, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	mov	r5, r0
	cbz	r0, .L23
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_classic_process_error
.L21:
	cmp	r2, #1
	ite	ne
	movne	r3, #100
	moveq	r3, #101
	b	.L22
.L23:
	ldr	r0, [r4, #120]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #4
	mov	r2, r0
	bne	.L24
	cbz	r6, .L26
	ldr	r0, [r4, #120]
	mov	r1, r6
	bl	bit_buffer_write_bytes
.L26:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L24:
	movs	r5, #2
	b	.L26
	.size	mf_classic_poller_get_nt_nested, .-mf_classic_poller_get_nt_nested
	.section	.text.mf_classic_poller_auth_common,"ax",%progbits
	.align	1
	.global	mf_classic_poller_auth_common
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_auth_common, %function
mf_classic_poller_auth_common:
	@ args = 16, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	mov	r9, r2
	ldr	r2, [r0, #128]
	ldr	r7, [sp, #80]
	ldr	r6, [r2]
	ldrb	r10, [sp, #84]	@ zero_extendqisi2
	ldrb	r8, [sp, #92]	@ zero_extendqisi2
	mov	r4, r0
	mov	fp, r3
	ldr	r0, [r0]
	ldrb	r3, [sp, #88]	@ zero_extendqisi2
	str	r3, [sp, #28]
	mov	r5, r1
	bl	iso14443_3a_poller_get_data
	mov	r1, r0
	mov	r0, r6
	bl	iso14443_3a_copy
	add	r6, sp, #32
	ldr	r3, [sp, #28]
	str	r3, [sp]
	movs	r2, #0
	str	r2, [sp, #32]
	mov	r3, r6
	mov	r2, fp
	mov	r1, r5
	mov	r0, r4
	cmp	r10, #0
	beq	.L33
	bl	mf_classic_poller_get_nt_nested
.L52:
	mov	r5, r0
	cmp	r0, #0
	bne	.L35
	cbz	r7, .L36
	ldr	r0, [sp, #32]
	str	r0, [r7, #8]	@ unaligned
.L36:
	cmp	r8, #0
	bne	.L44
	ldr	r3, [r4, #128]
	ldr	r0, [r3]
	bl	iso14443_3a_get_cuid
	movs	r1, #6
	str	r0, [sp, #28]
	mov	r0, r9
	bl	bit_lib_bytes_to_num_be
	mov	fp, r0
	mov	r9, r1
	add	r0, sp, #36
	movs	r1, #4
	str	r8, [sp, #36]
	bl	furi_hal_random_fill_buf
	str	r10, [sp, #16]
	add	r0, sp, #36
	ldr	r2, [r4, #116]
	ldr	r3, [sp, #28]
	str	r2, [sp, #12]
	strd	r6, r0, [sp, #4]
	str	r3, [sp]
	ldr	r0, [r4, #108]
	mov	r2, fp
	mov	r3, r9
	bl	crypto1_encrypt_reader_nonce
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	cbz	r0, .L38
	bl	mf_classic_process_error
	mov	r6, r0
.L39:
	cbnz	r6, .L42
.L44:
	mov	r0, r5
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L33:
	bl	mf_classic_poller_get_nt
	b	.L52
.L38:
	ldr	r0, [r4, #124]
	bl	bit_buffer_get_size_bytes
	mov	r2, r8
	cmp	r0, #4
	mov	r1, r8
	ldr	r0, [r4, #108]
	ite	eq
	moveq	r6, r8
	movne	r6, #3
	bl	crypto1_word
	movs	r3, #1
	strb	r3, [r4, #5]
	cmp	r7, #0
	beq	.L39
	ldr	r0, [sp, #36]
	str	r0, [r7, #12]	@ unaligned
	ldr	r0, [r4, #116]
	bl	bit_buffer_get_data
	ldr	r3, [r0, #4]	@ unaligned
	str	r3, [r7, #16]	@ unaligned
	ldr	r0, [r4, #124]
	movs	r2, #4
	add	r1, r7, #20
	bl	bit_buffer_write_bytes
	b	.L39
.L35:
	mov	r6, r0
.L42:
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	mov	r5, r6
	b	.L44
	.size	mf_classic_poller_auth_common, .-mf_classic_poller_auth_common
	.section	.text.mf_classic_poller_auth,"ax",%progbits
	.align	1
	.global	mf_classic_poller_auth
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_auth, %function
mf_classic_poller_auth:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	cbnz	r0, .L54
.L56:
	mov	ip, #2
	.syntax unified
	sukima360:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	cmp	r2, #0
	beq	.L56
	ldrb	r5, [sp, #36]	@ zero_extendqisi2
	movs	r4, #0
	strd	r4, r5, [sp, #4]
	str	r4, [sp, #12]
	ldr	r4, [sp, #32]
	str	r4, [sp]
	bl	mf_classic_poller_auth_common
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	mf_classic_poller_auth, .-mf_classic_poller_auth
	.section	.text.mf_classic_poller_auth_nested,"ax",%progbits
	.align	1
	.global	mf_classic_poller_auth_nested
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_auth_nested, %function
mf_classic_poller_auth_nested:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L58
.L60:
	mov	ip, #2
	.syntax unified
	sukima394:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	cmp	r2, #0
	beq	.L60
	ldrb	r4, [sp, #32]	@ zero_extendqisi2
	str	r4, [sp, #12]
	ldrb	r4, [sp, #28]	@ zero_extendqisi2
	str	r4, [sp, #8]
	movs	r4, #1
	str	r4, [sp, #4]
	ldr	r4, [sp, #24]
	str	r4, [sp]
	bl	mf_classic_poller_auth_common
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	mf_classic_poller_auth_nested, .-mf_classic_poller_auth_nested
	.section	.text.mf_classic_poller_halt,"ax",%progbits
	.align	1
	.global	mf_classic_poller_halt
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_halt, %function
mf_classic_poller_halt:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L62
	mov	ip, #2
	.syntax unified
	sukima429:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L62:
	movs	r3, #80
	movs	r2, #2
	ldr	r0, [r0, #112]
	strh	r3, [sp, #4]	@ movhi
	add	r1, sp, #4
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #112]
	movs	r0, #0
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #112]
	ldr	r0, [r4, #108]
	movs	r1, #0
	bl	crypto1_encrypt
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	cmp	r0, #7
	beq	.L63
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	mf_classic_process_error
.L63:
	ldr	r3, [r4]
	movs	r0, #0
	strb	r0, [r4, #5]
	strb	r0, [r3, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	mf_classic_poller_halt, .-mf_classic_poller_halt
	.section	.rodata.mf_classic_poller_read_block.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"CRC error\000"
.LC1:
	.ascii	"MfClassicPoller\000"
	.section	.text.mf_classic_poller_read_block,"ax",%progbits
	.align	1
	.global	mf_classic_poller_read_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_read_block, %function
mf_classic_poller_read_block:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L65
.L72:
	mov	ip, #2
	.syntax unified
	sukima490:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	cmp	r2, #0
	beq	.L72
	movs	r3, #48
	movs	r2, #2
	ldr	r0, [r0, #112]
	strb	r1, [sp, #5]
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #112]
	movs	r0, #0
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #112]
	ldr	r0, [r4, #108]
	movs	r1, #0
	bl	crypto1_encrypt
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	mov	r5, r0
	cbz	r0, .L67
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_classic_process_error
.L67:
	ldr	r0, [r4, #124]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #18
	bne	.L71
	ldrd	r2, r1, [r4, #120]
	ldr	r0, [r4, #108]
	bl	crypto1_decrypt
	ldr	r1, [r4, #120]
	mov	r0, r5
	bl	iso14443_crc_check
	cbnz	r0, .L69
	ldr	r2, .L73
	ldr	r1, .L73+4
	movs	r0, #5
	bl	furi_log_print_format
.L71:
	movs	r5, #2
	b	.L70
.L69:
	ldr	r0, [r4, #120]
	bl	iso14443_crc_trim
	ldr	r0, [r4, #120]
	movs	r2, #16
	mov	r1, r6
	bl	bit_buffer_write_bytes
.L70:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L74:
	.align	2
.L73:
	.word	.LC0
	.word	.LC1
	.size	mf_classic_poller_read_block, .-mf_classic_poller_read_block
	.section	.rodata.mf_classic_poller_write_block.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Not ACK received\000"
	.section	.text.mf_classic_poller_write_block,"ax",%progbits
	.align	1
	.global	mf_classic_poller_write_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_write_block, %function
mf_classic_poller_write_block:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L76
.L87:
	mov	ip, #2
	.syntax unified
	sukima594:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L76:
	cmp	r2, #0
	beq	.L87
	movs	r3, #160
	movs	r2, #2
	ldr	r0, [r0, #112]
	strb	r1, [sp, #5]
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #112]
	movs	r0, #0
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #112]
	ldr	r0, [r4, #108]
	movs	r1, #0
	bl	crypto1_encrypt
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	mov	r5, r0
	cbz	r0, .L78
.L86:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_classic_process_error
.L78:
	ldr	r0, [r4, #124]
	bl	bit_buffer_get_size
	cmp	r0, #4
	bne	.L81
	ldrd	r2, r1, [r4, #120]
	ldr	r0, [r4, #108]
	bl	crypto1_decrypt
	ldr	r0, [r4, #120]
	mov	r1, r5
	bl	bit_buffer_get_byte
	cmp	r0, #10
	beq	.L80
.L83:
	ldr	r2, .L88
	ldr	r1, .L88+4
	movs	r0, #5
	bl	furi_log_print_format
.L81:
	movs	r5, #2
	b	.L84
.L80:
	movs	r2, #16
	ldr	r0, [r4, #112]
	mov	r1, r6
	bl	bit_buffer_copy_bytes
	mov	r0, r5
	ldr	r1, [r4, #112]
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #112]
	mov	r1, r5
	ldr	r0, [r4, #108]
	bl	crypto1_encrypt
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	mov	r5, r0
	cmp	r0, #0
	bne	.L86
	ldr	r0, [r4, #124]
	bl	bit_buffer_get_size
	cmp	r0, #4
	bne	.L81
	ldrd	r2, r1, [r4, #120]
	ldr	r0, [r4, #108]
	bl	crypto1_decrypt
	ldr	r0, [r4, #120]
	mov	r1, r5
	bl	bit_buffer_get_byte
	cmp	r0, #10
	bne	.L83
.L84:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L89:
	.align	2
.L88:
	.word	.LC2
	.word	.LC1
	.size	mf_classic_poller_write_block, .-mf_classic_poller_write_block
	.section	.text.mf_classic_poller_value_cmd,"ax",%progbits
	.align	1
	.global	mf_classic_poller_value_cmd
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_value_cmd, %function
mf_classic_poller_value_cmd:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	str	r3, [sp, #4]
	cbnz	r0, .L91
	mov	ip, #2
	.syntax unified
	sukima728:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	cmp	r2, #1
	beq	.L99
	cmp	r2, #0
	ite	ne
	movne	r3, #194
	moveq	r3, #193
.L92:
	movs	r2, #2
	ldr	r0, [r4, #112]
	strb	r1, [sp, #13]
	add	r1, sp, #12
	strb	r3, [sp, #12]
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #112]
	movs	r0, #0
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #112]
	ldr	r0, [r4, #108]
	movs	r1, #0
	bl	crypto1_encrypt
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	mov	r5, r0
	cbz	r0, .L93
	bl	mf_classic_process_error
	mov	r5, r0
.L97:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L99:
	movs	r3, #192
	b	.L92
.L93:
	ldr	r0, [r4, #124]
	bl	bit_buffer_get_size
	cmp	r0, #4
	mov	r6, r0
	bne	.L98
	ldrd	r2, r1, [r4, #120]
	ldr	r0, [r4, #108]
	bl	crypto1_decrypt
	ldr	r0, [r4, #120]
	mov	r1, r5
	bl	bit_buffer_get_byte
	cmp	r0, #10
	beq	.L96
	ldr	r2, .L104
	ldr	r1, .L104+4
	movs	r0, #5
	bl	furi_log_print_format
.L98:
	movs	r5, #2
	b	.L97
.L96:
	mov	r2, r6
	ldr	r0, [r4, #112]
	add	r1, sp, #4
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #112]
	mov	r0, r5
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #112]
	ldr	r0, [r4, #108]
	mov	r1, r5
	bl	crypto1_encrypt
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	cmp	r0, #7
	bne	.L98
	b	.L97
.L105:
	.align	2
.L104:
	.word	.LC2
	.word	.LC1
	.size	mf_classic_poller_value_cmd, .-mf_classic_poller_value_cmd
	.section	.text.mf_classic_poller_value_transfer,"ax",%progbits
	.align	1
	.global	mf_classic_poller_value_transfer
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_value_transfer, %function
mf_classic_poller_value_transfer:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L107
	mov	ip, #2
	.syntax unified
	sukima851:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L107:
	movs	r3, #176
	movs	r2, #2
	ldr	r0, [r0, #112]
	strb	r1, [sp, #5]
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #112]
	movs	r0, #0
	bl	iso14443_crc_append
	ldrd	r2, r3, [r4, #112]
	ldr	r0, [r4, #108]
	movs	r1, #0
	bl	crypto1_encrypt
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_txrx_custom_parity
	mov	r5, r0
	cbz	r0, .L108
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	mf_classic_process_error
.L108:
	ldr	r0, [r4, #124]
	bl	bit_buffer_get_size
	cmp	r0, #4
	bne	.L111
	ldrd	r2, r1, [r4, #120]
	ldr	r0, [r4, #108]
	bl	crypto1_decrypt
	ldr	r0, [r4, #120]
	mov	r1, r5
	bl	bit_buffer_get_byte
	cmp	r0, #10
	beq	.L110
	ldr	r2, .L115
	ldr	r1, .L115+4
	movs	r0, #5
	bl	furi_log_print_format
.L111:
	movs	r5, #2
.L110:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L116:
	.align	2
.L115:
	.word	.LC2
	.word	.LC1
	.size	mf_classic_poller_value_transfer, .-mf_classic_poller_value_transfer
	.section	.text.mf_classic_poller_send_standard_frame,"ax",%progbits
	.align	1
	.global	mf_classic_poller_send_standard_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_send_standard_frame, %function
mf_classic_poller_send_standard_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbnz	r0, .L118
.L122:
	mov	ip, #2
	.syntax unified
	sukima940:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	cmp	r1, #0
	beq	.L122
	cmp	r2, #0
	beq	.L122
	ldr	r0, [r0]
	bl	iso14443_3a_poller_send_standard_frame
	pop	{r3, r4, r5, lr}
	b	mf_classic_process_error
	.size	mf_classic_poller_send_standard_frame, .-mf_classic_poller_send_standard_frame
	.section	.text.mf_classic_poller_send_frame,"ax",%progbits
	.align	1
	.global	mf_classic_poller_send_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_send_frame, %function
mf_classic_poller_send_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbnz	r0, .L124
.L128:
	mov	ip, #2
	.syntax unified
	sukima968:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L124:
	cmp	r1, #0
	beq	.L128
	cmp	r2, #0
	beq	.L128
	ldr	r0, [r0]
	bl	iso14443_3a_poller_txrx
	pop	{r3, r4, r5, lr}
	b	mf_classic_process_error
	.size	mf_classic_poller_send_frame, .-mf_classic_poller_send_frame
	.section	.text.mf_classic_poller_send_custom_parity_frame,"ax",%progbits
	.align	1
	.global	mf_classic_poller_send_custom_parity_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_send_custom_parity_frame, %function
mf_classic_poller_send_custom_parity_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbnz	r0, .L130
.L134:
	mov	ip, #2
	.syntax unified
	sukima996:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L130:
	cmp	r1, #0
	beq	.L134
	cmp	r2, #0
	beq	.L134
	ldr	r0, [r0]
	bl	iso14443_3a_poller_txrx_custom_parity
	pop	{r3, r4, r5, lr}
	b	mf_classic_process_error
	.size	mf_classic_poller_send_custom_parity_frame, .-mf_classic_poller_send_custom_parity_frame
	.section	.text.mf_classic_poller_send_encrypted_frame,"ax",%progbits
	.align	1
	.global	mf_classic_poller_send_encrypted_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_send_encrypted_frame, %function
mf_classic_poller_send_encrypted_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L136
.L141:
	mov	ip, #2
	.syntax unified
	sukima1027:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L136:
	cmp	r1, #0
	beq	.L141
	cmp	r2, #0
	beq	.L141
	ldr	r3, [r0, #116]
	ldr	r0, [r0, #108]
	mov	r2, r1
	movs	r1, #0
	bl	crypto1_encrypt
	mov	r3, r5
	ldr	r2, [r4, #124]
	ldr	r1, [r4, #116]
	ldr	r0, [r4]
	bl	iso14443_3a_poller_txrx_custom_parity
	mov	r5, r0
	cbz	r0, .L139
	pop	{r4, r5, r6, lr}
	b	mf_classic_process_error
.L139:
	ldr	r0, [r4, #108]
	ldr	r1, [r4, #124]
	mov	r2, r6
	bl	crypto1_decrypt
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	.size	mf_classic_poller_send_encrypted_frame, .-mf_classic_poller_send_encrypted_frame
	.section	.rodata.CSWTCH.3,"a"
	.type	CSWTCH.3, %object
	.size	CSWTCH.3, 8
CSWTCH.3:
	.byte	0
	.byte	1
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	5
