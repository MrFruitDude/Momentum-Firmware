@ Main firmware build of lib/nfc/protocols/emv/emv_poller_i.c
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
	.file	"emv_poller_i.c"
	.text
	.section	.rodata.emv_response_error.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	" Wrong length. Read %02X bytes\000"
.LC2:
	.ascii	"EMVPoller\000"
@ Furi log format
.LC3:
	.ascii	" Bytes available: %02X\000"
@ Furi log format
.LC4:
	.ascii	" Error/warning code: %02X %02X\000"
	.section	.text.emv_response_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_response_error, %function
emv_response_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #2
	push	{r0, r1, r2, lr}
	mov	r3, r0
	bne	.L7
	ldrb	r2, [r0]	@ zero_extendqisi2
	lsrs	r0, r2, #4
	cmp	r0, #6
	bne	.L7
	cmp	r2, #97
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	beq	.L3
	cmp	r2, #108
	bne	.L4
	ldr	r2, .L9
.L8:
	ldr	r1, .L9+4
	bl	furi_log_print_format
.L5:
	movs	r0, #1
.L2:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L3:
	ldr	r2, .L9+8
	b	.L8
.L4:
	str	r3, [sp]
	ldr	r1, .L9+4
	mov	r3, r2
	ldr	r2, .L9+12
	bl	furi_log_print_format
	b	.L5
.L7:
	movs	r0, #0
	b	.L2
.L10:
	.align	2
.L9:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	emv_response_error, .-emv_response_error
	.section	.rodata.emv_parse_tag.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	" 2-byte TLV EMV tag: %x\000"
@ Furi log format
.LC6:
	.ascii	" 1-byte TLV EMV tag: %x\000"
@ Furi log format
.LC7:
	.ascii	" 2-byte TLV length: %d\000"
@ Furi log format
.LC8:
	.ascii	" 1-byte TLV length: %d\000"
	.section	.text.emv_parse_tag,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_parse_tag, %function
