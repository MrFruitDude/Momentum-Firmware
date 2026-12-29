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
.LC1:
	.ascii	" Wrong length. Read %02X bytes\000"
.LC2:
	.ascii	"EMVPoller\000"
.LC3:
	.ascii	" Bytes available: %02X\000"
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
.LC5:
	.ascii	" 2-byte TLV EMV tag: %x\000"
.LC6:
	.ascii	" 1-byte TLV EMV tag: %x\000"
.LC7:
	.ascii	" 2-byte TLV length: %d\000"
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
	.ascii	"found EMV_TAG_LOG_FMT %X: len %d\000"
.LC15:
	.ascii	"found EMV_TAG_GPO_FMT1 %X: \000"
.LC16:
	.ascii	"found EMV_TAG_AID %X: \000"
.LC17:
	.ascii	"\015\012\000"
.LC18:
	.ascii	"found EMV_TAG_APP_PRIORITY %X: %d\000"
.LC19:
	.ascii	"found EMV_TAG_APPL_INTERCHANGE_PROFILE %x: \000"
.LC20:
	.ascii	"found EMV_TAG_APPL_LABEL %x: %s\000"
.LC21:
	.ascii	"found EMV_TAG_APPL_NAME %x: %s\000"
.LC22:
	.ascii	"found EMV_TAG_APPL_ISSUE %x:\000"
.LC23:
	.ascii	"found EMV_TAG_PDOL %x (len=%d)\000"
.LC24:
	.ascii	"found EMV_TAG_AFL %x (len=%d)\000"
.LC25:
	.ascii	"found EMV_TAG_TRACK_1_EQUIV %x : %s\000"
.LC26:
	.ascii	"found EMV_TAG_TRACK_2 %X\000"
.LC27:
	.ascii	"found EMV_TAG_TRACK_2 %X : %s\000"
.LC28:
	.ascii	"found EMV_TAG_CARDHOLDER_NAME %x: %s\000"
.LC29:
	.ascii	"found EMV_TAG_PAN %x\000"
.LC30:
	.ascii	"found EMV_TAG_EXP_DATE %x\000"
.LC31:
	.ascii	"found EMV_TAG_CURRENCY_CODE %x\000"
.LC32:
	.ascii	"found EMV_TAG_COUNTRY_CODE %x\000"
.LC33:
	.ascii	"found EMV_TAG_LOG_ENTRY %x: sfi 0x%x, records %d\000"
.LC34:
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
	mov	r4, r3
	movw	r3, #24362
	cmp	r1, r3
	sub	sp, sp, #88
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	bhi	.L31
	movw	r3, #24351
	cmp	r1, r3
	bhi	.L32
	cmp	r1, #128
	beq	.L33
	bhi	.L34
	sub	r3, r1, #79
	uxth	r2, r3
	cmp	r2, #11
	bls	.L91
