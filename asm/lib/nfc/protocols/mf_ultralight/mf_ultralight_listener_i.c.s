@ Main firmware build of lib/nfc/protocols/mf_ultralight/mf_ultralight_listener_i.c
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
	.file	"mf_ultralight_listener_i.c"
	.text
	.section	.text.mf_ultralight_i2c_page_validator_for_sector0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_page_validator_for_sector0, %function
mf_ultralight_i2c_page_validator_for_sector0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r3, r2, #10
	cmp	r3, #1
	bhi	.L2
	cmp	r0, #233
	bhi	.L3
	cmp	r1, #233
.L9:
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L3:
	subs	r0, r0, #236
	cmp	r0, #1
	bhi	.L8
	subs	r1, r1, #236
	cmp	r1, #1
	b	.L9
.L2:
	cmp	r2, #8
	bne	.L5
	cmp	r0, #226
	bls	.L7
	subs	r0, r0, #232
	cmp	r0, #1
	b	.L9
.L5:
	cmp	r2, #9
	bne	.L8
	orrs	r0, r0, r1
	cmp	r0, #255
	b	.L9
.L7:
	movs	r0, #1
	bx	lr
.L8:
	movs	r0, #0
	bx	lr
	.size	mf_ultralight_i2c_page_validator_for_sector0, .-mf_ultralight_i2c_page_validator_for_sector0
	.section	.text.mf_ultralight_i2c_page_validator_for_sector2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_page_validator_for_sector2, %function
mf_ultralight_i2c_page_validator_for_sector2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	mf_ultralight_i2c_page_validator_for_sector2, .-mf_ultralight_i2c_page_validator_for_sector2
	.section	.text.mf_ultralight_i2c_page_validator_for_sector3,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_page_validator_for_sector3, %function
mf_ultralight_i2c_page_validator_for_sector3:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #248
	cmp	r0, #1
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
	.size	mf_ultralight_i2c_page_validator_for_sector3, .-mf_ultralight_i2c_page_validator_for_sector3
	.section	.text.mf_ultralight_i2c_page_provider_for_sector0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_page_provider_for_sector0, %function
mf_ultralight_i2c_page_provider_for_sector0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r3, r1, #10
	cmp	r3, #1
	bhi	.L13
	cmp	r0, #236
	beq	.L16
	cmp	r0, #237
	bne	.L15
	movs	r0, #235
.L14:
	bx	lr
.L13:
	cmp	r1, #8
	bne	.L15
	cmp	r0, #232
	beq	.L14
	cmp	r0, #233
	beq	.L14
.L15:
	uxtb	r0, r0
	bx	lr
.L16:
	movs	r0, #234
	bx	lr
	.size	mf_ultralight_i2c_page_provider_for_sector0, .-mf_ultralight_i2c_page_provider_for_sector0
	.section	.text.mf_ultralight_i2c_page_provider_for_sector1,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_page_provider_for_sector1, %function
mf_ultralight_i2c_page_provider_for_sector1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #11
	bne	.L21
	adds	r0, r0, #236
.L23:
	uxth	r0, r0
.L22:
	bx	lr
.L21:
	cmp	r1, #9
	bne	.L22
	add	r0, r0, #256
	b	.L23
	.size	mf_ultralight_i2c_page_provider_for_sector1, .-mf_ultralight_i2c_page_provider_for_sector1
	.section	.text.mf_ultralight_i2c_page_provider_for_sector2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_page_provider_for_sector2, %function
mf_ultralight_i2c_page_provider_for_sector2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	mf_ultralight_i2c_page_provider_for_sector2, .-mf_ultralight_i2c_page_provider_for_sector2
	.section	.text.mf_ultralight_i2c_page_provider_for_sector3,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_page_provider_for_sector3, %function
mf_ultralight_i2c_page_provider_for_sector3:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r3, r1, #10
	cmp	r3, #1
	bhi	.L26
	cmp	r0, #248
	beq	.L29
	cmp	r0, #249
	it	eq
	moveq	r0, #235
	bx	lr
