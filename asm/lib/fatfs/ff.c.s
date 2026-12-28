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
.L11:
	ldr	r0, [r4]
	cbz	r0, .L8
	cmp	r2, r0
	bcc	.L10
	subs	r2, r2, r0
	adds	r4, r4, #8
	b	.L11
.L10:
	ldr	r0, [r4, #4]
	add	r0, r0, r2
.L8:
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
.L16:
	lsls	r2, r0, #7
	orr	r2, r2, r0, lsr #1
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	uxtab	r2, r0, r2
	cmp	r3, r1
	uxtb	r0, r2
	bne	.L16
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
.L20:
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
	bhi	.L20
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
	cbz	r2, .L32
	mov	r3, r2
.L24:
	mov	r1, r3
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	cmp	r0, #31
	bls	.L28
	cmp	r0, #58
	bne	.L24
	ldrb	r3, [r2]	@ zero_extendqisi2
	subs	r3, r3, #48
	uxtb	r0, r3
	cmp	r0, #1
	bls	.L26
.L32:
	mov	r0, #-1
	b	.L22
.L26:
	adds	r2, r2, #1
	cmp	r1, r2
	bne	.L32
	adds	r1, r1, #1
	uxth	r0, r3
	str	r1, [r4]
.L22:
	pop	{r4, pc}
.L28:
	movs	r0, #0
	b	.L22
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
	cbnz	r0, .L34
.L36:
	movs	r0, #9
	movs	r3, #0
.L35:
	str	r3, [r5]
	pop	{r3, r4, r5, pc}
.L34:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L36
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L36
	ldrh	r1, [r0, #4]
	ldrh	r2, [r3, #6]
	cmp	r1, r2
	bne	.L36
	ldrb	r0, [r3, #1]	@ zero_extendqisi2
	bl	disk_status
	ands	r0, r0, #1
	bne	.L36
	ldr	r3, [r4]
	b	.L35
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
	cbnz	r3, .L44
.L46:
	movs	r0, #0
.L45:
	pop	{r4, r5, r6, r7, r8, pc}
.L44:
	ldr	r7, .L50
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
	cbnz	r0, .L49
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #32]
	strb	r0, [r4, #3]
	subs	r3, r6, r3
	cmp	r3, r2
	bcs	.L46
	ldrb	r5, [r4, #2]	@ zero_extendqisi2
.L47:
	cmp	r5, #1
	bls	.L46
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
	b	.L47
.L49:
	movs	r0, #1
	b	.L45
.L51:
	.align	2
.L50:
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
.L53:
	ldrh	r0, [r5], #2
	cbnz	r0, .L54
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L54:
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
	b	.L53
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
	beq	.L60
	bl	sync_window
	cbnz	r0, .L58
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
.L58:
	pop	{r3, r4, r5, pc}
.L60:
	movs	r0, #0
	b	.L58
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
.L69:
	ldr	r1, [r6, #48]
	mov	r0, r6
	add	r1, r1, r4, lsr #12
	bl	move_window
	cbnz	r0, .L70
	ldr	r2, [r6, #28]
	and	r3, r4, #7
	lsl	r3, r10, r3
	ubfx	r1, r4, #3, #9
	uxtb	r3, r3
	subs	r2, r2, #2
.L65:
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
	cbnz	r0, .L72
	add	r8, r8, #1
	cmp	r8, r9
	bne	.L67
	adds	r0, r7, #2
.L62:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L72:
	mov	r7, r4
	mov	r8, #0
.L67:
	cmp	r5, r4
	beq	.L73
	cmp	r3, #0
	bne	.L65
	adds	r1, r1, #1
	uxth	r1, r1
	cmp	r1, #512
	bcs	.L69
	movs	r3, #1
	b	.L65
.L70:
	mov	r0, #-1
	b	.L62
.L73:
	movs	r0, #0
	b	.L62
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
.L79:
	mov	r1, r6
	mov	r0, r5
	adds	r6, r6, #1
	bl	move_window
	cbz	r0, .L77
	movs	r0, #1
.L76:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L82:
	mov	r9, r3
.L77:
	add	r2, r5, r9
	ldrb	r3, [r2, #56]	@ zero_extendqisi2
	tst	r3, r4
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	cmp	r1, r8
	beq	.L81
	eors	r3, r3, r4
	subs	r7, r7, #1
	strb	r3, [r2, #56]
	strb	r10, [r5, #3]
	beq	.L76
	lsls	r4, r4, #1
	ands	r4, r4, #255
	bne	.L77
	add	r3, r9, #1
	uxth	r3, r3
	cmp	r3, #512
	mov	r4, #1
	mov	r9, #0
	bne	.L82
	b	.L79
.L81:
	movs	r0, #2
	b	.L76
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
	bls	.L104
	ldr	r6, [r0]
	ldr	r3, [r6, #28]
	cmp	r3, r1
	bls	.L104
	ldrb	r3, [r6]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #3
	bhi	.L104
	tbb	[pc, r3]
.L90:
	.byte	(.L93-.L90)/2
	.byte	(.L92-.L90)/2
	.byte	(.L91-.L90)/2
	.byte	(.L89-.L90)/2
	.p2align 1
.L93:
	ubfx	r1, r1, #1, #15
	uxtah	r1, r1, r4
	ldr	r3, [r6, #40]
	uxth	r5, r1
	ubfx	r1, r1, #9, #7
	add	r1, r1, r3
	mov	r0, r6
	bl	move_window
	cbz	r0, .L94
.L95:
	mov	r0, #-1
.L87:
	pop	{r3, r4, r5, r6, r7, pc}
.L94:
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
	bne	.L95
	ubfx	r7, r7, #0, #9
	add	r7, r7, r6
	ldrb	r3, [r7, #56]	@ zero_extendqisi2
	orr	r0, r5, r3, lsl #8
	sxth	r0, r0
	lsls	r3, r4, #31
	ite	mi
	ubfxmi	r0, r0, #4, #12
	ubfxpl	r0, r0, #0, #12
	b	.L87
.L92:
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #8
	bl	move_window
	cmp	r0, #0
	bne	.L95
	lsls	r4, r4, #1
	and	r4, r4, #510
	add	r4, r4, r6
	ldrh	r0, [r4, #56]	@ unaligned
	b	.L87
.L91:
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L95
	lsls	r4, r4, #2
	add	r0, r6, #56
	and	r4, r4, #508
	add	r0, r0, r4
	bl	ld_dword
	bic	r0, r0, #-268435456
	b	.L87
.L89:
	ldrd	r3, r1, [r0, #16]
	orrs	r2, r3, r1
	beq	.L104
	ldrb	r5, [r0, #7]	@ zero_extendqisi2
	ldr	r2, [r0, #8]
	ldrh	r7, [r6, #10]
	cmp	r5, #2
	sub	r2, r4, r2
	bne	.L97
	subs	r3, r3, #1
	adc	r1, r1, #-1
	lsrs	r3, r3, #9
	orr	r3, r3, r1, lsl #23
	udiv	r3, r3, r7
	cmp	r2, r3
	bhi	.L104
	beq	.L106
.L99:
	adds	r0, r4, #1
	b	.L87
.L97:
	cmp	r5, #3
	bne	.L98
	ldr	r3, [r0, #24]
	cmp	r3, r2
	bhi	.L99
.L98:
	ldr	r3, [r0, #28]
	cbnz	r3, .L106
	ldr	r1, [r6, #40]
	mov	r0, r6
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L95
	lsls	r0, r4, #2
	adds	r6, r6, #56
	and	r0, r0, #508
	add	r0, r0, r6
	bl	ld_dword
	bic	r0, r0, #-2147483648
	b	.L87
.L104:
	movs	r0, #1
	b	.L87
.L106:
	mvn	r0, #-2147483648
	b	.L87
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
	bhi	.L109
.L111:
	movs	r0, #2
.L110:
	pop	{r3, r4, r5, r6, r7, pc}
.L109:
	lsls	r2, r1, #27
	bne	.L111
	ldr	r2, [r0, #8]
	str	r1, [r0, #48]
	cbnz	r2, .L120
	cmp	r3, #2
	bhi	.L113
.L115:
	ldrh	r3, [r5, #8]
	cmp	r3, r4, lsr #5
	bls	.L111
	ldr	r0, [r5, #44]
.L116:
	strd	r2, r0, [r6, #52]
	cmp	r0, #0
	beq	.L111
	add	r0, r0, r4, lsr #9
	adds	r5, r5, #56
	ubfx	r4, r4, #0, #9
	add	r5, r5, r4
	str	r0, [r6, #56]
	str	r5, [r6, #60]
	movs	r0, #0
	b	.L110
.L113:
	ldr	r3, [r5, #44]
	strb	r2, [r0, #7]
	cmp	r3, #0
	beq	.L115
.L112:
	ldrh	r7, [r5, #10]
	mov	r2, r3
	lsls	r7, r7, #9
.L117:
	cmp	r4, r7
	mov	r1, r2
	bcs	.L118
	mov	r0, r5
	bl	clust2sect
	b	.L116
.L120:
	mov	r3, r2
	b	.L112
.L118:
	mov	r0, r6
	bl	get_fat
	adds	r3, r0, #1
	mov	r2, r0
	beq	.L121
	cmp	r0, #1
	bls	.L111
	ldr	r3, [r5, #28]
	cmp	r3, r0
	bls	.L111
	subs	r4, r4, r7
	b	.L117
.L121:
	movs	r0, #1
	b	.L110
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
	mov	r3, r0
	cbnz	r0, .L133
	ldrh	r1, [r4, #566]	@ unaligned
	movw	r2, #43605
	cmp	r1, r2
	bne	.L134
	ldrb	r2, [r4, #56]	@ zero_extendqisi2
	cmp	r2, #233
	beq	.L131
	ldr	r2, [r4, #56]
	ldr	r1, .L139
	and	r2, r2, #16711935
	cmp	r2, r1
	bne	.L132
.L131:
	add	r0, r4, #110
	bl	ld_dword
	ldr	r2, .L139+4
	bic	r0, r0, #-16777216
	cmp	r0, r2
	beq	.L130
	add	r0, r4, #138
	bl	ld_dword
	add	r2, r2, #855638016
	cmp	r0, r2
	beq	.L130
.L132:
	ldr	r1, .L139+8
	movs	r2, #11
	add	r0, r4, #56
	bl	memcmp
	cmp	r0, #0
	ite	eq
	moveq	r3, #1
	movne	r3, #2
.L130:
	mov	r0, r3
	pop	{r4, pc}
.L133:
	movs	r3, #4
	b	.L130
.L134:
	movs	r3, #3
	b	.L130
.L140:
	.align	2
.L139:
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
	blt	.L176
	ldr	r3, .L218
	ldr	r4, [r3, r5, lsl #2]
	cmp	r4, #0
	beq	.L177
	str	r4, [r7]
	ldrb	r3, [r4]	@ zero_extendqisi2
	and	r6, r6, #254
	cbz	r3, .L143
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	bl	disk_status
	lsls	r7, r0, #31
	bmi	.L143
	cbz	r6, .L144
	lsls	r6, r0, #29
	bmi	.L145
.L144:
	movs	r0, #0
.L213:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L145:
	movs	r0, #10
	b	.L213
.L143:
	uxtb	r0, r5
	movs	r3, #0
	strb	r3, [r4]
	strb	r0, [r4, #1]
	bl	disk_initialize
	lsls	r5, r0, #31
	bmi	.L178
	cbz	r6, .L146
	lsls	r1, r0, #29
	bmi	.L145
.L146:
	movs	r1, #0
	mov	r0, r4
	bl	check_fs
	cmp	r0, #2
	bne	.L147
	mov	r7, sp
	add	r3, r4, #510
	addw	r1, r4, #574
	mov	r2, r7
.L149:
	ldrb	r0, [r3, #-4]	@ zero_extendqisi2
	cbz	r0, .L148
	mov	r0, r3
	bl	ld_dword
.L148:
	adds	r3, r3, #16
	cmp	r3, r1
	str	r0, [r2], #4
	bne	.L149
	movs	r6, #0
.L152:
	ldr	r5, [r7], #4
	cmp	r5, #0
	beq	.L180
	mov	r1, r5
	mov	r0, r4
	bl	check_fs
	cmp	r0, #1
	bhi	.L150
.L151:
	ldr	r2, .L218+4
	ldr	r3, [r2]
	cmp	r0, #1
	add	r3, r3, #1
	str	r3, [r2]
	bne	.L155
	add	r1, r4, #66
	movs	r3, #11
.L156:
	ldrb	r2, [r1, #1]!	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L159
	adds	r3, r3, #1
	cmp	r3, #64
	bne	.L156
	ldrh	r3, [r4, #160]	@ unaligned
	cmp	r3, #256
	bne	.L159
	ldrb	r3, [r4, #164]	@ zero_extendqisi2
	cmp	r3, #9
	bne	.L159
	add	r0, r4, #128
	bl	ld_qword
	mov	r3, #-1
	adds	r6, r5, r0
	adc	r1, r1, #0
	cmp	r3, r6
	sbcs	r3, r2, r1
	bcc	.L159
	add	r0, r4, #140
	bl	ld_dword
	str	r0, [r4, #32]
	ldrb	r0, [r4, #166]	@ zero_extendqisi2
	strb	r0, [r4, #2]
	cmp	r0, #1
	bne	.L159
	ldrb	r3, [r4, #165]	@ zero_extendqisi2
	lsl	r3, r0, r3
	uxth	r0, r3
	strh	r0, [r4, #10]	@ movhi
	cmp	r0, #0
	beq	.L159
	add	r0, r4, #148
	bl	ld_dword
	mov	r8, r0
	ldr	r0, .L218+8
	cmp	r8, r0
	bhi	.L159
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
	bcc	.L159
	add	r0, r4, #152
	bl	ld_dword
	mov	r1, r0
	str	r0, [r4, #44]
	mov	r0, r4
	bl	clust2sect
	mov	r1, r0
	mov	r0, r4
	bl	move_window
	cbnz	r0, .L160
	add	r3, r4, #76
	movs	r2, #0
.L163:
	ldrb	r1, [r3, #-20]	@ zero_extendqisi2
	cmp	r1, #129
	bne	.L161
	mov	r0, r3
	bl	ld_dword
	cmp	r0, #2
	beq	.L162
.L161:
	adds	r2, r2, #32
	cmp	r2, #512
	add	r3, r3, #32
	bne	.L163
	b	.L159
.L180:
	movs	r0, #3
.L150:
	adds	r6, r6, #1
	uxth	r6, r6
	cmp	r6, #4
	bne	.L152
	cmp	r0, #4
	bne	.L159
	b	.L160
.L147:
	cmp	r0, #4
	bne	.L154
.L160:
	movs	r0, #1
	b	.L213
.L154:
	cmp	r0, #1
	bls	.L181
.L159:
	movs	r0, #13
	b	.L213
.L181:
	movs	r5, #0
	b	.L151
.L162:
	mov	r3, #-1
	strd	r3, r3, [r4, #20]
	movs	r6, #4
.L164:
	ldr	r2, .L218+12
	strb	r6, [r4]
	ldrh	r3, [r2]
	adds	r3, r3, #1
	uxth	r3, r3
	strh	r3, [r2]	@ movhi
	strh	r3, [r4, #6]	@ movhi
	b	.L144
.L219:
	.align	2
.L218:
	.word	FatFs
	.word	DirRev
	.word	2147483645
	.word	Fsid
.L155:
	ldrh	r3, [r4, #67]	@ unaligned
	cmp	r3, #512
	bne	.L159
	ldrh	r1, [r4, #78]	@ unaligned
	cbnz	r1, .L165
	add	r0, r4, #92
	bl	ld_dword
	mov	r1, r0
.L165:
	ldrb	r3, [r4, #72]	@ zero_extendqisi2
	str	r1, [r4, #32]
	subs	r2, r3, #1
	cmp	r2, #1
	strb	r3, [r4, #2]
	bhi	.L159
	ldrb	r8, [r4, #69]	@ zero_extendqisi2
	strh	r8, [r4, #10]	@ movhi
	cmp	r8, #0
	beq	.L159
	add	r2, r8, #-1
	tst	r2, r8
	bne	.L159
	ldrh	r7, [r4, #73]	@ unaligned
	strh	r7, [r4, #8]	@ movhi
	lsls	r2, r7, #28
	bne	.L159
	ldrh	r0, [r4, #75]	@ unaligned
	cbnz	r0, .L166
	add	r0, r4, #88
	bl	ld_dword
.L166:
	ldrh	r2, [r4, #70]	@ unaligned
	cmp	r2, #0
	beq	.L159
	mul	ip, r1, r3
	add	r6, r2, r7, lsr #4
	add	r6, r6, ip
	cmp	r0, r6
	bcc	.L159
	subs	r3, r0, r6
	cmp	r3, r8
	udiv	r0, r3, r8
	bcc	.L159
	movw	lr, #65525
	cmp	r0, lr
	add	r3, r0, #2
	add	r2, r2, r5
	add	r6, r6, r5
	bls	.L167
	strd	r5, r2, [r4, #36]
	ldrh	r2, [r4, #98]	@ unaligned
	str	r3, [r4, #28]
	orrs	r2, r2, r7
	str	r6, [r4, #48]
	bne	.L159
	add	r0, r4, #100
	bl	ld_dword
	lsls	r3, r3, #2
	movs	r6, #3
.L172:
	addw	r3, r3, #511
	cmp	r1, r3, lsr #9
	str	r0, [r4, #44]
	bcc	.L159
	mov	r3, #-1
	strd	r3, r3, [r4, #20]
	cmp	r6, #3
	mov	r3, #128
	strb	r3, [r4, #4]
	bne	.L164
	ldrh	r3, [r4, #104]	@ unaligned
	cmp	r3, #1
	bne	.L164
	adds	r1, r5, #1
	mov	r0, r4
	bl	move_window
	cmp	r0, #0
	bne	.L164
	ldrh	r2, [r4, #566]	@ unaligned
	strb	r0, [r4, #4]
	movw	r3, #43605
	cmp	r2, r3
	bne	.L164
	add	r0, r4, #56
	bl	ld_dword
	ldr	r3, .L220
	cmp	r0, r3
	bne	.L164
	add	r0, r4, #540
	bl	ld_dword
	add	r3, r3, #534773760
	add	r3, r3, #8192
	adds	r3, r3, #32
	cmp	r0, r3
	bne	.L164
	add	r0, r4, #544
	bl	ld_dword
	str	r0, [r4, #24]
	add	r0, r4, #548
	bl	ld_dword
	str	r0, [r4, #20]
	b	.L164
.L167:
	movw	lr, #4085
	cmp	r0, lr
	strd	r5, r2, [r4, #36]
	str	r3, [r4, #28]
	str	r6, [r4, #48]
	bls	.L169
	cmp	r7, #0
	beq	.L159
	add	r0, ip, r2
	lsls	r3, r3, #1
	movs	r6, #2
	b	.L172
.L169:
	cmp	r7, #0
	beq	.L159
	add	r0, ip, r2
	add	r2, r3, r3, lsl #1
	and	r3, r3, #1
	add	r3, r3, r2, lsr #1
	movs	r6, #1
	b	.L172
.L176:
	movs	r0, #11
	b	.L213
.L177:
	movs	r0, #12
	b	.L213
.L178:
	movs	r0, #3
	b	.L213
.L221:
	.align	2
.L220:
	.word	1096897106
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
	mov	r6, r0
	mov	r4, r1
	mov	r5, r2
	bls	.L236
	ldr	r3, [r0, #28]
	cmp	r3, r1
	bls	.L236
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L224
	bhi	.L225
	cmp	r3, #1
	beq	.L226
.L236:
	movs	r0, #2
	b	.L223
.L225:
	subs	r3, r3, #3
	cmp	r3, #1
	bhi	.L236
	ldr	r1, [r0, #40]
	add	r1, r1, r4, lsr #7
	bl	move_window
	cmp	r0, #0
	bne	.L223
	ldrb	r2, [r6]	@ zero_extendqisi2
	lsls	r4, r4, #2
	add	r3, r6, #56
	and	r4, r4, #508
	cmp	r2, #4
	add	r3, r3, r4
	beq	.L233
	mov	r0, r3
	bl	ld_dword
	bic	r5, r5, #-268435456
	and	r0, r0, #-268435456
	orrs	r5, r5, r0
.L233:
	mov	r1, r5
	mov	r0, r3
	bl	st_dword
	b	.L232
.L226:
	ubfx	r1, r1, #1, #15
	uxtah	r1, r1, r4
	ldr	r3, [r0, #40]
	uxth	r9, r1
	ubfx	r1, r1, #9, #7
	add	r1, r1, r3
	bl	move_window
	cbnz	r0, .L223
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
	cbnz	r0, .L223
	ubfx	r7, r7, #0, #9
	cbz	r4, .L230
	ubfx	r5, r5, #4, #8
.L231:
	strb	r5, [r8, r7]
.L232:
	movs	r3, #1
	strb	r3, [r6, #3]
	movs	r0, #0
.L223:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L230:
	ldrb	r3, [r8, r7]	@ zero_extendqisi2
	ubfx	r5, r5, #8, #4
	bic	r3, r3, #15
	orrs	r5, r5, r3
	b	.L231
.L224:
	ldr	r1, [r0, #40]
	add	r1, r1, r4, lsr #8
	bl	move_window
	cmp	r0, #0
	bne	.L223
	lsls	r4, r4, #1
	add	r3, r6, #56
	and	r4, r4, #510
	adds	r2, r3, r4
	strb	r5, [r3, r4]
	ubfx	r5, r5, #8, #8
	strb	r5, [r2, #1]
	b	.L232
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
.L242:
	ldr	r3, [r4, #28]
	cbnz	r3, .L245
	mov	r0, r3
.L244:
	pop	{r3, r4, r5, r6, r7, pc}
.L245:
	cmp	r3, #1
	sub	r5, r6, r3
	ite	ne
	addne	r2, r5, #2
	moveq	r2, r7
	ldr	r0, [r4]
	adds	r1, r5, #1
	bl	put_fat
	cmp	r0, #0
	bne	.L244
	ldr	r3, [r4, #28]
	subs	r3, r3, #1
	str	r3, [r4, #28]
	b	.L242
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
	beq	.L248
.L252:
	movs	r0, #0
.L249:
	pop	{r4, r5, r6, pc}
.L248:
	ldr	r1, [r0, #8]
	ldr	r3, [r0, #24]
	adds	r5, r1, r3
.L250:
	cmp	r1, r5
	bne	.L251
	movs	r3, #0
	strb	r3, [r4, #7]
	b	.L252
.L251:
	adds	r6, r1, #1
	ldr	r0, [r4]
	mov	r2, r6
	bl	put_fat
	cmp	r0, #0
	bne	.L249
	mov	r1, r6
	b	.L250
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
	cbnz	r1, .L254
	ldr	r7, [r5, #20]
	cbz	r7, .L276
	ldr	r3, [r5, #28]
	cmp	r3, r7
	it	ls
	movls	r7, #1
.L255:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L277
	movs	r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	find_bitmap
	subs	r3, r0, #1
	adds	r3, r3, #3
	mov	r4, r0
	bhi	.L253
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r5
	bl	change_bitmap
	cmp	r0, #2
	beq	.L260
	cmp	r0, #1
	beq	.L258
	cmp	r8, #0
	bne	.L261
	movs	r3, #2
	strb	r3, [r6, #7]
.L262:
	cbnz	r0, .L260
	b	.L268
.L254:
	bl	get_fat
	cmp	r0, #1
	mov	r4, r0
	bhi	.L256
.L260:
	movs	r4, #1
.L253:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L256:
	adds	r3, r0, #1
	beq	.L258
	ldr	r3, [r5, #28]
	cmp	r3, r0
	bhi	.L253
	mov	r7, r8
	b	.L255
.L276:
	movs	r7, #1
	b	.L255
.L261:
	ldrb	r3, [r6, #7]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L263
	adds	r3, r7, #1
	cmp	r3, r4
	beq	.L262
	ldr	r3, [r6, #8]
	subs	r3, r7, r3
	str	r3, [r6, #24]
	movs	r3, #3
	strb	r3, [r6, #7]
.L263:
	add	r2, r8, #1
	cmp	r2, r4
	ldr	r3, [r6, #28]
	bne	.L304
	cbz	r3, .L278
	adds	r3, r3, #1
.L264:
	str	r3, [r6, #28]
	b	.L262
.L278:
	movs	r3, #2
	b	.L264
.L304:
	cbnz	r3, .L266
	movs	r3, #1
	str	r3, [r6, #28]
.L266:
	mov	r2, r4
	mov	r1, r8
	mov	r0, r6
	bl	fill_last_frag
	cmp	r0, #0
	bne	.L267
	movs	r3, #1
	str	r3, [r6, #28]
.L268:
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
	b	.L253
.L277:
	mov	r4, r7
.L259:
	ldr	r3, [r5, #28]
	adds	r4, r4, #1
	cmp	r3, r4
	bhi	.L269
	cmp	r7, #1
	bne	.L279
.L271:
	movs	r4, #0
	b	.L253
.L279:
	movs	r4, #2
.L269:
	mov	r1, r4
	mov	r0, r6
	bl	get_fat
	cbz	r0, .L270
	cmp	r0, #1
	beq	.L260
	adds	r0, r0, #1
	beq	.L258
	cmp	r4, r7
	bne	.L259
	b	.L271
.L270:
	mov	r2, #-1
	mov	r1, r4
	mov	r0, r5
	bl	put_fat
	cbnz	r0, .L267
	cmp	r8, #0
	beq	.L268
	mov	r2, r4
	mov	r1, r8
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L268
.L267:
	cmp	r0, #1
	bne	.L260
.L258:
	mov	r4, #-1
	b	.L253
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
	cbz	r3, .L307
	ldr	r4, [r0]
	ldrb	r2, [r4]	@ zero_extendqisi2
	cmp	r2, #4
	ite	ne
	movne	r2, #2097152
	moveq	r2, #268435456
	cmp	r2, r9
	bls	.L307
	ubfx	r8, r9, #0, #9
	cmp	r8, #0
	bne	.L310
	ldr	r1, [r0, #52]
	adds	r3, r3, #1
	str	r3, [r0, #56]
	cbnz	r1, .L311
	ldrh	r3, [r4, #8]
	cmp	r3, r9, lsr #5
	bhi	.L310
.L317:
	movs	r3, #0
	str	r3, [r5, #56]
.L307:
	movs	r0, #4
.L313:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L311:
	ldrh	r7, [r4, #10]
	subs	r7, r7, #1
	ands	r7, r7, r9, lsr #9
	bne	.L310
	bl	get_fat
	cmp	r0, #1
	mov	r6, r0
	bhi	.L314
.L318:
	movs	r0, #2
	b	.L313
.L314:
	adds	r2, r0, #1
	bne	.L315
.L319:
	movs	r0, #1
	b	.L313
.L315:
	ldr	r3, [r4, #28]
	cmp	r3, r0
	bhi	.L316
	cmp	r10, #0
	beq	.L317
	ldr	r1, [r5, #52]
	mov	r0, r5
	bl	create_chain
	mov	r6, r0
	cmp	r0, #0
	beq	.L323
	cmp	r0, #1
	beq	.L318
	adds	r3, r0, #1
	beq	.L319
	ldrb	r3, [r5, #7]	@ zero_extendqisi2
	orr	r3, r3, #4
	strb	r3, [r5, #7]
	mov	r0, r4
	bl	sync_window
	mov	r1, r0
	cmp	r0, #0
	bne	.L319
	mov	r2, #512
	add	r0, r4, #56
	bl	memset
	mov	r1, r6
	mov	r0, r4
	bl	clust2sect
	mov	r10, #1
.L320:
	ldrh	r2, [r4, #10]
	str	r0, [r4, #52]
	uxth	r3, r7
	cmp	r2, r3
	bhi	.L321
	subs	r0, r0, r3
	str	r0, [r4, #52]
.L316:
	str	r6, [r5, #52]
	mov	r1, r6
	mov	r0, r4
	bl	clust2sect
	str	r0, [r5, #56]
.L310:
	adds	r4, r4, #56
	add	r4, r4, r8
	str	r9, [r5, #48]
	str	r4, [r5, #60]
	movs	r0, #0
	b	.L313
.L321:
	strb	r10, [r4, #3]
	mov	r0, r4
	bl	sync_window
	adds	r7, r7, #1
	cmp	r0, #0
	bne	.L319
	ldr	r0, [r4, #52]
	adds	r0, r0, #1
	b	.L320
.L323:
	movs	r0, #7
	b	.L313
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
	cbnz	r0, .L337
	mov	r4, r0
.L342:
	ldr	r1, [r5, #56]
	mov	r0, r7
	bl	move_window
	cbnz	r0, .L337
	ldrb	r2, [r7]	@ zero_extendqisi2
	ldr	r3, [r5, #60]
	cmp	r2, #4
	ldrb	r3, [r3]	@ zero_extendqisi2
	bne	.L338
	lsls	r3, r3, #24
	bpl	.L339
.L343:
	mov	r4, r0
.L340:
	movs	r1, #1
	mov	r0, r5
	bl	dir_next
	cmp	r0, #0
	beq	.L342
.L337:
	cmp	r0, #4
	it	eq
	moveq	r0, #7
	b	.L341
.L338:
	cmp	r3, #229
	beq	.L339
	cmp	r3, #0
	bne	.L343
.L339:
	adds	r4, r4, #1
	uxth	r4, r4
	cmp	r4, r6
	bne	.L340
.L341:
	ldr	r2, .L349
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, r6, r7, pc}
.L350:
	.align	2
.L349:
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
	bne	.L352
.L354:
	movs	r7, #1
.L353:
	ldr	r1, [r4, #56]
	mov	r0, r5
	bl	move_window
	cbnz	r0, .L356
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
	bcs	.L355
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L353
.L356:
	cmp	r0, #4
	it	eq
	moveq	r0, #2
	b	.L355
.L352:
	bl	dir_sdi
	cmp	r0, #0
	beq	.L354
.L355:
	ldr	r2, .L364
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, r6, r7, pc}
.L365:
	.align	2
.L364:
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
	cbnz	r0, .L367
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #133
	beq	.L368
.L369:
	movs	r4, #2
.L367:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L368:
	movs	r2, #32
	mov	r0, r7
	bl	memcpy
	ldrb	r8, [r7, #1]	@ zero_extendqisi2
	add	r8, r8, #1
	lsl	r8, r8, #5
	sub	r3, r8, #96
	uxth	r3, r3
	cmp	r3, #512
	bhi	.L369
	mov	r1, r4
	mov	r0, r6
	bl	dir_next
	mov	r4, r0
	cmp	r0, #0
	bne	.L367
	ldr	r1, [r6, #56]
	ldr	r0, [r6]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L367
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #192
	bne	.L369
	movs	r2, #32
	adds	r0, r7, r2
	bl	memcpy
	ldrb	r3, [r7, #35]	@ zero_extendqisi2
	movs	r2, #15
	adds	r3, r3, #44
	udiv	r3, r3, r2
	cmp	r8, r3, lsl #5
	bcc	.L369
	add	r9, r7, #64
	movs	r5, #64
.L370:
	movs	r1, #0
	mov	r0, r6
	bl	dir_next
	mov	r4, r0
	cmp	r0, #0
	bne	.L367
	ldr	r1, [r6, #56]
	ldr	r0, [r6]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L367
	ldr	r1, [r6, #60]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #193
	bne	.L369
	adds	r5, r5, #32
	mov	r0, r9
	movs	r2, #32
	uxth	r5, r5
	bl	memcpy
	cmp	r8, r5
	add	r9, r9, #32
	bhi	.L370
	mov	r0, r7
	bl	xdir_sum
	ldrh	r4, [r7, #2]	@ unaligned
	subs	r4, r4, r0
	it	ne
	movne	r4, #1
	lsls	r4, r4, #1
	b	.L367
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
.L373:
	ldr	r1, [r4, #56]
	cbnz	r1, .L393
	cbz	r0, .L392
.L411:
	movs	r0, #4
	b	.L379
.L393:
	mov	r0, r6
	bl	move_window
	cmp	r0, #0
	bne	.L379
	ldr	r0, [r4, #60]
	ldrb	r1, [r0]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L411
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L375
	cbz	r7, .L376
	cmp	r1, #131
	bne	.L378
.L392:
	movs	r0, #0
.L410:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L376:
	cmp	r1, #133
	bne	.L378
	ldr	r3, [r4, #48]
	str	r3, [r4, #88]
	mov	r0, r4
	bl	load_xdir
	cmp	r0, #0
	bne	.L379
	ldr	r3, [r6, #16]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	and	r3, r3, #63
	strb	r3, [r4, #6]
	b	.L392
.L375:
	ldrb	r3, [r0, #11]	@ zero_extendqisi2
	cmp	r1, #229
	and	r3, r3, #63
	strb	r3, [r4, #6]
	beq	.L399
	cmp	r1, #46
	beq	.L399
	bic	r2, r3, #32
	sub	ip, r2, #8
	rsbs	r2, ip, #0
	adc	r2, r2, ip
	cmp	r2, r7
	bne	.L399
	cmp	r3, #15
	bne	.L381
	lsls	r3, r1, #25
	bpl	.L382
	ldr	r3, [r4, #48]
	ldrb	r5, [r0, #13]	@ zero_extendqisi2
	str	r3, [r4, #88]
	and	r1, r1, #191
.L383:
	ldrb	r3, [r0, #13]	@ zero_extendqisi2
	cmp	r3, r5
	bne	.L399
	ldrh	ip, [r0, #26]	@ unaligned
	cmp	ip, #0
	bne	.L399
	ldrb	r2, [r0]	@ zero_extendqisi2
	ldr	lr, [r6, #12]
	ldr	r9, .L412
	bic	r2, r2, #64
	subs	r2, r2, #1
	add	r3, r2, r2, lsl #1
	add	r2, r2, r3, lsl #2
	uxth	r3, r2
	mov	r8, #1
	movw	r10, #65535
.L388:
	ldrb	r2, [r9], #1	@ zero_extendqisi2
	ldrh	r2, [r0, r2]	@ unaligned
	cmp	r8, #0
	beq	.L385
	cmp	r3, #254
	bhi	.L399
	add	fp, r3, #1
	strh	r2, [lr, r3, lsl #1]	@ movhi
	mov	r8, r2
	uxth	r3, fp
.L386:
	add	ip, ip, #1
	uxth	ip, ip
	cmp	ip, #13
	bne	.L388
	ldrb	r2, [r0]	@ zero_extendqisi2
	lsls	r2, r2, #25
	bpl	.L389
	cmp	r3, #254
	bhi	.L399
	movs	r2, #0
	strh	r2, [lr, r3, lsl #1]	@ movhi
.L389:
	subs	r3, r1, #1
	uxtb	r8, r3
.L378:
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L373
.L379:
	movs	r3, #0
	str	r3, [r4, #56]
	b	.L410
.L382:
	cmp	r8, r1
	beq	.L383
.L399:
	mov	r8, #255
	b	.L378
.L385:
	cmp	r2, r10
	beq	.L386
	b	.L399
.L381:
	cmp	r8, #0
	bne	.L391
	bl	sum_sfn
	cmp	r0, r5
	beq	.L392
.L391:
	mov	r3, #-1
	str	r3, [r4, #88]
	b	.L392
.L413:
	.align	2
.L412:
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
.L415:
	cbz	r4, .L417
.L416:
	cmp	r4, #2
	it	cs
	movcs	r4, #2
	uxtb	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L417:
	ldr	r1, [r5, #56]
	ldr	r0, [r5]
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L416
	ldr	r0, [r5, #60]
	movs	r2, #32
	mov	r1, r6
	bl	memcpy
	ldr	r3, [r5]
	cmp	r6, r7
	strb	r8, [r3, #3]
	beq	.L416
	mov	r1, r4
	mov	r0, r5
	bl	dir_next
	adds	r6, r6, #32
	mov	r4, r0
	b	.L415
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
	bhi	.L419
.L421:
	movs	r0, #2
.L420:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L419:
	ldr	r3, [r5, #28]
	cmp	r3, r1
	bls	.L421
	cbnz	r2, .L422
.L425:
	mov	r9, r4
.L423:
	mov	r1, r4
	mov	r0, r6
	bl	get_fat
	mov	r8, r4
	mov	r4, r0
	cbnz	r0, .L426
.L436:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L428
	cmp	r7, #0
	bne	.L437
	strb	r7, [r6, #7]
.L428:
	movs	r0, #0
	b	.L420
.L422:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L424
	ldrb	r3, [r0, #7]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L425
.L424:
	mov	r2, #-1
	mov	r1, r7
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L425
	b	.L420
.L426:
	cmp	r0, #1
	beq	.L421
	adds	r3, r0, #1
	beq	.L438
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L429
.L432:
	ldrd	r3, r2, [r5, #24]
	subs	r2, r2, #2
	cmp	r3, r2
	bcc	.L430
.L431:
	add	r2, r8, #1
	cmp	r2, r4
	beq	.L433
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L434
.L435:
	mov	r9, r4
.L433:
	ldr	r3, [r5, #28]
	cmp	r3, r4
	bhi	.L423
	b	.L436
.L429:
	movs	r2, #0
	mov	r1, r8
	mov	r0, r5
	bl	put_fat
	cmp	r0, #0
	beq	.L432
	b	.L420
.L430:
	adds	r3, r3, #1
	str	r3, [r5, #24]
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r5, #4]
	b	.L431
.L434:
	movs	r3, #0
	sub	r2, r2, r9
	mov	r1, r9
	mov	r0, r5
	bl	change_bitmap
	cmp	r0, #0
	beq	.L435
	b	.L420
.L437:
	ldrb	r3, [r6, #7]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L428
	ldr	r3, [r6, #8]
	cmp	r3, r7
	bhi	.L428
	ldr	r2, [r6, #24]
	add	r3, r3, r2
	cmp	r3, r7
	bcc	.L428
	movs	r3, #2
	strb	r3, [r6, #7]
	b	.L428
.L438:
	movs	r0, #1
	b	.L420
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
	bne	.L447
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L448
	ldrb	r7, [r4, #4]	@ zero_extendqisi2
	cmp	r7, #1
	bne	.L448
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
	ldr	r3, .L449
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
.L448:
	movs	r2, #0
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	mov	r1, r2
	bl	disk_ioctl
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
.L447:
	pop	{r3, r4, r5, r6, r7, pc}
.L450:
	.align	2
.L449:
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
	cbz	r3, .L451
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L453
	ldr	r7, [r6, #16]
	add	r8, r1, #25
	movs	r6, #64
.L454:
	ldrb	r2, [r7, #35]	@ zero_extendqisi2
	uxth	r3, r5
	cmp	r2, r3
	bhi	.L457
	cbnz	r3, .L458
.L456:
	movs	r3, #63
	strb	r3, [r4, #26]
	movs	r3, #1
.L458:
	add	r3, r3, r4
	movs	r2, #0
	strb	r2, [r3, #26]
	strb	r2, [r4, #13]
	ldrb	r3, [r7, #4]	@ zero_extendqisi2
	strb	r3, [r4, #12]
	lsls	r3, r3, #27
	bmi	.L478
	add	r0, r7, #56
	bl	ld_qword
.L459:
	strd	r0, r1, [r4]
	ldrh	r3, [r7, #12]	@ unaligned
	strh	r3, [r4, #10]	@ movhi
	ldrh	r3, [r7, #14]	@ unaligned
	strh	r3, [r4, #8]	@ movhi
.L451:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L457:
	lsls	r2, r6, #27
	itt	eq
	addeq	r6, r6, #2
	uxtheq	r6, r6
	movs	r1, #0
	ldrh	r0, [r7, r6]	@ unaligned
	bl	ff_convert
	adds	r5, r5, #1
	cmp	r0, #0
	beq	.L456
	adds	r6, r6, #2
	strb	r0, [r8, #1]!
	uxth	r6, r6
	b	.L454
.L478:
	movs	r0, #0
	mov	r1, r0
	b	.L459
.L453:
	ldr	r3, [r0, #88]
	adds	r3, r3, #1
	beq	.L460
	add	r8, r1, #25
.L461:
	ldr	r3, [r6, #12]
	ldrh	r0, [r3, r5, lsl #1]
	cbnz	r0, .L463
	uxth	r0, r5
.L462:
	adds	r3, r4, r0
	movs	r2, #0
	strb	r2, [r3, #26]
.L460:
	ldr	r5, [r7, #60]
	ldrb	r1, [r4, #26]	@ zero_extendqisi2
	movs	r3, #0
	add	r8, r5, #-1
	mov	r0, r3
	mov	lr, #46
.L475:
	ldrb	r2, [r8, #1]!	@ zero_extendqisi2
	adds	r0, r0, #1
	cmp	r2, #32
	uxth	r0, r0
	beq	.L464
	cmp	r2, #5
	it	eq
	moveq	r2, #229
	cmp	r0, #9
	mov	r7, r3
	add	r6, r3, #1
	add	r9, r4, r3
	bne	.L466
	uxth	r7, r6
	uxtah	r6, r4, r6
	cbz	r1, .L467
	adds	r3, r3, #2
	strb	lr, [r9, #13]
	uxth	r3, r3
	strb	r2, [r6, #13]
	b	.L475
.L463:
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	beq	.L462
	adds	r5, r5, #1
	cmp	r5, #256
	beq	.L479
	strb	r0, [r8, #1]!
	b	.L461
.L479:
	movs	r0, #0
	b	.L462
.L467:
	sub	r3, r2, #65
	cmp	r3, #25
	strb	lr, [r9, #26]
	strb	lr, [r9, #13]
	strb	r2, [r6, #13]
	bhi	.L480
	ldrb	r6, [r5, #12]	@ zero_extendqisi2
	mov	r3, r7
.L470:
	lsls	r6, r6, #27
	bpl	.L469
	adds	r2, r2, #32
	uxtb	r2, r2
.L469:
	add	r7, r7, r4
	strb	r2, [r7, #26]
.L471:
	adds	r3, r3, #1
	uxth	r3, r3
.L464:
	cmp	r0, #11
	bne	.L475
	cbnz	r1, .L476
	adds	r2, r4, r3
	strb	r1, [r2, #26]
	ldrb	r2, [r5, #12]	@ zero_extendqisi2
	cbz	r2, .L477
.L476:
	mov	r1, r3
.L477:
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
	b	.L451
.L466:
	strb	r2, [r9, #13]
	cmp	r1, #0
	bne	.L471
	sub	ip, r2, #65
	cmp	ip, #25
	bhi	.L469
	cmp	r0, #8
	ldrb	ip, [r5, #12]	@ zero_extendqisi2
	bhi	.L472
	tst	ip, #8
	it	ne
	addne	r2, r2, #32
	strb	r2, [r9, #26]
	uxth	r3, r6
	b	.L475
.L472:
	mov	r6, ip
	b	.L470
.L480:
	mov	r3, r7
	b	.L469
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
	ldr	r3, .L510
	ldrb	r2, [r3, #6]	@ zero_extendqisi2
	cbz	r2, .L502
	cmp	r1, #512
	bcc	.L502
	ldr	r0, [r0, #8]
	ldr	r2, [r3, #12]
	cmp	r0, r2
	beq	.L505
	ldr	r2, [r3, #20]
	cmp	r0, r2
	beq	.L506
	ldrb	r2, [r3, #7]	@ zero_extendqisi2
	adds	r4, r2, #1
	and	r4, r4, #1
	strb	r4, [r3, #7]
.L504:
	adds	r2, r2, #1
	add	r3, r3, r2, lsl #3
	strd	r0, r1, [r3, #4]
.L502:
	pop	{r4, pc}
.L505:
	movs	r2, #0
	b	.L504
.L506:
	movs	r2, #1
	b	.L504
.L511:
	.align	2
.L510:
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
	cbnz	r1, .L513
	ldr	r3, .L588
	ldrb	r2, [r3, #6]	@ zero_extendqisi2
	cbz	r2, .L513
	ldr	r2, [r3, #16]
	cbz	r2, .L514
	ldr	r5, [r3, #12]
	ldr	r0, [r0, #8]
	cmp	r5, r0
	beq	.L515
.L514:
	ldr	r2, [r3, #24]
	cbz	r2, .L552
	ldr	r5, [r3, #20]
	ldr	r0, [r4, #8]
	cmp	r5, r0
	bne	.L513
.L515:
	movs	r1, #2
	strb	r1, [r3, #6]
.L552:
	mov	r1, r2
.L513:
	mov	r0, r4
	bl	dir_sdi
	mov	r8, r0
	cbnz	r0, .L516
	ldrb	r3, [r9]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L517
	ldr	r0, [r9, #12]
	bl	xname_sum
	movs	r5, #1
	mov	r10, r0
.L520:
	movs	r1, #0
	mov	r0, r4
	bl	dir_read
	cbz	r0, .L527
.L587:
	mov	r8, r0
	b	.L516
.L527:
	cbz	r5, .L519
	ldr	r1, [r4, #88]
	mov	r0, r4
	bl	set_dir_hint
.L519:
	ldr	r3, [r9, #16]
	ldrh	r2, [r3, #36]	@ unaligned
	cmp	r2, r10
	mov	r5, #0
	bne	.L520
	ldrb	r7, [r3, #35]	@ zero_extendqisi2
	movs	r6, #64
.L521:
	cmp	r5, r7
	bne	.L524
.L525:
	ldr	r3, [r9, #12]
	ldrh	r3, [r3, r5, lsl #1]
	cbnz	r3, .L526
.L516:
	mov	r0, r8
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L524:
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
	bne	.L523
	adds	r6, r6, #2
	uxth	r6, r6
	mov	r5, r3
	b	.L521
.L523:
	subs	r7, r7, r5
	uxtb	r7, r7
	cmp	r7, #0
	beq	.L525
.L526:
	movs	r5, #0
	b	.L520
.L517:
	mov	fp, #-1
	movs	r3, #1
	mov	r10, #255
	str	fp, [r4, #88]
	str	r3, [sp, #4]
	mov	r5, r10
.L551:
	ldr	r1, [r4, #56]
	mov	r0, r9
	bl	move_window
	cmp	r0, #0
	bne	.L553
	ldr	r6, [r4, #60]
	str	r0, [sp]
	ldrb	r7, [r6]	@ zero_extendqisi2
	cmp	r7, #0
	beq	.L554
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L528
	cmp	r7, #229
	beq	.L529
	cmp	r7, #46
	beq	.L530
	ldr	r1, [r4, #48]
	mov	r0, r4
	bl	set_dir_hint
	ldrb	r1, [r6, #11]	@ zero_extendqisi2
	ldr	r3, [sp]
	str	r3, [sp, #4]
	and	r2, r1, #63
	strb	r2, [r4, #6]
.L531:
	lsls	r3, r1, #28
	bpl	.L533
	cmp	r2, #15
	bne	.L550
.L534:
	ldrb	r3, [r4, #75]	@ zero_extendqisi2
	lsls	r0, r3, #25
	bmi	.L535
	lsls	r1, r7, #25
	bpl	.L537
	ldr	r3, [r4, #48]
	ldrb	r10, [r6, #13]	@ zero_extendqisi2
	str	r3, [r4, #88]
	and	r7, r7, #191
.L538:
	ldrb	r3, [r6, #13]	@ zero_extendqisi2
	cmp	r3, r10
	bne	.L555
	ldrh	r3, [r6, #26]	@ unaligned
	cmp	r3, #0
	bne	.L555
	ldrb	r5, [r6]	@ zero_extendqisi2
	ldr	r3, [r9, #12]
	str	r3, [sp]
	and	r5, r5, #63
	subs	r5, r5, #1
	add	r3, r5, r5, lsl #1
	add	r5, r5, r3, lsl #2
	ldr	r3, .L588+4
	uxth	r5, r5
	movs	r0, #1
.L545:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	ldrh	r2, [r6, r2]	@ unaligned
	cmp	r0, #0
	beq	.L541
	cmp	r5, #254
	bhi	.L555
	mov	r0, r2
	str	r3, [sp, #20]
	str	r2, [sp, #16]
	bl	ff_wtoupper
	ldr	r3, [sp]
	str	r0, [sp, #8]
	adds	r1, r5, #1
	ldrh	r0, [r3, r5, lsl #1]
	uxth	r1, r1
	str	r1, [sp, #12]
	bl	ff_wtoupper
	ldr	r3, [sp, #8]
	cmp	r3, r0
	bne	.L555
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #12]
	ldr	r3, [sp, #20]
	mov	r0, r2
	mov	r5, r1
.L544:
	ldr	r2, .L588+8
	cmp	r3, r2
	bne	.L545
	ldrb	r3, [r6]	@ zero_extendqisi2
	lsls	r2, r3, #25
	bpl	.L546
	cbz	r0, .L546
	ldr	r3, [sp]
	ldrh	r3, [r3, r5, lsl #1]
	cbnz	r3, .L555
.L546:
	subs	r7, r7, #1
	uxtb	r5, r7
.L535:
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #0
	beq	.L551
	b	.L587
.L529:
	ldrb	r3, [r6, #11]	@ zero_extendqisi2
	and	r3, r3, #63
	strb	r3, [r4, #6]
.L550:
	str	fp, [r4, #88]
	b	.L555
.L530:
	ldrb	r1, [r6, #11]	@ zero_extendqisi2
	and	r2, r1, #63
	strb	r2, [r4, #6]
	b	.L531
.L528:
	ldrb	r1, [r6, #11]	@ zero_extendqisi2
	cmp	r7, #229
	and	r2, r1, #63
	strb	r2, [r4, #6]
	bne	.L531
	b	.L550
.L533:
	cmp	r2, #15
	beq	.L534
	cbnz	r5, .L547
	mov	r0, r6
	bl	sum_sfn
	cmp	r0, r10
	beq	.L516
.L547:
	ldrb	r3, [r4, #75]	@ zero_extendqisi2
	lsls	r3, r3, #31
	bmi	.L550
	movs	r2, #11
	add	r1, r4, #64
	mov	r0, r6
	bl	memcmp
	cmp	r0, #0
	bne	.L550
	b	.L516
.L537:
	cmp	r5, r7
	beq	.L538
.L555:
	movs	r5, #255
	b	.L535
.L541:
	movw	r1, #65535
	cmp	r2, r1
	beq	.L544
	b	.L555
.L553:
	mov	r8, r0
	b	.L516
.L554:
	mov	r8, #4
	b	.L516
.L589:
	.align	2
.L588:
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
	bne	.L628
	ldr	r6, [r0]
	ldr	r1, [r6, #12]
.L594:
	uxth	r5, r3
	adds	r3, r3, #1
	ldrh	r2, [r1, r5, lsl #1]
	cmp	r2, #0
	bne	.L594
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L595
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
	bne	.L593
	ldr	r3, [r4, #48]
	subs	r5, r5, #1
	sub	r3, r3, r5, lsl #5
	str	r3, [r4, #88]
	ldr	r3, [r4, #8]
	cmp	r3, #0
	bne	.L597
.L599:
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
.L598:
	adds	r6, r3, #1
	uxth	r6, r6
	strb	r7, [r4, r3]
	adds	r3, r3, #2
	strb	ip, [r4, r6]
	uxth	r3, r3
.L601:
	cbz	r1, .L600
	ldrh	r1, [r5, r2, lsl #1]
	cbz	r1, .L600
	adds	r2, r2, #1
	uxtb	r2, r2
.L600:
	adds	r6, r4, r3
	lsr	lr, r1, #8
	strb	r1, [r4, r3]
	strb	lr, [r6, #1]
	adds	r6, r3, #2
	uxth	r3, r6
	lsls	r6, r6, #27
	bne	.L601
	ldrh	r6, [r5, r2, lsl #1]
	adds	r0, r0, #1
	uxtb	r0, r0
	cmp	r6, #0
	bne	.L598
	strb	r0, [r4, #1]
	strb	r2, [r4, #35]
	mov	r0, r5
	bl	xname_sum
	strb	r0, [r4, #36]
	lsrs	r0, r0, #8
	strb	r0, [r4, #37]
.L593:
	mov	r0, r8
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L597:
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	lsls	r7, r3, #29
	bpl	.L599
	ldrd	r3, r2, [r4, #16]
	ldrh	r0, [r6, #10]
	mov	r1, #512
	umlal	r3, r2, r0, r1
	strd	r3, r2, [r4, #16]
	mov	r0, r4
	bl	fill_first_frag
	cmp	r0, #0
	bne	.L633
	ldr	r1, [r4, #52]
	mov	r2, #-1
	mov	r0, r4
	bl	fill_last_frag
	cbnz	r0, .L633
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
	cbnz	r0, .L633
	add	r0, sp, #16
	bl	load_xdir
	cbnz	r0, .L633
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
	beq	.L599
.L633:
	mov	r8, r0
	b	.L593
.L595:
	add	r7, r4, #64
	movs	r2, #12
	mov	r1, r7
	add	r0, sp, #16
	bl	memcpy
	ldrb	r3, [sp, #27]	@ zero_extendqisi2
	lsls	r3, r3, #31
	bpl	.L602
	movs	r3, #64
	ldr	r9, .L663
	strb	r3, [r4, #75]
	mov	r10, #1
.L615:
	movs	r2, #11
	add	r1, sp, #16
	mov	r0, r7
	ldr	r8, [r6, #12]
	bl	memcpy
	cmp	r10, #5
	bhi	.L603
	uxth	r3, r10
.L604:
	movs	r1, #7
.L609:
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
	bhi	.L635
	add	r3, r2, #112
	add	r3, sp, r3
	movs	r1, #126
	strb	r1, [r3, #-104]
	add	r0, r4, #63
	movs	r3, #0
.L611:
	uxth	r1, r3
	cmp	r2, r1
	bls	.L613
	ldrb	ip, [r0, #1]!	@ zero_extendqisi2
	cmp	ip, #32
	add	r3, r3, #1
	bne	.L611
.L613:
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
	bls	.L637
	movs	r1, #0
	mov	r0, r4
	bl	dir_find_from
	mov	r8, r0
	cbnz	r0, .L614
	add	r10, r10, #1
	cmp	r10, #100
	bne	.L615
	mov	r8, #7
	b	.L593
.L603:
	sub	r0, r8, #2
	mov	r3, r10
.L605:
	ldrh	r1, [r0, #2]!
	cbnz	r1, .L634
	uxth	r3, r3
	b	.L604
.L634:
	movs	r2, #16
.L607:
	and	ip, r1, #1
	add	r3, ip, r3, lsl #1
	subs	r2, r2, #1
	tst	r3, #65536
	uxth	r2, r2
	lsr	r1, r1, #1
	it	ne
	eorne	r3, r3, r9
	cmp	r2, #0
	bne	.L607
	b	.L605
.L635:
	mov	r1, r2
	mov	r3, r0
	b	.L609
.L637:
	mov	r1, r3
	b	.L613
.L614:
	cmp	r0, #4
	bne	.L593
	ldrb	r3, [sp, #27]	@ zero_extendqisi2
	strb	r3, [r4, #75]
.L602:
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
	bne	.L593
	subs	r5, r5, #1
	uxth	r5, r5
	cbnz	r5, .L617
.L626:
	ldr	r1, [r4, #56]
	mov	r0, r6
	bl	move_window
	mov	r8, r0
	cmp	r0, #0
	bne	.L593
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
	b	.L593
.L617:
	ldr	r1, [r4, #48]
	mov	r0, r4
	sub	r1, r1, r5, lsl #5
	bl	dir_sdi
	mov	r8, r0
	cmp	r0, #0
	bne	.L593
	mov	r0, r7
	bl	sum_sfn
	str	r0, [sp, #4]
.L625:
	ldr	r1, [r4, #56]
	mov	r0, r6
	bl	move_window
	mov	r8, r0
	cmp	r0, #0
	bne	.L593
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
	ldr	r9, .L663+4
	strb	r0, [r2, #12]
	strb	r0, [r2, #26]
	strb	r0, [r2, #27]
	uxth	r3, r3
	mov	r1, r0
	mov	r10, #255
.L622:
	ldrb	r8, [r9], #1	@ zero_extendqisi2
	movw	lr, #65535
	cmp	r0, lr
	add	fp, r2, r8
	bne	.L620
	strb	r10, [r2, r8]
	strb	r10, [fp, #1]
.L621:
	adds	r1, r1, #1
	uxth	r1, r1
	cmp	r1, #13
	bne	.L622
	movw	r1, #65535
	cmp	r0, r1
	beq	.L623
	ldr	r1, [sp]
	ldrh	r3, [r1, r3, lsl #1]
	cbnz	r3, .L624
.L623:
	orr	ip, ip, #64
.L624:
	movs	r3, #1
	strb	ip, [r2]
	movs	r1, #0
	strb	r3, [r6, #3]
	mov	r0, r4
	bl	dir_next
	mov	r8, r0
	cmp	r0, #0
	bne	.L593
	subs	r5, r5, #1
	uxth	r5, r5
	cmp	r5, #0
	bne	.L625
	b	.L626
.L620:
	ldr	r0, [sp]
	ldrh	r0, [r0, r3, lsl #1]
	strb	r0, [r2, r8]
	add	lr, r3, #1
	uxth	lr, lr
	lsrs	r3, r0, #8
	strb	r3, [fp, #1]
	mov	r3, lr
	cmp	r0, #0
	bne	.L621
	movw	r0, #65535
	b	.L621
.L628:
	mov	r8, #6
	b	.L593
.L664:
	.align	2
.L663:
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
	mov	r10, r2
.L782:
	mov	fp, r1
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	cmp	r3, #47
	beq	.L782
	cmp	r3, #92
	beq	.L782
	movs	r3, #0
	str	r3, [r4, #8]
	str	r3, [r4, #28]
	ldrb	r3, [fp]	@ zero_extendqisi2
	cmp	r3, #31
	bhi	.L667
	movs	r3, #128
	movs	r1, #0
	mov	r0, r4
	strb	r3, [r4, #75]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	dir_sdi
.L672:
	adds	r7, r7, #1
	uxth	r7, r7
	b	.L671
.L808:
	cmp	r7, #256
	str	r3, [sp, #8]
	beq	.L673
	movs	r1, #1
	mov	r0, r5
	bl	ff_convert
	cbz	r0, .L673
	cmp	r0, #127
	ldr	r3, [sp, #8]
	bhi	.L674
	ldr	r1, .L814
.L675:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	cbz	r2, .L674
	cmp	r0, r2
	bne	.L675
.L673:
	movs	r0, #6
	b	.L731
.L674:
	strh	r0, [r8, #2]!	@ movhi
	mov	r6, r7
	b	.L676
.L680:
	ldrh	r1, [r2, #-2]!
	cmp	r1, #32
	beq	.L678
	cmp	r1, #46
	bne	.L679
.L678:
	subs	r6, r6, #1
	uxth	r6, r6
	b	.L677
.L682:
	adds	r1, r1, #1
	b	.L681
.L690:
	cmp	r8, r2
	bcs	.L693
	cmp	r9, r6
	bne	.L809
.L691:
	cmp	r2, #11
	bne	.L698
	b	.L728
.L693:
	cmp	r2, #11
	bne	.L695
.L728:
	ldrb	r3, [r4, #64]	@ zero_extendqisi2
	cmp	r3, #229
	bne	.L697
	movs	r3, #5
	strb	r3, [r4, #64]
.L697:
	orr	r5, r5, #3
.L704:
	and	r3, r7, #12
	cmp	r3, #12
	beq	.L706
	and	r2, r7, #3
	cmp	r2, #3
	bne	.L707
.L706:
	orr	r5, r5, #2
.L707:
	lsls	r6, r5, #30
	bmi	.L708
	and	r7, r7, #3
	cmp	r7, #1
	it	eq
	orreq	r5, r5, #16
	cmp	r3, #4
	it	eq
	orreq	r5, r5, #8
.L708:
	strb	r5, [r4, #75]
	cmp	r10, #0
	bne	.L710
	mov	r1, r10
	mov	r0, r4
	bl	dir_find_from
	cmp	r0, #0
	beq	.L810
.L711:
	cmp	r0, #4
	bne	.L731
	lsls	r2, r5, #29
	bmi	.L731
	b	.L715
.L695:
	cmp	r9, r6
	beq	.L698
	orr	r5, r5, #3
	bhi	.L688
.L698:
	lsls	r7, r7, #2
	uxtb	r7, r7
	mov	r9, r6
	movs	r2, #11
	mov	r8, #8
	b	.L692
.L809:
	cmp	r0, #127
	bls	.L699
	movs	r1, #0
	strd	r3, r2, [sp, #8]
	bl	ff_convert
	orr	r5, r5, #2
	ldrd	r3, r2, [sp, #8]
	cbz	r0, .L700
	ldr	r1, .L814+4
	add	r0, r0, r1
	ldrb	r0, [r0, #-128]	@ zero_extendqisi2
	cbz	r0, .L700
.L699:
	ldr	ip, .L814+8
.L702:
	ldrb	r1, [ip], #1	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L701
	cmp	r1, r0
	bne	.L702
.L700:
	orr	r5, r5, #3
	movs	r0, #95
.L703:
	add	r1, r8, #1
	add	r8, r8, r4
	strb	r0, [r8, #64]
	uxth	r8, r1
	b	.L692
.L729:
	orr	r7, r7, #2
	b	.L703
.L688:
	ldrb	r3, [r4, #64]	@ zero_extendqisi2
	cmp	r3, #229
	itt	eq
	moveq	r3, #5
	strbeq	r3, [r4, #64]
	cmp	r2, #8
	itt	eq
	lsleq	r7, r7, #2
	uxtbeq	r7, r7
	b	.L704
.L710:
	ands	r1, r5, #4
	bne	.L713
	mov	r0, r4
	bl	dir_find_from
	cmp	r0, #0
	bne	.L714
.L725:
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	lsls	r0, r3, #27
	bmi	.L811
.L715:
	movs	r0, #5
	b	.L731
.L713:
	ldr	r2, [r10, #8]
	ldr	r3, [r4, #8]
	cmp	r2, r3
	beq	.L717
.L813:
	movs	r1, #0
	mov	r0, r4
	bl	dir_find_from
	b	.L718
.L717:
	ldr	r6, [r10, #88]
	adds	r1, r6, #1
	bne	.L719
	ldr	r3, [r10, #48]
	cbnz	r3, .L720
	mov	r1, r6
	mov	r0, r4
	bl	dir_find_from
.L721:
	cbnz	r0, .L722
.L724:
	movs	r0, #0
.L731:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L720:
	sub	r6, r3, #32
.L719:
	mov	r1, r6
	mov	r0, r4
	bl	dir_find_from
	cmp	r6, #0
	bne	.L721
.L718:
	cmp	r0, #0
	bne	.L711
	b	.L724
.L722:
	cmp	r0, #1
	bne	.L813
	b	.L731
.L810:
	lsls	r3, r5, #29
	bpl	.L725
	b	.L724
.L811:
	ldr	r3, [sp, #4]
	ldrb	r0, [r3]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L726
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
.L667:
	ldr	r3, [r4]
	ldr	r3, [r3, #12]
	add	r9, fp, #-1
	sub	r8, r3, #2
	movs	r6, #0
.L676:
	ldrb	r5, [r9, #1]!	@ zero_extendqisi2
	adds	r7, r6, #1
	cmp	r5, #31
	uxth	r7, r7
	bls	.L668
	cmp	r5, #47
	beq	.L671
	cmp	r5, #92
	bne	.L808
.L671:
	ldrb	r2, [fp, r7]	@ zero_extendqisi2
	cmp	r2, #47
	beq	.L672
	cmp	r2, #92
	beq	.L672
.L668:
	add	fp, fp, r7
	add	r2, r3, r6, lsl #1
.L677:
	cmp	r6, #0
	bne	.L680
.L679:
	mov	r2, #0	@ movhi
	strh	r2, [r3, r6, lsl #1]	@ movhi
	str	r3, [sp, #8]
	cmp	r6, #0
	beq	.L673
	movs	r1, #32
	movs	r2, #11
	add	r0, r4, #64
	bl	memset
	ldr	r3, [sp, #8]
	movs	r1, #0
.L681:
	uxth	r2, r1
	ldrh	r2, [r3, r2, lsl #1]
	cmp	r2, #32
	beq	.L682
	cmp	r2, #46
	beq	.L682
	cmp	r5, #31
	ite	hi
	movhi	r5, #0
	movls	r5, #1
	uxth	r1, r1
	lsls	r5, r5, #2
	cbz	r1, .L683
	orr	r5, r5, #3
.L683:
	add	r2, r3, r6, lsl #1
.L684:
	ldrh	r0, [r2, #-2]!
	cmp	r0, #46
	beq	.L685
	subs	r6, r6, #1
	uxth	r6, r6
	cmp	r6, #0
	bne	.L684
.L685:
	mov	r8, #0
	movs	r2, #8
	mov	r7, r8
.L687:
	ldrh	r0, [r3, r1, lsl #1]
	add	r9, r1, #1
	uxth	r9, r9
	cmp	r0, #0
	beq	.L688
	cmp	r0, #32
	beq	.L689
	cmp	r0, #46
	bne	.L690
	cmp	r9, r6
	beq	.L691
.L689:
	orr	r5, r5, #3
.L692:
	mov	r1, r9
	b	.L687
.L726:
	ldr	r3, [sp, #4]
	add	r1, r3, #56
	ldr	r3, [r4, #48]
	ubfx	r3, r3, #0, #9
	add	r1, r1, r3
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	b	.L667
.L714:
	cmp	r0, #4
	beq	.L715
	b	.L731
.L815:
	.align	2
.L814:
	.word	.LC1
	.word	ExCvt
	.word	.LC2
.L701:
	sub	r1, r0, #65
	cmp	r1, #25
	bls	.L729
	sub	r1, r0, #97
	cmp	r1, #25
	ittt	ls
	subls	r0, r0, #32
	orrls	r7, r7, #1
	uxthls	r0, r0
	b	.L703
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
	blt	.L822
	ldr	r1, .L826
	ldr	r3, [r1, r0, lsl #2]
	cbz	r3, .L818
	movs	r2, #0
	strb	r2, [r3]
.L818:
	ldr	r3, [sp, #4]
	cbnz	r3, .L819
	str	r3, [r1, r0, lsl #2]
.L820:
	movs	r0, #0
.L817:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L819:
	movs	r2, #0
	cmp	r4, #1
	str	r3, [r1, r0, lsl #2]
	strb	r2, [r3]
	bne	.L820
	add	r1, sp, #4
	mov	r0, sp
	bl	find_volume
	b	.L817
.L822:
	movs	r0, #11
	b	.L817
.L827:
	.align	2
.L826:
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
	beq	.L850
	and	r8, r2, #63
	mov	r2, r8
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	mov	r7, r0
	cbnz	r0, .L830
	ldr	r5, [sp, #12]
	str	r5, [sp, #16]
	add	r3, sp, #112
	str	r3, [r5, #12]
	add	r3, sp, #624
	str	r3, [r5, #16]
	cbz	r6, .L831
	ldr	r3, [r6]
	cmp	r5, r3
	bne	.L853
	ldrh	r2, [r6, #4]
	ldrh	r3, [r5, #6]
	cmp	r2, r3
	bne	.L853
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	cmp	r3, #0
	it	ne
	movne	r6, #0
.L831:
	ldr	r1, [sp, #4]
	mov	r2, r6
	add	r0, sp, #16
	bl	follow_path_near
	cbz	r0, .L832
	tst	r9, #28
	bne	.L833
.L830:
	movs	r3, #0
	str	r3, [r4]
	mov	r7, r0
.L829:
	mov	r0, r7
	addw	sp, sp, #1236
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L853:
	mov	r6, r7
	b	.L831
.L832:
	ldrsb	r3, [sp, #91]
	cmp	r3, #0
	blt	.L854
	tst	r9, #28
	ldrb	r3, [sp, #22]	@ zero_extendqisi2
	bne	.L834
	lsls	r1, r3, #27
	bmi	.L857
	tst	r9, #2
	beq	.L840
	lsls	r2, r3, #31
	bpl	.L840
.L858:
	movs	r0, #7
	b	.L830
.L833:
	cmp	r0, #4
	bne	.L830
	add	r0, sp, #16
	bl	dir_register
	cmp	r0, #0
	bne	.L830
	orr	r8, r8, #8
.L836:
	tst	r8, #8
	beq	.L841
	bl	get_fattime
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r6, r0
	bne	.L838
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
	bne	.L830
	ldr	r1, [r4, #8]
	cbz	r1, .L840
	mov	r2, r0
	mov	r0, r4
	bl	remove_chain
	ldr	r6, [r4, #8]
.L887:
	subs	r6, r6, #1
	str	r6, [r5, #20]
	cmp	r0, #0
	bne	.L830
.L840:
	tst	r8, #8
	it	ne
	orrne	r8, r8, #64
.L841:
	ldr	r3, [r5, #52]
	ldr	r1, [sp, #76]
	str	r3, [r4, #72]
	str	r1, [r4, #76]
	ldrb	r0, [r5]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L842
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
.L843:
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
	beq	.L829
	ldrd	r6, r8, [r4, #16]
	orrs	r3, r6, r8
	beq	.L829
	ldrh	fp, [r5, #10]
	ldr	r1, [r4, #8]
	lsl	fp, fp, #9
	cmp	fp, r6
	sbcs	r3, r10, r8
	strd	r6, r8, [r4, #56]
	bcs	.L846
.L848:
	mov	r0, r4
	bl	get_fat
	subs	r6, r6, fp
	sbc	r8, r8, #0
	cmp	r0, #1
	mov	r1, r0
	bls	.L859
	adds	r3, r0, #1
	beq	.L860
	cmp	fp, r6
	sbcs	r3, r10, r8
	bcc	.L848
	movs	r0, #0
.L847:
	str	r1, [r4, #64]
	cmp	r0, #0
	bne	.L830
	b	.L849
.L834:
	tst	r3, #17
	bne	.L858
	tst	r9, #4
	beq	.L836
	movs	r0, #8
	b	.L830
.L838:
	ldr	r0, [sp, #76]
	mov	r1, r6
	adds	r0, r0, #14
	bl	st_dword
	ldr	r0, [sp, #76]
	mov	r1, r6
	adds	r0, r0, #22
	bl	st_dword
	ldr	r3, [sp, #76]
	movs	r2, #32
	strb	r2, [r3, #11]
	ldr	r1, [sp, #76]
	ldrb	r0, [r5]	@ zero_extendqisi2
	bl	ld_clust.isra.0
	movs	r2, #0
	mov	r6, r0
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
	beq	.L840
	mov	r1, r6
	add	r0, sp, #16
	ldr	r9, [r5, #52]
	bl	remove_chain
	cmp	r0, #0
	bne	.L830
	mov	r1, r9
	mov	r0, r5
	bl	move_window
	b	.L887
.L842:
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	add	r0, r1, #28
	bl	ld_dword
	movs	r3, #0
	str	r0, [r4, #16]
	str	r3, [r4, #20]
	b	.L843
.L846:
	str	r1, [r4, #64]
.L849:
	ubfx	r3, r6, #0, #9
	cmp	r3, #0
	beq	.L829
	mov	r0, r5
	bl	clust2sect
	cbz	r0, .L861
	lsrs	r6, r6, #9
	orr	r6, r6, r8, lsl #23
	adds	r2, r0, r6
	str	r2, [r4, #68]
	ldrb	r0, [r5, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r1, r9
	bl	disk_read
	cmp	r0, #0
	beq	.L829
	movs	r0, #1
	b	.L830
.L859:
	movs	r0, #2
	b	.L847
.L860:
	movs	r0, #1
	b	.L847
.L854:
	movs	r0, #6
	b	.L830
.L857:
	movs	r0, #4
	b	.L830
.L861:
	movs	r0, #2
	b	.L830
.L850:
	movs	r7, #9
	b	.L829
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
	cbnz	r0, .L890
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cbnz	r5, .L890
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	ands	r3, r3, #1
	str	r3, [sp, #4]
	beq	.L909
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
.L892:
	cbz	r6, .L890
	ldrd	r2, r3, [r4, #56]
	ubfx	r1, r2, #0, #9
	cmp	r1, #0
	bne	.L893
	ldr	r10, [sp, #20]
	ldrh	r8, [r10, #10]
	add	r8, r8, #-1
	and	r8, r8, r2, lsr #9
	uxth	r8, r8
	cmp	r8, #0
	bne	.L894
	orrs	r1, r2, r3
	bne	.L895
	ldr	r0, [r4, #8]
.L896:
	cmp	r0, #1
	bhi	.L898
.L900:
	movs	r5, #2
	strb	r5, [r4, #49]
.L890:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L895:
	ldr	r1, [r4, #80]
	cbz	r1, .L897
	mov	r0, r4
	bl	clmt_clust
	b	.L896
.L897:
	ldr	r1, [r4, #64]
	mov	r0, r4
	bl	get_fat
	b	.L896
.L898:
	adds	r3, r0, #1
	bne	.L899
.L903:
	movs	r3, #1
	ldr	r5, [sp, #4]
	strb	r3, [r4, #49]
	b	.L890
.L899:
	str	r0, [r4, #64]
.L894:
	ldr	r1, [r4, #64]
	mov	r0, r10
	bl	clust2sect
	cmp	r0, #0
	beq	.L900
	cmp	r6, #512
	add	r7, r8, r0
	bcc	.L901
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
	bne	.L903
	ldrsb	r2, [r4, #48]
	ldr	r3, [sp, #12]
	cmp	r2, #0
	bge	.L904
	ldr	r0, [r4, #68]
	subs	r0, r0, r7
	cmp	r0, r3
	bcs	.L904
	mov	r2, #512
	add	r1, r4, #84
	add	r0, r9, r0, lsl #9
	bl	memcpy
	ldr	r3, [sp, #12]
.L904:
	lsls	r7, r3, #9
	uxth	r7, r7
.L905:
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
	b	.L892
.L901:
	ldr	r2, [r4, #68]
	cmp	r2, r7
	beq	.L906
	ldrsb	r3, [r4, #48]
	ldrb	r0, [r10, #1]	@ zero_extendqisi2
	cmp	r3, #0
	add	r8, r4, #84
	bge	.L907
	ldr	r1, .L913
	ldr	r3, [r1]
	adds	r3, r3, #1
	str	r3, [r1]
	movs	r3, #1
	mov	r1, r8
	bl	disk_write
	cmp	r0, #0
	bne	.L903
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L907:
	ldrb	r0, [r10, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r2, r7
	mov	r1, r8
	bl	disk_read
	cmp	r0, #0
	bne	.L903
.L906:
	str	r7, [r4, #68]
.L893:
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
	b	.L905
.L909:
	movs	r5, #7
	b	.L890
.L914:
	.align	2
.L913:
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
	bne	.L916
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L916
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	lsls	r2, r3, #30
	bpl	.L940
	ldr	r8, [sp, #20]
	ldrb	r3, [r8]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L917
	ldr	r3, [r4, #56]
	cmn	r6, r3
	itt	cs
	mvncs	r3, r3
	uxthcs	r6, r3
.L917:
	add	r3, r4, #84
	ldr	fp, .L949
	str	r3, [sp, #4]
.L918:
	cbz	r6, .L939
	ldrd	r2, r3, [r4, #56]
	ubfx	r1, r2, #0, #9
	cmp	r1, #0
	bne	.L919
	ldrh	r7, [r8, #10]
	subs	r7, r7, #1
	and	r7, r7, r2, lsr #9
	uxth	r7, r7
	cbnz	r7, .L921
	orrs	r1, r2, r3
	bne	.L922
	ldr	r0, [r4, #8]
	cbnz	r0, .L923
	mov	r1, r0
.L947:
	mov	r0, r4
	bl	create_chain
	b	.L924
.L922:
	ldr	r1, [r4, #80]
	cbz	r1, .L925
	mov	r0, r4
	bl	clmt_clust
.L924:
	cbnz	r0, .L923
.L939:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L916:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L925:
	ldr	r1, [r4, #64]
	b	.L947
.L923:
	cmp	r0, #1
	bne	.L926
.L931:
	movs	r5, #2
.L948:
	strb	r5, [r4, #49]
	b	.L916
.L926:
	adds	r3, r0, #1
	bne	.L927
.L930:
	movs	r5, #1
	b	.L948
.L927:
	ldr	r3, [r4, #8]
	str	r0, [r4, #64]
	cbnz	r3, .L921
	str	r0, [r4, #8]
.L921:
	ldrsb	r3, [r4, #48]
	cmp	r3, #0
	bge	.L929
	ldr	r2, .L949
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	add	r1, r4, #84
	ldr	r2, [r4, #68]
	movs	r3, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L930
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L929:
	ldr	r1, [r4, #64]
	mov	r0, r8
	bl	clust2sect
	cmp	r0, #0
	beq	.L931
	cmp	r6, #512
	add	r2, r7, r0
	bcc	.L932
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
	bne	.L930
	ldr	r1, [r4, #68]
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	subs	r1, r1, r2
	cmp	r1, r3
	bcs	.L934
	mov	r2, #512
	add	r1, r9, r1, lsl #9
	add	r0, r4, #84
	str	r3, [sp, #8]
	bl	memcpy
	ldrb	r2, [r4, #48]	@ zero_extendqisi2
	ldr	r3, [sp, #8]
	and	r2, r2, #127
	strb	r2, [r4, #48]
.L934:
	lsls	r7, r3, #9
	uxth	r7, r7
.L935:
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
	b	.L918
.L932:
	ldr	r1, [r4, #68]
	cmp	r1, r2
	ldrd	r7, r3, [r4, #56]
	beq	.L936
	ldrd	r0, r1, [r4, #16]
	cmp	r7, r0
	sbcs	r3, r3, r1
	bcs	.L936
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	str	r2, [sp, #8]
	movs	r3, #1
	add	r1, r4, #84
	bl	disk_read
	ldr	r2, [sp, #8]
	cmp	r0, #0
	bne	.L930
.L936:
	str	r2, [r4, #68]
.L919:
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
	b	.L935
.L940:
	movs	r5, #7
	b	.L916
.L950:
	.align	2
.L949:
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
	bne	.L952
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	ands	r4, r3, #64
	beq	.L952
	lsls	r3, r3, #24
	ldr	r6, [sp, #4]
	bpl	.L953
	ldr	r2, .L960
	ldrb	r0, [r6, #1]	@ zero_extendqisi2
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	add	r1, r5, #84
	ldr	r2, [r5, #68]
	movs	r3, #1
	bl	disk_write
	cmp	r0, #0
	bne	.L955
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r5, #48]
.L953:
	bl	get_fattime
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r8, r0
	bne	.L954
	mov	r0, r5
	bl	fill_first_frag
	mov	r4, r0
	cmp	r0, #0
	bne	.L952
	ldr	r1, [r5, #64]
	mov	r2, #-1
	mov	r0, r5
	bl	fill_last_frag
	mov	r4, r0
	cmp	r0, #0
	bne	.L952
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
	bne	.L952
	add	r0, sp, #8
	bl	load_xdir
	mov	r4, r0
	cmp	r0, #0
	bne	.L952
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
	cbnz	r0, .L952
.L959:
	mov	r0, r6
	bl	sync_fs
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	bic	r3, r3, #64
	mov	r4, r0
	strb	r3, [r5, #48]
.L952:
	mov	r0, r4
	add	sp, sp, #1224
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L954:
	ldr	r1, [r5, #72]
	mov	r0, r6
	bl	move_window
	mov	r4, r0
	cmp	r0, #0
	bne	.L952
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
	b	.L959
.L955:
	movs	r4, #1
	b	.L952
.L961:
	.align	2
.L960:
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
	cbnz	r0, .L963
	add	r1, sp, #4
	mov	r0, r4
	bl	validate
	cbnz	r0, .L963
	str	r0, [r4]
.L963:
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
	bne	.L965
	ldrb	r7, [r4, #49]	@ zero_extendqisi2
	cmp	r7, #0
	bne	.L965
	ldr	r8, [sp, #12]
	ldrb	r3, [r8]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L966
.L969:
	ldr	r3, [r4, #80]
	cmp	r3, #0
	bne	.L967
	ldrb	r2, [r8]	@ zero_extendqisi2
	cmp	r2, #4
	beq	.L984
	mov	r2, #-1
	cmp	r2, r5
	sbcs	r1, r3, r6
	itt	cc
	movcc	r5, r2
	movcc	r6, r3
.L984:
	ldrd	r0, r1, [r4, #16]
	cmp	r0, r5
	sbcs	ip, r1, r6
	ldrd	r3, r2, [r4, #56]
	bcs	.L986
	ldrb	ip, [r4, #48]	@ zero_extendqisi2
	tst	ip, #2
	beq	.L1006
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #56]
.L987:
	ldrh	r9, [r8, #10]
	orrs	r1, r3, r2
	lsl	r9, r9, #9
	beq	.L989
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
	bcc	.L989
	rsb	r3, r9, #0
	and	r3, r3, fp
	strd	r3, r10, [r4, #56]
	ldr	r1, [r4, #64]
	subs	r3, r5, r3
	mov	r5, r3
	sbc	r6, r6, r10
.L990:
	cmp	r1, #0
	beq	.L994
	b	.L993
.L966:
	ldr	r1, [r4, #64]
	mov	r2, #-1
	mov	r0, r4
	bl	fill_last_frag
	cmp	r0, #0
	beq	.L969
	mov	r7, r0
	b	.L965
.L967:
	cmp	r6, #-1
	it	eq
	cmpeq	r5, #-1
	bne	.L970
	mov	r5, r3
	ldr	r9, [r4, #8]
	ldr	fp, [r5], #4
	movs	r6, #2
	cmp	r9, #0
	beq	.L971
.L976:
	mov	r0, r9
	mov	r10, #0
.L974:
	mov	r1, r0
	str	r0, [sp]
	mov	r0, r4
	bl	get_fat
	cmp	r0, #1
	ldr	r1, [sp]
	add	r10, r10, #1
	bhi	.L972
.L980:
	movs	r7, #2
.L1029:
	strb	r7, [r4, #49]
.L965:
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1004:
	mov	r9, r0
	b	.L976
.L972:
	adds	r3, r0, #1
	bne	.L973
.L983:
	movs	r7, #1
	b	.L1029
.L973:
	adds	r1, r1, #1
	cmp	r1, r0
	beq	.L974
	adds	r6, r6, #2
	cmp	fp, r6
	itttt	cs
	movcs	r3, r5
	strcs	r10, [r3], #8
	strcs	r9, [r5, #4]
	movcs	r5, r3
	ldr	r3, [r8, #28]
	cmp	r3, r0
	bhi	.L1004
.L971:
	ldr	r3, [r4, #80]
	cmp	r6, fp
	str	r6, [r3]
	bhi	.L1005
	movs	r3, #0
	str	r3, [r5]
	b	.L965
.L970:
	ldrd	r9, r3, [r4, #16]
	cmp	r5, r9
	sbcs	r2, r6, r3
	itt	cc
	movcc	r9, r5
	movcc	r3, r6
	orrs	r2, r9, r3
	strd	r9, r3, [r4, #56]
	beq	.L965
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
	beq	.L980
	ubfx	r1, r9, #0, #9
	ldrh	r5, [r8, #10]
	cmp	r1, #0
	beq	.L965
	lsr	r2, r10, #9
	orr	r2, r2, r6, lsl #23
	subs	r5, r5, #1
	ands	r5, r5, r2
	add	r5, r5, r0
.L1037:
	ldr	r2, [r4, #68]
	cmp	r2, r5
	beq	.L965
	ldrsb	r3, [r4, #48]
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	cmp	r3, #0
	add	r6, r4, #84
	bge	.L1001
	ldr	r1, .L1038
	ldr	r3, [r1]
	adds	r3, r3, #1
	str	r3, [r1]
	movs	r3, #1
	mov	r1, r6
	bl	disk_write
	cmp	r0, #0
	bne	.L983
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L1001:
	ldrb	r0, [r8, #1]	@ zero_extendqisi2
	movs	r3, #1
	mov	r2, r5
	mov	r1, r6
	bl	disk_read
	cmp	r0, #0
	bne	.L983
	str	r5, [r4, #68]
	b	.L965
.L1006:
	mov	r5, r0
	mov	r6, r1
.L986:
	movs	r1, #0
	movs	r0, #0
	strd	r0, [r4, #56]
	orrs	r1, r5, r6
	bne	.L987
.L994:
	movs	r5, #0
.L988:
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
	beq	.L965
	b	.L1037
.L989:
	ldr	r1, [r4, #8]
	cbz	r1, .L991
	str	r1, [r4, #64]
.L993:
	mov	r10, #0
.L992:
	cmp	r9, r5
	sbcs	r0, r10, r6
	ldrd	r3, r2, [r4, #56]
	bcc	.L999
.L997:
	ldrd	r3, r2, [r4, #56]
	adds	r3, r3, r5
	adc	r2, r6, r2
	strd	r3, r2, [r4, #56]
	ubfx	r3, r5, #0, #9
	cmp	r3, #0
	beq	.L994
	mov	r0, r8
	bl	clust2sect
	cmp	r0, #0
	beq	.L980
	lsrs	r5, r5, #9
	orr	r5, r5, r6, lsl #23
	add	r5, r5, r0
	b	.L988
.L991:
	mov	r0, r4
	bl	create_chain
	cmp	r0, #1
	mov	r1, r0
	beq	.L980
	adds	r2, r0, #1
	beq	.L983
	str	r0, [r4, #8]
	str	r0, [r4, #64]
	b	.L990
.L999:
	subs	r5, r5, r9
	ldrb	lr, [r4, #48]	@ zero_extendqisi2
	sbc	r6, r6, #0
	adds	r3, r9, r3
	adc	r0, r2, #0
	tst	lr, #2
	strd	r3, r0, [r4, #56]
	beq	.L995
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
	cbnz	r0, .L998
	mov	r5, r0
	mov	r6, r0
	b	.L997
.L995:
	mov	r0, r4
	bl	get_fat
	mov	r1, r0
.L998:
	adds	r3, r1, #1
	beq	.L983
	cmp	r1, #1
	bls	.L980
	ldr	r3, [r8, #28]
	cmp	r3, r1
	bls	.L980
	str	r1, [r4, #64]
	b	.L992
.L1005:
	movs	r7, #17
	b	.L965
.L1039:
	.align	2
.L1038:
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
	beq	.L1047
	movs	r2, #0
	add	r1, sp, #12
	add	r0, sp, #4
	bl	find_volume
	cbnz	r0, .L1042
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
	cbz	r0, .L1043
	cmp	r0, #4
	bne	.L1042
.L1045:
	movs	r0, #5
.L1042:
	movs	r3, #0
	str	r3, [r4]
	b	.L1041
.L1043:
	ldrsb	r3, [r4, #75]
	cmp	r3, #0
	blt	.L1044
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bpl	.L1045
	ldrb	r0, [r5]	@ zero_extendqisi2
	cmp	r0, #4
	bne	.L1046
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
.L1044:
	ldrh	r3, [r5, #6]
	strh	r3, [r4, #4]	@ movhi
	movs	r1, #0
	mov	r0, r4
	bl	dir_sdi
	ldr	r3, .L1057
	ldr	r3, [r3]
	str	r3, [r4, #76]
	cmp	r0, #4
	mov	r3, #-1
	str	r3, [r4, #80]
	beq	.L1045
	cmp	r0, #0
	bne	.L1042
.L1041:
	addw	sp, sp, #1140
	@ sp needed
	pop	{r4, r5, pc}
.L1046:
	ldr	r1, [r4, #60]
	bl	ld_clust.isra.0
	str	r0, [r4, #8]
	b	.L1044
.L1047:
	movs	r0, #9
	b	.L1041
.L1058:
	.align	2
.L1057:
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
	cbnz	r0, .L1060
	str	r0, [r4]
.L1060:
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
	cbnz	r0, .L1062
	mov	r3, #-1
	str	r3, [r4, #80]
	cbnz	r6, .L1063
	mov	r1, r0
	mov	r0, r4
	bl	dir_sdi
	ldr	r3, .L1075
	ldr	r3, [r3]
	str	r3, [r4, #76]
	mov	r5, r0
.L1062:
	mov	r0, r5
	addw	sp, sp, #1132
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L1063:
	ldr	r3, [sp, #4]
	add	r2, sp, #8
	str	r2, [r3, #12]
	add	r2, sp, #520
	mov	r1, r0
	str	r2, [r3, #16]
	mov	r0, r4
	bl	dir_read
	cbz	r0, .L1064
	cmp	r0, #4
	bne	.L1069
.L1068:
	mov	r1, r6
	mov	r0, r4
	bl	get_fileinfo
	movs	r1, #0
	mov	r0, r4
	bl	dir_next
	cmp	r0, #4
	it	ne
	movne	r5, r0
	b	.L1062
.L1064:
	ldr	r2, [r4, #88]
	ldr	r3, [r4, #48]
	ldr	r0, .L1075+4
	ldr	r1, [r4, #60]
	ldr	r7, .L1075+4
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
.L1067:
	ldrb	r2, [r1], #1	@ zero_extendqisi2
	ldr	r0, [r4, #84]
	subs	r3, r3, #1
	eors	r2, r2, r0
	uxth	r3, r3
	muls	r2, r7, r2
	cmp	r3, ip
	str	r2, [r4, #84]
	bne	.L1067
	b	.L1068
.L1069:
	mov	r5, r0
	b	.L1062
.L1076:
	.align	2
.L1075:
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
	ldr	r2, .L1081
	ldr	r2, [r2]
	cmp	r0, r2
	mov	r0, #0
	bne	.L1078
	adds	r1, r1, #1
	bne	.L1079
.L1078:
	str	r0, [r3]
	movs	r0, #4
.L1079:
	bx	lr
.L1082:
	.align	2
.L1081:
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
	cbnz	r0, .L1084
	ldr	r3, .L1088
	ldr	r2, [r6]
	ldr	r3, [r3]
	cmp	r2, r3
	beq	.L1085
.L1087:
	movs	r4, #4
.L1086:
	movs	r1, #0
	mov	r0, r5
	bl	f_readdir
	b	.L1084
.L1085:
	ldr	r1, [r6, #4]
	mov	r0, r5
	bl	dir_sdi
	mov	r4, r0
	cmp	r0, #0
	bne	.L1086
	mov	r1, sp
	mov	r0, r5
	bl	f_readdir
	mov	r4, r0
	cmp	r0, #0
	bne	.L1086
	ldr	r2, [r5, #80]
	ldr	r3, [r6, #4]
	cmp	r2, r3
	bne	.L1087
	ldr	r2, [r5, #84]
	ldr	r3, [r6, #8]
	cmp	r2, r3
	bne	.L1087
.L1084:
	mov	r0, r4
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L1089:
	.align	2
.L1088:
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
	cbnz	r0, .L1091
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
	cbnz	r0, .L1091
	ldrsb	r3, [sp, #83]
	cmp	r3, #0
	blt	.L1093
	cbz	r5, .L1091
	mov	r1, r5
	add	r0, sp, #8
	bl	get_fileinfo
.L1091:
	mov	r0, r4
	addw	sp, sp, #1228
	@ sp needed
	pop	{r4, r5, pc}
.L1093:
	movs	r4, #6
	b	.L1091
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
	cbnz	r0, .L1098
	ldr	r4, [sp, #12]
	str	r4, [r6]
	ldrd	r3, r9, [r4, #24]
	sub	r7, r9, #2
	cmp	r3, r7
	bhi	.L1099
	str	r3, [r8]
.L1098:
	mov	r0, r5
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L1099:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L1100
	str	r4, [sp, #16]
	movs	r7, #2
	mov	r6, r0
.L1103:
	mov	r1, r7
	add	r0, sp, #16
	bl	get_fat
	adds	r3, r0, #1
	beq	.L1116
	cmp	r0, #1
	beq	.L1117
	cbnz	r0, .L1102
	adds	r6, r6, #1
.L1102:
	ldr	r3, [r4, #28]
	adds	r7, r7, #1
	cmp	r3, r7
	bhi	.L1103
.L1101:
	str	r6, [r8]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	str	r6, [r4, #24]
	orr	r3, r3, #1
	strb	r3, [r4, #4]
	b	.L1098
.L1100:
	cmp	r3, #4
	bne	.L1104
	ldr	r1, [r4, #48]
	mov	r9, r0
	mov	r6, r0
.L1109:
	cmp	r9, #0
	bne	.L1105
	mov	r0, r4
	add	r10, r1, #1
	bl	move_window
	cmp	r0, #0
	bne	.L1120
	mov	r1, r10
.L1105:
	add	r3, r4, r9
	ldrb	r3, [r3, #56]	@ zero_extendqisi2
	cmp	r7, #0
	beq	.L1101
	sub	r2, r7, #8
.L1108:
	lsls	r0, r3, #31
	add	r7, r7, #-1
	it	pl
	addpl	r6, r6, #1
	cmp	r7, r2
	lsr	r3, r3, #1
	beq	.L1107
	cmp	r7, #0
	bne	.L1108
.L1107:
	add	r9, r9, #1
	ubfx	r9, r9, #0, #9
	cmp	r7, #0
	bne	.L1109
	b	.L1101
.L1104:
	ldr	r1, [r4, #40]
	mov	r2, r0
	mov	r3, r0
	mov	r6, r0
.L1115:
	cbnz	r3, .L1110
	mov	r0, r4
	adds	r7, r1, #1
	bl	move_window
	cbnz	r0, .L1120
	add	r2, r4, #56
	mov	r1, r7
	mov	r3, #512
.L1110:
	ldrb	r0, [r4]	@ zero_extendqisi2
	cmp	r0, #2
	bne	.L1111
	ldrh	r0, [r2]	@ unaligned
	cbnz	r0, .L1112
	adds	r6, r6, #1
.L1112:
	adds	r2, r2, #2
	subs	r3, r3, #2
.L1129:
	subs	r9, r9, #1
	uxth	r3, r3
	bne	.L1115
	b	.L1101
.L1111:
	mov	r0, r2
	bl	ld_dword
	bics	r0, r0, #-268435456
	it	eq
	addeq	r6, r6, #1
	adds	r2, r2, #4
	subs	r3, r3, #4
	b	.L1129
.L1116:
	movs	r5, #1
	b	.L1101
.L1117:
	movs	r5, #2
	b	.L1101
.L1120:
	mov	r5, r0
	b	.L1101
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
	bne	.L1131
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L1131
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	lsls	r1, r3, #30
	bpl	.L1144
	ldrd	r3, r2, [r4, #56]
	ldrd	r0, r1, [r4, #16]
	cmp	r3, r0
	sbcs	r1, r2, r1
	bcs	.L1131
	orrs	r3, r3, r2
	bne	.L1133
	ldr	r1, [r4, #8]
	mov	r2, r5
	mov	r0, r4
	bl	remove_chain
	str	r5, [r4, #8]
.L1134:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
	cbz	r0, .L1141
	b	.L1137
.L1133:
	ldr	r1, [r4, #64]
	mov	r0, r4
	bl	get_fat
	adds	r2, r0, #1
	mov	r1, r0
	beq	.L1135
	cmp	r0, #1
	bne	.L1136
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
	movs	r0, #2
.L1137:
	strb	r0, [r4, #49]
	mov	r5, r0
	b	.L1131
.L1136:
	ldr	r3, [sp, #4]
	ldr	r3, [r3, #28]
	cmp	r3, r0
	bls	.L1145
	ldr	r2, [r4, #64]
	mov	r0, r4
	bl	remove_chain
	b	.L1134
.L1135:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L1140:
	movs	r0, #1
	b	.L1137
.L1145:
	ldrd	r2, [r4, #56]
	strd	r2, [r4, #16]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	orr	r3, r3, #64
	strb	r3, [r4, #48]
.L1141:
	lsls	r3, r3, #24
	bpl	.L1131
	ldr	r2, .L1146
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
	bne	.L1140
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r3, r3, #127
	strb	r3, [r4, #48]
.L1131:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L1144:
	movs	r5, #7
	b	.L1131
.L1147:
	.align	2
.L1146:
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
	cbnz	r0, .L1149
	add	r3, sp, #256
	str	r3, [r5, #12]
	add	r3, sp, #768
	str	r3, [r5, #16]
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	ldr	r4, .L1173
	cbnz	r3, .L1150
	ldr	r3, .L1173+4
	ldr	r2, [r4, #8]
	ldr	r3, [r3]
	cmp	r2, r3
	bne	.L1150
	ldr	r3, [r4]
	cmp	r5, r3
	bne	.L1150
	ldrh	r2, [r4, #4]
	ldrh	r3, [r5, #6]
	cmp	r2, r3
	beq	.L1151
.L1150:
	ldr	r0, .L1173
	movs	r2, #28
	movs	r1, #0
	bl	memset
	ldrh	r3, [r5, #6]
	str	r5, [r4]
	strh	r3, [r4, #4]	@ movhi
.L1151:
	ldr	r6, [sp, #4]
	movs	r3, #1
	movs	r2, #0
	mov	r1, r6
	add	r0, sp, #64
	strb	r3, [r4, #6]
	bl	follow_path_near
	cmp	r0, #1
	bls	.L1152
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	movs	r2, #0
	cmp	r3, #2
	strb	r2, [r4, #6]
	beq	.L1153
.L1149:
	addw	sp, sp, #1380
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L1153:
	mov	r1, r6
	add	r0, sp, #64
	bl	follow_path_near
.L1152:
	movs	r3, #0
	strb	r3, [r4, #6]
	cmp	r0, #0
	bne	.L1149
	ldrsb	r3, [sp, #139]
	cmp	r3, #0
	blt	.L1163
	ldrb	r7, [sp, #70]	@ zero_extendqisi2
	lsls	r3, r7, #31
	bpl	.L1154
.L1159:
	movs	r0, #7
	b	.L1149
.L1154:
	ldrb	r0, [r5]	@ zero_extendqisi2
	str	r5, [sp, #16]
	cmp	r0, #4
	and	r7, r7, #16
	bne	.L1155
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
	cbnz	r7, .L1156
.L1157:
	add	r0, sp, #64
	bl	dir_remove
	cmp	r0, #0
	bne	.L1149
	cbnz	r6, .L1160
.L1162:
	mov	r0, r5
	bl	sync_fs
	cmp	r0, #0
	bne	.L1149
	ldr	r3, .L1173+4
	ldr	r3, [r3]
	str	r3, [r4, #8]
	b	.L1149
.L1155:
	ldr	r1, [sp, #124]
	bl	ld_clust.isra.0
	mov	r6, r0
	cmp	r7, #0
	beq	.L1157
	str	r5, [sp, #160]
	str	r0, [sp, #168]
.L1158:
	movs	r1, #0
	add	r0, sp, #160
	bl	dir_sdi
	cmp	r0, #0
	bne	.L1149
	mov	r1, r0
	add	r0, sp, #160
	bl	dir_read
	cmp	r0, #0
	beq	.L1159
	cmp	r0, #4
	bne	.L1149
	b	.L1157
.L1156:
	strd	r0, r1, [sp, #176]
	str	r5, [sp, #160]
	str	r6, [sp, #168]
	strb	r3, [sp, #167]
	b	.L1158
.L1160:
	mov	r2, r0
	mov	r1, r6
	add	r0, sp, #16
	bl	remove_chain
	cmp	r0, #0
	bne	.L1149
	b	.L1162
.L1163:
	movs	r0, #6
	b	.L1149
.L1174:
	.align	2
.L1173:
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
	bne	.L1191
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
	beq	.L1188
	cmp	r0, #4
	bne	.L1191
	mov	r1, r7
	add	r0, sp, #16
	bl	create_chain
	ldrh	r3, [r5, #10]
	lsls	r3, r3, #9
	strd	r3, r7, [sp, #32]
	mov	r6, r0
	cbz	r0, .L1189
	cmp	r0, #1
	beq	.L1190
	adds	r3, r0, #1
	bne	.L1178
	bl	get_fattime
	movs	r4, #1
.L1179:
	movs	r2, #0
	mov	r1, r6
	add	r0, sp, #16
	bl	remove_chain
	b	.L1191
.L1189:
	movs	r4, #7
.L1177:
	bl	get_fattime
	b	.L1179
.L1190:
	movs	r4, #2
	b	.L1177
.L1178:
	mov	r0, r5
	bl	sync_window
	mov	r4, r0
	bl	get_fattime
	mov	r7, r0
	cmp	r4, #0
	bne	.L1179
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
	beq	.L1180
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
	mov	r2, r6
	mov	r1, r8
	mov	r0, r5
	add	r4, r5, #88
	bl	st_clust
	movs	r2, #32
	mov	r0, r4
	bl	memcpy
	ldrb	r1, [r5]	@ zero_extendqisi2
	ldr	r2, [sp, #24]
	strb	r9, [r5, #89]
	cmp	r1, #3
	bne	.L1181
	ldr	r1, [r5, #44]
	cmp	r1, r2
	it	eq
	moveq	r2, #0
.L1181:
	mov	r1, r4
	mov	r0, r5
	bl	st_clust
.L1180:
	ldrh	r9, [r5, #10]
	add	r9, r9, r10
.L1182:
	cmp	r10, r9
	bne	.L1183
	add	r0, sp, #16
	bl	dir_register
	mov	r4, r0
	cmp	r0, #0
	bne	.L1179
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L1185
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
	cbnz	r0, .L1191
.L1186:
	mov	r0, r5
	bl	sync_fs
	mov	r4, r0
.L1191:
	mov	r0, r4
	addw	sp, sp, #1236
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1183:
	mov	r3, #1
	str	r10, [r5, #52]
	strb	r3, [r5, #3]
	mov	r0, r5
	bl	sync_window
	add	fp, r10, #1
	mov	r4, r0
	cmp	r0, #0
	bne	.L1179
	mov	r1, r0
	mov	r2, #512
	mov	r0, r8
	bl	memset
	mov	r10, fp
	b	.L1182
.L1185:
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
	b	.L1186
.L1188:
	movs	r4, #8
	b	.L1191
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
	cbnz	r0, .L1200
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
	cbnz	r0, .L1200
	ldrb	r5, [sp, #155]	@ zero_extendqisi2
	ands	r5, r5, #160
	bne	.L1210
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r6, [sp]
	cmp	r3, #4
	bne	.L1201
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
	bne	.L1202
	ldr	r2, [sp, #184]
	ldr	r3, [sp, #88]
	cmp	r2, r3
	beq	.L1203
.L1205:
	movs	r0, #8
.L1200:
	addw	sp, sp, #1396
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L1203:
	ldr	r2, [sp, #224]
	ldr	r3, [sp, #128]
	cmp	r2, r3
	bne	.L1205
.L1204:
	add	r0, sp, #176
	bl	dir_register
	cmp	r0, #0
	bne	.L1200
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
	bne	.L1200
.L1206:
	add	r0, sp, #80
	bl	dir_remove
	cmp	r0, #0
	bne	.L1200
	mov	r0, r4
	bl	sync_fs
	b	.L1200
.L1202:
	cmp	r0, #4
	bne	.L1200
	b	.L1204
.L1201:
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
	bne	.L1207
	ldr	r2, [sp, #184]
	ldr	r3, [sp, #88]
	cmp	r2, r3
	bne	.L1205
	ldr	r2, [sp, #224]
	ldr	r3, [sp, #128]
	cmp	r2, r3
	bne	.L1205
.L1208:
	add	r0, sp, #176
	bl	dir_register
	cmp	r0, #0
	bne	.L1200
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
	bpl	.L1206
	ldr	r2, [sp, #88]
	ldr	r3, [sp, #184]
	cmp	r2, r3
	beq	.L1206
	mov	r1, r5
	ldrb	r0, [r4]	@ zero_extendqisi2
	bl	ld_clust.isra.0
	mov	r1, r0
	mov	r0, r4
	bl	clust2sect
	mov	r1, r0
	cbz	r0, .L1211
	mov	r0, r4
	bl	move_window
	cmp	r0, #0
	bne	.L1200
	ldrb	r3, [r4, #89]	@ zero_extendqisi2
	cmp	r3, #46
	bne	.L1206
	ldr	r2, [sp, #184]
	add	r1, r4, #88
	mov	r0, r4
	bl	st_clust
	strb	r6, [r4, #3]
	b	.L1206
.L1207:
	cmp	r0, #4
	bne	.L1200
	b	.L1208
.L1210:
	movs	r0, #6
	b	.L1200
.L1211:
	movs	r0, #2
	b	.L1200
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
	bne	.L1216
	cbz	r5, .L1218
	ldr	r8, [sp, #12]
	str	r0, [sp, #24]
	mov	r1, r0
	add	r0, sp, #16
	str	r8, [sp, #16]
	bl	dir_sdi
	cmp	r0, #0
	bne	.L1220
	movs	r1, #1
	add	r0, sp, #16
	bl	dir_read
	cmp	r0, #0
	bne	.L1220
	ldrb	r3, [r8]	@ zero_extendqisi2
	ldr	r6, [sp, #76]
	cmp	r3, #4
	bne	.L1221
	add	r9, r6, #2
	mov	r8, r4
.L1222:
	ldrb	r2, [r6, #1]	@ zero_extendqisi2
	uxth	r3, r8
	cmp	r2, r3
	bhi	.L1224
	movs	r3, #0
	strb	r3, [r5, r8]
.L1218:
	cbz	r7, .L1216
	ldr	r5, [sp, #12]
	ldr	r1, [r5, #36]
	mov	r0, r5
	bl	move_window
	cmp	r0, #0
	bne	.L1232
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L1233
	cmp	r3, #4
	ite	eq
	moveq	r0, #100
	movne	r0, #39
.L1230:
	adds	r5, r5, #56
	add	r0, r0, r5
	bl	ld_dword
	str	r0, [r7]
.L1216:
	mov	r0, r4
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L1224:
	ldrh	r0, [r9], #2	@ unaligned
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	it	eq
	moveq	r0, #63
	strb	r0, [r5, r8]
	add	r8, r8, #1
	b	.L1222
.L1221:
	subs	r3, r6, #1
	subs	r2, r5, #1
	adds	r6, r6, #10
.L1225:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	strb	r1, [r2, #1]!
	cmp	r6, r3
	bne	.L1225
	add	r2, r5, #12
	movs	r3, #11
	movs	r0, #0
.L1227:
	strb	r0, [r2, #-1]!
	cmp	r3, #0
	beq	.L1218
	subs	r3, r3, #1
	uxth	r3, r3
	ldrb	r1, [r5, r3]	@ zero_extendqisi2
	cmp	r1, #32
	beq	.L1227
	b	.L1218
.L1220:
	cmp	r0, #4
	bne	.L1232
	movs	r3, #0
	strb	r3, [r5]
	b	.L1218
.L1233:
	movs	r0, #67
	b	.L1230
.L1232:
	mov	r4, r0
	b	.L1216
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
	bne	.L1273
	ldr	r6, [sp, #12]
	ldr	r7, [sp, #4]
	str	r6, [sp, #40]
.L1249:
	uxth	r2, r0
	uxtah	r3, r7, r0
	ldrb	r2, [r7, r2]	@ zero_extendqisi2
	cmp	r2, #31
	mov	r5, r0
	add	r0, r0, #1
	bhi	.L1249
	ldrb	r2, [r6]	@ zero_extendqisi2
	cmp	r2, #4
	uxth	r5, r5
	bne	.L1251
	add	r8, sp, #16
	movs	r4, #0
.L1252:
	uxth	r3, r4
	cmp	r5, r3
	bhi	.L1256
	lsls	r3, r3, #1
	uxth	r5, r3
.L1257:
	movs	r1, #0
	add	r0, sp, #40
	str	r1, [sp, #48]
	bl	dir_sdi
	mov	r4, r0
	cbnz	r0, .L1273
	movs	r1, #1
	add	r0, sp, #40
	bl	dir_read
	cmp	r0, #0
	bne	.L1266
	ldrb	r3, [r6]	@ zero_extendqisi2
	ldr	r0, [sp, #100]
	cmp	r3, #4
	bne	.L1267
	lsrs	r3, r5, #1
	strb	r3, [r0, #1]
	mov	r2, r5
	add	r1, sp, #16
	adds	r0, r0, #2
.L1302:
	bl	memcpy
	b	.L1303
.L1256:
	ldrb	r0, [r7, r4]	@ zero_extendqisi2
	movs	r1, #1
	bl	ff_convert
	cbz	r0, .L1253
	ldr	r2, .L1304
.L1254:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cbz	r3, .L1255
	cmp	r0, r3
	bne	.L1254
.L1253:
	movs	r4, #6
.L1273:
	mov	r0, r4
	add	sp, sp, #136
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L1255:
	cmp	r4, #11
	add	r8, r8, #2
	beq	.L1253
	strb	r0, [r8, #-2]
	lsrs	r0, r0, #8
	strb	r0, [r8, #-1]
	adds	r4, r4, #1
	b	.L1252
.L1258:
	subs	r5, r5, #1
	uxth	r5, r5
.L1251:
	cmp	r5, #0
	beq	.L1257
	ldrb	r2, [r3, #-1]!	@ zero_extendqisi2
	cmp	r2, #32
	beq	.L1258
	movs	r4, #0
	strb	r4, [sp, #16]
	add	r8, r7, r5
.L1265:
	movs	r1, #1
	ldrb	r0, [r7], #1	@ zero_extendqisi2
	bl	ff_convert
	bl	ff_wtoupper
	movs	r1, #0
	bl	ff_convert
	cmp	r0, #0
	beq	.L1253
	ldr	r2, .L1304
.L1261:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cbz	r3, .L1260
	cmp	r3, r0
	bne	.L1261
	b	.L1253
.L1260:
	cmp	r0, #255
	bls	.L1262
	cmp	r4, #9
	bhi	.L1253
	add	r2, r4, #136
	adds	r3, r4, #1
	add	r4, sp, r2
	lsrs	r2, r0, #8
	uxth	r3, r3
	strb	r2, [r4, #-120]
	b	.L1264
.L1262:
	cmp	r4, #11
	beq	.L1253
	mov	r3, r4
.L1264:
	adds	r4, r3, #1
	adds	r3, r3, #136
	add	r3, sp, r3
	cmp	r7, r8
	uxth	r4, r4
	strb	r0, [r3, #-120]
	bne	.L1265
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
	bne	.L1257
	b	.L1253
.L1267:
	cbz	r5, .L1269
	movs	r2, #11
	add	r1, sp, #16
	b	.L1302
.L1269:
	movs	r3, #229
	strb	r3, [r0]
.L1303:
	movs	r3, #1
	strb	r3, [r6, #3]
	mov	r0, r6
	bl	sync_fs
.L1272:
	mov	r4, r0
	b	.L1273
.L1266:
	cmp	r0, #4
	bne	.L1272
	cmp	r5, #0
	beq	.L1273
	movs	r1, #1
	add	r0, sp, #40
	bl	dir_alloc
	mov	r4, r0
	cmp	r0, #0
	bne	.L1273
	ldr	r7, [sp, #100]
	mov	r1, r0
	movs	r2, #32
	mov	r0, r7
	bl	memset
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L1270
	movs	r3, #131
	strb	r3, [r7]
	lsrs	r3, r5, #1
	strb	r3, [r7, #1]
	mov	r2, r5
	add	r1, sp, #16
	adds	r0, r7, #2
	b	.L1302
.L1270:
	movs	r3, #8
	strb	r3, [r7, #11]
	movs	r2, #11
	add	r1, sp, #16
	mov	r0, r7
	b	.L1302
.L1305:
	.align	2
.L1304:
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
	bne	.L1335
	ldrb	r6, [r7, #49]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L1335
	orrs	r3, r9, r10
	bne	.L1308
.L1331:
	movs	r6, #7
	b	.L1335
.L1308:
	ldrd	r3, r2, [r7, #16]
	orrs	r3, r3, r2
	bne	.L1331
	ldrb	r3, [r7, #48]	@ zero_extendqisi2
	lsls	r1, r3, #30
	bpl	.L1331
	ldr	r4, [sp, #20]
	ldrb	r5, [r4]	@ zero_extendqisi2
	cmp	r5, #4
	beq	.L1310
	mov	r3, #-1
	cmp	r3, r9
	sbcs	r3, r6, r10
	bcc	.L1331
.L1310:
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
	bls	.L1324
	ldr	r2, [r4, #28]
	cmp	r2, r3
	it	ls
	movls	r3, #2
.L1311:
	cmp	r5, #4
	bne	.L1325
	mov	r2, r8
	mov	r1, r3
	mov	r0, r4
	bl	find_bitmap
	mov	r5, r0
	cmp	r0, #0
	beq	.L1331
	adds	r2, r0, #1
	beq	.L1329
	cmp	fp, #0
	beq	.L1345
	mov	r1, r0
	movs	r3, #1
	mov	r2, r8
	mov	r0, r4
	bl	change_bitmap
	cmp	r0, #0
	bne	.L1333
	add	r0, r8, #-1
	add	r0, r0, r5
.L1314:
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
	bhi	.L1335
	sub	r3, r3, r8
	str	r3, [r4, #24]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r4, #4]
	b	.L1335
.L1324:
	movs	r3, #2
	b	.L1311
.L1325:
	mov	r5, r3
	mov	r1, r3
	movs	r2, #0
.L1312:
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
	beq	.L1328
	adds	r3, r0, #1
	beq	.L1329
	ldr	r3, [sp, #8]
	cbnz	r0, .L1330
	ldr	r2, [sp, #12]
	adds	r2, r2, #1
	cmp	r8, r2
	bne	.L1317
	cmp	fp, #0
	bne	.L1334
.L1345:
	subs	r5, r5, #1
	str	r5, [r4, #20]
.L1335:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1330:
	mov	r5, r1
	movs	r2, #0
.L1317:
	cmp	r1, r3
	bne	.L1312
	b	.L1331
.L1320:
	cmp	fp, #1
	ite	ne
	addne	r2, r1, #1
	moveq	r2, #-1
	mov	r0, r4
	str	r1, [sp, #4]
	bl	put_fat
	cbnz	r0, .L1333
	ldr	r1, [sp, #4]
	add	fp, fp, #-1
	mov	r0, r1
	adds	r1, r1, #1
.L1322:
	cmp	fp, #0
	bne	.L1320
	b	.L1314
.L1334:
	mov	r1, r5
	mov	fp, r8
	b	.L1322
.L1333:
	mov	r6, r0
	b	.L1335
.L1328:
	movs	r6, #2
	b	.L1335
.L1329:
	movs	r6, #1
	b	.L1335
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
	blt	.L1445
	ldr	r3, .L1514
	ldr	r3, [r3, r0, lsl #2]
	cbz	r3, .L1348
	movs	r2, #0
	strb	r2, [r3]
.L1348:
	uxtb	r3, r0
	mov	r0, r3
	str	r3, [sp, #4]
	bl	disk_initialize
	lsls	r2, r0, #31
	bmi	.L1446
	lsls	r3, r0, #29
	bmi	.L1447
	ldr	r0, [sp, #4]
	add	r2, sp, #76
	movs	r1, #3
	bl	disk_ioctl
	cbnz	r0, .L1349
	ldr	r2, [sp, #76]
	subs	r3, r2, #1
	cmp	r3, #32768
	bcs	.L1349
	tst	r2, r3
	beq	.L1350
.L1349:
	movs	r3, #1
	str	r3, [sp, #76]
.L1350:
	cbz	r7, .L1351
	ldr	r3, .L1514+4
	sub	r2, r7, #512
	cmp	r2, r3
	bls	.L1352
.L1353:
	movs	r0, #19
.L1508:
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L1352:
	subs	r3, r7, #1
	tst	r3, r7
	bne	.L1353
.L1351:
	lsrs	r3, r5, #9
	str	r3, [sp, #24]
	ands	r3, r5, #65024
	str	r3, [sp, #12]
	bne	.L1354
.L1357:
	movs	r0, #14
	b	.L1508
.L1354:
	ldr	r0, [sp, #4]
	add	r2, sp, #80
	movs	r1, #1
	bl	disk_ioctl
	cbz	r0, .L1355
.L1376:
	movs	r0, #1
	b	.L1508
.L1355:
	ands	r3, r6, #8
	ldr	r1, [sp, #80]
	str	r3, [sp, #20]
	bne	.L1448
	cmp	r1, #62
	bls	.L1357
	movs	r3, #63
	str	r3, [sp, #8]
.L1356:
	ldr	r3, [sp, #8]
	subs	r3, r1, r3
	cmp	r3, #127
	str	r3, [sp, #80]
	bls	.L1357
	lsls	r0, r6, #29
	lsr	r5, r7, #9
	bpl	.L1358
	and	r2, r6, #7
	cmp	r2, #4
	beq	.L1359
	cmp	r3, #67108864
	bcs	.L1360
	cmp	r7, #66048
	bcs	.L1361
.L1362:
	ands	r0, r6, #2
	beq	.L1363
	and	r2, r6, #7
	cmp	r2, #2
	beq	.L1449
	and	r6, r6, #1
	rsb	r6, r6, #3
	uxtb	r6, r6
.L1364:
	ldr	r2, [sp, #76]
	cmp	r6, #3
	add	ip, r2, #-1
	rsb	fp, r2, #0
	beq	.L1410
.L1411:
	cmp	r5, #0
	bne	.L1462
	ldr	lr, .L1514+16
	lsrs	r7, r3, #12
	mov	r2, r5
	movs	r1, #1
.L1417:
	uxth	r6, r2
	ldrh	r6, [lr, r6, lsl #1]
	cbz	r6, .L1416
	cmp	r6, r7
	add	r2, r2, #1
	bls	.L1418
.L1416:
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
	b	.L1415
.L1448:
	str	r0, [sp, #8]
	b	.L1356
.L1358:
	cmp	r7, #66048
	bcc	.L1362
	b	.L1353
.L1363:
	lsls	r2, r6, #31
	bpl	.L1353
	movs	r6, #2
	b	.L1364
.L1361:
	cmp	r3, #4096
	bcc	.L1357
.L1365:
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
	bcs	.L1357
	subs	r1, r1, r2
	udiv	r3, r1, r5
	sub	r2, r3, #16
	str	r3, [sp, #48]
	ldr	r3, .L1514+8
	cmp	r2, r3
	bhi	.L1357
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
.L1378:
	cmp	r8, #0
	beq	.L1366
	cmp	r8, #1
	beq	.L1367
	add	r2, r10, r7
	uxth	r6, r2
	mov	r3, r7
	mov	r8, #0
	b	.L1369
.L1360:
	cmp	r7, #512
	it	cc
	movcc	r5, #256
	b	.L1365
.L1359:
	cmp	r3, #4096
	bcc	.L1357
	cmp	r7, #512
	bcs	.L1365
	cmp	r3, #524288
	bcc	.L1450
	cmp	r3, #67108864
	ite	cc
	movcc	r5, #64
	movcs	r5, #256
	b	.L1365
.L1450:
	movs	r5, #8
	b	.L1365
.L1366:
	mov	r0, r10
	bl	ff_wtoupper
	add	r6, r10, #1
	cmp	r10, r0
	mov	r3, r0
	uxth	r6, r6
	bne	.L1369
	movs	r7, #1
.L1370:
	cmp	r6, #0
	bne	.L1371
.L1373:
	cmp	r7, #127
	bhi	.L1452
.L1367:
	subs	r7, r7, #1
	uxth	r7, r7
	add	r6, r10, #1
	subs	r8, r7, #0
	uxth	r6, r6
	it	ne
	movne	r8, #1
	mov	r3, r10
.L1369:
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
	cbz	r6, .L1374
	ldr	r3, [sp, #12]
	cmp	r3, fp
	bne	.L1375
.L1374:
	ldr	r1, .L1514+12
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
	bne	.L1376
	cbz	r6, .L1377
	ldr	r3, [sp, #40]
	add	r3, r3, fp
	str	r3, [sp, #40]
	mov	fp, r0
.L1375:
	mov	r10, r6
	b	.L1378
.L1515:
	.align	2
.L1514:
	.word	FatFs
	.word	16776704
	.word	2147483629
	.word	WriteCnt
	.word	cst.0
.L1371:
	mov	r0, r6
	str	r3, [sp, #64]
	bl	ff_wtoupper
	cmp	r0, r6
	ldr	r3, [sp, #64]
	bne	.L1373
	adds	r7, r7, #1
	adds	r6, r6, #1
	uxth	r7, r7
	uxth	r6, r6
	b	.L1370
.L1452:
	mov	r6, r3
	mov	r8, #2
	movw	r3, #65535
	b	.L1369
.L1377:
	ldr	r2, [sp, #36]
	ldr	r3, [sp, #60]
	ldr	r10, .L1516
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
.L1385:
	ldr	r2, [sp, #12]
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r3, #0
.L1379:
	cmp	r7, #7
	bls	.L1453
	ldr	r2, [sp, #12]
	cmp	r2, r3
	bne	.L1381
.L1453:
	movs	r2, #1
	adds	r0, r4, r3
	b	.L1382
.L1381:
	strb	fp, [r4, r3]
	subs	r7, r7, #8
	adds	r3, r3, #1
	b	.L1379
.L1384:
	ldrb	r1, [r0]	@ zero_extendqisi2
	orrs	r1, r1, r2
	lsls	r2, r2, #1
	strb	r1, [r0]
	uxtb	r2, r2
	subs	r7, r7, #1
.L1382:
	cbz	r7, .L1383
	ldr	r1, [sp, #12]
	cmp	r1, r3
	bhi	.L1384
.L1383:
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
	bne	.L1376
	subs	r6, r6, r8
	add	r9, r9, r8
	bne	.L1385
	ldr	r7, [sp, #52]
	ldr	fp, .L1516
	mov	r8, r6
	mov	r9, r6
.L1393:
	ldr	r2, [sp, #12]
	movs	r1, #0
	mov	r0, r4
	bl	memset
	cmp	r6, #0
	bne	.L1454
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
	movs	r2, #8
.L1386:
	mov	r10, r8
	b	.L1388
.L1390:
	cmp	r9, #1
	add	r6, r6, #1
	add	r0, r4, r2
	ite	ne
	movne	r1, r6
	moveq	r1, #-1
	bl	st_dword
	adds	r2, r2, #4
	uxth	r2, r2
	add	r9, r9, #-1
.L1388:
	cmp	r9, #0
	beq	.L1389
.L1392:
	ldr	r3, [sp, #12]
	cmp	r2, r3
	bcc	.L1390
.L1391:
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
	bne	.L1376
	ldr	r3, [sp, #28]
	subs	r7, r7, r10
	add	r3, r3, r10
	str	r3, [sp, #28]
	bne	.L1393
	ldr	r2, [sp, #12]
	ldr	r6, .L1516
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
.L1394:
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
	bne	.L1376
	mov	r2, #512
	mov	r0, r4
	bl	memset
	subs	r10, r10, r7
	add	r8, r8, r7
	bne	.L1394
	ldr	r7, [sp, #8]
	movs	r3, #2
.L1512:
	mov	r2, #512
	movs	r1, #0
	mov	r0, r4
	str	r3, [sp, #44]
	bl	memset
	ldr	r1, .L1516+4
	movs	r2, #11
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
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #8]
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
.L1395:
	lsrs	r8, r8, #1
	bne	.L1396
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
.L1400:
	sub	r3, r8, #106
	uxth	r3, r3
	cmp	r3, #1
	bhi	.L1397
	add	r8, r8, #1
	b	.L1400
.L1454:
	movs	r2, #0
	b	.L1386
.L1389:
	cmp	r8, #2
	bhi	.L1391
	add	r3, sp, #96
	add	r10, r3, r10, lsl #2
	add	r8, r8, #1
	ldr	r9, [r10, #-12]
	uxth	r8, r8
	cmp	r9, #0
	beq	.L1391
	ldr	r3, [sp, #12]
	cmp	r2, r3
	bcs	.L1391
	mov	r10, r8
	b	.L1392
.L1459:
	movs	r3, #1
	b	.L1512
.L1396:
	adds	r3, r3, #1
	uxtb	r3, r3
	b	.L1395
.L1397:
	cmp	r8, #112
	beq	.L1458
	ldrb	r3, [r4, r8]	@ zero_extendqisi2
	add	r8, r8, #1
	cmp	r8, #512
	add	r6, r3, r6, ror #1
	bne	.L1400
	ldr	fp, .L1516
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
	bne	.L1376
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
.L1401:
	ldr	r3, [sp, #36]
	str	r4, [sp, #12]
.L1402:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	add	r6, r2, r6, ror #1
	ldr	r2, [sp, #24]
	cmp	r2, r3
	bne	.L1402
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
	bne	.L1376
	cmp	r8, r7
	beq	.L1403
	mov	r9, r8
	b	.L1401
.L1458:
	mov	r8, #113
	b	.L1400
.L1403:
	mov	r2, #512
	mov	r0, r4
	bl	memset
	ldr	r7, .L1516
	add	r9, r9, #3
.L1404:
	ldr	r3, [sp, #36]
.L1405:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	add	r6, r2, r6, ror #1
	ldr	r2, [sp, #24]
	cmp	r2, r3
	bne	.L1405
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
	bne	.L1376
	cmp	fp, r9
	beq	.L1406
	mov	r8, fp
	b	.L1404
.L1406:
	add	r2, r4, #512
.L1407:
	ldr	r0, [sp, #12]
	mov	r1, r6
	bl	st_dword
	ldr	r3, [sp, #12]
	adds	r3, r3, #4
	cmp	r2, r3
	str	r3, [sp, #12]
	bne	.L1407
	ldr	r2, .L1516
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
	bne	.L1376
	ldr	r3, [sp, #44]
	cmp	r3, #1
	bne	.L1459
	movs	r5, #7
.L1409:
	ldr	r3, [sp, #20]
	cmp	r3, #0
	beq	.L1442
.L1443:
	movs	r2, #0
	ldr	r0, [sp, #4]
	mov	r1, r2
	bl	disk_ioctl
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	b	.L1508
.L1449:
	movs	r6, #3
	b	.L1364
.L1517:
	.align	2
.L1516:
	.word	WriteCnt
	.word	.LC0
.L1410:
	cmp	r5, #0
	bne	.L1460
.L1429:
	ldr	r7, .L1518
	lsrs	r6, r3, #17
	movs	r1, #0
	movs	r5, #1
.L1413:
	uxth	r2, r1
	ldrh	r2, [r7, r2, lsl #1]
	cbz	r2, .L1412
	cmp	r2, r6
	add	r1, r1, #1
	bls	.L1414
	movs	r2, #0
.L1412:
	udiv	r1, r3, r5
	ldr	r7, .L1518+4
	lsls	r6, r1, #2
	sub	r1, r1, #65280
	subs	r1, r1, #246
	addw	r6, r6, #519
	cmp	r1, r7
	lsr	r6, r6, #9
	bhi	.L1357
	movs	r1, #0
	str	r1, [sp, #16]
	mov	r10, #32
	movs	r7, #3
.L1415:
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
	bcc	.L1357
	ldr	r1, [sp, #16]
	sub	r8, r3, r1
	sub	r8, r8, r10
	cmp	r7, #3
	sub	r8, r8, r6
	udiv	r8, r8, r5
	bne	.L1423
	movw	r1, #65525
	cmp	r8, r1
	bhi	.L1424
	cmp	r2, #0
	bne	.L1357
	cmp	r5, #1
	bls	.L1357
	lsrs	r5, r5, #1
.L1460:
	mov	r2, r5
	b	.L1412
.L1414:
	lsls	r5, r5, #1
	b	.L1413
.L1463:
	mov	r5, r1
	b	.L1411
.L1418:
	lsls	r1, r1, #1
	b	.L1417
.L1462:
	mov	r1, r5
	b	.L1416
.L1423:
	cmp	r7, #2
	bne	.L1426
	movw	r1, #65525
	cmp	r8, r1
	bls	.L1427
	cbnz	r2, .L1428
	lsls	r1, r5, #1
	cmp	r1, #64
	bls	.L1463
	cmp	r0, #0
	bne	.L1429
	cmp	r1, #128
	bhi	.L1357
	mov	r5, r1
	b	.L1416
.L1428:
	cmp	r0, #0
	beq	.L1357
	mov	r5, r2
	b	.L1412
.L1427:
	movw	r1, #4085
	cmp	r8, r1
	bhi	.L1424
	cmp	r2, #0
	bne	.L1357
	lsls	r5, r5, #1
	cmp	r5, #128
	bls	.L1411
	b	.L1357
.L1426:
	movw	r3, #4085
	cmp	r8, r3
	bhi	.L1357
	movs	r7, #1
.L1424:
	mov	r2, #512
	movs	r1, #0
	mov	r0, r4
	bl	memset
	ldr	r1, .L1518+8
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
	bcs	.L1430
	strb	r1, [r4, #19]
	ubfx	r1, r1, #8, #8
	strb	r1, [r4, #20]
.L1431:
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
	bne	.L1432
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
	ldr	r1, .L1518+12
	strb	r10, [r4, #45]
	movs	r3, #41
	strb	r10, [r4, #46]
	strb	r10, [r4, #47]
	strb	r10, [r4, #49]
	strb	r10, [r4, #51]
	strb	r3, [r4, #66]
	movs	r2, #19
	add	r0, r4, #71
.L1513:
	bl	memcpy
	ldr	fp, .L1518+24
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
	bne	.L1376
	cmp	r7, #3
	beq	.L1434
	mov	r1, r0
	ldr	r2, [sp, #12]
	mov	r0, r4
	bl	memset
	cmp	r7, #1
	ldr	r1, .L1518+16
	mov	r0, r4
	it	ne
	mvnne	r1, #7
	bl	st_dword
.L1437:
	ldr	r8, .L1518+24
.L1438:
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
	bne	.L1376
	mov	r2, #512
	mov	r0, r4
	bl	memset
	subs	r6, r6, r10
	add	r9, r9, r10
	bne	.L1438
	ldr	r3, [sp, #16]
	cmp	r7, #3
	it	ne
	movne	r5, r3
.L1440:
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
	bne	.L1376
	subs	r5, r5, r6
	add	r9, r9, r6
	bne	.L1440
	cmp	r7, #3
	bne	.L1511
	movs	r5, #12
	b	.L1409
.L1430:
	add	r0, r4, #32
	bl	st_dword
	b	.L1431
.L1432:
	bl	get_fattime
	mov	r1, r0
	add	r0, r4, #39
	bl	st_dword
	ubfx	r3, r6, #8, #8
	strb	r3, [r4, #23]
	movs	r3, #128
	strb	r3, [r4, #36]
	movs	r3, #41
	ldr	r1, .L1518+20
	strb	r6, [r4, #22]
	strb	r3, [r4, #38]
	movs	r2, #19
	add	r0, r4, #43
	b	.L1513
.L1519:
	.align	2
.L1518:
	.word	cst32.1
	.word	268369919
	.word	.LC3
	.word	.LC4
	.word	16777208
	.word	.LC5
	.word	WriteCnt
.L1434:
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
	b	.L1437
.L1511:
	ldr	r3, [sp, #80]
	cmp	r3, #65536
	bcs	.L1466
	cmp	r7, #2
	ite	ne
	movne	r5, #1
	moveq	r5, #4
	b	.L1409
.L1466:
	movs	r5, #6
	b	.L1409
.L1442:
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
	ldr	r2, .L1520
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
	beq	.L1443
	b	.L1376
.L1445:
	movs	r0, #11
	b	.L1508
.L1446:
	movs	r0, #3
	b	.L1508
.L1447:
	movs	r0, #10
	b	.L1508
.L1521:
	.align	2
.L1520:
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
