@ Main firmware build of targets/f7/furi_hal/furi_hal_i2c_config.c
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
	.file	"furi_hal_i2c_config.c"
	.text
	.section	.text.furi_hal_i2c_bus_power_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_bus_power_event, %function
furi_hal_i2c_bus_power_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cmp	r1, #5
	bhi	.L1
	tbb	[pc, r1]
.L4:
	.byte	(.L9-.L4)/2
	.byte	(.L8-.L4)/2
	.byte	(.L7-.L4)/2
	.byte	(.L6-.L4)/2
	.byte	(.L5-.L4)/2
	.byte	(.L3-.L4)/2
	.p2align 1
.L9:
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r3, .L19
	str	r0, [r3]
	movs	r3, #0
	str	r3, [r4, #4]
.L1:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L8:
	ldr	r3, .L19
	ldr	r0, [r3]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_mutex_free
.L7:
	ldr	r3, .L19
	mov	r1, #-1
	ldr	r0, [r3]
	bl	furi_mutex_acquire
.L18:
	cmp	r0, #0
	beq	.L1
	mov	ip, #2
	.syntax unified
	sukima53:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldr	r3, .L19
	ldr	r0, [r3]
	bl	furi_mutex_release
	b	.L18
.L5:
	mov	r4, sp
	mov	r0, r4
	bl	__furi_critical_enter
	movs	r0, #27
	bl	furi_hal_bus_enable
	mov	r2, #1476395008
	ldr	r3, [r2, #136]
	bic	r3, r3, #12288
	str	r3, [r2, #136]
	ldm	r4, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	__furi_critical_exit
.L3:
	movs	r0, #27
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_hal_bus_disable
.L20:
	.align	2
.L19:
	.word	furi_hal_i2c_bus_power_mutex
	.size	furi_hal_i2c_bus_power_event, .-furi_hal_i2c_bus_power_event
	.section	.text.furi_hal_i2c_bus_handle_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_bus_handle_event, %function
furi_hal_i2c_bus_handle_event:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #40
	mov	r6, r2
	mov	r8, r3
	mov	r5, r1
	cmp	r1, #0
	bne	.L22
	movs	r7, #4
	str	r7, [sp]
	mov	r3, r1
	mov	r2, r1
	ldr	r0, [r6]
	mov	r1, r7
	bl	furi_hal_gpio_init_ex
	str	r7, [sp]
	mov	r3, r5
	ldr	r0, [r6, #4]
	mov	r2, r5
	mov	r1, r7
	bl	furi_hal_gpio_init_ex
	add	r1, sp, #12
	mov	r0, r4
	strd	r5, r5, [sp, #20]
	strd	r5, r5, [sp, #28]
	str	r5, [sp, #12]
	str	r5, [sp, #36]
	str	r8, [sp, #16]
	bl	LL_I2C_Init
	ldr	r3, [r4, #4]
	orr	r3, r3, #33554432
	str	r3, [r4, #4]
	ldr	r3, [r4, #12]
	bic	r3, r3, #2040
	bic	r3, r3, #6
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	bic	r3, r3, #32768
	str	r3, [r4, #12]
	ldr	r3, [r4]
	bic	r3, r3, #524288
	str	r3, [r4]
	ldr	r3, [r4]
	bic	r3, r3, #131072
	str	r3, [r4]
.L21:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L22:
	cmp	r1, #1
	bne	.L21
	ldr	r3, [r0]
	bic	r3, r3, #1
	str	r3, [r0]
	ldr	r0, [r2]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	ldr	r3, [r6, #4]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	movs	r4, #16
	movs	r3, #0
	mov	r2, r3
	str	r4, [sp]
	movs	r1, #5
	bl	furi_hal_gpio_init_ex
	str	r4, [sp]
	movs	r3, #0
	ldr	r0, [r6, #4]
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init_ex
	b	.L21
	.size	furi_hal_i2c_bus_handle_event, .-furi_hal_i2c_bus_handle_event
	.section	.text.furi_hal_i2c_bus_handle_power_event,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_bus_handle_power_event
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_bus_handle_power_event, %function
furi_hal_i2c_bus_handle_power_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	bl	furi_hal_version_get_hw_version
	ldr	r5, [r5]
	ldr	r2, .L27
	ldr	r3, .L27+4
	mov	r1, r4
	cmp	r0, #10
	it	hi
	movhi	r3, r2
	ldr	r0, [r5]
	ldr	r2, .L27+8
	pop	{r4, r5, r6, lr}
	b	furi_hal_i2c_bus_handle_event
.L28:
	.align	2
.L27:
	.word	6300019
	.word	275807676
	.word	pins.1
	.size	furi_hal_i2c_bus_handle_power_event, .-furi_hal_i2c_bus_handle_power_event
	.section	.text.furi_hal_i2c_bus_handle_external_event,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_bus_handle_external_event
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_bus_handle_external_event, %function
furi_hal_i2c_bus_handle_external_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	ldr	r3, .L30
	ldr	r2, .L30+4
	ldr	r0, [r0]
	b	furi_hal_i2c_bus_handle_event
.L31:
	.align	2
.L30:
	.word	275807676
	.word	pins.0
	.size	furi_hal_i2c_bus_handle_external_event, .-furi_hal_i2c_bus_handle_external_event
	.section	.text.furi_hal_i2c_bus_external_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_bus_external_event, %function
furi_hal_i2c_bus_external_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cmp	r1, #5
	bhi	.L32
	tbb	[pc, r1]
.L35:
	.byte	(.L40-.L35)/2
	.byte	(.L39-.L35)/2
	.byte	(.L38-.L35)/2
	.byte	(.L37-.L35)/2
	.byte	(.L36-.L35)/2
	.byte	(.L34-.L35)/2
	.p2align 1
.L40:
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r3, .L50
	str	r0, [r3]
	movs	r3, #0
	str	r3, [r4, #4]
.L32:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L39:
	ldr	r3, .L50
	ldr	r0, [r3]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_mutex_free
.L38:
	ldr	r3, .L50
	mov	r1, #-1
	ldr	r0, [r3]
	bl	furi_mutex_acquire
.L49:
	cmp	r0, #0
	beq	.L32
	mov	ip, #2
	.syntax unified
	sukima294:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	ldr	r3, .L50
	ldr	r0, [r3]
	bl	furi_mutex_release
	b	.L49
.L36:
	mov	r4, sp
	mov	r0, r4
	bl	__furi_critical_enter
	movs	r0, #28
	bl	furi_hal_bus_enable
	mov	r2, #1476395008
	ldr	r3, [r2, #136]
	bic	r3, r3, #196608
	str	r3, [r2, #136]
	ldm	r4, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	__furi_critical_exit
.L34:
	movs	r0, #28
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_hal_bus_disable
.L51:
	.align	2
.L50:
	.word	furi_hal_i2c_bus_external_mutex
	.size	furi_hal_i2c_bus_external_event, .-furi_hal_i2c_bus_external_event
	.section	.rodata.pins.0,"a"
	.align	2
	.type	pins.0, %object
	.size	pins.0, 8
pins.0:
	.word	gpio_ext_pc0
	.word	gpio_ext_pc1
	.section	.rodata.pins.1,"a"
	.align	2
	.type	pins.1, %object
	.size	pins.1, 8
pins.1:
	.word	gpio_i2c_power_sda
	.word	gpio_i2c_power_scl
	.global	furi_hal_i2c_handle_external
	.section	.rodata.furi_hal_i2c_handle_external,"a"
	.align	2
	.type	furi_hal_i2c_handle_external, %object
	.size	furi_hal_i2c_handle_external, 8
furi_hal_i2c_handle_external:
	.word	furi_hal_i2c_bus_external
	.word	furi_hal_i2c_bus_handle_external_event
	.global	furi_hal_i2c_handle_power
	.section	.rodata.furi_hal_i2c_handle_power,"a"
	.align	2
	.type	furi_hal_i2c_handle_power, %object
	.size	furi_hal_i2c_handle_power, 8
furi_hal_i2c_handle_power:
	.word	furi_hal_i2c_bus_power
	.word	furi_hal_i2c_bus_handle_power_event
	.global	furi_hal_i2c_bus_external
	.section	.data.furi_hal_i2c_bus_external,"aw"
	.align	2
	.type	furi_hal_i2c_bus_external, %object
	.size	furi_hal_i2c_bus_external, 12
furi_hal_i2c_bus_external:
	.word	1073765376
	.space	4
	.word	furi_hal_i2c_bus_external_event
	.global	furi_hal_i2c_bus_external_mutex
	.section	.bss.furi_hal_i2c_bus_external_mutex,"aw",%nobits
	.align	2
	.type	furi_hal_i2c_bus_external_mutex, %object
	.size	furi_hal_i2c_bus_external_mutex, 4
furi_hal_i2c_bus_external_mutex:
	.space	4
	.global	furi_hal_i2c_bus_power
	.section	.data.furi_hal_i2c_bus_power,"aw"
	.align	2
	.type	furi_hal_i2c_bus_power, %object
	.size	furi_hal_i2c_bus_power, 12
furi_hal_i2c_bus_power:
	.word	1073763328
	.space	4
	.word	furi_hal_i2c_bus_power_event
	.global	furi_hal_i2c_bus_power_mutex
	.section	.bss.furi_hal_i2c_bus_power_mutex,"aw",%nobits
	.align	2
	.type	furi_hal_i2c_bus_power_mutex, %object
	.size	furi_hal_i2c_bus_power_mutex, 4
furi_hal_i2c_bus_power_mutex:
	.space	4
