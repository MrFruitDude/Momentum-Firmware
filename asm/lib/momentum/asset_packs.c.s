@ Main firmware build of lib/momentum/asset_packs.c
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
	.file	"asset_packs.c"
	.text
	.section	.text.IconSwapList_push_back,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	IconSwapList_push_back, %function
IconSwapList_push_back:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	mov	r4, sp
	movs	r0, #12
	stm	r4, {r1, r2}
	bl	malloc
	cbnz	r0, .L2
	bl	abort
.L2:
	ldr	r3, [r5]
	str	r3, [r0]
	str	r0, [r5]
	adds	r3, r0, #4
	ldm	r4, {r0, r1}
	stm	r3, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	IconSwapList_push_back, .-IconSwapList_push_back
	.section	.rodata.asset_packs_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"/ext/asset_packs/%s\000"
.LC2:
	.ascii	"/ext/asset_packs/%s/Icons\000"
.LC3:
	.ascii	"/ext/asset_packs/%s/Fonts\000"
.LC4:
	.ascii	"/ext/asset_packs/%s/Icons/%s/meta\000"
.LC5:
	.ascii	"/ext/asset_packs/%s/Icons/%s/frame_%02d.bm\000"
.LC6:
	.ascii	"/ext/asset_packs/%s/Icons/%s.bmx\000"
.LC7:
	.ascii	"/ext/asset_packs/%s/Fonts/%s.u8f\000"
	.section	.text.asset_packs_init,"ax",%progbits
	.align	1
	.global	asset_packs_init
	.syntax unified
	.thumb
	.thumb_func
	.type	asset_packs_init, %function
