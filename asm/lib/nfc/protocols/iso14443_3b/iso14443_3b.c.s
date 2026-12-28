@ Main firmware build of lib/nfc/protocols/iso14443_3b/iso14443_3b.c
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
	.file	"iso14443_3b.c"
	.text
	.section	.text.iso14443_3b_verify,"ax",%progbits
	.align	1
	.global	iso14443_3b_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_verify, %function
iso14443_3b_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	iso14443_3b_verify, .-iso14443_3b_verify
	.section	.rodata.iso14443_3b_get_device_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ISO14443-3B (Unknown)\000"
	.section	.text.iso14443_3b_get_device_name,"ax",%progbits
	.align	1
	.global	iso14443_3b_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_get_device_name, %function
iso14443_3b_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L3
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LC0
	.size	iso14443_3b_get_device_name, .-iso14443_3b_get_device_name
	.section	.text.iso14443_3b_alloc,"ax",%progbits
	.align	1
	.global	iso14443_3b_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_alloc, %function
iso14443_3b_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #11
	b	malloc
	.size	iso14443_3b_alloc, .-iso14443_3b_alloc
	.section	.rodata.iso14443_3b_get_base_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"No base data\000"
	.section	.text.iso14443_3b_get_base_data,"ax",%progbits
	.align	1
	.global	iso14443_3b_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_get_base_data, %function
iso14443_3b_get_base_data:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L7
	.syntax unified
	sukima43:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	.align	2
.L7:
	.word	.LC1
	.size	iso14443_3b_get_base_data, .-iso14443_3b_get_base_data
	.section	.rodata.iso14443_3b_load.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Application data\000"
.LC3:
	.ascii	"Protocol info\000"
	.section	.text.iso14443_3b_load,"ax",%progbits
	.align	1
	.global	iso14443_3b_load
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_load, %function
iso14443_3b_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L10
.L18:
	mov	ip, #2
	.syntax unified
	sukima65:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	cmp	r1, #0
	beq	.L18
	cmp	r2, #3
	bls	.L13
	movs	r3, #4
	adds	r2, r0, r3
	ldr	r1, .L19
	mov	r0, r4
	bl	flipper_format_read_hex
	cbz	r0, .L13
	add	r2, r5, #8
	mov	r0, r4
	ldr	r1, .L19+4
	pop	{r4, r5, r6, lr}
	movs	r3, #3
	b	flipper_format_read_hex
.L13:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L20:
	.align	2
.L19:
	.word	.LC2
	.word	.LC3
	.size	iso14443_3b_load, .-iso14443_3b_load
	.section	.rodata.iso14443_3b_save.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"ISO14443-3B specific data\000"
	.section	.text.iso14443_3b_save,"ax",%progbits
	.align	1
	.global	iso14443_3b_save
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_save, %function
iso14443_3b_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L22
.L30:
	mov	ip, #2
	.syntax unified
	sukima122:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	cmp	r1, #0
	beq	.L30
	ldr	r1, .L31
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cbz	r0, .L25
	movs	r3, #4
	ldr	r1, .L31+4
	adds	r2, r5, r3
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L25
	add	r2, r5, #8
	mov	r0, r4
	ldr	r1, .L31+8
	pop	{r4, r5, r6, lr}
	movs	r3, #3
	b	flipper_format_write_hex
.L25:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L32:
	.align	2
.L31:
	.word	.LC4
	.word	.LC2
	.word	.LC3
	.size	iso14443_3b_save, .-iso14443_3b_save
	.section	.text.iso14443_3b_copy.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_copy.part.0, %function
iso14443_3b_copy.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima178:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	iso14443_3b_copy.part.0, .-iso14443_3b_copy.part.0
	.thumb_set iso14443_3b_set_uid.part.0,iso14443_3b_copy.part.0
	.thumb_set iso14443_3b_is_equal.part.0,iso14443_3b_copy.part.0
	.thumb_set iso14443_3b_reset.part.0,iso14443_3b_copy.part.0
	.thumb_set iso14443_3b_free.part.0,iso14443_3b_copy.part.0
	.thumb_set iso14443_3b_get_uid.part.0,iso14443_3b_copy.part.0
	.section	.text.iso14443_3b_copy,"ax",%progbits
	.align	1
	.global	iso14443_3b_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_copy, %function
iso14443_3b_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L35
	mov	ip, #2
	.syntax unified
	sukima191:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	cbnz	r1, .L36
	bl	iso14443_3b_copy.part.0