.L30:
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L32:
	sub	r6, r1, #24320
	subs	r6, r6, #32
	cmp	r6, #10
	bhi	.L30
	adr	r3, .L43
	ldr	pc, [r3, r6, lsl #2]
	.p2align 2
.L43:
	.word	.L47+1
	.word	.L30+1
	.word	.L30+1
	.word	.L30+1
	.word	.L46+1
	.word	.L45+1
	.word	.L30+1
	.word	.L30+1
	.word	.L44+1
	.word	.L30+1
	.word	.L42+1
	.p2align 1
.L91:
	cmp	r3, #11
	bhi	.L30
	adr	r2, .L49
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L49:
	.word	.L53+1
	.word	.L52+1
	.word	.L30+1
	.word	.L30+1
	.word	.L30+1
	.word	.L30+1
	.word	.L30+1
	.word	.L51+1
	.word	.L50+1
	.word	.L30+1
	.word	.L30+1
	.word	.L48+1
	.p2align 1
.L34:
	cmp	r1, #148
	beq	.L54
	bhi	.L55
	cmp	r1, #130
	beq	.L56
	cmp	r1, #135
	bne	.L30
	mov	r1, r0
	add	r0, r4, #568
	bl	memcpy
	ldrb	r3, [r4, #568]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r2, .L102
	mov	r3, r6
	b	.L97
.L55:
	cmp	r1, #154
	bne	.L30
	ldrb	r0, [r4, #53]	@ zero_extendqisi2
	add	r0, r4, r0, lsl #5
	mov	r1, r5
	adds	r0, r0, #76
	b	.L101
.L31:
	movw	r3, #40737
	cmp	r1, r3
	beq	.L59
	bhi	.L60
	movw	r3, #40706
	cmp	r1, r3
	beq	.L61
	add	r3, r1, #24704
	adds	r3, r3, #110
	uxth	r3, r3
	cmp	r3, #8
	bhi	.L30
	sub	r6, r6, #40704
	subs	r6, r6, #18
	cmp	r6, #8
	bhi	.L30
	adr	r3, .L38
	ldr	pc, [r3, r6, lsl #2]
	.p2align 2
.L38:
	.word	.L41+1
	.word	.L40+1
	.word	.L30+1
	.word	.L30+1
	.word	.L30+1
	.word	.L39+1
	.word	.L30+1
	.word	.L30+1
	.word	.L37+1
	.p2align 1
.L60:
	movw	r3, #40770
	cmp	r1, r3
	beq	.L63
	bhi	.L64
	movw	r3, #40758
	cmp	r1, r3
	beq	.L65
	movw	r3, #40760
	cmp	r1, r3
	bne	.L30
	mov	r1, r0
	addw	r0, r4, #675
	bl	memcpy
	strb	r7, [r4, #674]
	ldr	r2, .L102+4
	str	r7, [sp]
	mov	r3, r6
	b	.L97
.L64:
	movw	r3, #40783
	cmp	r1, r3
	beq	.L67
	movw	r3, #40811
	cmp	r1, r3
	beq	.L50
	movw	r3, #40781
	cmp	r1, r3
	bne	.L30
	ldrb	r3, [r0]	@ zero_extendqisi2
	strb	r3, [r4]
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	strb	r2, [r4, #1]
	movs	r0, #6
	strd	r3, r2, [sp]
	mov	r3, r1
	ldr	r2, .L102+8
	ldr	r1, .L102+12
	bl	furi_log_print_format
	b	.L30
.L67:
	cmp	r2, #49
	bls	.L69
.L100:
	mov	ip, #2
	.syntax unified
	sukima413:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	mov	r1, r0
	adds	r0, r4, #2
	bl	memcpy
	ldr	r2, .L102+16
	strb	r7, [r4, #52]
	mov	r3, r6
	str	r7, [sp]
.L97:
	ldr	r1, .L102+12
	movs	r0, #6
	bl	furi_log_print_format
	b	.L30
.L33:
	subs	r7, r2, #2
	uxtb	r7, r7
	cmp	r7, #255
	beq	.L100
	mov	r2, r7
	adds	r1, r0, #2
	addw	r0, r4, #931
	bl	memcpy
	ldr	r2, .L102+20
	strb	r7, [r4, #930]
	mov	r3, r6
.L98:
	ldr	r1, .L102+12
	movs	r0, #6
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_log_print_format
.L53:
	mov	r1, r0
	strb	r7, [r4, #585]
	mov	r2, r7
	addw	r0, r4, #569
	bl	memcpy
	add	r5, r4, #568
	ldr	r2, .L102+24
	ldr	r1, .L102+12
	ldr	r6, .L102+28
	movs	r3, #79
	movs	r0, #6
	rsb	r4, r4, #-16777216
	add	r4, r4, #16711680
	bl	furi_log_print_format
	add	r4, r4, #64768
	adds	r4, r4, #200
.L71:
	adds	r3, r4, r5
	cmp	r7, r3
	bhi	.L72
.L99:
	ldr	r1, .L102+32
	movs	r0, #6
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_log_print_raw_format
.L72:
	ldrb	r2, [r5, #1]!	@ zero_extendqisi2
	mov	r1, r6
	movs	r0, #6
	bl	furi_log_print_raw_format
	b	.L71
.L56:
	cmp	r2, #2
	bne	.L100
	ldrh	r3, [r0]	@ unaligned
	strh	r3, [r4, #586]	@ unaligned
	ldr	r2, .L102+36
	mov	r3, r1
	movs	r0, #6
	ldr	r1, .L102+12
	bl	furi_log_print_format
	ldrb	r2, [r4, #586]	@ zero_extendqisi2
	ldr	r1, .L102+28
	movs	r0, #6
	bl	furi_log_print_raw_format
	ldrb	r2, [r4, #587]	@ zero_extendqisi2
	ldr	r1, .L102+28
	movs	r0, #6
	bl	furi_log_print_raw_format
	b	.L99
.L52:
	addw	r3, r4, #605
	mov	r2, r7
	mov	r1, r0
	mov	r0, r3
	bl	memcpy
	add	r4, r4, r7
	movs	r2, #0
	strb	r2, [r4, #605]
	movs	r3, #80
	ldr	r2, .L102+40
	str	r0, [sp]
	b	.L97
.L41:
	cmp	r7, #16
	bhi	.L100
	add	r3, r4, #588
	mov	r2, r7
	mov	r0, r3
	mov	r1, r5
	bl	memcpy
	add	r4, r4, r7
	movs	r2, #0
	strb	r2, [r4, #588]
	movw	r3, #40722
	ldr	r2, .L102+44
	str	r0, [sp]
	b	.L97
.L45:
	ldrb	r3, [r0]	@ zero_extendqisi2
	strb	r3, [r4, #663]
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	strb	r3, [r4, #662]
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	strb	r3, [r4, #661]
	ldr	r2, .L102+48
	movw	r3, #24357
	b	.L98
.L54:
	mov	r1, r0
	addw	r0, r4, #931
	bl	memcpy
	strb	r7, [r4, #930]
	ldr	r2, .L102+52
	str	r7, [sp]
	mov	r3, r6
	b	.L97
.L51:
	add	r3, sp, #8
	mov	r2, r7
	mov	r1, r0
	mov	r0, r3
	bl	memcpy
	add	r2, r7, #88
	add	r7, sp, r2
	movs	r2, #0
	strb	r2, [r7, #-80]
	movs	r3, #86
	ldr	r2, .L102+56
	str	r0, [sp]
	b	.L97
.L50:
	mov	r3, r6
	ldr	r2, .L102+60
	ldr	r1, .L102+12
	movs	r0, #6
	bl	furi_log_print_format
	mov	r8, #1
	adds	r3, r5, #2
.L75:
	cmp	r8, r7
	bge	.L79
	mov	r10, r3
	add	r9, r8, #1
	ldrb	r2, [r10]	@ zero_extendqisi2
	cmp	r2, #208
	add	r3, r3, #1
	bls	.L76
	mov	r2, r9
	mov	r1, r5
	addw	r0, r4, #647
	bl	memcpy
	strb	r9, [r4, #657]
	add	r2, r8, #2
	ldrb	r3, [r10]	@ zero_extendqisi2
	ldrb	r1, [r5, r2]	@ zero_extendqisi2
	lsls	r3, r3, #4
	orr	r3, r3, r1, lsr #4
	strb	r3, [r4, #660]
	add	r8, r8, r5
	ldrb	r3, [r5, r2]	@ zero_extendqisi2
	ldrb	r1, [r8, #3]	@ zero_extendqisi2
	lsls	r3, r3, #4
	orr	r3, r3, r1, lsr #4
	strb	r3, [r4, #659]
.L79:
	add	r1, sp, #8
	add	r7, r7, r5
	movs	r3, #0
	mov	r4, r1
.L77:
	cmp	r5, r7
	beq	.L81
	ldrb	r2, [r5], #1	@ zero_extendqisi2
	lsrs	r0, r2, #4
	adds	r0, r0, #48
	and	r2, r2, #15
	cmp	r0, #63
	add	r2, r2, #48
	strb	r0, [r1]
	bne	.L80
	adds	r3, r3, #1
	uxtb	r3, r3
.L81:
	adds	r3, r3, #88
	add	r3, sp, r3
	movs	r2, #0
	strb	r2, [r3, #-80]
	ldr	r2, .L102+64
	str	r4, [sp]
	mov	r3, r6
	b	.L97
.L76:
	mov	r8, r9
	b	.L75
.L80:
	adds	r3, r3, #2
	cmp	r2, #63
	strb	r2, [r1, #1]
	uxtb	r3, r3
	add	r1, r1, #2
	bne	.L77
	b	.L81
.L103:
	.align	2
.L102:
	.word	.LC18
	.word	.LC23
	.word	.LC33
	.word	.LC2
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC11
	.word	.LC17
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
.L47:
	addw	r6, r4, #622
	mov	r0, r6
	bl	strlen
	cmp	r0, r7
	bhi	.L30
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	memcpy
	adds	r2, r4, r7
	movs	r3, #0
	strb	r3, [r2, #622]
	addw	r2, r4, #621
.L83:
	cmp	r7, r3
	bls	.L85
	ldrb	r1, [r2, #1]!	@ zero_extendqisi2
	cmp	r1, #32
	bne	.L84
	add	r3, r3, r4
	movs	r2, #0
	strb	r2, [r3, #622]
.L85:
	ldr	r2, .L104
	str	r6, [sp]
	movw	r3, #24352
	b	.L97
.L84:
	adds	r3, r3, #1
	b	.L83
.L48:
	mov	r2, r7
	mov	r1, r0
	addw	r0, r4, #647
	bl	memcpy
	ldr	r2, .L104+4
	strb	r7, [r4, #657]
	movs	r3, #90
	b	.L98
.L46:
	ldrb	r3, [r0]	@ zero_extendqisi2
	strb	r3, [r4, #660]
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	strb	r3, [r4, #659]
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	strb	r3, [r4, #658]
	ldr	r2, .L104+8
	movw	r3, #24356
	b	.L98
.L63:
	ldrh	r3, [r0]	@ unaligned
	ldr	r2, .L104+12
	rev16	r3, r3
	strh	r3, [r4, #666]	@ movhi
	mov	r3, r1
	b	.L98
.L44:
	ldrh	r3, [r0]	@ unaligned
	ldr	r2, .L104+16
	rev16	r3, r3
	strh	r3, [r4, #664]	@ movhi
	movw	r3, #24360
	b	.L98
.L40:
	ldrh	r3, [r5]	@ unaligned
	rev16	r3, r3
	strh	r3, [r4, #672]	@ movhi
	b	.L30
.L65:
	ldrh	r3, [r0]	@ unaligned
	ldrb	r2, [r4, #54]	@ zero_extendqisi2
	rev16	r3, r3
	cbz	r2, .L87
	ldrb	r2, [r4, #53]	@ zero_extendqisi2
	add	r2, r4, r2, lsl #5
	strh	r3, [r2, #56]	@ movhi
	b	.L30
.L87:
	strh	r3, [r4, #670]	@ movhi
	b	.L30
.L61:
	ldrb	r0, [r4, #53]	@ zero_extendqisi2
	adds	r0, r0, #2
	mov	r1, r5
	add	r0, r4, r0, lsl #5
.L101:
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	memcpy
.L37:
	ldrb	r3, [r4, #53]	@ zero_extendqisi2
	ldrh	r2, [r5]	@ unaligned
	add	r3, r4, r3, lsl #5
	rev16	r2, r2
	strh	r2, [r3, #72]	@ movhi
	b	.L30
.L42:
	ldrb	r3, [r4, #53]	@ zero_extendqisi2
	ldrh	r2, [r0]	@ unaligned
	add	r3, r4, r3, lsl #5
	rev16	r2, r2
	strh	r2, [r3, #74]	@ movhi
	b	.L30
.L59:
	ldrb	r0, [r4, #53]	@ zero_extendqisi2
	add	r0, r4, r0, lsl #5
	mov	r1, r5
	adds	r0, r0, #80
	b	.L101
.L39:
	ldrb	r3, [r5]	@ zero_extendqisi2
	strb	r3, [r4, #668]
	ldr	r2, .L104+20
	str	r3, [sp]
	movw	r3, #40727
	b	.L97
.L105:
	.align	2
.L104:
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC34
	.size	emv_decode_tlv_tag.isra.0, .-emv_decode_tlv_tag.isra.0
	.section	.rodata.emv_decode_response_tlv.str1.1,"aMS",%progbits,1
.LC35:
	.ascii	"Constructed TLV %x\000"
.LC36:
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
.L107:
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	cmp	r3, r6
	bcc	.L111
.L108:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L111:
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
	beq	.L108
	ldr	r3, [sp, #12]
	ldrb	r7, [sp, #20]	@ zero_extendqisi2
	ldrh	r9, [sp, #22]
	ldrb	r8, [sp, #21]	@ zero_extendqisi2
	lsls	r3, r3, #26
	add	r10, r5, r7
	bpl	.L109
	ldr	r2, .L115
	ldr	r1, .L115+4
	movs	r0, #6
	mov	r3, r9
	bl	furi_log_print_format
	mov	r2, fp
	mov	r1, r8
	mov	r0, r10
	bl	emv_decode_response_tlv
	cbnz	r0, .L110
	ldr	r2, .L115+8
	ldr	r1, .L115+4
	mov	r3, r9
	movs	r0, #6
	bl	furi_log_print_format
.L110:
	add	r7, r7, r8
	strb	r7, [sp, #20]
	b	.L107
.L109:
	mov	r3, fp
	mov	r2, r8
	mov	r1, r9
	mov	r0, r10
	bl	emv_decode_tlv_tag.isra.0
	b	.L110
.L116:
	.align	2
.L115:
	.word	.LC35
	.word	.LC2
	.word	.LC36
	.size	emv_decode_response_tlv, .-emv_decode_response_tlv
	.section	.rodata.emv_poller_req_get_data.str1.1,"aMS",%progbits,1
.LC37:
	.ascii	"Get data for tag 0x%x\000"
.LC38:
	.ascii	"Get log data answer:\000"
.LC39:
	.ascii	"Failed to get data, error %u\000"
.LC40:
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
	ldr	r2, .L121
	ldr	r1, .L121+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	ldr	r1, .L121+8
	mov	r5, r0
	mov	r0, r4
	bl	emv_trace
	cbz	r5, .L118
	ldr	r2, .L121+12
	ldr	r1, .L121+4
	mov	r3, r5
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #3
	bls	.L119
.L120:
	movs	r5, #2
.L119:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L118:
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
	bne	.L119
	ldr	r2, .L121+16
	ldr	r1, .L121+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L120
.L122:
	.align	2
.L121:
	.word	.LC37
	.word	.LC2
	.word	.LC38
	.word	.LC39
	.word	.LC40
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
.LC42:
	.ascii	"Send select PPSE\000"
.LC43:
	.ascii	"Failed select PPSE\000"
.LC44:
	.ascii	"Select PPSE answer:\000"
.LC45:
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
	ldr	r3, .L132
	sub	sp, sp, #28
	add	r2, sp, #4
	mov	r4, r0
	add	r7, r3, #16
	mov	r6, r2
.L127:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r5, r2
	stmia	r5!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, r7
	mov	r2, r5
	bne	.L127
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
	ldr	r2, .L132+4
	ldr	r1, .L132+8
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	mov	r5, r0
	cbz	r0, .L128
	ldr	r2, .L132+12
	ldr	r1, .L132+8
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #3
	bls	.L129
.L130:
	movs	r5, #2
.L129:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L128:
	ldr	r1, .L132+16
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
	bne	.L129
	ldr	r2, .L132+20
	ldr	r1, .L132+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L130
.L133:
	.align	2
.L132:
	.word	.LANCHOR0
	.word	.LC42
	.word	.LC2
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.size	emv_poller_select_ppse, .-emv_poller_select_ppse
	.section	.rodata.emv_poller_select_application.str1.1,"aMS",%progbits,1
.LC46:
	.ascii	"Start application\000"
.LC47:
	.ascii	"Start application answer:\000"
.LC48:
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
	ldr	r3, .L138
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
	ldr	r2, .L138+4
	ldr	r1, .L138+8
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	ldr	r1, .L138+12
	mov	r5, r0
	mov	r0, r4
	bl	emv_trace
	cbz	r5, .L135
	ldr	r2, .L138+16
	ldr	r1, .L138+8
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #3
	bls	.L136
.L137:
	movs	r5, #2
.L136:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L135:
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
	bne	.L136
	ldr	r2, .L138+20
	ldr	r1, .L138+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L137
.L139:
	.align	2
.L138:
	.word	304128
	.word	.LC46
	.word	.LC2
	.word	.LC47
	.word	.LC48
	.word	.LC45
	.size	emv_poller_select_application, .-emv_poller_select_application
	.section	.rodata.emv_poller_get_processing_options.str1.1,"aMS",%progbits,1
.LC49:
	.ascii	"Parsing PDOL failed at 0x%x\000"
.LC50:
	.ascii	"Get proccessing options\000"
.LC51:
	.ascii	"Get processing options answer:\000"
.LC52:
	.ascii	"Failed to get processing options, error %u\000"
.LC53:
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
	ldr	r1, .L153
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
.L146:
	ldrb	r1, [r7, #682]	@ zero_extendqisi2
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, r1
	bcs	.L143
	str	r6, [sp]
	add	r3, sp, #8
	add	r2, sp, #10
	mov	r0, r8
	bl	emv_parse_tag
	mov	r5, r0
	cmp	r0, #0
	bne	.L142
	ldrb	r3, [r6]	@ zero_extendqisi2
	ldr	r2, .L153+4
	ldr	r1, .L153+8
	movs	r0, #6
	bl	furi_log_print_format
	strb	r5, [sp, #16]
.L143:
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
	ldr	r2, .L153+12
	ldr	r1, .L153+8
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_4a_poller_send_block_pwt_ext
	ldr	r1, .L153+16
	mov	r5, r0
	mov	r0, r4
	bl	emv_trace
	cmp	r5, #0
	beq	.L149
	ldr	r2, .L153+20
	ldr	r1, .L153+8
	mov	r3, r5
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #3
	bls	.L150
.L151:
	movs	r5, #2
.L150:
	mov	r0, r5
	add	sp, sp, #272
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L142:
	ldrb	r0, [sp, #16]	@ zero_extendqisi2
	ldrb	r5, [sp, #8]	@ zero_extendqisi2
	adds	r3, r0, r5
	cmp	r3, #254
	ble	.L144
	mov	ip, #2
	.syntax unified
	sukima1425:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L144:
	ldrh	ip, [sp, #10]
	ldr	r2, .L153+24
	movs	r3, #0
.L147:
	ldr	r1, [r2], #4
	ldrh	lr, [r1]
	cmp	lr, ip
	bne	.L145
	add	r3, sp, #17
	add	r0, r0, r3
	mov	r2, r5
	adds	r1, r1, #2
	bl	memcpy
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	add	r3, r3, r5
	strb	r3, [sp, #16]
	b	.L146
.L145:
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #14
	bne	.L147
	add	r3, sp, #17
	mov	r2, r5
	add	r0, r0, r3
	movs	r1, #0
	bl	memset
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	add	r5, r5, r3
	strb	r5, [sp, #16]
	b	.L146
.L149:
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
	bne	.L150
	ldr	r2, .L153+28
	ldr	r1, .L153+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L151
.L154:
	.align	2
.L153:
	.word	.LANCHOR0+20
	.word	.LC49
	.word	.LC2
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	pdol_values
	.word	.LC53
	.size	emv_poller_get_processing_options, .-emv_poller_get_processing_options
	.section	.rodata.emv_poller_read_sfi_record.str1.1,"aMS",%progbits,1
.LC54:
	.ascii	"SFI 0x%X record %d:\000"
.LC55:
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
	ldr	r1, .L161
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
	cbz	r5, .L156
	ldr	r2, .L161+4
	ldr	r1, .L161+8
	str	r8, [sp]
	mov	r3, r7
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r5, #4
	it	cs
	movcs	r5, #2
.L156:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L162:
	.align	2
.L161:
	.word	.LC54
	.word	.LC55
	.word	.LC2
	.size	emv_poller_read_sfi_record, .-emv_poller_read_sfi_record
	.section	.rodata.emv_poller_read_afl.str1.1,"aMS",%progbits,1
.LC56:
	.ascii	"Search PAN in SFI\000"
.LC57:
	.ascii	"Failed to parse SFI 0x%X record %d\000"
.LC58:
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
	bne	.L164
	ldrb	r3, [r10, #938]	@ zero_extendqisi2
	cbnz	r3, .L165
.L182:
	movs	r5, #0
.L187:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L165:
	subs	r8, r8, #0
	ldr	r2, .L190
	ldr	r1, .L190+4
	mov	r0, #5
	it	ne
	movne	r8, #1
	bl	furi_log_print_format
	mov	r7, r10
	mov	r5, r9
	mov	fp, #1
.L167:
	ldr	r3, [r4, #8]
	ldrb	r2, [r3, #938]	@ zero_extendqisi2
	sub	r3, r7, r10
	cmp	r2, r3
	bhi	.L174
	cmp	r8, #0
	beq	.L187
	b	.L182
.L174:
	ldrb	r9, [r7, #939]	@ zero_extendqisi2
	ldrb	r3, [r7, #941]	@ zero_extendqisi2
	str	r3, [sp, #20]
	lsr	r9, r9, #3
	sub	r3, r9, #2
	lsls	r3, r3, #3
	ldrb	r6, [r7, #940]	@ zero_extendqisi2
	str	r3, [sp, #12]
.L168:
	ldr	r3, [sp, #20]
	cmp	r6, r3
	bls	.L173
.L170:
	adds	r7, r7, #4
	cmp	r8, #0
	beq	.L167
	b	.L182
.L173:
	cmp	r9, #3
	bhi	.L169
	cmp	r6, #5
	bhi	.L169
	ldr	r3, [sp, #12]
	ldr	r2, [sp, #8]
	adds	r3, r6, r3
	ldrh	r2, [r2]
	lsl	r3, fp, r3
	orrs	r3, r3, r2
	ldr	r2, [sp, #8]
	strh	r3, [r2]	@ movhi
.L169:
	mov	r2, r6
	mov	r1, r9
	mov	r0, r4
	bl	emv_poller_read_sfi_record
	mov	r5, r0
	cmp	r0, #0
	bne	.L170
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
	cbnz	r0, .L171
	ldr	r2, .L190+8
	ldr	r1, .L190+4
	str	r6, [sp]
	mov	r3, r9
	movs	r0, #6
	bl	furi_log_print_format
	movs	r5, #2
.L171:
	ldr	r3, [r4, #8]
	ldrb	r3, [r3, #665]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L182
	adds	r6, r6, #1
	uxtb	r6, r6
	b	.L168
.L164:
	subs	r6, r0, #0
	ldr	r2, .L190+12
	ldr	r1, .L190+4
	mov	r0, #6
	it	ne
	movne	r6, #1
	bl	furi_log_print_format
	mov	fp, #2
	movs	r5, #0
.L176:
	lsl	r10, fp, #3
	uxtb	r3, fp
	sub	r10, r10, #16
	movs	r7, #1
	str	r3, [sp, #16]
.L180:
	ldr	r3, [sp, #8]
	ldrh	r2, [r3]
	add	r1, r10, r7
	asrs	r2, r2, r1
	lsls	r3, r2, #31
	bmi	.L177
	ldr	r1, [sp, #16]
	uxtb	r2, r7
	mov	r0, r4
	bl	emv_poller_read_sfi_record
	mov	r5, r0
	cbnz	r0, .L178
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
	cbnz	r0, .L179
	ldr	r2, .L190+8
	ldr	r1, .L190+4
	str	r7, [sp]
	mov	r3, fp
	movs	r0, #6
	bl	furi_log_print_format
	movs	r5, #2
.L179:
	ldr	r2, [r4, #8]
	ldrb	r2, [r2, #630]	@ zero_extendqisi2
	cmp	r2, #0
	it	ne
	movne	r6, r9
.L177:
	adds	r7, r7, #1
	cmp	r7, #6
	bne	.L180
.L178:
	cmp	fp, #2
	bne	.L189
	mov	fp, #3
	b	.L176
.L189:
	cmp	r6, #0
	bne	.L182
	b	.L187
.L191:
	.align	2
.L190:
	.word	.LC56
	.word	.LC2
	.word	.LC57
	.word	.LC58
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
.LC59:
	.ascii	"Read Transaction logs\000"
.LC60:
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
	beq	.L204
	ldrb	r9, [r3, #9]	@ zero_extendqisi2
	cmp	r9, #0
	beq	.L204
	movs	r6, #1
	strb	r6, [r3, #62]
	movw	r1, #40783
	bl	emv_poller_req_get_data
	mov	r4, r0
	cmp	r0, #0
	bne	.L195
	ldr	r2, .L209
	ldr	r1, .L209+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	str	r3, [sp, #8]
.L202:
	ldr	r1, [sp, #8]
	mov	r2, r6
	mov	r0, r5
	bl	emv_poller_read_sfi_record
	mov	r4, r0
	cmp	r0, #0
	bne	.L196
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
	cbnz	r0, .L197
	add	r3, r7, #10
	str	r3, [sp, #12]
	add	r3, r7, #8
	str	r3, [sp, #16]
	mov	r7, r4
.L198:
	ldrb	r3, [sp, #28]	@ zero_extendqisi2
	cmp	r3, fp
	bcs	.L199
	cmp	r10, r7
	bhi	.L200
.L199:
	ldr	r2, [r5, #8]
	ldrb	r3, [r2, #61]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #15
	strb	r3, [r2, #61]
	bls	.L201
	mov	ip, #2
	.syntax unified
	sukima1934:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L197:
	ldr	r3, [sp, #8]
	ldr	r2, .L209+8
	ldr	r1, .L209+4
	str	r6, [sp]
	movs	r0, #6
	bl	furi_log_print_format
	movs	r4, #2
.L196:
	ldr	r3, [r5, #8]
	movs	r2, #0
	strb	r2, [r3, #62]
.L195:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L200:
	add	r3, sp, #28
	str	r3, [sp]
	ldr	r0, [sp, #12]
	add	r3, sp, #29
	add	r2, sp, #30
	mov	r1, fp
	bl	emv_parse_tag
	cmp	r0, #0
	beq	.L197
	ldrb	r2, [sp, #29]	@ zero_extendqisi2
	ldr	r3, [sp, #16]
	ldrh	r1, [sp, #30]
	str	r2, [sp, #20]
	add	r0, r8, r7
	bl	emv_decode_tlv_tag.isra.0
	ldr	r2, [sp, #20]
	add	r2, r2, r7
	uxtb	r7, r2
	b	.L198
.L201:
	adds	r6, r6, #1
	uxtb	r6, r6
	cmp	r9, r6
	bcs	.L202
	b	.L196
.L204:
	movs	r4, #2
	b	.L195
.L210:
	.align	2
.L209:
	.word	.LC59
	.word	.LC2
	.word	.LC60
	.size	emv_poller_read_log_entry, .-emv_poller_read_log_entry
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
.LC41:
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
