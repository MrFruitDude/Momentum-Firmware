@ Main firmware build of lib/nfc/protocols/slix/slix_listener_i.c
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
	.file	"slix_listener_i.c"
	.text
	.section	.text.slix_listener_default_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_default_handler, %function
slix_listener_default_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #3
	bx	lr
	.size	slix_listener_default_handler, .-slix_listener_default_handler
	.section	.text.slix_listener_iso15693_3_inventory_extension_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_iso15693_3_inventory_extension_handler, %function
slix_listener_iso15693_3_inventory_extension_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #4]
	ldrb	r0, [r3, #60]	@ zero_extendqisi2
	lsls	r0, r0, #3
	and	r0, r0, #248
	bx	lr
	.size	slix_listener_iso15693_3_inventory_extension_handler, .-slix_listener_iso15693_3_inventory_extension_handler
	.section	.text.slix_listener_iso15693_3_write_multi_block_extension_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_iso15693_3_write_multi_block_extension_handler, %function
slix_listener_iso15693_3_write_multi_block_extension_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #9
	bx	lr
	.size	slix_listener_iso15693_3_write_multi_block_extension_handler, .-slix_listener_iso15693_3_write_multi_block_extension_handler
	.section	.text.slix_listener_iso15693_3_write_lock_afi_extension_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_iso15693_3_write_lock_afi_extension_handler, %function
slix_listener_iso15693_3_write_lock_afi_extension_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #14]	@ zero_extendqisi2
	cmp	r3, #0
	ite	eq
	moveq	r0, #13
	movne	r0, #0
	bx	lr
	.size	slix_listener_iso15693_3_write_lock_afi_extension_handler, .-slix_listener_iso15693_3_write_lock_afi_extension_handler
	.section	.text.slix_listener_iso15693_3_read_multi_block_extension_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_iso15693_3_read_multi_block_extension_handler, %function
slix_listener_iso15693_3_read_multi_block_extension_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r4, r6, [r1]
	mov	r5, r0
.L8:
	cmp	r4, r6
	bls	.L12
	movs	r0, #0
	b	.L11
.L12:
	cmp	r4, #79
	bne	.L9
.L10:
	adds	r4, r4, #1
	b	.L8
.L9:
	ldr	r0, [r5, #4]
	uxtb	r2, r4
	movs	r1, #0
	bl	slix_is_block_protected
	cmp	r0, #0
	beq	.L10
	ldrb	r3, [r5, #10]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L10
	movs	r0, #13
.L11:
	pop	{r4, r5, r6, pc}
	.size	slix_listener_iso15693_3_read_multi_block_extension_handler, .-slix_listener_iso15693_3_read_multi_block_extension_handler
	.section	.text.slix_listener_iso15693_3_lock_block_extension_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_iso15693_3_lock_block_extension_handler, %function
slix_listener_iso15693_3_lock_block_extension_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, [r1]
	cmp	r5, #79
	mov	r4, r0
	bne	.L17
.L20:
	movs	r0, #13
.L18:
	pop	{r3, r4, r5, pc}
.L17:
	uxtb	r5, r5
	ldr	r0, [r0, #4]
	mov	r2, r5
	movs	r1, #0
	bl	slix_is_block_protected
	cbz	r0, .L19
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L20
.L19:
	ldr	r0, [r4, #4]
	mov	r2, r5
	movs	r1, #1
	bl	slix_is_block_protected
	cmp	r0, #0
	beq	.L18
	ldrb	r3, [r4, #11]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L20
	movs	r0, #0
	b	.L18
	.size	slix_listener_iso15693_3_lock_block_extension_handler, .-slix_listener_iso15693_3_lock_block_extension_handler
	.section	.text.slix_iso15693_3_read_block_extension_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_iso15693_3_read_block_extension_handler, %function
slix_iso15693_3_read_block_extension_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r1]
	cmp	r2, #79
	push	{r4, lr}
	mov	r4, r0
	bne	.L32
.L34:
	movs	r0, #0
.L33:
	pop	{r4, pc}
.L32:
	ldr	r0, [r0, #4]
	uxtb	r2, r2
	movs	r1, #0
	bl	slix_is_block_protected
	cmp	r0, #0
	beq	.L34
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L34
	movs	r0, #13
	b	.L33
	.size	slix_iso15693_3_read_block_extension_handler, .-slix_iso15693_3_read_block_extension_handler
	.section	.text.slix_listener_iso15693_3_write_block_extension_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_iso15693_3_write_block_extension_handler, %function
slix_listener_iso15693_3_write_block_extension_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, [r1]
	cmp	r5, #79
	mov	r4, r0
	ldr	r0, [r0, #4]
	bne	.L39
	ldr	r3, [r1, #4]
	ldr	r3, [r3]
	cmp	r3, #1
	beq	.L40
.L44:
	ldr	r0, [r4, #4]
	uxtb	r2, r5
	movs	r1, #1
	bl	slix_is_block_protected
	cbnz	r0, .L41
.L42:
	pop	{r3, r4, r5, pc}
.L40:
	bl	slix_is_counter_increment_protected
	cbz	r0, .L43
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cbnz	r3, .L43
.L45:
	movs	r0, #13
	b	.L42
.L43:
	ldr	r0, [r4, #4]
	bl	slix_increment_counter
	movs	r0, #11
	b	.L42
.L39:
	uxtb	r2, r5
	movs	r1, #0
	bl	slix_is_block_protected
	cmp	r0, #0
	beq	.L44
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L44
	b	.L45
.L41:
	ldrb	r3, [r4, #11]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L45
	movs	r0, #0
	b	.L42
	.size	slix_listener_iso15693_3_write_block_extension_handler, .-slix_listener_iso15693_3_write_block_extension_handler
	.section	.text.slix_listener_read_signature_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_read_signature_handler, %function
slix_listener_read_signature_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #16]
	movs	r2, #32
	adds	r1, r1, #8
	bl	bit_buffer_append_bytes
	movs	r0, #0
	pop	{r3, pc}
	.size	slix_listener_read_signature_handler, .-slix_listener_read_signature_handler
	.section	.text.slix_listener_get_nxp_system_info_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_get_nxp_system_info_handler, %function
slix_listener_get_nxp_system_info_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r5, [r0, #4]
	mov	r4, r0
	ldr	r6, [r5]
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
	ldr	r0, [r0, #16]
	bl	bit_buffer_append_byte
	ldrb	r1, [r5, #5]	@ zero_extendqisi2
	ldr	r0, [r4, #16]
	bl	bit_buffer_append_byte
	ldrb	r1, [r6, #16]	@ zero_extendqisi2
	ldrb	r3, [r6, #17]	@ zero_extendqisi2
	lsls	r1, r1, #2
	uxtb	r1, r1
	cbz	r3, .L57
	orr	r1, r1, #1
.L57:
	ldrb	r3, [r5, #6]	@ zero_extendqisi2
	cbz	r3, .L58
	orr	r1, r1, #2
.L58:
	ldrb	r3, [r5, #7]	@ zero_extendqisi2
	cbz	r3, .L59
	orr	r1, r1, #8
.L59:
	ldr	r0, [r4, #16]
	bl	bit_buffer_append_byte
	movs	r2, #4
	ldr	r0, [r4, #16]
	movw	r3, #13695
	add	r1, sp, r2
	str	r3, [sp, #4]
	bl	bit_buffer_append_bytes
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	slix_listener_get_nxp_system_info_handler, .-slix_listener_get_nxp_system_info_handler
	.section	.text.slix_listener_get_random_number_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_get_random_number_handler, %function
slix_listener_get_random_number_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_random_get
	mov	r1, r4
	movs	r2, #2
	strh	r0, [r1, #8]!	@ movhi
	ldr	r0, [r4, #16]
	bl	bit_buffer_append_bytes
	movs	r0, #0
	pop	{r4, pc}
	.size	slix_listener_get_random_number_handler, .-slix_listener_get_random_number_handler
	.section	.text.slix_listener_protect_page_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_protect_page_handler, %function
slix_listener_protect_page_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #2
	push	{r4, lr}
	mov	r3, r0
	bne	.L72
	ldr	r2, [r0, #4]
	ldrb	r0, [r2, #7]	@ zero_extendqisi2
	cbnz	r0, .L76
	ldrb	r4, [r3, #10]	@ zero_extendqisi2
	cbz	r4, .L76
	ldrb	r3, [r3, #11]	@ zero_extendqisi2
	cbz	r3, .L76
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #78
	bhi	.L76
	strb	r3, [r2, #4]
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	strb	r3, [r2, #5]
.L71:
	pop	{r4, pc}
.L72:
	movs	r0, #2
	b	.L71
.L76:
	movs	r0, #4
	b	.L71
	.size	slix_listener_protect_page_handler, .-slix_listener_protect_page_handler
	.section	.text.slix_listener_set_password.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_set_password.part.0, %function
slix_listener_set_password.part.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, [r0, #4]
	mov	r5, r1
	mov	r4, r0
	mov	r0, r7
	mov	r6, r2
	bl	slix_get_type
	mov	r1, r5
	bl	slix_type_supports_password
	cbz	r0, .L81
	ldr	r3, [r4, #4]
	ldrb	r3, [r3, #61]	@ zero_extendqisi2
	cmp	r3, #1
	add	r4, r4, r5
	bne	.L79
	strb	r3, [r4, #10]
.L80:
	movs	r0, #0
.L78:
	pop	{r3, r4, r5, r6, r7, pc}
.L79:
	mov	r1, r5
	mov	r0, r7
	bl	slix_get_password
	cmp	r0, r6
	ite	eq
	moveq	r3, #1
	movne	r3, #0
	strb	r3, [r4, #10]
	beq	.L80
	movs	r0, #5
	b	.L78
.L81:
	movs	r0, #3
	b	.L78
	.size	slix_listener_set_password.part.0, .-slix_listener_set_password.part.0
	.section	.text.slix_listener_enable_privacy_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_enable_privacy_handler, %function
slix_listener_enable_privacy_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #4
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bne	.L85
	ldrh	r2, [r0, #8]
	ldr	r3, [r1]
	add	r2, r2, r2, lsl #16
	eors	r2, r2, r3
	rev	r2, r2
	movs	r1, #2
	bl	slix_listener_set_password.part.0
	mov	r4, r0
	cbnz	r0, .L84
	ldr	r0, [r5, #4]
	movs	r1, #1
	bl	slix_set_privacy_mode
.L84:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L85:
	movs	r4, #2
	b	.L84
	.size	slix_listener_enable_privacy_handler, .-slix_listener_enable_privacy_handler
	.section	.text.slix_listener_write_password_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_write_password_handler, %function
slix_listener_write_password_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #5
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	bne	.L92
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L93
	movs	r4, #0
.L89:
	adds	r4, r4, #1
	cmp	r4, #5
	bne	.L91
	movs	r0, #4
.L96:
	pop	{r4, r5, r6, r7, r8, pc}
.L91:
	asr	r2, r3, r4
	cmp	r2, #1
	bne	.L89
	uxtb	r5, r4
	b	.L88
.L93:
	movs	r5, #0
	mov	r4, r5
.L88:
	ldr	r7, [r6, #4]
	ldr	r8, [r1, #1]	@ unaligned
	mov	r0, r7
	bl	slix_get_type
	mov	r1, r5
	bl	slix_type_supports_password
	cbz	r0, .L94
	add	r4, r4, r6
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cbz	r3, .L95
	mov	r0, r7
	mov	r2, r8
	mov	r1, r5
	bl	slix_set_password
	movs	r0, #0
	strb	r0, [r4, #10]
	b	.L96
.L92:
	movs	r0, #2
	b	.L96
.L94:
	movs	r0, #3
	b	.L96
.L95:
	movs	r0, #5
	b	.L96
	.size	slix_listener_write_password_handler, .-slix_listener_write_password_handler
	.section	.text.slix_listener_set_password_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_set_password_handler, %function
slix_listener_set_password_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #5
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bne	.L103
	ldrb	r3, [r1]	@ zero_extendqisi2
	movs	r5, #0
	cmp	r3, #1
.L109:
	beq	.L99
	adds	r5, r5, #1
	cmp	r5, #5
	bne	.L101
	movs	r4, #4
.L98:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L101:
	asr	r2, r3, r5
	cmp	r2, #1
	b	.L109
.L99:
	ldrh	r2, [r6, #8]
	ldr	r3, [r1, #1]	@ unaligned
	add	r2, r2, r2, lsl #16
	eors	r2, r2, r3
	rev	r2, r2
	uxtb	r1, r5
	mov	r0, r6
	bl	slix_listener_set_password.part.0
	mov	r4, r0
	cmp	r0, #0
	bne	.L98
	cmp	r5, #2
	bne	.L98
	mov	r1, r0
	ldr	r0, [r6, #4]
	bl	slix_set_privacy_mode
	b	.L98
.L103:
	movs	r4, #2
	b	.L98
	.size	slix_listener_set_password_handler, .-slix_listener_set_password_handler
	.section	.text.slix_listener_init_iso15693_3_extensions,"ax",%progbits
	.align	1
	.global	slix_listener_init_iso15693_3_extensions
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_init_iso15693_3_extensions, %function
slix_listener_init_iso15693_3_extensions:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r0
	ldr	r1, .L111
	ldr	r0, [r0]
	bl	iso15693_3_listener_set_extension_handler_table
	movs	r0, #0
	pop	{r3, pc}
.L112:
	.align	2
.L111:
	.word	slix_iso15693_extension_handler_table
	.size	slix_listener_init_iso15693_3_extensions, .-slix_listener_init_iso15693_3_extensions
	.section	.text.slix_listener_process_request,"ax",%progbits
	.align	1
	.global	slix_listener_process_request
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_process_request, %function
slix_listener_process_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	mov	r7, r0
	bhi	.L114
.L117:
	movs	r0, #2
.L115:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L114:
	mov	r0, r5
	bl	bit_buffer_get_data
	ldr	r3, [r4]
	ldrb	r5, [r3, #10]	@ zero_extendqisi2
	mov	r6, r0
	cbz	r5, .L121
	cmp	r7, #10
	bls	.L117
	ldr	r3, [r4, #4]
	adds	r1, r0, #3
	ldr	r0, [r3]
	bl	iso15693_3_is_equal_uid
	cmp	r0, #0
	beq	.L122
	mov	r9, #11
	movs	r5, #8
.L116:
	ldrb	r8, [r6, #1]	@ zero_extendqisi2
	add	r3, r8, #94
	uxtb	r3, r3
	cmp	r3, #27
	bls	.L118
.L119:
	movs	r0, #3
	b	.L115
.L121:
	mov	r9, #3
	b	.L116
.L118:
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	movs	r1, #0
	bl	bit_buffer_append_byte
	sub	r8, r8, #162
	ldr	r3, .L135
	adds	r1, r5, #3
	sub	r2, r7, r9
	ldr	r5, [r3, r8, lsl #2]
	ldrb	r3, [r6]	@ zero_extendqisi2
	add	r1, r1, r6
	mov	r0, r4
	blx	r5
	cmp	r0, #2
	beq	.L117
	cmp	r0, #5
	beq	.L115
	cmp	r0, #3
	beq	.L119
	cbz	r0, .L120
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #16]
	movs	r1, #15
	bl	bit_buffer_append_byte
.L120:
	ldr	r1, [r4, #16]
	ldr	r0, [r4]
	bl	iso15693_3_listener_send_frame
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	slix_process_iso15693_3_error
.L122:
	movs	r0, #6
	b	.L115
.L136:
	.align	2
.L135:
	.word	slix_request_handler_table
	.size	slix_listener_process_request, .-slix_listener_process_request
	.section	.rodata.slix_iso15693_extension_handler_table,"a"
	.align	2
	.type	slix_iso15693_extension_handler_table, %object
	.size	slix_iso15693_extension_handler_table, 60
slix_iso15693_extension_handler_table:
	.word	slix_listener_iso15693_3_inventory_extension_handler
	.word	0
	.word	slix_iso15693_3_read_block_extension_handler
	.word	slix_listener_iso15693_3_write_block_extension_handler
	.word	slix_listener_iso15693_3_lock_block_extension_handler
	.word	slix_listener_iso15693_3_read_multi_block_extension_handler
	.word	slix_listener_iso15693_3_write_multi_block_extension_handler
	.word	0
	.word	0
	.word	slix_listener_iso15693_3_write_lock_afi_extension_handler
	.word	slix_listener_iso15693_3_write_lock_afi_extension_handler
	.word	0
	.word	0
	.word	0
	.word	0
	.section	.rodata.slix_request_handler_table,"a"
	.align	2
	.type	slix_request_handler_table, %object
	.size	slix_request_handler_table, 112
slix_request_handler_table:
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_get_nxp_system_info_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_get_random_number_handler
	.word	slix_listener_set_password_handler
	.word	slix_listener_write_password_handler
	.word	slix_listener_default_handler
	.word	slix_listener_protect_page_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_enable_privacy_handler
	.word	slix_listener_default_handler
	.word	slix_listener_default_handler
	.word	slix_listener_read_signature_handler
