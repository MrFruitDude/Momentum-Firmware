@ Main firmware build of applications/services/gui/canvas.c
@ hand-written: canvas_draw_u8g2_bitmap_int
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
	.file	"canvas.c"
	.text
@ static void canvas_draw_u8g2_bitmap_int(u8g2_t*, uint16_t x, uint16_t y, uint16_t w, uint16_t h,
@                                         bool mirror, bool rotation, const uint8_t* bitmap)
@
@ Not turned: 8x8 pixels at a time, straight into the frame buffer. Hidden lines and columns
@ are left out before that.
@ Fully visible on a display turned by 90 degrees: a line is a column there, 8 pixels at a time.
@ Everything else: pixel by pixel with u8g2_DrawPixel.
@ The frame buffer always has 128 bytes for 8 lines, see u8g2_DrawPixel.
	.section	.text.canvas_draw_u8g2_bitmap_int,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_u8g2_bitmap_int, %function

	@ Frame: 0-7 rows of a block, 8 x or place of the band, 12 y, 16 w, 20 rows of this band, 24 line step x, 28 line step y,
	@ 32 bits to skip in the first block of a line
	@ then the saved registers, then the arguments of the caller
	.set	.Lbm_x, 8
	.set	.Lbm_y, 12
	.set	.Lbm_w, 16
	.set	.Lbm_n, 20
	.set	.Lbm_dx, 24
	.set	.Lbm_dy, 28
	.set	.Lbm_skip, 32
	.set	.Lbm_h, 36 + 36
	.set	.Lbm_mirror, 36 + 40
	.set	.Lbm_rotation, 36 + 44
	.set	.Lbm_bitmap, 36 + 48

