@ Main firmware build of lib/nfc/protocols/ntag4xx/ntag4xx.c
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
	.file	"ntag4xx.c"
	.text
	.section	.text.ntag4xx_verify,"ax",%progbits
	.align	1
	.global	ntag4xx_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_verify, %function
ntag4xx_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	ntag4xx_verify, .-ntag4xx_verify
	.section	.text.ntag4xx_alloc,"ax",%progbits
	.align	1
	.global	ntag4xx_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_alloc, %function
ntag4xx_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #40
	bl	malloc
	mov	r4, r0
	bl	iso14443_4a_alloc
	str	r0, [r4]
	bl	furi_string_alloc
	str	r0, [r4, #36]
	mov	r0, r4
	pop	{r4, pc}
	.size	ntag4xx_alloc, .-ntag4xx_alloc
	.section	.text.ntag4xx_load,"ax",%progbits
	.align	1
	.global	ntag4xx_load
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_load, %function
ntag4xx_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L4
.L10:
	mov	ip, #2
	.syntax unified
	sukima45:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	cmp	r1, #0
	beq	.L10
	bl	furi_string_alloc
	mov	r2, r4
	mov	r7, r0
	mov	r1, r6
	ldr	r0, [r5]
	bl	iso14443_4a_load
	mov	r4, r0
	cbz	r0, .L6
	mov	r1, r6
	adds	r0, r5, #4
	bl	ntag4xx_version_load
	mov	r4, r0
.L6:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
	.size	ntag4xx_load, .-ntag4xx_load
	.section	.rodata.ntag4xx_save.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"NTAG4xx specific data\000"
	.section	.text.ntag4xx_save,"ax",%progbits
	.align	1
	.global	ntag4xx_save
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_save, %function
ntag4xx_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L12
.L20:
	mov	ip, #2
	.syntax unified
	sukima90:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	cmp	r1, #0
	beq	.L20
	bl	furi_string_alloc
	mov	r1, r4
	mov	r6, r0
	ldr	r0, [r5]
	bl	iso14443_4a_save
	cbnz	r0, .L14
.L16:
	movs	r4, #0
.L15:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L14:
	ldr	r1, .L21
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L16
	mov	r1, r4
	adds	r0, r5, #4
	bl	ntag4xx_version_save
	mov	r4, r0
	b	.L15
.L22:
	.align	2
.L21:
	.word	.LC0
	.size	ntag4xx_save, .-ntag4xx_save
	.section	.text.ntag4xx_is_equal,"ax",%progbits
	.align	1
	.global	ntag4xx_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_is_equal, %function
ntag4xx_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L24
.L28:
	mov	ip, #2
	.syntax unified
	sukima153:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	cmp	r1, #0
	beq	.L28
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso14443_4a_is_equal
	cbz	r0, .L26
	movs	r2, #29
	adds	r1, r5, #4
	adds	r0, r4, #4
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
.L26:
	pop	{r3, r4, r5, pc}
	.size	ntag4xx_is_equal, .-ntag4xx_is_equal
	.section	.text.ntag4xx_get_base_data.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_get_base_data.part.0, %function
ntag4xx_get_base_data.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima192:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	ntag4xx_get_base_data.part.0, .-ntag4xx_get_base_data.part.0
	.thumb_set ntag4xx_set_uid.part.0,ntag4xx_get_base_data.part.0
	.thumb_set ntag4xx_get_uid.part.0,ntag4xx_get_base_data.part.0
	.thumb_set ntag4xx_copy.part.0,ntag4xx_get_base_data.part.0
	.thumb_set ntag4xx_free.part.0,ntag4xx_get_base_data.part.0
	.thumb_set ntag4xx_reset.part.0,ntag4xx_get_base_data.part.0
	.section	.text.ntag4xx_get_base_data,"ax",%progbits
	.align	1
	.global	ntag4xx_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_get_base_data, %function
ntag4xx_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L31
	bl	ntag4xx_get_base_data.part.0
.L31:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	ntag4xx_get_base_data, .-ntag4xx_get_base_data
	.section	.text.ntag4xx_reset,"ax",%progbits
	.align	1
	.global	ntag4xx_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_reset, %function
ntag4xx_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L33
	bl	ntag4xx_reset.part.0
.L33:
	ldr	r0, [r4], #4
	bl	iso14443_4a_reset
	mov	r0, r4
	movs	r2, #29
	pop	{r4, lr}
	movs	r1, #0
	b	memset
	.size	ntag4xx_reset, .-ntag4xx_reset
	.section	.text.ntag4xx_free,"ax",%progbits
	.align	1
	.global	ntag4xx_free
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_free, %function
ntag4xx_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L35
	bl	ntag4xx_free.part.0
.L35:
	bl	ntag4xx_reset
	ldr	r0, [r4]
	bl	iso14443_4a_free
	ldr	r0, [r4, #36]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	ntag4xx_free, .-ntag4xx_free
	.section	.text.ntag4xx_copy,"ax",%progbits
	.align	1
	.global	ntag4xx_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_copy, %function
ntag4xx_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	cbnz	r0, .L37
	mov	ip, #2
	.syntax unified
	sukima273:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	cbnz	r1, .L38
	bl	ntag4xx_copy.part.0
.L38:
	bl	ntag4xx_reset
	ldr	r1, [r5], #4
	ldr	r0, [r4], #4
	bl	iso14443_4a_copy
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2}
	strb	r3, [r4]
	pop	{r3, r4, r5, pc}
	.size	ntag4xx_copy, .-ntag4xx_copy
	.section	.text.ntag4xx_get_uid,"ax",%progbits
	.align	1
	.global	ntag4xx_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_get_uid, %function
ntag4xx_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L40
	mov	ip, #2
	.syntax unified
	sukima307:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	cbnz	r1, .L41
	bl	ntag4xx_get_uid.part.0
.L41:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_4a_get_uid
	.size	ntag4xx_get_uid, .-ntag4xx_get_uid
	.section	.text.ntag4xx_set_uid,"ax",%progbits
	.align	1
	.global	ntag4xx_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_set_uid, %function
ntag4xx_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L43
	bl	ntag4xx_set_uid.part.0
.L43:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_4a_set_uid
	.size	ntag4xx_set_uid, .-ntag4xx_set_uid
	.section	.text.ntag4xx_get_type_from_version,"ax",%progbits
	.align	1
	.global	ntag4xx_get_type_from_version
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_get_type_from_version, %function
ntag4xx_get_type_from_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #3]	@ zero_extendqisi2
	cmp	r3, #16
	beq	.L46
	cmp	r3, #48
	bne	.L47
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	tst	r3, #8
	ite	eq
	moveq	r0, #1
	movne	r0, #2
	bx	lr
.L46:
	movs	r0, #0
	bx	lr
.L47:
	movs	r0, #5
	bx	lr
	.size	ntag4xx_get_type_from_version, .-ntag4xx_get_type_from_version
	.section	.rodata.ntag4xx_get_device_name.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"NTAG4xx\000"
.LC2:
	.ascii	"Unknown %s\000"
.LC3:
	.ascii	"%s\000"
.LC4:
	.ascii	"TT\000"
.LC5:
	.ascii	"TagTamper\000"
	.section	.text.ntag4xx_get_device_name,"ax",%progbits
	.align	1
	.global	ntag4xx_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_get_device_name, %function
ntag4xx_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L50
	mov	ip, #2
	.syntax unified
	sukima388:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	adds	r0, r0, #4
	bl	ntag4xx_get_type_from_version
	mov	r3, r0
	cmp	r3, #5
	ldr	r0, [r4, #36]
	bne	.L51
	ldr	r2, .L53
	ldr	r1, .L53+4
	bl	furi_string_printf
.L52:
	ldr	r0, [r4, #36]
	pop	{r3, r4, r5, lr}
	b	furi_string_get_cstr
.L51:
	ldr	r2, .L53+8
	ldr	r1, .L53+12
	ldr	r2, [r2, r3, lsl #2]
	bl	furi_string_printf
	cmp	r5, #1
	bne	.L52
	ldr	r2, .L53+16
	ldr	r1, .L53+20
	ldr	r0, [r4, #36]
	movs	r3, #0
	bl	furi_string_replace_str
	b	.L52
.L54:
	.align	2
.L53:
	.word	.LC1
	.word	.LC2
	.word	ntag4xx_type_strings
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	ntag4xx_get_device_name, .-ntag4xx_get_device_name
	.global	nfc_device_ntag4xx
	.section	.rodata.nfc_device_ntag4xx,"a"
	.align	2
	.type	nfc_device_ntag4xx, %object
	.size	nfc_device_ntag4xx, 52
nfc_device_ntag4xx:
	.word	.LC1
	.word	ntag4xx_alloc
	.word	ntag4xx_free
	.word	ntag4xx_reset
	.word	ntag4xx_copy
	.word	ntag4xx_verify
	.word	ntag4xx_load
	.word	ntag4xx_save
	.word	ntag4xx_is_equal
	.word	ntag4xx_get_device_name
	.word	ntag4xx_get_uid
	.word	ntag4xx_set_uid
	.word	ntag4xx_get_base_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"NTAG413 DNA\000"
.LC7:
	.ascii	"NTAG424 DNA\000"
.LC8:
	.ascii	"NTAG424 DNA TagTamper\000"
.LC9:
	.ascii	"NTAG426Q DNA\000"
.LC10:
	.ascii	"NTAG426Q DNA TagTamper\000"
.LC11:
	.ascii	"UNK\000"
	.section	.rodata.ntag4xx_type_strings,"a"
	.align	2
	.type	ntag4xx_type_strings, %object
	.size	ntag4xx_type_strings, 24
ntag4xx_type_strings:
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
