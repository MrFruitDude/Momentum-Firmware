@ Main firmware build of lib/lfrfid/tools/iso_3166.c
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
	.file	"iso_3166.c"
	.text
	.section	.rodata.lfrfid_search_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%04d\000"
.LC1:
	.ascii	"/ext/lfrfid/assets/iso3166.lfrfid\000"
.LC2:
	.ascii	"Flipper LFRFID resources\000"
.LC3:
	.ascii	"\000"
.LC4:
	.ascii	" \000"
	.section	.text.lfrfid_search_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_search_data, %function
lfrfid_search_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, .L13
	mov	r8, r2
	bl	furi_string_alloc_printf
	mov	r7, r0
	mov	r0, r8
	bl	furi_string_reset
	mov	r0, r4
	bl	flipper_format_file_alloc
	mov	r4, r0
	bl	furi_string_alloc
	ldr	r1, .L13+4
	mov	r5, r0
	mov	r0, r4
	bl	flipper_format_file_open_existing
	cbz	r0, .L2
	movs	r3, #0
	add	r2, sp, #4
	mov	r1, r5
	mov	r0, r4
	str	r3, [sp, #4]
	bl	flipper_format_read_header
	cbz	r0, .L2
	ldr	r1, .L13+8
	mov	r0, r5
	bl	furi_string_cmp_str
	cbnz	r0, .L2
	ldr	r3, [sp, #4]
	cmp	r3, #1
	bne	.L2
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r2, r8
	mov	r1, r0
	mov	r0, r4
	bl	flipper_format_read_string
	mov	r6, r0
	cbz	r0, .L2
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	ldr	r2, .L13+12
	ldr	r1, .L13+16
	mov	r0, r8
	bl	furi_string_replace_all_str
.L3:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L2:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	movs	r6, #0
	b	.L3
.L14:
	.align	2
.L13:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	lfrfid_search_data, .-lfrfid_search_data
	.section	.rodata.iso_3166_get_two_letter.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Not enough data for two-letter code\000"
.LC6:
	.ascii	"Lfrifd:Iso_3166\000"
	.section	.text.iso_3166_get_two_letter,"ax",%progbits
	.align	1
	.global	iso_3166_get_two_letter
	.syntax unified
	.thumb
	.thumb_func
	.type	iso_3166_get_two_letter, %function
iso_3166_get_two_letter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r7, r1
	mov	r6, r2
	bl	furi_string_alloc
	mov	r1, r7
	mov	r2, r0
	mov	r4, r0
	mov	r0, r5
	bl	lfrfid_search_data
	mov	r5, r0
	cbz	r0, .L16
	mov	r0, r4
	bl	furi_string_size
	cmp	r0, #1
	bhi	.L17
	mov	r0, r4
	bl	furi_string_free
	ldr	r2, .L22
	ldr	r1, .L22+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #0
.L18:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L17:
	movs	r1, #2
	mov	r0, r4
	bl	furi_string_left
	mov	r1, r4
	mov	r0, r6
	bl	furi_string_set
.L16:
	mov	r0, r4
	bl	furi_string_free
	b	.L18
.L23:
	.align	2
.L22:
	.word	.LC5
	.word	.LC6
	.size	iso_3166_get_two_letter, .-iso_3166_get_two_letter
	.section	.rodata.iso_3166_get_three_letter.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Not enough data for three-letter code\000"
	.section	.text.iso_3166_get_three_letter,"ax",%progbits
	.align	1
	.global	iso_3166_get_three_letter
	.syntax unified
	.thumb
	.thumb_func
	.type	iso_3166_get_three_letter, %function
iso_3166_get_three_letter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r7, r1
	mov	r6, r2
	bl	furi_string_alloc
	mov	r1, r7
	mov	r2, r0
	mov	r4, r0
	mov	r0, r5
	bl	lfrfid_search_data
	mov	r5, r0
	cbz	r0, .L25
	mov	r0, r4
	bl	furi_string_size
	cmp	r0, #4
	bhi	.L26
	mov	r0, r4
	bl	furi_string_free
	ldr	r2, .L31
	ldr	r1, .L31+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #0
.L27:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L26:
	movs	r1, #5
	mov	r0, r4
	bl	furi_string_left
	movs	r1, #2
	mov	r0, r4
	bl	furi_string_right
	mov	r1, r4
	mov	r0, r6
	bl	furi_string_set
.L25:
	mov	r0, r4
	bl	furi_string_free
	b	.L27
.L32:
	.align	2
.L31:
	.word	.LC7
	.word	.LC6
	.size	iso_3166_get_three_letter, .-iso_3166_get_three_letter
	.section	.rodata.iso_3166_get_full_name.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"Not enough data for full name\000"
	.section	.text.iso_3166_get_full_name,"ax",%progbits
	.align	1
	.global	iso_3166_get_full_name
	.syntax unified
	.thumb
	.thumb_func
	.type	iso_3166_get_full_name, %function
iso_3166_get_full_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r7, r1
	mov	r6, r2
	bl	furi_string_alloc
	mov	r1, r7
	mov	r2, r0
	mov	r4, r0
	mov	r0, r5
	bl	lfrfid_search_data
	mov	r5, r0
	cbz	r0, .L34
	mov	r0, r4
	bl	furi_string_size
	cmp	r0, #5
	bhi	.L35
	mov	r0, r4
	bl	furi_string_free
	ldr	r2, .L40
	ldr	r1, .L40+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #0
.L36:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L35:
	movs	r1, #5
	mov	r0, r4
	bl	furi_string_right
	mov	r1, r4
	mov	r0, r6
	bl	furi_string_set
.L34:
	mov	r0, r4
	bl	furi_string_free
	b	.L36
.L41:
	.align	2
.L40:
	.word	.LC8
	.word	.LC6
	.size	iso_3166_get_full_name, .-iso_3166_get_full_name