emv_parse_tag:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r9, [sp, #40]
	ldrb	r4, [r9]	@ zero_extendqisi2
	mov	r10, r0
	ldrb	fp, [r0, r4]	@ zero_extendqisi2
	mov	r8, r2
	mov	r7, r3
	mov	r5, r4
	bl	emv_response_error
	cmp	r0, #0
	bne	.L17
	and	fp, fp, #31
	cmp	fp, #31
	ldrb	r6, [r10, r4]	@ zero_extendqisi2
	bne	.L13
	add	r5, r5, r10
	adds	r4, r4, #1
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
	ldr	r2, .L20
	orr	r6, r3, r6, lsl #8
	uxtb	r4, r4
	mov	r3, r6
.L18:
	adds	r5, r4, #1
	uxtb	r5, r5
	ldr	r1, .L20+4
	movs	r0, #6
	bl	furi_log_print_format
	ldrsb	r3, [r10, r5]
	ldrb	fp, [r10, r5]	@ zero_extendqisi2
	ldr	r1, .L20+4
	cmp	r3, #0
	itt	lt
	addlt	r4, r4, #2
	uxtblt	r5, r4
	mov	r0, #6
	ittet	lt
	ldrblt	fp, [r10, r5]	@ zero_extendqisi2
	ldrlt	r2, .L20+8
	ldrge	r2, .L20+12
	movlt	r3, fp
	it	ge
	movge	r3, fp
	adds	r5, r5, #1
	bl	furi_log_print_format
	strb	r5, [r9]
	movs	r0, #1
	strh	r6, [r8]	@ movhi
	strb	fp, [r7]
.L12:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L13:
	ldr	r2, .L20+16
	mov	r3, r6
	b	.L18
.L17:
	movs	r0, #0
	b	.L12
.L21:
	.align	2
.L20:
	.word	.LC5
	.word	.LC2
	.word	.LC7
	.word	.LC8
	.word	.LC6
	.size	emv_parse_tag, .-emv_parse_tag
	.section	.rodata.emv_trace.str1.1,"aMS",%progbits,1
@ Furi log format
.LC9:
	.ascii	"%s\000"
.LC10:
	.ascii	"TX: \000"
.LC11:
	.ascii	"%02X \000"
.LC12:
	.ascii	"\015\012RX: \000"
.LC13:
	.ascii	"\015\000"
	.section	.text.emv_trace,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_trace, %function
emv_trace:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r1
	bl	furi_log_get_level
	cmp	r0, #6
	bne	.L22
	mov	r3, r5
	ldr	r2, .L28
	ldr	r1, .L28+4
	ldr	r7, .L28+8
	bl	furi_log_print_format
	ldr	r0, .L28+12
	bl	printf
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_size_bytes
	movs	r5, #0
	mov	r6, r0
.L24:
	cmp	r6, r5
	bne	.L25
	ldr	r0, .L28+16
	ldr	r7, .L28+8
	bl	printf
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	movs	r5, #0
	mov	r6, r0
.L26:
	cmp	r6, r5
	bne	.L27
	pop	{r3, r4, r5, r6, r7, lr}
	ldr	r0, .L28+20
	b	puts
.L25:
	mov	r1, r5
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_byte
	mov	r1, r0
	mov	r0, r7
	bl	printf
	adds	r5, r5, #1
	b	.L24
.L27:
	mov	r1, r5
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_byte
	mov	r1, r0
	mov	r0, r7
	bl	printf
	adds	r5, r5, #1
	b	.L26
.L22:
	pop	{r3, r4, r5, r6, r7, pc}
.L29:
	.align	2
.L28:
	.word	.LC9
	.word	.LC2
	.word	.LC11
	.word	.LC10
	.word	.LC12
	.word	.LC13
	.size	emv_trace, .-emv_trace
	.section	.rodata.emv_decode_tlv_tag.isra.0.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"\015\012\000"
@ Furi log format
.LC15:
	.ascii	"found EMV_TAG_TRACK_1_EQUIV %x : %s\000"
@ Furi log format
.LC16:
	.ascii	"found EMV_TAG_TRACK_2 %X\000"
@ Furi log format
.LC17:
	.ascii	"found EMV_TAG_TRACK_2 %X : %s\000"
@ Furi log format
.LC18:
	.ascii	"found EMV_TAG_CARDHOLDER_NAME %x: %s\000"
@ Furi log format
.LC19:
	.ascii	"found EMV_TAG_LOG_ENTRY %x: sfi 0x%x, r"
	.ascii	"ecords %d\000"
@ Furi log format
.LC20:
	.ascii	"found EMV_TAG_PIN_TRY_COUNTER %x: %d\000"
	.section	.text.emv_decode_tlv_tag.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_decode_tlv_tag.isra.0, %function
emv_decode_tlv_tag.isra.0:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r9, .L99+36
	mov	r6, r1
	mov	r4, r2
	sub	sp, sp, #88
	mov	r5, r0
	mov	r7, r3
	mov	r8, #22
	movw	r1, #40758
	movw	r2, #670
.L31:
	ldrh	r3, [r9, #4]
	cmp	r3, r6
	bne	.L33
	cmp	r6, r1
	ldrh	r3, [r9, #6]
	bne	.L34
	ldrb	r0, [r7, #54]	@ zero_extendqisi2
	cbnz	r0, .L35
	add	r8, r7, r3
	subs	r3, r3, #56
	cmp	r3, #31
	bls	.L36
.L37:
	cmp	r6, #79
	bne	.L38
	cmp	r4, #16
	bhi	.L30
	ldrb	r3, [r9, #11]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L41
	cmp	r4, r3
	bcc	.L41
.L98:
	mov	ip, #2
	.syntax unified
	sukima291:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	subs	r8, r8, #1
	add	r9, r9, #12
	bne	.L31
	movw	r3, #40727
	cmp	r6, r3
	beq	.L56
	bhi	.L57
	cmp	r6, #87
	beq	.L58
	movw	r3, #24352
	cmp	r6, r3
	beq	.L59
	cmp	r6, #86
	beq	.L60
.L30:
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L35:
	cmp	r3, r2
	beq	.L33
	add	r8, r7, r3
	subs	r3, r3, #56
	cmp	r3, #31
	bls	.L36
.L38:
	ldrb	r3, [r9, #11]	@ zero_extendqisi2
	cbz	r3, .L45
	cmp	r4, r3
	bcs	.L98
.L45:
	cmp	r6, #130
	bne	.L41
	cmp	r4, #2
	beq	.L41
	b	.L98
.L34:
	add	r8, r7, r3
	subs	r3, r3, #56
	cmp	r3, #31
	bhi	.L39
.L36:
	ldrb	r3, [r7, #53]	@ zero_extendqisi2
	add	r8, r8, r3, lsl #5
.L39:
	cmp	r6, #128
	bne	.L37
	ldrb	r3, [r9, #11]	@ zero_extendqisi2
	subs	r4, r4, #2
	adds	r5, r5, #2
	uxtb	r4, r4
	cmp	r3, #0
	bne	.L40
.L41:
	ldrb	r3, [r9, #10]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L46
	ldrb	r3, [r5]	@ zero_extendqisi2
	strb	r3, [r8, #2]
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
	strb	r3, [r8, #1]
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	strb	r3, [r8]
.L47:
	ldrh	r3, [r9, #8]
	cbz	r3, .L49
	strb	r4, [r7, r3]
.L49:
	ldrb	r3, [r9, #10]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L50
	movs	r3, #0
	strb	r3, [r8, r4]
	mov	r3, r8
.L51:
	ldr	r2, [r9]
	cbz	r2, .L52
	str	r3, [sp]
	ldr	r1, .L99
	mov	r3, r6
	movs	r0, #6
	bl	furi_log_print_format
.L52:
	ldrb	r3, [r9, #10]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L30
	ldr	r5, .L99+4
	add	r4, r4, r8
.L54:
	cmp	r4, r8
	bne	.L55
	ldr	r1, .L99+8
	movs	r0, #6
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_log_print_raw_format
.L46:
	cmp	r3, #5
	bne	.L48
	ldrh	r3, [r5]	@ unaligned
	rev16	r3, r3
	strh	r3, [r8]	@ movhi
	b	.L47
.L48:
	mov	r2, r4
	mov	r1, r5
	mov	r0, r8
	bl	memcpy
	b	.L47
.L50:
	cmp	r3, #1
	ite	eq
	ldrbeq	r3, [r8]	@ zero_extendqisi2
	movne	r3, r4
	b	.L51
.L55:
	ldrb	r2, [r8], #1	@ zero_extendqisi2
	mov	r1, r5
	movs	r0, #6
	bl	furi_log_print_raw_format
	b	.L54
.L57:
	movw	r3, #40781
	cmp	r6, r3
	beq	.L61
	movw	r3, #40811
	cmp	r6, r3
	bne	.L30
.L58:
	mov	r3, r6
	ldr	r2, .L99+12
	ldr	r1, .L99
	movs	r0, #6
	bl	furi_log_print_format
	mov	r8, #1
	adds	r3, r5, #2
.L62:
	cmp	r8, r4
	bge	.L66
	mov	r10, r3
	add	r9, r8, #1
	ldrb	r2, [r10]	@ zero_extendqisi2
	cmp	r2, #208
	add	r3, r3, #1
	bls	.L63
	mov	r2, r9
	mov	r1, r5
	addw	r0, r7, #647
	bl	memcpy
	strb	r9, [r7, #657]
	add	r2, r8, #2
	ldrb	r3, [r10]	@ zero_extendqisi2
	ldrb	r1, [r5, r2]	@ zero_extendqisi2
	lsls	r3, r3, #4
	orr	r3, r3, r1, lsr #4
	strb	r3, [r7, #660]
	add	r8, r8, r5
	ldrb	r3, [r5, r2]	@ zero_extendqisi2
	ldrb	r1, [r8, #3]	@ zero_extendqisi2
	lsls	r3, r3, #4
	orr	r3, r3, r1, lsr #4
	strb	r3, [r7, #659]
.L66:
	add	r1, sp, #8
	add	r4, r4, r5
	movs	r3, #0
	mov	r7, r1
.L64:
	cmp	r5, r4
	beq	.L68
	ldrb	r2, [r5], #1	@ zero_extendqisi2
	lsrs	r0, r2, #4
	adds	r0, r0, #48
	and	r2, r2, #15
	cmp	r0, #63
	add	r2, r2, #48
	strb	r0, [r1]
	bne	.L67
	adds	r3, r3, #1
	uxtb	r3, r3
.L68:
	adds	r3, r3, #88
	add	r3, sp, r3
	movs	r2, #0
	strb	r2, [r3, #-80]
	ldr	r2, .L99+16
	str	r7, [sp]
	mov	r3, r6
	b	.L97
.L60:
	add	r3, sp, #8
	mov	r2, r4
	mov	r0, r3
	mov	r1, r5
	bl	memcpy
	add	r2, r4, #88
	add	r4, sp, r2
	ldr	r2, .L99+20
	strb	r8, [r4, #-80]
	mov	r3, r6
	str	r0, [sp]
.L97:
	ldr	r1, .L99
	movs	r0, #6
	bl	furi_log_print_format
	b	.L30
.L63:
	mov	r8, r9
	b	.L62
.L67:
	adds	r3, r3, #2
	cmp	r2, #63
	strb	r2, [r1, #1]
	uxtb	r3, r3
	add	r1, r1, #2
	bne	.L64
	b	.L68
.L59:
	addw	r6, r7, #622
	mov	r0, r6
	bl	strlen
	cmp	r0, r4
	bhi	.L30
	mov	r2, r4
	mov	r1, r5
	mov	r0, r6
	bl	memcpy
	adds	r3, r7, r4
	strb	r8, [r3, #622]
	addw	r3, r7, #621
.L70:
	cmp	r4, r8
	bls	.L72
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	cmp	r2, #32
	bne	.L71
	add	r8, r8, r7
	movs	r3, #0
	strb	r3, [r8, #622]
.L72:
	ldr	r2, .L99+24
	str	r6, [sp]
	movw	r3, #24352
	b	.L97
.L71:
	add	r8, r8, #1
	b	.L70
.L61:
	ldrb	r3, [r5]	@ zero_extendqisi2
	strb	r3, [r7]
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
	strb	r2, [r7, #1]
	ldr	r1, .L99
	strd	r3, r2, [sp]
	movs	r0, #6
	ldr	r2, .L99+28
	mov	r3, r6
	bl	furi_log_print_format
	b	.L30
.L56:
	ldrb	r3, [r5]	@ zero_extendqisi2
	strb	r3, [r7, #668]
	ldr	r2, .L99+32
	str	r3, [sp]
	mov	r3, r6
	b	.L97
.L40:
	cmp	r3, r4
	bhi	.L41
	b	.L98
.L100:
	.align	2
.L99:
	.word	.LC2
	.word	.LC11
	.word	.LC14
	.word	.LC16
	.word	.LC17
	.word	.LC15
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	emv_tag_items
	.size	emv_decode_tlv_tag.isra.0, .-emv_decode_tlv_tag.isra.0
	.section	.rodata.emv_decode_response_tlv.str1.1,"aMS",%progbits,1
@ Furi log format
.LC21:
	.ascii	"Constructed TLV %x\000"
@ Furi log format
.LC22:
	.ascii	"Failed to decode response for %x\000"
	.section	.text.emv_decode_response_tlv,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_decode_response_tlv, %function
emv_decode_response_tlv:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	movs	r4, #0
	mov	r5, r0
	mov	r6, r1
	mov	fp, r2
	strb	r4, [sp, #20]
	strh	r4, [sp, #22]	@ movhi
	strb	r4, [sp, #21]
.L102:
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	cmp	r3, r6
	bcc	.L106
.L103:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L106:
	ldrb	r3, [r5, r3]	@ zero_extendqisi2
	str	r3, [sp, #12]
	add	r3, sp, #20
	str	r3, [sp]
	add	r2, sp, #22
	add	r3, sp, #21
	mov	r1, r6
	mov	r0, r5
	bl	emv_parse_tag
	mov	r4, r0
	cmp	r0, #0
	beq	.L103
	ldr	r3, [sp, #12]
	ldrb	r7, [sp, #20]	@ zero_extendqisi2
	ldrh	r9, [sp, #22]
	ldrb	r8, [sp, #21]	@ zero_extendqisi2
	lsls	r3, r3, #26
	add	r10, r5, r7
	bpl	.L104
	ldr	r2, .L110
	ldr	r1, .L110+4
	movs	r0, #6
	mov	r3, r9
	bl	furi_log_print_format
	mov	r2, fp
	mov	r1, r8
	mov	r0, r10
	bl	emv_decode_response_tlv
	cbnz	r0, .L105
	ldr	r2, .L110+8
	ldr	r1, .L110+4
	mov	r3, r9
	movs	r0, #6
	bl	furi_log_print_format
.L105:
	add	r7, r7, r8
	strb	r7, [sp, #20]
	b	.L102
.L104:
	mov	r3, fp
	mov	r2, r8
	mov	r1, r9
	mov	r0, r10
	bl	emv_decode_tlv_tag.isra.0
	b	.L105
.L111:
	.align	2
.L110:
	.word	.LC21
	.word	.LC2
	.word	.LC22
	.size	emv_decode_response_tlv, .-emv_decode_response_tlv
	.section	.rodata.emv_poller_req_get_data.str1.1,"aMS",%progbits,1
@ Furi log format
.LC23:
	.ascii	"Get data for tag 0x%x\000"
.LC24:
	.ascii	"Get log data answer:\000"
@ Furi log format
.LC25:
	.ascii	"Failed to get data, error %u\000"
@ Furi log format
.LC26:
	.ascii	"Failed to parse get data\000"
	.section	.text.emv_poller_req_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_req_get_data, %function
emv_poller_req_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	mov	r5, r1
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #128
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #202
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #159
	bl	bit_buffer_append_byte
	uxtb	r1, r5
	ldr	r0, [r4, #12]
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	bit_buffer_append_byte
	mov	r3, r5
	ldr	r2, .L116
	ldr	r1, .L116+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	ldr	r1, .L116+8
	mov	r5, r0
	mov	r0, r4
	bl	emv_trace
	cbz	r5, .L113
	ldr	r2, .L116+12
	ldr	r1, .L116+4
	mov	r3, r5
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #3
	bls	.L114
.L115:
	movs	r5, #2
.L114:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L113:
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_data
	mov	r6, r0
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	ldr	r2, [r4, #8]
	uxtb	r1, r0
	adds	r2, r2, #8
	mov	r0, r6
	bl	emv_decode_response_tlv
	cmp	r0, #0
	bne	.L114
	ldr	r2, .L116+16
	ldr	r1, .L116+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L115
.L117:
	.align	2
.L116:
	.word	.LC23
	.word	.LC2
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.size	emv_poller_req_get_data, .-emv_poller_req_get_data
	.section	.text.emv_process_error,"ax",%progbits
	.align	1
	.global	emv_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_process_error, %function
emv_process_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #4
	it	cs
	movcs	r0, #2
	bx	lr
	.size	emv_process_error, .-emv_process_error
	.section	.rodata.emv_poller_select_ppse.str1.1,"aMS",%progbits,1
@ Furi log format
.LC28:
	.ascii	"Send select PPSE\000"
@ Furi log format
.LC29:
	.ascii	"Failed select PPSE\000"
.LC30:
	.ascii	"Select PPSE answer:\000"
@ Furi log format
.LC31:
	.ascii	"Failed to parse application\000"
	.section	.text.emv_poller_select_ppse,"ax",%progbits
	.align	1
	.global	emv_poller_select_ppse
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_select_ppse, %function
emv_poller_select_ppse:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r3, .L127
	sub	sp, sp, #28
	add	r2, sp, #4
	mov	r4, r0
	add	r7, r3, #16
	mov	r6, r2
.L122:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r5, r2
	stmia	r5!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, r7
	mov	r2, r5
	bne	.L122
	ldr	r0, [r3]	@ unaligned
	str	r0, [r5]
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r2, #20
	mov	r1, r6
	bl	bit_buffer_copy_bytes
	ldr	r2, .L127+4
	ldr	r1, .L127+8
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	mov	r5, r0
	cbz	r0, .L123
	ldr	r2, .L127+12
	ldr	r1, .L127+8
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #3
	bls	.L124
.L125:
	movs	r5, #2
.L124:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L123:
	ldr	r1, .L127+16
	mov	r0, r4
	bl	emv_trace
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_data
	mov	r6, r0
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	ldr	r2, [r4, #8]
	uxtb	r1, r0
	adds	r2, r2, #8
	mov	r0, r6
	bl	emv_decode_response_tlv
	cmp	r0, #0
	bne	.L124
	ldr	r2, .L127+20
	ldr	r1, .L127+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L125
.L128:
	.align	2
.L127:
	.word	.LANCHOR0
	.word	.LC28
	.word	.LC2
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.size	emv_poller_select_ppse, .-emv_poller_select_ppse
	.section	.rodata.emv_poller_select_application.str1.1,"aMS",%progbits,1
@ Furi log format
.LC32:
	.ascii	"Start application\000"
.LC33:
	.ascii	"Start application answer:\000"
@ Furi log format
.LC34:
	.ascii	"Failed to read PAN or PDOL\000"
	.section	.text.emv_poller_select_application,"ax",%progbits
	.align	1
	.global	emv_poller_select_application
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_select_application, %function
emv_poller_select_application:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	ldr	r3, .L133
	ldr	r0, [r0, #12]
	str	r3, [sp, #4]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	movs	r2, #4
	add	r1, sp, r2
	ldr	r0, [r4, #12]
	bl	bit_buffer_copy_bytes
	ldr	r3, [r4, #8]
	ldr	r0, [r4, #12]
	ldrb	r1, [r3, #593]	@ zero_extendqisi2
	bl	bit_buffer_append_byte
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #12]
	ldrb	r2, [r1, #593]	@ zero_extendqisi2
	addw	r1, r1, #577
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	bit_buffer_append_byte
	ldr	r2, .L133+4
	ldr	r1, .L133+8
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	ldr	r1, .L133+12
	mov	r5, r0
	mov	r0, r4
	bl	emv_trace
	cbz	r5, .L130
	ldr	r2, .L133+16
	ldr	r1, .L133+8
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #3
	bls	.L131
.L132:
	movs	r5, #2
.L131:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L130:
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_data
	mov	r6, r0
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	ldr	r2, [r4, #8]
	uxtb	r1, r0
	adds	r2, r2, #8
	mov	r0, r6
	bl	emv_decode_response_tlv
	cmp	r0, #0
	bne	.L131
	ldr	r2, .L133+20
	ldr	r1, .L133+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L132
.L134:
	.align	2
.L133:
	.word	304128
	.word	.LC32
	.word	.LC2
	.word	.LC33
	.word	.LC34
	.word	.LC31
	.size	emv_poller_select_application, .-emv_poller_select_application
	.section	.rodata.emv_poller_get_processing_options.str1.1,"aMS",%progbits,1
@ Furi log format
.LC35:
	.ascii	"Parsing PDOL failed at 0x%x\000"
@ Furi log format
.LC36:
	.ascii	"Get proccessing options\000"
.LC37:
	.ascii	"Get processing options answer:\000"
@ Furi log format
.LC38:
	.ascii	"Failed to get processing options, error"
	.ascii	" %u\000"
@ Furi log format
.LC39:
	.ascii	"Failed to parse processing options\000"
	.section	.text.emv_poller_get_processing_options,"ax",%progbits
	.align	1
	.global	emv_poller_get_processing_options
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_get_processing_options, %function
emv_poller_get_processing_options:
	@ args = 0, pretend = 0, frame = 264
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #272
	movw	r3, #43136
	ldr	r0, [r0, #12]
	str	r3, [sp, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r2, #4
	add	r1, sp, #12
	bl	bit_buffer_copy_bytes
	ldr	r1, .L148
	mov	r2, #256
	add	r0, sp, #16
	bl	memcpy
	add	r6, sp, #9
	ldr	r7, [r4, #8]
	movs	r3, #0
	strh	r3, [sp, #10]	@ movhi
	strb	r3, [sp, #8]
	strb	r3, [r6]
	addw	r8, r7, #683
.L141:
	ldrb	r1, [r7, #682]	@ zero_extendqisi2
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, r1
	bcs	.L138
	str	r6, [sp]
	add	r3, sp, #8
	add	r2, sp, #10
	mov	r0, r8
	bl	emv_parse_tag
	mov	r5, r0
	cmp	r0, #0
	bne	.L137
	ldrb	r3, [r6]	@ zero_extendqisi2
	ldr	r2, .L148+4
	ldr	r1, .L148+8
	movs	r0, #6
	bl	furi_log_print_format
	strb	r5, [sp, #16]
.L138:
	ldrb	r1, [sp, #16]	@ zero_extendqisi2
	ldr	r0, [r4, #12]
	adds	r1, r1, #2
	uxtb	r1, r1
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #131
	bl	bit_buffer_append_byte
	ldrb	r1, [sp, #16]	@ zero_extendqisi2
	ldr	r0, [r4, #12]
	bl	bit_buffer_append_byte
	ldrb	r2, [sp, #16]	@ zero_extendqisi2
	ldr	r0, [r4, #12]
	add	r1, sp, #17
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	bit_buffer_append_byte
	ldr	r2, .L148+12
	ldr	r1, .L148+8
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	ldr	r1, .L148+16
	mov	r5, r0
	mov	r0, r4
	bl	emv_trace
	cmp	r5, #0
	beq	.L144
	ldr	r2, .L148+20
	ldr	r1, .L148+8
	mov	r3, r5
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #3
	bls	.L145
.L146:
	movs	r5, #2
.L145:
	mov	r0, r5
	add	sp, sp, #272
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L137:
	ldrb	r0, [sp, #16]	@ zero_extendqisi2
	ldrb	r5, [sp, #8]	@ zero_extendqisi2
	adds	r3, r0, r5
	cmp	r3, #254
	ble	.L139
	mov	ip, #2
	.syntax unified
	sukima1209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L139:
	ldrh	ip, [sp, #10]
	ldr	r2, .L148+24
	movs	r3, #0
.L142:
	ldr	r1, [r2], #4
	ldrh	lr, [r1]
	cmp	lr, ip
	bne	.L140
	add	r3, sp, #17
	add	r0, r0, r3
	mov	r2, r5
	adds	r1, r1, #2
	bl	memcpy
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	add	r3, r3, r5
	strb	r3, [sp, #16]
	b	.L141
.L140:
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #14
	bne	.L142
	add	r3, sp, #17
	mov	r2, r5
	add	r0, r0, r3
	movs	r1, #0
	bl	memset
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	add	r5, r5, r3
	strb	r5, [sp, #16]
	b	.L141
.L144:
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_data
	mov	r6, r0
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	ldr	r2, [r4, #8]
	uxtb	r1, r0
	adds	r2, r2, #8
	mov	r0, r6
	bl	emv_decode_response_tlv
	cmp	r0, #0
	bne	.L145
	ldr	r2, .L148+28
	ldr	r1, .L148+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L146
.L149:
	.align	2
.L148:
	.word	.LANCHOR0+20
	.word	.LC35
	.word	.LC2
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	pdol_values
	.word	.LC39
	.size	emv_poller_get_processing_options, .-emv_poller_get_processing_options
	.section	.rodata.emv_poller_read_sfi_record.str1.1,"aMS",%progbits,1
.LC40:
	.ascii	"SFI 0x%X record %d:\000"
@ Furi log format
.LC41:
	.ascii	"Failed to read SFI 0x%X record %d\000"
	.section	.text.emv_poller_read_sfi_record,"ax",%progbits
	.align	1
	.global	emv_poller_read_sfi_record
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_read_sfi_record, %function
emv_poller_read_sfi_record:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r7, r1
	mov	r8, r2
	bl	furi_string_alloc
	mov	r3, #45568
	strh	r3, [sp, #8]	@ movhi
	lsls	r3, r7, #3
	orr	r3, r3, #4
	mov	r6, r0
	strb	r3, [sp, #11]
	ldr	r0, [r4, #12]
	strb	r8, [sp, #10]
	movs	r3, #0
	strb	r3, [sp, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r2, #5
	add	r1, sp, #8
	bl	bit_buffer_copy_bytes
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	ldr	r1, .L156
	mov	r5, r0
	mov	r3, r8
	mov	r2, r7
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	emv_trace
	cbz	r5, .L151
	ldr	r2, .L156+4
	ldr	r1, .L156+8
	str	r8, [sp]
	mov	r3, r7
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #4
	it	cs
	movcs	r5, #2
.L151:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L157:
	.align	2
.L156:
	.word	.LC40
	.word	.LC41
	.word	.LC2
	.size	emv_poller_read_sfi_record, .-emv_poller_read_sfi_record
	.section	.rodata.emv_poller_read_afl.str1.1,"aMS",%progbits,1
@ Furi log format
.LC42:
	.ascii	"Search PAN in SFI\000"
@ Furi log format
.LC43:
	.ascii	"Failed to parse SFI 0x%X record %d\000"
@ Furi log format
.LC44:
	.ascii	"Bruteforce files 2-3\000"
	.section	.text.emv_poller_read_afl,"ax",%progbits
	.align	1
	.global	emv_poller_read_afl
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_read_afl, %function
emv_poller_read_afl:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r10, [r0, #8]
	sub	sp, sp, #28
	mov	r4, r0
	mov	r9, r1
	addw	r0, r10, #630
	ldrb	r8, [r10, #665]	@ zero_extendqisi2
	str	r2, [sp, #8]
	bl	strlen
	cmp	r9, #0
	bne	.L159
	ldrb	r3, [r10, #938]	@ zero_extendqisi2
	cbnz	r3, .L160
.L177:
	movs	r5, #0
.L182:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L160:
	subs	r8, r8, #0
	ldr	r2, .L185
	ldr	r1, .L185+4
	mov	r0, #5
	it	ne
	movne	r8, #1
	bl	furi_log_print_format
	mov	r7, r10
	mov	r5, r9
	mov	fp, #1
.L162:
	ldr	r3, [r4, #8]
	ldrb	r2, [r3, #938]	@ zero_extendqisi2
	sub	r3, r7, r10
	cmp	r2, r3
	bhi	.L169
	cmp	r8, #0
	beq	.L182
	b	.L177
.L169:
	ldrb	r9, [r7, #939]	@ zero_extendqisi2
	ldrb	r3, [r7, #941]	@ zero_extendqisi2
	str	r3, [sp, #20]
	lsr	r9, r9, #3
	sub	r3, r9, #2
	lsls	r3, r3, #3
	ldrb	r6, [r7, #940]	@ zero_extendqisi2
	str	r3, [sp, #12]
.L163:
	ldr	r3, [sp, #20]
	cmp	r6, r3
	bls	.L168
.L165:
	adds	r7, r7, #4
	cmp	r8, #0
	beq	.L162
	b	.L177
.L168:
	cmp	r9, #3
	bhi	.L164
	cmp	r6, #5
	bhi	.L164
	ldr	r3, [sp, #12]
	ldr	r2, [sp, #8]
	adds	r3, r6, r3
	ldrh	r2, [r2]
	lsl	r3, fp, r3
	orrs	r3, r3, r2
	ldr	r2, [sp, #8]
	strh	r3, [r2]	@ movhi
.L164:
	mov	r2, r6
	mov	r1, r9
	mov	r0, r4
	bl	emv_poller_read_sfi_record
	mov	r5, r0
	cmp	r0, #0
	bne	.L165
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_data
	str	r0, [sp, #16]
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	ldr	r2, [r4, #8]
	uxtb	r1, r0
	adds	r2, r2, #8
	ldr	r0, [sp, #16]
	bl	emv_decode_response_tlv
	cbnz	r0, .L166
	ldr	r2, .L185+8
	ldr	r1, .L185+4
	str	r6, [sp]
	mov	r3, r9
	movs	r0, #6
	bl	furi_log_print_format
	movs	r5, #2
.L166:
	ldr	r3, [r4, #8]
	ldrb	r3, [r3, #665]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L177
	adds	r6, r6, #1
	uxtb	r6, r6
	b	.L163
.L159:
	subs	r6, r0, #0
	ldr	r2, .L185+12
	ldr	r1, .L185+4
	mov	r0, #6
	it	ne
	movne	r6, #1
	bl	furi_log_print_format
	mov	fp, #2
	movs	r5, #0
.L171:
	lsl	r10, fp, #3
	uxtb	r3, fp
	sub	r10, r10, #16
	movs	r7, #1
	str	r3, [sp, #16]
.L175:
	ldr	r3, [sp, #8]
	ldrh	r2, [r3]
	add	r1, r10, r7
	asrs	r2, r2, r1
	lsls	r3, r2, #31
	bmi	.L172
	ldr	r1, [sp, #16]
	uxtb	r2, r7
	mov	r0, r4
	bl	emv_poller_read_sfi_record
	mov	r5, r0
	cbnz	r0, .L173
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_data
	str	r0, [sp, #12]
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	ldr	r2, [r4, #8]
	uxtb	r1, r0
	adds	r2, r2, #8
	ldr	r0, [sp, #12]
	bl	emv_decode_response_tlv
	cbnz	r0, .L174
	ldr	r2, .L185+8
	ldr	r1, .L185+4
	str	r7, [sp]
	mov	r3, fp
	movs	r0, #6
	bl	furi_log_print_format
	movs	r5, #2
.L174:
	ldr	r2, [r4, #8]
	ldrb	r2, [r2, #630]	@ zero_extendqisi2
	cmp	r2, #0
	it	ne
	movne	r6, r9
.L172:
	adds	r7, r7, #1
	cmp	r7, #6
	bne	.L175
.L173:
	cmp	fp, #2
	bne	.L184
	mov	fp, #3
	b	.L171
.L184:
	cmp	r6, #0
	bne	.L177
	b	.L182
.L186:
	.align	2
.L185:
	.word	.LC42
	.word	.LC2
	.word	.LC43
	.word	.LC44
	.size	emv_poller_read_afl, .-emv_poller_read_afl
	.section	.text.emv_poller_get_pin_try_counter,"ax",%progbits
	.align	1
	.global	emv_poller_get_pin_try_counter
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_get_pin_try_counter, %function
emv_poller_get_pin_try_counter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r1, #40727
	b	emv_poller_req_get_data
	.size	emv_poller_get_pin_try_counter, .-emv_poller_get_pin_try_counter
	.section	.text.emv_poller_get_last_online_atc,"ax",%progbits
	.align	1
	.global	emv_poller_get_last_online_atc
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_get_last_online_atc, %function
emv_poller_get_last_online_atc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r1, #40723
	b	emv_poller_req_get_data
	.size	emv_poller_get_last_online_atc, .-emv_poller_get_last_online_atc
	.section	.rodata.emv_poller_read_log_entry.str1.1,"aMS",%progbits,1
@ Furi log format
.LC45:
	.ascii	"Read Transaction logs\000"
@ Furi log format
.LC46:
	.ascii	"Failed to parse log SFI 0x%X record %d\000"
	.section	.text.emv_poller_read_log_entry,"ax",%progbits
	.align	1
	.global	emv_poller_read_log_entry
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_poller_read_log_entry, %function
emv_poller_read_log_entry:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r0, #8]
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	sub	sp, sp, #36
	mov	r5, r0
	cmp	r2, #0
	beq	.L199
	ldrb	r9, [r3, #9]	@ zero_extendqisi2
	cmp	r9, #0
	beq	.L199
	movs	r6, #1
	strb	r6, [r3, #62]
	movw	r1, #40783
	bl	emv_poller_req_get_data
	mov	r4, r0
	cmp	r0, #0
	bne	.L190
	ldr	r2, .L204
	ldr	r1, .L204+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	str	r3, [sp, #8]
.L197:
	ldr	r1, [sp, #8]
	mov	r2, r6
	mov	r0, r5
	bl	emv_poller_read_sfi_record
	mov	r4, r0
	cmp	r0, #0
	bne	.L191
	ldr	r0, [r5, #16]
	bl	bit_buffer_get_data
	mov	r8, r0
	ldr	r0, [r5, #16]
	bl	bit_buffer_get_size_bytes
	ldr	r7, [r5, #8]
	strb	r4, [sp, #28]
	uxth	r10, r0
	mov	r1, r10
	mov	r0, r8
	ldrb	fp, [r7, #60]	@ zero_extendqisi2
	strh	r4, [sp, #30]	@ movhi
	strb	r4, [sp, #29]
	bl	emv_response_error
	cbnz	r0, .L192
	add	r3, r7, #10
	str	r3, [sp, #12]
	add	r3, r7, #8
	str	r3, [sp, #16]
	mov	r7, r4
.L193:
	ldrb	r3, [sp, #28]	@ zero_extendqisi2
	cmp	r3, fp
	bcs	.L194
	cmp	r10, r7
	bhi	.L195
.L194:
	ldr	r2, [r5, #8]
	ldrb	r3, [r2, #61]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #15
	strb	r3, [r2, #61]
	bls	.L196
	mov	ip, #2
	.syntax unified
	sukima1718:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L192:
	ldr	r3, [sp, #8]
	ldr	r2, .L204+8
	ldr	r1, .L204+4
	str	r6, [sp]
	movs	r0, #6
	bl	furi_log_print_format
	movs	r4, #2
.L191:
	ldr	r3, [r5, #8]
	movs	r2, #0
	strb	r2, [r3, #62]
.L190:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L195:
	add	r3, sp, #28
	str	r3, [sp]
	ldr	r0, [sp, #12]
	add	r3, sp, #29
	add	r2, sp, #30
	mov	r1, fp
	bl	emv_parse_tag
	cmp	r0, #0
	beq	.L192
	ldrb	r2, [sp, #29]	@ zero_extendqisi2
	ldr	r3, [sp, #16]
	ldrh	r1, [sp, #30]
	str	r2, [sp, #20]
	add	r0, r8, r7
	bl	emv_decode_tlv_tag.isra.0
	ldr	r2, [sp, #20]
	add	r2, r2, r7
	uxtb	r7, r2
	b	.L193
.L196:
	adds	r6, r6, #1
	uxtb	r6, r6
	cmp	r9, r6
	bcs	.L197
	b	.L191
.L199:
	movs	r4, #2
	b	.L190
.L205:
	.align	2
.L204:
	.word	.LC45
	.word	.LC2
	.word	.LC46
	.size	emv_poller_read_log_entry, .-emv_poller_read_log_entry
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC47:
	.ascii	"found EMV_TAG_LOG_FMT %X: len %d\000"
.LC48:
	.ascii	"found EMV_TAG_GPO_FMT1 %X: \000"
.LC49:
	.ascii	"found EMV_TAG_AID %X: \000"
.LC50:
	.ascii	"found EMV_TAG_APP_PRIORITY %X: %d\000"
.LC51:
	.ascii	"found EMV_TAG_APPL_INTERCHANGE_PROFILE %x: \000"
.LC52:
	.ascii	"found EMV_TAG_APPL_LABEL %x: %s\000"
.LC53:
	.ascii	"found EMV_TAG_APPL_NAME %x: %s\000"
.LC54:
	.ascii	"found EMV_TAG_APPL_ISSUE %x:\000"
.LC55:
	.ascii	"found EMV_TAG_PDOL %x (len=%d)\000"
.LC56:
	.ascii	"found EMV_TAG_AFL %x (len=%d)\000"
.LC57:
	.ascii	"found EMV_TAG_PAN %x\000"
.LC58:
	.ascii	"found EMV_TAG_EXP_DATE %x\000"
.LC59:
	.ascii	"found EMV_TAG_CURRENCY_CODE %x\000"
.LC60:
	.ascii	"found EMV_TAG_COUNTRY_CODE %x\000"
	.section	.rodata.emv_tag_items,"a"
	.align	2
	.type	emv_tag_items, %object
	.size	emv_tag_items, 264
emv_tag_items:
	.word	.LC47
	.short	-24753
	.short	2
	.short	52
	.byte	0
	.byte	50
	.word	.LC48
	.short	128
	.short	931
	.short	930
	.byte	0
	.byte	-1
	.word	.LC49
	.short	79
	.short	569
	.short	585
	.byte	3
	.byte	0
	.word	.LC50
	.short	135
	.short	568
	.short	0
	.byte	1
	.byte	0
	.word	.LC51
	.short	130
	.short	586
	.short	0
	.byte	3
	.byte	0
	.word	.LC52
	.short	80
	.short	605
	.short	0
	.byte	2
	.byte	0
	.word	.LC53
	.short	-24814
	.short	588
	.short	0
	.byte	2
	.byte	17
	.word	.LC54
	.short	24357
	.short	661
	.short	0
	.byte	4
	.byte	0
	.word	.LC55
	.short	-24776
	.short	675
	.short	674
	.byte	0
	.byte	0
	.word	.LC56
	.short	148
	.short	931
	.short	930
	.byte	0
	.byte	0
	.word	.LC57
	.short	90
	.short	647
	.short	657
	.byte	0
	.byte	0
	.word	.LC58
	.short	24356
	.short	658
	.short	0
	.byte	4
	.byte	0
	.word	.LC59
	.short	-24766
	.short	666
	.short	0
	.byte	5
	.byte	0
	.word	.LC60
	.short	24360
	.short	664
	.short	0
	.byte	5
	.byte	0
	.word	0
	.short	-24813
	.short	672
	.short	0
	.byte	5
	.byte	0
	.word	0
	.short	-24778
	.short	670
	.short	0
	.byte	5
	.byte	0
	.word	0
	.short	-24778
	.short	56
	.short	0
	.byte	5
	.byte	0
	.word	0
	.short	-24830
	.short	64
	.short	0
	.byte	0
	.byte	0
	.word	0
	.short	-24806
	.short	72
	.short	0
	.byte	5
	.byte	0
	.word	0
	.short	24362
	.short	74
	.short	0
	.byte	5
	.byte	0
	.word	0
	.short	154
	.short	76
	.short	0
	.byte	0
	.byte	0
	.word	0
	.short	-24799
	.short	80
	.short	0
	.byte	0
	.byte	0
	.global	pdol_values
	.section	.rodata.pdol_values,"a"
	.align	2
	.type	pdol_values, %object
	.size	pdol_values, 56
pdol_values:
	.word	pdol_term_info
	.word	pdol_term_type
	.word	pdol_merchant_type
	.word	pdol_term_trans_qualifies
	.word	pdol_addtnl_term_qualifies
	.word	pdol_amount_authorise
	.word	pdol_amount
	.word	pdol_country_code
	.word	pdol_currency_code
	.word	pdol_term_verification
	.word	pdol_transaction_date
	.word	pdol_transaction_type
	.word	pdol_transaction_cert
	.word	pdol_unpredict_number
	.global	pdol_unpredict_number
	.section	.rodata.pdol_unpredict_number,"a"
	.align	1
	.type	pdol_unpredict_number, %object
	.size	pdol_unpredict_number, 6
pdol_unpredict_number:
	.short	-24777
	.ascii	"\202=\336z"
	.global	pdol_transaction_cert
	.section	.rodata.pdol_transaction_cert,"a"
	.align	1
	.type	pdol_transaction_cert, %object
	.size	pdol_transaction_cert, 22
pdol_transaction_cert:
	.short	152
	.ascii	"\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.ascii	"\000\000\000\000\000\000\000"
	.global	pdol_transaction_type
	.section	.rodata.pdol_transaction_type,"a"
	.align	1
	.type	pdol_transaction_type, %object
	.size	pdol_transaction_type, 3
pdol_transaction_type:
	.short	156
	.ascii	"\000"
	.global	pdol_transaction_date
	.section	.rodata.pdol_transaction_date,"a"
	.align	1
	.type	pdol_transaction_date, %object
	.size	pdol_transaction_date, 5
pdol_transaction_date:
	.short	154
	.ascii	"\031\001\001"
	.global	pdol_term_verification
	.section	.rodata.pdol_term_verification,"a"
	.align	1
	.type	pdol_term_verification, %object
	.size	pdol_term_verification, 7
pdol_term_verification:
	.short	149
	.ascii	"\000\000\000\000\000"
	.global	pdol_currency_code
	.section	.rodata.pdol_currency_code,"a"
	.align	1
	.type	pdol_currency_code, %object
	.size	pdol_currency_code, 4
pdol_currency_code:
	.short	24362
	.ascii	"\001$"
	.global	pdol_country_code
	.section	.rodata.pdol_country_code,"a"
	.align	1
	.type	pdol_country_code, %object
	.size	pdol_country_code, 4
pdol_country_code:
	.short	-24806
	.ascii	"\001$"
	.global	pdol_amount
	.section	.rodata.pdol_amount,"a"
	.align	1
	.type	pdol_amount, %object
	.size	pdol_amount, 8
pdol_amount:
	.short	-24829
	.ascii	"\000\000\000\000\000\000"
	.global	pdol_amount_authorise
	.section	.rodata.pdol_amount_authorise,"a"
	.align	1
	.type	pdol_amount_authorise, %object
	.size	pdol_amount_authorise, 8
pdol_amount_authorise:
	.short	-24830
	.ascii	"\000\000\000\020\000\000"
	.global	pdol_addtnl_term_qualifies
	.section	.rodata.pdol_addtnl_term_qualifies,"a"
	.align	1
	.type	pdol_addtnl_term_qualifies, %object
	.size	pdol_addtnl_term_qualifies, 6
pdol_addtnl_term_qualifies:
	.short	-24768
	.ascii	"y\000@\200"
	.global	pdol_term_trans_qualifies
	.section	.rodata.pdol_term_trans_qualifies,"a"
	.align	1
	.type	pdol_term_trans_qualifies, %object
	.size	pdol_term_trans_qualifies, 6
pdol_term_trans_qualifies:
	.short	-24730
	.ascii	"y\000@\200"
	.global	pdol_merchant_type
	.section	.rodata.pdol_merchant_type,"a"
	.align	1
	.type	pdol_merchant_type, %object
	.size	pdol_merchant_type, 3
pdol_merchant_type:
	.short	-24744
	.ascii	"\001"
	.global	pdol_term_type
	.section	.rodata.pdol_term_type,"a"
	.align	1
	.type	pdol_term_type, %object
	.size	pdol_term_type, 3
pdol_term_type:
	.short	-24742
	.ascii	"\000"
	.global	pdol_term_info
	.section	.rodata.pdol_term_info,"a"
	.align	1
	.type	pdol_term_info, %object
	.size	pdol_term_info, 5
pdol_term_info:
	.short	-24743
	.ascii	"\310\200\000"
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC27:
	.ascii	"\000\244\004\000\0162PAY.SYS.DDF01\000"
.LC0:
	.byte	0
	.ascii	"\000\000"
	.space	253
@ The same code is also used as:
	.global	mf_desfire_process_error
	.thumb_set	mf_desfire_process_error, emv_process_error
	.global	ntag4xx_process_error
	.thumb_set	ntag4xx_process_error, emv_process_error
	.global	type_4_tag_process_error
	.thumb_set	type_4_tag_process_error, emv_process_error
