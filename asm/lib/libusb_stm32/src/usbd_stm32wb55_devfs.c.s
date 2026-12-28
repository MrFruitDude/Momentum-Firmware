@ Main firmware build of lib/libusb_stm32/src/usbd_stm32wb55_devfs.c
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
	.file	"usbd_stm32wb55_devfs.c"
	.text
	.section	.text.get_next_pma,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_next_pma, %function
get_next_pma:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L14
	ldr	r4, .L14+4
	mov	r3, #1024
.L4:
	ldrh	r1, [r2, #4]
	cbz	r1, .L2
	cmp	r3, r1
	it	cs
	movcs	r3, r1
.L2:
	ldrh	r1, [r2]
	cbz	r1, .L3
	cmp	r3, r1
	it	cs
	movcs	r3, r1
.L3:
	adds	r2, r2, #8
	cmp	r2, r4
	bne	.L4
	add	r2, r0, #32
	cmp	r2, r3
	itte	ls
	subls	r0, r3, r0
	uxthls	r0, r0
	movhi	r0, #0
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	1073769472
	.word	1073769536
	.size	get_next_pma, .-get_next_pma
	.section	.text.ep_setstall,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ep_setstall, %function
ep_setstall:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L33
	and	r2, r0, #7
	add	r3, r3, r2, lsl #2
	ldrh	r2, [r3]
	and	r2, r2, #1536
	cmp	r2, #1024
	beq	.L16
	lsls	r0, r0, #24
	ldrh	r2, [r3]
	bpl	.L18
	and	r2, r2, #48
	cbz	r2, .L16
	ldrh	r2, [r3]
	cbz	r1, .L19
	bic	r2, r2, #28672
	bic	r2, r2, #64
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	eor	r2, r2, #16
.L32:
	strh	r2, [r3]	@ movhi
.L16:
	bx	lr
.L19:
	and	r2, r2, #1792
	cmp	r2, #256
	ldrh	r2, [r3]
	itete	eq
	biceq	r2, r2, #12288
	bicne	r2, r2, #28672
	lsleq	r2, r2, #16
	lslne	r2, r2, #16
	itete	eq
	lsreq	r2, r2, #16
	lsrne	r2, r2, #16
	eoreq	r2, r2, #48
	eorne	r2, r2, #32
	b	.L32
.L18:
	and	r2, r2, #12288
	cmp	r2, #0
	beq	.L16
	ldrh	r2, [r3]
	cbz	r1, .L21
	bic	r2, r2, #16384
	bic	r2, r2, #112
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	eor	r2, r2, #4096
	b	.L32
.L21:
	and	r2, r2, #1792
	cmp	r2, #256
	ldrh	r2, [r3]
	itete	eq
	biceq	r2, r2, #48
	bicne	r2, r2, #112
	lsleq	r2, r2, #16
	lslne	r2, r2, #16
	itete	eq
	lsreq	r2, r2, #16
	lsrne	r2, r2, #16
	eoreq	r2, r2, #12352
	eorne	r2, r2, #12288
	b	.L32
.L34:
	.align	2
.L33:
	.word	1073768448
	.size	ep_setstall, .-ep_setstall
	.section	.text.connect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	connect, %function
connect:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L41
	movs	r1, #3
	strh	r1, [r2, #88]	@ movhi
	ldrh	r1, [r2, #88]
	lsls	r1, r1, #27
	mov	r3, r0
	bpl	.L37
	movs	r1, #5
	strh	r1, [r2, #88]	@ movhi
	ldrh	r1, [r2, #88]
	lsls	r1, r1, #24
	bmi	.L38
	ldrh	r1, [r2, #88]
	lsls	r1, r1, #26
	bpl	.L39
	movs	r1, #9
	strh	r1, [r2, #88]	@ movhi
	ldrh	r2, [r2, #88]
	tst	r2, #64
	ite	eq
	moveq	r0, #3
	movne	r0, #4
.L36:
	ldr	r2, .L41
	lsls	r3, r3, #15
	uxth	r3, r3
	strh	r3, [r2, #88]	@ movhi
	bx	lr
.L37:
	movs	r0, #1
	b	.L36
.L38:
	movs	r0, #0
	b	.L36
.L39:
	movs	r0, #2
	b	.L36
.L42:
	.align	2
.L41:
	.word	1073768448
	.size	connect, .-connect
	.section	.text.setaddr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	setaddr, %function
setaddr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L44
	orr	r0, r0, #128
	strh	r0, [r3, #76]	@ movhi
	bx	lr
.L45:
	.align	2
.L44:
	.word	1073768448
	.size	setaddr, .-setaddr
	.section	.text.ep_config,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ep_config, %function
ep_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, .L108
	ldr	r6, .L108+4
	and	r3, r0, #7
	adds	r2, r2, #1
	movw	r4, #65534
	mov	r8, r1
	add	r5, r5, r3, lsl #2
	add	r6, r6, r3, lsl #3
	ands	r4, r4, r2
	sxtb	r7, r0
	cmp	r1, #6
	bhi	.L47
	tbb	[pc, r1]
.L49:
	.byte	(.L52-.L49)/2
	.byte	(.L51-.L49)/2
	.byte	(.L107-.L49)/2
	.byte	(.L47-.L49)/2
	.byte	(.L47-.L49)/2
	.byte	(.L47-.L49)/2
	.byte	(.L48-.L49)/2
	.p2align 1
.L52:
	orr	r3, r3, #512
	strh	r3, [r5]	@ movhi
.L59:
	mov	r0, r4
	bl	get_next_pma
	cbnz	r0, .L54
.L53:
	movs	r0, #0
.L63:
	pop	{r4, r5, r6, r7, r8, pc}
.L51:
	orr	r3, r3, #1024
	cmp	r7, #0
	strh	r3, [r5]	@ movhi
	blt	.L55
.L60:
	cmp	r4, #62
	bhi	.L56
	lsls	r7, r4, #9
	b	.L103
.L55:
	mov	r0, r4
	bl	get_next_pma
	cmp	r0, #0
	beq	.L53
	movs	r3, #0
	strh	r0, [r6]	@ movhi
	strh	r3, [r6, #2]	@ movhi
.L58:
	mov	r0, r4
	bl	get_next_pma
	cmp	r0, #0
	beq	.L53
	movs	r3, #0
	strh	r0, [r6, #4]	@ movhi
	strh	r3, [r6, #6]	@ movhi
	ldrh	r3, [r5]
	bic	r3, r3, #12288
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	eor	r3, r3, #48
.L101:
	cmp	r7, #0
	strh	r3, [r5]	@ movhi
	bge	.L60
.L69:
	movs	r0, #1
	b	.L63
.L48:
	orr	r3, r3, #256
.L107:
	cmp	r7, #0
	strh	r3, [r5]	@ movhi
	bge	.L60
	b	.L59
.L47:
	orr	r3, r3, #1536
	b	.L107
.L54:
	movs	r3, #0
	cmp	r8, #6
	strh	r0, [r6]	@ movhi
	strh	r3, [r6, #2]	@ movhi
	beq	.L58
	ldrh	r3, [r5]
	bic	r3, r3, #28672
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	eor	r3, r3, #32
	b	.L101
.L56:
	add	r3, r4, #31
	movw	r4, #65504
	ands	r4, r4, r3
	lsls	r7, r4, #5
	add	r7, r7, #31744
.L103:
	mov	r0, r4
	uxth	r7, r7
	bl	get_next_pma
	cmp	r0, #0
	beq	.L53
	cmp	r8, #1
	strh	r0, [r6, #4]	@ movhi
	strh	r7, [r6, #6]	@ movhi
	beq	.L67
	cmp	r8, #6
	bne	.L68
.L67:
	mov	r0, r4
	bl	get_next_pma
	cmp	r0, #0
	beq	.L53
	strh	r0, [r6]	@ movhi
	strh	r7, [r6, #2]	@ movhi
	ldrh	r3, [r5]
	bic	r3, r3, #48
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	eor	r3, r3, #12352
.L102:
	strh	r3, [r5]	@ movhi
	b	.L69
.L68:
	ldrh	r3, [r5]
	bic	r3, r3, #112
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	eor	r3, r3, #12288
	b	.L102
.L109:
	.align	2
.L108:
	.word	1073768448
	.word	1073769472
	.size	ep_config, .-ep_config
	.section	.text.ep_deconfig,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ep_deconfig, %function
ep_deconfig:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L111
	ldr	r3, .L111+4
	and	r0, r0, #7
	add	r2, r2, r0, lsl #2
	add	r3, r3, r0, lsl #3
	ldrh	r1, [r2]
	bic	r1, r1, #3968
	bic	r1, r1, #15
	lsls	r1, r1, #17
	lsrs	r1, r1, #17
	strh	r1, [r2]	@ movhi
	movs	r2, #0
	strd	r2, r2, [r3]
	bx	lr
.L112:
	.align	2
.L111:
	.word	1073768448
	.word	1073769472
	.size	ep_deconfig, .-ep_deconfig
	.section	.text.pma_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pma_read, %function
pma_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r2, #2]
	push	{r4, r5, lr}
	ldrh	r4, [r2]
	and	r5, r3, #64512
	ubfx	r3, r3, #0, #10
	cmp	r3, r1
	add	r4, r4, #1073741824
	it	cs
	movcs	r3, r1
	strh	r5, [r2, #2]	@ movhi
	add	r4, r4, #27648
	adds	r0, r0, #2
	mov	r2, r3
.L114:
	cbnz	r2, .L116
.L118:
	mov	r0, r3
	pop	{r4, r5, pc}
.L116:
	ldrh	r1, [r4]
	strb	r1, [r0, #-2]
	cmp	r2, #1
	add	r0, r0, #2
	beq	.L118
	lsrs	r1, r1, #8
	subs	r2, r2, #2
	strb	r1, [r0, #-3]
	adds	r4, r4, #2
	uxth	r2, r2
	b	.L114
	.size	pma_read, .-pma_read
	.section	.text.ep_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ep_read, %function
ep_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r3, r0
	ldr	r4, .L142
	and	r3, r3, #7
	mov	r0, r1
	add	r4, r4, r3, lsl #2
	mov	r1, r2
	ldr	r2, .L142+4
	add	r2, r2, r3, lsl #3
	ldrh	r3, [r4]
	uxth	r5, r3
	and	r3, r3, #14080
	cmp	r3, #12544
	beq	.L120
	bhi	.L121
	and	r5, r5, #13568
	cmp	r5, #8192
	beq	.L122
	cmp	r3, #9728
	beq	.L122
.L138:
	mov	r0, #-1
.L119:
	pop	{r3, r4, r5, pc}
.L121:
	cmp	r3, #13312
	bne	.L138
	ldrh	r3, [r4]
	tst	r3, #16384
	b	.L141
.L120:
	ldrh	r3, [r4]
	movw	r5, #16448
	ands	r3, r5, r3
	beq	.L125
	cmp	r3, r5
	bne	.L126
.L125:
	ldrh	r3, [r4]
	bic	r3, r3, #28672
	bic	r3, r3, #112
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	orr	r3, r3, #64
	strh	r3, [r4]	@ movhi
.L126:
	ldrh	r3, [r4]
	tst	r3, #64
.L141:
	it	ne
	addne	r2, r2, #4
	bl	pma_read
	b	.L119
.L122:
	adds	r2, r2, #4
	bl	pma_read
	ldrh	r3, [r4]
	bic	r3, r3, #16384
	bic	r3, r3, #112
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	eor	r3, r3, #12288
	strh	r3, [r4]	@ movhi
	b	.L119
.L143:
	.align	2
.L142:
	.word	1073768448
	.word	1073769472
	.size	ep_read, .-ep_read
	.section	.text.pma_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pma_write, %function
pma_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r2]
	add	r3, r3, #1073741824
	push	{r4, lr}
	add	r3, r3, #27648
	strh	r1, [r2, #2]	@ movhi
	movs	r2, #0
.L145:
	subs	r4, r1, r2
	uxth	r4, r4
	cmp	r4, #1
	bhi	.L146
	lsrs	r2, r1, #1
	rsb	r4, r2, r2, lsl #15
	add	r1, r1, r4, lsl #1
	uxth	r1, r1
	cbz	r1, .L144
	ldrb	r1, [r0, r2, lsl #1]	@ zero_extendqisi2
	strh	r1, [r3, r2, lsl #1]	@ movhi
.L144:
	pop	{r4, pc}
.L146:
	ldrh	r4, [r0, r2]	@ unaligned
	strh	r4, [r3, r2]	@ movhi
	adds	r2, r2, #2
	b	.L145
	.size	pma_write, .-pma_write
	.section	.text.ep_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ep_write, %function
ep_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r3, r0
	ldr	r5, .L172
	and	r3, r3, #7
	mov	r4, r2
	add	r5, r5, r3, lsl #2
	ldr	r2, .L172+4
	add	r2, r2, r3, lsl #3
	ldrh	r3, [r5]
	and	r3, r3, #1840
	cmp	r3, #544
	mov	r0, r1
	beq	.L152
	bhi	.L153
	cmp	r3, #32
	beq	.L152
	cmp	r3, #288
	beq	.L154
.L171:
	mov	r0, #-1
.L151:
	pop	{r3, r4, r5, pc}
.L153:
	cmp	r3, #1072
	beq	.L156
	cmp	r3, #1568
	bne	.L171
.L152:
	mov	r1, r4
	bl	pma_write
	ldrh	r3, [r5]
	bic	r3, r3, #28672
	bic	r3, r3, #64
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	eor	r3, r3, #48
	b	.L170
.L154:
	ldrh	r3, [r5]
	lsls	r1, r3, #17
	it	mi
	addmi	r2, r2, #4
	mov	r1, r4
	bl	pma_write
	ldrh	r3, [r5]
	bic	r3, r3, #28672
	bic	r3, r3, #112
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	orr	r3, r3, #16384
.L170:
	strh	r3, [r5]	@ movhi
	b	.L159
.L156:
	ldrh	r3, [r5]
	lsls	r3, r3, #25
	it	pl
	addpl	r2, r2, #4
	mov	r1, r4
	bl	pma_write
.L159:
	mov	r0, r4
	b	.L151
.L173:
	.align	2
.L172:
	.word	1073768448
	.word	1073769472
	.size	ep_write, .-ep_write
	.section	.text.get_frame,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_frame, %function
get_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L175
	ldrh	r0, [r3, #72]
	ubfx	r0, r0, #0, #11
	bx	lr
.L176:
	.align	2
.L175:
	.word	1073768448
	.size	get_frame, .-get_frame
	.section	.text.evt_poll,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evt_poll, %function
evt_poll:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L189
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	ldrh	r1, [r3, #68]
	uxth	r2, r1
	uxtb	r4, r1
	and	r7, r1, #15
	lsls	r1, r1, #16
	mov	r5, r0
	bpl	.L178
	and	r4, r4, #7
	movs	r1, #4
	smlabb	r3, r1, r4, r3
	ldrh	r2, [r3]
	lsls	r0, r2, #24
	bpl	.L179
	ldrh	r4, [r3]
	bic	r4, r4, #28800
	bic	r4, r4, #112
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	strh	r4, [r3]	@ movhi
	orr	r7, r7, #128
.L180:
	mov	r2, r7
	mov	r0, r5
	mov	r3, r6
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L179:
	ldrh	r2, [r3]
	bic	r2, r2, #112
	lsls	r2, r2, #20
	lsrs	r2, r2, #20
	strh	r2, [r3]	@ movhi
	ldrh	r3, [r3]
	tst	r3, #2048
	ite	eq
	moveq	r1, #5
	movne	r1, #6
	b	.L180
.L178:
	lsls	r1, r2, #21
	bpl	.L181
	ldrh	r2, [r3, #68]
	bic	r2, r2, #1024
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	movs	r4, #0
	strh	r2, [r3, #68]	@ movhi
	strh	r4, [r3, #80]	@ movhi
.L182:
	uxtb	r0, r4
	adds	r4, r4, #1
	bl	ep_deconfig
	cmp	r4, #8
	bne	.L182
	movs	r1, #0
	b	.L180
.L181:
	lsls	r4, r2, #22
	bpl	.L183
	ldrh	r2, [r3, #68]
	bic	r2, r2, #512
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	strh	r2, [r3, #68]	@ movhi
	movs	r1, #1
	b	.L180
.L183:
	lsls	r0, r2, #19
	bpl	.L184
	ldrh	r2, [r3, #64]
	bic	r2, r2, #8
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	strh	r2, [r3, #64]	@ movhi
	ldrh	r2, [r3, #68]
	bic	r2, r2, #4096
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	strh	r2, [r3, #68]	@ movhi
	movs	r1, #3
	b	.L180
.L184:
	lsls	r1, r2, #20
	bpl	.L185
	ldrh	r2, [r3, #68]
	bic	r2, r2, #2048
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	strh	r2, [r3, #68]	@ movhi
	ldrh	r2, [r3, #64]
	uxth	r2, r2
	orr	r2, r2, #8
	strh	r2, [r3, #64]	@ movhi
	movs	r1, #2
	b	.L180
.L185:
	lsls	r2, r2, #18
	bpl	.L177
	ldrh	r2, [r3, #68]
	bic	r2, r2, #8192
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	strh	r2, [r3, #68]	@ movhi
	movs	r1, #7
	b	.L180
.L177:
	pop	{r4, r5, r6, r7, r8, pc}
.L190:
	.align	2
.L189:
	.word	1073768448
	.size	evt_poll, .-evt_poll
	.section	.text.getinfo,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	getinfo, %function
getinfo:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r3, [r3, #88]
	lsls	r3, r3, #5
	bpl	.L193
	ldr	r3, .L195
	ldrh	r3, [r3, #88]
	tst	r3, #32768
	ite	ne
	movne	r0, #42
	moveq	r0, #10
	bx	lr
.L193:
	movs	r0, #2
	bx	lr
.L196:
	.align	2
.L195:
	.word	1073768448
	.size	getinfo, .-getinfo
	.section	.text.ep_isstalled,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ep_isstalled, %function
ep_isstalled:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L201
	and	r2, r0, #7
	add	r3, r3, r2, lsl #2
	tst	r0, #128
	ldrh	r0, [r3]
	beq	.L198
	and	r0, r0, #48
	cmp	r0, #16
.L200:
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bx	lr
.L198:
	and	r0, r0, #12288
	cmp	r0, #4096
	b	.L200
.L202:
	.align	2
.L201:
	.word	1073768448
	.size	ep_isstalled, .-ep_isstalled
	.section	.text.enable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	enable, %function
enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r2, [r3, #88]
	cbz	r0, .L204
	orr	r2, r2, #67108864
	str	r2, [r3, #88]
	ldr	r2, [r3, #56]
	orr	r2, r2, #67108864
	str	r2, [r3, #56]
	ldr	r2, [r3, #56]
	bic	r2, r2, #67108864
	str	r2, [r3, #56]
	ldr	r3, .L209
	mov	r2, #48640
	strh	r2, [r3, #64]	@ movhi
	bx	lr
.L204:
	lsls	r2, r2, #5
	bpl	.L203
	ldr	r2, .L209
	strh	r0, [r2, #88]	@ movhi
	ldr	r2, [r3, #56]
	orr	r2, r2, #67108864
	str	r2, [r3, #56]
	ldr	r2, [r3, #88]
	bic	r2, r2, #67108864
	str	r2, [r3, #88]
.L203:
	bx	lr
.L210:
	.align	2
.L209:
	.word	1073768448
	.size	enable, .-enable
	.section	.text.get_serialno_desc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_serialno_desc, %function
get_serialno_desc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L222
	ldr	r1, [r3, #1424]
	add	r3, r3, #1627389952
	push	{r4, r5, r6, lr}
	add	r3, r3, #1908736
	ldr	r6, .L222+4
	adds	r5, r0, #2
	movs	r2, #4
	addw	r3, r3, #3525
.L212:
	uxtb	r4, r1
	eors	r3, r3, r4
	subs	r2, r2, #1
	mul	r3, r6, r3
	lsr	r1, r1, #8
	bne	.L212
	ldr	r2, .L222
	ldr	r6, .L222+4
	ldr	r1, [r2, #1428]
	movs	r2, #4
.L213:
	uxtb	r4, r1
	eors	r3, r3, r4
	subs	r2, r2, #1
	mul	r3, r6, r3
	lsr	r1, r1, #8
	bne	.L213
	ldr	r2, .L222
	ldr	r6, .L222+4
	ldr	r1, [r2, #1444]
	movs	r2, #4
.L214:
	uxtb	r4, r1
	eors	r3, r3, r4
	subs	r2, r2, #1
	mul	r3, r6, r3
	lsr	r1, r1, #8
	bne	.L214
	movs	r2, #28
.L216:
	lsr	r1, r3, r2
	and	r1, r1, #15
	cmp	r1, #10
	ite	cc
	movcc	r4, #48
	movcs	r4, #55
	add	r1, r1, r4
	subs	r2, r2, #4
	strh	r1, [r5], #2	@ movhi
	adds	r1, r2, #4
	bne	.L216
	movw	r3, #786
	strh	r3, [r0]	@ movhi
	movs	r0, #18
	pop	{r4, r5, r6, pc}
.L223:
	.align	2
.L222:
	.word	536834048
	.word	16777619
	.size	get_serialno_desc, .-get_serialno_desc
	.global	usbd_devfs
	.section	.rodata.usbd_devfs,"a"
	.align	2
	.type	usbd_devfs, %object
	.size	usbd_devfs, 52
usbd_devfs:
	.word	getinfo
	.word	enable
	.word	connect
	.word	setaddr
	.word	ep_config
	.word	ep_deconfig
	.word	ep_read
	.word	ep_write
	.word	ep_setstall
	.word	ep_isstalled
	.word	evt_poll
	.word	get_frame
	.word	get_serialno_desc
