@ Main firmware build of lib/nfc/protocols/iso15693_3/iso15693_3_listener_i.c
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
	.file	"iso15693_3_listener_i.c"
	.text
	.section	.text.iso15693_3_listener_stay_quiet_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_stay_quiet_handler, %function
iso15693_3_listener_stay_quiet_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0, #8]
	movs	r0, #8
	bx	lr
	.size	iso15693_3_listener_stay_quiet_handler, .-iso15693_3_listener_stay_quiet_handler
	.section	.text.iso15693_3_listener_select_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_select_handler, %function
iso15693_3_listener_select_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r3, #26
	ittte	mi
	movmi	r3, #1
	strbmi	r3, [r0, #8]
	movmi	r0, #0
	movpl	r0, #7
	bx	lr
	.size	iso15693_3_listener_select_handler, .-iso15693_3_listener_select_handler
	.section	.text.iso15693_3_listener_reset_to_ready_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_reset_to_ready_handler, %function
iso15693_3_listener_reset_to_ready_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	movs	r0, #0
	strb	r0, [r3, #8]
	bx	lr
	.size	iso15693_3_listener_reset_to_ready_handler, .-iso15693_3_listener_reset_to_ready_handler
	.section	.text.iso15693_3_listener_get_multi_blocks_security_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_get_multi_blocks_security_handler, %function
iso15693_3_listener_get_multi_blocks_security_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #1
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	bls	.L10
	ldr	r3, [r0, #4]
	ldrb	r4, [r1]	@ zero_extendqisi2
	ldrb	r6, [r1, #1]	@ zero_extendqisi2
	ldrh	r3, [r3, #12]
	add	r6, r6, r4
	cmp	r6, r3
	bcc	.L8
	movs	r0, #13
	b	.L7
.L9:
	uxtb	r1, r4
	ldr	r0, [r5, #4]
	ldr	r7, [r5, #12]
	bl	iso15693_3_is_block_locked
	mov	r1, r0
	mov	r0, r7
	bl	bit_buffer_append_byte
	adds	r4, r4, #1
.L8:
	cmp	r4, r6
	bls	.L9
	movs	r0, #0
.L7:
	pop	{r3, r4, r5, r6, r7, pc}
.L10:
	movs	r0, #7
	b	.L7
	.size	iso15693_3_listener_get_multi_blocks_security_handler, .-iso15693_3_listener_get_multi_blocks_security_handler
	.section	.text.iso15693_3_listener_get_system_info_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_get_system_info_handler, %function
iso15693_3_listener_get_system_info_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0, #4]
	ldrb	r5, [r3, #8]	@ zero_extendqisi2
	mov	r4, r0
	mov	r1, r5
	ldr	r0, [r0, #12]
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #4]
	ldr	r1, [r4, #12]
	bl	iso15693_3_append_uid
	lsls	r0, r5, #31
	bpl	.L13
	ldr	r3, [r4, #4]
	ldr	r0, [r4, #12]
	ldrb	r1, [r3, #9]	@ zero_extendqisi2
	bl	bit_buffer_append_byte
.L13:
	lsls	r1, r5, #30
	bpl	.L14
	ldr	r3, [r4, #4]
	ldr	r0, [r4, #12]
	ldrb	r1, [r3, #10]	@ zero_extendqisi2
	bl	bit_buffer_append_byte
.L14:
	lsls	r2, r5, #29
	bpl	.L15
	ldr	r2, [r4, #4]
	ldr	r0, [r4, #12]
	ldrh	r3, [r2, #12]
	subs	r3, r3, #1
	strb	r3, [sp, #4]
	ldrb	r3, [r2, #14]	@ zero_extendqisi2
	add	r1, sp, #4
	subs	r3, r3, #1
	movs	r2, #2
	strb	r3, [sp, #5]
	bl	bit_buffer_append_bytes
.L15:
	lsls	r3, r5, #28
	bpl	.L16
	ldr	r3, [r4, #4]
	ldr	r0, [r4, #12]
	ldrb	r1, [r3, #11]	@ zero_extendqisi2
	bl	bit_buffer_append_byte
.L16:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	iso15693_3_listener_get_system_info_handler, .-iso15693_3_listener_get_system_info_handler
	.section	.text.iso15693_3_listener_extension_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_extension_handler, %function
iso15693_3_listener_extension_handler:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	ldr	r3, [r0, #48]
	push	{r0, r1, lr}
	ldr	r2, [sp, #12]
	cbz	r3, .L35
	cmp	r2, #2
	bhi	.L31
	add	r2, r2, #1073741824
	subs	r2, r2, #1
	ldr	r3, [r3, r2, lsl #2]
.L32:
	cbz	r3, .L35
	add	r1, sp, #16
	ldr	r0, [r0, #52]
	str	r1, [sp, #4]
	blx	r3
.L30:
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
.L31:
	sub	r1, r2, #32
	cmp	r1, #12
	bhi	.L34
	add	r3, r3, r2, lsl #2
	ldr	r3, [r3, #-120]
	b	.L32
.L34:
	movs	r0, #0
	b	.L30
.L35:
	mov	r0, r3
	b	.L30
	.size	iso15693_3_listener_extension_handler, .-iso15693_3_listener_extension_handler
	.section	.text.iso15693_3_listener_lock_dsfid_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_lock_dsfid_handler, %function
iso15693_3_listener_lock_dsfid_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0, #4]
	ubfx	r3, r3, #6, #1
	strb	r3, [r0, #11]
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L38
	movs	r1, #42
	bl	iso15693_3_listener_extension_handler
	cbnz	r0, .L37
	movs	r3, #1
	strb	r3, [r4, #16]
.L37:
	pop	{r4, pc}
.L38:
	movs	r0, #13
	b	.L37
	.size	iso15693_3_listener_lock_dsfid_handler, .-iso15693_3_listener_lock_dsfid_handler
	.section	.text.iso15693_3_listener_lock_afi_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_lock_afi_handler, %function
iso15693_3_listener_lock_afi_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0, #4]
	ubfx	r3, r3, #6, #1
	strb	r3, [r0, #11]
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	cbnz	r3, .L41
	movs	r1, #40
	bl	iso15693_3_listener_extension_handler
	cbnz	r0, .L40
	movs	r3, #1
	strb	r3, [r4, #17]
.L40:
	pop	{r4, pc}
.L41:
	movs	r0, #13
	b	.L40
	.size	iso15693_3_listener_lock_afi_handler, .-iso15693_3_listener_lock_afi_handler
	.section	.text.iso15693_3_listener_inventory_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_inventory_handler, %function
iso15693_3_listener_inventory_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	lsls	r3, r3, #27
	push	{r4, lr}
	mov	r4, r0
	bpl	.L43
	cmp	r2, #1
	bhi	.L53
.L52:
	movs	r0, #7
	b	.L44
.L43:
	cmp	r2, #0
	beq	.L52
	movs	r0, #1
.L46:
	ldrb	r3, [r1]	@ zero_extendqisi2
	add	r3, r3, r0
	cmp	r2, r3
	bne	.L52
	movs	r1, #1
	mov	r0, r4
	bl	iso15693_3_listener_extension_handler
	cbnz	r0, .L44
	ldr	r3, [r4, #4]
	ldr	r0, [r4, #12]
	ldrb	r1, [r3, #9]	@ zero_extendqisi2
	bl	bit_buffer_append_byte
	ldr	r1, [r4, #12]
	ldr	r0, [r4, #4]
	bl	iso15693_3_append_uid
	b	.L47
.L53:
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	cbz	r3, .L51
	ldr	r0, [r0, #4]
	ldrb	r0, [r0, #10]	@ zero_extendqisi2
	cmp	r0, r3
	beq	.L51
.L47:
	movs	r0, #0
.L44:
	pop	{r4, pc}
.L51:
	movs	r0, #2
	b	.L46
	.size	iso15693_3_listener_inventory_handler, .-iso15693_3_listener_inventory_handler
	.section	.text.iso15693_3_listener_write_block_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_write_block_handler, %function
iso15693_3_listener_write_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ubfx	r3, r3, #6, #1
	cmp	r2, #1
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r4, r1
	strb	r3, [r0, #11]
	bls	.L58
	ldr	r0, [r0, #4]
	ldrb	r7, [r1]	@ zero_extendqisi2
	ldrh	r3, [r0, #12]
	ldrb	r8, [r0, #14]	@ zero_extendqisi2
	cmp	r7, r3
	bcc	.L56
.L57:
	movs	r5, #13
.L55:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L56:
	subs	r2, r2, #1
	cmp	r8, r2
	bne	.L57
	mov	r1, r7
	bl	iso15693_3_is_block_locked
	cmp	r0, #0
	bne	.L57
	adds	r4, r4, #1
	mov	r3, r4
	mov	r2, r7
	movs	r1, #33
	mov	r0, r6
	bl	iso15693_3_listener_extension_handler
	mov	r5, r0
	cmp	r0, #0
	bne	.L55
	ldr	r0, [r6, #4]
	mov	r3, r8
	mov	r2, r4
	mov	r1, r7
	bl	iso15693_3_set_block_data
	b	.L55
.L58:
	movs	r5, #7
	b	.L55
	.size	iso15693_3_listener_write_block_handler, .-iso15693_3_listener_write_block_handler
	.section	.text.iso15693_3_listener_write_dsfid_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_write_dsfid_handler, %function
iso15693_3_listener_write_dsfid_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cmp	r2, #1
	ubfx	r3, r3, #6, #1
	mov	r4, r0
	mov	r5, r1
	strb	r3, [r0, #11]
	bls	.L61
	ldr	r3, [r0, #4]
	ldrb	r3, [r3, #16]	@ zero_extendqisi2
	cbnz	r3, .L62
	movs	r1, #41
	bl	iso15693_3_listener_extension_handler
	cbnz	r0, .L60
	ldr	r3, [r4, #4]
	ldrb	r2, [r5]	@ zero_extendqisi2
	strb	r2, [r3, #9]
.L60:
	pop	{r3, r4, r5, pc}
.L61:
	movs	r0, #7
	b	.L60
.L62:
	movs	r0, #13
	b	.L60
	.size	iso15693_3_listener_write_dsfid_handler, .-iso15693_3_listener_write_dsfid_handler
	.section	.text.iso15693_3_listener_write_afi_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_write_afi_handler, %function
iso15693_3_listener_write_afi_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cmp	r2, #1
	ubfx	r3, r3, #6, #1
	mov	r4, r0
	mov	r5, r1
	strb	r3, [r0, #11]
	bls	.L65
	ldr	r3, [r0, #4]
	ldrb	r3, [r3, #17]	@ zero_extendqisi2
	cbnz	r3, .L66
	movs	r1, #39
	bl	iso15693_3_listener_extension_handler
	cbnz	r0, .L64
	ldr	r3, [r4, #4]
	ldrb	r2, [r5]	@ zero_extendqisi2
	strb	r2, [r3, #10]
.L64:
	pop	{r3, r4, r5, pc}
.L65:
	movs	r0, #7
	b	.L64
.L66:
	movs	r0, #13
	b	.L64
	.size	iso15693_3_listener_write_afi_handler, .-iso15693_3_listener_write_afi_handler
	.section	.text.iso15693_3_listener_write_multi_blocks_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_write_multi_blocks_handler, %function
iso15693_3_listener_write_multi_blocks_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ubfx	r3, r3, #6, #1
	cmp	r2, #2
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r9, r0
	mov	r4, r1
	strb	r3, [r0, #11]
	bls	.L76
	ldr	r3, [r0, #4]
	ldrb	r6, [r1]	@ zero_extendqisi2
	ldrb	r8, [r1, #1]	@ zero_extendqisi2
	ldrb	r7, [r3, #14]	@ zero_extendqisi2
	ldrh	r3, [r3, #12]
	add	r1, r8, #1
	subs	r3, r3, r6
	cmp	r1, r3
	bls	.L69
.L70:
	movs	r7, #13
.L77:
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L69:
	subs	r2, r2, #2
	udiv	r5, r2, r1
	cmp	r5, r7
	bne	.L70
	add	r8, r8, r6
	mov	r3, r8
	mov	r2, r6
	movs	r1, #36
	bl	iso15693_3_listener_extension_handler
	mov	r7, r0
	cmp	r0, #0
	bne	.L77
	mov	r10, r6
.L71:
	cmp	r8, r10
	bcs	.L72
	mla	r4, r5, r6, r4
	adds	r4, r4, #2
	b	.L75
.L72:
	ldr	r0, [r9, #4]
	uxtb	r1, r10
	bl	iso15693_3_is_block_locked
	cmp	r0, #0
	bne	.L70
	add	r10, r10, #1
	b	.L71
.L74:
	mov	r2, r4
	uxtb	r1, r6
	ldr	r0, [r9, #4]
	mov	r3, r5
	bl	iso15693_3_set_block_data
	adds	r6, r6, #1
	add	r4, r4, r5
.L75:
	cmp	r8, r6
	bcs	.L74
	b	.L77
.L76:
	movs	r7, #7
	b	.L77
	.size	iso15693_3_listener_write_multi_blocks_handler, .-iso15693_3_listener_write_multi_blocks_handler
	.section	.text.iso15693_3_listener_read_multi_blocks_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_read_multi_blocks_handler, %function
iso15693_3_listener_read_multi_blocks_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #2
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	mov	r4, r3
	bne	.L84
	ldr	r3, [r0, #4]
	ldrb	r6, [r1]	@ zero_extendqisi2
	ldrh	r7, [r3, #12]
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	subs	r7, r7, #1
	add	r3, r3, r6
	cmp	r7, r3
	it	cs
	movcs	r7, r3
	mov	r3, r7
	mov	r2, r6
	movs	r1, #35
	bl	iso15693_3_listener_extension_handler
	mov	r8, r0
	cbnz	r0, .L80
	ldr	r3, [r5, #4]
	ldr	r0, [r5, #12]
	ldrb	r3, [r3, #14]	@ zero_extendqisi2
	and	r9, r4, #64
	ubfx	r4, r4, #6, #1
	add	r4, r4, r3
	bl	bit_buffer_get_capacity_bytes
	rsb	r3, r6, #1
	add	r3, r3, r7
	uxtb	r4, r4
	subs	r0, r0, #3
	udiv	r0, r0, r4
	cmp	r3, r0
	bls	.L81
	mov	r8, #8
	b	.L80
.L83:
	uxtb	r4, r6
	cmp	r9, #0
	beq	.L82
	ldr	r2, [r5, #12]
	ldr	r0, [r5, #4]
	mov	r1, r4
	bl	iso15693_3_append_block_security
.L82:
	ldr	r2, [r5, #12]
	ldr	r0, [r5, #4]
	mov	r1, r4
	bl	iso15693_3_append_block
	adds	r6, r6, #1
.L81:
	cmp	r7, r6
	bcs	.L83
.L80:
	mov	r0, r8
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L84:
	mov	r8, #7
	b	.L80
	.size	iso15693_3_listener_read_multi_blocks_handler, .-iso15693_3_listener_read_multi_blocks_handler
	.section	.text.iso15693_3_listener_read_block_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_read_block_handler, %function
iso15693_3_listener_read_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #1
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r3
	bne	.L92
	ldr	r3, [r0, #4]
	ldrb	r6, [r1]	@ zero_extendqisi2
	ldrh	r3, [r3, #12]
	cmp	r6, r3
	bcs	.L93
	mov	r2, r6
	movs	r1, #32
	bl	iso15693_3_listener_extension_handler
	mov	r5, r0
	cbnz	r0, .L90
	lsls	r3, r7, #25
	bpl	.L91
	ldr	r2, [r4, #12]
	ldr	r0, [r4, #4]
	mov	r1, r6
	bl	iso15693_3_append_block_security
.L91:
	ldr	r2, [r4, #12]
	ldr	r0, [r4, #4]
	mov	r1, r6
	bl	iso15693_3_append_block
.L90:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L92:
	movs	r5, #7
	b	.L90
.L93:
	movs	r5, #13
	b	.L90
	.size	iso15693_3_listener_read_block_handler, .-iso15693_3_listener_read_block_handler
	.section	.text.iso15693_3_listener_lock_block_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_lock_block_handler, %function
iso15693_3_listener_lock_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	cmp	r2, #1
	ubfx	r3, r3, #6, #1
	mov	r5, r0
	mov	r7, r2
	strb	r3, [r0, #11]
	bne	.L101
	ldr	r0, [r0, #4]
	ldrb	r6, [r1]	@ zero_extendqisi2
	ldrh	r3, [r0, #12]
	cmp	r6, r3
	bcc	.L99
.L100:
	movs	r4, #13
.L98:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L99:
	mov	r1, r6
	bl	iso15693_3_is_block_locked
	cmp	r0, #0
	bne	.L100
	mov	r2, r6
	movs	r1, #34
	mov	r0, r5
	bl	iso15693_3_listener_extension_handler
	mov	r4, r0
	cmp	r0, #0
	bne	.L98
	ldr	r0, [r5, #4]
	mov	r2, r7
	mov	r1, r6
	bl	iso15693_3_set_block_locked
	b	.L98
.L101:
	movs	r4, #7
	b	.L98
	.size	iso15693_3_listener_lock_block_handler, .-iso15693_3_listener_lock_block_handler
	.section	.text.iso15693_3_listener_set_extension_handler_table,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_set_extension_handler_table
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_set_extension_handler_table, %function
iso15693_3_listener_set_extension_handler_table:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #48]
	movs	r0, #0
	bx	lr
	.size	iso15693_3_listener_set_extension_handler_table, .-iso15693_3_listener_set_extension_handler_table
	.section	.text.iso15693_3_listener_ready,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_ready, %function
iso15693_3_listener_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	movs	r0, #0
	strb	r0, [r3, #8]
	bx	lr
	.size	iso15693_3_listener_ready, .-iso15693_3_listener_ready
	.section	.text.iso15693_3_listener_send_frame,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_send_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_send_frame, %function
iso15693_3_listener_send_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_copy
	ldr	r1, [r4, #12]
	movs	r0, #0
	bl	iso13239_crc_append
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	nfc_listener_tx
	cbz	r0, .L105
	cmp	r0, #2
	ite	ne
	movne	r0, #4
	moveq	r0, #6
.L105:
	pop	{r4, pc}
	.size	iso15693_3_listener_send_frame, .-iso15693_3_listener_send_frame
	.section	.text.iso15693_3_listener_process_request,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_process_request
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_process_request, %function
iso15693_3_listener_process_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	mov	r5, r0
	bhi	.L111
.L118:
	movs	r5, #7
.L112:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L111:
	mov	r0, r6
	bl	bit_buffer_get_data
	ldrb	r3, [r0]	@ zero_extendqisi2
	lsls	r2, r3, #29
	mov	r6, r0
	bmi	.L113
	ubfx	r2, r3, #4, #1
	and	r1, r3, #16
	strb	r2, [r4, #9]
	and	r2, r3, #32
	ubfx	r3, r3, #5, #1
	strb	r3, [r4, #10]
	cbz	r1, .L114
	cmp	r2, #0
	bne	.L125
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #1
	bls	.L115
.L116:
	movs	r5, #8
	b	.L112
.L114:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L115
	cmp	r2, #0
	bne	.L116
.L115:
	ldrb	r3, [r6, #1]	@ zero_extendqisi2
	cmp	r3, #159
	bls	.L117
	cmp	r5, #2
	beq	.L118
	ldr	r0, [r4, #4]
	ldrb	r5, [r6, #2]	@ zero_extendqisi2
	bl	iso15693_3_get_manufacturer_id
	cmp	r5, r0
	bne	.L116
.L123:
	movs	r5, #9
	b	.L112
.L113:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L116
	movs	r3, #0
	strb	r3, [r4, #9]
	strb	r3, [r4, #10]
	b	.L115
.L117:
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L119
	cmp	r5, #9
	bls	.L118
	ldr	r0, [r4, #4]
	adds	r1, r6, #2
	bl	iso15693_3_is_equal_uid
	cmp	r0, #0
	beq	.L126
	add	r7, r6, #10
	subs	r5, r5, #10
.L120:
	ldrb	r1, [r6, #1]	@ zero_extendqisi2
	ldrb	r8, [r6]	@ zero_extendqisi2
	cmp	r1, #2
	bhi	.L121
	subs	r1, r1, #1
.L140:
	ldr	r3, .L141
	ldr	r6, [r3, r1, lsl #2]
	cmp	r6, #0
	beq	.L123
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	bit_buffer_append_byte
	mov	r2, r5
	mov	r3, r8
	mov	r1, r7
	mov	r0, r4
	blx	r6
	cmp	r0, #11
	mov	r5, r0
	beq	.L127
	subs	r3, r0, #7
	uxtb	r3, r3
	cmp	r3, #1
	bls	.L112
	cbz	r0, .L124
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #1
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #15
	bl	bit_buffer_append_byte
.L124:
	ldrb	r3, [r4, #11]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L112
	ldr	r1, [r4, #12]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	iso15693_3_listener_send_frame
.L119:
	adds	r7, r6, #2
	subs	r5, r5, #2
	b	.L120
.L121:
	sub	r3, r1, #32
	cmp	r3, #12
	bhi	.L123
	subs	r1, r1, #30
	b	.L140
.L127:
	movs	r5, #0
	b	.L124
.L125:
	movs	r5, #15
	b	.L112
.L126:
	movs	r5, #10
	b	.L112
.L142:
	.align	2
.L141:
	.word	iso15693_3_handler_table
	.size	iso15693_3_listener_process_request, .-iso15693_3_listener_process_request
	.section	.text.iso15693_3_listener_process_single_eof,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_process_single_eof
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_process_single_eof, %function
iso15693_3_listener_process_single_eof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0, #11]	@ zero_extendqisi2
	cbz	r2, .L144
	movs	r2, #0
	ldr	r1, [r0, #12]
	strb	r2, [r0, #11]
	b	iso15693_3_listener_send_frame
.L144:
	movs	r0, #12
	bx	lr
	.size	iso15693_3_listener_process_single_eof, .-iso15693_3_listener_process_single_eof
	.section	.text.iso15693_3_listener_process_uid_mismatch,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_process_uid_mismatch
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_process_uid_mismatch, %function
iso15693_3_listener_process_uid_mismatch:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	bl	bit_buffer_get_data
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	cmp	r3, #37
	bne	.L146
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #1
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #8]
.L146:
	movs	r0, #0
	pop	{r4, pc}
	.size	iso15693_3_listener_process_uid_mismatch, .-iso15693_3_listener_process_uid_mismatch
	.global	iso15693_3_handler_table
	.section	.rodata.iso15693_3_handler_table,"a"
	.align	2
	.type	iso15693_3_handler_table, %object
	.size	iso15693_3_handler_table, 60
iso15693_3_handler_table:
	.word	iso15693_3_listener_inventory_handler
	.word	iso15693_3_listener_stay_quiet_handler
	.word	iso15693_3_listener_read_block_handler
	.word	iso15693_3_listener_write_block_handler
	.word	iso15693_3_listener_lock_block_handler
	.word	iso15693_3_listener_read_multi_blocks_handler
	.word	iso15693_3_listener_write_multi_blocks_handler
	.word	iso15693_3_listener_select_handler
	.word	iso15693_3_listener_reset_to_ready_handler
	.word	iso15693_3_listener_write_afi_handler
	.word	iso15693_3_listener_lock_afi_handler
	.word	iso15693_3_listener_write_dsfid_handler
	.word	iso15693_3_listener_lock_dsfid_handler
	.word	iso15693_3_listener_get_system_info_handler
	.word	iso15693_3_listener_get_multi_blocks_security_handler
