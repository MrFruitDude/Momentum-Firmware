@ static FRESULT move_window(FATFS* fs, DWORD sector)
@
@ The sector is in fs->win already most of the time, that case needs no registers.
@ The rest is the compiled function.
@ fs: +1 drive, +52 winsect, +56 win
	.section	.text.move_window,"ax",%progbits
	.align	3
	.syntax unified
	.thumb
	.thumb_func
	.type	move_window, %function

move_window:
	ldr	r3, [r0, #52]
	cmp	r3, r1
	bne	1f
	movs	r0, #0				@ FR_OK
	bx	lr
1:	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bl	sync_window
	cbnz	r0, .Lmove_window1
	mov	r2, r4
	ldrb	r0, [r5, #1]
	movs	r3, #1
	add	r1, r5, #56
	bl	disk_read
	cmp	r0, #0
	itt	ne
	movne	r4, #-1
	movne	r0, #1
	str	r4, [r5, #52]
.Lmove_window1:
	pop	{r3, r4, r5, pc}
	.size	move_window, .-move_window
