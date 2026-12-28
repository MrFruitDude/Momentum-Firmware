@ Main firmware build of lib/nfc/helpers/nfc_data_generator.c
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
	.file	"nfc_data_generator.c"
	.text
	.section	.text.nfc_generate_mf_classic,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_classic, %function
nfc_generate_mf_classic:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	sub	sp, sp, #36
	mov	r4, r1
	mov	r6, r2
	str	r0, [sp, #12]
	bl	mf_classic_alloc
	movs	r3, #4
	mov	r5, r0
	subs	r1, r4, #1
	add	r0, sp, #21
	strb	r3, [sp, #20]
	bl	furi_hal_random_fill_buf
	ldrb	r3, [sp, #23]	@ zero_extendqisi2
	mov	r2, r4
	orr	r3, r3, #1
	add	r1, sp, #20
	mov	r0, r5
	strb	r3, [sp, #23]
	bl	mf_classic_set_uid
	subs	r1, r4, #7
	rsbs	r3, r1, #0
	adcs	r3, r3, r1
	cmp	r6, #1
	ldr	r2, [r5]
	lsl	r3, r3, #6
	bne	.L2
	orr	r3, r3, #4
	movs	r0, #8
.L3:
	movs	r1, #0
	add	fp, r5, #56
	strb	r1, [r2, #12]
	strb	r3, [r2, #11]
	strb	r0, [r2, #13]
	strb	r4, [r2, #10]
	mov	r0, r5
	mov	r2, fp
	strb	r6, [r5, #4]
	bl	mf_classic_set_block_read
	mov	r0, r6
	bl	mf_classic_get_total_block_num
	vldr.64	d8, .L15	@ int
	mov	r10, r0
	add	r9, r5, #72
	movs	r7, #1
.L5:
	cmp	r7, r10
	bcc	.L9
	ldr	r3, [r5]
	cmp	r4, #4
	ldrb	r0, [r3, #13]	@ zero_extendqisi2
	ldrb	r1, [r3, #11]	@ zero_extendqisi2
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	beq	.L10
	cmp	r4, #7
	it	eq
	moveq	r4, #6
.L10:
	add	r3, fp, r4
	strb	r0, [r3, #1]
	adds	r0, r4, #4
	uxtb	r0, r0
	cmp	r0, #15
	strb	r1, [r3, #2]
	strb	r2, [r3, #3]
	mov	r1, #255
	rsb	r2, r0, #16
	it	hi
	movhi	r2, #1
	add	r0, r0, fp
	bl	memset
	ldr	r0, [sp, #12]
	strb	r6, [r5, #4]
	mov	r2, r5
	movs	r1, #7
	bl	nfc_device_set_data
	mov	r0, r5
	bl	mf_classic_free
	add	sp, sp, #36
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L2:
	cmp	r6, #2
	ittee	eq
	orreq	r3, r3, #2
	moveq	r0, #24
	orrne	r3, r3, #8
	movne	r0, #9
	b	.L3
.L9:
	uxtb	r8, r7
	mov	r0, r8
	bl	mf_classic_is_sector_trailer
	mov	r1, r0
	cbz	r0, .L6
	movs	r3, #16
	mla	r2, r3, r8, r5
	adds	r2, r2, #56
	movs	r3, #7
	strb	r3, [r2, #7]
	movs	r3, #128
	movs	r1, #255
	strb	r3, [r2, #8]
	movs	r3, #105
	strb	r3, [r2, #9]
	strb	r1, [r2, #6]
	subs	r3, r2, #1
	adds	r0, r2, #5
.L7:
	strb	r1, [r3, #1]!
	cmp	r0, r3
	strb	r1, [r3, #10]
	bne	.L7
	mov	r1, r8
	mov	r0, r5
	bl	mf_classic_set_block_read
	mov	r0, r8
	bl	mf_classic_get_sector_by_block
	movs	r2, #0
	mov	r1, r0
	vstr.64	d8, [sp]	@ int
	mov	r0, r5
	bl	mf_classic_set_key_found
	mov	r0, r8
	bl	mf_classic_get_sector_by_block
	vstr.64	d8, [sp]	@ int
	mov	r1, r0
	movs	r2, #1
	mov	r0, r5
	bl	mf_classic_set_key_found
.L8:
	mov	r2, r9
	mov	r1, r8
	mov	r0, r5
	adds	r7, r7, #1
	bl	mf_classic_set_block_read
	uxth	r7, r7
	add	r9, r9, #16
	b	.L5
.L6:
	movs	r2, #16
	mov	r0, r9
	bl	memset
	b	.L8
.L16:
	.align	3
.L15:
	.word	-1
	.word	65535
	.size	nfc_generate_mf_classic, .-nfc_generate_mf_classic
	.section	.text.nfc_generate_mf_classic_4k_7b_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_classic_4k_7b_uid, %function
nfc_generate_mf_classic_4k_7b_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #2
	movs	r1, #7
	b	nfc_generate_mf_classic
	.size	nfc_generate_mf_classic_4k_7b_uid, .-nfc_generate_mf_classic_4k_7b_uid
	.section	.text.nfc_generate_mf_classic_4k_4b_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_classic_4k_4b_uid, %function
nfc_generate_mf_classic_4k_4b_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #2
	movs	r1, #4
	b	nfc_generate_mf_classic
	.size	nfc_generate_mf_classic_4k_4b_uid, .-nfc_generate_mf_classic_4k_4b_uid
	.section	.text.nfc_generate_mf_classic_1k_7b_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_classic_1k_7b_uid, %function
nfc_generate_mf_classic_1k_7b_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #1
	movs	r1, #7
	b	nfc_generate_mf_classic
	.size	nfc_generate_mf_classic_1k_7b_uid, .-nfc_generate_mf_classic_1k_7b_uid
	.section	.text.nfc_generate_mf_classic_1k_4b_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_classic_1k_4b_uid, %function
nfc_generate_mf_classic_1k_4b_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #1
	movs	r1, #4
	b	nfc_generate_mf_classic
	.size	nfc_generate_mf_classic_1k_4b_uid, .-nfc_generate_mf_classic_1k_4b_uid
	.section	.text.nfc_generate_mf_classic_mini,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_classic_mini, %function
nfc_generate_mf_classic_mini:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	movs	r1, #4
	b	nfc_generate_mf_classic
	.size	nfc_generate_mf_classic_mini, .-nfc_generate_mf_classic_mini
	.section	.text.nfc_generate_mf_ul_common,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_ul_common, %function
nfc_generate_mf_ul_common:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0]
	movs	r5, #7
	mov	r4, r0
	strb	r5, [r3, #10]
	add	r0, sp, #1
	movs	r3, #4
	movs	r1, #6
	strb	r3, [sp]
	bl	furi_hal_random_fill_buf
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [sp, #3]
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	and	r3, r3, #15
	orn	r3, r3, #127
	mov	r2, r5
	mov	r1, sp
	mov	r0, r4
	strb	r3, [sp, #6]
	bl	mf_ultralight_set_uid
	ldr	r3, [r4]
	movs	r2, #68
	strb	r2, [r3, #11]
	movs	r2, #0
	strb	r2, [r3, #12]
	strb	r2, [r3, #13]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	nfc_generate_mf_ul_common, .-nfc_generate_mf_ul_common
	.section	.text.nfc_generate_ntag_i2c_common,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag_i2c_common, %function
nfc_generate_ntag_i2c_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r6, .L24
	mov	r4, r0
	mov	r7, r2
	mov	r5, r1
	bl	nfc_generate_mf_ul_common
	ldr	r3, [r6]	@ unaligned
	str	r3, [r4, #5]	@ unaligned
	mov	r0, r4
	ldr	r3, [r6, #4]	@ unaligned
	strb	r5, [r4, #4]
	str	r3, [r4, #9]	@ unaligned
	strh	r7, [r4, #2106]	@ movhi
	strh	r7, [r4, #2104]	@ movhi
	ldr	r7, [r0], #63
	ldrb	r2, [r7, #10]	@ zero_extendqisi2
	mov	r1, r7
	bl	memcpy
	ldrb	r3, [r7, #13]	@ zero_extendqisi2
	strb	r3, [r4, #70]
	ldrb	r3, [r7, #11]	@ zero_extendqisi2
	strb	r3, [r4, #71]
	ldrb	r3, [r7, #12]	@ zero_extendqisi2
	strb	r3, [r4, #72]
	subs	r5, r5, #8
	ldr	r3, .L24+4
	ldr	r2, [r6, #8]	@ unaligned
	uxtb	r5, r5
	ldrh	r1, [r3, r5, lsl #1]
	ldr	r3, .L24+8
	ldrh	r3, [r3, r5, lsl #1]
	adds	r3, r3, #14
	add	r3, r4, r3, lsl #2
	str	r2, [r3, #7]	@ unaligned
	ldr	r2, [r6, #12]	@ unaligned
	str	r2, [r3, #11]	@ unaligned
	add	r3, r1, #14
	add	r4, r4, r3, lsl #2
	ldr	r3, [r6, #8]	@ unaligned
	str	r3, [r4, #7]	@ unaligned
	str	r2, [r4, #11]	@ unaligned
	pop	{r3, r4, r5, r6, r7, pc}
.L25:
	.align	2
.L24:
	.word	.LANCHOR0
	.word	CSWTCH.17
	.word	CSWTCH.16
	.size	nfc_generate_ntag_i2c_common, .-nfc_generate_ntag_i2c_common
	.section	.text.nfc_generate_ntag_i2c_plus_2k,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag_i2c_plus_2k, %function
nfc_generate_ntag_i2c_plus_2k:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	mov	r2, #492
	mov	r4, r0
	movs	r1, #11
	bl	nfc_generate_ntag_i2c_common
	movs	r3, #255
	strb	r3, [r4, #974]
	mov	r3, #-1
	str	r3, [r4, #979]	@ unaligned
	movw	r3, #5378
	mov	r0, r5
	strh	r3, [r4, #10]	@ movhi
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
	.size	nfc_generate_ntag_i2c_plus_2k, .-nfc_generate_ntag_i2c_plus_2k
	.section	.text.nfc_generate_ntag_i2c_2k,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag_i2c_2k, %function
nfc_generate_ntag_i2c_2k:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movw	r2, #485
	mov	r4, r0
	movs	r1, #9
	bl	nfc_generate_ntag_i2c_common
	movw	r3, #5377
	strh	r3, [r4, #10]	@ movhi
	ldr	r3, .L28
	ldr	r2, [r3, #16]	@ unaligned
	str	r2, [r4, #75]	@ unaligned
	ldrh	r2, [r3, #20]	@ unaligned
	ldrb	r3, [r3, #22]	@ zero_extendqisi2
	strb	r3, [r4, #81]
	movs	r3, #234
	strh	r2, [r4, #79]	@ unaligned
	mov	r0, r5
	strb	r3, [r4, #77]
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
.L29:
	.align	2
.L28:
	.word	.LANCHOR0
	.size	nfc_generate_ntag_i2c_2k, .-nfc_generate_ntag_i2c_2k
	.section	.text.nfc_generate_ntag_i2c_1k,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag_i2c_1k, %function
nfc_generate_ntag_i2c_1k:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r2, #231
	mov	r4, r0
	movs	r1, #8
	bl	nfc_generate_ntag_i2c_common
	movw	r3, #4865
	strh	r3, [r4, #10]	@ movhi
	ldr	r3, .L31
	ldr	r2, [r3, #16]	@ unaligned
	str	r2, [r4, #75]	@ unaligned
	ldrh	r2, [r3, #20]	@ unaligned
	ldrb	r3, [r3, #22]	@ zero_extendqisi2
	strb	r3, [r4, #81]
	movs	r3, #109
	strh	r2, [r4, #79]	@ unaligned
	mov	r0, r5
	strb	r3, [r4, #77]
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
.L32:
	.align	2
.L31:
	.word	.LANCHOR0
	.size	nfc_generate_ntag_i2c_1k, .-nfc_generate_ntag_i2c_1k
	.section	.text.nfc_generate_mf_ul_with_config_common,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_ul_with_config_common, %function
nfc_generate_mf_ul_with_config_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	bl	nfc_generate_mf_ul_common
	subs	r3, r5, #4
	uxth	r3, r3
	add	r2, r4, r3, lsl #2
	movs	r1, #4
	strh	r5, [r4, #2106]	@ movhi
	strh	r5, [r4, #2104]	@ movhi
	strb	r1, [r2, #63]
	movs	r1, #255
	strb	r1, [r2, #66]
	cmp	r5, #20
	mov	r1, #5
	strb	r1, [r2, #68]
	add	r2, r4, r5, lsl #2
	it	ne
	addne	r4, r4, r3, lsl #2
	mov	r1, #-1
	it	ne
	movne	r3, #189
	str	r1, [r2, #55]	@ unaligned
	it	ne
	strbne	r3, [r4, #62]
	pop	{r3, r4, r5, pc}
	.size	nfc_generate_mf_ul_with_config_common, .-nfc_generate_mf_ul_with_config_common
	.section	.text.nfc_generate_ntag216,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag216, %function
nfc_generate_ntag216:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r1, #231
	mov	r4, r0
	bl	nfc_generate_mf_ul_with_config_common
	movs	r3, #72
	strb	r3, [r4, #72]
	ldr	r3, .L39
	ldr	r2, [r3, #23]	@ unaligned
	str	r2, [r4, #4]	@ unaligned
	ldr	r2, [r3, #27]	@ unaligned
	str	r2, [r4, #8]	@ unaligned
	ldrb	r2, [r3, #31]	@ zero_extendqisi2
	strb	r2, [r4, #12]
	movs	r2, #19
	strb	r2, [r4, #11]
	movs	r2, #225
	strb	r2, [r4, #75]
	movw	r2, #27920
	strh	r2, [r4, #76]	@ movhi
	ldrh	r2, [r3, #32]	@ unaligned
	ldrb	r3, [r3, #34]	@ zero_extendqisi2
	strh	r2, [r4, #79]	@ unaligned
	mov	r0, r5
	strb	r3, [r4, #81]
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
.L40:
	.align	2
.L39:
	.word	.LANCHOR0
	.size	nfc_generate_ntag216, .-nfc_generate_ntag216
	.section	.text.nfc_generate_mf_ul_ev1_common,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_ul_ev1_common, %function
nfc_generate_mf_ul_ev1_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	nfc_generate_mf_ul_with_config_common
	ldr	r2, .L42
	ldr	r3, [r2, #35]	@ unaligned
	str	r3, [r4, #5]	@ unaligned
	ldr	r3, [r2, #39]	@ unaligned
	str	r3, [r4, #9]	@ unaligned
	movw	r3, #48573
	strh	r3, [r4, #60]	@ movhi
	movs	r3, #189
	strb	r3, [r4, #62]
	pop	{r4, pc}
.L43:
	.align	2
.L42:
	.word	.LANCHOR0
	.size	nfc_generate_mf_ul_ev1_common, .-nfc_generate_mf_ul_ev1_common
	.section	.text.nfc_generate_mf_ul_h21,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_ul_h21, %function
nfc_generate_mf_ul_h21:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r1, #41
	mov	r4, r0
	bl	nfc_generate_mf_ul_ev1_common
	movs	r3, #4
	strb	r3, [r4, #4]
	movs	r3, #2
	strb	r3, [r4, #8]
	movs	r3, #14
	mov	r0, r5
	strb	r3, [r4, #11]
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
	.size	nfc_generate_mf_ul_h21, .-nfc_generate_mf_ul_h21
	.section	.text.nfc_generate_mf_ul_21,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_ul_21, %function
nfc_generate_mf_ul_21:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r1, #41
	mov	r4, r0
	bl	nfc_generate_mf_ul_ev1_common
	movs	r3, #4
	strb	r3, [r4, #4]
	movs	r3, #1
	strb	r3, [r4, #8]
	movs	r3, #14
	strb	r3, [r4, #11]
	movs	r3, #0
	mov	r0, r5
	strb	r3, [r4, #211]
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
	.size	nfc_generate_mf_ul_21, .-nfc_generate_mf_ul_21
	.section	.text.nfc_generate_mf_ul_h11,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_ul_h11, %function
nfc_generate_mf_ul_h11:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r1, #20
	mov	r4, r0
	bl	nfc_generate_mf_ul_ev1_common
	movs	r3, #3
	strb	r3, [r4, #4]
	movs	r3, #2
	strb	r3, [r4, #8]
	movs	r3, #11
	mov	r0, r5
	strb	r3, [r4, #11]
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
	.size	nfc_generate_mf_ul_h11, .-nfc_generate_mf_ul_h11
	.section	.text.nfc_generate_mf_ul_11,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_ul_11, %function
nfc_generate_mf_ul_11:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r1, #20
	mov	r4, r0
	bl	nfc_generate_mf_ul_ev1_common
	movs	r3, #3
	strb	r3, [r4, #4]
	movs	r3, #1
	strb	r3, [r4, #8]
	movs	r3, #11
	strb	r3, [r4, #11]
	movs	r3, #0
	mov	r0, r5
	strb	r3, [r4, #127]
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
	.size	nfc_generate_mf_ul_11, .-nfc_generate_mf_ul_11
	.section	.text.nfc_generate_ntag203,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag203, %function
nfc_generate_ntag203:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	mov	r4, r0
	bl	nfc_generate_mf_ul_common
	movs	r3, #1
	strb	r3, [r4, #4]
	mov	r3, #2752554
	str	r3, [r4, #2104]
	movs	r3, #72
	strb	r3, [r4, #72]
	ldr	r3, .L49
	ldr	r3, [r3]	@ unaligned
	str	r3, [r4, #75]	@ unaligned
	mov	r0, r5
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
.L50:
	.align	2
.L49:
	.word	default_data_ntag203
	.size	nfc_generate_ntag203, .-nfc_generate_ntag203
	.section	.text.nfc_generate_mf_ul_orig,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_mf_ul_orig, %function
nfc_generate_mf_ul_orig:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	mov	r4, r0
	bl	nfc_generate_mf_ul_common
	movs	r3, #0
	strb	r3, [r4, #4]
	mov	r3, #1048592
	str	r3, [r4, #2104]
	mov	r3, #-1
	mov	r0, r5
	str	r3, [r4, #79]	@ unaligned
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
	.size	nfc_generate_mf_ul_orig, .-nfc_generate_mf_ul_orig
	.section	.text.nfc_generate_ntag_i2c_plus_1k,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag_i2c_plus_1k, %function
nfc_generate_ntag_i2c_plus_1k:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r2, #236
	mov	r4, r0
	movs	r1, #10
	bl	nfc_generate_ntag_i2c_common
	movs	r3, #255
	strb	r3, [r4, #974]
	mov	r3, #-1
	str	r3, [r4, #979]	@ unaligned
	movw	r3, #4866
	mov	r0, r5
	strh	r3, [r4, #10]	@ movhi
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
	.size	nfc_generate_ntag_i2c_plus_1k, .-nfc_generate_ntag_i2c_plus_1k
	.section	.text.nfc_generate_ntag213,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag213, %function
nfc_generate_ntag213:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r1, #45
	mov	r4, r0
	bl	nfc_generate_mf_ul_with_config_common
	movs	r3, #72
	strb	r3, [r4, #72]
	ldr	r3, .L54
	ldr	r2, [r3, #43]	@ unaligned
	str	r2, [r4, #4]	@ unaligned
	ldr	r2, [r3, #47]	@ unaligned
	str	r2, [r4, #8]	@ unaligned
	ldrb	r2, [r3, #51]	@ zero_extendqisi2
	strb	r2, [r4, #12]
	movs	r2, #15
	strb	r2, [r4, #11]
	movs	r2, #225
	strb	r2, [r4, #75]
	movw	r2, #4624
	strh	r2, [r4, #76]	@ movhi
	ldr	r2, [r3, #52]	@ unaligned
	str	r2, [r4, #79]	@ unaligned
	ldr	r2, [r3, #56]	@ unaligned
	str	r2, [r4, #83]	@ unaligned
	mov	r0, r5
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
.L55:
	.align	2
.L54:
	.word	.LANCHOR0
	.size	nfc_generate_ntag213, .-nfc_generate_ntag213
	.section	.text.nfc_generate_ntag215,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_generate_ntag215, %function
nfc_generate_ntag215:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	mf_ultralight_alloc
	movs	r1, #135
	mov	r4, r0
	bl	nfc_generate_mf_ul_with_config_common
	movs	r3, #72
	strb	r3, [r4, #72]
	ldr	r3, .L57
	ldr	r2, [r3, #60]	@ unaligned
	str	r2, [r4, #4]	@ unaligned
	ldr	r2, [r3, #64]	@ unaligned
	str	r2, [r4, #8]	@ unaligned
	ldrb	r2, [r3, #68]	@ zero_extendqisi2
	strb	r2, [r4, #12]
	movs	r2, #17
	strb	r2, [r4, #11]
	movs	r2, #225
	strb	r2, [r4, #75]
	movw	r2, #15888
	strh	r2, [r4, #76]	@ movhi
	ldrh	r2, [r3, #32]	@ unaligned
	ldrb	r3, [r3, #34]	@ zero_extendqisi2
	strh	r2, [r4, #79]	@ unaligned
	mov	r0, r5
	strb	r3, [r4, #81]
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_ultralight_free
.L58:
	.align	2
.L57:
	.word	.LANCHOR0
	.size	nfc_generate_ntag215, .-nfc_generate_ntag215
	.section	.text.nfc_data_generator_get_name,"ax",%progbits
	.align	1
	.global	nfc_data_generator_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_data_generator_get_name, %function
nfc_data_generator_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #17
	push	{r3, lr}
	bls	.L60
	mov	ip, #2
	.syntax unified
	sukima861:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	ldr	r3, .L61
	ldr	r0, [r3, r0, lsl #3]
	pop	{r3, pc}
.L62:
	.align	2
.L61:
	.word	nfc_data_generator
	.size	nfc_data_generator_get_name, .-nfc_data_generator_get_name
	.section	.text.nfc_data_generator_fill_data,"ax",%progbits
	.align	1
	.global	nfc_data_generator_fill_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_data_generator_fill_data, %function
nfc_data_generator_fill_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	cmp	r3, #17
	push	{r4, lr}
	mov	r0, r1
	bls	.L64
.L66:
	mov	ip, #2
	.syntax unified
	sukima892:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	cmp	r1, #0
	beq	.L66
	ldr	r2, .L67
	add	r3, r2, r3, lsl #3
	pop	{r4, lr}
	ldr	r3, [r3, #4]
	bx	r3	@ indirect register sibling call
.L68:
	.align	2
.L67:
	.word	nfc_data_generator
	.size	nfc_data_generator_fill_data, .-nfc_data_generator_fill_data
	.section	.rodata.CSWTCH.17,"a"
	.align	1
	.type	CSWTCH.17, %object
	.size	CSWTCH.17, 8
CSWTCH.17:
	.short	229
	.short	483
	.short	234
	.short	234
	.section	.rodata.CSWTCH.16,"a"
	.align	1
	.type	CSWTCH.16, %object
	.size	CSWTCH.16, 8
CSWTCH.16:
	.short	227
	.short	481
	.short	232
	.short	232
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Mifare Ultralight\000"
.LC10:
	.ascii	"Mifare Ultralight EV1 11\000"
.LC11:
	.ascii	"Mifare Ultralight EV1 H11\000"
.LC12:
	.ascii	"Mifare Ultralight EV1 21\000"
.LC13:
	.ascii	"Mifare Ultralight EV1 H21\000"
.LC14:
	.ascii	"NTAG203\000"
.LC15:
	.ascii	"NTAG213\000"
.LC16:
	.ascii	"NTAG215\000"
.LC17:
	.ascii	"NTAG216\000"
.LC18:
	.ascii	"NTAG I2C 1k\000"
.LC19:
	.ascii	"NTAG I2C 2k\000"
.LC20:
	.ascii	"NTAG I2C Plus 1k\000"
.LC21:
	.ascii	"NTAG I2C Plus 2k\000"
.LC22:
	.ascii	"Mifare Mini\000"
.LC23:
	.ascii	"Mifare Classic 1k 4byte UID\000"
.LC24:
	.ascii	"Mifare Classic 1k 7byte UID\000"
.LC25:
	.ascii	"Mifare Classic 4k 4byte UID\000"
.LC26:
	.ascii	"Mifare Classic 4k 7byte UID\000"
	.section	.rodata.nfc_data_generator,"a"
	.align	2
	.type	nfc_data_generator, %object
	.size	nfc_data_generator, 144
nfc_data_generator:
	.word	.LC9
	.word	nfc_generate_mf_ul_orig
	.word	.LC10
	.word	nfc_generate_mf_ul_11
	.word	.LC11
	.word	nfc_generate_mf_ul_h11
	.word	.LC12
	.word	nfc_generate_mf_ul_21
	.word	.LC13
	.word	nfc_generate_mf_ul_h21
	.word	.LC14
	.word	nfc_generate_ntag203
	.word	.LC15
	.word	nfc_generate_ntag213
	.word	.LC16
	.word	nfc_generate_ntag215
	.word	.LC17
	.word	nfc_generate_ntag216
	.word	.LC18
	.word	nfc_generate_ntag_i2c_1k
	.word	.LC19
	.word	nfc_generate_ntag_i2c_2k
	.word	.LC20
	.word	nfc_generate_ntag_i2c_plus_1k
	.word	.LC21
	.word	nfc_generate_ntag_i2c_plus_2k
	.word	.LC22
	.word	nfc_generate_mf_classic_mini
	.word	.LC23
	.word	nfc_generate_mf_classic_1k_4b_uid
	.word	.LC24
	.word	nfc_generate_mf_classic_1k_7b_uid
	.word	.LC25
	.word	nfc_generate_mf_classic_4k_4b_uid
	.word	.LC26
	.word	nfc_generate_mf_classic_4k_7b_uid
	.section	.rodata.default_data_ntag203,"a"
	.type	default_data_ntag203, %object
	.size	default_data_ntag203, 12
default_data_ntag203:
	.ascii	"\341\020\022\000\001\003\240\020D\003\000\376"
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC0:
	.ascii	"\000\004\004\005\002\000\000\003"
.LC1:
	.ascii	"\001\000\370H\010\001\000\000"
.LC2:
	.ascii	"\341\020\000\000\003\000\376"
.LC3:
	.ascii	"\007\000\004\004\002\001\000\000\003"
.LC4:
	.ascii	"\003\000\376"
.LC5:
	.ascii	"\000\004\003\000\001\000\000\003"
.LC6:
	.ascii	"\005\000\004\004\002\001\000\000\003"
.LC7:
	.ascii	"\001\003\240\0144\003\000\376"
.LC8:
	.ascii	"\006\000\004\004\002\001\000\000\003"
