@ Main firmware build of lib/fatfs/ff.c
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
	.file	"ff.c"
	.text
	.section	.text.ld_dword,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ld_dword, %function
ld_dword:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]	@ unaligned
	bx	lr
	.size	ld_dword, .-ld_dword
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
	.section	.text.mem_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mem_set, %function
mem_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L6:
	subs	r2, r2, #1
	uxth	r2, r2
	strb	r1, [r0], #1
	cmp	r2, #0
	bne	.L6
	bx	lr
	.size	mem_set, .-mem_set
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
.L14:
	ldr	r0, [r4]
	cbz	r0, .L11
	cmp	r2, r0
	bcc	.L13
	subs	r2, r2, r0
	adds	r4, r4, #8
	b	.L14
.L13:
	ldr	r0, [r4, #4]
	add	r0, r0, r2
.L11:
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
.L19:
	lsls	r2, r0, #7
	orr	r2, r2, r0, lsr #1
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	uxtab	r2, r0, r2
	cmp	r3, r1
	uxtb	r0, r2
	bne	.L19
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
.L23:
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
	bhi	.L23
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
	cbz	r2, .L35
	mov	r3, r2
.L27:
	mov	r1, r3
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	cmp	r0, #31
	bls	.L31
	cmp	r0, #58
	bne	.L27
	ldrb	r3, [r2]	@ zero_extendqisi2
	subs	r3, r3, #48
	uxtb	r0, r3
	cmp	r0, #1
	bls	.L29
.L35:
	mov	r0, #-1
	b	.L25
.L29:
	adds	r2, r2, #1
	cmp	r1, r2
	bne	.L35
	adds	r1, r1, #1
	uxth	r0, r3
	str	r1, [r4]
.L25:
	pop	{r4, pc}
.L31:
	movs	r0, #0
	b	.L25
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
	cbnz	r0, .L37
.L39:
	movs	r0, #9
	movs	r3, #0
.L38:
	str	r3, [r5]
	pop	{r3, r4, r5, pc}
.L37:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L39
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L39
	ldrh	r1, [r0, #4]
	ldrh	r2, [r3, #6]
	cmp	r1, r2
	bne	.L39
	ldrb	r0, [r3, #1]	@ zero_extendqisi2
	bl	disk_status
	ands	r0, r0, #1
	bne	.L39
	ldr	r3, [r4]
	b	.L38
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
	cbnz	r3, .L47
.L49:
	movs	r0, #0
.L48:
	pop	{r4, r5, r6, r7, r8, pc}
.L47:
	ldr	r7, .L53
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
	cbnz	r0, .L52
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #32]
	strb	r0, [r4, #3]
	subs	r3, r6, r3
	cmp	r3, r2
	bcs	.L49
	ldrb	r5, [r4, #2]	@ zero_extendqisi2
.L50:
	cmp	r5, #1
	bls	.L49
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
	b	.L50
.L52:
	movs	r0, #1
	b	.L48
.L54:
	.align	2
.L53:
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
.L56:
	ldrh	r0, [r5], #2
	cbnz	r0, .L57
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L57:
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
	b	.L56
	.size	xname_sum, .-xname_sum
	.section	.text.mem_cpy.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mem_cpy.part.0, %function
mem_cpy.part.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #1
.L59:
	subs	r2, r2, #1
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	strb	r3, [r0, #1]!
	uxth	r2, r2
	cmp	r2, #0
	bne	.L59
	bx	lr
	.size	mem_cpy.part.0, .-mem_cpy.part.0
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
	.section	.text.move_window,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	move_window, %function
move_window:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #52]
	cmp	r3, r1
	mov	r5, r0
	mov	r4, r1
	beq	.L66
	bl	sync_window
	cbnz	r0, .L64
	mov	r2, r4
	ldrb	r0, [r5, #1]	@ zero_extendqisi2
	movs	r3, #1
	add	r1, r5, #56
	bl	disk_read
	cmp	r0, #0
	itt	ne
	movne	r4, #-1
	movne	r0, #1
	str	r4, [r5, #52]
.L64:
	pop	{r3, r4, r5, pc}
.L66:
	movs	r0, #0
	b	.L64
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
.L75:
	ldr	r1, [r6, #48]
	mov	r0, r6
	add	r1, r1, r4, lsr #12
	bl	move_window
	cbnz	r0, .L76
	ldr	r2, [r6, #28]
	and	r3, r4, #7
	lsl	r3, r10, r3
	ubfx	r1, r4, #3, #9
	uxtb	r3, r3
	subs	r2, r2, #2
.L71:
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
	cbnz	r0, .L78
	add	r8, r8, #1
	cmp	r8, r9
	bne	.L73
	adds	r0, r7, #2
.L68:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L78:
	mov	r7, r4
	mov	r8, #0
.L73:
	cmp	r5, r4
	beq	.L79
	cmp	r3, #0
	bne	.L71
	adds	r1, r1, #1
	uxth	r1, r1
	cmp	r1, #512
	bcs	.L75
	movs	r3, #1
	b	.L71
.L76:
	mov	r0, #-1
	b	.L68
.L79:
	movs	r0, #0
	b	.L68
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
.L85:
	mov	r1, r6
	mov	r0, r5
	adds	r6, r6, #1
	bl	move_window
	cbz	r0, .L83
	movs	r0, #1
.L82:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L88:
	mov	r9, r3
.L83:
	add	r2, r5, r9
	ldrb	r3, [r2, #56]	@ zero_extendqisi2
	tst	r3, r4
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	cmp	r1, r8
	beq	.L87
	eors	r3, r3, r4
	subs	r7, r7, #1
	strb	r3, [r2, #56]
	strb	r10, [r5, #3]
	beq	.L82
	lsls	r4, r4, #1
	ands	r4, r4, #255
	bne	.L83
	add	r3, r9, #1
	uxth	r3, r3
	cmp	r3, #512
	mov	r4, #1
	mov	r9, #0
	bne	.L88
	b	.L85
.L87:
	movs	r0, #2
	b	.L82
	.size	change_bitmap, .-change_bitmap
	.section	.text.get_fat,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_fat, %function
get_fat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	bls	.L110
	ldr	r6, [r0]
	ldr	r3, [r6, #28]
	cmp	r3, r1
	bls	.L110
	ldrb	r3, [r6]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #3
	bhi	.L110
	tbb	[pc, r3]
.L96:
	.byte	(.L99-.L96)/2
	.byte	(.L98-.L96)/2
	.byte	(.L97-.L96)/2
	.byte	(.L95-.L96)/2
	.p2align 1
.L99:
	ubfx	r1, r1, #1, #15
	uxtah	r1, r1, r4
	ldr	r3, [r6, #40]
	uxth	r5, r1
	ubfx	r1, r1, #9, #7
	add	r1, r1, r3
	mov	r0, r6
	bl	move_window
	cbz	r0, .L100
.L101:
	mov	r0, #-1
.L93:
	pop	{r3, r4, r5, r6, r7, pc}
.L100:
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
	bne	.L101
	ubfx	r7, r7, #0, #9
	add	r7, r7, r6
	ldrb	r3, [r7, #56]	@ zero_extendqisi2
	orr	r0, r5, r3, lsl #8
	sxth	r0, r0
	lsls	r3, r4, #31
	ite	mi
	ubfxmi	r0, r0, #4, #12
	ubfxpl	r0, r0, #0, #12
	b	.L93
.L98:
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #8
	bl	move_window
	cmp	r0, #0
	bne	.L101
	lsls	r4, r4, #1
	and	r4, r4, #510
	add	r4, r4, r6
	ldrh	r0, [r4, #56]	@ unaligned
	b	.L93
.L97:
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L101
	lsls	r4, r4, #2
	add	r0, r6, #56
	and	r4, r4, #508
	add	r0, r0, r4
	bl	ld_dword
	bic	r0, r0, #-268435456
	b	.L93
.L95:
	ldrd	r3, r1, [r0, #16]
	orrs	r2, r3, r1
	beq	.L110
	ldrb	r5, [r0, #7]	@ zero_extendqisi2
	ldr	r2, [r0, #8]
	ldrh	r7, [r6, #10]
	cmp	r5, #2
	sub	r2, r4, r2
	bne	.L103
	subs	r3, r3, #1
	adc	r1, r1, #-1
	lsrs	r3, r3, #9
	orr	r3, r3, r1, lsl #23
	udiv	r3, r3, r7
	cmp	r2, r3
	bhi	.L110
	beq	.L112
.L105:
	adds	r0, r4, #1
	b	.L93
.L103:
	cmp	r5, #3
	bne	.L104
	ldr	r3, [r0, #24]
	cmp	r3, r2
	bhi	.L105
.L104:
	ldr	r3, [r0, #28]
	cbnz	r3, .L112
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L101
	lsls	r0, r4, #2
	adds	r6, r6, #56
	and	r0, r0, #508
	add	r0, r0, r6
	bl	ld_dword
	bic	r0, r0, #-2147483648
	b	.L93
.L110:
	movs	r0, #1
	b	.L93
.L112:
	mvn	r0, #-2147483648
	b	.L93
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
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, [r0]
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	ite	eq
	moveq	r2, #268435456
	movne	r2, #2097152
	cmp	r2, r1
	mov	r6, r0
	mov	r4, r1
	bhi	.L115
.L117:
	movs	r0, #2
.L116:
	pop	{r3, r4, r5, r6, r7, pc}
.L115:
	lsls	r2, r1, #27
	bne	.L117
	ldr	r2, [r0, #8]
	str	r1, [r0, #48]
	cbnz	r2, .L126
	cmp	r3, #2
	bhi	.L119
.L121:
	ldrh	r3, [r5, #8]
	cmp	r3, r4, lsr #5
	bls	.L117
	ldr	r0, [r5, #44]
.L122:
	strd	r2, r0, [r6, #52]
	cmp	r0, #0
	beq	.L117
	add	r0, r0, r4, lsr #9
	adds	r5, r5, #56
	ubfx	r4, r4, #0, #9
	add	r5, r5, r4
	str	r0, [r6, #56]
	str	r5, [r6, #60]
	movs	r0, #0
	b	.L116
.L119:
	ldr	r3, [r5, #44]
	strb	r2, [r0, #7]
	cmp	r3, #0
	beq	.L121
.L118:
	ldrh	r7, [r5, #10]
	mov	r2, r3
	lsls	r7, r7, #9
.L123:
	cmp	r4, r7
	mov	r1, r2
	bcs	.L124
	mov	r0, r5
	bl	clust2sect
	b	.L122
.L126:
	mov	r3, r2
	b	.L118
.L124:
	mov	r0, r6
	bl	get_fat
	adds	r3, r0, #1
	mov	r2, r0
	beq	.L127
	cmp	r0, #1
	bls	.L117
	ldr	r3, [r5, #28]
	cmp	r3, r0
	bls	.L117
	subs	r4, r4, r7
	b	.L123
.L127:
	movs	r0, #1
	b	.L116
	.size	dir_sdi, .-dir_sdi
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
	mov	r6, r0
	mov	r4, r1
	mov	r5, r2
	bls	.L149
	ldr	r3, [r0, #28]
	cmp	r3, r1
	bls	.L149
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L137
	bhi	.L138
	cmp	r3, #1
	beq	.L139
.L149:
	movs	r0, #2
	b	.L136
.L138:
	subs	r3, r3, #3
	cmp	r3, #1
	bhi	.L149
	ldr	r1, [r0, #40]
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L136
	ldrb	r2, [r6]	@ zero_extendqisi2
	lsls	r4, r4, #2
	add	r3, r6, #56
	and	r4, r4, #508
	cmp	r2, #4
	add	r3, r3, r4
	beq	.L146
	mov	r0, r3
	bl	ld_dword
	bic	r5, r5, #-268435456
	and	r0, r0, #-268435456
	orrs	r5, r5, r0
.L146:
	mov	r1, r5
	mov	r0, r3
	bl	st_dword
	b	.L145
.L139:
	ubfx	r1, r1, #1, #15
	uxtah	r1, r1, r4
	ldr	r3, [r0, #40]
	uxth	r9, r1
	ubfx	r1, r1, #9, #7
	add	r1, r1, r3
	bl	move_window
	cbnz	r0, .L136
	add	r8, r6, #56
	add	r7, r9, #1
	ubfx	r9, r9, #0, #9
	ands	r4, r4, #1
	itttt	ne
	ldrbne	r2, [r8, r9]	@ zero_extendqisi2
	lslne	r3, r5, #4
	andne	r3, r3, #240
	andne	r2, r2, #15
	ite	ne
	orrne	r3, r3, r2
	uxtbeq	r3, r5
	strb	r3, [r8, r9]
	ldr	r1, [r6, #40]
	uxth	r7, r7
	movs	r3, #1
	strb	r3, [r6, #3]
	add	r1, r1, r7, lsr #9
	mov	r0, r6
	bl	move_window
	cbnz	r0, .L136
	ubfx	r7, r7, #0, #9
	cbz	r4, .L143
	ubfx	r5, r5, #4, #8
.L144:
	strb	r5, [r8, r7]
.L145:
	movs	r3, #1
	strb	r3, [r6, #3]
	movs	r0, #0
.L136:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L143:
	ldrb	r3, [r8, r7]	@ zero_extendqisi2
	ubfx	r5, r5, #8, #4
	bic	r3, r3, #15
	orrs	r5, r5, r3
	b	.L144
.L137:
	ldr	r1, [r0, #40]
	add	r1, r1, r4, lsr #8
	bl	move_window
	cmp	r0, #0
	bne	.L136
	lsls	r4, r4, #1
	add	r3, r6, #56
	and	r4, r4, #510
	adds	r2, r3, r4
	strb	r5, [r3, r4]
	ubfx	r5, r5, #8, #8
	strb	r5, [r2, #1]
	b	.L145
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
.L155:
	ldr	r3, [r4, #28]
	cbnz	r3, .L158
	mov	r0, r3
.L157:
	pop	{r3, r4, r5, r6, r7, pc}
.L158:
	cmp	r3, #1
	sub	r5, r6, r3
	ite	ne
	addne	r2, r5, #2
	moveq	r2, r7
	ldr	r0, [r4]
	adds	r1, r5, #1
	bl	put_fat
	cmp	r0, #0
	bne	.L157
	ldr	r3, [r4, #28]
	subs	r3, r3, #1
	str	r3, [r4, #28]
	b	.L155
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
	beq	.L161
.L165:
	movs	r0, #0
.L162:
	pop	{r4, r5, r6, pc}
.L161:
	ldr	r1, [r0, #8]
	ldr	r3, [r0, #24]
	adds	r5, r1, r3
.L163:
	cmp	r1, r5
	bne	.L164
	movs	r3, #0
	strb	r3, [r4, #7]
	b	.L165
.L164:
	adds	r6, r1, #1
	ldr	r0, [r4]
	mov	r2, r6
	bl	put_fat
	cmp	r0, #0
	bne	.L162
	mov	r1, r6
	b	.L163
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
	cbnz	r1, .L167
	ldr	r7, [r5, #20]
	cbz	r7, .L189
	ldr	r3, [r5, #28]
	cmp	r3, r7
	it	ls
	movls	r7, #1
.L168:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L190
	movs	r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	find_bitmap
	subs	r3, r0, #1
	adds	r3, r3, #3
	mov	r4, r0
	bhi	.L166
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r5
	bl	change_bitmap
	cmp	r0, #2
	beq	.L173
	cmp	r0, #1
	beq	.L171
	cmp	r8, #0
	bne	.L174
	movs	r3, #2
	strb	r3, [r6, #7]
.L175:
	cbnz	r0, .L173
	b	.L181
.L167:
	bl	get_fat
	cmp	r0, #1
	mov	r4, r0
	bhi	.L169
.L173:
	movs	r4, #1
.L166:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L169:
	adds	r3, r0, #1
	beq	.L171
	ldr	r3, [r5, #28]
	cmp	r3, r0
	bhi	.L166
	mov	r7, r8
	b	.L168
.L189:
	movs	r7, #1
	b	.L168
.L174:
	ldrb	r3, [r6, #7]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L176
	adds	r3, r7, #1
	cmp	r3, r4
	beq	.L175
	ldr	r3, [r6, #8]
	subs	r3, r7, r3
	str	r3, [r6, #24]
	movs	r3, #3
	strb	r3, [r6, #7]
.L176:
	add	r2, r8, #1
	cmp	r2, r4
	ldr	r3, [r6, #28]
	bne	.L217
	cbz	r3, .L191
	adds	r3, r3, #1
.L177:
	str	r3, [r6, #28]
	b	.L175
.L191:
	movs	r3, #2
	b	.L177
.L217:
	cbnz	r3, .L179
	movs	r3, #1
	str	r3, [r6, #28]
.L179:
	mov	r2, r4
	mov	r1, r8
	mov	r0, r6
	bl	fill_last_frag
	cmp	r0, #0
	bne	.L180
	movs	r3, #1
	str	r3, [r6, #28]
.L181:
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
	b	.L166
.L190:
	mov	r4, r7
.L172:
	ldr	r3, [r5, #28]
	adds	r4, r4, #1
	cmp	r3, r4
	bhi	.L182
	cmp	r7, #1
	bne	.L192
.L184:
	movs	r4, #0
	b	.L166
.L192:
	movs	r4, #2
.L182:
	mov	r1, r4
	mov	r0, r6
	bl	get_fat
	cbz	r0, .L183
	cmp	r0, #1
	beq	.L173
	adds	r0, r0, #1
	beq	.L171
	cmp	r4, r7
	bne	.L172
	b	.L184
.L183:
	mov	r2, #-1
	mov	r1, r4
	mov	r0, r5
	bl	put_fat
	cbnz	r0, .L180
	cmp	r8, #0
	beq	.L181
	mov	r2, r4
	mov	r1, r8
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L181
.L180:
	cmp	r0, #1
	bne	.L173
.L171:
	mov	r4, #-1
	b	.L166
	.size	create_chain, .-create_chain
	.section	.text.dir_next,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_next, %function
dir_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #48]
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	add	r9, r3, #32
	ldr	r3, [r0, #56]
	mov	r5, r0
	mov	r10, r1
	cbz	r3, .L220
	ldr	r4, [r0]
	ldrb	r2, [r4]	@ zero_extendqisi2
	cmp	r2, #4
	ite	ne
	movne	r2, #2097152
	moveq	r2, #268435456
	cmp	r2, r9
	bls	.L220
	ubfx	r8, r9, #0, #9
	cmp	r8, #0
	bne	.L223
	ldr	r1, [r0, #52]
	adds	r3, r3, #1
	str	r3, [r0, #56]
	cbnz	r1, .L224
	ldrh	r3, [r4, #8]
	cmp	r3, r9, lsr #5
	bhi	.L223
.L230:
	movs	r3, #0
	str	r3, [r5, #56]
.L220:
	movs	r0, #4
.L226:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L224:
	ldrh	r7, [r4, #10]
	subs	r7, r7, #1
	ands	r7, r7, r9, lsr #9
	bne	.L223
	bl	get_fat
	cmp	r0, #1
	mov	r6, r0
	bhi	.L227
.L231:
	movs	r0, #2
	b	.L226
.L227:
	adds	r2, r0, #1
	bne	.L228
.L232:
	movs	r0, #1
	b	.L226
.L228:
	ldr	r3, [r4, #28]
	cmp	r3, r0
	bhi	.L229
	cmp	r10, #0
	beq	.L230
	ldr	r1, [r5, #52]
	mov	r0, r5
	bl	create_chain
	mov	r6, r0
	cmp	r0, #0
	beq	.L236
	cmp	r0, #1
	beq	.L231
	adds	r3, r0, #1
	beq	.L232
	ldrb	r3, [r5, #7]	@ zero_extendqisi2
	orr	r3, r3, #4
	strb	r3, [r5, #7]
	mov	r0, r4
	bl	sync_window
	mov	r1, r0
	cmp	r0, #0
	bne	.L232
	add	r0, r4, #56
	mov	r2, #512
	bl	mem_set
	mov	r1, r6
	mov	r0, r4
	bl	clust2sect
	mov	r10, #1
.L233:
	ldrh	r2, [r4, #10]
	str	r0, [r4, #52]
	uxth	r3, r7
	cmp	r2, r3
	bhi	.L234
	subs	r0, r0, r3
	str	r0, [r4, #52]
.L229:
	str	r6, [r5, #52]
	mov	r1, r6
	mov	r0, r4
	bl	clust2sect
	str	r0, [r5, #56]
.L223:
	adds	r4, r4, #56
	add	r4, r4, r8
	str	r9, [r5, #48]
	str	r4, [r5, #60]
	movs	r0, #0
	b	.L226
.L234:
	strb	r10, [r4, #3]
	mov	r0, r4
	bl	sync_window
	adds	r7, r7, #1
	cmp	r0, #0
	bne	.L232
	ldr	r0, [r4, #52]
	adds	r0, r0, #1
	b	.L233
.L236:
	movs	r0, #7
	b	.L226
	.size	dir_next, .-dir_next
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
	cbnz	r0, .L250
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #133
	beq	.L251
.L252:
	movs	r4, #2
.L250:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L251:
	movs	r2, #32
	mov	r0, r7
	bl	mem_cpy.part.0
	ldrb	r8, [r7, #1]	@ zero_extendqisi2
	add	r8, r8, #1
	lsl	r8, r8, #5
	sub	r3, r8, #96
	uxth	r3, r3
	cmp	r3, #512
	bhi	.L252
	mov	r1, r4
	mov	r0, r6
	bl	dir_next
	mov	r4, r0
	cmp	r0, #0
	bne	.L250
	ldr	r1, [r6, #56]
	ldr	r0, [r6]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L250
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #192
	bne	.L252
	movs	r2, #32
	adds	r0, r7, r2
	bl	mem_cpy.part.0
	ldrb	r3, [r7, #35]	@ zero_extendqisi2
	movs	r2, #15
	adds	r3, r3, #44
	udiv	r3, r3, r2
	cmp	r8, r3, lsl #5
	bcc	.L252
	add	r9, r7, #64
	movs	r5, #64
.L253:
	movs	r1, #0
	mov	r0, r6
	bl	dir_next
	mov	r4, r0
	cmp	r0, #0
	bne	.L250
	ldr	r1, [r6, #56]
	ldr	r0, [r6]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L250
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #193
	bne	.L252
	adds	r5, r5, #32
	mov	r0, r9
	movs	r2, #32
	uxth	r5, r5
	bl	mem_cpy.part.0
	cmp	r8, r5
	add	r9, r9, #32
	bhi	.L253
	mov	r0, r7
	bl	xdir_sum
	ldrh	r4, [r7, #2]	@ unaligned
	subs	r4, r4, r0
	it	ne
	movne	r4, #1
	lsls	r4, r4, #1
	b	.L250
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
.L256:
	ldr	r1, [r4, #56]
	cbnz	r1, .L276
	cbz	r0, .L275
.L294:
	movs	r0, #4
	b	.L262
.L276:
	mov	r0, r6
	bl	move_window
	cmp	r0, #0
	bne	.L262
	ldr	r0, [r4, #60]
	ldrb	r1, [r0]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L294
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L258
	cbz	r7, .L259
	cmp	r1, #131
	bne	.L261
.L275:
	movs	r0, #0
.L293:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L259:
	cmp	r1, #133
	bne	.L261
	ldr	r3, [r4, #48]
	str	r3, [r4, #88]
	mov	r0, r4
	bl	load_xdir
	cmp	r0, #0
	bne	.L262
	ldr	r3, [r6, #16]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	and	r3, r3, #63
	strb	r3, [r4, #6]
	b	.L275
.L258:
	ldrb	r3, [r0, #11]	@ zero_extendqisi2
	cmp	r1, #229
	and	r3, r3, #63
	strb	r3, [r4, #6]
	beq	.L282
	cmp	r1, #46
	beq	.L282
	bic	r2, r3, #32
	sub	ip, r2, #8
	rsbs	r2, ip, #0
	adc	r2, r2, ip
	cmp	r2, r7
	bne	.L282
	cmp	r3, #15
	bne	.L264
	lsls	r3, r1, #25
	bpl	.L265
	ldr	r3, [r4, #48]
	ldrb	r5, [r0, #13]	@ zero_extendqisi2
	str	r3, [r4, #88]
	and	r1, r1, #191
.L266:
	ldrb	r3, [r0, #13]	@ zero_extendqisi2
	cmp	r3, r5
	bne	.L282
	ldrh	ip, [r0, #26]	@ unaligned
	cmp	ip, #0
	bne	.L282
	ldrb	r2, [r0]	@ zero_extendqisi2
	ldr	lr, [r6, #12]
	ldr	r9, .L295
	bic	r2, r2, #64
	subs	r2, r2, #1
	add	r3, r2, r2, lsl #1
	add	r2, r2, r3, lsl #2
	uxth	r3, r2
	mov	r8, #1
	movw	r10, #65535
.L271:
	ldrb	r2, [r9], #1	@ zero_extendqisi2
	ldrh	r2, [r0, r2]	@ unaligned
	cmp	r8, #0
	beq	.L268
	cmp	r3, #254
	bhi	.L282
	add	fp, r3, #1
	strh	r2, [lr, r3, lsl #1]	@ movhi
	mov	r8, r2
	uxth	r3, fp
.L269:
	add	ip, ip, #1
	uxth	ip, ip
	cmp	ip, #13
	bne	.L271
	ldrb	r2, [r0]	@ zero_extendqisi2
	lsls	r2, r2, #25
	bpl	.L272
	cmp	r3, #254
	bhi	.L282
	movs	r2, #0
	strh	r2, [lr, r3, lsl #1]	@ movhi
.L272:
	subs	r3, r1, #1
	uxtb	r8, r3
.L261:
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L256
.L262:
	movs	r3, #0
	str	r3, [r4, #56]
	b	.L293
.L265:
	cmp	r8, r1
	beq	.L266
.L282:
	mov	r8, #255
	b	.L261
.L268:
	cmp	r2, r10
	beq	.L269
	b	.L282
.L264:
	cmp	r8, #0
	bne	.L274
	bl	sum_sfn
	cmp	r0, r5
	beq	.L275
.L274:
	mov	r3, #-1
	str	r3, [r4, #88]
	b	.L275
.L296:
	.align	2
.L295:
	.word	LfnOfs
	.size	dir_read, .-dir_read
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
	cbnz	r0, .L298
	mov	r4, r0
.L303:
	ldr	r1, [r5, #56]
	mov	r0, r7
	bl	move_window
	cbnz	r0, .L298
	ldrb	r2, [r7]	@ zero_extendqisi2
	ldr	r3, [r5, #60]
	cmp	r2, #4
	ldrb	r3, [r3]	@ zero_extendqisi2
	bne	.L299
	lsls	r3, r3, #24
	bpl	.L300
.L304:
	mov	r4, r0
.L301:
	movs	r1, #1
	mov	r0, r5
	bl	dir_next
	cmp	r0, #0
	beq	.L303
.L298:
	cmp	r0, #4
	it	eq
	moveq	r0, #7
	b	.L302
.L299:
	cmp	r3, #229
	beq	.L300
	cmp	r3, #0
	bne	.L304
.L300:
	adds	r4, r4, #1
	uxth	r4, r4
	cmp	r4, r6
	bne	.L301
.L302:
	ldr	r2, .L310
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, r6, r7, pc}
.L311:
	.align	2
.L310:
	.word	DirRev
	.size	dir_alloc, .-dir_alloc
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
.L313:
	cbz	r4, .L315
.L314:
	cmp	r4, #2
	it	cs
	movcs	r4, #2
	uxtb	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L315:
	ldr	r1, [r5, #56]
	ldr	r0, [r5]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L314
	ldr	r0, [r5, #60]
	movs	r2, #32
	mov	r1, r6
	bl	mem_cpy.part.0
	ldr	r3, [r5]
	cmp	r6, r7
	strb	r8, [r3, #3]
	beq	.L314
	mov	r1, r4
	mov	r0, r5
	bl	dir_next
	adds	r6, r6, #32
	mov	r4, r0
	b	.L313
	.size	store_xdir, .-store_xdir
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
	bne	.L317
.L319:
	movs	r7, #1
.L318:
	ldr	r1, [r4, #56]
	mov	r0, r5
	bl	move_window
	cbnz	r0, .L321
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
	bcs	.L320
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L318
.L321:
	cmp	r0, #4
	it	eq
	moveq	r0, #2
	b	.L320
.L317:
	bl	dir_sdi
	cmp	r0, #0
	beq	.L319
.L320:
	ldr	r2, .L329
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, r6, r7, pc}
.L330:
	.align	2
.L329:
	.word	DirRev
	.size	dir_remove, .-dir_remove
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
	bhi	.L332
.L334:
	movs	r0, #2
.L333:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L332:
	ldr	r3, [r5, #28]
	cmp	r3, r1
	bls	.L334
	cbnz	r2, .L335
.L338:
	mov	r9, r4
.L336:
	mov	r1, r4
	mov	r0, r6
	bl	get_fat
	mov	r8, r4
	mov	r4, r0
	cbnz	r0, .L339
.L349:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L341
	cmp	r7, #0
	bne	.L350
	strb	r7, [r6, #7]
.L341:
	movs	r0, #0
	b	.L333
.L335:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L337
	ldrb	r3, [r0, #7]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L338
.L337:
	mov	r2, #-1
	mov	r1, r7
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L338
	b	.L333
.L339:
	cmp	r0, #1
	beq	.L334
	adds	r3, r0, #1
	beq	.L351
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L342
.L345:
	ldrd	r3, r2, [r5, #24]
	subs	r2, r2, #2
	cmp	r3, r2
	bcc	.L343
.L344:
	add	r2, r8, #1
	cmp	r2, r4
	beq	.L346
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L347
.L348:
	mov	r9, r4
.L346:
	ldr	r3, [r5, #28]
	cmp	r3, r4
	bhi	.L336
	b	.L349
.L342:
	movs	r2, #0
	mov	r1, r8
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L345
	b	.L333
.L343:
	adds	r3, r3, #1
	str	r3, [r5, #24]
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r5, #4]
	b	.L344
.L347:
	movs	r3, #0
	sub	r2, r2, r9
	mov	r1, r9
	mov	r0, r5
	bl	change_bitmap
	cmp	r0, #0
	beq	.L348
	b	.L333
.L350:
	ldrb	r3, [r6, #7]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L341
	ldr	r3, [r6, #8]
	cmp	r3, r7
	bhi	.L341
	ldr	r2, [r6, #24]
	add	r3, r3, r2
	cmp	r3, r7
	bcc	.L341
	movs	r3, #2
	strb	r3, [r6, #7]
	b	.L341
.L351:
	movs	r0, #1
	b	.L333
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
	bne	.L360
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L361
	ldrb	r7, [r4, #4]	@ zero_extendqisi2
	cmp	r7, #1
	bne	.L361
	add	r6, r4, #56
	mov	r1, r0
	mov	r2, #512
	mov	r0, r6
	movs	r3, #85
	bl	mem_set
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
	strb	r3, [r4, #543]
	strb	r2, [r4, #59]
	strb	r1, [r4, #540]
	strb	r1, [r4, #541]
	strb	r2, [r4, #542]
	ldr	r1, [r4, #24]
	add	r0, r4, #544
	bl	st_dword
	ldr	r1, [r4, #20]
	add	r0, r4, #548
	bl	st_dword
	ldr	r3, .L362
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
.L361:
	movs	r2, #0
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	mov	r1, r2
	bl	disk_ioctl
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L360:
	pop	{r3, r4, r5, r6, r7, pc}
.L363:
	.align	2
.L362:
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
	cbz	r3, .L364
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L366
	ldr	r7, [r6, #16]
	add	r8, r1, #25
	movs	r6, #64
.L367:
	ldrb	r2, [r7, #35]	@ zero_extendqisi2
	uxth	r3, r5
	cmp	r2, r3
	bhi	.L370
	cbnz	r3, .L371
.L369:
	movs	r3, #63
	strb	r3, [r4, #26]
	movs	r3, #1
.L371:
	add	r3, r3, r4
	movs	r2, #0
	strb	r2, [r3, #26]
	strb	r2, [r4, #13]
	ldrb	r3, [r7, #4]	@ zero_extendqisi2
	strb	r3, [r4, #12]
	lsls	r3, r3, #27
	bmi	.L391
	add	r0, r7, #56
	bl	ld_qword
.L372:
	strd	r0, r1, [r4]
	ldrh	r3, [r7, #12]	@ unaligned
	strh	r3, [r4, #10]	@ movhi
	ldrh	r3, [r7, #14]	@ unaligned
	strh	r3, [r4, #8]	@ movhi
.L364:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L370:
	lsls	r2, r6, #27
	itt	eq
	addeq	r6, r6, #2
	uxtheq	r6, r6
	movs	r1, #0
	ldrh	r0, [r7, r6]	@ unaligned
	bl	ff_convert
	adds	r5, r5, #1
	cmp	r0, #0
	beq	.L369
	adds	r6, r6, #2
	strb	r0, [r8, #1]!
	uxth	r6, r6
	b	.L367
.L391:
	movs	r0, #0
	mov	r1, r0
	b	.L372
.L366:
	ldr	r3, [r0, #88]
	adds	r3, r3, #1
	beq	.L373
	add	r8, r1, #25
.L374:
	ldr	r3, [r6, #12]
	ldrh	r0, [r3, r5, lsl #1]
	cbnz	r0, .L376
	uxth	r0, r5
.L375:
	adds	r3, r4, r0
	movs	r2, #0
	strb	r2, [r3, #26]
.L373:
	ldr	r5, [r7, #60]
	ldrb	r1, [r4, #26]	@ zero_extendqisi2
	movs	r3, #0
	add	r8, r5, #-1
	mov	r0, r3
	mov	lr, #46
.L388:
	ldrb	r2, [r8, #1]!	@ zero_extendqisi2
	adds	r0, r0, #1
	cmp	r2, #32
	uxth	r0, r0
	beq	.L377
	cmp	r2, #5
	it	eq
	moveq	r2, #229
	cmp	r0, #9
	mov	r7, r3
	add	r6, r3, #1
	add	r9, r4, r3
	bne	.L379
	uxth	r7, r6
	uxtah	r6, r4, r6
	cbz	r1, .L380
	adds	r3, r3, #2
	strb	lr, [r9, #13]
	uxth	r3, r3
	strb	r2, [r6, #13]
	b	.L388
.L376:
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	beq	.L375
	adds	r5, r5, #1
	cmp	r5, #256
	beq	.L392
	strb	r0, [r8, #1]!
	b	.L374
.L392:
	movs	r0, #0
	b	.L375
.L380:
	sub	r3, r2, #65
	cmp	r3, #25
	strb	lr, [r9, #26]
	strb	lr, [r9, #13]
	strb	r2, [r6, #13]
	bhi	.L393
	ldrb	r6, [r5, #12]	@ zero_extendqisi2
	mov	r3, r7
.L383:
	lsls	r6, r6, #27
	bpl	.L382
	adds	r2, r2, #32
	uxtb	r2, r2
.L382:
	add	r7, r7, r4
	strb	r2, [r7, #26]
.L384:
	adds	r3, r3, #1
	uxth	r3, r3
.L377:
	cmp	r0, #11
	bne	.L388
	cbnz	r1, .L389
	adds	r2, r4, r3
	strb	r1, [r2, #26]
	ldrb	r2, [r5, #12]	@ zero_extendqisi2
	cbz	r2, .L390
.L389:
	mov	r1, r3
.L390:
	add	r1, r1, r4
	movs	r3, #0
	strb	r3, [r1, #13]
	ldrb	r2, [r5, #11]	@ zero_extendqisi2
	strb	r2, [r4, #12]
	add	r0, r5, #28
	bl	ld_dword
	strd	r0, r3, [r4]
	add	r0, r5, #22
	bl	ld_dword
	strh	r0, [r4, #10]	@ movhi
	lsrs	r0, r0, #16
	strh	r0, [r4, #8]	@ movhi
	b	.L364
.L379:
	strb	r2, [r9, #13]
	cmp	r1, #0
	bne	.L384
	sub	ip, r2, #65
	cmp	ip, #25
	bhi	.L382
	cmp	r0, #8
	ldrb	ip, [r5, #12]	@ zero_extendqisi2
	bhi	.L385
	tst	ip, #8
	it	ne
	addne	r2, r2, #32
	strb	r2, [r9, #26]
	uxth	r3, r6
	b	.L388
.L385:
	mov	r6, ip
	b	.L383
.L393:
	mov	r3, r7
	b	.L382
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
	ldr	r3, .L423
	ldrb	r2, [r3, #6]	@ zero_extendqisi2
	cbz	r2, .L415
	cmp	r1, #512
	bcc	.L415
	ldr	r0, [r0, #8]
	ldr	r2, [r3, #12]
	cmp	r0, r2
	beq	.L418
	ldr	r2, [r3, #20]
	cmp	r0, r2
	beq	.L419
	ldrb	r2, [r3, #7]	@ zero_extendqisi2
	adds	r4, r2, #1
	and	r4, r4, #1
	strb	r4, [r3, #7]
.L417:
	adds	r2, r2, #1
	add	r3, r3, r2, lsl #3
	strd	r0, r1, [r3, #4]
.L415:
	pop	{r4, pc}
.L418:
	movs	r2, #0
	b	.L417
.L419:
	movs	r2, #1
	b	.L417
.L424:
	.align	2
.L423:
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
	ldr	r9, [r0]
	sub	sp, sp, #28
	mov	r4, r0
	cbnz	r1, .L426
	ldr	r3, .L505
	ldrb	r2, [r3, #6]	@ zero_extendqisi2
	cbz	r2, .L426
	ldr	r2, [r3, #16]
	cbz	r2, .L427
	ldr	r5, [r3, #12]
	ldr	r0, [r0, #8]
	cmp	r5, r0
	beq	.L428
.L427:
	ldr	r2, [r3, #24]
	cbz	r2, .L466
	ldr	r5, [r3, #20]
	ldr	r0, [r4, #8]
	cmp	r5, r0
	bne	.L426
.L428:
	movs	r1, #2
	strb	r1, [r3, #6]
.L466:
	mov	r1, r2
.L426:
	mov	r0, r4
	bl	dir_sdi
	mov	r8, r0
	cbnz	r0, .L429
	ldrb	r3, [r9]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L430
	ldr	r0, [r9, #12]
	bl	xname_sum
	movs	r5, #1
	mov	r10, r0
.L433:
	movs	r1, #0
	mov	r0, r4
	bl	dir_read
	cbz	r0, .L440
.L504:
	mov	r8, r0
	b	.L429
.L440:
	cbz	r5, .L432
	ldr	r1, [r4, #88]
	mov	r0, r4
	bl	set_dir_hint
.L432:
	ldr	r3, [r9, #16]
	ldrh	r2, [r3, #36]	@ unaligned
	cmp	r2, r10
	mov	r5, #0
	bne	.L433
	ldrb	r7, [r3, #35]	@ zero_extendqisi2
	movs	r6, #64
.L434:
	cmp	r5, r7
	bne	.L437
.L438:
	ldr	r3, [r9, #12]
	ldrh	r3, [r3, r5, lsl #1]
	cbnz	r3, .L439
.L429:
	mov	r0, r8
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L437:
	lsls	r2, r6, #27
	itt	eq
	addeq	r6, r6, #2
	uxtheq	r6, r6
	ldr	r3, [r9, #16]
	ldrh	r0, [r3, r6]	@ unaligned
	bl	ff_wtoupper
	ldr	r3, [r9, #12]
	mov	fp, r0
	ldrh	r0, [r3, r5, lsl #1]
	bl	ff_wtoupper
	cmp	fp, r0
	add	r3, r5, #1
	bne	.L436
	adds	r6, r6, #2
	uxth	r6, r6
	mov	r5, r3
	b	.L434
.L436:
	subs	r7, r7, r5
	uxtb	r7, r7
	cmp	r7, #0
	beq	.L438
.L439:
	movs	r5, #0
	b	.L433
.L430:
	mov	fp, #-1
	movs	r3, #1
	mov	r10, #255
	str	fp, [r4, #88]
	str	r3, [sp, #4]
	mov	r6, r10
.L465:
	ldr	r1, [r4, #56]
	mov	r0, r9
	bl	move_window
	cmp	r0, #0
	bne	.L467
	ldr	r5, [r4, #60]
	str	r0, [sp]
	ldrb	r7, [r5]	@ zero_extendqisi2
	cmp	r7, #0
	beq	.L468
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L441
	cmp	r7, #229
	beq	.L442
	cmp	r7, #46
	beq	.L443
	ldr	r1, [r4, #48]
	mov	r0, r4
	bl	set_dir_hint
	ldrb	r1, [r5, #11]	@ zero_extendqisi2
	ldr	r3, [sp]
	str	r3, [sp, #4]
	and	r2, r1, #63
	strb	r2, [r4, #6]
.L444:
	lsls	r3, r1, #28
	bpl	.L446
	cmp	r2, #15
	bne	.L462
.L447:
	ldrb	r3, [r4, #75]	@ zero_extendqisi2
	lsls	r0, r3, #25
	bmi	.L448
	lsls	r1, r7, #25
	bpl	.L450
	ldr	r3, [r4, #48]
	ldrb	r10, [r5, #13]	@ zero_extendqisi2
	str	r3, [r4, #88]
	and	r7, r7, #191
.L451:
	ldrb	r3, [r5, #13]	@ zero_extendqisi2
	cmp	r3, r10
	bne	.L469
	ldrh	r3, [r5, #26]	@ unaligned
	cmp	r3, #0
	bne	.L469
	ldrb	r6, [r5]	@ zero_extendqisi2
	ldr	r3, [r9, #12]
	str	r3, [sp]
	and	r6, r6, #63
	subs	r6, r6, #1
	add	r3, r6, r6, lsl #1
	add	r6, r6, r3, lsl #2
	ldr	r3, .L505+4
	uxth	r6, r6
	movs	r0, #1
.L458:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	ldrh	r2, [r5, r2]	@ unaligned
	cmp	r0, #0
	beq	.L454
	cmp	r6, #254
	bhi	.L469
	mov	r0, r2
	str	r3, [sp, #20]
	str	r2, [sp, #16]
	bl	ff_wtoupper
	ldr	r3, [sp]
	str	r0, [sp, #8]
	adds	r1, r6, #1
	ldrh	r0, [r3, r6, lsl #1]
	uxth	r1, r1
	str	r1, [sp, #12]
	bl	ff_wtoupper
	ldr	r3, [sp, #8]
	cmp	r3, r0
	bne	.L469
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #12]
	ldr	r3, [sp, #20]
	mov	r0, r2
	mov	r6, r1
.L457:
	ldr	r2, .L505+8
	cmp	r3, r2
	bne	.L458
	ldrb	r3, [r5]	@ zero_extendqisi2
	lsls	r2, r3, #25
	bpl	.L459
	cbz	r0, .L459
	ldr	r3, [sp]
	ldrh	r3, [r3, r6, lsl #1]
	cmp	r3, #0
	bne	.L469
.L459:
	subs	r7, r7, #1
	uxtb	r6, r7
.L448:
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L465
	b	.L504
.L442:
	ldrb	r3, [r5, #11]	@ zero_extendqisi2
	and	r3, r3, #63
	strb	r3, [r4, #6]
.L462:
	str	fp, [r4, #88]
	b	.L469
.L443:
	ldrb	r1, [r5, #11]	@ zero_extendqisi2
	and	r2, r1, #63
	strb	r2, [r4, #6]
	b	.L444
.L441:
	ldrb	r1, [r5, #11]	@ zero_extendqisi2
	cmp	r7, #229
	and	r2, r1, #63
	strb	r2, [r4, #6]
	bne	.L444
	b	.L462
.L446:
	cmp	r2, #15
	beq	.L447
	cbnz	r6, .L460
	mov	r0, r5
	bl	sum_sfn
	cmp	r0, r10
	beq	.L429
.L460:
	ldrb	r3, [r4, #75]	@ zero_extendqisi2
	lsls	r3, r3, #31
	bmi	.L462
	add	r2, r4, #64
	add	r1, r5, #11
.L464:
	ldrb	r3, [r5], #1	@ zero_extendqisi2
	ldrb	r0, [r2], #1	@ zero_extendqisi2
	cmp	r5, r1
	sub	r3, r3, r0
	beq	.L463
	cmp	r3, #0
	beq	.L464
	b	.L462
.L450:
	cmp	r6, r7
	beq	.L451
.L469:
	movs	r6, #255
	b	.L448
.L454:
	movw	r1, #65535
	cmp	r2, r1
	beq	.L457
	b	.L469
.L463:
	cmp	r3, #0
	bne	.L462
	b	.L429
.L467:
	mov	r8, r0
	b	.L429
.L468:
	mov	r8, #4
	b	.L429
.L506:
	.align	2
.L505:
	.word	DirHint
	.word	LfnOfs
	.word	LfnOfs+13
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
	bne	.L545
	ldr	r6, [r0]
	ldr	r1, [r6, #12]
.L511:
	uxth	r5, r3
	adds	r3, r3, #1
	ldrh	r2, [r1, r5, lsl #1]
	cmp	r2, #0
	bne	.L511
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L512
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
	bne	.L510
	ldr	r3, [r4, #48]
	subs	r5, r5, #1
	sub	r3, r3, r5, lsl #5
	str	r3, [r4, #88]
	ldr	r3, [r4, #8]
	cmp	r3, #0
	bne	.L514
.L516:
	ldrd	r5, r4, [r6, #12]
	movs	r2, #64
	movs	r1, #0
	mov	r0, r4
	movs	r3, #133
	bl	mem_set
	strb	r3, [r4]
	movs	r2, #1
	movs	r3, #192
	strb	r3, [r4, #32]
	mov	r0, r2
	movs	r3, #64
	movs	r7, #193
	mov	ip, r1
.L515:
	adds	r6, r3, #1
	uxth	r6, r6
	strb	r7, [r4, r3]
	adds	r3, r3, #2
	strb	ip, [r4, r6]
	uxth	r3, r3
.L518:
	cbz	r2, .L517
	ldrh	r2, [r5, r1, lsl #1]
	cbz	r2, .L517
	adds	r1, r1, #1
	uxtb	r1, r1
.L517:
	adds	r6, r4, r3
	lsr	lr, r2, #8
	strb	r2, [r4, r3]
	strb	lr, [r6, #1]
	adds	r6, r3, #2
	uxth	r3, r6
	lsls	r6, r6, #27
	bne	.L518
	ldrh	r6, [r5, r1, lsl #1]
	adds	r0, r0, #1
	uxtb	r0, r0
	cmp	r6, #0
	bne	.L515
	strb	r0, [r4, #1]
	strb	r1, [r4, #35]
	mov	r0, r5
	bl	xname_sum
	strb	r0, [r4, #36]
	lsrs	r0, r0, #8
	strb	r0, [r4, #37]
.L510:
	mov	r0, r8
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L514:
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	lsls	r7, r3, #29
	bpl	.L516
	ldrd	r3, r2, [r4, #16]
	ldrh	r0, [r6, #10]
	mov	r1, #512
	umlal	r3, r2, r0, r1
	strd	r3, r2, [r4, #16]
	mov	r0, r4
	bl	fill_first_frag
	cmp	r0, #0
	bne	.L550
	ldr	r1, [r4, #52]
	mov	r2, #-1
	mov	r0, r4
	bl	fill_last_frag
	cbnz	r0, .L550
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
	cbnz	r0, .L550
	add	r0, sp, #16
	bl	load_xdir
	cbnz	r0, .L550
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
	beq	.L516
.L550:
	mov	r8, r0
	b	.L510
.L512:
	add	r7, r4, #64
	movs	r2, #12
	mov	r1, r7
	add	r0, sp, #16
	bl	mem_cpy.part.0
	ldrb	fp, [sp, #27]	@ zero_extendqisi2
	tst	fp, #1
	beq	.L519
	movs	r3, #64
	ldr	r10, .L580
	strb	r3, [r4, #75]
	mov	r9, #1
.L532:
	movs	r2, #11
	add	r1, sp, #16
	mov	r0, r7
	ldr	r8, [r6, #12]
	bl	mem_cpy.part.0
	cmp	r9, #5
	bhi	.L520
	uxth	r3, r9
.L521:
	movs	r1, #7
.L526:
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
	bhi	.L552
	add	r3, r2, #112
	add	r3, sp, r3
	movs	r1, #126
	strb	r1, [r3, #-104]
	add	r0, r4, #63
	movs	r3, #0
.L528:
	uxth	r1, r3
	cmp	r2, r1
	bls	.L530
	ldrb	ip, [r0, #1]!	@ zero_extendqisi2
	cmp	ip, #32
	add	r3, r3, #1
	bne	.L528
.L530:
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
	bls	.L554
	movs	r1, #0
	mov	r0, r4
	bl	dir_find_from
	mov	r8, r0
	cbnz	r0, .L531
	add	r9, r9, #1
	cmp	r9, #100
	bne	.L532
	mov	r8, #7
	b	.L510
.L520:
	sub	r0, r8, #2
	mov	r3, r9
.L522:
	ldrh	r1, [r0, #2]!
	cbnz	r1, .L551
	uxth	r3, r3
	b	.L521
.L551:
	movs	r2, #16
.L524:
	and	ip, r1, #1
	add	r3, ip, r3, lsl #1
	subs	r2, r2, #1
	tst	r3, #65536
	uxth	r2, r2
	lsr	r1, r1, #1
	it	ne
	eorne	r3, r3, r10
	cmp	r2, #0
	bne	.L524
	b	.L522
.L552:
	mov	r1, r2
	mov	r3, r0
	b	.L526
.L554:
	mov	r1, r3
	b	.L530
.L531:
	cmp	r0, #4
	bne	.L510
	strb	fp, [r4, #75]
.L519:
	tst	fp, #2
	itttt	ne
	addne	r5, r5, #12
	movne	r3, #13
	udivne	r5, r5, r3
	addne	r5, r5, #1
	ite	ne
	uxthne	r5, r5
	moveq	r5, #1
	mov	r1, r5
	mov	r0, r4
	bl	dir_alloc
	mov	r8, r0
	cmp	r0, #0
	bne	.L510
	subs	r5, r5, #1
	uxth	r5, r5
	cbnz	r5, .L534
.L543:
	ldr	r1, [r4, #56]
	mov	r0, r6
	bl	move_window
	mov	r8, r0
	cmp	r0, #0
	bne	.L510
	mov	r1, r0
	movs	r2, #32
	ldr	r0, [r4, #60]
	bl	mem_set
	movs	r2, #11
	ldr	r0, [r4, #60]
	mov	r1, r7
	bl	mem_cpy.part.0
	ldrb	r3, [r4, #75]	@ zero_extendqisi2
	ldr	r2, [r4, #60]
	and	r3, r3, #24
	strb	r3, [r2, #12]
	movs	r3, #1
	strb	r3, [r6, #3]
	b	.L510
.L534:
	ldr	r1, [r4, #48]
	mov	r0, r4
	sub	r1, r1, r5, lsl #5
	bl	dir_sdi
	mov	r8, r0
	cmp	r0, #0
	bne	.L510
	mov	r0, r7
	bl	sum_sfn
	str	r0, [sp, #4]
.L542:
	ldr	r1, [r4, #56]
	mov	r0, r6
	bl	move_window
	mov	r8, r0
	cmp	r0, #0
	bne	.L510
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
	ldr	r9, .L580+4
	strb	r0, [r2, #12]
	strb	r0, [r2, #26]
	strb	r0, [r2, #27]
	uxth	r3, r3
	mov	r1, r0
	mov	r10, #255
.L539:
	ldrb	r8, [r9], #1	@ zero_extendqisi2
	movw	lr, #65535
	cmp	r0, lr
	add	fp, r2, r8
	bne	.L537
	strb	r10, [r2, r8]
	strb	r10, [fp, #1]
.L538:
	adds	r1, r1, #1
	uxth	r1, r1
	cmp	r1, #13
	bne	.L539
	movw	r1, #65535
	cmp	r0, r1
	beq	.L540
	ldr	r1, [sp]
	ldrh	r3, [r1, r3, lsl #1]
	cbnz	r3, .L541
.L540:
	orr	ip, ip, #64
.L541:
	movs	r3, #1
	strb	ip, [r2]
	movs	r1, #0
	strb	r3, [r6, #3]
	mov	r0, r4
	bl	dir_next
	mov	r8, r0
	cmp	r0, #0
	bne	.L510
	subs	r5, r5, #1
	uxth	r5, r5
	cmp	r5, #0
	bne	.L542
	b	.L543
.L537:
	ldr	r0, [sp]
	ldrh	r0, [r0, r3, lsl #1]
	strb	r0, [r2, r8]
	add	lr, r3, #1
	uxth	lr, lr
	lsrs	r3, r0, #8
	strb	r3, [fp, #1]
	mov	r3, lr
	cmp	r0, #0
	bne	.L538
	movw	r0, #65535
	b	.L538
.L545:
	mov	r8, #6
	b	.L510
.L581:
	.align	2
.L580:
	.word	69665
	.word	LfnOfs
	.size	dir_register, .-dir_register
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
	mov	r3, r0
	cbnz	r0, .L588
	ldrh	r1, [r4, #566]	@ unaligned
	movw	r2, #43605
	cmp	r1, r2
	bne	.L589
	ldrb	r2, [r4, #56]	@ zero_extendqisi2
	cmp	r2, #233
	beq	.L584
	ldr	r2, [r4, #56]
	ldr	r1, .L597
	and	r2, r2, #16711935
	cmp	r2, r1
	bne	.L585
.L584:
	add	r0, r4, #110
	bl	ld_dword
	ldr	r2, .L597+4
	bic	r0, r0, #-16777216
	cmp	r0, r2
	beq	.L583
	add	r0, r4, #138
	bl	ld_dword
	add	r2, r2, #855638016
	cmp	r0, r2
	beq	.L583
.L585:
	ldr	r1, .L597+8
	add	r2, r4, #56
	adds	r4, r4, #67
.L587:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	cmp	r4, r2
	sub	r3, r3, r0
	beq	.L586
	cmp	r3, #0
	beq	.L587
	movs	r3, #2
.L583:
	mov	r0, r3
	pop	{r4, pc}
.L586:
	cmp	r3, #0
	ite	ne
	movne	r3, #2
	moveq	r3, #1
	b	.L583
.L588:
	movs	r3, #4
	b	.L583
.L589:
	movs	r3, #3
	b	.L583
.L598:
	.align	2
.L597:
	.word	9437419
	.word	5521734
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
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	movs	r3, #0
	str	r3, [r1]
	mov	r7, r1
	mov	r6, r2
	bl	get_ldnumber
	subs	r5, r0, #0
	blt	.L634
	ldr	r3, .L676
	ldr	r4, [r3, r5, lsl #2]
	cmp	r4, #0
	beq	.L635
	str	r4, [r7]
	ldrb	r3, [r4]	@ zero_extendqisi2
	and	r6, r6, #254
	cbz	r3, .L601
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	bl	disk_status
	lsls	r7, r0, #31
	bmi	.L601
	cbz	r6, .L602
	lsls	r6, r0, #29
	bmi	.L603
.L602:
	movs	r0, #0
.L671:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L603:
	movs	r0, #10
	b	.L671
.L601:
	uxtb	r0, r5
	movs	r3, #0
	strb	r3, [r4]
	strb	r0, [r4, #1]
	bl	disk_initialize
	lsls	r5, r0, #31
	bmi	.L636
	cbz	r6, .L604
	lsls	r1, r0, #29
	bmi	.L603
.L604:
	movs	r1, #0
	mov	r0, r4
	bl	check_fs
	cmp	r0, #2
	bne	.L605
	mov	r7, sp
	add	r3, r4, #510
	addw	r1, r4, #574
	mov	r2, r7
.L607:
	ldrb	r0, [r3, #-4]	@ zero_extendqisi2
	cbz	r0, .L606
	mov	r0, r3
	bl	ld_dword
.L606:
	adds	r3, r3, #16
	cmp	r3, r1
	str	r0, [r2], #4
	bne	.L607
	movs	r6, #0
.L610:
	ldr	r5, [r7], #4
	cmp	r5, #0
	beq	.L638
	mov	r1, r5
	mov	r0, r4
	bl	check_fs
	cmp	r0, #1
	bhi	.L608
.L609:
	ldr	r2, .L676+4
	ldr	r3, [r2]
	cmp	r0, #1
	add	r3, r3, #1
	str	r3, [r2]
	bne	.L613
	add	r1, r4, #66
	movs	r3, #11
.L614:
	ldrb	r2, [r1, #1]!	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L617
	adds	r3, r3, #1
	cmp	r3, #64
	bne	.L614
	ldrh	r3, [r4, #160]	@ unaligned
	cmp	r3, #256
	bne	.L617
	ldrb	r3, [r4, #164]	@ zero_extendqisi2
	cmp	r3, #9
	bne	.L617
	add	r0, r4, #128
	bl	ld_qword
	mov	r3, #-1
	adds	r6, r5, r0
	adc	r1, r1, #0
	cmp	r3, r6
	sbcs	r3, r2, r1
	bcc	.L617
	add	r0, r4, #140
	bl	ld_dword
	str	r0, [r4, #32]
	ldrb	r0, [r4, #166]	@ zero_extendqisi2
	strb	r0, [r4, #2]
	cmp	r0, #1
	bne	.L617
	ldrb	r3, [r4, #165]	@ zero_extendqisi2
	lsl	r3, r0, r3
	uxth	r0, r3
	strh	r0, [r4, #10]	@ movhi
	cmp	r0, #0
	beq	.L617
	add	r0, r4, #148
	bl	ld_dword
	mov	r8, r0
	ldr	r0, .L676+8
	cmp	r8, r0
	bhi	.L617
	add	r0, r8, #2
	str	r0, [r4, #28]
	str	r5, [r4, #36]
	add	r0, r4, #144
	bl	ld_dword
	adds	r7, r0, r5
	str	r7, [r4, #48]
	add	r0, r4, #136
	bl	ld_dword
	uxth	r3, r3
	add	r5, r5, r0
	mul	r0, r8, r3
	adds	r0, r0, r7
	adc	r3, r2, r2
	cmp	r6, r0
	sbcs	r3, r1, r3
	str	r5, [r4, #40]
	bcc	.L617
	add	r0, r4, #152
	bl	ld_dword
	mov	r1, r0
	str	r0, [r4, #44]
	mov	r0, r4
	bl	clust2sect
	mov	r1, r0
	mov	r0, r4
	bl	move_window
	cbnz	r0, .L618
	add	r3, r4, #76
	movs	r2, #0
.L621:
	ldrb	r1, [r3, #-20]	@ zero_extendqisi2
	cmp	r1, #129
	bne	.L619
	mov	r0, r3
	bl	ld_dword
	cmp	r0, #2
	beq	.L620
.L619:
	adds	r2, r2, #32
	cmp	r2, #512
	add	r3, r3, #32
	bne	.L621
	b	.L617
.L638:
	movs	r0, #3
.L608:
	adds	r6, r6, #1
	uxth	r6, r6
	cmp	r6, #4
	bne	.L610
	cmp	r0, #4
	bne	.L617
	b	.L618
.L605:
	cmp	r0, #4
	bne	.L612
.L618:
	movs	r0, #1
	b	.L671
.L612:
	cmp	r0, #1
	bls	.L639
.L617:
	movs	r0, #13
	b	.L671
.L639:
	movs	r5, #0
	b	.L609
.L620:
	mov	r3, #-1
	strd	r3, r3, [r4, #20]
	movs	r6, #4
.L622:
	ldr	r2, .L676+12
	strb	r6, [r4]
	ldrh	r3, [r2]
	adds	r3, r3, #1
	uxth	r3, r3
	strh	r3, [r2]	@ movhi
	strh	r3, [r4, #6]	@ movhi
	b	.L602
.L677:
	.align	2
.L676:
	.word	FatFs
	.word	DirRev
	.word	2147483645
	.word	Fsid
.L613:
	ldrh	r3, [r4, #67]	@ unaligned
	cmp	r3, #512
	bne	.L617
	ldrh	r1, [r4, #78]	@ unaligned
	cbnz	r1, .L623
	add	r0, r4, #92
	bl	ld_dword
	mov	r1, r0
.L623:
	ldrb	r3, [r4, #72]	@ zero_extendqisi2
	str	r1, [r4, #32]
	subs	r2, r3, #1
	cmp	r2, #1
	strb	r3, [r4, #2]
	bhi	.L617
	ldrb	r8, [r4, #69]	@ zero_extendqisi2
	strh	r8, [r4, #10]	@ movhi
	cmp	r8, #0
	beq	.L617
	add	r2, r8, #-1
	tst	r2, r8
	bne	.L617
	ldrh	r7, [r4, #73]	@ unaligned
	strh	r7, [r4, #8]	@ movhi
	lsls	r2, r7, #28
	bne	.L617
	ldrh	r0, [r4, #75]	@ unaligned
	cbnz	r0, .L624
	add	r0, r4, #88
	bl	ld_dword
.L624:
	ldrh	r2, [r4, #70]	@ unaligned
	cmp	r2, #0
	beq	.L617
	mul	ip, r1, r3
	add	r6, r2, r7, lsr #4
	add	r6, r6, ip
	cmp	r0, r6
	bcc	.L617
	subs	r3, r0, r6
	cmp	r3, r8
	udiv	r0, r3, r8
	bcc	.L617
	movw	lr, #65525
	cmp	r0, lr
	add	r3, r0, #2
	add	r2, r2, r5
	add	r6, r6, r5
	bls	.L625
	strd	r5, r2, [r4, #36]
	ldrh	r2, [r4, #98]	@ unaligned
	str	r3, [r4, #28]
	orrs	r2, r2, r7
	str	r6, [r4, #48]
	bne	.L617
	add	r0, r4, #100
	bl	ld_dword
	lsls	r3, r3, #2
	movs	r6, #3
.L630:
	addw	r3, r3, #511
	cmp	r1, r3, lsr #9
	str	r0, [r4, #44]
	bcc	.L617
	mov	r3, #-1
	strd	r3, r3, [r4, #20]
	cmp	r6, #3
	mov	r3, #128
	strb	r3, [r4, #4]
	bne	.L622
	ldrh	r3, [r4, #104]	@ unaligned
	cmp	r3, #1
	bne	.L622
	adds	r1, r5, #1
	mov	r0, r4
	bl	move_window
	cmp	r0, #0
	bne	.L622
	ldrh	r2, [r4, #566]	@ unaligned
	strb	r0, [r4, #4]
	movw	r3, #43605
	cmp	r2, r3
	bne	.L622
	add	r0, r4, #56
	bl	ld_dword
	ldr	r3, .L678
	cmp	r0, r3
	bne	.L622
	add	r0, r4, #540
	bl	ld_dword
	add	r3, r3, #534773760
	add	r3, r3, #8192
	adds	r3, r3, #32
	cmp	r0, r3
	bne	.L622
	add	r0, r4, #544
	bl	ld_dword
	str	r0, [r4, #24]
	add	r0, r4, #548
	bl	ld_dword
	str	r0, [r4, #20]
	b	.L622
.L625:
	movw	lr, #4085
	cmp	r0, lr
	strd	r5, r2, [r4, #36]
	str	r3, [r4, #28]
	str	r6, [r4, #48]
	bls	.L627
	cmp	r7, #0
	beq	.L617
	add	r0, ip, r2
	lsls	r3, r3, #1
	movs	r6, #2
	b	.L630
.L627:
	cmp	r7, #0
	beq	.L617
	add	r0, ip, r2
	add	r2, r3, r3, lsl #1
	and	r3, r3, #1
	add	r3, r3, r2, lsr #1
	movs	r6, #1
	b	.L630
.L634:
	movs	r0, #11
	b	.L671
.L635:
	movs	r0, #12
	b	.L671
.L636:
	movs	r0, #3
	b	.L671
.L679:
	.align	2
.L678:
	.word	1096897106
	.size	find_volume, .-find_volume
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
	mov	r10, r2
.L797:
	mov	fp, r1
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	cmp	r3, #47
	beq	.L797
	cmp	r3, #92
	beq	.L797
	movs	r3, #0
	str	r3, [r4, #8]
	str	r3, [r4, #28]
	ldrb	r3, [fp]	@ zero_extendqisi2
	cmp	r3, #31
	bhi	.L682
	movs	r3, #128
	movs	r1, #0
	mov	r0, r4
	strb	r3, [r4, #75]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	dir_sdi
.L687:
	adds	r7, r7, #1
	uxth	r7, r7
	b	.L686
.L823:
	cmp	r7, #256
	str	r3, [sp, #8]
	beq	.L688
	movs	r1, #1
	mov	r0, r5
	bl	ff_convert
	cbz	r0, .L688
	cmp	r0, #127
	ldr	r3, [sp, #8]
	bhi	.L689
	ldr	r1, .L829
.L690:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	cbz	r2, .L689
	cmp	r0, r2
	bne	.L690
.L688:
	movs	r0, #6
	b	.L746
.L689:
	strh	r0, [r8, #2]!	@ movhi
	mov	r6, r7
	b	.L691
.L695:
	ldrh	r1, [r2, #-2]!
	cmp	r1, #32
	beq	.L693
	cmp	r1, #46
	bne	.L694
.L693:
	subs	r6, r6, #1
	uxth	r6, r6
	b	.L692
.L697:
	adds	r1, r1, #1
	b	.L696
.L705:
	cmp	r8, r2
	bcs	.L708
	cmp	r9, r6
	bne	.L824
.L706:
	cmp	r2, #11
	bne	.L713
	b	.L743
.L708:
	cmp	r2, #11
	bne	.L710
.L743:
	ldrb	r3, [r4, #64]	@ zero_extendqisi2
	cmp	r3, #229
	bne	.L712
	movs	r3, #5
	strb	r3, [r4, #64]
.L712:
	orr	r5, r5, #3
.L719:
	and	r3, r7, #12
	cmp	r3, #12
	beq	.L721
	and	r2, r7, #3
	cmp	r2, #3
	bne	.L722
.L721:
	orr	r5, r5, #2
.L722:
	lsls	r6, r5, #30
	bmi	.L723
	and	r7, r7, #3
	cmp	r7, #1
	it	eq
	orreq	r5, r5, #16
	cmp	r3, #4
	it	eq
	orreq	r5, r5, #8
.L723:
	strb	r5, [r4, #75]
	cmp	r10, #0
	bne	.L725
	mov	r1, r10
	mov	r0, r4
	bl	dir_find_from
	cmp	r0, #0
	beq	.L825
.L726:
	cmp	r0, #4
	bne	.L746
	lsls	r2, r5, #29
	bmi	.L746
	b	.L730
.L710:
	cmp	r9, r6
	beq	.L713
	orr	r5, r5, #3
	bhi	.L703
.L713:
	lsls	r7, r7, #2
	uxtb	r7, r7
	mov	r9, r6
	movs	r2, #11
	mov	r8, #8
	b	.L707
.L824:
	cmp	r0, #127
	bls	.L714
	movs	r1, #0
	strd	r3, r2, [sp, #8]
	bl	ff_convert
	orr	r5, r5, #2
	ldrd	r3, r2, [sp, #8]
	cbz	r0, .L715
	ldr	r1, .L829+4
	add	r0, r0, r1
	ldrb	r0, [r0, #-128]	@ zero_extendqisi2
	cbz	r0, .L715
.L714:
	ldr	ip, .L829+8
.L717:
	ldrb	r1, [ip], #1	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L716
	cmp	r1, r0
	bne	.L717
.L715:
	orr	r5, r5, #3
	movs	r0, #95
.L718:
	add	r1, r8, #1
	add	r8, r8, r4
	strb	r0, [r8, #64]
	uxth	r8, r1
	b	.L707
.L744:
	orr	r7, r7, #2
	b	.L718
.L703:
	ldrb	r3, [r4, #64]	@ zero_extendqisi2
	cmp	r3, #229
	itt	eq
	moveq	r3, #5
	strbeq	r3, [r4, #64]
	cmp	r2, #8
	itt	eq
	lsleq	r7, r7, #2
	uxtbeq	r7, r7
	b	.L719
.L725:
	ands	r1, r5, #4
	bne	.L728
	mov	r0, r4
	bl	dir_find_from
	cmp	r0, #0
	bne	.L729
.L740:
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	lsls	r0, r3, #27
	bmi	.L826
.L730:
	movs	r0, #5
	b	.L746
.L728:
	ldr	r2, [r10, #8]
	ldr	r3, [r4, #8]
	cmp	r2, r3
	beq	.L732
.L828:
	movs	r1, #0
	mov	r0, r4
	bl	dir_find_from
	b	.L733
.L732:
	ldr	r6, [r10, #88]
	adds	r1, r6, #1
	bne	.L734
	ldr	r3, [r10, #48]
	cbnz	r3, .L735
	mov	r1, r6
	mov	r0, r4
	bl	dir_find_from
.L736:
	cbnz	r0, .L737
.L739:
	movs	r0, #0
.L746:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L735:
	sub	r6, r3, #32
.L734:
	mov	r1, r6
	mov	r0, r4
	bl	dir_find_from
	cmp	r6, #0
	bne	.L736
.L733:
	cmp	r0, #0
	bne	.L726
	b	.L739
.L737:
	cmp	r0, #1
	bne	.L828
	b	.L746
.L825:
	lsls	r3, r5, #29
	bpl	.L740
	b	.L739
.L826:
	ldr	r3, [sp, #4]
	ldrb	r0, [r3]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L741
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
	ldr	r3, [r3, #16]
	add	r0, r3, #52
	bl	ld_dword
	str	r0, [r4, #8]
	ldrb	r2, [r3, #33]	@ zero_extendqisi2
	and	r2, r2, #2
	strb	r2, [r4, #7]
	add	r0, r3, #56
	bl	ld_qword
	strd	r0, [r4, #16]
.L682:
	ldr	r3, [r4]
	ldr	r3, [r3, #12]
	add	r9, fp, #-1
	sub	r8, r3, #2
	movs	r6, #0
.L691:
	ldrb	r5, [r9, #1]!	@ zero_extendqisi2
	adds	r7, r6, #1
	cmp	r5, #31
	uxth	r7, r7
	bls	.L683
	cmp	r5, #47
	beq	.L686
	cmp	r5, #92
	bne	.L823
.L686:
	ldrb	r2, [fp, r7]	@ zero_extendqisi2
	cmp	r2, #47
	beq	.L687
	cmp	r2, #92
	beq	.L687
.L683:
	add	fp, fp, r7
	add	r2, r3, r6, lsl #1
.L692:
	cmp	r6, #0
	bne	.L695
.L694:
	mov	r2, #0	@ movhi
	strh	r2, [r3, r6, lsl #1]	@ movhi
	cmp	r6, #0
	beq	.L688
	movs	r1, #32
	movs	r2, #11
	add	r0, r4, #64
	bl	mem_set
	movs	r1, #0
.L696:
	uxth	r2, r1
	ldrh	r2, [r3, r2, lsl #1]
	cmp	r2, #32
	beq	.L697
	cmp	r2, #46
	beq	.L697
	cmp	r5, #31
	ite	hi
	movhi	r5, #0
	movls	r5, #1
	uxth	r1, r1
	lsls	r5, r5, #2
	cbz	r1, .L698
	orr	r5, r5, #3
.L698:
	add	r2, r3, r6, lsl #1
.L699:
	ldrh	r0, [r2, #-2]!
	cmp	r0, #46
	beq	.L700
	subs	r6, r6, #1
	uxth	r6, r6
	cmp	r6, #0
	bne	.L699
.L700:
	mov	r8, #0
	movs	r2, #8
	mov	r7, r8
.L702:
	ldrh	r0, [r3, r1, lsl #1]
	add	r9, r1, #1
	uxth	r9, r9
	cmp	r0, #0
	beq	.L703
	cmp	r0, #32
	beq	.L704
	cmp	r0, #46
	bne	.L705
	cmp	r9, r6
	beq	.L706
.L704:
	orr	r5, r5, #3
.L707:
	mov	r1, r9
	b	.L702
.L741:
	ldr	r3, [sp, #4]
	add	r1, r3, #56
	ldr	r3, [r4, #48]
	ubfx	r3, r3, #0, #9
	add	r1, r1, r3
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	b	.L682
.L729:
	cmp	r0, #4
	beq	.L730
	b	.L746
.L830:
	.align	2
.L829:
	.word	.LC1
	.word	ExCvt
	.word	.LC2
.L716:
	sub	r1, r0, #65
	cmp	r1, #25
	bls	.L744
	sub	r1, r0, #97
	cmp	r1, #25
	ittt	ls
	subls	r0, r0, #32
	orrls	r7, r7, #1
	uxthls	r0, r0
	b	.L718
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
	blt	.L837
	ldr	r1, .L841
	ldr	r3, [r1, r0, lsl #2]
	cbz	r3, .L833
	movs	r2, #0
	strb	r2, [r3]
.L833:
	ldr	r3, [sp, #4]
	cbnz	r3, .L834
	str	r3, [r1, r0, lsl #2]
.L835:
	movs	r0, #0
.L832:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L834:
	movs	r2, #0
	cmp	r4, #1
	str	r3, [r1, r0, lsl #2]
	strb	r2, [r3]
	bne	.L835
	add	r1, sp, #4
	mov	r0, sp
	bl	find_volume
	b	.L832
.L837:
	movs	r0, #11
	b	.L832
.L842:
	.align	2
.L841:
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
	beq	.L865
	and	r8, r2, #63
	mov	r2, r8
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	mov	r7, r0
	cbnz	r0, .L845
	ldr	r5, [sp, #12]
	str	r5, [sp, #16]
	add	r3, sp, #112
	str	r3, [r5, #12]
	add	r3, sp, #624
	str	r3, [r5, #16]
	cbz	r6, .L846
	ldr	r3, [r6]
	cmp	r5, r3
	bne	.L868
	ldrh	r2, [r6, #4]
	ldrh	r3, [r5, #6]
	cmp	r2, r3
	bne	.L868
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	cmp	r3, #0
	it	ne
	movne	r6, #0
.L846:
	ldr	r1, [sp, #4]
	mov	r2, r6
	add	r0, sp, #16
	bl	follow_path_near
	cbz	r0, .L847
	tst	r9, #28
	bne	.L848
.L845:
	movs	r3, #0
	str	r3, [r4]
	mov	r7, r0
.L844:
	mov	r0, r7
	addw	sp, sp, #1236
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L868:
	mov	r6, r7
	b	.L846
.L847:
	ldrsb	r3, [sp, #91]
	cmp	r3, #0
	blt	.L869
	tst	r9, #28
	ldrb	r3, [sp, #22]	@ zero_extendqisi2
	bne	.L849
	lsls	r1, r3, #27
	bmi	.L872
	tst	r9, #2
	beq	.L855
	lsls	r2, r3, #31
	bpl	.L855
.L873:
	movs	r0, #7
	b	.L845
.L848:
	cmp	r0, #4
	bne	.L845
	add	r0, sp, #16
	bl	dir_register
	cmp	r0, #0
	bne	.L845
	orr	r8, r8, #8
.L851:
	tst	r8, #8
	beq	.L856
	bl	get_fattime
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r6, r0
	bne	.L853
	ldr	r9, [r5, #16]
	str	r5, [r4]
	add	r0, r9, #52
	bl	ld_dword
	str	r0, [r4, #8]
	add	r0, r9, #56
	bl	ld_qword
	strd	r0, [r4, #16]
	ldrb	r3, [r9, #33]	@ zero_extendqisi2
	movs	r2, #0
	and	r3, r3, #2
	strb	r3, [r4, #7]
	str	r2, [r4, #28]
	mov	r1, r6
	add	r0, r9, #8
	bl	st_dword
	ldr	r3, [r5, #16]
	strb	r2, [r3, #20]
	ldr	r0, [r5, #16]
	mov	r1, r6
	adds	r0, r0, #12
	bl	st_dword
	ldr	r3, [r5, #16]
	strb	r2, [r3, #21]
	ldr	r3, [r5, #16]
	movs	r1, #32
	strb	r1, [r3, #4]
	ldr	r3, [r5, #16]
	strb	r2, [r3, #52]
	strb	r2, [r3, #53]
	strb	r2, [r3, #54]
	strb	r2, [r3, #55]
	ldr	r3, [r5, #16]
	strb	r2, [r3, #56]
	strb	r2, [r3, #57]
	strb	r2, [r3, #58]
	strb	r2, [r3, #59]
	strb	r2, [r3, #60]
	strb	r2, [r3, #61]
	strb	r2, [r3, #62]
	strb	r2, [r3, #63]
	ldr	r3, [r5, #16]
	strb	r2, [r3, #40]
	strb	r2, [r3, #41]
	strb	r2, [r3, #42]
	strb	r2, [r3, #43]
	strb	r2, [r3, #44]
	strb	r2, [r3, #45]
	strb	r2, [r3, #46]
	strb	r2, [r3, #47]
	ldr	r3, [r5, #16]
	movs	r2, #1
	strb	r2, [r3, #33]
	add	r0, sp, #16
	bl	store_xdir
	cmp	r0, #0
	bne	.L845
	ldr	r1, [r4, #8]
	cbz	r1, .L855
	mov	r2, r0
	mov	r0, r4
	bl	remove_chain
	ldr	r6, [r4, #8]
.L902:
	subs	r6, r6, #1
	str	r6, [r5, #20]
	cmp	r0, #0
	bne	.L845
.L855:
	tst	r8, #8
	it	ne
	orrne	r8, r8, #64
.L856:
	ldr	r3, [r5, #52]
	ldr	r1, [sp, #76]
	str	r3, [r4, #72]
	str	r1, [r4, #76]
	ldrb	r0, [r5]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L857
	ldr	r3, [sp, #24]
	str	r3, [r4, #32]
	ldr	r3, [sp, #32]
	ldrb	r2, [sp, #23]	@ zero_extendqisi2
	bic	r3, r3, #255
	orrs	r3, r3, r2
	ldr	r2, [r5, #16]
	str	r3, [r4, #36]
	ldr	r3, [sp, #104]
	str	r3, [r4, #40]
	add	r0, r2, #52
	bl	ld_dword
	str	r0, [r4, #8]
	add	r0, r2, #56
	bl	ld_qword
	strd	r0, [r4, #16]
	ldrb	r3, [r2, #33]	@ zero_extendqisi2
	and	r3, r3, #2
	strb	r3, [r4, #7]
.L858:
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
	bl	mem_set
	tst	r8, #32
	beq	.L844
	ldrd	r6, r8, [r4, #16]
	orrs	r3, r6, r8
	beq	.L844
	ldrh	fp, [r5, #10]
	ldr	r1, [r4, #8]
	lsl	fp, fp, #9
	cmp	fp, r6
	sbcs	r3, r10, r8
	strd	r6, r8, [r4, #56]
	bcs	.L861
.L863:
	mov	r0, r4
	bl	get_fat
	subs	r6, r6, fp
	sbc	r8, r8, #0
	cmp	r0, #1
	mov	r1, r0
	bls	.L874
	adds	r3, r0, #1
	beq	.L875
	cmp	fp, r6
	sbcs	r3, r10, r8
	bcc	.L863
	movs	r0, #0
.L862:
	str	r1, [r4, #64]
	cmp	r0, #0
	bne	.L845
	b	.L864
.L849:
	tst	r3, #17
	bne	.L873
	tst	r9, #4
	beq	.L851
	movs	r0, #8
	b	.L845
.L853:
	ldr	r2, [sp, #76]
	mov	r1, r0
	add	r0, r2, #14
	bl	st_dword
	add	r0, r2, #22
	mov	r1, r6
	bl	st_dword
	movs	r3, #32
	strb	r3, [r2, #11]
	mov	r1, r2
	ldrb	r0, [r5]	@ zero_extendqisi2
	bl	ld_clust.isra.0
	movs	r2, #0
	mov	r6, r0
	mov	r0, r5
	bl	st_clust
	movs	r2, #0
	movs	r3, #1
	strb	r2, [r1, #28]
	strb	r2, [r1, #29]
	strb	r2, [r1, #30]
	strb	r2, [r1, #31]
	strb	r3, [r5, #3]
	cmp	r6, #0
	beq	.L855
	mov	r1, r6
	add	r0, sp, #16
	ldr	r9, [r5, #52]
	bl	remove_chain
	cmp	r0, #0
	bne	.L845
	mov	r1, r9
	mov	r0, r5
	bl	move_window
	b	.L902
.L857:
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	add	r0, r1, #28
	bl	ld_dword
	movs	r3, #0
	str	r0, [r4, #16]
	str	r3, [r4, #20]
	b	.L858
.L861:
	str	r1, [r4, #64]
.L864:
	ubfx	r3, r6, #0, #9
	cmp	r3, #0
	beq	.L844
	mov	r0, r5
	bl	clust2sect
	cbz	r0, .L876
	lsrs	r6, r6, #9
	orr	r6, r6, r8, lsl #23
	adds	r2, r0, r6
	str	r2, [r4, #68]
	ldrb	r0, [r5, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r1, r9
	bl	disk_read
	cmp	r0, #0
	beq	.L844
	movs	r0, #1
	b	.L845
.L874:
	movs	r0, #2
	b	.L862
.L875:
	movs	r0, #1
	b	.L862
.L869:
	movs	r0, #6
	b	.L845
.L872:
	movs	r0, #4
	b	.L845
.L876:
	movs	r0, #2
	b	.L845
.L865:
	movs	r7, #9
	b	.L844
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
	cbnz	r0, .L905
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cbnz	r5, .L905
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	ands	r3, r3, #1
	str	r3, [sp, #4]
	beq	.L924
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
.L907:
	cbz	r6, .L905
	ldrd	r2, r3, [r4, #56]
	ubfx	r1, r2, #0, #9
	cmp	r1, #0
	bne	.L908
	ldr	r10, [sp, #20]
	ldrh	r8, [r10, #10]
	add	r8, r8, #-1
	and	r8, r8, r2, lsr #9
	uxth	r8, r8
	cmp	r8, #0
	bne	.L909
	orrs	r1, r2, r3
	bne	.L910
	ldr	r0, [r4, #8]
.L911:
	cmp	r0, #1
	bhi	.L913
.L915:
	movs	r5, #2
	strb	r5, [r4, #49]
.L905:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L910:
	ldr	r1, [r4, #80]
	cbz	r1, .L912
	mov	r0, r4
	bl	clmt_clust
	b	.L911
.L912:
	ldr	r1, [r4, #64]
	mov	r0, r4
	bl	get_fat
	b	.L911
.L913:
	adds	r3, r0, #1
	bne	.L914
.L918:
	movs	r3, #1
	ldr	r5, [sp, #4]
	strb	r3, [r4, #49]
	b	.L905
.L914:
	str	r0, [r4, #64]
.L909:
	ldr	r1, [r4, #64]
	mov	r0, r10
	bl	clust2sect
	cmp	r0, #0
	beq	.L915
	cmp	r6, #512
	add	r7, r8, r0
	bcc	.L916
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
	bne	.L918
	ldrsb	r2, [r4, #48]
	ldr	r3, [sp, #12]
	cmp	r2, #0
	bge	.L919
	ldr	r0, [r4, #68]
	subs	r0, r0, r7
	cmp	r0, r3
	bcs	.L919
	mov	r2, #512
	add	r1, r4, #84
	add	r0, r9, r0, lsl #9
	bl	mem_cpy.part.0
	ldr	r3, [sp, #12]
.L919:
	lsls	r7, r3, #9
	uxth	r7, r7
.L920:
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
	b	.L907
.L916:
	ldr	r2, [r4, #68]
	cmp	r2, r7
	beq	.L921
	ldrsb	r3, [r4, #48]
	ldrb	r0, [r10, #1]	@ zero_extendqisi2
	cmp	r3, #0
	add	r8, r4, #84
	bge	.L922
	ldr	r1, .L928
	ldr	r3, [r1]
	adds	r3, r3, #1
	str	r3, [r1]
	movs	r3, #1
	mov	r1, r8
	bl	disk_write
	cmp	r0, #0
	bne	.L918
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L922:
	ldrb	r0, [r10, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r2, r7
	mov	r1, r8
	bl	disk_read
	cmp	r0, #0
	bne	.L918
.L921:
	str	r7, [r4, #68]
.L908:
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
	bl	mem_cpy.part.0
	b	.L920
.L924:
	movs	r5, #7
	b	.L905
.L929:
	.align	2
.L928:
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
	bne	.L931
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L931
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	lsls	r2, r3, #30
	bpl	.L955
	ldr	r8, [sp, #20]
	ldrb	r3, [r8]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L932
	ldr	r3, [r4, #56]
	cmn	r6, r3
	itt	cs
	mvncs	r3, r3
	uxthcs	r6, r3
.L932:
	add	r3, r4, #84
	ldr	fp, .L964
	str	r3, [sp, #4]
.L933:
	cbz	r6, .L954
	ldrd	r2, r3, [r4, #56]
	ubfx	r1, r2, #0, #9
	cmp	r1, #0
	bne	.L934
	ldrh	r7, [r8, #10]
	subs	r7, r7, #1
	and	r7, r7, r2, lsr #9
	uxth	r7, r7
	cbnz	r7, .L936
	orrs	r1, r2, r3
	bne	.L937
	ldr	r0, [r4, #8]
	cbnz	r0, .L938
	mov	r1, r0
.L962:
	mov	r0, r4
	bl	create_chain
	b	.L939
.L937:
	ldr	r1, [r4, #80]
	cbz	r1, .L940
	mov	r0, r4
	bl	clmt_clust
.L939:
	cbnz	r0, .L938
.L954:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L931:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L940:
	ldr	r1, [r4, #64]
	b	.L962
.L938:
	cmp	r0, #1
	bne	.L941
.L946:
	movs	r5, #2
.L963:
	strb	r5, [r4, #49]
	b	.L931
.L941:
	adds	r3, r0, #1
	bne	.L942
.L945:
	movs	r5, #1
	b	.L963
.L942:
	ldr	r3, [r4, #8]
	str	r0, [r4, #64]
	cbnz	r3, .L936
	str	r0, [r4, #8]
.L936:
	ldrsb	r3, [r4, #48]
	cmp	r3, #0
	bge	.L944
	ldr	r2, .L964
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	add	r1, r4, #84
	ldr	r2, [r4, #68]
	movs	r3, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L945
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L944:
	ldr	r1, [r4, #64]
	mov	r0, r8
	bl	clust2sect
	cmp	r0, #0
	beq	.L946
	cmp	r6, #512
	add	r2, r7, r0
	bcc	.L947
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
	bne	.L945
	ldr	r1, [r4, #68]
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	subs	r1, r1, r2
	cmp	r1, r3
	bcs	.L949
	mov	r2, #512
	add	r1, r9, r1, lsl #9
	add	r0, r4, #84
	str	r3, [sp, #8]
	bl	mem_cpy.part.0
	ldrb	r2, [r4, #48]	@ zero_extendqisi2
	ldr	r3, [sp, #8]
	and	r2, r2, #127
	strb	r2, [r4, #48]
.L949:
	lsls	r7, r3, #9
	uxth	r7, r7
.L950:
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
	b	.L933
.L947:
	ldr	r1, [r4, #68]
	cmp	r1, r2
	ldrd	r7, r3, [r4, #56]
	beq	.L951
	ldrd	r0, r1, [r4, #16]
	cmp	r7, r0
	sbcs	r3, r3, r1
	bcs	.L951
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	str	r2, [sp, #8]
	movs	r3, #1
	add	r1, r4, #84
	bl	disk_read
	ldr	r2, [sp, #8]
	cmp	r0, #0
	bne	.L945
.L951:
	str	r2, [r4, #68]
.L934:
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
	bl	mem_cpy.part.0
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orn	r3, r3, #127
	strb	r3, [r4, #48]
	b	.L950
.L955:
	movs	r5, #7
	b	.L931
.L965:
	.align	2
.L964:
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
	bne	.L967
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	ands	r4, r3, #64
	beq	.L967
	lsls	r3, r3, #24
	ldr	r6, [sp, #4]
	bpl	.L968
	ldr	r2, .L975
	ldrb	r0, [r6, #1]	@ zero_extendqisi2
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	add	r1, r5, #84
	ldr	r2, [r5, #68]
	movs	r3, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L970
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r5, #48]
.L968:
	bl	get_fattime
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r8, r0
	bne	.L969
	mov	r0, r5
	bl	fill_first_frag
	mov	r4, r0
	cmp	r0, #0
	bne	.L967
	ldr	r1, [r5, #64]
	mov	r2, #-1
	mov	r0, r5
	bl	fill_last_frag
	mov	r4, r0
	cmp	r0, #0
	bne	.L967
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
	bne	.L967
	add	r0, sp, #8
	bl	load_xdir
	mov	r4, r0
	cmp	r0, #0
	bne	.L967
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
	cbnz	r0, .L967
.L974:
	mov	r0, r6
	bl	sync_fs
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	bic	r3, r3, #64
	mov	r4, r0
	strb	r3, [r5, #48]
.L967:
	mov	r0, r4
	add	sp, sp, #1224
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L969:
	ldr	r1, [r5, #72]
	mov	r0, r6
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L967
	ldr	r7, [r5, #76]
	ldrb	r3, [r7, #11]	@ zero_extendqisi2
	orr	r3, r3, #32
	strb	r3, [r7, #11]
	ldr	r0, [r5]
	ldr	r2, [r5, #8]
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
	b	.L974
.L970:
	movs	r4, #1
	b	.L967
.L976:
	.align	2
.L975:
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
	cbnz	r0, .L978
	add	r1, sp, #4
	mov	r0, r4
	bl	validate
	cbnz	r0, .L978
	str	r0, [r4]
.L978:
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
	bne	.L980
	ldrb	r7, [r4, #49]	@ zero_extendqisi2
	cmp	r7, #0
	bne	.L980
	ldr	r8, [sp, #12]
	ldrb	r3, [r8]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L981
.L984:
	ldr	r3, [r4, #80]
	cmp	r3, #0
	bne	.L982
	ldrb	r2, [r8]	@ zero_extendqisi2
	cmp	r2, #4
	beq	.L999
	mov	r2, #-1
	cmp	r2, r5
	sbcs	r1, r3, r6
	itt	cc
	movcc	r5, r2
	movcc	r6, r3
.L999:
	ldrd	r0, r1, [r4, #16]
	cmp	r0, r5
	sbcs	ip, r1, r6
	ldrd	r3, r2, [r4, #56]
	bcs	.L1001
	ldrb	ip, [r4, #48]	@ zero_extendqisi2
	tst	ip, #2
	beq	.L1021
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #56]
.L1002:
	ldrh	r9, [r8, #10]
	orrs	r1, r3, r2
	lsl	r9, r9, #9
	beq	.L1004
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
	bcc	.L1004
	rsb	r3, r9, #0
	and	r3, r3, fp
	strd	r3, r10, [r4, #56]
	ldr	r1, [r4, #64]
	subs	r3, r5, r3
	mov	r5, r3
	sbc	r6, r6, r10
.L1005:
	cmp	r1, #0
	beq	.L1009
	b	.L1008
.L981:
	ldr	r1, [r4, #64]
	mov	r2, #-1
	mov	r0, r4
	bl	fill_last_frag
	cmp	r0, #0
	beq	.L984
	mov	r7, r0
	b	.L980
.L982:
	cmp	r6, #-1
	it	eq
	cmpeq	r5, #-1
	bne	.L985
	mov	r5, r3
	ldr	r9, [r4, #8]
	ldr	fp, [r5], #4
	movs	r6, #2
	cmp	r9, #0
	beq	.L986
.L991:
	mov	r0, r9
	mov	r10, #0
.L989:
	mov	r1, r0
	str	r0, [sp]
	mov	r0, r4
	bl	get_fat
	cmp	r0, #1
	ldr	r1, [sp]
	add	r10, r10, #1
	bhi	.L987
.L995:
	movs	r7, #2
.L1044:
	strb	r7, [r4, #49]
.L980:
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1019:
	mov	r9, r0
	b	.L991
.L987:
	adds	r3, r0, #1
	bne	.L988
.L998:
	movs	r7, #1
	b	.L1044
.L988:
	adds	r1, r1, #1
	cmp	r1, r0
	beq	.L989
	adds	r6, r6, #2
	cmp	fp, r6
	itttt	cs
	movcs	r3, r5
	strcs	r10, [r3], #8
	strcs	r9, [r5, #4]
	movcs	r5, r3
	ldr	r3, [r8, #28]
	cmp	r3, r0
	bhi	.L1019
.L986:
	ldr	r3, [r4, #80]
	cmp	r6, fp
	str	r6, [r3]
	bhi	.L1020
	movs	r3, #0
	str	r3, [r5]
	b	.L980
.L985:
	ldrd	r9, r3, [r4, #16]
	cmp	r5, r9
	sbcs	r2, r6, r3
	itt	cc
	movcc	r9, r5
	movcc	r3, r6
	orrs	r2, r9, r3
	strd	r9, r3, [r4, #56]
	beq	.L980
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
	beq	.L995
	ubfx	r1, r9, #0, #9
	ldrh	r5, [r8, #10]
	cmp	r1, #0
	beq	.L980
	lsr	r2, r10, #9
	orr	r2, r2, r6, lsl #23
	subs	r5, r5, #1
	ands	r5, r5, r2
	add	r5, r5, r0
.L1052:
	ldr	r2, [r4, #68]
	cmp	r2, r5
	beq	.L980
	ldrsb	r3, [r4, #48]
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	cmp	r3, #0
	add	r6, r4, #84
	bge	.L1016
	ldr	r1, .L1053
	ldr	r3, [r1]
	adds	r3, r3, #1
	str	r3, [r1]
	movs	r3, #1
	mov	r1, r6
	bl	disk_write
	cmp	r0, #0
	bne	.L998
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L1016:
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r2, r5
	mov	r1, r6
	bl	disk_read
	cmp	r0, #0
	bne	.L998
	str	r5, [r4, #68]
	b	.L980
.L1021:
	mov	r5, r0
	mov	r6, r1
.L1001:
	movs	r1, #0
	movs	r0, #0
	strd	r0, [r4, #56]
	orrs	r1, r5, r6
	bne	.L1002
.L1009:
	movs	r5, #0
.L1003:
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
	beq	.L980
	b	.L1052
.L1004:
	ldr	r1, [r4, #8]
	cbz	r1, .L1006
	str	r1, [r4, #64]
.L1008:
	mov	r10, #0
.L1007:
	cmp	r9, r5
	sbcs	r0, r10, r6
	ldrd	r3, r2, [r4, #56]
	bcc	.L1014
.L1012:
	ldrd	r3, r2, [r4, #56]
	adds	r3, r3, r5
	adc	r2, r6, r2
	strd	r3, r2, [r4, #56]
	ubfx	r3, r5, #0, #9
	cmp	r3, #0
	beq	.L1009
	mov	r0, r8
	bl	clust2sect
	cmp	r0, #0
	beq	.L995
	lsrs	r5, r5, #9
	orr	r5, r5, r6, lsl #23
	add	r5, r5, r0
	b	.L1003
.L1006:
	mov	r0, r4
	bl	create_chain
	cmp	r0, #1
	mov	r1, r0
	beq	.L995
	adds	r2, r0, #1
	beq	.L998
	str	r0, [r4, #8]
	str	r0, [r4, #64]
	b	.L1005
.L1014:
	subs	r5, r5, r9
	ldrb	lr, [r4, #48]	@ zero_extendqisi2
	sbc	r6, r6, #0
	adds	r3, r9, r3
	adc	r0, r2, #0
	tst	lr, #2
	strd	r3, r0, [r4, #56]
	beq	.L1010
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
	cbnz	r0, .L1013
	mov	r5, r0
	mov	r6, r0
	b	.L1012
.L1010:
	mov	r0, r4
	bl	get_fat
	mov	r1, r0
.L1013:
	adds	r3, r1, #1
	beq	.L998
	cmp	r1, #1
	bls	.L995
	ldr	r3, [r8, #28]
	cmp	r3, r1
	bls	.L995
	str	r1, [r4, #64]
	b	.L1007
.L1020:
	movs	r7, #17
	b	.L980
.L1054:
	.align	2
.L1053:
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
	push	{r4, r5, lr}
	subw	sp, sp, #1140
	mov	r4, r0
	str	r1, [sp, #4]
	cmp	r0, #0
	beq	.L1062
	movs	r2, #0
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	cbnz	r0, .L1057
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
	cbz	r0, .L1058
	cmp	r0, #4
	bne	.L1057
.L1060:
	movs	r0, #5
.L1057:
	movs	r3, #0
	str	r3, [r4]
	b	.L1056
.L1058:
	ldrsb	r3, [r4, #75]
	cmp	r3, #0
	blt	.L1059
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bpl	.L1060
	ldrb	r0, [r5]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L1061
	ldr	r3, [r4, #8]
	str	r3, [r4, #32]
	ldr	r3, [r4, #16]
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	bic	r3, r3, #255
	orrs	r3, r3, r2
	ldr	r2, [r5, #16]
	str	r3, [r4, #36]
	ldr	r3, [r4, #88]
	str	r3, [r4, #40]
	add	r0, r2, #52
	bl	ld_dword
	str	r0, [r4, #8]
	add	r0, r2, #56
	bl	ld_qword
	strd	r0, [r4, #16]
	ldrb	r3, [r2, #33]	@ zero_extendqisi2
	and	r3, r3, #2
	strb	r3, [r4, #7]
.L1059:
	ldrh	r3, [r5, #6]
	strh	r3, [r4, #4]	@ movhi
	movs	r1, #0
	mov	r0, r4
	bl	dir_sdi
	ldr	r3, .L1072
	ldr	r3, [r3]
	str	r3, [r4, #76]
	cmp	r0, #4
	mov	r3, #-1
	str	r3, [r4, #80]
	beq	.L1060
	cmp	r0, #0
	bne	.L1057
.L1056:
	addw	sp, sp, #1140
	@ sp needed
	pop	{r4, r5, pc}
.L1061:
	ldr	r1, [r4, #60]
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	b	.L1059
.L1062:
	movs	r0, #9
	b	.L1056
.L1073:
	.align	2
.L1072:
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
	cbnz	r0, .L1075
	str	r0, [r4]
.L1075:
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
	cbnz	r0, .L1077
	mov	r3, #-1
	str	r3, [r4, #80]
	cbnz	r6, .L1078
	mov	r1, r0
	mov	r0, r4
	bl	dir_sdi
	ldr	r3, .L1090
	ldr	r3, [r3]
	str	r3, [r4, #76]
	mov	r5, r0
.L1077:
	mov	r0, r5
	addw	sp, sp, #1132
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L1078:
	ldr	r3, [sp, #4]
	add	r2, sp, #8
	str	r2, [r3, #12]
	add	r2, sp, #520
	mov	r1, r0
	str	r2, [r3, #16]
	mov	r0, r4
	bl	dir_read
	cbz	r0, .L1079
	cmp	r0, #4
	bne	.L1084
.L1083:
	mov	r1, r6
	mov	r0, r4
	bl	get_fileinfo
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #4
	it	ne
	movne	r5, r0
	b	.L1077
.L1079:
	ldr	r2, [r4, #88]
	ldr	r3, [r4, #48]
	ldr	r0, .L1090+4
	ldr	r1, [r4, #60]
	ldr	r7, .L1090+4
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
.L1082:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	ldr	r0, [r4, #84]
	subs	r3, r3, #1
	eors	r2, r2, r0
	uxth	r3, r3
	muls	r2, r7, r2
	cmp	r3, ip
	str	r2, [r4, #84]
	bne	.L1082
	b	.L1083
.L1084:
	mov	r5, r0
	b	.L1077
.L1091:
	.align	2
.L1090:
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
	ldr	r2, .L1096
	ldr	r2, [r2]
	cmp	r0, r2
	mov	r0, #0
	bne	.L1093
	adds	r1, r1, #1
	bne	.L1094
.L1093:
	str	r0, [r3]
	movs	r0, #4
.L1094:
	bx	lr
.L1097:
	.align	2
.L1096:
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
	cbnz	r0, .L1099
	ldr	r3, .L1103
	ldr	r2, [r6]
	ldr	r3, [r3]
	cmp	r2, r3
	beq	.L1100
.L1102:
	movs	r4, #4
.L1101:
	movs	r1, #0
	mov	r0, r5
	bl	f_readdir
	b	.L1099
.L1100:
	ldr	r1, [r6, #4]
	mov	r0, r5
	bl	dir_sdi
	mov	r4, r0
	cmp	r0, #0
	bne	.L1101
	mov	r1, sp
	mov	r0, r5
	bl	f_readdir
	mov	r4, r0
	cmp	r0, #0
	bne	.L1101
	ldr	r2, [r5, #80]
	ldr	r3, [r6, #4]
	cmp	r2, r3
	bne	.L1102
	ldr	r2, [r5, #84]
	ldr	r3, [r6, #8]
	cmp	r2, r3
	bne	.L1102
.L1099:
	mov	r0, r4
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L1104:
	.align	2
.L1103:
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
	cbnz	r0, .L1106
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
	cbnz	r0, .L1106
	ldrsb	r3, [sp, #83]
	cmp	r3, #0
	blt	.L1108
	cbz	r5, .L1106
	mov	r1, r5
	add	r0, sp, #8
	bl	get_fileinfo
.L1106:
	mov	r0, r4
	addw	sp, sp, #1228
	@ sp needed
	pop	{r4, r5, pc}
.L1108:
	movs	r4, #6
	b	.L1106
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
	cbnz	r0, .L1113
	ldr	r4, [sp, #12]
	str	r4, [r6]
	ldrd	r3, r9, [r4, #24]
	sub	r7, r9, #2
	cmp	r3, r7
	bhi	.L1114
	str	r3, [r8]
.L1113:
	mov	r0, r5
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L1114:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L1115
	str	r4, [sp, #16]
	movs	r7, #2
	mov	r6, r0
.L1118:
	mov	r1, r7
	add	r0, sp, #16
	bl	get_fat
	adds	r3, r0, #1
	beq	.L1131
	cmp	r0, #1
	beq	.L1132
	cbnz	r0, .L1117
	adds	r6, r6, #1
.L1117:
	ldr	r3, [r4, #28]
	adds	r7, r7, #1
	cmp	r3, r7
	bhi	.L1118
.L1116:
	str	r6, [r8]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	str	r6, [r4, #24]
	orr	r3, r3, #1
	strb	r3, [r4, #4]
	b	.L1113
.L1115:
	cmp	r3, #4
	bne	.L1119
	ldr	r1, [r4, #48]
	mov	r9, r0
	mov	r6, r0
.L1124:
	cmp	r9, #0
	bne	.L1120
	mov	r0, r4
	add	r10, r1, #1
	bl	move_window
	cmp	r0, #0
	bne	.L1135
	mov	r1, r10
.L1120:
	add	r3, r4, r9
	ldrb	r3, [r3, #56]	@ zero_extendqisi2
	cmp	r7, #0
	beq	.L1116
	sub	r2, r7, #8
.L1123:
	lsls	r0, r3, #31
	add	r7, r7, #-1
	it	pl
	addpl	r6, r6, #1
	cmp	r7, r2
	lsr	r3, r3, #1
	beq	.L1122
	cmp	r7, #0
	bne	.L1123
.L1122:
	add	r9, r9, #1
	ubfx	r9, r9, #0, #9
	cmp	r7, #0
	bne	.L1124
	b	.L1116
.L1119:
	ldr	r1, [r4, #40]
	mov	r2, r0
	mov	r3, r0
	mov	r6, r0
.L1130:
	cbnz	r3, .L1125
	mov	r0, r4
	adds	r7, r1, #1
	bl	move_window
	cbnz	r0, .L1135
	add	r2, r4, #56
	mov	r1, r7
	mov	r3, #512
.L1125:
	ldrb	r0, [r4]	@ zero_extendqisi2
	cmp	r0, #2
	bne	.L1126
	ldrh	r0, [r2]	@ unaligned
	cbnz	r0, .L1127
	adds	r6, r6, #1
.L1127:
	adds	r2, r2, #2
	subs	r3, r3, #2
.L1144:
	subs	r9, r9, #1
	uxth	r3, r3
	bne	.L1130
	b	.L1116
.L1126:
	mov	r0, r2
	bl	ld_dword
	bics	r0, r0, #-268435456
	it	eq
	addeq	r6, r6, #1
	adds	r2, r2, #4
	subs	r3, r3, #4
	b	.L1144
.L1131:
	movs	r5, #1
	b	.L1116
.L1132:
	movs	r5, #2
	b	.L1116
.L1135:
	mov	r5, r0
	b	.L1116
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
	bne	.L1146
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L1146
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	lsls	r1, r3, #30
	bpl	.L1159
	ldrd	r3, r2, [r4, #56]
	ldrd	r0, r1, [r4, #16]
	cmp	r3, r0
	sbcs	r1, r2, r1
	bcs	.L1146
	orrs	r3, r3, r2
	bne	.L1148
	ldr	r1, [r4, #8]
	mov	r2, r5
	mov	r0, r4
	bl	remove_chain
	str	r5, [r4, #8]
.L1149:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
	cbz	r0, .L1156
	b	.L1152
.L1148:
	ldr	r1, [r4, #64]
	mov	r0, r4
	bl	get_fat
	adds	r2, r0, #1
	mov	r1, r0
	beq	.L1150
	cmp	r0, #1
	bne	.L1151
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
	movs	r0, #2
.L1152:
	strb	r0, [r4, #49]
	mov	r5, r0
	b	.L1146
.L1151:
	ldr	r3, [sp, #4]
	ldr	r3, [r3, #28]
	cmp	r3, r0
	bls	.L1160
	ldr	r2, [r4, #64]
	mov	r0, r4
	bl	remove_chain
	b	.L1149
.L1150:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L1155:
	movs	r0, #1
	b	.L1152
.L1160:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L1156:
	lsls	r3, r3, #24
	bpl	.L1146
	ldr	r2, .L1161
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
	bne	.L1155
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L1146:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L1159:
	movs	r5, #7
	b	.L1146
.L1162:
	.align	2
.L1161:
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
	push	{r4, r5, r6, r7, lr}
	subw	sp, sp, #1380
	movs	r2, #2
	str	r0, [sp, #4]
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	ldr	r5, [sp, #12]
	str	r5, [sp, #64]
	cbnz	r0, .L1164
	add	r3, sp, #256
	str	r3, [r5, #12]
	add	r3, sp, #768
	str	r3, [r5, #16]
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	ldr	r4, .L1188
	cbnz	r3, .L1165
	ldr	r3, .L1188+4
	ldr	r2, [r4, #8]
	ldr	r3, [r3]
	cmp	r2, r3
	bne	.L1165
	ldr	r3, [r4]
	cmp	r5, r3
	bne	.L1165
	ldrh	r2, [r4, #4]
	ldrh	r3, [r5, #6]
	cmp	r2, r3
	beq	.L1166
.L1165:
	ldr	r0, .L1188
	movs	r2, #28
	movs	r1, #0
	bl	mem_set
	ldrh	r3, [r5, #6]
	str	r5, [r4]
	strh	r3, [r4, #4]	@ movhi
.L1166:
	ldr	r6, [sp, #4]
	movs	r3, #1
	movs	r2, #0
	mov	r1, r6
	add	r0, sp, #64
	strb	r3, [r4, #6]
	bl	follow_path_near
	cmp	r0, #1
	bls	.L1167
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	movs	r2, #0
	cmp	r3, #2
	strb	r2, [r4, #6]
	beq	.L1168
.L1164:
	addw	sp, sp, #1380
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L1168:
	mov	r1, r6
	add	r0, sp, #64
	bl	follow_path_near
.L1167:
	movs	r3, #0
	strb	r3, [r4, #6]
	cmp	r0, #0
	bne	.L1164
	ldrsb	r3, [sp, #139]
	cmp	r3, #0
	blt	.L1178
	ldrb	r7, [sp, #70]	@ zero_extendqisi2
	lsls	r3, r7, #31
	bpl	.L1169
.L1174:
	movs	r0, #7
	b	.L1164
.L1169:
	ldrb	r0, [r5]	@ zero_extendqisi2
	str	r5, [sp, #16]
	cmp	r0, #4
	and	r7, r7, #16
	bne	.L1170
	ldr	r2, [r5, #16]
	add	r0, r2, #52
	bl	ld_dword
	str	r0, [sp, #24]
	mov	r6, r0
	add	r0, r2, #56
	bl	ld_qword
	ldrb	r3, [r2, #33]	@ zero_extendqisi2
	and	r3, r3, #2
	strd	r0, r1, [sp, #32]
	strb	r3, [sp, #23]
	cbnz	r7, .L1171
.L1172:
	add	r0, sp, #64
	bl	dir_remove
	cmp	r0, #0
	bne	.L1164
	cbnz	r6, .L1175
.L1177:
	mov	r0, r5
	bl	sync_fs
	cmp	r0, #0
	bne	.L1164
	ldr	r3, .L1188+4
	ldr	r3, [r3]
	str	r3, [r4, #8]
	b	.L1164
.L1170:
	ldr	r1, [sp, #124]
	bl	ld_clust.isra.0
	mov	r6, r0
	cmp	r7, #0
	beq	.L1172
	str	r5, [sp, #160]
	str	r0, [sp, #168]
.L1173:
	movs	r1, #0
	add	r0, sp, #160
	bl	dir_sdi
	cmp	r0, #0
	bne	.L1164
	mov	r1, r0
	add	r0, sp, #160
	bl	dir_read
	cmp	r0, #0
	beq	.L1174
	cmp	r0, #4
	bne	.L1164
	b	.L1172
.L1171:
	strd	r0, r1, [sp, #176]
	str	r5, [sp, #160]
	str	r6, [sp, #168]
	strb	r3, [sp, #167]
	b	.L1173
.L1175:
	mov	r2, r0
	mov	r1, r6
	add	r0, sp, #16
	bl	remove_chain
	cmp	r0, #0
	bne	.L1164
	b	.L1177
.L1178:
	movs	r0, #6
	b	.L1164
.L1189:
	.align	2
.L1188:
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
	bne	.L1206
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
	beq	.L1203
	cmp	r0, #4
	bne	.L1206
	mov	r1, r7
	add	r0, sp, #16
	bl	create_chain
	ldrh	r3, [r5, #10]
	lsls	r3, r3, #9
	strd	r3, r7, [sp, #32]
	mov	r6, r0
	cbz	r0, .L1204
	cmp	r0, #1
	beq	.L1205
	adds	r3, r0, #1
	bne	.L1193
	bl	get_fattime
	movs	r4, #1
.L1194:
	movs	r2, #0
	mov	r1, r6
	add	r0, sp, #16
	bl	remove_chain
	b	.L1206
.L1204:
	movs	r4, #7
.L1192:
	bl	get_fattime
	b	.L1194
.L1205:
	movs	r4, #2
	b	.L1192
.L1193:
	mov	r0, r5
	bl	sync_window
	mov	r4, r0
	bl	get_fattime
	mov	r7, r0
	cmp	r4, #0
	bne	.L1194
	mov	r1, r6
	mov	r0, r5
	bl	clust2sect
	add	r8, r5, #56
	mov	r2, #512
	mov	r10, r0
	mov	r1, r4
	mov	r0, r8
	bl	mem_set
	ldrb	r2, [r5]	@ zero_extendqisi2
	cmp	r2, #4
	beq	.L1195
	movs	r2, #11
	movs	r1, #32
	mov	r0, r8
	bl	mem_set
	mov	r9, #46
	movs	r2, #16
	strb	r2, [r5, #67]
	mov	r1, r7
	add	r0, r5, #78
	strb	r9, [r5, #56]
	bl	st_dword
	mov	r2, r6
	mov	r1, r8
	mov	r0, r5
	add	r4, r5, #88
	bl	st_clust
	movs	r2, #32
	mov	r0, r4
	bl	mem_cpy.part.0
	ldrb	r1, [r5]	@ zero_extendqisi2
	ldr	r2, [sp, #24]
	strb	r9, [r5, #89]
	cmp	r1, #3
	bne	.L1196
	ldr	r1, [r5, #44]
	cmp	r1, r2
	it	eq
	moveq	r2, #0
.L1196:
	mov	r1, r4
	mov	r0, r5
	bl	st_clust
.L1195:
	ldrh	r9, [r5, #10]
	add	r9, r9, r10
.L1197:
	cmp	r10, r9
	bne	.L1198
	add	r0, sp, #16
	bl	dir_register
	mov	r4, r0
	cmp	r0, #0
	bne	.L1194
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L1200
	ldr	r0, [r5, #16]
	mov	r1, r7
	adds	r0, r0, #12
	bl	st_dword
	ldr	r0, [r5, #16]
	mov	r1, r6
	adds	r0, r0, #52
	bl	st_dword
	ldr	r2, [sp, #32]
	ldr	r0, [r5, #16]
	mov	r1, r2
	adds	r0, r0, #56
	bl	st_dword
	ldr	r0, [r5, #16]
	mov	r1, r2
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
	cbnz	r0, .L1206
.L1201:
	mov	r0, r5
	bl	sync_fs
	mov	r4, r0
.L1206:
	mov	r0, r4
	addw	sp, sp, #1236
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1198:
	mov	r3, #1
	str	r10, [r5, #52]
	strb	r3, [r5, #3]
	mov	r0, r5
	bl	sync_window
	add	fp, r10, #1
	mov	r4, r0
	cmp	r0, #0
	bne	.L1194
	mov	r1, r0
	mov	r2, #512
	mov	r0, r8
	bl	mem_set
	mov	r10, fp
	b	.L1197
.L1200:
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
	b	.L1201
.L1203:
	movs	r4, #8
	b	.L1206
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
	cbnz	r0, .L1215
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
	cbnz	r0, .L1215
	ldrb	r5, [sp, #155]	@ zero_extendqisi2
	ands	r5, r5, #160
	bne	.L1225
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r6, [sp]
	cmp	r3, #4
	bne	.L1216
	ldr	r1, [r4, #16]
	movs	r2, #64
	add	r0, sp, #16
	bl	mem_cpy.part.0
	movs	r2, #96
	add	r1, sp, #80
	add	r0, sp, #176
	bl	mem_cpy.part.0
	mov	r2, r5
	mov	r1, r6
	add	r0, sp, #176
	bl	follow_path_near
	cmp	r0, #0
	bne	.L1217
	ldr	r2, [sp, #184]
	ldr	r3, [sp, #88]
	cmp	r2, r3
	beq	.L1218
.L1220:
	movs	r0, #8
.L1215:
	addw	sp, sp, #1396
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L1218:
	ldr	r2, [sp, #224]
	ldr	r3, [sp, #128]
	cmp	r2, r3
	bne	.L1220
.L1219:
	add	r0, sp, #176
	bl	dir_register
	cmp	r0, #0
	bne	.L1215
	ldr	r0, [r4, #16]
	movs	r2, #64
	add	r1, sp, #16
	ldrh	r5, [r0, #36]	@ unaligned
	ldrb	r7, [r0, #1]	@ zero_extendqisi2
	ldrb	r6, [r0, #35]	@ zero_extendqisi2
	bl	mem_cpy.part.0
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
	bne	.L1215
.L1221:
	add	r0, sp, #80
	bl	dir_remove
	cmp	r0, #0
	bne	.L1215
	mov	r0, r4
	bl	sync_fs
	b	.L1215
.L1217:
	cmp	r0, #4
	bne	.L1215
	b	.L1219
.L1216:
	ldr	r1, [sp, #140]
	movs	r2, #21
	adds	r1, r1, #11
	add	r0, sp, #16
	bl	mem_cpy.part.0
	movs	r2, #96
	add	r1, sp, #80
	add	r0, sp, #176
	bl	mem_cpy.part.0
	mov	r2, r5
	mov	r1, r6
	add	r0, sp, #176
	bl	follow_path_near
	cmp	r0, #0
	bne	.L1222
	ldr	r2, [sp, #184]
	ldr	r3, [sp, #88]
	cmp	r2, r3
	bne	.L1220
	ldr	r2, [sp, #224]
	ldr	r3, [sp, #128]
	cmp	r2, r3
	bne	.L1220
.L1223:
	add	r0, sp, #176
	bl	dir_register
	cmp	r0, #0
	bne	.L1215
	ldr	r5, [sp, #236]
	movs	r2, #19
	add	r1, sp, #18
	add	r0, r5, #13
	bl	mem_cpy.part.0
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	movs	r6, #1
	orr	r3, r3, #32
	strb	r3, [r5, #11]
	strb	r6, [r4, #3]
	ldrb	r3, [r5, #11]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bpl	.L1221
	ldr	r7, [sp, #184]
	ldr	r3, [sp, #88]
	cmp	r3, r7
	beq	.L1221
	mov	r1, r5
	ldrb	r0, [r4]	@ zero_extendqisi2
	bl	ld_clust.isra.0
	mov	r1, r0
	mov	r0, r4
	bl	clust2sect
	mov	r1, r0
	cbz	r0, .L1226
	mov	r0, r4
	bl	move_window
	cmp	r0, #0
	bne	.L1215
	ldrb	r3, [r4, #89]	@ zero_extendqisi2
	cmp	r3, #46
	bne	.L1221
	mov	r2, r7
	add	r1, r4, #88
	mov	r0, r4
	bl	st_clust
	strb	r6, [r4, #3]
	b	.L1221
.L1222:
	cmp	r0, #4
	bne	.L1215
	b	.L1223
.L1225:
	movs	r0, #6
	b	.L1215
.L1226:
	movs	r0, #2
	b	.L1215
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
	bne	.L1231
	cbz	r5, .L1233
	ldr	r8, [sp, #12]
	str	r0, [sp, #24]
	mov	r1, r0
	add	r0, sp, #16
	str	r8, [sp, #16]
	bl	dir_sdi
	cmp	r0, #0
	bne	.L1235
	movs	r1, #1
	add	r0, sp, #16
	bl	dir_read
	cmp	r0, #0
	bne	.L1235
	ldrb	r3, [r8]	@ zero_extendqisi2
	ldr	r6, [sp, #76]
	cmp	r3, #4
	bne	.L1236
	add	r9, r6, #2
	mov	r8, r4
.L1237:
	ldrb	r2, [r6, #1]	@ zero_extendqisi2
	uxth	r3, r8
	cmp	r2, r3
	bhi	.L1239
	movs	r3, #0
	strb	r3, [r5, r8]
.L1233:
	cbz	r7, .L1231
	ldr	r5, [sp, #12]
	ldr	r1, [r5, #36]
	mov	r0, r5
	bl	move_window
	cmp	r0, #0
	bne	.L1247
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L1248
	cmp	r3, #4
	ite	eq
	moveq	r0, #100
	movne	r0, #39
.L1245:
	adds	r5, r5, #56
	add	r0, r0, r5
	bl	ld_dword
	str	r0, [r7]
.L1231:
	mov	r0, r4
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L1239:
	ldrh	r0, [r9], #2	@ unaligned
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	it	eq
	moveq	r0, #63
	strb	r0, [r5, r8]
	add	r8, r8, #1
	b	.L1237
.L1236:
	subs	r3, r6, #1
	subs	r2, r5, #1
	adds	r6, r6, #10
.L1240:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	strb	r1, [r2, #1]!
	cmp	r6, r3
	bne	.L1240
	add	r2, r5, #12
	movs	r3, #11
	movs	r0, #0
.L1242:
	strb	r0, [r2, #-1]!
	cmp	r3, #0
	beq	.L1233
	subs	r3, r3, #1
	uxth	r3, r3
	ldrb	r1, [r5, r3]	@ zero_extendqisi2
	cmp	r1, #32
	beq	.L1242
	b	.L1233
.L1235:
	cmp	r0, #4
	bne	.L1247
	movs	r3, #0
	strb	r3, [r5]
	b	.L1233
.L1248:
	movs	r0, #67
	b	.L1245
.L1247:
	mov	r4, r0
	b	.L1231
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
	bne	.L1288
	ldr	r6, [sp, #12]
	ldr	r7, [sp, #4]
	str	r6, [sp, #40]
.L1264:
	uxth	r2, r0
	uxtah	r3, r7, r0
	ldrb	r2, [r7, r2]	@ zero_extendqisi2
	cmp	r2, #31
	mov	r5, r0
	add	r0, r0, #1
	bhi	.L1264
	ldrb	r2, [r6]	@ zero_extendqisi2
	cmp	r2, #4
	uxth	r5, r5
	bne	.L1266
	add	r8, sp, #16
	movs	r4, #0
.L1267:
	uxth	r3, r4
	cmp	r5, r3
	bhi	.L1271
	lsls	r3, r3, #1
	uxth	r5, r3
.L1272:
	movs	r1, #0
	add	r0, sp, #40
	str	r1, [sp, #48]
	bl	dir_sdi
	mov	r4, r0
	cbnz	r0, .L1288
	movs	r1, #1
	add	r0, sp, #40
	bl	dir_read
	cmp	r0, #0
	bne	.L1281
	ldrb	r3, [r6]	@ zero_extendqisi2
	ldr	r0, [sp, #100]
	cmp	r3, #4
	bne	.L1282
	lsrs	r3, r5, #1
	strb	r3, [r0, #1]
	cmp	r5, #0
	beq	.L1321
	mov	r2, r5
	add	r1, sp, #16
	adds	r0, r0, #2
.L1320:
	bl	mem_cpy.part.0
	b	.L1321
.L1271:
	ldrb	r0, [r7, r4]	@ zero_extendqisi2
	movs	r1, #1
	bl	ff_convert
	cbz	r0, .L1268
	ldr	r2, .L1322
.L1269:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cbz	r3, .L1270
	cmp	r0, r3
	bne	.L1269
.L1268:
	movs	r4, #6
.L1288:
	mov	r0, r4
	add	sp, sp, #136
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L1270:
	cmp	r4, #11
	add	r8, r8, #2
	beq	.L1268
	strb	r0, [r8, #-2]
	lsrs	r0, r0, #8
	strb	r0, [r8, #-1]
	adds	r4, r4, #1
	b	.L1267
.L1273:
	subs	r5, r5, #1
	uxth	r5, r5
.L1266:
	cmp	r5, #0
	beq	.L1272
	ldrb	r2, [r3, #-1]!	@ zero_extendqisi2
	cmp	r2, #32
	beq	.L1273
	movs	r4, #0
	strb	r4, [sp, #16]
	add	r8, r7, r5
.L1280:
	movs	r1, #1
	ldrb	r0, [r7], #1	@ zero_extendqisi2
	bl	ff_convert
	bl	ff_wtoupper
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	beq	.L1268
	ldr	r2, .L1322
.L1276:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cbz	r3, .L1275
	cmp	r3, r0
	bne	.L1276
	b	.L1268
.L1275:
	cmp	r0, #255
	bls	.L1277
	cmp	r4, #9
	bhi	.L1268
	add	r2, r4, #136
	adds	r3, r4, #1
	add	r4, sp, r2
	lsrs	r2, r0, #8
	uxth	r3, r3
	strb	r2, [r4, #-120]
	b	.L1279
.L1277:
	cmp	r4, #11
	beq	.L1268
	mov	r3, r4
.L1279:
	adds	r4, r3, #1
	adds	r3, r3, #136
	add	r3, sp, r3
	cmp	r7, r8
	uxth	r4, r4
	strb	r0, [r3, #-120]
	bne	.L1280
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
	bne	.L1272
	b	.L1268
.L1282:
	cbz	r5, .L1284
	movs	r2, #11
	add	r1, sp, #16
	b	.L1320
.L1284:
	movs	r3, #229
	strb	r3, [r0]
.L1321:
	movs	r3, #1
	strb	r3, [r6, #3]
	mov	r0, r6
	bl	sync_fs
.L1287:
	mov	r4, r0
	b	.L1288
.L1281:
	cmp	r0, #4
	bne	.L1287
	cmp	r5, #0
	beq	.L1288
	movs	r1, #1
	add	r0, sp, #40
	bl	dir_alloc
	mov	r4, r0
	cmp	r0, #0
	bne	.L1288
	ldr	r3, [sp, #100]
	movs	r2, #32
	mov	r1, r0
	mov	r0, r3
	bl	mem_set
	ldrb	r2, [r6]	@ zero_extendqisi2
	cmp	r2, #4
	bne	.L1285
	movs	r2, #131
	strb	r2, [r3]
	lsrs	r2, r5, #1
	strb	r2, [r3, #1]
	add	r1, sp, #16
	mov	r2, r5
	adds	r0, r3, #2
	b	.L1320
.L1285:
	movs	r2, #8
	strb	r2, [r3, #11]
	add	r1, sp, #16
	movs	r2, #11
	mov	r0, r3
	b	.L1320
.L1323:
	.align	2
.L1322:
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
	bne	.L1353
	ldrb	r6, [r7, #49]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L1353
	orrs	r3, r9, r10
	bne	.L1326
.L1349:
	movs	r6, #7
	b	.L1353
.L1326:
	ldrd	r3, r2, [r7, #16]
	orrs	r3, r3, r2
	bne	.L1349
	ldrb	r3, [r7, #48]	@ zero_extendqisi2
	lsls	r1, r3, #30
	bpl	.L1349
	ldr	r4, [sp, #20]
	ldrb	r5, [r4]	@ zero_extendqisi2
	cmp	r5, #4
	beq	.L1328
	mov	r3, #-1
	cmp	r3, r9
	sbcs	r3, r6, r10
	bcc	.L1349
.L1328:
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
	bls	.L1342
	ldr	r2, [r4, #28]
	cmp	r2, r3
	it	ls
	movls	r3, #2
.L1329:
	cmp	r5, #4
	bne	.L1343
	mov	r2, r8
	mov	r1, r3
	mov	r0, r4
	bl	find_bitmap
	mov	r5, r0
	cmp	r0, #0
	beq	.L1349
	adds	r2, r0, #1
	beq	.L1347
	cmp	fp, #0
	beq	.L1363
	mov	r1, r0
	movs	r3, #1
	mov	r2, r8
	mov	r0, r4
	bl	change_bitmap
	cmp	r0, #0
	bne	.L1351
	add	r0, r8, #-1
	add	r0, r0, r5
.L1332:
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
	bhi	.L1353
	sub	r3, r3, r8
	str	r3, [r4, #24]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r4, #4]
	b	.L1353
.L1342:
	movs	r3, #2
	b	.L1329
.L1343:
	mov	r5, r3
	mov	r1, r3
	movs	r2, #0
.L1330:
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
	beq	.L1346
	adds	r3, r0, #1
	beq	.L1347
	ldr	r3, [sp, #8]
	cbnz	r0, .L1348
	ldr	r2, [sp, #12]
	adds	r2, r2, #1
	cmp	r8, r2
	bne	.L1335
	cmp	fp, #0
	bne	.L1352
.L1363:
	subs	r5, r5, #1
	str	r5, [r4, #20]
.L1353:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1348:
	mov	r5, r1
	movs	r2, #0
.L1335:
	cmp	r1, r3
	bne	.L1330
	b	.L1349
.L1338:
	cmp	fp, #1
	ite	ne
	addne	r2, r1, #1
	moveq	r2, #-1
	mov	r0, r4
	str	r1, [sp, #4]
	bl	put_fat
	cbnz	r0, .L1351
	ldr	r1, [sp, #4]
	add	fp, fp, #-1
	mov	r0, r1
	adds	r1, r1, #1
.L1340:
	cmp	fp, #0
	bne	.L1338
	b	.L1332
.L1352:
	mov	r1, r5
	mov	fp, r8
	b	.L1340
.L1351:
	mov	r6, r0
	b	.L1353
.L1346:
	movs	r6, #2
	b	.L1353
.L1347:
	movs	r6, #1
	b	.L1353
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
	mov	r5, r1
	str	r0, [sp, #68]
	add	r0, sp, #68
	ldrh	r7, [sp, #136]
	mov	r6, r2
	mov	r4, r3
	bl	get_ldnumber
	cmp	r0, #0
	blt	.L1463
	ldr	r3, .L1532
	ldr	r3, [r3, r0, lsl #2]
	cbz	r3, .L1366
	movs	r2, #0
	strb	r2, [r3]
.L1366:
	uxtb	r3, r0
	mov	r0, r3
	str	r3, [sp, #4]
	bl	disk_initialize
	lsls	r2, r0, #31
	bmi	.L1464
	lsls	r3, r0, #29
	bmi	.L1465
	ldr	r0, [sp, #4]
	add	r2, sp, #76
	movs	r1, #3
	bl	disk_ioctl
	cbnz	r0, .L1367
	ldr	r2, [sp, #76]
	subs	r3, r2, #1
	cmp	r3, #32768
	bcs	.L1367
	tst	r2, r3
	beq	.L1368
.L1367:
	movs	r3, #1
	str	r3, [sp, #76]
.L1368:
	cbz	r6, .L1369
	ldr	r3, .L1532+4
	sub	r2, r6, #512
	cmp	r2, r3
	bls	.L1370
.L1371:
	movs	r0, #19
.L1526:
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1370:
	subs	r3, r6, #1
	tst	r3, r6
	bne	.L1371
.L1369:
	lsrs	r3, r7, #9
	str	r3, [sp, #24]
	ands	r3, r7, #65024
	str	r3, [sp, #12]
	bne	.L1372
.L1375:
	movs	r0, #14
	b	.L1526
.L1372:
	ldr	r0, [sp, #4]
	add	r2, sp, #80
	movs	r1, #1
	bl	disk_ioctl
	cbz	r0, .L1373
.L1394:
	movs	r0, #1
	b	.L1526
.L1373:
	ands	r3, r5, #8
	ldr	r1, [sp, #80]
	str	r3, [sp, #20]
	bne	.L1466
	cmp	r1, #62
	bls	.L1375
	movs	r3, #63
	str	r3, [sp, #8]
.L1374:
	ldr	r3, [sp, #8]
	subs	r3, r1, r3
	cmp	r3, #127
	str	r3, [sp, #80]
	bls	.L1375
	lsls	r0, r5, #29
	lsr	fp, r6, #9
	bpl	.L1376
	and	r2, r5, #7
	cmp	r2, #4
	beq	.L1377
	cmp	r3, #67108864
	bcs	.L1378
	cmp	r6, #66048
	bcs	.L1379
.L1380:
	ands	r0, r5, #2
	beq	.L1381
	and	r2, r5, #7
	cmp	r2, #2
	beq	.L1467
	and	r5, r5, #1
	rsb	r5, r5, #3
	uxtb	r5, r5
.L1382:
	ldr	r2, [sp, #76]
	cmp	r5, #3
	add	ip, r2, #-1
	rsb	lr, r2, #0
	beq	.L1428
.L1429:
	cmp	fp, #0
	bne	.L1480
	ldr	r7, .L1532+8
	lsrs	r6, r3, #12
	mov	r2, fp
	movs	r1, #1
.L1435:
	uxth	r5, r2
	ldrh	r5, [r7, r5, lsl #1]
	cbz	r5, .L1434
	cmp	r5, r6
	add	r2, r2, #1
	bls	.L1436
.L1434:
	movw	r2, #4085
	udiv	r5, r3, r1
	cmp	r5, r2
	ittet	ls
	addls	r5, r5, r5, lsl #1
	addls	r5, r5, #1
	addhi	r5, r5, #2
	lsrls	r5, r5, #1
	ite	hi
	lslhi	r5, r5, #1
	addls	r5, r5, #3
	addw	r5, r5, #511
	mov	r2, fp
	mov	fp, r1
	mov	r1, #32
	ite	hi
	movhi	r6, #2
	movls	r6, #1
	lsrs	r5, r5, #9
	str	r1, [sp, #16]
	mov	r8, #1
	b	.L1433
.L1466:
	str	r0, [sp, #8]
	b	.L1374
.L1376:
	cmp	r6, #66048
	bcc	.L1380
	b	.L1371
.L1381:
	lsls	r2, r5, #31
	bpl	.L1371
	movs	r5, #2
	b	.L1382
.L1379:
	cmp	r3, #4096
	bcc	.L1375
.L1383:
	ldr	r2, [sp, #8]
	ldr	r5, [sp, #76]
	adds	r2, r2, #32
	str	r2, [sp, #28]
	udiv	r2, r3, fp
	lsls	r2, r2, #2
	addw	r2, r2, #519
	lsrs	r0, r2, #9
	ldr	r6, [sp, #28]
	str	r0, [sp, #56]
	subs	r0, r5, #1
	add	r0, r0, r6
	add	r2, r0, r2, lsr #9
	rsbs	r5, r5, #0
	ands	r2, r2, r5
	cmp	r2, r3, lsr #1
	str	r2, [sp, #16]
	bcs	.L1375
	subs	r1, r1, r2
	udiv	r3, r1, fp
	sub	r2, r3, #16
	str	r3, [sp, #52]
	ldr	r3, .L1532+12
	cmp	r2, r3
	bhi	.L1375
	ldr	r3, [sp, #52]
	adds	r3, r3, #7
	lsrs	r2, r3, #3
	lsl	r8, fp, #9
	str	r2, [sp, #60]
	add	r2, r8, #-1
	add	r3, r2, r3, lsr #3
	udiv	r3, r3, r8
	str	r3, [sp, #32]
	str	r2, [sp, #44]
	str	r3, [sp, #84]
	ldr	r2, [sp, #32]
	ldr	r3, [sp, #16]
	movs	r7, #0
	mla	r3, fp, r2, r3
	str	r3, [sp, #40]
	mov	r6, r7
	mov	r9, r7
	str	r7, [sp, #48]
	str	r7, [sp, #36]
	mov	r10, r7
.L1396:
	cbz	r7, .L1384
	cmp	r7, #1
	beq	.L1385
	add	r2, r9, r6
	uxth	r5, r2
	mov	r3, r6
	movs	r7, #0
	b	.L1387
.L1378:
	cmp	r6, #512
	it	cc
	movcc	fp, #256
	b	.L1383
.L1377:
	cmp	r3, #4096
	bcc	.L1375
	cmp	r6, #512
	bcs	.L1383
	cmp	r3, #524288
	bcc	.L1468
	cmp	r3, #67108864
	ite	cc
	movcc	fp, #64
	movcs	fp, #256
	b	.L1383
.L1468:
	mov	fp, #8
	b	.L1383
.L1384:
	mov	r0, r9
	bl	ff_wtoupper
	add	r5, r9, #1
	cmp	r9, r0
	mov	r3, r0
	uxth	r5, r5
	bne	.L1387
	movs	r6, #1
.L1388:
	cmp	r5, #0
	bne	.L1389
.L1391:
	cmp	r6, #127
	bhi	.L1470
.L1385:
	subs	r6, r6, #1
	uxth	r6, r6
	add	r5, r9, #1
	subs	r7, r6, #0
	uxth	r5, r5
	it	ne
	movne	r7, #1
	mov	r3, r9
.L1387:
	add	r1, r4, r10
	uxtb	r2, r3
	ubfx	r3, r3, #8, #16
	strb	r2, [r4, r10]
	strb	r3, [r1, #1]
	ldr	r1, [sp, #48]
	add	r2, r2, r1, ror #1
	add	r3, r3, r2, ror #1
	str	r3, [sp, #48]
	ldr	r3, [sp, #36]
	add	r10, r10, #2
	adds	r3, r3, #2
	uxth	r10, r10
	str	r3, [sp, #36]
	cbz	r5, .L1392
	ldr	r3, [sp, #12]
	cmp	r3, r10
	bne	.L1393
.L1392:
	ldr	r1, .L1532+16
	ldr	r0, [sp, #4]
	ldr	r2, [r1]
	addw	r3, r10, #511
	adds	r2, r2, #1
	str	r2, [r1]
	asr	r10, r3, #9
	ldr	r2, [sp, #40]
	ubfx	r3, r3, #9, #16
	mov	r1, r4
	bl	disk_write
	cmp	r0, #0
	bne	.L1394
	cbz	r5, .L1395
	ldr	r3, [sp, #40]
	add	r3, r3, r10
	str	r3, [sp, #40]
	mov	r10, r0
.L1393:
	mov	r9, r5
	b	.L1396
.L1533:
	.align	2
.L1532:
	.word	FatFs
	.word	16776704
	.word	cst.0
	.word	2147483629
	.word	WriteCnt
.L1389:
	mov	r0, r5
	str	r3, [sp, #64]
	bl	ff_wtoupper
	cmp	r0, r5
	ldr	r3, [sp, #64]
	bne	.L1391
	adds	r6, r6, #1
	adds	r5, r5, #1
	uxth	r6, r6
	uxth	r5, r5
	b	.L1388
.L1470:
	mov	r5, r3
	movs	r7, #2
	movw	r3, #65535
	b	.L1387
.L1395:
	ldr	r2, [sp, #36]
	ldr	r3, [sp, #44]
	ldr	r9, .L1534
	add	r3, r3, r2
	movs	r2, #1
	str	r2, [sp, #92]
	ldr	r2, [sp, #60]
	udiv	r3, r3, r8
	addw	r5, r2, #511
	ldr	r2, [sp, #32]
	str	r3, [sp, #88]
	ldr	r8, [sp, #16]
	adds	r3, r2, r3
	lsrs	r5, r5, #9
	str	r3, [sp, #40]
	adds	r6, r3, #1
	mov	r10, #255
.L1403:
	ldrh	r3, [sp, #12]
	str	r3, [sp, #44]
	mov	r2, r3
	movs	r1, #0
	mov	r0, r4
	bl	mem_set
.L1397:
	cmp	r6, #7
	bls	.L1471
	ldr	r3, [sp, #12]
	cmp	r3, r1
	bne	.L1399
.L1471:
	movs	r3, #1
	adds	r0, r4, r1
	b	.L1400
.L1399:
	strb	r10, [r4, r1]
	subs	r6, r6, #8
	adds	r1, r1, #1
	b	.L1397
.L1402:
	ldrb	r2, [r0]	@ zero_extendqisi2
	orrs	r2, r2, r3
	lsls	r3, r3, #1
	strb	r2, [r0]
	uxtb	r3, r3
	subs	r6, r6, #1
.L1400:
	cbz	r6, .L1401
	ldr	r2, [sp, #12]
	cmp	r2, r1
	bhi	.L1402
.L1401:
	ldr	r7, [sp, #24]
	ldr	r3, [r9]
	ldr	r0, [sp, #4]
	cmp	r7, r5
	it	cs
	movcs	r7, r5
	adds	r3, r3, #1
	str	r3, [r9]
	mov	r2, r8
	uxth	r3, r7
	mov	r1, r4
	bl	disk_write
	cmp	r0, #0
	bne	.L1394
	subs	r5, r5, r7
	add	r8, r8, r7
	bne	.L1403
	ldr	r8, [sp, #56]
	ldr	r10, .L1534
	mov	r6, r5
	mov	r7, r5
.L1411:
	ldr	r2, [sp, #44]
	movs	r1, #0
	mov	r0, r4
	bl	mem_set
	cmp	r5, #0
	bne	.L1472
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
	movs	r5, #2
	movs	r2, #8
.L1404:
	mov	r9, r6
	b	.L1406
.L1408:
	cmp	r7, #1
	add	r5, r5, #1
	add	r0, r4, r2
	ite	ne
	movne	r1, r5
	moveq	r1, #-1
	bl	st_dword
	adds	r2, r2, #4
	uxth	r2, r2
	subs	r7, r7, #1
.L1406:
	cmp	r7, #0
	beq	.L1407
.L1410:
	ldr	r3, [sp, #12]
	cmp	r2, r3
	bcc	.L1408
.L1409:
	ldr	r3, [sp, #24]
	ldr	r2, [sp, #28]
	ldr	r0, [sp, #4]
	cmp	r3, r8
	it	cs
	movcs	r3, r8
	mov	r9, r3
	ldr	r3, [r10]
	adds	r3, r3, #1
	str	r3, [r10]
	mov	r1, r4
	uxth	r3, r9
	bl	disk_write
	cmp	r0, #0
	bne	.L1394
	ldr	r3, [sp, #28]
	subs	r8, r8, r9
	add	r3, r3, r9
	str	r3, [sp, #28]
	bne	.L1411
	ldr	r2, [sp, #44]
	ldr	r5, .L1534
	mov	r1, r8
	mov	r0, r4
	movs	r3, #131
	bl	mem_set
	strb	r3, [r4]
	movs	r3, #129
	strb	r3, [r4, #32]
	movs	r3, #2
	ldr	r1, [sp, #60]
	strb	r3, [r4, #52]
	add	r0, r4, #56
	strb	r8, [r4, #53]
	strb	r8, [r4, #54]
	strb	r8, [r4, #55]
	bl	st_dword
	movs	r3, #130
	ldr	r1, [sp, #48]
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
	mov	r9, fp
	mla	r7, fp, r2, r3
.L1412:
	ldr	r6, [sp, #24]
	ldr	r3, [r5]
	ldr	r0, [sp, #4]
	cmp	r6, r9
	it	cs
	movcs	r6, r9
	adds	r3, r3, #1
	str	r3, [r5]
	mov	r1, r4
	uxth	r3, r6
	mov	r2, r7
	bl	disk_write
	mov	r1, r0
	cmp	r0, #0
	bne	.L1394
	mov	r2, #512
	mov	r0, r4
	bl	mem_set
	subs	r9, r9, r6
	add	r7, r7, r6
	bne	.L1412
	ldr	r6, [sp, #8]
	movs	r3, #2
.L1530:
	mov	r2, #512
	movs	r1, #0
	mov	r0, r4
	str	r3, [sp, #44]
	bl	mem_set
	ldr	r1, .L1534+4
	movs	r2, #11
	mov	r0, r4
	bl	mem_cpy.part.0
	ldr	r1, [sp, #8]
	add	r0, r4, #64
	bl	st_dword
	ldr	r1, [sp, #80]
	add	r0, r4, #72
	bl	st_dword
	movs	r3, #32
	ldr	r1, [sp, #56]
	ldr	r0, [sp, #28]
	strb	r3, [r4, #80]
	strb	r9, [r4, #81]
	strb	r9, [r4, #82]
	strb	r9, [r4, #83]
	bl	st_dword
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #32]
	subs	r1, r3, r2
	bl	st_dword
	ldr	r1, [sp, #52]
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
	strb	r9, [r4, #104]
	uxth	r7, fp
	movs	r3, #0
.L1413:
	lsrs	r7, r7, #1
	bne	.L1414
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
	mov	r5, r7
.L1418:
	sub	r3, r7, #106
	uxth	r3, r3
	cmp	r3, #1
	bhi	.L1415
	adds	r7, r7, #1
	b	.L1418
.L1472:
	mov	r2, r1
	b	.L1404
.L1407:
	cmp	r6, #2
	bhi	.L1409
	add	r3, sp, #96
	add	r9, r3, r9, lsl #2
	adds	r6, r6, #1
	ldr	r7, [r9, #-12]
	uxth	r6, r6
	cmp	r7, #0
	beq	.L1409
	ldr	r3, [sp, #12]
	cmp	r2, r3
	bcs	.L1409
	mov	r9, r6
	b	.L1410
.L1477:
	movs	r3, #1
	b	.L1530
.L1414:
	adds	r3, r3, #1
	uxtb	r3, r3
	b	.L1413
.L1415:
	cmp	r7, #112
	beq	.L1476
	ldrb	r3, [r4, r7]	@ zero_extendqisi2
	adds	r7, r7, #1
	cmp	r7, #512
	add	r5, r3, r5, ror #1
	bne	.L1418
	ldr	r10, .L1534
	ldr	r0, [sp, #4]
	ldr	r3, [r10]
	adds	r3, r3, #1
	str	r3, [r10]
	mov	r1, r4
	movs	r3, #1
	mov	r2, r6
	bl	disk_write
	add	r8, r6, #1
	mov	r1, r0
	cmp	r0, #0
	bne	.L1394
	movs	r3, #85
	mov	r2, r7
	mov	r0, r4
	bl	mem_set
	strb	r3, [r4, #510]
	movs	r3, #170
	strb	r3, [r4, #511]
	subs	r3, r4, #1
	str	r3, [sp, #36]
	addw	r3, r4, #511
	adds	r6, r6, #9
	str	r3, [sp, #24]
.L1419:
	ldr	r3, [sp, #36]
	str	r4, [sp, #12]
.L1420:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	add	r5, r2, r5, ror #1
	ldr	r2, [sp, #24]
	cmp	r2, r3
	bne	.L1420
	ldr	r3, [r10]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	str	r3, [r10]
	mov	r1, r4
	movs	r3, #1
	mov	r2, r8
	bl	disk_write
	add	r7, r8, #1
	mov	r1, r0
	cmp	r0, #0
	bne	.L1394
	cmp	r7, r6
	beq	.L1421
	mov	r8, r7
	b	.L1419
.L1476:
	movs	r7, #113
	b	.L1418
.L1421:
	mov	r2, #512
	mov	r0, r4
	bl	mem_set
	ldr	r6, .L1534
	add	r8, r8, #3
.L1422:
	ldr	r3, [sp, #36]
.L1423:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	add	r5, r2, r5, ror #1
	ldr	r2, [sp, #24]
	cmp	r2, r3
	bne	.L1423
	ldr	r3, [r6]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	str	r3, [r6]
	mov	r2, r7
	movs	r3, #1
	mov	r1, r4
	add	r10, r7, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L1394
	cmp	r10, r8
	beq	.L1424
	mov	r7, r10
	b	.L1422
.L1424:
	add	r2, r4, #512
.L1425:
	ldr	r0, [sp, #12]
	mov	r1, r5
	bl	st_dword
	ldr	r3, [sp, #12]
	adds	r3, r3, #4
	cmp	r2, r3
	str	r3, [sp, #12]
	bne	.L1425
	ldr	r2, .L1534
	ldr	r0, [sp, #4]
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	mov	r1, r4
	movs	r3, #1
	mov	r2, r10
	adds	r6, r7, #2
	bl	disk_write
	cmp	r0, #0
	bne	.L1394
	ldr	r3, [sp, #44]
	cmp	r3, #1
	bne	.L1477
	movs	r5, #7
.L1427:
	ldr	r3, [sp, #20]
	cmp	r3, #0
	beq	.L1460
.L1461:
	movs	r2, #0
	ldr	r0, [sp, #4]
	mov	r1, r2
	bl	disk_ioctl
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	b	.L1526
.L1467:
	movs	r5, #3
	b	.L1382
.L1535:
	.align	2
.L1534:
	.word	WriteCnt
	.word	.LC0
.L1428:
	cmp	fp, #0
	bne	.L1478
.L1447:
	ldr	r6, .L1536
	lsrs	r5, r3, #17
	movs	r1, #0
	mov	fp, #1
.L1431:
	uxth	r2, r1
	ldrh	r2, [r6, r2, lsl #1]
	cbz	r2, .L1430
	cmp	r2, r5
	add	r1, r1, #1
	bls	.L1432
	movs	r2, #0
.L1430:
	udiv	r1, r3, fp
	ldr	r6, .L1536+4
	lsls	r5, r1, #2
	sub	r1, r1, #65280
	subs	r1, r1, #246
	addw	r5, r5, #519
	cmp	r1, r6
	lsr	r5, r5, #9
	bhi	.L1375
	movs	r1, #0
	str	r1, [sp, #16]
	mov	r8, #32
	movs	r6, #3
.L1433:
	ldr	r1, [sp, #8]
	add	r9, r1, r8
	ldr	r1, [sp, #16]
	adds	r7, r5, r1
	add	r7, r7, r9
	add	r1, r7, ip
	and	r1, r1, lr
	subs	r1, r1, r7
	cmp	r6, #3
	itte	eq
	addeq	r8, r8, r1
	addeq	r9, r9, r1
	addne	r5, r5, r1
	ldr	r1, [sp, #8]
	rsb	r1, r1, fp, lsl #4
	add	r1, r1, r7
	cmp	r3, r1
	bcc	.L1375
	ldr	r1, [sp, #16]
	subs	r7, r3, r1
	sub	r7, r7, r8
	cmp	r6, #3
	sub	r7, r7, r5
	udiv	r7, r7, fp
	bne	.L1441
	movw	r1, #65525
	cmp	r7, r1
	bhi	.L1442
	cmp	r2, #0
	bne	.L1375
	cmp	fp, #1
	bls	.L1375
	lsr	fp, fp, #1
.L1478:
	mov	r2, fp
	b	.L1430
.L1432:
	lsl	fp, fp, #1
	b	.L1431
.L1481:
	mov	fp, r1
	b	.L1429
.L1436:
	lsls	r1, r1, #1
	b	.L1435
.L1480:
	mov	r1, fp
	b	.L1434
.L1441:
	cmp	r6, #2
	bne	.L1444
	movw	r1, #65525
	cmp	r7, r1
	bls	.L1445
	cbnz	r2, .L1446
	lsl	r1, fp, #1
	cmp	r1, #64
	bls	.L1481
	cmp	r0, #0
	bne	.L1447
	cmp	r1, #128
	bhi	.L1375
	mov	fp, r1
	b	.L1434
.L1446:
	cmp	r0, #0
	beq	.L1375
	mov	fp, r2
	b	.L1430
.L1445:
	movw	r1, #4085
	cmp	r7, r1
	bhi	.L1442
	cmp	r2, #0
	bne	.L1375
	lsl	fp, fp, #1
	cmp	fp, #128
	bls	.L1429
	b	.L1375
.L1444:
	movw	r3, #4085
	cmp	r7, r3
	bhi	.L1375
	movs	r6, #1
.L1442:
	mov	r2, #512
	movs	r1, #0
	mov	r0, r4
	bl	mem_set
	ldr	r1, .L1536+8
	movs	r2, #11
	mov	r0, r4
	bl	mem_cpy.part.0
	movs	r3, #0
	movs	r2, #2
	ldr	r1, [sp, #80]
	strb	r3, [r4, #11]
	strb	r3, [r4, #17]
	subs	r3, r6, #3
	it	ne
	movne	r3, #1
	strb	r2, [r4, #12]
	movs	r2, #1
	strb	r8, [r4, #14]
	lsls	r3, r3, r2
	ubfx	r8, r8, #8, #8
	cmp	r1, #65536
	strb	fp, [r4, #13]
	strb	r8, [r4, #15]
	strb	r2, [r4, #16]
	strb	r3, [r4, #18]
	bcs	.L1448
	strb	r1, [r4, #19]
	ubfx	r1, r1, #8, #8
	strb	r1, [r4, #20]
.L1449:
	movs	r3, #248
	strb	r3, [r4, #21]
	movs	r3, #63
	strb	r3, [r4, #24]
	mov	r8, #0
	movs	r3, #255
	ldr	r1, [sp, #8]
	strb	r8, [r4, #25]
	strb	r3, [r4, #26]
	strb	r8, [r4, #27]
	add	r0, r4, #28
	bl	st_dword
	cmp	r6, #3
	bne	.L1450
	bl	get_fattime
	mov	r1, r0
	add	r0, r4, #67
	bl	st_dword
	mov	r1, r5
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
	ldr	r1, .L1536+12
	strb	r8, [r4, #45]
	movs	r3, #41
	strb	r8, [r4, #46]
	strb	r8, [r4, #47]
	strb	r8, [r4, #49]
	strb	r8, [r4, #51]
	strb	r3, [r4, #66]
	movs	r2, #19
	add	r0, r4, #71
.L1531:
	bl	mem_cpy.part.0
	ldr	r8, .L1536+20
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	mov	r3, #85
	strb	r3, [r4, #510]
	mvn	r3, #85
	strb	r3, [r4, #511]
	ldr	r3, [r8]
	adds	r3, r3, #1
	str	r3, [r8]
	mov	r1, r4
	movs	r3, #1
	bl	disk_write
	mov	r10, r0
	cmp	r0, #0
	bne	.L1394
	ldrh	r3, [sp, #12]
	str	r3, [sp, #12]
	cmp	r6, #3
	beq	.L1452
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	mem_set
	cmp	r6, #1
	ldr	r1, .L1536+16
	mov	r0, r4
	it	ne
	mvnne	r1, #7
	bl	st_dword
.L1455:
	ldr	r7, .L1536+20
.L1456:
	ldr	r3, [sp, #24]
	ldr	r0, [sp, #4]
	cmp	r3, r5
	it	cs
	movcs	r3, r5
	mov	r8, r3
	ldr	r3, [r7]
	adds	r3, r3, #1
	str	r3, [r7]
	mov	r1, r4
	uxth	r3, r8
	mov	r2, r9
	bl	disk_write
	mov	r1, r0
	cmp	r0, #0
	bne	.L1394
	mov	r2, #512
	mov	r0, r4
	bl	mem_set
	subs	r5, r5, r8
	add	r9, r9, r8
	bne	.L1456
	ldr	r3, [sp, #16]
	cmp	r6, #3
	it	ne
	movne	fp, r3
.L1458:
	ldr	r5, [sp, #24]
	ldr	r3, [r7]
	ldr	r0, [sp, #4]
	cmp	r5, fp
	it	cs
	movcs	r5, fp
	adds	r3, r3, #1
	str	r3, [r7]
	mov	r2, r9
	uxth	r3, r5
	mov	r1, r4
	bl	disk_write
	cmp	r0, #0
	bne	.L1394
	subs	fp, fp, r5
	add	r9, r9, r5
	bne	.L1458
	cmp	r6, #3
	bne	.L1529
	movs	r5, #12
	b	.L1427
.L1448:
	add	r0, r4, #32
	bl	st_dword
	b	.L1449
.L1450:
	bl	get_fattime
	mov	r1, r0
	add	r0, r4, #39
	bl	st_dword
	ubfx	r3, r5, #8, #8
	strb	r3, [r4, #23]
	movs	r3, #128
	strb	r3, [r4, #36]
	movs	r3, #41
	ldr	r1, .L1536+24
	strb	r5, [r4, #22]
	strb	r3, [r4, #38]
	movs	r2, #19
	add	r0, r4, #43
	b	.L1531
.L1537:
	.align	2
.L1536:
	.word	cst32.1
	.word	268369919
	.word	.LC3
	.word	.LC4
	.word	16777208
	.word	WriteCnt
	.word	.LC5
.L1452:
	ldr	r3, [r8]
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	str	r3, [r8]
	adds	r2, r2, #6
	movs	r3, #1
	mov	r1, r4
	bl	disk_write
	movs	r3, #82
	mov	r2, #512
	mov	r1, r10
	mov	r0, r4
	bl	mem_set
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
	subs	r1, r7, #1
	add	r0, r4, #488
	bl	st_dword
	movs	r3, #2
	strb	r3, [r4, #492]
	mov	r3, #85
	strb	r3, [r4, #510]
	mvn	r3, #85
	strb	r3, [r4, #511]
	ldr	r3, [r8]
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	strb	r10, [r4, #493]
	adds	r3, r3, #1
	str	r3, [r8]
	adds	r2, r2, #7
	movs	r3, #1
	mov	r1, r4
	strb	r10, [r4, #494]
	strb	r10, [r4, #495]
	bl	disk_write
	ldr	r3, [r8]
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	str	r3, [r8]
	movs	r3, #1
	add	r2, r2, r3
	mov	r1, r4
	bl	disk_write
	movs	r3, #248
	ldr	r2, [sp, #12]
	mov	r1, r10
	mov	r0, r4
	bl	mem_set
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
	b	.L1455
.L1529:
	ldr	r3, [sp, #80]
	cmp	r3, #65536
	bcs	.L1484
	cmp	r6, #2
	ite	ne
	movne	r5, #1
	moveq	r5, #4
	b	.L1427
.L1484:
	movs	r5, #6
	b	.L1427
.L1460:
	ldr	r1, [sp, #20]
	mov	r2, #512
	mov	r0, r4
	movs	r3, #85
	bl	mem_set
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
	adds	r2, r3, r5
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
	ldr	r2, .L1538
	strb	r6, [r4, #447]
	strb	r6, [r4, #448]
	bl	st_dword
	mov	r1, r5
	add	r0, r4, #458
	bl	st_dword
	ldr	r3, [r2]
	ldr	r0, [sp, #4]
	add	r3, r3, r6
	str	r3, [r2]
	mov	r1, r4
	ldr	r2, [sp, #20]
	mov	r3, r6
	bl	disk_write
	cmp	r0, #0
	beq	.L1461
	b	.L1394
.L1463:
	movs	r0, #11
	b	.L1526
.L1464:
	movs	r0, #3
	b	.L1526
.L1465:
	movs	r0, #10
	b	.L1526
.L1539:
	.align	2
.L1538:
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
