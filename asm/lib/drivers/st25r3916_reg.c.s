@ Main firmware build of lib/drivers/st25r3916_reg.c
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
	.file	"st25r3916_reg.c"
	.text
	.section	.text.st25r3916_reg_tx_byte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_reg_tx_byte, %function
st25r3916_reg_tx_byte:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #5
	strb	r1, [sp, #7]
	movs	r2, #1
	add	r1, sp, #7
	bl	furi_hal_spi_bus_tx
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	st25r3916_reg_tx_byte, .-st25r3916_reg_tx_byte
	.section	.text.furi_hal_gpio_write.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_write.part.0, %function
furi_hal_gpio_write.part.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r3, [r0, #4]
	ldr	r2, [r0]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	bx	lr
	.size	furi_hal_gpio_write.part.0, .-furi_hal_gpio_write.part.0
	.section	.text.st25r3916_read_reg.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_read_reg.part.0, %function
st25r3916_read_reg.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima38:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	st25r3916_read_reg.part.0, .-st25r3916_read_reg.part.0
	.thumb_set st25r3916_modify_reg.part.0,st25r3916_read_reg.part.0
	.thumb_set st25r3916_write_test_reg.part.0,st25r3916_read_reg.part.0
	.thumb_set st25r3916_read_test_reg.part.0,st25r3916_read_reg.part.0
	.thumb_set st25r3916_write_reg.part.0,st25r3916_read_reg.part.0
	.section	.text.st25r3916_read_burst_regs,"ax",%progbits
	.align	1
	.global	st25r3916_read_burst_regs
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_read_burst_regs, %function
st25r3916_read_burst_regs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L5
.L13:
	mov	ip, #2
	.syntax unified
	sukima56:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	cmp	r2, #0
	beq	.L13
	cmp	r3, #0
	beq	.L13
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	lsls	r3, r1, #25
	bpl	.L8
	movs	r1, #251
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
.L8:
	orr	r1, r7, #64
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #5
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_spi_bus_rx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	st25r3916_read_burst_regs, .-st25r3916_read_burst_regs
	.section	.text.st25r3916_read_reg,"ax",%progbits
	.align	1
	.global	st25r3916_read_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_read_reg, %function
st25r3916_read_reg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L15
	bl	st25r3916_read_reg.part.0
.L15:
	pop	{r4, lr}
	movs	r3, #1
	b	st25r3916_read_burst_regs
	.size	st25r3916_read_reg, .-st25r3916_read_reg
	.section	.text.st25r3916_write_burst_regs,"ax",%progbits
	.align	1
	.global	st25r3916_write_burst_regs
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_write_burst_regs, %function
st25r3916_write_burst_regs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L17
.L25:
	mov	ip, #2
	.syntax unified
	sukima130:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	cmp	r2, #0
	beq	.L25
	cmp	r3, #0
	beq	.L25
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	lsls	r3, r1, #25
	bpl	.L20
	movs	r1, #251
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
.L20:
	and	r1, r7, #191
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #5
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_spi_bus_tx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	st25r3916_write_burst_regs, .-st25r3916_write_burst_regs
	.section	.text.st25r3916_write_reg,"ax",%progbits
	.align	1
	.global	st25r3916_write_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_write_reg, %function
st25r3916_write_reg:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L27
	bl	st25r3916_write_reg.part.0
.L27:
	strb	r2, [sp, #7]
	movs	r3, #1
	add	r2, sp, #7
	bl	st25r3916_write_burst_regs
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	st25r3916_write_reg, .-st25r3916_write_reg
	.section	.text.st25r3916_reg_write_fifo,"ax",%progbits
	.align	1
	.global	st25r3916_reg_write_fifo
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_reg_write_fifo, %function
st25r3916_reg_write_fifo:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L29
.L34:
	mov	ip, #2
	.syntax unified
	sukima209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	cmp	r1, #0
	beq	.L34
	cmp	r2, #0
	beq	.L34
	cmp	r2, #512
	bhi	.L34
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	movs	r1, #128
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #200
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	furi_hal_spi_bus_tx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r4, r5, r6, pc}
	.size	st25r3916_reg_write_fifo, .-st25r3916_reg_write_fifo
	.section	.text.st25r3916_reg_read_fifo,"ax",%progbits
	.align	1
	.global	st25r3916_reg_read_fifo
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_reg_read_fifo, %function
st25r3916_reg_read_fifo:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L36
.L41:
	mov	ip, #2
	.syntax unified
	sukima254:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	cmp	r1, #0
	beq	.L41
	cmp	r2, #0
	beq	.L41
	cmp	r2, #512
	bhi	.L41
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	movs	r1, #159
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #200
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	furi_hal_spi_bus_rx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r4, r5, r6, pc}
	.size	st25r3916_reg_read_fifo, .-st25r3916_reg_read_fifo
	.section	.text.st25r3916_write_pta_mem,"ax",%progbits
	.align	1
	.global	st25r3916_write_pta_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_write_pta_mem, %function
st25r3916_write_pta_mem:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L43
.L48:
	mov	ip, #2
	.syntax unified
	sukima299:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	cmp	r1, #0
	beq	.L48
	cmp	r2, #0
	beq	.L48
	cmp	r2, #48
	bhi	.L48
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	movs	r1, #160
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #200
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	furi_hal_spi_bus_tx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r4, r5, r6, pc}
	.size	st25r3916_write_pta_mem, .-st25r3916_write_pta_mem
	.section	.text.st25r3916_read_pta_mem,"ax",%progbits
	.align	1
	.global	st25r3916_read_pta_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_read_pta_mem, %function
