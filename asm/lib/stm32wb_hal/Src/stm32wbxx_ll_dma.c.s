@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_dma.c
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
	.file	"stm32wbxx_ll_dma.c"
	.text
	.section	.text.LL_DMA_DeInit,"ax",%progbits
	.align	1
	.global	LL_DMA_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_DMA_DeInit, %function
LL_DMA_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmn	r1, #65536
	push	{r4, lr}
	ldr	r2, .L36
	bne	.L2
	cmp	r0, r2
	bne	.L3
	mov	r3, #1476395008
	ldr	r2, [r3, #40]
	orr	r2, r2, #1
	str	r2, [r3, #40]
	ldr	r2, [r3, #40]
	bic	r2, r2, #1
.L34:
	str	r2, [r3, #40]
.L4:
	movs	r0, #0
.L22:
	pop	{r4, pc}
.L3:
	ldr	r3, .L36+4
	cmp	r0, r3
	bne	.L5
	mov	r3, #1476395008
	ldr	r2, [r3, #40]
	orr	r2, r2, #2
	str	r2, [r3, #40]
	ldr	r2, [r3, #40]
	bic	r2, r2, #2
	b	.L34
.L2:
	cmp	r0, r2
	bne	.L6
	cmp	r1, #1
	mov	r3, #0
	bne	.L7
	str	r3, [r0, #8]
	str	r3, [r0, #12]
	str	r3, [r0, #16]
	str	r3, [r0, #20]
	ldr	r3, [r0, #2048]
	bic	r3, r3, #63
	str	r3, [r0, #2048]
.L8:
	movs	r3, #1
.L35:
	str	r3, [r0, #4]
	b	.L4
.L6:
	ldr	r4, .L36+4
	cmp	r0, r4
	bne	.L9
	cmp	r1, #1
	mov	r3, #0
	bne	.L10
	str	r3, [r0, #8]
	str	r3, [r0, #12]
	str	r3, [r0, #16]
	str	r3, [r0, #20]
	ldr	r3, [r2, #2076]
	bic	r3, r3, #63
	str	r3, [r2, #2076]
	b	.L8
.L7:
	cmp	r1, #2
	bne	.L11
	str	r3, [r0, #28]
	str	r3, [r0, #32]
	str	r3, [r0, #36]
	str	r3, [r0, #40]
	ldr	r3, [r0, #2052]
	bic	r3, r3, #63
	str	r3, [r0, #2052]
.L12:
	subs	r1, r1, #2
	cmp	r1, #5
	bhi	.L5
	tbb	[pc, r1]
.L24:
	.byte	(.L29-.L24)/2
	.byte	(.L28-.L24)/2
	.byte	(.L27-.L24)/2
	.byte	(.L26-.L24)/2
	.byte	(.L25-.L24)/2
	.byte	(.L23-.L24)/2
	.p2align 1
.L10:
	cmp	r1, #2
	bne	.L13
	str	r3, [r0, #28]
	str	r3, [r0, #32]
	str	r3, [r0, #36]
	str	r3, [r0, #40]
	ldr	r3, [r2, #2080]
	bic	r3, r3, #63
	str	r3, [r2, #2080]
	b	.L12
.L11:
	cmp	r1, #3
	bne	.L14
	str	r3, [r0, #48]
	str	r3, [r0, #52]
	str	r3, [r0, #56]
	str	r3, [r0, #60]
	ldr	r3, [r0, #2056]
	bic	r3, r3, #63
	str	r3, [r0, #2056]
	b	.L12
.L13:
	cmp	r1, #3
	bne	.L15
	str	r3, [r0, #48]
	str	r3, [r0, #52]
	str	r3, [r0, #56]
	str	r3, [r0, #60]
	ldr	r3, [r2, #2084]
	bic	r3, r3, #63
	str	r3, [r2, #2084]
	b	.L12
.L14:
	cmp	r1, #4
	bne	.L16
	str	r3, [r0, #68]
	str	r3, [r0, #72]
	str	r3, [r0, #76]
	str	r3, [r0, #80]
	ldr	r3, [r0, #2060]
	bic	r3, r3, #63
	str	r3, [r0, #2060]
	b	.L12
.L15:
	cmp	r1, #4
	bne	.L17
	str	r3, [r0, #68]
	str	r3, [r0, #72]
	str	r3, [r0, #76]
	str	r3, [r0, #80]
	ldr	r3, [r2, #2088]
	bic	r3, r3, #63
	str	r3, [r2, #2088]
	b	.L12
.L16:
	cmp	r1, #5
	bne	.L18
	str	r3, [r0, #88]
	str	r3, [r0, #92]
	str	r3, [r0, #96]
	str	r3, [r0, #100]
	ldr	r3, [r0, #2064]
	bic	r3, r3, #63
	str	r3, [r0, #2064]
	b	.L12
.L17:
	cmp	r1, #5
	bne	.L19
	str	r3, [r0, #88]
	str	r3, [r0, #92]
	str	r3, [r0, #96]
	str	r3, [r0, #100]
	ldr	r3, [r2, #2092]
	bic	r3, r3, #63
	str	r3, [r2, #2092]
	b	.L12
.L18:
	cmp	r1, #6
	bne	.L20
	str	r3, [r0, #108]
	str	r3, [r0, #112]
	str	r3, [r0, #116]
	str	r3, [r0, #120]
	ldr	r3, [r0, #2068]
	bic	r3, r3, #63
	str	r3, [r0, #2068]
	b	.L12
.L19:
	cmp	r1, #6
	bne	.L9
	str	r3, [r0, #108]
	str	r3, [r0, #112]
	str	r3, [r0, #116]
	str	r3, [r0, #120]
	ldr	r3, [r2, #2096]
	bic	r3, r3, #63
	str	r3, [r2, #2096]
	b	.L12
.L9:
	movs	r3, #0
	ldr	r2, .L36+8
	str	r3, [r4, #128]
	str	r3, [r4, #132]
	str	r3, [r4, #136]
	str	r3, [r4, #140]
	ldr	r3, [r2, r1, lsl #2]
	cmp	r1, #1
	bic	r3, r3, #63
	str	r3, [r2, r1, lsl #2]
	bne	.L12
	b	.L8
.L20:
	cmp	r1, #7
	bne	.L21
	str	r3, [r0, #128]
	str	r3, [r0, #132]
	str	r3, [r0, #136]
	str	r3, [r0, #140]
	ldr	r3, [r0, #2072]
	bic	r3, r3, #63
	str	r3, [r0, #2072]
	b	.L12
.L21:
	ldr	r2, .L36+4
	str	r3, [r2, #128]
	str	r3, [r2, #132]
	str	r3, [r2, #136]
	str	r3, [r2, #140]
	add	r2, r2, #1020
	ldr	r3, [r2, r1, lsl #2]
	bic	r3, r3, #63
	str	r3, [r2, r1, lsl #2]
	b	.L12
.L29:
	movs	r3, #16
	b	.L35
.L28:
	mov	r3, #256
	b	.L35
.L27:
	mov	r3, #4096
	b	.L35
.L26:
	mov	r3, #65536
	b	.L35
.L25:
	mov	r3, #1048576
	b	.L35
.L23:
	mov	r3, #16777216
	b	.L35
.L5:
	movs	r0, #1
	b	.L22
.L37:
	.align	2
.L36:
	.word	1073872896
	.word	1073873920
	.word	1073874968
	.size	LL_DMA_DeInit, .-LL_DMA_DeInit
	.section	.text.LL_DMA_Init,"ax",%progbits
	.align	1
	.global	LL_DMA_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_DMA_Init, %function
LL_DMA_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldrd	r3, r4, [r2, #8]
	orrs	r3, r3, r4
	ldr	r4, [r2, #16]
	ldr	r8, .L42+12
	orrs	r3, r3, r4
	ldr	r4, [r2, #20]
	orrs	r3, r3, r4
	ldr	r4, [r2, #24]
	orrs	r3, r3, r4
	ldr	r4, [r2, #28]
	orrs	r3, r3, r4
	ldr	r4, [r2, #40]
	orrs	r3, r3, r4
	movs	r4, #20
	ldrd	r7, ip, [r2]
	lsls	r5, r1, #2
	muls	r1, r4, r1
	ldrd	r6, r4, [r2, #32]
	ldr	r2, .L42
	cmp	r0, r2
	bne	.L39
	ldr	lr, .L42+16
	ldr	r2, [r1, lr]
	and	r2, r2, r8
	add	r0, r1, lr
	orrs	r3, r3, r2
	str	r3, [r1, lr]
	str	ip, [r0, #12]
	str	r7, [r0, #8]
	ldr	r3, [r0, #4]
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	orrs	r3, r3, r6
	str	r3, [r0, #4]
	ldr	r3, .L42+4
.L41:
	add	r3, r3, r5
	movs	r0, #0
	ldr	r2, [r3]
	bic	r2, r2, #63
	orrs	r2, r2, r4
	str	r2, [r3]
	pop	{r4, r5, r6, r7, r8, pc}
.L39:
	ldr	lr, .L42+20
	ldr	r2, [r1, lr]
	and	r2, r2, r8
	add	r0, r1, lr
	orrs	r3, r3, r2
	str	r3, [r1, lr]
	str	ip, [r0, #12]
	str	r7, [r0, #8]
	ldr	r3, [r0, #4]
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	orrs	r3, r3, r6
	str	r3, [r0, #4]
	ldr	r3, .L42+8
	b	.L41
.L43:
	.align	2
.L42:
	.word	1073872896
	.word	1073874940
	.word	1073874968
	.word	-32753
	.word	1073872884
	.word	1073873908
	.size	LL_DMA_Init, .-LL_DMA_Init
	.section	.text.LL_DMA_StructInit,"ax",%progbits
	.align	1
	.global	LL_DMA_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_DMA_StructInit, %function
LL_DMA_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	strd	r3, r3, [r0, #16]
	strd	r3, r3, [r0, #24]
	strd	r3, r3, [r0, #32]
	str	r3, [r0, #40]
	bx	lr
	.size	LL_DMA_StructInit, .-LL_DMA_StructInit
