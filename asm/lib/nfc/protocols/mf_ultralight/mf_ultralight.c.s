@ Main firmware build of lib/nfc/protocols/mf_ultralight/mf_ultralight.c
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
	.file	"mf_ultralight.c"
	.text
	.section	.text.mf_ultralight_alloc,"ax",%progbits
	.align	1
	.global	mf_ultralight_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_alloc, %function
mf_ultralight_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r0, #2112
	bl	malloc
	mov	r4, r0
	bl	iso14443_3a_alloc
	str	r0, [r4]
	mov	r0, r4
	pop	{r4, pc}
	.size	mf_ultralight_alloc, .-mf_ultralight_alloc
	.section	.rodata.mf_ultralight_save.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"NTAG/Ultralight specific data\000"
.LC1:
	.ascii	"Data format version\000"
.LC2:
	.ascii	"NTAG/Ultralight type\000"
.LC3:
	.ascii	"Signature\000"
.LC4:
	.ascii	"Mifare version\000"
.LC5:
	.ascii	"Counter\000"
.LC6:
	.ascii	"%s %d\000"
.LC7:
	.ascii	"Tearing\000"
.LC8:
	.ascii	"Pages total\000"
.LC9:
	.ascii	"Pages read\000"
.LC10:
	.ascii	"Page\000"
.LC11:
	.ascii	"Failed authentication attempts\000"
	.section	.text.mf_ultralight_save,"ax",%progbits
	.align	1
	.global	mf_ultralight_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_save, %function
mf_ultralight_save:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L3
.L49:
	mov	ip, #2
	.syntax unified
	sukima30:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	cmp	r1, #0
	beq	.L49
	bl	furi_string_alloc
	mov	r1, r4
	mov	r6, r0
	ldr	r0, [r5]
	bl	iso14443_3a_save
	cmp	r0, #0
	beq	.L5
	ldr	r1, .L50
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L5
	ldr	r2, .L50+4
	ldr	r1, .L50+8
	movs	r3, #1
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L5
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	ldr	r1, .L50+12
	movs	r2, #12
	muls	r3, r2, r3
	ldr	r2, .L50+16
	mov	r0, r4
	ldr	r2, [r2, r3]
	bl	flipper_format_write_string_cstr
	cmp	r0, #0
	beq	.L5
	ldr	r1, .L50+20
	movs	r3, #32
	add	r2, r5, #13
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L5
	ldr	r1, .L50+24
	movs	r3, #8
	adds	r2, r5, #5
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L5
	ldr	r10, .L50+40
	ldr	r9, .L50+44
	ldr	fp, .L50+48
	add	r8, r5, #48
	movs	r7, #0
