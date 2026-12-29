@ Main firmware build of applications/services/gui/modules/file_browser_worker.c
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
	.file	"file_browser_worker.c"
	.text
	.section	.text.ExtFilterArray_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ExtFilterArray_reset, %function
ExtFilterArray_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
.L2:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L3
	movs	r3, #0
	str	r3, [r4]
	pop	{r3, r4, r5, pc}
.L3:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r5, lsl #2]
	bl	furi_string_free
	adds	r5, r5, #1
	b	.L2
	.size	ExtFilterArray_reset, .-ExtFilterArray_reset
	.section	.rodata.browser_path_trim.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/ext\000"
	.section	.text.browser_path_trim,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_path_trim, %function
browser_path_trim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #0
	movs	r1, #47
	mov	r4, r0
	bl	furi_string_search_rchar
	mov	r1, r0
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_left
	mov	r0, r4
	bl	furi_string_empty
	cbnz	r0, .L5
	adds	r5, r5, #1
	bne	.L6
.L5:
	mov	r0, r4
	ldr	r1, .L7
	bl	furi_string_set_str
	movs	r0, #1
.L6:
	pop	{r3, r4, r5, pc}
.L8:
	.align	2
.L7:
	.word	.LC0
	.size	browser_path_trim, .-browser_path_trim
	.section	.rodata.browser_folder_check_and_switch.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"storage\000"
	.section	.text.browser_folder_check_and_switch,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_folder_check_and_switch, %function
browser_folder_check_and_switch:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, .L16
	bl	furi_record_open
	movs	r2, #0
	mov	r6, r0
	movs	r1, #47
	mov	r0, r5
	bl	furi_string_search_rchar
	clz	r4, r0
	lsrs	r4, r4, #5
.L14:
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, sp
	mov	r1, r0
	mov	r0, r6
	bl	storage_common_stat
	cbz	r0, .L10
.L13:
	cbz	r4, .L15
.L11:
	ldr	r0, .L16
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L10:
	mov	r0, sp
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L13
	b	.L11
.L15:
	mov	r0, r5
	bl	browser_path_trim
	mov	r4, r0
	b	.L14
.L17:
	.align	2
.L16:
	.word	.LC1
	.size	browser_folder_check_and_switch, .-browser_folder_check_and_switch
	.section	.rodata.browser_filter_by_name.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	".\000"
.LC3:
	.ascii	"assets\000"
.LC4:
	.ascii	"*\000"
	.section	.text.browser_filter_by_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_filter_by_name, %function
