@ Main firmware build of lib/drivers/SK6805.c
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
	.file	"SK6805.c"
	.text
	.section	.text.SK6805_init,"ax",%progbits
	.align	1
	.global	SK6805_init
	.syntax unified
	.thumb
	.thumb_func
	.type	SK6805_init, %function
SK6805_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1207959552
	mov	r2, #16777216
	str	r2, [r3, #24]
	ldr	r0, .L2
	movs	r3, #3
	movs	r2, #0
	movs	r1, #1
	b	furi_hal_gpio_init
.L3:
	.align	2
.L2:
	.word	led_pin
	.size	SK6805_init, .-SK6805_init
	.section	.text.SK6805_get_led_count,"ax",%progbits
	.align	1
	.global	SK6805_get_led_count
	.syntax unified
	.thumb
	.thumb_func
	.type	SK6805_get_led_count, %function
SK6805_get_led_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #3
	bx	lr
	.size	SK6805_get_led_count, .-SK6805_get_led_count
	.section	.rodata.SK6805_set_led_color.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"led: %d, r: %d, g: %d, b: %d\000"
.LC1:
	.ascii	"SK6805\000"
	.section	.text.SK6805_set_led_color,"ax",%progbits
	.align	1
	.global	SK6805_set_led_color
	.syntax unified
	.thumb
	.thumb_func
	.type	SK6805_set_led_color, %function
SK6805_set_led_color:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	strd	r2, r3, [sp, #4]
	mov	r4, r0
	str	r1, [sp]
	mov	r6, r1
	mov	r7, r2
	ldr	r1, .L7
	ldr	r2, .L7+4
	mov	r5, r3
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	cmp	r4, #2
	bls	.L6
	mov	ip, #2
	.syntax unified
	sukima54:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldr	r2, .L7+8
	add	r4, r4, r4, lsl #1
	adds	r3, r2, r4
	strb	r7, [r2, r4]
	strb	r6, [r3, #1]
	strb	r5, [r3, #2]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L8:
	.align	2
.L7:
	.word	.LC1
	.word	.LC0
	.word	led_buffer
	.size	SK6805_set_led_color, .-SK6805_set_led_color
	.section	.rodata.SK6805_update.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"update\000"
	.section	.text.SK6805_update,"ax",%progbits
	.align	1
	.global	SK6805_update
	.syntax unified
	.thumb
	.thumb_func
	.type	SK6805_update, %function
SK6805_update:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r1, .L26
	ldr	r2, .L26+4
	movs	r0, #6
	mov	r5, sp
	bl	furi_log_print_format
	bl	SK6805_init
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r0, .L26+8
	ldr	r3, .L26+12
	movs	r1, #3
	mov	r4, #1207959552
	mov	r9, #16777216
.L10:
	mov	r8, r0
	movs	r2, #0
	mov	lr, #256
	b	.L20
.L17:
	str	lr, [r4, #24]
	tst	r10, r6
	ldr	ip, [r3, #4]
	beq	.L11
	add	ip, ip, #30
.L12:
	ldr	fp, [r3, #4]
	cmp	fp, ip
	bcc	.L12
	str	r9, [r4, #24]
	ldr	ip, [r3, #4]
	add	ip, ip, #26
.L13:
	ldr	fp, [r3, #4]
	cmp	fp, ip
	bcc	.L13
.L14:
	subs	r7, r7, #1
	lsr	r6, r6, #1
	bne	.L17
	adds	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #3
	beq	.L18
.L20:
	ldrb	r10, [r8], #1	@ zero_extendqisi2
	movs	r7, #8
	movs	r6, #128
	b	.L17
.L11:
	add	ip, ip, #11
.L15:
	ldr	fp, [r3, #4]
	cmp	fp, ip
	bcc	.L15
	str	r9, [r4, #24]
	ldr	ip, [r3, #4]
	add	ip, ip, #43
.L16:
	ldr	fp, [r3, #4]
	cmp	fp, ip
	bcc	.L16
	b	.L14
.L18:
	subs	r1, r1, #1
	ands	r1, r1, #255
	add	r0, r0, #3
	bne	.L10
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	__furi_critical_exit
.L27:
	.align	2
.L26:
	.word	.LC1
	.word	.LC2
	.word	led_buffer
	.word	-536866816
	.size	SK6805_update, .-SK6805_update
	.section	.bss.led_buffer,"aw",%nobits
	.type	led_buffer, %object
	.size	led_buffer, 9
led_buffer:
	.space	9
	.section	.rodata.led_pin,"a"
	.align	2
	.type	led_pin, %object
	.size	led_pin, 8
led_pin:
	.word	1207959552
	.short	256
	.space	2
