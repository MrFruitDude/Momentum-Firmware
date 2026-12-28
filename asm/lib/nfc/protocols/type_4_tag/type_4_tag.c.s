@ Main firmware build of lib/nfc/protocols/type_4_tag/type_4_tag.c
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
	.file	"type_4_tag.c"
	.text
	.section	.text.type_4_tag_verify,"ax",%progbits
	.align	1
	.global	type_4_tag_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_verify, %function
type_4_tag_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	type_4_tag_verify, .-type_4_tag_verify
	.section	.rodata.type_4_tag_get_device_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Type 4 Tag\000"
	.section	.text.type_4_tag_get_device_name,"ax",%progbits
	.align	1
	.global	type_4_tag_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_get_device_name, %function
type_4_tag_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L3
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LC0
	.size	type_4_tag_get_device_name, .-type_4_tag_get_device_name
	.section	.text.type_4_tag_alloc,"ax",%progbits
	.align	1
	.global	type_4_tag_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_alloc, %function
type_4_tag_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #32
	bl	malloc
	mov	r4, r0
	bl	iso14443_4a_alloc
	str	r0, [r4]
	bl	furi_string_alloc
	str	r0, [r4, #4]
	bl	furi_string_alloc
	str	r0, [r4, #12]
	ldr	r0, .L6
	bl	simple_array_alloc
	str	r0, [r4, #28]
	mov	r0, r4
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	simple_array_config_uint8_t
	.size	type_4_tag_alloc, .-type_4_tag_alloc
	.section	.text.type_4_tag_load,"ax",%progbits
	.align	1
	.global	type_4_tag_load
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_load, %function
type_4_tag_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L9
.L15:
	mov	ip, #2
	.syntax unified
	sukima76:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	cmp	r1, #0
	beq	.L15
	bl	furi_string_alloc
	mov	r2, r4
	mov	r7, r0
	mov	r1, r6
	ldr	r0, [r5]
	bl	iso14443_4a_load
	mov	r4, r0
	cbz	r0, .L11
	mov	r1, r6
	mov	r0, r5
	bl	type_4_tag_ndef_data_load
	mov	r4, r0
.L11:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
	.size	type_4_tag_load, .-type_4_tag_load
	.section	.rodata.type_4_tag_save.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Type 4 Tag specific data\000"
	.section	.text.type_4_tag_save,"ax",%progbits
	.align	1
	.global	type_4_tag_save
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_save, %function
type_4_tag_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L17
.L25:
	mov	ip, #2
	.syntax unified
	sukima120:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	cmp	r1, #0
	beq	.L25
	bl	furi_string_alloc
	mov	r1, r4
	mov	r6, r0
	ldr	r0, [r5]
	bl	iso14443_4a_save
	cbnz	r0, .L19
.L21:
	movs	r4, #0
.L20:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L19:
	ldr	r1, .L26
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L21
	mov	r1, r4
	mov	r0, r5
	bl	type_4_tag_ndef_data_save
	mov	r4, r0
	b	.L20
.L27:
	.align	2
.L26:
	.word	.LC1
	.size	type_4_tag_save, .-type_4_tag_save
	.section	.text.type_4_tag_is_equal,"ax",%progbits
	.align	1
	.global	type_4_tag_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_is_equal, %function
type_4_tag_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L29
.L37:
	mov	ip, #2
	.syntax unified
	sukima182:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	cmp	r1, #0
	beq	.L37
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso14443_4a_is_equal
	cbz	r0, .L31
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L34
	ldr	r0, [r4, #16]
	ldr	r3, [r5, #16]
	eors	r0, r0, r3
	bics	r0, r0, #65280
	bne	.L34
	ldr	r2, [r4, #20]
	ldr	r3, [r5, #20]
	cmp	r2, r3
	bne	.L31
	ldr	r2, [r4, #24]
	ldr	r3, [r5, #24]
	cmp	r2, r3
	bne	.L31
	ldr	r1, [r5, #28]
	ldr	r0, [r4, #28]
	bl	simple_array_is_equal
.L31:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
.L34:
	movs	r0, #0
	b	.L31
	.size	type_4_tag_is_equal, .-type_4_tag_is_equal
	.section	.text.type_4_tag_get_base_data.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_get_base_data.part.0, %function
type_4_tag_get_base_data.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima242:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	type_4_tag_get_base_data.part.0, .-type_4_tag_get_base_data.part.0
	.thumb_set type_4_tag_set_uid.part.0,type_4_tag_get_base_data.part.0
	.thumb_set type_4_tag_get_uid.part.0,type_4_tag_get_base_data.part.0
	.thumb_set type_4_tag_free.part.0,type_4_tag_get_base_data.part.0
	.thumb_set type_4_tag_reset.part.0,type_4_tag_get_base_data.part.0
	.section	.text.type_4_tag_get_base_data,"ax",%progbits
	.align	1
	.global	type_4_tag_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_get_base_data, %function
type_4_tag_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L40
	bl	type_4_tag_get_base_data.part.0
.L40:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	type_4_tag_get_base_data, .-type_4_tag_get_base_data
	.section	.text.type_4_tag_reset,"ax",%progbits
	.align	1
	.global	type_4_tag_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_reset, %function
type_4_tag_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L42
	bl	type_4_tag_reset.part.0
.L42:
	movs	r5, #0
	ldr	r0, [r0]
	bl	iso14443_4a_reset
	ldr	r0, [r4, #4]
	strb	r5, [r4, #8]
	bl	furi_string_reset
	ldr	r0, [r4, #12]
	bl	furi_string_reset
	strd	r5, r5, [r4, #20]
	ldr	r0, [r4, #28]
	strb	r5, [r4, #16]
	strh	r5, [r4, #18]	@ movhi
	pop	{r3, r4, r5, lr}
	b	simple_array_reset
	.size	type_4_tag_reset, .-type_4_tag_reset
	.section	.text.type_4_tag_copy,"ax",%progbits
	.align	1
	.global	type_4_tag_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_copy, %function
type_4_tag_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L44
.L46:
	mov	ip, #2
	.syntax unified
	sukima307:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	cmp	r1, #0
	beq	.L46
	bl	type_4_tag_reset
	ldr	r1, [r5]
	ldr	r0, [r4]
	bl	iso14443_4a_copy
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	strb	r3, [r4, #8]
	ldr	r1, [r5, #4]
	ldr	r0, [r4, #4]
	bl	furi_string_set
	ldr	r1, [r5, #12]
	ldr	r0, [r4, #12]
	bl	furi_string_set
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	strb	r3, [r4, #16]
	ldrh	r3, [r5, #18]
	strh	r3, [r4, #18]	@ movhi
	ldrh	r3, [r5, #20]
	strh	r3, [r4, #20]	@ movhi
	ldrh	r3, [r5, #22]
	strh	r3, [r4, #22]	@ movhi
	ldrh	r3, [r5, #24]
	strh	r3, [r4, #24]	@ movhi
	ldrb	r3, [r5, #26]	@ zero_extendqisi2
	strb	r3, [r4, #26]
	ldrb	r3, [r5, #27]	@ zero_extendqisi2
	strb	r3, [r4, #27]
	ldr	r1, [r5, #28]
	ldr	r0, [r4, #28]
	pop	{r3, r4, r5, lr}
	b	simple_array_copy
	.size	type_4_tag_copy, .-type_4_tag_copy
	.section	.text.type_4_tag_free,"ax",%progbits
	.align	1
	.global	type_4_tag_free
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_free, %function
type_4_tag_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L48
	bl	type_4_tag_free.part.0
.L48:
	bl	type_4_tag_reset
	ldr	r0, [r4, #28]
	bl	simple_array_free
	ldr	r0, [r4, #12]
	bl	furi_string_free
	ldr	r0, [r4, #4]
	bl	furi_string_free
	ldr	r0, [r4]
	bl	iso14443_4a_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	type_4_tag_free, .-type_4_tag_free
	.section	.text.type_4_tag_get_uid,"ax",%progbits
	.align	1
	.global	type_4_tag_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_get_uid, %function
type_4_tag_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L50
	mov	ip, #2
	.syntax unified
	sukima385:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	cbnz	r1, .L51
	bl	type_4_tag_get_uid.part.0
.L51:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_4a_get_uid
	.size	type_4_tag_get_uid, .-type_4_tag_get_uid
	.section	.text.type_4_tag_set_uid,"ax",%progbits
	.align	1
	.global	type_4_tag_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_set_uid, %function
type_4_tag_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L53
	bl	type_4_tag_set_uid.part.0
.L53:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_4a_set_uid
	.size	type_4_tag_set_uid, .-type_4_tag_set_uid
	.global	nfc_device_type_4_tag
	.section	.rodata.nfc_device_type_4_tag,"a"
	.align	2
	.type	nfc_device_type_4_tag, %object
	.size	nfc_device_type_4_tag, 52
nfc_device_type_4_tag:
	.word	.LC0
	.word	type_4_tag_alloc
	.word	type_4_tag_free
	.word	type_4_tag_reset
	.word	type_4_tag_copy
	.word	type_4_tag_verify
	.word	type_4_tag_load
	.word	type_4_tag_save
	.word	type_4_tag_is_equal
	.word	type_4_tag_get_device_name
	.word	type_4_tag_get_uid
	.word	type_4_tag_set_uid
	.word	type_4_tag_get_base_data
