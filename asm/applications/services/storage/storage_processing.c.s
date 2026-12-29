@ Main firmware build of applications/services/storage/storage_processing.c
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
	.file	"storage_processing.c"
	.text
	.section	.rodata.storage_get_type_by_path.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/ext\000"
.LC1:
	.ascii	"/int\000"
.LC2:
	.ascii	"/mnt\000"
.LC3:
	.ascii	"/any\000"
	.section	.text.storage_get_type_by_path,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_get_type_by_path, %function
storage_get_type_by_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	furi_string_get_cstr
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_size
	cmp	r0, #4
	bls	.L2
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #47
	bne	.L4
.L2:
	ldr	r1, .L9
	movs	r2, #4
	mov	r0, r4
	bl	memcmp
	cbz	r0, .L3
	ldr	r1, .L9+4
	movs	r2, #4
	mov	r0, r4
	bl	memcmp
	cbz	r0, .L6
	ldr	r1, .L9+8
	movs	r2, #4
	mov	r0, r4
	bl	memcmp
	cbz	r0, .L7
	ldr	r1, .L9+12
	movs	r2, #4
	mov	r0, r4
	bl	memcmp
	cmp	r0, #0
	ite	ne
	movne	r0, #4
	moveq	r0, #3
.L3:
	pop	{r3, r4, r5, pc}
.L4:
	movs	r0, #4
	b	.L3
.L6:
	movs	r0, #1
	b	.L3
.L7:
	movs	r0, #2
	b	.L3
.L10:
	.align	2
.L9:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	storage_get_type_by_path, .-storage_get_type_by_path
	.section	.text.cstr_path_without_vfs_prefix,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cstr_path_without_vfs_prefix, %function
cstr_path_without_vfs_prefix:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_string_get_cstr
	mov	r4, r0
	bl	strlen
	cmp	r0, #4
	ite	ls
	addls	r0, r4, r0
	addhi	r0, r4, #4
	pop	{r4, pc}
	.size	cstr_path_without_vfs_prefix, .-cstr_path_without_vfs_prefix
	.section	.text.get_storage_by_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_storage_by_file, %function
get_storage_by_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r4, r1
	add	r7, r1, #72
	movs	r5, #0
.L14:
	mov	r1, r4
	mov	r0, r6
	bl	storage_has_file
	cmp	r0, #0
	it	ne
	movne	r5, r4
	adds	r4, r4, #24
	cmp	r4, r7
	bne	.L14
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
	.size	get_storage_by_file, .-get_storage_by_file
	.section	.text.storage_process_file_seek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_file_seek, %function
