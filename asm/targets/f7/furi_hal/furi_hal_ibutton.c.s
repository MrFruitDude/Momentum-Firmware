@ Main firmware build of targets/f7/furi_hal/furi_hal_ibutton.c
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
	.file	"furi_hal_ibutton.c"
	.text
	.section	.text.furi_hal_ibutton_emulate_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_ibutton_emulate_isr, %function
furi_hal_ibutton_emulate_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
	ldr	r2, [r3, #16]
	lsls	r2, r2, #31
	bpl	.L1
	mvn	r2, #1
	str	r2, [r3, #16]
	ldr	r3, .L3+4
	ldr	r3, [r3]
	ldrd	r2, r0, [r3, #4]
	bx	r2	@ indirect register sibling call
.L1:
	bx	lr
.L4:
	.align	2
.L3:
	.word	1073818624
	.word	furi_hal_ibutton
	.size	furi_hal_ibutton_emulate_isr, .-furi_hal_ibutton_emulate_isr
	.section	.rodata.furi_hal_ibutton_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalIbutton\000"
	.section	.text.furi_hal_ibutton_init,"ax",%progbits
	.align	1
	.global	furi_hal_ibutton_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_ibutton_init, %function
furi_hal_ibutton_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #12
	bl	malloc
	ldr	r3, .L6
	ldr	r2, .L6+4
	str	r0, [r3]
	movs	r3, #0
	strb	r3, [r0]
	pop	{r3, lr}
	ldr	r1, .L6+8
	movs	r0, #4
	b	furi_log_print_format
.L7:
	.align	2
.L6:
	.word	furi_hal_ibutton
	.word	.LC0
	.word	.LC1
	.size	furi_hal_ibutton_init, .-furi_hal_ibutton_init
	.section	.text.furi_hal_ibutton_emulate_start,"ax",%progbits
	.align	1
	.global	furi_hal_ibutton_emulate_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_ibutton_emulate_start, %function
furi_hal_ibutton_emulate_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, .L12
	ldr	r3, [r3]
	mov	r5, r0
	cbnz	r3, .L9
.L11:
	mov	ip, #2
	.syntax unified
	sukima73:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldrb	r4, [r3]	@ zero_extendqisi2
	cmp	r4, #0
	bne	.L11
	movs	r0, #1
	strd	r1, r2, [r3, #4]
	strb	r0, [r3]
	movs	r0, #36
	bl	furi_hal_bus_enable
	mov	r2, r4
	ldr	r1, .L12+4
	movs	r0, #2
	bl	furi_hal_interrupt_set_isr
	ldr	r3, .L12+8
	str	r4, [r3, #40]
	ldr	r2, [r3]
	bic	r2, r2, #112
	str	r2, [r3]
	str	r5, [r3, #44]
	ldr	r2, [r3]
	bic	r2, r2, #128
	str	r2, [r3]
	str	r4, [r3, #48]
	ldr	r2, [r3]
	bic	r2, r2, #768
	str	r2, [r3]
	ldr	r2, [r3, #8]
	bic	r2, r2, #81920
	bic	r2, r2, #7
	str	r2, [r3, #8]
	ldr	r2, [r3, #20]
	orr	r2, r2, #1
	str	r2, [r3, #20]
	ldr	r2, [r3, #12]
	orr	r2, r2, #1
	str	r2, [r3, #12]
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
	pop	{r3, r4, r5, pc}
.L13:
	.align	2
.L12:
	.word	furi_hal_ibutton
	.word	furi_hal_ibutton_emulate_isr
	.word	1073818624
	.size	furi_hal_ibutton_emulate_start, .-furi_hal_ibutton_emulate_start
	.section	.text.furi_hal_ibutton_emulate_set_next,"ax",%progbits
	.align	1
	.global	furi_hal_ibutton_emulate_set_next
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_ibutton_emulate_set_next, %function
furi_hal_ibutton_emulate_set_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L15
	str	r0, [r3, #44]
	bx	lr
.L16:
	.align	2
.L15:
	.word	1073818624
	.size	furi_hal_ibutton_emulate_set_next, .-furi_hal_ibutton_emulate_set_next
	.section	.text.furi_hal_ibutton_emulate_stop,"ax",%progbits
	.align	1
	.global	furi_hal_ibutton_emulate_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_ibutton_emulate_stop, %function
furi_hal_ibutton_emulate_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L20
	ldr	r3, [r5]
	cbnz	r3, .L18
	mov	ip, #2
	.syntax unified
	sukima157:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L17
	ldr	r2, .L20+4
	movs	r4, #0
	strb	r4, [r3]
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	movs	r0, #36
	bl	furi_hal_bus_disable
	mov	r2, r4
	mov	r1, r4
	movs	r0, #2
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r5]
	strd	r4, r4, [r3, #4]
.L17:
	pop	{r3, r4, r5, pc}
.L21:
	.align	2
.L20:
	.word	furi_hal_ibutton
	.word	1073818624
	.size	furi_hal_ibutton_emulate_stop, .-furi_hal_ibutton_emulate_stop
	.section	.text.furi_hal_ibutton_pin_configure,"ax",%progbits
	.align	1
	.global	furi_hal_ibutton_pin_configure
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_ibutton_pin_configure, %function
furi_hal_ibutton_pin_configure:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #2
	b	furi_hal_gpio_init
.L24:
	.align	2
.L23:
	.word	gpio_ibutton
	.size	furi_hal_ibutton_pin_configure, .-furi_hal_ibutton_pin_configure
	.section	.text.furi_hal_ibutton_pin_reset,"ax",%progbits
	.align	1
	.global	furi_hal_ibutton_pin_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_ibutton_pin_reset, %function
furi_hal_ibutton_pin_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L26
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	b	furi_hal_gpio_init
.L27:
	.align	2
.L26:
	.word	gpio_ibutton
	.size	furi_hal_ibutton_pin_reset, .-furi_hal_ibutton_pin_reset
	.section	.text.furi_hal_ibutton_pin_write,"ax",%progbits
	.align	1
	.global	furi_hal_ibutton_pin_write
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_ibutton_pin_write, %function
furi_hal_ibutton_pin_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L32
	ldrh	r3, [r2, #4]
	ldr	r2, [r2]
	cbz	r0, .L29
.L31:
	str	r3, [r2, #24]
	bx	lr
.L29:
	lsls	r3, r3, #16
	b	.L31
.L33:
	.align	2
.L32:
	.word	gpio_ibutton
	.size	furi_hal_ibutton_pin_write, .-furi_hal_ibutton_pin_write
	.global	furi_hal_ibutton
	.section	.bss.furi_hal_ibutton,"aw",%nobits
	.align	2
	.type	furi_hal_ibutton, %object
	.size	furi_hal_ibutton, 4
furi_hal_ibutton:
	.space	4
@ The same code is also used as:
	.global	furi_hal_rfid_set_read_period
	.thumb_set	furi_hal_rfid_set_read_period, furi_hal_ibutton_emulate_set_next
