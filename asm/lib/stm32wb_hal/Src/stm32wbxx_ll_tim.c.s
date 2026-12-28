@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_tim.c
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
	.file	"stm32wbxx_ll_tim.c"
	.text
	.section	.text.LL_TIM_DeInit,"ax",%progbits
	.align	1
	.global	LL_TIM_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_DeInit, %function
LL_TIM_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L9
	cmp	r0, r3
	bne	.L2
	mov	r3, #1476395008
	ldr	r2, [r3, #64]
	orr	r2, r2, #2048
	str	r2, [r3, #64]
	ldr	r2, [r3, #64]
	bic	r2, r2, #2048
.L8:
	str	r2, [r3, #64]
	b	.L3
.L2:
	cmp	r0, #1073741824
	bne	.L4
	mov	r3, #1476395008
	ldr	r2, [r3, #56]
	orr	r2, r2, #1
	str	r2, [r3, #56]
	ldr	r2, [r3, #56]
	bic	r2, r2, #1
	str	r2, [r3, #56]
.L3:
	movs	r0, #0
	bx	lr
.L4:
	ldr	r3, .L9+4
	cmp	r0, r3
	bne	.L6
	mov	r3, #1476395008
	ldr	r2, [r3, #64]
	orr	r2, r2, #131072
	str	r2, [r3, #64]
	ldr	r2, [r3, #64]
	bic	r2, r2, #131072
	b	.L8
.L6:
	ldr	r3, .L9+8
	cmp	r0, r3
	bne	.L7
	mov	r3, #1476395008
	ldr	r2, [r3, #64]
	orr	r2, r2, #262144
	str	r2, [r3, #64]
	ldr	r2, [r3, #64]
	bic	r2, r2, #262144
	b	.L8
.L7:
	movs	r0, #1
	bx	lr
.L10:
	.align	2
.L9:
	.word	1073818624
	.word	1073824768
	.word	1073825792
	.size	LL_TIM_DeInit, .-LL_TIM_DeInit
	.section	.text.LL_TIM_StructInit,"ax",%progbits
	.align	1
	.global	LL_TIM_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_StructInit, %function
LL_TIM_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	mov	r2, #-1
	strd	r2, r3, [r0, #8]
	strh	r3, [r0]	@ movhi
	str	r3, [r0, #4]
	str	r3, [r0, #16]
	bx	lr
	.size	LL_TIM_StructInit, .-LL_TIM_StructInit
	.section	.text.LL_TIM_Init,"ax",%progbits
	.align	1
	.global	LL_TIM_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_Init, %function
LL_TIM_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L20
	ldr	r3, [r0]
	ldr	r4, [r1, #8]
	ldrh	r2, [r1]
	cmp	r0, r5
	beq	.L13
	cmp	r0, #1073741824
	bne	.L14
.L13:
	ldr	r5, [r1, #4]
	bic	r3, r3, #112
	orrs	r3, r3, r5
	ldr	r5, [r1, #12]
	bic	r3, r3, #768
	orrs	r3, r3, r5
	str	r3, [r0]
	ldr	r3, .L20
	str	r4, [r0, #44]
	cmp	r0, r3
	str	r2, [r0, #40]
	beq	.L19
	add	r3, r3, #6144
	cmp	r0, r3
	beq	.L19
	add	r3, r3, #1024
	cmp	r0, r3
	bne	.L18
	b	.L19
.L14:
	ldr	r5, .L20+4
	cmp	r0, r5
	beq	.L17
	add	r5, r5, #1024
	cmp	r0, r5
	beq	.L17
	str	r3, [r0]
	str	r4, [r0, #44]
	str	r2, [r0, #40]
.L18:
	ldr	r3, [r0, #20]
	orr	r3, r3, #1
	str	r3, [r0, #20]
	movs	r0, #0
	pop	{r4, r5, pc}
.L17:
	ldr	r5, [r1, #12]
	bic	r3, r3, #768
	orrs	r3, r3, r5
	str	r3, [r0]
	str	r4, [r0, #44]
	str	r2, [r0, #40]
.L19:
	ldr	r3, [r1, #16]
	str	r3, [r0, #48]
	b	.L18
.L21:
	.align	2
.L20:
	.word	1073818624
	.word	1073824768
	.size	LL_TIM_Init, .-LL_TIM_Init
	.section	.text.LL_TIM_OC_StructInit,"ax",%progbits
	.align	1
	.global	LL_TIM_OC_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_OC_StructInit, %function
LL_TIM_OC_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	strd	r3, r3, [r0, #16]
	strd	r3, r3, [r0, #24]
	bx	lr
	.size	LL_TIM_OC_StructInit, .-LL_TIM_OC_StructInit
	.section	.text.LL_TIM_OC_Init,"ax",%progbits
	.align	1
	.global	LL_TIM_OC_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_OC_Init, %function
LL_TIM_OC_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #4096
	push	{r4, r5, lr}
	beq	.L24
	bhi	.L25
	cmp	r1, #16
	beq	.L26
	cmp	r1, #256
	beq	.L27
	cmp	r1, #1
	beq	.L28
.L46:
	movs	r0, #1
.L29:
	pop	{r4, r5, pc}
.L25:
	cmp	r1, #65536
	beq	.L30
	cmp	r1, #1048576
	bne	.L46
	ldr	r3, [r0, #32]
	ldr	r4, [r2]
	bic	r3, r3, #1048576
	str	r3, [r0, #32]
	ldr	r3, [r0, #32]
	ldr	r1, [r0, #84]
	bic	r1, r1, #16777216
	bic	r1, r1, #28672
	orr	r4, r1, r4, lsl #8
	ldr	r1, [r2, #16]
	bic	r3, r3, #2097152
	orr	r3, r3, r1, lsl #20
	ldr	r1, [r2, #4]
	bic	r3, r3, #1048576
	orr	r3, r3, r1, lsl #20
	ldr	r1, .L47
	cmp	r0, r1
	beq	.L43
	add	r1, r1, #6144
	cmp	r0, r1
	beq	.L43
	add	r1, r1, #1024
	cmp	r0, r1
	bne	.L44
.L43:
	ldr	r1, [r0, #4]
	ldr	r5, [r2, #24]
	bic	r1, r1, #262144
	orr	r1, r1, r5, lsl #10
	str	r1, [r0, #4]
.L44:
	ldr	r2, [r2, #12]
	str	r4, [r0, #84]
	str	r2, [r0, #92]
	b	.L45
.L28:
	ldr	r3, [r0, #32]
	ldr	r5, [r2]
	bic	r3, r3, #1
	str	r3, [r0, #32]
	ldr	r3, [r0, #32]
	ldr	r1, [r0, #4]
	ldr	r4, [r0, #24]
	bic	r4, r4, #65536
	bic	r4, r4, #115
	orrs	r4, r4, r5
	ldr	r5, [r2, #16]
	bic	r3, r3, #2
	orrs	r3, r3, r5
	ldr	r5, [r2, #4]
	bic	r3, r3, #1
	orrs	r3, r3, r5
	ldr	r5, .L47
	cmp	r0, r5
	beq	.L32
	add	r5, r5, #6144
	cmp	r0, r5
	beq	.L32
	add	r5, r5, #1024
	cmp	r0, r5
	bne	.L33
.L32:
	ldr	r5, [r2, #20]
	bic	r3, r3, #8
	orr	r3, r3, r5, lsl #2
	ldr	r5, [r2, #8]
	bic	r3, r3, #4
	orr	r3, r3, r5, lsl #2
	ldr	r5, [r2, #24]
	bic	r1, r1, #256
	orrs	r1, r1, r5
	ldr	r5, [r2, #28]
	bic	r1, r1, #512
	orr	r1, r1, r5, lsl #1
.L33:
	ldr	r2, [r2, #12]
	str	r1, [r0, #4]
	str	r4, [r0, #24]
	str	r2, [r0, #52]
.L45:
	str	r3, [r0, #32]
	movs	r0, #0
	b	.L29
.L26:
	ldr	r3, [r0, #32]
	ldr	r5, [r2]
	bic	r3, r3, #16
	str	r3, [r0, #32]
	ldr	r3, [r0, #32]
	ldr	r1, [r0, #4]
	ldr	r4, [r0, #24]
	bic	r4, r4, #16777216
	bic	r4, r4, #29440
	orr	r4, r4, r5, lsl #8
	ldr	r5, [r2, #16]
	bic	r3, r3, #32
	orr	r3, r3, r5, lsl #4
	ldr	r5, [r2, #4]
	bic	r3, r3, #16
	orr	r3, r3, r5, lsl #4
	ldr	r5, .L47
	cmp	r0, r5
	beq	.L34
	add	r5, r5, #6144
	cmp	r0, r5
	beq	.L34
	add	r5, r5, #1024
	cmp	r0, r5
	bne	.L35
.L34:
	ldr	r5, [r2, #20]
	bic	r3, r3, #128
	orr	r3, r3, r5, lsl #6
	ldr	r5, [r2, #8]
	bic	r3, r3, #64
	orr	r3, r3, r5, lsl #6
	ldr	r5, [r2, #24]
	bic	r1, r1, #1024
	orr	r1, r1, r5, lsl #2
	ldr	r5, [r2, #28]
	bic	r1, r1, #2048
	orr	r1, r1, r5, lsl #3
.L35:
	ldr	r2, [r2, #12]
	str	r1, [r0, #4]
	str	r4, [r0, #24]
	str	r2, [r0, #56]
	b	.L45
.L27:
	ldr	r3, [r0, #32]
	ldr	r5, [r2]
	bic	r3, r3, #256
	str	r3, [r0, #32]
	ldr	r3, [r0, #32]
	ldr	r1, [r0, #4]
	ldr	r4, [r0, #28]
	bic	r4, r4, #65536
	bic	r4, r4, #115
	orrs	r4, r4, r5
	ldr	r5, [r2, #16]
	bic	r3, r3, #512
	orr	r3, r3, r5, lsl #8
	ldr	r5, [r2, #4]
	bic	r3, r3, #256
	orr	r3, r3, r5, lsl #8
	ldr	r5, .L47
	cmp	r0, r5
	beq	.L37
	add	r5, r5, #6144
	cmp	r0, r5
	beq	.L37
	add	r5, r5, #1024
	cmp	r0, r5
	bne	.L38
.L37:
	ldr	r5, [r2, #20]
	bic	r3, r3, #2048
	orr	r3, r3, r5, lsl #10
	ldr	r5, [r2, #8]
	bic	r3, r3, #1024
	orr	r3, r3, r5, lsl #10
	ldr	r5, [r2, #24]
	bic	r1, r1, #4096
	orr	r1, r1, r5, lsl #4
	ldr	r5, [r2, #28]
	bic	r1, r1, #8192
	orr	r1, r1, r5, lsl #5
.L38:
	ldr	r2, [r2, #12]
	str	r1, [r0, #4]
	str	r4, [r0, #28]
	str	r2, [r0, #60]
	b	.L45
.L24:
	ldr	r3, [r0, #32]
	ldr	r5, [r2]
	bic	r3, r3, #4096
	str	r3, [r0, #32]
	ldr	r3, [r0, #32]
	ldr	r4, [r0, #4]
	ldr	r1, [r0, #28]
	bic	r1, r1, #16777216
	bic	r1, r1, #29440
	orr	r1, r1, r5, lsl #8
	ldr	r5, [r2, #16]
	bic	r3, r3, #8192
	orr	r3, r3, r5, lsl #12
	ldr	r5, [r2, #4]
	bic	r3, r3, #4096
	orr	r3, r3, r5, lsl #12
	ldr	r5, .L47
	cmp	r0, r5
	beq	.L39
	add	r5, r5, #6144
	cmp	r0, r5
	beq	.L39
	add	r5, r5, #1024
	cmp	r0, r5
	bne	.L40
.L39:
	ldr	r5, [r2, #24]
	bic	r4, r4, #16384
	orr	r4, r4, r5, lsl #6
.L40:
	ldr	r2, [r2, #12]
	str	r4, [r0, #4]
	str	r1, [r0, #28]
	str	r2, [r0, #64]
	b	.L45
.L30:
	ldr	r3, [r0, #32]
	ldr	r4, [r2]
	bic	r3, r3, #65536
	str	r3, [r0, #32]
	ldr	r3, [r0, #32]
	ldr	r1, [r0, #84]
	bic	r1, r1, #65536
	bic	r1, r1, #112
	orrs	r4, r4, r1
	ldr	r1, [r2, #16]
	bic	r3, r3, #131072
	orr	r3, r3, r1, lsl #16
	ldr	r1, [r2, #4]
	bic	r3, r3, #65536
	orr	r3, r3, r1, lsl #16
	ldr	r1, .L47
	cmp	r0, r1
	beq	.L41
	add	r1, r1, #6144
	cmp	r0, r1
	beq	.L41
	add	r1, r1, #1024
	cmp	r0, r1
	bne	.L42
.L41:
	ldr	r1, [r0, #4]
	ldr	r5, [r2, #24]
	bic	r1, r1, #65536
	orr	r1, r1, r5, lsl #8
	str	r1, [r0, #4]
.L42:
	str	r4, [r0, #84]
	ldr	r2, [r2, #12]
	ldr	r1, [r0, #88]
	str	r2, [r0, #88]
	b	.L45
.L48:
	.align	2
.L47:
	.word	1073818624
	.size	LL_TIM_OC_Init, .-LL_TIM_OC_Init
	.section	.text.LL_TIM_IC_StructInit,"ax",%progbits
	.align	1
	.global	LL_TIM_IC_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_IC_StructInit, %function
LL_TIM_IC_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	mov	r2, #65536
	strd	r3, r2, [r0]
	strd	r3, r3, [r0, #8]
	bx	lr
	.size	LL_TIM_IC_StructInit, .-LL_TIM_IC_StructInit
	.section	.text.LL_TIM_IC_Init,"ax",%progbits
	.align	1
	.global	LL_TIM_IC_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_IC_Init, %function
LL_TIM_IC_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #256
	push	{r4, lr}
	beq	.L51
	bhi	.L52
	cmp	r1, #1
	beq	.L53
	cmp	r1, #16
	beq	.L54
.L59:
	movs	r0, #1
.L55:
	pop	{r4, pc}
.L52:
	cmp	r1, #4096
	bne	.L59
	ldr	r3, [r0, #32]
	ldr	r4, [r2, #12]
	ldr	r1, [r2, #4]
	bic	r3, r3, #4096
	str	r3, [r0, #32]
	ldr	r3, [r0, #28]
	orrs	r1, r1, r4
	ldr	r4, [r2, #8]
	ldr	r2, [r2]
	orrs	r1, r1, r4
	bic	r3, r3, #65280
	orr	r3, r3, r1, lsr #8
	str	r3, [r0, #28]
	ldr	r3, [r0, #32]
	bic	r3, r3, #40960
	orr	r3, r3, r2, lsl #12
	orr	r3, r3, #4096
	b	.L58
.L53:
	ldr	r3, [r0, #32]
	ldr	r4, [r2, #12]
	ldr	r1, [r2, #4]
	bic	r3, r3, #1
	str	r3, [r0, #32]
	ldr	r3, [r0, #24]
	orrs	r1, r1, r4
	ldr	r4, [r2, #8]
	ldr	r2, [r2]
	orrs	r1, r1, r4
	bic	r3, r3, #255
	orr	r3, r3, r1, lsr #16
	str	r3, [r0, #24]
	ldr	r3, [r0, #32]
	bic	r3, r3, #10
	orrs	r3, r3, r2
	orr	r3, r3, #1
.L58:
	str	r3, [r0, #32]
	movs	r0, #0
	b	.L55
.L54:
	ldr	r3, [r0, #32]
	ldr	r4, [r2, #12]
	ldr	r1, [r2, #4]
	bic	r3, r3, #16
	str	r3, [r0, #32]
	ldr	r3, [r0, #24]
	orrs	r1, r1, r4
	ldr	r4, [r2, #8]
	ldr	r2, [r2]
	orrs	r1, r1, r4
	bic	r3, r3, #65280
	orr	r3, r3, r1, lsr #8
	str	r3, [r0, #24]
	ldr	r3, [r0, #32]
	bic	r3, r3, #160
	orr	r3, r3, r2, lsl #4
	orr	r3, r3, #16
	b	.L58
.L51:
	ldr	r3, [r0, #32]
	ldr	r4, [r2, #12]
	ldr	r1, [r2, #4]
	bic	r3, r3, #256
	str	r3, [r0, #32]
	ldr	r3, [r0, #28]
	orrs	r1, r1, r4
	ldr	r4, [r2, #8]
	ldr	r2, [r2]
	orrs	r1, r1, r4
	bic	r3, r3, #255
	orr	r3, r3, r1, lsr #16
	str	r3, [r0, #28]
	ldr	r3, [r0, #32]
	bic	r3, r3, #2560
	orr	r3, r3, r2, lsl #8
	orr	r3, r3, #256
	b	.L58
	.size	LL_TIM_IC_Init, .-LL_TIM_IC_Init
	.section	.text.LL_TIM_ENCODER_StructInit,"ax",%progbits
	.align	1
	.global	LL_TIM_ENCODER_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_ENCODER_StructInit, %function
LL_TIM_ENCODER_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	movs	r2, #1
	strd	r2, r3, [r0]
	mov	r2, #65536
	strd	r2, r3, [r0, #8]
	strd	r3, r3, [r0, #16]
	strd	r2, r3, [r0, #24]
	str	r3, [r0, #32]
	bx	lr
	.size	LL_TIM_ENCODER_StructInit, .-LL_TIM_ENCODER_StructInit
	.section	.text.LL_TIM_ENCODER_Init,"ax",%progbits
	.align	1
	.global	LL_TIM_ENCODER_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_ENCODER_Init, %function
LL_TIM_ENCODER_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #32]
	push	{r4, r5, lr}
	bic	r3, r3, #17
	ldrh	r5, [r1, #18]
	ldrh	r4, [r1, #10]
	str	r3, [r0, #32]
	ldr	r2, [r0, #24]
	ldr	r3, [r0, #32]
	orrs	r4, r4, r5
	ldrh	r5, [r1, #14]
	bic	r2, r2, #255
	orrs	r4, r4, r5
	orrs	r4, r4, r2
	ldr	r2, [r1, #32]
	ldr	r5, [r1, #24]
	lsrs	r2, r2, #8
	orr	r2, r2, r5, lsr #8
	ldr	r5, [r1, #28]
	bic	r4, r4, #65280
	orr	r2, r2, r5, lsr #8
	orrs	r2, r2, r4
	ldr	r4, [r1, #4]
	bic	r3, r3, #170
	orrs	r3, r3, r4
	ldr	r4, [r1, #20]
	ldr	r1, [r1]
	orr	r3, r3, r4, lsl #4
	ldr	r4, [r0, #8]
	bic	r4, r4, #65536
	bic	r4, r4, #7
	orr	r3, r3, #17
	orrs	r4, r4, r1
	str	r4, [r0, #8]
	str	r2, [r0, #24]
	str	r3, [r0, #32]
	movs	r0, #0
	pop	{r4, r5, pc}
	.size	LL_TIM_ENCODER_Init, .-LL_TIM_ENCODER_Init
	.section	.text.LL_TIM_HALLSENSOR_StructInit,"ax",%progbits
	.align	1
	.global	LL_TIM_HALLSENSOR_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_HALLSENSOR_StructInit, %function
LL_TIM_HALLSENSOR_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	bx	lr
	.size	LL_TIM_HALLSENSOR_StructInit, .-LL_TIM_HALLSENSOR_StructInit
	.section	.text.LL_TIM_HALLSENSOR_Init,"ax",%progbits
	.align	1
	.global	LL_TIM_HALLSENSOR_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_HALLSENSOR_Init, %function
LL_TIM_HALLSENSOR_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #32]
	bic	r3, r3, #17
	push	{r4, r5, r6, r7, lr}
	str	r3, [r0, #32]
	ldr	r5, [r0, #4]
	ldr	r6, [r0, #24]
	ldr	r2, [r0, #32]
	ldr	r3, [r0, #8]
	ldrh	r7, [r1, #6]
	bic	r3, r3, #3211264
	bic	r3, r3, #119
	orr	r4, r3, #68
	ldrh	r3, [r1, #10]
	bic	r6, r6, #255
	orrs	r3, r3, r7
	orrs	r3, r3, r6
	bic	r3, r3, #16777216
	ldr	r6, [r1]
	bic	r3, r3, #64512
	orr	r3, r3, #28672
	bic	r2, r2, #170
	orr	r5, r5, #208
	orr	r3, r3, #3
	orrs	r2, r2, r6
	str	r5, [r0, #4]
	orr	r2, r2, #17
	str	r4, [r0, #8]
	str	r3, [r0, #24]
	ldr	r3, [r1, #12]
	str	r2, [r0, #32]
	str	r3, [r0, #56]
	movs	r0, #0
	pop	{r4, r5, r6, r7, pc}
	.size	LL_TIM_HALLSENSOR_Init, .-LL_TIM_HALLSENSOR_Init
	.section	.text.LL_TIM_BDTR_StructInit,"ax",%progbits
	.align	1
	.global	LL_TIM_BDTR_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_BDTR_StructInit, %function
LL_TIM_BDTR_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #16]
	strd	r3, r3, [r0, #24]
	strd	r3, r3, [r0, #32]
	strd	r3, r3, [r0, #40]
	str	r3, [r0, #8]
	strb	r3, [r0, #12]
	strh	r3, [r0, #14]	@ movhi
	bx	lr
	.size	LL_TIM_BDTR_StructInit, .-LL_TIM_BDTR_StructInit
	.section	.text.LL_TIM_BDTR_Init,"ax",%progbits
	.align	1
	.global	LL_TIM_BDTR_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_TIM_BDTR_Init, %function
LL_TIM_BDTR_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #8]
	ldrb	r2, [r1, #12]	@ zero_extendqisi2
	orrs	r2, r2, r3
	ldr	r3, [r1, #4]
	bic	r2, r2, #1024
	orrs	r2, r2, r3
	ldr	r3, [r1]
	bic	r2, r2, #2048
	orrs	r2, r2, r3
	ldrh	r3, [r1, #14]
	bic	r2, r2, #4096
	orrs	r3, r3, r2
	ldr	r2, [r1, #16]
	bic	r3, r3, #8192
	orrs	r3, r3, r2
	ldr	r2, [r1, #44]
	bic	r3, r3, #49152
	orrs	r3, r3, r2
	ldr	r2, [r1, #20]
	bic	r3, r3, #983040
	orrs	r3, r3, r2
	ldr	r2, [r1, #24]
	bic	r3, r3, #268435456
	orrs	r3, r3, r2
	ldr	r2, .L67
	cmp	r0, r2
	bne	.L66
	ldr	r2, [r1, #36]
	bic	r3, r3, #15728640
	orrs	r3, r3, r2
	ldr	r2, [r1, #28]
	bic	r3, r3, #16777216
	orrs	r3, r3, r2
	ldr	r2, [r1, #32]
	bic	r3, r3, #33554432
	orrs	r3, r3, r2
	ldr	r2, [r1, #40]
	bic	r3, r3, #536870912
	orrs	r3, r3, r2
.L66:
	str	r3, [r0, #68]
	movs	r0, #0
	bx	lr
.L68:
	.align	2
.L67:
	.word	1073818624
	.size	LL_TIM_BDTR_Init, .-LL_TIM_BDTR_Init