browser_filter_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #29]	@ zero_extendqisi2
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	cbnz	r3, .L19
.L23:
	cbnz	r4, .L20
	ldr	r3, [r5, #44]
	cbz	r3, .L24
	ldr	r8, .L39+8
.L27:
	ldr	r3, [r5, #44]
	cmp	r4, r3
	bcs	.L22
	ldr	r3, [r5, #52]
	ldr	r7, [r3, r4, lsl #2]
	mov	r0, r7
	bl	furi_string_empty
	cbnz	r0, .L24
	mov	r1, r8
	mov	r0, r7
	bl	furi_string_cmp_str
	cbz	r0, .L24
	mov	r1, r7
	mov	r0, r6
	bl	furi_string_end_withi
	adds	r4, r4, #1
	cmp	r0, #0
	beq	.L27
.L24:
	movs	r0, #1
	b	.L25
.L19:
	ldr	r1, .L39
	mov	r0, r6
	bl	furi_string_start_with_str
	cmp	r0, #0
	beq	.L23
.L22:
	movs	r0, #0
	b	.L25
.L20:
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L24
	ldr	r1, .L39+4
	mov	r0, r6
	bl	furi_string_cmp_str
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L25:
	pop	{r4, r5, r6, r7, r8, pc}
.L40:
	.align	2
.L39:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	browser_filter_by_name, .-browser_filter_by_name
	.section	.text.browser_positions_add,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_positions_add, %function
browser_positions_add:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldrd	r5, r3, [r4]
	mov	r0, r1
	mla	r1, r3, r5, r5
	cmp	r1, r2
	bne	.L41
	cmp	r3, #39
	bhi	.L43
	movs	r2, #12
	mla	r3, r2, r3, r4
	add	r1, r3, #8
	bl	storage_dir_tell
	cbz	r0, .L41
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	str	r3, [r4, #4]
.L41:
	pop	{r3, r4, r5, r6, r7, pc}
.L43:
	lsls	r5, r5, #1
	lsrs	r3, r3, #1
	str	r5, [r4]
	str	r3, [r4, #4]
	movs	r5, #0
	rsb	r7, r4, #20
.L45:
	add	r2, r7, r4, lsl #1
	ldm	r2, {r0, r1, r2}
	adds	r5, r5, #1
	add	r6, r4, #8
	cmp	r5, r3
	stm	r6, {r0, r1, r2}
	add	r4, r4, #12
	bne	.L45
	b	.L41
	.size	browser_positions_add, .-browser_positions_add
	.section	.rodata.browser_parse_ext_filter.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"|\000"
	.section	.text.browser_parse_ext_filter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_parse_ext_filter, %function
browser_parse_ext_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r1
	mov	r4, r0
	bl	ExtFilterArray_reset
	cmp	r8, #0
	beq	.L50
	mov	r0, r8
	bl	strlen
	mov	r9, r0
	cmp	r0, #0
	beq	.L50
	bl	furi_string_alloc
	movs	r6, #0
	mov	r7, r0
.L57:
	add	fp, r8, r6
	ldr	r1, .L68
	mov	r0, fp
	bl	strcspn
	mov	r1, fp
	mov	r2, r0
	mov	r5, r0
	mov	r0, r7
	bl	furi_string_set_strn
	ldrd	r2, r3, [r4]
	cmp	r2, r3
	bcc	.L52
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	fp, r1, #1
	bcc	.L53
.L55:
	bl	abort
.L53:
	cmp	fp, #1073741824
	bcs	.L55
	ldr	r0, [r4, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L55
	strd	fp, r0, [r4, #4]
.L52:
	ldr	fp, [r4]
	ldr	r10, [r4, #8]
	add	r2, fp, #1
	str	r2, [r4]
	mov	r0, r7
	bl	furi_string_alloc_set
	add	r5, r5, r6
	adds	r6, r5, #1
	cmp	r9, r6
	str	r0, [r10, fp, lsl #2]
	bhi	.L57
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L50:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L69:
	.align	2
.L68:
	.word	.LC5
	.size	browser_parse_ext_filter, .-browser_parse_ext_filter
	.section	.rodata.browser_folder_load_full.isra.0.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"%s/%s\000"
	.section	.text.browser_folder_load_full.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_folder_load_full.isra.0, %function
browser_folder_load_full.isra.0:
	@ args = 0, pretend = 0, frame = 272
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	sub	sp, sp, #272
	ldr	r0, .L89
	mov	r9, r1
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r5, r0
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	storage_dir_open
	cbz	r0, .L72
	ldr	r3, [r4, #64]
	cbz	r3, .L75
	ldr	r0, [r4, #56]
	movs	r1, #0
	blx	r3
.L75:
	movs	r3, #254
	add	r2, sp, #16
	mov	r1, sp
	mov	r0, r5
	bl	storage_dir_read
	cbnz	r0, .L77
.L81:
	ldr	r7, [r4, #68]
	cmp	r7, #0
	bne	.L78
.L72:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	storage_dir_close
	mov	r0, r5
	bl	storage_file_free
	ldr	r0, .L89
	bl	furi_record_close
	add	sp, sp, #272
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L77:
	mov	r0, r5
	bl	storage_file_get_error
	mov	r7, r0
	cmp	r0, #0
	bne	.L81
	add	r1, sp, #16
	mov	r0, r6
	bl	furi_string_set_str
	mov	r0, sp
	bl	file_info_is_dir
	mov	r1, r6
	mov	r2, r0
	mov	r0, r4
	bl	browser_filter_by_name
	cmp	r0, #0
	beq	.L75
	mov	r0, r9
	bl	furi_string_get_cstr
	ldr	r1, .L89+4
	mov	r2, r0
	add	r3, sp, #16
	mov	r0, r6
	bl	furi_string_printf
	ldr	r8, [r4, #68]
	cmp	r8, #0
	beq	.L75
	mov	r0, sp
	ldr	r10, [r4, #56]
	bl	file_info_is_dir
	mov	r3, r7
	mov	r2, r0
	mov	r1, r6
	mov	r0, r10
	blx	r8
	b	.L75
.L78:
	movs	r2, #0
	ldr	r0, [r4, #56]
	movs	r3, #1
	mov	r1, r2
	blx	r7
	b	.L72
.L90:
	.align	2
.L89:
	.word	.LC1
	.word	.LC6
	.size	browser_folder_load_full.isra.0, .-browser_folder_load_full.isra.0
	.section	.text.browser_folder_load_chunked.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_folder_load_chunked.isra.0, %function
browser_folder_load_chunked.isra.0:
	@ args = 0, pretend = 0, frame = 280
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #284
	ldr	r0, .L126
	mov	r7, r1
	mov	r9, r2
	mov	fp, r3
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r5, r0
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	storage_dir_open
	cmp	r0, #0
	beq	.L93
	ldr	r3, [r4, #88]
	udiv	r8, r9, r3
	ldr	r3, [r4, #92]
	cmp	r8, r3
	it	cs
	movcs	r8, r3
	add	r10, r4, #88
	cmp	r8, #0
	bne	.L94
.L97:
	mov	r8, #0
.L103:
	cmp	r9, r8
	bhi	.L104
	bne	.L93
	ldr	r3, [r4, #64]
	cbz	r3, .L106
	ldr	r0, [r4, #56]
	mov	r1, r9
	blx	r3
.L106:
	mov	r9, #0
.L111:
	cmp	fp, r9
	beq	.L110
	movs	r3, #254
	add	r2, sp, #24
	add	r1, sp, #8
	mov	r0, r5
	bl	storage_dir_read
	cmp	r0, #0
	bne	.L108
.L110:
	ldr	r7, [r4, #68]
	cbz	r7, .L93
	movs	r2, #0
	ldr	r0, [r4, #56]
	movs	r3, #1
	mov	r1, r2
	blx	r7
	b	.L93
.L94:
	add	r1, r8, #-1
	movs	r3, #12
	mla	r1, r3, r1, r4
	adds	r1, r1, #96
	mov	r0, r5
	bl	storage_dir_seek
	cbz	r0, .L96
	ldr	r3, [r4, #88]
	mul	r8, r3, r8
	b	.L103
.L96:
	movs	r3, #32
	strd	r3, r0, [r4, #88]
	b	.L97
.L104:
	movs	r3, #254
	add	r2, sp, #24
	add	r1, sp, #8
	mov	r0, r5
	bl	storage_dir_read
	cbnz	r0, .L99
.L93:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	storage_dir_close
	mov	r0, r5
	bl	storage_file_free
	ldr	r0, .L126
	bl	furi_record_close
	add	sp, sp, #284
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L99:
	mov	r0, r5
	bl	storage_file_get_error
	cmp	r0, #0
	bne	.L93
	add	r1, sp, #24
	mov	r0, r6
	bl	furi_string_set_str
	add	r0, sp, #8
	bl	file_info_is_dir
	mov	r1, r6
	mov	r2, r0
	mov	r0, r4
	bl	browser_filter_by_name
	cmp	r0, #0
	beq	.L103
	add	r8, r8, #1
	mov	r2, r8
	mov	r1, r5
	mov	r0, r10
	bl	browser_positions_add
	b	.L103
.L108:
	mov	r0, r5
	bl	storage_file_get_error
	mov	r8, r0
	cmp	r0, #0
	bne	.L110
	add	r1, sp, #24
	mov	r0, r6
	bl	furi_string_set_str
	add	r0, sp, #8
	bl	file_info_is_dir
	mov	r1, r6
	mov	r2, r0
	mov	r0, r4
	bl	browser_filter_by_name
	cmp	r0, #0
	beq	.L111
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r1, .L126+4
	mov	r2, r0
	add	r3, sp, #24
	mov	r0, r6
	bl	furi_string_printf
	ldr	r10, [r4, #68]
	cmp	r10, #0
	beq	.L112
	ldr	r3, [r4, #56]
	str	r3, [sp, #4]
	add	r0, sp, #8
	bl	file_info_is_dir
	mov	r3, r8
	mov	r2, r0
	mov	r1, r6
	ldr	r0, [sp, #4]
	blx	r10
.L112:
	add	r9, r9, #1
	b	.L111
.L127:
	.align	2
.L126:
	.word	.LC1
	.word	.LC6
	.size	browser_folder_load_chunked.isra.0, .-browser_folder_load_chunked.isra.0
	.section	.text.browser_folder_init.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_folder_init.isra.0, %function
browser_folder_init.isra.0:
	@ args = 4, pretend = 0, frame = 272
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #276
	mov	r5, r0
	ldr	r0, .L152
	ldr	r10, [sp, #312]
	mov	fp, r1
	mov	r8, r3
	mov	r9, r2
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	bl	furi_string_alloc
	movs	r6, #0
	mov	r3, #-1
	str	r6, [r8]
	str	r3, [r10]
	movs	r3, #32
	strd	r3, r6, [r5, #88]
	mov	r7, r0
	mov	r0, fp
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_dir_open
	cmp	r0, #0
	beq	.L129
	add	fp, r5, #88
.L130:
	movs	r3, #254
	add	r2, sp, #16
	mov	r1, sp
	mov	r0, r4
	bl	storage_dir_read
	cbz	r0, .L129
	mov	r0, r4
	bl	storage_file_get_error
	cmp	r0, #0
	bne	.L130
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L130
	add	r1, sp, #16
	mov	r0, r7
	bl	furi_string_set_str
	mov	r0, sp
	bl	file_info_is_dir
	mov	r1, r7
	mov	r2, r0
	mov	r0, r5
	adds	r6, r6, #1
	bl	browser_filter_by_name
	cbz	r0, .L132
	mov	r0, r9
	bl	furi_string_empty
	cbnz	r0, .L134
	mov	r1, r9
	mov	r0, r7
	bl	furi_string_cmp
	cbnz	r0, .L134
	ldr	r3, [r8]
	str	r3, [r10]
.L134:
	ldr	r2, [r8]
	adds	r2, r2, #1
	str	r2, [r8]
	mov	r1, r4
	mov	r0, fp
	bl	browser_positions_add
.L132:
	cmp	r6, #100
	bne	.L130
	ldr	r3, [r5, #72]
	cmp	r3, #0
	beq	.L130
	ldr	r0, [r5, #56]
	blx	r3
	b	.L130
.L129:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r4
	bl	storage_dir_close
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L152
	bl	furi_record_close
	add	sp, sp, #276
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L153:
	.align	2
.L152:
	.word	.LC1
	.size	browser_folder_init.isra.0, .-browser_folder_init.isra.0
	.section	.rodata.browser_worker.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Start\000"
.LC8:
	.ascii	"BrowserWorker\000"
.LC9:
	.ascii	"/\000"
@ Furi log format
.LC10:
	.ascii	"Config to: %s items: %lu idx: %ld\000"
@ Furi log format
.LC11:
	.ascii	"Enter folder: %s items: %lu idx: %ld\000"
@ Furi log format
.LC12:
	.ascii	"Exit to: %s items: %lu idx: %ld\000"
@ Furi log format
.LC13:
	.ascii	"Refresh folder: %s items: %lu idx: %ld\000"
@ Furi log format
.LC14:
	.ascii	"Load offset: %lu cnt: %lu\000"
@ Furi log format
.LC15:
	.ascii	"End\000"
	.section	.text.browser_worker,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_worker, %function
browser_worker:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #36
	cbnz	r0, .L155
.L211:
	mov	ip, #2
	.syntax unified
	sukima869:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L155:
	ldr	r1, .L212
	ldr	r2, .L212+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #0
	ldr	r0, .L212+8
	str	r3, [sp, #12]
	bl	furi_string_alloc_set_str
	mov	r5, r0
	bl	furi_string_alloc
	mov	r6, r0
	ldr	r0, [r4]
	bl	furi_thread_get_id
	movs	r1, #32
	bl	furi_thread_flags_set
.L172:
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #63
	bl	furi_thread_flags_wait
	subs	r7, r0, #0
	blt	.L211
	lsls	r1, r7, #26
	bpl	.L157
	movs	r3, #32
	mov	r8, #0
	strd	r3, r8, [r4, #88]
	ldrb	r3, [r4, #76]	@ zero_extendqisi2
	ldr	r1, [r4, #12]
	add	r9, sp, #16
	cmp	r3, #0
	beq	.L158
	mov	r0, r5
	bl	furi_string_start_with
	cmp	r0, #0
	beq	.L158
	mov	r1, r5
	mov	r0, r6
	bl	furi_string_set
	ldr	r0, [r4, #12]
	bl	furi_string_size
	mov	r1, r0
	mov	r0, r6
	bl	furi_string_right
	ldr	r1, .L212+12
	mov	r0, r6
	bl	furi_string_trim
	mov	r2, r8
	movs	r1, #47
	mov	r0, r6
	bl	furi_string_search_char
	adds	r2, r0, #1
	mov	r1, r0
	beq	.L159
	mov	r0, r6
	bl	furi_string_left
.L159:
	ldr	r1, [r4, #12]
	mov	r0, r5
	bl	furi_string_set
	mov	r0, r5
	bl	browser_folder_check_and_switch
	add	r3, sp, #12
	mov	r2, r6
	str	r9, [sp]
	mov	r1, r5
	mov	r8, r0
	mov	r0, r4
	bl	browser_folder_init.isra.0
	mov	r1, r5
	ldr	r0, [r4, #8]
	bl	furi_string_set
	mov	r0, r5
	bl	furi_string_get_cstr
	ldrd	r10, fp, [sp, #12]
	mov	r3, r0
	strd	r10, fp, [sp]
	ldr	r2, .L212+16
	ldr	r1, .L212
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r9, [r4, #60]
	cmp	r9, #0
	beq	.L160
	ldr	r0, [r4, #56]
	mov	r3, r8
	mov	r2, fp
	mov	r1, r10
	blx	r9
.L160:
	mov	r0, r6
	bl	furi_string_reset
.L157:
	lsls	r3, r7, #29
	bpl	.L164
	ldr	r1, [r4, #12]
	mov	r0, r5
	bl	furi_string_set
	mov	r0, r5
	bl	browser_folder_check_and_switch
	add	r3, sp, #16
	mov	r2, r6
	str	r3, [sp]
	mov	r1, r5
	add	r3, sp, #12
	mov	r8, r0
	mov	r0, r4
	bl	browser_folder_init.isra.0
	mov	r1, r5
	ldr	r0, [r4, #8]
	bl	furi_string_set
	mov	r0, r5
	bl	furi_string_get_cstr
	ldrd	r10, fp, [sp, #12]
	mov	r3, r0
	strd	r10, fp, [sp]
	ldr	r2, .L212+20
	ldr	r1, .L212
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r9, [r4, #60]
	cmp	r9, #0
	beq	.L165
	ldr	r0, [r4, #56]
	mov	r3, r8
	mov	r2, fp
	mov	r1, r10
	blx	r9
.L165:
	mov	r0, r6
	bl	furi_string_reset
.L164:
	lsls	r0, r7, #28
	bpl	.L166
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r6
	bl	path_extract_basename
	mov	r0, r5
	bl	browser_path_trim
	mov	r0, r5
	bl	browser_folder_check_and_switch
	add	r3, sp, #16
	mov	r2, r6
	str	r3, [sp]
	mov	r1, r5
	add	r3, sp, #12
	mov	r8, r0
	mov	r0, r4
	bl	browser_folder_init.isra.0
	mov	r1, r5
	ldr	r0, [r4, #8]
	bl	furi_string_set
	mov	r0, r5
	bl	furi_string_get_cstr
	ldrd	r10, fp, [sp, #12]
	mov	r3, r0
	strd	r10, fp, [sp]
	ldr	r2, .L212+24
	ldr	r1, .L212
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r9, [r4, #60]
	cmp	r9, #0
	beq	.L167
	ldr	r0, [r4, #56]
	mov	r3, r8
	mov	r2, fp
	mov	r1, r10
	blx	r9
.L167:
	mov	r0, r6
	bl	furi_string_reset
.L166:
	lsls	r1, r7, #27
	bpl	.L168
	ldr	r1, [r4, #80]
	mov	r0, r6
	bl	furi_string_set
	mov	r0, r5
	bl	browser_folder_check_and_switch
	add	r3, sp, #16
	mov	r2, r6
	mov	r1, r5
	str	r3, [sp]
	mov	r8, r0
	add	r3, sp, #12
	mov	r0, r4
	bl	browser_folder_init.isra.0
	mov	r0, r5
	bl	furi_string_get_cstr
	ldrd	r10, fp, [sp, #12]
	mov	r3, r0
	strd	r10, fp, [sp]
	ldr	r2, .L212+28
	ldr	r1, .L212
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r9, [r4, #60]
	cmp	r9, #0
	beq	.L169
	ldr	r0, [r4, #56]
	mov	r3, r8
	mov	r2, fp
	mov	r1, r10
	blx	r9
.L169:
	mov	r0, r6
	bl	furi_string_reset
.L168:
	lsls	r2, r7, #30
	bpl	.L170
	ldr	r3, [r4, #24]
	str	r3, [sp]
	ldr	r3, [r4, #20]
	ldr	r2, .L212+32
	ldr	r1, .L212
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [sp, #12]
	cmp	r3, #220
	bls	.L171
	ldrd	r2, r3, [r4, #20]
	mov	r1, r5
	mov	r0, r4
	bl	browser_folder_load_chunked.isra.0
.L170:
	lsls	r3, r7, #31
	bpl	.L172
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	ldr	r2, .L212+36
	ldr	r1, .L212
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L158:
	ldr	r0, .L212+40
	ldr	r10, [r4, #12]
	bl	furi_record_open
	mov	r8, r0
	mov	r0, r10
	bl	furi_string_get_cstr
	mov	r2, r9
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_stat
	cbz	r0, .L161
.L163:
	ldr	r0, .L212+40
	bl	furi_record_close
.L162:
	ldr	r0, [r4]
	bl	furi_thread_get_id
	movs	r1, #4
	bl	furi_thread_flags_set
	b	.L157
.L161:
	mov	r0, r9
	bl	file_info_is_dir
	mov	r8, r0
	cmp	r0, #0
	bne	.L163
	ldr	r0, .L212+40
	bl	furi_record_close
	ldr	r0, [r4, #12]
	mov	r2, r8
	mov	r1, r6
	bl	path_extract_filename
	b	.L162
.L171:
	mov	r1, r5
	mov	r0, r4
	bl	browser_folder_load_full.isra.0
	b	.L170
.L213:
	.align	2
.L212:
	.word	.LC8
	.word	.LC7
	.word	.LC0
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC1
	.size	browser_worker, .-browser_worker
	.section	.text.file_browser_worker_alloc,"ax",%progbits
	.align	1
	.global	file_browser_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_alloc, %function
file_browser_worker_alloc:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r0, #576
	mov	r7, r2
	mov	r8, r3
	mov	r5, r1
	bl	malloc
	movs	r3, #0
	mov	r4, r0
	str	r3, [r0, #52]
	mov	r1, r7
	strd	r3, r3, [r0, #44]
	adds	r0, r0, #44
	bl	browser_parse_ext_filter
	mov	r0, r7
	bl	furi_string_alloc_set_str
	str	r0, [r4, #84]
	bl	furi_string_alloc
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	strb	r3, [r4, #29]
	str	r0, [r4, #80]
	strb	r8, [r4, #28]
	mov	r0, r6
	bl	furi_string_alloc_set
	str	r0, [r4, #8]
	mov	r0, r6
	bl	furi_string_alloc_set
	str	r0, [r4, #12]
	bl	furi_string_alloc
	str	r0, [r4, #4]
	cbz	r5, .L215
	mov	r1, r5
	bl	furi_string_set_str
.L215:
	ldr	r2, .L219
	ldr	r0, .L219+4
	mov	r3, r4
	mov	r1, #2048
	bl	furi_thread_alloc_ex
	str	r0, [r4]
	bl	furi_thread_start
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L220:
	.align	2
.L219:
	.word	browser_worker
	.word	.LC8
	.size	file_browser_worker_alloc, .-file_browser_worker_alloc
	.section	.text.file_browser_worker_free,"ax",%progbits
	.align	1
	.global	file_browser_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_free, %function
file_browser_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L222
	mov	ip, #2
	.syntax unified
	sukima1311:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L222:
	ldr	r0, [r0]
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
	ldr	r0, [r4]
	bl	furi_thread_join
	ldr	r0, [r4]
	bl	furi_thread_free
	ldr	r0, [r4, #12]
	bl	furi_string_free
	ldr	r0, [r4, #8]
	bl	furi_string_free
	ldr	r0, [r4, #4]
	bl	furi_string_free
	ldr	r0, [r4, #84]
	bl	furi_string_free
	ldr	r0, [r4, #80]
	bl	furi_string_free
	add	r0, r4, #44
	bl	ExtFilterArray_reset
	ldr	r0, [r4, #52]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	file_browser_worker_free, .-file_browser_worker_free
	.section	.text.file_browser_worker_set_callback_context,"ax",%progbits
	.align	1
	.global	file_browser_worker_set_callback_context
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_set_callback_context, %function
file_browser_worker_set_callback_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L224
	mov	ip, #2
	.syntax unified
	sukima1354:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L224:
	str	r1, [r0, #56]
	pop	{r3, pc}
	.size	file_browser_worker_set_callback_context, .-file_browser_worker_set_callback_context
	.section	.text.file_browser_worker_set_folder_callback,"ax",%progbits
	.align	1
	.global	file_browser_worker_set_folder_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_set_folder_callback, %function
file_browser_worker_set_folder_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L226
	mov	ip, #2
	.syntax unified
	sukima1373:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L226:
	str	r1, [r0, #60]
	pop	{r3, pc}
	.size	file_browser_worker_set_folder_callback, .-file_browser_worker_set_folder_callback
	.section	.text.file_browser_worker_set_list_callback,"ax",%progbits
	.align	1
	.global	file_browser_worker_set_list_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_set_list_callback, %function
file_browser_worker_set_list_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L228
	mov	ip, #2
	.syntax unified
	sukima1392:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L228:
	str	r1, [r0, #64]
	pop	{r3, pc}
	.size	file_browser_worker_set_list_callback, .-file_browser_worker_set_list_callback
	.section	.text.file_browser_worker_set_item_callback,"ax",%progbits
	.align	1
	.global	file_browser_worker_set_item_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_set_item_callback, %function
file_browser_worker_set_item_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L230
	mov	ip, #2
	.syntax unified
	sukima1411:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L230:
	str	r1, [r0, #68]
	pop	{r3, pc}
	.size	file_browser_worker_set_item_callback, .-file_browser_worker_set_item_callback
	.section	.text.file_browser_worker_set_long_load_callback,"ax",%progbits
	.align	1
	.global	file_browser_worker_set_long_load_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_set_long_load_callback, %function
file_browser_worker_set_long_load_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L232
	mov	ip, #2
	.syntax unified
	sukima1430:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L232:
	str	r1, [r0, #72]
	pop	{r3, pc}
	.size	file_browser_worker_set_long_load_callback, .-file_browser_worker_set_long_load_callback
	.section	.text.file_browser_worker_set_config,"ax",%progbits
	.align	1
	.global	file_browser_worker_set_config
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_set_config, %function
file_browser_worker_set_config:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r2
	ldrb	r7, [sp, #24]	@ zero_extendqisi2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L234
	mov	ip, #2
	.syntax unified
	sukima1453:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L234:
	ldr	r0, [r0, #12]
	bl	furi_string_set
	movs	r3, #0
	strb	r3, [r4, #76]
	mov	r1, r5
	add	r0, r4, #44
	bl	browser_parse_ext_filter
	mov	r1, r5
	ldr	r0, [r4, #84]
	bl	furi_string_set_str
	ldr	r0, [r4]
	strb	r6, [r4, #28]
	strb	r7, [r4, #29]
	bl	furi_thread_get_id
	pop	{r3, r4, r5, r6, r7, lr}
	movs	r1, #32
	b	furi_thread_flags_set
	.size	file_browser_worker_set_config, .-file_browser_worker_set_config
	.section	.text.file_browser_worker_get_path_current,"ax",%progbits
	.align	1
	.global	file_browser_worker_get_path_current
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_get_path_current, %function
file_browser_worker_get_path_current:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L236
	mov	ip, #2
	.syntax unified
	sukima1488:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L236:
	pop	{r3, lr}
	ldr	r0, [r0, #8]
	b	furi_string_get_cstr
	.size	file_browser_worker_get_path_current, .-file_browser_worker_get_path_current
	.section	.text.file_browser_worker_get_filter_ext,"ax",%progbits
	.align	1
	.global	file_browser_worker_get_filter_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_get_filter_ext, %function
file_browser_worker_get_filter_ext:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L238
	mov	ip, #2
	.syntax unified
	sukima1508:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L238:
	pop	{r3, lr}
	ldr	r0, [r0, #84]
	b	furi_string_get_cstr
	.size	file_browser_worker_get_filter_ext, .-file_browser_worker_get_filter_ext
	.section	.text.file_browser_worker_set_filter_ext,"ax",%progbits
	.align	1
	.global	file_browser_worker_set_filter_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_set_filter_ext, %function
file_browser_worker_set_filter_ext:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L240
	mov	ip, #2
	.syntax unified
	sukima1530:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L240:
	ldr	r0, [r0, #12]
	bl	furi_string_set
	movs	r3, #1
	strb	r3, [r4, #76]
	mov	r1, r5
	add	r0, r4, #44
	bl	browser_parse_ext_filter
	mov	r1, r5
	ldr	r0, [r4, #84]
	bl	furi_string_set_str
	ldr	r0, [r4]
	bl	furi_thread_get_id
	pop	{r3, r4, r5, lr}
	movs	r1, #32
	b	furi_thread_flags_set
	.size	file_browser_worker_set_filter_ext, .-file_browser_worker_set_filter_ext
	.section	.text.file_browser_worker_folder_enter,"ax",%progbits
	.align	1
	.global	file_browser_worker_folder_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_folder_enter, %function
file_browser_worker_folder_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L242
	mov	ip, #2
	.syntax unified
	sukima1564:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L242:
	ldr	r0, [r0, #12]
	bl	furi_string_set
	ldr	r0, [r4]
	bl	furi_thread_get_id
	pop	{r4, lr}
	movs	r1, #4
	b	furi_thread_flags_set
	.size	file_browser_worker_folder_enter, .-file_browser_worker_folder_enter
	.section	.text.file_browser_worker_is_in_start_folder,"ax",%progbits
	.align	1
	.global	file_browser_worker_is_in_start_folder
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_is_in_start_folder, %function
file_browser_worker_is_in_start_folder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L244
	mov	ip, #2
	.syntax unified
	sukima1588:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L244:
	ldrd	r0, r1, [r0, #4]
	bl	furi_string_cmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	file_browser_worker_is_in_start_folder, .-file_browser_worker_is_in_start_folder
	.section	.text.file_browser_worker_folder_exit,"ax",%progbits
	.align	1
	.global	file_browser_worker_folder_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_folder_exit, %function
file_browser_worker_folder_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L246
	mov	ip, #2
	.syntax unified
	sukima1615:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L246:
	ldr	r0, [r0]
	bl	furi_thread_get_id
	pop	{r3, lr}
	movs	r1, #8
	b	furi_thread_flags_set
	.size	file_browser_worker_folder_exit, .-file_browser_worker_folder_exit
	.section	.text.file_browser_worker_folder_refresh_sel,"ax",%progbits
	.align	1
	.global	file_browser_worker_folder_refresh_sel
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_folder_refresh_sel, %function
file_browser_worker_folder_refresh_sel:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L248
	mov	ip, #2
	.syntax unified
	sukima1638:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L248:
	ldr	r0, [r0, #80]
	cbz	r1, .L249
	bl	furi_string_set_str
.L250:
	ldr	r0, [r4]
	bl	furi_thread_get_id
	pop	{r4, lr}
	movs	r1, #16
	b	furi_thread_flags_set
.L249:
	bl	furi_string_reset
	b	.L250
	.size	file_browser_worker_folder_refresh_sel, .-file_browser_worker_folder_refresh_sel
	.section	.text.file_browser_worker_folder_refresh,"ax",%progbits
	.align	1
	.global	file_browser_worker_folder_refresh
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_folder_refresh, %function
file_browser_worker_folder_refresh:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	file_browser_worker_folder_refresh_sel
	.size	file_browser_worker_folder_refresh, .-file_browser_worker_folder_refresh
	.section	.text.file_browser_worker_load,"ax",%progbits
	.align	1
	.global	file_browser_worker_load
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_worker_load, %function
file_browser_worker_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L253
	mov	ip, #2
	.syntax unified
	sukima1680:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L253:
	strd	r1, r2, [r0, #20]
	ldr	r0, [r0]
	bl	furi_thread_get_id
	pop	{r3, lr}
	movs	r1, #2
	b	furi_thread_flags_set
	.size	file_browser_worker_load, .-file_browser_worker_load
