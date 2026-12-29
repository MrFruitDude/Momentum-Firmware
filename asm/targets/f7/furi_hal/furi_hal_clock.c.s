@ Main firmware build of targets/f7/furi_hal/furi_hal_clock.c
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
	.file	"furi_hal_clock.c"
	.text
	.section	.text.LL_RCC_MSI_SetRange,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_MSI_SetRange, %function
LL_RCC_MSI_SetRange:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #1476395008
	ldr	r3, [r2]
	bic	r3, r3, #240
	orrs	r3, r3, r0
	str	r3, [r2]
	bx	lr
	.size	LL_RCC_MSI_SetRange, .-LL_RCC_MSI_SetRange
	.section	.text.furi_hal_clock_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_clock_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_init_early, %function
furi_hal_clock_init_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L3
	bl	LL_SetSystemCoreClock
	ldr	r3, .L3+4
	ldr	r0, [r3]
	pop	{r3, lr}
	b	LL_Init1msTick
.L4:
	.align	2
.L3:
	.word	4000000
	.word	SystemCoreClock
	.size	furi_hal_clock_init_early, .-furi_hal_clock_init_early
	.section	.text.furi_hal_clock_deinit_early,"ax",%progbits
	.align	1
	.global	furi_hal_clock_deinit_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_deinit_early, %function
furi_hal_clock_deinit_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	furi_hal_clock_deinit_early, .-furi_hal_clock_deinit_early
	.section	.rodata.furi_hal_clock_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalClock\000"
	.section	.text.furi_hal_clock_init,"ax",%progbits
	.align	1
	.global	furi_hal_clock_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_init, %function
