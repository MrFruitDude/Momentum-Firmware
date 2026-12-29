@ Main firmware build of applications/main/archive/helpers/archive_browser.c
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
	.file	"archive_browser.c"
	.text
	.section	.text.archive_long_load_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_long_load_cb, %function
archive_long_load_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	strb	r1, [r0, #47]
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	archive_long_load_cb, .-archive_long_load_cb
	.section	.text.files_array_sort_cmp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	files_array_sort_cmp, %function
files_array_sort_cmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, .L15
	ldrb	r3, [r3, #58]	@ zero_extendqisi2
	mov	r5, r0
	mov	r4, r1
	cbz	r3, .L3
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	cmp	r2, #19
	bne	.L4
	cmp	r3, #19
	beq	.L3
	mov	r0, #-1
.L2:
	pop	{r3, r4, r5, pc}
.L4:
	cmp	r3, #19
	beq	.L11
.L3:
	ldr	r0, [r5, #12]
	bl	furi_string_empty
	cbz	r0, .L6
	ldr	r5, [r5]
.L7:
	ldr	r0, [r4, #12]
	bl	furi_string_empty
	cbz	r0, .L8
	ldr	r1, [r4]
.L9:
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	furi_string_cmpi
.L6:
	ldr	r5, [r5, #12]
	b	.L7
.L8:
	ldr	r1, [r4, #12]
	b	.L9
.L11:
	movs	r0, #1
	b	.L2
.L16:
	.align	2
.L15:
	.word	momentum_settings
	.size	files_array_sort_cmp, .-files_array_sort_cmp
	.section	.text.ArchiveFile_t_clear,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ArchiveFile_t_clear, %function
ArchiveFile_t_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_string_free
	ldr	r0, [r4, #8]
	cbz	r0, .L18
	bl	free
	movs	r3, #0
	str	r3, [r4, #8]
.L18:
	ldr	r0, [r4, #12]
	pop	{r4, lr}
	b	furi_string_free
	.size	ArchiveFile_t_clear, .-ArchiveFile_t_clear
	.section	.text.files_array_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	files_array_reset, %function
files_array_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movs	r5, #0
	movs	r6, #20
.L23:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L24
	movs	r3, #0
	str	r3, [r4]
	pop	{r4, r5, r6, pc}
.L24:
	ldr	r0, [r4, #8]
	mla	r0, r6, r5, r0
	bl	ArchiveFile_t_clear
	adds	r5, r5, #1
	b	.L23
	.size	files_array_reset, .-files_array_reset
	.section	.text.archive_list_load_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_list_load_cb, %function
archive_list_load_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r6, r1
	bl	view_get_model
	mov	r5, r0
	adds	r0, r0, #8
	bl	files_array_reset
	ldr	r0, [r4]
	str	r6, [r5, #56]
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	view_commit_model
	.size	archive_list_load_cb, .-archive_list_load_cb
	.section	.text.ArchiveFile_t_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ArchiveFile_t_init, %function
ArchiveFile_t_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	furi_string_alloc
	movs	r5, #0
	movs	r3, #22
	str	r0, [r4]
	strb	r3, [r4, #4]
	str	r5, [r4, #8]
	bl	furi_string_alloc
	strh	r5, [r4, #16]	@ movhi
	str	r0, [r4, #12]
	pop	{r3, r4, r5, pc}
	.size	ArchiveFile_t_init, .-ArchiveFile_t_init
	.section	.text.files_array_pop_at,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	files_array_pop_at, %function
files_array_pop_at:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r3, [r1, #8]
	movs	r6, #20
	muls	r6, r2, r6
	adds	r7, r3, r6
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0]
	ldr	r1, [r3, r6]
	mov	r8, r2
	bl	furi_string_set
	ldrb	r3, [r7, #4]	@ zero_extendqisi2
	strb	r3, [r4, #4]
	ldr	r3, [r7, #8]
	cbz	r3, .L28
	movs	r0, #32
	bl	malloc
	str	r0, [r4, #8]
	ldr	r2, [r7, #8]
	mov	r3, r0
	add	lr, r2, #32
.L29:
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	mov	ip, r3
	stmia	ip!, {r0, r1}
	adds	r2, r2, #8
	cmp	r2, lr
	mov	r3, ip
	bne	.L29
.L30:
	ldr	r1, [r7, #12]
	ldr	r0, [r4, #12]
	bl	furi_string_set
	ldrb	r3, [r7, #16]	@ zero_extendqisi2
	ldr	r0, [r5, #8]
	strb	r3, [r4, #16]
	ldrb	r3, [r7, #17]	@ zero_extendqisi2
	strb	r3, [r4, #17]
	add	r0, r0, r6
	bl	ArchiveFile_t_clear
	ldr	r2, [r5]
	ldr	r0, [r5, #8]
	movs	r3, #20
	sub	r2, r2, r8
	muls	r2, r3, r2
	adds	r1, r6, r3
	add	r1, r1, r0
	subs	r2, r2, #20
	add	r0, r0, r6
	bl	memmove
	ldr	r3, [r5]
	subs	r3, r3, #1
	str	r3, [r5]
	pop	{r4, r5, r6, r7, r8, pc}
.L28:
	str	r3, [r4, #8]
	b	.L30
	.size	files_array_pop_at, .-files_array_pop_at
	.section	.text.ArchiveFile_t_init_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ArchiveFile_t_init_set, %function
ArchiveFile_t_init_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r1]
	mov	r5, r1
	bl	furi_string_alloc_set
	str	r0, [r4]
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	strb	r3, [r4, #4]
	ldr	r3, [r5, #8]
	cbz	r3, .L33
	movs	r0, #32
	bl	malloc
	str	r0, [r4, #8]
	ldr	r2, [r5, #8]
	mov	r3, r0
	add	r7, r2, #32
.L34:
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	mov	r6, r3
	stmia	r6!, {r0, r1}
	adds	r2, r2, #8
	cmp	r2, r7
	mov	r3, r6
	bne	.L34
.L35:
	ldr	r0, [r5, #12]
	bl	furi_string_alloc_set
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	strb	r3, [r4, #16]
	ldrb	r3, [r5, #17]	@ zero_extendqisi2
	str	r0, [r4, #12]
	strb	r3, [r4, #17]
	pop	{r3, r4, r5, r6, r7, pc}
.L33:
	str	r3, [r4, #8]
	b	.L35
	.size	ArchiveFile_t_init_set, .-ArchiveFile_t_init_set
	.section	.text.files_array_push_at,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	files_array_push_at, %function
files_array_push_at:
	@ args = 20, pretend = 8, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	sp, sp, #8
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	add	r1, sp, #24
	stm	r1, {r2, r3}
	ldrd	r3, r2, [r0]
	cmp	r3, r2
	mov	r4, r0
	bcc	.L38
	cmp	r2, #8
	mov	r3, r2
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r6, r3, #1
	bcc	.L39
.L41:
	bl	abort
.L39:
	ldr	r2, .L46
	cmp	r6, r2
	bhi	.L41
	movs	r1, #40
	ldr	r0, [r0, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L41
	strd	r6, r0, [r4, #4]
.L38:
	ldr	r3, [r4]
	ldr	r7, [r4, #8]
	movs	r2, #20
	mla	r0, r5, r2, r2
	sub	r6, r0, #20
	subs	r3, r3, r5
	muls	r2, r3, r2
	adds	r1, r7, r6
	add	r0, r0, r7
	bl	memmove
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	adds	r3, r3, #1
	str	r3, [r4]
	add	r1, sp, #24
	add	r0, r0, r6
	bl	ArchiveFile_t_init_set
	pop	{r3, r4, r5, r6, r7, lr}
	add	sp, sp, #8
	bx	lr
.L47:
	.align	2
.L46:
	.word	214748364
	.size	files_array_push_at, .-files_array_push_at
	.section	.text.files_array_push_raw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	files_array_push_raw, %function
files_array_push_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrd	r3, r2, [r0]
	cmp	r3, r2
	mov	r4, r0
	bcc	.L49
	cmp	r2, #8
	mov	r3, r2
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r5, r3, #1
	bcc	.L50
.L52:
	bl	abort
.L50:
	ldr	r2, .L57
	cmp	r5, r2
	bhi	.L52
	movs	r1, #40
	ldr	r0, [r0, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L52
	strd	r5, r0, [r4, #4]
.L49:
	ldr	r3, [r4]
	ldr	r2, [r4, #8]
	adds	r1, r3, #1
	movs	r0, #20
	str	r1, [r4]
	mla	r0, r0, r3, r2
	pop	{r3, r4, r5, pc}
.L58:
	.align	2
.L57:
	.word	214748364
	.size	files_array_push_raw, .-files_array_push_raw
	.section	.text.archive_file_browser_set_path,"ax",%progbits
	.align	1
	.global	archive_file_browser_set_path
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_file_browser_set_path, %function
archive_file_browser_set_path:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r5, [sp, #24]	@ zero_extendqisi2
	ldrb	r6, [r4, #8]	@ zero_extendqisi2
	str	r5, [sp]
	mov	r0, r1
	cbnz	r6, .L60
	mov	r1, r6
	bl	file_browser_worker_alloc
	mov	r1, r4
	str	r0, [r4, #4]
	bl	file_browser_worker_set_callback_context
	ldr	r1, .L62
	ldr	r0, [r4, #4]
	bl	file_browser_worker_set_folder_callback
	ldr	r1, .L62+4
	ldr	r0, [r4, #4]
	bl	file_browser_worker_set_list_callback
	ldr	r1, .L62+8
	ldr	r0, [r4, #4]
	bl	file_browser_worker_set_item_callback
	ldr	r1, .L62+12
	ldr	r0, [r4, #4]
	bl	file_browser_worker_set_long_load_callback
	movs	r3, #1
	strb	r3, [r4, #8]
.L61:
	ldr	r3, [sp, #28]
	str	r3, [r4, #40]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L60:
	ldr	r0, [r4, #4]
	bl	file_browser_worker_set_config
	b	.L61
.L63:
	.align	2
.L62:
	.word	archive_folder_open_cb
	.word	archive_list_load_cb
	.word	archive_list_item_cb
	.word	archive_long_load_cb
	.size	archive_file_browser_set_path, .-archive_file_browser_set_path
	.section	.text.archive_is_item_in_array,"ax",%progbits
	.align	1
	.global	archive_is_item_in_array
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_is_item_in_array, %function
archive_is_item_in_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #56]
	ldr	r2, [r0, #8]
	add	r2, r2, r3
	cmp	r2, r1
	bls	.L66
	cmp	r3, r1
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L66:
	movs	r0, #0
	bx	lr
	.size	archive_is_item_in_array, .-archive_is_item_in_array
	.section	.text.archive_is_file_list_load_required,"ax",%progbits
	.align	1
	.global	archive_is_file_list_load_required
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_is_file_list_load_required, %function
archive_is_file_list_load_required:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	ldrb	r0, [r0, #46]	@ zero_extendqisi2
	push	{r4, r5, r6, lr}
	cbnz	r0, .L70
	ldr	r5, [r2, #8]
	ldr	r4, [r2, #48]
	cmp	r4, r5
	bls	.L68
	ldr	r3, [r2, #56]
	cmp	r3, #0
	ble	.L69
	ldr	r6, [r2, #52]
	add	r1, r3, #11
	cmp	r1, r6
	bge	.L71
.L69:
	add	r3, r3, r5
	cmp	r4, r3
	bls	.L68
	ldr	r0, [r2, #52]
	subs	r3, r3, #12
	cmp	r0, r3
	ite	le
	movle	r0, #0
	movgt	r0, #1
.L68:
	pop	{r4, r5, r6, pc}
.L70:
	movs	r0, #0
	b	.L68
.L71:
	movs	r0, #1
	b	.L68
	.size	archive_is_file_list_load_required, .-archive_is_file_list_load_required
	.section	.text.archive_update_offset,"ax",%progbits
	.align	1
	.global	archive_update_offset
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_update_offset, %function
archive_update_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r2, [r0, #48]
	ldr	r3, [r0, #52]
	cmp	r2, #3
	bls	.L76
	subs	r1, r2, #1
	cmp	r3, r1
	blt	.L77
	subs	r3, r3, #3
	str	r3, [r0, #60]
.L74:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L76:
	mov	r1, r2
.L73:
	ldr	r6, [r0, #60]
	subs	r5, r3, r1
	cmp	r6, r5
	bge	.L75
	subs	r3, r3, #2
.L78:
	bic	r3, r3, r3, asr #31
	subs	r2, r2, r1
	cmp	r3, r2
	ite	le
	strle	r3, [r0, #60]
	strgt	r2, [r0, #60]
	b	.L74
.L77:
	movs	r1, #2
	b	.L73
.L75:
	ble	.L74
	subs	r3, r3, #1
	b	.L78
	.size	archive_update_offset, .-archive_update_offset
	.section	.text.archive_file_get_array_size,"ax",%progbits
	.align	1
	.global	archive_file_get_array_size
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_file_get_array_size, %function
archive_file_get_array_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r5, [r0, #8]
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	uxth	r0, r5
	pop	{r3, r4, r5, pc}
	.size	archive_file_get_array_size, .-archive_file_get_array_size
	.section	.text.archive_set_item_count,"ax",%progbits
	.align	1
	.global	archive_set_item_count
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_set_item_count, %function
archive_set_item_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r4, r1
	bl	view_get_model
	ldr	r3, [r0, #52]
	str	r4, [r0, #48]
	bic	r3, r3, r3, asr #31
	subs	r4, r4, #1
	cmp	r3, r4
	ite	le
	strle	r3, [r0, #52]
	strgt	r4, [r0, #52]
	movs	r1, #0
	ldr	r0, [r5]
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	archive_update_offset
	.size	archive_set_item_count, .-archive_set_item_count
	.section	.text.archive_file_array_swap,"ax",%progbits
	.align	1
	.global	archive_file_array_swap
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_file_array_swap, %function
archive_file_array_swap:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	sub	sp, sp, #44
	ldr	r0, [r0]
	mov	r4, r1
	bl	view_get_model
	ldr	r3, [r0, #8]
	ldr	fp, [r0, #52]
	mov	r5, r0
	add	r8, r3, #-1
	add	r6, sp, #20
	cmp	fp, #0
	bne	.L82
	cmp	r4, #0
	bge	.L82
	mov	r0, r6
	add	r4, r5, #8
	bl	ArchiveFile_t_init
	mov	r2, r8
	mov	r1, r4
	mov	r0, r6
	bl	files_array_pop_at
	add	r3, sp, #40
	ldmdb	r3, {r0, r1, r2}
	stm	sp, {r0, r1, r2}
	ldm	r6, {r2, r3}
	ldr	r1, [r5, #52]
	mov	r0, r4
.L86:
	bl	files_array_push_at
.L85:
	mov	r0, r6
	bl	ArchiveFile_t_clear
	ldr	r0, [r7]
	movs	r1, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	view_commit_model
.L82:
	cmp	fp, r8
	bne	.L84
	cmp	r4, #0
	ble	.L84
	mov	r0, r6
	adds	r5, r5, #8
	bl	ArchiveFile_t_init
	movs	r2, #0
	mov	r1, r5
	mov	r0, r6
	bl	files_array_pop_at
	add	r3, sp, #40
	ldmdb	r3, {r0, r1, r2}
	stm	sp, {r0, r1, r2}
	mov	r1, fp
	ldm	r6, {r2, r3}
	mov	r0, r5
	b	.L86
.L84:
	ldr	r1, [r5, #16]
	mov	r10, #20
	mul	r9, r10, fp
	add	r1, r1, r9
	mov	r0, r6
	bl	ArchiveFile_t_init_set
	ldr	r0, [r5, #16]
	add	r4, r4, fp
	add	r0, r0, r9
	bl	ArchiveFile_t_clear
	cmp	r4, r8
	it	cs
	movcs	r4, r8
	ldr	r0, [r5, #16]
	uxtb	r4, r4
	mul	r4, r10, r4
	adds	r1, r0, r4
	add	r0, r0, r9
	bl	ArchiveFile_t_init_set
	ldr	r0, [r5, #16]
	add	r0, r0, r4
	bl	ArchiveFile_t_clear
	ldr	r0, [r5, #16]
	mov	r1, r6
	add	r0, r0, r4
	bl	ArchiveFile_t_init_set
	b	.L85
	.size	archive_file_array_swap, .-archive_file_array_swap
	.section	.text.archive_file_array_rm_all,"ax",%progbits
	.align	1
	.global	archive_file_array_rm_all
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_file_array_rm_all, %function
archive_file_array_rm_all:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	adds	r0, r0, #8
	bl	files_array_reset
	ldr	r0, [r4]
	movs	r1, #0
	pop	{r4, lr}
	b	view_commit_model
	.size	archive_file_array_rm_all, .-archive_file_array_rm_all
	.section	.text.archive_file_array_load,"ax",%progbits
	.align	1
	.global	archive_file_array_load
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_file_array_load, %function
archive_file_array_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r4, r1
	bl	view_get_model
	ldr	r2, [r0, #48]
	cmp	r2, #50
	bls	.L94
	cmp	r4, #0
	ldr	r1, [r0, #52]
	bge	.L90
	subs	r1, r1, #36
.L91:
	cmp	r1, #0
	ble	.L94
	cmp	r2, r1
	it	ge
	movge	r2, r1
	mov	r4, r2
.L89:
	ldr	r0, [r5]
	movs	r1, #0
	bl	view_commit_model
	ldr	r0, [r5, #4]
	mov	r1, r4
	movs	r2, #50
	pop	{r3, r4, r5, lr}
	b	file_browser_worker_load
.L90:
	ite	eq
	subeq	r1, r1, #24
	subne	r1, r1, #12
	b	.L91
.L94:
	movs	r4, #0
	b	.L89
	.size	archive_file_array_load, .-archive_file_array_load
	.section	.text.archive_get_current_file,"ax",%progbits
	.align	1
	.global	archive_get_current_file
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_get_current_file, %function
archive_get_current_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r4, [r0, #8]
	cbz	r4, .L96
	ldrd	r3, r2, [r0, #52]
	ldr	r4, [r0, #16]
	subs	r3, r3, r2
	movs	r2, #20
	mla	r4, r2, r3, r4
.L96:
	ldr	r0, [r5]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	archive_get_current_file, .-archive_get_current_file
	.section	.text.archive_get_file_at,"ax",%progbits
	.align	1
	.global	archive_get_file_at
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_get_file_at, %function
archive_get_file_at:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r4, r1
	bl	view_get_model
	ldr	r3, [r0, #8]
	ldr	r2, [r0, #56]
	cbz	r3, .L100
	subs	r4, r4, r2
	cmp	r4, r3
	it	cs
	movcs	r4, r3
	ldr	r3, [r0, #16]
	movs	r2, #20
	mla	r4, r2, r4, r3
.L99:
	ldr	r0, [r5]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L100:
	mov	r4, r3
	b	.L99
	.size	archive_get_file_at, .-archive_get_file_at
	.section	.text.archive_get_tab,"ax",%progbits
	.align	1
	.global	archive_get_tab
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_get_tab, %function
archive_get_tab:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r5, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	archive_get_tab, .-archive_get_tab
	.section	.text.archive_is_home,"ax",%progbits
	.align	1
	.global	archive_is_home
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_is_home, %function
archive_is_home:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #30]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L103
	ldr	r1, [r0, #40]
	cbnz	r1, .L104
	bl	archive_get_tab
	ldr	r3, .L105
	ldr	r1, [r3, r0, lsl #2]
.L104:
	ldr	r0, [r4, #20]
	bl	furi_string_cmp_str
	clz	r3, r0
	lsrs	r3, r3, #5
.L103:
	mov	r0, r3
	pop	{r4, pc}
.L106:
	.align	2
.L105:
	.word	tab_default_paths
	.size	archive_is_home, .-archive_is_home
	.section	.text.archive_update_focus,"ax",%progbits
	.align	1
	.global	archive_update_focus
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_update_focus, %function
archive_update_focus:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	mov	r8, r1
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	archive_get_items
	mov	r0, r4
	bl	archive_file_get_array_size
	cbz	r0, .L108
.L111:
	ldr	r0, [r4]
	bl	view_get_model
	movs	r7, #0
	mov	r5, r0
	mov	r9, #20
.L109:
	ldr	r3, [r5, #8]
	uxth	r6, r7
	cmp	r6, r3
	bcs	.L112
	ldr	r3, [r5, #16]
	mul	r0, r9, r6
	movs	r2, #0
	ldr	r0, [r3, r0]
	mov	r1, r8
	bl	furi_string_search_str
	adds	r7, r7, #1
	cmp	r0, #0
	bne	.L109
	ldr	r3, [r5, #56]
	add	r3, r3, r6
	str	r3, [r5, #52]
.L112:
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	archive_update_offset
.L108:
	mov	r0, r4
	bl	archive_is_home
	cmp	r0, #0
	beq	.L111
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	archive_update_focus, .-archive_update_focus
	.section	.text.archive_get_name,"ax",%progbits
	.align	1
	.global	archive_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_get_name, %function
archive_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	archive_get_current_file
	pop	{r3, lr}
	ldr	r0, [r0]
	b	furi_string_get_cstr
	.size	archive_get_name, .-archive_get_name
	.section	.rodata.archive_set_tab.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/app:\000"
	.section	.text.archive_set_tab,"ax",%progbits
	.align	1
	.global	archive_set_tab
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_set_tab, %function
archive_set_tab:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r6, r1
	bl	view_get_model
	ldr	r3, .L121
	strb	r6, [r0, #4]
	ldr	r1, .L121+4
	mov	r4, r0
	movs	r2, #5
	ldr	r0, [r3, r6, lsl #2]
	bl	memcmp
	mov	r6, r0
	cbnz	r0, .L117
	ldr	r0, [r4, #24]
	cbz	r0, .L117
	bl	free
	str	r6, [r4, #24]
.L117:
	ldr	r0, [r5]
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L122:
	.align	2
.L121:
	.word	tab_default_paths
	.word	.LC0
	.size	archive_set_tab, .-archive_set_tab
	.section	.text.archive_add_app_item,"ax",%progbits
	.align	1
	.global	archive_add_app_item
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_add_app_item, %function
archive_add_app_item:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #44
	mov	r4, r1
	mov	r7, r0
	mov	r0, sp
	bl	ArchiveFile_t_init
	mov	r1, r4
	ldr	r0, [sp]
	bl	furi_string_set_str
	mov	r1, r4
	movs	r3, #1
	movs	r2, #0
	mov	r0, sp
	bl	archive_set_file_type
	ldr	r0, [r7]
	bl	view_get_model
	mov	r5, sp
	mov	r6, r0
	ldmia	r5!, {r0, r1, r2, r3}
	add	r4, sp, #20
	stmia	r4!, {r0, r1, r2, r3}
	ldr	r3, [r5]
	str	r3, [r4]
	add	r0, r6, #8
	bl	files_array_push_raw
	cbz	r0, .L124
	add	r1, sp, #20
	bl	ArchiveFile_t_init_set
.L124:
	ldr	r3, [r6, #8]
	ldr	r0, [r7]
	str	r3, [r6, #48]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, sp
	bl	ArchiveFile_t_clear
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	archive_add_app_item, .-archive_add_app_item
	.section	.rodata.archive_add_file_item.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"storage\000"
	.section	.text.archive_add_file_item,"ax",%progbits
	.align	1
	.global	archive_add_file_item
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_add_file_item, %function
archive_add_file_item:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #44
	mov	r5, r2
	mov	r6, r0
	mov	r0, sp
	mov	r4, r1
	bl	ArchiveFile_t_init
	mov	r1, r5
	ldr	r0, [sp]
	bl	furi_string_set_str
	ldr	r0, [r6, #20]
	bl	furi_string_get_cstr
	movs	r3, #0
	mov	r1, r0
	mov	r2, r4
	mov	r0, sp
	bl	archive_set_file_type
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	cmp	r3, #15
	bne	.L130
	movs	r0, #32
	bl	malloc
	str	r0, [sp, #8]
	ldr	r0, .L136
	ldr	r4, [sp]
	ldr	r5, [sp, #12]
	bl	furi_record_open
	mov	r3, r5
	mov	r1, r0
	add	r2, sp, #8
	mov	r0, r4
	bl	flipper_application_load_name_and_icon
	mov	r4, r0
	ldr	r0, .L136
	bl	furi_record_close
	cbnz	r4, .L130
	ldr	r0, [sp, #8]
	bl	free
	str	r4, [sp, #8]
.L130:
	ldr	r0, [r6]
	bl	view_get_model
	mov	r5, sp
	mov	r7, r0
	ldmia	r5!, {r0, r1, r2, r3}
	add	r4, sp, #20
	stmia	r4!, {r0, r1, r2, r3}
	ldr	r3, [r5]
	str	r3, [r4]
	add	r0, r7, #8
	bl	files_array_push_raw
	cbz	r0, .L132
	add	r1, sp, #20
	bl	ArchiveFile_t_init_set
.L132:
	ldr	r0, [r6]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, sp
	bl	ArchiveFile_t_clear
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L137:
	.align	2
.L136:
	.word	.LC1
	.size	archive_add_file_item, .-archive_add_file_item
	.section	.text.archive_list_item_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_list_item_cb, %function
archive_list_item_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r4, r2
	mov	r0, r1
	cbnz	r3, .L139
	bl	furi_string_get_cstr
	mov	r1, r4
	mov	r2, r0
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	archive_add_file_item
.L139:
	ldr	r0, [r5]
	bl	view_get_model
	ldr	r3, [r0, #48]
	cmp	r3, #220
	mov	r4, r0
	bhi	.L141
	ldr	r3, [r0, #52]
	ldr	r0, [r0, #16]
	cmp	r3, #0
	bge	.L142
	ldr	r3, .L150
	ldr	r1, [r4, #8]
	movs	r2, #20
	bl	qsort
.L141:
	ldr	r3, [r4, #52]
	cmp	r3, #0
	itt	lt
	movlt	r3, #0
	strlt	r3, [r4, #52]
	mov	r0, r4
	bl	archive_is_file_list_load_required
	mov	r3, r0
	ldr	r0, [r5]
	cbz	r3, .L148
	movs	r1, #1
	strb	r1, [r4, #46]
	bl	view_commit_model
	mov	r0, r5
	movs	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	b	archive_file_array_load
.L142:
	mov	r8, #20
	mul	r3, r8, r3
	ldr	r0, [r0, r3]
	bl	furi_string_alloc_set
	ldr	r3, .L150
	ldr	r1, [r4, #8]
	mov	r7, r0
	mov	r2, r8
	ldr	r0, [r4, #16]
	bl	qsort
	cmp	r7, #0
	beq	.L141
	movs	r6, #0
	b	.L143
.L145:
	adds	r6, r6, #1
.L143:
	ldr	r3, [r4, #48]
	cmp	r6, r3
	bcs	.L141
	ldr	r2, [r4, #16]
	mul	r3, r8, r6
	mov	r1, r7
	ldr	r0, [r2, r3]
	bl	furi_string_cmp
	cmp	r0, #0
	bne	.L145
	str	r6, [r4, #52]
	b	.L141
.L148:
	strb	r3, [r4, #46]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	archive_update_offset
.L151:
	.align	2
.L150:
	.word	files_array_sort_cmp
	.size	archive_list_item_cb, .-archive_list_item_cb
	.section	.rodata.archive_show_file_menu.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"%s\000"
.LC3:
	.ascii	"/app:search/Search for files\000"
	.section	.text.archive_show_file_menu,"ax",%progbits
	.align	1
	.global	archive_show_file_menu
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_show_file_menu, %function
archive_show_file_menu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	ldr	r0, [r0]
	mov	r5, r1
	mov	r8, r2
	bl	view_get_model
	mov	r4, r0
	cmp	r5, #0
	beq	.L153
	mov	r3, #256
	strh	r3, [r0, #20]	@ movhi
	movs	r5, #0
.L154:
	ldr	r3, [r4, #32]
	cmp	r5, r3
	bcc	.L155
	movs	r7, #0
	movs	r5, #1
	ldr	r1, [r4, #52]
	str	r7, [r4, #32]
	strb	r8, [r4, #22]
	strb	r5, [r4, #23]
	mov	r0, r4
	bl	archive_is_item_in_array
	cbz	r0, .L156
	ldr	r3, [r4, #56]
	ldr	r8, [r4, #16]
	subs	r1, r1, r3
	movs	r3, #20
	mul	r5, r3, r1
	add	r9, r8, r5
	ldr	r0, [r8, r5]
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L162
	bl	archive_is_favorite
	ldrb	r3, [r9, #4]	@ zero_extendqisi2
	strb	r0, [r9, #16]
	cmp	r3, #17
	bne	.L157
	ldr	r1, .L162+4
	ldr	r0, [r8, r5]
	bl	furi_string_cmp_str
	cbnz	r0, .L158
	strh	r0, [r4, #22]	@ movhi
.L159:
	ldr	r0, [r6]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_commit_model
.L155:
	ldr	r3, [r4, #40]
	ldr	r0, [r3, r5, lsl #3]
	bl	furi_string_free
	adds	r5, r5, #1
	b	.L154
.L158:
	strb	r7, [r4, #21]
	b	.L159
.L157:
	cmp	r3, #20
	bne	.L159
	strh	r7, [r4, #22]	@ movhi
	b	.L159
.L156:
	strh	r5, [r4, #22]	@ movhi
	b	.L159
.L153:
	strh	r5, [r0, #20]	@ movhi
.L160:
	ldr	r3, [r4, #32]
	cmp	r5, r3
	bcc	.L161
	movs	r3, #0
	str	r3, [r4, #32]
	b	.L159
.L161:
	ldr	r3, [r4, #40]
	ldr	r0, [r3, r5, lsl #3]
	bl	furi_string_free
	adds	r5, r5, #1
	b	.L160
.L163:
	.align	2
.L162:
	.word	.LC2
	.word	.LC3
	.size	archive_show_file_menu, .-archive_show_file_menu
	.section	.text.archive_favorites_move_mode,"ax",%progbits
	.align	1
	.global	archive_favorites_move_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_favorites_move_mode, %function
archive_favorites_move_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	movs	r1, #1
	strb	r5, [r0, #45]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	archive_favorites_move_mode, .-archive_favorites_move_mode
	.section	.rodata.archive_switch_tab.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"/ext\000"
.LC5:
	.ascii	"/mnt\000"
.LC6:
	.ascii	"*\000"
	.section	.text.archive_switch_tab,"ax",%progbits
	.align	1
	.global	archive_switch_tab
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_switch_tab, %function
archive_switch_tab:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r10, .L209+28
	ldr	fp, .L209+36
	sub	sp, sp, #28
	mov	r5, r0
	mov	r6, r1
.L166:
	mov	r0, r5
	bl	archive_get_tab
	cmp	r0, #9
	bne	.L167
	ldr	r0, [r5]
	bl	view_get_model
	ldr	r4, [r0]
	ldr	r0, [r5]
	movs	r1, #0
	bl	view_commit_model
	ldr	r0, [r4, #16]
	movs	r2, #0
	movs	r1, #4
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #320]
	cmp	r0, #0
	bne	.L168
	cmp	r6, #3
	strb	r6, [r5, #29]
	beq	.L169
	movs	r4, #10
.L170:
	mov	r8, #1
	mov	r1, r4
	mov	r0, r5
	strb	r8, [r5, #30]
	bl	archive_set_tab
	ldr	r1, [fp, r4, lsl #2]
	ldr	r0, [r5, #20]
	bl	furi_string_set_str
	ldr	r1, .L209
	ldr	r0, [r5, #20]
	strb	r8, [r5, #28]
	bl	furi_string_start_with_str
	mov	r7, r0
	cmp	r4, #0
	bne	.L176
	mov	r0, r5
	bl	archive_favorites_count
	cmp	r0, #0
	beq	.L166
.L182:
	ldr	r0, [r5]
	bl	view_get_model
	movs	r1, #0
	strd	r1, r1, [r0, #52]
	strb	r7, [r0, #44]
	ldr	r0, [r5]
	bl	view_commit_model
	ldr	r0, [r5, #20]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	archive_get_items
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	archive_update_offset
.L168:
	bl	furi_thread_join
	ldr	r0, [r4, #320]
	bl	furi_thread_free
	movs	r3, #0
	cmp	r6, #3
	str	r3, [r4, #320]
	strb	r6, [r5, #29]
	beq	.L169
	movs	r4, #10
.L208:
	uxtb	r4, r4
	b	.L170
.L167:
	cmp	r6, #3
	strb	r6, [r5, #29]
	mov	r3, #13
	beq	.L172
	adds	r4, r0, #1
	udiv	r2, r4, r3
	mls	r4, r3, r2, r4
	cmp	r4, #11
	bne	.L208
	ldrb	r4, [r10, #60]	@ zero_extendqisi2
	rsb	r4, r4, #12
	b	.L208
.L169:
	movs	r4, #8
	b	.L208
.L172:
	add	r4, r0, #12
	udiv	r2, r4, r3
	mls	r4, r3, r2, r4
	cmp	r4, #11
	itt	eq
	ldrbeq	r4, [r10, #60]	@ zero_extendqisi2
	addeq	r4, r4, #10
	b	.L208
.L176:
	cbz	r0, .L179
	ldr	r0, [r5, #20]
	bl	furi_string_get_cstr
	movs	r1, #58
	bl	strchr
	cmp	r0, #0
	beq	.L189
	ldr	r0, [r5, #20]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	archive_app_is_available
	mov	r9, r0
	cmp	r0, #0
	beq	.L189
	cmp	r4, #9
	bne	.L181
	mov	r0, r5
	bl	archive_file_array_rm_all
	ldr	r1, .L209+4
	mov	r0, r5
	bl	archive_add_app_item
	mov	r1, r8
	mov	r0, r5
	bl	archive_set_item_count
.L181:
	mov	r7, r9
	b	.L182
.L179:
	mov	r0, r5
	bl	archive_get_tab
	mov	r4, r0
	ldr	r0, .L209+8
	ldr	r9, [r5, #20]
	bl	furi_record_open
	ldr	r1, .L209+12
	mov	r8, r0
	mov	r0, r9
	bl	furi_string_equal_str
	cbz	r0, .L183
.L185:
	mov	r0, r8
	bl	storage_sd_status
	clz	r8, r0
	lsr	r8, r8, #5
.L184:
	ldr	r0, .L209+8
	bl	furi_record_close
	cmp	r8, #0
	beq	.L189
	ldr	r3, .L209+16
	ldr	r1, .L209+20
	ldrb	r2, [r3, r4]	@ zero_extendqisi2
	ldr	r3, .L209+24
	ldr	r6, [r3, r2, lsl #2]
	mov	r0, r6
	bl	strcmp
	cmp	r0, #0
	ite	ne
	movne	r3, #1
	moveq	r3, #0
	bne	.L190
	cmp	r4, #11
	ittet	ne
	ldrne	r2, .L209+28
	ldrbne	r8, [r2, #59]	@ zero_extendqisi2
	moveq	r8, r0
	eorne	r8, r8, #1
.L190:
	movs	r2, #0
	strd	r8, r2, [sp]
	mov	r0, r5
	ldr	r1, [r5, #20]
	mov	r2, r6
	bl	archive_file_browser_set_path
	b	.L182
.L183:
	ldr	r1, .L209+32
	mov	r0, r9
	bl	furi_string_equal_str
	cmp	r0, #0
	bne	.L185
	mov	r0, r9
	bl	furi_string_get_cstr
	add	r2, sp, #8
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_stat
	cbz	r0, .L186
	ldr	r0, .L209+8
	bl	furi_record_close
.L189:
	sub	r3, r4, #11
	uxtb	r3, r3
	cmp	r3, #1
	bls	.L182
	cmp	r4, #10
	bne	.L166
	ldr	r3, [r5, #36]
	cmp	r3, #0
	beq	.L166
	b	.L182
.L186:
	add	r0, sp, #8
	bl	file_info_is_dir
	mov	r8, r0
	b	.L184
.L210:
	.align	2
.L209:
	.word	.LC0
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.word	known_type
	.word	.LC6
	.word	known_ext
	.word	momentum_settings
	.word	.LC5
	.word	tab_default_paths
	.size	archive_switch_tab, .-archive_switch_tab
	.section	.text.archive_folder_open_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_folder_open_cb, %function
archive_folder_open_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	strb	r3, [r0, #30]
	mov	r4, r0
	mov	r8, r1
	mov	r5, r2
	bl	archive_get_tab
	mov	r6, r0
	cmp	r8, #0
	bne	.L212
	mov	r0, r4
	bl	archive_is_home
	cbz	r0, .L212
	cmp	r6, #12
	beq	.L212
	cmp	r6, #9
	beq	.L212
	cmp	r6, #10
	bne	.L213
	ldr	r3, [r4, #36]
	cbnz	r3, .L212
.L213:
	ldrb	r1, [r4, #29]	@ zero_extendqisi2
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	archive_switch_tab
.L212:
	ldr	r1, .L224
	ldr	r0, [r4, #20]
	bl	furi_string_start_with_str
	mov	r7, r0
	cbnz	r0, .L211
	ldr	r0, [r4]
	bl	view_get_model
	mov	r6, r0
	adds	r0, r0, #8
	bl	files_array_reset
	sub	r2, r5, #25
	bic	r2, r2, r2, asr #31
	cmp	r2, r8
	mov	r3, #1
	it	ge
	movge	r2, r8
	strd	r8, r5, [r6, #48]
	strh	r3, [r6, #46]	@ movhi
	mov	r1, r7
	strd	r7, r7, [r6, #56]
	ldr	r0, [r4]
	strb	r3, [r4, #28]
	mov	r5, r2
	bl	view_commit_model
	mov	r0, r4
	bl	archive_update_offset
	ldr	r0, [r4, #4]
	mov	r1, r5
	movs	r2, #50
	pop	{r4, r5, r6, r7, r8, lr}
	b	file_browser_worker_load
.L211:
	pop	{r4, r5, r6, r7, r8, pc}
.L225:
	.align	2
.L224:
	.word	.LC0
	.size	archive_folder_open_cb, .-archive_folder_open_cb
	.section	.text.archive_file_array_rm_selected,"ax",%progbits
	.align	1
	.global	archive_file_array_rm_selected
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_file_array_rm_selected, %function
archive_file_array_rm_selected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrd	r6, r3, [r0, #52]
	subs	r6, r6, r3
	adds	r7, r6, #1
	cmp	r6, r7
	mov	r4, r0
	bcs	.L227
	ldr	r3, [r0, #16]
	movs	r0, #20
	mla	r0, r0, r6, r3
	bl	ArchiveFile_t_clear
.L227:
	ldr	r2, [r4, #8]
	ldr	r0, [r4, #16]
	movs	r3, #20
	subs	r2, r2, r7
	mla	r1, r3, r7, r0
	muls	r2, r3, r2
	mla	r0, r3, r6, r0
	bl	memmove
	ldr	r3, [r4, #8]
	ldr	r2, [r4, #52]
	ldr	r0, [r5]
	subs	r3, r3, #1
	str	r3, [r4, #8]
	ldr	r3, [r4, #48]
	bic	r2, r2, r2, asr #31
	subs	r6, r3, #1
	subs	r3, r3, #2
	str	r6, [r4, #48]
	cmp	r2, r3
	ite	le
	strle	r2, [r4, #52]
	strgt	r3, [r4, #52]
	movs	r1, #0
	bl	view_commit_model
	cbnz	r6, .L229
	mov	r0, r5
	bl	archive_is_home
	cbz	r0, .L229
	movs	r1, #3
	mov	r0, r5
	bl	archive_switch_tab
.L229:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	archive_update_offset
	.size	archive_file_array_rm_selected, .-archive_file_array_rm_selected
	.section	.rodata.archive_enter_dir.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"/ext/subghz/playlist\000"
.LC8:
	.ascii	".txt\000"
.LC9:
	.ascii	"/ext/subghz/remote\000"
.LC10:
	.ascii	"/ext/infrared/remote\000"
	.section	.text.archive_enter_dir,"ax",%progbits
	.align	1
	.global	archive_enter_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_enter_dir, %function
archive_enter_dir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	mov	r5, r1
	bl	furi_string_set
	mov	r0, r4
	bl	archive_get_tab
	cmp	r0, #1
	beq	.L235
	cmp	r0, #4
	beq	.L236
.L237:
	ldr	r0, [r4, #4]
	mov	r1, r5
	movs	r2, #0
	pop	{r3, r4, r5, lr}
	b	file_browser_worker_folder_enter
.L235:
	ldr	r1, .L249
	ldr	r0, [r4, #20]
	bl	furi_string_cmp_str
	cbnz	r0, .L238
.L241:
	ldr	r0, [r4, #4]
	bl	file_browser_worker_get_filter_ext
	mov	r1, r0
	ldr	r0, .L249+4
	bl	strcmp
	cmp	r0, #0
	beq	.L237
	ldr	r1, [r4, #20]
	ldr	r0, [r4, #4]
	ldr	r2, .L249+4
	pop	{r3, r4, r5, lr}
	b	file_browser_worker_set_filter_ext
.L238:
	ldr	r1, .L249+8
.L248:
	ldr	r0, [r4, #20]
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L241
	b	.L237
.L236:
	ldr	r1, .L249+12
	b	.L248
.L250:
	.align	2
.L249:
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.size	archive_enter_dir, .-archive_enter_dir
	.section	.rodata.archive_leave_dir.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	".ir\000"
.LC12:
	.ascii	".sub\000"
.LC13:
	.ascii	"/ext/subghz\000"
.LC14:
	.ascii	"/ext/infrared\000"
	.section	.text.archive_leave_dir,"ax",%progbits
	.align	1
	.global	archive_leave_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_leave_dir, %function
archive_leave_dir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #0
	mov	r4, r0
	movs	r1, #47
	ldr	r0, [r0, #20]
	bl	furi_string_search_rchar
	mov	r1, r0
	ldr	r0, [r4, #20]
	bl	furi_string_left
	movs	r3, #1
	strb	r3, [r4, #28]
	mov	r0, r4
	bl	archive_get_tab
	cmp	r0, #1
	beq	.L252
	cmp	r0, #4
	beq	.L253
.L254:
	ldr	r0, [r4, #4]
	pop	{r3, r4, r5, lr}
	b	file_browser_worker_folder_exit
.L252:
	ldr	r1, .L261
	ldr	r0, [r4, #20]
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L254
	ldr	r5, .L261+4
	b	.L255
.L253:
	ldr	r1, .L261+8
	ldr	r0, [r4, #20]
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L254
	ldr	r5, .L261+12
.L255:
	ldr	r0, [r4, #4]
	bl	file_browser_worker_get_filter_ext
	mov	r1, r0
	mov	r0, r5
	bl	strcmp
	cmp	r0, #0
	beq	.L254
	ldr	r1, [r4, #20]
	ldr	r0, [r4, #4]
	mov	r2, r5
	pop	{r3, r4, r5, lr}
	b	file_browser_worker_set_filter_ext
.L262:
	.align	2
.L261:
	.word	.LC13
	.word	.LC12
	.word	.LC14
	.word	.LC11
	.size	archive_leave_dir, .-archive_leave_dir
	.section	.text.archive_refresh_dir,"ax",%progbits
	.align	1
	.global	archive_refresh_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_refresh_dir, %function
archive_refresh_dir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bl	archive_get_current_file
	mov	r5, r0
	bl	furi_string_alloc
	mov	r4, r0
	cbz	r5, .L264
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	mov	r1, r4
	bl	path_extract_basename
.L264:
	mov	r0, r4
	ldr	r5, [r6, #4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	file_browser_worker_folder_refresh_sel
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	furi_string_free
	.size	archive_refresh_dir, .-archive_refresh_dir
	.section	.rodata.known_type,"a"
	.type	known_type, %object
	.size	known_type, 13
known_type:
	.byte	22
	.byte	2
	.byte	3
	.byte	1
	.byte	4
	.byte	0
	.byte	8
	.byte	13
	.byte	23
	.byte	17
	.byte	22
	.byte	22
	.byte	22
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	".ibtn\000"
.LC16:
	.ascii	".nfc\000"
.LC17:
	.ascii	".rfid\000"
.LC18:
	.ascii	".wav\000"
.LC19:
	.ascii	".mag\000"
.LC20:
	.ascii	".xr\000"
.LC21:
	.ascii	".picopass\000"
.LC22:
	.ascii	"?\000"
.LC23:
	.ascii	".fuf\000"
.LC24:
	.ascii	".fap\000"
.LC25:
	.ascii	".js\000"
.LC26:
	.ascii	".img\000"
.LC27:
	.ascii	".psf\000"
.LC28:
	.ascii	".fap|.js\000"
	.section	.rodata.known_ext,"a"
	.align	2
	.type	known_ext, %object
	.size	known_ext, 96
known_ext:
	.word	.LC15
	.word	.LC16
	.word	.LC12
	.word	.LC17
	.word	.LC11
	.word	.LC8
	.word	.LC8
	.word	.LC8
	.word	.LC8
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC6
	.word	.LC26
	.word	.LC22
	.word	.LC22
	.word	.LC27
	.word	.LC6
	.word	.LC28
	.section	.rodata.str1.1
.LC29:
	.ascii	"/app:favorites\000"
.LC30:
	.ascii	"/ext/lfrfid\000"
.LC31:
	.ascii	"/ext/nfc\000"
.LC32:
	.ascii	"/ext/ibutton\000"
.LC33:
	.ascii	"/ext/badusb\000"
.LC34:
	.ascii	"/app:u2f\000"
.LC35:
	.ascii	"/ext/apps\000"
.LC36:
	.ascii	"/app:search\000"
.LC37:
	.ascii	"/int\000"
	.section	.rodata.tab_default_paths,"a"
	.align	2
	.type	tab_default_paths, %object
	.size	tab_default_paths, 52
tab_default_paths:
	.word	.LC29
	.word	.LC13
	.word	.LC30
	.word	.LC31
	.word	.LC14
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC5
	.word	.LC37
	.word	.LC4
