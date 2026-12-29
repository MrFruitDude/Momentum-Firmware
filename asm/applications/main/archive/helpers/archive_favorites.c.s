@ Main firmware build of applications/main/archive/helpers/archive_favorites.c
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
	.file	"archive_favorites.c"
	.text
	.section	.rodata.archive_favorites_temp_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/ext/favorites.tmp\000"
	.section	.text.archive_favorites_temp_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_temp_init, %function
archive_favorites_temp_init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r0
	ldr	r1, .L4
	mov	r2, sp
	mov	r0, r6
	bl	storage_common_stat
	str	r6, [r5]
	mov	r4, r0
	mov	r0, r6
	bl	storage_file_alloc
	str	r0, [r5, #4]
	cbnz	r4, .L2
	ldrd	r3, r2, [sp, #8]
	orrs	r3, r3, r2
	ite	ne
	movne	r4, #1
	moveq	r4, #0
.L3:
	movs	r3, #0
	strb	r4, [r5, #8]
	strb	r3, [r5, #9]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L2:
	subs	r4, r4, #3
	it	ne
	movne	r4, #1
	b	.L3
.L5:
	.align	2
.L4:
	.word	.LC0
	.size	archive_favorites_temp_init, .-archive_favorites_temp_init
	.section	.rodata.archive_favorites_reader_alloc.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"storage\000"
.LC2:
	.ascii	"/ext/favorites.txt\000"
	.section	.text.archive_favorites_reader_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_reader_alloc, %function
archive_favorites_reader_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, #548
	bl	malloc
	mov	r4, r0
	ldr	r0, .L11
	bl	furi_record_open
	str	r0, [r4]
	bl	storage_file_alloc
	str	r0, [r4, #4]
	bl	furi_string_alloc
	strb	r5, [r4, #13]
	str	r0, [r4, #8]
	cbz	r5, .L7
	mov	r0, r4
	ldr	r1, [r0], #16
	bl	archive_favorites_temp_init
.L7:
	movs	r3, #1
	ldr	r1, .L11+4
	ldr	r0, [r4, #4]
	mov	r2, r3
	bl	storage_file_open
	strb	r0, [r4, #12]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L12:
	.align	2
.L11:
	.word	.LC1
	.word	.LC2
	.size	archive_favorites_reader_alloc, .-archive_favorites_reader_alloc
	.section	.text.archive_favorites_temp_finish,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_temp_finish, %function
archive_favorites_temp_finish:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	mov	r5, r1
	bl	storage_file_is_open
	cbz	r0, .L15
	ldr	r0, [r4, #4]
	bl	storage_file_close
	cbnz	r0, .L15
	movs	r3, #1
	strb	r3, [r4, #9]
.L15:
	ldr	r0, [r4, #4]
	bl	storage_file_free
	ldrb	r3, [r4, #9]	@ zero_extendqisi2
	cbnz	r3, .L17
	cbz	r5, .L18
	cmp	r5, #3
	bne	.L17
.L18:
	ldr	r1, .L29
	ldr	r0, [r4]
	bl	storage_common_remove
	ldr	r2, .L29
	ldr	r1, .L29+4
	ldr	r0, [r4]
	bl	storage_common_rename
	cmp	r0, #2
	bne	.L13
.L28:
	ldr	r0, [r4]
	ldr	r1, .L29+4
	pop	{r3, r4, r5, lr}
	b	storage_common_remove
.L17:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cbnz	r3, .L13
	ldr	r1, .L29
	ldr	r0, [r4]
	bl	storage_file_exists
	cmp	r0, #0
	bne	.L28
.L13:
	pop	{r3, r4, r5, pc}
.L30:
	.align	2
.L29:
	.word	.LC2
	.word	.LC0
	.size	archive_favorites_temp_finish, .-archive_favorites_temp_finish
	.section	.text.archive_favorites_reader_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_reader_free, %function
archive_favorites_reader_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r6, [r0, #12]	@ zero_extendqisi2
	ldr	r0, [r0, #4]
	bl	storage_file_get_error
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl	storage_file_close
	ldrb	r3, [r4, #13]	@ zero_extendqisi2
	cbz	r3, .L32
	mov	r1, r5
	add	r0, r4, #16
	bl	archive_favorites_temp_finish
.L32:
	ldr	r0, [r4, #4]
	bl	storage_file_free
	ldr	r0, .L36
	bl	furi_record_close
	ldr	r0, [r4, #8]
	bl	furi_string_free
	mov	r0, r4
	bl	free
	mov	r0, r6
	pop	{r4, r5, r6, pc}
.L37:
	.align	2
.L36:
	.word	.LC1
	.size	archive_favorites_reader_free, .-archive_favorites_reader_free
	.section	.rodata.archive_favorites_temp_append.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"%s\012\000"
	.section	.text.archive_favorites_temp_append,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_temp_append, %function
archive_favorites_temp_append:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldrb	r3, [r0, #9]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L38
	ldr	r0, .L43
	bl	furi_string_alloc_printf
	mov	r6, r0
	bl	furi_string_size
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl	storage_file_is_open
	cbz	r0, .L40
.L42:
	mov	r0, r6
	ldr	r7, [r4, #4]
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r7
	bl	storage_file_write
	subs	r5, r5, r0
	it	ne
	movne	r5, #1
.L41:
	strb	r5, [r4, #9]
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_free
.L40:
	ldr	r1, .L43+4
	ldr	r0, [r4, #4]
	movs	r3, #4
	movs	r2, #2
	bl	storage_file_open
	cmp	r0, #0
	bne	.L42
	movs	r5, #1
	b	.L41
.L38:
	pop	{r3, r4, r5, r6, r7, pc}
.L44:
	.align	2
.L43:
	.word	.LC3
	.word	.LC0
	.size	archive_favorites_temp_append, .-archive_favorites_temp_append
	.section	.text.archive_favorites_reader_next,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_reader_next, %function
archive_favorites_reader_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbz	r3, .L52
	movs	r5, #0
	add	r6, r0, #36
.L53:
	ldr	r0, [r4, #8]
	bl	furi_string_reset
.L47:
	ldrd	r2, r3, [r4, #28]
	cmp	r3, r2
	bcc	.L49
	ldr	r0, [r4, #4]
	str	r5, [r4, #32]
	mov	r2, #512
	mov	r1, r6
	bl	storage_file_read
	str	r0, [r4, #28]
	ldr	r0, [r4, #4]
	bl	storage_file_get_error
	cbnz	r0, .L50
	ldr	r3, [r4, #28]
	cmp	r3, #0
	bne	.L47
.L50:
	str	r5, [r4, #28]
.L52:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L49:
	adds	r2, r3, #1
	add	r3, r3, r4
	str	r2, [r4, #32]
	ldrb	r1, [r3, #36]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	cmp	r1, #10
	beq	.L48
	bl	furi_string_push_back
	b	.L47
.L48:
	bl	furi_string_size
	cmp	r0, #0
	beq	.L53
	ldr	r0, [r4, #8]
	pop	{r4, r5, r6, lr}
	b	furi_string_get_cstr
	.size	archive_favorites_reader_next, .-archive_favorites_reader_next
	.section	.text.archive_favorites_replace,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_replace, %function
archive_favorites_replace:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	movs	r0, #1
	mov	r6, r1
	bl	archive_favorites_reader_alloc
	mov	r4, r0
.L62:
	mov	r0, r4
	bl	archive_favorites_reader_next
	mov	r5, r0
	cbnz	r0, .L63
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	archive_favorites_reader_free
.L63:
	ldr	r0, [r4, #8]
	mov	r1, r7
	bl	furi_string_equal
	cbz	r0, .L61
	cmp	r6, #0
	beq	.L62
	mov	r5, r6
.L61:
	mov	r1, r5
	add	r0, r4, #16
	bl	archive_favorites_temp_append
	b	.L62
	.size	archive_favorites_replace, .-archive_favorites_replace
	.section	.text.archive_favorites_count,"ax",%progbits
	.align	1
	.global	archive_favorites_count
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_count, %function
archive_favorites_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #0
	bl	archive_favorites_reader_alloc
	movs	r5, #0
	mov	r4, r0
.L70:
	mov	r0, r4
	bl	archive_favorites_reader_next
	mov	r6, r5
	adds	r5, r5, #1
	cmp	r0, #0
	bne	.L70
	mov	r0, r4
	bl	archive_favorites_reader_free
	uxth	r0, r6
	pop	{r4, r5, r6, pc}
	.size	archive_favorites_count, .-archive_favorites_count
	.section	.rodata.archive_favorites_read.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"/app:\000"
	.section	.text.archive_favorites_read,"ax",%progbits
	.align	1
	.global	archive_favorites_read
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_read, %function
archive_favorites_read:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	mov	r5, r0
	bl	archive_file_array_rm_all
	movs	r0, #0
	bl	archive_favorites_reader_alloc
	movs	r7, #0
	ldr	r9, .L91
	mov	r6, r0
	mov	r8, r7
.L73:
	mov	r0, r6
	bl	archive_favorites_reader_next
	mov	r4, r0
	cbnz	r0, .L79
	mov	r0, r6
	bl	archive_favorites_reader_free
	mov	r1, r7
	mov	r6, r0
	mov	r0, r5
	bl	archive_set_item_count
	cmp	r8, #0
	beq	.L80
	movs	r0, #1
	bl	archive_favorites_reader_alloc
	ldr	r7, .L91
	mov	r4, r0
.L84:
	mov	r0, r4
	bl	archive_favorites_reader_next
	mov	r5, r0
	cbnz	r0, .L85
	mov	r0, r4
	bl	archive_favorites_reader_free
.L80:
	mov	r0, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L79:
	movs	r2, #5
	mov	r1, r9
	bl	strncmp
	cbnz	r0, .L74
	mov	r1, r4
	mov	r0, r5
	bl	archive_app_is_available
	cbnz	r0, .L75
.L78:
	mov	r8, #1
	b	.L73
.L75:
	mov	r1, r4
	mov	r0, r5
	bl	archive_add_app_item
.L77:
	adds	r7, r7, #1
	uxth	r7, r7
	b	.L73
.L74:
	ldr	r0, [r6]
	mov	r2, sp
	mov	r1, r4
	bl	storage_common_stat
	cmp	r0, #0
	bne	.L78
	mov	r0, sp
	bl	file_info_is_dir
	mov	r2, r4
	mov	r1, r0
	mov	r0, r5
	bl	archive_add_file_item
	b	.L77
.L85:
	mov	r1, r7
	movs	r2, #5
	bl	strncmp
	mov	r1, r5
	cbnz	r0, .L82
	bl	archive_app_is_available
.L83:
	cmp	r0, #0
	beq	.L84
	mov	r1, r5
	add	r0, r4, #16
	bl	archive_favorites_temp_append
	b	.L84
.L82:
	ldr	r0, [r4]
	bl	storage_file_exists
	b	.L83
.L92:
	.align	2
.L91:
	.word	.LC4
	.size	archive_favorites_read, .-archive_favorites_read
	.section	.text.archive_favorites_delete,"ax",%progbits
	.align	1
	.global	archive_favorites_delete
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_delete, %function
archive_favorites_delete:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r0, r1, r2, r4, r5, lr}
	add	r1, sp, #24
	ldr	r0, [r1], #4
	str	r1, [sp, #4]
	bl	furi_string_alloc_vprintf
	movs	r1, #0
	mov	r5, r0
	bl	archive_favorites_replace
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	add	sp, sp, #16
	bx	lr
	.size	archive_favorites_delete, .-archive_favorites_delete
	.section	.text.archive_is_favorite,"ax",%progbits
	.align	1
	.global	archive_is_favorite
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_is_favorite, %function
archive_is_favorite:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r0, r1, r4, r5, r6, lr}
	add	r1, sp, #24
	ldr	r0, [r1], #4
	str	r1, [sp, #4]
	bl	furi_string_alloc_vprintf
	mov	r6, r0
	movs	r0, #0
	bl	archive_favorites_reader_alloc
	mov	r4, r0
.L96:
	mov	r0, r4
	bl	archive_favorites_reader_next
	mov	r5, r0
	cbz	r0, .L95
	ldr	r0, [r4, #8]
	mov	r1, r6
	bl	furi_string_equal
	cmp	r0, #0
	beq	.L96
.L95:
	mov	r0, r4
	bl	archive_favorites_reader_free
	mov	r0, r6
	bl	furi_string_free
	subs	r0, r5, #0
	it	ne
	movne	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	add	sp, sp, #16
	bx	lr
	.size	archive_is_favorite, .-archive_is_favorite
	.section	.text.archive_favorites_rename,"ax",%progbits
	.align	1
	.global	archive_favorites_rename
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_rename, %function
archive_favorites_rename:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	bl	furi_string_alloc_set_str
	mov	r1, r4
	mov	r5, r0
	bl	archive_favorites_replace
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	archive_favorites_rename, .-archive_favorites_rename
	.section	.text.archive_add_to_favorites,"ax",%progbits
	.align	1
	.global	archive_add_to_favorites
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_add_to_favorites, %function
archive_add_to_favorites:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	ldr	r1, .L104
	ldr	r0, .L104+4
	b	archive_file_append
.L105:
	.align	2
.L104:
	.word	.LC3
	.word	.LC2
	.size	archive_add_to_favorites, .-archive_add_to_favorites
	.section	.text.archive_favorites_save,"ax",%progbits
	.align	1
	.global	archive_favorites_save
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_save, %function
archive_favorites_save:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #20
	ldr	r0, .L109
	bl	furi_record_open
	mov	r1, r0
	add	r0, sp, #4
	bl	archive_favorites_temp_init
	movs	r4, #0
.L107:
	mov	r0, r5
	bl	archive_file_get_array_size
	cmp	r0, r4
	bhi	.L108
	add	r0, sp, #4
	movs	r1, #0
	bl	archive_favorites_temp_finish
	ldr	r0, .L109
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_record_close
.L108:
	mov	r1, r4
	mov	r0, r5
	bl	archive_get_file_at
	ldr	r0, [r0]
	bl	furi_string_get_cstr
	mov	r1, r0
	add	r0, sp, #4
	bl	archive_favorites_temp_append
	adds	r4, r4, #1
	b	.L107
.L110:
	.align	2
.L109:
	.word	.LC1
	.size	archive_favorites_save, .-archive_favorites_save
	.section	.rodata.archive_favorites_handle_setting_pin_unpin.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Unpin This Setting?\000"
.LC6:
	.ascii	"Pin This Setting?\000"
.LC7:
	.ascii	"It will no longer be\012accessible from the\012Favo"
	.ascii	"rites menu\000"
.LC8:
	.ascii	"It will be accessible from the\012Favorites menu\000"
.LC9:
	.ascii	"Unpin\000"
.LC10:
	.ascii	"Keep pinned\000"
.LC11:
	.ascii	"Go back\000"
.LC12:
	.ascii	"Pin\000"
.LC13:
	.ascii	"/app:setting/%s\000"
.LC14:
	.ascii	"dialogs\000"
.LC15:
	.ascii	"/app:setting/%s\012\000"
	.section	.text.archive_favorites_handle_setting_pin_unpin,"ax",%progbits
	.align	1
	.global	archive_favorites_handle_setting_pin_unpin
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_handle_setting_pin_unpin, %function
archive_favorites_handle_setting_pin_unpin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	bl	dialog_message_alloc
	mov	r4, r0
	mov	r0, r6
	bl	furi_string_alloc_set_str
	mov	r7, r0
	cbz	r5, .L112
	movs	r1, #47
	bl	furi_string_push_back
	mov	r1, r5
	mov	r0, r7
	bl	furi_string_cat_str
.L112:
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r8, r0
	ldr	r0, .L124
	bl	archive_is_favorite
	subs	r5, r0, #0
	ldr	r0, .L124+4
	ldr	r1, .L124+8
	mov	r6, #4
	mov	r3, #2
	it	ne
	movne	r1, r0
	strd	r6, r3, [sp]
	movs	r2, #64
	movs	r3, #0
	mov	r0, r4
	bl	dialog_message_set_header
	ldr	r0, .L124+12
	ldr	r1, .L124+16
	strd	r6, r6, [sp]
	cmp	r5, #0
	it	ne
	movne	r1, r0
	movs	r3, #32
	movs	r2, #64
	mov	r0, r4
	bl	dialog_message_set_text
	ldr	r2, .L124+20
	ldr	r0, .L124+24
	ldr	r3, .L124+28
	ldr	r1, .L124+32
	cmp	r5, #0
	itt	ne
	movne	r1, r0
	movne	r3, r2
	mov	r0, r4
	movs	r2, #0
	bl	dialog_message_set_buttons
	ldr	r0, .L124+36
	bl	furi_record_open
	mov	r1, r4
	bl	dialog_message_show
	mov	r6, r0
	ldr	r0, .L124+36
	bl	furi_record_close
	cbz	r5, .L116
	cmp	r6, #1
	bne	.L117
	ldr	r0, .L124
	mov	r1, r8
	bl	archive_favorites_delete
.L117:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	dialog_message_free
.L116:
	cmp	r6, #3
	bne	.L117
	ldr	r1, .L124+40
	ldr	r0, .L124+44
	mov	r2, r8
	bl	archive_file_append
	b	.L117
.L125:
	.align	2
.L124:
	.word	.LC13
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC10
	.word	.LC9
	.word	.LC12
	.word	.LC11
	.word	.LC14
	.word	.LC15
	.word	.LC2
	.size	archive_favorites_handle_setting_pin_unpin, .-archive_favorites_handle_setting_pin_unpin
