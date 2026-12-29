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
	bls	.L2
	mov	ip, #2
	.syntax unified
	sukima10:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r3, .L3
	lsls	r0, r0, #4
	ldr	r0, [r3, r0]
	pop	{r3, pc}
.L4:
	.align	2
.L3:
	.word	nfc_data_generator
	.size	nfc_data_generator_get_name, .-nfc_data_generator_get_name
	.section	.rodata.nfc_data_generator_fill_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"\001\003\240\0144\000"
	.section	.text.nfc_data_generator_fill_data,"ax",%progbits
	.align	1
	.global	nfc_data_generator_fill_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_data_generator_fill_data, %function
nfc_data_generator_fill_data:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	cmp	r0, #17
	sub	sp, sp, #36
	mov	r5, r0
	mov	r9, r1
	bls	.L6
.L57:
	mov	ip, #2
	.syntax unified
	sukima44:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	cmp	r1, #0
	beq	.L57
	cmp	r0, #12
	ldr	r7, .L58+8
	bhi	.L8
	bl	mf_ultralight_alloc
	mov	r10, r0
	movs	r2, #7
	ldr	r3, [r10], #63
	lsl	r8, r5, #4
	add	r5, r7, r5, lsl #4
	mov	r4, r0
	strb	r2, [r3, #10]
	movs	r1, #6
	movs	r3, #4
	add	r0, sp, #21
	ldrh	r6, [r5, #4]
	strb	r3, [sp, #20]
	ldrb	fp, [r5, #7]	@ zero_extendqisi2
	bl	furi_hal_random_fill_buf
	ldrb	r1, [sp, #23]	@ zero_extendqisi2
	orr	r1, r1, #1
	strb	r1, [sp, #23]
	ldrb	r1, [sp, #26]	@ zero_extendqisi2
	and	r1, r1, #15
	orn	r1, r1, #127
	strb	r1, [sp, #26]
	movs	r2, #7
	add	r1, sp, #20
	mov	r0, r4
	bl	mf_ultralight_set_uid
	ldr	r2, [r4]
	movs	r1, #68
	strb	r1, [r2, #11]
	movs	r1, #0
	strb	r1, [r2, #12]
	strb	r1, [r2, #13]
	ldrb	r1, [r5, #8]	@ zero_extendqisi2
	ldrb	r2, [r5, #6]	@ zero_extendqisi2
	strb	r2, [r4, #4]
	strh	r6, [r4, #2106]	@ movhi
	strh	r6, [r4, #2104]	@ movhi
	movs	r3, #4
	cbz	r1, .L9
	strb	r3, [r4, #6]
	add	r3, r8, #8
	adds	r1, r7, r3
	ldr	r0, [r7, r3]
	str	r0, [r4, #7]	@ unaligned
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	strb	r3, [r4, #11]
	movs	r3, #3
	strb	r3, [r4, #12]
.L9:
	cbnz	r2, .L10
	mov	r3, #-1
	str	r3, [r4, #79]	@ unaligned
.L10:
	tst	fp, #1
	beq	.L12
	add	r2, r6, #1073741824
	subs	r2, r2, #4
	tst	fp, #4
	add	r3, r10, r2, lsl #2
	itt	eq
	moveq	r1, #4
	strbeq	r1, [r10, r2, lsl #2]
	movs	r2, #255
	strb	r2, [r3, #3]
	movs	r2, #5
	cmp	r6, #20
	strb	r2, [r3, #5]
	mov	r2, #-1
	str	r2, [r3, #8]	@ unaligned
	itt	hi
	movhi	r2, #189
	strbhi	r2, [r3, #-1]
.L12:
	tst	fp, #2
	itttt	ne
	movwne	r3, #48573
	strhne	r3, [r4, #60]	@ movhi
	movne	r3, #189
	strbne	r3, [r4, #62]
	tst	fp, #8
	itt	ne
	movne	r3, #72
	strbne	r3, [r4, #72]
	tst	fp, #64
	beq	.L17
	ldr	r5, [r4]
	mov	r0, r10
	ldrb	r2, [r5, #10]	@ zero_extendqisi2
	mov	r1, r5
	bl	memcpy
	ldrb	r3, [r5, #13]	@ zero_extendqisi2
	strb	r3, [r4, #70]
	ldrb	r3, [r5, #11]	@ zero_extendqisi2
	strb	r3, [r4, #71]
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	strb	r3, [r4, #72]
	tst	fp, #128
	it	ne
	movne	r3, #255
	ldr	r1, .L58+12
	itett	ne
	strbne	r3, [r4, #974]
	subeq	r6, r6, #4
	movne	r3, #-1
	movne	r6, #232
	it	ne
	strne	r3, [r4, #979]	@ unaligned
	add	r2, r10, r6, lsl #2
	ldr	r3, [r1]	@ unaligned
	str	r3, [r10, r6, lsl #2]	@ unaligned
	ldr	r3, [r1, #4]	@ unaligned
	ldr	r1, [r1]	@ unaligned
	str	r3, [r2, #4]	@ unaligned
	str	r1, [r2, #8]	@ unaligned
	str	r3, [r2, #12]	@ unaligned
.L17:
	add	r8, r8, r7
	ldrb	r3, [r8, #13]	@ zero_extendqisi2
	cbz	r3, .L20
	movs	r2, #225
	strb	r2, [r4, #75]
	movs	r2, #16
	strb	r2, [r4, #76]
	strb	r3, [r4, #77]
.L20:
	tst	fp, #32
	add	r3, r4, #79
	beq	.L22
	ldr	r2, .L58+16
	ldr	r1, [r2]	@ unaligned
	ldrb	r2, [r2, #4]	@ zero_extendqisi2
	str	r1, [r4, #79]	@ unaligned
	strb	r2, [r3, #4]
	add	r3, r4, #84
.L22:
	tst	fp, #16
	beq	.L23
	ldr	r2, .L58+12
	ldrh	r1, [r2, #8]	@ unaligned
	ldrb	r2, [r2, #10]	@ zero_extendqisi2
	strh	r1, [r3]	@ unaligned
	strb	r2, [r3, #2]
.L23:
	mov	r0, r9
	mov	r2, r4
	movs	r1, #6
	bl	nfc_device_set_data
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	mf_ultralight_free
.L8:
	add	r7, r7, r0, lsl #4
	ldrb	r5, [r7, #4]	@ zero_extendqisi2
	ldrb	r6, [r7, #6]	@ zero_extendqisi2
	bl	mf_classic_alloc
	movs	r3, #4
	mov	r4, r0
	subs	r1, r5, #1
	add	r0, sp, #21
	strb	r3, [sp, #20]
	bl	furi_hal_random_fill_buf
	ldrb	r3, [sp, #23]	@ zero_extendqisi2
	mov	r2, r5
	orr	r3, r3, #1
	add	r1, sp, #20
	mov	r0, r4
	strb	r3, [sp, #23]
	bl	mf_classic_set_uid
	ldr	r2, [r4]
	movs	r3, #0
	subs	r1, r5, #7
	strb	r3, [r2, #12]
	strb	r3, [r2, #13]
	rsbs	r3, r1, #0
	adcs	r3, r3, r1
	cmp	r6, #1
	strb	r5, [r2, #10]
	lsl	r3, r3, #6
	bne	.L24
	orr	r3, r3, #4
	strb	r3, [r2, #11]
	movs	r3, #8
.L56:
	strb	r3, [r2, #13]
	b	.L25
.L24:
	cmp	r6, #2
	bne	.L26
	orr	r3, r3, #2
	strb	r3, [r2, #11]
	movs	r3, #24
	b	.L56
.L26:
	cmp	r6, #0
	beq	.L27
	strb	r3, [r2, #11]
.L25:
	add	fp, r4, #56
	mov	r2, fp
	movs	r1, #0
	mov	r0, r4
	strb	r6, [r4, #4]
	bl	mf_classic_set_block_read
	mov	r0, r6
	bl	mf_classic_get_total_block_num
	vldr.64	d8, .L58	@ int
	str	r0, [sp, #12]
	add	r10, r4, #72
	movs	r7, #1
.L28:
	ldr	r3, [sp, #12]
	cmp	r3, r7
	bhi	.L32
	ldr	r3, [r4]
	cmp	r5, #4
	ldrb	r0, [r3, #13]	@ zero_extendqisi2
	ldrb	r1, [r3, #11]	@ zero_extendqisi2
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	beq	.L33
	cmp	r5, #7
	it	eq
	moveq	r5, #6
.L33:
	add	r3, fp, r5
	cmp	r5, #12
	strb	r0, [r3, #1]
	add	r0, r5, #4
	strb	r1, [r3, #2]
	strb	r2, [r3, #3]
	mov	r1, #255
	rsb	r2, r5, #12
	add	r0, r0, fp
	it	hi
	movhi	r2, #0
	bl	memset
	mov	r2, r4
	movs	r1, #7
	mov	r0, r9
	strb	r6, [r4, #4]
	bl	nfc_device_set_data
	mov	r0, r4
	bl	mf_classic_free
	add	sp, sp, #36
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L27:
	orr	r3, r3, #8
	strb	r3, [r2, #11]
	movs	r3, #9
	b	.L56
.L32:
	uxtb	r8, r7
	mov	r0, r8
	bl	mf_classic_is_sector_trailer
	mov	r1, r0
	cbz	r0, .L29
	movs	r3, #16
	mla	r2, r3, r8, r4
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
.L30:
	strb	r1, [r3, #1]!
	cmp	r0, r3
	strb	r1, [r3, #10]
	bne	.L30
	mov	r1, r8
	mov	r0, r4
	bl	mf_classic_set_block_read
	mov	r0, r8
	bl	mf_classic_get_sector_by_block
	movs	r2, #0
	mov	r1, r0
	vstr.64	d8, [sp]	@ int
	mov	r0, r4
	bl	mf_classic_set_key_found
	mov	r0, r8
	bl	mf_classic_get_sector_by_block
	vstr.64	d8, [sp]	@ int
	mov	r1, r0
	movs	r2, #1
	mov	r0, r4
	bl	mf_classic_set_key_found
.L31:
	mov	r2, r10
	mov	r1, r8
	mov	r0, r4
	adds	r7, r7, #1
	bl	mf_classic_set_block_read
	uxth	r7, r7
	add	r10, r10, #16
	b	.L28
.L29:
	movs	r2, #16
	mov	r0, r10
	bl	memset
	b	.L31
.L59:
	.align	3
.L58:
	.word	-1
	.word	65535
	.word	nfc_data_generator
	.word	.LANCHOR0
	.word	.LC1
	.size	nfc_data_generator_fill_data, .-nfc_data_generator_fill_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Mifare Ultralight\000"
.LC4:
	.ascii	"Mifare Ultralight EV1 11\000"
.LC5:
	.ascii	"Mifare Ultralight EV1 H11\000"
.LC6:
	.ascii	"Mifare Ultralight EV1 21\000"
.LC7:
	.ascii	"Mifare Ultralight EV1 H21\000"
.LC8:
	.ascii	"NTAG203\000"
.LC9:
	.ascii	"NTAG213\000"
.LC10:
	.ascii	"NTAG215\000"
.LC11:
	.ascii	"NTAG216\000"
.LC12:
	.ascii	"NTAG I2C 1k\000"
.LC13:
	.ascii	"NTAG I2C 2k\000"
.LC14:
	.ascii	"NTAG I2C Plus 1k\000"
.LC15:
	.ascii	"NTAG I2C Plus 2k\000"
.LC16:
	.ascii	"Mifare Mini\000"
.LC17:
	.ascii	"Mifare Classic 1k 4byte UID\000"
.LC18:
	.ascii	"Mifare Classic 1k 7byte UID\000"
.LC19:
	.ascii	"Mifare Classic 4k 4byte UID\000"
.LC20:
	.ascii	"Mifare Classic 4k 7byte UID\000"
	.section	.rodata.nfc_data_generator,"a"
	.align	2
	.type	nfc_data_generator, %object
	.size	nfc_data_generator, 288
nfc_data_generator:
	.word	.LC3
	.short	16
	.byte	0
	.space	9
	.word	.LC4
	.short	20
	.byte	3
	.byte	7
	.ascii	"\003\001\001\000\013"
	.space	3
	.word	.LC5
	.short	20
	.byte	3
	.byte	3
	.ascii	"\003\002\001\000\013"
	.space	3
	.word	.LC6
	.short	41
	.byte	4
	.byte	7
	.ascii	"\003\001\001\000\016"
	.space	3
	.word	.LC7
	.short	41
	.byte	4
	.byte	3
	.ascii	"\003\002\001\000\016"
	.space	3
	.word	.LC8
	.short	42
	.byte	1
	.byte	8
	.space	5
	.byte	18
	.space	2
	.word	.LC9
	.short	45
	.byte	5
	.byte	57
	.ascii	"\004\002\001\000\017"
	.byte	18
	.space	2
	.word	.LC10
	.short	135
	.byte	6
	.byte	25
	.ascii	"\004\002\001\000\021"
	.byte	62
	.space	2
	.word	.LC11
	.short	231
	.byte	7
	.byte	25
	.ascii	"\004\002\001\000\023"
	.byte	109
	.space	2
	.word	.LC12
	.short	231
	.byte	8
	.byte	80
	.ascii	"\004\005\002\001\023"
	.byte	109
	.space	2
	.word	.LC13
	.short	485
	.byte	9
	.byte	80
	.ascii	"\004\005\002\001\025"
	.byte	-22
	.space	2
	.word	.LC14
	.short	236
	.byte	10
	.byte	-64
	.ascii	"\004\005\002\002\023"
	.space	3
	.word	.LC15
	.short	492
	.byte	11
	.byte	-64
	.ascii	"\004\005\002\002\025"
	.space	3
	.word	.LC16
	.short	4
	.byte	0
	.space	9
	.word	.LC17
	.short	4
	.byte	1
	.space	9
	.word	.LC18
	.short	7
	.byte	1
	.space	9
	.word	.LC19
	.short	4
	.byte	2
	.space	9
	.word	.LC20
	.short	7
	.byte	2
	.space	9
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC0:
	.ascii	"\001\000\370H\010\001\000\000"
.LC2:
	.ascii	"\003\000\376"
