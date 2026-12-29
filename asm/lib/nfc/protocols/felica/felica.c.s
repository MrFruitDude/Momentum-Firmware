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
	cbnz	r0, .L12
.L17:
	mov	ip, #2
	.syntax unified
	sukima75:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	cmp	r1, #0
	beq	.L17
	movs	r2, #8
	bl	memcmp
	mov	r7, r0
	cbnz	r0, .L15
	movs	r2, #8
	adds	r1, r6, r2
	adds	r0, r5, r2
	bl	memcmp
	mov	r4, r0
	cbnz	r0, .L16
	ldrh	r2, [r5, #16]
	ldrh	r3, [r6, #16]
	cmp	r2, r3
	bne	.L14
	mov	r2, #504
	add	r1, r6, #18
	add	r0, r5, #18
	bl	memcmp
	cbnz	r0, .L14
	ldr	r1, [r6, #524]
	ldr	r0, [r5, #524]
	bl	simple_array_is_equal
	mov	r4, r0
.L14:
	and	r0, r4, #1
	pop	{r3, r4, r5, r6, r7, pc}
.L15:
	movs	r4, #0
	b	.L14
.L16:
	mov	r4, r7
	b	.L14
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
	sukima144:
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
	cbnz	r0, .L20
	bl	felica_get_uid.part.0
.L20:
	cbz	r1, .L21
	movs	r3, #8
	str	r3, [r1]
.L21:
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
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima184:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldr	r0, .L28
	bl	simple_array_alloc
	str	r0, [r4, #524]
	cbnz	r0, .L25
	bl	felica_alloc.part.0
.L25:
	mov	r0, r4
	pop	{r4, pc}
.L29:
	.align	2
.L28:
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
	cbnz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima221:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	ldr	r0, [r0, #524]
	cbnz	r0, .L32
	bl	felica_free.part.0
.L32:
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
	cbnz	r0, .L34
	bl	felica_reset.part.0
.L34:
	ldr	r0, [r0, #524]
	cbz	r0, .L35
	bl	simple_array_reset
.L35:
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
	cbnz	r0, .L40
.L42:
	mov	ip, #2
	.syntax unified
	sukima289:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	cmp	r1, #0
	beq	.L42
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
	cbnz	r0, .L44
	bl	felica_set_uid.part.0
.L44:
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
.L48:
	strd	r5, r7, [sp]
	mov	r3, r8
	movs	r2, #8
	movs	r1, #1
	mov	r0, r10
	bl	mbedtls_des3_crypt_cbc
	cbnz	r0, .L46
	ldm	r7, {r0, r1}
	stm	r8, {r0, r1}
	adds	r0, r6, r4
	mov	r1, r5
	bl	felica_reverse_copy_block
	adds	r4, r4, #8
	ldr	r3, [sp, #68]
	uxtb	r4, r4
	cmp	r3, r4
	bcs	.L48
	ldr	r1, [sp, #72]
	mov	r0, r7
	bl	felica_reverse_copy_block
.L46:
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
	cbnz	r4, .L52
.L57:
	mov	ip, #2
	.syntax unified
	sukima421:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	cmp	r1, #0
	beq	.L57
	cmp	r2, #0
	beq	.L57
	cmp	r3, #0
	beq	.L57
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
	cbnz	r0, .L59
.L68:
	mov	ip, #2
	.syntax unified
	sukima484:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	cmp	r1, #0
	beq	.L68
	cmp	r2, #0
	beq	.L68
	cmp	r3, #0
	beq	.L68
	cmp	r7, #0
	beq	.L68
	cmp	ip, #0
	beq	.L68
	mov	r5, #-1
	strd	r5, r5, [sp, #16]
	movs	r6, #0
	mov	r8, r6
.L65:
	uxtb	lr, r6
	lsl	r5, lr, #1
	cmp	r4, lr
	uxtb	r5, r5
	bhi	.L66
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
.L66:
	adds	r5, r5, #24
	add	r5, sp, r5
	ldrb	lr, [r3, r6]	@ zero_extendqisi2
	strb	lr, [r5, #-8]
	strb	r8, [r5, #-7]
	adds	r6, r6, #1
	b	.L65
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
	cbnz	r0, .L70
.L76:
	mov	ip, #2
	.syntax unified
	sukima555:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	cmp	r1, #0
	beq	.L76
	cmp	r2, #0
	beq	.L76
	cmp	r3, #0
	beq	.L76
	cmp	r5, #0
	beq	.L76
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
	cbnz	r0, .L78
.L85:
	mov	ip, #2
	.syntax unified
	sukima612:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	cmp	r4, #0
	beq	.L85
	cmp	r2, #0
	beq	.L85
	cmp	r3, #0
	beq	.L85
	cmp	r6, #0
	beq	.L85
	cmp	r7, #0
	beq	.L85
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
	cbnz	r0, .L87
.L108:
	mov	ip, #2
	.syntax unified
	sukima688:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	cmp	r1, #0
	beq	.L108
	ldr	r1, .L109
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
.L89:
	ldr	r3, [sp, #4]
	cmp	r6, r3
	bne	.L99
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L92:
	ldr	r1, .L109+4
	str	r3, [sp, #8]
	mov	r0, r4
	bl	furi_string_cat_printf
	ldr	r3, [sp, #8]
	adds	r3, r3, #1
.L90:
	cmp	r10, r3
	bgt	.L92
	ldr	r3, .L109+8
	ldr	r1, .L109+12
	mov	r0, r4
	cmp	r5, #0
	it	eq
	moveq	r1, r3
	bl	furi_string_cat_printf
	ldrh	r2, [r8]
	ldr	r1, .L109+16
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
.L99:
	ldr	r3, [sp]
	cmp	r9, r3
	add	r10, r5, #-1
	bcs	.L95
	ldr	r0, [r7, #8]
	mov	r1, r9
	bl	simple_array_get
	ldrh	r3, [r0, #2]
	cmp	r3, r6
	mov	r8, r0
	beq	.L100
.L95:
	mov	r1, r6
	ldr	r0, [r7, #4]
	bl	simple_array_get
	ldrb	fp, [r0, #2]	@ zero_extendqisi2
	ldr	r3, .L109+4
	ldr	r1, .L109+20
	ands	fp, fp, #1
	it	eq
	moveq	r1, r3
	mov	r8, r0
	movs	r3, #0
.L91:
	uxtb	r2, r3
	cmp	r2, r10
	add	r3, r3, #1
	blt	.L96
	ldr	r3, .L109+12
	ldr	r1, .L109+24
	mov	r0, r4
	cmp	fp, #0
	it	eq
	moveq	r1, r3
	bl	furi_string_cat_printf
	ldrh	r2, [r8]
	ldr	r1, .L109+28
	mov	r0, r4
	bl	furi_string_cat_printf
	cbz	r5, .L98
	add	r3, sp, #32
	add	r3, r3, r10, lsl #1
	ldrh	r3, [r3, #-16]
	cmp	r3, r6
	it	ls
	uxtbls	r5, r10
.L98:
	adds	r6, r6, #1
	b	.L89
.L100:
	movs	r3, #0
	mov	fp, r5
	b	.L90
.L96:
	mov	r0, r4
	strd	r1, r3, [sp, #8]
	bl	furi_string_cat_printf
	ldrd	r1, r3, [sp, #8]
	b	.L91
.L110:
	.align	2
.L109:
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
	bhi	.L112
.L116:
	movs	r3, #1
.L119:
	strb	r3, [r0, #528]
	b	.L111
.L112:
	cmp	r3, #242
	bhi	.L114
	cmp	r3, #239
	bhi	.L115
	cmp	r3, #162
	beq	.L116
.L120:
	movs	r3, #0
	b	.L119
.L114:
	cmp	r3, #255
	bne	.L120
	cmp	r2, #255
	beq	.L120
.L111:
	bx	lr
.L115:
	movs	r3, #2
	b	.L119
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
.LC30:
	.ascii	"%02X \000"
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
	mov	r6, r1
	sub	sp, sp, #36
	mov	r8, r2
	mov	r7, r0
	cbnz	r0, .L122
	mov	ip, #2
	.syntax unified
	sukima909:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L122:
	bl	furi_string_alloc
	mov	r5, r0
	bl	furi_string_alloc
	cmp	r8, #3
	mov	r4, r0
	bls	.L123
	movs	r3, #0
	str	r3, [sp, #28]
	ldr	r1, .L211
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L123
	ldr	r1, .L211+4
	movs	r3, #8
	mov	r2, r7
	mov	r0, r6
	bl	flipper_format_read_hex
	cbz	r0, .L123
	movs	r3, #8
	ldr	r1, .L211+8
	adds	r2, r7, r3
	mov	r0, r6
	bl	flipper_format_read_hex
	str	r0, [sp, #12]
	cbz	r0, .L123
	mov	r0, r7
	bl	felica_get_workflow_type
	ldr	r3, [sp, #28]
	cmp	r3, #1
	itt	eq
	moveq	r3, #2
	strbeq	r3, [r7, #528]
	ldrb	r3, [r7, #528]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L125
	cmp	r3, #2
	beq	.L126
.L127:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	b	.L128
.L123:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	movs	r3, #0
	str	r3, [sp, #12]
.L128:
	ldr	r0, [sp, #12]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L126:
	mov	r8, #0
	ldr	r1, .L211+12
	movs	r3, #1
	add	r2, sp, #24
	mov	r0, r6
	strd	r8, r8, [sp, #24]
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L127
	ldr	r1, .L211+16
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r6
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L127
	ldr	r3, [sp, #24]
	strb	r3, [r7, #16]
	ldr	r10, .L211+52
	ldr	r3, [sp, #28]
	strb	r3, [r7, #17]
	mov	r9, #18
.L130:
	ldrb	r3, [r7, #16]	@ zero_extendqisi2
	uxtb	fp, r8
	cmp	r3, fp
	bls	.L127
	mov	r2, fp
	mov	r1, r10
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	mla	r2, fp, r9, r9
	mov	r1, r0
	movs	r3, #18
	add	r2, r2, r7
	mov	r0, r6
	bl	flipper_format_read_hex
	add	r8, r8, #1
	cmp	r0, #0
	bne	.L130
	b	.L127
.L125:
	mov	r8, #0
	ldr	r1, .L211+20
	str	r8, [sp, #24]
	add	r2, sp, #24
	mov	r0, r6
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L127
	ldr	r1, [sp, #24]
	cmp	r1, #0
	beq	.L127
	ldr	r0, [r7, #524]
	bl	simple_array_init
	str	r8, [sp, #8]
.L134:
	ldrb	r10, [sp, #8]	@ zero_extendqisi2
	ldr	r3, [sp, #24]
	cmp	r3, r10
	bls	.L127
	mov	r1, r10
	ldr	r0, [r7, #524]
	bl	simple_array_get
	mov	r9, #0
	mov	r8, r0
	mov	r0, r5
	strh	r9, [sp, #22]	@ movhi
	bl	furi_string_reset
	mov	r0, r4
	bl	furi_string_reset
	ldr	r1, .L211+24
	mov	r2, r10
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L127
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L211+28
	add	r2, sp, #22
	bl	sscanf
	cmp	r0, #0
	beq	.L127
	ldrh	r3, [sp, #22]
	strh	r3, [r8, #2]	@ movhi
	strb	r10, [r8]
	ldr	r1, .L211+32
	str	r9, [sp, #28]
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L136
	ldr	r1, [sp, #28]
	cbz	r1, .L136
	ldr	r0, [r8, #8]
	ldr	fp, .L211+56
	bl	simple_array_init
	mov	r0, r5
	bl	furi_string_reset
	mov	r0, r4
	bl	furi_string_reset
.L137:
	ldr	r2, [sp, #28]
	uxth	r10, r9
	cmp	r2, r10
	bls	.L136
	ldr	r1, .L211+36
	mov	r2, r10
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_read_string
	cbz	r0, .L136
	mov	r1, r10
	ldr	r0, [r8, #8]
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
	beq	.L137
.L136:
	mov	r9, #0
	ldr	r1, .L211+40
	str	r9, [sp, #28]
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L139
	ldr	r1, [sp, #28]
	cbz	r1, .L139
	ldr	r0, [r8, #4]
	ldr	fp, .L211+60
	bl	simple_array_init
	mov	r0, r5
	bl	furi_string_reset
	mov	r0, r4
	bl	furi_string_reset
.L140:
	ldr	r2, [sp, #28]
	uxth	r10, r9
	cmp	r2, r10
	bhi	.L141
.L139:
	mov	r0, r4
	bl	furi_string_reset
	mov	r0, r5
	bl	furi_string_reset
	mov	r10, #0
	ldr	r1, .L211+44
	str	r10, [sp, #28]
	movs	r3, #1
	add	r2, sp, #28
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L142
	ldr	r1, [sp, #28]
	cbz	r1, .L142
	ldr	r0, [r8, #12]
	bl	simple_array_init
.L143:
	ldr	r3, [sp, #28]
	uxth	r9, r10
	cmp	r3, r9
	bhi	.L145
.L142:
	ldr	r3, [sp, #8]
	adds	r3, r3, #1
	str	r3, [sp, #8]
	b	.L134
.L141:
	ldr	r1, .L211+48
	mov	r2, r10
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L139
	mov	r1, r10
	ldr	r0, [r8, #4]
	bl	simple_array_get
	mov	r10, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r2, r10
	mov	r1, fp
	bl	sscanf
	add	r9, r9, #1
	cmp	r0, #0
	beq	.L139
	ldrh	r3, [r10]
	and	r3, r3, #63
	strb	r3, [r10, #2]
	b	.L140
.L212:
	.align	2
.L211:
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
	.word	.LC23
	.word	.LC15
	.word	.LC21
	.word	.LC24
.L145:
	ldr	r1, .L213
	mov	r2, r9
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L142
	mov	r1, r9
	ldr	r0, [r8, #12]
	bl	simple_array_get
	mov	r9, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L213+4
	add	r3, r9, #20
	add	r2, r9, #18
	bl	sscanf
	cmp	r0, #2
	bne	.L142
	ldr	r1, .L213+8
	movs	r2, #0
	mov	r0, r4
	bl	furi_string_search_str
	adds	r3, r0, #1
	beq	.L142
	adds	r1, r0, #6
	movs	r2, #48
	mov	r0, r4
	bl	furi_string_mid
	ldr	r1, .L213+12
	ldr	r2, .L213+16
	mov	r0, r4
	bl	furi_string_replace_all_str
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r1, r9, #2
	bl	hex_chars_to_uint8
	cmp	r0, #0
	beq	.L142
	mov	r0, r4
	bl	furi_string_reset
	ldr	r1, .L213+20
	add	fp, r9, #1
	add	r9, r9, #17
.L144:
	ldrb	r2, [fp, #1]!	@ zero_extendqisi2
	mov	r0, r4
	bl	furi_string_cat_printf
	cmp	fp, r9
	ldr	r1, .L213+20
	bne	.L144
	add	r10, r10, #1
	b	.L143
.L214:
	.align	2
.L213:
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC3
	.word	.LC30
	.size	felica_load, .-felica_load
	.section	.rodata.felica_get_ic_name.str1.1,"aMS",%progbits,1
.LC31:
	.ascii	"FeliCa Standard RC-S830\000"
.LC32:
	.ascii	"FeliCa Standard RC-S915\000"
.LC33:
	.ascii	"FeliCa Standard RC-S919\000"
.LC34:
	.ascii	"FeliCa Mobile IC,\012Chip V1.0\000"
.LC35:
	.ascii	"FeliCa Standard RC-S952\000"
.LC36:
	.ascii	"FeliCa Standard RC-S953\000"
.LC37:
	.ascii	"FeliCa Standard RC-S9X4,\012Japan Transit IC\000"
.LC38:
	.ascii	"FeliCa Standard RC-S954\000"
.LC39:
	.ascii	"FeliCa Standard RC-S960\000"
.LC40:
	.ascii	"FeliCa Mobile IC,\012Chip V2.0\000"
.LC41:
	.ascii	"FeliCa Mobile IC,\012Chip V3.0\000"
.LC42:
	.ascii	"FeliCa Mobile IC,\012Japan Transit IC\000"
.LC43:
	.ascii	"FeliCa Mobile IC,\012Chip V4.0\000"
.LC44:
	.ascii	"FeliCa Mobile IC,\012Chip V4.1\000"
.LC45:
	.ascii	"FeliCa Standard RC-S962\000"
.LC46:
	.ascii	"FeliCa Standard RC-S104,\012Japan Transit IC\000"
.LC47:
	.ascii	"FeliCa Standard RC-SA00/1\000"
.LC48:
	.ascii	"FeliCa Standard RC-SA00/2\000"
.LC49:
	.ascii	"FeliCa Standard RC-SA01/1\000"
.LC50:
	.ascii	"FeliCa Standard RC-SA01/2\000"
.LC51:
	.ascii	"FeliCa Standard RC-SA04/1,\012Japan Transit IC\000"
.LC52:
	.ascii	"FeliCa Standard RC-SA08/1\000"
.LC53:
	.ascii	"FeliCa Standard RC-SA24/1\000"
.LC54:
	.ascii	"FeliCa Standard RC-SA20/1\000"
.LC55:
	.ascii	"FeliCa Standard RC-SA20/2\000"
.LC56:
	.ascii	"FeliCa Standard RC-SA21/2\000"
.LC57:
	.ascii	"FeliCa Standard RC-SA24/1x1\000"
.LC58:
	.ascii	"FeliCa Standard RC-SA21/2x1\000"
.LC59:
	.ascii	"FeliCa Standard RC-SA14\000"
.LC60:
	.ascii	"FeliCa Plug RC-S926,\012NFC Dynamic Tag\000"
.LC61:
	.ascii	"FeliCa Link RC-S967,\012Plug Mode\000"
.LC62:
	.ascii	"FeliCa Lite RC-S965\000"
.LC63:
	.ascii	"FeliCa Lite-S RC-S966\000"
.LC64:
	.ascii	"FeliCa Link RC-S967,\012Lite-S Mode or Lite-S HT Mo"
	.ascii	"de\000"
.LC65:
	.ascii	"FeliCa Link RC-S967,\012NFC-DEP Mode\000"
.LC66:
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
	@ link register save eliminated.
	mov	r2, r0
	mov	r0, r1
	ldrb	r3, [r2, #8]	@ zero_extendqisi2
	ldrb	r2, [r2, #9]	@ zero_extendqisi2
	cmp	r2, #72
	bhi	.L216
	cmp	r2, #72
	bhi	.L217
	tbb	[pc, r2]
.L219:
	.byte	(.L246-.L219)/2
	.byte	(.L245-.L219)/2
	.byte	(.L244-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L243-.L219)/2
	.byte	(.L243-.L219)/2
	.byte	(.L242-.L219)/2
	.byte	(.L241-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L240-.L219)/2
	.byte	(.L239-.L219)/2
	.byte	(.L238-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L237-.L219)/2
	.byte	(.L237-.L219)/2
	.byte	(.L237-.L219)/2
	.byte	(.L237-.L219)/2
	.byte	(.L236-.L219)/2
	.byte	(.L236-.L219)/2
	.byte	(.L235-.L219)/2
	.byte	(.L234-.L219)/2
	.byte	(.L233-.L219)/2
	.byte	(.L233-.L219)/2
	.byte	(.L233-.L219)/2
	.byte	(.L233-.L219)/2
	.byte	(.L233-.L219)/2
	.byte	(.L233-.L219)/2
	.byte	(.L233-.L219)/2
	.byte	(.L233-.L219)/2
	.byte	(.L232-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L231-.L219)/2
	.byte	(.L230-.L219)/2
	.byte	(.L229-.L219)/2
	.byte	(.L228-.L219)/2
	.byte	(.L227-.L219)/2
	.byte	(.L226-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L225-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L217-.L219)/2
	.byte	(.L224-.L219)/2
	.byte	(.L223-.L219)/2
	.byte	(.L222-.L219)/2
	.byte	(.L221-.L219)/2
	.byte	(.L220-.L219)/2
	.byte	(.L218-.L219)/2
	.p2align 1
.L216:
	cmp	r2, #240
	beq	.L247
	bhi	.L248
	cmp	r2, #224
	beq	.L249
	cmp	r2, #225
	beq	.L250
	cmp	r2, #162
	beq	.L251
.L217:
	ldr	r1, .L258
	b	furi_string_printf
.L248:
	cmp	r2, #242
	beq	.L252
	cmp	r2, #255
	beq	.L253
	cmp	r2, #241
	bne	.L217
	ldr	r1, .L258+4
	b	.L257
.L246:
	ldr	r1, .L258+8
.L257:
	b	furi_string_set_str
.L245:
	ldr	r1, .L258+12
	b	.L257
.L244:
	ldr	r1, .L258+16
	b	.L257
.L243:
	ldr	r1, .L258+20
	b	.L257
.L242:
	ldr	r1, .L258+24
	b	.L257
.L241:
	ldr	r1, .L258+28
	b	.L257
.L240:
	ldr	r1, .L258+32
	b	.L257
.L239:
	ldr	r1, .L258+36
	b	.L257
.L238:
	ldr	r1, .L258+40
	b	.L257
.L237:
	ldr	r1, .L258+44
	b	.L257
.L236:
	ldr	r1, .L258+48
	b	.L257
.L235:
	ldr	r1, .L258+52
	b	.L257
.L234:
	ldr	r1, .L258+56
	b	.L257
.L233:
	ldr	r1, .L258+60
	b	.L257
.L232:
	ldr	r1, .L258+64
	b	.L257
.L231:
	ldr	r1, .L258+68
	b	.L257
.L230:
	ldr	r1, .L258+72
	b	.L257
.L229:
	ldr	r1, .L258+76
	b	.L257
.L228:
	ldr	r1, .L258+80
	b	.L257
.L227:
	ldr	r1, .L258+84
	b	.L257
.L226:
	ldr	r1, .L258+88
	b	.L257
.L225:
	ldr	r1, .L258+92
	b	.L257
.L224:
	ldr	r1, .L258+96
	b	.L257
.L223:
	ldr	r1, .L258+100
	b	.L257
.L222:
	ldr	r1, .L258+104
	b	.L257
.L221:
	ldr	r1, .L258+108
	b	.L257
.L220:
	ldr	r1, .L258+112
	b	.L257
.L218:
	ldr	r1, .L258+116
	b	.L257
.L251:
	ldr	r1, .L258+120
	b	.L257
.L249:
	ldr	r1, .L258+124
	b	.L257
.L250:
	ldr	r1, .L258+128
	b	.L257
.L247:
	ldr	r1, .L258+132
	b	.L257
.L252:
	ldr	r1, .L258+136
	b	.L257
.L253:
	cmp	r3, #255
	bne	.L215
	ldr	r1, .L258+140
	b	.L257
.L215:
	bx	lr
.L259:
	.align	2
.L258:
	.word	.LC66
	.word	.LC63
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	.LC55
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	.LC59
	.word	.LC60
	.word	.LC61
	.word	.LC62
	.word	.LC64
	.word	.LC65
	.size	felica_get_ic_name, .-felica_get_ic_name
	.section	.rodata.felica_service_get_attribute_string.str1.1,"aMS",%progbits,1
.LC67:
	.ascii	"| Public  \000"
.LC68:
	.ascii	"| Private \000"
.LC69:
	.ascii	"| Random |\000"
.LC70:
	.ascii	"| Cyclic |\000"
.LC71:
	.ascii	" Read Only  |\000"
.LC72:
	.ascii	" Read/Write |\000"
.LC73:
	.ascii	"| Purse  |\000"
.LC74:
	.ascii	" Direct     |\000"
.LC75:
	.ascii	" Cashback   |\000"
.LC76:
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
	cbnz	r0, .L261
.L274:
	mov	ip, #2
	.syntax unified
	sukima1676:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L261:
	cmp	r1, #0
	beq	.L274
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	ldr	r1, .L275
	tst	r3, #1
	ldr	r3, .L275+4
	mov	r0, r4
	it	ne
	movne	r1, r3
	bl	furi_string_cat_str
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	lsls	r2, r3, #27
	bpl	.L264
	ldr	r1, .L275+8
	mov	r0, r4
	bl	furi_string_cat_str
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	ubfx	r3, r3, #1, #2
	cmp	r3, #2
	beq	.L265
	cmp	r3, #3
	beq	.L266
	cmp	r3, #1
	ite	ne
	ldrne	r1, .L275+12
	ldreq	r1, .L275+16
.L273:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_string_cat_str
.L265:
	ldr	r1, .L275+20
	b	.L273
.L266:
	ldr	r1, .L275+24
	b	.L273
.L264:
	tst	r3, #8
	ldr	r3, .L275+28
	ldr	r1, .L275+32
	mov	r0, r4
	it	ne
	movne	r1, r3
	bl	furi_string_cat_str
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	ldr	r1, .L275+36
	tst	r3, #2
	ldr	r3, .L275+24
	it	ne
	movne	r1, r3
	b	.L273
.L276:
	.align	2
.L275:
	.word	.LC68
	.word	.LC67
	.word	.LC73
	.word	.LC74
	.word	.LC75
	.word	.LC76
	.word	.LC71
	.word	.LC69
	.word	.LC70
	.word	.LC72
	.size	felica_service_get_attribute_string, .-felica_service_get_attribute_string
	.section	.rodata.felica_save.str1.1,"aMS",%progbits,1
.LC77:
	.ascii	"FeliCa specific data\000"
.LC78:
	.ascii	"IC Type\000"
.LC79:
	.ascii	"Felica Lite specific data\000"
.LC80:
	.ascii	"Felica Standard specific data\000"
.LC81:
	.ascii	"\012\012System %02X\000"
.LC82:
	.ascii	"%04X\000"
.LC83:
	.ascii	"| Code %04X | Services #%03X-#%03X |\000"
.LC84:
	.ascii	"| Code %04X | Attrib. %02X \000"
.LC85:
	.ascii	"\012::: ... are public services\012||| ... are priv"
	.ascii	"ate services\000"
.LC86:
	.ascii	"+\000"
.LC87:
	.ascii	"Directory Tree\000"
.LC88:
	.ascii	"| Service code %04X | Block index %02X | Data: \000"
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
	mov	r5, r1
	sub	sp, sp, #44
	mov	r7, r0
	cbnz	r0, .L278
	mov	ip, #2
	.syntax unified
	sukima1781:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L278:
	bl	furi_string_alloc
	mov	r4, r0
	bl	furi_string_alloc
	ldr	r1, .L354
	mov	r6, r0
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	bne	.L279
.L281:
	movs	r3, #0
	str	r3, [sp, #16]
.L280:
	ldrb	r8, [r7, #528]	@ zero_extendqisi2
	cmp	r8, #1
	beq	.L283
	cmp	r8, #2
	bne	.L289
	ldr	r1, .L354+4
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L289
	ldrb	r3, [r7, #16]	@ zero_extendqisi2
	str	r3, [sp, #32]
	ldrb	r3, [r7, #17]	@ zero_extendqisi2
	str	r3, [sp, #36]
	ldr	r1, .L354+8
	movs	r3, #1
	add	r2, sp, #32
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L289
	ldr	r1, .L354+12
	movs	r3, #1
	add	r2, sp, #36
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L289
	mov	r0, r4
	bl	furi_string_reset
	mov	r0, r6
	bl	furi_string_reset
	ldr	r10, .L354+52
	mov	r8, #0
	mov	r9, #18
.L286:
	ldr	r3, [sp, #32]
	uxtb	fp, r8
	cmp	r3, fp
	bhi	.L288
	ldr	r0, [sp, #16]
	b	.L287
.L279:
	ldr	r2, .L354+16
	ldr	r1, .L354+20
	movs	r3, #1
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L281
	ldr	r1, .L354+24
	movs	r3, #8
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L281
	movs	r3, #8
	ldr	r1, .L354+28
	adds	r2, r7, r3
	mov	r0, r5
	bl	flipper_format_write_hex
	str	r0, [sp, #16]
	cmp	r0, #0
	beq	.L281
	mov	r1, r4
	mov	r0, r7
	bl	felica_get_ic_name
	ldr	r2, .L354+32
	ldr	r1, .L354+36
	mov	r0, r4
	bl	furi_string_replace_all_str
	ldr	r1, .L354+40
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_write_string
	cmp	r0, #0
	beq	.L280
	mov	r0, r5
	bl	flipper_format_write_empty_line
	b	.L280
.L288:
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
	mov	r0, r5
	bl	flipper_format_write_hex
	add	r8, r8, #1
	cmp	r0, #0
	bne	.L286
.L287:
	str	r0, [sp, #16]
.L289:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	ldr	r0, [sp, #16]
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L283:
	ldr	r1, .L354+44
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L289
	ldr	r0, [r7, #524]
	bl	simple_array_get_count
	ldr	r1, .L354+48
	str	r0, [sp, #28]
	mov	r3, r8
	add	r2, sp, #28
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L289
	movs	r3, #0
	b	.L353
.L355:
	.align	2
.L354:
	.word	.LC77
	.word	.LC79
	.word	.LC13
	.word	.LC14
	.word	felica_data_format_version
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC29
	.word	.LC5
	.word	.LC78
	.word	.LC80
	.word	.LC16
	.word	.LC15
.L308:
	ldr	r1, [sp, #12]
	ldr	r0, [r7, #524]
	bl	simple_array_get
	mov	r8, r0
	mov	r0, r4
	bl	furi_string_reset
	mov	r0, r6
	bl	furi_string_reset
	ldrb	r2, [sp, #12]	@ zero_extendqisi2
	ldr	r1, .L356
	mov	r0, r6
	bl	furi_string_printf
	ldrh	r2, [r8, #2]
	ldr	r1, .L356+4
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_write_string
	cmp	r0, #0
	beq	.L289
	mov	r0, r5
	bl	flipper_format_write_empty_line
	cmp	r0, #0
	beq	.L289
	ldr	r0, [r8, #8]
	bl	simple_array_get_count
	str	r0, [sp, #32]
	ldr	r0, [r8, #4]
	bl	simple_array_get_count
	ldr	r1, .L356+8
	str	r0, [sp, #36]
	movs	r3, #1
	add	r2, sp, #32
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L303
	mov	r0, r4
	bl	furi_string_reset
	mov	r0, r6
	bl	furi_string_reset
	ldr	fp, .L356+60
	mov	r9, #0
.L293:
	ldr	r3, [sp, #32]
	uxth	r2, r9
	cmp	r3, r2
	bls	.L296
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
	mov	r0, r4
	mov	r3, r1
	ldr	r1, .L356+12
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_write_string
	add	r9, r9, #1
	cmp	r0, #0
	bne	.L293
.L296:
	mov	r0, r5
	bl	flipper_format_write_empty_line
	cmp	r0, #0
	beq	.L303
	ldr	r1, .L356+16
	movs	r3, #1
	add	r2, sp, #36
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L303
	mov	r0, r4
	bl	furi_string_reset
	mov	r0, r6
	bl	furi_string_reset
	ldr	fp, .L356+64
	mov	r10, #0
.L297:
	ldr	r3, [sp, #36]
	uxth	r2, r10
	cmp	r3, r2
	bls	.L300
	mov	r1, r2
	ldr	r0, [r8, #4]
	str	r2, [sp, #20]
	bl	simple_array_get
	mov	r9, r0
	ldr	r2, [sp, #20]
	ldr	r1, .L356+20
	mov	r0, r6
	bl	furi_string_printf
	ldrb	r3, [r9, #2]	@ zero_extendqisi2
	ldrh	r2, [r9]
	mov	r1, fp
	mov	r0, r4
	bl	furi_string_printf
	mov	r1, r4
	mov	r0, r9
	bl	felica_service_get_attribute_string
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_write_string
	add	r10, r10, #1
	cmp	r0, #0
	bne	.L297
.L300:
	mov	r0, r5
	bl	flipper_format_write_empty_line
	cbz	r0, .L303
	mov	r0, r4
	bl	furi_string_reset
	mov	r0, r6
	bl	furi_string_reset
	ldr	r1, .L356+24
	mov	r0, r4
	bl	furi_string_printf
	mov	r1, r4
	mov	r0, r8
	bl	felica_write_directory_tree
	ldr	r2, .L356+28
	ldr	r1, .L356+32
	mov	r0, r4
	bl	furi_string_replace_all_str
	ldr	r1, .L356+36
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_write_string
.L303:
	ldr	r0, [r8, #12]
	bl	simple_array_get_count
	ldr	r1, .L356+40
	str	r0, [sp, #36]
	movs	r3, #1
	add	r2, sp, #36
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L302
	mov	r0, r4
	bl	furi_string_reset
	mov	r0, r6
	bl	furi_string_reset
	mov	r10, #0
.L304:
	ldr	r3, [sp, #36]
	uxth	fp, r10
	cmp	r3, fp
	bls	.L302
	mov	r1, fp
	ldr	r0, [r8, #12]
	bl	simple_array_get
	mov	r9, r0
	mov	r2, fp
	ldr	r1, .L356+44
	mov	r0, r6
	bl	furi_string_printf
	ldrb	r3, [r9, #20]	@ zero_extendqisi2
	ldrh	r2, [r9, #18]
	ldr	r1, .L356+48
	mov	r0, r4
	bl	furi_string_printf
	add	fp, r9, #1
	add	r9, r9, #17
.L305:
	ldrb	r2, [fp, #1]!	@ zero_extendqisi2
	ldr	r1, .L356+52
	mov	r0, r4
	bl	furi_string_cat_printf
	cmp	fp, r9
	bne	.L305
	ldr	r1, .L356+56
	mov	r0, r4
	bl	furi_string_cat_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_write_string
	add	r10, r10, #1
	cmp	r0, #0
	bne	.L304
.L302:
	ldr	r3, [sp, #12]
	adds	r3, r3, #1
.L353:
	str	r3, [sp, #12]
	ldr	r2, [sp, #12]
	ldr	r3, [sp, #28]
	cmp	r3, r2
	bhi	.L308
	b	.L289
.L357:
	.align	2
.L356:
	.word	.LC81
	.word	.LC82
	.word	.LC19
	.word	.LC83
	.word	.LC22
	.word	.LC23
	.word	.LC85
	.word	.LC86
	.word	.LC4
	.word	.LC87
	.word	.LC25
	.word	.LC26
	.word	.LC88
	.word	.LC30
	.word	.LC2
	.word	.LC20
	.word	.LC84
	.size	felica_save, .-felica_save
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
