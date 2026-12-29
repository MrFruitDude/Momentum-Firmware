@ Main firmware build of targets/f7/furi_hal/furi_hal_nfc_event.c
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
	.file	"furi_hal_nfc_event.c"
	.text
	.section	.text.furi_hal_nfc_event_init,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_event_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_event_init, %function
furi_hal_nfc_event_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #8
	bl	malloc
	ldr	r3, .L2
	str	r0, [r3]
	pop	{r3, pc}
.L3:
	.align	2
.L2:
	.word	furi_hal_nfc_event
	.size	furi_hal_nfc_event_init, .-furi_hal_nfc_event_init
	.section	.text.furi_hal_nfc_event_start,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_event_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_event_start, %function
furi_hal_nfc_event_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L6
	push	{r4, lr}
	ldr	r4, [r3]
	cbnz	r4, .L5
	mov	ip, #2
	.syntax unified
	sukima32:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	bl	furi_thread_get_current_id
	str	r0, [r4]
	movs	r0, #31
	bl	furi_thread_flags_clear
	movs	r0, #0
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	furi_hal_nfc_event
	.size	furi_hal_nfc_event_start, .-furi_hal_nfc_event_start
	.section	.text.furi_hal_nfc_event_stop,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_event_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_event_stop, %function
furi_hal_nfc_event_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L10
	ldr	r3, [r3]
	cbnz	r3, .L9
	mov	ip, #2
	.syntax unified
	sukima65:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	movs	r0, #0
	str	r0, [r3]
	pop	{r3, pc}
.L11:
	.align	2
.L10:
	.word	furi_hal_nfc_event
	.size	furi_hal_nfc_event_stop, .-furi_hal_nfc_event_stop
	.section	.text.furi_hal_nfc_event_set,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_event_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_event_set, %function
furi_hal_nfc_event_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L15
	ldr	r3, [r3]
	mov	r1, r0
	cbnz	r3, .L13
	mov	ip, #2
	.syntax unified
	sukima95:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	ldr	r0, [r3]
	cbz	r0, .L12
	pop	{r3, lr}
	b	furi_thread_flags_set
.L12:
	pop	{r3, pc}
.L16:
	.align	2
.L15:
	.word	furi_hal_nfc_event
	.size	furi_hal_nfc_event_set, .-furi_hal_nfc_event_set
	.section	.text.furi_hal_nfc_abort,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_abort
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_abort, %function
furi_hal_nfc_abort:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #1
	bl	furi_hal_nfc_event_set
	movs	r0, #0
	pop	{r3, pc}
	.size	furi_hal_nfc_abort, .-furi_hal_nfc_abort
	.section	.text.furi_hal_nfc_wait_event_common,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_wait_event_common
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_wait_event_common, %function
furi_hal_nfc_wait_event_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, .L72
	ldr	r3, [r3]
	mov	r2, r0
	cbnz	r3, .L19
.L71:
	mov	ip, #2
	.syntax unified
	sukima147:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L71
	movs	r1, #0
	movs	r0, #31
	bl	furi_thread_flags_wait
	adds	r1, r0, #2
	mov	r5, r0
	beq	.L33
	ands	r4, r0, #2
	beq	.L22
	movs	r0, #2
	bl	furi_thread_flags_clear
	ldr	r0, .L72+4
	bl	furi_hal_nfc_get_irq
	ubfx	r4, r0, #7, #1
	lsls	r2, r0, #28
	it	mi
	orrmi	r4, r4, #32
	lsls	r3, r0, #26
	it	mi
	orrmi	r4, r4, #64
	lsls	r1, r0, #27
	it	mi
	orrmi	r4, r4, #128
	lsls	r2, r0, #29
	it	mi
	orrmi	r4, r4, #256
	lsls	r3, r0, #19
	it	mi
	orrmi	r4, r4, #2
	lsls	r1, r0, #20
	it	mi
	orrmi	r4, r4, #4
	lsls	r2, r0, #7
	it	mi
	orrmi	r4, r4, #8
	lsls	r3, r0, #6
	it	mi
	orrmi	r4, r4, #8
	lsls	r0, r0, #4
	it	mi
	orrmi	r4, r4, #8
.L22:
	lsls	r1, r5, #29
	bpl	.L31
	movs	r0, #4
	orr	r4, r4, #512
	bl	furi_thread_flags_clear
.L31:
	lsls	r2, r5, #28
	bpl	.L32
	movs	r0, #8
	orr	r4, r4, #1024
	bl	furi_thread_flags_clear
.L32:
	lsls	r3, r5, #31
	bpl	.L21
	movs	r0, #1
	orr	r4, r4, #4096
	bl	furi_thread_flags_clear
.L21:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L33:
	mov	r4, #2048
	b	.L21
.L73:
	.align	2
.L72:
	.word	furi_hal_nfc_event
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_wait_event_common, .-furi_hal_nfc_wait_event_common
	.section	.text.furi_hal_nfc_event_wait_for_specific_irq,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_event_wait_for_specific_irq
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_event_wait_for_specific_irq, %function
furi_hal_nfc_event_wait_for_specific_irq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L80
	ldr	r3, [r3]
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r1
	cbnz	r3, .L75
.L79:
	mov	ip, #2
	.syntax unified
	sukima274:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L79
	movs	r1, #0
	movs	r0, #2
	bl	furi_thread_flags_wait
	cmp	r0, #2
	mov	r4, r0
	bne	.L78
	mov	r0, r6
	bl	furi_hal_nfc_get_irq
	bics	r5, r5, r0
	mov	r0, r4
	ite	eq
	moveq	r5, #1
	movne	r5, #0
	bl	furi_thread_flags_clear
.L77:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L78:
	movs	r5, #0
	b	.L77
.L81:
	.align	2
.L80:
	.word	furi_hal_nfc_event
	.size	furi_hal_nfc_event_wait_for_specific_irq, .-furi_hal_nfc_event_wait_for_specific_irq
	.global	furi_hal_nfc_event
	.section	.bss.furi_hal_nfc_event,"aw",%nobits
	.align	2
	.type	furi_hal_nfc_event, %object
	.size	furi_hal_nfc_event, 4
furi_hal_nfc_event:
	.space	4
