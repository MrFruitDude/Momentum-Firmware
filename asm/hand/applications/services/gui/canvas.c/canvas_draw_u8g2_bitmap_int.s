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
