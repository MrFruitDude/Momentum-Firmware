@ Main firmware build of applications/services/rpc/rpc_gpio.c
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
	.file	"rpc_gpio.c"
	.text
	.section	.text.LL_GPIO_GetPinMode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_GPIO_GetPinMode, %function
LL_GPIO_GetPinMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	rbit r3, r1
	.thumb
	.syntax unified
	clz	r3, r3
	ldr	r2, [r0]
	.syntax unified
	rbit r1, r1
	.thumb
	.syntax unified
	lsls	r3, r3, #1
	movs	r0, #3
	lsls	r0, r0, r3
	clz	r1, r1
	ands	r0, r0, r2
	lsls	r1, r1, #1
	lsrs	r0, r0, r1
	bx	lr
	.size	LL_GPIO_GetPinMode, .-LL_GPIO_GetPinMode
	.section	.text.rpc_system_gpio_get_pin_mode,"ax",%progbits
	.align	1
	.global	rpc_system_gpio_get_pin_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gpio_get_pin_mode, %function
rpc_system_gpio_get_pin_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	ldr	r3, .L10
	mov	r5, r0
	mov	r0, #544
	ldr	r7, [r3, r2, lsl #2]
	mov	r6, r1
	bl	malloc
	ldr	r3, [r5]
	str	r3, [r0]
	movs	r5, #0
	mov	r4, r0
	strb	r5, [r0, #5]
	ldrh	r1, [r7, #4]
	ldr	r0, [r7]
	bl	LL_GPIO_GetPinMode
	cbz	r0, .L8
	cmp	r0, #1
	beq	.L9
	movs	r0, #59
.L8:
	movs	r3, #1
.L7:
	movs	r2, #54
	strb	r0, [r4, #4]
	strh	r2, [r4, #16]	@ movhi
	mov	r0, r6
	strb	r3, [r4, #24]
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L9:
	mov	r0, r5
	mov	r3, r5
	b	.L7
.L11:
	.align	2
.L10:
	.word	CSWTCH.6
	.size	rpc_system_gpio_get_pin_mode, .-rpc_system_gpio_get_pin_mode
	.section	.text.rpc_system_gpio_get_otg_mode,"ax",%progbits
	.align	1
	.global	rpc_system_gpio_get_otg_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gpio_get_otg_mode, %function
rpc_system_gpio_get_otg_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r0
	bl	furi_hal_power_is_otg_enabled
	mov	r6, r0
	mov	r0, #544
	bl	malloc
	ldr	r3, [r7]
	str	r3, [r0]
	movs	r3, #73
	mov	r4, r0
	strh	r3, [r0, #16]	@ movhi
	strb	r6, [r0, #24]
	mov	r1, r0
	mov	r0, r5
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
	.size	rpc_system_gpio_get_otg_mode, .-rpc_system_gpio_get_otg_mode
	.section	.rodata.rpc_system_gpio_set_otg_mode.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"power\000"
	.section	.text.rpc_system_gpio_set_otg_mode,"ax",%progbits
	.align	1
	.global	rpc_system_gpio_set_otg_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gpio_set_otg_mode, %function
rpc_system_gpio_set_otg_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r6, [r0, #24]	@ zero_extendqisi2
	mov	r4, r0
	ldr	r0, .L17
	mov	r5, r1
	bl	furi_record_open
	cbnz	r6, .L14
	mov	r1, r6
.L16:
	bl	power_enable_otg
	ldr	r0, .L17
	bl	furi_record_close
	ldr	r1, [r4]
	mov	r0, r5
	movs	r2, #0
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L14:
	movs	r1, #1
	b	.L16
.L18:
	.align	2
.L17:
	.word	.LC0
	.size	rpc_system_gpio_set_otg_mode, .-rpc_system_gpio_set_otg_mode
	.section	.text.rpc_system_gpio_set_pin_mode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gpio_set_pin_mode, %function
rpc_system_gpio_set_pin_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L22
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	push	{r4, r5, r6, lr}
	ldr	r5, [r3, r2, lsl #2]
	ldrb	r3, [r0, #25]	@ zero_extendqisi2
	mov	r4, r0
	mov	r6, r1
	cbnz	r3, .L20
	movs	r1, #1
	mov	r0, r5
	bl	furi_hal_gpio_init_simple
	ldrh	r3, [r5, #4]
	ldr	r2, [r5]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
.L21:
	ldr	r1, [r4]
	mov	r0, r6
	movs	r2, #0
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L20:
	movs	r1, #0
	mov	r0, r5
	bl	furi_hal_gpio_init_simple
	b	.L21
.L23:
	.align	2
.L22:
	.word	CSWTCH.6
	.size	rpc_system_gpio_set_pin_mode, .-rpc_system_gpio_set_pin_mode
	.section	.text.rpc_system_gpio_set_input_pull,"ax",%progbits
	.align	1
	.global	rpc_system_gpio_set_input_pull
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gpio_set_input_pull, %function
rpc_system_gpio_set_input_pull:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	ldr	r3, .L27
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, [r3, r2, lsl #2]
	ldrb	r8, [r0, #25]	@ zero_extendqisi2
	mov	r5, r0
	mov	r6, r1
	ldr	r0, [r7]
	ldrh	r1, [r7, #4]
	bl	LL_GPIO_GetPinMode
	mov	r4, r0
	cbnz	r0, .L26
	mov	r3, r0
	mov	r2, r8
	mov	r1, r0
	mov	r0, r7
	bl	furi_hal_gpio_init
	mov	r2, r4
.L25:
	ldr	r1, [r5]
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b	rpc_send_and_release_empty
.L26:
	movs	r2, #58
	b	.L25
.L28:
	.align	2
.L27:
	.word	CSWTCH.6
	.size	rpc_system_gpio_set_input_pull, .-rpc_system_gpio_set_input_pull
	.section	.text.rpc_system_gpio_write_pin,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gpio_write_pin, %function
rpc_system_gpio_write_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	ldr	r3, .L34
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r9, [r3, r2, lsl #2]
	ldr	r10, [r0, #28]
	mov	r5, r0
	mov	r0, #544
	mov	r6, r1
	bl	malloc
	ldr	r3, [r5]
	ldr	r7, [r9]
	ldrh	r5, [r9, #4]
	str	r3, [r0]
	mov	r8, #0
	strb	r8, [r0, #5]
	mov	r4, r0
	mov	r1, r5
	mov	r0, r7
	bl	LL_GPIO_GetPinMode
	cmp	r0, #1
	beq	.L30
	movs	r3, #58
	strb	r3, [r4, #4]
.L31:
	mov	r0, r6
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	free
.L30:
	strb	r8, [r4, #4]
	cmp	r10, #0
	beq	.L32
.L33:
	str	r5, [r7, #24]
	b	.L31
.L32:
	lsls	r5, r5, #16
	b	.L33
.L35:
	.align	2
.L34:
	.word	CSWTCH.6
	.size	rpc_system_gpio_write_pin, .-rpc_system_gpio_write_pin
	.section	.text.rpc_system_gpio_read_pin,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gpio_read_pin, %function
rpc_system_gpio_read_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	ldr	r3, .L39
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r0, #544
	ldr	r8, [r3, r2, lsl #2]
	mov	r6, r1
	bl	malloc
	ldr	r3, [r5]
	ldr	r7, [r8]
	ldrh	r5, [r8, #4]
	str	r3, [r0]
	movs	r3, #0
	mov	r4, r0
	strb	r3, [r0, #5]
	mov	r1, r5
	mov	r0, r7
	bl	LL_GPIO_GetPinMode
	cbz	r0, .L37
	movs	r3, #58
	strb	r3, [r4, #4]
.L38:
	mov	r0, r6
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	free
.L37:
	movs	r3, #56
	strb	r0, [r4, #4]
	strh	r3, [r4, #16]	@ movhi
	ldr	r3, [r7, #16]
	tst	r5, r3
	ite	ne
	movne	r3, #1
	moveq	r3, #0
	str	r3, [r4, #24]
	b	.L38
.L40:
	.align	2
.L39:
	.word	CSWTCH.6
	.size	rpc_system_gpio_read_pin, .-rpc_system_gpio_read_pin
	.section	.text.rpc_system_gpio_alloc,"ax",%progbits
	.align	1
	.global	rpc_system_gpio_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gpio_alloc, %function
rpc_system_gpio_alloc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r4, r0
	ldr	r3, .L42
	str	r0, [sp, #12]
	movs	r5, #0
	add	r2, sp, #4
	movs	r1, #51
	str	r3, [sp, #8]
	str	r5, [sp, #4]
	bl	rpc_add_handler
	ldr	r3, .L42+4
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #57
	bl	rpc_add_handler
	ldr	r3, .L42+8
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #55
	bl	rpc_add_handler
	ldr	r3, .L42+12
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #53
	bl	rpc_add_handler
	ldr	r3, .L42+16
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #52
	bl	rpc_add_handler
	ldr	r3, .L42+20
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #72
	bl	rpc_add_handler
	ldr	r3, .L42+24
	str	r3, [sp, #8]
	mov	r0, r4
	add	r2, sp, #4
	movs	r1, #74
	bl	rpc_add_handler
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L43:
	.align	2
.L42:
	.word	rpc_system_gpio_set_pin_mode
	.word	rpc_system_gpio_write_pin
	.word	rpc_system_gpio_read_pin
	.word	rpc_system_gpio_get_pin_mode
	.word	rpc_system_gpio_set_input_pull
	.word	rpc_system_gpio_get_otg_mode
	.word	rpc_system_gpio_set_otg_mode
	.size	rpc_system_gpio_alloc, .-rpc_system_gpio_alloc
	.section	.rodata.CSWTCH.6,"a"
	.align	2
	.type	CSWTCH.6, %object
	.size	CSWTCH.6, 32
CSWTCH.6:
	.word	gpio_ext_pc0
	.word	gpio_ext_pc1
	.word	gpio_ext_pc3
	.word	gpio_ext_pb2
	.word	gpio_ext_pb3
	.word	gpio_ext_pa4
	.word	gpio_ext_pa6
	.word	gpio_ext_pa7
