@ Main firmware build of targets/f7/furi_hal/furi_hal_dma.c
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
	.file	"furi_hal_dma.c"
	.text
	.section	.text.furi_hal_dma_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_dma_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_dma_init_early, %function
furi_hal_dma_init_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #1
	bl	furi_hal_bus_enable
	movs	r0, #2
	bl	furi_hal_bus_enable
	pop	{r3, lr}
	movs	r0, #3
	b	furi_hal_bus_enable
	.size	furi_hal_dma_init_early, .-furi_hal_dma_init_early
	.section	.text.furi_hal_dma_deinit_early,"ax",%progbits
	.align	1
	.global	furi_hal_dma_deinit_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_dma_deinit_early, %function
furi_hal_dma_deinit_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #1
	bl	furi_hal_bus_disable
	movs	r0, #2
	bl	furi_hal_bus_disable
	pop	{r3, lr}
	movs	r0, #3
	b	furi_hal_bus_disable
	.size	furi_hal_dma_deinit_early, .-furi_hal_dma_deinit_early
