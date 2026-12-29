@ Main firmware build of lib/nfc/protocols/iso15693_3/iso15693_3.c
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
	.file	"iso15693_3.c"
	.text
	.section	.rodata.iso15693_3_get_device_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ISO15693-3 (Unknown)\000"
	.section	.text.iso15693_3_get_device_name,"ax",%progbits
	.align	1
	.global	iso15693_3_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_get_device_name, %function
iso15693_3_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L2
	bx	lr
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	iso15693_3_get_device_name, .-iso15693_3_get_device_name
	.section	.text.iso15693_3_alloc,"ax",%progbits
	.align	1
	.global	iso15693_3_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_alloc, %function
iso15693_3_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #28
	bl	malloc
	ldr	r5, .L5
	mov	r4, r0
	mov	r0, r5
	bl	simple_array_alloc
	str	r0, [r4, #20]
	mov	r0, r5
	bl	simple_array_alloc
	str	r0, [r4, #24]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L6:
	.align	2
.L5:
	.word	simple_array_config_uint8_t
	.size	iso15693_3_alloc, .-iso15693_3_alloc
	.section	.rodata.iso15693_3_get_base_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"No base data\000"
	.section	.text.iso15693_3_copy,"ax",%progbits
	.align	1
	.global	iso15693_3_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_copy, %function
iso15693_3_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L11
.L13:
	mov	ip, #2
	.syntax unified
	sukima75:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	cmp	r1, #0
	beq	.L13
	ldr	r3, [r1]	@ unaligned
	str	r3, [r0]	@ unaligned
	ldr	r3, [r1, #4]	@ unaligned
	str	r3, [r0, #4]	@ unaligned
	add	r3, r0, #8
	ldrd	r0, r1, [r1, #8]
	stm	r3, {r0, r1}
	ldrh	r3, [r4, #16]
	ldr	r1, [r4, #20]
	ldr	r0, [r5, #20]
	strh	r3, [r5, #16]	@ movhi
	bl	simple_array_copy
	ldr	r1, [r4, #24]
	ldr	r0, [r5, #24]
	pop	{r3, r4, r5, lr}
	b	simple_array_copy
	.size	iso15693_3_copy, .-iso15693_3_copy
	.section	.rodata.iso15693_3_save.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"ISO15693-3 specific data\000"
.LC3:
	.ascii	"Number of memory blocks, valid range = 1..256\000"
.LC4:
	.ascii	"Block Count\000"
.LC5:
	.ascii	"Size of a single memory block, valid range = 01...2"
	.ascii	"0 (hex)\000"
.LC6:
	.ascii	"Block Size\000"
.LC7:
	.ascii	"Data Content\000"
.LC8:
	.ascii	"Block Security Status: 01 = locked, 00 = not locked"
	.ascii	"\000"
.LC9:
	.ascii	"Security Status\000"
.LC10:
	.ascii	"Lock Bits\000"
	.section	.text.iso15693_3_save,"ax",%progbits
	.align	1
	.global	iso15693_3_save
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_save, %function
iso15693_3_save:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L15
.L62:
	mov	ip, #2
	.syntax unified
	sukima114:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	cmp	r1, #0
	beq	.L62
	ldr	r1, .L63
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L18
	ldr	r7, .L63+4
	ldr	r8, .L63+44
	movs	r6, #0
.L20:
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	ldrb	r3, [r7, #4]	@ zero_extendqisi2
	tst	r2, r3
	bne	.L19
.L23:
	adds	r6, r6, #1
	cmp	r6, #3
	add	r7, r7, #8
	bne	.L20
	ldr	r1, .L63+8
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L18
	ldr	r1, .L63+12
	mov	r3, r4
	movs	r2, #2
	mov	r0, r5
	bl	flipper_format_write_fields
	mov	r6, r0
	cmp	r0, #0
	beq	.L18
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	lsls	r3, r3, #29
	bpl	.L32
	ldrh	r3, [r4, #12]
	ldr	r1, .L63+16
	str	r3, [sp, #4]
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L18
	ldr	r1, .L63+20
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L18
	ldr	r1, .L63+24
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L18
	ldr	r1, .L63+28
	movs	r3, #1
	add	r2, r4, #14
	mov	r0, r5
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L18
	ldrh	r3, [r4, #12]
	cbz	r3, .L32
	ldrb	r3, [r4, #14]	@ zero_extendqisi2
	cbz	r3, .L32
	ldr	r0, [r4, #20]
	bl	simple_array_cget_data
	mov	r7, r0
	ldr	r0, [r4, #20]
	bl	simple_array_get_count
	ldr	r1, .L63+32
	uxth	r3, r0
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_write_hex
	cbz	r0, .L18
	ldr	r1, .L63+36
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cbz	r0, .L18
	ldr	r0, [r4, #24]
	bl	simple_array_cget_data
	mov	r7, r0
	ldr	r0, [r4, #24]
	bl	simple_array_get_count
	ldr	r1, .L63+40
	uxth	r3, r0
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_write_hex
	cbz	r0, .L18
.L32:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	ldr	r1, [r7]
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cbz	r0, .L18
	mov	r3, r4
	movs	r2, #1
	add	r1, r8, r6, lsl #3
	mov	r0, r5
	bl	flipper_format_write_fields
	cmp	r0, #0
	bne	.L23
.L18:
	movs	r6, #0
	b	.L32
.L64:
	.align	2
.L63:
	.word	.LC2
	.word	iso15693_3_info
	.word	.LC10
	.word	iso15693_3_lock_fields
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	iso15693_3_info_fields
	.size	iso15693_3_save, .-iso15693_3_save
	.section	.text.iso15693_3_is_equal,"ax",%progbits
	.align	1
	.global	iso15693_3_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_is_equal, %function
iso15693_3_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L66
.L74:
	mov	ip, #2
	.syntax unified
	sukima315:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L66:
	cmp	r1, #0
	beq	.L74
	movs	r2, #8
	bl	memcmp
	cbz	r0, .L68
.L70:
	movs	r0, #0
.L69:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
.L68:
	movs	r2, #2
	add	r1, r5, #16
	add	r0, r4, #16
	bl	memcmp
	cmp	r0, #0
	bne	.L70
	movs	r2, #8
	adds	r1, r5, r2
	adds	r0, r4, r2
	bl	memcmp
	cmp	r0, #0
	bne	.L70
	ldr	r1, [r5, #20]
	ldr	r0, [r4, #20]
	bl	simple_array_is_equal
	cmp	r0, #0
	beq	.L70
	ldr	r1, [r5, #24]
	ldr	r0, [r4, #24]
	bl	simple_array_is_equal
	b	.L69
	.size	iso15693_3_is_equal, .-iso15693_3_is_equal
	.section	.text.iso15693_3_get_uid.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_get_uid.part.0, %function
iso15693_3_get_uid.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima381:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	iso15693_3_get_uid.part.0, .-iso15693_3_get_uid.part.0
	.thumb_set iso15693_3_verify.part.0,iso15693_3_get_uid.part.0
	.thumb_set iso15693_3_set_uid.part.0,iso15693_3_get_uid.part.0
	.thumb_set iso15693_3_reset.part.0,iso15693_3_get_uid.part.0
	.thumb_set iso15693_3_free.part.0,iso15693_3_get_uid.part.0
	.section	.text.iso15693_3_get_uid,"ax",%progbits
	.align	1
	.global	iso15693_3_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_get_uid, %function
iso15693_3_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L77
	bl	iso15693_3_get_uid.part.0
.L77:
	cbz	r1, .L78
	movs	r3, #8
	str	r3, [r1]
.L78:
	pop	{r3, pc}
	.size	iso15693_3_get_uid, .-iso15693_3_get_uid
	.section	.text.iso15693_3_free,"ax",%progbits
	.align	1
	.global	iso15693_3_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_free, %function
iso15693_3_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L83
	bl	iso15693_3_free.part.0
.L83:
	ldr	r0, [r0, #20]
	bl	simple_array_free
	ldr	r0, [r4, #24]
	bl	simple_array_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso15693_3_free, .-iso15693_3_free
	.section	.text.iso15693_3_reset,"ax",%progbits
	.align	1
	.global	iso15693_3_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_reset, %function
iso15693_3_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L85
	bl	iso15693_3_reset.part.0
.L85:
	movs	r3, #0
	str	r3, [r0]	@ unaligned
	str	r3, [r0, #4]	@ unaligned
	str	r3, [r0, #8]	@ unaligned
	str	r3, [r0, #12]	@ unaligned
	strh	r3, [r0, #16]	@ unaligned
	ldr	r0, [r0, #20]
	bl	simple_array_reset
	ldr	r0, [r4, #24]
	pop	{r4, lr}
	b	simple_array_reset
	.size	iso15693_3_reset, .-iso15693_3_reset
	.section	.text.iso15693_3_set_uid,"ax",%progbits
	.align	1
	.global	iso15693_3_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_set_uid, %function
iso15693_3_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L87
	mov	ip, #2
	.syntax unified
	sukima470:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	cbnz	r1, .L88
	bl	iso15693_3_set_uid.part.0
.L88:
	cmp	r2, #8
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bne	.L89
	ldr	r2, [r1, #1]	@ unaligned
	str	r2, [r3, #1]	@ unaligned
	ldrh	r2, [r1, #5]	@ unaligned
	strh	r2, [r3, #5]	@ unaligned
	ldrb	r2, [r1, #7]	@ zero_extendqisi2
	strb	r2, [r3, #7]
	movs	r2, #224
	strb	r2, [r3]
.L89:
	pop	{r3, pc}
	.size	iso15693_3_set_uid, .-iso15693_3_set_uid
	.section	.rodata.iso15693_3_verify.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"ISO15693\000"
	.section	.text.iso15693_3_verify,"ax",%progbits
	.align	1
	.global	iso15693_3_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_verify, %function
iso15693_3_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r1
	cbnz	r1, .L91
	bl	iso15693_3_verify.part.0
.L91:
	pop	{r3, lr}
	ldr	r1, .L92
	b	furi_string_equal_str
.L93:
	.align	2
.L92:
	.word	.LC11
	.size	iso15693_3_verify, .-iso15693_3_verify
	.section	.rodata.iso15693_3_load.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"Lock AFI\000"
.LC13:
	.ascii	"Lock DSFID\000"
	.section	.text.iso15693_3_load,"ax",%progbits
	.align	1
	.global	iso15693_3_load
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_load, %function
iso15693_3_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L95
.L165:
	mov	ip, #2
	.syntax unified
	sukima542:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
	cmp	r1, #0
	beq	.L165
	ldr	r7, .L166
	ldr	r9, .L166+32
	movs	r6, #0
.L99:
	ldr	r8, [r7]
	mov	r0, r5
	mov	r1, r8
	bl	flipper_format_key_exist
	cbz	r0, .L97
	mov	r3, r4
	mov	r2, r7
	mov	r1, r8
	mov	r0, r5
	bl	flipper_format_read_field
	cbz	r0, .L101
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	ldrb	r2, [r9, r6, lsl #3]	@ zero_extendqisi2
	orrs	r3, r3, r2
	strb	r3, [r4, #8]
.L97:
	adds	r6, r6, #1
	cmp	r6, #3
	add	r7, r7, #8
	bne	.L99
	ldr	r1, .L166+4
	mov	r0, r5
	bl	flipper_format_key_exist
	cbz	r0, .L103
	ldr	r1, .L166+8
	mov	r0, r5
	bl	flipper_format_key_exist
	cbz	r0, .L103
	ldr	r1, .L166+12
	mov	r3, r4
	movs	r2, #2
	mov	r0, r5
	bl	flipper_format_read_fields
	mov	r6, r0
	cbnz	r0, .L102
.L101:
	movs	r0, #0
	b	.L164
.L103:
	movs	r6, #0
.L102:
	ldr	r1, .L166+16
	mov	r0, r5
	bl	flipper_format_key_exist
	cbnz	r0, .L104
.L115:
	movs	r0, #1
.L164:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L104:
	ldr	r1, .L166+20
	mov	r0, r5
	bl	flipper_format_key_exist
	cmp	r0, #0
	beq	.L115
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	ldr	r1, .L166+16
	orr	r3, r3, #4
	strb	r3, [r4, #8]
	mov	r2, sp
	movs	r3, #1
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L101
	ldr	r3, [sp]
	strh	r3, [r4, #12]	@ movhi
	ldr	r1, .L166+20
	movs	r3, #1
	add	r2, r4, #14
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L101
	ldrh	r1, [r4, #12]
	cmp	r1, #0
	beq	.L115
	ldrb	r3, [r4, #14]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L115
	muls	r1, r3, r1
	ldr	r0, [r4, #20]
	bl	simple_array_init
	ldrh	r1, [r4, #12]
	ldr	r0, [r4, #24]
	bl	simple_array_init
	ldr	r0, [r4, #20]
	bl	simple_array_get_data
	mov	r7, r0
	ldr	r0, [r4, #20]
	bl	simple_array_get_count
	ldr	r1, .L166+24
	uxth	r3, r0
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L101
	ldr	r1, .L166+28
	mov	r0, r5
	bl	flipper_format_key_exist
	cmp	r0, #0
	beq	.L115
	ldr	r1, .L166+28
	add	r2, sp, #4
	mov	r0, r5
	cbz	r6, .L109
	bl	flipper_format_get_value_count
	cmp	r0, #0
	beq	.L101
	ldr	r0, [r4, #24]
	bl	simple_array_get_count
	ldr	r3, [sp, #4]
	cmp	r0, r3
	bne	.L101
	ldr	r0, [r4, #24]
	bl	simple_array_get_data
	mov	r6, r0
	ldr	r0, [r4, #24]
	bl	simple_array_get_count
	ldr	r1, .L166+28
	uxth	r3, r0
	mov	r2, r6
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L101
	b	.L115
.L109:
	bl	flipper_format_get_value_count
	cmp	r0, #0
	beq	.L101
	ldr	r0, [r4, #24]
	bl	simple_array_get_count
	ldr	r3, [sp, #4]
	adds	r7, r0, #1
	cmp	r7, r3
	bne	.L101
	mov	r0, r7
	bl	malloc
	ldr	r1, .L166+28
	mov	r6, r0
	mov	r2, r0
	uxth	r3, r7
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L114
	ldrb	r3, [r6]	@ zero_extendqisi2
	ldr	r0, [r4, #24]
	and	r2, r3, #1
	ubfx	r3, r3, #1, #1
	strb	r2, [r4, #16]
	strb	r3, [r4, #17]
	bl	simple_array_get_data
	ldr	r0, [r4, #24]
	bl	simple_array_get_count
	mov	r0, r6
	bl	free
	b	.L115
.L114:
	cmp	r6, #0
	beq	.L101
	mov	r0, r6
	bl	free
	b	.L101
.L167:
	.align	2
.L166:
	.word	iso15693_3_info_fields
	.word	.LC13
	.word	.LC12
	.word	iso15693_3_lock_fields
	.word	.LC4
	.word	.LC6
	.word	.LC7
	.word	.LC9
	.word	iso15693_3_info+4
	.size	iso15693_3_load, .-iso15693_3_load
	.section	.text.iso15693_3_is_block_locked,"ax",%progbits
	.align	1
	.global	iso15693_3_is_block_locked
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_is_block_locked, %function
iso15693_3_is_block_locked:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L169
.L173:
	mov	ip, #2
	.syntax unified
	sukima821:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L169:
	ldrh	r3, [r0, #12]
	cmp	r3, r1
	bls	.L173
	ldr	r0, [r0, #24]
	bl	simple_array_get_count
	cbz	r0, .L171
	ldr	r0, [r4, #24]
	mov	r1, r5
	bl	simple_array_cget
	ldrb	r0, [r0]	@ zero_extendqisi2
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L171:
	pop	{r3, r4, r5, pc}
	.size	iso15693_3_is_block_locked, .-iso15693_3_is_block_locked
	.section	.text.iso15693_3_get_manufacturer_id,"ax",%progbits
	.align	1
	.global	iso15693_3_get_manufacturer_id
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_get_manufacturer_id, %function
iso15693_3_get_manufacturer_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L175
	mov	ip, #2
	.syntax unified
	sukima860:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L175:
	ldrb	r0, [r0, #1]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	iso15693_3_get_manufacturer_id, .-iso15693_3_get_manufacturer_id
	.section	.text.iso15693_3_get_block_count,"ax",%progbits
	.align	1
	.global	iso15693_3_get_block_count
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_get_block_count, %function
iso15693_3_get_block_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L177
	mov	ip, #2
	.syntax unified
	sukima882:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L177:
	ldrh	r0, [r0, #12]
	pop	{r3, pc}
	.size	iso15693_3_get_block_count, .-iso15693_3_get_block_count
	.section	.text.iso15693_3_get_block_size,"ax",%progbits
	.align	1
	.global	iso15693_3_get_block_size
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_get_block_size, %function
iso15693_3_get_block_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L179
	mov	ip, #2
	.syntax unified
	sukima904:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L179:
	ldrb	r0, [r0, #14]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	iso15693_3_get_block_size, .-iso15693_3_get_block_size
	.section	.text.iso15693_3_get_block_data,"ax",%progbits
	.align	1
	.global	iso15693_3_get_block_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_get_block_data, %function
iso15693_3_get_block_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L181
.L183:
	mov	ip, #2
	.syntax unified
	sukima927:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L181:
	ldrh	r3, [r0, #12]
	cmp	r3, r1
	bls	.L183
	ldrb	r3, [r0, #14]	@ zero_extendqisi2
	ldr	r0, [r0, #20]
	muls	r1, r3, r1
	pop	{r3, lr}
	b	simple_array_cget
	.size	iso15693_3_get_block_data, .-iso15693_3_get_block_data
	.global	nfc_device_iso15693_3
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"ISO15693-3\000"
	.section	.rodata.nfc_device_iso15693_3,"a"
	.align	2
	.type	nfc_device_iso15693_3, %object
	.size	nfc_device_iso15693_3, 52
nfc_device_iso15693_3:
	.word	.LC14
	.word	iso15693_3_alloc
	.word	iso15693_3_free
	.word	iso15693_3_reset
	.word	iso15693_3_copy
	.word	iso15693_3_verify
	.word	iso15693_3_load
	.word	iso15693_3_save
	.word	iso15693_3_is_equal
	.word	iso15693_3_get_device_name
	.word	iso15693_3_get_uid
	.word	iso15693_3_set_uid
	.word	iso15693_3_get_base_data
	.section	.rodata.iso15693_3_lock_fields,"a"
	.align	2
	.type	iso15693_3_lock_fields, %object
	.size	iso15693_3_lock_fields, 16
iso15693_3_lock_fields:
	.word	.LC13
	.byte	7
	.byte	1
	.short	16
	.word	.LC12
	.byte	7
	.byte	1
	.short	17
	.section	.rodata.str1.1
.LC15:
	.ascii	"Data Storage Format Identifier\000"
.LC16:
	.ascii	"Application Family Identifier\000"
.LC17:
	.ascii	"IC Reference - Vendor specific meaning\000"
	.section	.rodata.iso15693_3_info,"a"
	.align	2
	.type	iso15693_3_info, %object
	.size	iso15693_3_info, 24
iso15693_3_info:
	.word	.LC15
	.byte	1
	.space	3
	.word	.LC16
	.byte	2
	.space	3
	.word	.LC17
	.byte	8
	.space	3
	.section	.rodata.str1.1
.LC18:
	.ascii	"DSFID\000"
.LC19:
	.ascii	"AFI\000"
.LC20:
	.ascii	"IC Reference\000"
	.section	.rodata.iso15693_3_info_fields,"a"
	.align	2
	.type	iso15693_3_info_fields, %object
	.size	iso15693_3_info_fields, 24
iso15693_3_info_fields:
	.word	.LC18
	.byte	2
	.byte	1
	.short	9
	.word	.LC19
	.byte	2
	.byte	1
	.short	10
	.word	.LC20
	.byte	2
	.byte	1
	.short	11
