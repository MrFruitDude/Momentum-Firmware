@ Main firmware build of lib/nfc/protocols/mf_plus/mf_plus.c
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
	.file	"mf_plus.c"
	.text
	.section	.text.mf_plus_alloc,"ax",%progbits
	.align	1
	.global	mf_plus_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_alloc, %function
mf_plus_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #40
	bl	malloc
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #36]
	bl	iso14443_4a_alloc
	movw	r3, #774
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #4
	strb	r3, [r4, #34]
	str	r0, [r4]
	mov	r0, r4
	pop	{r4, pc}
	.size	mf_plus_alloc, .-mf_plus_alloc
	.section	.text.mf_plus_copy,"ax",%progbits
	.align	1
	.global	mf_plus_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_copy, %function
mf_plus_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r6, r0
	cbnz	r0, .L3
.L5:
	mov	ip, #2
	.syntax unified
	sukima37:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	cmp	r1, #0
	beq	.L5
	mov	r5, r1
	mov	r4, r0
	ldr	r1, [r5], #4
	ldr	r0, [r4], #4
	bl	iso14443_4a_copy
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2}
	stm	r4, {r0, r1, r2}
	ldrb	r3, [r7, #32]	@ zero_extendqisi2
	strb	r3, [r6, #32]
	ldrb	r3, [r7, #34]	@ zero_extendqisi2
	strb	r3, [r6, #34]
	ldrb	r3, [r7, #33]	@ zero_extendqisi2
	strb	r3, [r6, #33]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_plus_copy, .-mf_plus_copy
	.section	.rodata.mf_plus_verify.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Mifare Plus\000"
	.section	.text.mf_plus_verify,"ax",%progbits
	.align	1
	.global	mf_plus_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_verify, %function
mf_plus_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	ldr	r1, .L7
	b	furi_string_equal_str
.L8:
	.align	2
.L7:
	.word	.LC0
	.size	mf_plus_verify, .-mf_plus_verify
	.section	.text.mf_plus_load,"ax",%progbits
	.align	1
	.global	mf_plus_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_load, %function
mf_plus_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L10
	mov	ip, #2
	.syntax unified
	sukima92:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	ldr	r0, [r0]
	bl	iso14443_4a_load
	cbz	r0, .L12
	mov	r1, r5
	adds	r0, r4, #4
	bl	mf_plus_version_load
	cbz	r0, .L12
	mov	r1, r5
	add	r0, r4, #32
	bl	mf_plus_type_load
	cbz	r0, .L12
	mov	r1, r5
	add	r0, r4, #34
	bl	mf_plus_security_level_load
	cbz	r0, .L12
	mov	r1, r5
	add	r0, r4, #33
	pop	{r3, r4, r5, lr}
	b	mf_plus_size_load
.L12:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	mf_plus_load, .-mf_plus_load
	.section	.rodata.mf_plus_save.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Mifare Plus specific data\000"
	.section	.text.mf_plus_save,"ax",%progbits
	.align	1
	.global	mf_plus_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_save, %function
mf_plus_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L24
	mov	ip, #2
	.syntax unified
	sukima153:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	ldr	r0, [r0]
	bl	iso14443_4a_save
	cbz	r0, .L26
	ldr	r1, .L40
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cbz	r0, .L26
	mov	r1, r5
	adds	r0, r4, #4
	bl	mf_plus_version_save
	cbz	r0, .L26
	mov	r1, r5
	add	r0, r4, #32
	bl	mf_plus_type_save
	cbz	r0, .L26
	mov	r1, r5
	add	r0, r4, #34
	bl	mf_plus_security_level_save
	cbz	r0, .L26
	mov	r1, r5
	add	r0, r4, #33
	pop	{r3, r4, r5, lr}
	b	mf_plus_size_save
.L26:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L41:
	.align	2
.L40:
	.word	.LC1
	.size	mf_plus_save, .-mf_plus_save
	.section	.text.mf_plus_is_equal,"ax",%progbits
	.align	1
	.global	mf_plus_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_is_equal, %function
mf_plus_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L43
.L52:
	mov	ip, #2
	.syntax unified
	sukima228:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	cmp	r1, #0
	beq	.L52
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso14443_4a_is_equal
	cbz	r0, .L45
	movs	r2, #28
	adds	r1, r4, #4
	adds	r0, r5, #4
	bl	memcmp
	cbnz	r0, .L46
	ldrb	r2, [r5, #34]	@ zero_extendqisi2
	ldrb	r3, [r4, #34]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L45
	ldrb	r2, [r5, #32]	@ zero_extendqisi2
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L45
	ldrb	r0, [r5, #33]	@ zero_extendqisi2
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	subs	r3, r0, r3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L45:
	pop	{r3, r4, r5, pc}
.L46:
	movs	r0, #0
	b	.L45
	.size	mf_plus_is_equal, .-mf_plus_is_equal
	.section	.rodata.mf_plus_get_device_name.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Mifare %s %s %s\000"
.LC3:
	.ascii	"Unexpected name type\000"
	.section	.text.mf_plus_get_device_name,"ax",%progbits
	.align	1
	.global	mf_plus_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_get_device_name, %function
mf_plus_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L54
	mov	ip, #2
.L58:
	.syntax unified
	sukima292:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	cbnz	r1, .L55
	ldrb	r2, [r0, #33]	@ zero_extendqisi2
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	ldr	r3, .L59
	ldrb	r0, [r0, #34]	@ zero_extendqisi2
	ldr	r3, [r3, r0, lsl #2]
	str	r3, [sp]
	ldr	r3, .L59+4
	ldr	r0, [r4, #36]
	ldr	r3, [r3, r2, lsl #2]
	ldr	r2, .L59+8
	ldr	r2, [r2, r1, lsl #2]
	ldr	r1, .L59+12
	bl	furi_string_printf
.L56:
	ldr	r0, [r4, #36]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_string_get_cstr
.L55:
	cmp	r1, #1
	bne	.L57
	ldr	r1, .L59+16
	ldr	r0, [r0, #36]
	bl	furi_string_set_str
	b	.L56
.L57:
	ldr	ip, .L59+20
	b	.L58
.L60:
	.align	2
.L59:
	.word	mf_plus_security_level_strings
	.word	mf_plus_size_strings
	.word	mf_plus_type_strings
	.word	.LC2
	.word	.LC0
	.word	.LC3
	.size	mf_plus_get_device_name, .-mf_plus_get_device_name
	.section	.text.mf_plus_get_base_data.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_get_base_data.part.0, %function
mf_plus_get_base_data.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima356:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	mf_plus_get_base_data.part.0, .-mf_plus_get_base_data.part.0
	.thumb_set mf_plus_set_uid.part.0,mf_plus_get_base_data.part.0
	.thumb_set mf_plus_get_uid.part.0,mf_plus_get_base_data.part.0
	.thumb_set mf_plus_reset.part.0,mf_plus_get_base_data.part.0
	.thumb_set mf_plus_free.part.0,mf_plus_get_base_data.part.0
	.section	.text.mf_plus_get_base_data,"ax",%progbits
	.align	1
	.global	mf_plus_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_get_base_data, %function
mf_plus_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L63
	bl	mf_plus_get_base_data.part.0
.L63:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	mf_plus_get_base_data, .-mf_plus_get_base_data
	.section	.text.mf_plus_free,"ax",%progbits
	.align	1
	.global	mf_plus_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_free, %function
mf_plus_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L65
	bl	mf_plus_free.part.0
.L65:
	ldr	r0, [r0, #36]
	bl	furi_string_free
	ldr	r0, [r4]
	bl	iso14443_4a_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_plus_free, .-mf_plus_free
	.section	.text.mf_plus_reset,"ax",%progbits
	.align	1
	.global	mf_plus_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_reset, %function
mf_plus_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L67
	bl	mf_plus_reset.part.0
.L67:
	mov	r5, r0
	ldr	r0, [r5], #4
	bl	iso14443_4a_reset
	movs	r2, #28
	movs	r1, #0
	mov	r0, r5
	bl	memset
	ldr	r0, [r4, #36]
	bl	furi_string_reset
	movw	r3, #774
	strh	r3, [r4, #32]	@ movhi
	movs	r3, #4
	strb	r3, [r4, #34]
	pop	{r3, r4, r5, pc}
	.size	mf_plus_reset, .-mf_plus_reset
	.section	.text.mf_plus_get_uid,"ax",%progbits
	.align	1
	.global	mf_plus_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_get_uid, %function
mf_plus_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L69
	bl	mf_plus_get_uid.part.0
.L69:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_4a_get_uid
	.size	mf_plus_get_uid, .-mf_plus_get_uid
	.section	.text.mf_plus_set_uid,"ax",%progbits
	.align	1
	.global	mf_plus_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_set_uid, %function
mf_plus_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L71
	bl	mf_plus_set_uid.part.0
.L71:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_4a_set_uid
	.size	mf_plus_set_uid, .-mf_plus_set_uid
	.global	nfc_device_mf_plus
	.section	.rodata.nfc_device_mf_plus,"a"
	.align	2
	.type	nfc_device_mf_plus, %object
	.size	nfc_device_mf_plus, 52
nfc_device_mf_plus:
	.word	.LC0
	.word	mf_plus_alloc
	.word	mf_plus_free
	.word	mf_plus_reset
	.word	mf_plus_copy
	.word	mf_plus_verify
	.word	mf_plus_load
	.word	mf_plus_save
	.word	mf_plus_is_equal
	.word	mf_plus_get_device_name
	.word	mf_plus_get_uid
	.word	mf_plus_set_uid
	.word	mf_plus_get_base_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"SL0\000"
.LC5:
	.ascii	"SL1\000"
.LC6:
	.ascii	"SL2\000"
.LC7:
	.ascii	"SL3\000"
.LC8:
	.ascii	"Unknown\000"
	.section	.rodata.mf_plus_security_level_strings,"a"
	.align	2
	.type	mf_plus_security_level_strings, %object
	.size	mf_plus_security_level_strings, 20
mf_plus_security_level_strings:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.section	.rodata.str1.1
.LC9:
	.ascii	"1K\000"
.LC10:
	.ascii	"2K\000"
.LC11:
	.ascii	"4K\000"
	.section	.rodata.mf_plus_size_strings,"a"
	.align	2
	.type	mf_plus_size_strings, %object
	.size	mf_plus_size_strings, 16
mf_plus_size_strings:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC8
	.section	.rodata.str1.1
.LC12:
	.ascii	"Plus\000"
.LC13:
	.ascii	"Plus EV1\000"
.LC14:
	.ascii	"Plus EV2\000"
.LC15:
	.ascii	"Plus S\000"
.LC16:
	.ascii	"Plus SE\000"
.LC17:
	.ascii	"Plus X\000"
	.section	.rodata.mf_plus_type_strings,"a"
	.align	2
	.type	mf_plus_type_strings, %object
	.size	mf_plus_type_strings, 28
mf_plus_type_strings:
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC8
