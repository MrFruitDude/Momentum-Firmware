@ Main firmware build of lib/nfc/protocols/st25tb/st25tb.c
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
	.file	"st25tb.c"
	.text
	.section	.text.st25tb_alloc,"ax",%progbits
	.align	1
	.global	st25tb_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_alloc, %function
st25tb_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #528
	b	malloc
	.size	st25tb_alloc, .-st25tb_alloc
	.section	.rodata.st25tb_get_base_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"No base data\000"
	.section	.text.st25tb_get_base_data,"ax",%progbits
	.align	1
	.global	st25tb_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_get_base_data, %function
st25tb_get_base_data:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L3
	.syntax unified
	sukima15:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	.align	2
.L3:
	.word	.LC0
	.size	st25tb_get_base_data, .-st25tb_get_base_data
	.section	.rodata.st25tb_load.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"ST25TB Type\000"
.LC2:
	.ascii	"Block %d\000"
.LC3:
	.ascii	"System OTP Block\000"
	.section	.text.st25tb_load,"ax",%progbits
	.align	1
	.global	st25tb_load
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_load, %function
st25tb_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	mov	r7, r2
	mov	r4, r0
	cbnz	r0, .L6
.L29:
	mov	ip, #2
	.syntax unified
	sukima38:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	cmp	r1, #0
	beq	.L29
	bl	furi_string_alloc
	cmp	r7, #3
	mov	r5, r0
	bhi	.L8
.L10:
	movs	r4, #0
.L9:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L8:
	mov	r2, r0
	ldr	r1, .L30
	mov	r0, r6
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L10
	ldr	r8, .L30+8
	movs	r7, #0
	mov	r10, r7
	mov	r9, r8