canvas_draw_u8g2_bitmap_int:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	ldrh	r8, [sp, #.Lbm_h]
	ldrb	r6, [sp, #.Lbm_mirror]
	ldrb	r7, [sp, #.Lbm_rotation]
	ldr	r9, [sp, #.Lbm_bitmap]
	cmp	r8, #0
	it	ne
	cmpne	r3, #0
	beq	.Lbm_done
	add	fp, r3, #7
	lsr	fp, fp, #3		@ fp = bytes per bitmap line
	mov	r4, r0
	ldrb	r5, [r4, #146]		@ draw_color
	orrs	r0, r6, r7
	bne	.Lbm_pixels

	cmp	r5, #1
	bhi	.Lbm_pixels
	ldr	r0, [r4, #48]		@ cb
	ldr	ip, =u8g2_cb_r0
	cmp	r0, ip
	bne	.Lbm_turned

	@ Clip. Below 0x8000 a place above 0x7fff can only mean left of or above 0
	ldrh	r0, [r4, #74]		@ user_x1
	ldrh	ip, [r4, #78]		@ user_y1
	orr	lr, r0, ip
	orr	lr, lr, r3
	orr	lr, lr, r8
	lsrs	lr, lr, #15
	bne	.Lbm_pixels
	sxth	r1, r1
	sxth	r2, r2
	subs	r0, r0, r1		@ columns up to the end of the window
	cmp	r3, r0
	it	gt
	movgt	r3, r0
	sub	ip, ip, r2		@ lines up to the end of the window
	cmp	r8, ip
	it	gt
	movgt	r8, ip
	ldrh	r0, [r4, #76]		@ user_y0
	subs	r0, r0, r2
	ittt	gt			@ hidden lines above the window
	subgt	r8, r8, r0
	addgt	r2, r2, r0
	mlagt	r9, r0, fp, r9
	cmp	r8, #0
	ble	.Lbm_done
	ldrh	r0, [r4, #72]		@ user_x0
	subs	r0, r0, r1
	it	le
	movle	r0, #0			@ r0 = hidden columns left of the window
	add	r1, r1, r0
	subs	r3, r3, r0
	ble	.Lbm_done
	add	r9, r9, r0, lsr #3
	ands	r0, r0, #7
	itt	ne
	lslne	r0, r0, #3
	orrne	r3, r3, #0x80000000	@ mark for the first block of a line
	str	r0, [sp, #.Lbm_skip]

	@ Blocks. r4 bitmap column, r5 frame buffer, r6 mask of the rows (0 if transparent),
	@ r7 all ones to draw inverted, r9 0xCCCC, r10 columns left (negative: first block
	@ with hidden columns), fp bytes per line,
	@ r8 rows left, lr first bit of the band
	ldr	r6, [r4, #52]		@ tile_buf_ptr
	bic	r0, r2, #7
	add	r1, r1, r6
	add	r1, r1, r0, lsl #4
	str	r1, [sp, #.Lbm_x]	@ place of the band
	str	r3, [sp, #.Lbm_w]
	ldrb	r6, [r4, #145]		@ bitmap_transparency
	str	r6, [sp, #.Lbm_dx]
	and	lr, r2, #7
	subs	r7, r5, #1		@ color 0: -1, color 1: 0
	mov	r4, r9
	movw	r9, #0xcccc

.Lbm_band:
	rsb	r0, lr, #8
	cmp	r0, r8
	it	hi
	movhi	r0, r8			@ r0 = rows in this band
	str	r0, [sp, #.Lbm_n]
	movs	r6, #1
	lsls	r6, r6, r0
	subs	r6, r6, #1
	lsl	r6, r6, lr
	orr	r6, r6, r6, lsl #8
	orr	r6, r6, r6, lsl #16
	ldr	r1, [sp, #.Lbm_dx]
	cmp	r1, #0
	it	ne
	movne	r6, #0
	ldr	r5, [sp, #.Lbm_x]
	ldr	r10, [sp, #.Lbm_w]
	str	r4, [sp, #.Lbm_dy]	@ .Lbm_dy = first line of the band

.Lbm_block:
	movs	r2, #0
	mov	r0, r4
	strd	r2, r2, [sp]
	add	r3, r8, lr
	cmp	r3, #8
	blo	.Lbm_short
	adr	r3, .Lbm_rows
	add	r3, r3, lr, lsl #3	@ 8 bytes of code per row
	orr	r3, r3, #1
	bx	r3
	.align	2
.Lbm_rows:
	.irp	row, 0, 1, 2, 3, 4, 5, 6, 7
	ldrb	r1, [r0]
	strb.w	r1, [sp, #\row]
	add	r0, r0, fp
	.endr
.Lbm_loaded:
	ldrd	r0, r1, [sp]
	orrs	r2, r0, r1
	orrs	r2, r2, r6
	beq	.Lbm_empty		@ transparent and nothing to draw

	@ turn rows into columns
	eor	r2, r0, r0, lsr #7
	and	r2, r2, #0x00aa00aa
	eors	r0, r0, r2
	eor	r0, r0, r2, lsl #7
	eor	r2, r1, r1, lsr #7
	and	r2, r2, #0x00aa00aa
	eors	r1, r1, r2
	eor	r1, r1, r2, lsl #7
	eor	r2, r0, r0, lsr #14
	and	r2, r2, r9
	eors	r0, r0, r2
	eor	r0, r0, r2, lsl #14
	eor	r2, r1, r1, lsr #14
	and	r2, r2, r9
	eors	r1, r1, r2
	eor	r1, r1, r2, lsl #14
	eor	r2, r1, r0, lsr #4
	and	r2, r2, #0x0f0f0f0f
	eor	r0, r0, r2, lsl #4	@ r0 = columns 0-3
	eors	r1, r1, r2		@ r1 = columns 4-7

	cmp	r10, #8
	blt	.Lbm_tail
	ldr	r2, [r5]
	eor	r3, r0, r7
	orrs	r0, r0, r6
	eors	r3, r3, r2
	ands	r3, r3, r0
	eors	r2, r2, r3
	str	r2, [r5], #4
	ldr	r2, [r5]
	eor	r3, r1, r7
	orrs	r1, r1, r6
	eors	r3, r3, r2
	ands	r3, r3, r1
	eors	r2, r2, r3
	str	r2, [r5], #4
.Lbm_next:
	adds	r4, r4, #1
	subs	r10, r10, #8
	bhi	.Lbm_block
.Lbm_band_end:
	ldr	r0, [sp, #.Lbm_x]
	ldr	r1, [sp, #.Lbm_n]
	ldr	r4, [sp, #.Lbm_dy]
	adds	r0, r0, #128
	mla	r4, r1, fp, r4
	str	r0, [sp, #.Lbm_x]
	mov	lr, #0
	subs	r8, r8, r1
	bne	.Lbm_band
.Lbm_done:
	add	sp, sp, #36
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}

.Lbm_empty:
	cmp	r10, #0
	bmi	.Lbm_first
	adds	r5, r5, #8
	b	.Lbm_next

.Lbm_short:				@ the bitmap ends inside of this band
	add	r2, sp, lr
	add	ip, r2, r8
1:	ldrb	r1, [r0]
	add	r0, r0, fp
	strb	r1, [r2], #1
	cmp	r2, ip
	bne	1b
	b	.Lbm_loaded

.Lbm_first:				@ first block, some of its columns are hidden
	bic	r10, r10, #0x80000000
	ldr	r3, [sp, #.Lbm_skip]
	@ r1:r0 >> r3. A shift by 32 to 255 gives 0, also when the count below is negative
	lsrs	r0, r0, r3
	rsb	ip, r3, #32
	lsl	ip, r1, ip
	orr	r0, r0, ip
	sub	ip, r3, #32
	lsr	ip, r1, ip
	orr	r0, r0, ip
	lsrs	r1, r1, r3
	rsb	r3, r3, #64
	lsrs	r3, r3, #3		@ columns in this block
	subs	r2, r10, r3
	itt	ls
	movls	r3, r10
	movls	r2, #0
	mov	r10, r3
	b	1f
.Lbm_tail:				@ last 1 to 7 columns
	cmp	r10, #0
	bmi	.Lbm_first
	movs	r2, #0
1:	str	r2, [sp]		@ columns after these
2:	ldrb	r2, [r5]
	eor	r3, r0, r7
	orr	ip, r0, r6
	eors	r3, r3, r2
	and	r3, r3, ip
	eors	r2, r2, r3
	strb	r2, [r5], #1
	lsrs	r0, r0, #8
	orr	r0, r0, r1, lsl #24
	lsrs	r1, r1, #8
	subs	r10, r10, #1
	bne	2b
	ldr	r10, [sp]
	adds	r4, r4, #1
	cmp	r10, #0
	bne	.Lbm_block
	b	.Lbm_band_end

	@ Turned. r2 first pixel in the column, r4 pixels left in the line, r5 all ones to draw
	@ inverted, r6 column in the frame buffer, r7 transparent, r8 lines left, r9 bitmap,
	@ r10 step to the next column (cb_r1: -1, cb_r3: 1)
.Lbm_turned:
	ldrh	r0, [r4, #72]		@ user_x0
	ldrh	ip, [r4, #74]		@ user_x1
	cmp	r1, r0
	blo	.Lbm_pixels
	add	r0, r1, r3
	cmp	r0, ip
	bhi	.Lbm_pixels
	ldrh	r0, [r4, #76]		@ user_y0
	ldrh	ip, [r4, #78]		@ user_y1
	cmp	r2, r0
	blo	.Lbm_pixels
	add	r0, r2, r8
	cmp	r0, ip
	bhi	.Lbm_pixels
	ldr	r0, [r4, #48]		@ cb
	ldr	ip, =u8g2_cb_r3
	cmp	r0, ip
	beq	1f
	ldr	ip, =u8g2_cb_r1
	cmp	r0, ip
	bne	.Lbm_pixels
	ldrh	r0, [r4, #70]		@ height
	subs	r2, r0, r2
	subs	r2, r2, #1
	mov	r10, #-1
	b	2f
1:	ldrh	r0, [r4, #68]		@ width
	subs	r1, r0, r1
	mov	r10, #1
2:	ldr	r6, [r4, #52]		@ tile_buf_ptr
	ldrb	r7, [r4, #145]		@ bitmap_transparency
	add	r6, r6, r2
	subs	r5, r5, #1		@ color 0: -1, color 1: 0
	str	r1, [sp, #.Lbm_x]
	str	r3, [sp, #.Lbm_w]
3:	ldr	r2, [sp, #.Lbm_x]
	ldr	r4, [sp, #.Lbm_w]
4:	ldrb	r0, [r9], #1
	rsbs	lr, r4, #8		@ lr = unused bits of this byte
	it	mi
	movmi	lr, #0
	cmp	r10, #0
	ittt	pl
	rbitpl	r0, r0			@ cb_r3: the first pixel is the lowest one
	lsrpl	r0, r0, #24
	lsrpl	r0, r0, lr
	itt	pl
	addpl	r2, r2, lr
	subpl	r2, r2, #8
	mov	ip, #255
	lsr	ip, ip, lr
	and	r0, r0, ip
	cmp	r7, #0
	it	ne
	movne	ip, r0			@ ip = pixels to change
	cmp	ip, #0
	beq	5f
	eors	r0, r0, r5
	and	lr, r2, #7
	lsl	r0, r0, lr
	lsl	ip, ip, lr
	lsrs	r1, r2, #3
	add	lr, r6, r1, lsl #7
	ldrb	r1, [lr]
	eor	r3, r1, r0
	and	r3, r3, ip
	eors	r1, r1, r3
	strb	r1, [lr]
	lsrs	ip, ip, #8
	beq	5f
	ldrb	r1, [lr, #128]
	eor	r3, r1, r0, lsr #8
	and	r3, r3, ip
	eors	r1, r1, r3
	strb	r1, [lr, #128]
5:	cmp	r10, #0
	it	mi
	addmi	r2, r2, #8
	subs	r4, r4, #8
	bhi	4b
	add	r6, r6, r10
	subs	r8, r8, #1
	bne	3b
	b	.Lbm_done

	@ Pixels. r4 u8g2, r5 color, r6 x, r7 y, r8 bitmap byte, r9 bits left with a 1 above them,
	@ r10 pixels left in the line, fp 1 if a line of the bitmap goes down
.Lbm_pixels:
	cmp	r7, #0
	itttt	eq			@ not rotated: next line is below, or above if mirrored
	moveq	r0, #0
	moveq	ip, #1
	cmpeq	r6, #0
	beq	1f
	cmp	r7, #0
	ittt	eq
	moveq	ip, #-1
	addeq	r2, r2, r8
	subeq	r2, r2, #1
	beq	1f
	mov	ip, #0			@ rotated: next line is left, or right if mirrored
	cmp	r6, #0
	itte	eq
	addeq	r1, r1, r3
	addeq	r1, r1, #1
	movne	r0, #1
	it	eq
	moveq	r0, #-1
1:	strd	r1, r2, [sp, #.Lbm_x]
	str	r3, [sp, #.Lbm_w]
	strd	r0, ip, [sp, #.Lbm_dx]
	str	fp, [sp]
	str	r8, [sp, #.Lbm_n]
	str	r9, [sp, #4]
	mov	fp, r7

2:	ldrd	r6, r7, [sp, #.Lbm_x]
	ldr	r10, [sp, #.Lbm_w]
	ldr	r8, [sp, #4]
3:	ldrb	r9, [r8], #1
	orr	r9, r9, #0x100
4:	lsrs	r9, r9, #1
	bcc	7f
	strb	r5, [r4, #146]
5:	mov	r0, r4
	uxth	r1, r6
	uxth	r2, r7
	bl	u8g2_DrawPixel
6:	cmp	fp, #0
	ite	eq
	addeq	r6, r6, #1
	addne	r7, r7, #1
	subs	r10, r10, #1
	beq	8f
	cmp	r9, #1
	bne	4b
	b	3b
7:	ldrb	r0, [r4, #145]		@ bitmap_transparency
	cmp	r0, #0
	bne	6b
	clz	r0, r5
	lsrs	r0, r0, #5		@ the other color
	strb	r0, [r4, #146]
	b	5b
8:	ldrd	r0, r1, [sp]
	ldrd	r2, r3, [sp, #.Lbm_dx]
	add	r1, r1, r0
	add	r6, sp, #.Lbm_x
	str	r1, [sp, #4]
	ldrd	r0, r1, [r6]
	add	r0, r0, r2
	add	r1, r1, r3
	strd	r0, r1, [r6]
	ldr	r0, [sp, #.Lbm_n]
	strb	r5, [r4, #146]
	subs	r0, r0, #1
	str	r0, [sp, #.Lbm_n]
	bne	2b
	b	.Lbm_done
	.ltorg
	.size	canvas_draw_u8g2_bitmap_int, .-canvas_draw_u8g2_bitmap_int
	.section	.text.CanvasCallbackPairArray_count,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	CanvasCallbackPairArray_count, %function
CanvasCallbackPairArray_count:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r7, sp
	stm	r7, {r1, r2}
	movs	r4, #0
	ldr	r8, [r0]
	mov	r5, r0
	mov	r6, r4
.L68:
	cmp	r4, r8
	bne	.L70
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L70:
	ldr	r0, [r5, #8]
	movs	r2, #8
	mov	r1, r7
	add	r0, r0, r4, lsl #3
	bl	memcmp
	cbnz	r0, .L69
	adds	r6, r6, #1
.L69:
	adds	r4, r4, #1
	b	.L68
	.size	CanvasCallbackPairArray_count, .-CanvasCallbackPairArray_count
	.section	.text.canvas_lock.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_lock.part.0, %function
canvas_lock.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima612:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	canvas_lock.part.0, .-canvas_lock.part.0
	.thumb_set canvas_draw_xbm_ex.part.0,canvas_lock.part.0
	.thumb_set canvas_draw_line.part.0,canvas_lock.part.0
	.thumb_set canvas_draw_dot.part.0,canvas_lock.part.0
	.thumb_set canvas_set_font_direction.part.0,canvas_lock.part.0
	.thumb_set canvas_set_color.part.0,canvas_lock.part.0
	.thumb_set canvas_clear.part.0,canvas_lock.part.0
	.thumb_set canvas_get_buffer_size.part.0,canvas_lock.part.0
	.thumb_set canvas_get_buffer.part.0,canvas_lock.part.0
	.thumb_set canvas_unlock.part.0,canvas_lock.part.0
	.section	.text.canvas_unlock.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_unlock.isra.0, %function
canvas_unlock.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_mutex_release
	cbz	r0, .L72
	bl	canvas_unlock.part.0
.L72:
	pop	{r3, pc}
	.size	canvas_unlock.isra.0, .-canvas_unlock.isra.0
	.section	.text.canvas_lock.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_lock.isra.0, %function
canvas_lock.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L74
	bl	canvas_lock.part.0
.L74:
	pop	{r3, pc}
	.size	canvas_lock.isra.0, .-canvas_lock.isra.0
	.section	.text.canvas_free,"ax",%progbits
	.align	1
	.global	canvas_free
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_free, %function
canvas_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L77
	mov	ip, #2
	.syntax unified
	sukima663:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
	movs	r5, #0
	ldr	r0, [r0, #168]
	bl	compress_icon_free
	ldr	r0, [r4, #180]
	str	r5, [r4, #172]
	bl	free
	movs	r3, #1
	ldr	r0, [r4, #184]
	strd	r3, r5, [r4, #176]
	bl	furi_mutex_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	canvas_free, .-canvas_free
	.section	.text.canvas_get_buffer,"ax",%progbits
	.align	1
	.global	canvas_get_buffer
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_get_buffer, %function
canvas_get_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L79
	bl	canvas_get_buffer.part.0
.L79:
	ldr	r0, [r0, #52]
	pop	{r3, pc}
	.size	canvas_get_buffer, .-canvas_get_buffer
	.section	.text.canvas_get_buffer_size,"ax",%progbits
	.align	1
	.global	canvas_get_buffer_size
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_get_buffer_size, %function
canvas_get_buffer_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L81
	bl	canvas_get_buffer_size.part.0
.L81:
	ldr	r3, [r0]
	ldrb	r2, [r0, #56]	@ zero_extendqisi2
	ldrb	r3, [r3, #16]	@ zero_extendqisi2
	smulbb	r0, r3, r2
	lsls	r0, r0, #3
	pop	{r3, pc}
	.size	canvas_get_buffer_size, .-canvas_get_buffer_size
	.section	.text.canvas_commit,"ax",%progbits
	.align	1
	.global	canvas_commit
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_commit, %function
canvas_commit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	cbnz	r0, .L83
	mov	ip, #2
	.syntax unified
	sukima736:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L83:
	bl	u8g2_send_frame_flipper
	ldr	r0, [r4, #184]
	bl	canvas_lock.isra.0
	movs	r5, #0
.L85:
	ldr	r3, [r4, #172]
	cmp	r5, r3
	bcs	.L84
	ldr	r3, [r4, #180]
	mov	r0, r4
	ldr	r7, [r3, r5, lsl #3]
	add	r8, r3, r5, lsl #3
	bl	canvas_get_buffer
	mov	r6, r0
	mov	r0, r4
	bl	canvas_get_buffer_size
	ldr	r3, [r8, #4]
	ldrb	r2, [r4, #148]	@ zero_extendqisi2
	mov	r1, r0
	mov	r0, r6
	blx	r7
	adds	r5, r5, #1
	b	.L85
.L84:
	ldr	r0, [r4, #184]
	pop	{r4, r5, r6, r7, r8, lr}
	b	canvas_unlock.isra.0
	.size	canvas_commit, .-canvas_commit
	.section	.text.canvas_frame_set,"ax",%progbits
	.align	1
	.global	canvas_frame_set
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_frame_set, %function
canvas_frame_set:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L87
	mov	ip, #2
	.syntax unified
	sukima787:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	str	r3, [r0, #160]
	ldr	r3, [sp, #8]
	str	r3, [r0, #164]
	strd	r1, r2, [r0, #152]
	pop	{r3, pc}
	.size	canvas_frame_set, .-canvas_frame_set
	.section	.text.canvas_width,"ax",%progbits
	.align	1
	.global	canvas_width
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_width, %function
canvas_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L89
	mov	ip, #2
	.syntax unified
	sukima809:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L89:
	ldr	r0, [r0, #160]
	pop	{r3, pc}
	.size	canvas_width, .-canvas_width
	.section	.text.canvas_height,"ax",%progbits
	.align	1
	.global	canvas_height
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_height, %function
canvas_height:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L91
	mov	ip, #2
	.syntax unified
	sukima830:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	ldr	r0, [r0, #164]
	pop	{r3, pc}
	.size	canvas_height, .-canvas_height
	.section	.text.canvas_current_font_height,"ax",%progbits
	.align	1
	.global	canvas_current_font_height
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_current_font_height, %function
canvas_current_font_height:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L93
	mov	ip, #2
	.syntax unified
	sukima852:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L93:
	ldr	r2, [r3, #88]
	ldr	r3, .L95
	ldrsb	r0, [r0, #126]
	cmp	r2, r3
	it	eq
	addeq	r0, r0, #1
	pop	{r3, pc}
.L96:
	.align	2
.L95:
	.word	u8g2_font_haxrcorp4089_tr_columns
	.size	canvas_current_font_height, .-canvas_current_font_height
	.section	.text.canvas_current_font_width,"ax",%progbits
	.align	1
	.global	canvas_current_font_width
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_current_font_width, %function
canvas_current_font_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L98
	mov	ip, #2
	.syntax unified
	sukima882:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L98:
	ldrsb	r0, [r0, #125]
	pop	{r3, pc}
	.size	canvas_current_font_width, .-canvas_current_font_width
	.section	.text.canvas_get_font_params,"ax",%progbits
	.align	1
	.global	canvas_get_font_params
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_get_font_params, %function
canvas_get_font_params:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L100
.L107:
	mov	ip, #2
	.syntax unified
	sukima905:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	cmp	r1, #4
	bhi	.L107
	ldr	r3, .L108
	ldr	r3, [r3]
	cbz	r3, .L102
	adds	r2, r1, #6
	ldr	r0, [r3, r2, lsl #2]
	cbnz	r0, .L99
.L102:
	ldr	r0, .L108+4
	add	r0, r0, r1, lsl #2
.L99:
	pop	{r3, pc}
.L109:
	.align	2
.L108:
	.word	asset_packs
	.word	canvas_font_params
	.size	canvas_get_font_params, .-canvas_get_font_params
	.section	.text.canvas_clear,"ax",%progbits
	.align	1
	.global	canvas_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_clear, %function
canvas_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L111
	bl	canvas_clear.part.0
.L111:
	ldr	r3, .L113
	ldrb	r3, [r3, #69]	@ zero_extendqisi2
	cbz	r3, .L112
	pop	{r3, lr}
	b	u8g2_FillBuffer
.L112:
	pop	{r3, lr}
	b	u8g2_ClearBuffer
.L114:
	.align	2
.L113:
	.word	momentum_settings
	.size	canvas_clear, .-canvas_clear
	.section	.text.canvas_init,"ax",%progbits
	.align	1
	.global	canvas_init
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_init, %function
canvas_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #188
	bl	malloc
	mov	r4, r0
	mov	r0, #1024
	bl	compress_icon_alloc
	str	r0, [r4, #168]
	movs	r0, #0
	bl	furi_mutex_alloc
	movs	r5, #0
	ldr	r3, .L116
	ldr	r2, .L116+4
	ldr	r1, .L116+8
	str	r0, [r4, #184]
	strd	r5, r5, [r4, #172]
	mov	r0, r4
	str	r5, [r4, #180]
	bl	u8g2_Setup_st756x_flipper
	mov	r0, r4
	strb	r5, [r4, #148]
	bl	u8x8_InitDisplay
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_SetPowerSave
	mov	r0, r4
	bl	canvas_clear
	mov	r0, r4
	bl	canvas_commit
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L117:
	.align	2
.L116:
	.word	u8g2_gpio_and_delay_stm32
	.word	u8x8_hw_spi_stm32
	.word	u8g2_cb_r0
	.size	canvas_init, .-canvas_init
	.section	.text.canvas_set_color,"ax",%progbits
	.align	1
	.global	canvas_set_color
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_set_color, %function
canvas_set_color:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L119
	bl	canvas_set_color.part.0
.L119:
	ldr	r3, .L125
	ldrb	r3, [r3, #69]	@ zero_extendqisi2
	cbz	r3, .L120
	cmp	r1, #1
	beq	.L121
	cmp	r1, #1
	it	cc
	movcc	r1, #1
.L120:
	pop	{r3, lr}
	b	u8g2_SetDrawColor
.L121:
	movs	r1, #0
	b	.L120
.L126:
	.align	2
.L125:
	.word	momentum_settings
	.size	canvas_set_color, .-canvas_set_color
	.section	.text.canvas_set_font_direction,"ax",%progbits
	.align	1
	.global	canvas_set_font_direction
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_set_font_direction, %function
canvas_set_font_direction:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L128
	bl	canvas_set_font_direction.part.0
.L128:
	pop	{r3, lr}
	b	u8g2_SetFontDirection
	.size	canvas_set_font_direction, .-canvas_set_font_direction
	.section	.text.canvas_invert_color,"ax",%progbits
	.align	1
	.global	canvas_invert_color
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_invert_color, %function
canvas_invert_color:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #146]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L130
	ldr	r2, .L133
	ldrb	r2, [r2, #69]	@ zero_extendqisi2
	cbnz	r2, .L132
.L130:
	clz	r3, r3
	lsrs	r3, r3, #5
.L131:
	strb	r3, [r0, #146]
	bx	lr
.L132:
	movs	r3, #1
	b	.L131
.L134:
	.align	2
.L133:
	.word	momentum_settings
	.size	canvas_invert_color, .-canvas_invert_color
	.section	.text.canvas_set_font,"ax",%progbits
	.align	1
	.global	canvas_set_font
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_set_font, %function
canvas_set_font:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L136
	mov	ip, #2
.L152:
	.syntax unified
	sukima1135:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L136:
	movs	r1, #1
	bl	u8g2_SetFontMode
	ldr	r3, .L153
	ldr	r3, [r3]
	cbz	r3, .L137
	add	r3, r3, r5, lsl #2
	ldr	r1, [r3, #4]
	cbz	r1, .L137
.L151:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	u8g2_SetFont
.L137:
	cmp	r5, #4
	bhi	.L138
	tbb	[pc, r5]
.L140:
	.byte	(.L144-.L140)/2
	.byte	(.L143-.L140)/2
	.byte	(.L142-.L140)/2
	.byte	(.L141-.L140)/2
	.byte	(.L139-.L140)/2
	.p2align 1
.L144:
	ldr	r1, .L153+4
	b	.L151
.L143:
	ldr	r1, .L153+8
	b	.L151
.L142:
	ldr	r1, .L153+12
	b	.L151
.L141:
	ldr	r1, .L153+16
	b	.L151
.L139:
	ldr	r1, .L153+20
	b	.L151
.L138:
	mov	ip, #0
	b	.L152
.L154:
	.align	2
.L153:
	.word	asset_packs
	.word	u8g2_font_helvB08_tr_columns
	.word	u8g2_font_haxrcorp4089_tr_columns
	.word	u8g2_font_profont11_mr_columns
	.word	u8g2_font_profont22_tn_columns
	.word	u8g2_font_5x7_tr_columns
	.size	canvas_set_font, .-canvas_set_font
	.section	.text.canvas_reset,"ax",%progbits
	.align	1
	.global	canvas_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_reset, %function
canvas_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L156
	mov	ip, #2
	.syntax unified
	sukima1217:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L156:
	bl	canvas_clear
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_color
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	mov	r0, r4
	movs	r1, #0
	pop	{r4, lr}
	b	canvas_set_font_direction
	.size	canvas_reset, .-canvas_reset
	.section	.text.canvas_set_custom_u8g2_font,"ax",%progbits
	.align	1
	.global	canvas_set_custom_u8g2_font
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_set_custom_u8g2_font, %function
canvas_set_custom_u8g2_font:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L158
	mov	ip, #2
	.syntax unified
	sukima1247:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L158:
	movs	r1, #1
	bl	u8g2_SetFontMode
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	u8g2_SetFont
	.size	canvas_set_custom_u8g2_font, .-canvas_set_custom_u8g2_font
	.section	.text.canvas_draw_str,"ax",%progbits
	.align	1
	.global	canvas_draw_str
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_str, %function
canvas_draw_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbnz	r0, .L160
	mov	ip, #2
	.syntax unified
	sukima1270:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L160:
	cbz	r3, .L159
	ldr	r5, [r0, #156]
	ldr	r4, [r0, #152]
	add	r2, r2, r5
	add	r1, r1, r4
	uxth	r2, r2
	pop	{r4, r5, r6, lr}
	uxth	r1, r1
	b	u8g2_DrawUTF8
.L159:
	pop	{r4, r5, r6, pc}
	.size	canvas_draw_str, .-canvas_draw_str
	.section	.text.canvas_draw_str_aligned,"ax",%progbits
	.align	1
	.global	canvas_draw_str_aligned
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_str_aligned, %function
canvas_draw_str_aligned:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r8, r9, lr}
	ldr	r8, [sp, #28]
	ldrb	r9, [sp, #24]	@ zero_extendqisi2
	mov	r6, r0
	cbnz	r0, .L163
	mov	ip, #2
.L180:
	.syntax unified
	sukima1310:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L163:
	cmp	r8, #0
	beq	.L162
	ldr	r4, [r0, #152]
	add	r4, r4, r1
	ldr	r1, [r0, #156]
	cmp	r3, #1
	add	r5, r2, r1
	beq	.L165
	cmp	r3, #4
	beq	.L166
	cbnz	r3, .L178
.L167:
	cmp	r9, #3
	beq	.L169
	cmp	r9, #4
	beq	.L170
	cmp	r9, #2
	bne	.L178
	ldrsb	r3, [r6, #142]
	add	r5, r5, r3
.L169:
	mov	r3, r8
	uxth	r2, r5
	uxth	r1, r4
	mov	r0, r6
	pop	{r4, r5, r6, r8, r9, lr}
	b	u8g2_DrawUTF8
.L165:
	mov	r1, r8
	bl	u8g2_GetUTF8Width
.L179:
	subs	r4, r4, r0
	b	.L167
.L166:
	mov	r1, r8
	bl	u8g2_GetUTF8Width
	ubfx	r0, r0, #1, #16
	b	.L179
.L178:
	mov	ip, #0
	b	.L180
.L170:
	ldrsb	r3, [r6, #142]
	add	r3, r3, r3, lsr #31
	add	r5, r5, r3, asr #1
	b	.L169
.L162:
	pop	{r4, r5, r6, r8, r9, pc}
	.size	canvas_draw_str_aligned, .-canvas_draw_str_aligned
	.section	.text.canvas_string_width,"ax",%progbits
	.align	1
	.global	canvas_string_width
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_string_width, %function
canvas_string_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L182
	mov	ip, #2
	.syntax unified
	sukima1404:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L182:
	cbz	r1, .L183
	pop	{r3, lr}
	b	u8g2_GetUTF8Width
.L183:
	mov	r0, r1
	pop	{r3, pc}
	.size	canvas_string_width, .-canvas_string_width
	.section	.text.canvas_glyph_width,"ax",%progbits
	.align	1
	.global	canvas_glyph_width
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_glyph_width, %function
canvas_glyph_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L185
	mov	ip, #2
	.syntax unified
	sukima1434:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L185:
	bl	u8g2_GetGlyphWidth
	pop	{r3, pc}
	.size	canvas_glyph_width, .-canvas_glyph_width
	.section	.text.canvas_draw_u8g2_bitmap,"ax",%progbits
	.align	1
	.global	canvas_draw_u8g2_bitmap
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_u8g2_bitmap, %function
canvas_draw_u8g2_bitmap:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	uxth	r4, r3
	ldrh	r8, [sp, #56]
	ldr	r9, [sp, #60]
	ldrb	r10, [sp, #64]	@ zero_extendqisi2
	uxtah	r6, r8, r2
	uxtah	r3, r4, r1
	uxth	r7, r1
	uxth	fp, r2
	uxth	r6, r6
	str	r6, [sp]
	uxth	r3, r3
	mov	r2, fp
	mov	r1, r7
	mov	r5, r0
	bl	u8g2_IsIntersection
	cbz	r0, .L186
	cmp	r10, #3
	bhi	.L186
	tbb	[pc, r10]
.L189:
	.byte	(.L192-.L189)/2
	.byte	(.L191-.L189)/2
	.byte	(.L190-.L189)/2
	.byte	(.L188-.L189)/2
	.p2align 1
.L192:
	str	r9, [sp, #12]
	movs	r3, #0
.L198:
	str	r3, [sp, #8]
	b	.L197
.L191:
	movs	r3, #1
	str	r3, [sp, #8]
	str	r9, [sp, #12]
	movs	r3, #0
.L197:
	strd	r8, r3, [sp]
	mov	r2, fp
	mov	r3, r4
	mov	r1, r7
	mov	r0, r5
	bl	canvas_draw_u8g2_bitmap_int
.L186:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L190:
	movs	r3, #0
	str	r3, [sp, #8]
	str	r9, [sp, #12]
	movs	r3, #1
	b	.L197
.L188:
	str	r9, [sp, #12]
	movs	r3, #1
	b	.L198
	.size	canvas_draw_u8g2_bitmap, .-canvas_draw_u8g2_bitmap
	.section	.text.canvas_draw_bitmap,"ax",%progbits
	.align	1
	.global	canvas_draw_bitmap
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_bitmap, %function
canvas_draw_bitmap:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	sub	sp, sp, #24
	mov	r4, r0
	cbnz	r0, .L200
	mov	ip, #2
	.syntax unified
	sukima1536:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L200:
	ldr	r3, [r0, #152]
	adds	r5, r1, r3
	ldr	r3, [r0, #156]
	ldr	r1, [sp, #52]
	ldr	r0, [r0, #168]
	adds	r6, r2, r3
	mov	r8, #0
	add	r2, sp, #20
	str	r8, [sp, #20]
	bl	compress_icon_decode
	ldr	r3, [sp, #20]
	str	r3, [sp, #4]
	ldr	r3, [sp, #48]
	str	r3, [sp]
	str	r8, [sp, #8]
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	canvas_draw_u8g2_bitmap
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	canvas_draw_bitmap, .-canvas_draw_bitmap
	.section	.text._canvas_draw_icon_animation,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_canvas_draw_icon_animation, %function
_canvas_draw_icon_animation:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #24
	mov	r10, r3
	ldr	r8, [sp, #60]
	mov	r4, r0
	cbnz	r0, .L202
.L204:
	mov	ip, #2
	.syntax unified
	sukima1583:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L202:
	cmp	r8, #0
	beq	.L204
	ldr	r3, [r0, #152]
	ldr	r7, [r0, #168]
	adds	r5, r1, r3
	ldr	r3, [r0, #156]
	mov	r9, #0
	mov	r0, r8
	adds	r6, r2, r3
	str	r9, [sp, #20]
	bl	icon_animation_get_data
	add	r2, sp, #20
	mov	r1, r0
	mov	r0, r7
	bl	compress_icon_decode
	mov	r0, r8
	bl	icon_animation_get_width
	mov	r7, r0
	mov	r0, r8
	bl	icon_animation_get_height
	ldr	r2, [sp, #20]
	str	r2, [sp, #4]
	ldr	r2, [sp, #56]
	str	r9, [sp, #8]
	mul	r7, r10, r7
	movs	r3, #100
	muls	r0, r2, r0
	mov	r1, r5
	sdiv	r0, r0, r3
	mov	r2, r6
	str	r0, [sp]
	sdiv	r3, r7, r3
	mov	r0, r4
	bl	canvas_draw_u8g2_bitmap
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	_canvas_draw_icon_animation, .-_canvas_draw_icon_animation
	.section	.text.canvas_draw_icon_animation,"ax",%progbits
	.align	1
	.global	canvas_draw_icon_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_icon_animation, %function
canvas_draw_icon_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	str	r3, [sp, #4]
	movs	r3, #100
	str	r3, [sp]
	bl	_canvas_draw_icon_animation
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	canvas_draw_icon_animation, .-canvas_draw_icon_animation
	.section	.text.canvas_draw_icon_animation_ex,"ax",%progbits
	.align	1
	.global	canvas_draw_icon_animation_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_icon_animation_ex, %function
canvas_draw_icon_animation_ex:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	_canvas_draw_icon_animation
	.size	canvas_draw_icon_animation_ex, .-canvas_draw_icon_animation_ex
	.section	.text.canvas_draw_icon_ex,"ax",%progbits
	.align	1
	.global	canvas_draw_icon_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_icon_ex, %function
canvas_draw_icon_ex:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	sub	sp, sp, #28
	cbnz	r0, .L208
.L210:
	mov	ip, #2
	.syntax unified
	sukima1672:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L208:
	cmp	r3, #0
	beq	.L210
	ldr	r0, [r0, #152]
	adds	r5, r1, r0
	ldr	r1, [r4, #156]
	mov	r0, r3
	mov	r8, #0
	adds	r6, r2, r1
	str	r8, [sp, #20]
	bl	asset_packs_swap_icon
	mov	r1, r8
	mov	r7, r0
	ldr	r9, [r4, #168]
	bl	icon_get_frame_data
	add	r2, sp, #20
	mov	r1, r0
	mov	r0, r9
	bl	compress_icon_decode
	mov	r0, r7
	bl	icon_get_width
	mov	r8, r0
	mov	r0, r7
	bl	icon_get_height
	ldrb	r3, [sp, #56]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldr	r3, [sp, #20]
	mov	r2, r6
	strd	r0, r3, [sp]
	mov	r1, r5
	mov	r3, r8
	mov	r0, r4
	bl	canvas_draw_u8g2_bitmap
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	canvas_draw_icon_ex, .-canvas_draw_icon_ex
	.section	.text.canvas_draw_icon,"ax",%progbits
	.align	1
	.global	canvas_draw_icon
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_icon, %function
canvas_draw_icon:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	sub	sp, sp, #28
	cbnz	r0, .L212
.L214:
	mov	ip, #2
	.syntax unified
	sukima1732:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L212:
	cmp	r3, #0
	beq	.L214
	ldr	r0, [r0, #152]
	adds	r5, r1, r0
	ldr	r1, [r4, #156]
	mov	r0, r3
	mov	r9, #0
	adds	r6, r2, r1
	str	r9, [sp, #20]
	bl	asset_packs_swap_icon
	mov	r1, r9
	ldr	r8, [r4, #168]
	mov	r7, r0
	bl	icon_get_frame_data
	add	r2, sp, #20
	mov	r1, r0
	mov	r0, r8
	bl	compress_icon_decode
	mov	r0, r7
	bl	icon_get_width
	mov	r8, r0
	mov	r0, r7
	bl	icon_get_height
	ldr	r3, [sp, #20]
	str	r9, [sp, #8]
	strd	r0, r3, [sp]
	mov	r2, r6
	mov	r3, r8
	mov	r1, r5
	mov	r0, r4
	bl	canvas_draw_u8g2_bitmap
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	canvas_draw_icon, .-canvas_draw_icon
	.section	.text.canvas_draw_dot,"ax",%progbits
	.align	1
	.global	canvas_draw_dot
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_dot, %function
canvas_draw_dot:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L216
	bl	canvas_draw_dot.part.0
.L216:
	ldr	r4, [r0, #156]
	ldr	r3, [r0, #152]
	add	r2, r2, r4
	add	r1, r1, r3
	pop	{r4, lr}
	uxth	r2, r2
	uxth	r1, r1
	b	u8g2_DrawPixel
	.size	canvas_draw_dot, .-canvas_draw_dot
	.section	.text.canvas_draw_dots,"ax",%progbits
	.align	1
	.global	canvas_draw_dots
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_dots, %function
canvas_draw_dots:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r8, r1
	mov	r9, r2
	ldr	r1, .L242
	ldr	r2, [r4, #48]
	ldrb	r7, [sp, #32]	@ zero_extendqisi2
	cmp	r2, r1
	mov	r5, r3
	ldrd	r0, r3, [r0, #152]
	bne	.L240
	ldrb	r2, [r4, #146]	@ zero_extendqisi2
	cmp	r2, #1
	bls	.L219
.L240:
	movs	r6, #0
.L220:
	cmp	r6, r5
	bcc	.L226
.L217:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L219:
	ldrh	r2, [r4, #72]
	add	r0, r0, r8
	uxth	r0, r0
	cmp	r2, r0
	bhi	.L240
	ldrh	r2, [r4, #76]
	add	r3, r3, r9
	uxth	r3, r3
	cmp	r2, r3
	bhi	.L240
	cmp	r5, #32768
	bcs	.L240
	ldrh	r2, [r4, #74]
	cbz	r7, .L221
	adds	r1, r0, #1
	cmp	r2, r1
	bcc	.L240
	mov	r2, r5
.L222:
	ldrh	r1, [r4, #78]
	add	r2, r2, r3
	cmp	r2, r1
	bhi	.L240
	ldrh	r1, [r4, #58]
	lsrs	r2, r3, #3
	mla	r0, r1, r2, r0
	ldr	r2, [r4, #52]
	add	r0, r0, r2
	and	r2, r3, #7
	movs	r3, #1
	lsls	r3, r3, r2
.L227:
	cmp	r5, #0
	ble	.L217
	ldrb	r1, [r4, #146]	@ zero_extendqisi2
	ldrb	r2, [r0]	@ zero_extendqisi2
	cbz	r1, .L228
	orrs	r2, r2, r3
.L229:
	strb	r2, [r0]
	cbz	r7, .L230
	lsls	r3, r3, #2
	cmp	r3, #255
	bls	.L231
	ldrh	r2, [r4, #58]
	lsrs	r3, r3, #8
	add	r0, r0, r2
.L231:
	subs	r5, r5, #2
	b	.L227
.L221:
	adds	r1, r0, r5
	cmp	r2, r1
	bcc	.L240
	movs	r2, #1
	b	.L222
.L226:
	mov	r2, r9
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_dot
	cbz	r7, .L224
	add	r9, r9, #2
.L225:
	adds	r6, r6, #2
	b	.L220
.L224:
	add	r8, r8, #2
	b	.L225
.L228:
	bic	r2, r2, r3
	b	.L229
.L230:
	adds	r0, r0, #2
	b	.L231
.L243:
	.align	2
.L242:
	.word	u8g2_cb_r0
	.size	canvas_draw_dots, .-canvas_draw_dots
	.section	.text.canvas_draw_overlay,"ax",%progbits
	.align	1
	.global	canvas_draw_overlay
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_overlay, %function
canvas_draw_overlay:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbnz	r0, .L245
	mov	ip, #2
	.syntax unified
	sukima1965:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L245:
	movs	r1, #0
	ldrb	r6, [r0, #146]	@ zero_extendqisi2
	bl	canvas_set_color
	movs	r5, #0
	mov	r7, r5
.L246:
	ldr	r3, [r4, #164]
	cmp	r3, r5
	bhi	.L248
	strb	r6, [r4, #146]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L248:
	ldr	r3, [r4, #160]
	cbz	r3, .L247
	and	r1, r5, #1
	str	r7, [sp]
	subs	r3, r3, r1
	mov	r2, r5
	mov	r0, r4
	bl	canvas_draw_dots
.L247:
	adds	r5, r5, #1
	b	.L246
	.size	canvas_draw_overlay, .-canvas_draw_overlay
	.section	.text.canvas_draw_box,"ax",%progbits
	.align	1
	.global	canvas_draw_box
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_box, %function
canvas_draw_box:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbnz	r0, .L253
	mov	ip, #2
	.syntax unified
	sukima2016:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L253:
	ldr	r5, [r0, #156]
	ldr	r4, [r0, #152]
	add	r2, r2, r5
	add	r1, r1, r4
	ldrh	r4, [sp, #16]
	str	r4, [sp, #16]
	uxth	r3, r3
	pop	{r4, r5, r6, lr}
	uxth	r2, r2
	uxth	r1, r1
	b	u8g2_DrawBox
	.size	canvas_draw_box, .-canvas_draw_box
	.section	.text.canvas_draw_rbox,"ax",%progbits
	.align	1
	.global	canvas_draw_rbox
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_rbox, %function
canvas_draw_rbox:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, [sp, #16]
	cbnz	r0, .L255
	mov	ip, #2
	.syntax unified
	sukima2048:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L255:
	ldr	r6, [r0, #156]
	ldr	r4, [r0, #152]
	add	r2, r2, r6
	add	r1, r1, r4
	uxth	r5, r5
	ldrh	r4, [sp, #20]
	str	r4, [sp, #20]
	str	r5, [sp, #16]
	uxth	r3, r3
	pop	{r4, r5, r6, lr}
	uxth	r2, r2
	uxth	r1, r1
	b	u8g2_DrawRBox
	.size	canvas_draw_rbox, .-canvas_draw_rbox
	.section	.text.canvas_draw_frame,"ax",%progbits
	.align	1
	.global	canvas_draw_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_frame, %function
canvas_draw_frame:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbnz	r0, .L257
	mov	ip, #2
	.syntax unified
	sukima2081:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L257:
	ldr	r5, [r0, #156]
	ldr	r4, [r0, #152]
	add	r2, r2, r5
	add	r1, r1, r4
	ldrh	r4, [sp, #16]
	str	r4, [sp, #16]
	uxth	r3, r3
	pop	{r4, r5, r6, lr}
	uxth	r2, r2
	uxth	r1, r1
	b	u8g2_DrawFrame
	.size	canvas_draw_frame, .-canvas_draw_frame
	.section	.text.canvas_draw_rframe,"ax",%progbits
	.align	1
	.global	canvas_draw_rframe
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_rframe, %function
canvas_draw_rframe:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, [sp, #16]
	cbnz	r0, .L259
	mov	ip, #2
	.syntax unified
	sukima2113:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L259:
	ldr	r6, [r0, #156]
	ldr	r4, [r0, #152]
	add	r2, r2, r6
	add	r1, r1, r4
	uxth	r5, r5
	ldrh	r4, [sp, #20]
	str	r4, [sp, #20]
	str	r5, [sp, #16]
	uxth	r3, r3
	pop	{r4, r5, r6, lr}
	uxth	r2, r2
	uxth	r1, r1
	b	u8g2_DrawRFrame
	.size	canvas_draw_rframe, .-canvas_draw_rframe
	.section	.text.canvas_draw_line,"ax",%progbits
	.align	1
	.global	canvas_draw_line
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_line, %function
canvas_draw_line:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, [sp, #16]
	cbnz	r0, .L261
	bl	canvas_draw_line.part.0
.L261:
	ldrd	r6, r5, [r0, #152]
	add	r4, r4, r5
	add	r3, r3, r6
	add	r2, r2, r5
	add	r1, r1, r6
	uxth	r4, r4
	str	r4, [sp, #16]
	uxth	r3, r3
	pop	{r4, r5, r6, lr}
	uxth	r2, r2
	uxth	r1, r1
	b	u8g2_DrawLine
	.size	canvas_draw_line, .-canvas_draw_line
	.section	.text.canvas_draw_circle,"ax",%progbits
	.align	1
	.global	canvas_draw_circle
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_circle, %function
canvas_draw_circle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	cbnz	r0, .L263
	mov	ip, #2
	.syntax unified
	sukima2177:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L263:
	ldr	r4, [r0, #152]
	ldr	r5, [r0, #156]
	add	r1, r1, r4
	add	r2, r2, r5
	movs	r4, #15
	str	r4, [sp]
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	bl	u8g2_DrawCircle
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	canvas_draw_circle, .-canvas_draw_circle
	.section	.text.canvas_draw_disc,"ax",%progbits
	.align	1
	.global	canvas_draw_disc
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_disc, %function
canvas_draw_disc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	cbnz	r0, .L265
	mov	ip, #2
	.syntax unified
	sukima2211:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L265:
	ldr	r4, [r0, #152]
	ldr	r5, [r0, #156]
	add	r1, r1, r4
	add	r2, r2, r5
	movs	r4, #15
	str	r4, [sp]
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	bl	u8g2_DrawDisc
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	canvas_draw_disc, .-canvas_draw_disc
	.section	.text.canvas_draw_triangle,"ax",%progbits
	.align	1
	.global	canvas_draw_triangle
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_triangle, %function
canvas_draw_triangle:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [sp, #40]
	mov	r6, r2
	mov	r7, r1
	ldrb	r2, [sp, #44]	@ zero_extendqisi2
	mov	r8, r0
	cbnz	r0, .L267
	mov	ip, #2
	.syntax unified
	sukima2250:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L267:
	cmp	r2, #3
	bhi	.L266
	tbb	[pc, r2]
.L270:
	.byte	(.L273-.L270)/2
	.byte	(.L272-.L270)/2
	.byte	(.L271-.L270)/2
	.byte	(.L269-.L270)/2
	.p2align 1
.L269:
	sub	r9, r7, r3, lsr #1
	add	r5, r7, r3, lsr #1
	str	r6, [sp]
	mov	r3, r5
	mov	r2, r6
	mov	r1, r9
	bl	canvas_draw_line
	rsb	r4, r4, #1
.L276:
	add	r4, r4, r6
	mov	r3, r7
	mov	r2, r6
	mov	r1, r9
	str	r4, [sp]
	mov	r0, r8
	bl	canvas_draw_line
	str	r6, [sp, #40]
	mov	r3, r5
	mov	r2, r4
	mov	r1, r7
.L274:
	mov	r0, r8
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_draw_line
.L272:
	sub	r9, r7, r3, lsr #1
	add	r5, r7, r3, lsr #1
	str	r6, [sp]
	mov	r3, r5
	mov	r2, r6
	mov	r1, r9
	bl	canvas_draw_line
	subs	r4, r4, #1
	b	.L276
.L271:
	sub	r9, r6, r3, lsr #1
	add	r5, r6, r3, lsr #1
	str	r5, [sp]
	mov	r3, r7
	mov	r2, r9
	mov	r1, r7
	bl	canvas_draw_line
	rsb	r4, r4, #1
.L275:
	add	r4, r4, r7
	mov	r3, r4
	mov	r2, r9
	mov	r1, r7
	str	r6, [sp]
	mov	r0, r8
	bl	canvas_draw_line
	str	r5, [sp, #40]
	mov	r3, r7
	mov	r2, r6
	mov	r1, r4
	b	.L274
.L273:
	sub	r9, r6, r3, lsr #1
	add	r5, r6, r3, lsr #1
	str	r5, [sp]
	mov	r3, r7
	mov	r2, r9
	mov	r1, r7
	bl	canvas_draw_line
	subs	r4, r4, #1
	b	.L275
.L266:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	canvas_draw_triangle, .-canvas_draw_triangle
	.section	.text.canvas_draw_xbm_ex,"ax",%progbits
	.align	1
	.global	canvas_draw_xbm_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_xbm_ex, %function
canvas_draw_xbm_ex:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r6, [sp, #24]
	ldrb	ip, [sp, #28]	@ zero_extendqisi2
	ldr	r7, [sp, #32]
	cbnz	r0, .L278
	bl	canvas_draw_xbm_ex.part.0
.L278:
	ldrd	r5, r4, [r0, #152]
	strd	r7, ip, [sp, #28]
	str	r6, [sp, #24]
	add	r2, r2, r4
	add	r1, r1, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	canvas_draw_u8g2_bitmap
	.size	canvas_draw_xbm_ex, .-canvas_draw_xbm_ex
	.section	.text.canvas_draw_xbm,"ax",%progbits
	.align	1
	.global	canvas_draw_xbm
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_xbm, %function
canvas_draw_xbm:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L280
	mov	ip, #2
	.syntax unified
	sukima2390:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L280:
	ldr	r4, [sp, #28]
	str	r4, [sp, #8]
	movs	r4, #0
	str	r4, [sp, #4]
	ldr	r4, [sp, #24]
	str	r4, [sp]
	bl	canvas_draw_xbm_ex
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	canvas_draw_xbm, .-canvas_draw_xbm
	.section	.text.canvas_draw_glyph,"ax",%progbits
	.align	1
	.global	canvas_draw_glyph
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_draw_glyph, %function
canvas_draw_glyph:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbnz	r0, .L282
	mov	ip, #2
	.syntax unified
	sukima2418:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L282:
	ldr	r5, [r0, #156]
	ldr	r4, [r0, #152]
	add	r2, r2, r5
	add	r1, r1, r4
	uxth	r2, r2
	pop	{r4, r5, r6, lr}
	uxth	r1, r1
	b	u8g2_DrawGlyph
	.size	canvas_draw_glyph, .-canvas_draw_glyph
	.section	.text.canvas_set_bitmap_mode,"ax",%progbits
	.align	1
	.global	canvas_set_bitmap_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_set_bitmap_mode, %function
canvas_set_bitmap_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	u8g2_SetBitmapMode
	.size	canvas_set_bitmap_mode, .-canvas_set_bitmap_mode
	.section	.text.canvas_set_orientation,"ax",%progbits
	.align	1
	.global	canvas_set_orientation
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_set_orientation, %function
canvas_set_orientation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L285
	mov	ip, #2
.L297:
	.syntax unified
	sukima2456:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L285:
	ldrb	r3, [r0, #148]	@ zero_extendqisi2
	cmp	r3, r1
	beq	.L284
	cmp	r1, #3
	bhi	.L287
	tbb	[pc, r1]
.L289:
	.byte	(.L292-.L289)/2
	.byte	(.L291-.L289)/2
	.byte	(.L290-.L289)/2
	.byte	(.L288-.L289)/2
	.p2align 1
.L292:
	subs	r3, r3, #2
	cmp	r3, #1
	ldr	r1, .L298
	ite	hi
	movhi	r3, #0
	movls	r3, #1
.L294:
	cbz	r3, .L296
	ldrd	r3, r2, [r4, #160]
	strd	r2, r3, [r4, #160]
.L296:
	mov	r0, r4
	bl	u8g2_SetDisplayRotation
	strb	r5, [r4, #148]
.L284:
	pop	{r3, r4, r5, pc}
.L291:
	subs	r3, r3, #2
	cmp	r3, #1
	ldr	r1, .L298+4
	ite	hi
	movhi	r3, #0
	movls	r3, #1
	b	.L294
.L290:
	cmp	r3, #1
	ldr	r1, .L298+8
	ite	hi
	movhi	r3, #0
	movls	r3, #1
	b	.L294
.L288:
	cmp	r3, #1
	ldr	r1, .L298+12
	ite	hi
	movhi	r3, #0
	movls	r3, #1
	b	.L294
.L287:
	mov	ip, #0
	b	.L297
.L299:
	.align	2
.L298:
	.word	u8g2_cb_r0
	.word	u8g2_cb_r2
	.word	u8g2_cb_r3
	.word	u8g2_cb_r1
	.size	canvas_set_orientation, .-canvas_set_orientation
	.section	.text.canvas_get_orientation,"ax",%progbits
	.align	1
	.global	canvas_get_orientation
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_get_orientation, %function
canvas_get_orientation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #148]	@ zero_extendqisi2
	bx	lr
	.size	canvas_get_orientation, .-canvas_get_orientation
	.section	.text.canvas_add_framebuffer_callback,"ax",%progbits
	.align	1
	.global	canvas_add_framebuffer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_add_framebuffer_callback, %function
canvas_add_framebuffer_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L302
.L312:
	mov	ip, #2
	.syntax unified
	sukima2569:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L302:
	ldr	r0, [r0, #184]
	bl	canvas_lock.isra.0
	mov	r2, r5
	mov	r1, r6
	add	r0, r4, #172
	strd	r6, r5, [sp]
	bl	CanvasCallbackPairArray_count
	cmp	r0, #0
	bne	.L312
	ldrd	r2, r3, [r4, #172]
	cmp	r2, r3
	strd	r6, r5, [sp, #8]
	bcc	.L304
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r5, r1, #1
	bcc	.L305
.L307:
	bl	abort
.L305:
	cmp	r5, #536870912
	bcs	.L307
	ldr	r0, [r4, #180]
	lsls	r1, r1, #4
	bl	realloc
	cmp	r0, #0
	beq	.L307
	strd	r5, r0, [r4, #176]
.L304:
	ldr	r2, [r4, #172]
	ldr	r5, [r4, #180]
	adds	r3, r2, #1
	str	r3, [r4, #172]
	add	r3, sp, #8
	ldmia	r3!, {r0, r1}
	add	r6, r5, r2, lsl #3
	str	r0, [r5, r2, lsl #3]	@ unaligned
	str	r1, [r6, #4]	@ unaligned
	ldr	r0, [r4, #184]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	canvas_unlock.isra.0
	.size	canvas_add_framebuffer_callback, .-canvas_add_framebuffer_callback
	.section	.text.canvas_remove_framebuffer_callback,"ax",%progbits
	.align	1
	.global	canvas_remove_framebuffer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	canvas_remove_framebuffer_callback, %function
canvas_remove_framebuffer_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L314
.L320:
	mov	ip, #2
	.syntax unified
	sukima2650:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L314:
	ldr	r0, [r0, #184]
	bl	canvas_lock.isra.0
	mov	r2, r5
	mov	r1, r6
	add	r0, r4, #172
	strd	r6, r5, [sp]
	bl	CanvasCallbackPairArray_count
	cmp	r0, #1
	bne	.L320
	strd	r6, r5, [sp, #8]
	movs	r5, #0
.L316:
	ldr	r6, [r4, #172]
	cmp	r6, r5
	bhi	.L319
	ldr	r0, [r4, #184]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_unlock.isra.0
.L319:
	ldr	r9, [r4, #180]
	movs	r2, #8
	add	r8, r9, r5, lsl #3
	add	r1, sp, r2
	mov	r0, r8
	lsls	r7, r5, #3
	bl	memcmp
	cbz	r0, .L317
	adds	r5, r5, #1
	b	.L316
.L317:
	subs	r2, r6, #1
	subs	r2, r2, r5
	add	r1, r7, #8
	lsls	r2, r2, #3
	add	r1, r1, r9
	mov	r0, r8
	bl	memmove
	ldr	r3, [r4, #172]
	subs	r3, r3, #1
	str	r3, [r4, #172]
	b	.L316
	.size	canvas_remove_framebuffer_callback, .-canvas_remove_framebuffer_callback
	.global	canvas_font_params
	.section	.rodata.canvas_font_params,"a"
	.type	canvas_font_params, %object
	.size	canvas_font_params, 20
canvas_font_params:
	.byte	12
	.byte	11
	.byte	8
	.byte	2
	.byte	11
	.byte	9
	.byte	7
	.byte	2
	.byte	11
	.byte	9
	.byte	7
	.byte	2
	.byte	18
	.byte	16
	.byte	15
	.byte	0
	.byte	11
	.byte	9
	.byte	6
	.byte	0