st25r3916_read_pta_mem:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #56
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L50
.L55:
	mov	ip, #2
	.syntax unified
	sukima345:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	cmp	r1, #0
	beq	.L55
	cmp	r2, #0
	beq	.L55
	cmp	r2, #48
	bhi	.L55
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	movs	r1, #191
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	adds	r2, r5, #1
	add	r1, sp, #4
	movs	r3, #200
	mov	r0, r4
	bl	furi_hal_spi_bus_rx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	add	r1, sp, #5
	mov	r2, r5
	mov	r0, r6
	bl	memcpy
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	st25r3916_read_pta_mem, .-st25r3916_read_pta_mem
	.section	.text.st25r3916_write_ptf_mem,"ax",%progbits
	.align	1
	.global	st25r3916_write_ptf_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_write_ptf_mem, %function
st25r3916_write_ptf_mem:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L57
.L59:
	mov	ip, #2
	.syntax unified
	sukima400:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	cmp	r1, #0
	beq	.L59
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	movs	r1, #168
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #200
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_spi_bus_tx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r4, r5, r6, pc}
	.size	st25r3916_write_ptf_mem, .-st25r3916_write_ptf_mem
	.section	.text.st25r3916_write_pttsn_mem,"ax",%progbits
	.align	1
	.global	st25r3916_write_pttsn_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_write_pttsn_mem, %function
st25r3916_write_pttsn_mem:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L61
.L63:
	mov	ip, #2
	.syntax unified
	sukima439:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	cmp	r1, #0
	beq	.L63
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	movs	r1, #172
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #200
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_spi_bus_tx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r4, r5, r6, pc}
	.size	st25r3916_write_pttsn_mem, .-st25r3916_write_pttsn_mem
	.section	.text.st25r3916_direct_cmd,"ax",%progbits
	.align	1
	.global	st25r3916_direct_cmd
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_direct_cmd, %function
st25r3916_direct_cmd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L65
	mov	ip, #2
	.syntax unified
	sukima475:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	orr	r1, r1, #192
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r4, pc}
	.size	st25r3916_direct_cmd, .-st25r3916_direct_cmd
	.section	.text.st25r3916_read_test_reg,"ax",%progbits
	.align	1
	.global	st25r3916_read_test_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_read_test_reg, %function
st25r3916_read_test_reg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L67
	bl	st25r3916_read_test_reg.part.0
.L67:
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	movs	r1, #252
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	orr	r1, r6, #64
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #5
	movs	r2, #1
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_spi_bus_rx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r4, r5, r6, pc}
	.size	st25r3916_read_test_reg, .-st25r3916_read_test_reg
	.section	.text.st25r3916_write_test_reg,"ax",%progbits
	.align	1
	.global	st25r3916_write_test_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_write_test_reg, %function