.L26:
	sub	r3, r1, #8
	cmp	r3, #1
	bhi	.L27
	cmp	r0, #248
	bne	.L28
	cmp	r1, #8
	movw	r0, #481
	it	eq
	moveq	r0, #227
	bx	lr
.L28:
	cmp	r0, #249
	bne	.L27
	cmp	r1, #8
	ite	ne
	movne	r0, #482
	moveq	r0, #228
	bx	lr
.L29:
	movs	r0, #234
.L27:
	bx	lr
	.size	mf_ultralight_i2c_page_provider_for_sector3, .-mf_ultralight_i2c_page_provider_for_sector3
	.section	.text.mf_ultralight_auth_check_attempts,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_auth_check_attempts, %function
mf_ultralight_auth_check_attempts:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0, #8]
	ldr	r3, [r0, #20]
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	ldrb	r3, [r2, #4]	@ zero_extendqisi2
	subs	r3, r3, #10
	cmp	r3, #1
	and	r0, r0, #7
	ittt	ls
	movls	r3, #1
	lslls	r3, r3, r0
	uxtbls	r0, r3
	ldr	r3, [r2, #2108]
	cmp	r3, r0
	ite	cc
	movcc	r0, #0
	movcs	r0, #1
	bx	lr
	.size	mf_ultralight_auth_check_attempts, .-mf_ultralight_auth_check_attempts
	.section	.text.mf_ultralight_i2c_page_validator_for_sector1,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_page_validator_for_sector1, %function
mf_ultralight_i2c_page_validator_for_sector1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r2, #11
	bne	.L36
	orrs	r0, r0, r1
	cmp	r0, #255
.L41:
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L36:
	cmp	r2, #9
	bne	.L39
	sub	r3, r0, #232
	cmp	r3, #1
	bls	.L40
	cmp	r0, #224
	b	.L41
.L40:
	movs	r0, #1
	bx	lr
.L39:
	movs	r0, #0
	bx	lr
	.size	mf_ultralight_i2c_page_validator_for_sector1, .-mf_ultralight_i2c_page_validator_for_sector1
	.section	.text.mf_ultralight_mirror_read_prepare,"ax",%progbits
	.align	1
	.global	mf_ultralight_mirror_read_prepare
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_mirror_read_prepare, %function
mf_ultralight_mirror_read_prepare:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r1, #4096
	ldrh	r0, [r4, #16]
	bl	mf_ultralight_support_feature
	mov	r7, r0
	cbnz	r0, .L43
.L45:
	movs	r3, #0
	strb	r3, [r4, #64]
.L42:
	pop	{r3, r4, r5, r6, r7, pc}
.L43:
	ldr	r6, [r4, #20]
	cmp	r6, #0
	beq	.L45
	ldr	r3, [r4, #8]
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bl	mf_ultralight_get_config_page_num
	ldrb	r1, [r6]	@ zero_extendqisi2
	subs	r2, r0, #2
	cmp	r1, #127
	uxtb	r2, r2
	lsr	r3, r1, #6
	bls	.L46
	ldrb	r1, [r6, #4]	@ zero_extendqisi2
	lsls	r0, r1, #27
	bpl	.L47
	lsls	r0, r1, #28
	bpl	.L46
	ldrb	r1, [r4, #4]	@ zero_extendqisi2
	cmp	r1, #1
	beq	.L46
.L47:
	subs	r3, r3, #2
	it	ne
	movne	r3, #1
.L46:
	cmp	r3, #0
	beq	.L45
	mov	ip, #0
	movs	r0, #2
.L56:
	cmp	r3, #1
	beq	.L59
	cmp	r3, #2
	itet	ne
	movne	r0, #3
	moveq	r1, #1
	movne	r1, #5
.L55:
	strb	r3, [r4, #68]
	ldrb	lr, [r6, #2]	@ zero_extendqisi2
	cmp	lr, #3
	bls	.L45
	subs	r1, r2, r1
	cmp	lr, r1
	blt	.L50
	bne	.L51
	ldrb	r2, [r6]	@ zero_extendqisi2
	ubfx	r2, r2, #4, #2
	cmp	r2, r0
	bhi	.L45
.L50:
	movs	r2, #1
	strb	r2, [r4, #64]
	ldr	r2, [r4, #20]
	ldrb	r1, [r2]	@ zero_extendqisi2
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	and	r0, r1, #192
	cmp	r0, #128
	ite	eq
	moveq	r0, #15
	movne	r0, #0
	cmp	r5, r2
	bls	.L57
	subs	r5, r5, r2
	ubfx	r1, r1, #4, #2
	rsb	r1, r1, r5, lsl #2
	add	r0, r0, r1
	uxtb	r0, r0
.L57:
	cmp	r3, #1
	ittet	ne
	addne	r3, r3, #-1
	movne	r1, #21
	moveq	r1, #14
	uxtbne	r3, r3
	it	eq
	moveq	r3, #0
	strb	r1, [r4, #66]
	ldr	r1, .L81
	strb	r0, [r4, #65]
	ldrb	r3, [r1, r3]	@ zero_extendqisi2
	adds	r2, r2, #1
	add	r2, r2, r3, lsr #2
	strb	r2, [r4, #67]
	b	.L42
.L59:
	movs	r1, #3
	b	.L55
.L62:
	mov	ip, r7
	movs	r3, #1
	b	.L55
.L51:
	cmp	r3, #3
	mov	r1, r3
	beq	.L62
	cmp	ip, #0
	bne	.L56
	b	.L45
.L82:
	.align	2
.L81:
	.word	CSWTCH.15
	.size	mf_ultralight_mirror_read_prepare, .-mf_ultralight_mirror_read_prepare
	.section	.text.mf_ultralight_mirror_read_handler,"ax",%progbits
	.align	1
	.global	mf_ultralight_mirror_read_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_mirror_read_handler, %function
mf_ultralight_mirror_read_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldrb	r3, [r2, #64]	@ zero_extendqisi2
	mov	r7, r1
	mov	r4, r2
	cbz	r3, .L83
	ldr	r3, [r2, #20]
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	cmp	r2, r0
	bhi	.L83
	ldrb	r1, [r4, #67]	@ zero_extendqisi2
	cmp	r1, r0
	bcc	.L83
	cmp	r2, r0
	it	eq
	ldrbeq	r3, [r3]	@ zero_extendqisi2
	ldrb	r6, [r4, #65]	@ zero_extendqisi2
	ldrb	r8, [r4, #66]	@ zero_extendqisi2
	ldr	r0, [r4, #72]
	ite	eq
	ubfxeq	r5, r3, #4, #2
	movne	r5, #0
	bl	furi_string_get_cstr
	cmp	r6, r8
	bcs	.L86
	mov	r3, r5
	add	r0, r0, r6
.L87:
	ldrb	r2, [r0], #1	@ zero_extendqisi2
	strb	r2, [r7, r3]
	uxtb	r2, r3
	adds	r6, r6, #1
	cmp	r2, #3
	uxtb	r6, r6
	beq	.L86
	cmp	r8, r6
	add	r3, r3, #1
	bne	.L87
.L86:
	strb	r6, [r4, #65]
.L83:
	pop	{r4, r5, r6, r7, r8, pc}
	.size	mf_ultralight_mirror_read_handler, .-mf_ultralight_mirror_read_handler
	.section	.rodata.mf_ultraligt_mirror_format_counter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%02X%02X%02X\000"
	.section	.text.mf_ultraligt_mirror_format_counter,"ax",%progbits
	.align	1
	.global	mf_ultraligt_mirror_format_counter
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultraligt_mirror_format_counter, %function
mf_ultraligt_mirror_format_counter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #8]
	ldr	r3, [r3]
	ldrb	r1, [r3, #10]	@ zero_extendqisi2
	mov	r4, r0
	movs	r3, #1
	add	r1, r3, r1, lsl #1
	ldr	r0, [r0, #72]
	bl	furi_string_left
	ldr	r1, [r4, #8]
	ldrb	r3, [r1, #57]	@ zero_extendqisi2
	ldrb	r2, [r1, #58]	@ zero_extendqisi2
	ldrb	r1, [r1, #56]	@ zero_extendqisi2
	str	r1, [sp]
	ldr	r0, [r4, #72]
	ldr	r1, .L98
	bl	furi_string_cat_printf
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L99:
	.align	2
.L98:
	.word	.LC0
	.size	mf_ultraligt_mirror_format_counter, .-mf_ultraligt_mirror_format_counter
	.section	.rodata.mf_ultralight_mirror_prepare_emulation.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%02X\000"
	.section	.text.mf_ultralight_mirror_prepare_emulation,"ax",%progbits
	.align	1
	.global	mf_ultralight_mirror_prepare_emulation
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_mirror_prepare_emulation, %function
mf_ultralight_mirror_prepare_emulation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r3, [r0, #8]
	ldr	r7, [r0, #72]
	ldr	r5, [r3]
	ldr	r8, .L103
	ldrb	r6, [r5, #10]	@ zero_extendqisi2
	mov	r4, r0
	add	r6, r6, r5
.L101:
	cmp	r5, r6
	bne	.L102
	ldr	r0, [r4, #72]
	movs	r1, #120
	bl	furi_string_push_back
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	mf_ultraligt_mirror_format_counter
.L102:
	ldrb	r2, [r5], #1	@ zero_extendqisi2
	mov	r1, r8
	mov	r0, r7
	bl	furi_string_cat_printf
	b	.L101
.L104:
	.align	2
.L103:
	.word	.LC1
	.size	mf_ultralight_mirror_prepare_emulation, .-mf_ultralight_mirror_prepare_emulation
	.section	.text.mf_ultralight_composite_command_in_progress,"ax",%progbits
	.align	1
	.global	mf_ultralight_composite_command_in_progress
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_composite_command_in_progress, %function
mf_ultralight_composite_command_in_progress:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #80]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
	.size	mf_ultralight_composite_command_in_progress, .-mf_ultralight_composite_command_in_progress
	.section	.text.mf_ultralight_composite_command_run,"ax",%progbits
	.align	1
	.global	mf_ultralight_composite_command_run
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_composite_command_run, %function
mf_ultralight_composite_command_run:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r0, #80]
	mov	r4, r0
	blx	r3
	movs	r3, #0
	strb	r3, [r4, #76]
	str	r3, [r4, #80]
	pop	{r4, pc}
	.size	mf_ultralight_composite_command_run, .-mf_ultralight_composite_command_run
	.section	.text.mf_ultralight_composite_command_reset,"ax",%progbits
	.align	1
	.global	mf_ultralight_composite_command_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_composite_command_reset, %function
mf_ultralight_composite_command_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #80]
	strb	r3, [r0, #76]
	bx	lr
	.size	mf_ultralight_composite_command_reset, .-mf_ultralight_composite_command_reset
	.section	.text.mf_ultralight_composite_command_set_next,"ax",%progbits
	.align	1
	.global	mf_ultralight_composite_command_set_next
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_composite_command_set_next, %function
mf_ultralight_composite_command_set_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #80]
	bx	lr
	.size	mf_ultralight_composite_command_set_next, .-mf_ultralight_composite_command_set_next
	.section	.text.mf_ultralight_single_counter_try_increase,"ax",%progbits
	.align	1
	.global	mf_ultralight_single_counter_try_increase
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_single_counter_try_increase, %function
mf_ultralight_single_counter_try_increase:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r1, #2048
	mov	r4, r0
	ldrh	r0, [r0, #16]
	bl	mf_ultralight_support_feature
	cbz	r0, .L109
	ldr	r3, [r4, #20]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bpl	.L109
	ldrb	r3, [r4, #61]	@ zero_extendqisi2
	cbnz	r3, .L109
	ldr	r2, [r4, #8]
	ldr	r3, [r2, #56]
	mvn	r1, #-16777216
	cmp	r3, r1
	bcs	.L111
	adds	r3, r3, #1
	str	r3, [r2, #56]
	mov	r0, r4
	bl	mf_ultraligt_mirror_format_counter
.L111:
	movs	r3, #1
	strb	r3, [r4, #61]
.L109:
	pop	{r4, pc}
	.size	mf_ultralight_single_counter_try_increase, .-mf_ultralight_single_counter_try_increase
	.section	.text.mf_ultralight_single_counter_try_to_unlock,"ax",%progbits
	.align	1
	.global	mf_ultralight_single_counter_try_to_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_single_counter_try_to_unlock, %function
mf_ultralight_single_counter_try_to_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldrh	r0, [r0, #16]
	mov	r1, #2048
	bl	mf_ultralight_support_feature
	cbz	r0, .L118
	cbnz	r5, .L118
	strb	r5, [r4, #61]
.L118:
	pop	{r3, r4, r5, pc}
	.size	mf_ultralight_single_counter_try_to_unlock, .-mf_ultralight_single_counter_try_to_unlock
	.section	.text.mf_ultralight_i2c_validate_pages,"ax",%progbits
	.align	1
	.global	mf_ultralight_i2c_validate_pages
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_validate_pages, %function
mf_ultralight_i2c_validate_pages:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldrb	r3, [r2, #60]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L124
	ldr	r4, .L125
	ldr	r2, [r2, #8]
	ldr	r3, [r4, r3, lsl #2]
	ldrb	r2, [r2, #4]	@ zero_extendqisi2
	ldr	r4, [sp], #4
	bx	r3
.L124:
	movs	r0, #0
	ldr	r4, [sp], #4
	bx	lr
.L126:
	.align	2
.L125:
	.word	validation_methods
	.size	mf_ultralight_i2c_validate_pages, .-mf_ultralight_i2c_validate_pages
	.section	.text.mf_ultralight_is_i2c_tag,"ax",%progbits
	.align	1
	.global	mf_ultralight_is_i2c_tag
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_is_i2c_tag, %function
mf_ultralight_is_i2c_tag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #8
	cmp	r0, #3
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
	.size	mf_ultralight_is_i2c_tag, .-mf_ultralight_is_i2c_tag
	.section	.text.mf_ultralight_i2c_provide_page_by_requested,"ax",%progbits
	.align	1
	.global	mf_ultralight_i2c_provide_page_by_requested
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_i2c_provide_page_by_requested, %function
mf_ultralight_i2c_provide_page_by_requested:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r1, #60]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L129
	ldr	r2, [r1, #8]
	ldr	r1, .L130
	ldr	r3, [r1, r3, lsl #2]
	ldrb	r1, [r2, #4]	@ zero_extendqisi2
	bx	r3
.L129:
	bx	lr
.L131:
	.align	2
.L130:
	.word	provider_methods
	.size	mf_ultralight_i2c_provide_page_by_requested, .-mf_ultralight_i2c_provide_page_by_requested
	.section	.text.mf_ultralight_static_lock_bytes_prepare,"ax",%progbits
	.align	1
	.global	mf_ultralight_static_lock_bytes_prepare
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_static_lock_bytes_prepare, %function
mf_ultralight_static_lock_bytes_prepare:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	adds	r3, r3, #73
	str	r3, [r0, #24]
	bx	lr
	.size	mf_ultralight_static_lock_bytes_prepare, .-mf_ultralight_static_lock_bytes_prepare
	.section	.text.mf_ultralight_static_lock_bytes_write,"ax",%progbits
	.align	1
	.global	mf_ultralight_static_lock_bytes_write
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_static_lock_bytes_write, %function
mf_ultralight_static_lock_bytes_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r3, [r0]
	lsls	r2, r3, #31
	itt	mi
	bicmi	r1, r1, #8
	uxthmi	r1, r1
	lsls	r2, r3, #30
	itt	mi
	bicmi	r1, r1, #1008
	uxthmi	r1, r1
	lsls	r2, r3, #29
	it	mi
	ubfxmi	r1, r1, #0, #10
	orrs	r1, r1, r3
	strh	r1, [r0]	@ movhi
	bx	lr
	.size	mf_ultralight_static_lock_bytes_write, .-mf_ultralight_static_lock_bytes_write
	.section	.text.mf_ultralight_static_lock_check_page,"ax",%progbits
	.align	1
	.global	mf_ultralight_static_lock_check_page
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_static_lock_check_page, %function
mf_ultralight_static_lock_check_page:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r3, r1, #3
	cmp	r3, #12
	ittte	ls
	ldrhls	r0, [r0]
	lsrls	r0, r0, r1
	andls	r0, r0, #1
	movhi	r0, #0
	bx	lr
	.size	mf_ultralight_static_lock_check_page, .-mf_ultralight_static_lock_check_page
	.section	.text.mf_ultralight_capability_container_write,"ax",%progbits
	.align	1
	.global	mf_ultralight_capability_container_write
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_capability_container_write, %function
mf_ultralight_capability_container_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	subs	r3, r0, #1
	subs	r1, r1, #1
	adds	r0, r0, #3
.L150:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	ldrb	r4, [r1, #1]!	@ zero_extendqisi2
	cmp	r3, r0
	orr	r2, r2, r4
	strb	r2, [r3]
	bne	.L150
	pop	{r4, pc}
	.size	mf_ultralight_capability_container_write, .-mf_ultralight_capability_container_write
	.section	.text.mf_ultralight_dynamic_lock_bytes_prepare,"ax",%progbits
	.align	1
	.global	mf_ultralight_dynamic_lock_bytes_prepare
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_dynamic_lock_bytes_prepare, %function
mf_ultralight_dynamic_lock_bytes_prepare:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r1, #16384
	mov	r4, r0
	ldrh	r0, [r0, #16]
	bl	mf_ultralight_support_feature
	mov	r3, r0
	cbz	r0, .L153
	ldr	r3, [r4, #8]
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	cmp	r0, #8
	beq	.L156
	cmp	r0, #9
	beq	.L157
	bl	mf_ultralight_get_config_page_num
	subs	r3, r0, #1
	uxth	r3, r3
.L154:
	ldr	r2, [r4, #8]
	lsls	r3, r3, #2
	adds	r3, r3, #63
	add	r3, r3, r2
.L153:
	str	r3, [r4, #28]
	pop	{r4, pc}
.L156:
	movs	r3, #226
	b	.L154
.L157:
	mov	r3, #480
	b	.L154
	.size	mf_ultralight_dynamic_lock_bytes_prepare, .-mf_ultralight_dynamic_lock_bytes_prepare
	.section	.text.mf_ultralight_is_page_dynamic_lock,"ax",%progbits
	.align	1
	.global	mf_ultralight_is_page_dynamic_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_is_page_dynamic_lock, %function
mf_ultralight_is_page_dynamic_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	ldrh	r0, [r0, #16]
	mov	r1, #16384
	bl	mf_ultralight_support_feature
	cbz	r0, .L159
	ldrb	r3, [r5, #60]	@ zero_extendqisi2
	add	r4, r4, r3, lsl #8
	ldr	r3, [r5, #8]
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	cmp	r0, #8
	uxth	r4, r4
	beq	.L161
	cmp	r0, #9
	beq	.L162
	bl	mf_ultralight_get_config_page_num
	subs	r0, r0, #1
	uxth	r0, r0
.L160:
	subs	r3, r4, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L159:
	pop	{r3, r4, r5, pc}
.L161:
	movs	r0, #226
	b	.L160
.L162:
	mov	r0, #480
	b	.L160
	.size	mf_ultralight_is_page_dynamic_lock, .-mf_ultralight_is_page_dynamic_lock
	.section	.text.mf_ultralight_dynamic_lock_bytes_write,"ax",%progbits
	.align	1
	.global	mf_ultralight_dynamic_lock_bytes_write
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_dynamic_lock_bytes_write, %function
mf_ultralight_dynamic_lock_bytes_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r3, #1
	ldr	r6, [r0]
	bic	r1, r1, #-16777216
	movs	r4, #16
	mov	r5, r3
.L168:
	lsl	r2, r5, r4
	tst	r2, r6
	beq	.L167
	subs	r2, r3, #1
	lsl	r2, r5, r2
	lsl	r7, r5, r3
	orrs	r2, r2, r7
	bic	r1, r1, r2
.L167:
	adds	r4, r4, #1
	cmp	r4, #24
	add	r3, r3, #2
	bne	.L168
	orrs	r1, r1, r6
	str	r1, [r0]
	pop	{r4, r5, r6, r7, pc}
	.size	mf_ultralight_dynamic_lock_bytes_write, .-mf_ultralight_dynamic_lock_bytes_write
	.section	.text.mf_ultralight_dynamic_lock_check_page,"ax",%progbits
	.align	1
	.global	mf_ultralight_dynamic_lock_check_page
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_dynamic_lock_check_page, %function
mf_ultralight_dynamic_lock_check_page:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, [r0, #8]
	mov	r6, r0
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	cmp	r0, #9
	mov	r4, r1
	beq	.L181
	cmp	r0, #11
	beq	.L182
	cmp	r0, #8
	beq	.L183
	bl	mf_ultralight_get_config_page_num
	subs	r5, r0, #2
	uxth	r5, r5
.L174:
	ldrh	r0, [r6, #16]
	ldrb	r7, [r6, #60]	@ zero_extendqisi2
	mov	r1, #16384
	bl	mf_ultralight_support_feature
	cbz	r0, .L175
	add	r1, r4, r7, lsl #8
	uxth	r1, r1
	cmp	r1, #15
	bls	.L185
	cmp	r1, r5
	bhi	.L185
	ldr	r3, [r6, #8]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	subs	r3, r3, #4
	cmp	r3, #7
	bhi	.L176
	tbb	[pc, r3]
.L178:
	.byte	(.L180-.L178)/2
	.byte	(.L180-.L178)/2
	.byte	(.L186-.L178)/2
	.byte	(.L186-.L178)/2
	.byte	(.L186-.L178)/2
	.byte	(.L177-.L178)/2
	.byte	(.L186-.L178)/2
	.byte	(.L177-.L178)/2
	.p2align 1
.L181:
	movw	r5, #479
	b	.L174
.L182:
	movw	r5, #511
	b	.L174
.L183:
	movs	r5, #225
	b	.L174
.L180:
	movs	r3, #2
.L179:
	ldr	r2, [r6, #28]
	ldrh	r0, [r2]
	subs	r1, r1, #16
	udiv	r1, r1, r3
	uxtb	r1, r1
	lsrs	r0, r0, r1
	and	r0, r0, #1
.L175:
	pop	{r3, r4, r5, r6, r7, pc}
.L177:
	movs	r3, #32
	b	.L179
.L176:
	movs	r3, #1
	b	.L179
.L186:
	movs	r3, #16
	b	.L179
.L185:
	movs	r0, #0
	b	.L175
	.size	mf_ultralight_dynamic_lock_check_page, .-mf_ultralight_dynamic_lock_check_page
	.section	.text.mf_ultralight_auth_limit_check_and_update,"ax",%progbits
	.align	1
	.global	mf_ultralight_auth_limit_check_and_update
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_auth_limit_check_and_update, %function
mf_ultralight_auth_limit_check_and_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #20]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	ands	r3, r3, #7
	push	{r4, lr}
	mov	r4, r0
	beq	.L193
	bl	mf_ultralight_auth_check_attempts
	cbnz	r0, .L191
	ldr	r3, [r4, #8]
	cbnz	r1, .L192
	ldr	r0, [r3, #2108]
	adds	r0, r0, #1
.L192:
	str	r0, [r3, #2108]
	mov	r0, r4
	pop	{r4, lr}
	b	mf_ultralight_auth_check_attempts
.L193:
	mov	r0, r3
.L191:
	pop	{r4, pc}
	.size	mf_ultralight_auth_limit_check_and_update, .-mf_ultralight_auth_limit_check_and_update
	.section	.text.mf_ultralight_auth_check_password,"ax",%progbits
	.align	1
	.global	mf_ultralight_auth_check_password
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_auth_check_password, %function
mf_ultralight_auth_check_password:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #4
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	mf_ultralight_auth_check_password, .-mf_ultralight_auth_check_password
	.section	.text.mf_ultralight_common_check_access,"ax",%progbits
	.align	1
	.global	mf_ultralight_common_check_access
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_common_check_access, %function
mf_ultralight_common_check_access:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrb	r5, [r0, #4]	@ zero_extendqisi2
	ldr	r4, [r0, #20]
	cmp	r5, #1
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	beq	.L197
	ldrb	r4, [r4, #3]	@ zero_extendqisi2
	cmp	r4, r1
	bhi	.L197
	lsls	r1, r3, #24
	bmi	.L202
	subs	r0, r2, #1
	it	ne
	movne	r0, #1
.L198:
	pop	{r4, r5, pc}
.L197:
	lsls	r3, r3, #25
	bpl	.L201
	cmp	r2, #1
	bne	.L201
	ldr	r3, [r0, #8]
	ldrh	r0, [r3, #2106]
	subs	r0, r0, #4
	uxth	r0, r0
	cmp	r1, r0
	beq	.L202
	adds	r0, r0, #1
	subs	r0, r0, r1
	it	ne
	movne	r0, #1
	b	.L198
.L201:
	movs	r0, #1
	b	.L198
.L202:
	movs	r0, #0
	b	.L198
	.size	mf_ultralight_common_check_access, .-mf_ultralight_common_check_access
	.section	.text.mf_ultralight_c_check_access,"ax",%progbits
	.align	1
	.global	mf_ultralight_c_check_access
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_c_check_access, %function
mf_ultralight_c_check_access:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #43
	mov	r2, r0
	mov	r0, r3
	bhi	.L208
	ldrb	r3, [r2, #231]	@ zero_extendqisi2
	subs	r2, r3, #3
	cmp	r2, #44
	bhi	.L209
	cmp	r0, #1
	beq	.L207
	cmp	r3, r1
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	bx	lr
.L208:
	movs	r0, #0
	bx	lr
.L209:
	movs	r0, #1
.L207:
	bx	lr
	.size	mf_ultralight_c_check_access, .-mf_ultralight_c_check_access
	.section	.rodata.CSWTCH.15,"a"
	.type	CSWTCH.15, %object
	.size	CSWTCH.15, 3
CSWTCH.15:
	.byte	14
	.byte	6
	.byte	21
	.global	provider_methods
	.section	.rodata.provider_methods,"a"
	.align	2
	.type	provider_methods, %object
	.size	provider_methods, 16
provider_methods:
	.word	mf_ultralight_i2c_page_provider_for_sector0
	.word	mf_ultralight_i2c_page_provider_for_sector1
	.word	mf_ultralight_i2c_page_provider_for_sector2
	.word	mf_ultralight_i2c_page_provider_for_sector3
	.global	validation_methods
	.section	.rodata.validation_methods,"a"
	.align	2
	.type	validation_methods, %object
	.size	validation_methods, 16
validation_methods:
	.word	mf_ultralight_i2c_page_validator_for_sector0
	.word	mf_ultralight_i2c_page_validator_for_sector1
	.word	mf_ultralight_i2c_page_validator_for_sector2
	.word	mf_ultralight_i2c_page_validator_for_sector3