asset_packs_init:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r6, .L55
	ldr	r3, [r6]
	sub	sp, sp, #84
	cmp	r3, #0
	bne	.L3
	ldr	r9, .L55+16
	ldrb	r3, [r9]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L3
	ldr	r0, .L55+4
	bl	furi_record_open
	mov	r1, r9
	mov	r8, r0
	ldr	r0, .L55+8
	bl	furi_string_alloc_printf
	mov	r5, r0
	bl	furi_string_get_cstr
	add	r2, sp, #48
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_stat
	mov	r4, r0
	cbnz	r0, .L5
	ldrb	r3, [sp, #48]	@ zero_extendqisi2
	lsls	r0, r3, #31
	bpl	.L5
	movs	r0, #44
	bl	malloc
	str	r4, [r0]
	str	r0, [r6]
	mov	r0, r8
	bl	storage_file_alloc
	ldr	r1, .L55+12
	mov	r2, r9
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	add	r2, sp, #48
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_stat
	cbz	r0, .L6
.L9:
	ldr	r2, .L55+16
	ldr	r1, .L55+20
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	add	r2, sp, #48
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_stat
	mov	r7, r0
	cmp	r0, #0
	beq	.L7
.L8:
	mov	r0, r4
	bl	storage_file_free
.L5:
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, .L55+4
	bl	furi_record_close
.L3:
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L6:
	ldrb	r3, [sp, #48]	@ zero_extendqisi2
	lsls	r1, r3, #31
	bpl	.L9
	ldr	r3, .L55+24
	ldr	r10, .L55+40
	ldr	r3, [r3]
	str	r0, [sp, #16]
	str	r3, [sp, #28]
.L10:
	ldr	r3, [sp, #28]
	ldr	r2, [sp, #16]
	cmp	r3, r2
	bls	.L9
	ldr	r3, [r10]
	str	r3, [sp, #12]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	ldr	fp, [r10, #4]
	cmp	r3, #1
	mov	r2, r9
	mov	r3, fp
	bls	.L11
	ldr	r1, .L55+28
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	cmp	r0, #0
	beq	.L22
	movs	r2, #16
	add	r1, sp, #64
	mov	r0, r4
	bl	storage_file_read
	mov	r6, r0
	mov	r0, r4
	bl	storage_file_close
	cmp	r6, #16
	bne	.L22
	ldr	r0, [sp, #76]
	adds	r0, r0, #3
	lsls	r0, r0, #2
	bl	malloc
	add	r3, r0, #8
	mov	r6, r0
	str	r3, [sp, #20]
	movs	r7, #0
.L14:
	ldr	r3, [sp, #76]
	cmp	r7, r3
	bge	.L17
	ldr	r2, .L55+16
	ldr	r1, .L55+32
	str	r7, [sp]
	mov	r3, fp
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	cbz	r0, .L15
	mov	r0, r4
	bl	storage_file_size
	str	r1, [sp, #36]
	str	r0, [sp, #24]
	bl	malloc
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #24]
	str	r0, [r3, #4]!
	mov	r1, r0
	mov	r0, r4
	str	r3, [sp, #20]
	bl	storage_file_read
	str	r0, [sp, #32]
	mov	r0, r4
	bl	storage_file_close
	ldrd	r2, r3, [sp, #32]
	ldr	r1, [sp, #24]
	cmp	r3, #0
	it	eq
	cmpeq	r1, r2
	bne	.L17
	adds	r7, r7, #1
	b	.L14
.L15:
	mov	r0, r4
	bl	storage_file_close
	subs	r7, r7, #1
.L17:
	ldr	r3, [sp, #76]
	cmp	r3, r7
	beq	.L52
	add	fp, r6, #12
.L19:
	adds	r2, r7, #1
	bne	.L20
	mov	r0, r6
.L53:
	bl	free
	b	.L22
.L52:
	ldr	r3, [sp, #64]
	strh	r3, [r6]	@ movhi
	ldr	r3, [sp, #68]
	strh	r3, [r6, #2]	@ movhi
	ldr	r3, [sp, #72]
	strb	r3, [r6, #5]
	add	r3, r6, #12
	str	r3, [r6, #8]
	ldr	r3, [sp, #12]
	strb	r7, [r6, #4]
	strd	r3, r6, [sp, #40]
	mov	r2, r6
.L54:
	mov	r1, r3
	ldr	r3, .L55
	ldr	r0, [r3]
	bl	IconSwapList_push_back
.L22:
	mov	r0, r4
	bl	storage_file_close
	ldr	r3, [sp, #16]
	adds	r3, r3, #1
	str	r3, [sp, #16]
	add	r10, r10, #8
	b	.L10
.L20:
	ldr	r0, [fp, r7, lsl #2]
	bl	free
	subs	r7, r7, #1
	b	.L19
.L11:
	ldr	r1, .L55+36
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	cmp	r0, #0
	beq	.L22
	mov	r0, r4
	bl	storage_file_size
	subs	r7, r0, #8
	add	r0, r0, #8
	sbc	r6, r1, #0
	bl	malloc
	movs	r2, #8
	mov	fp, r0
	add	r1, sp, #40
	mov	r0, r4
	bl	storage_file_read
	cmp	r0, #8
	bne	.L23
	add	r1, fp, #16
	mov	r2, r7
	mov	r0, r4
	str	r1, [sp, #20]
	bl	storage_file_read
	cmp	r6, #0
	it	eq
	cmpeq	r7, r0
	ldr	r1, [sp, #20]
	bne	.L23
	ldr	r3, [sp, #40]
	strh	r3, [fp]	@ movhi
	ldr	r3, [sp, #44]
	strh	r3, [fp, #2]	@ movhi
	movs	r3, #1
	strh	r3, [fp, #4]	@ movhi
	add	r3, fp, #12
	strd	r3, r1, [fp, #8]
	ldr	r3, [sp, #12]
	mov	r2, fp
	strd	r3, fp, [sp, #64]
	b	.L54
.L23:
	mov	r0, fp
	b	.L53
.L56:
	.align	2
.L55:
	.word	asset_packs
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	momentum_settings
	.word	.LC3
	.word	ICON_PATHS_COUNT
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	ICON_PATHS
.L7:
	ldrb	r3, [sp, #48]	@ zero_extendqisi2
	lsls	r3, r3, #31
	bpl	.L8
	ldr	r8, .L57+8
	ldr	r10, .L57+12
.L28:
	ldr	r3, [r8], #4
	ldr	r2, .L57
	mov	r1, r10
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	cbz	r0, .L26
	mov	r0, r4
	bl	storage_file_size
	mov	r9, r0
	mov	fp, r1
	bl	malloc
	cmp	r9, #24
	sbcs	r3, fp, #0
	mov	r6, r0
	bcc	.L27
	mov	r1, r0
	mov	r2, r9
	mov	r0, r4
	bl	storage_file_read
	cmp	fp, #0
	it	eq
	cmpeq	r9, r0
	bne	.L27
	ldrb	r3, [r6, #1]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r6, #1]
	ldr	r3, .L57+4
	ldr	r3, [r3]
	add	fp, r3, r7, lsl #2
	movs	r0, #4
	str	r6, [fp, #4]
	bl	malloc
	ldrb	r3, [r6, #10]	@ zero_extendqisi2
	strb	r3, [r0]
	subs	r3, r3, #2
	strb	r3, [r0, #1]
	ldrsb	r3, [r6, #15]
	bic	r3, r3, r3, asr #31
	strb	r3, [r0, #2]
	ldrsb	r3, [r6, #16]
	bic	r3, r3, r3, asr #31
	strb	r3, [r0, #3]
	str	r0, [fp, #24]
.L26:
	mov	r0, r4
	adds	r7, r7, #1
	bl	storage_file_close
	cmp	r7, #5
	bne	.L28
	b	.L8
.L27:
	mov	r0, r6
	bl	free
	b	.L26
.L58:
	.align	2
.L57:
	.word	momentum_settings
	.word	asset_packs
	.word	font_names
	.word	.LC7
	.size	asset_packs_init, .-asset_packs_init
	.section	.text.asset_packs_free,"ax",%progbits
	.align	1
	.global	asset_packs_free
	.syntax unified
	.thumb
	.thumb_func
	.type	asset_packs_free, %function
asset_packs_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, .L77
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L59
	ldr	r4, [r3]
.L64:
	cbz	r4, .L61
	ldr	r6, [r4, #8]
	ldr	r2, [r6, #12]
	add	r3, r6, #16
	cmp	r2, r3
	beq	.L62
	add	r8, r6, #8
	movs	r7, #0
.L63:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r7, r3
	bcc	.L65
.L62:
	mov	r0, r6
	bl	free
	ldr	r4, [r4]
	b	.L64
.L65:
	ldr	r0, [r8, #4]!
	bl	free
	adds	r7, r7, #1
	b	.L63
.L61:
	ldr	r3, [r5]
	ldr	r0, [r3]
	str	r4, [r3]
.L66:
	cbnz	r0, .L67
	mov	r4, r0
	mov	r6, r0
.L69:
	ldr	r3, [r5]
	add	r3, r3, r4, lsl #2
	lsls	r7, r4, #2
	ldr	r0, [r3, #4]
	cbz	r0, .L68
	bl	free
	ldr	r3, [r5]
	add	r3, r3, r7
	ldr	r0, [r3, #24]
	str	r6, [r3, #4]
	bl	free
	ldr	r3, [r5]
	adds	r2, r4, #6
	str	r6, [r3, r2, lsl #2]
.L68:
	adds	r4, r4, #1
	cmp	r4, #5
	bne	.L69
	ldr	r0, [r5]
	bl	free
	movs	r3, #0
	str	r3, [r5]
.L59:
	pop	{r4, r5, r6, r7, r8, pc}
.L67:
	ldr	r4, [r0]
	bl	free
	mov	r0, r4
	b	.L66
.L78:
	.align	2
.L77:
	.word	asset_packs
	.size	asset_packs_free, .-asset_packs_free
	.section	.text.asset_packs_swap_icon,"ax",%progbits
	.align	1
	.global	asset_packs_swap_icon
	.syntax unified
	.thumb
	.thumb_func
	.type	asset_packs_swap_icon, %function
asset_packs_swap_icon:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L93
	ldr	r2, [r3]
	cbz	r2, .L82
	cmp	r0, #134217728
	bcc	.L82
	ldr	r3, .L93+4
	ldrh	r1, [r3, #224]
	ldr	r3, .L93+8
	and	r3, r3, r1, lsl #10
	add	r3, r3, #134217728
	cmp	r0, r3
	bhi	.L82
	ldr	r3, [r2]
.L81:
	cbz	r3, .L82
	ldr	r2, [r3, #4]
	cmp	r2, r0
	bne	.L92
	ldr	r0, [r3, #8]
	bx	lr
.L92:
	ldr	r3, [r3]
	b	.L81
.L82:
	bx	lr
.L94:
	.align	2
.L93:
	.word	asset_packs
	.word	536835328
	.word	2096128
	.size	asset_packs_swap_icon, .-asset_packs_swap_icon
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Primary\000"
.LC9:
	.ascii	"Secondary\000"
.LC10:
	.ascii	"Keyboard\000"
.LC11:
	.ascii	"BigNumbers\000"
.LC12:
	.ascii	"BatteryPercent\000"
	.section	.rodata.font_names,"a"
	.align	2
	.type	font_names, %object
	.size	font_names, 20
font_names:
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.global	asset_packs
	.section	.bss.asset_packs,"aw",%nobits
	.align	2
	.type	asset_packs, %object
	.size	asset_packs, 4
asset_packs:
	.space	4
