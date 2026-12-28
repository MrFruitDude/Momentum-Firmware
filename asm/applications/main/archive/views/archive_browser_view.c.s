@ Main firmware build of applications/main/archive/views/archive_browser_view.c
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
	.file	"archive_browser_view.c"
	.text
	.section	.text.browser_scroll_timer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_scroll_timer, %function
browser_scroll_timer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0, #64]
	adds	r3, r3, #1
	str	r3, [r0, #64]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	browser_scroll_timer, .-browser_scroll_timer
	.section	.text.browser_view_exit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_view_exit, %function
browser_view_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #32]
	b	furi_timer_stop
	.size	browser_view_exit, .-browser_view_exit
	.section	.text.browser_view_enter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_view_enter, %function
browser_view_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	str	r3, [r0, #64]
	movs	r1, #1
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #32]
	movw	r1, #333
	pop	{r4, lr}
	b	furi_timer_start
	.size	browser_view_enter, .-browser_view_enter
	.section	.text.files_array_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	files_array_reset, %function
files_array_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r5, #0
	mov	r4, r0
	movs	r7, #20
	mov	r8, r5
.L5:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L7
	movs	r3, #0
	str	r3, [r4]
	pop	{r4, r5, r6, r7, r8, pc}
.L7:
	ldr	r2, [r4, #8]
	mul	r3, r7, r5
	adds	r6, r2, r3
	ldr	r0, [r2, r3]
	bl	furi_string_free
	ldr	r0, [r6, #8]
	cbz	r0, .L6
	bl	free
	str	r8, [r6, #8]
.L6:
	ldr	r0, [r6, #12]
	bl	furi_string_free
	adds	r5, r5, #1
	b	.L5
	.size	files_array_reset, .-files_array_reset
	.section	.rodata.draw_list_item.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"---\000"
	.section	.text.draw_list_item,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	draw_list_item, %function
draw_list_item:
	@ args = 4, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	mov	r5, r1
	strd	r2, r3, [sp, #24]
	ldr	r10, [sp, #80]
	ldr	r8, [r1, #8]
	mov	r4, r0
	bl	furi_string_alloc
	ldrb	r3, [r5, #45]	@ zero_extendqisi2
	mov	r6, r0
	cmp	r3, #0
	beq	.L25
	ldr	r3, [r5, #52]
	cmp	r3, r10
	ite	eq
	moveq	fp, #5
	movne	fp, #0
.L12:
	ldrb	r7, [r5, #46]	@ zero_extendqisi2
	cmp	r7, #0
	bne	.L13
	mov	r1, r10
	mov	r0, r5
	bl	archive_is_item_in_array
	cmp	r0, #0
	beq	.L13
	ldr	r3, [r5, #56]
	sub	r3, r10, r3
	bic	r3, r3, r3, asr #31
	add	r8, r8, #-1
	cmp	r3, r8
	it	ge
	movge	r3, r8
	movs	r2, #20
	mul	r8, r2, r3
	ldr	r3, [r5, #16]
	add	r1, r3, r8
	ldrb	r2, [r1, #4]	@ zero_extendqisi2
	str	r2, [sp, #16]
	ldr	r0, [sp, #16]
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	cmp	r0, #15
	sub	r2, r2, #9
	uxtb	r2, r2
	bne	.L14
	ldr	r7, [r1, #8]
	cmp	r7, #0
	beq	.L15
	ldr	r1, [r1, #12]
	mov	r0, r6
	bl	furi_string_set
.L16:
	ldr	r3, [r5, #64]
	str	r3, [sp, #36]
	ldrb	r3, [r5, #46]	@ zero_extendqisi2
	str	r3, [sp, #32]
	cmp	r3, #0
	bne	.L17
	ldr	r3, [r5, #52]
	cmp	r3, r10
	bne	.L17
	ldrb	r3, [r5, #45]	@ zero_extendqisi2
	movs	r1, #1
	cmp	r3, #0
	mov	r0, r4
	ite	eq
	moveq	r9, #0
	movne	r9, #5
	bl	canvas_set_color
	ldr	r3, [sp, #28]
	movs	r2, #12
	mul	r8, r2, r3
	add	r3, r8, #15
	str	r3, [sp, #20]
	ldr	r3, [sp, #24]
	str	r2, [sp]
	cmp	r3, #0
	ite	ne
	movne	r3, #122
	moveq	r3, #127
	sub	r3, r3, r9
	mov	r1, r9
	ldr	r2, [sp, #20]
	mov	r0, r4
	bl	canvas_draw_box
	ldr	r1, [sp, #32]
	mov	r0, r4
	bl	canvas_set_color
	mov	r1, r9
	ldr	r2, [sp, #20]
	mov	r0, r4
	bl	canvas_draw_dot
	add	r1, r9, #1
	ldr	r2, [sp, #20]
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r1, r9
	add	r2, r8, #16
	mov	r0, r4
	add	r8, r8, #26
	bl	canvas_draw_dot
	mov	r1, r9
	mov	r2, r8
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r3, [sp, #24]
	ldr	r2, [sp, #20]
	cmp	r3, #0
	ite	ne
	movne	r9, #121
	moveq	r9, #126
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r8
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r3, [sp, #36]
	cmp	r3, #2
	it	cc
	movcc	r3, #2
	sub	r8, r3, #2
.L21:
	ldr	r3, [sp, #28]
	mov	r9, #12
	mul	r9, r9, r3
	add	r1, fp, #2
	add	r2, r9, #16
	cmp	r7, #0
	beq	.L22
	movs	r3, #10
	str	r3, [sp]
	str	r7, [sp, #4]
	movs	r3, #11
	mov	r0, r4
	bl	canvas_draw_bitmap
.L23:
	ldr	r3, [sp, #24]
	ldr	r2, [r5, #52]
	str	r6, [sp]
	cmp	r3, #0
	ite	eq
	moveq	r3, #110
	movne	r3, #104
	subs	r2, r2, r10
	it	ne
	movne	r2, #1
	strd	r8, r2, [sp, #4]
	mov	r0, r4
	sub	r3, r3, fp
	add	r2, r9, #24
	add	r1, fp, #15
	bl	elements_scrollable_text_line
	mov	r0, r6
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L25:
	mov	fp, r3
	b	.L12
.L15:
	cmp	r2, #3
	ldr	r0, [r3, r8]
	ite	ls
	movls	r2, #0
	movhi	r2, #1
	mov	r1, r6
	bl	path_extract_filename
	movs	r3, #22
.L34:
	str	r3, [sp, #16]
	b	.L16
.L14:
	cmp	r2, #3
	ldr	r0, [r3, r8]
	ite	ls
	movls	r2, #0
	movhi	r2, #1
	mov	r1, r6
	bl	path_extract_filename
	b	.L16
.L13:
	ldr	r1, .L35
	mov	r0, r6
	bl	furi_string_set_str
	movs	r7, #0
	movs	r3, #24
	b	.L34
.L17:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r8, #0
	b	.L21
.L22:
	ldr	r0, [sp, #16]
	ldr	r3, .L35+4
	ldr	r3, [r3, r0, lsl #2]
	mov	r0, r4
	bl	canvas_draw_icon
	b	.L23
.L36:
	.align	2
.L35:
	.word	.LC0
	.word	ArchiveItemIcons
	.size	draw_list_item, .-draw_list_item
	.section	.text.menu_array_push_raw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_array_push_raw, %function
menu_array_push_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrd	r2, r3, [r0]
	cmp	r2, r3
	mov	r4, r0
	bcc	.L38
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r5, r1, #1
	bcc	.L39
.L41:
	bl	abort
.L39:
	cmp	r5, #536870912
	bcs	.L41
	ldr	r0, [r0, #8]
	lsls	r1, r1, #4
	bl	realloc
	cmp	r0, #0
	beq	.L41
	strd	r5, r0, [r4, #4]
.L38:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	adds	r2, r3, #1
	str	r2, [r4]
	add	r0, r0, r3, lsl #3
	pop	{r3, r4, r5, pc}
	.size	menu_array_push_raw, .-menu_array_push_raw
	.section	.rodata.render_item_menu.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Unfavorite\000"
.LC2:
	.ascii	"Favorite\000"
.LC3:
	.ascii	"Mount\000"
.LC4:
	.ascii	"Show\000"
.LC5:
	.ascii	"Manage:\000"
.LC6:
	.ascii	"Actions:\000"
.LC7:
	.ascii	"Paste\000"
.LC8:
	.ascii	"Cut\000"
.LC9:
	.ascii	"Copy\000"
.LC10:
	.ascii	"New Dir\000"
.LC11:
	.ascii	"Rename\000"
.LC12:
	.ascii	"Delete\000"
.LC13:
	.ascii	"Run In App\000"
.LC14:
	.ascii	"Info\000"
.LC15:
	.ascii	"Move\000"
	.section	.text.render_item_menu,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	render_item_menu, %function
render_item_menu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r1, #32]
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	mov	r4, r1
	cmp	r3, #0
	bne	.L48
	ldr	r1, [r1, #52]
	mov	r0, r4
	bl	archive_is_item_in_array
	ldrb	r7, [r4, #4]	@ zero_extendqisi2
	ldrb	r2, [r4, #22]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L49
	cbz	r2, .L48
	ldrb	r3, [r4, #44]	@ zero_extendqisi2
	cbnz	r3, .L48
	cbz	r7, .L48
	ldr	r5, [r4, #24]
	cmp	r5, #0
	bne	.L71
.L52:
	add	r0, r4, #32
	bl	menu_array_push_raw
	mov	r7, r0
	ldr	r0, .L103
	bl	furi_string_alloc_set_str
	movs	r3, #10
	str	r0, [r7]
	str	r3, [r7, #4]
.L54:
	cbz	r5, .L48
	ldrb	r3, [r5, #17]	@ zero_extendqisi2
	add	r7, r4, #32
	cbnz	r3, .L58
	mov	r0, r7
	bl	menu_array_push_raw
	mov	r5, r0
	ldr	r0, .L103+4
	bl	furi_string_alloc_set_str
	movs	r3, #11
	str	r0, [r5]
	str	r3, [r5, #4]
.L58:
	mov	r0, r7
	bl	menu_array_push_raw
	mov	r5, r0
	ldr	r0, .L103+8
	bl	furi_string_alloc_set_str
	movs	r3, #12
	str	r0, [r5]
.L101:
	str	r3, [r5, #4]
.L48:
	ldr	r7, [r4, #32]
	rsb	r5, r7, r7, lsl #5
	rsb	r5, r7, r5, lsl #2
	lsls	r5, r5, #1
	rsb	r5, r5, #8
	uxtb	r5, r5
	mov	r8, #3
	movs	r1, #0
	mov	r0, r6
	adds	r5, r5, #4
	bl	canvas_set_color
	movs	r3, #56
	movs	r2, #2
	movs	r1, #72
	mov	r0, r6
	strd	r5, r8, [sp]
	bl	canvas_draw_rbox
	movs	r1, #1
	mov	r0, r6
	bl	canvas_set_color
	movs	r3, #57
	movs	r2, #2
	movs	r1, #71
	mov	r0, r6
	strd	r5, r8, [sp]
	bl	canvas_draw_rframe
	ldrb	r1, [r4, #22]	@ zero_extendqisi2
	ldr	r2, .L103+12
	ldr	r3, .L103+16
	cmp	r1, #0
	it	ne
	movne	r3, r2
	strd	r8, r3, [sp]
	movs	r2, #11
	movs	r3, #4
	movs	r1, #100
	mov	r0, r6
	bl	canvas_draw_str_aligned
	ldrb	r3, [r4, #23]	@ zero_extendqisi2
	cbz	r3, .L67
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L68
	ldr	r3, .L103+20
	movs	r2, #4
	movs	r1, #74
.L102:
	mov	r0, r6
	bl	canvas_draw_icon
.L67:
	movs	r5, #0
	mov	r8, #10
.L69:
	cmp	r5, r7
	bne	.L70
	ldrb	r3, [r4, #20]	@ zero_extendqisi2
	movs	r2, #10
	mla	r2, r3, r2, r2
	ldr	r3, .L103+24
	adds	r2, r2, #4
	movs	r1, #74
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_draw_icon
.L49:
	ldrd	r3, r1, [r4, #52]
	ldr	r5, [r4, #16]
	subs	r3, r3, r1
	movs	r1, #20
	mla	r5, r1, r3, r5
	cbz	r2, .L53
	ldrb	r3, [r4, #44]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L54
	cmp	r7, #0
	beq	.L54
	ldr	r3, [r4, #24]
	cbnz	r3, .L51
	cmp	r5, #0
	beq	.L52
	add	r8, r4, #32
	mov	r0, r8
	bl	menu_array_push_raw
	mov	r7, r0
	ldr	r0, .L103+28
	bl	furi_string_alloc_set_str
	movs	r3, #8
	str	r3, [r7, #4]
	str	r0, [r7]
	mov	r0, r8
	bl	menu_array_push_raw
	mov	r7, r0
	ldr	r0, .L103+32
	bl	furi_string_alloc_set_str
	movs	r3, #9
	str	r0, [r7]
	b	.L100
.L71:
	mov	r5, r3
.L51:
	add	r0, r4, #32
	bl	menu_array_push_raw
	mov	r7, r0
	ldr	r0, .L103+36
	bl	furi_string_alloc_set_str
	movs	r3, #7
	str	r0, [r7]
.L100:
	str	r3, [r7, #4]
	b	.L52
.L53:
	cmp	r5, #0
	beq	.L48
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #21
	bhi	.L59
	cmp	r3, #19
	add	r9, r4, #32
	beq	.L60
	mov	r0, r9
	bl	menu_array_push_raw
	mov	r8, r0
	ldr	r0, .L103+40
	bl	furi_string_alloc_set_str
	movs	r3, #3
	str	r0, [r8]
	str	r3, [r8, #4]
.L60:
	mov	r0, r9
	bl	menu_array_push_raw
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	mov	r8, r0
	cmp	r3, #0
	bne	.L72
	ldr	r0, .L103+44
	ldr	r3, .L103+48
	cmp	r7, #0
	it	eq
	moveq	r0, r3
.L61:
	bl	furi_string_alloc_set_str
	movs	r3, #4
	str	r0, [r8]
	str	r3, [r8, #4]
.L59:
	ldrb	r3, [r5, #17]	@ zero_extendqisi2
	cbnz	r3, .L63
	add	r9, r4, #32
	mov	r0, r9
	bl	menu_array_push_raw
	mov	r8, r0
	ldr	r0, .L103+52
	bl	furi_string_alloc_set_str
	movs	r3, #5
	str	r0, [r8]
	str	r3, [r8, #4]
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #19
	beq	.L63
	mov	r0, r9
	bl	menu_array_push_raw
	ldr	r3, .L103+56
	ldr	r2, .L103+60
	mov	r8, r0
	ldrb	r0, [r5, #4]	@ zero_extendqisi2
	cmp	r0, #18
	ite	ne
	movne	r0, r2
	moveq	r0, r3
	bl	furi_string_alloc_set_str
	movs	r3, #6
	str	r0, [r8]
	str	r3, [r8, #4]
.L63:
	cmp	r7, #0
	bne	.L48
	add	r0, r4, #32
	bl	menu_array_push_raw
	mov	r5, r0
	ldr	r0, .L103+64
	bl	furi_string_alloc_set_str
	movs	r3, #18
	str	r0, [r5]
	b	.L101
.L72:
	ldr	r0, .L103+48
	b	.L61
.L68:
	ldr	r3, .L103+24
	movs	r2, #4
	movs	r1, #121
	b	.L102
.L70:
	ldr	r2, [r4, #40]
	lsls	r3, r5, #3
	adds	r5, r5, #1
	ldr	r0, [r2, r3]
	bl	furi_string_get_cstr
	mul	r2, r8, r5
	mov	r3, r0
	adds	r2, r2, #11
	movs	r1, #82
	mov	r0, r6
	bl	canvas_draw_str
	b	.L69
.L104:
	.align	2
.L103:
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC5
	.word	.LC6
	.word	I_ButtonLeft_4x7
	.word	I_ButtonRight_4x7
	.word	.LC8
	.word	.LC9
	.word	.LC7
	.word	.LC13
	.word	.LC2
	.word	.LC1
	.word	.LC14
	.word	.LC3
	.word	.LC4
	.word	.LC15
	.size	render_item_menu, .-render_item_menu
	.section	.text.file_list_rollover,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_list_rollover, %function
file_list_rollover:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #46]	@ zero_extendqisi2
	cbnz	r3, .L105
	ldr	r2, [r0, #8]
	ldr	r3, [r0, #48]
	cmp	r2, r3
	bcs	.L105
	adds	r0, r0, #8
	b	files_array_reset
.L105:
	bx	lr
	.size	file_list_rollover, .-file_list_rollover
	.section	.rodata.archive_view_render.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"Searching\000"
.LC17:
	.ascii	"/%s\000"
.LC18:
	.ascii	"/%c\000"
.LC19:
	.ascii	"Empty\000"
	.section	.text.archive_view_render,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_view_render, %function
archive_view_render:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r2, [r1, #4]	@ zero_extendqisi2
	ldr	r3, [r1]
	cmp	r2, #9
	sub	sp, sp, #20
	mov	r4, r0
	mov	r5, r1
	bne	.L108
	ldr	r0, [r3, #16]
	movs	r1, #4
	bl	scene_manager_get_scene_state
	cmp	r0, #0
	bne	.L144
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	ldr	r3, .L169
	ldr	r6, [r3, r2, lsl #2]
.L109:
	ldr	r3, .L169+4
	ldr	r7, [r5, #24]
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	mov	r8, #13
	movs	r2, #0
	str	r8, [sp]
	movs	r3, #50
	mov	r1, r2
	mov	r0, r4
	bl	canvas_draw_box
	cbz	r7, .L122
	str	r8, [sp]
	movs	r3, #24
	movs	r2, #0
	movs	r1, #69
	mov	r0, r4
	bl	canvas_draw_box
.L122:
	mov	r9, #13
	movs	r3, #20
	movs	r2, #0
	str	r9, [sp]
	movs	r1, #107
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r8, #1
	movs	r2, #0
	mov	r1, r2
	strd	r9, r8, [sp]
	movs	r3, #51
	mov	r0, r4
	bl	canvas_draw_rframe
	mov	r9, #11
	movs	r3, #49
	mov	r1, r3
	mov	r2, r8
	mov	r0, r4
	str	r9, [sp]
	bl	canvas_draw_line
	str	r9, [sp]
	movs	r3, #49
	mov	r2, r9
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_line
	cmp	r6, #0
	beq	.L123
	movs	r3, #3
	str	r3, [sp]
	str	r6, [sp, #4]
	movs	r3, #4
	movs	r2, #9
	movs	r1, #25
	mov	r0, r4
	bl	canvas_draw_str_aligned
.L124:
	cbz	r7, .L126
	movs	r3, #13
	mov	r8, #1
	strd	r3, r8, [sp]
	movs	r2, #0
	movs	r3, #25
	movs	r1, #69
	mov	r0, r4
	bl	canvas_draw_rframe
	movs	r6, #11
	movs	r3, #92
	mov	r1, r3
	mov	r2, r8
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_line
	movs	r3, #92
	mov	r2, r6
	movs	r1, #70
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_line
	ldrb	r1, [r5, #28]	@ zero_extendqisi2
	ldr	r2, .L169+8
	ldr	r3, .L169+12
	cmp	r1, #0
	it	ne
	movne	r3, r2
	str	r3, [sp, #4]
	movs	r3, #3
	str	r3, [sp]
	movs	r2, #9
	movs	r3, #4
	movs	r1, #81
	mov	r0, r4
	bl	canvas_draw_str_aligned
.L126:
	movs	r3, #13
	mov	r8, #1
	strd	r3, r8, [sp]
	movs	r2, #0
	movs	r3, #21
	movs	r1, #107
	mov	r0, r4
	bl	canvas_draw_rframe
	movs	r6, #11
	movs	r3, #126
	mov	r1, r3
	mov	r2, r8
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_line
	movs	r3, #126
	str	r6, [sp]
	mov	r2, r6
	movs	r1, #108
	mov	r0, r4
	bl	canvas_draw_line
	ldrb	r3, [r5, #45]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L128
	ldr	r3, .L169+16
	movs	r2, #4
	movs	r1, #110
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L169+20
	movs	r2, #4
	movs	r1, #117
.L168:
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	movs	r2, #0
	movs	r1, #50
	mov	r0, r4
	bl	canvas_draw_dot
	cbz	r7, .L130
	movs	r2, #0
	movs	r1, #93
	mov	r0, r4
	bl	canvas_draw_dot
.L130:
	movs	r2, #0
	movs	r1, #127
	mov	r0, r4
	bl	canvas_draw_dot
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldrb	r6, [r5, #47]	@ zero_extendqisi2
	cmp	r6, #0
	beq	.L131
	ldr	r3, .L169+24
	movs	r2, #20
	movs	r1, #52
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_icon
.L108:
	ldr	r6, [r3, #20]
	ldrb	r3, [r6, #28]	@ zero_extendqisi2
	cbz	r3, .L110
	ldr	r8, .L169+44
	ldrb	r3, [r8, #61]	@ zero_extendqisi2
	cbnz	r3, .L111
.L113:
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	ldr	r3, .L169
	ldr	r0, [r6, #24]
	ldr	r1, [r3, r2, lsl #2]
	bl	furi_string_set_str
.L112:
	movs	r3, #0
	strb	r3, [r6, #28]
.L110:
	movs	r6, #0
	b	.L109
.L111:
	mov	r0, r6
	bl	archive_is_home
	cmp	r0, #0
	bne	.L113
	ldr	r0, [r6, #20]
	bl	furi_string_get_cstr
	ldrb	r3, [r8, #61]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r7, r0
	beq	.L114
	cmp	r3, #3
	beq	.L115
	cmp	r3, #1
	bne	.L112
	ldr	r1, [r6, #24]
	bl	path_extract_basename
	b	.L112
.L115:
	ldrd	r1, r0, [r6, #20]
	bl	furi_string_set
	b	.L112
.L114:
	ldr	r0, [r6, #24]
	ldr	r10, .L169+48
	bl	furi_string_reset
	bl	furi_string_alloc
	mov	r8, r0
	mov	r0, r7
	bl	furi_string_alloc_set_str
	mov	r7, r0
.L117:
	mov	r0, r7
	bl	furi_string_size
	cbz	r0, .L119
	movs	r2, #0
	movs	r1, #47
	mov	r0, r7
	bl	furi_string_search_char
	cmp	r0, #-1
	mov	r9, r0
	bne	.L118
	mov	r0, r7
	ldr	r9, [r6, #24]
	bl	furi_string_get_cstr
	ldr	r1, .L169+28
	mov	r2, r0
	mov	r0, r9
	bl	furi_string_cat_printf
.L119:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r7
	bl	furi_string_free
	b	.L112
.L118:
	mov	r3, r0
	movs	r2, #0
	mov	r0, r8
	mov	r1, r7
	bl	furi_string_set_n
	mov	r0, r8
	bl	furi_string_size
	cbz	r0, .L120
	movs	r1, #0
	mov	r0, r8
	ldr	fp, [r6, #24]
	bl	furi_string_get_char
	mov	r1, r10
	mov	r2, r0
	mov	r0, fp
	bl	furi_string_cat_printf
.L120:
	add	r1, r9, #1
	mov	r0, r7
	bl	furi_string_right
	b	.L117
.L144:
	ldr	r6, .L169+32
	b	.L109
.L123:
	ldr	r3, [r5]
	ldr	r3, [r3, #20]
	ldr	r2, [r3, #24]
	ldrb	r3, [r5, #21]	@ zero_extendqisi2
	cbnz	r3, .L145
	ldr	r3, [r5, #64]
.L125:
	movs	r1, #1
	strd	r2, r3, [sp]
	strd	r6, r1, [sp, #8]
	movs	r3, #45
	movs	r2, #9
	movs	r1, #25
	mov	r0, r4
	bl	elements_scrollable_text_line_centered
	b	.L124
.L145:
	mov	r3, r6
	b	.L125
.L128:
	ldr	r3, .L169+36
	movs	r2, #2
	movs	r1, #111
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L169+40
	movs	r2, #2
	movs	r1, #119
	b	.L168
.L170:
	.align	2
.L169:
	.word	ArchiveTabNames
	.word	I_Background_128x11
	.word	.LC9
	.word	.LC8
	.word	I_ButtonUp_7x4
	.word	I_ButtonDown_7x4
	.word	A_Loading_24
	.word	.LC17
	.word	.LC16
	.word	I_ButtonLeft_4x7
	.word	I_ButtonRight_4x7
	.word	momentum_settings
	.word	.LC18
.L131:
	ldr	r7, [r5, #48]
	cmp	r7, #0
	beq	.L132
	cmp	r7, #4
	ite	ls
	movls	r8, #0
	movhi	r8, #1
.L133:
	ldr	r2, [r5, #48]
	cmp	r2, #5
	mov	r3, r2
	it	cs
	movcs	r3, #5
	cmp	r6, r3
	bcc	.L135
	ldr	r3, .L171
	ldrb	r3, [r3, #77]	@ zero_extendqisi2
	cbz	r3, .L136
	ldrb	r3, [r5, #21]	@ zero_extendqisi2
	cbz	r3, .L136
	mov	r0, r4
	bl	canvas_draw_overlay
.L136:
	movs	r6, #0
.L137:
	ldr	r1, [r5, #48]
	cmp	r1, #5
	mov	r3, r1
	it	cs
	movcs	r3, #5
	cmp	r6, r3
	bcc	.L139
	cmp	r7, #4
	bls	.L140
	str	r1, [sp, #4]
	ldr	r3, [r5, #52]
	str	r3, [sp]
	movs	r2, #15
	movs	r3, #49
	movs	r1, #126
	mov	r0, r4
	bl	elements_scrollbar_pos
.L140:
	ldrb	r3, [r5, #21]	@ zero_extendqisi2
	cbz	r3, .L107
	mov	r1, r5
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	render_item_menu
.L135:
	ldr	r3, [r5, #60]
	add	r3, r3, r6
	cmp	r3, r2
	it	cs
	movcs	r3, r2
	ldr	r2, [r5, #52]
	cmp	r3, r2
	beq	.L134
	str	r3, [sp]
	mov	r2, r8
	mov	r3, r6
	mov	r1, r5
	mov	r0, r4
	bl	draw_list_item
.L134:
	adds	r6, r6, #1
	b	.L133
.L139:
	ldr	r2, [r5, #60]
	ldr	r3, [r5, #52]
	add	r2, r2, r6
	cmp	r2, r1
	it	cs
	movcs	r2, r1
	cmp	r2, r3
	bne	.L138
	str	r2, [sp]
	mov	r3, r6
	mov	r2, r8
	mov	r1, r5
	mov	r0, r4
	bl	draw_list_item
.L138:
	adds	r6, r6, #1
	b	.L137
.L132:
	ldr	r3, .L171+4
	str	r3, [sp, #4]
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #40
	movs	r1, #64
	mov	r0, r4
	bl	canvas_draw_str_aligned
	b	.L140
.L107:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L172:
	.align	2
.L171:
	.word	momentum_settings
	.word	.LC19
	.size	archive_view_render, .-archive_view_render
	.section	.text.archive_view_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_view_input, %function
archive_view_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	ldrh	r8, [r0, #46]
	ldrb	r5, [r0, #21]	@ zero_extendqisi2
	ldrb	r7, [r0, #45]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	cmp	r8, #0
	beq	.L174
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L239
.L174:
	cmp	r5, #0
	beq	.L176
	ldrb	r3, [r6, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L239
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L177
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	ldr	r2, [r0, #32]
	cbnz	r3, .L178
	ldrb	r3, [r0, #20]	@ zero_extendqisi2
	subs	r1, r2, #1
	add	r3, r3, r1
.L248:
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r0, #20]
.L182:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
.L180:
	ldrb	r5, [r6, #5]	@ zero_extendqisi2
	cmp	r5, #1
	bne	.L239
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	str	r3, [r0, #68]
	mov	r1, r5
	ldr	r0, [r4]
	bl	view_commit_model
.L239:
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}
.L178:
	cmp	r3, #1
	bne	.L182
	ldrb	r3, [r0, #20]	@ zero_extendqisi2
	adds	r3, r3, #1
	b	.L248
.L177:
	subs	r2, r3, #2
	cmp	r2, #1
	bhi	.L181
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r3, [r0, #23]	@ zero_extendqisi2
	mov	r5, r0
	cmp	r3, #0
	beq	.L182
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L183
	ldrb	r3, [r0, #22]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L182
.L184:
	ldrb	r3, [r5, #22]	@ zero_extendqisi2
	movs	r7, #0
	eor	r3, r3, #1
	strb	r7, [r5, #20]
	strb	r3, [r5, #22]
.L185:
	ldr	r3, [r5, #32]
	cmp	r7, r3
	bcc	.L186
	movs	r3, #0
	str	r3, [r5, #32]
	b	.L182
.L183:
	cmp	r3, #2
	bne	.L182
	ldrb	r3, [r0, #22]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L182
	b	.L184
.L186:
	ldr	r3, [r5, #40]
	ldr	r0, [r3, r7, lsl #3]
	bl	furi_string_free
	adds	r7, r7, #1
	b	.L185
.L181:
	cmp	r3, #4
	bne	.L187
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r2, [r0, #20]	@ zero_extendqisi2
	ldr	r3, [r0, #40]
	ldr	r0, [r4]
	add	r3, r3, r2, lsl #3
	movs	r1, #0
	ldr	r5, [r3, #4]
	bl	view_commit_model
	ldrd	r3, r1, [r4, #12]
	uxtb	r0, r5
.L249:
	blx	r3
	b	.L180
.L187:
	cmp	r3, #5
	bne	.L239
	ldrd	r3, r1, [r4, #12]
	movs	r0, #13
	b	.L249
.L176:
	mov	r0, r4
	bl	archive_get_current_file
	ldrb	r1, [r6, #4]	@ zero_extendqisi2
	ldrb	r3, [r6, #5]	@ zero_extendqisi2
	cmp	r1, #1
	bhi	.L189
	cmp	r3, #2
	beq	.L190
	cmp	r3, #4
	bne	.L180
.L190:
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, [r0, #68]
	cmp	r3, #5
	mov	r5, r0
	ble	.L191
	lsls	r2, r3, #31
	bmi	.L221
	cmp	r3, #10
	ite	lt
	movlt	r3, #2
	movge	r3, #4
.L192:
	ldrb	r1, [r6, #4]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L195
	ldr	r2, [r5, #52]
	cmp	r2, r3
	bge	.L196
	cbnz	r2, .L197
	ldr	r3, [r5, #68]
	cmp	r3, #0
	ble	.L198
	mov	r3, #-1
	str	r3, [r5, #68]
.L199:
	mov	r0, r5
	bl	archive_is_file_list_load_required
	cbz	r0, .L200
	movs	r3, #1
	strb	r3, [r5, #46]
	movs	r0, #21
	ldrd	r3, r1, [r4, #12]
	blx	r3
.L200:
	cbz	r7, .L208
	ldrd	r3, r1, [r4, #12]
	movs	r0, #16
.L250:
	blx	r3
.L208:
	movs	r3, #0
	str	r3, [r5, #64]
	ldr	r3, [r5, #68]
	adds	r3, r3, #1
	str	r3, [r5, #68]
.L202:
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r4
	bl	archive_update_offset
	b	.L180
.L191:
	adds	r3, r3, #1
	blt	.L193
.L194:
	movs	r3, #1
	b	.L192
.L193:
	movs	r3, #0
	str	r3, [r0, #68]
	b	.L194
.L221:
	movs	r3, #0
	b	.L192
.L198:
	ldr	r3, [r5, #48]
	subs	r3, r3, #1
	str	r3, [r5, #52]
	mov	r0, r5
	bl	file_list_rollover
	b	.L199
.L197:
	str	r1, [r5, #52]
	b	.L199
.L196:
	ldr	r1, [r5, #48]
	subs	r2, r2, r3
	add	r2, r2, r1
	udiv	r3, r2, r1
	mls	r2, r1, r3, r2
	str	r2, [r5, #52]
	b	.L199
.L195:
	cmp	r1, #1
	bne	.L202
	ldr	r1, [r5, #52]
	ldr	r2, [r5, #48]
	add	r3, r3, r1
	cmp	r3, r2
	blt	.L203
	subs	r2, r2, #1
	cmp	r1, r2
	bne	.L204
	ldr	r3, [r5, #68]
	cmp	r3, #0
	ble	.L205
	mov	r3, #-1
	str	r3, [r5, #68]
.L206:
	mov	r0, r5
	bl	archive_is_file_list_load_required
	cbz	r0, .L207
	movs	r3, #1
	strb	r3, [r5, #46]
	movs	r0, #22
	ldrd	r3, r1, [r4, #12]
	blx	r3
.L207:
	cmp	r7, #0
	beq	.L208
	ldrd	r3, r1, [r4, #12]
	movs	r0, #17
	b	.L250
.L205:
	movs	r3, #0
	str	r3, [r5, #52]
	mov	r0, r5
	bl	file_list_rollover
	b	.L206
.L204:
	str	r2, [r5, #52]
	b	.L206
.L203:
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	str	r3, [r5, #52]
	b	.L206
.L189:
	cmp	r3, #2
	bne	.L209
	subs	r3, r1, #2
	cmp	r3, #1
	bhi	.L210
	cmp	r7, #0
	bne	.L239
	mov	r0, r4
	bl	archive_switch_tab
	b	.L180
.L210:
	cmp	r1, #4
	bne	.L211
	ldrd	r3, r1, [r4, #12]
	cbz	r7, .L212
.L252:
	movs	r0, #20
	b	.L249
.L212:
	cbz	r0, .L217
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	cmp	r2, #19
	bne	.L214
	movs	r0, #14
	b	.L249
.L214:
	cmp	r2, #21
	bhi	.L217
	movs	r0, #3
	b	.L249
.L215:
	movs	r0, #24
	b	.L249
.L209:
	cmp	r3, #3
	bne	.L180
	cmp	r1, #4
	bne	.L216
	ldrd	r3, r1, [r4, #12]
	cmp	r7, #0
	bne	.L252
.L217:
	movs	r0, #1
	b	.L249
.L216:
	cmp	r1, #5
	bne	.L239
	ldrd	r3, r1, [r4, #12]
	cbnz	r7, .L251
	movs	r0, #2
	b	.L249
.L211:
	cmp	r1, #5
	bne	.L239
	ldrd	r3, r1, [r4, #12]
	cmp	r7, #0
	beq	.L215
.L251:
	movs	r0, #19
	b	.L249
	.size	archive_view_input, .-archive_view_input
	.section	.text.archive_browser_set_callback,"ax",%progbits
	.align	1
	.global	archive_browser_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_browser_set_callback, %function
archive_browser_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #12]
	bx	lr
	.size	archive_browser_set_callback, .-archive_browser_set_callback
	.section	.text.archive_browser_get_view,"ax",%progbits
	.align	1
	.global	archive_browser_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_browser_get_view, %function
archive_browser_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	archive_browser_get_view, .-archive_browser_get_view
	.section	.rodata.browser_alloc.str1.1,"aMS",%progbits,1
.LC20:
	.ascii	"/app:favorites\000"
	.section	.text.browser_alloc,"ax",%progbits
	.align	1
	.global	browser_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_alloc, %function
browser_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #44
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #72
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L256
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L256+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L256+8
	bl	view_set_enter_callback
	ldr	r0, [r4]
	ldr	r1, .L256+12
	bl	view_set_exit_callback
	mov	r2, r4
	movs	r1, #1
	ldr	r0, .L256+16
	bl	furi_timer_alloc
	str	r0, [r4, #32]
	ldr	r0, .L256+20
	bl	furi_string_alloc_set_str
	str	r0, [r4, #20]
	bl	furi_string_alloc
	movs	r5, #1
	str	r0, [r4, #24]
	strb	r5, [r4, #28]
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #4]
	strd	r3, r3, [r0, #8]
	strd	r3, r3, [r0, #32]
	str	r3, [r0, #16]
	str	r3, [r0, #40]
	mov	r1, r5
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L257:
	.align	2
.L256:
	.word	archive_view_render
	.word	archive_view_input
	.word	browser_view_enter
	.word	browser_view_exit
	.word	browser_scroll_timer
	.word	.LC20
	.size	browser_alloc, .-browser_alloc
	.section	.text.browser_free,"ax",%progbits
	.align	1
	.global	browser_free
	.syntax unified
	.thumb
	.thumb_func
	.type	browser_free, %function
browser_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #32]
	bl	furi_timer_free
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cbz	r3, .L259
	ldr	r0, [r4, #4]
	bl	file_browser_worker_free
.L259:
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	adds	r0, r0, #8
	bl	files_array_reset
	ldr	r0, [r5, #16]
	bl	free
	movs	r6, #0
	movs	r3, #1
	strd	r3, r6, [r5, #12]
.L260:
	ldr	r3, [r5, #32]
	ldr	r0, [r5, #40]
	cmp	r6, r3
	bcc	.L261
	movs	r6, #0
	str	r6, [r5, #32]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r5, #36]
	mov	r1, r6
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #20]
	bl	furi_string_free
	ldr	r0, [r4, #24]
	bl	furi_string_free
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
.L261:
	ldr	r0, [r0, r6, lsl #3]
	bl	furi_string_free
	adds	r6, r6, #1
	b	.L260
	.size	browser_free, .-browser_free
	.section	.rodata.ArchiveItemIcons,"a"
	.align	2
	.type	ArchiveItemIcons, %object
	.size	ArchiveItemIcons, 100
ArchiveItemIcons:
	.word	I_ibutt_10px
	.word	I_Nfc_10px
	.word	I_sub1_10px
	.word	I_125_10px
	.word	I_ir_10px
	.word	I_subplaylist_10px
	.word	I_subrem_10px
	.word	I_ir_scope_10px
	.word	I_badusb_10px
	.word	I_music_10px
	.word	I_mag_card_10px
	.word	I_xremote_10px
	.word	I_125_10px
	.word	I_u2f_10px
	.word	I_update_10px
	.word	I_Apps_10px
	.word	I_js_script_10px
	.word	I_search_10px
	.word	I_floppydisk_10px
	.word	I_dir_10px
	.word	I_settings_10px
	.word	I_protopirate_10px
	.word	I_unknown_10px
	.word	I_unknown_10px
	.word	I_loading_10px
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"Favorites\000"
.LC22:
	.ascii	"Sub-GHz\000"
.LC23:
	.ascii	"RFID LF\000"
.LC24:
	.ascii	"NFC\000"
.LC25:
	.ascii	"Infrared\000"
.LC26:
	.ascii	"iButton\000"
.LC27:
	.ascii	"Bad KB\000"
.LC28:
	.ascii	"U2F\000"
.LC29:
	.ascii	"Apps\000"
.LC30:
	.ascii	"Search\000"
.LC31:
	.ascii	"Disk Image\000"
.LC32:
	.ascii	"Internal\000"
.LC33:
	.ascii	"Browser\000"
	.section	.rodata.ArchiveTabNames,"a"
	.align	2
	.type	ArchiveTabNames, %object
	.size	ArchiveTabNames, 52
ArchiveTabNames:
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
@ The same code is also used as:
	.global	subghz_view_receiver_set_callback
	.thumb_set	subghz_view_receiver_set_callback, archive_browser_set_callback
	.global	subghz_frequency_analyzer_get_view
	.thumb_set	subghz_frequency_analyzer_get_view, archive_browser_get_view
	.global	subghz_read_raw_get_view
	.thumb_set	subghz_read_raw_get_view, archive_browser_get_view
	.global	subghz_view_transmitter_get_view
	.thumb_set	subghz_view_transmitter_get_view, archive_browser_get_view
	.global	bubble_animation_get_view
	.thumb_set	bubble_animation_get_view, archive_browser_get_view
	.global	one_shot_view_get_view
	.thumb_set	one_shot_view_get_view, archive_browser_get_view
	.global	desktop_lock_menu_get_view
	.thumb_set	desktop_lock_menu_get_view, archive_browser_get_view
	.global	desktop_view_locked_get_view
	.thumb_set	desktop_view_locked_get_view, archive_browser_get_view
	.global	desktop_main_get_view
	.thumb_set	desktop_main_get_view, archive_browser_get_view
	.global	desktop_view_pin_input_get_view
	.thumb_set	desktop_view_pin_input_get_view, archive_browser_get_view
	.global	desktop_view_pin_timeout_get_view
	.thumb_set	desktop_view_pin_timeout_get_view, archive_browser_get_view
	.global	desktop_view_slideshow_get_view
	.thumb_set	desktop_view_slideshow_get_view, archive_browser_get_view
	.global	power_off_get_view
	.thumb_set	power_off_get_view, archive_browser_get_view
	.global	power_unplug_usb_get_view
	.thumb_set	power_unplug_usb_get_view, archive_browser_get_view
	.global	updater_main_get_view
	.thumb_set	updater_main_get_view, archive_browser_get_view