.L7:
	mov	r3, r7
	mov	r2, r10
	mov	r1, r9
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r8
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L5
	mov	r3, r7
	mov	r2, fp
	mov	r1, r9
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	add	r2, r5, #60
	mov	r1, r0
	movs	r3, #1
	add	r2, r2, r7
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L5
	adds	r7, r7, #1
	cmp	r7, #3
	add	r8, r8, #4
	bne	.L7
	ldrh	r3, [r5, #2106]
	str	r3, [sp]
	ldrh	r3, [r5, #2104]
	str	r3, [sp, #4]
	ldr	r1, .L50+28
	movs	r3, #1
	mov	r2, sp
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L5
	ldr	r1, .L50+32
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L5
	ldr	r9, .L50+52
	ldr	r10, .L50+44
	add	r8, r5, #63
	movs	r7, #0
.L9:
	ldrh	r3, [r5, #2106]
	cmp	r3, r7
	bhi	.L10
	mov	r0, r4
	ldr	r1, .L50+36
	movs	r3, #1
	addw	r2, r5, #2108
	bl	flipper_format_write_uint32
	mov	r4, r0
	cbnz	r0, .L12
.L5:
	movs	r4, #0
.L12:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L10:
	mov	r3, r7
	mov	r2, r9
	mov	r1, r10
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r8
	mov	r1, r0
	movs	r3, #4
	mov	r0, r4
	bl	flipper_format_write_hex
	add	r8, r8, #4
	cmp	r0, #0
	beq	.L5
	adds	r7, r7, #1
	b	.L9
.L51:
	.align	2
.L50:
	.word	.LC0
	.word	mf_ultralight_data_format_version
	.word	.LC1
	.word	.LC2
	.word	mf_ultralight_features
	.word	.LC3
	.word	.LC4
	.word	.LC8
	.word	.LC9
	.word	.LC11
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC10
	.size	mf_ultralight_save, .-mf_ultralight_save
	.section	.text.mf_ultralight_get_device_name.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_device_name.part.0, %function
mf_ultralight_get_device_name.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima250:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	mf_ultralight_get_device_name.part.0, .-mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_get_config_page.part.0,mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_get_pwd_page_num.part.0,mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_get_config_page_num.part.0,mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_get_feature_support_set.part.0,mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_get_uid.part.0,mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_verify.part.0,mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_reset.part.0,mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_free.part.0,mf_ultralight_get_device_name.part.0
	.thumb_set mf_ultralight_get_base_data.part.0,mf_ultralight_get_device_name.part.0
	.section	.text.mf_ultralight_get_device_name,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_device_name, %function
mf_ultralight_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L54
	mov	ip, #2
	.syntax unified
	sukima263:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #11
	bls	.L55
	bl	mf_ultralight_get_device_name.part.0
.L55:
	cmp	r1, #1
	bne	.L56
	subs	r2, r3, #3
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #0
.L56:
	movs	r2, #12
	muls	r3, r2, r3
	ldr	r2, .L57
	ldr	r0, [r2, r3]
	pop	{r3, pc}
.L58:
	.align	2
.L57:
	.word	mf_ultralight_features
	.size	mf_ultralight_get_device_name, .-mf_ultralight_get_device_name
	.section	.text.mf_ultralight_get_base_data,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_base_data, %function
mf_ultralight_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L60
	bl	mf_ultralight_get_base_data.part.0
.L60:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	mf_ultralight_get_base_data, .-mf_ultralight_get_base_data
	.section	.text.mf_ultralight_free,"ax",%progbits
	.align	1
	.global	mf_ultralight_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_free, %function
mf_ultralight_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L62
	bl	mf_ultralight_free.part.0
.L62:
	ldr	r0, [r0]
	bl	iso14443_3a_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_ultralight_free, .-mf_ultralight_free
	.section	.text.mf_ultralight_reset,"ax",%progbits
	.align	1
	.global	mf_ultralight_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_reset, %function
mf_ultralight_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L64
	bl	mf_ultralight_reset.part.0
.L64:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3a_reset
	.size	mf_ultralight_reset, .-mf_ultralight_reset
	.section	.text.mf_ultralight_copy,"ax",%progbits
	.align	1
	.global	mf_ultralight_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_copy, %function
mf_ultralight_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L66
.L70:
	mov	ip, #2
	.syntax unified
	sukima371:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L66:
	cmp	r1, #0
	beq	.L70
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso14443_3a_copy
	ldr	r3, [r4, #48]
	str	r3, [r5, #48]
	ldr	r3, [r4, #52]
	str	r3, [r5, #52]
	ldr	r3, [r4, #56]
	str	r3, [r5, #56]
	ldrb	r3, [r4, #60]	@ zero_extendqisi2
	strb	r3, [r5, #60]
	ldrb	r3, [r4, #61]	@ zero_extendqisi2
	strb	r3, [r5, #61]
	ldrb	r3, [r4, #62]	@ zero_extendqisi2
	strb	r3, [r5, #62]
	mov	r2, #2040
	add	r1, r4, #63
	add	r0, r5, #63
	bl	memmove
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	strb	r3, [r5, #4]
	ldr	r3, [r4, #5]	@ unaligned
	str	r3, [r5, #5]	@ unaligned
	ldr	r3, [r4, #9]	@ unaligned
	str	r3, [r5, #9]	@ unaligned
	add	r2, r5, #13
	add	r3, r4, #13
	add	r1, r4, #45
.L68:
	ldr	r0, [r3], #4	@ unaligned
	str	r0, [r2], #4	@ unaligned
	cmp	r3, r1
	bne	.L68
	ldrh	r3, [r4, #2104]
	strh	r3, [r5, #2104]	@ movhi
	ldrh	r3, [r4, #2106]
	strh	r3, [r5, #2106]	@ movhi
	ldr	r3, [r4, #2108]
	str	r3, [r5, #2108]
	pop	{r3, r4, r5, pc}
	.size	mf_ultralight_copy, .-mf_ultralight_copy
	.section	.text.mf_ultralight_verify,"ax",%progbits
	.align	1
	.global	mf_ultralight_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_verify, %function
mf_ultralight_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r5, r0
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima439:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	cbnz	r1, .L76
	bl	mf_ultralight_verify.part.0
.L76:
	ldr	r8, .L78
	movs	r4, #0
	movs	r7, #12
.L73:
	mul	r3, r7, r4
	mov	r0, r6
	ldr	r1, [r8, r3]
	bl	furi_string_equal_str
	cbz	r0, .L74
	strb	r4, [r5, #4]
.L75:
	pop	{r4, r5, r6, r7, r8, pc}
.L74:
	adds	r4, r4, #1
	cmp	r4, #12
	bne	.L73
	b	.L75
.L79:
	.align	2
.L78:
	.word	mf_ultralight_features
	.size	mf_ultralight_verify, .-mf_ultralight_verify
	.section	.text.mf_ultralight_load,"ax",%progbits
	.align	1
	.global	mf_ultralight_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_load, %function
mf_ultralight_load:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r7, r2
	mov	r5, r0
	cbnz	r0, .L81
.L128:
	mov	ip, #2
	.syntax unified
	sukima499:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L81:
	cmp	r1, #0
	beq	.L128
	bl	furi_string_alloc
	mov	r2, r7
	mov	r6, r0
	mov	r1, r4
	ldr	r0, [r5]
	bl	iso14443_3a_load
	cmp	r0, #0
	beq	.L83
	movs	r3, #0
	str	r3, [sp, #4]
	ldr	r1, .L129
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L84
.L87:
	ldr	r3, [sp, #4]
	cmp	r3, #1
	bhi	.L85
.L86:
	ldr	r1, .L129+4
	movs	r3, #32
	add	r2, r5, #13
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L83
	ldr	r1, .L129+8
	movs	r3, #8
	adds	r2, r5, #5
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L83
	ldr	r10, .L129+28
	ldr	r9, .L129+32
	ldr	fp, .L129+36
	add	r8, r5, #48
	movs	r7, #0
.L90:
	mov	r3, r7
	mov	r2, r10
	mov	r1, r9
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r8
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L83
	mov	r3, r7
	mov	r2, fp
	mov	r1, r9
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	add	r2, r5, #60
	mov	r1, r0
	movs	r3, #1
	add	r2, r2, r7
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L83
	adds	r7, r7, #1
	cmp	r7, #3
	add	r8, r8, #4
	bne	.L90
	ldr	r1, .L129+12
	mov	r8, #0
	movs	r3, #1
	add	r2, sp, #8
	mov	r0, r4
	str	r8, [sp, #8]
	bl	flipper_format_read_uint32
	mov	r7, r0
	cbz	r0, .L83
	ldr	r3, [sp, #4]
	str	r8, [sp, #12]
	cmp	r3, #1
	bhi	.L92
	ldr	r3, [sp, #8]
	str	r3, [sp, #12]
.L93:
	ldr	r2, [sp, #12]
	ldr	r3, [sp, #8]
	strh	r3, [r5, #2106]	@ movhi
	cmp	r2, #510
	strh	r2, [r5, #2104]	@ movhi
	bhi	.L83
	cmp	r3, #510
	bhi	.L83
	ldr	r10, .L129+40
	ldr	fp, .L129+32
	add	r9, r5, #63
	mov	r8, #0
.L94:
	ldr	r3, [sp, #8]
	cmp	r3, r8
	bhi	.L95
	ldr	r1, .L129+16
	movs	r3, #1
	addw	r2, r5, #2108
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L97
	str	r0, [r5, #2108]
.L97:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L84:
	mov	r0, r4
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L87
.L83:
	movs	r7, #0
	b	.L97
.L85:
	ldr	r1, .L129+20
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L83
	mov	r1, r6
	mov	r0, r5
	bl	mf_ultralight_verify
	cmp	r0, #0
	bne	.L86
	b	.L83
.L92:
	ldr	r1, .L129+24
	movs	r3, #1
	add	r2, sp, #12
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L83
	b	.L93
.L95:
	mov	r3, r8
	mov	r2, r10
	mov	r1, fp
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r9
	mov	r1, r0
	movs	r3, #4
	mov	r0, r4
	bl	flipper_format_read_hex
	add	r9, r9, #4
	cmp	r0, #0
	beq	.L83
	add	r8, r8, #1
	b	.L94
.L130:
	.align	2
.L129:
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.word	.LC8
	.word	.LC11
	.word	.LC2
	.word	.LC9
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC10
	.size	mf_ultralight_load, .-mf_ultralight_load
	.section	.text.mf_ultralight_is_equal,"ax",%progbits
	.align	1
	.global	mf_ultralight_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_is_equal, %function
mf_ultralight_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L132
.L156:
	mov	ip, #2
	.syntax unified
	sukima763:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L132:
	cmp	r1, #0
	beq	.L156
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso14443_3a_is_equal
	mov	r5, r0
	cmp	r0, #0
	beq	.L148
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L147
	ldrh	r2, [r4, #2104]
	ldrh	r3, [r6, #2104]
	cmp	r2, r3
	bne	.L147
	ldrh	r2, [r4, #2106]
	ldrh	r3, [r6, #2106]
	cmp	r2, r3
	bne	.L147
	ldr	r2, [r4, #2108]
	ldr	r3, [r6, #2108]
	cmp	r2, r3
	bne	.L147
	movs	r2, #8
	adds	r1, r6, #5
	adds	r0, r4, #5
	bl	memcmp
	cbnz	r0, .L147
	movs	r2, #32
	add	r1, r6, #13
	add	r0, r4, #13
	bl	memcmp
	cbnz	r0, .L147
	movs	r7, #48
.L135:
	movs	r2, #4
	adds	r1, r6, r7
	adds	r0, r4, r7
	bl	memcmp
	cbnz	r0, .L147
	adds	r7, r7, #4
	cmp	r7, #60
	bne	.L135
	add	r3, r4, #59
	add	r2, r6, #59
	add	r1, r4, #62
.L137:
	ldrb	r7, [r3, #1]!	@ zero_extendqisi2
	ldrb	r0, [r2, #1]!	@ zero_extendqisi2
	cmp	r7, r0
	bne	.L147
	cmp	r1, r3
	bne	.L137
	movs	r7, #63
	movw	r8, #2103
.L138:
	movs	r2, #4
	adds	r1, r6, r7
	adds	r0, r4, r7
	bl	memcmp
	cbnz	r0, .L147
	adds	r7, r7, #4
	cmp	r7, r8
	bne	.L138
.L148:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L147:
	movs	r5, #0
	b	.L148
	.size	mf_ultralight_is_equal, .-mf_ultralight_is_equal
	.section	.text.mf_ultralight_get_uid,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_uid, %function
mf_ultralight_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L158
	bl	mf_ultralight_get_uid.part.0
.L158:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3a_get_uid
	.size	mf_ultralight_get_uid, .-mf_ultralight_get_uid
	.section	.text.mf_ultralight_set_uid,"ax",%progbits
	.align	1
	.global	mf_ultralight_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_set_uid, %function
mf_ultralight_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L160
	mov	ip, #2
	.syntax unified
	sukima906:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L160:
	ldr	r0, [r0]
	bl	iso14443_3a_set_uid
	cbz	r0, .L161
	mov	r2, r4
	ldr	r3, [r2], #63
	ldrh	r1, [r3]	@ unaligned
	strh	r1, [r4, #63]	@ unaligned
	ldrb	r1, [r3, #2]	@ zero_extendqisi2
	strb	r1, [r2, #2]
	ldr	r3, [r3, #3]	@ unaligned
	str	r3, [r4, #67]	@ unaligned
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	ldrb	r3, [r5]	@ zero_extendqisi2
	eors	r3, r3, r2
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
	eors	r3, r3, r2
	eor	r3, r3, #136
	strb	r3, [r4, #66]
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	eors	r3, r3, r2
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	eors	r3, r3, r2
	ldrb	r2, [r5, #6]	@ zero_extendqisi2
	eors	r3, r3, r2
	strb	r3, [r4, #71]
.L161:
	pop	{r3, r4, r5, pc}
	.size	mf_ultralight_set_uid, .-mf_ultralight_set_uid
	.section	.text.mf_ultralight_get_type_by_version,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_type_by_version
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_type_by_version, %function
mf_ultralight_get_type_by_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L166
	mov	ip, #2
	.syntax unified
	sukima955:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L166:
	ldrb	r3, [r0, #6]	@ zero_extendqisi2
	cmp	r3, #11
	beq	.L174
	cmp	r3, #15
	beq	.L173
	bhi	.L168
	cbz	r3, .L174
	cmp	r3, #14
	beq	.L175
	ldrb	r2, [r0, #3]	@ zero_extendqisi2
	cmp	r2, #5
	bne	.L181
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	cmp	r2, #2
	bne	.L181
	ldrb	r2, [r0, #5]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L170
.L169:
	cmp	r3, #21
	ite	ne
	movne	r0, #0
	moveq	r0, #9
.L167:
	pop	{r3, pc}
.L168:
	cmp	r3, #17
	beq	.L178
	ldrb	r2, [r0, #3]	@ zero_extendqisi2
	cmp	r2, #5
	bne	.L171
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	cmp	r2, #2
	bne	.L171
	ldrb	r2, [r0, #5]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L170
	cmp	r3, #19
	bne	.L169
	movs	r0, #8
	b	.L167
.L170:
	cmp	r2, #2
	bne	.L181
	cmp	r3, #19
	beq	.L182
	cmp	r3, #21
	ite	ne
	movne	r0, #0
	moveq	r0, #11
	b	.L167
.L171:
	cmp	r3, #19
	ite	ne
	movne	r0, #0
	moveq	r0, #7
	b	.L167
.L173:
	movs	r0, #5
	b	.L167
.L174:
	movs	r0, #3
	b	.L167
.L175:
	movs	r0, #4
	b	.L167
.L178:
	movs	r0, #6
	b	.L167
.L181:
	movs	r0, #0
	b	.L167
.L182:
	movs	r0, #10
	b	.L167
	.size	mf_ultralight_get_type_by_version, .-mf_ultralight_get_type_by_version
	.section	.text.mf_ultralight_get_pages_total,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_pages_total
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_pages_total, %function
mf_ultralight_get_pages_total:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #11
	push	{r3, lr}
	bls	.L189
	mov	ip, #2
	.syntax unified
	sukima1080:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L189:
	ldr	r3, .L190
	movs	r2, #12
	mla	r3, r2, r0, r3
	ldrh	r0, [r3, #4]
	pop	{r3, pc}
.L191:
	.align	2
.L190:
	.word	mf_ultralight_features
	.size	mf_ultralight_get_pages_total, .-mf_ultralight_get_pages_total
	.section	.text.mf_ultralight_get_feature_support_set,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_feature_support_set
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_feature_support_set, %function
mf_ultralight_get_feature_support_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #11
	push	{r3, lr}
	bls	.L193
	bl	mf_ultralight_get_feature_support_set.part.0
.L193:
	ldr	r3, .L194
	movs	r2, #12
	mla	r3, r2, r0, r3
	ldr	r0, [r3, #8]
	pop	{r3, pc}
.L195:
	.align	2
.L194:
	.word	mf_ultralight_features
	.size	mf_ultralight_get_feature_support_set, .-mf_ultralight_get_feature_support_set
	.section	.text.mf_ultralight_detect_protocol,"ax",%progbits
	.align	1
	.global	mf_ultralight_detect_protocol
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_detect_protocol, %function
mf_ultralight_detect_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L197
	mov	ip, #2
	.syntax unified
	sukima1141:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L197:
	ldrb	r3, [r0, #11]	@ zero_extendqisi2
	cmp	r3, #68
	bne	.L200
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cbnz	r3, .L200
	ldrb	r0, [r0, #13]	@ zero_extendqisi2
	clz	r0, r0
	lsrs	r0, r0, #5
.L198:
	pop	{r3, pc}
.L200:
	movs	r0, #0
	b	.L198
	.size	mf_ultralight_detect_protocol, .-mf_ultralight_detect_protocol
	.section	.text.mf_ultralight_get_config_page_num,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_config_page_num
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_config_page_num, %function
mf_ultralight_get_config_page_num:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #11
	push	{r3, lr}
	bls	.L202
	bl	mf_ultralight_get_config_page_num.part.0
.L202:
	ldr	r3, .L203
	movs	r2, #12
	mla	r3, r2, r0, r3
	ldrh	r0, [r3, #6]
	pop	{r3, pc}
.L204:
	.align	2
.L203:
	.word	mf_ultralight_features
	.size	mf_ultralight_get_config_page_num, .-mf_ultralight_get_config_page_num
	.section	.text.mf_ultralight_get_write_end_page,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_write_end_page
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_write_end_page, %function
mf_ultralight_get_write_end_page:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #11
	push	{r4, lr}
	mov	r4, r0
	bls	.L206
	mov	ip, #2
	.syntax unified
	sukima1212:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L206:
	bl	mf_ultralight_get_config_page_num
	subs	r3, r4, #5
	cmp	r3, #2
	uxtb	r0, r0
	bhi	.L207
	subs	r0, r0, #1
	uxtb	r0, r0
.L208:
	pop	{r4, pc}
.L207:
	tst	r4, #253
	itttt	eq
	ldreq	r3, .L209
	moveq	r2, #12
	mlaeq	r3, r2, r4, r3
	ldrbeq	r0, [r3, #4]	@ zero_extendqisi2
	b	.L208
.L210:
	.align	2
.L209:
	.word	mf_ultralight_features
	.size	mf_ultralight_get_write_end_page, .-mf_ultralight_get_write_end_page
	.section	.text.mf_ultralight_get_pwd_page_num,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_pwd_page_num
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_pwd_page_num, %function
mf_ultralight_get_pwd_page_num:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #11
	push	{r3, lr}
	bls	.L212
	bl	mf_ultralight_get_pwd_page_num.part.0
.L212:
	ldr	r3, .L217
	movs	r2, #12
	mla	r3, r2, r0, r3
	ldrb	r0, [r3, #6]	@ zero_extendqisi2
	cbz	r0, .L213
	adds	r0, r0, #2
	uxtb	r0, r0
.L213:
	pop	{r3, pc}
.L218:
	.align	2
.L217:
	.word	mf_ultralight_features
	.size	mf_ultralight_get_pwd_page_num, .-mf_ultralight_get_pwd_page_num
	.section	.text.mf_ultralight_is_page_pwd_or_pack,"ax",%progbits
	.align	1
	.global	mf_ultralight_is_page_pwd_or_pack
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_is_page_pwd_or_pack, %function
mf_ultralight_is_page_pwd_or_pack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	bl	mf_ultralight_get_pwd_page_num
	cbz	r0, .L220
	cmp	r0, r4
	beq	.L222
	adds	r0, r0, #1
	uxtb	r0, r0
	subs	r3, r0, r4
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L220:
	pop	{r4, pc}
.L222:
	movs	r0, #1
	b	.L220
	.size	mf_ultralight_is_page_pwd_or_pack, .-mf_ultralight_is_page_pwd_or_pack
	.section	.text.mf_ultralight_support_feature,"ax",%progbits
	.align	1
	.global	mf_ultralight_support_feature
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_support_feature, %function
mf_ultralight_support_feature:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	tst	r0, r1
	ite	ne
	movne	r0, #1
	moveq	r0, #0
	bx	lr
	.size	mf_ultralight_support_feature, .-mf_ultralight_support_feature
	.section	.text.mf_ultralight_get_config_page,"ax",%progbits
	.align	1
	.global	mf_ultralight_get_config_page
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_get_config_page, %function
mf_ultralight_get_config_page:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L225
	mov	ip, #2
	.syntax unified
	sukima1349:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L225:
	cbnz	r1, .L226
	bl	mf_ultralight_get_config_page.part.0
.L226:
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r3, .L229
	movs	r4, #12
	mla	r3, r4, r2, r3
	ldrh	r3, [r3, #6]
	cbz	r3, .L228
	add	r0, r0, r3, lsl #2
	adds	r0, r0, #63
	str	r0, [r1]
	movs	r0, #1
.L227:
	pop	{r4, pc}
.L228:
	mov	r0, r3
	b	.L227
.L230:
	.align	2
.L229:
	.word	mf_ultralight_features
	.size	mf_ultralight_get_config_page, .-mf_ultralight_get_config_page
	.section	.text.mf_ultralight_is_all_data_read,"ax",%progbits
	.align	1
	.global	mf_ultralight_is_all_data_read
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_is_all_data_read, %function
mf_ultralight_is_all_data_read:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L232
	mov	ip, #2
	.syntax unified
	sukima1404:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L232:
	ldrh	r2, [r0, #2104]
	ldrh	r3, [r0, #2106]
	cmp	r2, r3
	bne	.L237
	ldrb	r5, [r0, #4]	@ zero_extendqisi2
	mov	r0, r5
	bl	mf_ultralight_get_feature_support_set
	cmp	r5, #2
	bne	.L234
	lsls	r2, r0, #16
	bmi	.L239
.L234:
	lsls	r3, r0, #23
	bpl	.L239
	movs	r3, #0
	add	r1, sp, #4
	mov	r0, r4
	str	r3, [sp, #4]
	bl	mf_ultralight_get_config_page
	cbz	r0, .L233
	ldr	r5, [sp, #4]
	movs	r1, #4
	add	r0, r5, #8
	bl	bit_lib_bytes_to_num_be
	movs	r1, #2
	mov	r4, r0
	add	r0, r5, #12
	bl	bit_lib_bytes_to_num_be
	cbnz	r4, .L239
	uxth	r0, r0
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L233:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L237:
	movs	r0, #0
	b	.L233
.L239:
	movs	r0, #1
	b	.L233
	.size	mf_ultralight_is_all_data_read, .-mf_ultralight_is_all_data_read
	.section	.text.mf_ultralight_is_counter_configured,"ax",%progbits
	.align	1
	.global	mf_ultralight_is_counter_configured
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_is_counter_configured, %function
mf_ultralight_is_counter_configured:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L245
	mov	ip, #2
	.syntax unified
	sukima1484:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L245:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	subs	r3, r3, #5
	movs	r2, #0
	cmp	r3, #2
	str	r2, [sp, #4]
	bhi	.L247
	add	r1, sp, #4
	bl	mf_ultralight_get_config_page
	cbz	r0, .L246
	ldr	r3, [sp, #4]
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	ubfx	r0, r0, #4, #1
.L246:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L247:
	movs	r0, #1
	b	.L246
	.size	mf_ultralight_is_counter_configured, .-mf_ultralight_is_counter_configured
	.section	.text.mf_ultralight_3des_shift_data,"ax",%progbits
	.align	1
	.global	mf_ultralight_3des_shift_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_3des_shift_data, %function
mf_ultralight_3des_shift_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L252
	mov	ip, #2
	.syntax unified
	sukima1531:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L252:
	mov	r1, r0
	movs	r2, #7
	ldrb	r5, [r1], #1	@ zero_extendqisi2
	bl	memmove
	strb	r5, [r4, #7]
	pop	{r3, r4, r5, pc}
	.size	mf_ultralight_3des_shift_data, .-mf_ultralight_3des_shift_data
	.section	.text.mf_ultralight_3des_key_valid,"ax",%progbits
	.align	1
	.global	mf_ultralight_3des_key_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_3des_key_valid, %function
mf_ultralight_3des_key_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L254
.L256:
	mov	ip, #2
	.syntax unified
	sukima1555:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L254:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L256
	ldrh	r3, [r0, #2106]
	ldrh	r0, [r0, #2104]
	subs	r3, r3, #4
	subs	r0, r3, r0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	mf_ultralight_3des_key_valid, .-mf_ultralight_3des_key_valid
	.section	.text.mf_ultralight_3des_get_key,"ax",%progbits
	.align	1
	.global	mf_ultralight_3des_get_key
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_3des_get_key, %function
mf_ultralight_3des_get_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L258
.L260:
	mov	ip, #2
	.syntax unified
	sukima1587:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L258:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L260
	adds	r0, r0, #239
	pop	{r3, pc}
	.size	mf_ultralight_3des_get_key, .-mf_ultralight_3des_get_key
	.section	.text.mf_ultralight_3des_encrypt,"ax",%progbits
	.align	1
	.global	mf_ultralight_3des_encrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_3des_encrypt, %function
mf_ultralight_3des_encrypt:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r8, [sp, #36]
	ldrb	r9, [sp, #32]	@ zero_extendqisi2
	mov	r5, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L262
.L268:
	mov	ip, #2
	.syntax unified
	sukima1618:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L262:
	cmp	r1, #0
	beq	.L268
	cmp	r2, #0
	beq	.L268
	cmp	r3, #0
	beq	.L268
	cmp	r8, #0
	beq	.L268
	bl	mbedtls_des3_set2key_enc
	strd	r6, r8, [sp, #32]
	mov	r3, r5
	mov	r2, r9
	mov	r0, r4
	movs	r1, #1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	mbedtls_des3_crypt_cbc
	.size	mf_ultralight_3des_encrypt, .-mf_ultralight_3des_encrypt
	.section	.text.mf_ultralight_3des_decrypt,"ax",%progbits
	.align	1
	.global	mf_ultralight_3des_decrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_3des_decrypt, %function
mf_ultralight_3des_decrypt:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r8, [sp, #36]
	ldrb	r9, [sp, #32]	@ zero_extendqisi2
	mov	r5, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L270
.L276:
	mov	ip, #2
	.syntax unified
	sukima1661:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L270:
	cmp	r1, #0
	beq	.L276
	cmp	r2, #0
	beq	.L276
	cmp	r3, #0
	beq	.L276
	cmp	r8, #0
	beq	.L276
	bl	mbedtls_des3_set2key_dec
	strd	r6, r8, [sp, #32]
	mov	r3, r5
	mov	r2, r9
	mov	r0, r4
	movs	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	mbedtls_des3_crypt_cbc
	.size	mf_ultralight_3des_decrypt, .-mf_ultralight_3des_decrypt
	.global	nfc_device_mf_ultralight
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"NTAG/Ultralight\000"
	.section	.rodata.nfc_device_mf_ultralight,"a"
	.align	2
	.type	nfc_device_mf_ultralight, %object
	.size	nfc_device_mf_ultralight, 52
nfc_device_mf_ultralight:
	.word	.LC12
	.word	mf_ultralight_alloc
	.word	mf_ultralight_free
	.word	mf_ultralight_reset
	.word	mf_ultralight_copy
	.word	mf_ultralight_verify
	.word	mf_ultralight_load
	.word	mf_ultralight_save
	.word	mf_ultralight_is_equal
	.word	mf_ultralight_get_device_name
	.word	mf_ultralight_get_uid
	.word	mf_ultralight_set_uid
	.word	mf_ultralight_get_base_data
	.section	.rodata.str1.1
.LC13:
	.ascii	"Mifare Ultralight\000"
.LC14:
	.ascii	"NTAG203\000"
.LC15:
	.ascii	"Mifare Ultralight C\000"
.LC16:
	.ascii	"Mifare Ultralight 11\000"
.LC17:
	.ascii	"Mifare Ultralight 21\000"
.LC18:
	.ascii	"NTAG213\000"
.LC19:
	.ascii	"NTAG215\000"
.LC20:
	.ascii	"NTAG216\000"
.LC21:
	.ascii	"NTAG I2C 1K\000"
.LC22:
	.ascii	"NTAG I2C 2K\000"
.LC23:
	.ascii	"NTAG I2C Plus 1K\000"
.LC24:
	.ascii	"NTAG I2C Plus 2K\000"
	.section	.rodata.mf_ultralight_features,"a"
	.align	2
	.type	mf_ultralight_features, %object
	.size	mf_ultralight_features, 144
mf_ultralight_features:
	.word	.LC13
	.short	16
	.short	0
	.word	128
	.word	.LC14
	.short	42
	.short	0
	.word	8320
	.word	.LC15
	.short	48
	.short	0
	.word	32896
	.word	.LC16
	.short	20
	.short	16
	.word	959
	.word	.LC17
	.short	41
	.short	37
	.word	17343
	.word	.LC18
	.short	45
	.short	41
	.word	22935
	.word	.LC19
	.short	135
	.short	131
	.word	22935
	.word	.LC20
	.short	231
	.short	227
	.word	22935
	.word	.LC21
	.short	231
	.short	0
	.word	17425
	.word	.LC22
	.short	485
	.short	0
	.word	17425
	.word	.LC23
	.short	236
	.short	227
	.word	17747
	.word	.LC24
	.short	492
	.short	227
	.word	17747
	.section	.rodata.mf_ultralight_data_format_version,"a"
	.align	2
	.type	mf_ultralight_data_format_version, %object
	.size	mf_ultralight_data_format_version, 4
mf_ultralight_data_format_version:
	.word	2
