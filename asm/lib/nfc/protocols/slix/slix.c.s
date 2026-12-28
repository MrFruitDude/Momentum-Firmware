@ Main firmware build of lib/nfc/protocols/slix/slix.c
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
	.file	"slix.c"
	.text
	.section	.text.slix_password_set_defaults,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_password_set_defaults, %function
slix_password_set_defaults:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	mov	r2, #252645135
	strd	r3, r3, [r0]
	strd	r2, r2, [r0, #8]
	str	r3, [r0, #16]
	bx	lr
	.size	slix_password_set_defaults, .-slix_password_set_defaults
	.section	.text.slix_verify,"ax",%progbits
	.align	1
	.global	slix_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_verify, %function
slix_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	slix_verify, .-slix_verify
	.section	.text.slix_alloc,"ax",%progbits
	.align	1
	.global	slix_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_alloc, %function
slix_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #64
	bl	malloc
	mov	r4, r0
	bl	iso15693_3_alloc
	mov	r3, r4
	str	r0, [r3], #40
	mov	r0, r3
	bl	slix_password_set_defaults
	mov	r0, r4
	pop	{r4, pc}
	.size	slix_alloc, .-slix_alloc
	.section	.text.slix_copy,"ax",%progbits
	.align	1
	.global	slix_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_copy, %function
slix_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L5
.L11:
	mov	ip, #2
	.syntax unified
	sukima57:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	cmp	r1, #0
	beq	.L11
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso15693_3_copy
	ldrb	r3, [r4, #61]	@ zero_extendqisi2
	strb	r3, [r5, #61]
	add	r3, r4, #40
	add	r2, r5, #40
	add	r0, r4, #60
	mov	r1, r3
.L7:
	ldr	r6, [r3], #4	@ unaligned
	str	r6, [r2], #4	@ unaligned
	cmp	r3, r0
	bne	.L7
	add	r3, r4, #8
	add	r2, r5, #8
.L8:
	ldr	r0, [r3], #4	@ unaligned
	str	r0, [r2], #4	@ unaligned
	cmp	r3, r1
	bne	.L8
	ldr	r3, [r4, #4]
	str	r3, [r5, #4]
	ldrb	r3, [r4, #60]	@ zero_extendqisi2
	strb	r3, [r5, #60]
	pop	{r4, r5, r6, pc}
	.size	slix_copy, .-slix_copy
	.section	.text.slix_is_equal,"ax",%progbits
	.align	1
	.global	slix_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_is_equal, %function
slix_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L13
.L19:
	mov	ip, #2
	.syntax unified
	sukima112:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	cmp	r1, #0
	beq	.L19
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso15693_3_is_equal
	mov	r4, r0
	cbz	r0, .L15
	movs	r2, #4
	adds	r1, r5, r2
	adds	r0, r6, r2
	bl	memcmp
	mov	r4, r0
	cbnz	r0, .L17
	movs	r2, #20
	add	r1, r5, #40
	add	r0, r6, #40
	bl	memcmp
	cbnz	r0, .L15
	movs	r2, #32
	add	r1, r5, #8
	add	r0, r6, #8
	bl	memcmp
	cbnz	r0, .L15
	ldrb	r4, [r6, #60]	@ zero_extendqisi2
	ldrb	r3, [r5, #60]	@ zero_extendqisi2
	subs	r3, r4, r3
	rsbs	r4, r3, #0
	adcs	r4, r4, r3
.L15:
	and	r0, r4, #1
	pop	{r4, r5, r6, pc}
.L17:
	movs	r4, #0
	b	.L15
	.size	slix_is_equal, .-slix_is_equal
	.section	.text.slix_get_base_data.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_base_data.part.0, %function
slix_get_base_data.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima184:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	slix_get_base_data.part.0, .-slix_get_base_data.part.0
	.thumb_set slix_type_has_features.part.0,slix_get_base_data.part.0
	.thumb_set slix_get_device_name.part.0,slix_get_base_data.part.0
	.thumb_set slix_set_uid.part.0,slix_get_base_data.part.0
	.thumb_set slix_get_uid.part.0,slix_get_base_data.part.0
	.thumb_set slix_reset.part.0,slix_get_base_data.part.0
	.thumb_set slix_free.part.0,slix_get_base_data.part.0
	.section	.text.slix_get_base_data,"ax",%progbits
	.align	1
	.global	slix_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_base_data, %function
slix_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L22
	bl	slix_get_base_data.part.0
.L22:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	slix_get_base_data, .-slix_get_base_data
	.section	.text.slix_free,"ax",%progbits
	.align	1
	.global	slix_free
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_free, %function
slix_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L24
	bl	slix_free.part.0
.L24:
	ldr	r0, [r0]
	bl	iso15693_3_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	slix_free, .-slix_free
	.section	.text.slix_reset,"ax",%progbits
	.align	1
	.global	slix_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_reset, %function
slix_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L26
	bl	slix_reset.part.0
.L26:
	mov	r5, r0
	ldr	r0, [r5], #40
	bl	iso15693_3_reset
	mov	r0, r5
	movs	r5, #0
	bl	slix_password_set_defaults
	mov	r1, r5
	str	r5, [r4, #4]	@ unaligned
	movs	r2, #32
	add	r0, r4, #8
	bl	memset
	strh	r5, [r4, #60]	@ movhi
	pop	{r3, r4, r5, pc}
	.size	slix_reset, .-slix_reset
	.section	.text.slix_get_uid,"ax",%progbits
	.align	1
	.global	slix_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_uid, %function
slix_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L28
	bl	slix_get_uid.part.0
.L28:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso15693_3_get_uid
	.size	slix_get_uid, .-slix_get_uid
	.section	.text.slix_set_uid,"ax",%progbits
	.align	1
	.global	slix_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_set_uid, %function
slix_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L30
	bl	slix_set_uid.part.0
.L30:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso15693_3_set_uid
	.size	slix_set_uid, .-slix_set_uid
	.section	.text.slix_get_type,"ax",%progbits
	.align	1
	.global	slix_get_type
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_type, %function
slix_get_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L32
	mov	ip, #2
	.syntax unified
	sukima304:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	ldr	r0, [r0]
	bl	iso15693_3_get_manufacturer_id
	cmp	r0, #4
	bne	.L35
	ldr	r2, [r4]
	ldrb	r3, [r2, #2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L34
	ldrb	r3, [r2, #3]	@ zero_extendqisi2
	and	r3, r3, #24
	cmp	r3, #16
	beq	.L36
	cmp	r3, #8
	ite	ne
	movne	r0, #5
	moveq	r0, #3
.L33:
	pop	{r4, pc}
.L34:
	cmp	r3, #2
	beq	.L38
	cmp	r3, #3
	ite	ne
	movne	r0, #5
	moveq	r0, #2
	b	.L33
.L35:
	movs	r0, #5
	b	.L33
.L36:
	movs	r0, #0
	b	.L33
.L38:
	movs	r0, #1
	b	.L33
	.size	slix_get_type, .-slix_get_type
	.section	.text.slix_get_device_name,"ax",%progbits
	.align	1
	.global	slix_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_device_name, %function
slix_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L41
	bl	slix_get_device_name.part.0
.L41:
	bl	slix_get_type
	ldr	r3, .L42
	ldr	r0, [r3, r0, lsl #2]
	pop	{r3, pc}
.L43:
	.align	2
.L42:
	.word	slix_nfc_device_name
	.size	slix_get_device_name, .-slix_get_device_name
	.section	.text.slix_get_password,"ax",%progbits
	.align	1
	.global	slix_get_password
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_password, %function
slix_get_password:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L45
.L47:
	mov	ip, #2
	.syntax unified
	sukima400:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L45:
	cmp	r1, #4
	bhi	.L47
	adds	r1, r1, #10
	ldr	r0, [r0, r1, lsl #2]
	pop	{r3, pc}
	.size	slix_get_password, .-slix_get_password
	.section	.text.slix_get_counter,"ax",%progbits
	.align	1
	.global	slix_get_counter
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_get_counter, %function
slix_get_counter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L49
	mov	ip, #2
	.syntax unified
	sukima425:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	movs	r1, #79
	ldr	r0, [r0]
	bl	iso15693_3_get_block_data
	ldrh	r0, [r0]
	pop	{r3, pc}
	.size	slix_get_counter, .-slix_get_counter
	.section	.text.slix_is_privacy_mode,"ax",%progbits
	.align	1
	.global	slix_is_privacy_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_is_privacy_mode, %function
slix_is_privacy_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L51
	mov	ip, #2
	.syntax unified
	sukima451:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	ldrb	r0, [r0, #60]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	slix_is_privacy_mode, .-slix_is_privacy_mode
	.section	.text.slix_is_block_protected,"ax",%progbits
	.align	1
	.global	slix_is_block_protected
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_is_block_protected, %function
slix_is_block_protected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L53
.L65:
	mov	ip, #2
	.syntax unified
	sukima477:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	cmp	r1, #4
	bhi	.L65
	cmp	r1, #1
	bls	.L55
.L57:
	movs	r0, #0
.L56:
	pop	{r4, r5, r6, pc}
.L55:
	ldr	r0, [r0]
	bl	iso15693_3_get_block_count
	cmp	r6, r0
	bcs	.L57
	cmp	r6, #79
	beq	.L57
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, r6
	bhi	.L58
	cmp	r5, #0
	ite	ne
	movne	r3, #32
	moveq	r3, #16
.L59:
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	tst	r3, r2
	ite	ne
	movne	r0, #1
	moveq	r0, #0
	b	.L56
.L58:
	cmp	r5, #0
	ite	ne
	movne	r3, #2
	moveq	r3, #1
	b	.L59
	.size	slix_is_block_protected, .-slix_is_block_protected
	.section	.text.slix_is_counter_increment_protected,"ax",%progbits
	.align	1
	.global	slix_is_counter_increment_protected
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_is_counter_increment_protected, %function
slix_is_counter_increment_protected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L67
	mov	ip, #2
	.syntax unified
	sukima542:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L67:
	movs	r1, #79
	ldr	r0, [r0]
	bl	iso15693_3_get_block_data
	ldrb	r0, [r0, #3]	@ zero_extendqisi2
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	slix_is_counter_increment_protected, .-slix_is_counter_increment_protected
	.section	.text.slix_type_has_features,"ax",%progbits
	.align	1
	.global	slix_type_has_features
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_type_has_features, %function
slix_type_has_features:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bls	.L69
	bl	slix_type_has_features.part.0
.L69:
	ldr	r3, .L70
	ldr	r3, [r3, r0, lsl #2]
	bics	r1, r1, r3
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	pop	{r3, pc}
.L71:
	.align	2
.L70:
	.word	slix_type_features
	.size	slix_type_has_features, .-slix_type_has_features
	.section	.rodata.slix_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Capabilities\000"
.LC1:
	.ascii	"Default\000"
.LC2:
	.ascii	"AcceptAllPasswords\000"
.LC3:
	.ascii	"Signature\000"
.LC4:
	.ascii	"Privacy Mode\000"
.LC5:
	.ascii	"Protection Pointer\000"
.LC6:
	.ascii	"Protection Condition\000"
.LC7:
	.ascii	"Lock EAS\000"
.LC8:
	.ascii	"Lock PPL\000"
	.section	.text.slix_load,"ax",%progbits
	.align	1
	.global	slix_load
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_load, %function
slix_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L73
.L128:
	mov	ip, #2
	.syntax unified
	sukima605:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	cmp	r1, #0
	beq	.L128
	ldr	r0, [r0]
	bl	iso15693_3_load
	mov	r8, r0
	cmp	r0, #0
	beq	.L76
	mov	r0, r5
	bl	slix_get_type
	cmp	r0, #3
	mov	r6, r0
	bhi	.L76
	bl	furi_string_alloc
	ldr	r1, .L129
	mov	r2, r0
	mov	r7, r0
	mov	r0, r4
	bl	flipper_format_read_string
	mov	r9, r0
	cbz	r0, .L78
	ldr	r1, .L129+4
	mov	r0, r7
	bl	furi_string_cmp_str
	mov	r3, r0
	cbz	r0, .L79
	ldr	r1, .L129+8
	mov	r0, r7
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L125
	movs	r3, #1
.L79:
	strb	r3, [r5, #61]
	b	.L127
.L78:
	mov	r0, r4
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L125
	strb	r9, [r5, #61]
.L127:
	mov	r0, r7
	bl	furi_string_free
	ldr	r7, .L129+12
	add	r9, r5, #40
	add	fp, r7, #60
.L88:
	ldr	r1, [r7, #4]
	mov	r0, r6
	bl	slix_type_has_features
	cbz	r0, .L85
	ldr	r10, [r7]
	mov	r0, r4
	mov	r1, r10
	bl	flipper_format_key_exist
	cmp	r0, #0
	bne	.L86
	ldr	r3, [r7, #8]
	str	r3, [r9]
.L85:
	adds	r7, r7, #12
	cmp	fp, r7
	add	r9, r9, #4
	bne	.L88
	movs	r1, #32
	mov	r0, r6
	bl	slix_type_has_features
	cbz	r0, .L92
	ldr	r1, .L129+16
	mov	r0, r4
	bl	flipper_format_key_exist
	cbz	r0, .L92
	ldr	r1, .L129+16
	movs	r3, #32
	add	r2, r5, #8
	mov	r0, r4
	bl	flipper_format_read_hex
	cbz	r0, .L76
.L92:
	movs	r1, #4
	mov	r0, r6
	bl	slix_type_has_features
	cbnz	r0, .L90
.L91:
	movs	r1, #64
	mov	r0, r6
	bl	slix_type_has_features
	cmp	r0, #0
	bne	.L93
.L94:
	movs	r1, #16
	mov	r0, r6
	bl	slix_type_has_features
	cmp	r0, #0
	bne	.L95
.L96:
	movs	r1, #64
	mov	r0, r6
	bl	slix_type_has_features
	cbz	r0, .L102
	ldr	r1, .L129+20
	mov	r0, r4
	bl	flipper_format_key_exist
	cbz	r0, .L102
	ldr	r1, .L129+20
	movs	r3, #1
	adds	r2, r5, #7
	mov	r0, r4
	add	sp, sp, #4
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	flipper_format_read_bool
.L125:
	mov	r0, r7
	bl	furi_string_free
.L76:
	mov	r8, #0
.L102:
	mov	r0, r8
	add	sp, sp, #4
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L86:
	movs	r3, #4
	mov	r2, r9
	mov	r1, r10
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	bne	.L85
	b	.L76
.L90:
	ldr	r1, .L129+24
	mov	r0, r4
	bl	flipper_format_key_exist
	cmp	r0, #0
	beq	.L91
	ldr	r1, .L129+24
	movs	r3, #1
	add	r2, r5, #60
	mov	r0, r4
	bl	flipper_format_read_bool
	cmp	r0, #0
	bne	.L91
	b	.L76
.L93:
	ldr	r1, .L129+28
	mov	r0, r4
	bl	flipper_format_key_exist
	cmp	r0, #0
	beq	.L94
	ldr	r1, .L129+32
	mov	r0, r4
	bl	flipper_format_key_exist
	cmp	r0, #0
	beq	.L94
	ldr	r1, .L129+28
	movs	r3, #1
	adds	r2, r5, #4
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L76
	ldr	r1, .L129+32
	movs	r3, #1
	adds	r2, r5, #5
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	bne	.L94
	b	.L76
.L95:
	ldr	r1, .L129+36
	mov	r0, r4
	bl	flipper_format_key_exist
	cmp	r0, #0
	beq	.L96
	ldr	r1, .L129+36
	movs	r3, #1
	adds	r2, r5, #6
	mov	r0, r4
	bl	flipper_format_read_bool
	cmp	r0, #0
	bne	.L96
	b	.L76
.L130:
	.align	2
.L129:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	slix_password_configs
	.word	.LC3
	.word	.LC8
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	slix_load, .-slix_load
	.section	.rodata.slix_save.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"SLIX specific data\000"
.LC10:
	.ascii	"SLIX capabilities field affects emulation modes. Po"
	.ascii	"ssible options: \000"
.LC11:
	.ascii	", \000"
.LC12:
	.ascii	"Passwords are optional. If a password is omitted, a"
	.ascii	" default value will be used\000"
.LC13:
	.ascii	"This is the card's secp128r1 elliptic curve signatu"
	.ascii	"re. It can not be calculated without knowing NXP's "
	.ascii	"private key.\000"
.LC14:
	.ascii	"Protection pointer configuration\000"
.LC15:
	.ascii	"SLIX Lock Bits\000"
	.section	.text.slix_save,"ax",%progbits
	.align	1
	.global	slix_save
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_save, %function
slix_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L132
.L179:
	mov	ip, #2
	.syntax unified
	sukima910:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L132:
	cmp	r1, #0
	beq	.L179
	bl	slix_get_type
	cmp	r0, #3
	mov	r6, r0
	bhi	.L135
	ldr	r0, [r5]
	mov	r1, r4
	bl	iso15693_3_save
	cbz	r0, .L135
	ldr	r1, .L180
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cbz	r0, .L135
	bl	furi_string_alloc
	ldr	r1, .L180+4
	mov	r7, r0
	bl	furi_string_set_str
	ldr	r1, .L180+8
	mov	r0, r7
	bl	furi_string_cat_str
	ldr	r1, .L180+12
	mov	r0, r7
	bl	furi_string_cat_str
	ldr	r1, .L180+16
	mov	r0, r7
	bl	furi_string_cat_str
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cbnz	r0, .L137
.L178:
	mov	r0, r7
	bl	furi_string_free
.L135:
	mov	r8, #0
.L175:
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L137:
	ldrb	r2, [r5, #61]	@ zero_extendqisi2
	ldr	r3, .L180+20
	ldr	r1, .L180+24
	ldr	r2, [r3, r2, lsl #2]
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cmp	r0, #0
	beq	.L178
	mov	r0, r7
	bl	furi_string_free
	ldr	r1, .L180+28
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	mov	r8, r0
	cmp	r0, #0
	beq	.L135
	ldr	r7, .L180+32
	add	r9, r5, #40
	add	r10, r7, #60
.L141:
	ldr	r1, [r7, #4]
	mov	r0, r6
	bl	slix_type_has_features
	cmp	r0, #0
	bne	.L140
.L143:
	adds	r7, r7, #12
	cmp	r7, r10
	add	r9, r9, #4
	bne	.L141
	movs	r1, #32
	mov	r0, r6
	bl	slix_type_has_features
	cbz	r0, .L146
	ldr	r1, .L180+36
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L135
	ldr	r1, .L180+40
	movs	r3, #32
	add	r2, r5, #8
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L135
.L146:
	movs	r1, #4
	mov	r0, r6
	bl	slix_type_has_features
	cbnz	r0, .L144
.L145:
	movs	r1, #64
	mov	r0, r6
	bl	slix_type_has_features
	cmp	r0, #0
	bne	.L147
.L148:
	movs	r1, #16
	mov	r0, r6
	bl	slix_type_has_features
	cmp	r0, #0
	bne	.L149
	movs	r1, #64
	mov	r0, r6
	bl	slix_type_has_features
	cmp	r0, #0
	bne	.L149
.L153:
	movs	r1, #16
	mov	r0, r6
	bl	slix_type_has_features
	cmp	r0, #0
	bne	.L151
.L152:
	movs	r1, #64
	mov	r0, r6
	bl	slix_type_has_features
	cmp	r0, #0
	beq	.L175
	adds	r2, r5, #7
	mov	r0, r4
	ldr	r1, .L180+44
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r3, #1
	b	flipper_format_write_bool
.L140:
	ldr	r1, [r7]
	movs	r3, #4
	mov	r2, r9
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	bne	.L143
	b	.L135
.L144:
	ldr	r1, .L180+48
	movs	r3, #1
	add	r2, r5, #60
	mov	r0, r4
	bl	flipper_format_write_bool
	cmp	r0, #0
	bne	.L145
	b	.L135
.L147:
	ldr	r1, .L180+52
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L135
	ldr	r1, .L180+56
	movs	r3, #1
	adds	r2, r5, #4
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L135
	ldr	r1, .L180+60
	movs	r3, #1
	adds	r2, r5, #5
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	bne	.L148
	b	.L135
.L149:
	ldr	r1, .L180+64
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	bne	.L153
	b	.L135
.L151:
	ldr	r1, .L180+68
	movs	r3, #1
	adds	r2, r5, #6
	mov	r0, r4
	bl	flipper_format_write_bool
	cmp	r0, #0
	bne	.L152
	b	.L135
.L181:
	.align	2
.L180:
	.word	.LC9
	.word	.LC10
	.word	.LC1
	.word	.LC11
	.word	.LC2
	.word	slix_capabilities_names
	.word	.LC0
	.word	.LC12
	.word	slix_password_configs
	.word	.LC13
	.word	.LC3
	.word	.LC8
	.word	.LC4
	.word	.LC14
	.word	.LC5
	.word	.LC6
	.word	.LC15
	.word	.LC7
	.size	slix_save, .-slix_save
	.section	.text.slix_type_supports_password,"ax",%progbits
	.align	1
	.global	slix_type_supports_password
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_type_supports_password, %function
slix_type_supports_password:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bls	.L183
.L185:
	mov	ip, #2
	.syntax unified
	sukima1209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L183:
	cmp	r1, #4
	bhi	.L185
	ldr	r3, .L186
	movs	r2, #12
	mla	r3, r2, r1, r3
	ldr	r2, .L186+4
	ldr	r3, [r3, #4]
	ldr	r2, [r2, r0, lsl #2]
	tst	r2, r3
	ite	ne
	movne	r0, #1
	moveq	r0, #0
	pop	{r3, pc}
.L187:
	.align	2
.L186:
	.word	slix_password_configs
	.word	slix_type_features
	.size	slix_type_supports_password, .-slix_type_supports_password
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"Password Read\000"
.LC17:
	.ascii	"Password Write\000"
.LC18:
	.ascii	"Password Privacy\000"
.LC19:
	.ascii	"Password Destroy\000"
.LC20:
	.ascii	"Password EAS\000"
	.section	.rodata.slix_password_configs,"a"
	.align	2
	.type	slix_password_configs, %object
	.size	slix_password_configs, 60
slix_password_configs:
	.word	.LC16
	.word	1
	.word	0
	.word	.LC17
	.word	2
	.word	0
	.word	.LC18
	.word	4
	.word	252645135
	.word	.LC19
	.word	8
	.word	252645135
	.word	.LC20
	.word	16
	.word	0
	.section	.rodata.slix_capabilities_names,"a"
	.align	2
	.type	slix_capabilities_names, %object
	.size	slix_capabilities_names, 8
slix_capabilities_names:
	.word	.LC1
	.word	.LC2
	.section	.rodata.slix_type_features,"a"
	.align	2
	.type	slix_type_features, %object
	.size	slix_type_features, 16
slix_type_features:
	.word	16
	.word	31
	.word	28
	.word	255
	.section	.rodata.str1.1
.LC21:
	.ascii	"SLIX\000"
.LC22:
	.ascii	"SLIX-S\000"
.LC23:
	.ascii	"SLIX-L\000"
.LC24:
	.ascii	"SLIX2\000"
	.section	.rodata.slix_nfc_device_name,"a"
	.align	2
	.type	slix_nfc_device_name, %object
	.size	slix_nfc_device_name, 16
slix_nfc_device_name:
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.global	nfc_device_slix
	.section	.rodata.nfc_device_slix,"a"
	.align	2
	.type	nfc_device_slix, %object
	.size	nfc_device_slix, 52
nfc_device_slix:
	.word	.LC21
	.word	slix_alloc
	.word	slix_free
	.word	slix_reset
	.word	slix_copy
	.word	slix_verify
	.word	slix_load
	.word	slix_save
	.word	slix_is_equal
	.word	slix_get_device_name
	.word	slix_get_uid
	.word	slix_set_uid
	.word	slix_get_base_data
