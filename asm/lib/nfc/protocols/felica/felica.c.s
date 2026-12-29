@ Main firmware build of lib/nfc/protocols/felica/felica.c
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
	.file	"felica.c"
	.text
	.section	.text.felica_verify,"ax",%progbits
	.align	1
	.global	felica_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_verify, %function
felica_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	felica_verify, .-felica_verify
	.section	.rodata.felica_get_device_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FeliCa\000"
	.section	.text.felica_get_device_name,"ax",%progbits
	.align	1
	.global	felica_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_get_device_name, %function
felica_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L3
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LC0
	.size	felica_get_device_name, .-felica_get_device_name
	.section	.text.felica_reverse_copy_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_reverse_copy_block, %function
felica_reverse_copy_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r3, r0, #8
	subs	r1, r1, #1
.L6:
	ldrb	r2, [r3, #-1]!	@ zero_extendqisi2
	strb	r2, [r1, #1]!
	cmp	r3, r0
	bne	.L6
	bx	lr
	.size	felica_reverse_copy_block, .-felica_reverse_copy_block
	.section	.rodata.felica_get_base_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"No base data\000"
	.section	.text.felica_get_base_data,"ax",%progbits
	.align	1
	.global	felica_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_get_base_data, %function
felica_get_base_data:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L9
	.syntax unified
	sukima53:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	.align	2
.L9:
	.word	.LC1
	.size	felica_get_base_data, .-felica_get_base_data
	.section	.text.felica_read_numbered,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_read_numbered, %function
felica_read_numbered:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r1, r2
	mov	r0, r4
	mov	r2, r3
	ldr	r6, [sp, #16]
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r2, r6
	mov	r1, r0
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	flipper_format_read_string
	.size	felica_read_numbered, .-felica_read_numbered
	.section	.text.felica_is_equal,"ax",%progbits
	.align	1
	.global	felica_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_is_equal, %function
felica_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r5, r0
	cbnz	r0, .L13
.L18:
	mov	ip, #2
	.syntax unified
	sukima100:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	cmp	r1, #0
	beq	.L18
	movs	r2, #8
	bl	memcmp
	mov	r7, r0
	cbnz	r0, .L16
	movs	r2, #8
	adds	r1, r6, r2
	adds	r0, r5, r2
	bl	memcmp
	mov	r4, r0
	cbnz	r0, .L17
	ldrh	r2, [r5, #16]
	ldrh	r3, [r6, #16]
	cmp	r2, r3
	bne	.L15
	mov	r2, #504
	add	r1, r6, #18
	add	r0, r5, #18
	bl	memcmp
	cbnz	r0, .L15
	ldr	r1, [r6, #524]
	ldr	r0, [r5, #524]
	bl	simple_array_is_equal
	mov	r4, r0
.L15:
	and	r0, r4, #1
	pop	{r3, r4, r5, r6, r7, pc}
.L16:
	movs	r4, #0
	b	.L15
.L17:
	mov	r4, r7
	b	.L15
	.size	felica_is_equal, .-felica_is_equal
	.section	.text.felica_get_uid.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_get_uid.part.0, %function
felica_get_uid.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima169:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	felica_get_uid.part.0, .-felica_get_uid.part.0
	.thumb_set felica_set_uid.part.0,felica_get_uid.part.0
	.thumb_set felica_reset.part.0,felica_get_uid.part.0
	.thumb_set felica_free.part.0,felica_get_uid.part.0
	.thumb_set felica_alloc.part.0,felica_get_uid.part.0
	.section	.text.felica_get_uid,"ax",%progbits
	.align	1
	.global	felica_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_get_uid, %function
felica_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L21
	bl	felica_get_uid.part.0
.L21:
	cbz	r1, .L22
	movs	r3, #8
	str	r3, [r1]
.L22:
	pop	{r3, pc}
	.size	felica_get_uid, .-felica_get_uid
	.section	.text.felica_alloc,"ax",%progbits
	.align	1
	.global	felica_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_alloc, %function
felica_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r0, #532
	bl	malloc
	mov	r4, r0
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	ldr	r0, .L29
	bl	simple_array_alloc
	str	r0, [r4, #524]
	cbnz	r0, .L26
	bl	felica_alloc.part.0
.L26:
	mov	r0, r4
	pop	{r4, pc}
.L30:
	.align	2
.L29:
	.word	felica_system_array_cfg
	.size	felica_alloc, .-felica_alloc
	.section	.text.felica_free,"ax",%progbits
	.align	1
	.global	felica_free
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_free, %function
felica_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L32
	mov	ip, #2
	.syntax unified
	sukima246:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	ldr	r0, [r0, #524]
	cbnz	r0, .L33
	bl	felica_free.part.0
.L33:
	bl	simple_array_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	felica_free, .-felica_free
	.section	.text.felica_reset,"ax",%progbits
	.align	1
	.global	felica_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_reset, %function
felica_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L35
	bl	felica_reset.part.0
.L35:
	ldr	r0, [r0, #524]
	cbz	r0, .L36
	bl	simple_array_reset
.L36:
	movs	r1, #0
	strh	r1, [r4, #16]	@ movhi
	strb	r1, [r4, #528]
	str	r1, [r4]	@ unaligned
	str	r1, [r4, #4]	@ unaligned
	str	r1, [r4, #8]	@ unaligned
	str	r1, [r4, #12]	@ unaligned
	add	r0, r4, #18
	mov	r2, #504
	pop	{r4, lr}
	b	memset
	.size	felica_reset, .-felica_reset
	.section	.text.felica_copy,"ax",%progbits
	.align	1
	.global	felica_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_copy, %function
felica_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L41
.L43:
	mov	ip, #2
	.syntax unified
	sukima314:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	cmp	r1, #0
	beq	.L43
	bl	felica_reset
	ldm	r4, {r0, r1}
	stm	r5, {r0, r1}
	ldrd	r0, r1, [r4, #8]
	add	r3, r5, #8
	stm	r3, {r0, r1}
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	strb	r3, [r5, #16]
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	strb	r3, [r5, #17]
	add	r1, r4, #18
	add	r0, r5, #18
	mov	r2, #504
	bl	memcpy
	ldrb	r3, [r4, #528]	@ zero_extendqisi2
	strb	r3, [r5, #528]
	ldr	r1, [r4, #524]
	ldr	r0, [r5, #524]
	pop	{r3, r4, r5, lr}
	b	simple_array_copy
	.size	felica_copy, .-felica_copy
	.section	.text.felica_set_uid,"ax",%progbits
	.align	1
	.global	felica_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_set_uid, %function
felica_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L45
	bl	felica_set_uid.part.0
.L45:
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
	.size	felica_set_uid, .-felica_set_uid
	.section	.text.felica_calculate_mac.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_calculate_mac.isra.0, %function
felica_calculate_mac.isra.0:
	@ args = 12, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r10, lr}
	sub	sp, sp, #36
	mov	r7, r2
	add	r8, sp, #16
	mov	r4, r3
	ldr	r6, [sp, #64]
	mov	r10, r0
	add	r5, sp, #8
	bl	mbedtls_des3_set2key_enc
	mov	r0, r7
	mov	r1, r8
	bl	felica_reverse_copy_block
	mov	r0, r4
	mov	r1, r5
	bl	felica_reverse_copy_block
	movs	r4, #0
	add	r7, sp, #24
.L49:
	strd	r5, r7, [sp]
	mov	r3, r8
	movs	r2, #8
	movs	r1, #1
	mov	r0, r10
	bl	mbedtls_des3_crypt_cbc
	cbnz	r0, .L47
	ldm	r7, {r0, r1}
	stm	r8, {r0, r1}
	adds	r0, r6, r4
	mov	r1, r5
	bl	felica_reverse_copy_block
	adds	r4, r4, #8
	ldr	r3, [sp, #68]
	uxtb	r4, r4
	cmp	r3, r4
	bcs	.L49
	ldr	r1, [sp, #72]
	mov	r0, r7
	bl	felica_reverse_copy_block
.L47:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r10, pc}
	.size	felica_calculate_mac.isra.0, .-felica_calculate_mac.isra.0
	.section	.text.felica_calculate_session_key,"ax",%progbits
	.align	1
	.global	felica_calculate_session_key
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_calculate_session_key, %function
felica_calculate_session_key:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #52
	mov	r0, r1
	mov	r5, r2
	mov	r6, r3
	cbnz	r4, .L53
.L58:
	mov	ip, #2
	.syntax unified
	sukima446:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	cmp	r1, #0
	beq	.L58
	cmp	r2, #0
	beq	.L58
	cmp	r3, #0
	beq	.L58
	movs	r3, #0
	add	r1, sp, #16
	strd	r3, r3, [sp, #8]
	add	r7, sp, #32
	bl	felica_reverse_copy_block
	add	r1, sp, #24
	adds	r0, r0, #8
	bl	felica_reverse_copy_block
	mov	r1, r7
	mov	r0, r5
	bl	felica_reverse_copy_block
	add	r1, sp, #40
	add	r0, r5, #8
	bl	felica_reverse_copy_block
	add	r1, sp, #16
	mov	r0, r4
	bl	mbedtls_des3_set2key_enc
	strd	r7, r6, [sp]
	add	r3, sp, #8
	movs	r2, #16
	movs	r1, #1
	mov	r0, r4
	bl	mbedtls_des3_crypt_cbc
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	felica_calculate_session_key, .-felica_calculate_session_key
	.section	.text.felica_calculate_mac_read,"ax",%progbits
	.align	1
	.global	felica_calculate_mac_read
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_calculate_mac_read, %function
felica_calculate_mac_read:
	@ args = 12, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #24
	ldrd	r7, ip, [sp, #52]
	ldrb	r4, [sp, #48]	@ zero_extendqisi2
	cbnz	r0, .L60
.L69:
	mov	ip, #2
	.syntax unified
	sukima509:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	cmp	r1, #0
	beq	.L69
	cmp	r2, #0
	beq	.L69
	cmp	r3, #0
	beq	.L69
	cmp	r7, #0
	beq	.L69
	cmp	ip, #0
	beq	.L69
	mov	r5, #-1
	strd	r5, r5, [sp, #16]
	movs	r6, #0
	mov	r8, r6
.L66:
	uxtb	lr, r6
	lsl	r5, lr, #1
	cmp	r4, lr
	uxtb	r5, r5
	bhi	.L67
	subs	r4, r4, #1
	lsls	r4, r4, #4
	uxtb	r4, r4
	strd	r7, r4, [sp]
	str	ip, [sp, #8]
	add	r3, sp, #16
	bl	felica_calculate_mac.isra.0
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L67:
	adds	r5, r5, #24
	add	r5, sp, r5
	ldrb	lr, [r3, r6]	@ zero_extendqisi2
	strb	lr, [r5, #-8]
	strb	r8, [r5, #-7]
	adds	r6, r6, #1
	b	.L66
	.size	felica_calculate_mac_read, .-felica_calculate_mac_read
	.section	.text.felica_check_mac,"ax",%progbits
	.align	1
	.global	felica_check_mac
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_check_mac, %function
felica_check_mac:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	ldrb	r4, [sp, #48]	@ zero_extendqisi2
	ldr	r5, [sp, #52]
	cbnz	r0, .L71
.L77:
	mov	ip, #2
	.syntax unified
	sukima580:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	cmp	r1, #0
	beq	.L77
	cmp	r2, #0
	beq	.L77
	cmp	r3, #0
	beq	.L77
	cmp	r5, #0
	beq	.L77
	add	r6, sp, #16
	strd	r5, r6, [sp, #4]
	str	r4, [sp]
	bl	felica_calculate_mac_read
	subs	r1, r4, #1
	lsls	r1, r1, #4
	uxtb	r1, r1
	movs	r2, #8
	add	r1, r1, r5
	mov	r0, r6
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	felica_check_mac, .-felica_check_mac
	.section	.text.felica_calculate_mac_write,"ax",%progbits
	.align	1
	.global	felica_calculate_mac_write
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_calculate_mac_write, %function
felica_calculate_mac_write:
	@ args = 8, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #52
	ldrd	r6, r7, [sp, #72]
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L79
.L86:
	mov	ip, #2
	.syntax unified
	sukima637:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L79:
	cmp	r4, #0
	beq	.L86
	cmp	r2, #0
	beq	.L86
	cmp	r3, #0
	beq	.L86
	cmp	r6, #0
	beq	.L86
	cmp	r7, #0
	beq	.L86
	ldrh	r1, [r3]	@ unaligned
	strh	r1, [sp, #20]	@ unaligned
	ldrb	r3, [r3, #2]	@ zero_extendqisi2
	strb	r3, [sp, #22]
	movs	r1, #0
	str	r1, [sp, #27]	@ unaligned
	strb	r1, [sp, #31]
	strb	r3, [sp, #26]
	ldrh	r1, [sp, #20]
	ldr	r0, [r4, #8]	@ unaligned
	strh	r1, [sp, #24]	@ movhi
	movs	r3, #146
	ldr	r1, [r4, #12]	@ unaligned
	strb	r3, [sp, #28]
	movs	r3, #145
	strb	r3, [sp, #30]
	add	r3, sp, #32
	stmia	r3!, {r0, r1}
	ldr	r0, [r4]	@ unaligned
	ldr	r1, [r4, #4]	@ unaligned
	stmia	r3!, {r0, r1}
	movs	r3, #16
	strd	r6, r3, [sp]
	str	r7, [sp, #8]
	add	r3, sp, #24
	add	r1, sp, #32
	mov	r0, r5
	bl	felica_calculate_mac.isra.0
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	felica_calculate_mac_write, .-felica_calculate_mac_write
	.section	.rodata.felica_write_directory_tree.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"|\000"
.LC3:
	.ascii	"\000"
.LC4:
	.ascii	":\000"
.LC5:
	.ascii	"\012\000"
.LC6:
	.ascii	": \000"
.LC7:
	.ascii	"| \000"
.LC8:
	.ascii	"- AREA_%04X/\012\000"
.LC9:
	.ascii	"- serv_%04X\012\000"
	.section	.text.felica_write_directory_tree,"ax",%progbits
	.align	1
	.global	felica_write_directory_tree
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_write_directory_tree, %function
felica_write_directory_tree:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	sub	sp, sp, #36
	mov	r7, r0
	cbnz	r0, .L88
.L109:
	mov	ip, #2
	.syntax unified
	sukima713:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	cmp	r1, #0
	beq	.L109
	ldr	r1, .L110
	mov	r0, r4
	bl	furi_string_cat_str
	ldr	r0, [r7, #8]
	bl	simple_array_get_count
	str	r0, [sp]
	ldr	r0, [r7, #4]
	bl	simple_array_get_count
	movs	r6, #0
	str	r0, [sp, #4]
	mov	r9, r6
	mov	r5, r6
.L90:
	ldr	r3, [sp, #4]
	cmp	r6, r3
	bne	.L100
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L93:
	ldr	r1, .L110+4
	str	r3, [sp, #8]
	mov	r0, r4
	bl	furi_string_cat_printf
	ldr	r3, [sp, #8]
	adds	r3, r3, #1
.L91:
	cmp	r10, r3
	bgt	.L93
	ldr	r3, .L110+8
	ldr	r1, .L110+12
	mov	r0, r4
	cmp	r5, #0
	it	eq
	moveq	r1, r3
	bl	furi_string_cat_printf
	ldrh	r2, [r8]
	ldr	r1, .L110+16
	lsrs	r2, r2, #6
	mov	r0, r4
	bl	furi_string_cat_printf
	add	r3, sp, #32
	add	fp, r3, fp, lsl #1
	adds	r5, r5, #1
	ldrh	r3, [r8, #4]
	strh	r3, [fp, #-16]	@ movhi
	uxtb	r5, r5
	add	r9, r9, #1
.L100:
	ldr	r3, [sp]
	cmp	r9, r3
	add	r10, r5, #-1
	bcs	.L96
	ldr	r0, [r7, #8]
	mov	r1, r9
	bl	simple_array_get
	ldrh	r3, [r0, #2]
	cmp	r3, r6
	mov	r8, r0
	beq	.L101
.L96:
	mov	r1, r6
	ldr	r0, [r7, #4]
	bl	simple_array_get
	ldrb	fp, [r0, #2]	@ zero_extendqisi2
	ldr	r3, .L110+4
	ldr	r1, .L110+20
	ands	fp, fp, #1
	it	eq
	moveq	r1, r3
	mov	r8, r0
	movs	r3, #0
.L92:
	uxtb	r2, r3
	cmp	r2, r10
	add	r3, r3, #1
	blt	.L97
	ldr	r3, .L110+12
	ldr	r1, .L110+24
	mov	r0, r4
	cmp	fp, #0
	it	eq
	moveq	r1, r3
	bl	furi_string_cat_printf
	ldrh	r2, [r8]
	ldr	r1, .L110+28
	mov	r0, r4
	bl	furi_string_cat_printf
	cbz	r5, .L99
	add	r3, sp, #32
	add	r3, r3, r10, lsl #1
	ldrh	r3, [r3, #-16]
	cmp	r3, r6
	it	ls
	uxtbls	r5, r10
.L99:
	adds	r6, r6, #1
	b	.L90
.L101:
	movs	r3, #0
	mov	fp, r5
	b	.L91
.L97:
	mov	r0, r4
	strd	r1, r3, [sp, #8]
	bl	furi_string_cat_printf
	ldrd	r1, r3, [sp, #8]
	b	.L92
.L111:
	.align	2
.L110:
	.word	.LC5
	.word	.LC7
	.word	.LC3
	.word	.LC2
	.word	.LC8
	.word	.LC6
	.word	.LC4
	.word	.LC9
	.size	felica_write_directory_tree, .-felica_write_directory_tree
	.section	.text.felica_get_workflow_type,"ax",%progbits
	.align	1
	.global	felica_get_workflow_type
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_get_workflow_type, %function
felica_get_workflow_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #9]	@ zero_extendqisi2
	ldrb	r2, [r0, #8]	@ zero_extendqisi2
	cmp	r3, #72
	bhi	.L113
.L117:
	movs	r3, #1
.L120:
	strb	r3, [r0, #528]
	b	.L112
.L113:
	cmp	r3, #242
	bhi	.L115
	cmp	r3, #239
	bhi	.L116
	cmp	r3, #162
	beq	.L117
.L121:
	movs	r3, #0
	b	.L120
.L115:
	cmp	r3, #255
	bne	.L121
	cmp	r2, #255
	beq	.L121
.L112:
	bx	lr
.L116:
	movs	r3, #2
	b	.L120
	.size	felica_get_workflow_type, .-felica_get_workflow_type
	.section	.rodata.felica_load.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"Data format version\000"
.LC11:
	.ascii	"Manufacture id\000"
.LC12:
	.ascii	"Manufacture parameter\000"
.LC13:
	.ascii	"Blocks total\000"
.LC14:
	.ascii	"Blocks read\000"
.LC15:
	.ascii	"Block %d\000"
.LC16:
	.ascii	"System found\000"
.LC17:
	.ascii	"System %02X\000"
.LC18:
	.ascii	"%04hX\000"
.LC19:
	.ascii	"Area found\000"
.LC20:
	.ascii	"Area %03X\000"
.LC21:
	.ascii	"| Code %04hX | Services #%03hX-#%03hX |\000"
.LC22:
	.ascii	"Service found\000"
.LC23:
	.ascii	"Service %03X\000"
.LC24:
	.ascii	"| Code %04hX |\000"
.LC25:
	.ascii	"Public blocks read\000"
.LC26:
	.ascii	"Block %04X\000"
.LC27:
	.ascii	"| Service code %04hX | Block index %02hhX |\000"
.LC28:
	.ascii	"Data: \000"
.LC29:
	.ascii	" \000"
	.section	.text.felica_load,"ax",%progbits
	.align	1
	.global	felica_load
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_load, %function
felica_load:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	sub	sp, sp, #36
	mov	r7, r2
	mov	r6, r0
	cbnz	r0, .L123
	mov	ip, #2
	.syntax unified
	sukima934:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	bl	furi_string_alloc
	mov	r8, r0
	bl	furi_string_alloc
	cmp	r7, #3
	mov	r4, r0
	bls	.L124
	movs	r3, #0
	str	r3, [sp, #28]
	ldr	r1, .L210
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L124
	ldr	r1, .L210+4
	movs	r3, #8
	mov	r2, r6
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L124
	movs	r3, #8
	ldr	r1, .L210+8
	adds	r2, r6, r3
	mov	r0, r5
	bl	flipper_format_read_hex
	str	r0, [sp, #12]
	cbz	r0, .L124
	mov	r0, r6
	bl	felica_get_workflow_type
	ldr	r3, [sp, #28]
	cmp	r3, #1
	itt	eq
	moveq	r3, #2
	strbeq	r3, [r6, #528]
	ldrb	r3, [r6, #528]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L126
	cmp	r3, #2
	beq	.L127
.L128:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	b	.L129
.L124:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	movs	r3, #0
	str	r3, [sp, #12]
.L129:
	ldr	r0, [sp, #12]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L127:
	movs	r7, #0
	ldr	r1, .L210+12
	movs	r3, #1
	add	r2, sp, #24
	mov	r0, r5
	strd	r7, r7, [sp, #24]
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L128
	ldr	r1, .L210+16
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L128
	ldr	r3, [sp, #24]
	strb	r3, [r6, #16]
	ldr	r10, .L210+68
	ldr	r3, [sp, #28]
	strb	r3, [r6, #17]
	mov	r9, #18
.L131:
	ldrb	r3, [r6, #16]	@ zero_extendqisi2
	uxtb	fp, r7
	cmp	r3, fp
	bls	.L128
	mov	r2, fp
	mov	r1, r10
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	mla	r2, fp, r9, r9
	mov	r1, r0
	movs	r3, #18
	add	r2, r2, r6
	mov	r0, r5
	bl	flipper_format_read_hex
	adds	r7, r7, #1
	cmp	r0, #0
	bne	.L131
	b	.L128
.L126:
	movs	r7, #0
	ldr	r1, .L210+20
	str	r7, [sp, #24]
	add	r2, sp, #24
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L128
	ldr	r1, [sp, #24]
	cmp	r1, #0
	beq	.L128
	ldr	r0, [r6, #524]
	bl	simple_array_init
	str	r7, [sp, #8]
.L135:
	ldrb	r10, [sp, #8]	@ zero_extendqisi2
	ldr	r3, [sp, #24]
	cmp	r3, r10
	bls	.L128
	mov	r1, r10
	ldr	r0, [r6, #524]
	bl	simple_array_get
	mov	r9, #0
	mov	r7, r0
	ldr	r2, .L210+24
	str	r4, [sp]
	mov	r3, r10
	mov	r1, r8
	mov	r0, r5
	strh	r9, [sp, #22]	@ movhi
	bl	felica_read_numbered
	cmp	r0, #0
	beq	.L128
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L210+28
	add	r2, sp, #22
	bl	sscanf
	cmp	r0, #0
	beq	.L128
	ldrh	r3, [sp, #22]
	strh	r3, [r7, #2]	@ movhi
	strb	r10, [r7]
	ldr	r1, .L210+32
	str	r9, [sp, #28]
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L137
	ldr	r1, [sp, #28]
	cbz	r1, .L137
	ldr	r0, [r7, #8]
	ldr	fp, .L210+72
	bl	simple_array_init
.L138:
	ldr	r2, [sp, #28]
	uxth	r10, r9
	cmp	r2, r10
	bls	.L137
	ldr	r2, .L210+36
	str	r4, [sp]
	mov	r3, r10
	mov	r1, r8
	mov	r0, r5
	bl	felica_read_numbered
	cbz	r0, .L137
	mov	r1, r10
	ldr	r0, [r7, #8]
	bl	simple_array_get
	mov	r10, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r3, r10, #4
	str	r3, [sp]
	mov	r2, r10
	add	r3, r10, #2
	mov	r1, fp
	bl	sscanf
	cmp	r0, #3
	add	r9, r9, #1
	beq	.L138
.L137:
	mov	r9, #0
	ldr	r1, .L210+40
	str	r9, [sp, #28]
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L140
	ldr	r1, [sp, #28]
	cbz	r1, .L140
	ldr	r0, [r7, #4]
	ldr	fp, .L210+76
	bl	simple_array_init
.L141:
	ldr	r2, [sp, #28]
	uxth	r10, r9
	cmp	r2, r10
	bhi	.L142
.L140:
	mov	r9, #0
	ldr	r1, .L210+44
	str	r9, [sp, #28]
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L143
	ldr	r1, [sp, #28]
	cmp	r1, #0
	beq	.L143
	ldr	r0, [r7, #12]
	ldr	fp, .L210+80
	bl	simple_array_init
.L144:
	ldr	r3, [sp, #28]
	uxth	r10, r9
	cmp	r3, r10
	bls	.L143
	ldr	r2, .L210+48
	str	r4, [sp]
	mov	r3, r10
	mov	r1, r8
	mov	r0, r5
	bl	felica_read_numbered
	cbz	r0, .L143
	mov	r1, r10
	ldr	r0, [r7, #12]
	bl	simple_array_get
	mov	r10, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L210+52
	add	r3, r10, #20
	add	r2, r10, #18
	bl	sscanf
	cmp	r0, #2
	bne	.L143
	movs	r2, #0
	mov	r1, fp
	mov	r0, r4
	bl	furi_string_search_str
	adds	r3, r0, #1
	beq	.L143
	adds	r1, r0, #6
	movs	r2, #48
	mov	r0, r4
	bl	furi_string_mid
	ldr	r2, .L210+56
	ldr	r1, .L210+60
	mov	r0, r4
	bl	furi_string_replace_all_str
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r1, r10, #2
	bl	hex_chars_to_uint8
	add	r9, r9, #1
	cmp	r0, #0
	bne	.L144
.L143:
	ldr	r3, [sp, #8]
	adds	r3, r3, #1
	str	r3, [sp, #8]
	b	.L135
.L142:
	ldr	r2, .L210+64
	str	r4, [sp]
	mov	r3, r10
	mov	r1, r8
	mov	r0, r5
	bl	felica_read_numbered
	cmp	r0, #0
	beq	.L140
	mov	r1, r10
	ldr	r0, [r7, #4]
	bl	simple_array_get
	mov	r10, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r2, r10
	mov	r1, fp
	bl	sscanf
	add	r9, r9, #1
	cmp	r0, #0
	beq	.L140
	ldrh	r3, [r10]
	and	r3, r3, #63
	strb	r3, [r10, #2]
	b	.L141
.L211:
	.align	2
.L210:
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC22
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC3
	.word	.LC29
	.word	.LC23
	.word	.LC15
	.word	.LC21
	.word	.LC24
	.word	.LC28
	.size	felica_load, .-felica_load
	.section	.rodata.felica_get_ic_name.str1.1,"aMS",%progbits,1
.LC30:
	.ascii	"FeliCa \000"
.LC31:
	.ascii	"FeliCa Standard RC-S\000"
.LC32:
	.ascii	"FeliCa Mobile IC,\012\000"
.LC33:
	.ascii	"FeliCa Link RC-S967,\012NFC-DEP Mode\000"
.LC34:
	.ascii	"Unknown IC %02X ROM %02X:\012Please submit an issue"
	.ascii	" on\012GitHub and help us identify.\000"
	.section	.text.felica_get_ic_name,"ax",%progbits
	.align	1
	.global	felica_get_ic_name
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_get_ic_name, %function
felica_get_ic_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldrb	r6, [r0, #9]	@ zero_extendqisi2
	ldrb	r9, [r0, #8]	@ zero_extendqisi2
	cmp	r6, #255
	mov	r4, r1
	bne	.L213
	cmp	r9, #255
	bne	.L212
	mov	r0, r4
	ldr	r1, .L221
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_string_set_str
.L213:
	ldr	r7, .L221+4
	ldr	r5, .L221+8
	mov	r8, #0
.L217:
	ldrb	r3, [r7]	@ zero_extendqisi2
	cmp	r3, r6
	bhi	.L215
	ldrb	r3, [r7, #1]	@ zero_extendqisi2
	cmp	r3, r6
	bcc	.L215
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #115
	beq	.L218
	ldr	r1, .L221+12
	ldr	r2, .L221+16
	cmp	r3, #109
	it	eq
	moveq	r1, r2
.L216:
	mov	r0, r4
	bl	furi_string_set_str
	adds	r1, r5, #1
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_string_cat_str
.L218:
	ldr	r1, .L221+20
	b	.L216
.L215:
	mov	r0, r5
	bl	strlen
	add	r8, r8, #1
	adds	r0, r0, #1
	cmp	r8, #34
	add	r5, r5, r0
	add	r7, r7, #2
	bne	.L217
	mov	r3, r9
	mov	r2, r6
	mov	r0, r4
	ldr	r1, .L221+24
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_string_printf
.L212:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L222:
	.align	2
.L221:
	.word	.LC33
	.word	felica_ic_types
	.word	felica_ic_names
	.word	.LC30
	.word	.LC32
	.word	.LC31
	.word	.LC34
	.size	felica_get_ic_name, .-felica_get_ic_name
	.section	.rodata.felica_service_get_attribute_string.str1.1,"aMS",%progbits,1
.LC35:
	.ascii	"| Public  \000"
.LC36:
	.ascii	"| Private \000"
.LC37:
	.ascii	"| Random |\000"
.LC38:
	.ascii	"| Cyclic |\000"
.LC39:
	.ascii	" Read Only  |\000"
.LC40:
	.ascii	" Read/Write |\000"
.LC41:
	.ascii	"| Purse  |\000"
.LC42:
	.ascii	" Direct     |\000"
.LC43:
	.ascii	" Cashback   |\000"
.LC44:
	.ascii	" Decrement  |\000"
	.section	.text.felica_service_get_attribute_string,"ax",%progbits
	.align	1
	.global	felica_service_get_attribute_string
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_service_get_attribute_string, %function
felica_service_get_attribute_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L224
.L237:
	mov	ip, #2
	.syntax unified
	sukima1465:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L224:
	cmp	r1, #0
	beq	.L237
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	ldr	r1, .L238
	tst	r3, #1
	ldr	r3, .L238+4
	mov	r0, r4
	it	ne
	movne	r1, r3
	bl	furi_string_cat_str
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	lsls	r2, r3, #27
	bpl	.L227
	ldr	r1, .L238+8
	mov	r0, r4
	bl	furi_string_cat_str
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	ubfx	r3, r3, #1, #2
	cmp	r3, #2
	beq	.L228
	cmp	r3, #3
	beq	.L229
	cmp	r3, #1
	ite	ne
	ldrne	r1, .L238+12
	ldreq	r1, .L238+16
.L236:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_string_cat_str
.L228:
	ldr	r1, .L238+20
	b	.L236
.L229:
	ldr	r1, .L238+24
	b	.L236
.L227:
	tst	r3, #8
	ldr	r3, .L238+28
	ldr	r1, .L238+32
	mov	r0, r4
	it	ne
	movne	r1, r3
	bl	furi_string_cat_str
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	ldr	r1, .L238+36
	tst	r3, #2
	ldr	r3, .L238+24
	it	ne
	movne	r1, r3
	b	.L236
.L239:
	.align	2
.L238:
	.word	.LC36
	.word	.LC35
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC39
	.word	.LC37
	.word	.LC38
	.word	.LC40
	.size	felica_service_get_attribute_string, .-felica_service_get_attribute_string
	.section	.rodata.felica_save.str1.1,"aMS",%progbits,1
.LC45:
	.ascii	"FeliCa specific data\000"
.LC46:
	.ascii	"IC Type\000"
.LC47:
	.ascii	"Felica Lite specific data\000"
.LC48:
	.ascii	"Felica Standard specific data\000"
.LC49:
	.ascii	"\012\012System %02X\000"
.LC50:
	.ascii	"%04X\000"
.LC51:
	.ascii	"| Code %04X | Services #%03X-#%03X |\000"
.LC52:
	.ascii	"| Code %04X | Attrib. %02X \000"
.LC53:
	.ascii	"\012::: ... are public services\012||| ... are priv"
	.ascii	"ate services\000"
.LC54:
	.ascii	"+\000"
.LC55:
	.ascii	"Directory Tree\000"
.LC56:
	.ascii	"| Service code %04X | Block index %02X | Data: \000"
.LC57:
	.ascii	"%02X \000"
	.section	.text.felica_save,"ax",%progbits
	.align	1
	.global	felica_save
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_save, %function
felica_save:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	sub	sp, sp, #44
	mov	r7, r0
	cbnz	r0, .L241
	mov	ip, #2
	.syntax unified
	sukima1570:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L241:
	bl	furi_string_alloc
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r1, .L311
	mov	r6, r0
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cbnz	r0, .L242
.L244:
	movs	r3, #0
	str	r3, [sp, #16]
.L243:
	ldrb	r8, [r7, #528]	@ zero_extendqisi2
	cmp	r8, #1
	beq	.L246
	cmp	r8, #2
	bne	.L252
	ldr	r1, .L311+4
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cbz	r0, .L252
	ldrb	r3, [r7, #16]	@ zero_extendqisi2
	str	r3, [sp, #32]
	ldrb	r3, [r7, #17]	@ zero_extendqisi2
	str	r3, [sp, #36]
	ldr	r1, .L311+8
	movs	r3, #1
	add	r2, sp, #32
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L252
	ldr	r1, .L311+12
	movs	r3, #1
	add	r2, sp, #36
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	bne	.L271
.L252:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	ldr	r0, [sp, #16]
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L242:
	ldr	r2, .L311+16
	ldr	r1, .L311+20
	movs	r3, #1
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L244
	ldr	r1, .L311+24
	movs	r3, #8
	mov	r2, r7
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L244
	movs	r3, #8
	ldr	r1, .L311+28
	adds	r2, r7, r3
	mov	r0, r4
	bl	flipper_format_write_hex
	str	r0, [sp, #16]
	cmp	r0, #0
	beq	.L244
	mov	r1, r5
	mov	r0, r7
	bl	felica_get_ic_name
	ldr	r2, .L311+32
	ldr	r1, .L311+36
	mov	r0, r5
	bl	furi_string_replace_all_str
	ldr	r1, .L311+40
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_write_string
	cmp	r0, #0
	beq	.L243
	mov	r0, r4
	bl	flipper_format_write_empty_line
	b	.L243
.L251:
	mov	r2, fp
	mov	r1, r10
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mla	r2, fp, r9, r9
	mov	r1, r0
	movs	r3, #18
	add	r2, r2, r7
	mov	r0, r4
	bl	flipper_format_write_hex
	add	r8, r8, #1
	cbnz	r0, .L249
.L250:
	str	r0, [sp, #16]
	b	.L252
.L271:
	ldr	r10, .L311+52
	mov	r8, #0
	mov	r9, #18
.L249:
	ldr	r3, [sp, #32]
	uxtb	fp, r8
	cmp	r3, fp
	bhi	.L251
	ldr	r0, [sp, #16]
	b	.L250
.L246:
	ldr	r1, .L311+44
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L252
	ldr	r0, [r7, #524]
	bl	simple_array_get_count
	ldr	r1, .L311+48
	str	r0, [sp, #28]
	mov	r3, r8
	add	r2, sp, #28
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L252
	movs	r3, #0
	b	.L310
.L312:
	.align	2
.L311:
	.word	.LC45
	.word	.LC47
	.word	.LC13
	.word	.LC14
	.word	felica_data_format_version
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC29
	.word	.LC5
	.word	.LC46
	.word	.LC48
	.word	.LC16
	.word	.LC15
.L270:
	ldr	r1, [sp, #12]
	ldr	r0, [r7, #524]
	bl	simple_array_get
	mov	r8, r0
	ldrb	r2, [sp, #12]	@ zero_extendqisi2
	ldr	r1, .L313
	mov	r0, r6
	bl	furi_string_printf
	ldrh	r2, [r8, #2]
	ldr	r1, .L313+4
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	bl	flipper_format_write_string
	cmp	r0, #0
	beq	.L252
	mov	r0, r4
	bl	flipper_format_write_empty_line
	cmp	r0, #0
	beq	.L252
	ldr	r0, [r8, #8]
	bl	simple_array_get_count
	str	r0, [sp, #32]
	ldr	r0, [r8, #4]
	bl	simple_array_get_count
	ldr	r1, .L313+8
	str	r0, [sp, #36]
	movs	r3, #1
	add	r2, sp, #32
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L266
	ldr	fp, .L313+60
	mov	r9, #0
.L255:
	ldr	r3, [sp, #32]
	uxth	r2, r9
	cmp	r3, r2
	bls	.L259
	mov	r1, r2
	ldr	r0, [r8, #8]
	str	r2, [sp, #20]
	bl	simple_array_get
	mov	r10, r0
	ldr	r2, [sp, #20]
	mov	r1, fp
	mov	r0, r6
	bl	furi_string_printf
	ldrh	r1, [r10, #2]
	ldrh	r3, [r10, #4]
	ldrh	r2, [r10]
	str	r3, [sp]
	mov	r0, r5
	mov	r3, r1
	ldr	r1, .L313+12
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	bl	flipper_format_write_string
	add	r9, r9, #1
	cmp	r0, #0
	bne	.L255
.L259:
	mov	r0, r4
	bl	flipper_format_write_empty_line
	cmp	r0, #0
	beq	.L266
	ldr	r1, .L313+16
	movs	r3, #1
	add	r2, sp, #36
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L266
	ldr	fp, .L313+64
	mov	r10, #0
.L260:
	ldr	r3, [sp, #36]
	uxth	r2, r10
	cmp	r3, r2
	bls	.L263
	mov	r1, r2
	ldr	r0, [r8, #4]
	str	r2, [sp, #20]
	bl	simple_array_get
	mov	r9, r0
	ldr	r2, [sp, #20]
	ldr	r1, .L313+20
	mov	r0, r6
	bl	furi_string_printf
	ldrb	r3, [r9, #2]	@ zero_extendqisi2
	ldrh	r2, [r9]
	mov	r1, fp
	mov	r0, r5
	bl	furi_string_printf
	mov	r1, r5
	mov	r0, r9
	bl	felica_service_get_attribute_string
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	bl	flipper_format_write_string
	add	r10, r10, #1
	cmp	r0, #0
	bne	.L260
.L263:
	mov	r0, r4
	bl	flipper_format_write_empty_line
	cbz	r0, .L266
	ldr	r1, .L313+24
	mov	r0, r5
	bl	furi_string_printf
	mov	r1, r5
	mov	r0, r8
	bl	felica_write_directory_tree
	ldr	r2, .L313+28
	ldr	r1, .L313+32
	mov	r0, r5
	bl	furi_string_replace_all_str
	ldr	r1, .L313+36
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_write_string
.L266:
	ldr	r0, [r8, #12]
	bl	simple_array_get_count
	ldr	r1, .L313+40
	str	r0, [sp, #36]
	movs	r3, #1
	add	r2, sp, #36
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L265
	mov	r10, #0
.L264:
	ldr	r3, [sp, #36]
	uxth	fp, r10
	cmp	r3, fp
	bls	.L265
	mov	r1, fp
	ldr	r0, [r8, #12]
	bl	simple_array_get
	mov	r9, r0
	mov	r2, fp
	ldr	r1, .L313+44
	mov	r0, r6
	bl	furi_string_printf
	ldrb	r3, [r9, #20]	@ zero_extendqisi2
	ldrh	r2, [r9, #18]
	ldr	r1, .L313+48
	mov	r0, r5
	bl	furi_string_printf
	add	fp, r9, #1
	add	r9, r9, #17
.L267:
	ldrb	r2, [fp, #1]!	@ zero_extendqisi2
	ldr	r1, .L313+52
	mov	r0, r5
	bl	furi_string_cat_printf
	cmp	fp, r9
	bne	.L267
	ldr	r1, .L313+56
	mov	r0, r5
	bl	furi_string_cat_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	bl	flipper_format_write_string
	add	r10, r10, #1
	cmp	r0, #0
	bne	.L264
.L265:
	ldr	r3, [sp, #12]
	adds	r3, r3, #1
.L310:
	str	r3, [sp, #12]
	ldr	r2, [sp, #12]
	ldr	r3, [sp, #28]
	cmp	r3, r2
	bhi	.L270
	b	.L252
.L314:
	.align	2
.L313:
	.word	.LC49
	.word	.LC50
	.word	.LC19
	.word	.LC51
	.word	.LC22
	.word	.LC23
	.word	.LC53
	.word	.LC54
	.word	.LC4
	.word	.LC55
	.word	.LC25
	.word	.LC26
	.word	.LC56
	.word	.LC57
	.word	.LC2
	.word	.LC20
	.word	.LC52
	.size	felica_save, .-felica_save
	.section	.rodata.felica_ic_names,"a"
	.type	felica_ic_names, %object
	.size	felica_ic_names, 402
felica_ic_names:
	.ascii	"s830\000s915\000s919\000mChip V1.0\000s952\000s953\000"
	.ascii	"s9X4,\012Japan Transit IC\000s954\000s960\000mChip "
	.ascii	"V2.0\000mChip V3.0\000mJapan Transit IC\000mChip V4"
	.ascii	".0\000mChip V4.1\000s962\000s104,\012Japan Transit "
	.ascii	"IC\000sA00/1\000sA00/2\000sA01/1\000sA01/2\000sA04/"
	.ascii	"1,\012Japan Transit IC\000sA08/1\000sA24/1\000sA20/"
	.ascii	"1\000sA20/2\000sA21/2\000sA24/1x1\000sA21/2x1\000sA"
	.ascii	"14\000fPlug RC-S926,\012NFC Dynamic Tag\000fLink RC"
	.ascii	"-S967,\012Plug Mode\000fLite RC-S965\000fLite-S RC-"
	.ascii	"S966\000fLink RC-S967,\012Lite-S Mode or Lite-S HT "
	.ascii	"Mode\000\000"
	.section	.rodata.felica_ic_types,"a"
	.type	felica_ic_types, %object
	.size	felica_ic_types, 68
felica_ic_types:
	.ascii	"\000\000"
	.ascii	"\001\001"
	.ascii	"\002\002"
	.ascii	"\006\007"
	.ascii	"\010\010"
	.ascii	"\011\011"
	.ascii	"\013\013"
	.ascii	"\014\014"
	.ascii	"\015\015"
	.ascii	"\020\023"
	.ascii	"\024\025"
	.ascii	"\026\026"
	.ascii	"\027\027"
	.ascii	"\030\037"
	.ascii	"  "
	.ascii	"11"
	.ascii	"22"
	.ascii	"33"
	.ascii	"44"
	.ascii	"55"
	.ascii	"66"
	.ascii	">>"
	.ascii	"CC"
	.ascii	"DD"
	.ascii	"EE"
	.ascii	"FF"
	.ascii	"GG"
	.ascii	"HH"
	.ascii	"\242\242"
	.ascii	"\340\340"
	.ascii	"\341\341"
	.ascii	"\360\360"
	.ascii	"\361\361"
	.ascii	"\362\362"
	.global	nfc_device_felica
	.section	.rodata.nfc_device_felica,"a"
	.align	2
	.type	nfc_device_felica, %object
	.size	nfc_device_felica, 52
nfc_device_felica:
	.word	.LC0
	.word	felica_alloc
	.word	felica_free
	.word	felica_reset
	.word	felica_copy
	.word	felica_verify
	.word	felica_load
	.word	felica_save
	.word	felica_is_equal
	.word	felica_get_device_name
	.word	felica_get_uid
	.word	felica_set_uid
	.word	felica_get_base_data
	.section	.rodata.felica_data_format_version,"a"
	.align	2
	.type	felica_data_format_version, %object
	.size	felica_data_format_version, 4
felica_data_format_version:
	.word	2
@ The same code is also used as:
	.global	iso14443_3b_verify
	.thumb_set	iso14443_3b_verify, felica_verify
	.global	iso14443_4a_verify
	.thumb_set	iso14443_4a_verify, felica_verify
	.global	iso14443_4b_verify
	.thumb_set	iso14443_4b_verify, felica_verify
	.global	ntag4xx_verify
	.thumb_set	ntag4xx_verify, felica_verify
	.global	slix_verify
	.thumb_set	slix_verify, felica_verify
	.global	type_4_tag_verify
	.thumb_set	type_4_tag_verify, felica_verify
	.global	iso15693_3_get_base_data
	.thumb_set	iso15693_3_get_base_data, felica_get_base_data
