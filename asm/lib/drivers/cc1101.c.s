@ Main firmware build of lib/drivers/cc1101.c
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
	.file	"cc1101.c"
	.text
	.section	.text.cc1101_spi_trx.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_spi_trx.isra.0, %function
cc1101_spi_trx.isra.0:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r8, sp, #8
	mov	r4, r0
	mov	r5, r1
	mov	r0, r8
	ldr	r1, .L5
	mov	r6, r2
	mov	r7, r3
	bl	furi_hal_cortex_timer_get
.L4:
	ldr	r3, [r4, #8]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	beq	.L2
	ldm	r8, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L4
.L1:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L2:
	movs	r3, #250
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r7
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_spi_bus_trx
	b	.L1
.L6:
	.align	2
.L5:
	.word	250000
	.size	cc1101_spi_trx.isra.0, .-cc1101_spi_trx.isra.0
	.section	.text.cc1101_strobe,"ax",%progbits
	.align	1
	.global	cc1101_strobe
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_strobe, %function
cc1101_strobe:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #128
	strb	r1, [sp]
	strb	r3, [sp, #4]
	add	r2, sp, #4
	movs	r3, #1
	mov	r1, sp
	bl	cc1101_spi_trx.isra.0
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	cc1101_strobe, .-cc1101_strobe
	.section	.text.cc1101_write_reg,"ax",%progbits
	.align	1
	.global	cc1101_write_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_write_reg, %function
cc1101_write_reg:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movw	r3, #32896
	strb	r1, [sp]
	strb	r2, [sp, #1]
	strh	r3, [sp, #4]	@ movhi
	add	r2, sp, #4
	movs	r3, #2
	mov	r1, sp
	bl	cc1101_spi_trx.isra.0
	ldrb	r0, [sp, #5]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	cc1101_write_reg, .-cc1101_write_reg
	.section	.text.cc1101_read_reg,"ax",%progbits
	.align	1
	.global	cc1101_read_reg
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_read_reg, %function
cc1101_read_reg:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r3, #0
	strb	r3, [sp, #1]
	orn	r1, r1, #127
	movs	r3, #128
	mov	r4, r2
	strb	r1, [sp]
	strh	r3, [sp, #4]	@ movhi
	add	r2, sp, #4
	movs	r3, #2
	mov	r1, sp
	bl	cc1101_spi_trx.isra.0
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	strb	r3, [r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	cc1101_read_reg, .-cc1101_read_reg
	.section	.text.cc1101_get_partnumber,"ax",%progbits
	.align	1
	.global	cc1101_get_partnumber
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_get_partnumber, %function
cc1101_get_partnumber:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #112
	add	r2, sp, #7
	bl	cc1101_read_reg
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	cc1101_get_partnumber, .-cc1101_get_partnumber
	.section	.text.cc1101_get_version,"ax",%progbits
	.align	1
	.global	cc1101_get_version
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_get_version, %function
cc1101_get_version:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #113
	add	r2, sp, #7
	bl	cc1101_read_reg
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	cc1101_get_version, .-cc1101_get_version
	.section	.text.cc1101_get_rssi,"ax",%progbits
	.align	1
	.global	cc1101_get_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_get_rssi, %function
cc1101_get_rssi:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #116
	add	r2, sp, #7
	bl	cc1101_read_reg
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	cc1101_get_rssi, .-cc1101_get_rssi
	.section	.text.cc1101_reset,"ax",%progbits
	.align	1
	.global	cc1101_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_reset, %function
cc1101_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #48
	b	cc1101_strobe
	.size	cc1101_reset, .-cc1101_reset
	.section	.text.cc1101_get_status,"ax",%progbits
	.align	1
	.global	cc1101_get_status
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_get_status, %function
cc1101_get_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #61
	b	cc1101_strobe
	.size	cc1101_get_status, .-cc1101_get_status
	.section	.text.cc1101_wait_status_state,"ax",%progbits
	.align	1
	.global	cc1101_wait_status_state
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_wait_status_state, %function
cc1101_wait_status_state:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, sp
	mov	r5, r0
	mov	r6, r1
	mov	r0, r4
	mov	r1, r2
	bl	furi_hal_cortex_timer_get
.L16:
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cbz	r0, .L18
	movs	r0, #0
.L17:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L18:
	movs	r1, #61
	mov	r0, r5
	bl	cc1101_strobe
	ubfx	r0, r0, #4, #3
	cmp	r0, r6
	bne	.L16
	movs	r0, #1
	b	.L17
	.size	cc1101_wait_status_state, .-cc1101_wait_status_state
	.section	.text.cc1101_shutdown,"ax",%progbits
	.align	1
	.global	cc1101_shutdown
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_shutdown, %function
cc1101_shutdown:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #57
	b	cc1101_strobe
	.size	cc1101_shutdown, .-cc1101_shutdown
	.section	.text.cc1101_calibrate,"ax",%progbits
	.align	1
	.global	cc1101_calibrate
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_calibrate, %function
cc1101_calibrate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #51
	b	cc1101_strobe
	.size	cc1101_calibrate, .-cc1101_calibrate
	.section	.text.cc1101_switch_to_idle,"ax",%progbits
	.align	1
	.global	cc1101_switch_to_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_switch_to_idle, %function
cc1101_switch_to_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #54
	b	cc1101_strobe
	.size	cc1101_switch_to_idle, .-cc1101_switch_to_idle
	.section	.text.cc1101_switch_to_rx,"ax",%progbits
	.align	1
	.global	cc1101_switch_to_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_switch_to_rx, %function
cc1101_switch_to_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #52
	b	cc1101_strobe
	.size	cc1101_switch_to_rx, .-cc1101_switch_to_rx
	.section	.text.cc1101_switch_to_tx,"ax",%progbits
	.align	1
	.global	cc1101_switch_to_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_switch_to_tx, %function
cc1101_switch_to_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #53
	b	cc1101_strobe
	.size	cc1101_switch_to_tx, .-cc1101_switch_to_tx
	.section	.text.cc1101_flush_rx,"ax",%progbits
	.align	1
	.global	cc1101_flush_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_flush_rx, %function
cc1101_flush_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #58
	b	cc1101_strobe
	.size	cc1101_flush_rx, .-cc1101_flush_rx
	.section	.text.cc1101_flush_tx,"ax",%progbits
	.align	1
	.global	cc1101_flush_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_flush_tx, %function
cc1101_flush_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #59
	b	cc1101_strobe
	.size	cc1101_flush_tx, .-cc1101_flush_tx
	.global	__aeabi_uldivmod
	.global	__aeabi_ldivmod
	.section	.text.cc1101_set_frequency,"ax",%progbits
	.align	1
	.global	cc1101_set_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_set_frequency, %function
cc1101_set_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	adr	r3, .L28+4
	ldrd	r2, [r3]
	mov	r6, r0
	lsls	r0, r1, #16
	lsrs	r1, r1, #16
	bl	__aeabi_uldivmod
	mov	r5, r0
	mov	r7, r1
	ubfx	r2, r0, #16, #8
	movs	r1, #13
	mov	r0, r6
	bl	cc1101_write_reg
	ubfx	r2, r5, #8, #8
	movs	r1, #14
	mov	r0, r6
	bl	cc1101_write_reg
	uxtb	r2, r5
	movs	r1, #15
	mov	r0, r6
	bl	cc1101_write_reg
	ldr	r3, .L28
	umull	r4, r0, r5, r3
	mla	r0, r3, r7, r0
	lsrs	r4, r4, #16
	orr	r0, r4, r0, lsl #16
	pop	{r3, r4, r5, r6, r7, pc}
.L29:
	.align	3
.L28:
	.word	26000000
	.word	26000000
	.word	0
	.size	cc1101_set_frequency, .-cc1101_set_frequency
	.section	.text.cc1101_set_intermediate_frequency,"ax",%progbits
	.align	1
	.global	cc1101_set_intermediate_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_set_intermediate_frequency, %function
cc1101_set_intermediate_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L31
	lsls	r4, r1, #10
	movs	r1, #12
	udiv	r4, r4, r5
	uxtb	r2, r4
	bl	cc1101_write_reg
	umull	r4, r0, r4, r5
	lsrs	r4, r4, #10
	orr	r0, r4, r0, lsl #22
	pop	{r3, r4, r5, pc}
.L32:
	.align	2
.L31:
	.word	26000000
	.size	cc1101_set_intermediate_frequency, .-cc1101_set_intermediate_frequency
	.section	.text.cc1101_set_pa_table,"ax",%progbits
	.align	1
	.global	cc1101_set_pa_table
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_set_pa_table, %function
cc1101_set_pa_table:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r3, #126
	str	r3, [sp]
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	movs	r3, #128
	strb	r3, [sp, #20]
	strb	r3, [sp, #12]
	ldr	r3, [r1]	@ unaligned
	str	r3, [sp, #1]	@ unaligned
	ldr	r3, [r1, #4]	@ unaligned
	str	r3, [sp, #5]	@ unaligned
	add	r2, sp, #12
	movs	r3, #9
	mov	r1, sp
	bl	cc1101_spi_trx.isra.0
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	cc1101_set_pa_table, .-cc1101_set_pa_table
	.section	.text.cc1101_write_fifo,"ax",%progbits
	.align	1
	.global	cc1101_write_fifo
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_write_fifo, %function
cc1101_write_fifo:
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #132
	mov	r4, r2
	mov	r5, r0
	movs	r3, #127
	add	r0, sp, #1
	strb	r3, [sp]
	bl	memcpy
	adds	r3, r4, #1
	mov	r0, r5
	uxtb	r3, r3
	add	r2, sp, #64
	mov	r1, sp
	bl	cc1101_spi_trx.isra.0
	mov	r0, r4
	add	sp, sp, #132
	@ sp needed
	pop	{r4, r5, pc}
	.size	cc1101_write_fifo, .-cc1101_write_fifo
	.section	.text.cc1101_read_fifo,"ax",%progbits
	.align	1
	.global	cc1101_read_fifo
	.syntax unified
	.thumb
	.thumb_func
	.type	cc1101_read_fifo, %function
cc1101_read_fifo:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r2
	movs	r3, #255
	add	r2, sp, #12
	mov	r6, r1
	strb	r3, [sp, #12]
	mov	r1, r2
	movs	r3, #2
	mov	r5, r0
	bl	cc1101_spi_trx.isra.0
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	cmp	r3, #64
	it	cs
	movcs	r3, #64
	movs	r2, #250
	strb	r3, [r4]
	movs	r1, #0
	str	r2, [sp]
	mov	r0, r5
	mov	r2, r6
	bl	furi_hal_spi_bus_trx
	ldrb	r0, [r4]	@ zero_extendqisi2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	cc1101_read_fifo, .-cc1101_read_fifo
