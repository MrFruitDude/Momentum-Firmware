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
	.section	.text.furi_hal_i2c_bus_handle_power_event,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_bus_handle_power_event
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_bus_handle_power_event, %function
furi_hal_i2c_bus_handle_power_event:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	mov	r4, r1
	cmp	r1, #0
	bne	.L22
	movs	r6, #4
	mov	r3, r1
	mov	r2, r1
	ldr	r0, .L26
	str	r6, [sp]
	mov	r1, r6
	bl	furi_hal_gpio_init_ex
	mov	r3, r4
	mov	r2, r4
	mov	r1, r6
	ldr	r0, .L26+4
	str	r6, [sp]
	bl	furi_hal_gpio_init_ex
	strd	r4, r4, [sp, #20]
	strd	r4, r4, [sp, #28]
	str	r4, [sp, #12]
	str	r4, [sp, #36]
	bl	furi_hal_version_get_hw_version
	ldr	r2, .L26+8
	ldr	r3, .L26+12
	cmp	r0, #10
	it	hi
	movhi	r3, r2
	str	r3, [sp, #16]
	ldr	r3, [r5]
	add	r1, sp, #12
	ldr	r0, [r3]
	bl	LL_I2C_Init
	ldr	r3, [r5]
	ldr	r3, [r3]
	ldr	r2, [r3, #4]
	orr	r2, r2, #33554432
	str	r2, [r3, #4]
	ldr	r2, [r3, #12]
	bic	r2, r2, #2040
	bic	r2, r2, #6
	str	r2, [r3, #12]
	ldr	r2, [r3, #12]
	bic	r2, r2, #32768
	str	r2, [r3, #12]
	ldr	r2, [r3]
	bic	r2, r2, #524288
	str	r2, [r3]
	ldr	r2, [r3]
	bic	r2, r2, #131072
	str	r2, [r3]
.L21:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L22:
	cmp	r1, #1
	bne	.L21
	ldr	r3, [r0]
	ldr	r0, .L26
	ldr	r2, [r3]
	ldr	r4, .L26+4
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	ldr	r3, [r4]
	ldrh	r2, [r4, #4]
	str	r2, [r3, #24]
	movs	r5, #16
	movs	r3, #0
	mov	r2, r3
	str	r5, [sp]
	movs	r1, #5
	bl	furi_hal_gpio_init_ex
	movs	r3, #0
	str	r5, [sp]
	mov	r2, r3
	movs	r1, #5
	mov	r0, r4
	bl	furi_hal_gpio_init_ex
	b	.L21
.L27:
	.align	2
.L26:
	.word	gpio_i2c_power_sda
	.word	gpio_i2c_power_scl
	.word	6300019
	.word	275807676
	.size	furi_hal_i2c_bus_handle_power_event, .-furi_hal_i2c_bus_handle_power_event
	.section	.text.furi_hal_i2c_bus_handle_external_event,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_bus_handle_external_event
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_bus_handle_external_event, %function
furi_hal_i2c_bus_handle_external_event:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	mov	r4, r1
	cmp	r1, #0
	bne	.L29
	movs	r6, #4
	mov	r3, r1
	mov	r2, r1
	ldr	r0, .L31
	str	r6, [sp]
	mov	r1, r6
	bl	furi_hal_gpio_init_ex
	mov	r2, r4
	ldr	r0, .L31+4
	str	r6, [sp]
	mov	r3, r4
	mov	r1, r6
	bl	furi_hal_gpio_init_ex
	ldr	r3, .L31+8
	str	r3, [sp, #16]
	ldr	r3, [r5]
	str	r4, [sp, #12]
	ldr	r0, [r3]
	str	r4, [sp, #36]
	add	r1, sp, #12
	strd	r4, r4, [sp, #20]
	strd	r4, r4, [sp, #28]
	bl	LL_I2C_Init
	ldr	r3, [r5]
	ldr	r3, [r3]
	ldr	r2, [r3, #4]
	orr	r2, r2, #33554432
	str	r2, [r3, #4]
	ldr	r2, [r3, #12]
	bic	r2, r2, #2040
	bic	r2, r2, #6
	str	r2, [r3, #12]
	ldr	r2, [r3, #12]
	bic	r2, r2, #32768
	str	r2, [r3, #12]
	ldr	r2, [r3]
	bic	r2, r2, #524288
	str	r2, [r3]
	ldr	r2, [r3]
	bic	r2, r2, #131072
	str	r2, [r3]
.L28:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L29:
	cmp	r1, #1
	bne	.L28
	ldr	r3, [r0]
	ldr	r0, .L31
	ldr	r2, [r3]
	ldr	r4, .L31+4
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	ldr	r3, [r4]
	ldrh	r2, [r4, #4]
	str	r2, [r3, #24]
	movs	r5, #16
	movs	r3, #0
	mov	r2, r3
	str	r5, [sp]
	movs	r1, #5
	bl	furi_hal_gpio_init_ex
	movs	r3, #0
	str	r5, [sp]
	mov	r2, r3
	movs	r1, #5
	mov	r0, r4
	bl	furi_hal_gpio_init_ex
	b	.L28
.L32:
	.align	2
.L31:
	.word	gpio_ext_pc0
	.word	gpio_ext_pc1
	.word	275807676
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
	bhi	.L33
	tbb	[pc, r1]
.L36:
	.byte	(.L41-.L36)/2
	.byte	(.L40-.L36)/2
	.byte	(.L39-.L36)/2
	.byte	(.L38-.L36)/2
	.byte	(.L37-.L36)/2
	.byte	(.L35-.L36)/2
	.p2align 1
.L41:
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r3, .L51
	str	r0, [r3]
	movs	r3, #0
	str	r3, [r4, #4]
.L33:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L40:
	ldr	r3, .L51
	ldr	r0, [r3]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_mutex_free
.L39:
	ldr	r3, .L51
	mov	r1, #-1
	ldr	r0, [r3]
	bl	furi_mutex_acquire
.L50:
	cmp	r0, #0
	beq	.L33
	mov	ip, #2
	.syntax unified
	sukima363:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	ldr	r3, .L51
	ldr	r0, [r3]
	bl	furi_mutex_release
	b	.L50
.L37:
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
.L35:
	movs	r0, #28
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_hal_bus_disable
.L52:
	.align	2
.L51:
	.word	furi_hal_i2c_bus_external_mutex
	.size	furi_hal_i2c_bus_external_event, .-furi_hal_i2c_bus_external_event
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
