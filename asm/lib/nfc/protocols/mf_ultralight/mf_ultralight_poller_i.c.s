@ Main firmware build of lib/nfc/protocols/mf_ultralight/mf_ultralight_poller_i.c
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
	.file	"mf_ultralight_poller_i.c"
	.text
	.section	.text.mf_ultralight_process_error,"ax",%progbits
	.align	1
	.global	mf_ultralight_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_process_error, %function
mf_ultralight_process_error:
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
	.word	CSWTCH.2
	.size	mf_ultralight_process_error, .-mf_ultralight_process_error
	.section	.text.mf_ultralight_poller_send_authenticate_cmd,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_send_authenticate_cmd, %function
mf_ultralight_poller_send_authenticate_cmd:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r6, [sp, #24]
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L7
.L15:
	mov	ip, #2
	.syntax unified
	sukima34:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	cmp	r6, #0
	beq	.L15
	ldr	r0, [r0, #8]
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	mov	r5, r0
	cbz	r0, .L9
	pop	{r3, r4, r5, r6, r7, lr}
	b	mf_ultralight_process_error
.L9:
	cmp	r7, #0
	mov	r1, r0
	ldr	r0, [r4, #12]
	ite	eq
	moveq	r7, #0
	movne	r7, #175
	bl	bit_buffer_get_byte
	cmp	r0, r7
	beq	.L11
.L13:
	movs	r5, #3
.L12:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L11:
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #9
	bne	.L13
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_data
	ldr	r3, [r0, #1]	@ unaligned
	str	r3, [r6]	@ unaligned
	ldr	r3, [r0, #5]	@ unaligned
	str	r3, [r6, #4]	@ unaligned
	b	.L12
	.size	mf_ultralight_poller_send_authenticate_cmd, .-mf_ultralight_poller_send_authenticate_cmd
	.section	.text.mf_ultralight_poller_auth_pwd,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_auth_pwd
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_auth_pwd, %function
mf_ultralight_poller_auth_pwd:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L17
.L22:
	mov	ip, #2
	.syntax unified
	sukima107:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	cmp	r1, #0
	beq	.L22
	movs	r3, #27
	str	r3, [sp]
	ldr	r0, [r0, #8]
	ldr	r3, [r1]	@ unaligned
	str	r3, [sp, #1]	@ unaligned
	movs	r2, #5
	mov	r1, sp
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	mov	r5, r0
	cbz	r0, .L19
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_process_error
.L19:
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	mov	r2, r0
	bne	.L21
	ldr	r0, [r4, #12]
	add	r1, r6, #20
	bl	bit_buffer_write_bytes
.L20:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L21:
	movs	r5, #3
	b	.L20
	.size	mf_ultralight_poller_auth_pwd, .-mf_ultralight_poller_auth_pwd
	.section	.text.mf_ultralight_poller_authentication_test,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_authentication_test
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_authentication_test, %function
mf_ultralight_poller_authentication_test:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	cbnz	r0, .L24
	mov	ip, #2
	.syntax unified
	sukima177:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	movs	r3, #26
	strh	r3, [sp, #12]	@ movhi
	add	r3, sp, #16
	str	r3, [sp]
	movs	r2, #2
	movs	r3, #1
	add	r1, sp, #12
	bl	mf_ultralight_poller_send_authenticate_cmd
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	mf_ultralight_poller_authentication_test, .-mf_ultralight_poller_authentication_test
	.section	.text.mf_ultralight_poller_authenticate_start,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_authenticate_start
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_authenticate_start, %function
mf_ultralight_poller_authenticate_start:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r1
	sub	sp, sp, #32
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L26
.L31:
	mov	ip, #2
	.syntax unified
	sukima213:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	cmp	r1, #0
	beq	.L31
	cmp	r2, #0
	beq	.L31
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	add	r8, sp, #16
	movs	r3, #26
	strh	r3, [sp, #12]	@ movhi
	str	r8, [sp]
	movs	r3, #1
	movs	r2, #2
	add	r1, sp, #12
	bl	mf_ultralight_poller_send_authenticate_cmd
	mov	r6, r0
	cbnz	r0, .L29
	add	r9, r4, #68
	add	r10, r5, #8
	adds	r4, r4, #24
	movs	r3, #8
	add	r2, sp, #24
	mov	r1, r4
	strd	r0, r0, [sp, #24]
	str	r3, [sp]
	mov	r0, r9
	mov	r3, r8
	str	r10, [sp, #4]
	bl	mf_ultralight_3des_decrypt
	mov	r0, r10
	bl	mf_ultralight_3des_shift_data
	ldr	r3, [r7]	@ unaligned
	str	r3, [r5]	@ unaligned
	ldr	r3, [r7, #4]	@ unaligned
	str	r3, [r5, #4]	@ unaligned
	movs	r3, #16
	str	r3, [sp]
	str	r5, [sp, #4]
	mov	r3, r5
	mov	r2, r8
	mov	r1, r4
	mov	r0, r9
	bl	mf_ultralight_3des_encrypt
.L29:
	mov	r0, r6
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	mf_ultralight_poller_authenticate_start, .-mf_ultralight_poller_authenticate_start
	.section	.text.mf_ultralight_poller_authenticate_end,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_authenticate_end
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_authenticate_end, %function
mf_ultralight_poller_authenticate_end:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	sub	sp, sp, #36
	mov	r4, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L33
.L41:
	mov	ip, #2
	.syntax unified
	sukima292:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r1, #0
	beq	.L41
	cmp	r2, #0
	beq	.L41
	cmp	r3, #0
	beq	.L41
	movs	r3, #175
	movs	r2, #13
	movs	r1, #0
	add	r0, sp, #16
	str	r3, [sp, #12]
	bl	memset
	mov	r2, r4
	add	r3, sp, #13
	add	r1, r4, #16
.L37:
	ldr	r0, [r2], #4	@ unaligned
	str	r0, [r3], #4	@ unaligned
	cmp	r2, r1
	bne	.L37
	ldr	r0, [r5, #8]
	movs	r2, #17
	add	r1, sp, #12
	bl	bit_buffer_copy_bytes
	str	r6, [sp]
	movs	r3, #0
	movs	r2, #17
	add	r1, sp, #12
	mov	r0, r5
	bl	mf_ultralight_poller_send_authenticate_cmd
	mov	r4, r0
	cbnz	r0, .L38
	ldr	r0, [r5, #12]
	bl	bit_buffer_get_data
	movs	r3, #8
	str	r3, [sp]
	str	r6, [sp, #4]
	adds	r3, r0, #1
	mov	r2, r7
	add	r1, r5, #24
	add	r0, r5, #68
	bl	mf_ultralight_3des_decrypt
.L38:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	mf_ultralight_poller_authenticate_end, .-mf_ultralight_poller_authenticate_end
	.section	.text.mf_ultralight_poller_read_page,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_page
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_page, %function
mf_ultralight_poller_read_page:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L43
.L48:
	mov	ip, #2
	.syntax unified
	sukima376:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	cmp	r2, #0
	beq	.L48
	movs	r3, #48
	ldr	r0, [r0, #8]
	strb	r1, [sp, #5]
	movs	r2, #2
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	mov	r5, r0
	cbz	r0, .L45
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_process_error
.L45:
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #16
	mov	r2, r0
	bne	.L46
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	bit_buffer_write_bytes
.L47:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L46:
	movs	r5, #2
	b	.L47
	.size	mf_ultralight_poller_read_page, .-mf_ultralight_poller_read_page
	.section	.rodata.mf_ultralight_poller_read_page_from_sector.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Failed to issue sector select command\000"
.LC1:
	.ascii	"MfUltralightPoller\000"
@ Furi log format
.LC2:
	.ascii	"Sector %u select NAK'd\000"
	.section	.text.mf_ultralight_poller_read_page_from_sector,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_page_from_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_page_from_sector, %function
mf_ultralight_poller_read_page_from_sector:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r8, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L50
.L56:
	mov	ip, #2
	.syntax unified
	sukima448:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	cmp	r3, #0
	beq	.L56
	movw	r3, #65474
	ldr	r0, [r0, #8]
	strh	r3, [sp]	@ movhi
	movs	r2, #2
	mov	r1, sp
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	cmp	r0, #6
	mov	r7, r0
	beq	.L52
	ldr	r2, .L57
	ldr	r1, .L57+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r7
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	mf_ultralight_process_error
.L52:
	movs	r2, #4
	movs	r3, #0
	ldr	r0, [r4, #8]
	strb	r3, [sp, #5]
	add	r1, sp, r2
	strh	r3, [sp, #6]	@ movhi
	strb	r6, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	cmp	r0, #7
	beq	.L53
	movs	r0, #5
	ldr	r2, .L57+8
	ldr	r1, .L57+4
	mov	r3, r6
	bl	furi_log_print_format
	movs	r0, #2
.L55:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L53:
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	bl	mf_ultralight_poller_read_page
	b	.L55
.L58:
	.align	2
.L57:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	mf_ultralight_poller_read_page_from_sector, .-mf_ultralight_poller_read_page_from_sector
	.section	.text.mf_ultralight_poller_write_page,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_write_page
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_write_page, %function
mf_ultralight_poller_write_page:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L60
.L67:
	mov	ip, #2
	.syntax unified
	sukima545:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	cmp	r2, #0
	beq	.L67
	movs	r3, #162
	ldr	r0, [r0, #8]
	strb	r3, [sp]
	strb	r1, [sp, #1]
	ldr	r3, [r2]	@ unaligned
	str	r3, [sp, #2]	@ unaligned
	movs	r2, #6
	mov	r1, sp
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	cmp	r0, #6
	beq	.L62
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	mf_ultralight_process_error
.L62:
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size
	cmp	r0, #4
	bne	.L66
	ldr	r0, [r4, #12]
	movs	r1, #10
	bl	bit_buffer_starts_with_byte
	cbnz	r0, .L65
.L66:
	movs	r0, #2
.L64:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L65:
	movs	r0, #0
	b	.L64
	.size	mf_ultralight_poller_write_page, .-mf_ultralight_poller_write_page
	.section	.rodata.mf_ultralight_poller_read_version.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Read Version failed: %zu\000"
	.section	.text.mf_ultralight_poller_read_version,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_version
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_version, %function
mf_ultralight_poller_read_version:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L69
.L75:
	mov	ip, #2
	.syntax unified
	sukima622:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	cmp	r1, #0
	beq	.L75
	movs	r3, #96
	ldr	r0, [r0, #8]
	strb	r3, [sp, #7]
	movs	r2, #1
	add	r1, sp, #7
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	mov	r5, r0
	cbz	r0, .L71
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_process_error
.L71:
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #8
	mov	r2, r0
	beq	.L72
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	ldr	r2, .L76
	ldr	r1, .L76+4
	mov	r3, r0
	movs	r0, #4
	bl	furi_log_print_format
	movs	r5, #2
.L74:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L72:
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	bit_buffer_write_bytes
	b	.L74
.L77:
	.align	2
.L76:
	.word	.LC3
	.word	.LC1
	.size	mf_ultralight_poller_read_version, .-mf_ultralight_poller_read_version
	.section	.text.mf_ultralight_poller_read_signature,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_signature
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_signature, %function
mf_ultralight_poller_read_signature:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L79
.L84:
	mov	ip, #2
	.syntax unified
	sukima706:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L79:
	cmp	r1, #0
	beq	.L84
	movs	r3, #60
	ldr	r0, [r0, #8]
	strh	r3, [sp, #4]	@ movhi
	movs	r2, #2
	add	r1, sp, #4
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	mov	r5, r0
	cbz	r0, .L81
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_process_error
.L81:
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #32
	mov	r2, r0
	bne	.L82
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	bit_buffer_write_bytes
.L83:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L82:
	movs	r5, #2
	b	.L83
	.size	mf_ultralight_poller_read_signature, .-mf_ultralight_poller_read_signature
	.section	.text.mf_ultralight_poller_read_counter,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_counter
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_counter, %function
mf_ultralight_poller_read_counter:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L86
.L91:
	mov	ip, #2
	.syntax unified
	sukima775:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
	cmp	r2, #0
	beq	.L91
	movs	r3, #57
	ldr	r0, [r0, #8]
	strb	r1, [sp, #5]
	movs	r2, #2
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	mov	r5, r0
	cbz	r0, .L88
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_process_error
.L88:
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #3
	mov	r2, r0
	bne	.L89
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	bit_buffer_write_bytes
.L90:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L89:
	movs	r5, #2
	b	.L90
	.size	mf_ultralight_poller_read_counter, .-mf_ultralight_poller_read_counter
	.section	.text.mf_ultralight_poller_read_tearing_flag,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_tearing_flag
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_tearing_flag, %function
mf_ultralight_poller_read_tearing_flag:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L93
.L98:
	mov	ip, #2
	.syntax unified
	sukima845:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L93:
	cmp	r2, #0
	beq	.L98
	movs	r3, #62
	ldr	r0, [r0, #8]
	strb	r1, [sp, #5]
	movs	r2, #2
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #8]
	ldr	r0, [r4]
	movw	r3, #60000
	bl	iso14443_3a_poller_send_standard_frame
	mov	r5, r0
	cbz	r0, .L95
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_process_error
.L95:
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	mov	r2, r0
	bne	.L96
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	bit_buffer_write_bytes
.L97:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L96:
	movs	r5, #2
	b	.L97
	.size	mf_ultralight_poller_read_tearing_flag, .-mf_ultralight_poller_read_tearing_flag
	.section	.rodata.CSWTCH.2,"a"
	.type	CSWTCH.2, %object
	.size	CSWTCH.2, 8
CSWTCH.2:
	.byte	0
	.byte	1
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	4