st25r3916_write_test_reg:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r1
	strb	r2, [sp, #7]
	mov	r4, r0
	cbnz	r0, .L69
	bl	st25r3916_write_test_reg.part.0
.L69:
	ldr	r0, [r0, #20]
	bl	furi_hal_gpio_write.part.0
	movs	r1, #252
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	mov	r1, r5
	mov	r0, r4
	bl	st25r3916_reg_tx_byte
	movs	r3, #5
	movs	r2, #1
	add	r1, sp, #7
	mov	r0, r4
	bl	furi_hal_spi_bus_tx
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	st25r3916_write_test_reg, .-st25r3916_write_test_reg
	.section	.text.st25r3916_clear_reg_bits,"ax",%progbits
	.align	1
	.global	st25r3916_clear_reg_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_clear_reg_bits, %function
st25r3916_clear_reg_bits:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L71
	mov	ip, #2
	.syntax unified
	sukima586:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	movs	r3, #0
	add	r2, sp, #7
	strb	r3, [sp, #7]
	bl	st25r3916_read_reg
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	tst	r3, r5
	beq	.L70
	bic	r2, r3, r5
	mov	r1, r6
	mov	r0, r4
	strb	r2, [sp, #7]
	bl	st25r3916_write_reg
.L70:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	st25r3916_clear_reg_bits, .-st25r3916_clear_reg_bits
	.section	.text.st25r3916_set_reg_bits,"ax",%progbits
	.align	1
	.global	st25r3916_set_reg_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_set_reg_bits, %function
st25r3916_set_reg_bits:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L77
	mov	ip, #2
	.syntax unified
	sukima630:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
	movs	r3, #0
	add	r2, sp, #7
	strb	r3, [sp, #7]
	bl	st25r3916_read_reg
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	orr	r2, r3, r4
	bics	r4, r4, r3
	beq	.L76
	mov	r1, r6
	mov	r0, r5
	strb	r2, [sp, #7]
	bl	st25r3916_write_reg
.L76:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	st25r3916_set_reg_bits, .-st25r3916_set_reg_bits
	.section	.text.st25r3916_modify_reg,"ax",%progbits
	.align	1
	.global	st25r3916_modify_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_modify_reg, %function
st25r3916_modify_reg:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r4, r3
	mov	r6, r0
	cbnz	r0, .L80
	bl	st25r3916_modify_reg.part.0
.L80:
	movs	r3, #0
	add	r2, sp, #7
	strb	r3, [sp, #7]
	bl	st25r3916_read_reg
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	bic	r5, r3, r5
	orr	r2, r4, r5
	cmp	r3, r2
	beq	.L79
	mov	r1, r7
	mov	r0, r6
	bl	st25r3916_write_reg
.L79:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	st25r3916_modify_reg, .-st25r3916_modify_reg
	.section	.text.st25r3916_change_reg_bits,"ax",%progbits
	.align	1
	.global	st25r3916_change_reg_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_change_reg_bits, %function
st25r3916_change_reg_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L83
	mov	ip, #2
	.syntax unified
	sukima710:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L83:
	pop	{r4, lr}
	ands	r3, r3, r2
	b	st25r3916_modify_reg
	.size	st25r3916_change_reg_bits, .-st25r3916_change_reg_bits
	.section	.text.st25r3916_change_test_reg_bits,"ax",%progbits
	.align	1
	.global	st25r3916_change_test_reg_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_change_test_reg_bits, %function
st25r3916_change_test_reg_bits:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r4, r2
	mov	r7, r3
	mov	r5, r0
	cbnz	r0, .L85
	mov	ip, #2
	.syntax unified
	sukima736:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L85:
	movs	r3, #0
	add	r2, sp, #7
	strb	r3, [sp, #7]
	bl	st25r3916_read_test_reg
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	bic	r2, r3, r4
	ands	r4, r4, r7
	orrs	r2, r2, r4
	cmp	r3, r2
	beq	.L84
	mov	r1, r6
	mov	r0, r5
	bl	st25r3916_write_test_reg
.L84:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	st25r3916_change_test_reg_bits, .-st25r3916_change_test_reg_bits
	.section	.text.st25r3916_check_reg,"ax",%progbits
	.align	1
	.global	st25r3916_check_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_check_reg, %function
st25r3916_check_reg:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r2
	mov	r5, r3
	cbnz	r0, .L88
	mov	ip, #2
	.syntax unified
	sukima779:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	movs	r3, #0
	add	r2, sp, #7
	strb	r3, [sp, #7]
	bl	st25r3916_read_reg
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	and	r0, r4, r3
	subs	r3, r0, r5
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	st25r3916_check_reg, .-st25r3916_check_reg
