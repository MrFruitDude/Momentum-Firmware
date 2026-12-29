@ Main firmware build of targets/f7/furi_hal/furi_hal_nfc_irq.c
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
	.file	"furi_hal_nfc_irq.c"
	.text
	.section	.text.furi_hal_nfc_int_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_int_callback, %function
furi_hal_nfc_int_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #2
	b	furi_hal_nfc_event_set
	.size	furi_hal_nfc_int_callback, .-furi_hal_nfc_int_callback
	.section	.text.furi_hal_nfc_get_irq,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_get_irq
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_get_irq, %function
furi_hal_nfc_get_irq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, .L5
	ldr	r6, [r3]
	ldrh	r7, [r3, #4]
	mov	r5, r0
	movs	r4, #0
.L4:
	ldr	r3, [r6, #16]
	tst	r7, r3
	beq	.L2
	mov	r0, r5
	bl	st25r3916_get_irq
	orrs	r4, r4, r0
	b	.L4
.L2:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L6:
	.align	2
.L5:
	.word	gpio_nfc_irq_rfid_pull
	.size	furi_hal_nfc_get_irq, .-furi_hal_nfc_get_irq
	.section	.text.furi_hal_nfc_init_gpio_isr,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_init_gpio_isr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_init_gpio_isr, %function
furi_hal_nfc_init_gpio_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L8
	movs	r3, #3
	mov	r0, r4
	movs	r2, #2
	movs	r1, #6
	bl	furi_hal_gpio_init
	mov	r0, r4
	ldr	r1, .L8+4
	movs	r2, #0
	bl	furi_hal_gpio_add_int_callback
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_gpio_enable_int_callback
.L9:
	.align	2
.L8:
	.word	gpio_nfc_irq_rfid_pull
	.word	furi_hal_nfc_int_callback
	.size	furi_hal_nfc_init_gpio_isr, .-furi_hal_nfc_init_gpio_isr
	.section	.text.furi_hal_nfc_deinit_gpio_isr,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_deinit_gpio_isr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_deinit_gpio_isr, %function
furi_hal_nfc_deinit_gpio_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L11
	mov	r0, r4
	bl	furi_hal_gpio_remove_int_callback
	movs	r3, #0
	mov	r0, r4
	mov	r2, r3
	pop	{r4, lr}
	movs	r1, #5
	b	furi_hal_gpio_init
.L12:
	.align	2
.L11:
	.word	gpio_nfc_irq_rfid_pull
	.size	furi_hal_nfc_deinit_gpio_isr, .-furi_hal_nfc_deinit_gpio_isr