storage_process_file_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	adds	r1, r0, #4
	mov	r0, r4
	mov	r5, r2
	mov	r6, r3
	bl	get_storage_by_file
	cbz	r0, .L21
	ldr	r3, [r0]
	ldr	r7, [r3, #16]
	mov	r2, r5
	mov	r3, r6
	mov	r1, r4
	mov	ip, r7
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L21:
	movs	r3, #4
	strb	r3, [r4, #5]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	storage_process_file_seek, .-storage_process_file_seek
	.section	.rodata.storage_path_trim_trailing_slashes.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"/\000"
	.section	.text.storage_path_trim_trailing_slashes,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_path_trim_trailing_slashes, %function
storage_path_trim_trailing_slashes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L25
	mov	r4, r0
.L23:
	mov	r1, r5
	mov	r0, r4
	bl	furi_string_end_with_str
	cbnz	r0, .L24
	pop	{r3, r4, r5, pc}
.L24:
	mov	r0, r4
	bl	furi_string_size
	subs	r1, r0, #1
	mov	r0, r4
	bl	furi_string_left
	b	.L23
.L26:
	.align	2
.L25:
	.word	.LC4
	.size	storage_path_trim_trailing_slashes, .-storage_path_trim_trailing_slashes
	.section	.rodata.storage_get_data.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"/any is deprecated, use /ext instead\000"
.LC6:
	.ascii	"Storage\000"
	.section	.text.storage_get_data,"ax",%progbits
	.align	1
	.global	storage_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_get_data, %function
storage_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	mov	r5, r2
	bl	storage_get_type_by_path
	cmp	r0, #3
	mov	r3, r0
	bhi	.L30
	bne	.L29
	ldr	r2, .L32
	ldr	r1, .L32+4
	bl	furi_log_print_format
	ldr	r3, .L32+8
	movs	r2, #4
	movs	r1, #0
	mov	r0, r6
	bl	furi_string_replace_at
	movs	r3, #0
.L29:
	movs	r2, #24
	mla	r4, r2, r3, r4
	adds	r4, r4, #4
	mov	r0, r4
	bl	storage_data_status
	cbnz	r0, .L31
	str	r4, [r5]
.L28:
	pop	{r4, r5, r6, pc}
.L30:
	movs	r0, #6
	b	.L28
.L31:
	movs	r0, #1
	b	.L28
.L33:
	.align	2
.L32:
	.word	.LC5
	.word	.LC6
	.word	.LC0
	.size	storage_get_data, .-storage_get_data
	.section	.text.storage_process_common_stat,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_common_stat, %function
storage_process_common_stat:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r2
	add	r2, sp, #4
	mov	r5, r1
	bl	storage_get_data
	cbnz	r0, .L35
	ldr	r6, [sp, #4]
	ldr	r3, [r6]
	mov	r0, r5
	ldr	r7, [r3, #68]
	bl	cstr_path_without_vfs_prefix
	mov	r2, r4
	mov	r1, r0
	mov	r3, r7
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	r3
.L35:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	storage_process_common_stat, .-storage_process_common_stat
	.section	.text.storage_process_common_mkdir,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_common_mkdir, %function
storage_process_common_mkdir:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r2, sp, #4
	mov	r5, r1
	bl	storage_get_data
	cbnz	r0, .L37
	ldr	r4, [sp, #4]
	mov	r0, r4
	bl	storage_data_timestamp
	ldr	r3, [r4]
	mov	r0, r5
	ldr	r6, [r3, #76]
	bl	cstr_path_without_vfs_prefix
	mov	r3, r6
	mov	r1, r0
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	r3
.L37:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_process_common_mkdir, .-storage_process_common_mkdir
	.section	.text.storage_process_file_open,"ax",%progbits
	.align	1
	.global	storage_process_file_open
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_file_open, %function
storage_process_file_open:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	mov	r4, r1
	add	r2, sp, #4
	mov	r1, r5
	ldrb	r8, [sp, #32]	@ zero_extendqisi2
	mov	r7, r3
	bl	storage_get_data
	strb	r0, [r4, #5]
	cbnz	r0, .L41
	ldr	r6, [sp, #4]
	mov	r0, r5
	mov	r1, r6
	bl	storage_path_already_open
	cbz	r0, .L40
	movs	r3, #9
	strb	r3, [r4, #5]
.L41:
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L40:
	lsls	r3, r7, #30
	bpl	.L42
	mov	r0, r6
	bl	storage_data_timestamp
.L42:
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	storage_push_storage_file
	mov	r0, r5
	bl	cstr_path_without_vfs_prefix
	ldr	r3, [r6]
	str	r8, [sp, #32]
	ldr	r5, [r3]
	mov	r2, r0
	mov	r3, r7
	mov	r1, r4
	mov	r0, r6
	mov	ip, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
	.size	storage_process_file_open, .-storage_process_file_open
	.section	.text.storage_process_file_close,"ax",%progbits
	.align	1
	.global	storage_process_file_close
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_file_close, %function
storage_process_file_close:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r7, r0
	adds	r1, r0, #4
	mov	r0, r4
	bl	get_storage_by_file
	mov	r5, r0
	cbnz	r0, .L47
	movs	r3, #4
	strb	r3, [r4, #5]
	mov	r6, r0
.L48:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L47:
	ldr	r3, [r0]
	mov	r1, r4
	ldr	r3, [r3, #4]
	blx	r3
	mov	r1, r5
	mov	r6, r0
	mov	r0, r4
	bl	storage_pop_storage_file
	movs	r3, #3
	ldr	r0, [r7, #84]
	strb	r3, [sp, #4]
	add	r1, sp, #4
	bl	furi_pubsub_publish
	b	.L48
	.size	storage_process_file_close, .-storage_process_file_close
	.section	.text.storage_process_dir_open,"ax",%progbits
	.align	1
	.global	storage_process_dir_open
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_dir_open, %function
storage_process_dir_open:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r2
	mov	r4, r1
	add	r2, sp, #4
	mov	r1, r5
	bl	storage_get_data
	strb	r0, [r4, #5]
	cbnz	r0, .L52
	ldr	r6, [sp, #4]
	mov	r0, r5
	mov	r1, r6
	bl	storage_path_already_open
	cbz	r0, .L51
	movs	r3, #9
	strb	r3, [r4, #5]
.L52:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L51:
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	storage_push_storage_file
	ldr	r3, [r6]
	mov	r0, r5
	ldr	r7, [r3, #44]
	bl	cstr_path_without_vfs_prefix
	mov	r1, r4
	mov	r2, r0
	mov	r3, r7
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	r3
	.size	storage_process_dir_open, .-storage_process_dir_open
	.section	.text.storage_process_dir_close,"ax",%progbits
	.align	1
	.global	storage_process_dir_close
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_dir_close, %function
storage_process_dir_close:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r7, r0
	adds	r1, r0, #4
	mov	r0, r4
	bl	get_storage_by_file
	mov	r5, r0
	cbnz	r0, .L54
	movs	r3, #4
	strb	r3, [r4, #5]
	mov	r6, r0
.L55:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L54:
	ldr	r3, [r0]
	mov	r1, r4
	ldr	r3, [r3, #48]
	blx	r3
	mov	r1, r5
	mov	r6, r0
	mov	r0, r4
	bl	storage_pop_storage_file
	movs	r3, #4
	ldr	r0, [r7, #84]
	strb	r3, [sp, #4]
	add	r1, sp, r3
	bl	furi_pubsub_publish
	b	.L55
	.size	storage_process_dir_close, .-storage_process_dir_close
	.section	.text.storage_process_dir_read,"ax",%progbits
	.align	1
	.global	storage_process_dir_read
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_dir_read, %function
storage_process_dir_read:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	adds	r1, r0, #4
	mov	r0, r4
	ldrh	r7, [sp, #24]
	mov	r5, r2
	mov	r6, r3
	bl	get_storage_by_file
	cbz	r0, .L60
	ldr	r3, [r0]
	str	r7, [sp, #24]
	ldr	r7, [r3, #52]
	mov	r2, r5
	mov	r3, r6
	mov	r1, r4
	mov	ip, r7
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L60:
	movs	r3, #4
	strb	r3, [r4, #5]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	storage_process_dir_read, .-storage_process_dir_read
	.section	.text.storage_process_dir_rewind,"ax",%progbits
	.align	1
	.global	storage_process_dir_rewind
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_dir_rewind, %function
storage_process_dir_rewind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	adds	r1, r0, #4
	mov	r0, r4
	bl	get_storage_by_file
	cbz	r0, .L65
	ldr	r3, [r0]
	mov	r1, r4
	ldr	r3, [r3, #56]
	pop	{r4, lr}
	bx	r3
.L65:
	movs	r3, #4
	strb	r3, [r4, #5]
	pop	{r4, pc}
	.size	storage_process_dir_rewind, .-storage_process_dir_rewind
	.section	.rodata.storage_process_alias.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"/data\000"
.LC8:
	.ascii	"/ext/apps_data/\000"
.LC9:
	.ascii	"/ext/apps_data\000"
.LC10:
	.ascii	"/assets\000"
.LC11:
	.ascii	"/ext/apps_assets/\000"
.LC12:
	.ascii	"/ext/.int\000"
	.section	.text.storage_process_alias,"ax",%progbits
	.align	1
	.global	storage_process_alias
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_alias, %function
storage_process_alias:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	mov	r6, r0
	ldr	r1, .L81
	mov	r0, r5
	mov	r8, r2
	mov	r7, r3
	bl	furi_string_start_with_str
	mov	r9, r0
	cbz	r0, .L67
	ldr	r0, .L81+4
	bl	furi_string_alloc_set_str
	mov	r4, r0
	mov	r0, r8
	bl	furi_thread_get_appid
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_cat_str
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #5
	mov	r3, r0
	movs	r1, #0
	mov	r0, r5
	bl	furi_string_replace_at
	cbz	r7, .L73
	movs	r2, #0
	mov	r1, r4
	mov	r0, r6
	bl	storage_process_common_stat
	cbz	r0, .L73
	ldr	r1, .L81+8
	mov	r0, r4
	bl	furi_string_set_str
	mov	r1, r4
	mov	r0, r6
	bl	storage_process_common_mkdir
	ldr	r1, .L81+12
	mov	r0, r4
	bl	furi_string_cat_str
	mov	r0, r8
	bl	furi_thread_get_appid
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_cat_str
.L80:
	mov	r1, r4
	mov	r0, r6
	bl	storage_process_common_mkdir
	b	.L73
.L67:
	ldr	r1, .L81+16
	mov	r0, r5
	bl	furi_string_start_with_str
	mov	r7, r0
	cbz	r0, .L71
	ldr	r0, .L81+20
	bl	furi_string_alloc_set_str
	mov	r4, r0
	mov	r0, r8
	bl	furi_thread_get_appid
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_cat_str
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #7
	mov	r3, r0
	mov	r1, r9
	mov	r0, r5
	bl	furi_string_replace_at
.L73:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	furi_string_free
.L71:
	ldr	r1, .L81+24
	mov	r0, r5
	bl	furi_string_start_with_str
	cbz	r0, .L66
	movs	r2, #4
	mov	r1, r7
	ldr	r3, .L81+28
	mov	r0, r5
	bl	furi_string_replace_at
	ldr	r0, .L81+28
	bl	furi_string_alloc_set_str
	mov	r2, r7
	mov	r4, r0
	mov	r1, r0
	mov	r0, r6
	bl	storage_process_common_stat
	cmp	r0, #0
	beq	.L73
	b	.L80
.L66:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L82:
	.align	2
.L81:
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC4
	.word	.LC10
	.word	.LC11
	.word	.LC1
	.word	.LC12
	.size	storage_process_alias, .-storage_process_alias
	.section	.text.storage_process_message_internal,"ax",%progbits
	.align	1
	.global	storage_process_message_internal
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_message_internal, %function
storage_process_message_internal:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	mov	r5, r0
	mov	r4, r1
	cmp	r3, #35
	bhi	.L84
	tbh	[pc, r3, lsl #1]
.L86:
	.2byte	(.L121-.L86)/2
	.2byte	(.L120-.L86)/2
	.2byte	(.L119-.L86)/2
	.2byte	(.L118-.L86)/2
	.2byte	(.L117-.L86)/2
	.2byte	(.L116-.L86)/2
	.2byte	(.L115-.L86)/2
	.2byte	(.L114-.L86)/2
	.2byte	(.L113-.L86)/2
	.2byte	(.L112-.L86)/2
	.2byte	(.L111-.L86)/2
	.2byte	(.L110-.L86)/2
	.2byte	(.L109-.L86)/2
	.2byte	(.L108-.L86)/2
	.2byte	(.L107-.L86)/2
	.2byte	(.L106-.L86)/2
	.2byte	(.L105-.L86)/2
	.2byte	(.L104-.L86)/2
	.2byte	(.L103-.L86)/2
	.2byte	(.L102-.L86)/2
	.2byte	(.L101-.L86)/2
	.2byte	(.L100-.L86)/2
	.2byte	(.L99-.L86)/2
	.2byte	(.L98-.L86)/2
	.2byte	(.L97-.L86)/2
	.2byte	(.L96-.L86)/2
	.2byte	(.L95-.L86)/2
	.2byte	(.L94-.L86)/2
	.2byte	(.L93-.L86)/2
	.2byte	(.L92-.L86)/2
	.2byte	(.L91-.L86)/2
	.2byte	(.L90-.L86)/2
	.2byte	(.L89-.L86)/2
	.2byte	(.L88-.L86)/2
	.2byte	(.L87-.L86)/2
	.2byte	(.L85-.L86)/2
	.p2align 1
.L121:
	ldr	r3, [r1, #8]
	ldr	r0, [r3, #4]
	bl	furi_string_alloc_set_str
	ldr	r2, [r4, #8]
	mov	r1, r0
	ldr	r2, [r2, #12]
	mov	r6, r0
	movs	r3, #1
	mov	r0, r5
	bl	storage_process_alias
	ldrd	r1, r7, [r4, #8]
	ldrb	r2, [r1, #9]	@ zero_extendqisi2
	ldrb	r3, [r1, #8]	@ zero_extendqisi2
	str	r2, [sp]
	ldr	r1, [r1]
	mov	r2, r6
	mov	r0, r5
	bl	storage_process_file_open
.L147:
	strb	r0, [r7]
	b	.L122
.L120:
	ldrd	r3, r6, [r1, #8]
	ldr	r1, [r3]
	bl	storage_process_file_close
.L183:
	strb	r0, [r6]
	b	.L84
.L85:
	ldr	r1, [r1, #8]
	movs	r3, #1
	ldr	r2, [r1, #12]
	ldr	r1, [r1]
	bl	storage_process_file_seek
	cbnz	r0, .L119
	ldr	r3, [r4, #12]
	strh	r0, [r3]	@ movhi
.L84:
	ldr	r0, [r4]
	movs	r1, #1
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_event_flag_set
.L119:
	ldr	r3, [r4, #8]
	ldr	r7, [r4, #12]
	ldrh	r9, [r3, #8]
	ldrd	r6, r8, [r3]
	adds	r1, r5, #4
	mov	r0, r6
	bl	get_storage_by_file
	mov	r1, r0
	cbnz	r0, .L123
	movs	r3, #4
	strb	r3, [r6, #5]
.L124:
	strh	r1, [r7]	@ movhi
	b	.L84
.L123:
	ldr	r3, [r0]
	mov	r1, r6
	ldr	r5, [r3, #8]
	mov	r2, r8
	mov	r3, r9
	blx	r5
	mov	r1, r0
	b	.L124
.L118:
	ldr	r3, [r1, #8]
	ldr	r7, [r1, #12]
	ldrh	r10, [r3, #8]
	ldrd	r6, r9, [r3]
	adds	r1, r0, #4
	mov	r0, r6
	bl	get_storage_by_file
	mov	r5, r0
	cbnz	r0, .L125
	movs	r3, #4
	strb	r3, [r6, #5]
.L126:
	strh	r5, [r7]	@ movhi
	b	.L84
.L125:
	bl	storage_data_timestamp
	ldr	r3, [r5]
	mov	r0, r5
	ldr	r8, [r3, #12]
	mov	r2, r9
	mov	r3, r10
	mov	r1, r6
	blx	r8
	mov	r5, r0
	b	.L126
.L117:
	ldrd	r1, r6, [r1, #8]
	ldrb	r3, [r1, #8]	@ zero_extendqisi2
	ldrd	r1, r2, [r1]
	bl	storage_process_file_seek
	b	.L183
.L116:
	ldr	r3, [r1, #8]
	ldr	r6, [r1, #12]
	ldr	r7, [r3]
	adds	r1, r0, #4
	mov	r0, r7
	bl	get_storage_by_file
	cbnz	r0, .L127
.L189:
	movs	r3, #4
	movs	r0, #0
	strb	r3, [r7, #5]
	mov	r1, r0
.L136:
	strd	r0, r1, [r6]
	b	.L84
.L127:
	ldr	r3, [r0]
	ldr	r3, [r3, #20]
.L188:
	mov	r1, r7
	blx	r3
	b	.L136
.L93:
	ldr	r3, [r1, #8]
	ldr	r8, [r1, #12]
	ldr	r9, [r3]
	adds	r1, r0, #4
	mov	r0, r9
	ldrd	r6, [r3, #8]
	bl	get_storage_by_file
	mov	r3, r0
	cbnz	r0, .L129
	movs	r2, #4
	strb	r2, [r9, #5]
.L130:
	strb	r3, [r8]
	b	.L84
.L129:
	ldr	r3, [r0]
	mov	r2, r6
	ldr	r5, [r3, #40]
	mov	r1, r9
	mov	r3, r7
	blx	r5
	mov	r3, r0
	b	.L130
.L115:
	ldr	r3, [r1, #8]
	ldr	r7, [r1, #12]
	ldr	r6, [r3]
	adds	r1, r0, #4
	mov	r0, r6
	bl	get_storage_by_file
	mov	r5, r0
	cbnz	r0, .L131
.L187:
	movs	r3, #4
	strb	r3, [r6, #5]
.L134:
	strb	r5, [r7]
	b	.L84
.L131:
	bl	storage_data_timestamp
	ldr	r3, [r5]
	ldr	r3, [r3, #24]
.L186:
	mov	r0, r5
	mov	r1, r6
	blx	r3
	mov	r5, r0
	b	.L134
.L113:
	ldr	r3, [r1, #8]
	ldr	r7, [r1, #12]
	ldr	r6, [r3]
	adds	r1, r0, #4
	mov	r0, r6
	bl	get_storage_by_file
	mov	r5, r0
	cmp	r0, #0
	beq	.L187
	bl	storage_data_timestamp
	ldr	r3, [r5]
	ldr	r3, [r3, #32]
	b	.L186
.L114:
	ldr	r3, [r1, #8]
	ldr	r6, [r1, #12]
	ldr	r7, [r3]
	adds	r1, r0, #4
	mov	r0, r7
	bl	get_storage_by_file
	cmp	r0, #0
	beq	.L189
	ldr	r3, [r0]
	ldr	r3, [r3, #28]
	b	.L188
.L112:
	ldr	r3, [r1, #8]
	ldr	r7, [r1, #12]
	ldr	r6, [r3]
	adds	r1, r0, #4
	mov	r0, r6
	bl	get_storage_by_file
	mov	r3, r0
	cbnz	r0, .L137
.L191:
	movs	r2, #4
	strb	r2, [r6, #5]
.L142:
	strb	r3, [r7]
	b	.L84
.L137:
	ldr	r3, [r0]
	mov	r1, r6
	ldr	r3, [r3, #36]
	blx	r3
.L190:
	mov	r3, r0
	b	.L142
.L111:
	ldr	r3, [r1, #8]
	ldr	r0, [r3, #4]
	bl	furi_string_alloc_set_str
	ldr	r2, [r4, #8]
	mov	r6, r0
	mov	r1, r0
	ldr	r2, [r2, #8]
	mov	r0, r5
	movs	r3, #1
	bl	storage_process_alias
	ldrd	r3, r7, [r4, #8]
	mov	r2, r6
	ldr	r1, [r3]
	mov	r0, r5
	bl	storage_process_dir_open
	b	.L147
.L110:
	ldrd	r3, r6, [r1, #8]
	ldr	r1, [r3]
	bl	storage_process_dir_close
	b	.L183
.L109:
	ldrd	r1, r6, [r1, #8]
	ldrh	r3, [r1, #12]
	str	r3, [sp]
	ldrd	r2, r3, [r1, #4]
	ldr	r1, [r1]
	bl	storage_process_dir_read
	b	.L183
.L108:
	ldrd	r3, r6, [r1, #8]
	ldr	r1, [r3]
	bl	storage_process_dir_rewind
	b	.L183
.L107:
	ldr	r3, [r1, #8]
	ldr	r7, [r1, #12]
	ldrd	r6, r8, [r3]
	adds	r1, r0, #4
	mov	r0, r6
	bl	get_storage_by_file
	mov	r3, r0
	cmp	r0, #0
	beq	.L191
	ldr	r3, [r0]
	ldr	r3, [r3, #60]
.L192:
	mov	r2, r8
	mov	r1, r6
	blx	r3
	b	.L190
.L106:
	ldr	r3, [r1, #8]
	ldr	r7, [r1, #12]
	ldrd	r6, r8, [r3]
	adds	r1, r0, #4
	mov	r0, r6
	bl	get_storage_by_file
	mov	r3, r0
	cmp	r0, #0
	beq	.L191
	ldr	r3, [r0]
	ldr	r3, [r3, #64]
	b	.L192
.L105:
	ldr	r3, [r1, #8]
	ldr	r0, [r3]
	bl	furi_string_alloc_set_str
	ldr	r2, [r4, #8]
	mov	r1, r0
	ldr	r2, [r2, #8]
	mov	r6, r0
	movs	r3, #0
	mov	r0, r5
	bl	storage_process_alias
	ldr	r3, [r4, #8]
	ldr	r7, [r4, #12]
	ldr	r8, [r3, #4]
	mov	r0, r5
	add	r2, sp, #12
	mov	r1, r6
	bl	storage_get_data
	mov	r5, r0
	cbnz	r0, .L143
	ldr	r0, [sp, #12]
	bl	storage_data_get_timestamp
	str	r0, [r8]
.L143:
	strb	r5, [r7]
.L122:
	cmp	r6, #0
	beq	.L84
	mov	r0, r6
	b	.L185
.L104:
	ldr	r3, [r1, #8]
	ldr	r0, [r3]
	bl	furi_string_alloc_set_str
	ldr	r2, [r4, #8]
	mov	r6, r0
	mov	r1, r0
	ldr	r2, [r2, #8]
	mov	r0, r5
	movs	r3, #0
	bl	storage_process_alias
	ldrd	r3, r7, [r4, #8]
	mov	r1, r6
	ldr	r2, [r3, #4]
	mov	r0, r5
	bl	storage_process_common_stat
	b	.L147
.L103:
	ldr	r3, [r1, #8]
	ldr	r0, [r3]
	bl	furi_string_alloc_set_str
	ldr	r2, [r4, #8]
	mov	r1, r0
	ldr	r2, [r2, #4]
	mov	r6, r0
	movs	r3, #0
	mov	r0, r5
	bl	storage_process_alias
	add	r2, sp, #12
	mov	r1, r6
	mov	r0, r5
	ldr	r7, [r4, #12]
	bl	storage_get_data
	cmp	r0, #0
	bne	.L147
	ldr	r5, [sp, #12]
	mov	r0, r6
	mov	r1, r5
	bl	storage_path_already_open
	cbnz	r0, .L156
	mov	r0, r5
	bl	storage_data_timestamp
	ldr	r3, [r5]
	mov	r0, r6
	ldr	r8, [r3, #72]
	bl	cstr_path_without_vfs_prefix
	mov	r1, r0
	mov	r0, r5
	blx	r8
	b	.L147
.L156:
	movs	r0, #9
	b	.L147
.L92:
	ldr	r3, [r1, #8]
	ldr	r0, [r3]
	bl	furi_string_alloc_set_str
	ldr	r3, [r4, #8]
	mov	r6, r0
	ldr	r0, [r3, #4]
	bl	furi_string_alloc_set_str
	ldr	r2, [r4, #8]
	mov	r7, r0
	ldr	r2, [r2, #8]
	movs	r3, #0
	mov	r1, r6
	mov	r0, r5
	bl	storage_process_alias
	ldr	r2, [r4, #8]
	movs	r3, #0
	ldr	r2, [r2, #8]
	mov	r1, r7
	mov	r0, r5
	bl	storage_process_alias
	mov	r0, r6
	ldr	r8, [r4, #12]
	bl	storage_get_type_by_path
	mov	r9, r0
	mov	r0, r7
	bl	storage_get_type_by_path
	cmp	r9, r0
	bne	.L157
	add	r2, sp, #12
	mov	r1, r6
	mov	r0, r5
	bl	storage_get_data
	cbnz	r0, .L150
	ldr	r5, [sp, #12]
	mov	r0, r6
	mov	r1, r5
	bl	storage_path_already_open
	cbnz	r0, .L158
	mov	r0, r5
	bl	storage_data_timestamp
	ldr	r3, [r5]
	mov	r0, r6
	ldr	r10, [r3, #88]
	bl	cstr_path_without_vfs_prefix
	mov	r9, r0
	mov	r0, r7
	bl	cstr_path_without_vfs_prefix
	mov	r1, r9
	mov	r2, r0
	mov	r0, r5
	blx	r10
.L150:
	strb	r0, [r8]
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r7
.L185:
	bl	furi_string_free
	b	.L84
.L157:
	movs	r0, #8
	b	.L150
.L158:
	movs	r0, #9
	b	.L150
.L102:
	ldr	r3, [r1, #8]
	ldr	r0, [r3]
	bl	furi_string_alloc_set_str
	ldr	r2, [r4, #8]
	mov	r6, r0
	mov	r1, r0
	ldr	r2, [r2, #4]
	mov	r0, r5
	movs	r3, #1
	bl	storage_process_alias
	mov	r1, r6
	mov	r0, r5
	ldr	r7, [r4, #12]
	bl	storage_process_common_mkdir
	b	.L147
.L101:
	ldr	r3, [r1, #8]
	ldr	r0, [r3]
	bl	furi_string_alloc_set_str
	ldr	r2, [r4, #8]
	mov	r1, r0
	ldr	r2, [r2, #12]
	mov	r6, r0
	movs	r3, #0
	mov	r0, r5
	bl	storage_process_alias
	ldr	r3, [r4, #8]
	ldr	r7, [r4, #12]
	add	r2, sp, #12
	mov	r1, r6
	mov	r0, r5
	ldrd	r8, r9, [r3, #4]
	bl	storage_get_data
	cmp	r0, #0
	bne	.L147
	ldr	r5, [sp, #12]
	ldr	r3, [r5]
	mov	r0, r6
	ldr	r10, [r3, #80]
	bl	cstr_path_without_vfs_prefix
	mov	r3, r9
	mov	r1, r0
	mov	r2, r8
	mov	r0, r5
	blx	r10
	b	.L147
.L96:
	ldr	r1, [r1, #8]
	movs	r3, #1
	ldrd	r1, r2, [r1]
	bl	storage_process_alias
	b	.L84
.L94:
	ldr	r3, [r1, #8]
	ldr	r0, [r3]
	bl	furi_string_alloc_set_str
	ldr	r3, [r4, #8]
	mov	r6, r0
	ldr	r0, [r3, #4]
	bl	furi_string_alloc_set_str
	mov	r7, r0
	mov	r0, r6
	bl	storage_path_trim_trailing_slashes
	mov	r0, r7
	bl	storage_path_trim_trailing_slashes
	ldr	r2, [r4, #8]
	movs	r3, #0
	ldr	r2, [r2, #12]
	mov	r1, r6
	mov	r0, r5
	bl	storage_process_alias
	ldr	r2, [r4, #8]
	movs	r3, #0
	ldr	r2, [r2, #12]
	mov	r1, r7
	mov	r0, r5
	bl	storage_process_alias
	ldr	r3, [r4, #8]
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	cbz	r3, .L148
	movs	r1, #47
	mov	r0, r6
	bl	furi_string_push_back
	movs	r1, #47
	mov	r0, r7
	bl	furi_string_push_back
	mov	r0, r6
	bl	furi_string_size
	mov	r1, r0
	mov	r0, r7
	bl	furi_string_left
.L148:
	mov	r0, r6
	ldr	r8, [r4, #12]
	bl	storage_get_type_by_path
	mov	r9, r0
	mov	r0, r7
	bl	storage_get_type_by_path
	cmp	r9, r0
	bne	.L149
	add	r2, sp, #12
	mov	r1, r6
	mov	r0, r5
	bl	storage_get_data
	cbnz	r0, .L149
	ldr	r3, [sp, #12]
	ldr	r3, [r3]
	mov	r0, r6
	ldr	r9, [r3, #84]
	bl	furi_string_get_cstr
	mov	r5, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	blx	r9
	b	.L150
.L149:
	movs	r0, #0
	b	.L150
.L100:
	adds	r5, r5, #4
	mov	r0, r5
	ldr	r7, [r1, #12]
	bl	storage_data_status
	cmp	r0, #1
	mov	r6, r0
	beq	.L153
	mov	r0, r5
	bl	sd_format_card
.L193:
	mov	r6, r0
	mov	r0, r5
	bl	storage_data_timestamp
.L153:
	strb	r6, [r7]
	b	.L84
.L99:
	adds	r5, r5, #4
	mov	r0, r5
	ldr	r7, [r1, #12]
	bl	storage_data_status
	cmp	r0, #1
	beq	.L184
	mov	r0, r5
	bl	storage_open_files_count
	mov	r6, r0
	cbnz	r0, .L159
	mov	r0, r5
	bl	sd_unmount_card
	mov	r0, r5
	bl	storage_data_timestamp
	mov	r0, r6
.L184:
	strb	r0, [r7]
	b	.L84
.L159:
	movs	r0, #5
	b	.L184
.L95:
	adds	r5, r5, #4
	mov	r0, r5
	ldr	r7, [r1, #12]
	bl	storage_data_status
	cmp	r0, #1
	mov	r1, r0
	bne	.L160
	mov	r0, r5
	bl	sd_mount_card
	b	.L193
.L160:
	movs	r6, #1
	b	.L153
.L98:
	ldr	r3, [r1, #8]
	ldr	r6, [r1, #12]
	ldr	r7, [r3]
	adds	r5, r5, #4
	mov	r0, r5
	bl	storage_data_status
	cmp	r0, #1
	beq	.L183
	mov	r1, r7
	mov	r0, r5
	bl	sd_card_info
	b	.L183
.L97:
	adds	r0, r0, #4
	ldr	r6, [r1, #12]
	bl	storage_data_status
	cmp	r0, #0
	beq	.L183
	cmp	r0, #1
	it	ne
	movne	r0, #7
	b	.L183
.L91:
	ldr	r3, [r1, #8]
	ldr	r6, [r3]
	adds	r1, r0, #4
	mov	r0, r6
	bl	get_storage_by_file
	mov	r1, r6
	mov	r2, r0
	add	r0, r5, #52
	ldr	r7, [r4, #12]
	bl	storage_process_virtual_init
	b	.L184
.L90:
	adds	r0, r0, #52
	ldr	r6, [r1, #12]
	bl	storage_process_virtual_format
	b	.L183
.L89:
	adds	r0, r0, #52
	ldr	r6, [r1, #12]
	bl	storage_process_virtual_mount
	b	.L183
.L88:
	adds	r0, r0, #52
	ldr	r6, [r1, #12]
	bl	storage_process_virtual_unmount
	b	.L183
.L87:
	adds	r0, r0, #52
	ldr	r6, [r1, #12]
	bl	storage_process_virtual_quit
	b	.L183
	.size	storage_process_message_internal, .-storage_process_message_internal
	.section	.text.storage_process_message,"ax",%progbits
	.align	1
	.global	storage_process_message
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_message, %function
storage_process_message:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	storage_process_message_internal
	.size	storage_process_message, .-storage_process_message
