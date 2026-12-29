@ Main firmware build of lib/nfc/protocols/iso14443_3a/iso14443_3a.c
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
	.file	"iso14443_3a.c"
	.text
	.section	.rodata.iso14443_3a_get_device_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ISO14443-3A (Unknown)\000"
	.section	.text.iso14443_3a_get_device_name,"ax",%progbits
	.align	1
	.global	iso14443_3a_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_get_device_name, %function
iso14443_3a_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L2
	bx	lr
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	iso14443_3a_get_device_name, .-iso14443_3a_get_device_name
	.section	.text.iso14443_3a_alloc,"ax",%progbits
	.align	1
	.global	iso14443_3a_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_alloc, %function
iso14443_3a_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #14
	b	malloc
	.size	iso14443_3a_alloc, .-iso14443_3a_alloc
	.section	.rodata.iso14443_3a_get_base_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"No base data\000"
	.section	.text.iso14443_3a_get_base_data,"ax",%progbits
	.align	1
	.global	iso14443_3a_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_get_base_data, %function
iso14443_3a_get_base_data:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L6
	.syntax unified
	sukima32:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	.align	2
.L6:
	.word	.LC1
	.size	iso14443_3a_get_base_data, .-iso14443_3a_get_base_data
	.section	.rodata.iso14443_3a_load.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"ATQA\000"
.LC3:
	.ascii	"SAK\000"
	.section	.text.iso14443_3a_load,"ax",%progbits
	.align	1
	.global	iso14443_3a_load
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_load, %function
iso14443_3a_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L9
.L19:
	mov	ip, #2
	.syntax unified
	sukima55:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	cmp	r1, #0
	beq	.L19
	add	r2, r0, #11
	ldr	r1, .L20
	movs	r3, #2
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L11
.L13:
	movs	r0, #0
.L12:
	pop	{r4, r5, r6, pc}