.L12:
	ldr	r1, [r8, #8]
	mov	r0, r5
	bl	furi_string_equal_str
	cbz	r0, .L11
	strb	r7, [r4, #8]
	mov	r10, r0
.L11:
	adds	r7, r7, #1
	cmp	r7, #6
	add	r8, r8, #12
	bne	.L12
	cmp	r10, #0
	beq	.L10
	ldr	fp, .L30+12
	mov	r8, #0
	mov	r10, #12
	b	.L13
.L14:
	mov	r2, r7
	mov	r1, fp
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	adds	r2, r7, #3
	mov	r1, r0
	movs	r3, #4
	add	r2, r4, r2, lsl #2
	mov	r0, r6
	bl	flipper_format_read_hex
	add	r8, r8, #1
	cmp	r0, #0
	beq	.L10
.L13:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	mul	r3, r10, r3
	uxtb	r7, r8
	ldrb	r3, [r9, r3]	@ zero_extendqisi2
	cmp	r3, r7
	bhi	.L14
	add	r2, r4, #524
	ldr	r1, .L30+4
	movs	r3, #4
	mov	r0, r6
	bl	flipper_format_read_hex
	mov	r4, r0
	b	.L9
.L31:
	.align	2
.L30:
	.word	.LC1
	.word	.LC3
	.word	st25tb_features
	.word	.LC2
	.size	st25tb_load, .-st25tb_load
	.section	.rodata.st25tb_save.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"ST25TB specific data\000"
	.section	.text.st25tb_save,"ax",%progbits
	.align	1
	.global	st25tb_save
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_save, %function
st25tb_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L33
.L47:
	mov	ip, #2
	.syntax unified
	sukima162:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r1, #0
	beq	.L47
	bl	furi_string_alloc
	ldr	r1, .L48
	mov	r6, r0
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cbnz	r0, .L35
.L38:
	movs	r4, #0
.L36:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L35:
	ldr	r9, .L48+12
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	ldr	r1, .L48+4
	mov	r10, #12
	mla	r3, r10, r3, r9
	mov	r0, r4
	ldr	r2, [r3, #8]
	bl	flipper_format_write_string_cstr
	cmp	r0, #0
	beq	.L38
	ldr	fp, .L48+16
	mov	r8, #0
	b	.L37
.L39:
	mov	r2, r7
	mov	r1, fp
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	adds	r2, r7, #3
	mov	r1, r0
	movs	r3, #4
	add	r2, r5, r2, lsl #2
	mov	r0, r4
	bl	flipper_format_write_hex
	add	r8, r8, #1
	cmp	r0, #0
	beq	.L38
.L37:
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	mul	r3, r10, r3
	uxtb	r7, r8
	ldrb	r3, [r9, r3]	@ zero_extendqisi2
	cmp	r3, r7
	bhi	.L39
	mov	r0, r4
	ldr	r1, .L48+8
	movs	r3, #4
	add	r2, r5, #524
	bl	flipper_format_write_hex
	mov	r4, r0
	b	.L36
.L49:
	.align	2
.L48:
	.word	.LC4
	.word	.LC1
	.word	.LC3
	.word	st25tb_features
	.word	.LC2
	.size	st25tb_save, .-st25tb_save
	.section	.text.st25tb_copy.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_copy.part.0, %function
st25tb_copy.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima265:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	st25tb_copy.part.0, .-st25tb_copy.part.0
	.thumb_set st25tb_set_uid.part.0,st25tb_copy.part.0
	.thumb_set st25tb_is_equal.part.0,st25tb_copy.part.0
	.thumb_set st25tb_verify.part.0,st25tb_copy.part.0
	.thumb_set st25tb_reset.part.0,st25tb_copy.part.0
	.thumb_set st25tb_free.part.0,st25tb_copy.part.0
	.thumb_set st25tb_get_uid.part.0,st25tb_copy.part.0
	.thumb_set st25tb_get_device_name.part.0,st25tb_copy.part.0
	.section	.text.st25tb_copy,"ax",%progbits
	.align	1
	.global	st25tb_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_copy, %function
st25tb_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L52
	mov	ip, #2
	.syntax unified
	sukima279:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	cbnz	r1, .L53
	bl	st25tb_copy.part.0
.L53:
	mov	r2, #528
	bl	memcpy
	pop	{r3, pc}
	.size	st25tb_copy, .-st25tb_copy
	.section	.text.st25tb_get_device_name,"ax",%progbits
	.align	1
	.global	st25tb_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_get_device_name, %function
st25tb_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L55
	mov	ip, #2
	.syntax unified
	sukima306:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	ldrb	r2, [r0, #8]	@ zero_extendqisi2
	cmp	r2, #5
	bls	.L56
	bl	st25tb_get_device_name.part.0
.L56:
	ldr	r3, .L60
	movs	r0, #12
	mla	r3, r0, r2, r3
	ldrd	r0, r3, [r3, #4]
	cmp	r1, #0
	it	ne
	movne	r0, r3
	pop	{r3, pc}
.L61:
	.align	2
.L60:
	.word	st25tb_features
	.size	st25tb_get_device_name, .-st25tb_get_device_name
	.section	.text.st25tb_get_uid,"ax",%progbits
	.align	1
	.global	st25tb_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_get_uid, %function
st25tb_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L63
	bl	st25tb_get_uid.part.0
.L63:
	cbz	r1, .L64
	movs	r3, #8
	str	r3, [r1]
.L64:
	pop	{r3, pc}
	.size	st25tb_get_uid, .-st25tb_get_uid
	.section	.text.st25tb_free,"ax",%progbits
	.align	1
	.global	st25tb_free
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_free, %function
st25tb_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L69
	bl	st25tb_free.part.0
.L69:
	pop	{r3, lr}
	b	free
	.size	st25tb_free, .-st25tb_free
	.section	.text.st25tb_reset,"ax",%progbits
	.align	1
	.global	st25tb_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_reset, %function
st25tb_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L71
	bl	st25tb_reset.part.0
.L71:
	pop	{r3, lr}
	mov	r2, #528
	movs	r1, #0
	b	memset
	.size	st25tb_reset, .-st25tb_reset
	.section	.rodata.st25tb_verify.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"ST25TB\000"
	.section	.text.st25tb_verify,"ax",%progbits
	.align	1
	.global	st25tb_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_verify, %function
st25tb_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r1
	cbnz	r1, .L73
	bl	st25tb_verify.part.0
.L73:
	pop	{r3, lr}
	ldr	r1, .L74
	b	furi_string_equal_str
.L75:
	.align	2
.L74:
	.word	.LC5
	.size	st25tb_verify, .-st25tb_verify
	.section	.text.st25tb_is_equal,"ax",%progbits
	.align	1
	.global	st25tb_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_is_equal, %function
st25tb_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L77
	mov	ip, #2
	.syntax unified
	sukima435:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
	cbnz	r1, .L78
	bl	st25tb_is_equal.part.0
.L78:
	mov	r2, #528
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	st25tb_is_equal, .-st25tb_is_equal
	.section	.text.st25tb_set_uid,"ax",%progbits
	.align	1
	.global	st25tb_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_set_uid, %function
st25tb_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L80
	mov	ip, #2
	.syntax unified
	sukima470:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	cbnz	r1, .L81
	bl	st25tb_set_uid.part.0
.L81:
	cmp	r2, #8
	itttt	eq
	ldreq	r2, [r1]	@ unaligned
	streq	r2, [r3]	@ unaligned
	ldreq	r2, [r1, #4]	@ unaligned
	streq	r2, [r3, #4]	@ unaligned
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	pop	{r3, pc}
	.size	st25tb_set_uid, .-st25tb_set_uid
	.section	.text.st25tb_get_block_count,"ax",%progbits
	.align	1
	.global	st25tb_get_block_count
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_get_block_count, %function
st25tb_get_block_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #5
	push	{r3, lr}
	bls	.L84
	mov	ip, #2
	.syntax unified
	sukima504:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	movs	r3, #12
	muls	r0, r3, r0
	ldr	r3, .L85
	ldrb	r0, [r3, r0]	@ zero_extendqisi2
	pop	{r3, pc}
.L86:
	.align	2
.L85:
	.word	st25tb_features
	.size	st25tb_get_block_count, .-st25tb_get_block_count
	.section	.rodata.st25tb_get_type_from_uid.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"unsupported st25tb type\000"
	.section	.text.st25tb_get_type_from_uid,"ax",%progbits
	.align	1
	.global	st25tb_get_type_from_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_get_type_from_uid, %function
st25tb_get_type_from_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L88
	mov	ip, #2
.L98:
	.syntax unified
	sukima537:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	lsrs	r3, r3, #2
	cmp	r3, #15
	bhi	.L89
	tbb	[pc, r3]
.L91:
	.byte	(.L96-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L96-.L91)/2
	.byte	(.L97-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L94-.L91)/2
	.byte	(.L93-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L92-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L89-.L91)/2
	.byte	(.L90-.L91)/2
	.p2align 1
.L94:
	movs	r0, #1
.L95:
	pop	{r3, pc}
.L93:
	movs	r0, #4
	b	.L95
.L92:
	movs	r0, #0
	b	.L95
.L90:
	movs	r0, #3
	b	.L95
.L89:
	ldr	ip, .L99
	b	.L98
.L96:
	movs	r0, #5
	b	.L95
.L97:
	movs	r0, #2
	b	.L95
.L100:
	.align	2
.L99:
	.word	.LC6
	.size	st25tb_get_type_from_uid, .-st25tb_get_type_from_uid
	.global	nfc_device_st25tb
	.section	.rodata.nfc_device_st25tb,"a"
	.align	2
	.type	nfc_device_st25tb, %object
	.size	nfc_device_st25tb, 52
nfc_device_st25tb:
	.word	.LC5
	.word	st25tb_alloc
	.word	st25tb_free
	.word	st25tb_reset
	.word	st25tb_copy
	.word	st25tb_verify
	.word	st25tb_load
	.word	st25tb_save
	.word	st25tb_is_equal
	.word	st25tb_get_device_name
	.word	st25tb_get_uid
	.word	st25tb_set_uid
	.word	st25tb_get_base_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"ST25TB512-AT/SRI512\000"
.LC8:
	.ascii	"512AT\000"
.LC9:
	.ascii	"ST25TB512-AC/SRT512\000"
.LC10:
	.ascii	"512AC\000"
.LC11:
	.ascii	"SRIX512\000"
.LC12:
	.ascii	"X512\000"
.LC13:
	.ascii	"ST25TB02K/SRI2K\000"
.LC14:
	.ascii	"2K\000"
.LC15:
	.ascii	"ST25TB04K/SRI4K\000"
.LC16:
	.ascii	"4K\000"
.LC17:
	.ascii	"SRIX4K\000"
.LC18:
	.ascii	"X4K\000"
	.section	.rodata.st25tb_features,"a"
	.align	2
	.type	st25tb_features, %object
	.size	st25tb_features, 72
st25tb_features:
	.byte	16
	.byte	0
	.space	2
	.word	.LC7
	.word	.LC8
	.byte	16
	.byte	1
	.space	2
	.word	.LC9
	.word	.LC10
	.byte	16
	.byte	1
	.space	2
	.word	.LC11
	.word	.LC12
	.byte	64
	.byte	1
	.space	2
	.word	.LC13
	.word	.LC14
	.byte	-128
	.byte	1
	.space	2
	.word	.LC15
	.word	.LC16
	.byte	-128
	.byte	1
	.space	2
	.word	.LC17
	.word	.LC18
