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
@ Furi log format
.LC0:
	.ascii	"Mifare Plus EV1\000"
.LC1:
	.ascii	"MfPlus\000"
@ Furi log format
.LC2:
	.ascii	"Mifare Plus EV2\000"
@ Furi log format
.LC3:
	.ascii	"Unknown Mifare Plus EV type\000"
@ Furi log format
.LC4:
	.ascii	"2K\000"
@ Furi log format
.LC5:
	.ascii	"4K\000"
@ Furi log format
.LC6:
	.ascii	"Unknown storage size\000"
@ Furi log format
.LC7:
	.ascii	"Mifare Plus EV1/2 SL3\000"
@ Furi log format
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
	.ascii	"SE\000"
.LC10:
	.ascii	"X\000"
.LC11:
	.ascii	"S\000"
@ Furi log format
.LC12:
	.ascii	"Sak %02X but no known Mifare Plus type\000"
@ Furi log format
.LC13:
	.ascii	"Mifare Plus %c SL3\000"
@ Furi log format
.LC14:
	.ascii	"Sak 20 but no known Mifare Plus type (%"
	.ascii	"c)\000"
@ Furi log format
.LC15:
	.ascii	"Mifare Plus %s %uK SL%u\000"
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
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r8, r0
	ldr	r0, [r0, #12]
	mov	r5, r1
	bl	simple_array_get_count
	cmp	r0, #7
	bne	.L23
	ldr	r0, [r8, #12]
	bl	simple_array_cget_data
	ldr	r3, [r8]
	ldrb	r4, [r3, #13]	@ zero_extendqisi2
	cmp	r4, #8
	mov	r9, r0
	beq	.L43
	cmp	r4, #16
	beq	.L44
	cmp	r4, #24
	beq	.L46
	cmp	r4, #32
	bne	.L55
.L46:
	movs	r6, #2
	b	.L24
.L29:
	adds	r7, r7, #1
	cmp	r7, #4
	add	r10, r10, #7
	bne	.L27
.L28:
	ldr	r2, .L65
	mov	r3, r4
.L58:
	ldr	r1, .L65+4
	movs	r0, #5
	bl	furi_log_print_format
.L23:
	movs	r0, #3
.L35:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L43:
	movs	r6, #1
.L24:
	ldr	r10, .L65+32
	movs	r7, #0
.L27:
	movs	r2, #7
	mov	r1, r10
	mov	r0, r9
	bl	memcmp
	cmp	r0, #0
	bne	.L29
	cmp	r4, #24
	bne	.L30
	cmp	r7, #1
	bhi	.L28
	cbnz	r7, .L31
	movs	r3, #3
	strb	r3, [r5, #32]
	strb	r6, [r5, #33]
	movs	r4, #1
	b	.L63
.L30:
	cmp	r4, #32
	beq	.L33
	movs	r4, #1
	cbz	r7, .L36
	cmp	r7, r4
	beq	.L31
.L37:
	movs	r3, #4
	strh	r3, [r5, #32]	@ movhi
	ldr	r3, .L65+8
	strb	r4, [r5, #34]
	movs	r6, #0
.L39:
	movs	r2, #1
	lsls	r2, r2, r6
	str	r2, [sp]
	movs	r0, #5
	ldr	r2, .L65+12
	ldr	r1, .L65+4
	str	r4, [sp, #4]
	bl	furi_log_print_format
	movs	r0, #0
	b	.L35
.L33:
	cbz	r7, .L47
	cmp	r7, #1
	beq	.L48
	movs	r4, #3
	b	.L37
.L36:
	movs	r3, #3
	strb	r3, [r5, #32]
	strb	r6, [r5, #33]
.L63:
	strb	r4, [r5, #34]
.L60:
	ldr	r3, .L65+16
	b	.L39
.L31:
	movs	r3, #5
	strb	r3, [r5, #32]
	strb	r6, [r5, #33]
	movs	r4, #1
.L64:
	strb	r4, [r5, #34]
.L59:
	ldr	r3, .L65+20
	b	.L39
.L47:
	movs	r4, #3
	movs	r7, #83
.L38:
	ldr	r2, .L65+24
	ldr	r1, .L65+4
	mov	r3, r7
	movs	r0, #5
	bl	furi_log_print_format
	movs	r1, #3
	strb	r4, [r5, #32]
	strb	r1, [r5, #34]
	ldr	r3, [r8]
	ldrb	r2, [r3, #11]	@ zero_extendqisi2
	and	r2, r2, #15
	cmp	r2, #4
	bne	.L40
	movs	r6, #1
	strb	r6, [r5, #33]
	cmp	r4, r1
.L62:
	beq	.L60
	mov	r4, r1
	b	.L59
.L48:
	movs	r4, #5
	movs	r7, #88
	b	.L38
.L40:
	cmp	r2, #2
	bne	.L41
	strb	r6, [r5, #33]
	cmp	r4, #3
	b	.L62
.L41:
	ldr	r2, .L65+28
	mov	r3, r7
	b	.L58
.L55:
	cmp	r4, #17
	bne	.L23
	movs	r6, #2
.L25:
	movs	r3, #5
	strb	r3, [r5, #32]
	strb	r6, [r5, #33]
	movs	r4, #2
	b	.L64
.L44:
	movs	r6, #1
	b	.L25
.L66:
	.align	2
.L65:
	.word	.LC12
	.word	.LC1
	.word	.LC9
	.word	.LC15
	.word	.LC11
	.word	.LC10
	.word	.LC13
	.word	.LC14
	.word	mf_plus_ats_t1_tk_values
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
	bne	.L68
	mov	r0, r5
	mov	r1, r4
	bl	bit_buffer_write_bytes
	movs	r0, #0
.L69:
	pop	{r3, r4, r5, pc}
.L68:
	movs	r2, #28
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r0, #3
	b	.L69
	.size	mf_plus_version_parse, .-mf_plus_version_parse
	.section	.rodata.mf_plus_version_load.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"PICC Version\000"
	.section	.rodata.mf_plus_security_level_load.str1.1,"aMS",%progbits,1
.LC17:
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
	ldr	r1, .L81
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
	bhi	.L74
	tbb	[pc, r3]
.L76:
	.byte	(.L80-.L76)/2
	.byte	(.L78-.L76)/2
	.byte	(.L77-.L76)/2
	.byte	(.L75-.L76)/2
	.p2align 1
.L78:
	movs	r3, #1
.L79:
	mov	r0, r4
	strb	r3, [r5]
	bl	furi_string_free
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L77:
	movs	r3, #2
	b	.L79
.L75:
	movs	r3, #3
	b	.L79
.L74:
	movs	r3, #4
	b	.L79
.L80:
	movs	r3, #0
	b	.L79
.L82:
	.align	2
.L81:
	.word	.LC17
	.size	mf_plus_security_level_load, .-mf_plus_security_level_load
	.section	.rodata.mf_plus_type_load.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"Card Type\000"
.LC19:
	.ascii	"Mifare Plus\000"
.LC20:
	.ascii	"Mifare Plus X\000"
.LC21:
	.ascii	"Mifare Plus S\000"
.LC22:
	.ascii	"Mifare Plus SE\000"
.LC23:
	.ascii	"Mifare Plus EV1\000"
.LC24:
	.ascii	"Mifare Plus EV2\000"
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
	ldr	r1, .L91
	mov	r4, r0
	mov	r2, r0
	mov	r0, r6
	bl	flipper_format_read_string
	ldr	r1, .L91+4
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L85
	ldr	r1, .L91+8
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L86
	ldr	r1, .L91+12
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L87
	ldr	r1, .L91+16
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L88
	ldr	r1, .L91+20
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L89
	ldr	r1, .L91+24
	mov	r0, r4
	bl	furi_string_equal_str
	cmp	r0, #0
	ite	ne
	movne	r3, #2
	moveq	r3, #6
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
	movs	r3, #5
	b	.L84
.L87:
	movs	r3, #3
	b	.L84
.L88:
	movs	r3, #4
	b	.L84
.L89:
	movs	r3, #1
	b	.L84
.L92:
	.align	2
.L91:
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.size	mf_plus_type_load, .-mf_plus_type_load
	.section	.rodata.mf_plus_size_load.str1.1,"aMS",%progbits,1
.LC25:
	.ascii	"Memory Size\000"
.LC26:
	.ascii	"1K\000"
.LC27:
	.ascii	"2K\000"
.LC28:
	.ascii	"4K\000"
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
	ldr	r1, .L97
	mov	r4, r0
	mov	r2, r0
	mov	r0, r6
	bl	flipper_format_read_string
	ldr	r1, .L97+4
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L95
	ldr	r1, .L97+8
	mov	r0, r4
	bl	furi_string_equal_str
	cbnz	r0, .L96
	ldr	r1, .L97+12
	mov	r0, r4
	bl	furi_string_equal_str
	rsb	r3, r0, #3
	uxtb	r3, r3
.L94:
	mov	r0, r4
	strb	r3, [r5]
	bl	furi_string_free
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L95:
	movs	r3, #0
	b	.L94
.L96:
	movs	r3, #1
	b	.L94
.L98:
	.align	2
.L97:
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.size	mf_plus_size_load, .-mf_plus_size_load
	.section	.rodata.mf_plus_security_level_save.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"SL0\000"
.LC30:
	.ascii	"SL1\000"
.LC31:
	.ascii	"SL2\000"
.LC32:
	.ascii	"SL3\000"
.LC33:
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
	bhi	.L103
	tbb	[pc, r3]
.L105:
	.byte	(.L108-.L105)/2
	.byte	(.L107-.L105)/2
	.byte	(.L106-.L105)/2
	.byte	(.L104-.L105)/2
	.p2align 1
.L108:
	ldr	r1, .L111
.L110:
	mov	r0, r4
	bl	furi_string_cat_str
	ldr	r1, .L111+4
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_write_string
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L107:
	ldr	r1, .L111+8
	b	.L110
.L106:
	ldr	r1, .L111+12
	b	.L110
.L104:
	ldr	r1, .L111+16
	b	.L110
.L103:
	ldr	r1, .L111+20
	b	.L110
.L112:
	.align	2
.L111:
	.word	.LC29
	.word	.LC17
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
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
	bhi	.L114
	tbb	[pc, r3]
.L116:
	.byte	(.L121-.L116)/2
	.byte	(.L120-.L116)/2
	.byte	(.L119-.L116)/2
	.byte	(.L118-.L116)/2
	.byte	(.L117-.L116)/2
	.byte	(.L115-.L116)/2
	.p2align 1
.L121:
	ldr	r1, .L124
.L123:
	mov	r0, r4
	bl	furi_string_cat_str
	ldr	r1, .L124+4
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_write_string
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L115:
	ldr	r1, .L124+8
	b	.L123
.L118:
	ldr	r1, .L124+12
	b	.L123
.L117:
	ldr	r1, .L124+16
	b	.L123
.L120:
	ldr	r1, .L124+20
	b	.L123
.L119:
	ldr	r1, .L124+24
	b	.L123
.L114:
	ldr	r1, .L124+28
	b	.L123
.L125:
	.align	2
.L124:
	.word	.LC19
	.word	.LC18
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC33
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
	beq	.L127
	cmp	r3, #2
	beq	.L128
	cbnz	r3, .L129
	ldr	r1, .L132
.L131:
	bl	furi_string_cat_str
	ldr	r1, .L132+4
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_write_string
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L127:
	ldr	r1, .L132+8
	b	.L131
.L128:
	ldr	r1, .L132+12
	b	.L131
.L129:
	ldr	r1, .L132+16
	b	.L131
.L133:
	.align	2
.L132:
	.word	.LC26
	.word	.LC25
	.word	.LC27
	.word	.LC28
	.word	.LC33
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
