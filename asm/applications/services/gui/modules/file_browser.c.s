@ Main firmware build of applications/services/gui/modules/file_browser.c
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
	.file	"file_browser.c"
	.text
	.section	.text.browser_is_list_load_required,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_is_list_load_required, %function
browser_is_list_load_required:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	ldr	r1, [r0]
	ldr	r2, [r3, #16]
	ldrb	r0, [r0, #12]	@ zero_extendqisi2
	push	{r4, r5, r6, lr}
	cbz	r1, .L2
	cbz	r0, .L3
	mov	r4, r2
.L4:
	ldrb	r0, [r3, #14]	@ zero_extendqisi2
	cbnz	r0, .L9
	cmp	r4, r1
	bls	.L7
	ldr	r2, [r3, #24]
	cmp	r2, #0
	ble	.L8
	ldr	r6, [r3, #20]
	add	r5, r2, #11
	cmp	r5, r6
	bge	.L10
.L8:
	add	r2, r2, r1
	cmp	r2, r4
	bcs	.L7
	ldr	r0, [r3, #20]
	subs	r2, r2, #12
	cmp	r0, r2
	ite	le
	movle	r0, #0
	movgt	r0, #1
.L7:
	pop	{r4, r5, r6, pc}
.L3:
	ldr	r0, [r3, #24]
	cbnz	r0, .L6
	subs	r1, r1, #1
.L6:
	subs	r4, r2, #1
	b	.L4
.L2:
	mov	r4, r2
	cmp	r0, #0
	beq	.L6
	b	.L4
.L9:
	movs	r0, #0
	b	.L7
.L10:
	movs	r0, #1
	b	.L7
	.size	browser_is_list_load_required, .-browser_is_list_load_required
	.section	.text.browser_update_offset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_update_offset, %function
browser_update_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L12
	mov	ip, #2
	.syntax unified
	sukima94:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r2, [r0, #16]
	ldr	r3, [r0, #20]
	cmp	r2, #4
	bls	.L16
	subs	r1, r2, #1
	cmp	r3, r1
	blt	.L17
	subs	r3, r3, #4
	str	r3, [r0, #28]
.L14:
	ldr	r0, [r4]
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L16:
	mov	r1, r2
.L13:
	ldr	r6, [r0, #28]
	subs	r5, r3, r1
	cmp	r6, r5
	bge	.L15
	subs	r3, r3, #3
.L18:
	bic	r3, r3, r3, asr #31
	subs	r2, r2, r1
	cmp	r3, r2
	ite	le
	strle	r3, [r0, #28]
	strgt	r2, [r0, #28]
	b	.L14
.L17:
	movs	r1, #2
	b	.L13
.L15:
	ble	.L14
	subs	r3, r3, #1
	b	.L18
	.size	browser_update_offset, .-browser_update_offset
	.section	.text.BrowserItem_t_clear,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	BrowserItem_t_clear, %function
BrowserItem_t_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_string_free
	ldr	r0, [r4, #12]
	bl	furi_string_free
	ldr	r0, [r4, #8]
	cbz	r0, .L19
	pop	{r4, lr}
	b	free
.L19:
	pop	{r4, pc}
	.size	BrowserItem_t_clear, .-BrowserItem_t_clear
	.section	.text.items_array_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	items_array_reset, %function
items_array_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
.L22:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L23
	movs	r3, #0
	str	r3, [r4]
	pop	{r3, r4, r5, pc}
.L23:
	ldr	r0, [r4, #8]
	add	r0, r0, r5, lsl #4
	bl	BrowserItem_t_clear
	adds	r5, r5, #1
	b	.L22
	.size	items_array_reset, .-items_array_reset
	.section	.text.browser_folder_open_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_folder_open_cb, %function
browser_folder_open_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r4, r2
	mov	r8, r3
	mov	r6, r0
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima218:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	bl	items_array_reset
	mov	r2, r7
	cmp	r8, #0
	beq	.L26
	bic	r3, r4, r4, asr #31
	sub	r4, r3, #25
	bic	r4, r4, r4, asr #31
	cmp	r4, r7
	it	ge
	movge	r4, r7
.L27:
	movs	r1, #0
	strd	r7, r3, [r5, #16]
	movs	r3, #1
	strd	r1, r1, [r5, #24]
	strb	r1, [r5, #13]
	ldr	r0, [r6]
	strb	r3, [r5, #14]
	strb	r8, [r5, #12]
	bl	view_commit_model
	mov	r0, r6
	bl	browser_update_offset
	ldr	r0, [r6, #4]
	mov	r1, r4
	movs	r2, #50
	pop	{r4, r5, r6, r7, r8, lr}
	b	file_browser_worker_load
.L26:
	adds	r3, r4, #1
	subs	r4, r4, #25
	bic	r4, r4, r4, asr #31
	cmp	r4, r2
	add	r7, r7, #1
	it	ge
	movge	r4, r2
	b	.L27
	.size	browser_folder_open_cb, .-browser_folder_open_cb
	.section	.text.items_array_push_raw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	items_array_push_raw, %function
items_array_push_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrd	r2, r3, [r0]
	cmp	r2, r3
	mov	r4, r0
	bcc	.L29
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r5, r1, #1
	bcc	.L30
.L32:
	bl	abort
.L30:
	cmp	r5, #268435456
	bcs	.L32
	ldr	r0, [r0, #8]
	lsls	r1, r1, #5
	bl	realloc
	cmp	r0, #0
	beq	.L32
	strd	r5, r0, [r4, #4]
.L29:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	adds	r2, r3, #1
	str	r2, [r4]
	add	r0, r0, r3, lsl #4
	pop	{r3, r4, r5, pc}
	.size	items_array_push_raw, .-items_array_push_raw
	.section	.text.BrowserItem_t_init_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	BrowserItem_t_init_set, %function
BrowserItem_t_init_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	strb	r3, [r0, #4]
	mov	r4, r0
	ldr	r0, [r1]
	mov	r5, r1
	bl	furi_string_alloc_set
	str	r0, [r4]
	ldr	r0, [r5, #12]
	bl	furi_string_alloc_set
	ldr	r3, [r5, #8]
	str	r0, [r4, #12]
	cbz	r3, .L38
	movs	r0, #32
	bl	malloc
	str	r0, [r4, #8]
	ldr	r2, [r5, #8]
	mov	r3, r0
	add	r5, r2, #32
.L39:
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	mov	r4, r3
	stmia	r4!, {r0, r1}
	adds	r2, r2, #8
	cmp	r2, r5
	mov	r3, r4
	bne	.L39
.L37:
	pop	{r3, r4, r5, pc}
.L38:
	str	r3, [r4, #8]
	b	.L37
	.size	BrowserItem_t_init_set, .-BrowserItem_t_init_set
	.section	.text.items_array_sort_cmp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	items_array_sort_cmp, %function
items_array_sort_cmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	cmp	r2, #1
	mov	r3, r0
	beq	.L48
	ldrb	r0, [r1, #4]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L42
	ldr	r4, .L53
	ldrb	r4, [r4, #58]	@ zero_extendqisi2
	cbz	r4, .L44
	cmp	r2, #2
	bne	.L45
	cmp	r0, #2
	beq	.L44
.L48:
	mov	r0, #-1
.L42:
	ldr	r4, [sp], #4
	bx	lr
.L45:
	cmp	r0, #2
	beq	.L49
.L44:
	ldr	r1, [r1, #12]
	ldr	r0, [r3, #12]
	ldr	r4, [sp], #4
	b	furi_string_cmpi
.L49:
	movs	r0, #1
	b	.L42
.L54:
	.align	2
.L53:
	.word	momentum_settings
	.size	items_array_sort_cmp, .-items_array_sort_cmp
	.section	.text.file_browser_scroll_timer_callback.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_scroll_timer_callback.part.0, %function
file_browser_scroll_timer_callback.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima426:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	file_browser_scroll_timer_callback.part.0, .-file_browser_scroll_timer_callback.part.0
	.thumb_set file_browser_view_enter_callback.part.0,file_browser_scroll_timer_callback.part.0
	.thumb_set file_browser_view_exit_callback.part.0,file_browser_scroll_timer_callback.part.0
	.thumb_set browser_long_load_cb.part.0,file_browser_scroll_timer_callback.part.0
	.section	.text.file_browser_scroll_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_scroll_timer_callback, %function
file_browser_scroll_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L57
	bl	file_browser_scroll_timer_callback.part.0
.L57:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0, #40]
	adds	r3, r3, #1
	str	r3, [r0, #40]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	file_browser_scroll_timer_callback, .-file_browser_scroll_timer_callback
	.section	.text.browser_long_load_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_long_load_cb, %function
browser_long_load_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L59
	bl	browser_long_load_cb.part.0
.L59:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	strb	r1, [r0, #13]
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	browser_long_load_cb, .-browser_long_load_cb
	.section	.text.file_browser_view_exit_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_view_exit_callback, %function
file_browser_view_exit_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L61
	bl	file_browser_view_exit_callback.part.0
.L61:
	pop	{r3, lr}
	ldr	r0, [r0, #40]
	b	furi_timer_stop
	.size	file_browser_view_exit_callback, .-file_browser_view_exit_callback
	.section	.text.file_browser_view_enter_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_view_enter_callback, %function
file_browser_view_enter_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L63
	bl	file_browser_view_enter_callback.part.0
.L63:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	str	r3, [r0, #40]
	movs	r1, #1
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #40]
	movw	r1, #333
	pop	{r4, lr}
	b	furi_timer_start
	.size	file_browser_view_enter_callback, .-file_browser_view_enter_callback
	.section	.text.browser_list_rollover,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_list_rollover, %function
browser_list_rollover:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0, #14]	@ zero_extendqisi2
	cbnz	r2, .L64
	ldr	r2, [r0]
	ldr	r3, [r0, #16]
	cmp	r2, r3
	bcs	.L64
	b	items_array_reset
.L64:
	bx	lr
	.size	browser_list_rollover, .-browser_list_rollover
	.section	.text.browser_list_item_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_list_item_cb, %function
browser_list_item_cb:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	sub	sp, sp, #32
	mov	r7, r2
	mov	r8, r3
	mov	r5, r0
	cbnz	r0, .L67
	mov	ip, #2
	.syntax unified
	sukima559:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L67:
	movs	r6, #0
	str	r6, [sp, #8]
	cmp	r3, #0
	bne	.L68
	bl	furi_string_alloc
	mov	r2, r8
	mov	r1, r0
	str	r0, [sp]
	mov	r0, r4
	bl	path_extract_filename
	bl	furi_string_alloc
	mov	r6, r0
	str	r0, [sp, #12]
	cmp	r7, #0
	beq	.L69
	movs	r3, #2
	strb	r3, [sp, #4]
.L70:
	ldr	r0, [sp, #12]
	bl	furi_string_empty
	cbz	r0, .L73
	ldrb	r2, [r5, #18]	@ zero_extendqisi2
	ldr	r1, [sp, #12]
	cbz	r2, .L74
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	subs	r3, r2, #3
	rsbs	r2, r3, #0
	adcs	r2, r2, r3
.L74:
	mov	r0, r4
	bl	path_extract_filename
.L73:
	ldr	r6, [r5, #28]
	ldr	r0, [r5]
	subs	r6, r6, #0
	it	ne
	movne	r6, #1
	bl	view_get_model
	mov	r3, sp
	mov	r7, r0
	ldm	r3, {r0, r1, r2, r3}
	add	r4, sp, #16
	stm	r4, {r0, r1, r2, r3}
	mov	r0, r7
	bl	items_array_push_raw
	cbz	r0, .L75
	mov	r1, r4
	bl	BrowserItem_t_init_set
.L75:
	mov	r1, r6
	ldr	r0, [r5]
	bl	view_commit_model
	ldr	r0, [sp, #12]
	bl	furi_string_free
	ldr	r0, [sp]
	bl	furi_string_free
	ldr	r0, [sp, #8]
	cbz	r0, .L66
	bl	free
.L66:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L69:
	ldr	r7, [r5, #28]
	movs	r3, #3
	strb	r3, [sp, #4]
	cmp	r7, #0
	beq	.L70
	movs	r0, #32
	bl	malloc
	mov	r3, r6
	str	r0, [sp, #8]
	ldr	r1, [r5, #32]
	add	r2, sp, #8
	mov	r0, r4
	blx	r7
	mov	r6, r0
	cmp	r0, #0
	bne	.L70
	ldr	r0, [sp, #8]
	bl	free
	str	r6, [sp, #8]
	b	.L70
.L68:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0, #16]
	cmp	r3, #220
	mov	r4, r0
	bhi	.L78
	ldr	r3, [r0, #20]
	ldr	r0, [r0, #8]
	cmp	r3, #0
	bgt	.L79
	ldr	r3, .L96
	ldr	r1, [r4]
	movs	r2, #16
	bl	qsort
.L78:
	mov	r0, r4
	bl	browser_is_list_load_required
	mov	r3, r0
	ldr	r0, [r5]
	cbz	r3, .L84
	ldr	r3, [r4, #20]
	ldr	r2, [r4, #16]
	subs	r3, r3, #25
	bic	r3, r3, r3, asr #31
	cmp	r3, r2
	it	ge
	movge	r3, r2
	movs	r1, #1
	strb	r1, [r4, #14]
	mov	r4, r3
	bl	view_commit_model
	ldr	r0, [r5, #4]
	movs	r2, #50
	mov	r1, r4
	bl	file_browser_worker_load
	b	.L66
.L79:
	lsls	r3, r3, #4
	ldr	r0, [r0, r3]
	bl	furi_string_alloc_set
	ldr	r3, .L96
	ldr	r1, [r4]
	mov	r7, r0
	movs	r2, #16
	ldr	r0, [r4, #8]
	bl	qsort
	cmp	r7, #0
	beq	.L78
.L80:
	ldr	r3, [r4, #16]
	cmp	r3, r6
	bls	.L78
	ldr	r2, [r4, #8]
	lsls	r3, r6, #4
	mov	r1, r7
	ldr	r0, [r2, r3]
	bl	furi_string_cmp
	cbnz	r0, .L82
	str	r6, [r4, #20]
	b	.L78
.L82:
	adds	r6, r6, #1
	b	.L80
.L84:
	strb	r3, [r4, #14]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r5
	bl	browser_update_offset
	b	.L66
.L97:
	.align	2
.L96:
	.word	items_array_sort_cmp
	.size	browser_list_item_cb, .-browser_list_item_cb
	.section	.text.browser_list_load_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_list_load_cb, %function
browser_list_load_cb:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #36
	mov	r7, r0
	cbnz	r0, .L99
	mov	ip, #2
	.syntax unified
	sukima786:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L99:
	bl	furi_string_alloc
	str	r0, [sp]
	bl	furi_string_alloc
	movs	r3, #0
	str	r0, [sp, #12]
	str	r3, [sp, #8]
	ldr	r0, [r7]
	movs	r3, #1
	strb	r3, [sp, #4]
	bl	view_get_model
	mov	r5, r0
	bl	items_array_reset
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	str	r4, [r5, #24]
	mov	r6, sp
	cbnz	r3, .L100
	cbnz	r4, .L101
	ldm	r6, {r0, r1, r2, r3}
	add	r4, sp, #16
	stm	r4, {r0, r1, r2, r3}
	mov	r0, r5
	bl	items_array_push_raw
	cbz	r0, .L100
	mov	r1, r4
	bl	BrowserItem_t_init_set
.L100:
	ldr	r0, [r7]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r6
	bl	BrowserItem_t_clear
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L101:
	adds	r4, r4, #1
	str	r4, [r5, #24]
	b	.L100
	.size	browser_list_load_cb, .-browser_list_load_cb
	.section	.rodata.file_browser_view_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"---\000"
.LC1:
	.ascii	". .\000"
.LC2:
	.ascii	"<Empty>\000"
	.section	.text.file_browser_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_view_draw_callback, %function
file_browser_view_draw_callback:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r7, [r1, #13]	@ zero_extendqisi2
	sub	sp, sp, #60
	mov	r4, r0
	mov	r5, r1
	cbz	r7, .L107
	ldr	r3, .L135
	movs	r2, #20
	movs	r1, #52
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_icon
.L107:
	ldr	r3, [r1]
	str	r3, [sp, #36]
	ldr	r3, [r1, #16]
	str	r3, [sp, #28]
	bl	furi_string_alloc
	ldr	r3, [sp, #28]
	cmp	r3, #5
	ite	hi
	movhi	r3, #122
	movls	r3, #127
	str	r3, [sp, #48]
	ite	hi
	movhi	r3, #121
	movls	r3, #126
	str	r3, [sp, #32]
	ite	hi
	movhi	r3, #104
	movls	r3, #110
	mov	r6, r0
	str	r3, [sp, #44]
	mov	r8, #4
	mov	fp, r7
.L108:
	ldr	r2, [r5, #16]
	cmp	r2, #5
	mov	r3, r2
	it	cs
	movcs	r3, #5
	cmp	fp, r3
	bcc	.L122
	ldr	r3, [sp, #28]
	cmp	r3, #5
	bls	.L123
	mov	r0, r4
	bl	canvas_height
	ldr	r3, [r5, #16]
	str	r3, [sp, #4]
	ldr	r3, [r5, #20]
	str	r3, [sp]
	movs	r2, #3
	subs	r3, r0, #3
	movs	r1, #126
	mov	r0, r4
	bl	elements_scrollbar_pos
.L123:
	ldrb	r2, [r5, #12]	@ zero_extendqisi2
	ldr	r3, [r5, #16]
	cbnz	r2, .L124
	subs	r3, r3, #1
.L124:
	cbnz	r3, .L125
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r0, r4
	bl	canvas_width
	mov	r5, r0
	mov	r0, r4
	bl	canvas_height
	ldr	r3, .L135+4
	str	r3, [sp, #4]
	movs	r3, #4
	lsrs	r2, r0, #1
	str	r3, [sp]
	lsrs	r1, r5, #1
	mov	r0, r4
	bl	canvas_draw_str_aligned
.L125:
	mov	r0, r6
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L122:
	ldr	r3, [r5, #28]
	add	r3, r3, fp
	cmp	r3, r2
	it	cs
	movcs	r3, r2
	str	r3, [sp, #24]
	ldr	r2, [r5]
	ldr	r3, [r5, #24]
	ldr	r1, [sp, #24]
	add	r2, r2, r3
	cmp	r1, r2
	bcs	.L109
	cmp	r1, r3
	bcc	.L109
	ldr	r2, [sp, #36]
	ldrb	r7, [r5, #14]	@ zero_extendqisi2
	subs	r3, r1, r3
	bic	r3, r3, r3, asr #31
	subs	r2, r2, #1
	cmp	r3, r2
	it	ge
	movge	r3, r2
	ldr	r2, [r5, #8]
	add	r10, r2, r3, lsl #4
	ldrb	r9, [r10, #4]	@ zero_extendqisi2
	cbnz	r7, .L110
	ldr	r1, [r10, #12]
	mov	r0, r6
	bl	furi_string_set
	cmp	r9, #3
	bne	.L116
	ldr	r7, [r10, #8]
	b	.L112
.L110:
	cmp	r9, #1
	beq	.L113
.L109:
	ldr	r1, .L135+8
	mov	r0, r6
	bl	furi_string_set_str
	movs	r7, #0
	mov	r9, r7
.L112:
	ldr	r3, [r5, #40]
	str	r3, [sp, #40]
	ldrb	r3, [r5, #14]	@ zero_extendqisi2
	str	r3, [sp, #20]
	movs	r1, #1
	mov	r0, r4
	cmp	r3, #0
	bne	.L117
	ldr	r3, [r5, #20]
	ldr	r2, [sp, #24]
	cmp	r2, r3
	bne	.L117
	bl	canvas_set_color
	add	r10, r8, #-1
	movs	r3, #12
	mov	r2, r10
	ldr	r1, [sp, #20]
	str	r3, [sp]
	mov	r0, r4
	ldr	r3, [sp, #48]
	bl	canvas_draw_box
	ldr	r1, [sp, #20]
	mov	r0, r4
	bl	canvas_set_color
	mov	r2, r10
	ldr	r1, [sp, #20]
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r10
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r1, [sp, #20]
	mov	r2, r8
	mov	r0, r4
	bl	canvas_draw_dot
	add	r3, r8, #10
	mov	r2, r3
	ldr	r1, [sp, #20]
	str	r3, [sp, #52]
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r10
	ldr	r1, [sp, #32]
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r3, [sp, #52]
	ldr	r1, [sp, #32]
	mov	r2, r3
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r3, [sp, #40]
	cmp	r3, #2
	it	cc
	movcc	r3, #2
	sub	r10, r3, #2
.L118:
	cbz	r7, .L119
	movs	r3, #10
	str	r7, [sp, #4]
	str	r3, [sp]
	mov	r2, r8
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_bitmap
.L120:
	ldr	r3, [r5, #20]
	ldr	r2, [sp, #24]
	str	r6, [sp]
	subs	r3, r3, r2
	it	ne
	movne	r3, #1
	add	fp, fp, #1
	movs	r2, #12
	strd	r10, r3, [sp, #4]
	mul	r2, r2, fp
	ldr	r3, [sp, #44]
	movs	r1, #15
	mov	r0, r4
	bl	elements_scrollable_text_line
	add	r8, r8, #12
	b	.L108
.L113:
	ldr	r1, [r10, #12]
	mov	r0, r6
	bl	furi_string_set
.L115:
	ldr	r1, .L135+12
	mov	r0, r6
	bl	furi_string_set_str
	movs	r7, #0
	mov	r9, #1
	b	.L112
.L116:
	cmp	r9, #1
	bne	.L112
	b	.L115
.L117:
	bl	canvas_set_color
	mov	r10, #0
	b	.L118
.L119:
	cmp	r9, #3
	bne	.L121
	ldr	r3, [r5, #32]
	cbz	r3, .L121
.L134:
	mov	r2, r8
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_icon
	b	.L120
.L121:
	ldr	r3, .L135+16
	ldr	r3, [r3, r9, lsl #2]
	cmp	r3, #0
	bne	.L134
	b	.L120
.L136:
	.align	2
.L135:
	.word	A_Loading_24
	.word	.LC2
	.word	.LC0
	.word	.LC1
	.word	BrowserItemIcons
	.size	file_browser_view_draw_callback, .-file_browser_view_draw_callback
	.section	.text.file_browser_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_view_input_callback, %function
file_browser_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r4, r1
	cbnz	r1, .L138
	mov	ip, #2
	.syntax unified
	sukima1174:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L138:
	ldr	r0, [r1]
	bl	view_get_model
	ldr	r5, [r0, #12]
	ldr	r0, [r4]
	bic	r5, r5, #-16777216
	movs	r1, #0
	bic	r5, r5, #255
	bl	view_commit_model
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cbz	r5, .L139
	cmp	r3, #5
	beq	.L141
.L140:
	movs	r0, #1
	b	.L162
.L139:
	cmp	r3, #1
	bhi	.L141
	ldrb	r7, [r6, #5]	@ zero_extendqisi2
	cmp	r7, #2
	beq	.L142
	cmp	r7, #4
	bne	.L143
.L142:
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, [r0, #44]
	cmp	r3, #5
	mov	r5, r0
	ble	.L144
	lsls	r2, r3, #31
	bmi	.L176
	cmp	r3, #10
	ite	lt
	movlt	r3, #3
	movge	r3, #5
.L145:
	ldrb	r1, [r6, #4]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L148
	ldr	r2, [r5, #20]
	cmp	r2, r3
	bge	.L149
	cmp	r2, #0
	bne	.L150
	ldr	r3, [r5, #44]
	cmp	r3, #0
	ble	.L151
	mov	r3, #-1
	str	r3, [r5, #44]
.L152:
	mov	r0, r5
	bl	browser_is_list_load_required
	cbz	r0, .L159
	ldr	r1, [r5, #20]
	movs	r3, #1
	strb	r3, [r5, #14]
	subs	r1, r1, #36
.L213:
	ldr	r3, [r5, #16]
	ldr	r0, [r4, #4]
	bic	r1, r1, r1, asr #31
	cmp	r1, r3
	mov	r2, #50
	it	ge
	movge	r1, r3
	bl	file_browser_worker_load
.L159:
	movs	r3, #0
	str	r3, [r5, #40]
	ldr	r3, [r5, #44]
	adds	r3, r3, #1
	str	r3, [r5, #44]
.L154:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r4
	bl	browser_update_offset
	b	.L140
.L144:
	adds	r3, r3, #1
	blt	.L146
.L147:
	movs	r3, #1
	b	.L145
.L146:
	movs	r3, #0
	str	r3, [r0, #44]
	b	.L147
.L176:
	movs	r3, #0
	b	.L145
.L151:
	ldr	r3, [r5, #16]
	subs	r3, r3, #1
	str	r3, [r5, #20]
	mov	r0, r5
	bl	browser_list_rollover
	b	.L152
.L150:
	str	r1, [r5, #20]
	b	.L152
.L149:
	ldr	r1, [r5, #16]
	subs	r2, r2, r3
	add	r2, r2, r1
	udiv	r3, r2, r1
	mls	r2, r1, r3, r2
	str	r2, [r5, #20]
	b	.L152
.L148:
	cmp	r1, #1
	bne	.L154
	ldr	r1, [r5, #20]
	ldr	r2, [r5, #16]
	add	r3, r3, r1
	cmp	r3, r2
	blt	.L155
	subs	r2, r2, #1
	cmp	r1, r2
	bne	.L156
	ldr	r3, [r5, #44]
	cmp	r3, #0
	ble	.L157
	mov	r3, #-1
	str	r3, [r5, #44]
.L158:
	mov	r0, r5
	bl	browser_is_list_load_required
	cmp	r0, #0
	beq	.L159
	ldr	r1, [r5, #20]
	movs	r3, #1
	strb	r3, [r5, #14]
	subs	r1, r1, #12
	b	.L213
.L157:
	movs	r3, #0
	str	r3, [r5, #20]
	mov	r0, r5
	bl	browser_list_rollover
	b	.L158
.L156:
	str	r2, [r5, #20]
	b	.L158
.L155:
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	str	r3, [r5, #20]
	b	.L158
.L143:
	cmp	r7, #1
	beq	.L160
.L161:
	movs	r0, #0
.L162:
	pop	{r4, r5, r6, r7, r8, pc}
.L160:
	ldr	r0, [r4]
	bl	view_get_model
	mov	r1, r7
	str	r5, [r0, #44]
	ldr	r0, [r4]
	bl	view_commit_model
	b	.L161
.L141:
	subs	r3, r3, #2
	cmp	r3, #3
	bhi	.L161
	tbb	[pc, r3]
.L164:
	.byte	(.L167-.L164)/2
	.byte	(.L166-.L164)/2
	.byte	(.L165-.L164)/2
	.byte	(.L163-.L164)/2
	.p2align 1
.L165:
	ldrb	r3, [r6, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L161
	ldr	r0, [r4]
	bl	view_get_model
	ldrd	r3, r2, [r0, #20]
	ldr	r1, [r0]
	add	r1, r1, r2
	cmp	r3, r1
	bcs	.L174
	cmp	r3, r2
	bcs	.L170
.L174:
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	b	.L140
.L170:
	ldr	r7, [r0, #8]
	ldr	r0, [r4]
	subs	r3, r3, r2
	add	r5, r7, r3, lsl #4
	movs	r1, #0
	lsls	r6, r3, #4
	bl	view_commit_model
	cmp	r5, #0
	beq	.L140
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L172
.L209:
	ldr	r0, [r4, #4]
	bl	file_browser_worker_folder_exit
	b	.L140
.L172:
	cmp	r3, #2
	bne	.L173
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl	file_browser_worker_get_path_current
	mov	r8, r0
	ldr	r0, [r7, r6]
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r8
	bl	path_concat
	ldr	r0, [r4, #4]
	movs	r2, #0
	mov	r1, r5
	bl	file_browser_worker_folder_enter
	mov	r0, r5
	bl	furi_string_free
	b	.L140
.L173:
	cmp	r3, #3
	bne	.L140
.L212:
	ldr	r0, [r4, #4]
	bl	file_browser_worker_get_path_current
	mov	r5, r0
	ldr	r0, [r7, r6]
	bl	furi_string_get_cstr
	ldr	r2, [r4, #36]
	mov	r1, r0
	mov	r0, r5
	bl	path_concat
	ldr	r3, [r4, #20]
	cmp	r3, #0
	beq	.L140
	ldr	r0, [r4, #24]
	blx	r3
	b	.L140
.L167:
	ldrb	r3, [r6, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L161
	ldrb	r3, [r4, #44]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L161
	ldr	r0, [r4]
	bl	view_get_model
	ldrd	r3, r2, [r0, #20]
	ldr	r1, [r0]
	add	r1, r1, r2
	cmp	r3, r1
	bcs	.L174
	cmp	r3, r2
	bcc	.L174
	ldr	r7, [r0, #8]
	ldr	r0, [r4]
	subs	r3, r3, r2
	add	r5, r7, r3, lsl #4
	movs	r1, #0
	lsls	r6, r3, #4
	bl	view_commit_model
	cmp	r5, #0
	beq	.L140
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	subs	r3, r3, #2
	cmp	r3, #1
	bhi	.L140
	b	.L212
.L166:
	ldrb	r3, [r6, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L161
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r5, [r0, #12]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	cmp	r5, #0
	bne	.L140
	b	.L209
.L163:
	ldrb	r3, [r6, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L161
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r5, [r0, #12]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	cmp	r5, #0
	bne	.L161
	ldr	r0, [r4, #4]
	bl	file_browser_worker_is_in_start_folder
	cmp	r0, #0
	bne	.L161
	b	.L209
	.size	file_browser_view_input_callback, .-file_browser_view_input_callback
	.section	.text.file_browser_alloc,"ax",%progbits
	.align	1
	.global	file_browser_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_alloc, %function
file_browser_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L215
	mov	ip, #2
	.syntax unified
	sukima1601:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L215:
	movs	r0, #48
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #48
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L216
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L216+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L216+8
	bl	view_set_enter_callback
	ldr	r0, [r4]
	ldr	r1, .L216+12
	bl	view_set_exit_callback
	mov	r2, r4
	movs	r1, #1
	ldr	r0, .L216+16
	bl	furi_timer_alloc
	strd	r5, r0, [r4, #36]
	ldr	r0, [r4]
	bl	view_get_model
	movs	r1, #0
	strd	r1, r1, [r0]
	str	r1, [r0, #8]
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L217:
	.align	2
.L216:
	.word	file_browser_view_draw_callback
	.word	file_browser_view_input_callback
	.word	file_browser_view_enter_callback
	.word	file_browser_view_exit_callback
	.word	file_browser_scroll_timer_callback
	.size	file_browser_alloc, .-file_browser_alloc
	.section	.text.file_browser_free,"ax",%progbits
	.align	1
	.global	file_browser_free
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_free, %function
file_browser_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L219
	mov	ip, #2
	.syntax unified
	sukima1669:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L219:
	ldr	r0, [r0, #40]
	bl	furi_timer_free
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	items_array_reset
	ldr	r0, [r5, #8]
	bl	free
	movs	r3, #1
	movs	r1, #0
	strd	r3, r1, [r5, #4]
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	file_browser_free, .-file_browser_free
	.section	.text.file_browser_get_view,"ax",%progbits
	.align	1
	.global	file_browser_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_get_view, %function
file_browser_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L221
	mov	ip, #2
	.syntax unified
	sukima1704:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L221:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	file_browser_get_view, .-file_browser_get_view
	.section	.text.file_browser_configure,"ax",%progbits
	.align	1
	.global	file_browser_configure
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_configure, %function
file_browser_configure:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, [sp, #28]
	ldrb	r5, [sp, #24]	@ zero_extendqisi2
	ldrb	r6, [sp, #32]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r0, .L223
	mov	ip, #2
	.syntax unified
	sukima1729:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L223:
	strb	r5, [r0, #17]
	movs	r5, #0
	strd	r1, r2, [r0, #8]
	strb	r3, [r0, #16]
	strb	r6, [r0, #18]
	strb	r5, [r0, #44]
	ldr	r0, [r0]
	bl	view_get_model
	mov	r1, r5
	str	r7, [r0, #32]
	strb	r6, [r0, #36]
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	file_browser_configure, .-file_browser_configure
	.section	.text.file_browser_start,"ax",%progbits
	.align	1
	.global	file_browser_start
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_start, %function
file_browser_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	mov	r0, r1
	cbnz	r4, .L225
	mov	ip, #2
	.syntax unified
	sukima1762:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L225:
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r2, r1, [r4, #8]
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	bl	file_browser_worker_alloc
	mov	r1, r4
	str	r0, [r4, #4]
	bl	file_browser_worker_set_callback_context
	ldr	r0, [r4, #4]
	ldr	r1, .L226
	bl	file_browser_worker_set_folder_callback
	ldr	r0, [r4, #4]
	ldr	r1, .L226+4
	bl	file_browser_worker_set_list_callback
	ldr	r0, [r4, #4]
	ldr	r1, .L226+8
	bl	file_browser_worker_set_item_callback
	ldr	r1, .L226+12
	ldr	r0, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	file_browser_worker_set_long_load_callback
.L227:
	.align	2
.L226:
	.word	browser_folder_open_cb
	.word	browser_list_load_cb
	.word	browser_list_item_cb
	.word	browser_long_load_cb
	.size	file_browser_start, .-file_browser_start
	.section	.text.file_browser_stop,"ax",%progbits
	.align	1
	.global	file_browser_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_stop, %function
file_browser_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L229
	mov	ip, #2
	.syntax unified
	sukima1815:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L229:
	ldr	r0, [r0, #4]
	bl	file_browser_worker_free
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	items_array_reset
	movs	r1, #0
	strd	r1, r1, [r5, #16]
	strd	r1, r1, [r5, #24]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	file_browser_stop, .-file_browser_stop
	.section	.text.file_browser_set_callback,"ax",%progbits
	.align	1
	.global	file_browser_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_set_callback, %function
file_browser_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L231
	mov	ip, #2
	.syntax unified
	sukima1844:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L231:
	strd	r1, r2, [r0, #20]
	pop	{r3, pc}
	.size	file_browser_set_callback, .-file_browser_set_callback
	.section	.text.file_browser_set_item_callback,"ax",%progbits
	.align	1
	.global	file_browser_set_item_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_set_item_callback, %function
file_browser_set_item_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L233
	mov	ip, #2
	.syntax unified
	sukima1863:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L233:
	strd	r1, r2, [r0, #28]
	pop	{r3, pc}
	.size	file_browser_set_item_callback, .-file_browser_set_item_callback
	.section	.text.file_browser_set_select_right,"ax",%progbits
	.align	1
	.global	file_browser_set_select_right
	.syntax unified
	.thumb
	.thumb_func
	.type	file_browser_set_select_right, %function
file_browser_set_select_right:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L235
	mov	ip, #2
	.syntax unified
	sukima1882:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L235:
	strb	r1, [r0, #44]
	pop	{r3, pc}
	.size	file_browser_set_select_right, .-file_browser_set_select_right
	.section	.rodata.BrowserItemIcons,"a"
	.align	2
	.type	BrowserItemIcons, %object
	.size	BrowserItemIcons, 16
BrowserItemIcons:
	.word	I_loading_10px
	.word	I_back_10px
	.word	I_dir_10px
	.word	I_unknown_10px