.L36:
	ldr	r3, [r1]	@ unaligned
	str	r3, [r0]	@ unaligned
	ldr	r3, [r1, #4]	@ unaligned
	str	r3, [r0, #4]	@ unaligned
	ldrh	r3, [r1, #8]	@ unaligned
	strh	r3, [r0, #8]	@ unaligned
	ldrb	r3, [r1, #10]	@ zero_extendqisi2
	strb	r3, [r0, #10]
	pop	{r3, pc}
	.size	iso14443_3b_copy, .-iso14443_3b_copy
	.section	.text.iso14443_3b_get_uid,"ax",%progbits
	.align	1
	.global	iso14443_3b_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_get_uid, %function
iso14443_3b_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima225:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	cbnz	r1, .L39
	bl	iso14443_3b_get_uid.part.0
.L39:
	movs	r3, #4
	str	r3, [r1]
	pop	{r3, pc}
	.size	iso14443_3b_get_uid, .-iso14443_3b_get_uid
	.section	.text.iso14443_3b_free,"ax",%progbits
	.align	1
	.global	iso14443_3b_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_free, %function
iso14443_3b_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L41
	bl	iso14443_3b_free.part.0
.L41:
	pop	{r3, lr}
	b	free
	.size	iso14443_3b_free, .-iso14443_3b_free
	.section	.text.iso14443_3b_reset,"ax",%progbits
	.align	1
	.global	iso14443_3b_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_reset, %function
iso14443_3b_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L43
	bl	iso14443_3b_reset.part.0
.L43:
	movs	r3, #0
	str	r3, [r0, #4]	@ unaligned
	str	r3, [r0]	@ unaligned
	str	r3, [r0, #7]	@ unaligned
	pop	{r3, pc}
	.size	iso14443_3b_reset, .-iso14443_3b_reset
	.section	.text.iso14443_3b_is_equal,"ax",%progbits
	.align	1
	.global	iso14443_3b_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_is_equal, %function
iso14443_3b_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L45
	mov	ip, #2
	.syntax unified
	sukima292:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L45:
	cbnz	r1, .L46
	bl	iso14443_3b_is_equal.part.0
.L46:
	movs	r2, #11
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	iso14443_3b_is_equal, .-iso14443_3b_is_equal
	.section	.text.iso14443_3b_set_uid,"ax",%progbits
	.align	1
	.global	iso14443_3b_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_set_uid, %function
iso14443_3b_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L48
	mov	ip, #2
	.syntax unified
	sukima327:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	cbnz	r1, .L49
	bl	iso14443_3b_set_uid.part.0
.L49:
	cmp	r2, #4
	ittte	eq
	ldreq	r2, [r1]	@ unaligned
	streq	r2, [r3]	@ unaligned
	moveq	r0, #1
	movne	r0, #0
	pop	{r3, pc}
	.size	iso14443_3b_set_uid, .-iso14443_3b_set_uid
	.section	.text.iso14443_3b_supports_iso14443_4,"ax",%progbits
	.align	1
	.global	iso14443_3b_supports_iso14443_4
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_supports_iso14443_4, %function
iso14443_3b_supports_iso14443_4:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L52
	mov	ip, #2
	.syntax unified
	sukima359:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	ldrb	r0, [r0, #9]	@ zero_extendqisi2
	and	r0, r0, #15
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	iso14443_3b_supports_iso14443_4, .-iso14443_3b_supports_iso14443_4
	.section	.text.iso14443_3b_supports_bit_rate,"ax",%progbits
	.align	1
	.global	iso14443_3b_supports_bit_rate
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_supports_bit_rate, %function
iso14443_3b_supports_bit_rate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L54
	mov	ip, #2
	.syntax unified
	sukima387:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	cmp	r1, #6
	bhi	.L64
	tbb	[pc, r1]
.L57:
	.byte	(.L63-.L57)/2
	.byte	(.L62-.L57)/2
	.byte	(.L61-.L57)/2
	.byte	(.L60-.L57)/2
	.byte	(.L59-.L57)/2
	.byte	(.L58-.L57)/2
	.byte	(.L56-.L57)/2
	.p2align 1
.L63:
	clz	r0, r0
	lsrs	r0, r0, #5
.L55:
	pop	{r3, pc}
.L62:
	ubfx	r0, r0, #4, #1
	b	.L55
.L61:
	ubfx	r0, r0, #5, #1
	b	.L55
.L60:
	ubfx	r0, r0, #6, #1
	b	.L55
.L59:
	and	r0, r0, #1
	b	.L55
.L58:
	ubfx	r0, r0, #1, #1
	b	.L55
.L56:
	ubfx	r0, r0, #2, #1
	b	.L55
.L64:
	movs	r0, #0
	b	.L55
	.size	iso14443_3b_supports_bit_rate, .-iso14443_3b_supports_bit_rate
	.section	.text.iso14443_3b_supports_frame_option,"ax",%progbits
	.align	1
	.global	iso14443_3b_supports_frame_option
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_supports_frame_option, %function
iso14443_3b_supports_frame_option:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L66
	mov	ip, #2
	.syntax unified
	sukima465:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L66:
	cbz	r1, .L67
	cmp	r1, #1
	beq	.L68
	movs	r0, #0
.L69:
	pop	{r3, pc}
.L67:
	ldrb	r0, [r0, #10]	@ zero_extendqisi2
	and	r0, r0, #3
	cmp	r0, #1
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	b	.L69
.L68:
	ldrb	r0, [r0, #10]	@ zero_extendqisi2
	and	r0, r0, #1
	b	.L69
	.size	iso14443_3b_supports_frame_option, .-iso14443_3b_supports_frame_option
	.section	.text.iso14443_3b_get_application_data,"ax",%progbits
	.align	1
	.global	iso14443_3b_get_application_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_get_application_data, %function
iso14443_3b_get_application_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L71
.L73:
	mov	ip, #2
	.syntax unified
	sukima514:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	cmp	r1, #0
	beq	.L73
	movs	r3, #4
	str	r3, [r1]
	add	r0, r0, r3
	pop	{r3, pc}
	.size	iso14443_3b_get_application_data, .-iso14443_3b_get_application_data
	.section	.text.iso14443_3b_get_frame_size_max,"ax",%progbits
	.align	1
	.global	iso14443_3b_get_frame_size_max
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_get_frame_size_max, %function
iso14443_3b_get_frame_size_max:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L75
	mov	ip, #2
	.syntax unified
	sukima540:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	ldrb	r3, [r0, #9]	@ zero_extendqisi2
	cmp	r3, #79
	lsr	r0, r3, #4
	bhi	.L76
	adds	r0, r0, #2
	and	r0, r0, #15
	lsls	r0, r0, #3
.L77:
	pop	{r3, pc}
.L76:
	cmp	r0, #5
	beq	.L78
	cmp	r0, #6
	beq	.L79
	cmp	r0, #12
	bhi	.L80
	subs	r0, r0, #7
	movs	r3, #128
	lsl	r0, r3, r0
	uxth	r0, r0
	b	.L77
.L78:
	movs	r0, #64
	b	.L77
.L79:
	movs	r0, #96
	b	.L77
.L80:
	movs	r0, #0
	b	.L77
	.size	iso14443_3b_get_frame_size_max, .-iso14443_3b_get_frame_size_max
	.section	.text.iso14443_3b_get_fwt_fc_max,"ax",%progbits
	.align	1
	.global	iso14443_3b_get_fwt_fc_max
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_get_fwt_fc_max, %function
iso14443_3b_get_fwt_fc_max:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L82
	mov	ip, #2
	.syntax unified
	sukima604:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	ldrb	r3, [r0, #10]	@ zero_extendqisi2
	lsrs	r3, r3, #4
	cmp	r3, #15
	itte	ne
	movne	r0, #4096
	lslne	r0, r0, r3
	movweq	r0, #9000
	pop	{r3, pc}
	.size	iso14443_3b_get_fwt_fc_max, .-iso14443_3b_get_fwt_fc_max
	.global	nfc_device_iso14443_3b
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"ISO14443-3B\000"
	.section	.rodata.nfc_device_iso14443_3b,"a"
	.align	2
	.type	nfc_device_iso14443_3b, %object
	.size	nfc_device_iso14443_3b, 52
nfc_device_iso14443_3b:
	.word	.LC5
	.word	iso14443_3b_alloc
	.word	iso14443_3b_free
	.word	iso14443_3b_reset
	.word	iso14443_3b_copy
	.word	iso14443_3b_verify
	.word	iso14443_3b_load
	.word	iso14443_3b_save
	.word	iso14443_3b_is_equal
	.word	iso14443_3b_get_device_name
	.word	iso14443_3b_get_uid
	.word	iso14443_3b_set_uid
	.word	iso14443_3b_get_base_data
