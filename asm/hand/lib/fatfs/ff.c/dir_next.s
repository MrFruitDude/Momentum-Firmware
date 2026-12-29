@ static FRESULT dir_next(DIR* dp, int stretch)
@
@ Fast way for the next entry in the same sector, 15 of 16 times. Everything else, also growing a
@ directory, is left to the compiled function below, which starts from the beginning.
@ dp: +0 fs, +48 dptr, +52 clust, +56 sect, +60 dir. fs: +0 type, +56 win
	.section	.text.dir_next,"ax",%progbits
	.align	3
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_next, %function

dir_next:
	ldr	r2, [r0, #56]
	ldr	r3, [r0, #48]
	cbz	r2, 1f				@ no more entries
	adds	r3, r3, #32
	ubfx	r12, r3, #0, #9
	cmp	r12, #0
	beq	1f				@ next sector
	cmp	r3, #0x200000
	bhs	1f				@ only exFAT directories can be bigger
	ldr	r2, [r0]
	str	r3, [r0, #48]
	adds	r2, r2, #56
	add	r2, r2, r12
	str	r2, [r0, #60]
	movs	r0, #0				@ FR_OK
	bx	lr
1:
	ldr	r3, [r0, #48]
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	add	r9, r3, #32
	ldr	r3, [r0, #56]
	mov	r5, r0
	mov	r10, r1
	cbz	r3, .Ldir_next2
	ldr	r4, [r0]
	ldrb	r2, [r4]
	cmp	r2, #4
	ite	ne
	movne	r2, #2097152
	moveq	r2, #268435456
	cmp	r2, r9
	bls	.Ldir_next2
	ubfx	r8, r9, #0, #9
	cmp	r8, #0
	bne	.Ldir_next11
	ldr	r1, [r0, #52]
	adds	r3, r3, #1
	str	r3, [r0, #56]
	cbnz	r1, .Ldir_next4
	ldrh	r3, [r4, #8]
	cmp	r3, r9, lsr #5
	bhi	.Ldir_next11
.Ldir_next1:
	movs	r3, #0
	str	r3, [r5, #56]
.Ldir_next2:
	movs	r0, #4
.Ldir_next3:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.Ldir_next4:
	ldrh	r7, [r4, #10]
	subs	r7, r7, #1
	ands	r7, r7, r9, lsr #9
	bne	.Ldir_next11
	bl	get_fat
	cmp	r0, #1
	mov	r6, r0
	bhi	.Ldir_next6
.Ldir_next5:
	movs	r0, #2
	b	.Ldir_next3
.Ldir_next6:
	adds	r2, r0, #1
	bne	.Ldir_next8
.Ldir_next7:
	movs	r0, #1
	b	.Ldir_next3
.Ldir_next8:
	ldr	r3, [r4, #28]
	cmp	r3, r0
	bhi	.Ldir_next10
	cmp	r10, #0
	beq	.Ldir_next1
	ldr	r1, [r5, #52]
	mov	r0, r5
	bl	create_chain
	mov	r6, r0
	cmp	r0, #0
	beq	.Ldir_next13
	cmp	r0, #1
	beq	.Ldir_next5
	adds	r3, r0, #1
	beq	.Ldir_next7
	ldrb	r3, [r5, #7]
	orr	r3, r3, #4
	strb	r3, [r5, #7]
	mov	r0, r4
	bl	sync_window
	mov	r1, r0
	cmp	r0, #0
	bne	.Ldir_next7
	mov	r2, #512
	add	r0, r4, #56
	bl	memset
	mov	r1, r6
	mov	r0, r4
	bl	clust2sect
	mov	r10, #1
.Ldir_next9:
	ldrh	r2, [r4, #10]
	str	r0, [r4, #52]
	uxth	r3, r7
	cmp	r2, r3
	bhi	.Ldir_next12
	subs	r0, r0, r3
	str	r0, [r4, #52]
.Ldir_next10:
	str	r6, [r5, #52]
	mov	r1, r6
	mov	r0, r4
	bl	clust2sect
	str	r0, [r5, #56]
.Ldir_next11:
	adds	r4, r4, #56
	add	r4, r4, r8
	str	r9, [r5, #48]
	str	r4, [r5, #60]
	movs	r0, #0
	b	.Ldir_next3
.Ldir_next12:
	strb	r10, [r4, #3]
	mov	r0, r4
	bl	sync_window
	adds	r7, r7, #1
	cmp	r0, #0
	bne	.Ldir_next7
	ldr	r0, [r4, #52]
	adds	r0, r0, #1
	b	.Ldir_next9
.Ldir_next13:
	movs	r0, #7
	b	.Ldir_next3
	.size	dir_next, .-dir_next
