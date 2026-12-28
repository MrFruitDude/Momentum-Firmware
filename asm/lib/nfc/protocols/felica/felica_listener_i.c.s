@ Main firmware build of lib/nfc/protocols/felica/felica_listener_i.c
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
	.file	"felica_listener_i.c"
	.text
	.section	.text.felica_block_exists,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_block_exists, %function
felica_block_exists:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r3, r0, #15
	cmp	r3, #112
	bls	.L5
	add	r3, r0, #119
	uxtb	r3, r3
	cmp	r3, #6
	bls	.L5
	add	r3, r0, #109
	uxtb	r3, r3
	cmp	r3, #12
	bls	.L5
	cmp	r0, #160
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L5:
	movs	r0, #0
	bx	lr
	.size	felica_block_exists, .-felica_block_exists
	.section	.text.felica_block_is_readonly,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_block_is_readonly, %function
felica_block_is_readonly:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #160
	bhi	.L12
	cmp	r1, #129
	bhi	.L8
	cmp	r1, #14
	bls	.L13
	sub	r3, r1, #129
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
.L8:
	adds	r1, r1, #126
	uxtb	r1, r1
	movs	r3, #1
	lsls	r3, r3, r1
	tst	r3, #53
	bne	.L11
	ldr	r0, .L14
	ands	r0, r0, r3
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
.L13:
	ldr	r3, [r0, #4]
	ldrh	r0, [r3, #434]
	asrs	r0, r0, r1
	and	r0, r0, #1
	eor	r0, r0, #1
	bx	lr
.L11:
	ldr	r3, [r0, #4]
	ldrb	r0, [r3, #436]	@ zero_extendqisi2
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
.L12:
	movs	r0, #0
	bx	lr
.L15:
	.align	2
.L14:
	.word	1073758210
	.size	felica_block_is_readonly, .-felica_block_is_readonly
	.section	.text.felica_handler_write_reg_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_write_reg_block, %function
felica_handler_write_reg_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #4]
	ldr	r1, [r2]
	ldr	r0, [r3, #272]
	cmp	r0, r1
	it	cs
	strcs	r1, [r3, #272]
	ldr	r0, [r3, #276]
	ldr	r1, [r2, #4]
	cmp	r0, r1
	it	cs
	strcs	r1, [r3, #276]
	ldr	r0, [r3, #272]
	ldr	r1, [r2]
	cmp	r0, r1
	bcc	.L16
	ldr	r0, [r3, #276]
	ldr	r1, [r2, #4]
	cmp	r0, r1
	itt	cs
	ldrdcs	r0, [r2, #8]
	strdcs	r0, [r3, #280]
.L16:
	bx	lr
	.size	felica_handler_write_reg_block, .-felica_handler_write_reg_block
	.section	.text.felica_handler_write_mc_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_write_mc_block, %function
felica_handler_write_mc_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #4]
	push	{r4, r5, r6, r7, lr}
	ldrh	r4, [r3, #434]
	ldrb	r7, [r3, #436]	@ zero_extendqisi2
	movs	r3, #0
	asrs	r4, r4, #15
	add	r0, r0, #432
	mov	ip, r3
.L29:
	cmp	r3, #1
	uxtb	r1, r3
	add	r6, r0, #1
	add	r3, r3, #1
	add	r5, r2, #1
	bhi	.L21
	cbnz	r4, .L22
.L34:
	mov	r0, r6
	mov	r2, r5
	b	.L29
.L22:
	ldrb	r1, [r0]	@ zero_extendqisi2
	ldrb	r2, [r2]	@ zero_extendqisi2
	ands	r2, r2, r1
	strb	r2, [r0]
	b	.L34
.L21:
	sub	lr, r1, #2
	cmp	lr, #3
	bls	.L24
	subs	r1, r1, #6
	cmp	r1, #6
	bhi	.L33
	cbz	r4, .L27
	ldrb	r1, [r0]	@ zero_extendqisi2
	ldrb	r2, [r2]	@ zero_extendqisi2
	orrs	r2, r2, r1
	b	.L35
.L24:
	cmp	r7, #255
	bne	.L27
	ldrb	r2, [r2]	@ zero_extendqisi2
.L35:
	strb	r2, [r0]
.L27:
	cmp	r3, #16
	mov	r0, r6
	mov	r2, r5
	bne	.L29
	pop	{r4, r5, r6, r7, pc}
.L33:
	strb	ip, [r0]
	b	.L27
	.size	felica_handler_write_mc_block, .-felica_handler_write_mc_block
	.section	.text.felica_handler_read_all_zeros,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_read_all_zeros, %function
felica_handler_read_all_zeros:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r0, r2
	movs	r2, #16
	mla	r0, r2, r0, r3
	push	{r4, lr}
	mov	r4, r3
	movs	r1, #0
	adds	r0, r0, #13
	bl	memset
	ldrb	r3, [r4]	@ zero_extendqisi2
	adds	r3, r3, #16
	strb	r3, [r4]
	pop	{r4, pc}
	.size	felica_handler_read_all_zeros, .-felica_handler_read_all_zeros
	.section	.text.felica_handler_write_id_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_write_id_block, %function
felica_handler_write_id_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, [r0, #4]
	ldr	r3, [r2, #8]	@ unaligned
	str	r3, [r1, #334]	@ unaligned
	ldr	r3, [r2, #12]	@ unaligned
	str	r3, [r1, #338]	@ unaligned
	bx	lr
	.size	felica_handler_write_id_block, .-felica_handler_write_id_block
	.section	.text.felica_listener_get_block_index,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_get_block_index, %function
felica_listener_get_block_index:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	eor	r3, r0, #128
	cmp	r3, #15
	bhi	.L39
	subs	r0, r0, #113
.L42:
	uxtb	r0, r0
	bx	lr
.L39:
	add	r3, r0, #112
	uxtb	r3, r3
	cmp	r3, #2
	bhi	.L41
	subs	r0, r0, #120
	b	.L42
.L41:
	cmp	r0, #160
	it	eq
	moveq	r0, #41
	bx	lr
	.size	felica_listener_get_block_index, .-felica_listener_get_block_index
	.section	.text.felica_handler_read_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_read_block, %function
felica_handler_read_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r3
	bl	felica_listener_get_block_index
	movs	r1, #20
	movs	r3, #18
	smlabb	r3, r3, r0, r1
	ldr	r0, [r5, #4]
	add	r2, r4, r2, lsl #4
	add	r0, r0, r3
	adds	r2, r2, #13
	add	r3, r0, #16
.L44:
	ldr	r1, [r0], #4	@ unaligned
	str	r1, [r2], #4	@ unaligned
	cmp	r0, r3
	bne	.L44
	ldrb	r3, [r4]	@ zero_extendqisi2
	adds	r3, r3, #16
	strb	r3, [r4]
	pop	{r3, r4, r5, pc}
	.size	felica_handler_read_block, .-felica_handler_read_block
	.section	.text.felica_handler_read_mac_a_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_read_mac_a_block, %function
felica_handler_read_mac_a_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	mov	r6, r3
	subs	r3, r0, #1
	cmp	r2, r3
	sub	sp, sp, #20
	mov	r7, r1
	mov	r5, r2
	bne	.L47
	cbnz	r2, .L48
.L47:
	mov	r2, r5
	mov	r3, r6
	mov	r1, r7
	mov	r0, r4
	bl	felica_handler_read_all_zeros
	adds	r5, r5, #1
	strb	r5, [r4, #454]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L48:
	ldr	r2, [r4, #4]
	ldrb	r1, [r4, #454]	@ zero_extendqisi2
	add	r3, r2, #470
	str	r3, [sp, #8]
	subs	r0, r0, r1
	add	r3, r6, r1, lsl #4
	add	ip, r1, #450
	adds	r3, r3, #13
	uxtb	r0, r0
	str	r3, [sp, #4]
	str	r0, [sp]
	add	r3, r4, ip
	add	r1, r4, #396
	add	r0, r4, #12
	add	r2, r2, #290
	bl	felica_calculate_mac_read
	mov	r3, r6
	mov	r2, r5
	mov	r1, r7
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	felica_handler_read_block
	.size	felica_handler_read_mac_a_block, .-felica_handler_read_mac_a_block
	.section	.text.felica_handler_write_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_write_block, %function
felica_handler_write_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	bl	felica_listener_get_block_index
	movs	r1, #20
	movs	r3, #18
	smlabb	r3, r3, r0, r1
	ldr	r0, [r4, #4]
	add	r0, r0, r3
	add	r3, r2, #16
.L52:
	ldr	r1, [r2], #4	@ unaligned
	str	r1, [r0], #4	@ unaligned
	cmp	r2, r3
	bne	.L52
	pop	{r4, pc}
	.size	felica_handler_write_block, .-felica_handler_write_block
	.section	.text.felica_handler_write_state_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_write_state_block, %function
felica_handler_write_state_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	felica_handler_write_block
	ldr	r3, [r4, #4]
	ldrb	r2, [r3, #488]	@ zero_extendqisi2
	subs	r3, r2, #1
	rsbs	r2, r3, #0
	adcs	r2, r2, r3
	ldrb	r3, [r4, #429]	@ zero_extendqisi2
	bfi	r3, r2, #1, #1
	bfi	r3, r2, #0, #1
	strb	r3, [r4, #429]
	pop	{r4, pc}
	.size	felica_handler_write_state_block, .-felica_handler_write_state_block
	.section	.text.felica_handler_write_rc_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_handler_write_rc_block, %function
felica_handler_write_rc_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	felica_handler_write_block
	ldr	r1, [r4, #4]
	add	r3, r4, #396
	add	r2, r1, #290
	add	r0, r4, #12
	add	r1, r1, #416
	bl	felica_calculate_session_key
	movs	r3, #1
	strb	r3, [r4, #455]
	pop	{r4, pc}
	.size	felica_handler_write_rc_block, .-felica_handler_write_rc_block
	.section	.rodata.felica_wcnt_increment.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"MC[2] reserved values are forbidden\000"
	.section	.text.felica_wcnt_increment,"ax",%progbits
	.align	1
	.global	felica_wcnt_increment
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_wcnt_increment, %function
felica_wcnt_increment:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r2, [r0, #436]	@ zero_extendqisi2
	push	{r3, lr}
	subs	r3, r2, #1
	uxtb	r3, r3
	cmp	r3, #253
	bhi	.L57
	ldr	ip, .L61+4
	.syntax unified
	sukima490:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	ldr	r3, [r0, #452]
	cmp	r2, #255
	ldr	r2, .L61
	it	eq
	mvneq	r2, #-16777216
	cmp	r3, r2
	itt	cc
	addcc	r3, r3, #1
	strcc	r3, [r0, #452]
	pop	{r3, pc}
.L62:
	.align	2
.L61:
	.word	16776704
	.word	.LC0
	.size	felica_wcnt_increment, .-felica_wcnt_increment
	.section	.text.felica_listener_block_list_item_get_first,"ax",%progbits
	.align	1
	.global	felica_listener_block_list_item_get_first
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_block_list_item_get_first, %function
felica_listener_block_list_item_get_first:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r1]	@ zero_extendqisi2
	subs	r3, r3, #14
	uxtb	r3, r3
	cmp	r3, #1
	push	{r4, lr}
	mov	r2, r0
	strb	r3, [r0, #448]
	bls	.L64
	ldrsb	r0, [r1, #14]
	cmp	r0, #0
	blt	.L67
	cmp	r3, #2
	bne	.L68
	movs	r3, #0
	strb	r3, [r2, #448]
.L64:
	movs	r0, #0
.L63:
	pop	{r4, pc}
.L67:
	movs	r4, #2
.L65:
	subs	r3, r3, r4
	add	r0, r1, #14
	strb	r3, [r2, #448]
	b	.L63
.L68:
	movs	r4, #3
	b	.L65
	.size	felica_listener_block_list_item_get_first, .-felica_listener_block_list_item_get_first
	.section	.text.felica_listener_block_list_item_get_next,"ax",%progbits
	.align	1
	.global	felica_listener_block_list_item_get_next
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_block_list_item_get_next, %function
felica_listener_block_list_item_get_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrsb	r2, [r1]
	cmp	r2, #0
	ldrb	r2, [r0, #448]	@ zero_extendqisi2
	ite	ge
	movge	r4, #3
	movlt	r4, #2
	cmp	r2, #1
	mov	r3, r0
	bls	.L71
	adds	r0, r1, r4
	ldrsb	r1, [r1, r4]
	cmp	r1, #0
	blt	.L75
	cmp	r2, #2
	bne	.L76
	movs	r2, #0
	strb	r2, [r3, #448]
.L71:
	movs	r0, #0
.L69:
	pop	{r4, pc}
.L75:
	movs	r1, #2
.L72:
	subs	r2, r2, r1
	strb	r2, [r3, #448]
	b	.L69
.L76:
	movs	r1, #3
	b	.L72
	.size	felica_listener_block_list_item_get_next, .-felica_listener_block_list_item_get_next
	.section	.text.felica_listener_get_write_request_data_pointer,"ax",%progbits
	.align	1
	.global	felica_listener_get_write_request_data_pointer
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_get_write_request_data_pointer, %function
felica_listener_get_write_request_data_pointer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #449]	@ zero_extendqisi2
	adds	r3, r3, #14
	adds	r0, r1, r3
	bx	lr
	.size	felica_listener_get_write_request_data_pointer, .-felica_listener_get_write_request_data_pointer
	.section	.text.felica_listener_check_block_list_size,"ax",%progbits
	.align	1
	.global	felica_listener_check_block_list_size
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_check_block_list_size, %function
felica_listener_check_block_list_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldrb	r9, [r1, #1]	@ zero_extendqisi2
	cmp	r9, #6
	mov	r4, r0
	ite	eq
	moveq	r7, #4
	movne	r7, #2
	bl	felica_listener_block_list_item_get_first
	mov	r8, #0
	mov	r5, r1
	mov	r6, r8
	mov	r1, r0
	mov	r10, r8
.L80:
	uxtb	r3, r8
	cbnz	r1, .L84
.L88:
	cmp	r9, #6
	strb	r6, [r4, #449]
	bne	.L99
	ldrb	r2, [r5, #13]	@ zero_extendqisi2
	subs	r1, r2, #1
	cmp	r1, #3
	bls	.L89
.L102:
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	b	.L92
.L84:
	cmp	r7, r3
	bls	.L88
	cmp	r9, #8
	bne	.L81
	ldrb	r3, [r4, #448]	@ zero_extendqisi2
	cmp	r3, #15
	itte	hi
	subhi	r3, r3, #16
	strbhi	r3, [r4, #448]
	strbls	r10, [r4, #448]
.L81:
	ldrsb	r3, [r1]
	cmp	r3, #0
	ite	ge
	movge	r3, #3
	movlt	r3, #2
	add	r3, r3, r6
	mov	r0, r4
	uxtb	r6, r3
	bl	felica_listener_block_list_item_get_next
	add	r8, r8, #1
	mov	r1, r0
	b	.L80
.L99:
	cmp	r9, #8
	bne	.L102
	ldrb	r2, [r5, #13]	@ zero_extendqisi2
	subs	r1, r2, #1
	cmp	r1, #1
	bls	.L93
.L101:
	cbnz	r3, .L94
.L92:
	mov	r0, r3
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L93:
	cmp	r2, r3
	bls	.L101
.L98:
	movs	r3, #0
	b	.L92
.L89:
	cmp	r2, r3
	bhi	.L98
	b	.L102
.L94:
	ldrb	r2, [r5]	@ zero_extendqisi2
	subs	r2, r2, #14
	lsls	r3, r3, #4
	subs	r2, r2, r6
	uxtb	r3, r3
	uxtb	r2, r2
	cmp	r3, r2
	ite	hi
	movhi	r3, #0
	movls	r3, #1
	b	.L92
	.size	felica_listener_check_block_list_size, .-felica_listener_check_block_list_size
	.section	.text.felica_listener_check_idm,"ax",%progbits
	.align	1
	.global	felica_listener_check_idm
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_check_idm, %function
felica_listener_check_idm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0, #4]
	movs	r2, #8
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	felica_listener_check_idm, .-felica_listener_check_idm
	.section	.text.felica_listener_reset,"ax",%progbits
	.align	1
	.global	felica_listener_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_reset, %function
felica_listener_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #429]	@ zero_extendqisi2
	ldr	r5, [r0, #4]
	bic	r3, r3, #3
	movs	r1, #0
	strb	r3, [r0, #429]
	mov	r4, r0
	strb	r1, [r5, #488]
	movs	r2, #16
	strb	r1, [r0, #455]
	add	r0, r0, #396
	bl	memset
	add	r5, r5, #434
	add	r3, r4, #432
	add	r2, r4, #448
.L105:
	ldr	r1, [r3], #4	@ unaligned
	str	r1, [r5], #4	@ unaligned
	cmp	r3, r2
	bne	.L105
	ldr	r3, [r4, #4]
	ldrb	r2, [r3, #436]	@ zero_extendqisi2
	cbnz	r2, .L104
	ldr	r0, [r3, #452]
	ldr	r1, .L108
	cmp	r0, r1
	it	hi
	strhi	r2, [r3, #452]
.L104:
	pop	{r3, r4, r5, pc}
.L109:
	.align	2
.L108:
	.word	16776704
	.size	felica_listener_reset, .-felica_listener_reset
	.section	.text.felica_listener_get_read_block_handler,"ax",%progbits
	.align	1
	.global	felica_listener_get_read_block_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_get_read_block_handler, %function
felica_listener_get_read_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #128
	mov	r2, r0
	beq	.L113
	cmp	r0, #135
	beq	.L113
	ldr	r3, .L115
	ldr	r0, .L115+4
	cmp	r2, #145
	it	eq
	moveq	r0, r3
	bx	lr
.L113:
	ldr	r0, .L115+8
	bx	lr
.L116:
	.align	2
.L115:
	.word	felica_handler_read_mac_a_block
	.word	felica_handler_read_block
	.word	felica_handler_read_all_zeros
	.size	felica_listener_get_read_block_handler, .-felica_listener_get_read_block_handler
	.section	.text.felica_listener_validate_read_request_and_set_sf,"ax",%progbits
	.align	1
	.global	felica_listener_validate_read_request_and_set_sf
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_validate_read_request_and_set_sf, %function
felica_listener_validate_read_request_and_set_sf:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r3, [r1, #10]	@ zero_extendqisi2
	cmp	r3, #1
	sub	sp, sp, #20
	mov	r5, r0
	mov	r4, r1
	mov	r10, r2
	bne	.L134
	ldrb	r2, [r1, #1]	@ zero_extendqisi2
	str	r2, [sp]
	cmp	r2, #6
	bne	.L119
	ldrb	r2, [r1, #13]	@ zero_extendqisi2
	subs	r2, r2, #1
	cmp	r2, #3
	bhi	.L135
.L119:
	ldrh	r2, [r4, #11]	@ unaligned
	str	r2, [sp, #4]
	bic	r2, r2, #2
	cmp	r2, #9
	bne	.L136
	mov	r1, r4
	mov	r0, r5
	bl	felica_listener_block_list_item_get_first
	mov	fp, #0
	mov	r2, r0
	str	fp, [sp, #8]
	mov	r7, fp
	mov	r8, fp
.L120:
	ldrb	r3, [r4, #13]	@ zero_extendqisi2
	uxtb	r6, fp
	cmp	r3, r6
	bhi	.L133
	movs	r3, #0
	mov	r2, r3
	movs	r0, #1
	b	.L118
.L133:
	ldrb	r3, [r2]	@ zero_extendqisi2
	ands	r0, r3, #15
	beq	.L121
	movs	r3, #1
	lsls	r3, r3, r6
	uxtb	r3, r3
	movs	r2, #163
.L153:
	movs	r0, #0
	b	.L118
.L121:
	tst	r3, #112
	beq	.L122
	movs	r3, #1
	lsls	r3, r3, r6
	uxtb	r3, r3
	movs	r2, #167
.L118:
	strb	r3, [r10, #10]
	strb	r2, [r10, #11]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L122:
	lsls	r3, r3, #24
	bmi	.L123
	ldrb	r3, [r2, #2]	@ zero_extendqisi2
	cbnz	r3, .L124
.L123:
	ldrb	r9, [r2, #1]	@ zero_extendqisi2
	mov	r0, r9
	bl	felica_block_exists
	str	r0, [sp, #12]
	cbz	r0, .L124
	mov	r1, r9
	mov	r0, r5
	bl	felica_block_is_readonly
	ldr	r3, [sp, #12]
	cbz	r0, .L125
	ldr	r1, [sp, #4]
	cmp	r1, #11
	beq	.L125
.L124:
	movs	r3, #1
	lsls	r3, r3, r6
	uxtb	r3, r3
	movs	r2, #168
	b	.L153
.L125:
	cmp	r9, #129
	beq	.L126
	cmp	r9, #145
	bne	.L127
	ldrb	r0, [r5, #455]	@ zero_extendqisi2
	cbnz	r0, .L128
	movs	r3, #1
	lsls	r3, r3, r6
	uxtb	r3, r3
	movs	r2, #178
	b	.L118
.L128:
	cmp	r7, #0
	it	eq
	moveq	r8, r6
.L129:
	ldr	r1, [sp, #8]
	cbz	r1, .L137
.L131:
	movs	r3, #1
	lsl	r3, r3, r8
	uxtb	r3, r3
	movs	r2, #176
	b	.L153
.L127:
	cmp	r9, #14
	bhi	.L130
	ldr	r0, [r5, #4]
	ldr	r1, [sp]
	add	r0, r0, r1
	ldrh	r0, [r0, #434]
	asr	r0, r0, r9
	lsls	r0, r0, #31
	bpl	.L130
	ldrb	r1, [r5, #429]	@ zero_extendqisi2
	ubfx	r0, r1, #1, #1
	lsls	r1, r1, #30
	bmi	.L130
	movs	r3, #1
	lsls	r3, r3, r6
	uxtb	r3, r3
	movs	r2, #177
	b	.L118
.L126:
	cmp	r7, #0
	bne	.L131
	str	r3, [sp, #8]
.L132:
	mov	r1, r2
	mov	r0, r5
	bl	felica_listener_block_list_item_get_next
	add	fp, fp, #1
	mov	r2, r0
	b	.L120
.L130:
	cmp	r7, #0
	beq	.L132
	b	.L129
.L137:
	mov	r7, r3
	b	.L132
.L134:
	movs	r3, #255
	movs	r2, #161
	b	.L153
.L135:
	movs	r3, #255
	movs	r2, #162
	b	.L153
.L136:
	movs	r2, #166
	b	.L153
	.size	felica_listener_validate_read_request_and_set_sf, .-felica_listener_validate_read_request_and_set_sf
	.section	.text.felica_listener_validate_write_request_and_set_sf,"ax",%progbits
	.align	1
	.global	felica_listener_validate_write_request_and_set_sf
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_validate_write_request_and_set_sf, %function
felica_listener_validate_write_request_and_set_sf:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r3
	ldrb	r3, [r1, #10]	@ zero_extendqisi2
	cmp	r3, #1
	sub	sp, sp, #28
	mov	r6, r0
	mov	r8, r1
	mov	r10, r2
	beq	.L155
	movs	r3, #255
	strb	r3, [r4, #10]
	movs	r3, #161
.L233:
	strb	r3, [r4, #11]
	movs	r0, #0
.L158:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L155:
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L157
	ldrb	r3, [r1, #13]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #1
	bls	.L157
	movs	r3, #255
	strb	r3, [r4, #10]
	movs	r3, #162
	b	.L233
.L157:
	ldrh	r3, [r8, #11]	@ unaligned
	cmp	r3, #9
	beq	.L159
	movs	r3, #1
	strb	r3, [r4, #10]
	movs	r3, #166
	b	.L233
.L159:
	mov	r1, r8
	mov	r0, r6
	bl	felica_listener_block_list_item_get_first
	mov	r1, r0
	str	r0, [sp, #8]
	mov	r0, r6
	bl	felica_listener_block_list_item_get_next
	ldrb	r3, [r8, #13]	@ zero_extendqisi2
	str	r0, [sp, #12]
	cmp	r3, #2
	bne	.L160
	ldrb	r9, [r0, #1]	@ zero_extendqisi2
	sub	r5, r9, #145
	rsbs	r9, r5, #0
	adc	r9, r9, r5
.L161:
	mov	fp, #0
.L162:
	ldrb	r3, [r8, #13]	@ zero_extendqisi2
	uxtb	r7, fp
	cmp	r3, r7
	bhi	.L200
	ldr	r2, [r6, #4]
	ldrb	r3, [r2, #436]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L204
	ldr	r2, [r2, #452]
	ldr	r1, .L266
	sub	r2, r2, #4128
	subs	r2, r2, #8
	cmp	r2, r1
	itee	hi
	movhi	r2, #0
	movls	r2, #255
	movls	r3, #113
.L201:
	strb	r2, [r4, #10]
	strb	r3, [r4, #11]
	movs	r0, #1
	b	.L158
.L160:
	subs	r3, r3, #1
	cmp	r3, #1
	bls	.L202
.L196:
	movs	r3, #2
	strb	r3, [r4, #10]
	movs	r3, #178
	b	.L233
.L202:
	mov	r9, #0
	b	.L161
.L200:
	add	r3, sp, #24
	add	r3, r3, r7, lsl #2
	ldr	r3, [r3, #-16]
	ldrsb	r2, [r3]
	ldrb	r5, [r3]	@ zero_extendqisi2
	cmp	r2, #0
	blt	.L163
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	cbnz	r2, .L164
.L163:
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	mov	r0, r2
	bl	felica_block_exists
	cbz	r0, .L164
	cmp	r7, #1
	bne	.L165
	cmp	r2, #145
	beq	.L166
.L164:
	movs	r3, #1
	lsls	r3, r3, r7
.L255:
	strb	r3, [r4, #10]
	movs	r3, #168
	b	.L233
.L166:
	mov	r1, r2
	mov	r0, r6
	bl	felica_block_is_readonly
	cmp	r0, #0
	beq	.L224
.L167:
	movs	r3, #1
	b	.L255
.L165:
	mov	r1, r2
	mov	r0, r6
	bl	felica_block_is_readonly
	cmp	r0, #0
	bne	.L167
	cmp	r2, #14
	bhi	.L169
	ldr	r3, [r6, #4]
	ldrh	r3, [r3, #444]
	asrs	r3, r3, r2
	lsls	r0, r3, #31
	bmi	.L170
.L264:
	and	r3, r5, #15
	cbnz	r7, .L232
	cmp	r3, #0
	bne	.L191
	tst	r5, #112
	bne	.L192
	ldrb	r1, [r8, #1]	@ zero_extendqisi2
.L194:
	ldr	r3, [r6, #4]
	add	r3, r3, r1
	ldrh	r3, [r3, #434]
	asrs	r3, r3, r2
	lsls	r2, r3, #31
	bpl	.L193
	ldrb	r3, [r6, #429]	@ zero_extendqisi2
	lsls	r3, r3, #30
	bmi	.L193
	movs	r3, #1
	strb	r3, [r4, #10]
	movs	r3, #177
	b	.L233
.L169:
	add	r3, r2, #122
	uxtb	r3, r3
	cmp	r3, #1
	bhi	.L172
	ldr	r3, [r6, #4]
	ldrh	r3, [r3, #439]
.L265:
	lsls	r1, r3, #31
	bmi	.L173
.L262:
	and	r3, r5, #15
	cbz	r7, .L179
.L232:
	cbnz	r3, .L191
.L235:
	tst	r5, #112
	bne	.L192
	cmp	r2, #14
	ldrb	r1, [r8, #1]	@ zero_extendqisi2
	bhi	.L193
	b	.L194
.L172:
	cmp	r2, #146
	bne	.L175
	ldr	r3, [r6, #4]
	ldrh	r3, [r3, #446]
	b	.L265
.L173:
	cmp	r9, #0
	bne	.L262
	b	.L167
.L170:
	cmp	r9, #0
	bne	.L264
	b	.L167
.L175:
	cbnz	r7, .L189
	cmp	r2, #145
	beq	.L167
	lsls	r3, r5, #28
	bne	.L191
.L238:
	tst	r5, #112
	beq	.L193
.L192:
	movs	r3, #1
	lsls	r3, r3, r7
	strb	r3, [r4, #10]
	movs	r3, #167
	b	.L233
.L179:
	cmp	r3, #0
	beq	.L238
.L191:
	movs	r3, #1
	lsls	r3, r3, r7
	strb	r3, [r4, #10]
	movs	r3, #163
	b	.L233
.L189:
	lsls	r0, r5, #28
	bne	.L191
	b	.L235
.L224:
	lsls	r1, r5, #28
	bne	.L191
	tst	r5, #112
	bne	.L192
	ldr	r2, [r6, #4]
	add	r5, sp, #16
	add	r3, r10, #24
	strd	r10, r5, [sp]
	add	r2, r2, #290
	add	r1, r6, #396
	add	r0, r6, #12
	bl	felica_calculate_mac_write
	ldrb	r3, [r6, #455]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L196
	movs	r2, #8
	add	r1, r10, #16
	mov	r0, r5
	bl	memcmp
	cmp	r0, #0
	bne	.L196
	ldr	r2, [r6, #4]
	ldrb	r1, [r2, #436]	@ zero_extendqisi2
	subs	r3, r1, #1
	uxtb	r3, r3
	cmp	r3, #253
	bhi	.L197
	ldr	ip, .L266+8
	.syntax unified
	sukima1474:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L197:
	ldr	r3, .L266+4
	ldr	r2, [r2, #452]
	cmp	r1, #255
	it	eq
	mvneq	r3, #-16777216
	cmp	r2, r3
	beq	.L196
.L193:
	add	fp, fp, #1
	b	.L162
.L204:
	movs	r2, #0
	mov	r3, r2
	b	.L201
.L267:
	.align	2
.L266:
	.word	16772566
	.word	16776704
	.word	.LC0
	.size	felica_listener_validate_write_request_and_set_sf, .-felica_listener_validate_write_request_and_set_sf
	.section	.text.felica_listener_get_write_block_handler,"ax",%progbits
	.align	1
	.global	felica_listener_get_write_block_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_get_write_block_handler, %function
felica_listener_get_write_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #130
	mov	r2, r0
	beq	.L271
	bhi	.L270
	cmp	r0, #14
	beq	.L272
	ldr	r3, .L276
	ldr	r0, .L276+4
	cmp	r2, #128
	it	eq
	moveq	r0, r3
	bx	lr
.L270:
	cmp	r0, #136
	beq	.L274
	ldr	r3, .L276+8
	ldr	r0, .L276+4
	cmp	r2, #146
	it	eq
	moveq	r0, r3
	bx	lr
.L271:
	ldr	r0, .L276+12
	bx	lr
.L272:
	ldr	r0, .L276+16
	bx	lr
.L274:
	ldr	r0, .L276+20
	bx	lr
.L277:
	.align	2
.L276:
	.word	felica_handler_write_rc_block
	.word	felica_handler_write_block
	.word	felica_handler_write_state_block
	.word	felica_handler_write_id_block
	.word	felica_handler_write_reg_block
	.word	felica_handler_write_mc_block
	.size	felica_listener_get_write_block_handler, .-felica_listener_get_write_block_handler
	.section	.text.felica_listener_frame_exchange,"ax",%progbits
	.align	1
	.global	felica_listener_frame_exchange
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_frame_exchange, %function
felica_listener_frame_exchange:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	bl	bit_buffer_get_size_bytes
	ldr	r0, [r4, #456]
	bl	bit_buffer_get_capacity_bytes
	ldr	r0, [r4, #456]
	bl	felica_crc_append
	ldr	r1, [r4, #456]
	ldr	r0, [r4]
	bl	nfc_listener_tx
	cbz	r0, .L279
	cmp	r0, #2
	ite	ne
	movne	r0, #1
	moveq	r0, #8
.L279:
	pop	{r4, pc}
	.size	felica_listener_frame_exchange, .-felica_listener_frame_exchange
