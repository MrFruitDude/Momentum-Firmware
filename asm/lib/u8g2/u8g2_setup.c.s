@ Main firmware build of lib/u8g2/u8g2_setup.c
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
	.file	"u8g2_setup.c"
	.text
	.section	.text.u8g2_update_dimension_common,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_dimension_common, %function
u8g2_update_dimension_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r1, [r0, #56]	@ zero_extendqisi2
	ldr	r2, [r0]
	ldrb	r5, [r0, #57]	@ zero_extendqisi2
	lsls	r3, r1, #3
	strh	r3, [r0, #60]	@ movhi
	ldrb	r3, [r2, #16]	@ zero_extendqisi2
	lsls	r3, r3, #3
	strh	r3, [r0, #58]	@ movhi
	lsls	r3, r5, #3
	strh	r3, [r0, #62]	@ movhi
	ldrb	r4, [r2, #17]	@ zero_extendqisi2
	strh	r3, [r0, #64]	@ movhi
	adds	r6, r1, r5
	cmp	r6, r4
	itt	gt
	subgt	r4, r4, r5
	uxthgt	r1, r4
	add	r3, r3, r1, lsl #3
	strh	r3, [r0, #66]	@ movhi
	ldrh	r3, [r2, #20]
	strh	r3, [r0, #68]	@ movhi
	ldrh	r3, [r2, #22]
	strh	r3, [r0, #70]	@ movhi
	pop	{r4, r5, r6, pc}
	.size	u8g2_update_dimension_common, .-u8g2_update_dimension_common
	.section	.text.u8g2_update_dimension_r0,"ax",%progbits
	.align	1
	.global	u8g2_update_dimension_r0
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_dimension_r0, %function
u8g2_update_dimension_r0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	u8g2_update_dimension_common
	.size	u8g2_update_dimension_r0, .-u8g2_update_dimension_r0
	.section	.text.u8g2_update_dimension_r1,"ax",%progbits
	.align	1
	.global	u8g2_update_dimension_r1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_dimension_r1, %function
u8g2_update_dimension_r1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	u8g2_update_dimension_common
	ldr	r3, [r0]
	ldrh	r2, [r3, #20]
	ldrh	r3, [r3, #22]
	strh	r2, [r0, #70]	@ movhi
	strh	r3, [r0, #68]	@ movhi
	pop	{r4, pc}
	.size	u8g2_update_dimension_r1, .-u8g2_update_dimension_r1
	.section	.text.u8g2_update_dimension_r3,"ax",%progbits
	.align	1
	.global	u8g2_update_dimension_r3
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_dimension_r3, %function
u8g2_update_dimension_r3:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	u8g2_update_dimension_r1
	.size	u8g2_update_dimension_r3, .-u8g2_update_dimension_r3
	.section	.text.u8g2_draw_l90_r0,"ax",%progbits
	.align	1
	.global	u8g2_draw_l90_r0
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_l90_r0, %function
u8g2_draw_l90_r0:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	str	r4, [sp, #4]
	ldr	r4, [sp], #4
	b	u8g2_draw_hv_line_2dir
	.size	u8g2_draw_l90_r0, .-u8g2_draw_l90_r0
	.section	.text.u8g2_draw_l90_mirrorr_r0,"ax",%progbits
	.align	1
	.global	u8g2_draw_l90_mirrorr_r0
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_l90_mirrorr_r0, %function
u8g2_draw_l90_mirrorr_r0:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	ldrh	r4, [r0, #68]
	ldrb	r5, [sp, #8]	@ zero_extendqisi2
	str	r5, [sp, #8]
	subs	r1, r4, r1
	uxth	r1, r1
	lsls	r4, r5, #31
	ite	pl
	subpl	r1, r1, r3
	addmi	r1, r1, #-1
	pop	{r4, r5}
	uxth	r1, r1
	b	u8g2_draw_hv_line_2dir
	.size	u8g2_draw_l90_mirrorr_r0, .-u8g2_draw_l90_mirrorr_r0
	.section	.text.u8g2_draw_l90_r1,"ax",%progbits
	.align	1
	.global	u8g2_draw_l90_r1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_l90_r1, %function
u8g2_draw_l90_r1:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r6}
	ldrh	r4, [r0, #70]
	ldrb	r5, [sp, #12]	@ zero_extendqisi2
	subs	r4, r4, r2
	subs	r4, r4, #1
	mov	r6, r1
	uxth	r1, r4
	adds	r4, r5, #1
	uxtb	r4, r4
	cmp	r4, #2
	ittt	eq
	rsbeq	r2, r3, #1
	addeq	r1, r1, r2
	moveq	r4, #0
	str	r4, [sp, #12]
	mov	r2, r6
	it	eq
	uxtheq	r1, r1
	pop	{r4, r5, r6}
	b	u8g2_draw_hv_line_2dir
	.size	u8g2_draw_l90_r1, .-u8g2_draw_l90_r1
	.section	.text.u8g2_draw_l90_r2,"ax",%progbits
	.align	1
	.global	u8g2_draw_l90_r2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_l90_r2, %function
u8g2_draw_l90_r2:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	ldrh	r4, [r0, #70]
	ldrb	r5, [sp, #8]	@ zero_extendqisi2
	subs	r2, r4, r2
	ldrh	r4, [r0, #68]
	subs	r1, r4, r1
	uxth	r2, r2
	uxth	r1, r1
	cbnz	r5, .L14
	subs	r2, r2, #1
	subs	r1, r1, r3
	uxth	r2, r2
	uxth	r1, r1
.L15:
	str	r5, [sp, #8]
	pop	{r4, r5}
	b	u8g2_draw_hv_line_2dir
.L14:
	cmp	r5, #1
	itttt	eq
	addeq	r1, r1, #-1
	subeq	r2, r2, r3
	uxtheq	r1, r1
	uxtheq	r2, r2
	b	.L15
	.size	u8g2_draw_l90_r2, .-u8g2_draw_l90_r2
	.section	.text.u8g2_draw_l90_r3,"ax",%progbits
	.align	1
	.global	u8g2_draw_l90_r3
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_l90_r3, %function
u8g2_draw_l90_r3:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	ldrh	r4, [r0, #68]
	mov	r5, r1
	mov	r1, r2
	ldrb	r2, [sp, #8]	@ zero_extendqisi2
	subs	r4, r4, r5
	uxth	r4, r4
	cbnz	r2, .L17
	subs	r4, r4, r3
	uxth	r2, r4
	movs	r4, #1
.L18:
	str	r4, [sp, #8]
	pop	{r4, r5}
	b	u8g2_draw_hv_line_2dir
.L17:
	subs	r4, r4, #1
	uxth	r2, r4
	movs	r4, #0
	b	.L18
	.size	u8g2_draw_l90_r3, .-u8g2_draw_l90_r3
	.section	.text.u8g2_apply_clip_window,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_apply_clip_window, %function
u8g2_apply_clip_window:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrh	r3, [r0, #86]
	str	r3, [sp]
	ldrh	r3, [r0, #82]
	ldrh	r2, [r0, #84]
	ldrh	r1, [r0, #80]
	mov	r4, r0
	bl	u8g2_IsIntersection
	cbnz	r0, .L20
	strb	r0, [r4, #140]
.L19:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L20:
	movs	r3, #1
	ldrh	r2, [r4, #72]
	strb	r3, [r4, #140]
	ldrh	r3, [r4, #80]
	cmp	r2, r3
	it	cc
	strhcc	r3, [r4, #72]	@ movhi
	ldrh	r2, [r4, #74]
	ldrh	r3, [r4, #82]
	cmp	r2, r3
	it	hi
	strhhi	r3, [r4, #74]	@ movhi
	ldrh	r2, [r4, #76]
	ldrh	r3, [r4, #84]
	cmp	r2, r3
	it	cc
	strhcc	r3, [r4, #76]	@ movhi
	ldrh	r2, [r4, #78]
	ldrh	r3, [r4, #86]
	cmp	r2, r3
	it	hi
	strhhi	r3, [r4, #78]	@ movhi
	b	.L19
	.size	u8g2_apply_clip_window, .-u8g2_apply_clip_window
	.section	.text.u8g2_update_page_win_r0,"ax",%progbits
	.align	1
	.global	u8g2_update_page_win_r0
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_page_win_r0, %function
u8g2_update_page_win_r0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	strh	r2, [r0, #72]	@ movhi
	ldrh	r2, [r0, #68]
	strh	r2, [r0, #74]	@ movhi
	ldr	r2, [r0, #64]
	str	r2, [r0, #76]
	b	u8g2_apply_clip_window
	.size	u8g2_update_page_win_r0, .-u8g2_update_page_win_r0
	.section	.text.u8g2_update_page_win_r1,"ax",%progbits
	.align	1
	.global	u8g2_update_page_win_r1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_page_win_r1, %function
u8g2_update_page_win_r1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0, #64]
	str	r2, [r0, #72]
	movs	r2, #0
	strh	r2, [r0, #76]	@ movhi
	ldrh	r2, [r0, #70]
	strh	r2, [r0, #78]	@ movhi
	b	u8g2_apply_clip_window
	.size	u8g2_update_page_win_r1, .-u8g2_update_page_win_r1
	.section	.text.u8g2_update_page_win_r2,"ax",%progbits
	.align	1
	.global	u8g2_update_page_win_r2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_page_win_r2, %function
u8g2_update_page_win_r2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	ldrh	r2, [r0, #68]
	strh	r3, [r0, #76]	@ movhi
	strh	r3, [r0, #72]	@ movhi
	strh	r2, [r0, #74]	@ movhi
	ldrh	r3, [r0, #70]
	ldrh	r2, [r0, #66]
	cmp	r3, r2
	itt	cs
	subcs	r2, r3, r2
	strhcs	r2, [r0, #76]	@ movhi
	ldrh	r2, [r0, #64]
	subs	r3, r3, r2
	strh	r3, [r0, #78]	@ movhi
	b	u8g2_apply_clip_window
	.size	u8g2_update_page_win_r2, .-u8g2_update_page_win_r2
	.section	.text.u8g2_update_page_win_r3,"ax",%progbits
	.align	1
	.global	u8g2_update_page_win_r3
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_page_win_r3, %function
u8g2_update_page_win_r3:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	ldrh	r2, [r0, #66]
	strh	r3, [r0, #72]	@ movhi
	ldrh	r3, [r0, #68]
	cmp	r3, r2
	itt	cs
	subcs	r2, r3, r2
	strhcs	r2, [r0, #72]	@ movhi
	ldrh	r2, [r0, #64]
	subs	r3, r3, r2
	strh	r3, [r0, #74]	@ movhi
	movs	r3, #0
	strh	r3, [r0, #76]	@ movhi
	ldrh	r3, [r0, #70]
	strh	r3, [r0, #78]	@ movhi
	b	u8g2_apply_clip_window
	.size	u8g2_update_page_win_r3, .-u8g2_update_page_win_r3
	.section	.text.u8g2_update_dimension_r2,"ax",%progbits
	.align	1
	.global	u8g2_update_dimension_r2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_update_dimension_r2, %function
u8g2_update_dimension_r2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	u8g2_update_dimension_common
	.size	u8g2_update_dimension_r2, .-u8g2_update_dimension_r2
	.section	.text.u8g2_SetMaxClipWindow,"ax",%progbits
	.align	1
	.global	u8g2_SetMaxClipWindow
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetMaxClipWindow, %function
u8g2_SetMaxClipWindow:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L33
	ldr	r3, [r0, #48]
	strd	r2, r2, [r0, #80]
	ldr	r3, [r3, #4]
	bx	r3	@ indirect register sibling call
.L34:
	.align	2
.L33:
	.word	-65536
	.size	u8g2_SetMaxClipWindow, .-u8g2_SetMaxClipWindow
	.section	.text.u8g2_SetClipWindow,"ax",%progbits
	.align	1
	.global	u8g2_SetClipWindow
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetClipWindow, %function
u8g2_SetClipWindow:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	strh	r3, [r0, #82]	@ movhi
	ldr	r3, [r0, #48]
	ldrh	r5, [sp, #8]
	strh	r5, [r0, #86]	@ movhi
	ldr	r3, [r3, #4]
	strh	r1, [r0, #80]	@ movhi
	pop	{r4, r5}
	strh	r2, [r0, #84]	@ movhi
	bx	r3	@ indirect register sibling call
	.size	u8g2_SetClipWindow, .-u8g2_SetClipWindow
	.section	.text.u8g2_SetupBuffer,"ax",%progbits
	.align	1
	.global	u8g2_SetupBuffer
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetupBuffer, %function
u8g2_SetupBuffer:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, [sp, #16]
	str	r3, [r0, #44]
	movs	r5, #0
	movw	r3, #257
	strb	r2, [r0, #56]
	strb	r5, [r0, #57]
	strb	r5, [r0, #109]
	strb	r5, [r0, #145]
	strh	r3, [r0, #146]	@ movhi
	mov	r4, r0
	str	r1, [r0, #52]
	ldr	r3, [r6]
	str	r5, [r0, #88]
	str	r6, [r0, #48]
	blx	r3
	mov	r0, r4
	bl	u8g2_SetMaxClipWindow
	mov	r0, r4
	bl	u8g2_SetFontPosBaseline
	strb	r5, [r4, #112]
	pop	{r4, r5, r6, pc}
	.size	u8g2_SetupBuffer, .-u8g2_SetupBuffer
	.section	.text.u8g2_SetDisplayRotation,"ax",%progbits
	.align	1
	.global	u8g2_SetDisplayRotation
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetDisplayRotation, %function
u8g2_SetDisplayRotation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r1]
	str	r1, [r0, #48]
	blx	r3
	ldr	r3, [r4, #48]
	mov	r0, r4
	ldr	r3, [r3, #4]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
	.size	u8g2_SetDisplayRotation, .-u8g2_SetDisplayRotation
	.section	.text.u8g2_SendF,"ax",%progbits
	.align	1
	.global	u8g2_SendF
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SendF, %function
u8g2_SendF:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, lr}
	add	r2, sp, #12
	ldr	r1, [r2], #4
	str	r2, [sp, #4]
	bl	u8x8_cad_vsendf
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
	.size	u8g2_SendF, .-u8g2_SendF
	.section	.text.u8g2_Setup_null,"ax",%progbits
	.align	1
	.global	u8g2_Setup_null
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_Setup_null, %function
u8g2_Setup_null:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	str	r3, [sp]
	ldr	r1, .L40
	mov	r3, r2
	ldr	r2, .L40+4
	bl	u8x8_Setup
	ldr	r3, .L40+8
	ldr	r1, .L40+12
	str	r5, [sp]
	movs	r2, #1
	mov	r0, r4
	bl	u8g2_SetupBuffer
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L41:
	.align	2
.L40:
	.word	u8x8_d_null_cb
	.word	u8x8_cad_empty
	.word	u8g2_ll_hvline_vertical_top_lsb
	.word	buf.0
	.size	u8g2_Setup_null, .-u8g2_Setup_null
	.section	.bss.buf.0,"aw",%nobits
	.type	buf.0, %object
	.size	buf.0, 8
buf.0:
	.space	8
	.global	u8g2_cb_mirror
	.section	.rodata.u8g2_cb_mirror,"a"
	.align	2
	.type	u8g2_cb_mirror, %object
	.size	u8g2_cb_mirror, 12
u8g2_cb_mirror:
	.word	u8g2_update_dimension_r0
	.word	u8g2_update_page_win_r0
	.word	u8g2_draw_l90_mirrorr_r0
	.global	u8g2_cb_r3
	.section	.rodata.u8g2_cb_r3,"a"
	.align	2
	.type	u8g2_cb_r3, %object
	.size	u8g2_cb_r3, 12
u8g2_cb_r3:
	.word	u8g2_update_dimension_r3
	.word	u8g2_update_page_win_r3
	.word	u8g2_draw_l90_r3
	.global	u8g2_cb_r2
	.section	.rodata.u8g2_cb_r2,"a"
	.align	2
	.type	u8g2_cb_r2, %object
	.size	u8g2_cb_r2, 12
u8g2_cb_r2:
	.word	u8g2_update_dimension_r2
	.word	u8g2_update_page_win_r2
	.word	u8g2_draw_l90_r2
	.global	u8g2_cb_r1
	.section	.rodata.u8g2_cb_r1,"a"
	.align	2
	.type	u8g2_cb_r1, %object
	.size	u8g2_cb_r1, 12
u8g2_cb_r1:
	.word	u8g2_update_dimension_r1
	.word	u8g2_update_page_win_r1
	.word	u8g2_draw_l90_r1
	.global	u8g2_cb_r0
	.section	.rodata.u8g2_cb_r0,"a"
	.align	2
	.type	u8g2_cb_r0, %object
	.size	u8g2_cb_r0, 12
u8g2_cb_r0:
	.word	u8g2_update_dimension_r0
	.word	u8g2_update_page_win_r0
	.word	u8g2_draw_l90_r0