furi_hal_clock_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #1476395008
	ldr	r2, .L33
	push	{r4, lr}
	str	r2, [r3, #156]
	ldr	r2, [r3, #156]
	bic	r2, r2, #16128
	orr	r2, r2, #9728
	str	r2, [r3, #156]
	ldr	r2, [r3]
	orr	r2, r2, #65536
	str	r2, [r3]
	ldr	r2, [r3]
	orr	r2, r2, #256
	str	r2, [r3]
.L7:
	ldr	r2, [r3]
	lsls	r0, r2, #14
	bpl	.L7
	ldr	r2, [r3]
	lsls	r1, r2, #21
	bpl	.L7
	ldr	r2, [r3, #8]
	ldr	r1, .L33+4
	orr	r2, r2, #32768
	str	r2, [r3, #8]
	ldr	r2, [r3]
	orr	r2, r2, #524288
	str	r2, [r3]
	ldr	r2, [r1]
	orr	r2, r2, #256
	str	r2, [r1]
	ldr	r2, [r3, #144]
	orr	r2, r2, #24
	str	r2, [r3, #144]
	ldr	r2, [r3, #144]
	orr	r2, r2, #1
	str	r2, [r3, #144]
	ldr	r2, [r3, #148]
	orr	r2, r2, #1
	str	r2, [r3, #148]
	mov	r3, #1476395008
.L9:
	ldr	r2, [r3, #144]
	lsls	r2, r2, #30
	bpl	.L9
	ldr	r2, [r3, #148]
	lsls	r4, r2, #30
	bpl	.L9
	ldr	r2, .L33+8
	ldr	r1, [r2, #128]
	orr	r1, r1, #262144
	str	r1, [r2, #128]
	ldr	r1, [r2]
	orr	r1, r1, #262144
	str	r1, [r2]
	ldr	r2, [r3, #24]
	ldr	r1, .L33+12
	orr	r2, r2, #512
	str	r2, [r3, #24]
	ldr	r2, [r3, #148]
	lsls	r0, r2, #4
	ittt	pl
	ldrpl	r2, [r3, #144]
	orrpl	r2, r2, #32
	strpl	r2, [r3, #144]
	mov	r3, #1476395008
	ldr	r2, [r3, #12]
	ands	r1, r1, r2
	ldr	r2, .L33+16
	orrs	r2, r2, r1
	str	r2, [r3, #12]
	ldr	r2, [r3]
	orr	r2, r2, #16777216
	str	r2, [r3]
	ldr	r2, [r3, #12]
	orr	r2, r2, #268435456
	str	r2, [r3, #12]
.L12:
	ldr	r2, [r3]
	lsls	r1, r2, #6
	bpl	.L12
	ldr	r2, [r3, #12]
	bic	r2, r2, #115
	orr	r2, r2, #19
	str	r2, [r3, #12]
	ldr	r2, [r3, #16]
	bic	r2, r2, #234881024
	bic	r2, r2, #32512
	orr	r2, r2, #33554432
	orr	r2, r2, #1536
	str	r2, [r3, #16]
	ldr	r2, [r3, #12]
	bic	r2, r2, #115
	orr	r2, r2, #19
	str	r2, [r3, #12]
	ldr	r2, [r3, #16]
	bic	r2, r2, #-536870912
	bic	r2, r2, #32512
	orr	r2, r2, #536870912
	orr	r2, r2, #1536
	str	r2, [r3, #16]
	ldr	r2, [r3]
	orr	r2, r2, #67108864
	str	r2, [r3]
	ldr	r2, [r3, #16]
	orr	r2, r2, #16777216
	str	r2, [r3, #16]
	ldr	r2, [r3, #16]
	orr	r2, r2, #268435456
	str	r2, [r3, #16]
	mov	r3, #1476395008
.L13:
	ldr	r2, [r3]
	lsls	r2, r2, #4
	bpl	.L13
	ldr	r2, [r3, #8]
	bic	r2, r2, #240
	str	r2, [r3, #8]
	ldr	r2, [r3, #264]
	bic	r2, r2, #240
	orr	r2, r2, #128
	str	r2, [r3, #264]
	ldr	r2, .L33+20
	ldr	r3, [r2]
	bic	r3, r3, #7
	orr	r3, r3, #3
	str	r3, [r2]
.L14:
	ldr	r3, [r2]
	and	r3, r3, #7
	cmp	r3, #3
	bne	.L14
	mov	r3, #1476395008
	ldr	r2, [r3, #8]
	orr	r2, r2, #3
	str	r2, [r3, #8]
.L15:
	ldr	r2, [r3, #8]
	and	r2, r2, #12
	cmp	r2, #12
	bne	.L15
	ldr	r2, [r3, #264]
	bic	r2, r2, #15
	str	r2, [r3, #264]
	ldr	r2, [r3, #8]
	bic	r2, r2, #1792
	str	r2, [r3, #8]
	ldr	r2, [r3, #8]
	bic	r2, r2, #14336
	str	r2, [r3, #8]
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
	mov	r3, #1476395008
.L16:
	ldr	r4, [r3]
	ands	r4, r4, #2
	bne	.L16
	ldr	r0, .L33+24
	bl	LL_SetSystemCoreClock
	ldr	r3, .L33+28
	ldr	r0, [r3]
	bl	LL_Init1msTick
	mov	r2, #-536813568
	ldr	r1, .L33+32
	ldr	r3, [r2, #16]
	orr	r3, r3, #2
	str	r3, [r2, #16]
	ldr	r3, [r1, #12]
	ubfx	r3, r3, #8, #3
	rsb	r2, r3, #7
	cmp	r2, #4
	add	r0, r3, #4
	it	cs
	movcs	r2, #4
	cmp	r0, #6
	it	hi
	subhi	r4, r3, #3
	mov	r3, #-1
	lsls	r3, r3, r2
	mvns	r3, r3
	lsls	r3, r3, r4
	lsls	r3, r3, #4
	uxtb	r3, r3
	strb	r3, [r1, #35]
	mov	r3, #1476395008
	pop	{r4, lr}
	ldr	r2, [r3, #136]
	ldr	r1, .L33+36
	bic	r2, r2, #201326592
	orr	r2, r2, #67108864
	str	r2, [r3, #136]
	ldr	r2, [r3, #36]
	bic	r2, r2, #3
	str	r2, [r3, #36]
	ldr	r2, [r3, #36]
	bic	r2, r2, #48
	orr	r2, r2, #16
	str	r2, [r3, #36]
	ldr	r2, [r3, #148]
	bic	r2, r2, #49152
	orr	r2, r2, #16384
	str	r2, [r3, #148]
	ldr	r2, [r3, #136]
	orr	r2, r2, #805306368
	str	r2, [r3, #136]
	movs	r0, #4
	ldr	r2, .L33+40
	b	furi_log_print_format
.L34:
	.align	2
.L33:
	.word	-889271554
	.word	1476396032
	.word	1476397056
	.word	536838284
	.word	536872979
	.word	1476411392
	.word	64000000
	.word	SystemCoreClock
	.word	-536810240
	.word	.LC1
	.word	.LC0
	.size	furi_hal_clock_init, .-furi_hal_clock_init
	.section	.text.furi_hal_clock_switch_hse2hsi,"ax",%progbits
	.align	1
	.global	furi_hal_clock_switch_hse2hsi
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_switch_hse2hsi, %function
furi_hal_clock_switch_hse2hsi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	ldr	r2, [r3]
	orr	r2, r2, #256
	str	r2, [r3]
.L36:
	ldr	r2, [r3]
	lsls	r0, r2, #21
	bpl	.L36
	ldr	r2, [r3, #8]
	bic	r2, r2, #3
	orr	r2, r2, #1
	str	r2, [r3, #8]
	ldr	r3, [r3, #36]
	lsls	r1, r3, #30
	bne	.L44
	mov	r2, #1476395008
.L37:
	ldr	r3, [r2, #8]
	and	r3, r3, #12
	cmp	r3, #4
	bne	.L37
	ldr	r3, .L45
	ldr	r2, [r3]
	bic	r2, r2, #7
	str	r2, [r3]
.L38:
	ldr	r2, [r3]
	lsls	r2, r2, #29
	bne	.L38
	pop	{r3, pc}
.L44:
	mov	ip, #2
	.syntax unified
	sukima359:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	.align	2
.L45:
	.word	1476411392
	.size	furi_hal_clock_switch_hse2hsi, .-furi_hal_clock_switch_hse2hsi
	.section	.text.furi_hal_clock_switch_hsi2hse,"ax",%progbits
	.align	1
	.global	furi_hal_clock_switch_hsi2hse
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_switch_hsi2hse, %function
furi_hal_clock_switch_hsi2hse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r2, [r3]
	orr	r2, r2, #65536
	str	r2, [r3]
.L48:
	ldr	r2, [r3]
	lsls	r2, r2, #14
	bpl	.L48
	ldr	r2, .L55
	ldr	r3, [r2]
	bic	r3, r3, #7
	orr	r3, r3, #1
	str	r3, [r2]
.L49:
	ldr	r3, [r2]
	and	r3, r3, #7
	cmp	r3, #1
	bne	.L49
	mov	r2, #1476395008
	ldr	r3, [r2, #8]
	bic	r3, r3, #3
	orr	r3, r3, #2
	str	r3, [r2, #8]
.L50:
	ldr	r3, [r2, #8]
	and	r3, r3, #12
	cmp	r3, #8
	bne	.L50
	bx	lr
.L56:
	.align	2
.L55:
	.word	1476411392
	.size	furi_hal_clock_switch_hsi2hse, .-furi_hal_clock_switch_hsi2hse
	.section	.text.furi_hal_clock_switch_hse2pll,"ax",%progbits
	.align	1
	.global	furi_hal_clock_switch_hse2pll
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_switch_hse2pll, %function
furi_hal_clock_switch_hse2pll:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #1476395008
	push	{r4, lr}
	ldr	r2, [r3, #8]
	and	r2, r2, #12
	cmp	r2, #8
	beq	.L58
	mov	ip, #2
	.syntax unified
	sukima430:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	ldr	r2, [r3]
	orr	r2, r2, #16777216
	str	r2, [r3]
	ldr	r2, [r3]
	orr	r2, r2, #67108864
	str	r2, [r3]
.L59:
	ldr	r2, [r3]
	lsls	r2, r2, #6
	bpl	.L59
	mov	r4, #1476395008
.L60:
	ldr	r3, [r4]
	lsls	r3, r3, #4
	bpl	.L60
	movs	r0, #0
	bl	SHCI_C2_SetSystemClock
	ldr	r3, [r4, #8]
	and	r3, r3, #12
	cmp	r3, #12
	bne	.L62
	ldr	r0, .L67
	bl	LL_SetSystemCoreClock
	ldr	r3, .L67+4
	mov	r2, #1000
	ldr	r3, [r3]
	udiv	r3, r3, r2
	mov	r2, #-536813568
	subs	r3, r3, #1
	str	r3, [r2, #20]
	movs	r0, #1
.L61:
	pop	{r4, pc}
.L62:
	movs	r0, #0
	b	.L61
.L68:
	.align	2
.L67:
	.word	64000000
	.word	SystemCoreClock
	.size	furi_hal_clock_switch_hse2pll, .-furi_hal_clock_switch_hse2pll
	.section	.text.furi_hal_clock_switch_pll2hse,"ax",%progbits
	.align	1
	.global	furi_hal_clock_switch_pll2hse
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_switch_pll2hse, %function
furi_hal_clock_switch_pll2hse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, #1476395008
	ldr	r3, [r4, #8]
	and	r3, r3, #12
	cmp	r3, #12
	beq	.L70
	mov	ip, #2
	.syntax unified
	sukima504:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	ldr	r3, [r4]
	orr	r3, r3, #65536
	str	r3, [r4]
.L71:
	ldr	r3, [r4]
	lsls	r3, r3, #14
	bpl	.L71
	movs	r0, #1
	bl	SHCI_C2_SetSystemClock
	ldr	r3, [r4, #8]
	and	r3, r3, #12
	cmp	r3, #8
	bne	.L73
	ldr	r0, .L76
	bl	LL_SetSystemCoreClock
	ldr	r3, .L76+4
	mov	r2, #1000
	ldr	r3, [r3]
	udiv	r3, r3, r2
	mov	r2, #-536813568
	subs	r3, r3, #1
	str	r3, [r2, #20]
	movs	r0, #1
.L72:
	pop	{r4, pc}
.L73:
	movs	r0, #0
	b	.L72
.L77:
	.align	2
.L76:
	.word	32000000
	.word	SystemCoreClock
	.size	furi_hal_clock_switch_pll2hse, .-furi_hal_clock_switch_pll2hse
	.section	.text.furi_hal_clock_suspend_tick,"ax",%progbits
	.align	1
	.global	furi_hal_clock_suspend_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_suspend_tick, %function
furi_hal_clock_suspend_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #-536813568
	ldr	r3, [r2, #16]
	bic	r3, r3, #1
	str	r3, [r2, #16]
	bx	lr
	.size	furi_hal_clock_suspend_tick, .-furi_hal_clock_suspend_tick
	.section	.text.furi_hal_clock_resume_tick,"ax",%progbits
	.align	1
	.global	furi_hal_clock_resume_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_resume_tick, %function
furi_hal_clock_resume_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #-536813568
	ldr	r3, [r2, #16]
	orr	r3, r3, #1
	str	r3, [r2, #16]
	bx	lr
	.size	furi_hal_clock_resume_tick, .-furi_hal_clock_resume_tick
	.section	.text.furi_hal_clock_mco_enable,"ax",%progbits
	.align	1
	.global	furi_hal_clock_mco_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_mco_enable, %function
furi_hal_clock_mco_enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, #1476395008
	mov	r4, r1
	cbnz	r0, .L81
	ldr	r1, [r3, #8]
	bic	r1, r1, #2130706432
	orrs	r1, r1, r4
	orr	r1, r1, #134217728
.L103:
	str	r1, [r3, #8]
	pop	{r4, pc}
.L81:
	cmp	r0, #1
	bne	.L83
	ldr	r1, [r3, #8]
	bic	r1, r1, #2130706432
	orrs	r1, r1, r4
	orr	r1, r1, #16777216
	b	.L103
.L83:
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
.L84:
	ldr	r2, [r3]
	lsls	r2, r2, #30
	bpl	.L84
	subs	r0, r0, #2
	cmp	r0, #11
	bhi	.L85
	tbb	[pc, r0]
.L87:
	.byte	(.L98-.L87)/2
	.byte	(.L97-.L87)/2
	.byte	(.L96-.L87)/2
	.byte	(.L95-.L87)/2
	.byte	(.L94-.L87)/2
	.byte	(.L93-.L87)/2
	.byte	(.L92-.L87)/2
	.byte	(.L91-.L87)/2
	.byte	(.L90-.L87)/2
	.byte	(.L89-.L87)/2
	.byte	(.L88-.L87)/2
	.byte	(.L86-.L87)/2
	.p2align 1
.L98:
	movs	r0, #0
.L102:
	bl	LL_RCC_MSI_SetRange
.L85:
	mov	r3, #1476395008
	ldr	r1, [r3, #8]
	bic	r1, r1, #2130706432
	orrs	r1, r1, r4
	orr	r1, r1, #33554432
	b	.L103
.L97:
	movs	r0, #16
	b	.L102
.L96:
	movs	r0, #32
	b	.L102
.L95:
	movs	r0, #48
	b	.L102
.L94:
	movs	r0, #64
	b	.L102
.L93:
	movs	r0, #80
	b	.L102
.L92:
	movs	r0, #96
	b	.L102
.L91:
	movs	r0, #112
	b	.L102
.L90:
	movs	r0, #128
	b	.L102
.L89:
	movs	r0, #144
	b	.L102
.L88:
	movs	r0, #160
	b	.L102
.L86:
	movs	r0, #176
	b	.L102
	.size	furi_hal_clock_mco_enable, .-furi_hal_clock_mco_enable
	.section	.text.furi_hal_clock_mco_disable,"ax",%progbits
	.align	1
	.global	furi_hal_clock_mco_disable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_clock_mco_disable, %function
furi_hal_clock_mco_disable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r2, [r3, #8]
	bic	r2, r2, #2130706432
	str	r2, [r3, #8]
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
.L105:
	ldr	r2, [r3]
	lsls	r2, r2, #30
	bmi	.L105
	bx	lr
	.size	furi_hal_clock_mco_disable, .-furi_hal_clock_mco_disable
@ The same code is also used as:
	.global	DebugMon_Handler
	.thumb_set	DebugMon_Handler, furi_hal_clock_deinit_early
	.global	srand
	.thumb_set	srand, furi_hal_clock_deinit_early
	.global	furi_hal_rtc_deinit_early
	.thumb_set	furi_hal_rtc_deinit_early, furi_hal_clock_deinit_early