.L11:
	ldr	r1, .L20+4
	movs	r3, #1
	add	r2, r4, #13
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L13
	cmp	r6, #2
	itttt	hi
	ldrbhi	r3, [r4, #11]	@ zero_extendqisi2
	ldrbhi	r2, [r4, #12]	@ zero_extendqisi2
	strbhi	r2, [r4, #11]
	strbhi	r3, [r4, #12]
	b	.L12
.L21:
	.align	2
.L20:
	.word	.LC2
	.word	.LC3
	.size	iso14443_3a_load, .-iso14443_3a_load
	.section	.rodata.iso14443_3a_save.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"ISO14443-3A specific data\000"
	.section	.text.iso14443_3a_save,"ax",%progbits
	.align	1
	.global	iso14443_3a_save
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_save, %function
iso14443_3a_save:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L23
.L33:
	mov	ip, #2
	.syntax unified
	sukima119:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	cmp	r1, #0
	beq	.L33
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	strb	r3, [sp, #4]
	ldr	r1, .L34
	ldrb	r3, [r0, #11]	@ zero_extendqisi2
	strb	r3, [sp, #5]
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cbz	r0, .L25
	ldr	r1, .L34+4
	movs	r3, #2
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L25
	ldr	r1, .L34+8
	movs	r3, #1
	add	r2, r5, #13
	mov	r0, r4
	bl	flipper_format_write_hex
	cbnz	r0, .L26
.L25:
	movs	r0, #0
.L26:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L35:
	.align	2
.L34:
	.word	.LC4
	.word	.LC2
	.word	.LC3
	.size	iso14443_3a_save, .-iso14443_3a_save
	.section	.text.iso14443_3a_copy.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_copy.part.0, %function
iso14443_3a_copy.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima183:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	iso14443_3a_copy.part.0, .-iso14443_3a_copy.part.0
	.thumb_set iso14443_3a_set_uid.part.0,iso14443_3a_copy.part.0
	.thumb_set iso14443_3a_is_equal.part.0,iso14443_3a_copy.part.0
	.thumb_set iso14443_3a_verify.part.0,iso14443_3a_copy.part.0
	.thumb_set iso14443_3a_reset.part.0,iso14443_3a_copy.part.0
	.thumb_set iso14443_3a_free.part.0,iso14443_3a_copy.part.0
	.thumb_set iso14443_3a_get_uid.part.0,iso14443_3a_copy.part.0
	.section	.text.iso14443_3a_copy,"ax",%progbits
	.align	1
	.global	iso14443_3a_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_copy, %function
iso14443_3a_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima196:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	cbnz	r1, .L39
	bl	iso14443_3a_copy.part.0
.L39:
	add	r3, r1, #12
.L40:
	ldr	r2, [r1], #4	@ unaligned
	str	r2, [r0], #4	@ unaligned
	cmp	r1, r3
	bne	.L40
	ldrh	r3, [r1]	@ unaligned
	strh	r3, [r0]	@ unaligned
	pop	{r3, pc}
	.size	iso14443_3a_copy, .-iso14443_3a_copy
	.section	.text.iso14443_3a_get_uid,"ax",%progbits
	.align	1
	.global	iso14443_3a_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_get_uid, %function
iso14443_3a_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L43
	bl	iso14443_3a_get_uid.part.0
.L43:
	cbz	r1, .L44
	ldrb	r3, [r0, #10]	@ zero_extendqisi2
	str	r3, [r1]
.L44:
	pop	{r3, pc}
	.size	iso14443_3a_get_uid, .-iso14443_3a_get_uid
	.section	.text.iso14443_3a_free,"ax",%progbits
	.align	1
	.global	iso14443_3a_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_free, %function
iso14443_3a_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L49
	bl	iso14443_3a_free.part.0
.L49:
	pop	{r3, lr}
	b	free
	.size	iso14443_3a_free, .-iso14443_3a_free
	.section	.text.iso14443_3a_reset,"ax",%progbits
	.align	1
	.global	iso14443_3a_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_reset, %function
iso14443_3a_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L51
	bl	iso14443_3a_reset.part.0
.L51:
	pop	{r3, lr}
	movs	r2, #14
	movs	r1, #0
	b	memset
	.size	iso14443_3a_reset, .-iso14443_3a_reset
	.section	.rodata.iso14443_3a_verify.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"UID\000"
	.section	.text.iso14443_3a_verify,"ax",%progbits
	.align	1
	.global	iso14443_3a_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_verify, %function
iso14443_3a_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r1
	cbnz	r1, .L53
	bl	iso14443_3a_verify.part.0
.L53:
	pop	{r3, lr}
	ldr	r1, .L54
	b	furi_string_equal_str
.L55:
	.align	2
.L54:
	.word	.LC5
	.size	iso14443_3a_verify, .-iso14443_3a_verify
	.section	.text.iso14443_3a_is_equal,"ax",%progbits
	.align	1
	.global	iso14443_3a_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_is_equal, %function
iso14443_3a_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L57
	mov	ip, #2
	.syntax unified
	sukima319:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	cbnz	r1, .L58
	bl	iso14443_3a_is_equal.part.0
.L58:
	movs	r2, #14
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	iso14443_3a_is_equal, .-iso14443_3a_is_equal
	.section	.text.iso14443_3a_set_uid,"ax",%progbits
	.align	1
	.global	iso14443_3a_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_set_uid, %function
iso14443_3a_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r6, r0
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima355:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	cbnz	r1, .L61
	bl	iso14443_3a_set_uid.part.0
.L61:
	cmp	r2, #10
	bhi	.L63
	mov	r4, #1168
	lsrs	r4, r4, r2
	ands	r4, r4, #1
	beq	.L62
	bl	memcpy
	strb	r5, [r6, #10]
.L62:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L63:
	movs	r4, #0
	b	.L62
	.size	iso14443_3a_set_uid, .-iso14443_3a_set_uid
	.section	.text.iso14443_3a_get_cuid,"ax",%progbits
	.align	1
	.global	iso14443_3a_get_cuid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_get_cuid, %function
iso14443_3a_get_cuid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L68
	mov	ip, #2
	.syntax unified
	sukima401:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldrb	r3, [r0, #10]	@ zero_extendqisi2
	cmp	r3, #7
	ite	eq
	ldrbeq	r2, [r0, #3]!	@ zero_extendqisi2
	ldrbne	r2, [r0]	@ zero_extendqisi2
	ldrb	r3, [r0, #3]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #24
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	ldrb	r0, [r0, #2]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #16
	orr	r0, r3, r0, lsl #8
	pop	{r3, pc}
	.size	iso14443_3a_get_cuid, .-iso14443_3a_get_cuid
	.section	.text.iso14443_3a_supports_iso14443_4,"ax",%progbits
	.align	1
	.global	iso14443_3a_supports_iso14443_4
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_supports_iso14443_4, %function
iso14443_3a_supports_iso14443_4:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima434:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	ldrb	r0, [r0, #13]	@ zero_extendqisi2
	ubfx	r0, r0, #5, #1
	pop	{r3, pc}
	.size	iso14443_3a_supports_iso14443_4, .-iso14443_3a_supports_iso14443_4
	.section	.text.iso14443_3a_get_sak,"ax",%progbits
	.align	1
	.global	iso14443_3a_get_sak
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_get_sak, %function
iso14443_3a_get_sak:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L74
	mov	ip, #2
	.syntax unified
	sukima458:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L74:
	ldrb	r0, [r0, #13]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	iso14443_3a_get_sak, .-iso14443_3a_get_sak
	.section	.text.iso14443_3a_get_atqa,"ax",%progbits
	.align	1
	.global	iso14443_3a_get_atqa
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_get_atqa, %function
iso14443_3a_get_atqa:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L76
.L78:
	mov	ip, #2
	.syntax unified
	sukima481:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L76:
	cmp	r1, #0
	beq	.L78
	ldrh	r3, [r0, #11]	@ unaligned
	strh	r3, [r1]	@ unaligned
	pop	{r3, pc}
	.size	iso14443_3a_get_atqa, .-iso14443_3a_get_atqa
	.section	.text.iso14443_3a_set_sak,"ax",%progbits
	.align	1
	.global	iso14443_3a_set_sak
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_set_sak, %function
iso14443_3a_set_sak:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L80
	mov	ip, #2
	.syntax unified
	sukima505:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	strb	r1, [r0, #13]
	pop	{r3, pc}
	.size	iso14443_3a_set_sak, .-iso14443_3a_set_sak
	.section	.text.iso14443_3a_set_atqa,"ax",%progbits
	.align	1
	.global	iso14443_3a_set_atqa
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_set_atqa, %function
iso14443_3a_set_atqa:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L82
.L84:
	mov	ip, #2
	.syntax unified
	sukima525:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	cmp	r1, #0
	beq	.L84
	ldrh	r3, [r1]	@ unaligned
	strh	r3, [r0, #11]	@ unaligned
	pop	{r3, pc}
	.size	iso14443_3a_set_atqa, .-iso14443_3a_set_atqa
	.global	nfc_device_iso14443_3a
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"ISO14443-3A\000"
	.section	.rodata.nfc_device_iso14443_3a,"a"
	.align	2
	.type	nfc_device_iso14443_3a, %object
	.size	nfc_device_iso14443_3a, 52
nfc_device_iso14443_3a:
	.word	.LC6
	.word	iso14443_3a_alloc
	.word	iso14443_3a_free
	.word	iso14443_3a_reset
	.word	iso14443_3a_copy
	.word	iso14443_3a_verify
	.word	iso14443_3a_load
	.word	iso14443_3a_save
	.word	iso14443_3a_is_equal
	.word	iso14443_3a_get_device_name
	.word	iso14443_3a_get_uid
	.word	iso14443_3a_set_uid
	.word	iso14443_3a_get_base_data
