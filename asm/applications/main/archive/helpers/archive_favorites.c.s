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
	.section	.text.archive_favorites_read_line,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_read_line, %function
archive_favorites_read_line:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	furi_string_reset
	movs	r6, #0
	add	r7, r4, #12
.L2:
	ldrd	r2, r3, [r4, #4]
	cmp	r3, r2
	bcc	.L4
	ldr	r0, [r4]
	str	r6, [r4, #8]
	mov	r2, #512
	mov	r1, r7
	bl	storage_file_read
	str	r0, [r4, #4]
	ldr	r0, [r4]
	bl	storage_file_get_error
	cbnz	r0, .L5
	ldr	r3, [r4, #4]
	cmp	r3, #0
	bne	.L2
.L5:
	str	r6, [r4, #4]
	movs	r0, #0
.L3:
	pop	{r3, r4, r5, r6, r7, pc}
.L4:
	adds	r2, r3, #1
	add	r3, r3, r4
	str	r2, [r4, #8]
	ldrb	r1, [r3, #12]	@ zero_extendqisi2
	cmp	r1, #10
	beq	.L7
	mov	r0, r5
	bl	furi_string_push_back
	b	.L2
.L7:
	movs	r0, #1
	b	.L3
	.size	archive_favorites_read_line, .-archive_favorites_read_line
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
	ldr	r1, .L11
	mov	r2, sp
	mov	r0, r6
	bl	storage_common_stat
	str	r6, [r5]
	mov	r4, r0
	mov	r0, r6
	bl	storage_file_alloc
	str	r0, [r5, #4]
	cbnz	r4, .L9
	ldrd	r3, r2, [sp, #8]
	orrs	r3, r3, r2
	ite	ne
	movne	r4, #1
	moveq	r4, #0
.L10:
	movs	r3, #0
	strb	r4, [r5, #8]
	strb	r3, [r5, #9]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L9:
	subs	r4, r4, #3
	it	ne
	movne	r4, #1
	b	.L10
.L12:
	.align	2
.L11:
	.word	.LC0
	.size	archive_favorites_temp_init, .-archive_favorites_temp_init
	.section	.rodata.archive_favorites_temp_finish.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"/ext/favorites.txt\000"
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
	.word	.LC1
	.word	.LC0
	.size	archive_favorites_temp_finish, .-archive_favorites_temp_finish
	.section	.rodata.archive_favorites_temp_append.str1.1,"aMS",%progbits,1
.LC2:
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
	cbnz	r3, .L31
	ldr	r0, .L36
	bl	furi_string_alloc_printf
	mov	r6, r0
	bl	furi_string_size
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl	storage_file_is_open
	cbz	r0, .L33
.L35:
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
.L34:
	strb	r5, [r4, #9]
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_free
.L33:
	ldr	r1, .L36+4
	ldr	r0, [r4, #4]
	movs	r3, #4
	movs	r2, #2
	bl	storage_file_open
	cmp	r0, #0
	bne	.L35
	movs	r5, #1
	b	.L34
.L31:
	pop	{r3, r4, r5, r6, r7, pc}
.L37:
	.align	2
.L36:
	.word	.LC2
	.word	.LC0
	.size	archive_favorites_temp_append, .-archive_favorites_temp_append
	.section	.rodata.archive_favorites_count.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"storage\000"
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
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r0, .L49
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r5, r0
	mov	r0, #524
	bl	malloc
	str	r5, [r0]
	mov	r6, r0
	bl	furi_string_alloc
	movs	r3, #1
	ldr	r1, .L49+4
	mov	r7, r0
	mov	r2, r3
	mov	r0, r5
	bl	storage_file_open
	mov	r4, r0
	cbz	r0, .L40
	movs	r4, #0
.L39:
	mov	r1, r7
	mov	r0, r6
	bl	archive_favorites_read_line
	cbz	r0, .L40
	mov	r0, r7
	bl	furi_string_size
	cmp	r0, #0
	beq	.L39
	adds	r4, r4, #1
	uxth	r4, r4
	b	.L39
.L40:
	mov	r0, r5
	bl	storage_file_close
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	free
	mov	r0, r5
	bl	storage_file_free
	ldr	r0, .L49
	bl	furi_record_close
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L50:
	.align	2
.L49:
	.word	.LC3
	.word	.LC1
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
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r0
	sub	sp, sp, #44
	ldr	r0, .L94
	bl	furi_record_open
	str	r0, [sp, #4]
	bl	storage_file_alloc
	mov	r8, r0
	mov	r0, #524
	bl	malloc
	str	r8, [r0]
	mov	r9, r0
	bl	furi_string_alloc
	mov	r5, r0
	mov	r0, r6
	bl	archive_file_array_rm_all
	movs	r3, #1
	ldr	r1, .L94+4
	mov	r2, r3
	mov	r0, r8
	bl	storage_file_open
	mov	r7, r0
	cmp	r0, #0
	beq	.L66
	movs	r4, #0
	mov	fp, r4
.L53:
	mov	r1, r5
	mov	r0, r9
	bl	archive_favorites_read_line
	mov	r10, r0
	cmp	r0, #0
	beq	.L52
	mov	r0, r5
	bl	furi_string_size
	cmp	r0, #0
	beq	.L53
	ldr	r1, .L94+8
	movs	r2, #0
	mov	r0, r5
	bl	furi_string_search_str
	cbnz	r0, .L54
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	archive_app_is_available
	cbz	r0, .L55
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	archive_add_app_item
.L90:
	adds	r4, r4, #1
	uxth	r4, r4
	b	.L56
.L54:
	mov	r0, r5
	bl	furi_string_get_cstr
	add	r2, sp, #24
	mov	r1, r0
	ldr	r0, [sp, #4]
	bl	storage_common_stat
	cbz	r0, .L57
.L55:
	mov	fp, r10
.L56:
	mov	r0, r5
	bl	furi_string_reset
	b	.L53
.L57:
	add	r0, sp, #24
	bl	file_info_is_dir
	mov	r10, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r10
	mov	r2, r0
	mov	r0, r6
	bl	archive_add_file_item
	b	.L90
.L66:
	mov	fp, r0
	mov	r4, r0
.L52:
	mov	r0, r8
	bl	storage_file_close
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r9
	bl	free
	mov	r0, r8
	bl	storage_file_free
	ldr	r0, .L94
	bl	furi_record_close
	mov	r1, r4
	mov	r0, r6
	bl	archive_set_item_count
	cmp	fp, #0
	beq	.L59
	bl	furi_string_alloc
	mov	r4, r0
	ldr	r0, .L94
	bl	furi_record_open
	mov	r8, r0
	bl	storage_file_alloc
	mov	r5, r0
	mov	r0, #524
	bl	malloc
	mov	r1, r8
	str	r5, [r0]
	mov	r6, r0
	add	r0, sp, #12
	bl	archive_favorites_temp_init
	movs	r3, #1
	ldr	r1, .L94+4
	mov	r2, r3
	mov	r0, r5
	bl	storage_file_open
	cbz	r0, .L61
	ldr	r10, .L94+8
.L62:
	mov	r1, r4
	mov	r0, r6
	bl	archive_favorites_read_line
	cbz	r0, .L61
	mov	r0, r4
	bl	furi_string_size
	cmp	r0, #0
	beq	.L62
	movs	r2, #0
	mov	r1, r10
	mov	r0, r4
	bl	furi_string_search_str
	mov	r9, r0
	mov	r0, r4
	cmp	r9, #0
	bne	.L63
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r9
	bl	archive_app_is_available
.L93:
	cmp	r0, #0
	beq	.L62
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	add	r0, sp, #12
	bl	archive_favorites_temp_append
	b	.L62
.L63:
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	storage_file_exists
	b	.L93
.L61:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	storage_file_get_error
	mov	r4, r0
	mov	r0, r5
	bl	storage_file_close
	mov	r0, r6
	bl	free
	mov	r1, r4
	add	r0, sp, #12
	bl	archive_favorites_temp_finish
	mov	r0, r5
	bl	storage_file_free
	ldr	r0, .L94
	bl	furi_record_close
.L59:
	mov	r0, r7
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L95:
	.align	2
.L94:
	.word	.LC3
	.word	.LC1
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
	@ args = 4, pretend = 16, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r1, sp, #40
	ldr	r0, [r1], #4
	str	r1, [sp]
	bl	furi_string_alloc_vprintf
	mov	r8, r0
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, .L110
	bl	furi_record_open
	mov	r7, r0
	bl	storage_file_alloc
	mov	r4, r0
	mov	r0, #524
	bl	malloc
	mov	r1, r7
	str	r4, [r0]
	mov	r6, r0
	add	r0, sp, #4
	bl	archive_favorites_temp_init
	movs	r3, #1
	ldr	r1, .L110+4
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	mov	r7, r0
	cbz	r0, .L97
.L98:
	mov	r1, r5
	mov	r0, r6
	bl	archive_favorites_read_line
	cbz	r0, .L97
	mov	r0, r5
	bl	furi_string_size
	cmp	r0, #0
	beq	.L98
	mov	r1, r8
	mov	r0, r5
	bl	furi_string_equal
	cmp	r0, #0
	bne	.L98
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	add	r0, sp, #4
	bl	archive_favorites_temp_append
	b	.L98
.L97:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r4
	bl	storage_file_get_error
	mov	r5, r0
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r6
	bl	free
	mov	r1, r5
	add	r0, sp, #4
	bl	archive_favorites_temp_finish
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L110
	bl	furi_record_close
	mov	r0, r7
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	add	sp, sp, #16
	bx	lr
.L111:
	.align	2
.L110:
	.word	.LC3
	.word	.LC1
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
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	add	r1, sp, #32
	ldr	r0, [r1], #4
	str	r1, [sp, #4]
	bl	furi_string_alloc_vprintf
	mov	r8, r0
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, .L125
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	mov	r0, #524
	bl	malloc
	movs	r3, #1
	mov	r7, r0
	str	r4, [r0]
	ldr	r1, .L125+4
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	cbz	r0, .L113
.L114:
	mov	r1, r5
	mov	r0, r7
	bl	archive_favorites_read_line
	cbz	r0, .L113
	mov	r0, r5
	bl	furi_string_size
	cmp	r0, #0
	beq	.L114
	mov	r1, r8
	mov	r0, r5
	bl	furi_string_equal
	mov	r6, r0
	cmp	r0, #0
	beq	.L114
.L115:
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r7
	bl	free
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L125
	bl	furi_record_close
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	add	sp, sp, #16
	bx	lr
.L113:
	movs	r6, #0
	b	.L115
.L126:
	.align	2
.L125:
	.word	.LC3
	.word	.LC1
	.size	archive_is_favorite, .-archive_is_favorite
	.section	.rodata.archive_favorites_rename.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"%s\000"
	.section	.text.archive_favorites_rename,"ax",%progbits
	.align	1
	.global	archive_favorites_rename
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_rename, %function
archive_favorites_rename:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r0
	sub	sp, sp, #20
	ldr	r0, .L138
	mov	r9, r1
	bl	furi_record_open
	mov	r5, r0
	bl	storage_file_alloc
	mov	r4, r0
	mov	r0, #524
	bl	malloc
	mov	r1, r5
	str	r4, [r0]
	mov	r6, r0
	add	r0, sp, #4
	bl	archive_favorites_temp_init
	bl	furi_string_alloc
	mov	r5, r0
	bl	furi_string_alloc
	mov	r2, r7
	ldr	r1, .L138+4
	mov	r8, r0
	bl	furi_string_printf
	movs	r3, #1
	ldr	r1, .L138+8
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	mov	r7, r0
	cbnz	r0, .L129
.L132:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r4
	bl	storage_file_get_error
	mov	r5, r0
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r6
	bl	free
	mov	r1, r5
	add	r0, sp, #4
	bl	archive_favorites_temp_finish
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L138
	bl	furi_record_close
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L131:
	mov	r0, r5
	bl	furi_string_size
	cbz	r0, .L129
	mov	r1, r8
	mov	r0, r5
	bl	furi_string_equal
	cbnz	r0, .L133
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
.L130:
	add	r0, sp, #4
	bl	archive_favorites_temp_append
.L129:
	mov	r1, r5
	mov	r0, r6
	bl	archive_favorites_read_line
	cmp	r0, #0
	bne	.L131
	b	.L132
.L133:
	mov	r1, r9
	b	.L130
.L139:
	.align	2
.L138:
	.word	.LC3
	.word	.LC5
	.word	.LC1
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
	ldr	r1, .L141
	ldr	r0, .L141+4
	b	archive_file_append
.L142:
	.align	2
.L141:
	.word	.LC2
	.word	.LC1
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
	ldr	r0, .L146
	bl	furi_record_open
	mov	r1, r0
	add	r0, sp, #4
	bl	archive_favorites_temp_init
	movs	r4, #0
.L144:
	mov	r0, r5
	bl	archive_file_get_array_size
	cmp	r0, r4
	bhi	.L145
	add	r0, sp, #4
	movs	r1, #0
	bl	archive_favorites_temp_finish
	ldr	r0, .L146
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_record_close
.L145:
	mov	r1, r4
	mov	r0, r5
	bl	archive_get_file_at
	ldr	r0, [r0]
	bl	furi_string_get_cstr
	mov	r1, r0
	add	r0, sp, #4
	bl	archive_favorites_temp_append
	adds	r4, r4, #1
	b	.L144
.L147:
	.align	2
.L146:
	.word	.LC3
	.size	archive_favorites_save, .-archive_favorites_save
	.section	.rodata.archive_favorites_handle_setting_pin_unpin.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Unpin This Setting?\000"
.LC7:
	.ascii	"Pin This Setting?\000"
.LC8:
	.ascii	"It will no longer be\012accessible from the\012Favo"
	.ascii	"rites menu\000"
.LC9:
	.ascii	"It will be accessible from the\012Favorites menu\000"
.LC10:
	.ascii	"Unpin\000"
.LC11:
	.ascii	"Keep pinned\000"
.LC12:
	.ascii	"Go back\000"
.LC13:
	.ascii	"Pin\000"
.LC14:
	.ascii	"/app:setting/%s\000"
.LC15:
	.ascii	"dialogs\000"
.LC16:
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
	cbz	r5, .L149
	movs	r1, #47
	bl	furi_string_push_back
	mov	r1, r5
	mov	r0, r7
	bl	furi_string_cat_str
.L149:
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r8, r0
	ldr	r0, .L161
	bl	archive_is_favorite
	subs	r5, r0, #0
	ldr	r0, .L161+4
	ldr	r1, .L161+8
	mov	r6, #4
	mov	r3, #2
	it	ne
	movne	r1, r0
	strd	r6, r3, [sp]
	movs	r2, #64
	movs	r3, #0
	mov	r0, r4
	bl	dialog_message_set_header
	ldr	r0, .L161+12
	ldr	r1, .L161+16
	strd	r6, r6, [sp]
	cmp	r5, #0
	it	ne
	movne	r1, r0
	movs	r3, #32
	movs	r2, #64
	mov	r0, r4
	bl	dialog_message_set_text
	ldr	r2, .L161+20
	ldr	r0, .L161+24
	ldr	r3, .L161+28
	ldr	r1, .L161+32
	cmp	r5, #0
	itt	ne
	movne	r1, r0
	movne	r3, r2
	mov	r0, r4
	movs	r2, #0
	bl	dialog_message_set_buttons
	ldr	r0, .L161+36
	bl	furi_record_open
	mov	r1, r4
	bl	dialog_message_show
	mov	r6, r0
	ldr	r0, .L161+36
	bl	furi_record_close
	cbz	r5, .L153
	cmp	r6, #1
	bne	.L154
	ldr	r0, .L161
	mov	r1, r8
	bl	archive_favorites_delete
.L154:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	dialog_message_free
.L153:
	cmp	r6, #3
	bne	.L154
	ldr	r1, .L161+40
	ldr	r0, .L161+44
	mov	r2, r8
	bl	archive_file_append
	b	.L154
.L162:
	.align	2
.L161:
	.word	.LC14
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC11
	.word	.LC10
	.word	.LC13
	.word	.LC12
	.word	.LC15
	.word	.LC16
	.word	.LC1
	.size	archive_favorites_handle_setting_pin_unpin, .-archive_favorites_handle_setting_pin_unpin
