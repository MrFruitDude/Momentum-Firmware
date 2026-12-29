@ Main firmware build of lib/fatfs/ff.c
@ hand-written: dir_next move_window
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
	.file	"ff.c"
	.text
	.section	.text.ld_qword,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ld_qword, %function
ld_qword:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r0, [r0]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	bx	lr
	.size	ld_qword, .-ld_qword
	.section	.text.st_dword,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st_dword, %function
st_dword:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r3, r1, #8
	strb	r1, [r0]
	strb	r3, [r0, #1]
	lsrs	r3, r1, #16
	lsrs	r1, r1, #24
	strb	r3, [r0, #2]
	strb	r1, [r0, #3]
	bx	lr
	.size	st_dword, .-st_dword
	.section	.text.st_qword,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st_qword, %function
st_qword:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r1, r2, #8
	strb	r2, [r0]
	strb	r1, [r0, #1]
	lsrs	r1, r2, #16
	lsrs	r2, r2, #24
	strb	r2, [r0, #3]
	lsrs	r2, r3, #8
	strb	r3, [r0, #4]
	strb	r2, [r0, #5]
	lsrs	r2, r3, #16
	lsrs	r3, r3, #24
	strb	r1, [r0, #2]
	strb	r2, [r0, #6]
	strb	r3, [r0, #7]
	bx	lr
	.size	st_qword, .-st_qword
	.section	.text.clust2sect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	clust2sect, %function
clust2sect:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #28]
	subs	r1, r1, #2
	subs	r3, r3, #2
	cmp	r3, r1
	ittte	hi
	ldrhhi	r3, [r0, #10]
	ldrhi	r0, [r0, #48]
	mlahi	r0, r1, r3, r0
	movls	r0, #0
	bx	lr
	.size	clust2sect, .-clust2sect
	.section	.text.skip_used_clusters,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	skip_used_clusters, %function
skip_used_clusters:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	mov	r0, r1
	ldrb	r1, [r3]	@ zero_extendqisi2
	cmp	r1, #3
	bne	.L8
	ldr	r1, [r3, #40]
	ldr	r4, [r3, #52]
	add	r1, r1, r0, lsr #7
	cmp	r4, r1
	bne	.L8
	ldr	r4, [r3, #28]
	orr	r1, r0, #127
	cmp	r4, r1
	it	ls
	addls	r1, r4, #-1
	cmp	r0, r2
	bhi	.L10
	cmp	r1, r2
	it	cs
	movcs	r1, r2
.L10:
	lsls	r2, r0, #2
	and	r2, r2, #508
	adds	r3, r3, #56
	add	r3, r3, r2
	ldr	r2, .L14
.L11:
	cmp	r0, r1
	bcs	.L8
	ldr	r4, [r3]	@ unaligned
	tst	r4, r2
	bne	.L12
.L8:
	pop	{r4, pc}
.L12:
	adds	r0, r0, #1
	adds	r3, r3, #4
	b	.L11
.L15:
	.align	2
.L14:
	.word	268435454
	.size	skip_used_clusters, .-skip_used_clusters
	.global	__aeabi_uldivmod
	.global	__aeabi_ldivmod
	.section	.text.clmt_clust,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	clmt_clust, %function
clmt_clust:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r1, r3
	ldr	r3, [r0]
	ldr	r4, [r0, #80]
	lsrs	r5, r2, #9
	orr	r0, r5, r1, lsl #23
	ldrh	r2, [r3, #10]
	lsrs	r1, r1, #9
	movs	r3, #0
	bl	__aeabi_uldivmod
	adds	r4, r4, #4
	mov	r2, r0
.L19:
	ldr	r0, [r4]
	cbz	r0, .L16
	cmp	r2, r0
	bcc	.L18
	subs	r2, r2, r0
	adds	r4, r4, #8
	b	.L19
.L18:
	ldr	r0, [r4, #4]
	add	r0, r0, r2
.L16:
	pop	{r3, r4, r5, pc}
	.size	clmt_clust, .-clmt_clust
	.section	.text.sum_sfn,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sum_sfn, %function
sum_sfn:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	add	r1, r0, #11
	movs	r0, #0
.L24:
	lsls	r2, r0, #7
	orr	r2, r2, r0, lsr #1
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	uxtab	r2, r0, r2
	cmp	r3, r1
	uxtb	r0, r2
	bne	.L24
	bx	lr
	.size	sum_sfn, .-sum_sfn
	.section	.text.xdir_sum,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	xdir_sum, %function
xdir_sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	mov	r4, r0
	adds	r2, r2, #1
	movs	r0, #0
	lsls	r2, r2, #5
	mov	r3, r0
.L28:
	cmp	r3, #2
	it	eq
	moveq	r3, #4
	lsrs	r1, r0, #1
	add	r1, r1, r0, lsl #15
	ldrb	r0, [r4, r3]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxth	r3, r3
	uxtah	r1, r0, r1
	cmp	r2, r3
	uxth	r0, r1
	bhi	.L28
	pop	{r4, pc}
	.size	xdir_sum, .-xdir_sum
	.section	.text.get_ldnumber,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_ldnumber, %function
get_ldnumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0]
	push	{r4, lr}
	mov	r4, r0
	cbz	r2, .L40
	mov	r3, r2
.L32:
	mov	r1, r3
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	cmp	r0, #31
	bls	.L36
	cmp	r0, #58
	bne	.L32
	ldrb	r3, [r2]	@ zero_extendqisi2
	subs	r3, r3, #48
	uxtb	r0, r3
	cmp	r0, #1
	bls	.L34
.L40:
	mov	r0, #-1
	b	.L30
.L34:
	adds	r2, r2, #1
	cmp	r1, r2
	bne	.L40
	adds	r1, r1, #1
	uxth	r0, r3
	str	r1, [r4]
.L30:
	pop	{r4, pc}
.L36:
	movs	r0, #0
	b	.L30
	.size	get_ldnumber, .-get_ldnumber
	.section	.text.validate,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	validate, %function
validate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L42
.L44:
	movs	r0, #9
	movs	r3, #0
.L43:
	str	r3, [r5]
	pop	{r3, r4, r5, pc}
.L42:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L44
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L44
	ldrh	r1, [r0, #4]
	ldrh	r2, [r3, #6]
	cmp	r1, r2
	bne	.L44
	ldrb	r0, [r3, #1]	@ zero_extendqisi2
	bl	disk_status
	ands	r0, r0, #1
	bne	.L44
	ldr	r3, [r4]
	b	.L43
	.size	validate, .-validate
	.section	.text.sync_window,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sync_window, %function
sync_window:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldrb	r3, [r0, #3]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L52
.L54:
	movs	r0, #0
.L53:
	pop	{r4, r5, r6, r7, r8, pc}
.L52:
	ldr	r7, .L58
	ldr	r6, [r0, #52]
	ldr	r3, [r7]
	add	r8, r0, #56
	adds	r3, r3, #1
	str	r3, [r7]
	ldrb	r0, [r0, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r2, r6
	mov	r1, r8
	bl	disk_write
	cbnz	r0, .L57
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #32]
	strb	r0, [r4, #3]
	subs	r3, r6, r3
	cmp	r3, r2
	bcs	.L54
	ldrb	r5, [r4, #2]	@ zero_extendqisi2
.L55:
	cmp	r5, #1
	bls	.L54
	ldr	r3, [r4, #32]
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	add	r6, r6, r3
	ldr	r3, [r7]
	adds	r3, r3, #1
	str	r3, [r7]
	mov	r2, r6
	movs	r3, #1
	mov	r1, r8
	subs	r5, r5, #1
	bl	disk_write
	uxth	r5, r5
	b	.L55
.L57:
	movs	r0, #1
	b	.L53
.L59:
	.align	2
.L58:
	.word	WriteCnt
	.size	sync_window, .-sync_window
	.section	.text.xname_sum,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	xname_sum, %function
xname_sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r4, #0
.L61:
	ldrh	r0, [r5], #2
	cbnz	r0, .L62
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L62:
	bl	ff_wtoupper
	lsrs	r2, r4, #1
	add	r2, r2, r4, lsl #15
	uxtb	r3, r0
	uxtah	r2, r3, r2
	uxth	r2, r2
	lsrs	r3, r0, #8
	add	r3, r3, r2, lsr #1
	add	r3, r3, r2, lsl #15
	uxth	r4, r3
	b	.L61
	.size	xname_sum, .-xname_sum
	.section	.text.st_clust,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st_clust, %function
st_clust:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ubfx	r3, r2, #8, #8
	strb	r2, [r1, #26]
	strb	r3, [r1, #27]
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #3
	itttt	eq
	lsreq	r2, r2, #16
	strbeq	r2, [r1, #20]
	lsreq	r2, r2, #8
	strbeq	r2, [r1, #21]
	bx	lr
	.size	st_clust, .-st_clust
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
	.section	.text.find_bitmap,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	find_bitmap, %function
find_bitmap:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #28]
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	subs	r3, r3, #2
	subs	r5, r1, #2
	cmp	r3, r5
	it	ls
	movls	r5, #0
	mov	r6, r0
	mov	r9, r2
	mov	r7, r5
	mov	r4, r5
	mov	r8, #0
	mov	r10, #1
.L77:
	ldr	r1, [r6, #48]
	mov	r0, r6
	add	r1, r1, r4, lsr #12
	bl	move_window
	cbnz	r0, .L78
	ldr	r2, [r6, #28]
	and	r3, r4, #7
	lsl	r3, r10, r3
	ubfx	r1, r4, #3, #9
	uxtb	r3, r3
	subs	r2, r2, #2
.L73:
	adds	r0, r6, r1
	adds	r4, r4, #1
	ldrb	r0, [r0, #56]	@ zero_extendqisi2
	cmp	r2, r4
	and	r0, r0, r3
	itete	hi
	lslhi	r3, r3, #1
	movls	r3, #0
	uxtbhi	r3, r3
	movls	r4, r3
	it	ls
	movls	r1, #512
	cbnz	r0, .L80
	add	r8, r8, #1
	cmp	r8, r9
	bne	.L75
	adds	r0, r7, #2
.L70:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L80:
	mov	r7, r4
	mov	r8, #0
.L75:
	cmp	r5, r4
	beq	.L81
	cmp	r3, #0
	bne	.L73
	adds	r1, r1, #1
	uxth	r1, r1
	cmp	r1, #512
	bcs	.L77
	movs	r3, #1
	b	.L73
.L78:
	mov	r0, #-1
	b	.L70
.L81:
	movs	r0, #0
	b	.L70
	.size	find_bitmap, .-find_bitmap
	.section	.text.change_bitmap,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	change_bitmap, %function
change_bitmap:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #2
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, [r0, #48]
	and	r4, r1, #7
	mov	r10, #1
	lsl	r4, r10, r4
	mov	r5, r0
	mov	r7, r2
	mov	r8, r3
	add	r6, r6, r1, lsr #12
	ubfx	r9, r1, #3, #9
	uxtb	r4, r4
.L87:
	mov	r1, r6
	mov	r0, r5
	adds	r6, r6, #1
	bl	move_window
	cbz	r0, .L85
	movs	r0, #1
.L84:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L90:
	mov	r9, r3
.L85:
	add	r2, r5, r9
	ldrb	r3, [r2, #56]	@ zero_extendqisi2
	tst	r3, r4
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	cmp	r1, r8
	beq	.L89
	eors	r3, r3, r4
	subs	r7, r7, #1
	strb	r3, [r2, #56]
	strb	r10, [r5, #3]
	beq	.L84
	lsls	r4, r4, #1
	ands	r4, r4, #255
	bne	.L85
	add	r3, r9, #1
	uxth	r3, r3
	cmp	r3, #512
	mov	r4, #1
	mov	r9, #0
	bne	.L90
	b	.L87
.L89:
	movs	r0, #2
	b	.L84
	.size	change_bitmap, .-change_bitmap
	.section	.text.get_fat_any,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_fat_any, %function
get_fat_any:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	bls	.L112
	ldr	r6, [r0]
	ldr	r3, [r6, #28]
	cmp	r3, r1
	bls	.L112
	ldrb	r3, [r6]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #3
	bhi	.L112
	tbb	[pc, r3]
.L98:
	.byte	(.L101-.L98)/2
	.byte	(.L100-.L98)/2
	.byte	(.L99-.L98)/2
	.byte	(.L97-.L98)/2
	.p2align 1
.L101:
	ubfx	r1, r1, #1, #15
	uxtah	r1, r1, r4
	ldr	r3, [r6, #40]
	uxth	r5, r1
	ubfx	r1, r1, #9, #7
	add	r1, r1, r3
	mov	r0, r6
	bl	move_window
	cbz	r0, .L102
.L103:
	mov	r0, #-1
.L95:
	pop	{r3, r4, r5, r6, r7, pc}
.L102:
	adds	r1, r5, #1
	ldr	r3, [r6, #40]
	ubfx	r5, r5, #0, #9
	uxth	r7, r1
	add	r5, r5, r6
	ubfx	r1, r1, #9, #7
	add	r1, r1, r3
	mov	r0, r6
	ldrb	r5, [r5, #56]	@ zero_extendqisi2
	bl	move_window
	cmp	r0, #0
	bne	.L103
	ubfx	r7, r7, #0, #9
	add	r7, r7, r6
	ldrb	r3, [r7, #56]	@ zero_extendqisi2
	orr	r0, r5, r3, lsl #8
	sxth	r0, r0
	lsls	r3, r4, #31
	ite	mi
	ubfxmi	r0, r0, #4, #12
	ubfxpl	r0, r0, #0, #12
	b	.L95
.L100:
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #8
	bl	move_window
	cmp	r0, #0
	bne	.L103
	lsls	r4, r4, #1
	and	r4, r4, #510
	add	r4, r4, r6
	ldrh	r0, [r4, #56]	@ unaligned
	b	.L95
.L99:
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L103
	lsls	r4, r4, #2
	and	r4, r4, #508
	add	r4, r4, r6
	ldr	r0, [r4, #56]	@ unaligned
	bic	r0, r0, #-268435456
	b	.L95
.L97:
	ldrd	r3, r1, [r0, #16]
	orrs	r2, r3, r1
	beq	.L112
	ldrb	r5, [r0, #7]	@ zero_extendqisi2
	ldr	r2, [r0, #8]
	ldrh	r7, [r6, #10]
	cmp	r5, #2
	sub	r2, r4, r2
	bne	.L105
	subs	r3, r3, #1
	adc	r1, r1, #-1
	lsrs	r3, r3, #9
	orr	r3, r3, r1, lsl #23
	udiv	r3, r3, r7
	cmp	r2, r3
	bhi	.L112
	beq	.L114
.L107:
	adds	r0, r4, #1
	b	.L95
.L105:
	cmp	r5, #3
	bne	.L106
	ldr	r3, [r0, #24]
	cmp	r3, r2
	bhi	.L107
.L106:
	ldr	r3, [r0, #28]
	cbnz	r3, .L114
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L103
	lsls	r4, r4, #2
	and	r4, r4, #508
	add	r6, r6, r4
	ldr	r0, [r6, #56]	@ unaligned
	bic	r0, r0, #-2147483648
	b	.L95
.L112:
	movs	r0, #1
	b	.L95
.L114:
	mvn	r0, #-2147483648
	b	.L95
	.size	get_fat_any, .-get_fat_any
	.section	.text.get_fat,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_fat, %function
get_fat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r3, [r0]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #3
	bne	.L116
	cmp	r1, #1
	bls	.L116
	ldr	r2, [r3, #28]
	cmp	r2, r1
	bls	.L116
	ldr	r2, [r3, #40]
	ldr	r4, [r3, #52]
	add	r2, r2, r1, lsr #7
	cmp	r4, r2
	beq	.L119
.L116:
	ldr	r4, [sp], #4
	b	get_fat_any
.L119:
	lsls	r1, r1, #2
	and	r1, r1, #508
	add	r3, r3, r1
	ldr	r4, [sp], #4
	ldr	r0, [r3, #56]	@ unaligned
	bic	r0, r0, #-268435456
	bx	lr
	.size	get_fat, .-get_fat
	.section	.text.dir_sdi,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_sdi, %function
dir_sdi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r6, [r0]
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	ite	eq
	moveq	r2, #268435456
	movne	r2, #2097152
	cmp	r2, r1
	mov	r7, r0
	mov	r4, r1
	bhi	.L122
.L124:
	movs	r0, #2
.L123:
	pop	{r4, r5, r6, r7, r8, pc}
.L122:
	lsls	r2, r1, #27
	bne	.L124
	ldr	r5, [r0, #8]
	str	r1, [r0, #48]
	cbnz	r5, .L133
	cmp	r3, #2
	bhi	.L126
.L128:
	ldrh	r3, [r6, #8]
	cmp	r3, r4, lsr #5
	bls	.L124
	ldr	r0, [r6, #44]
.L129:
	strd	r5, r0, [r7, #52]
	cmp	r0, #0
	beq	.L124
	add	r0, r0, r4, lsr #9
	adds	r6, r6, #56
	ubfx	r4, r4, #0, #9
	add	r6, r6, r4
	str	r0, [r7, #56]
	str	r6, [r7, #60]
	movs	r0, #0
	b	.L123
.L126:
	ldr	r3, [r6, #44]
	strb	r5, [r0, #7]
	cmp	r3, #0
	beq	.L128
.L125:
	ldrh	r8, [r6, #10]
	mov	r5, r3
	lsl	r8, r8, #9
.L130:
	cmp	r4, r8
	mov	r1, r5
	bcs	.L131
	mov	r0, r6
	bl	clust2sect
	b	.L129
.L133:
	mov	r3, r5
	b	.L125
.L131:
	mov	r0, r7
	bl	get_fat
	adds	r3, r0, #1
	mov	r5, r0
	beq	.L134
	cmp	r0, #1
	bls	.L124
	ldr	r3, [r6, #28]
	cmp	r3, r0
	bls	.L124
	sub	r4, r4, r8
	b	.L130
.L134:
	movs	r0, #1
	b	.L123
	.size	dir_sdi, .-dir_sdi
	.section	.rodata.check_fs.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\353v\220EXFAT   \000"
	.section	.text.check_fs,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	check_fs, %function
check_fs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, lr}
	strb	r3, [r0, #3]
	mov	r3, #-1
	str	r3, [r0, #52]
	mov	r4, r0
	bl	move_window
	cbnz	r0, .L146
	ldrh	r2, [r4, #566]	@ unaligned
	movw	r3, #43605
	cmp	r2, r3
	bne	.L147
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cmp	r3, #233
	beq	.L144
	ldr	r3, [r4, #56]
	ldr	r2, .L152
	and	r3, r3, #16711935
	cmp	r3, r2
	bne	.L145
.L144:
	ldr	r3, [r4, #110]	@ unaligned
	ldr	r2, .L152+4
	bic	r3, r3, #-16777216
	cmp	r3, r2
	beq	.L143
	ldr	r2, [r4, #138]	@ unaligned
	ldr	r3, .L152+8
	cmp	r2, r3
	beq	.L143
.L145:
	ldr	r1, .L152+12
	movs	r2, #11
	add	r0, r4, #56
	bl	memcmp
	cmp	r0, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #2
.L143:
	pop	{r4, pc}
.L146:
	movs	r0, #4
	b	.L143
.L147:
	movs	r0, #3
	b	.L143
.L153:
	.align	2
.L152:
	.word	9437419
	.word	5521734
	.word	861159750
	.word	.LC0
	.size	check_fs, .-check_fs
	.section	.text.find_volume,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	find_volume, %function
find_volume:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r3, #0
	sub	sp, sp, #20
	str	r3, [r1]
	mov	r7, r1
	mov	r6, r2
	bl	get_ldnumber
	subs	r5, r0, #0
	blt	.L189
	ldr	r3, .L231
	ldr	r4, [r3, r5, lsl #2]
	cmp	r4, #0
	beq	.L190
	str	r4, [r7]
	ldrb	r3, [r4]	@ zero_extendqisi2
	and	r6, r6, #254
	cbz	r3, .L156
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	bl	disk_status
	lsls	r7, r0, #31
	bmi	.L156
	cbz	r6, .L157
	lsls	r0, r0, #29
	bmi	.L158
.L157:
	movs	r0, #0
.L226:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L158:
	movs	r0, #10
	b	.L226
.L156:
	movs	r3, #0
	uxtb	r0, r5
	strb	r3, [r4]
	strb	r0, [r4, #1]
	bl	disk_initialize
	lsls	r1, r0, #31
	bmi	.L191
	cbz	r6, .L159
	lsls	r2, r0, #29
	bmi	.L158
.L159:
	movs	r1, #0
	mov	r0, r4
	bl	check_fs
	cmp	r0, #2
	bne	.L160
	mov	r7, sp
	add	r3, r4, #502
	addw	r0, r4, #566
	mov	r1, r7
.L162:
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cbz	r2, .L161
	ldr	r2, [r3, #8]	@ unaligned
.L161:
	str	r2, [r1], #4
	adds	r3, r3, #16
	cmp	r3, r0
	bne	.L162
	movs	r6, #0
.L165:
	ldr	r5, [r7], #4
	cmp	r5, #0
	beq	.L193
	mov	r1, r5
	mov	r0, r4
	bl	check_fs
	cmp	r0, #1
	bhi	.L163
.L164:
	ldr	r2, .L231+4
	ldr	r3, [r2]
	cmp	r0, #1
	add	r3, r3, #1
	str	r3, [r2]
	bne	.L168
	add	r2, r4, #66
	movs	r3, #11
.L169:
	ldrb	r7, [r2, #1]!	@ zero_extendqisi2
	cmp	r7, #0
	bne	.L172
	adds	r3, r3, #1
	cmp	r3, #64
	bne	.L169
	ldrh	r3, [r4, #160]	@ unaligned
	cmp	r3, #256
	bne	.L172
	ldrb	r3, [r4, #164]	@ zero_extendqisi2
	cmp	r3, #9
	bne	.L172
	add	r0, r4, #128
	bl	ld_qword
	mov	r3, #-1
	adds	r0, r5, r0
	adc	r1, r1, #0
	cmp	r3, r0
	sbcs	r3, r7, r1
	bcc	.L172
	ldr	r3, [r4, #140]	@ unaligned
	str	r3, [r4, #32]
	ldrb	r3, [r4, #166]	@ zero_extendqisi2
	strb	r3, [r4, #2]
	cmp	r3, #1
	bne	.L172
	ldrb	r2, [r4, #165]	@ zero_extendqisi2
	lsls	r3, r3, r2
	uxth	r2, r3
	strh	r2, [r4, #10]	@ movhi
	cmp	r2, #0
	beq	.L172
	ldr	r2, [r4, #148]	@ unaligned
	ldr	r6, .L231+8
	cmp	r2, r6
	bhi	.L172
	adds	r6, r2, #2
	str	r6, [r4, #28]
	ldr	r6, [r4, #144]	@ unaligned
	ldr	ip, [r4, #136]	@ unaligned
	str	r5, [r4, #36]
	uxth	r3, r3
	add	r6, r6, r5
	muls	r3, r2, r3
	adds	r3, r3, r6
	adc	r2, r7, r7
	cmp	r0, r3
	add	r5, r5, ip
	sbcs	r2, r1, r2
	str	r6, [r4, #48]
	str	r5, [r4, #40]
	bcc	.L172
	ldr	r1, [r4, #152]	@ unaligned
	str	r1, [r4, #44]
	mov	r0, r4
	bl	clust2sect
	mov	r1, r0
	mov	r0, r4
	bl	move_window
	cbnz	r0, .L173
	add	r3, r4, #76
	movs	r2, #0
.L176:
	ldrb	r1, [r3, #-20]	@ zero_extendqisi2
	cmp	r1, #129
	bne	.L174
	ldr	r1, [r3]	@ unaligned
	cmp	r1, #2
	beq	.L175
.L174:
	adds	r2, r2, #32
	cmp	r2, #512
	add	r3, r3, #32
	bne	.L176
	b	.L172
.L193:
	movs	r0, #3
.L163:
	adds	r6, r6, #1
	uxth	r6, r6
	cmp	r6, #4
	bne	.L165
	cmp	r0, #4
	bne	.L172
	b	.L173
.L160:
	cmp	r0, #4
	bne	.L167
.L173:
	movs	r0, #1
	b	.L226
.L167:
	cmp	r0, #1
	bls	.L194
.L172:
	movs	r0, #13
	b	.L226
.L194:
	movs	r5, #0
	b	.L164
.L175:
	mov	r3, #-1
	strd	r3, r3, [r4, #20]
	movs	r7, #4
.L177:
	ldr	r2, .L231+12
	strb	r7, [r4]
	ldrh	r3, [r2]
	adds	r3, r3, #1
	uxth	r3, r3
	strh	r3, [r2]	@ movhi
	strh	r3, [r4, #6]	@ movhi
	b	.L157
.L168:
	ldrh	r3, [r4, #67]	@ unaligned
	cmp	r3, #512
	bne	.L172
	ldrh	r6, [r4, #78]	@ unaligned
	cbnz	r6, .L178
	ldr	r6, [r4, #92]	@ unaligned
.L178:
	ldrb	r0, [r4, #72]	@ zero_extendqisi2
	str	r6, [r4, #32]
	subs	r3, r0, #1
	cmp	r3, #1
	strb	r0, [r4, #2]
	bhi	.L172
	ldrb	ip, [r4, #69]	@ zero_extendqisi2
	strh	ip, [r4, #10]	@ movhi
	cmp	ip, #0
	beq	.L172
	add	r3, ip, #-1
	tst	r3, ip
	bne	.L172
	ldrh	r7, [r4, #73]	@ unaligned
	strh	r7, [r4, #8]	@ movhi
	lsls	r3, r7, #28
	bne	.L172
	ldrh	r3, [r4, #75]	@ unaligned
	cbnz	r3, .L179
	ldr	r3, [r4, #88]	@ unaligned
.L179:
	ldrh	r2, [r4, #70]	@ unaligned
	cmp	r2, #0
	beq	.L172
	muls	r0, r6, r0
	add	r1, r2, r7, lsr #4
	add	r1, r1, r0
	cmp	r3, r1
	bcc	.L172
	subs	r3, r3, r1
	cmp	r3, ip
	udiv	lr, r3, ip
	bcc	.L172
	movw	ip, #65525
	cmp	lr, ip
	add	r3, lr, #2
	add	r2, r2, r5
	add	r1, r1, r5
	bls	.L180
	strd	r5, r2, [r4, #36]
	ldrh	r2, [r4, #98]	@ unaligned
	str	r3, [r4, #28]
	orrs	r2, r2, r7
	str	r1, [r4, #48]
	bne	.L172
	ldr	r2, [r4, #100]	@ unaligned
	lsls	r3, r3, #2
	movs	r7, #3
.L185:
	addw	r3, r3, #511
	cmp	r6, r3, lsr #9
	str	r2, [r4, #44]
	bcc	.L172
	mov	r3, #-1
	strd	r3, r3, [r4, #20]
	cmp	r7, #3
	mov	r3, #128
	strb	r3, [r4, #4]
	bne	.L177
	ldrh	r3, [r4, #104]	@ unaligned
	cmp	r3, #1
	bne	.L177
	adds	r1, r5, #1
	mov	r0, r4
	bl	move_window
	cmp	r0, #0
	bne	.L177
	ldrh	r2, [r4, #566]	@ unaligned
	strb	r0, [r4, #4]
	movw	r3, #43605
	cmp	r2, r3
	bne	.L177
	ldr	r2, [r4, #56]	@ unaligned
	ldr	r3, .L231+16
	cmp	r2, r3
	bne	.L177
	add	r3, r3, #534773760
	ldr	r2, [r4, #540]	@ unaligned
	add	r3, r3, #8192
	adds	r3, r3, #32
	cmp	r2, r3
	itttt	eq
	ldreq	r3, [r4, #544]	@ unaligned
	streq	r3, [r4, #24]
	ldreq	r3, [r4, #548]	@ unaligned
	streq	r3, [r4, #20]
	b	.L177
.L180:
	movw	ip, #4085
	cmp	lr, ip
	strd	r5, r2, [r4, #36]
	str	r3, [r4, #28]
	str	r1, [r4, #48]
	bls	.L182
	cmp	r7, #0
	beq	.L172
	add	r2, r2, r0
	lsls	r3, r3, #1
	movs	r7, #2
	b	.L185
.L232:
	.align	2
.L231:
	.word	FatFs
	.word	DirRev
	.word	2147483645
	.word	Fsid
	.word	1096897106
.L182:
	cmp	r7, #0
	beq	.L172
	add	r1, r3, r3, lsl #1
	and	r3, r3, #1
	add	r2, r2, r0
	add	r3, r3, r1, lsr #1
	movs	r7, #1
	b	.L185
.L189:
	movs	r0, #11
	b	.L226
.L190:
	movs	r0, #12
	b	.L226
.L191:
	movs	r0, #3
	b	.L226
	.size	find_volume, .-find_volume
	.section	.text.put_fat,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	put_fat, %function
put_fat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	mov	r4, r1
	mov	r6, r2
	bls	.L247
	ldr	r3, [r0, #28]
	cmp	r3, r1
	bls	.L247
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L235
	bhi	.L236
	cmp	r3, #1
	beq	.L237
.L247:
	movs	r0, #2
	b	.L234
.L236:
	subs	r3, r3, #3
	cmp	r3, #1
	bhi	.L247
	ldr	r1, [r0, #40]
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L234
	ldrb	r2, [r5]	@ zero_extendqisi2
	lsls	r4, r4, #2
	add	r3, r5, #56
	and	r4, r4, #508
	cmp	r2, #4
	add	r0, r3, r4
	itttt	ne
	ldrne	r3, [r3, r4]	@ unaligned
	bicne	r6, r6, #-268435456
	andne	r3, r3, #-268435456
	orrne	r6, r6, r3
	mov	r1, r6
	bl	st_dword
	b	.L243
.L237:
	ubfx	r1, r1, #1, #15
	uxtah	r1, r1, r4
	ldr	r3, [r0, #40]
	uxth	r9, r1
	ubfx	r1, r1, #9, #7
	add	r1, r1, r3
	bl	move_window
	cbnz	r0, .L234
	add	r8, r5, #56
	add	r7, r9, #1
	ubfx	r9, r9, #0, #9
	ands	r4, r4, #1
	itttt	ne
	ldrbne	r2, [r8, r9]	@ zero_extendqisi2
	lslne	r3, r6, #4
	andne	r3, r3, #240
	andne	r2, r2, #15
	ite	ne
	orrne	r3, r3, r2
	uxtbeq	r3, r6
	strb	r3, [r8, r9]
	ldr	r1, [r5, #40]
	uxth	r7, r7
	movs	r3, #1
	strb	r3, [r5, #3]
	add	r1, r1, r7, lsr #9
	mov	r0, r5
	bl	move_window
	cbnz	r0, .L234
	ubfx	r7, r7, #0, #9
	cbz	r4, .L241
	ubfx	r6, r6, #4, #8
.L242:
	strb	r6, [r8, r7]
.L243:
	movs	r3, #1
	strb	r3, [r5, #3]
	movs	r0, #0
.L234:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L241:
	ldrb	r3, [r8, r7]	@ zero_extendqisi2
	ubfx	r6, r6, #8, #4
	bic	r3, r3, #15
	orrs	r6, r6, r3
	b	.L242
.L235:
	ldr	r1, [r0, #40]
	add	r1, r1, r4, lsr #8
	bl	move_window
	cmp	r0, #0
	bne	.L234
	lsls	r4, r4, #1
	add	r3, r5, #56
	and	r4, r4, #510
	adds	r2, r3, r4
	strb	r6, [r3, r4]
	ubfx	r6, r6, #8, #8
	strb	r6, [r2, #1]
	b	.L243
	.size	put_fat, .-put_fat
	.section	.text.fill_last_frag,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	fill_last_frag, %function
fill_last_frag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	mov	r7, r2
.L253:
	ldr	r3, [r4, #28]
	cbnz	r3, .L256
	mov	r0, r3
.L255:
	pop	{r3, r4, r5, r6, r7, pc}
.L256:
	cmp	r3, #1
	sub	r5, r6, r3
	ite	ne
	addne	r2, r5, #2
	moveq	r2, r7
	ldr	r0, [r4]
	adds	r1, r5, #1
	bl	put_fat
	cmp	r0, #0
	bne	.L255
	ldr	r3, [r4, #28]
	subs	r3, r3, #1
	str	r3, [r4, #28]
	b	.L253
	.size	fill_last_frag, .-fill_last_frag
	.section	.text.fill_first_frag,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	fill_first_frag, %function
fill_first_frag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0, #7]	@ zero_extendqisi2
	cmp	r3, #3
	mov	r4, r0
	beq	.L259
.L263:
	movs	r0, #0
.L260:
	pop	{r4, r5, r6, pc}
.L259:
	ldr	r1, [r0, #8]
	ldr	r3, [r0, #24]
	adds	r5, r1, r3
.L261:
	cmp	r1, r5
	bne	.L262
	movs	r3, #0
	strb	r3, [r4, #7]
	b	.L263
.L262:
	adds	r6, r1, #1
	ldr	r0, [r4]
	mov	r2, r6
	bl	put_fat
	cmp	r0, #0
	bne	.L260
	mov	r1, r6
	b	.L261
	.size	fill_first_frag, .-fill_first_frag
	.section	.text.create_chain,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	create_chain, %function
create_chain:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, [r0]
	mov	r6, r0
	mov	r8, r1
	cbnz	r1, .L265
	ldr	r7, [r5, #20]
	cbz	r7, .L287
	ldr	r3, [r5, #28]
	cmp	r3, r7
	it	ls
	movls	r7, #1
.L266:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L288
	movs	r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	find_bitmap
	subs	r3, r0, #1
	adds	r3, r3, #3
	mov	r4, r0
	bhi	.L264
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r5
	bl	change_bitmap
	cmp	r0, #2
	beq	.L271
	cmp	r0, #1
	beq	.L269
	cmp	r8, #0
	bne	.L272
	movs	r3, #2
	strb	r3, [r6, #7]
.L273:
	cbnz	r0, .L271
	b	.L279
.L265:
	bl	get_fat
	cmp	r0, #1
	mov	r4, r0
	bhi	.L267
.L271:
	movs	r4, #1
.L264:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L267:
	adds	r3, r0, #1
	beq	.L269
	ldr	r3, [r5, #28]
	cmp	r3, r0
	bhi	.L264
	mov	r7, r8
	b	.L266
.L287:
	movs	r7, #1
	b	.L266
.L272:
	ldrb	r3, [r6, #7]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L274
	adds	r3, r7, #1
	cmp	r3, r4
	beq	.L273
	ldr	r3, [r6, #8]
	subs	r3, r7, r3
	str	r3, [r6, #24]
	movs	r3, #3
	strb	r3, [r6, #7]
.L274:
	add	r2, r8, #1
	cmp	r2, r4
	ldr	r3, [r6, #28]
	bne	.L315
	cbz	r3, .L289
	adds	r3, r3, #1
.L275:
	str	r3, [r6, #28]
	b	.L273
.L289:
	movs	r3, #2
	b	.L275
.L315:
	cbnz	r3, .L277
	movs	r3, #1
	str	r3, [r6, #28]
.L277:
	mov	r2, r4
	mov	r1, r8
	mov	r0, r6
	bl	fill_last_frag
	cmp	r0, #0
	bne	.L278
	movs	r3, #1
	str	r3, [r6, #28]
.L279:
	ldrd	r3, r2, [r5, #24]
	subs	r2, r2, #2
	cmp	r3, r2
	itt	ls
	addls	r3, r3, #-1
	strls	r3, [r5, #24]
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	str	r4, [r5, #20]
	orr	r3, r3, #1
	strb	r3, [r5, #4]
	b	.L264
.L288:
	mov	r4, r7
.L270:
	ldr	r3, [r5, #28]
	adds	r1, r4, #1
	cmp	r3, r1
	bhi	.L280
	cmp	r7, #1
	bne	.L290
.L282:
	movs	r4, #0
	b	.L264
.L290:
	movs	r1, #2
.L280:
	mov	r2, r7
	mov	r0, r5
	bl	skip_used_clusters
	mov	r4, r0
	mov	r1, r0
	mov	r0, r6
	bl	get_fat
	cbz	r0, .L281
	cmp	r0, #1
	beq	.L271
	adds	r0, r0, #1
	beq	.L269
	cmp	r7, r4
	bne	.L270
	b	.L282
.L281:
	mov	r2, #-1
	mov	r1, r4
	mov	r0, r5
	bl	put_fat
	cbnz	r0, .L278
	cmp	r8, #0
	beq	.L279
	mov	r2, r4
	mov	r1, r8
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L279
.L278:
	cmp	r0, #1
	bne	.L271
.L269:
	mov	r4, #-1
	b	.L264
	.size	create_chain, .-create_chain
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
	.section	.text.dir_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_alloc, %function
dir_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	movs	r1, #0
	ldr	r7, [r0]
	mov	r5, r0
	bl	dir_sdi
	cbnz	r0, .L348
	mov	r4, r0
.L353:
	ldr	r1, [r5, #56]
	mov	r0, r7
	bl	move_window
	cbnz	r0, .L348
	ldrb	r2, [r7]	@ zero_extendqisi2
	ldr	r3, [r5, #60]
	cmp	r2, #4
	ldrb	r3, [r3]	@ zero_extendqisi2
	bne	.L349
	lsls	r3, r3, #24
	bpl	.L350
.L354:
	mov	r4, r0
.L351:
	movs	r1, #1
	mov	r0, r5
	bl	dir_next
	cmp	r0, #0
	beq	.L353
.L348:
	cmp	r0, #4
	it	eq
	moveq	r0, #7
	b	.L352
.L349:
	cmp	r3, #229
	beq	.L350
	cmp	r3, #0
	bne	.L354
.L350:
	adds	r4, r4, #1
	uxth	r4, r4
	cmp	r4, r6
	bne	.L351
.L352:
	ldr	r2, .L360
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, r6, r7, pc}
.L361:
	.align	2
.L360:
	.word	DirRev
	.size	dir_alloc, .-dir_alloc
	.section	.text.dir_remove,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_remove, %function
dir_remove:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #88]
	push	{r3, r4, r5, r6, r7, lr}
	adds	r3, r1, #1
	ldr	r5, [r0]
	ldr	r6, [r0, #48]
	mov	r4, r0
	bne	.L363
.L365:
	movs	r7, #1
.L364:
	ldr	r1, [r4, #56]
	mov	r0, r5
	bl	move_window
	cbnz	r0, .L367
	ldrb	r3, [r5]	@ zero_extendqisi2
	ldr	r2, [r4, #60]
	cmp	r3, #4
	itet	eq
	ldrbeq	r3, [r2]	@ zero_extendqisi2
	movne	r3, #229
	andeq	r3, r3, #127
	strb	r3, [r2]
	strb	r7, [r5, #3]
	ldr	r3, [r4, #48]
	cmp	r3, r6
	bcs	.L366
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L364
.L367:
	cmp	r0, #4
	it	eq
	moveq	r0, #2
	b	.L366
.L363:
	bl	dir_sdi
	cmp	r0, #0
	beq	.L365
.L366:
	ldr	r2, .L375
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, r6, r7, pc}
.L376:
	.align	2
.L375:
	.word	DirRev
	.size	dir_remove, .-dir_remove
	.section	.text.load_xdir,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	load_xdir, %function
load_xdir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	ldr	r0, [r0]
	ldr	r1, [r6, #56]
	ldr	r7, [r0, #16]
	bl	move_window
	mov	r4, r0
	cbnz	r0, .L378
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #133
	beq	.L379
.L380:
	movs	r4, #2
.L378:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L379:
	movs	r2, #32
	mov	r0, r7
	bl	memcpy
	ldrb	r8, [r7, #1]	@ zero_extendqisi2
	add	r8, r8, #1
	lsl	r8, r8, #5
	sub	r3, r8, #96
	uxth	r3, r3
	cmp	r3, #512
	bhi	.L380
	mov	r1, r4
	mov	r0, r6
	bl	dir_next
	mov	r4, r0
	cmp	r0, #0
	bne	.L378
	ldr	r1, [r6, #56]
	ldr	r0, [r6]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L378
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #192
	bne	.L380
	movs	r2, #32
	adds	r0, r7, r2
	bl	memcpy
	ldrb	r3, [r7, #35]	@ zero_extendqisi2
	movs	r2, #15
	adds	r3, r3, #44
	udiv	r3, r3, r2
	cmp	r8, r3, lsl #5
	bcc	.L380
	add	r9, r7, #64
	movs	r5, #64
.L381:
	movs	r1, #0
	mov	r0, r6
	bl	dir_next
	mov	r4, r0
	cmp	r0, #0
	bne	.L378
	ldr	r1, [r6, #56]
	ldr	r0, [r6]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L378
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #193
	bne	.L380
	adds	r5, r5, #32
	mov	r0, r9
	movs	r2, #32
	uxth	r5, r5
	bl	memcpy
	cmp	r8, r5
	add	r9, r9, #32
	bhi	.L381
	mov	r0, r7
	bl	xdir_sum
	ldrh	r4, [r7, #2]	@ unaligned
	subs	r4, r4, r0
	it	ne
	movne	r4, #1
	lsls	r4, r4, #1
	b	.L378
	.size	load_xdir, .-load_xdir
	.section	.text.dir_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_read, %function
dir_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r5, #255
	ldr	r6, [r0]
	mov	r4, r0
	mov	r7, r1
	mov	r8, r5
	movs	r0, #4
.L384:
	ldr	r1, [r4, #56]
	cbnz	r1, .L404
	cbz	r0, .L403
.L422:
	movs	r0, #4
	b	.L390
.L404:
	mov	r0, r6
	bl	move_window
	cmp	r0, #0
	bne	.L390
	ldr	r0, [r4, #60]
	ldrb	r1, [r0]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L422
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L386
	cbz	r7, .L387
	cmp	r1, #131
	bne	.L389
.L403:
	movs	r0, #0
.L421:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L387:
	cmp	r1, #133
	bne	.L389
	ldr	r3, [r4, #48]
	str	r3, [r4, #88]
	mov	r0, r4
	bl	load_xdir
	cmp	r0, #0
	bne	.L390
	ldr	r3, [r6, #16]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	and	r3, r3, #63
	strb	r3, [r4, #6]
	b	.L403
.L386:
	ldrb	r3, [r0, #11]	@ zero_extendqisi2
	cmp	r1, #229
	and	r3, r3, #63
	strb	r3, [r4, #6]
	beq	.L410
	cmp	r1, #46
	beq	.L410
	bic	r2, r3, #32
	sub	ip, r2, #8
	rsbs	r2, ip, #0
	adc	r2, r2, ip
	cmp	r2, r7
	bne	.L410
	cmp	r3, #15
	bne	.L392
	lsls	r3, r1, #25
	bpl	.L393
	ldr	r3, [r4, #48]
	ldrb	r5, [r0, #13]	@ zero_extendqisi2
	str	r3, [r4, #88]
	and	r1, r1, #191
.L394:
	ldrb	r3, [r0, #13]	@ zero_extendqisi2
	cmp	r3, r5
	bne	.L410
	ldrh	ip, [r0, #26]	@ unaligned
	cmp	ip, #0
	bne	.L410
	ldrb	r2, [r0]	@ zero_extendqisi2
	ldr	lr, [r6, #12]
	ldr	r9, .L423
	bic	r2, r2, #64
	subs	r2, r2, #1
	add	r3, r2, r2, lsl #1
	add	r2, r2, r3, lsl #2
	uxth	r3, r2
	mov	r8, #1
	movw	r10, #65535
.L399:
	ldrb	r2, [r9], #1	@ zero_extendqisi2
	ldrh	r2, [r0, r2]	@ unaligned
	cmp	r8, #0
	beq	.L396
	cmp	r3, #254
	bhi	.L410
	add	fp, r3, #1
	strh	r2, [lr, r3, lsl #1]	@ movhi
	mov	r8, r2
	uxth	r3, fp
.L397:
	add	ip, ip, #1
	uxth	ip, ip
	cmp	ip, #13
	bne	.L399
	ldrb	r2, [r0]	@ zero_extendqisi2
	lsls	r2, r2, #25
	bpl	.L400
	cmp	r3, #254
	bhi	.L410
	movs	r2, #0
	strh	r2, [lr, r3, lsl #1]	@ movhi
.L400:
	subs	r3, r1, #1
	uxtb	r8, r3
.L389:
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L384
.L390:
	movs	r3, #0
	str	r3, [r4, #56]
	b	.L421
.L393:
	cmp	r8, r1
	beq	.L394
.L410:
	mov	r8, #255
	b	.L389
.L396:
	cmp	r2, r10
	beq	.L397
	b	.L410
.L392:
	cmp	r8, #0
	bne	.L402
	bl	sum_sfn
	cmp	r0, r5
	beq	.L403
.L402:
	mov	r3, #-1
	str	r3, [r4, #88]
	b	.L403
.L424:
	.align	2
.L423:
	.word	LfnOfs
	.size	dir_read, .-dir_read
	.section	.text.store_xdir,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	store_xdir, %function
store_xdir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r6, [r3, #16]
	mov	r5, r0
	mov	r0, r6
	bl	xdir_sum
	strb	r0, [r6, #2]
	lsrs	r0, r0, #8
	strb	r0, [r6, #3]
	ldr	r1, [r5, #88]
	ldrb	r7, [r6, #1]	@ zero_extendqisi2
	mov	r0, r5
	bl	dir_sdi
	add	r7, r6, r7, lsl #5
	mov	r4, r0
	mov	r8, #1
.L426:
	cbz	r4, .L428
.L427:
	cmp	r4, #2
	it	cs
	movcs	r4, #2
	uxtb	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L428:
	ldr	r1, [r5, #56]
	ldr	r0, [r5]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L427
	ldr	r0, [r5, #60]
	movs	r2, #32
	mov	r1, r6
	bl	memcpy
	ldr	r3, [r5]
	cmp	r6, r7
	strb	r8, [r3, #3]
	beq	.L427
	mov	r1, r4
	mov	r0, r5
	bl	dir_next
	adds	r6, r6, #32
	mov	r4, r0
	b	.L426
	.size	store_xdir, .-store_xdir
	.section	.text.remove_chain,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	remove_chain, %function
remove_chain:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r5, [r0]
	mov	r6, r0
	mov	r4, r1
	mov	r7, r2
	bhi	.L430
.L432:
	movs	r0, #2
.L431:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L430:
	ldr	r3, [r5, #28]
	cmp	r3, r1
	bls	.L432
	cbnz	r2, .L433
.L436:
	mov	r9, r4
.L434:
	mov	r1, r4
	mov	r0, r6
	bl	get_fat
	mov	r8, r4
	mov	r4, r0
	cbnz	r0, .L437
.L447:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L439
	cmp	r7, #0
	bne	.L448
	strb	r7, [r6, #7]
.L439:
	movs	r0, #0
	b	.L431
.L433:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L435
	ldrb	r3, [r0, #7]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L436
.L435:
	mov	r2, #-1
	mov	r1, r7
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L436
	b	.L431
.L437:
	cmp	r0, #1
	beq	.L432
	adds	r3, r0, #1
	beq	.L449
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L440
.L443:
	ldrd	r3, r2, [r5, #24]
	subs	r2, r2, #2
	cmp	r3, r2
	bcc	.L441
.L442:
	add	r2, r8, #1
	cmp	r2, r4
	beq	.L444
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L445
.L446:
	mov	r9, r4
.L444:
	ldr	r3, [r5, #28]
	cmp	r3, r4
	bhi	.L434
	b	.L447
.L440:
	movs	r2, #0
	mov	r1, r8
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L443
	b	.L431
.L441:
	adds	r3, r3, #1
	str	r3, [r5, #24]
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r5, #4]
	b	.L442
.L445:
	movs	r3, #0
	sub	r2, r2, r9
	mov	r1, r9
	mov	r0, r5
	bl	change_bitmap
	cmp	r0, #0
	beq	.L446
	b	.L431
.L448:
	ldrb	r3, [r6, #7]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L439
	ldr	r3, [r6, #8]
	cmp	r3, r7
	bhi	.L439
	ldr	r2, [r6, #24]
	add	r3, r3, r2
	cmp	r3, r7
	bcc	.L439
	movs	r3, #2
	strb	r3, [r6, #7]
	b	.L439
.L449:
	movs	r0, #1
	b	.L431
	.size	remove_chain, .-remove_chain
	.section	.text.sync_fs,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sync_fs, %function
sync_fs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	bl	sync_window
	mov	r5, r0
	cmp	r0, #0
	bne	.L458
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L459
	ldrb	r7, [r4, #4]	@ zero_extendqisi2
	cmp	r7, #1
	bne	.L459
	add	r6, r4, #56
	mov	r1, r0
	mov	r2, #512
	mov	r0, r6
	bl	memset
	movs	r3, #85
	strb	r3, [r4, #566]
	movs	r3, #170
	strb	r3, [r4, #567]
	movs	r3, #82
	movs	r2, #65
	movs	r1, #114
	strb	r3, [r4, #56]
	strb	r3, [r4, #57]
	movs	r3, #97
	strb	r3, [r4, #58]
	strb	r2, [r4, #59]
	strb	r2, [r4, #542]
	strb	r3, [r4, #543]
	strb	r1, [r4, #540]
	strb	r1, [r4, #541]
	add	r0, r4, #544
	ldr	r1, [r4, #24]
	bl	st_dword
	ldr	r1, [r4, #20]
	add	r0, r4, #548
	bl	st_dword
	ldr	r3, .L460
	ldr	r2, [r4, #36]
	ldr	r1, [r3]
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	adds	r2, r2, #1
	adds	r1, r1, #1
	str	r1, [r3]
	str	r2, [r4, #52]
	mov	r3, r7
	mov	r1, r6
	bl	disk_write
	strb	r5, [r4, #4]
.L459:
	movs	r2, #0
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	mov	r1, r2
	bl	disk_ioctl
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L458:
	pop	{r3, r4, r5, r6, r7, pc}
.L461:
	.align	2
.L460:
	.word	WriteCnt
	.size	sync_fs, .-sync_fs
	.section	.text.get_fileinfo,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_fileinfo, %function
get_fileinfo:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r5, #0
	ldr	r6, [r0]
	strb	r5, [r1, #26]
	ldr	r3, [r0, #56]
	mov	r7, r0
	mov	r4, r1
	cbz	r3, .L462
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L464
	ldr	r7, [r6, #16]
	add	r8, r1, #25
	movs	r6, #64
.L465:
	ldrb	r2, [r7, #35]	@ zero_extendqisi2
	uxth	r3, r5
	cmp	r2, r3
	bhi	.L468
	cbnz	r3, .L469
.L467:
	movs	r3, #63
	strb	r3, [r4, #26]
	movs	r3, #1
.L469:
	add	r3, r3, r4
	movs	r2, #0
	strb	r2, [r3, #26]
	strb	r2, [r4, #13]
	ldrb	r3, [r7, #4]	@ zero_extendqisi2
	strb	r3, [r4, #12]
	lsls	r3, r3, #27
	bmi	.L489
	add	r0, r7, #56
	bl	ld_qword
.L470:
	strd	r0, r1, [r4]
	ldrh	r3, [r7, #12]	@ unaligned
	strh	r3, [r4, #10]	@ movhi
	ldrh	r3, [r7, #14]	@ unaligned
.L513:
	strh	r3, [r4, #8]	@ movhi
.L462:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L468:
	lsls	r2, r6, #27
	itt	eq
	addeq	r6, r6, #2
	uxtheq	r6, r6
	movs	r1, #0
	ldrh	r0, [r7, r6]	@ unaligned
	bl	ff_convert
	adds	r5, r5, #1
	cmp	r0, #0
	beq	.L467
	adds	r6, r6, #2
	strb	r0, [r8, #1]!
	uxth	r6, r6
	b	.L465
.L489:
	movs	r0, #0
	mov	r1, r0
	b	.L470
.L464:
	ldr	r3, [r0, #88]
	adds	r3, r3, #1
	beq	.L471
	add	r8, r1, #25
.L472:
	ldr	r3, [r6, #12]
	ldrh	r0, [r3, r5, lsl #1]
	cbnz	r0, .L474
	uxth	r0, r5
.L473:
	adds	r3, r4, r0
	movs	r2, #0
	strb	r2, [r3, #26]
.L471:
	ldr	r0, [r7, #60]
	ldrb	r1, [r4, #26]	@ zero_extendqisi2
	movs	r3, #0
	add	r8, r0, #-1
	mov	r5, r3
	mov	lr, #46
.L486:
	ldrb	r2, [r8, #1]!	@ zero_extendqisi2
	adds	r5, r5, #1
	cmp	r2, #32
	uxth	r5, r5
	beq	.L475
	cmp	r2, #5
	it	eq
	moveq	r2, #229
	cmp	r5, #9
	mov	r7, r3
	add	r6, r3, #1
	add	r9, r4, r3
	bne	.L477
	uxth	r7, r6
	uxtah	r6, r4, r6
	cbz	r1, .L478
	adds	r3, r3, #2
	strb	lr, [r9, #13]
	uxth	r3, r3
	strb	r2, [r6, #13]
	b	.L486
.L474:
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	beq	.L473
	adds	r5, r5, #1
	cmp	r5, #256
	beq	.L490
	strb	r0, [r8, #1]!
	b	.L472
.L490:
	movs	r0, #0
	b	.L473
.L478:
	sub	r3, r2, #65
	cmp	r3, #25
	strb	lr, [r9, #26]
	strb	lr, [r9, #13]
	strb	r2, [r6, #13]
	bhi	.L491
	ldrb	r6, [r0, #12]	@ zero_extendqisi2
	mov	r3, r7
.L481:
	lsls	r6, r6, #27
	bpl	.L480
	adds	r2, r2, #32
	uxtb	r2, r2
.L480:
	add	r7, r7, r4
	strb	r2, [r7, #26]
.L482:
	adds	r3, r3, #1
	uxth	r3, r3
.L475:
	cmp	r5, #11
	bne	.L486
	cbnz	r1, .L487
	adds	r2, r4, r3
	strb	r1, [r2, #26]
	ldrb	r2, [r0, #12]	@ zero_extendqisi2
	cbz	r2, .L488
.L487:
	mov	r1, r3
.L488:
	add	r1, r1, r4
	movs	r3, #0
	strb	r3, [r1, #13]
	ldrb	r2, [r0, #11]	@ zero_extendqisi2
	strb	r2, [r4, #12]
	ldr	r2, [r0, #28]	@ unaligned
	strd	r2, r3, [r4]
	ldr	r3, [r0, #22]	@ unaligned
	strh	r3, [r4, #10]	@ movhi
	lsrs	r3, r3, #16
	b	.L513
.L477:
	strb	r2, [r9, #13]
	cmp	r1, #0
	bne	.L482
	sub	ip, r2, #65
	cmp	ip, #25
	bhi	.L480
	cmp	r5, #8
	ldrb	ip, [r0, #12]	@ zero_extendqisi2
	bhi	.L483
	tst	ip, #8
	it	ne
	addne	r2, r2, #32
	strb	r2, [r9, #26]
	uxth	r3, r6
	b	.L486
.L483:
	mov	r6, ip
	b	.L481
.L491:
	mov	r3, r7
	b	.L480
	.size	get_fileinfo, .-get_fileinfo
	.section	.text.set_dir_hint,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	set_dir_hint, %function
set_dir_hint:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L522
	ldrb	r2, [r3, #6]	@ zero_extendqisi2
	cbz	r2, .L514
	cmp	r1, #512
	bcc	.L514
	ldr	r0, [r0, #8]
	ldr	r2, [r3, #12]
	cmp	r0, r2
	beq	.L517
	ldr	r2, [r3, #20]
	cmp	r0, r2
	beq	.L518
	ldrb	r2, [r3, #7]	@ zero_extendqisi2
	adds	r4, r2, #1
	and	r4, r4, #1
	strb	r4, [r3, #7]
.L516:
	adds	r2, r2, #1
	add	r3, r3, r2, lsl #3
	strd	r0, r1, [r3, #4]
.L514:
	pop	{r4, pc}
.L517:
	movs	r2, #0
	b	.L516
.L518:
	movs	r2, #1
	b	.L516
.L523:
	.align	2
.L522:
	.word	DirHint
	.size	set_dir_hint, .-set_dir_hint
	.section	.text.dir_find_from,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_find_from, %function
dir_find_from:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r10, [r0]
	sub	sp, sp, #28
	mov	r4, r0
	cbnz	r1, .L525
	ldr	r3, .L635
	ldrb	r2, [r3, #6]	@ zero_extendqisi2
	cbz	r2, .L525
	ldr	r2, [r3, #16]
	cbz	r2, .L526
	ldr	r5, [r3, #12]
	ldr	r0, [r0, #8]
	cmp	r5, r0
	beq	.L527
.L526:
	ldr	r2, [r3, #24]
	cbz	r2, .L577
	ldr	r5, [r3, #20]
	ldr	r0, [r4, #8]
	cmp	r5, r0
	bne	.L525
.L527:
	movs	r1, #2
	strb	r1, [r3, #6]
.L577:
	mov	r1, r2
.L525:
	mov	r0, r4
	bl	dir_sdi
	mov	r9, r0
	cbnz	r0, .L528
	ldrb	r3, [r10]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L529
	ldr	r0, [r10, #12]
	bl	xname_sum
	movs	r5, #1
	mov	r8, r0
.L532:
	movs	r1, #0
	mov	r0, r4
	bl	dir_read
	cbz	r0, .L539
.L634:
	mov	r9, r0
	b	.L528
.L539:
	cbz	r5, .L531
	ldr	r1, [r4, #88]
	mov	r0, r4
	bl	set_dir_hint
.L531:
	ldr	r3, [r10, #16]
	ldrh	r2, [r3, #36]	@ unaligned
	cmp	r2, r8
	mov	r5, #0
	bne	.L532
	ldrb	r7, [r3, #35]	@ zero_extendqisi2
	movs	r6, #64
.L533:
	cmp	r5, r7
	bne	.L536
.L537:
	ldr	r3, [r10, #12]
	ldrh	r3, [r3, r5, lsl #1]
	cbnz	r3, .L538
.L528:
	mov	r0, r9
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L536:
	lsls	r0, r6, #27
	itt	eq
	addeq	r6, r6, #2
	uxtheq	r6, r6
	ldr	r3, [r10, #16]
	ldrh	r0, [r3, r6]	@ unaligned
	bl	ff_wtoupper
	ldr	r3, [r10, #12]
	mov	fp, r0
	ldrh	r0, [r3, r5, lsl #1]
	bl	ff_wtoupper
	cmp	fp, r0
	add	r3, r5, #1
	bne	.L535
	adds	r6, r6, #2
	uxth	r6, r6
	mov	r5, r3
	b	.L533
.L535:
	subs	r7, r7, r5
	uxtb	r7, r7
	cmp	r7, #0
	beq	.L537
.L538:
	movs	r5, #0
	b	.L532
.L529:
	mov	r3, #-1
	str	r3, [r4, #88]
	movs	r1, #1
	movs	r3, #255
	strd	r3, r1, [sp, #4]
	mov	r7, r3
.L576:
	ldr	r1, [r4, #56]
	mov	r0, r10
	bl	move_window
	mov	r8, r0
	cmp	r0, #0
	bne	.L578
	ldr	r3, [sp, #8]
	ldr	r5, [r4, #60]
	cbz	r3, .L540
	ldrb	r6, [r5]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L541
.L549:
	mov	r9, #4
	b	.L528
.L540:
	cmp	r7, #255
	bne	.L542
	ldrb	r2, [r4, #75]	@ zero_extendqisi2
	ldr	r3, [r4, #48]
	ldr	r6, [r4]
	ldr	r0, [r4, #88]
	ldrb	r1, [r4, #6]	@ zero_extendqisi2
	sub	fp, r3, r5
	and	r3, r2, #64
	str	r3, [sp, #12]
	and	r3, r2, #1
	add	r8, r6, #536
	str	r3, [sp, #16]
.L543:
	cmp	r8, r5
	add	ip, r5, fp
	bne	.L548
.L544:
	str	r5, [r4, #60]
	str	ip, [r4, #48]
	str	r0, [r4, #88]
	strb	r1, [r4, #6]
.L542:
	ldrb	r6, [r5]	@ zero_extendqisi2
	cmp	r6, #0
	beq	.L549
	ldrb	r2, [r5, #11]	@ zero_extendqisi2
	cmp	r6, #229
	and	r3, r2, #63
	strb	r3, [r4, #6]
	bne	.L554
	b	.L575
.L548:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L544
	ldrb	r2, [r5, #11]	@ zero_extendqisi2
	cmp	r3, #229
	and	r1, r2, #63
	beq	.L580
	lsls	r2, r2, #28
	bpl	.L546
	cmp	r1, #15
	bne	.L580
.L547:
	lsls	r2, r3, #25
	bpl	.L582
	ldr	r2, [sp, #12]
	cbnz	r2, .L582
	and	r3, r3, #63
	subs	r3, r3, #1
	add	r2, r3, r3, lsl #1
	add	r3, r3, r2, lsl #2
	uxth	r3, r3
	cmp	r3, #254
	bhi	.L545
	ldr	r2, [r6, #12]
	ldrh	lr, [r5, #1]	@ unaligned
	ldrh	r3, [r2, r3, lsl #1]
	eor	r2, r3, lr
	bic	r2, r2, #32
	cbz	r2, .L584
	orr	r3, r3, lr
	cmp	r3, #127
	bls	.L545
.L584:
	movs	r1, #15
	b	.L544
.L546:
	cmp	r1, #15
	beq	.L547
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.L544
.L580:
	mov	ip, #-1
.L545:
	adds	r5, r5, #32
	mov	r0, ip
	b	.L543
.L582:
	mov	ip, r0
	b	.L545
.L541:
	cmp	r6, #229
	bne	.L551
	ldrb	r3, [r5, #11]	@ zero_extendqisi2
	and	r3, r3, #63
	strb	r3, [r4, #6]
.L575:
	mov	r3, #-1
	str	r3, [r4, #88]
	b	.L585
.L551:
	cmp	r6, #46
	bne	.L553
	ldrb	r2, [r5, #11]	@ zero_extendqisi2
	and	r3, r2, #63
	strb	r3, [r4, #6]
.L554:
	lsls	r2, r2, #28
	bpl	.L555
	cmp	r3, #15
	bne	.L575
.L556:
	ldrb	r3, [r4, #75]	@ zero_extendqisi2
	lsls	r0, r3, #25
	bmi	.L557
	lsls	r1, r6, #25
	bpl	.L559
	ldrb	r3, [r5, #13]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r3, [r4, #48]
	str	r3, [r4, #88]
	and	r6, r6, #191
.L560:
	ldrb	r3, [r5, #13]	@ zero_extendqisi2
	ldr	r2, [sp, #4]
	cmp	r3, r2
	bne	.L585
	ldrh	r3, [r5, #26]	@ unaligned
	cmp	r3, #0
	bne	.L585
	ldrb	r2, [r5]	@ zero_extendqisi2
	ldr	r1, [r10, #12]
	and	r2, r2, #63
	subs	r2, r2, #1
	add	r3, r2, r2, lsl #1
	add	r2, r2, r3, lsl #2
	ldr	r3, .L635+4
	uxth	r2, r2
	movs	r7, #1
.L570:
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	ldrh	r8, [r5, r0]	@ unaligned
	cmp	r7, #0
	beq	.L563
	cmp	r2, #254
	bhi	.L585
	ldrh	r7, [r1, r2, lsl #1]
	add	fp, r2, #1
	cmp	r8, r7
	uxth	fp, fp
	beq	.L565
	orr	r2, r8, r7
	cmp	r2, #127
	bhi	.L566
	sub	r2, r8, #97
	cmp	r2, #25
	it	ls
	subls	r2, r8, #32
	sub	r0, r7, #97
	ite	ls
	uxthls	r2, r2
	movhi	r2, r8
	cmp	r0, #25
	itt	ls
	subls	r7, r7, #32
	uxthls	r7, r7
	cmp	r2, r7
	bne	.L585
	mov	r7, r8
.L565:
	ldr	r2, .L635+8
	cmp	r3, r2
	bne	.L587
	ldrb	r3, [r5]	@ zero_extendqisi2
	lsls	r2, r3, #25
	bpl	.L571
	cbz	r7, .L571
	ldrh	r3, [r1, fp, lsl #1]
	cmp	r3, #0
	bne	.L585
.L571:
	subs	r6, r6, #1
	uxtb	r7, r6
.L557:
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L576
	b	.L634
.L636:
	.align	2
.L635:
	.word	DirHint
	.word	LfnOfs
	.word	LfnOfs+13
.L553:
	ldr	r1, [r4, #48]
	mov	r0, r4
	bl	set_dir_hint
	ldrb	r2, [r5, #11]	@ zero_extendqisi2
	str	r8, [sp, #8]
	and	r3, r2, #63
	strb	r3, [r4, #6]
	b	.L554
.L555:
	cmp	r3, #15
	beq	.L556
	cbnz	r7, .L572
	mov	r0, r5
	bl	sum_sfn
	ldr	r3, [sp, #4]
	cmp	r0, r3
	beq	.L528
.L572:
	ldrb	r3, [r4, #75]	@ zero_extendqisi2
	lsls	r3, r3, #31
	bmi	.L575
	movs	r2, #11
	add	r1, r4, #64
	mov	r0, r5
	bl	memcmp
	cmp	r0, #0
	bne	.L575
	b	.L528
.L559:
	cmp	r7, r6
	beq	.L560
.L585:
	movs	r7, #255
	b	.L557
.L587:
	mov	r2, fp
	b	.L570
.L566:
	mov	r0, r8
	strd	r1, r3, [sp, #16]
	bl	ff_wtoupper
	str	r0, [sp, #12]
	mov	r0, r7
	bl	ff_wtoupper
	ldr	r2, [sp, #12]
	cmp	r2, r0
	bne	.L585
	ldrd	r1, r3, [sp, #16]
	mov	r7, r8
	b	.L565
.L563:
	movw	r0, #65535
	cmp	r8, r0
	bne	.L585
	mov	fp, r2
	b	.L565
.L578:
	mov	r9, r0
	b	.L528
	.size	dir_find_from, .-dir_find_from
	.section	.text.ld_clust.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ld_clust.isra.0, %function
ld_clust.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #3
	ldrh	r3, [r1, #26]	@ unaligned
	itt	eq
	ldrheq	r2, [r1, #20]	@ unaligned
	orreq	r3, r3, r2, lsl #16
	mov	r0, r3
	bx	lr
	.size	ld_clust.isra.0, .-ld_clust.isra.0
	.section	.text.dir_register,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_register, %function
dir_register:
	@ args = 0, pretend = 0, frame = 112
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r3, [r0, #75]	@ zero_extendqisi2
	ands	r3, r3, #160
	sub	sp, sp, #116
	mov	r4, r0
	bne	.L675
	ldr	r6, [r0]
	ldr	r1, [r6, #12]
.L641:
	uxth	r5, r3
	adds	r3, r3, #1
	ldrh	r2, [r1, r5, lsl #1]
	cmp	r2, #0
	bne	.L641
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L642
	movs	r3, #15
	adds	r5, r5, #14
	udiv	r5, r5, r3
	adds	r5, r5, #2
	uxth	r5, r5
	mov	r1, r5
	mov	r0, r4
	bl	dir_alloc
	mov	r8, r0
	cmp	r0, #0
	bne	.L640
	ldr	r3, [r4, #48]
	subs	r5, r5, #1
	sub	r3, r3, r5, lsl #5
	str	r3, [r4, #88]
	ldr	r3, [r4, #8]
	cmp	r3, #0
	bne	.L644
.L646:
	ldrd	r5, r4, [r6, #12]
	movs	r2, #64
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r3, #133
	strb	r3, [r4]
	movs	r2, #0
	movs	r3, #192
	movs	r1, #1
	strb	r3, [r4, #32]
	mov	r0, r1
	movs	r3, #64
	movs	r7, #193
	mov	ip, r2
.L645:
	adds	r6, r3, #1
	uxth	r6, r6
	strb	r7, [r4, r3]
	adds	r3, r3, #2
	strb	ip, [r4, r6]
	uxth	r3, r3
.L648:
	cbz	r1, .L647
	ldrh	r1, [r5, r2, lsl #1]
	cbz	r1, .L647
	adds	r2, r2, #1
	uxtb	r2, r2
.L647:
	adds	r6, r4, r3
	lsr	lr, r1, #8
	strb	r1, [r4, r3]
	strb	lr, [r6, #1]
	adds	r6, r3, #2
	uxth	r3, r6
	lsls	r6, r6, #27
	bne	.L648
	ldrh	r6, [r5, r2, lsl #1]
	adds	r0, r0, #1
	uxtb	r0, r0
	cmp	r6, #0
	bne	.L645
	strb	r0, [r4, #1]
	strb	r2, [r4, #35]
	mov	r0, r5
	bl	xname_sum
	strb	r0, [r4, #36]
	lsrs	r0, r0, #8
	strb	r0, [r4, #37]
.L640:
	mov	r0, r8
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L644:
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	lsls	r7, r3, #29
	bpl	.L646
	ldrd	r3, r2, [r4, #16]
	ldrh	r0, [r6, #10]
	mov	r1, #512
	umlal	r3, r2, r0, r1
	strd	r3, r2, [r4, #16]
	mov	r0, r4
	bl	fill_first_frag
	cmp	r0, #0
	bne	.L680
	ldr	r1, [r4, #52]
	mov	r2, #-1
	mov	r0, r4
	bl	fill_last_frag
	cbnz	r0, .L680
	ldr	r3, [r4]
	str	r3, [sp, #16]
	ldr	r3, [r4, #32]
	str	r3, [sp, #24]
	ldr	r3, [r4, #36]
	ldr	r1, [r4, #40]
	strb	r3, [sp, #23]
	add	r0, sp, #16
	bic	r3, r3, #255
	strd	r3, r8, [sp, #32]
	str	r1, [sp, #104]
	bl	dir_sdi
	cbnz	r0, .L680
	add	r0, sp, #16
	bl	load_xdir
	cbnz	r0, .L680
	ldr	r0, [r6, #16]
	ldrd	r2, [r4, #16]
	adds	r0, r0, #56
	bl	st_qword
	ldr	r0, [r6, #16]
	ldrd	r2, [r4, #16]
	adds	r0, r0, #40
	bl	st_qword
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	ldr	r2, [r6, #16]
	orr	r3, r3, #1
	strb	r3, [r2, #33]
	add	r0, sp, #16
	bl	store_xdir
	cmp	r0, #0
	beq	.L646
.L680:
	mov	r8, r0
	b	.L640
.L642:
	add	r7, r4, #64
	movs	r2, #12
	mov	r1, r7
	add	r0, sp, #16
	bl	memcpy
	ldrb	r3, [sp, #27]	@ zero_extendqisi2
	lsls	r3, r3, #31
	bpl	.L649
	movs	r3, #64
	ldr	r9, .L710
	strb	r3, [r4, #75]
	mov	r10, #1
.L662:
	movs	r2, #11
	add	r1, sp, #16
	mov	r0, r7
	ldr	r8, [r6, #12]
	bl	memcpy
	cmp	r10, #5
	bhi	.L650
	uxth	r3, r10
.L651:
	movs	r1, #7
.L656:
	and	r2, r3, #15
	add	r0, r2, #48
	cmp	r0, #57
	it	hi
	addhi	r0, r2, #55
	subs	r2, r1, #1
	adds	r1, r1, #112
	add	r1, sp, r1
	cmp	r3, #15
	strb	r0, [r1, #-104]
	uxth	r2, r2
	ubfx	r0, r3, #4, #16
	bhi	.L682
	add	r3, r2, #112
	add	r3, sp, r3
	movs	r1, #126
	strb	r1, [r3, #-104]
	add	r0, r4, #63
	movs	r3, #0
.L658:
	uxth	r1, r3
	cmp	r2, r1
	bls	.L660
	ldrb	ip, [r0, #1]!	@ zero_extendqisi2
	cmp	ip, #32
	add	r3, r3, #1
	bne	.L658
.L660:
	cmp	r2, #7
	ittte	ls
	addls	r3, r2, #1
	addls	r2, r2, #112
	addls	r2, sp, r2
	movhi	r0, #32
	it	ls
	ldrbls	r0, [r2, #-104]	@ zero_extendqisi2
	strb	r0, [r7, r1]
	it	ls
	uxthls	r2, r3
	adds	r3, r1, #1
	uxth	r3, r3
	cmp	r3, #7
	bls	.L684
	movs	r1, #0
	mov	r0, r4
	bl	dir_find_from
	mov	r8, r0
	cbnz	r0, .L661
	add	r10, r10, #1
	cmp	r10, #100
	bne	.L662
	mov	r8, #7
	b	.L640
.L650:
	sub	r0, r8, #2
	mov	r3, r10
.L652:
	ldrh	r1, [r0, #2]!
	cbnz	r1, .L681
	uxth	r3, r3
	b	.L651
.L681:
	movs	r2, #16
.L654:
	and	ip, r1, #1
	add	r3, ip, r3, lsl #1
	subs	r2, r2, #1
	tst	r3, #65536
	uxth	r2, r2
	lsr	r1, r1, #1
	it	ne
	eorne	r3, r3, r9
	cmp	r2, #0
	bne	.L654
	b	.L652
.L682:
	mov	r1, r2
	mov	r3, r0
	b	.L656
.L684:
	mov	r1, r3
	b	.L660
.L661:
	cmp	r0, #4
	bne	.L640
	ldrb	r3, [sp, #27]	@ zero_extendqisi2
	strb	r3, [r4, #75]
.L649:
	ldrb	r3, [sp, #27]	@ zero_extendqisi2
	lsls	r3, r3, #30
	itttt	mi
	addmi	r5, r5, #12
	movmi	r3, #13
	udivmi	r5, r5, r3
	addmi	r5, r5, #1
	ite	mi
	uxthmi	r5, r5
	movpl	r5, #1
	mov	r1, r5
	mov	r0, r4
	bl	dir_alloc
	mov	r8, r0
	cmp	r0, #0
	bne	.L640
	subs	r5, r5, #1
	uxth	r5, r5
	cbnz	r5, .L664
.L673:
	ldr	r1, [r4, #56]
	mov	r0, r6
	bl	move_window
	mov	r8, r0
	cmp	r0, #0
	bne	.L640
	mov	r1, r0
	movs	r2, #32
	ldr	r0, [r4, #60]
	bl	memset
	movs	r2, #11
	ldr	r0, [r4, #60]
	mov	r1, r7
	bl	memcpy
	ldrb	r3, [r4, #75]	@ zero_extendqisi2
	ldr	r2, [r4, #60]
	and	r3, r3, #24
	strb	r3, [r2, #12]
	movs	r3, #1
	strb	r3, [r6, #3]
	b	.L640
.L664:
	ldr	r1, [r4, #48]
	mov	r0, r4
	sub	r1, r1, r5, lsl #5
	bl	dir_sdi
	mov	r8, r0
	cmp	r0, #0
	bne	.L640
	mov	r0, r7
	bl	sum_sfn
	str	r0, [sp, #4]
.L672:
	ldr	r1, [r4, #56]
	mov	r0, r6
	bl	move_window
	mov	r8, r0
	cmp	r0, #0
	bne	.L640
	ldr	r3, [r6, #12]
	ldr	r2, [r4, #60]
	str	r3, [sp]
	ldr	r3, [sp, #4]
	strb	r3, [r2, #13]
	uxtb	ip, r5
	mov	r3, #15
	strb	r3, [r2, #11]
	add	r3, ip, #-1
	add	r1, r3, r3, lsl #1
	add	r3, r3, r1, lsl #2
	ldr	r9, .L710+4
	strb	r0, [r2, #12]
	strb	r0, [r2, #26]
	strb	r0, [r2, #27]
	uxth	r3, r3
	mov	r1, r0
	mov	r10, #255
.L669:
	ldrb	r8, [r9], #1	@ zero_extendqisi2
	movw	lr, #65535
	cmp	r0, lr
	add	fp, r2, r8
	bne	.L667
	strb	r10, [r2, r8]
	strb	r10, [fp, #1]
.L668:
	adds	r1, r1, #1
	uxth	r1, r1
	cmp	r1, #13
	bne	.L669
	movw	r1, #65535
	cmp	r0, r1
	beq	.L670
	ldr	r1, [sp]
	ldrh	r3, [r1, r3, lsl #1]
	cbnz	r3, .L671
.L670:
	orr	ip, ip, #64
.L671:
	movs	r3, #1
	strb	ip, [r2]
	movs	r1, #0
	strb	r3, [r6, #3]
	mov	r0, r4
	bl	dir_next
	mov	r8, r0
	cmp	r0, #0
	bne	.L640
	subs	r5, r5, #1
	uxth	r5, r5
	cmp	r5, #0
	bne	.L672
	b	.L673
.L667:
	ldr	r0, [sp]
	ldrh	r0, [r0, r3, lsl #1]
	strb	r0, [r2, r8]
	add	lr, r3, #1
	uxth	lr, lr
	lsrs	r3, r0, #8
	strb	r3, [fp, #1]
	mov	r3, lr
	cmp	r0, #0
	bne	.L668
	movw	r0, #65535
	b	.L668
.L675:
	mov	r8, #6
	b	.L640
.L711:
	.align	2
.L710:
	.word	69665
	.word	LfnOfs
	.size	dir_register, .-dir_register
	.section	.rodata.follow_path_near.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"\"*:<>?|\177\000"
.LC2:
	.ascii	"+,;=[]\000"
	.section	.text.follow_path_near,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	follow_path_near, %function
follow_path_near:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	ldr	r3, [r0]
	str	r3, [sp, #4]
	mov	r4, r0
	mov	r9, r2
.L830:
	mov	fp, r1
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	cmp	r3, #47
	beq	.L830
	cmp	r3, #92
	beq	.L830
	movs	r3, #0
	str	r3, [r4, #8]
	str	r3, [r4, #28]
	ldrb	r3, [fp]	@ zero_extendqisi2
	cmp	r3, #31
	bhi	.L714
	movs	r3, #128
	movs	r1, #0
	mov	r0, r4
	strb	r3, [r4, #75]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	dir_sdi
.L719:
	adds	r7, r7, #1
	uxth	r7, r7
	b	.L718
.L857:
	cmp	r7, #256
	str	r3, [sp, #8]
	beq	.L720
	movs	r1, #1
	mov	r0, r5
	bl	ff_convert
	cbz	r0, .L720
	cmp	r0, #127
	ldr	r3, [sp, #8]
	bhi	.L721
	bic	r2, r0, #32
	subs	r2, r2, #65
	uxth	r2, r2
	cmp	r2, #25
	bls	.L721
	sub	r2, r0, #48
	uxth	r2, r2
	cmp	r2, #9
	bls	.L721
	ldr	r1, .L862
.L722:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	cbz	r2, .L721
	cmp	r0, r2
	bne	.L722
.L720:
	movs	r0, #6
	b	.L777
.L721:
	strh	r0, [r8, #2]!	@ movhi
	mov	r6, r7
	b	.L723
.L727:
	ldrh	r1, [r2, #-2]!
	cmp	r1, #32
	beq	.L725
	cmp	r1, #46
	bne	.L726
.L725:
	subs	r6, r6, #1
	uxth	r6, r6
	b	.L724
.L729:
	adds	r1, r1, #1
	b	.L728
.L737:
	cmp	r8, r2
	bcs	.L740
	cmp	r10, r6
	bne	.L858
.L738:
	cmp	r2, #11
	bne	.L745
	b	.L776
.L740:
	cmp	r2, #11
	bne	.L742
.L776:
	ldrb	r3, [r4, #64]	@ zero_extendqisi2
	cmp	r3, #229
	bne	.L744
	movs	r3, #5
	strb	r3, [r4, #64]
.L744:
	orr	r5, r5, #3
.L752:
	and	r3, r7, #12
	cmp	r3, #12
	beq	.L754
	and	r2, r7, #3
	cmp	r2, #3
	bne	.L755
.L754:
	orr	r5, r5, #2
.L755:
	lsls	r6, r5, #30
	bmi	.L756
	and	r7, r7, #3
	cmp	r7, #1
	it	eq
	orreq	r5, r5, #16
	cmp	r3, #4
	it	eq
	orreq	r5, r5, #8
.L756:
	strb	r5, [r4, #75]
	cmp	r9, #0
	bne	.L758
	mov	r1, r9
	mov	r0, r4
	bl	dir_find_from
	cmp	r0, #0
	beq	.L859
.L759:
	cmp	r0, #4
	bne	.L777
	lsls	r2, r5, #29
	bmi	.L777
	b	.L763
.L742:
	cmp	r10, r6
	beq	.L745
	orr	r5, r5, #3
	bhi	.L735
.L745:
	lsls	r7, r7, #2
	uxtb	r7, r7
	mov	r10, r6
	movs	r2, #11
	mov	r8, #8
	b	.L739
.L858:
	cmp	r0, #127
	bls	.L746
	movs	r1, #0
	strd	r3, r2, [sp, #8]
	bl	ff_convert
	orr	r5, r5, #2
	ldrd	r3, r2, [sp, #8]
	cbz	r0, .L747
	ldr	r1, .L862+4
	add	r0, r0, r1
	ldrb	r0, [r0, #-128]	@ zero_extendqisi2
	cbz	r0, .L747
.L746:
	sub	r1, r0, #97
	cmp	r1, #25
	bls	.L748
	sub	r1, r0, #65
	cmp	r1, #25
	bls	.L749
	sub	r1, r0, #48
	cmp	r1, #9
	bls	.L750
	ldr	ip, .L862+8
.L751:
	ldrb	r1, [ip], #1	@ zero_extendqisi2
	cbz	r1, .L750
	cmp	r1, r0
	bne	.L751
.L747:
	orr	r5, r5, #3
	movs	r0, #95
.L750:
	add	r1, r8, #1
	add	r8, r8, r4
	strb	r0, [r8, #64]
	uxth	r8, r1
	b	.L739
.L749:
	orr	r7, r7, #2
	b	.L750
.L748:
	subs	r0, r0, #32
	orr	r7, r7, #1
	uxth	r0, r0
	b	.L750
.L735:
	ldrb	r3, [r4, #64]	@ zero_extendqisi2
	cmp	r3, #229
	itt	eq
	moveq	r3, #5
	strbeq	r3, [r4, #64]
	cmp	r2, #8
	itt	eq
	lsleq	r7, r7, #2
	uxtbeq	r7, r7
	b	.L752
.L758:
	ands	r1, r5, #4
	bne	.L761
	mov	r0, r4
	bl	dir_find_from
	cmp	r0, #0
	bne	.L762
.L773:
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	lsls	r0, r3, #27
	bmi	.L860
.L763:
	movs	r0, #5
	b	.L777
.L761:
	ldr	r2, [r9, #8]
	ldr	r3, [r4, #8]
	cmp	r2, r3
	beq	.L765
.L861:
	movs	r1, #0
	mov	r0, r4
	bl	dir_find_from
	b	.L766
.L765:
	ldr	r6, [r9, #88]
	adds	r1, r6, #1
	bne	.L767
	ldr	r3, [r9, #48]
	cbnz	r3, .L768
	mov	r1, r6
	mov	r0, r4
	bl	dir_find_from
.L769:
	cbnz	r0, .L770
.L772:
	movs	r0, #0
.L777:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L768:
	sub	r6, r3, #32
.L767:
	mov	r1, r6
	mov	r0, r4
	bl	dir_find_from
	cmp	r6, #0
	bne	.L769
.L766:
	cmp	r0, #0
	bne	.L759
	b	.L772
.L770:
	cmp	r0, #1
	bne	.L861
	b	.L777
.L859:
	lsls	r3, r5, #29
	bpl	.L773
	b	.L772
.L860:
	ldr	r3, [sp, #4]
	ldrb	r0, [r3]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L774
	ldr	r3, [r4, #8]
	str	r3, [r4, #32]
	ldr	r3, [r4, #16]
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	bic	r3, r3, #255
	orrs	r3, r3, r2
	str	r3, [r4, #36]
	ldr	r3, [r4, #88]
	str	r3, [r4, #40]
	ldr	r3, [sp, #4]
	ldr	r0, [r3, #16]
	ldr	r3, [r0, #52]	@ unaligned
	str	r3, [r4, #8]
	ldrb	r3, [r0, #33]	@ zero_extendqisi2
	and	r3, r3, #2
	strb	r3, [r4, #7]
	adds	r0, r0, #56
	bl	ld_qword
	strd	r0, [r4, #16]
.L714:
	ldr	r3, [r4]
	ldr	r3, [r3, #12]
	add	r10, fp, #-1
	sub	r8, r3, #2
	movs	r6, #0
.L723:
	ldrb	r5, [r10, #1]!	@ zero_extendqisi2
	adds	r7, r6, #1
	cmp	r5, #31
	uxth	r7, r7
	bls	.L715
	cmp	r5, #47
	beq	.L718
	cmp	r5, #92
	bne	.L857
.L718:
	ldrb	r2, [fp, r7]	@ zero_extendqisi2
	cmp	r2, #47
	beq	.L719
	cmp	r2, #92
	beq	.L719
.L715:
	add	fp, fp, r7
	add	r2, r3, r6, lsl #1
.L724:
	cmp	r6, #0
	bne	.L727
.L726:
	mov	r2, #0	@ movhi
	strh	r2, [r3, r6, lsl #1]	@ movhi
	str	r3, [sp, #8]
	cmp	r6, #0
	beq	.L720
	movs	r1, #32
	movs	r2, #11
	add	r0, r4, #64
	bl	memset
	ldr	r3, [sp, #8]
	movs	r1, #0
.L728:
	uxth	r2, r1
	ldrh	r2, [r3, r2, lsl #1]
	cmp	r2, #32
	beq	.L729
	cmp	r2, #46
	beq	.L729
	cmp	r5, #31
	ite	hi
	movhi	r5, #0
	movls	r5, #1
	uxth	r1, r1
	lsls	r5, r5, #2
	cbz	r1, .L730
	orr	r5, r5, #3
.L730:
	add	r2, r3, r6, lsl #1
.L731:
	ldrh	r0, [r2, #-2]!
	cmp	r0, #46
	beq	.L732
	subs	r6, r6, #1
	uxth	r6, r6
	cmp	r6, #0
	bne	.L731
.L732:
	mov	r8, #0
	movs	r2, #8
	mov	r7, r8
.L734:
	ldrh	r0, [r3, r1, lsl #1]
	add	r10, r1, #1
	uxth	r10, r10
	cmp	r0, #0
	beq	.L735
	cmp	r0, #32
	beq	.L736
	cmp	r0, #46
	bne	.L737
	cmp	r10, r6
	beq	.L738
.L736:
	orr	r5, r5, #3
.L739:
	mov	r1, r10
	b	.L734
.L863:
	.align	2
.L862:
	.word	.LC1
	.word	ExCvt
	.word	.LC2
.L774:
	ldr	r3, [sp, #4]
	add	r1, r3, #56
	ldr	r3, [r4, #48]
	ubfx	r3, r3, #0, #9
	add	r1, r1, r3
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	b	.L714
.L762:
	cmp	r0, #4
	beq	.L763
	b	.L777
	.size	follow_path_near, .-follow_path_near
	.section	.text.f_mount,"ax",%progbits
	.align	1
	.global	f_mount
	.syntax unified
	.thumb
	.thumb_func
	.type	f_mount, %function
f_mount:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	strd	r1, r0, [sp]
	add	r0, sp, #12
	mov	r4, r2
	str	r1, [sp, #12]
	bl	get_ldnumber
	cmp	r0, #0
	blt	.L870
	ldr	r1, .L874
	ldr	r3, [r1, r0, lsl #2]
	cbz	r3, .L866
	movs	r2, #0
	strb	r2, [r3]
.L866:
	ldr	r3, [sp, #4]
	cbnz	r3, .L867
	str	r3, [r1, r0, lsl #2]
.L868:
	movs	r0, #0
.L865:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L867:
	movs	r2, #0
	cmp	r4, #1
	str	r3, [r1, r0, lsl #2]
	strb	r2, [r3]
	bne	.L868
	add	r1, sp, #4
	mov	r0, sp
	bl	find_volume
	b	.L865
.L870:
	movs	r0, #11
	b	.L865
.L875:
	.align	2
.L874:
	.word	FatFs
	.size	f_mount, .-f_mount
	.section	.text.f_open_near,"ax",%progbits
	.align	1
	.global	f_open_near
	.syntax unified
	.thumb
	.thumb_func
	.type	f_open_near, %function
f_open_near:
	@ args = 0, pretend = 0, frame = 1232
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	subw	sp, sp, #1236
	mov	r9, r2
	str	r1, [sp, #4]
	mov	r6, r3
	mov	r4, r0
	cmp	r0, #0
	beq	.L898
	and	r8, r2, #63
	mov	r2, r8
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	mov	r7, r0
	cbnz	r0, .L878
	ldr	r5, [sp, #12]
	str	r5, [sp, #16]
	add	r3, sp, #112
	str	r3, [r5, #12]
	add	r3, sp, #624
	str	r3, [r5, #16]
	cbz	r6, .L879
	ldr	r3, [r6]
	cmp	r5, r3
	bne	.L901
	ldrh	r2, [r6, #4]
	ldrh	r3, [r5, #6]
	cmp	r2, r3
	bne	.L901
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	cmp	r3, #0
	it	ne
	movne	r6, #0
.L879:
	ldr	r1, [sp, #4]
	mov	r2, r6
	add	r0, sp, #16
	bl	follow_path_near
	cbz	r0, .L880
	tst	r9, #28
	bne	.L881
.L878:
	movs	r3, #0
	str	r3, [r4]
	mov	r7, r0
.L877:
	mov	r0, r7
	addw	sp, sp, #1236
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L901:
	mov	r6, r7
	b	.L879
.L880:
	ldrsb	r3, [sp, #91]
	cmp	r3, #0
	blt	.L902
	tst	r9, #28
	ldrb	r3, [sp, #22]	@ zero_extendqisi2
	bne	.L882
	lsls	r1, r3, #27
	bmi	.L905
	tst	r9, #2
	beq	.L888
	lsls	r2, r3, #31
	bpl	.L888
.L906:
	movs	r0, #7
	b	.L878
.L881:
	cmp	r0, #4
	bne	.L878
	add	r0, sp, #16
	bl	dir_register
	cmp	r0, #0
	bne	.L878
	orr	r8, r8, #8
.L884:
	tst	r8, #8
	beq	.L889
	bl	get_fattime
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r9, r0
	bne	.L886
	ldr	r10, [r5, #16]
	str	r5, [r4]
	ldr	r3, [r10, #52]	@ unaligned
	str	r3, [r4, #8]
	add	r0, r10, #56
	bl	ld_qword
	strd	r0, [r4, #16]
	ldrb	r3, [r10, #33]	@ zero_extendqisi2
	movs	r6, #0
	and	r3, r3, #2
	strb	r3, [r4, #7]
	mov	r1, r9
	add	r0, r10, #8
	str	r6, [r4, #28]
	bl	st_dword
	ldr	r3, [r5, #16]
	strb	r6, [r3, #20]
	ldr	r0, [r5, #16]
	mov	r1, r9
	adds	r0, r0, #12
	bl	st_dword
	ldr	r3, [r5, #16]
	strb	r6, [r3, #21]
	ldr	r3, [r5, #16]
	movs	r2, #32
	strb	r2, [r3, #4]
	ldr	r3, [r5, #16]
	strb	r6, [r3, #52]
	strb	r6, [r3, #53]
	strb	r6, [r3, #54]
	strb	r6, [r3, #55]
	ldr	r3, [r5, #16]
	strb	r6, [r3, #56]
	strb	r6, [r3, #57]
	strb	r6, [r3, #58]
	strb	r6, [r3, #59]
	strb	r6, [r3, #60]
	strb	r6, [r3, #61]
	strb	r6, [r3, #62]
	strb	r6, [r3, #63]
	ldr	r3, [r5, #16]
	strb	r6, [r3, #40]
	strb	r6, [r3, #41]
	strb	r6, [r3, #42]
	strb	r6, [r3, #43]
	strb	r6, [r3, #44]
	strb	r6, [r3, #45]
	strb	r6, [r3, #46]
	strb	r6, [r3, #47]
	ldr	r3, [r5, #16]
	movs	r2, #1
	strb	r2, [r3, #33]
	add	r0, sp, #16
	bl	store_xdir
	cmp	r0, #0
	bne	.L878
	ldr	r1, [r4, #8]
	cbz	r1, .L888
	mov	r2, r0
	mov	r0, r4
	bl	remove_chain
	ldr	r6, [r4, #8]
.L935:
	subs	r6, r6, #1
	str	r6, [r5, #20]
	cmp	r0, #0
	bne	.L878
.L888:
	tst	r8, #8
	it	ne
	orrne	r8, r8, #64
.L889:
	ldr	r3, [r5, #52]
	ldr	r6, [sp, #76]
	str	r3, [r4, #72]
	str	r6, [r4, #76]
	ldrb	r0, [r5]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L890
	ldr	r3, [sp, #24]
	str	r3, [r4, #32]
	ldr	r3, [sp, #32]
	ldrb	r2, [sp, #23]	@ zero_extendqisi2
	ldr	r6, [r5, #16]
	bic	r3, r3, #255
	orrs	r3, r3, r2
	str	r3, [r4, #36]
	ldr	r3, [sp, #104]
	str	r3, [r4, #40]
	ldr	r3, [r6, #52]	@ unaligned
	str	r3, [r4, #8]
	add	r0, r6, #56
	bl	ld_qword
	strd	r0, [r4, #16]
	ldrb	r3, [r6, #33]	@ zero_extendqisi2
	and	r3, r3, #2
	strb	r3, [r4, #7]
.L891:
	ldrh	r3, [r5, #6]
	strh	r3, [r4, #4]	@ movhi
	mov	r10, #0
	movs	r2, #0
	movs	r3, #0
	add	r9, r4, #84
	strd	r2, [r4, #56]
	str	r10, [r4, #80]
	str	r5, [r4]
	strb	r8, [r4, #48]
	strb	r10, [r4, #49]
	str	r10, [r4, #68]
	mov	r2, #512
	mov	r1, r10
	mov	r0, r9
	bl	memset
	tst	r8, #32
	beq	.L877
	ldrd	r6, r8, [r4, #16]
	orrs	r3, r6, r8
	beq	.L877
	ldrh	fp, [r5, #10]
	ldr	r1, [r4, #8]
	lsl	fp, fp, #9
	cmp	fp, r6
	sbcs	r3, r10, r8
	strd	r6, r8, [r4, #56]
	bcs	.L894
.L896:
	mov	r0, r4
	bl	get_fat
	subs	r6, r6, fp
	sbc	r8, r8, #0
	cmp	r0, #1
	mov	r1, r0
	bls	.L907
	adds	r3, r0, #1
	beq	.L908
	cmp	fp, r6
	sbcs	r3, r10, r8
	bcc	.L896
	movs	r0, #0
.L895:
	str	r1, [r4, #64]
	cmp	r0, #0
	bne	.L878
	b	.L897
.L882:
	tst	r3, #17
	bne	.L906
	tst	r9, #4
	beq	.L884
	movs	r0, #8
	b	.L878
.L886:
	ldr	r0, [sp, #76]
	mov	r1, r9
	adds	r0, r0, #14
	bl	st_dword
	ldr	r0, [sp, #76]
	mov	r1, r9
	adds	r0, r0, #22
	bl	st_dword
	ldr	r3, [sp, #76]
	movs	r2, #32
	strb	r2, [r3, #11]
	ldr	r9, [sp, #76]
	ldrb	r0, [r5]	@ zero_extendqisi2
	mov	r1, r9
	bl	ld_clust.isra.0
	movs	r2, #0
	mov	r6, r0
	mov	r1, r9
	mov	r0, r5
	bl	st_clust
	ldr	r3, [sp, #76]
	movs	r2, #0
	strb	r2, [r3, #28]
	strb	r2, [r3, #29]
	strb	r2, [r3, #30]
	strb	r2, [r3, #31]
	movs	r3, #1
	strb	r3, [r5, #3]
	cmp	r6, #0
	beq	.L888
	mov	r1, r6
	add	r0, sp, #16
	ldr	r9, [r5, #52]
	bl	remove_chain
	cmp	r0, #0
	bne	.L878
	mov	r1, r9
	mov	r0, r5
	bl	move_window
	b	.L935
.L890:
	mov	r1, r6
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	ldr	r3, [r6, #28]	@ unaligned
	str	r3, [r4, #16]
	movs	r3, #0
	str	r3, [r4, #20]
	b	.L891
.L894:
	str	r1, [r4, #64]
.L897:
	ubfx	r3, r6, #0, #9
	cmp	r3, #0
	beq	.L877
	mov	r0, r5
	bl	clust2sect
	cbz	r0, .L909
	lsrs	r6, r6, #9
	orr	r6, r6, r8, lsl #23
	adds	r2, r0, r6
	str	r2, [r4, #68]
	ldrb	r0, [r5, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r1, r9
	bl	disk_read
	cmp	r0, #0
	beq	.L877
	movs	r0, #1
	b	.L878
.L907:
	movs	r0, #2
	b	.L895
.L908:
	movs	r0, #1
	b	.L895
.L902:
	movs	r0, #6
	b	.L878
.L905:
	movs	r0, #4
	b	.L878
.L909:
	movs	r0, #2
	b	.L878
.L898:
	movs	r7, #9
	b	.L877
	.size	f_open_near, .-f_open_near
	.section	.text.f_open,"ax",%progbits
	.align	1
	.global	f_open
	.syntax unified
	.thumb
	.thumb_func
	.type	f_open, %function
f_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	b	f_open_near
	.size	f_open, .-f_open
	.section	.text.f_read,"ax",%progbits
	.align	1
	.global	f_read
	.syntax unified
	.thumb
	.thumb_func
	.type	f_read, %function
f_read:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	fp, r3
	sub	sp, sp, #28
	movs	r3, #0
	mov	r9, r1
	strh	r3, [fp]	@ movhi
	add	r1, sp, #20
	mov	r4, r0
	mov	r6, r2
	bl	validate
	mov	r5, r0
	cbnz	r0, .L938
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cbnz	r5, .L938
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	ands	r3, r3, #1
	str	r3, [sp, #4]
	beq	.L957
	ldrd	r3, r2, [r4, #16]
	ldrd	r0, r1, [r4, #56]
	subs	r3, r3, r0
	sbc	r2, r2, r1
	cmp	r3, r6
	sbcs	r2, r2, #0
	it	cc
	uxthcc	r6, r3
	add	r3, r4, #84
	str	r3, [sp, #8]
.L940:
	cbz	r6, .L938
	ldrd	r2, r3, [r4, #56]
	ubfx	r1, r2, #0, #9
	cmp	r1, #0
	bne	.L941
	ldr	r10, [sp, #20]
	ldrh	r8, [r10, #10]
	add	r8, r8, #-1
	and	r8, r8, r2, lsr #9
	uxth	r8, r8
	cmp	r8, #0
	bne	.L942
	orrs	r1, r2, r3
	bne	.L943
	ldr	r0, [r4, #8]
.L944:
	cmp	r0, #1
	bhi	.L946
.L948:
	movs	r5, #2
	strb	r5, [r4, #49]
.L938:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L943:
	ldr	r1, [r4, #80]
	cbz	r1, .L945
	mov	r0, r4
	bl	clmt_clust
	b	.L944
.L945:
	ldr	r1, [r4, #64]
	mov	r0, r4
	bl	get_fat
	b	.L944
.L946:
	adds	r3, r0, #1
	bne	.L947
.L951:
	movs	r3, #1
	ldr	r5, [sp, #4]
	strb	r3, [r4, #49]
	b	.L938
.L947:
	str	r0, [r4, #64]
.L942:
	ldr	r1, [r4, #64]
	mov	r0, r10
	bl	clust2sect
	cmp	r0, #0
	beq	.L948
	cmp	r6, #512
	add	r7, r8, r0
	bcc	.L949
	ldrh	r2, [r10, #10]
	ldrb	r0, [r10, #1]	@ zero_extendqisi2
	add	r1, r8, r6, lsr #9
	cmp	r1, r2
	it	gt
	subgt	r2, r2, r8
	lsr	r3, r6, #9
	mov	r1, r9
	it	gt
	uxthgt	r3, r2
	mov	r2, r7
	str	r3, [sp, #12]
	bl	disk_read
	cmp	r0, #0
	bne	.L951
	ldrsb	r2, [r4, #48]
	ldr	r3, [sp, #12]
	cmp	r2, #0
	bge	.L952
	ldr	r0, [r4, #68]
	subs	r0, r0, r7
	cmp	r0, r3
	bcs	.L952
	mov	r2, #512
	add	r1, r4, #84
	add	r0, r9, r0, lsl #9
	bl	memcpy
	ldr	r3, [sp, #12]
.L952:
	lsls	r7, r3, #9
	uxth	r7, r7
.L953:
	ldrd	r3, r2, [r4, #56]
	adds	r3, r3, r7
	adc	r2, r2, #0
	strd	r3, r2, [r4, #56]
	ldrh	r3, [fp]
	add	r9, r9, r7
	add	r3, r3, r7
	subs	r7, r6, r7
	strh	r3, [fp]	@ movhi
	uxth	r6, r7
	b	.L940
.L949:
	ldr	r2, [r4, #68]
	cmp	r2, r7
	beq	.L954
	ldrsb	r3, [r4, #48]
	ldrb	r0, [r10, #1]	@ zero_extendqisi2
	cmp	r3, #0
	add	r8, r4, #84
	bge	.L955
	ldr	r1, .L961
	ldr	r3, [r1]
	adds	r3, r3, #1
	str	r3, [r1]
	movs	r3, #1
	mov	r1, r8
	bl	disk_write
	cmp	r0, #0
	bne	.L951
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L955:
	ldrb	r0, [r10, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r2, r7
	mov	r1, r8
	bl	disk_read
	cmp	r0, #0
	bne	.L951
.L954:
	str	r7, [r4, #68]
.L941:
	ldr	r1, [r4, #56]
	ldr	r3, [sp, #8]
	ubfx	r1, r1, #0, #9
	rsb	r7, r1, #512
	uxth	r7, r7
	cmp	r7, r6
	it	cs
	movcs	r7, r6
	mov	r2, r7
	add	r1, r1, r3
	mov	r0, r9
	bl	memcpy
	b	.L953
.L957:
	movs	r5, #7
	b	.L938
.L962:
	.align	2
.L961:
	.word	WriteCnt
	.size	f_read, .-f_read
	.section	.text.f_write,"ax",%progbits
	.align	1
	.global	f_write
	.syntax unified
	.thumb
	.thumb_func
	.type	f_write, %function
f_write:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r3
	sub	sp, sp, #28
	movs	r3, #0
	mov	r9, r1
	strh	r3, [r10]	@ movhi
	add	r1, sp, #20
	mov	r4, r0
	mov	r6, r2
	bl	validate
	mov	r5, r0
	cmp	r0, #0
	bne	.L964
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L964
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	lsls	r2, r3, #30
	bpl	.L988
	ldr	r8, [sp, #20]
	ldrb	r3, [r8]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L965
	ldr	r3, [r4, #56]
	cmn	r6, r3
	itt	cs
	mvncs	r3, r3
	uxthcs	r6, r3
.L965:
	add	r3, r4, #84
	ldr	fp, .L997
	str	r3, [sp, #4]
.L966:
	cbz	r6, .L987
	ldrd	r2, r3, [r4, #56]
	ubfx	r1, r2, #0, #9
	cmp	r1, #0
	bne	.L967
	ldrh	r7, [r8, #10]
	subs	r7, r7, #1
	and	r7, r7, r2, lsr #9
	uxth	r7, r7
	cbnz	r7, .L969
	orrs	r1, r2, r3
	bne	.L970
	ldr	r0, [r4, #8]
	cbnz	r0, .L971
	mov	r1, r0
.L995:
	mov	r0, r4
	bl	create_chain
	b	.L972
.L970:
	ldr	r1, [r4, #80]
	cbz	r1, .L973
	mov	r0, r4
	bl	clmt_clust
.L972:
	cbnz	r0, .L971
.L987:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L964:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L973:
	ldr	r1, [r4, #64]
	b	.L995
.L971:
	cmp	r0, #1
	bne	.L974
.L979:
	movs	r5, #2
.L996:
	strb	r5, [r4, #49]
	b	.L964
.L974:
	adds	r3, r0, #1
	bne	.L975
.L978:
	movs	r5, #1
	b	.L996
.L975:
	ldr	r3, [r4, #8]
	str	r0, [r4, #64]
	cbnz	r3, .L969
	str	r0, [r4, #8]
.L969:
	ldrsb	r3, [r4, #48]
	cmp	r3, #0
	bge	.L977
	ldr	r2, .L997
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	add	r1, r4, #84
	ldr	r2, [r4, #68]
	movs	r3, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L978
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L977:
	ldr	r1, [r4, #64]
	mov	r0, r8
	bl	clust2sect
	cmp	r0, #0
	beq	.L979
	cmp	r6, #512
	add	r2, r7, r0
	bcc	.L980
	ldrh	r1, [r8, #10]
	add	r0, r7, r6, lsr #9
	cmp	r0, r1
	it	gt
	subgt	r1, r1, r7
	lsr	r3, r6, #9
	it	gt
	uxthgt	r3, r1
	ldr	r1, [fp]
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	adds	r1, r1, #1
	str	r1, [fp]
	mov	r1, r9
	strd	r2, r3, [sp, #8]
	bl	disk_write
	cmp	r0, #0
	bne	.L978
	ldr	r1, [r4, #68]
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	subs	r1, r1, r2
	cmp	r1, r3
	bcs	.L982
	mov	r2, #512
	add	r1, r9, r1, lsl #9
	add	r0, r4, #84
	str	r3, [sp, #8]
	bl	memcpy
	ldrb	r2, [r4, #48]	@ zero_extendqisi2
	ldr	r3, [sp, #8]
	and	r2, r2, #127
	strb	r2, [r4, #48]
.L982:
	lsls	r7, r3, #9
	uxth	r7, r7
.L983:
	ldrd	r3, r2, [r4, #56]
	ldrd	r0, r1, [r4, #16]
	adds	r3, r7, r3
	adc	r2, r2, #0
	cmp	r0, r3
	sbcs	ip, r1, r2
	strd	r3, r2, [r4, #56]
	it	cc
	movcc	r0, r3
	ldrh	r3, [r10]
	add	r9, r9, r7
	add	r3, r3, r7
	it	cc
	movcc	r1, r2
	subs	r7, r6, r7
	strd	r0, r1, [r4, #16]
	uxth	r6, r7
	strh	r3, [r10]	@ movhi
	b	.L966
.L980:
	ldr	r1, [r4, #68]
	cmp	r1, r2
	ldrd	r7, r3, [r4, #56]
	beq	.L984
	ldrd	r0, r1, [r4, #16]
	cmp	r7, r0
	sbcs	r3, r3, r1
	bcs	.L984
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	str	r2, [sp, #8]
	movs	r3, #1
	add	r1, r4, #84
	bl	disk_read
	ldr	r2, [sp, #8]
	cmp	r0, #0
	bne	.L978
.L984:
	str	r2, [r4, #68]
.L967:
	ldr	r0, [r4, #56]
	ldr	r3, [sp, #4]
	ubfx	r0, r0, #0, #9
	rsb	r7, r0, #512
	uxth	r7, r7
	cmp	r7, r6
	it	cs
	movcs	r7, r6
	add	r0, r0, r3
	mov	r2, r7
	mov	r1, r9
	bl	memcpy
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orn	r3, r3, #127
	strb	r3, [r4, #48]
	b	.L983
.L988:
	movs	r5, #7
	b	.L964
.L998:
	.align	2
.L997:
	.word	WriteCnt
	.size	f_write, .-f_write
	.section	.text.f_sync,"ax",%progbits
	.align	1
	.global	f_sync
	.syntax unified
	.thumb
	.thumb_func
	.type	f_sync, %function
f_sync:
	@ args = 0, pretend = 0, frame = 1224
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #1224
	add	r1, sp, #4
	mov	r5, r0
	bl	validate
	mov	r4, r0
	cmp	r0, #0
	bne	.L1000
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	ands	r4, r3, #64
	beq	.L1000
	lsls	r3, r3, #24
	ldr	r6, [sp, #4]
	bpl	.L1001
	ldr	r2, .L1008
	ldrb	r0, [r6, #1]	@ zero_extendqisi2
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	add	r1, r5, #84
	ldr	r2, [r5, #68]
	movs	r3, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L1003
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r5, #48]
.L1001:
	bl	get_fattime
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r8, r0
	bne	.L1002
	mov	r0, r5
	bl	fill_first_frag
	mov	r4, r0
	cmp	r0, #0
	bne	.L1000
	ldr	r1, [r5, #64]
	mov	r2, #-1
	mov	r0, r5
	bl	fill_last_frag
	mov	r4, r0
	cmp	r0, #0
	bne	.L1000
	add	r3, sp, #104
	str	r3, [r6, #12]
	add	r3, sp, #616
	str	r3, [r6, #16]
	ldr	r3, [r5]
	str	r3, [sp, #8]
	ldr	r3, [r5, #32]
	str	r3, [sp, #16]
	ldr	r3, [r5, #36]
	strb	r3, [sp, #15]
	bic	r3, r3, #255
	strd	r3, r0, [sp, #24]
	ldr	r1, [r5, #40]
	str	r1, [sp, #96]
	add	r0, sp, #8
	bl	dir_sdi
	mov	r4, r0
	cmp	r0, #0
	bne	.L1000
	add	r0, sp, #8
	bl	load_xdir
	mov	r4, r0
	cmp	r0, #0
	bne	.L1000
	ldr	r2, [r6, #16]
	ldrb	r3, [r2, #4]	@ zero_extendqisi2
	orr	r3, r3, #32
	strb	r3, [r2, #4]
	ldrb	r3, [r5, #7]	@ zero_extendqisi2
	ldr	r2, [r6, #16]
	orr	r3, r3, #1
	strb	r3, [r2, #33]
	ldr	r0, [r6, #16]
	ldr	r1, [r5, #8]
	adds	r0, r0, #52
	bl	st_dword
	ldr	r0, [r6, #16]
	ldrd	r2, [r5, #16]
	adds	r0, r0, #56
	bl	st_qword
	ldr	r0, [r6, #16]
	ldrd	r2, [r5, #16]
	adds	r0, r0, #40
	bl	st_qword
	ldr	r0, [r6, #16]
	mov	r1, r8
	adds	r0, r0, #12
	bl	st_dword
	ldr	r3, [r6, #16]
	strb	r4, [r3, #21]
	ldr	r3, [r6, #16]
	add	r0, sp, #8
	strb	r4, [r3, #16]
	strb	r4, [r3, #17]
	strb	r4, [r3, #18]
	strb	r4, [r3, #19]
	bl	store_xdir
	mov	r4, r0
	cbnz	r0, .L1000
.L1007:
	mov	r0, r6
	bl	sync_fs
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	bic	r3, r3, #64
	mov	r4, r0
	strb	r3, [r5, #48]
.L1000:
	mov	r0, r4
	add	sp, sp, #1224
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L1002:
	ldr	r1, [r5, #72]
	mov	r0, r6
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L1000
	ldr	r7, [r5, #76]
	ldrb	r3, [r7, #11]	@ zero_extendqisi2
	orr	r3, r3, #32
	strb	r3, [r7, #11]
	ldr	r2, [r5, #8]
	ldr	r0, [r5]
	mov	r1, r7
	bl	st_clust
	ldr	r1, [r5, #16]
	add	r0, r7, #28
	bl	st_dword
	mov	r1, r8
	add	r0, r7, #22
	bl	st_dword
	movs	r3, #1
	strb	r4, [r7, #18]
	strb	r4, [r7, #19]
	strb	r3, [r6, #3]
	b	.L1007
.L1003:
	movs	r4, #1
	b	.L1000
.L1009:
	.align	2
.L1008:
	.word	WriteCnt
	.size	f_sync, .-f_sync
	.section	.text.f_close,"ax",%progbits
	.align	1
	.global	f_close
	.syntax unified
	.thumb
	.thumb_func
	.type	f_close, %function
f_close:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	bl	f_sync
	cbnz	r0, .L1011
	add	r1, sp, #4
	mov	r0, r4
	bl	validate
	cbnz	r0, .L1011
	str	r0, [r4]
.L1011:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	f_close, .-f_close
	.section	.text.f_lseek,"ax",%progbits
	.align	1
	.global	f_lseek
	.syntax unified
	.thumb
	.thumb_func
	.type	f_lseek, %function
f_lseek:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	add	r1, sp, #12
	mov	r4, r0
	mov	r5, r2
	mov	r6, r3
	bl	validate
	mov	r7, r0
	cmp	r0, #0
	bne	.L1013
	ldrb	r7, [r4, #49]	@ zero_extendqisi2
	cmp	r7, #0
	bne	.L1013
	ldr	r8, [sp, #12]
	ldrb	r3, [r8]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L1014
.L1017:
	ldr	r3, [r4, #80]
	cmp	r3, #0
	bne	.L1015
	ldrb	r2, [r8]	@ zero_extendqisi2
	cmp	r2, #4
	beq	.L1032
	mov	r2, #-1
	cmp	r2, r5
	sbcs	r1, r3, r6
	itt	cc
	movcc	r5, r2
	movcc	r6, r3
.L1032:
	ldrd	r0, r1, [r4, #16]
	cmp	r0, r5
	sbcs	ip, r1, r6
	ldrd	r3, r2, [r4, #56]
	bcs	.L1034
	ldrb	ip, [r4, #48]	@ zero_extendqisi2
	tst	ip, #2
	beq	.L1054
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #56]
.L1035:
	ldrh	r9, [r8, #10]
	orrs	r1, r3, r2
	lsl	r9, r9, #9
	beq	.L1037
	adds	fp, r3, #-1
	adc	r10, r2, #-1
	subs	r0, r5, #1
	sbc	r1, r6, #0
	mov	r2, r9
	movs	r3, #0
	bl	__aeabi_uldivmod
	movs	r3, #0
	strd	r0, r1, [sp]
	mov	r2, r9
	mov	r0, fp
	mov	r1, r10
	bl	__aeabi_uldivmod
	ldr	r3, [sp]
	cmp	r3, r0
	ldr	r3, [sp, #4]
	sbcs	r3, r3, r1
	bcc	.L1037
	rsb	r3, r9, #0
	and	r3, r3, fp
	strd	r3, r10, [r4, #56]
	ldr	r1, [r4, #64]
	subs	r3, r5, r3
	mov	r5, r3
	sbc	r6, r6, r10
.L1038:
	cmp	r1, #0
	beq	.L1042
	b	.L1041
.L1014:
	ldr	r1, [r4, #64]
	mov	r2, #-1
	mov	r0, r4
	bl	fill_last_frag
	cmp	r0, #0
	beq	.L1017
	mov	r7, r0
	b	.L1013
.L1015:
	cmp	r6, #-1
	it	eq
	cmpeq	r5, #-1
	bne	.L1018
	mov	r5, r3
	ldr	r9, [r4, #8]
	ldr	fp, [r5], #4
	movs	r6, #2
	cmp	r9, #0
	beq	.L1019
.L1024:
	mov	r0, r9
	mov	r10, #0
.L1022:
	mov	r1, r0
	str	r0, [sp]
	mov	r0, r4
	bl	get_fat
	cmp	r0, #1
	ldr	r1, [sp]
	add	r10, r10, #1
	bhi	.L1020
.L1028:
	movs	r7, #2
.L1077:
	strb	r7, [r4, #49]
.L1013:
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1052:
	mov	r9, r0
	b	.L1024
.L1020:
	adds	r3, r0, #1
	bne	.L1021
.L1031:
	movs	r7, #1
	b	.L1077
.L1021:
	adds	r1, r1, #1
	cmp	r1, r0
	beq	.L1022
	adds	r6, r6, #2
	cmp	fp, r6
	itttt	cs
	movcs	r3, r5
	strcs	r10, [r3], #8
	strcs	r9, [r5, #4]
	movcs	r5, r3
	ldr	r3, [r8, #28]
	cmp	r3, r0
	bhi	.L1052
.L1019:
	ldr	r3, [r4, #80]
	cmp	r6, fp
	str	r6, [r3]
	bhi	.L1053
	movs	r3, #0
	str	r3, [r5]
	b	.L1013
.L1018:
	ldrd	r9, r3, [r4, #16]
	cmp	r5, r9
	sbcs	r2, r6, r3
	itt	cc
	movcc	r9, r5
	movcc	r3, r6
	orrs	r2, r9, r3
	strd	r9, r3, [r4, #56]
	beq	.L1013
	adds	r10, r9, #-1
	adc	r6, r3, #-1
	mov	r2, r10
	mov	r3, r6
	mov	r0, r4
	bl	clmt_clust
	mov	r1, r0
	str	r0, [r4, #64]
	mov	r0, r8
	bl	clust2sect
	cmp	r0, #0
	beq	.L1028
	ubfx	r1, r9, #0, #9
	ldrh	r5, [r8, #10]
	cmp	r1, #0
	beq	.L1013
	lsr	r2, r10, #9
	orr	r2, r2, r6, lsl #23
	subs	r5, r5, #1
	ands	r5, r5, r2
	add	r5, r5, r0
.L1085:
	ldr	r2, [r4, #68]
	cmp	r2, r5
	beq	.L1013
	ldrsb	r3, [r4, #48]
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	cmp	r3, #0
	add	r6, r4, #84
	bge	.L1049
	ldr	r1, .L1086
	ldr	r3, [r1]
	adds	r3, r3, #1
	str	r3, [r1]
	movs	r3, #1
	mov	r1, r6
	bl	disk_write
	cmp	r0, #0
	bne	.L1031
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L1049:
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r2, r5
	mov	r1, r6
	bl	disk_read
	cmp	r0, #0
	bne	.L1031
	str	r5, [r4, #68]
	b	.L1013
.L1054:
	mov	r5, r0
	mov	r6, r1
.L1034:
	movs	r1, #0
	movs	r0, #0
	strd	r0, [r4, #56]
	orrs	r1, r5, r6
	bne	.L1035
.L1042:
	movs	r5, #0
.L1036:
	ldrd	r3, r2, [r4, #56]
	ldrd	r0, r1, [r4, #16]
	cmp	r0, r3
	sbcs	r1, r1, r2
	itt	cc
	strdcc	r3, r2, [r4, #16]
	ldrbcc	r2, [r4, #48]	@ zero_extendqisi2
	ubfx	r3, r3, #0, #9
	itt	cc
	orrcc	r2, r2, #64
	strbcc	r2, [r4, #48]
	cmp	r3, #0
	beq	.L1013
	b	.L1085
.L1037:
	ldr	r1, [r4, #8]
	cbz	r1, .L1039
	str	r1, [r4, #64]
.L1041:
	mov	r10, #0
.L1040:
	cmp	r9, r5
	sbcs	r0, r10, r6
	ldrd	r3, r2, [r4, #56]
	bcc	.L1047
.L1045:
	ldrd	r3, r2, [r4, #56]
	adds	r3, r3, r5
	adc	r2, r6, r2
	strd	r3, r2, [r4, #56]
	ubfx	r3, r5, #0, #9
	cmp	r3, #0
	beq	.L1042
	mov	r0, r8
	bl	clust2sect
	cmp	r0, #0
	beq	.L1028
	lsrs	r5, r5, #9
	orr	r5, r5, r6, lsl #23
	add	r5, r5, r0
	b	.L1036
.L1039:
	mov	r0, r4
	bl	create_chain
	cmp	r0, #1
	mov	r1, r0
	beq	.L1028
	adds	r2, r0, #1
	beq	.L1031
	str	r0, [r4, #8]
	str	r0, [r4, #64]
	b	.L1038
.L1047:
	subs	r5, r5, r9
	ldrb	lr, [r4, #48]	@ zero_extendqisi2
	sbc	r6, r6, #0
	adds	r3, r9, r3
	adc	r0, r2, #0
	tst	lr, #2
	strd	r3, r0, [r4, #56]
	beq	.L1043
	ldr	r2, [r4, #20]
	str	r2, [sp]
	ldr	r2, [r4, #16]
	cmp	r2, r3
	ldr	r2, [sp]
	sbcs	r2, r2, r0
	ittt	cc
	orrcc	lr, lr, #64
	strdcc	r3, r0, [r4, #16]
	strbcc	lr, [r4, #48]
	mov	r0, r4
	bl	create_chain
	mov	r1, r0
	cbnz	r0, .L1046
	mov	r5, r0
	mov	r6, r0
	b	.L1045
.L1043:
	mov	r0, r4
	bl	get_fat
	mov	r1, r0
.L1046:
	adds	r3, r1, #1
	beq	.L1031
	cmp	r1, #1
	bls	.L1028
	ldr	r3, [r8, #28]
	cmp	r3, r1
	bls	.L1028
	str	r1, [r4, #64]
	b	.L1040
.L1053:
	movs	r7, #17
	b	.L1013
.L1087:
	.align	2
.L1086:
	.word	WriteCnt
	.size	f_lseek, .-f_lseek
	.section	.text.f_opendir,"ax",%progbits
	.align	1
	.global	f_opendir
	.syntax unified
	.thumb
	.thumb_func
	.type	f_opendir, %function
f_opendir:
	@ args = 0, pretend = 0, frame = 1136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #1136
	mov	r4, r0
	str	r1, [sp, #4]
	cmp	r0, #0
	beq	.L1095
	movs	r2, #0
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	cbnz	r0, .L1090
	ldr	r5, [sp, #12]
	str	r5, [r4]
	add	r3, sp, #16
	str	r3, [r5, #12]
	add	r3, sp, #528
	mov	r2, r0
	ldr	r1, [sp, #4]
	str	r3, [r5, #16]
	mov	r0, r4
	bl	follow_path_near
	cbz	r0, .L1091
	cmp	r0, #4
	bne	.L1090
.L1093:
	movs	r0, #5
.L1090:
	movs	r3, #0
	str	r3, [r4]
	b	.L1089
.L1091:
	ldrsb	r3, [r4, #75]
	cmp	r3, #0
	blt	.L1092
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bpl	.L1093
	ldrb	r0, [r5]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L1094
	ldr	r3, [r4, #8]
	str	r3, [r4, #32]
	ldr	r3, [r4, #16]
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	ldr	r6, [r5, #16]
	bic	r3, r3, #255
	orrs	r3, r3, r2
	str	r3, [r4, #36]
	ldr	r3, [r4, #88]
	str	r3, [r4, #40]
	ldr	r3, [r6, #52]	@ unaligned
	str	r3, [r4, #8]
	add	r0, r6, #56
	bl	ld_qword
	strd	r0, [r4, #16]
	ldrb	r3, [r6, #33]	@ zero_extendqisi2
	and	r3, r3, #2
	strb	r3, [r4, #7]
.L1092:
	ldrh	r3, [r5, #6]
	strh	r3, [r4, #4]	@ movhi
	movs	r1, #0
	mov	r0, r4
	bl	dir_sdi
	ldr	r3, .L1105
	ldr	r3, [r3]
	str	r3, [r4, #76]
	cmp	r0, #4
	mov	r3, #-1
	str	r3, [r4, #80]
	beq	.L1093
	cmp	r0, #0
	bne	.L1090
.L1089:
	add	sp, sp, #1136
	@ sp needed
	pop	{r4, r5, r6, pc}
.L1094:
	ldr	r1, [r4, #60]
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	b	.L1092
.L1095:
	movs	r0, #9
	b	.L1089
.L1106:
	.align	2
.L1105:
	.word	DirRev
	.size	f_opendir, .-f_opendir
	.section	.text.f_closedir,"ax",%progbits
	.align	1
	.global	f_closedir
	.syntax unified
	.thumb
	.thumb_func
	.type	f_closedir, %function
f_closedir:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r1, sp, #4
	mov	r4, r0
	bl	validate
	cbnz	r0, .L1108
	str	r0, [r4]
.L1108:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	f_closedir, .-f_closedir
	.section	.text.f_readdir,"ax",%progbits
	.align	1
	.global	f_readdir
	.syntax unified
	.thumb
	.thumb_func
	.type	f_readdir, %function
f_readdir:
	@ args = 0, pretend = 0, frame = 1128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	subw	sp, sp, #1132
	mov	r6, r1
	add	r1, sp, #4
	mov	r4, r0
	bl	validate
	mov	r5, r0
	cbnz	r0, .L1110
	mov	r3, #-1
	str	r3, [r4, #80]
	cbnz	r6, .L1111
	mov	r1, r0
	mov	r0, r4
	bl	dir_sdi
	ldr	r3, .L1123
	ldr	r3, [r3]
	str	r3, [r4, #76]
	mov	r5, r0
.L1110:
	mov	r0, r5
	addw	sp, sp, #1132
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L1111:
	ldr	r3, [sp, #4]
	add	r2, sp, #8
	str	r2, [r3, #12]
	add	r2, sp, #520
	mov	r1, r0
	str	r2, [r3, #16]
	mov	r0, r4
	bl	dir_read
	cbz	r0, .L1112
	cmp	r0, #4
	bne	.L1117
.L1116:
	mov	r1, r6
	mov	r0, r4
	bl	get_fileinfo
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #4
	it	ne
	movne	r5, r0
	b	.L1110
.L1112:
	ldr	r2, [r4, #88]
	ldr	r3, [r4, #48]
	ldr	r0, .L1123+4
	ldr	r1, [r4, #60]
	ldr	r7, .L1123+4
	cmp	r2, #-1
	it	ne
	movne	r3, r2
	ldrh	r2, [r4, #4]
	str	r3, [r4, #80]
	muls	r2, r0, r2
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	eors	r2, r2, r0
	ldrb	r0, [r3]	@ zero_extendqisi2
	cmp	r0, #4
	it	eq
	ldreq	r1, [r3, #16]
	str	r2, [r4, #84]
	itte	eq
	addeq	r1, r1, #35
	moveq	r3, #2
	movne	r3, #10
	movw	ip, #65535
.L1115:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	ldr	r0, [r4, #84]
	subs	r3, r3, #1
	eors	r2, r2, r0
	uxth	r3, r3
	muls	r2, r7, r2
	cmp	r3, ip
	str	r2, [r4, #84]
	bne	.L1115
	b	.L1116
.L1117:
	mov	r5, r0
	b	.L1110
.L1124:
	.align	2
.L1123:
	.word	DirRev
	.word	16777619
	.size	f_readdir, .-f_readdir
	.section	.text.f_telldir,"ax",%progbits
	.align	1
	.global	f_telldir
	.syntax unified
	.thumb
	.thumb_func
	.type	f_telldir, %function
f_telldir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #76
	mov	r3, r1
	ldm	r0, {r0, r1, r2}
	stm	r3, {r0, r1, r2}
	ldr	r2, .L1129
	ldr	r2, [r2]
	cmp	r0, r2
	mov	r0, #0
	bne	.L1126
	adds	r1, r1, #1
	bne	.L1127
.L1126:
	str	r0, [r3]
	movs	r0, #4
.L1127:
	bx	lr
.L1130:
	.align	2
.L1129:
	.word	DirRev
	.size	f_telldir, .-f_telldir
	.section	.text.f_seekdir,"ax",%progbits
	.align	1
	.global	f_seekdir
	.syntax unified
	.thumb
	.thumb_func
	.type	f_seekdir, %function
f_seekdir:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #288
	movs	r1, #0
	mov	r5, r0
	bl	f_readdir
	mov	r4, r0
	cbnz	r0, .L1132
	ldr	r3, .L1136
	ldr	r2, [r6]
	ldr	r3, [r3]
	cmp	r2, r3
	beq	.L1133
.L1135:
	movs	r4, #4
.L1134:
	movs	r1, #0
	mov	r0, r5
	bl	f_readdir
	b	.L1132
.L1133:
	ldr	r1, [r6, #4]
	mov	r0, r5
	bl	dir_sdi
	mov	r4, r0
	cmp	r0, #0
	bne	.L1134
	mov	r1, sp
	mov	r0, r5
	bl	f_readdir
	mov	r4, r0
	cmp	r0, #0
	bne	.L1134
	ldr	r2, [r5, #80]
	ldr	r3, [r6, #4]
	cmp	r2, r3
	bne	.L1135
	ldr	r2, [r5, #84]
	ldr	r3, [r6, #8]
	cmp	r2, r3
	bne	.L1135
.L1132:
	mov	r0, r4
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L1137:
	.align	2
.L1136:
	.word	DirRev
	.size	f_seekdir, .-f_seekdir
	.section	.text.f_stat,"ax",%progbits
	.align	1
	.global	f_stat
	.syntax unified
	.thumb
	.thumb_func
	.type	f_stat, %function
f_stat:
	@ args = 0, pretend = 0, frame = 1224
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	subw	sp, sp, #1228
	mov	r5, r1
	str	r0, [sp, #4]
	movs	r2, #0
	add	r1, sp, #8
	add	r0, sp, #4
	bl	find_volume
	mov	r4, r0
	cbnz	r0, .L1139
	ldr	r3, [sp, #8]
	ldr	r1, [sp, #4]
	add	r2, sp, #104
	str	r2, [r3, #12]
	add	r2, sp, #616
	str	r2, [r3, #16]
	mov	r2, r0
	add	r0, sp, #8
	bl	follow_path_near
	mov	r4, r0
	cbnz	r0, .L1139
	ldrsb	r3, [sp, #83]
	cmp	r3, #0
	blt	.L1141
	cbz	r5, .L1139
	mov	r1, r5
	add	r0, sp, #8
	bl	get_fileinfo
.L1139:
	mov	r0, r4
	addw	sp, sp, #1228
	@ sp needed
	pop	{r4, r5, pc}
.L1141:
	movs	r4, #6
	b	.L1139
	.size	f_stat, .-f_stat
	.section	.text.f_getfree,"ax",%progbits
	.align	1
	.global	f_getfree
	.syntax unified
	.thumb
	.thumb_func
	.type	f_getfree, %function
f_getfree:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #64
	mov	r8, r1
	str	r0, [sp, #4]
	mov	r6, r2
	add	r1, sp, #12
	movs	r2, #0
	add	r0, sp, #4
	bl	find_volume
	mov	r5, r0
	cbnz	r0, .L1146
	ldr	r4, [sp, #12]
	str	r4, [r6]
	ldrd	r3, r9, [r4, #24]
	sub	r7, r9, #2
	cmp	r3, r7
	bhi	.L1147
	str	r3, [r8]
.L1146:
	mov	r0, r5
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L1147:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L1148
	str	r4, [sp, #16]
	movs	r7, #2
	mov	r6, r0
.L1151:
	mov	r1, r7
	add	r0, sp, #16
	bl	get_fat
	adds	r3, r0, #1
	beq	.L1164
	cmp	r0, #1
	beq	.L1165
	cbnz	r0, .L1150
	adds	r6, r6, #1
.L1150:
	ldr	r3, [r4, #28]
	adds	r7, r7, #1
	cmp	r3, r7
	bhi	.L1151
.L1149:
	str	r6, [r8]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	str	r6, [r4, #24]
	orr	r3, r3, #1
	strb	r3, [r4, #4]
	b	.L1146
.L1148:
	cmp	r3, #4
	bne	.L1152
	ldr	r1, [r4, #48]
	mov	r9, r0
	mov	r6, r0
.L1157:
	cmp	r9, #0
	bne	.L1153
	mov	r0, r4
	add	r10, r1, #1
	bl	move_window
	cmp	r0, #0
	bne	.L1168
	mov	r1, r10
.L1153:
	add	r3, r4, r9
	ldrb	r3, [r3, #56]	@ zero_extendqisi2
	cmp	r7, #0
	beq	.L1149
	sub	r2, r7, #8
.L1156:
	lsls	r0, r3, #31
	add	r7, r7, #-1
	it	pl
	addpl	r6, r6, #1
	cmp	r7, r2
	lsr	r3, r3, #1
	beq	.L1155
	cmp	r7, #0
	bne	.L1156
.L1155:
	add	r9, r9, #1
	ubfx	r9, r9, #0, #9
	cmp	r7, #0
	bne	.L1157
	b	.L1149
.L1152:
	ldr	r1, [r4, #40]
	mov	r2, r0
	mov	r3, r0
	mov	r6, r0
.L1163:
	cbnz	r3, .L1158
	mov	r0, r4
	adds	r7, r1, #1
	bl	move_window
	cbnz	r0, .L1168
	add	r2, r4, #56
	mov	r1, r7
	mov	r3, #512
.L1158:
	ldrb	r0, [r4]	@ zero_extendqisi2
	cmp	r0, #2
	bne	.L1159
	ldrh	r0, [r2]	@ unaligned
	cbnz	r0, .L1160
	adds	r6, r6, #1
.L1160:
	adds	r2, r2, #2
	subs	r3, r3, #2
.L1177:
	subs	r9, r9, #1
	uxth	r3, r3
	bne	.L1163
	b	.L1149
.L1159:
	ldr	r0, [r2]	@ unaligned
	bics	r0, r0, #-268435456
	it	eq
	addeq	r6, r6, #1
	adds	r2, r2, #4
	subs	r3, r3, #4
	b	.L1177
.L1164:
	movs	r5, #1
	b	.L1149
.L1165:
	movs	r5, #2
	b	.L1149
.L1168:
	mov	r5, r0
	b	.L1149
	.size	f_getfree, .-f_getfree
	.section	.text.f_truncate,"ax",%progbits
	.align	1
	.global	f_truncate
	.syntax unified
	.thumb
	.thumb_func
	.type	f_truncate, %function
f_truncate:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r1, sp, #4
	mov	r4, r0
	bl	validate
	mov	r5, r0
	cmp	r0, #0
	bne	.L1179
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L1179
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	lsls	r1, r3, #30
	bpl	.L1192
	ldrd	r3, r2, [r4, #56]
	ldrd	r0, r1, [r4, #16]
	cmp	r3, r0
	sbcs	r1, r2, r1
	bcs	.L1179
	orrs	r3, r3, r2
	bne	.L1181
	ldr	r1, [r4, #8]
	mov	r2, r5
	mov	r0, r4
	bl	remove_chain
	str	r5, [r4, #8]
.L1182:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
	cbz	r0, .L1189
	b	.L1185
.L1181:
	ldr	r1, [r4, #64]
	mov	r0, r4
	bl	get_fat
	adds	r2, r0, #1
	mov	r1, r0
	beq	.L1183
	cmp	r0, #1
	bne	.L1184
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
	movs	r0, #2
.L1185:
	strb	r0, [r4, #49]
	mov	r5, r0
	b	.L1179
.L1184:
	ldr	r3, [sp, #4]
	ldr	r3, [r3, #28]
	cmp	r3, r0
	bls	.L1193
	ldr	r2, [r4, #64]
	mov	r0, r4
	bl	remove_chain
	b	.L1182
.L1183:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L1188:
	movs	r0, #1
	b	.L1185
.L1193:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L1189:
	lsls	r3, r3, #24
	bpl	.L1179
	ldr	r2, .L1194
	ldr	r0, [sp, #4]
	ldr	r3, [r2]
	ldrb	r0, [r0, #1]	@ zero_extendqisi2
	adds	r3, r3, #1
	str	r3, [r2]
	add	r1, r4, #84
	ldr	r2, [r4, #68]
	movs	r3, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L1188
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L1179:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L1192:
	movs	r5, #7
	b	.L1179
.L1195:
	.align	2
.L1194:
	.word	WriteCnt
	.size	f_truncate, .-f_truncate
	.section	.text.f_unlink,"ax",%progbits
	.align	1
	.global	f_unlink
	.syntax unified
	.thumb
	.thumb_func
	.type	f_unlink, %function
f_unlink:
	@ args = 0, pretend = 0, frame = 1376
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #1376
	movs	r2, #2
	str	r0, [sp, #4]
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	ldr	r5, [sp, #12]
	str	r5, [sp, #64]
	cbnz	r0, .L1197
	add	r3, sp, #256
	str	r3, [r5, #12]
	add	r3, sp, #768
	str	r3, [r5, #16]
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	ldr	r4, .L1221
	cbnz	r3, .L1198
	ldr	r3, .L1221+4
	ldr	r2, [r4, #8]
	ldr	r3, [r3]
	cmp	r2, r3
	bne	.L1198
	ldr	r3, [r4]
	cmp	r5, r3
	bne	.L1198
	ldrh	r2, [r4, #4]
	ldrh	r3, [r5, #6]
	cmp	r2, r3
	beq	.L1199
.L1198:
	ldr	r0, .L1221
	movs	r2, #28
	movs	r1, #0
	bl	memset
	ldrh	r3, [r5, #6]
	str	r5, [r4]
	strh	r3, [r4, #4]	@ movhi
.L1199:
	ldr	r6, [sp, #4]
	movs	r3, #1
	movs	r2, #0
	mov	r1, r6
	add	r0, sp, #64
	strb	r3, [r4, #6]
	bl	follow_path_near
	cmp	r0, #1
	bls	.L1200
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	movs	r2, #0
	cmp	r3, #2
	strb	r2, [r4, #6]
	beq	.L1201
.L1197:
	add	sp, sp, #1376
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L1201:
	mov	r1, r6
	add	r0, sp, #64
	bl	follow_path_near
.L1200:
	movs	r3, #0
	strb	r3, [r4, #6]
	cmp	r0, #0
	bne	.L1197
	ldrsb	r3, [sp, #139]
	cmp	r3, #0
	blt	.L1211
	ldrb	r7, [sp, #70]	@ zero_extendqisi2
	lsls	r3, r7, #31
	bpl	.L1202
.L1207:
	movs	r0, #7
	b	.L1197
.L1202:
	ldrb	r0, [r5]	@ zero_extendqisi2
	str	r5, [sp, #16]
	cmp	r0, #4
	and	r7, r7, #16
	bne	.L1203
	ldr	r8, [r5, #16]
	ldr	r6, [r8, #52]	@ unaligned
	str	r6, [sp, #24]
	add	r0, r8, #56
	bl	ld_qword
	ldrb	r3, [r8, #33]	@ zero_extendqisi2
	and	r3, r3, #2
	strd	r0, r1, [sp, #32]
	strb	r3, [sp, #23]
	cbnz	r7, .L1204
.L1205:
	add	r0, sp, #64
	bl	dir_remove
	cmp	r0, #0
	bne	.L1197
	cbnz	r6, .L1208
.L1210:
	mov	r0, r5
	bl	sync_fs
	cmp	r0, #0
	bne	.L1197
	ldr	r3, .L1221+4
	ldr	r3, [r3]
	str	r3, [r4, #8]
	b	.L1197
.L1203:
	ldr	r1, [sp, #124]
	bl	ld_clust.isra.0
	mov	r6, r0
	cmp	r7, #0
	beq	.L1205
	str	r5, [sp, #160]
	str	r0, [sp, #168]
.L1206:
	movs	r1, #0
	add	r0, sp, #160
	bl	dir_sdi
	cmp	r0, #0
	bne	.L1197
	mov	r1, r0
	add	r0, sp, #160
	bl	dir_read
	cmp	r0, #0
	beq	.L1207
	cmp	r0, #4
	bne	.L1197
	b	.L1205
.L1204:
	strd	r0, r1, [sp, #176]
	str	r5, [sp, #160]
	str	r6, [sp, #168]
	strb	r3, [sp, #167]
	b	.L1206
.L1208:
	mov	r2, r0
	mov	r1, r6
	add	r0, sp, #16
	bl	remove_chain
	cmp	r0, #0
	bne	.L1197
	b	.L1210
.L1211:
	movs	r0, #6
	b	.L1197
.L1222:
	.align	2
.L1221:
	.word	DirHint
	.word	WriteCnt
	.size	f_unlink, .-f_unlink
	.section	.text.f_mkdir,"ax",%progbits
	.align	1
	.global	f_mkdir
	.syntax unified
	.thumb
	.thumb_func
	.type	f_mkdir, %function
f_mkdir:
	@ args = 0, pretend = 0, frame = 1232
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	subw	sp, sp, #1236
	movs	r2, #2
	str	r0, [sp, #4]
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	ldr	r5, [sp, #12]
	str	r5, [sp, #16]
	mov	r4, r0
	mov	r7, r0
	cmp	r0, #0
	bne	.L1239
	add	r3, sp, #112
	str	r3, [r5, #12]
	add	r3, sp, #624
	mov	r2, r0
	ldr	r1, [sp, #4]
	str	r3, [r5, #16]
	add	r0, sp, #16
	bl	follow_path_near
	mov	r4, r0
	cmp	r0, #0
	beq	.L1236
	cmp	r0, #4
	bne	.L1239
	mov	r1, r7
	add	r0, sp, #16
	bl	create_chain
	ldrh	r3, [r5, #10]
	lsls	r3, r3, #9
	strd	r3, r7, [sp, #32]
	mov	r6, r0
	cbz	r0, .L1237
	cmp	r0, #1
	beq	.L1238
	adds	r3, r0, #1
	bne	.L1226
	bl	get_fattime
	movs	r4, #1
.L1227:
	movs	r2, #0
	mov	r1, r6
	add	r0, sp, #16
	bl	remove_chain
	b	.L1239
.L1237:
	movs	r4, #7
.L1225:
	bl	get_fattime
	b	.L1227
.L1238:
	movs	r4, #2
	b	.L1225
.L1226:
	mov	r0, r5
	bl	sync_window
	mov	r4, r0
	bl	get_fattime
	mov	r7, r0
	cmp	r4, #0
	bne	.L1227
	mov	r1, r6
	mov	r0, r5
	bl	clust2sect
	add	r8, r5, #56
	mov	r2, #512
	mov	r10, r0
	mov	r1, r4
	mov	r0, r8
	bl	memset
	ldrb	r2, [r5]	@ zero_extendqisi2
	cmp	r2, #4
	beq	.L1228
	movs	r2, #11
	movs	r1, #32
	mov	r0, r8
	bl	memset
	mov	r9, #46
	movs	r2, #16
	strb	r2, [r5, #67]
	mov	r1, r7
	add	r0, r5, #78
	strb	r9, [r5, #56]
	bl	st_dword
	add	r4, r5, #88
	mov	r2, r6
	mov	r1, r8
	mov	r0, r5
	bl	st_clust
	movs	r2, #32
	mov	r1, r8
	mov	r0, r4
	bl	memcpy
	ldrb	r1, [r5]	@ zero_extendqisi2
	ldr	r2, [sp, #24]
	strb	r9, [r5, #89]
	cmp	r1, #3
	bne	.L1229
	ldr	r1, [r5, #44]
	cmp	r1, r2
	it	eq
	moveq	r2, #0
.L1229:
	mov	r1, r4
	mov	r0, r5
	bl	st_clust
.L1228:
	ldrh	r9, [r5, #10]
	add	r9, r9, r10
.L1230:
	cmp	r10, r9
	bne	.L1231
	add	r0, sp, #16
	bl	dir_register
	mov	r4, r0
	cmp	r0, #0
	bne	.L1227
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L1233
	ldr	r0, [r5, #16]
	mov	r1, r7
	adds	r0, r0, #12
	bl	st_dword
	ldr	r0, [r5, #16]
	mov	r1, r6
	adds	r0, r0, #52
	bl	st_dword
	ldr	r4, [sp, #32]
	ldr	r0, [r5, #16]
	mov	r1, r4
	adds	r0, r0, #56
	bl	st_dword
	ldr	r0, [r5, #16]
	mov	r1, r4
	adds	r0, r0, #40
	bl	st_dword
	ldr	r3, [r5, #16]
	movs	r2, #3
	strb	r2, [r3, #33]
	ldr	r3, [r5, #16]
	movs	r2, #16
	strb	r2, [r3, #4]
	add	r0, sp, r2
	bl	store_xdir
	mov	r4, r0
	cbnz	r0, .L1239
.L1234:
	mov	r0, r5
	bl	sync_fs
	mov	r4, r0
.L1239:
	mov	r0, r4
	addw	sp, sp, #1236
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1231:
	mov	r3, #1
	str	r10, [r5, #52]
	strb	r3, [r5, #3]
	mov	r0, r5
	bl	sync_window
	add	fp, r10, #1
	mov	r4, r0
	cmp	r0, #0
	bne	.L1227
	mov	r1, r0
	mov	r2, #512
	mov	r0, r8
	bl	memset
	mov	r10, fp
	b	.L1230
.L1233:
	ldr	r4, [sp, #76]
	mov	r1, r7
	add	r0, r4, #22
	bl	st_dword
	mov	r2, r6
	mov	r1, r4
	mov	r0, r5
	bl	st_clust
	movs	r3, #16
	strb	r3, [r4, #11]
	movs	r3, #1
	strb	r3, [r5, #3]
	b	.L1234
.L1236:
	movs	r4, #8
	b	.L1239
	.size	f_mkdir, .-f_mkdir
	.section	.text.f_rename,"ax",%progbits
	.align	1
	.global	f_rename
	.syntax unified
	.thumb
	.thumb_func
	.type	f_rename, %function
f_rename:
	@ args = 0, pretend = 0, frame = 1392
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	subw	sp, sp, #1396
	strd	r1, r0, [sp]
	mov	r0, sp
	bl	get_ldnumber
	movs	r2, #2
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	cbnz	r0, .L1248
	ldr	r4, [sp, #12]
	ldr	r1, [sp, #4]
	str	r4, [sp, #80]
	add	r3, sp, #272
	str	r3, [r4, #12]
	add	r3, sp, #784
	mov	r2, r0
	str	r3, [r4, #16]
	add	r0, sp, #80
	bl	follow_path_near
	cbnz	r0, .L1248
	ldrb	r5, [sp, #155]	@ zero_extendqisi2
	ands	r5, r5, #160
	bne	.L1258
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r6, [sp]
	cmp	r3, #4
	bne	.L1249
	ldr	r1, [r4, #16]
	movs	r2, #64
	add	r0, sp, #16
	bl	memcpy
	movs	r2, #96
	add	r1, sp, #80
	add	r0, sp, #176
	bl	memcpy
	mov	r2, r5
	mov	r1, r6
	add	r0, sp, #176
	bl	follow_path_near
	cmp	r0, #0
	bne	.L1250
	ldr	r2, [sp, #184]
	ldr	r3, [sp, #88]
	cmp	r2, r3
	beq	.L1251
.L1253:
	movs	r0, #8
.L1248:
	addw	sp, sp, #1396
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L1251:
	ldr	r2, [sp, #224]
	ldr	r3, [sp, #128]
	cmp	r2, r3
	bne	.L1253
.L1252:
	add	r0, sp, #176
	bl	dir_register
	cmp	r0, #0
	bne	.L1248
	ldr	r0, [r4, #16]
	movs	r2, #64
	add	r1, sp, #16
	ldrh	r5, [r0, #36]	@ unaligned
	ldrb	r7, [r0, #1]	@ zero_extendqisi2
	ldrb	r6, [r0, #35]	@ zero_extendqisi2
	bl	memcpy
	ldr	r3, [r4, #16]
	strb	r7, [r3, #1]
	ldr	r3, [r4, #16]
	strb	r6, [r3, #35]
	ldr	r3, [r4, #16]
	strb	r5, [r3, #36]
	lsrs	r5, r5, #8
	strb	r5, [r3, #37]
	add	r0, sp, #176
	bl	store_xdir
	cmp	r0, #0
	bne	.L1248
.L1254:
	add	r0, sp, #80
	bl	dir_remove
	cmp	r0, #0
	bne	.L1248
	mov	r0, r4
	bl	sync_fs
	b	.L1248
.L1250:
	cmp	r0, #4
	bne	.L1248
	b	.L1252
.L1249:
	ldr	r1, [sp, #140]
	movs	r2, #21
	adds	r1, r1, #11
	add	r0, sp, #16
	bl	memcpy
	movs	r2, #96
	add	r1, sp, #80
	add	r0, sp, #176
	bl	memcpy
	mov	r2, r5
	mov	r1, r6
	add	r0, sp, #176
	bl	follow_path_near
	cmp	r0, #0
	bne	.L1255
	ldr	r2, [sp, #184]
	ldr	r3, [sp, #88]
	cmp	r2, r3
	bne	.L1253
	ldr	r2, [sp, #224]
	ldr	r3, [sp, #128]
	cmp	r2, r3
	bne	.L1253
.L1256:
	add	r0, sp, #176
	bl	dir_register
	cmp	r0, #0
	bne	.L1248
	ldr	r5, [sp, #236]
	movs	r2, #19
	add	r1, sp, #18
	add	r0, r5, #13
	bl	memcpy
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	movs	r6, #1
	orr	r3, r3, #32
	strb	r3, [r5, #11]
	strb	r6, [r4, #3]
	ldrb	r3, [r5, #11]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bpl	.L1254
	ldr	r2, [sp, #88]
	ldr	r3, [sp, #184]
	cmp	r2, r3
	beq	.L1254
	mov	r1, r5
	ldrb	r0, [r4]	@ zero_extendqisi2
	bl	ld_clust.isra.0
	mov	r1, r0
	mov	r0, r4
	bl	clust2sect
	mov	r1, r0
	cbz	r0, .L1259
	mov	r0, r4
	bl	move_window
	cmp	r0, #0
	bne	.L1248
	ldrb	r3, [r4, #89]	@ zero_extendqisi2
	cmp	r3, #46
	bne	.L1254
	ldr	r2, [sp, #184]
	add	r1, r4, #88
	mov	r0, r4
	bl	st_clust
	strb	r6, [r4, #3]
	b	.L1254
.L1255:
	cmp	r0, #4
	bne	.L1248
	b	.L1256
.L1258:
	movs	r0, #6
	b	.L1248
.L1259:
	movs	r0, #2
	b	.L1248
	.size	f_rename, .-f_rename
	.section	.text.f_getlabel,"ax",%progbits
	.align	1
	.global	f_getlabel
	.syntax unified
	.thumb
	.thumb_func
	.type	f_getlabel, %function
f_getlabel:
	@ args = 0, pretend = 0, frame = 112
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #116
	mov	r5, r1
	str	r0, [sp, #4]
	mov	r7, r2
	add	r1, sp, #12
	movs	r2, #0
	add	r0, sp, #4
	bl	find_volume
	mov	r4, r0
	cmp	r0, #0
	bne	.L1264
	cbz	r5, .L1266
	ldr	r8, [sp, #12]
	str	r0, [sp, #24]
	mov	r1, r0
	add	r0, sp, #16
	str	r8, [sp, #16]
	bl	dir_sdi
	cmp	r0, #0
	bne	.L1268
	movs	r1, #1
	add	r0, sp, #16
	bl	dir_read
	cmp	r0, #0
	bne	.L1268
	ldrb	r3, [r8]	@ zero_extendqisi2
	ldr	r6, [sp, #76]
	cmp	r3, #4
	bne	.L1269
	add	r9, r6, #2
	mov	r8, r4
.L1270:
	ldrb	r2, [r6, #1]	@ zero_extendqisi2
	uxth	r3, r8
	cmp	r2, r3
	bhi	.L1272
	movs	r3, #0
	strb	r3, [r5, r8]
.L1266:
	cbz	r7, .L1264
	ldr	r5, [sp, #12]
	ldr	r1, [r5, #36]
	mov	r0, r5
	bl	move_window
	cmp	r0, #0
	bne	.L1280
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L1281
	cmp	r3, #4
	ite	eq
	moveq	r3, #100
	movne	r3, #39
.L1278:
	add	r5, r5, r3
	ldr	r3, [r5, #56]	@ unaligned
	str	r3, [r7]
.L1264:
	mov	r0, r4
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L1272:
	ldrh	r0, [r9], #2	@ unaligned
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	it	eq
	moveq	r0, #63
	strb	r0, [r5, r8]
	add	r8, r8, #1
	b	.L1270
.L1269:
	subs	r3, r6, #1
	subs	r2, r5, #1
	adds	r6, r6, #10
.L1273:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	strb	r1, [r2, #1]!
	cmp	r3, r6
	bne	.L1273
	add	r2, r5, #12
	movs	r3, #11
	movs	r0, #0
.L1275:
	strb	r0, [r2, #-1]!
	cmp	r3, #0
	beq	.L1266
	subs	r3, r3, #1
	uxth	r3, r3
	ldrb	r1, [r5, r3]	@ zero_extendqisi2
	cmp	r1, #32
	beq	.L1275
	b	.L1266
.L1268:
	cmp	r0, #4
	bne	.L1280
	movs	r3, #0
	strb	r3, [r5]
	b	.L1266
.L1281:
	movs	r3, #67
	b	.L1278
.L1280:
	mov	r4, r0
	b	.L1264
	.size	f_getlabel, .-f_getlabel
	.section	.text.f_setlabel,"ax",%progbits
	.align	1
	.global	f_setlabel
	.syntax unified
	.thumb
	.thumb_func
	.type	f_setlabel, %function
f_setlabel:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #136
	movs	r2, #2
	str	r0, [sp, #4]
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	mov	r4, r0
	cmp	r0, #0
	bne	.L1321
	ldr	r6, [sp, #12]
	ldr	r7, [sp, #4]
	str	r6, [sp, #40]
.L1297:
	uxth	r2, r0
	uxtah	r3, r7, r0
	ldrb	r2, [r7, r2]	@ zero_extendqisi2
	cmp	r2, #31
	mov	r5, r0
	add	r0, r0, #1
	bhi	.L1297
	ldrb	r2, [r6]	@ zero_extendqisi2
	cmp	r2, #4
	uxth	r5, r5
	bne	.L1299
	add	r8, sp, #16
	movs	r4, #0
.L1300:
	uxth	r3, r4
	cmp	r5, r3
	bhi	.L1304
	lsls	r3, r3, #1
	uxth	r5, r3
.L1305:
	movs	r1, #0
	add	r0, sp, #40
	str	r1, [sp, #48]
	bl	dir_sdi
	mov	r4, r0
	cbnz	r0, .L1321
	movs	r1, #1
	add	r0, sp, #40
	bl	dir_read
	cmp	r0, #0
	bne	.L1314
	ldrb	r3, [r6]	@ zero_extendqisi2
	ldr	r0, [sp, #100]
	cmp	r3, #4
	bne	.L1315
	lsrs	r3, r5, #1
	strb	r3, [r0, #1]
	mov	r2, r5
	add	r1, sp, #16
	adds	r0, r0, #2
.L1350:
	bl	memcpy
	b	.L1351
.L1304:
	ldrb	r0, [r7, r4]	@ zero_extendqisi2
	movs	r1, #1
	bl	ff_convert
	cbz	r0, .L1301
	ldr	r2, .L1352
.L1302:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cbz	r3, .L1303
	cmp	r0, r3
	bne	.L1302
.L1301:
	movs	r4, #6
.L1321:
	mov	r0, r4
	add	sp, sp, #136
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L1303:
	cmp	r4, #11
	add	r8, r8, #2
	beq	.L1301
	strb	r0, [r8, #-2]
	lsrs	r0, r0, #8
	strb	r0, [r8, #-1]
	adds	r4, r4, #1
	b	.L1300
.L1306:
	subs	r5, r5, #1
	uxth	r5, r5
.L1299:
	cmp	r5, #0
	beq	.L1305
	ldrb	r2, [r3, #-1]!	@ zero_extendqisi2
	cmp	r2, #32
	beq	.L1306
	movs	r4, #0
	strb	r4, [sp, #16]
	add	r8, r7, r5
.L1313:
	movs	r1, #1
	ldrb	r0, [r7], #1	@ zero_extendqisi2
	bl	ff_convert
	bl	ff_wtoupper
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	beq	.L1301
	ldr	r2, .L1352
.L1309:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cbz	r3, .L1308
	cmp	r3, r0
	bne	.L1309
	b	.L1301
.L1308:
	cmp	r0, #255
	bls	.L1310
	cmp	r4, #9
	bhi	.L1301
	add	r2, r4, #136
	adds	r3, r4, #1
	add	r4, sp, r2
	lsrs	r2, r0, #8
	uxth	r3, r3
	strb	r2, [r4, #-120]
	b	.L1312
.L1310:
	cmp	r4, #11
	beq	.L1301
	mov	r3, r4
.L1312:
	adds	r4, r3, #1
	adds	r3, r3, #136
	add	r3, sp, r3
	cmp	r7, r8
	uxth	r4, r4
	strb	r0, [r3, #-120]
	bne	.L1313
	cmp	r4, #11
	add	r3, sp, #16
	rsb	r2, r4, #11
	uxth	r2, r2
	add	r0, r3, r4
	it	hi
	movhi	r2, #0
	movs	r1, #32
	bl	memset
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	cmp	r3, #229
	bne	.L1305
	b	.L1301
.L1315:
	cbz	r5, .L1317
	movs	r2, #11
	add	r1, sp, #16
	b	.L1350
.L1317:
	movs	r3, #229
	strb	r3, [r0]
.L1351:
	movs	r3, #1
	strb	r3, [r6, #3]
	mov	r0, r6
	bl	sync_fs
.L1320:
	mov	r4, r0
	b	.L1321
.L1314:
	cmp	r0, #4
	bne	.L1320
	cmp	r5, #0
	beq	.L1321
	movs	r1, #1
	add	r0, sp, #40
	bl	dir_alloc
	mov	r4, r0
	cmp	r0, #0
	bne	.L1321
	ldr	r7, [sp, #100]
	mov	r1, r0
	movs	r2, #32
	mov	r0, r7
	bl	memset
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L1318
	movs	r3, #131
	strb	r3, [r7]
	lsrs	r3, r5, #1
	strb	r3, [r7, #1]
	mov	r2, r5
	add	r1, sp, #16
	adds	r0, r7, #2
	b	.L1350
.L1318:
	movs	r3, #8
	strb	r3, [r7, #11]
	movs	r2, #11
	add	r1, sp, #16
	mov	r0, r7
	b	.L1350
.L1353:
	.align	2
.L1352:
	.word	badchr.2
	.size	f_setlabel, .-f_setlabel
	.section	.text.f_expand,"ax",%progbits
	.align	1
	.global	f_expand
	.syntax unified
	.thumb
	.thumb_func
	.type	f_expand, %function
f_expand:
	@ args = 4, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	add	r1, sp, #20
	ldrb	fp, [sp, #64]	@ zero_extendqisi2
	mov	r7, r0
	mov	r9, r2
	mov	r10, r3
	bl	validate
	mov	r6, r0
	cmp	r0, #0
	bne	.L1383
	ldrb	r6, [r7, #49]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L1383
	orrs	r3, r9, r10
	bne	.L1356
.L1379:
	movs	r6, #7
	b	.L1383
.L1356:
	ldrd	r3, r2, [r7, #16]
	orrs	r3, r3, r2
	bne	.L1379
	ldrb	r3, [r7, #48]	@ zero_extendqisi2
	lsls	r1, r3, #30
	bpl	.L1379
	ldr	r4, [sp, #20]
	ldrb	r5, [r4]	@ zero_extendqisi2
	cmp	r5, #4
	beq	.L1358
	mov	r3, #-1
	cmp	r3, r9
	sbcs	r3, r6, r10
	bcc	.L1379
.L1358:
	ldrh	r2, [r4, #10]
	lsls	r2, r2, #9
	subs	r3, r2, #1
	tst	r3, r9
	mov	r0, r9
	mov	r3, #0
	mov	r1, r10
	ite	ne
	movne	r8, #1
	moveq	r8, #0
	bl	__aeabi_uldivmod
	ldr	r3, [r4, #20]
	cmp	r3, #1
	add	r8, r8, r0
	bls	.L1372
	ldr	r2, [r4, #28]
	cmp	r2, r3
	it	ls
	movls	r3, #2
.L1359:
	cmp	r5, #4
	bne	.L1373
	mov	r2, r8
	mov	r1, r3
	mov	r0, r4
	bl	find_bitmap
	mov	r5, r0
	cmp	r0, #0
	beq	.L1379
	adds	r2, r0, #1
	beq	.L1377
	cmp	fp, #0
	beq	.L1393
	mov	r1, r0
	movs	r3, #1
	mov	r2, r8
	mov	r0, r4
	bl	change_bitmap
	cmp	r0, #0
	bne	.L1381
	add	r0, r8, #-1
	add	r0, r0, r5
.L1362:
	str	r0, [r4, #20]
	movs	r3, #2
	strb	r3, [r7, #7]
	ldrb	r3, [r7, #48]	@ zero_extendqisi2
	str	r5, [r7, #8]
	orr	r3, r3, #64
	strb	r3, [r7, #48]
	ldrd	r3, r2, [r4, #24]
	subs	r2, r2, #2
	cmp	r3, r2
	strd	r9, r10, [r7, #16]
	bhi	.L1383
	sub	r3, r3, r8
	str	r3, [r4, #24]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r4, #4]
	b	.L1383
.L1372:
	movs	r3, #2
	b	.L1359
.L1373:
	mov	r5, r3
	mov	r1, r3
	movs	r2, #0
.L1360:
	mov	r0, r7
	strd	r3, r2, [sp, #8]
	str	r1, [sp, #4]
	bl	get_fat
	ldr	r1, [sp, #4]
	ldr	r3, [r4, #28]
	adds	r1, r1, #1
	cmp	r3, r1
	it	ls
	movls	r1, #2
	cmp	r0, #1
	beq	.L1376
	adds	r3, r0, #1
	beq	.L1377
	ldr	r3, [sp, #8]
	cbnz	r0, .L1378
	ldr	r2, [sp, #12]
	adds	r2, r2, #1
	cmp	r8, r2
	bne	.L1365
	cmp	fp, #0
	bne	.L1382
.L1393:
	subs	r5, r5, #1
	str	r5, [r4, #20]
.L1383:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1378:
	mov	r5, r1
	movs	r2, #0
.L1365:
	cmp	r1, r3
	bne	.L1360
	b	.L1379
.L1368:
	cmp	fp, #1
	ite	ne
	addne	r2, r1, #1
	moveq	r2, #-1
	mov	r0, r4
	str	r1, [sp, #4]
	bl	put_fat
	cbnz	r0, .L1381
	ldr	r1, [sp, #4]
	add	fp, fp, #-1
	mov	r0, r1
	adds	r1, r1, #1
.L1370:
	cmp	fp, #0
	bne	.L1368
	b	.L1362
.L1382:
	mov	r1, r5
	mov	fp, r8
	b	.L1370
.L1381:
	mov	r6, r0
	b	.L1383
.L1376:
	movs	r6, #2
	b	.L1383
.L1377:
	movs	r6, #1
	b	.L1383
	.size	f_expand, .-f_expand
	.section	.rodata.f_mkfs.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"\353\376\220MSDOS5.0\000"
.LC4:
	.ascii	"NO NAME    FAT32   \000"
.LC5:
	.ascii	"NO NAME    FAT     \000"
	.section	.text.f_mkfs,"ax",%progbits
	.align	1
	.global	f_mkfs
	.syntax unified
	.thumb
	.thumb_func
	.type	f_mkfs, %function
f_mkfs:
	@ args = 4, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #100
	mov	r6, r1
	str	r0, [sp, #68]
	add	r0, sp, #68
	ldrh	r5, [sp, #136]
	mov	r7, r2
	mov	r4, r3
	bl	get_ldnumber
	cmp	r0, #0
	blt	.L1493
	ldr	r3, .L1562
	ldr	r3, [r3, r0, lsl #2]
	cbz	r3, .L1396
	movs	r2, #0
	strb	r2, [r3]
.L1396:
	uxtb	r3, r0
	mov	r0, r3
	str	r3, [sp, #4]
	bl	disk_initialize
	lsls	r2, r0, #31
	bmi	.L1494
	lsls	r3, r0, #29
	bmi	.L1495
	ldr	r0, [sp, #4]
	add	r2, sp, #76
	movs	r1, #3
	bl	disk_ioctl
	cbnz	r0, .L1397
	ldr	r2, [sp, #76]
	subs	r3, r2, #1
	cmp	r3, #32768
	bcs	.L1397
	tst	r2, r3
	beq	.L1398
.L1397:
	movs	r3, #1
	str	r3, [sp, #76]
.L1398:
	cbz	r7, .L1399
	ldr	r3, .L1562+4
	sub	r2, r7, #512
	cmp	r2, r3
	bls	.L1400
.L1401:
	movs	r0, #19
.L1556:
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1400:
	subs	r3, r7, #1
	tst	r3, r7
	bne	.L1401
.L1399:
	lsrs	r3, r5, #9
	str	r3, [sp, #24]
	ands	r3, r5, #65024
	str	r3, [sp, #12]
	bne	.L1402
.L1405:
	movs	r0, #14
	b	.L1556
.L1402:
	ldr	r0, [sp, #4]
	add	r2, sp, #80
	movs	r1, #1
	bl	disk_ioctl
	cbz	r0, .L1403
.L1424:
	movs	r0, #1
	b	.L1556
.L1403:
	ands	r3, r6, #8
	ldr	r1, [sp, #80]
	str	r3, [sp, #20]
	bne	.L1496
	cmp	r1, #62
	bls	.L1405
	movs	r3, #63
	str	r3, [sp, #8]
.L1404:
	ldr	r3, [sp, #8]
	subs	r3, r1, r3
	cmp	r3, #127
	str	r3, [sp, #80]
	bls	.L1405
	lsls	r0, r6, #29
	lsr	r5, r7, #9
	bpl	.L1406
	and	r2, r6, #7
	cmp	r2, #4
	beq	.L1407
	cmp	r3, #67108864
	bcs	.L1408
	cmp	r7, #66048
	bcs	.L1409
.L1410:
	ands	r0, r6, #2
	beq	.L1411
	and	r2, r6, #7
	cmp	r2, #2
	beq	.L1497
	and	r6, r6, #1
	rsb	r6, r6, #3
	uxtb	r6, r6
.L1412:
	ldr	r2, [sp, #76]
	cmp	r6, #3
	add	ip, r2, #-1
	rsb	fp, r2, #0
	beq	.L1458
.L1459:
	cmp	r5, #0
	bne	.L1510
	ldr	lr, .L1562+16
	lsrs	r7, r3, #12
	mov	r2, r5
	movs	r1, #1
.L1465:
	uxth	r6, r2
	ldrh	r6, [lr, r6, lsl #1]
	cbz	r6, .L1464
	cmp	r6, r7
	add	r2, r2, #1
	bls	.L1466
.L1464:
	movw	r2, #4085
	udiv	r6, r3, r1
	cmp	r6, r2
	ittet	ls
	addls	r6, r6, r6, lsl #1
	addls	r6, r6, #1
	addhi	r6, r6, #2
	lsrls	r6, r6, #1
	ite	hi
	lslhi	r6, r6, #1
	addls	r6, r6, #3
	addw	r6, r6, #511
	mov	r2, r5
	mov	r5, r1
	mov	r1, #32
	ite	hi
	movhi	r7, #2
	movls	r7, #1
	lsrs	r6, r6, #9
	str	r1, [sp, #16]
	mov	r10, #1
	b	.L1463
.L1496:
	str	r0, [sp, #8]
	b	.L1404
.L1406:
	cmp	r7, #66048
	bcc	.L1410
	b	.L1401
.L1411:
	lsls	r2, r6, #31
	bpl	.L1401
	movs	r6, #2
	b	.L1412
.L1409:
	cmp	r3, #4096
	bcc	.L1405
.L1413:
	ldr	r2, [sp, #8]
	ldr	r6, [sp, #76]
	adds	r2, r2, #32
	str	r2, [sp, #28]
	udiv	r2, r3, r5
	lsls	r2, r2, #2
	addw	r2, r2, #519
	lsrs	r0, r2, #9
	ldr	r7, [sp, #28]
	str	r0, [sp, #52]
	subs	r0, r6, #1
	add	r0, r0, r7
	add	r2, r0, r2, lsr #9
	rsbs	r6, r6, #0
	ands	r2, r2, r6
	cmp	r2, r3, lsr #1
	str	r2, [sp, #16]
	bcs	.L1405
	subs	r1, r1, r2
	udiv	r3, r1, r5
	sub	r2, r3, #16
	str	r3, [sp, #48]
	ldr	r3, .L1562+8
	cmp	r2, r3
	bhi	.L1405
	ldr	r3, [sp, #48]
	adds	r3, r3, #7
	lsrs	r2, r3, #3
	lsl	r9, r5, #9
	str	r2, [sp, #56]
	add	r2, r9, #-1
	add	r3, r2, r3, lsr #3
	udiv	r3, r3, r9
	str	r3, [sp, #32]
	str	r2, [sp, #60]
	str	r3, [sp, #84]
	ldr	r2, [sp, #32]
	ldr	r3, [sp, #16]
	mov	r8, #0
	mla	r3, r5, r2, r3
	str	r3, [sp, #40]
	mov	r7, r8
	mov	r10, r8
	str	r8, [sp, #44]
	str	r8, [sp, #36]
	mov	fp, r8
.L1426:
	cmp	r8, #0
	beq	.L1414
	cmp	r8, #1
	beq	.L1415
	add	r2, r10, r7
	uxth	r6, r2
	mov	r3, r7
	mov	r8, #0
	b	.L1417
.L1408:
	cmp	r7, #512
	it	cc
	movcc	r5, #256
	b	.L1413
.L1407:
	cmp	r3, #4096
	bcc	.L1405
	cmp	r7, #512
	bcs	.L1413
	cmp	r3, #524288
	bcc	.L1498
	cmp	r3, #67108864
	ite	cc
	movcc	r5, #64
	movcs	r5, #256
	b	.L1413
.L1498:
	movs	r5, #8
	b	.L1413
.L1414:
	mov	r0, r10
	bl	ff_wtoupper
	add	r6, r10, #1
	cmp	r10, r0
	mov	r3, r0
	uxth	r6, r6
	bne	.L1417
	movs	r7, #1
.L1418:
	cmp	r6, #0
	bne	.L1419
.L1421:
	cmp	r7, #127
	bhi	.L1500
.L1415:
	subs	r7, r7, #1
	uxth	r7, r7
	add	r6, r10, #1
	subs	r8, r7, #0
	uxth	r6, r6
	it	ne
	movne	r8, #1
	mov	r3, r10
.L1417:
	add	r1, r4, fp
	uxtb	r2, r3
	ubfx	r3, r3, #8, #16
	strb	r2, [r4, fp]
	strb	r3, [r1, #1]
	ldr	r1, [sp, #44]
	add	r2, r2, r1, ror #1
	add	r3, r3, r2, ror #1
	str	r3, [sp, #44]
	ldr	r3, [sp, #36]
	add	fp, fp, #2
	adds	r3, r3, #2
	uxth	fp, fp
	str	r3, [sp, #36]
	cbz	r6, .L1422
	ldr	r3, [sp, #12]
	cmp	r3, fp
	bne	.L1423
.L1422:
	ldr	r1, .L1562+12
	ldr	r0, [sp, #4]
	ldr	r2, [r1]
	addw	r3, fp, #511
	adds	r2, r2, #1
	str	r2, [r1]
	asr	fp, r3, #9
	ldr	r2, [sp, #40]
	ubfx	r3, r3, #9, #16
	mov	r1, r4
	bl	disk_write
	cmp	r0, #0
	bne	.L1424
	cbz	r6, .L1425
	ldr	r3, [sp, #40]
	add	r3, r3, fp
	str	r3, [sp, #40]
	mov	fp, r0
.L1423:
	mov	r10, r6
	b	.L1426
.L1563:
	.align	2
.L1562:
	.word	FatFs
	.word	16776704
	.word	2147483629
	.word	WriteCnt
	.word	cst.0
.L1419:
	mov	r0, r6
	str	r3, [sp, #64]
	bl	ff_wtoupper
	cmp	r0, r6
	ldr	r3, [sp, #64]
	bne	.L1421
	adds	r7, r7, #1
	adds	r6, r6, #1
	uxth	r7, r7
	uxth	r6, r6
	b	.L1418
.L1500:
	mov	r6, r3
	mov	r8, #2
	movw	r3, #65535
	b	.L1417
.L1425:
	ldr	r2, [sp, #36]
	ldr	r3, [sp, #60]
	ldr	r10, .L1564
	add	r3, r3, r2
	movs	r2, #1
	str	r2, [sp, #92]
	ldr	r2, [sp, #56]
	udiv	r3, r3, r9
	addw	r6, r2, #511
	ldr	r2, [sp, #32]
	str	r3, [sp, #88]
	ldr	r9, [sp, #16]
	adds	r3, r2, r3
	lsrs	r6, r6, #9
	str	r3, [sp, #40]
	adds	r7, r3, #1
	mov	fp, #255
.L1433:
	ldr	r2, [sp, #12]
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r3, #0
.L1427:
	cmp	r7, #7
	bls	.L1501
	ldr	r2, [sp, #12]
	cmp	r2, r3
	bne	.L1429
.L1501:
	movs	r2, #1
	adds	r0, r4, r3
	b	.L1430
.L1429:
	strb	fp, [r4, r3]
	subs	r7, r7, #8
	adds	r3, r3, #1
	b	.L1427
.L1432:
	ldrb	r1, [r0]	@ zero_extendqisi2
	orrs	r1, r1, r2
	lsls	r2, r2, #1
	strb	r1, [r0]
	uxtb	r2, r2
	subs	r7, r7, #1
.L1430:
	cbz	r7, .L1431
	ldr	r1, [sp, #12]
	cmp	r1, r3
	bhi	.L1432
.L1431:
	ldr	r3, [sp, #24]
	ldr	r0, [sp, #4]
	cmp	r3, r6
	it	cs
	movcs	r3, r6
	mov	r8, r3
	ldr	r3, [r10]
	adds	r3, r3, #1
	str	r3, [r10]
	mov	r2, r9
	uxth	r3, r8
	mov	r1, r4
	bl	disk_write
	cmp	r0, #0
	bne	.L1424
	subs	r6, r6, r8
	add	r9, r9, r8
	bne	.L1433
	ldr	r7, [sp, #52]
	ldr	fp, .L1564
	mov	r8, r6
	mov	r9, r6
.L1441:
	ldr	r2, [sp, #12]
	movs	r1, #0
	mov	r0, r4
	bl	memset
	cmp	r6, #0
	bne	.L1502
	mvn	r3, #7
	strb	r3, [r4]
	movs	r3, #255
	strb	r3, [r4, #1]
	strb	r3, [r4, #2]
	strb	r3, [r4, #3]
	strb	r3, [r4, #4]
	strb	r3, [r4, #5]
	strb	r3, [r4, #6]
	strb	r3, [r4, #7]
	movs	r6, #2
	mov	r10, #8
.L1434:
	mov	r3, r8
	b	.L1436
.L1438:
	cmp	r9, #1
	add	r6, r6, #1
	add	r0, r4, r10
	ite	ne
	movne	r1, r6
	moveq	r1, #-1
	str	r3, [sp, #60]
	add	r10, r10, #4
	bl	st_dword
	ldr	r3, [sp, #60]
	uxth	r10, r10
	add	r9, r9, #-1
.L1436:
	cmp	r9, #0
	beq	.L1437
.L1440:
	ldr	r2, [sp, #12]
	cmp	r10, r2
	bcc	.L1438
.L1439:
	ldr	r3, [sp, #24]
	ldr	r2, [sp, #28]
	ldr	r0, [sp, #4]
	cmp	r3, r7
	it	cs
	movcs	r3, r7
	mov	r10, r3
	ldr	r3, [fp]
	adds	r3, r3, #1
	str	r3, [fp]
	mov	r1, r4
	uxth	r3, r10
	bl	disk_write
	cmp	r0, #0
	bne	.L1424
	ldr	r3, [sp, #28]
	subs	r7, r7, r10
	add	r3, r3, r10
	str	r3, [sp, #28]
	bne	.L1441
	ldr	r2, [sp, #12]
	ldr	r6, .L1564
	mov	r1, r7
	mov	r0, r4
	bl	memset
	movs	r3, #131
	strb	r3, [r4]
	movs	r3, #129
	strb	r3, [r4, #32]
	movs	r3, #2
	ldr	r1, [sp, #56]
	strb	r3, [r4, #52]
	add	r0, r4, #56
	strb	r7, [r4, #53]
	strb	r7, [r4, #54]
	strb	r7, [r4, #55]
	bl	st_dword
	movs	r3, #130
	ldr	r1, [sp, #44]
	strb	r3, [r4, #64]
	add	r0, r4, #68
	bl	st_dword
	ldr	r1, [sp, #32]
	add	r3, r4, #84
	mov	r0, r3
	adds	r1, r1, #2
	str	r3, [sp, #28]
	bl	st_dword
	add	r3, r4, #88
	mov	r0, r3
	ldr	r1, [sp, #36]
	str	r3, [sp, #32]
	bl	st_dword
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #40]
	mov	r10, r5
	mla	r8, r5, r2, r3
.L1442:
	ldr	r7, [sp, #24]
	ldr	r3, [r6]
	ldr	r0, [sp, #4]
	cmp	r7, r10
	it	cs
	movcs	r7, r10
	adds	r3, r3, #1
	str	r3, [r6]
	mov	r1, r4
	uxth	r3, r7
	mov	r2, r8
	bl	disk_write
	mov	r1, r0
	cmp	r0, #0
	bne	.L1424
	mov	r2, #512
	mov	r0, r4
	bl	memset
	subs	r10, r10, r7
	add	r8, r8, r7
	bne	.L1442
	ldr	r7, [sp, #8]
	movs	r3, #2
.L1560:
	mov	r2, #512
	movs	r1, #0
	mov	r0, r4
	str	r3, [sp, #44]
	bl	memset
	movs	r2, #11
	ldr	r1, .L1564+4
	mov	r0, r4
	bl	memcpy
	ldr	r1, [sp, #8]
	add	r0, r4, #64
	bl	st_dword
	ldr	r1, [sp, #80]
	add	r0, r4, #72
	bl	st_dword
	movs	r3, #32
	ldr	r1, [sp, #52]
	ldr	r0, [sp, #28]
	strb	r3, [r4, #80]
	strb	r10, [r4, #81]
	strb	r10, [r4, #82]
	strb	r10, [r4, #83]
	bl	st_dword
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #16]
	ldr	r0, [sp, #32]
	subs	r1, r3, r2
	bl	st_dword
	ldr	r1, [sp, #48]
	add	r0, r4, #92
	bl	st_dword
	ldr	r3, [sp, #40]
	add	r0, r4, #96
	adds	r1, r3, #2
	bl	st_dword
	bl	get_fattime
	mov	r1, r0
	add	r0, r4, #100
	bl	st_dword
	mov	r3, #1
	strb	r3, [r4, #105]
	movs	r3, #9
	strb	r3, [r4, #108]
	strb	r10, [r4, #104]
	uxth	r8, r5
	movs	r3, #0
.L1443:
	lsrs	r8, r8, #1
	bne	.L1444
	strb	r3, [r4, #109]
	mov	r3, #1
	strb	r3, [r4, #110]
	movs	r3, #128
	strb	r3, [r4, #111]
	movs	r3, #235
	strb	r3, [r4, #120]
	movs	r3, #254
	strb	r3, [r4, #121]
	movs	r3, #85
	strb	r3, [r4, #510]
	movs	r3, #170
	strb	r3, [r4, #511]
	mov	r6, r8
.L1448:
	sub	r3, r8, #106
	uxth	r3, r3
	cmp	r3, #1
	bhi	.L1445
	add	r8, r8, #1
	b	.L1448
.L1502:
	mov	r10, #0
	b	.L1434
.L1437:
	cmp	r8, #2
	bhi	.L1439
	add	r2, sp, #96
	add	r3, r2, r3, lsl #2
	add	r8, r8, #1
	ldr	r9, [r3, #-12]
	uxth	r8, r8
	cmp	r9, #0
	beq	.L1439
	ldr	r3, [sp, #12]
	cmp	r10, r3
	bcs	.L1439
	mov	r3, r8
	b	.L1440
.L1507:
	movs	r3, #1
	b	.L1560
.L1444:
	adds	r3, r3, #1
	uxtb	r3, r3
	b	.L1443
.L1445:
	cmp	r8, #112
	beq	.L1506
	ldrb	r3, [r4, r8]	@ zero_extendqisi2
	add	r8, r8, #1
	cmp	r8, #512
	add	r6, r3, r6, ror #1
	bne	.L1448
	ldr	fp, .L1564
	ldr	r0, [sp, #4]
	ldr	r3, [fp]
	adds	r3, r3, #1
	str	r3, [fp]
	mov	r1, r4
	movs	r3, #1
	mov	r2, r7
	bl	disk_write
	add	r9, r7, #1
	mov	r1, r0
	cmp	r0, #0
	bne	.L1424
	mov	r2, r8
	mov	r0, r4
	bl	memset
	movs	r3, #85
	strb	r3, [r4, #510]
	movs	r3, #170
	strb	r3, [r4, #511]
	subs	r3, r4, #1
	str	r3, [sp, #36]
	addw	r3, r4, #511
	adds	r7, r7, #9
	str	r3, [sp, #24]
.L1449:
	ldr	r3, [sp, #36]
	str	r4, [sp, #12]
.L1450:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	add	r6, r2, r6, ror #1
	ldr	r2, [sp, #24]
	cmp	r2, r3
	bne	.L1450
	ldr	r3, [fp]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	str	r3, [fp]
	mov	r1, r4
	movs	r3, #1
	mov	r2, r9
	bl	disk_write
	add	r8, r9, #1
	mov	r1, r0
	cmp	r0, #0
	bne	.L1424
	cmp	r8, r7
	beq	.L1451
	mov	r9, r8
	b	.L1449
.L1506:
	mov	r8, #113
	b	.L1448
.L1451:
	mov	r2, #512
	mov	r0, r4
	bl	memset
	ldr	r7, .L1564
	add	r9, r9, #3
.L1452:
	ldr	r3, [sp, #36]
.L1453:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	add	r6, r2, r6, ror #1
	ldr	r2, [sp, #24]
	cmp	r2, r3
	bne	.L1453
	ldr	r3, [r7]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	str	r3, [r7]
	mov	r2, r8
	movs	r3, #1
	mov	r1, r4
	add	fp, r8, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L1424
	cmp	fp, r9
	beq	.L1454
	mov	r8, fp
	b	.L1452
.L1454:
	add	r7, r4, #512
.L1455:
	ldr	r0, [sp, #12]
	mov	r1, r6
	bl	st_dword
	ldr	r3, [sp, #12]
	adds	r3, r3, #4
	cmp	r7, r3
	str	r3, [sp, #12]
	bne	.L1455
	ldr	r2, .L1564
	ldr	r0, [sp, #4]
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	mov	r1, r4
	movs	r3, #1
	mov	r2, fp
	add	r7, r8, #2
	bl	disk_write
	cmp	r0, #0
	bne	.L1424
	ldr	r3, [sp, #44]
	cmp	r3, #1
	bne	.L1507
	movs	r5, #7
.L1457:
	ldr	r3, [sp, #20]
	cmp	r3, #0
	beq	.L1490
.L1491:
	movs	r2, #0
	ldr	r0, [sp, #4]
	mov	r1, r2
	bl	disk_ioctl
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	b	.L1556
.L1497:
	movs	r6, #3
	b	.L1412
.L1565:
	.align	2
.L1564:
	.word	WriteCnt
	.word	.LC0
.L1458:
	cmp	r5, #0
	bne	.L1508
.L1477:
	ldr	r7, .L1566
	lsrs	r6, r3, #17
	movs	r1, #0
	movs	r5, #1
.L1461:
	uxth	r2, r1
	ldrh	r2, [r7, r2, lsl #1]
	cbz	r2, .L1460
	cmp	r2, r6
	add	r1, r1, #1
	bls	.L1462
	movs	r2, #0
.L1460:
	udiv	r1, r3, r5
	ldr	r7, .L1566+4
	lsls	r6, r1, #2
	sub	r1, r1, #65280
	subs	r1, r1, #246
	addw	r6, r6, #519
	cmp	r1, r7
	lsr	r6, r6, #9
	bhi	.L1405
	movs	r1, #0
	str	r1, [sp, #16]
	mov	r10, #32
	movs	r7, #3
.L1463:
	ldr	r1, [sp, #8]
	add	r9, r10, r1
	ldr	r1, [sp, #16]
	add	lr, r6, r1
	add	lr, lr, r9
	add	r1, lr, ip
	and	r1, r1, fp
	sub	r1, r1, lr
	cmp	r7, #3
	itte	eq
	addeq	r10, r10, r1
	addeq	r9, r9, r1
	addne	r6, r6, r1
	ldr	r1, [sp, #8]
	rsb	r1, r1, r5, lsl #4
	add	r1, r1, lr
	cmp	r3, r1
	bcc	.L1405
	ldr	r1, [sp, #16]
	sub	r8, r3, r1
	sub	r8, r8, r10
	cmp	r7, #3
	sub	r8, r8, r6
	udiv	r8, r8, r5
	bne	.L1471
	movw	r1, #65525
	cmp	r8, r1
	bhi	.L1472
	cmp	r2, #0
	bne	.L1405
	cmp	r5, #1
	bls	.L1405
	lsrs	r5, r5, #1
.L1508:
	mov	r2, r5
	b	.L1460
.L1462:
	lsls	r5, r5, #1
	b	.L1461
.L1511:
	mov	r5, r1
	b	.L1459
.L1466:
	lsls	r1, r1, #1
	b	.L1465
.L1510:
	mov	r1, r5
	b	.L1464
.L1471:
	cmp	r7, #2
	bne	.L1474
	movw	r1, #65525
	cmp	r8, r1
	bls	.L1475
	cbnz	r2, .L1476
	lsls	r1, r5, #1
	cmp	r1, #64
	bls	.L1511
	cmp	r0, #0
	bne	.L1477
	cmp	r1, #128
	bhi	.L1405
	mov	r5, r1
	b	.L1464
.L1476:
	cmp	r0, #0
	beq	.L1405
	mov	r5, r2
	b	.L1460
.L1475:
	movw	r1, #4085
	cmp	r8, r1
	bhi	.L1472
	cmp	r2, #0
	bne	.L1405
	lsls	r5, r5, #1
	cmp	r5, #128
	bls	.L1459
	b	.L1405
.L1474:
	movw	r3, #4085
	cmp	r8, r3
	bhi	.L1405
	movs	r7, #1
.L1472:
	mov	r2, #512
	movs	r1, #0
	mov	r0, r4
	bl	memset
	ldr	r1, .L1566+8
	movs	r2, #11
	mov	r0, r4
	bl	memcpy
	movs	r3, #0
	movs	r2, #2
	ldr	r1, [sp, #80]
	strb	r3, [r4, #11]
	strb	r3, [r4, #17]
	subs	r3, r7, #3
	it	ne
	movne	r3, #1
	strb	r2, [r4, #12]
	movs	r2, #1
	strb	r10, [r4, #14]
	lsls	r3, r3, r2
	ubfx	r10, r10, #8, #8
	cmp	r1, #65536
	strb	r5, [r4, #13]
	strb	r10, [r4, #15]
	strb	r2, [r4, #16]
	strb	r3, [r4, #18]
	bcs	.L1478
	strb	r1, [r4, #19]
	ubfx	r1, r1, #8, #8
	strb	r1, [r4, #20]
.L1479:
	movs	r3, #248
	strb	r3, [r4, #21]
	movs	r3, #63
	strb	r3, [r4, #24]
	mov	r10, #0
	movs	r3, #255
	ldr	r1, [sp, #8]
	strb	r10, [r4, #25]
	strb	r3, [r4, #26]
	strb	r10, [r4, #27]
	add	r0, r4, #28
	bl	st_dword
	cmp	r7, #3
	bne	.L1480
	bl	get_fattime
	mov	r1, r0
	add	r0, r4, #67
	bl	st_dword
	mov	r1, r6
	add	r0, r4, #36
	bl	st_dword
	movs	r3, #2
	strb	r3, [r4, #44]
	movs	r3, #1
	strb	r3, [r4, #48]
	movs	r3, #6
	strb	r3, [r4, #50]
	movs	r3, #128
	strb	r3, [r4, #64]
	ldr	r1, .L1566+12
	strb	r10, [r4, #45]
	movs	r3, #41
	strb	r10, [r4, #46]
	strb	r10, [r4, #47]
	strb	r10, [r4, #49]
	strb	r10, [r4, #51]
	strb	r3, [r4, #66]
	movs	r2, #19
	add	r0, r4, #71
.L1561:
	bl	memcpy
	ldr	fp, .L1566+24
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	mov	r3, #85
	strb	r3, [r4, #510]
	mvn	r3, #85
	strb	r3, [r4, #511]
	ldr	r3, [fp]
	adds	r3, r3, #1
	str	r3, [fp]
	mov	r1, r4
	movs	r3, #1
	bl	disk_write
	mov	r10, r0
	cmp	r0, #0
	bne	.L1424
	cmp	r7, #3
	beq	.L1482
	mov	r1, r0
	ldr	r2, [sp, #12]
	mov	r0, r4
	bl	memset
	cmp	r7, #1
	ldr	r1, .L1566+16
	mov	r0, r4
	it	ne
	mvnne	r1, #7
	bl	st_dword
.L1485:
	ldr	r8, .L1566+24
.L1486:
	ldr	r3, [sp, #24]
	ldr	r0, [sp, #4]
	cmp	r3, r6
	it	cs
	movcs	r3, r6
	mov	r10, r3
	ldr	r3, [r8]
	adds	r3, r3, #1
	str	r3, [r8]
	mov	r1, r4
	uxth	r3, r10
	mov	r2, r9
	bl	disk_write
	mov	r1, r0
	cmp	r0, #0
	bne	.L1424
	mov	r2, #512
	mov	r0, r4
	bl	memset
	subs	r6, r6, r10
	add	r9, r9, r10
	bne	.L1486
	ldr	r3, [sp, #16]
	cmp	r7, #3
	it	ne
	movne	r5, r3
.L1488:
	ldr	r6, [sp, #24]
	ldr	r3, [r8]
	ldr	r0, [sp, #4]
	cmp	r6, r5
	it	cs
	movcs	r6, r5
	adds	r3, r3, #1
	str	r3, [r8]
	mov	r2, r9
	uxth	r3, r6
	mov	r1, r4
	bl	disk_write
	cmp	r0, #0
	bne	.L1424
	subs	r5, r5, r6
	add	r9, r9, r6
	bne	.L1488
	cmp	r7, #3
	bne	.L1559
	movs	r5, #12
	b	.L1457
.L1478:
	add	r0, r4, #32
	bl	st_dword
	b	.L1479
.L1480:
	bl	get_fattime
	mov	r1, r0
	add	r0, r4, #39
	bl	st_dword
	ubfx	r3, r6, #8, #8
	strb	r3, [r4, #23]
	movs	r3, #128
	strb	r3, [r4, #36]
	movs	r3, #41
	ldr	r1, .L1566+20
	strb	r6, [r4, #22]
	strb	r3, [r4, #38]
	movs	r2, #19
	add	r0, r4, #43
	b	.L1561
.L1567:
	.align	2
.L1566:
	.word	cst32.1
	.word	268369919
	.word	.LC3
	.word	.LC4
	.word	16777208
	.word	.LC5
	.word	WriteCnt
.L1482:
	ldr	r3, [fp]
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	str	r3, [fp]
	adds	r2, r2, #6
	movs	r3, #1
	mov	r1, r4
	bl	disk_write
	mov	r2, #512
	mov	r1, r10
	mov	r0, r4
	bl	memset
	movs	r3, #82
	movs	r2, #65
	movs	r1, #114
	strb	r3, [r4]
	strb	r3, [r4, #1]
	movs	r3, #97
	strb	r3, [r4, #2]
	strb	r2, [r4, #3]
	strb	r1, [r4, #484]
	strb	r1, [r4, #485]
	strb	r2, [r4, #486]
	strb	r3, [r4, #487]
	add	r1, r8, #-1
	add	r0, r4, #488
	bl	st_dword
	movs	r3, #2
	strb	r3, [r4, #492]
	mov	r3, #85
	strb	r3, [r4, #510]
	mvn	r3, #85
	strb	r3, [r4, #511]
	ldr	r3, [fp]
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	strb	r10, [r4, #493]
	adds	r3, r3, #1
	str	r3, [fp]
	adds	r2, r2, #7
	movs	r3, #1
	mov	r1, r4
	strb	r10, [r4, #494]
	strb	r10, [r4, #495]
	bl	disk_write
	ldr	r3, [fp]
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	str	r3, [fp]
	movs	r3, #1
	add	r2, r2, r3
	mov	r1, r4
	bl	disk_write
	ldr	r2, [sp, #12]
	mov	r1, r10
	mov	r0, r4
	bl	memset
	movs	r3, #248
	strb	r3, [r4]
	movs	r3, #255
	strb	r3, [r4, #1]
	strb	r3, [r4, #2]
	strb	r3, [r4, #3]
	strb	r3, [r4, #4]
	strb	r3, [r4, #5]
	strb	r3, [r4, #6]
	strb	r3, [r4, #7]
	strb	r3, [r4, #8]
	strb	r3, [r4, #9]
	strb	r3, [r4, #10]
	movs	r3, #15
	strb	r3, [r4, #11]
	b	.L1485
.L1559:
	ldr	r3, [sp, #80]
	cmp	r3, #65536
	bcs	.L1514
	cmp	r7, #2
	ite	ne
	movne	r5, #1
	moveq	r5, #4
	b	.L1457
.L1514:
	movs	r5, #6
	b	.L1457
.L1490:
	ldr	r1, [sp, #20]
	mov	r2, #512
	mov	r0, r4
	bl	memset
	movs	r3, #85
	strb	r3, [r4, #510]
	movs	r3, #170
	strb	r3, [r4, #511]
	ldr	r3, [sp, #20]
	strb	r3, [r4, #446]
	strb	r3, [r4, #449]
	strb	r5, [r4, #450]
	ldr	r3, [sp, #8]
	ldr	r5, [sp, #80]
	ldr	r1, [sp, #8]
	adds	r2, r5, r3
	movw	r3, #16065
	udiv	r2, r2, r3
	movs	r3, #254
	strb	r3, [r4, #451]
	lsrs	r3, r2, #2
	movs	r6, #1
	orr	r3, r3, #63
	strb	r3, [r4, #452]
	strb	r2, [r4, #453]
	add	r0, r4, #454
	strb	r6, [r4, #447]
	strb	r6, [r4, #448]
	bl	st_dword
	mov	r1, r5
	add	r0, r4, #458
	bl	st_dword
	ldr	r2, .L1568
	ldr	r0, [sp, #4]
	ldr	r3, [r2]
	add	r3, r3, r6
	str	r3, [r2]
	mov	r1, r4
	ldr	r2, [sp, #20]
	mov	r3, r6
	bl	disk_write
	cmp	r0, #0
	beq	.L1491
	b	.L1424
.L1493:
	movs	r0, #11
	b	.L1556
.L1494:
	movs	r0, #3
	b	.L1556
.L1495:
	movs	r0, #10
	b	.L1556
.L1569:
	.align	2
.L1568:
	.word	WriteCnt
	.size	f_mkfs, .-f_mkfs
	.section	.rodata.cst.0,"a"
	.align	1
	.type	cst.0, %object
	.size	cst.0, 14
cst.0:
	.short	1
	.short	4
	.short	16
	.short	64
	.short	256
	.short	512
	.short	0
	.section	.rodata.cst32.1,"a"
	.align	1
	.type	cst32.1, %object
	.size	cst32.1, 14
cst32.1:
	.short	1
	.short	2
	.short	4
	.short	8
	.short	16
	.short	32
	.short	0
	.section	.rodata.badchr.2,"a"
	.type	badchr.2, %object
	.size	badchr.2, 16
badchr.2:
	.ascii	"\"*+,.:;<=>?[]|\177\000"
	.section	.rodata.LfnOfs,"a"
	.type	LfnOfs, %object
	.size	LfnOfs, 13
LfnOfs:
	.ascii	"\001\003\005\007\011\016\020\022\024\026\030\034\036"
	.section	.rodata.ExCvt,"a"
	.type	ExCvt, %object
	.size	ExCvt, 128
ExCvt:
	.ascii	"CUEAAAACEEEIIIAAE\222\222OOOUUYOUO\234O\236\237AIOU"
	.ascii	"\245\245\246\247\250\251\252\253\254\255\256\257\260"
	.ascii	"\261\262\263\264AAA\270\271\272\273\274\275\276\277"
	.ascii	"\300\301\302\303\304\305AA\310\311\312\313\314\315\316"
	.ascii	"\317\321\321EEEIIII\331\332\333\334\335I\337O\341OO"
	.ascii	"OO\346\350\350UUUYY\356\357\360\361\362\363\364\365"
	.ascii	"\366\367\370\371\372\373\374\375\376\377"
	.section	.bss.WriteCnt,"aw",%nobits
	.align	2
	.type	WriteCnt, %object
	.size	WriteCnt, 4
WriteCnt:
	.space	4
	.section	.bss.DirHint,"aw",%nobits
	.align	2
	.type	DirHint, %object
	.size	DirHint, 28
DirHint:
	.space	28
	.section	.bss.DirRev,"aw",%nobits
	.align	2
	.type	DirRev, %object
	.size	DirRev, 4
DirRev:
	.space	4
	.section	.bss.Fsid,"aw",%nobits
	.align	1
	.type	Fsid, %object
	.size	Fsid, 2
Fsid:
	.space	2
	.section	.bss.FatFs,"aw",%nobits
	.align	2
	.type	FatFs, %object
	.size	FatFs, 8
FatFs:
	.space	8
