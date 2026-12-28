@ Main firmware build of lib/nfc/protocols/mf_plus/mf_plus_i.c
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
	.file	"mf_plus_i.c"
	.text
	.section	.rodata.mf_plus_get_type_from_version.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Mifare Plus EV1\000"
.LC1:
	.ascii	"MfPlus\000"
.LC2:
	.ascii	"Mifare Plus EV2\000"
.LC3:
	.ascii	"Unknown Mifare Plus EV type\000"
.LC4:
	.ascii	"2K\000"
.LC5:
	.ascii	"4K\000"
.LC6:
	.ascii	"Unknown storage size\000"
.LC7:
	.ascii	"Mifare Plus EV1/2 SL3\000"
.LC8:
	.ascii	"Mifare Plus EV1/2 SL1\000"
	.section	.text.mf_plus_get_type_from_version,"ax",%progbits
	.align	1
	.global	mf_plus_get_type_from_version
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_get_type_from_version, %function
mf_plus_get_type_from_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r1, #5]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #2
	mov	r5, r0
	mov	r4, r1
	bne	.L13
	ldrb	r2, [r1, #7]	@ zero_extendqisi2
	cmp	r2, #17
	beq	.L3
	cmp	r2, #34
	beq	.L4
	movs	r3, #6
	ldr	r2, .L19
	strb	r3, [r1, #32]
	b	.L16
.L3:
	movs	r3, #1
	ldr	r2, .L19+4
	strb	r3, [r1, #32]
.L16:
	ldr	r1, .L19+8
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r3, [r4, #9]	@ zero_extendqisi2
	cmp	r3, #22
	beq	.L7
	cmp	r3, #24
	beq	.L8
	movs	r3, #3
	ldr	r2, .L19+12
	strb	r3, [r4, #33]
	b	.L17
.L4:
	ldr	r2, .L19+16
	strb	r3, [r1, #32]
	b	.L16
.L7:
	movs	r3, #1
	ldr	r2, .L19+20
	strb	r3, [r4, #33]
.L17:
	ldr	r1, .L19+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5]
	ldr	r1, .L19+8
	ldrb	r3, [r3, #13]	@ zero_extendqisi2
	cmp	r3, #32
	ite	eq
	moveq	r3, #3
	movne	r3, #1
	mov	r0, #5
	itete	eq
	ldreq	r2, .L19+24
	ldrne	r2, .L19+28
	strbeq	r3, [r4, #34]
	strbne	r3, [r4, #34]
	bl	furi_log_print_format
	movs	r0, #0
.L2:
	pop	{r3, r4, r5, pc}
.L8:
	movs	r3, #2
	ldr	r2, .L19+32
	strb	r3, [r4, #33]
	b	.L17
.L13:
	movs	r0, #3
	b	.L2
.L20:
	.align	2
.L19:
	.word	.LC3
	.word	.LC0
	.word	.LC1
	.word	.LC6
	.word	.LC2
	.word	.LC4
	.word	.LC7
	.word	.LC8
	.word	.LC5
	.size	mf_plus_get_type_from_version, .-mf_plus_get_type_from_version
	.section	.rodata.mf_plus_get_type_from_iso4.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Mifare Plus S 2K SL1\000"
.LC10:
	.ascii	"Mifare Plus X 2K SL1\000"
.LC11:
	.ascii	"Mifare Plus SE 1K SL1\000"
.LC12:
	.ascii	"Sak 08 but no known Mifare Plus type\000"
.LC13:
	.ascii	"Mifare Plus X 2K SL2\000"
.LC14:
	.ascii	"Mifare Plus X 4K SL2\000"
.LC15:
	.ascii	"Mifare Plus S 4K SL1\000"
.LC16:
	.ascii	"Mifare Plus X 4K SL1\000"
.LC17:
	.ascii	"Sak 18 but no known Mifare Plus type\000"
.LC18:
	.ascii	"Mifare Plus S SL3\000"
.LC19:
	.ascii	"Mifare Plus S 2K SL3\000"
.LC20:
	.ascii	"Mifare Plus S 4K SL3\000"
.LC21:
	.ascii	"Sak 20 but no known Mifare Plus type (S)\000"
.LC22:
	.ascii	"Mifare Plus X SL3\000"
.LC23:
	.ascii	"Mifare Plus X 2K SL3\000"
.LC24:
	.ascii	"Mifare Plus X 4K SL3\000"
.LC25:
	.ascii	"Sak 20 but no known Mifare Plus type (X)\000"
.LC26:
	.ascii	"Mifare Plus SE 1K SL3\000"
.LC27:
	.ascii	"Sak 20 but no known Mifare Plus type\000"
	.section	.text.mf_plus_get_type_from_iso4,"ax",%progbits
	.align	1
	.global	mf_plus_get_type_from_iso4
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_get_type_from_iso4, %function
mf_plus_get_type_from_iso4:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r0, [r0, #12]
	mov	r4, r1
	bl	simple_array_get_count
	cmp	r0, #7
	mov	r5, r0
	bne	.L22
	ldr	r0, [r7, #12]
	bl	simple_array_cget_data
	ldr	r3, [r7]
	ldrb	r3, [r3, #13]	@ zero_extendqisi2
	cmp	r3, #17
	mov	r6, r0
	beq	.L23
	bhi	.L24
	cmp	r3, #8
	beq	.L25
	cmp	r3, #16
	beq	.L26
.L22:
	movs	r0, #3
.L29:
	pop	{r3, r4, r5, r6, r7, pc}
.L24:
	cmp	r3, #24
	beq	.L27
	cmp	r3, #32
	bne	.L22
	ldr	r1, .L55
	mov	r2, r5
	bl	memcmp
	cmp	r0, #0
	bne	.L37
	ldr	r2, .L55+4
	ldr	r1, .L55+8
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #3
	strb	r3, [r4, #32]
	strb	r3, [r4, #34]
	ldr	r3, [r7]
	ldrb	r3, [r3, #11]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #4
	bne	.L38
	movs	r3, #1
	ldr	r2, .L55+12
	strb	r3, [r4, #33]
	b	.L54
.L25:
	ldr	r1, .L55
	mov	r2, r5
	bl	memcmp
	cbnz	r0, .L30
	movw	r3, #259
	strh	r3, [r4, #32]	@ movhi
	ldr	r2, .L55+16
	movs	r3, #1
	strb	r3, [r4, #34]
.L54:
	ldr	r1, .L55+8
	movs	r0, #5
	b	.L52
.L30:
	ldr	r1, .L55+20
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cbnz	r0, .L32
	movw	r3, #261
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #1
	ldr	r2, .L55+24
	strb	r3, [r4, #34]
	b	.L54
.L32:
	ldr	r1, .L55+28
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cbz	r0, .L33
	ldr	r1, .L55+32
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cbnz	r0, .L34
.L33:
	movs	r3, #4
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #1
	ldr	r2, .L55+36
	strb	r3, [r4, #34]
	b	.L54
.L34:
	ldr	r2, .L55+40
.L51:
	ldr	r1, .L55+8
	movs	r0, #5
	bl	furi_log_print_format
	b	.L22
.L26:
	movw	r3, #261
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #2
	ldr	r2, .L55+44
	strb	r3, [r4, #34]
	b	.L54
.L23:
	movw	r3, #517
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #2
	ldr	r2, .L55+48
	strb	r3, [r4, #34]
	b	.L54
.L27:
	ldr	r1, .L55
	mov	r2, r5
	bl	memcmp
	cbnz	r0, .L35
	movw	r3, #515
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #1
	ldr	r2, .L55+52
	strb	r3, [r4, #34]
	b	.L54
.L35:
	ldr	r1, .L55+20
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cbnz	r0, .L36
	movw	r3, #517
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #1
	ldr	r2, .L55+56
	strb	r3, [r4, #34]
	b	.L54
.L36:
	ldr	r2, .L55+60
	b	.L51
.L38:
	cmp	r3, #2
	bne	.L39
	ldr	r2, .L55+64
	strb	r3, [r4, #33]
	b	.L54
.L39:
	ldr	r2, .L55+68
	b	.L51
.L37:
	ldr	r1, .L55+20
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cbnz	r0, .L40
	movs	r3, #3
	movs	r5, #5
	strb	r3, [r4, #34]
	ldr	r2, .L55+72
	ldr	r1, .L55+8
	strb	r5, [r4, #32]
	mov	r0, r5
	bl	furi_log_print_format
	ldr	r3, [r7]
	ldrb	r3, [r3, #11]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #4
	bne	.L41
	movs	r3, #1
	ldr	r2, .L55+76
	strb	r3, [r4, #33]
.L53:
	ldr	r1, .L55+8
	mov	r0, r5
.L52:
	bl	furi_log_print_format
	movs	r0, #0
	b	.L29
.L41:
	cmp	r3, #2
	bne	.L42
	ldr	r2, .L55+80
	strb	r3, [r4, #33]
	b	.L53
.L42:
	ldr	r2, .L55+84
	b	.L51
.L40:
	ldr	r1, .L55+28
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cbz	r0, .L43
	ldr	r1, .L55+32
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cbnz	r0, .L44
.L43:
	movs	r3, #4
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #3
	ldr	r2, .L55+88
	strb	r3, [r4, #34]
	b	.L54
.L44:
	ldr	r2, .L55+92
	b	.L51
.L56:
	.align	2
.L55:
	.word	mf_plus_ats_t1_tk_values
	.word	.LC18
	.word	.LC1
	.word	.LC19
	.word	.LC9
	.word	mf_plus_ats_t1_tk_values+7
	.word	.LC10
	.word	mf_plus_ats_t1_tk_values+14
	.word	mf_plus_ats_t1_tk_values+21
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.size	mf_plus_get_type_from_iso4, .-mf_plus_get_type_from_iso4
	.section	.text.mf_plus_version_parse,"ax",%progbits
	.align	1
	.global	mf_plus_version_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_version_parse, %function
mf_plus_version_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #28
	mov	r2, r0
	bne	.L58
	mov	r0, r5
	mov	r1, r4
	bl	bit_buffer_write_bytes
	movs	r0, #0
.L59:
	pop	{r3, r4, r5, pc}
.L58:
	movs	r2, #28
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r0, #3
	b	.L59
	.size	mf_plus_version_parse, .-mf_plus_version_parse
	.section	.rodata.mf_plus_version_load.str1.1,"aMS",%progbits,1
.LC28:
	.ascii	"PICC Version\000"
	.section	.text.mf_plus_version_load,"ax",%progbits
	.align	1
	.global	mf_plus_version_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_version_load, %function
mf_plus_version_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #28
	mov	r0, r1
	ldr	r1, .L61
	b	flipper_format_read_hex
.L62:
	.align	2
.L61:
	.word	.LC28
	.size	mf_plus_version_load, .-mf_plus_version_load
	.section	.rodata.mf_plus_security_level_load.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"Security Level\000"
	.section	.text.mf_plus_security_level_load,"ax",%progbits
	.align	1
	.global	mf_plus_security_level_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_security_level_load, %function
mf_plus_security_level_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r1, .L71
	mov	r2, r0
	mov	r4, r0
	mov	r0, r6
	bl	flipper_format_read_string
	mov	r0, r4
	bl	furi_string_utf8_length
	subs	r1, r0, #1
	mov	r0, r4
	bl	furi_string_get_char
	sub	r3, r0, #48
	cmp	r3, #3
	bhi	.L64
	tbb	[pc, r3]
.L66:
	.byte	(.L70-.L66)/2
	.byte	(.L68-.L66)/2
	.byte	(.L67-.L66)/2
	.byte	(.L65-.L66)/2
	.p2align 1
.L68:
	movs	r3, #1
.L69:
	mov	r0, r4
	strb	r3, [r5]
	bl	furi_string_free
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L67:
	movs	r3, #2
	b	.L69
.L65:
	movs	r3, #3
	b	.L69
.L64:
	movs	r3, #4
	b	.L69
.L70:
	movs	r3, #0
	b	.L69
.L72:
	.align	2
.L71:
	.word	.LC29
	.size	mf_plus_security_level_load, .-mf_plus_security_level_load
	.section	.rodata.mf_plus_type_load.str1.1,"aMS",%progbits,1
.LC30:
	.ascii	"Card Type\000"
.LC31:
	.ascii	"Mifare Plus\000"
.LC32:
	.ascii	"Mifare Plus X\000"
.LC33:
	.ascii	"Mifare Plus S\000"
.LC34:
	.ascii	"Mifare Plus SE\000"
	.section	.text.mf_plus_type_load,"ax",%progbits
	.align	1
	.global	mf_plus_type_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_type_load, %function
mf_plus_type_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r1, .L81
	mov	r4, r0
	mov	r2, r0
	mov	r0, r6
	bl	flipper_format_read_string
	ldr	r1, .L81+4
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L75
	ldr	r1, .L81+8
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L76
	ldr	r1, .L81+12
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L77
	ldr	r1, .L81+16
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L78
	ldr	r1, .L81+20
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L79
	ldr	r1, .L81+24
	mov	r0, r4
	bl	furi_string_equal_str
	cmp	r0, #0
	ite	ne
	movne	r3, #2
	moveq	r3, #6
.L74:
	mov	r0, r4
	strb	r3, [r5]
	bl	furi_string_free
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L75:
	movs	r3, #0
	b	.L74
.L76:
	movs	r3, #5
	b	.L74
.L77:
	movs	r3, #3
	b	.L74
.L78:
	movs	r3, #4
	b	.L74
.L79:
	movs	r3, #1
	b	.L74
.L82:
	.align	2
.L81:
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC0
	.word	.LC2
	.size	mf_plus_type_load, .-mf_plus_type_load
	.section	.rodata.mf_plus_size_load.str1.1,"aMS",%progbits,1
.LC35:
	.ascii	"Memory Size\000"
.LC36:
	.ascii	"1K\000"
	.section	.text.mf_plus_size_load,"ax",%progbits
	.align	1
	.global	mf_plus_size_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_size_load, %function
mf_plus_size_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r1, .L87
	mov	r4, r0
	mov	r2, r0
	mov	r0, r6
	bl	flipper_format_read_string
	ldr	r1, .L87+4
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L85
	ldr	r1, .L87+8
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L86
	ldr	r1, .L87+12
	mov	r0, r4
	bl	furi_string_equal_str
	rsb	r3, r0, #3
	uxtb	r3, r3
.L84:
	mov	r0, r4
	strb	r3, [r5]
	bl	furi_string_free
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L85:
	movs	r3, #0
	b	.L84
.L86:
	movs	r3, #1
	b	.L84
.L88:
	.align	2
.L87:
	.word	.LC35
	.word	.LC36
	.word	.LC4
	.word	.LC5
	.size	mf_plus_size_load, .-mf_plus_size_load
	.section	.text.mf_plus_version_save,"ax",%progbits
	.align	1
	.global	mf_plus_version_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_version_save, %function
mf_plus_version_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #28
	mov	r0, r1
	ldr	r1, .L90
	b	flipper_format_write_hex
.L91:
	.align	2
.L90:
	.word	.LC28
	.size	mf_plus_version_save, .-mf_plus_version_save
	.section	.rodata.mf_plus_security_level_save.str1.1,"aMS",%progbits,1
.LC37:
	.ascii	"SL0\000"
.LC38:
	.ascii	"SL1\000"
.LC39:
	.ascii	"SL2\000"
.LC40:
	.ascii	"SL3\000"
.LC41:
	.ascii	"Unknown\000"
	.section	.text.mf_plus_security_level_save,"ax",%progbits
	.align	1
	.global	mf_plus_security_level_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_security_level_save, %function
mf_plus_security_level_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r1
	bl	furi_string_alloc
	ldrb	r3, [r6]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r3, #3
	bhi	.L93
	tbb	[pc, r3]
.L95:
	.byte	(.L98-.L95)/2
	.byte	(.L97-.L95)/2
	.byte	(.L96-.L95)/2
	.byte	(.L94-.L95)/2
	.p2align 1
.L98:
	ldr	r1, .L101
.L100:
	mov	r0, r4
	bl	furi_string_cat_str
	ldr	r1, .L101+4
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_write_string
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L97:
	ldr	r1, .L101+8
	b	.L100
.L96:
	ldr	r1, .L101+12
	b	.L100
.L94:
	ldr	r1, .L101+16
	b	.L100
.L93:
	ldr	r1, .L101+20
	b	.L100
.L102:
	.align	2
.L101:
	.word	.LC37
	.word	.LC29
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.size	mf_plus_security_level_save, .-mf_plus_security_level_save
	.section	.text.mf_plus_type_save,"ax",%progbits
	.align	1
	.global	mf_plus_type_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_type_save, %function
mf_plus_type_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r1
	bl	furi_string_alloc
	ldrb	r3, [r6]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r3, #5
	bhi	.L104
	tbb	[pc, r3]
.L106:
	.byte	(.L111-.L106)/2
	.byte	(.L110-.L106)/2
	.byte	(.L109-.L106)/2
	.byte	(.L108-.L106)/2
	.byte	(.L107-.L106)/2
	.byte	(.L105-.L106)/2
	.p2align 1
.L111:
	ldr	r1, .L114
.L113:
	mov	r0, r4
	bl	furi_string_cat_str
	ldr	r1, .L114+4
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_write_string
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L105:
	ldr	r1, .L114+8
	b	.L113
.L108:
	ldr	r1, .L114+12
	b	.L113
.L107:
	ldr	r1, .L114+16
	b	.L113
.L110:
	ldr	r1, .L114+20
	b	.L113
.L109:
	ldr	r1, .L114+24
	b	.L113
.L104:
	ldr	r1, .L114+28
	b	.L113
.L115:
	.align	2
.L114:
	.word	.LC31
	.word	.LC30
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC0
	.word	.LC2
	.word	.LC41
	.size	mf_plus_type_save, .-mf_plus_type_save
	.section	.text.mf_plus_size_save,"ax",%progbits
	.align	1
	.global	mf_plus_size_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_size_save, %function
mf_plus_size_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r1
	bl	furi_string_alloc
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r4, r0
	beq	.L117
	cmp	r3, #2
	beq	.L118
	cbnz	r3, .L119
	ldr	r1, .L122
.L121:
	bl	furi_string_cat_str
	ldr	r1, .L122+4
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_write_string
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L117:
	ldr	r1, .L122+8
	b	.L121
.L118:
	ldr	r1, .L122+12
	b	.L121
.L119:
	ldr	r1, .L122+16
	b	.L121
.L123:
	.align	2
.L122:
	.word	.LC36
	.word	.LC35
	.word	.LC4
	.word	.LC5
	.word	.LC41
	.size	mf_plus_size_save, .-mf_plus_size_save
	.global	mf_plus_ats_t1_tk_values
	.section	.rodata.mf_plus_ats_t1_tk_values,"a"
	.type	mf_plus_ats_t1_tk_values, %object
	.size	mf_plus_ats_t1_tk_values, 28
mf_plus_ats_t1_tk_values:
	.ascii	"\301\005//\0005\307"
	.ascii	"\301\005//\001\274\326"
	.ascii	"\301\005!0\000\366\321"
	.ascii	"\301\005!0\020\366\321"
