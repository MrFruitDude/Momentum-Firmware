@ Main firmware build of lib/nfc/protocols/iso14443_3a/iso14443_3a_poller_i.c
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
	.file	"iso14443_3a_poller_i.c"
	.text
	.section	.text.iso14443_3a_poller_standard_frame_exchange,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_standard_frame_exchange, %function
iso14443_3a_poller_standard_frame_exchange:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r2
	mov	r7, r3
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	ldr	r0, [r4, #32]
	bl	bit_buffer_get_capacity_bytes
	mov	r1, r5
	ldr	r0, [r4, #32]
	bl	bit_buffer_copy
	ldr	r1, [r4, #32]
	movs	r0, #0
	bl	iso14443_crc_append
	ldrd	r1, r2, [r4, #32]
	ldr	r0, [r4]
	mov	r3, r7
	bl	nfc_poller_trx
	mov	r5, r0
	cbz	r0, .L2
	cmp	r0, #2
	ite	ne
	movne	r5, #1
	moveq	r5, #7
.L3:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L2:
	mov	r0, r6
	bl	bit_buffer_get_capacity_bytes
	mov	r7, r0
	ldr	r0, [r4, #36]
	bl	bit_buffer_get_size_bytes
	cmp	r7, r0
	bcc	.L5
	ldr	r1, [r4, #36]
	mov	r0, r6
	bl	bit_buffer_copy
	ldr	r1, [r4, #36]
	mov	r0, r5
	bl	iso14443_crc_check
	cbz	r0, .L6
	mov	r0, r6
	bl	iso14443_crc_trim
	b	.L3
.L5:
	movs	r5, #3
	b	.L3
.L6:
	movs	r5, #6
	b	.L3
	.size	iso14443_3a_poller_standard_frame_exchange, .-iso14443_3a_poller_standard_frame_exchange
	.section	.text.iso14443_3a_poller_check_presence,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_check_presence
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_check_presence, %function
iso14443_3a_poller_check_presence:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L8
.L13:
	mov	ip, #2
	.syntax unified
	sukima85:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L13
	ldr	r2, [r4, #36]
	movw	r3, #1172
	movs	r1, #0
	bl	nfc_iso14443a_poller_trx_short_frame
	cbz	r0, .L10
	cmp	r0, #2
	ite	ne
	movne	r0, #1
	moveq	r0, #7
.L11:
	pop	{r4, pc}
.L10:
	ldr	r0, [r4, #36]
	bl	bit_buffer_get_size_bytes
	subs	r0, r0, #2
	it	ne
	movne	r0, #1
	lsls	r0, r0, #2
	b	.L11
	.size	iso14443_3a_poller_check_presence, .-iso14443_3a_poller_check_presence
	.section	.text.iso14443_3a_poller_halt,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_halt
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_halt, %function
iso14443_3a_poller_halt:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L15
.L19:
	mov	ip, #2
	.syntax unified
	sukima134:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L19
	ldr	r0, [r0, #32]
	cmp	r0, #0
	beq	.L19
	movs	r3, #80
	add	r1, sp, #4
	movs	r2, #2
	strh	r3, [sp, #4]	@ movhi
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #32]
	movw	r3, #1172
	mov	r0, r4
	bl	iso14443_3a_poller_standard_frame_exchange
	movs	r0, #0
	strb	r0, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	iso14443_3a_poller_halt, .-iso14443_3a_poller_halt
	.section	.text.iso14443_3a_poller_txrx_custom_parity,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_txrx_custom_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_txrx_custom_parity, %function
iso14443_3a_poller_txrx_custom_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbnz	r0, .L21
.L30:
	mov	ip, #2
	.syntax unified
	sukima177:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	cmp	r1, #0
	beq	.L30
	cmp	r2, #0
	beq	.L30
	ldr	r0, [r0]
	bl	nfc_iso14443a_poller_trx_custom_parity
	cbz	r0, .L24
	cmp	r0, #2
	ite	ne
	movne	r0, #1
	moveq	r0, #7
.L24:
	pop	{r3, r4, r5, pc}
	.size	iso14443_3a_poller_txrx_custom_parity, .-iso14443_3a_poller_txrx_custom_parity
	.section	.text.iso14443_3a_poller_txrx,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_txrx
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_txrx, %function
iso14443_3a_poller_txrx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbnz	r0, .L32
.L41:
	mov	ip, #2
	.syntax unified
	sukima213:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	cmp	r1, #0
	beq	.L41
	cmp	r2, #0
	beq	.L41
	ldr	r0, [r0]
	bl	nfc_poller_trx
	cbz	r0, .L35
	cmp	r0, #2
	ite	ne
	movne	r0, #1
	moveq	r0, #7
.L35:
	pop	{r3, r4, r5, pc}
	.size	iso14443_3a_poller_txrx, .-iso14443_3a_poller_txrx
	.section	.text.iso14443_3a_poller_send_standard_frame,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_send_standard_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_send_standard_frame, %function
iso14443_3a_poller_send_standard_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbnz	r0, .L43
.L47:
	mov	ip, #2
	.syntax unified
	sukima250:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	cmp	r1, #0
	beq	.L47
	cmp	r2, #0
	beq	.L47
	pop	{r4, r5, r6, lr}
	b	iso14443_3a_poller_standard_frame_exchange
	.size	iso14443_3a_poller_send_standard_frame, .-iso14443_3a_poller_send_standard_frame
	.section	.rodata.iso14443_3a_poller_activate.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Wrong sens response size\000"
.LC1:
	.ascii	"ISO14443_3A\000"
@ Furi log format
.LC2:
	.ascii	"Sdd request failed: %d\000"
@ Furi log format
.LC3:
	.ascii	"Sdd response wrong length\000"
@ Furi log format
.LC4:
	.ascii	"Sel request failed: %d\000"
@ Furi log format
.LC5:
	.ascii	"Sel response wrong length\000"
@ Furi log format
.LC6:
	.ascii	"Sel resp: %02X\000"
@ Furi log format
.LC7:
	.ascii	"Col resolution complete\000"
	.section	.text.iso14443_3a_poller_activate,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_activate
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_activate, %function
iso14443_3a_poller_activate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L49
.L79:
	mov	ip, #2
	.syntax unified
	sukima278:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L79
	ldr	r3, [r0, #32]
	cmp	r3, #0
	beq	.L79
	ldr	r3, [r0, #36]
	cmp	r3, #0
	beq	.L79
	movs	r2, #23
	movs	r1, #0
	adds	r0, r0, #5
	bl	memset
	movs	r2, #14
	movs	r1, #0
	ldr	r0, [r4, #28]
	bl	memset
	ldr	r0, [r4, #32]
	bl	bit_buffer_reset
	ldr	r0, [r4, #36]
	bl	bit_buffer_reset
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cbz	r3, .L53
	mov	r0, r4
	bl	iso14443_3a_poller_halt
	movs	r3, #0
	strb	r3, [r4, #4]
.L53:
	ldr	r2, [r4, #36]
	ldr	r0, [r4]
	movw	r3, #1172
	movs	r1, #0
	bl	nfc_iso14443a_poller_trx_short_frame
	mov	r5, r0
	cmp	r0, #0
	bne	.L70
	ldr	r0, [r4, #36]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	mov	r2, r0
	beq	.L55
	ldr	r2, .L80
	ldr	r1, .L80+4
	movs	r0, #3
	bl	furi_log_print_format
	movs	r5, #4
.L71:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L55:
	ldr	r0, [r4, #36]
	ldr	r10, .L80+24
	ldr	r9, .L80+4
	ldr	fp, .L80+28
	adds	r1, r4, #6
	bl	bit_buffer_write_bytes
	ldr	r3, [r4, #28]
	ldrh	r2, [r4, #6]	@ unaligned
	strh	r2, [r3, #11]	@ unaligned
	movw	r3, #257
	strb	r5, [r4, #27]
	strh	r3, [r4, #4]	@ movhi
.L56:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L65
	cmp	r3, #3
	bne	.L71
	cmp	r6, #0
	beq	.L71
	ldr	r3, [r4, #28]
	mov	r1, r6
	add	r2, r3, #12
.L68:
	ldr	r0, [r3], #4	@ unaligned
	str	r0, [r1], #4	@ unaligned
	cmp	r3, r2
	bne	.L68
	ldrh	r3, [r3]	@ unaligned
	strh	r3, [r1]	@ unaligned
	b	.L71
.L65:
	ldrb	r8, [r4, #5]	@ zero_extendqisi2
	cmp	r8, #1
	bne	.L57
	ldr	r0, [r4, #32]
	movs	r1, #2
	bl	bit_buffer_set_size_bytes
	ldrb	r2, [r4, #27]	@ zero_extendqisi2
	ldr	r0, [r4, #32]
	lsls	r2, r2, #1
	subs	r2, r2, #109
	uxtb	r2, r2
	movs	r1, #0
	bl	bit_buffer_set_byte
	ldr	r0, [r4, #32]
	movs	r2, #32
	mov	r1, r8
	bl	bit_buffer_set_byte
	movw	r3, #1172
	ldrd	r1, r2, [r4, #32]
	ldr	r0, [r4]
	bl	nfc_iso14443a_poller_trx_sdd_frame
	mov	r3, r0
	cbz	r0, .L58
	ldr	r2, .L80+8
.L77:
	ldr	r1, .L80+4
	movs	r0, #2
	bl	furi_log_print_format
.L59:
	movs	r5, #2
	strb	r5, [r4, #4]
	b	.L71
.L58:
	ldr	r0, [r4, #36]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #5
	mov	r2, r0
	beq	.L60
	ldr	r2, .L80+12
.L76:
	ldr	r1, .L80+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L59
.L60:
	ldr	r0, [r4, #36]
	add	r1, r4, #14
	bl	bit_buffer_write_bytes
	movs	r3, #2
	strb	r3, [r4, #5]
	b	.L56
.L57:
	cmp	r8, #2
	bne	.L56
	ldrb	r3, [r4, #27]	@ zero_extendqisi2
	ldr	r0, [r4, #32]
	lsls	r3, r3, #1
	subs	r3, r3, #109
	strb	r3, [r4, #19]
	movs	r3, #112
	strb	r3, [r4, #20]
	ldr	r3, [r4, #14]	@ unaligned
	str	r3, [r4, #21]	@ unaligned
	ldrb	r3, [r4, #18]	@ zero_extendqisi2
	strb	r3, [r4, #25]
	movs	r2, #7
	add	r1, r4, #19
	bl	bit_buffer_copy_bytes
	movw	r3, #1172
	ldrd	r1, r2, [r4, #32]
	mov	r0, r4
	bl	iso14443_3a_poller_send_standard_frame
	mov	r3, r0
	cbz	r0, .L62
	ldr	r2, .L80+16
	b	.L77
.L62:
	ldr	r0, [r4, #36]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	mov	r7, r0
	beq	.L63
	ldr	r2, .L80+20
	b	.L76
.L63:
	mov	r2, r0
	add	r1, r4, #26
	ldr	r0, [r4, #36]
	bl	bit_buffer_write_bytes
	ldrb	r3, [r4, #26]	@ zero_extendqisi2
	mov	r2, r10
	mov	r1, r9
	movs	r0, #6
	bl	furi_log_print_format
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	cmp	r3, #136
	bne	.L64
	ldr	r3, [r4, #28]
	ldrh	r0, [r4, #22]	@ unaligned
	ldrb	r2, [r3, #10]	@ zero_extendqisi2
	strh	r0, [r3, r2]	@ unaligned
	adds	r1, r3, r2
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	strb	r3, [r1, #2]
	ldr	r2, [r4, #28]
	ldrb	r3, [r2, #10]	@ zero_extendqisi2
	adds	r3, r3, #3
	strb	r3, [r2, #10]
	ldrb	r3, [r4, #27]	@ zero_extendqisi2
	strb	r7, [r4, #5]
	adds	r3, r3, #1
	strb	r3, [r4, #27]
	b	.L56
.L64:
	mov	r2, fp
	mov	r1, r9
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r3, [r4, #28]
	ldrb	r2, [r4, #26]	@ zero_extendqisi2
	strb	r2, [r3, #13]
	ldrb	r2, [r3, #10]	@ zero_extendqisi2
	ldr	r1, [r4, #21]	@ unaligned
	str	r1, [r3, r2]	@ unaligned
	ldr	r2, [r4, #28]
	ldrb	r3, [r2, #10]	@ zero_extendqisi2
	adds	r3, r3, #4
	strb	r3, [r2, #10]
	movw	r3, #771
	strh	r3, [r4, #4]	@ movhi
	b	.L56
.L70:
	movs	r5, #1
	b	.L71
.L81:
	.align	2
.L80:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	iso14443_3a_poller_activate, .-iso14443_3a_poller_activate
