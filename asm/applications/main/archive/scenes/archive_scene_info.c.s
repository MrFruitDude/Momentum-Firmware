@ Main firmware build of applications/main/archive/scenes/archive_scene_info.c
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
	.file	"archive_scene_info.c"
	.text
	.section	.rodata.archive_scene_info_md5sum.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"MD5: \033*\000"
.LC2:
	.ascii	"%02x\000"
.LC3:
	.ascii	"\033*\000"
.LC4:
	.ascii	"MD5: \033*Error\000"
.LC5:
	.ascii	" \000"
	.section	.text.archive_scene_info_md5sum,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_info_md5sum, %function
archive_scene_info_md5sum:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #68
	ldr	r0, .L15
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	ldr	r0, [r5, #20]
	bl	archive_get_current_file
	ldr	r0, [r0]
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	mov	r8, r0
	cbnz	r0, .L2
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L15
	bl	furi_record_close
.L3:
	ldr	r1, .L15+4
	ldr	r6, .L15+8
	movs	r2, #64
	mov	r0, sp
	bl	strlcpy
	movs	r4, #27
.L12:
	movs	r2, #64
	mov	r1, r6
	mov	r0, sp
	subs	r4, r4, #1
	bl	strlcat
	ands	r4, r4, #255
	bne	.L12
	ldr	r1, .L15+12
	movs	r2, #64
	mov	r0, sp
	bl	strlcat
	ldr	r0, [r5, #308]
	mov	r1, sp
	bl	widget_element_text_box_set_text
	b	.L11
.L2:
	mov	r0, #512
	bl	malloc
	mov	r9, r0
	movs	r0, #88
	bl	malloc
	mov	r6, r0
	bl	mbedtls_md5_init
	mov	r0, r6
	bl	mbedtls_md5_starts
.L4:
	ldr	r0, [r5, #16]
	movs	r1, #5
	bl	scene_manager_get_scene_state
	cbz	r0, .L9
	mov	r2, #512
	mov	r1, r9
	mov	r0, r4
	bl	storage_file_read
	mov	r7, r0
	mov	r0, r4
	bl	storage_file_get_error
	cbz	r0, .L5
.L9:
	mov	r1, sp
	mov	r0, r6
	bl	mbedtls_md5_finish
	mov	r8, #0
.L6:
	mov	r0, r6
	bl	free
	mov	r0, r9
	bl	free
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L15
	bl	furi_record_close
	cmp	r8, #0
	beq	.L3
.L11:
	ldr	r0, [r5, #8]
	movs	r1, #2
	bl	view_dispatcher_switch_to_view
	movs	r0, #0
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L5:
	cbz	r7, .L7
	mov	r2, r7
	mov	r1, r9
	mov	r0, r6
	bl	mbedtls_md5_update
	b	.L4
.L7:
	mov	r1, sp
	mov	r0, r6
	bl	mbedtls_md5_finish
	ldr	r0, .L15+16
	bl	furi_string_alloc_set_str
	ldr	r1, .L15+20
	mov	r10, r0
	mov	fp, sp
.L10:
	ldrb	r2, [fp], #1	@ zero_extendqisi2
	mov	r0, r10
	adds	r7, r7, #1
	bl	furi_string_cat_printf
	cmp	r7, #16
	ldr	r1, .L15+20
	bne	.L10
	ldr	r1, .L15+12
	mov	r0, r10
	bl	furi_string_cat_str
	mov	r0, r10
	ldr	r7, [r5, #308]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	widget_element_text_box_set_text
	b	.L6
.L16:
	.align	2
.L15:
	.word	.LC0
	.word	.LC4
	.word	.LC5
	.word	.LC3
	.word	.LC1
	.word	.LC2
	.size	archive_scene_info_md5sum, .-archive_scene_info_md5sum
	.section	.rodata.archive_scene_info_dirwalk.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Size: %s\033#%.2f\033# %s\000"
.LC7:
	.ascii	"Size: %s\033#%.0f\033# %s\000"
.LC8:
	.ascii	"\000"
.LC9:
	.ascii	"... \000"
.LC10:
	.ascii	"Size: \033#Error\033#\000"
.LC11:
	.ascii	"Items: \033#Error\033#\000"
	.global	__aeabi_ul2d
	.global	__aeabi_dcmplt
	.global	__aeabi_dmul
.LC12:
	.ascii	"Items: %s\033#%lu\033#\000"
	.section	.text.archive_scene_info_dirwalk,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_info_dirwalk, %function
archive_scene_info_dirwalk:
	@ args = 0, pretend = 0, frame = 152
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #172
	ldr	r0, .L49
	bl	furi_record_open
	bl	dir_walk_alloc
	mov	r6, r0
	ldr	r0, [r4, #20]
	bl	archive_get_current_file
	ldr	r0, [r0]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	dir_walk_open
	cbnz	r0, .L33
.L46:
	ldr	r0, [r4, #308]
	ldr	r1, .L49+4
	bl	widget_element_text_box_set_text
	ldr	r0, [r4, #312]
	cmp	r0, #0
	beq	.L22
	ldr	r1, .L49+8
	bl	widget_element_text_box_set_text
	b	.L22
.L23:
	add	r0, sp, #24
	adds	r7, r7, #1
	bl	file_info_is_dir
	cbnz	r0, .L18
	ldr	r3, [sp, #32]
	adds	r3, r8, r3
	mov	r8, r3
	ldr	r3, [sp, #36]
	adc	r10, r10, r3
	b	.L24
.L26:
	ldr	r2, .L49+12
	ldr	r3, .L49+16
	cmp	r9, #0
	it	eq
	moveq	r2, r3
	b	.L28
.L33:
	movs	r7, #0
	ldr	fp, .L49+40
	mov	r8, r7
	mov	r10, r7
.L18:
	ldr	r0, [r4, #16]
	movs	r1, #5
	bl	scene_manager_get_scene_state
	cmp	r0, #0
	beq	.L22
	add	r2, sp, #24
	movs	r1, #0
	mov	r0, r6
	bl	dir_walk_read
	cmp	r0, #1
	mov	r5, r0
	beq	.L46
	cmp	r0, #2
	bne	.L23
	add	r0, sp, #24
	bl	file_info_is_dir
.L24:
	mov	r0, r8
	mov	r1, r10
	bl	__aeabi_ul2d
	strd	r0, [sp, #16]
	mov	r9, #0
.L27:
	ldrd	r0, [sp, #16]
	ldr	r3, .L49+20
	movs	r2, #0
	bl	__aeabi_dcmplt
	cmp	r0, #0
	bne	.L26
	ldrd	r0, [sp, #16]
	ldr	r3, .L49+24
	movs	r2, #0
	bl	__aeabi_dmul
	add	r9, r9, #1
	cmp	r9, #5
	strd	r0, [sp, #16]
	bne	.L27
	ldr	r2, .L49+12
.L28:
	ldr	r1, .L49+28
	ldr	r3, .L49+32
	ldr	r1, [r1, r9, lsl #2]
	str	r1, [sp, #8]
	vldr.64	d7, [sp, #16]
	cmp	r5, #2
	it	eq
	moveq	r3, fp
	vstr.64	d7, [sp]
	movs	r1, #128
	add	r0, sp, #40
	str	r3, [sp, #16]
	bl	snprintf
	ldr	r0, [r4, #308]
	add	r1, sp, #40
	bl	widget_element_text_box_set_text
	ldr	r2, [r4, #312]
	cbz	r2, .L30
	movs	r1, #128
	ldr	r3, [sp, #16]
	ldr	r2, .L49+36
	str	r7, [sp]
	add	r0, sp, #40
	bl	snprintf
	ldr	r0, [r4, #312]
	add	r1, sp, #40
	bl	widget_element_text_box_set_text
.L30:
	cmp	r5, #2
	bne	.L18
.L22:
	mov	r0, r6
	bl	dir_walk_free
	ldr	r0, .L49
	bl	furi_record_close
	ldr	r0, [r4, #8]
	movs	r1, #2
	bl	view_dispatcher_switch_to_view
	movs	r0, #0
	add	sp, sp, #172
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L50:
	.align	2
.L49:
	.word	.LC0
	.word	.LC10
	.word	.LC11
	.word	.LC6
	.word	.LC7
	.word	1083179008
	.word	1062207488
	.word	units
	.word	.LC9
	.word	.LC12
	.word	.LC8
	.size	archive_scene_info_dirwalk, .-archive_scene_info_dirwalk
	.section	.text.archive_scene_info_widget_callback,"ax",%progbits
	.align	1
	.global	archive_scene_info_widget_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_info_widget_callback, %function
archive_scene_info_widget_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #2
	bne	.L51
	mov	r1, r0
	ldr	r0, [r2, #8]
	b	view_dispatcher_send_custom_event
.L51:
	bx	lr
	.size	archive_scene_info_widget_callback, .-archive_scene_info_widget_callback
	.section	.rodata.archive_scene_info_on_enter.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Size: \033#%.2f\033# %s\000"
.LC14:
	.ascii	"Size: \033#%.0f\033# %s\000"
.LC15:
	.ascii	"Back\000"
.LC16:
	.ascii	"\033#%s\033#\000"
.LC17:
	.ascii	"Size: ... \033#0\033# %s\000"
.LC18:
	.ascii	"MD5: \033*Loading...\000"
.LC19:
	.ascii	"Items: ... \033#0\033#\000"
.LC20:
	.ascii	"ArchiveInfoWorker\000"
	.section	.text.archive_scene_info_on_enter,"ax",%progbits
	.align	1
	.global	archive_scene_info_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_info_on_enter, %function
archive_scene_info_on_enter:
	@ args = 0, pretend = 0, frame = 144
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #172
	ldr	r3, .L69
	str	r0, [sp]
	ldr	r2, .L69+4
	mov	r10, r0
	movs	r1, #0
	ldr	r0, [r0, #28]
	bl	widget_add_button_element
	bl	furi_string_alloc
	mov	r4, r0
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, [r10, #20]
	bl	archive_get_current_file
	mov	r1, r4
	mov	r7, r0
	movs	r2, #0
	ldr	r0, [r0]
	bl	path_extract_filename
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r8, #0
	mov	r3, r0
	ldr	r2, .L69+8
	movs	r1, #128
	mov	r9, #2
	add	r0, sp, #40
	bl	snprintf
	strd	r8, r9, [sp, #4]
	add	r3, sp, #40
	movs	r6, #1
	str	r3, [sp, #12]
	movs	r3, #13
	str	r3, [sp]
	str	r6, [sp, #16]
	movs	r3, #126
	mov	r2, r6
	mov	r1, r6
	ldr	r0, [r10, #28]
	bl	widget_add_text_box_element
	ldr	r0, [r7]
	bl	furi_string_get_cstr
	mov	r1, r5
	bl	path_extract_dirname
	mov	r0, r5
	ldr	fp, [r10, #28]
	bl	furi_string_get_cstr
	movs	r3, #20
	movs	r2, #12
	mov	r1, r6
	strd	r0, r6, [sp, #12]
	str	r3, [sp]
	strd	r8, r9, [sp, #4]
	movs	r3, #126
	mov	r0, fp
	bl	widget_add_text_box_element
	ldr	r0, [r7]
	bl	furi_string_get_cstr
	mov	r1, r4
	bl	path_extract_filename_no_ext
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #254
	mov	r1, r0
	add	r0, r10, #48
	bl	strlcpy
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, .L69+12
	bl	furi_record_open
	mov	r4, r0
	ldr	r0, [r7]
	bl	furi_string_get_cstr
	add	r2, sp, #24
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_stat
	cbz	r0, .L54
	ldr	r1, .L69+16
	add	r0, sp, #40
	bl	strcpy
.L55:
	movs	r6, #0
	b	.L57
.L54:
	add	r0, sp, #24
	bl	file_info_is_dir
	mov	r6, r0
	cmp	r0, #0
	beq	.L56
	ldr	r3, .L69+20
	ldr	r2, .L69+24
	ldr	r3, [r3]
	movs	r1, #128
	add	r0, sp, #40
	bl	snprintf
.L57:
	mov	r8, #0
	mov	r9, #2
	strd	r8, r9, [sp, #4]
	movs	r4, #1
	add	r3, sp, #40
	movs	r7, #13
	str	r3, [sp, #12]
	str	r4, [sp, #16]
	str	r7, [sp]
	ldr	r0, [r10, #28]
	movs	r3, #126
	movs	r2, #31
	mov	r1, r4
	bl	widget_add_text_box_element
	mov	r5, r0
	cmp	r6, #0
	bne	.L61
	ldr	r1, .L69+28
	ldr	r5, .L69+32
	movs	r2, #128
	add	r0, sp, #40
	bl	strlcpy
	movs	r4, #22
.L62:
	movs	r2, #128
	mov	r1, r5
	add	r0, sp, #40
	subs	r4, r4, #1
	bl	strlcat
	ands	r4, r4, #255
	bne	.L62
	ldr	r1, .L69+36
	movs	r2, #128
	add	r0, sp, #40
	bl	strlcat
	add	r3, sp, #40
	str	r3, [sp, #12]
	movs	r2, #2
	movs	r3, #1
	strd	r3, r2, [sp, #4]
	movs	r3, #24
	str	r3, [sp]
	str	r4, [sp, #16]
	ldr	r0, [r10, #28]
	movs	r3, #128
	movs	r2, #43
	mov	r1, r4
	bl	widget_add_text_box_element
	mov	r5, r0
	b	.L63
.L56:
	ldrd	r0, [sp, #32]
	bl	__aeabi_ul2d
	ldr	r9, .L69+68
	ldr	r7, .L69+40
	mov	fp, r6
	mov	r4, r0
	mov	r5, r1
	mov	r8, #0
	movs	r6, #0
.L59:
	mov	r2, r8
	mov	r3, r9
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dcmplt
	cbnz	r0, .L58
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dmul
	add	fp, fp, #1
	cmp	fp, #5
	mov	r4, r0
	mov	r5, r1
	bne	.L59
	ldr	r2, .L69+44
.L60:
	ldr	r3, .L69+20
	ldr	r3, [r3, fp, lsl #2]
	str	r3, [sp, #8]
	strd	r4, [sp]
	movs	r1, #128
	add	r0, sp, #40
	bl	snprintf
	b	.L55
.L58:
	ldr	r2, .L69+44
	ldr	r3, .L69+48
	cmp	fp, #0
	it	eq
	moveq	r2, r3
	b	.L60
.L61:
	ldr	r1, .L69+52
	add	r0, sp, #40
	bl	strcpy
	add	r3, sp, #40
	strd	r9, r3, [sp, #8]
	strd	r7, r8, [sp]
	str	r4, [sp, #16]
	mov	r1, r4
	ldr	r0, [r10, #28]
	movs	r3, #126
	movs	r2, #42
	bl	widget_add_text_box_element
	mov	r4, r0
.L63:
	strd	r5, r4, [r10, #308]
	ldr	r0, .L69+12
	bl	furi_record_close
	ldr	r0, [r10, #8]
	movs	r1, #2
	bl	view_dispatcher_switch_to_view
	ldr	r0, [r10, #16]
	movs	r2, #1
	movs	r1, #5
	bl	scene_manager_set_scene_state
	ldr	r1, .L69+56
	ldr	r2, .L69+60
	ldr	r0, .L69+64
	cmp	r6, #0
	it	eq
	moveq	r2, r1
	mov	r3, r10
	mov	r1, #1024
	bl	furi_thread_alloc_ex
	str	r0, [r10, #316]
	bl	furi_thread_start
	add	sp, sp, #172
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L70:
	.align	2
.L69:
	.word	archive_scene_info_widget_callback
	.word	.LC15
	.word	.LC16
	.word	.LC0
	.word	.LC10
	.word	units
	.word	.LC17
	.word	.LC18
	.word	.LC5
	.word	.LC3
	.word	1062207488
	.word	.LC13
	.word	.LC14
	.word	.LC19
	.word	archive_scene_info_md5sum
	.word	archive_scene_info_dirwalk
	.word	.LC20
	.word	1083179008
	.size	archive_scene_info_on_enter, .-archive_scene_info_on_enter
	.section	.text.archive_scene_info_on_event,"ax",%progbits
	.align	1
	.global	archive_scene_info_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_info_on_event, %function
archive_scene_info_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r3, [sp]	@ zero_extendqisi2
	cbnz	r3, .L73
	ldr	r0, [r0, #16]
	bl	scene_manager_previous_scene
	movs	r0, #1
.L72:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L73:
	movs	r0, #0
	b	.L72
	.size	archive_scene_info_on_event, .-archive_scene_info_on_event
	.section	.text.archive_scene_info_on_exit,"ax",%progbits
	.align	1
	.global	archive_scene_info_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_info_on_exit, %function
archive_scene_info_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r2, #0
	ldr	r0, [r0, #16]
	movs	r1, #5
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #316]
	cbz	r0, .L75
	bl	furi_thread_join
	ldr	r0, [r4, #316]
	bl	furi_thread_free
	movs	r3, #0
	str	r3, [r4, #316]
.L75:
	ldr	r0, [r4, #28]
	pop	{r4, lr}
	b	widget_reset
	.size	archive_scene_info_on_exit, .-archive_scene_info_on_exit
	.global	units
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"Bytes\000"
.LC22:
	.ascii	"KiB\000"
.LC23:
	.ascii	"MiB\000"
.LC24:
	.ascii	"GiB\000"
.LC25:
	.ascii	"TiB\000"
	.section	.data.units,"aw"
	.align	2
	.type	units, %object
	.size	units, 20
units:
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
