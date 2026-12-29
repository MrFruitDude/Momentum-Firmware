@ uint8_t u8g2_IsIntersection(u8g2_t*, uint16_t x0, uint16_t y0, uint16_t x1, uint16_t y1)
@
@ For each direction, with the window from a0 to a1:
@   v0 <= v1: v0 < a1 and v1 > a0
@   v0 >  v1: v0 < a1 or  v1 > a0  (the box starts left of or above 0)
	.section	.text.u8g2_IsIntersection,"ax",%progbits
	.align	2
	.global	u8g2_IsIntersection
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_IsIntersection, %function
u8g2_IsIntersection:
	push	{r4}
	ldrh	ip, [sp, #4]		@ y1
	ldrh	r4, [r0, #76]		@ user_y0
	cmp	r2, ip
	bhi	3f
	cmp	ip, r4
	bls	9f
1:	ldrh	r4, [r0, #78]		@ user_y1
	cmp	r2, r4
	bhs	9f
2:	ldrh	r4, [r0, #72]		@ user_x0
	ldrh	ip, [r0, #74]		@ user_x1
	cmp	r1, r3
	bhi	4f
	cmp	r3, r4
	bls	9f
5:	cmp	r1, ip
	bhs	9f
6:	movs	r0, #1
	pop	{r4}
	bx	lr
3:	cmp	ip, r4
	bhi	2b
	b	1b
4:	cmp	r3, r4
	bhi	6b
	b	5b
9:	movs	r0, #0
	pop	{r4}
	bx	lr
	.size	u8g2_IsIntersection, .-u8g2_IsIntersection
