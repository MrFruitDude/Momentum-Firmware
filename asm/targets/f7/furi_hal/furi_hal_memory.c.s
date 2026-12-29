@ Main firmware build of targets/f7/furi_hal/furi_hal_memory.c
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
	.file	"furi_hal_memory.c"
	.text
	.section	.rodata.furi_hal_memory_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"SNBRSA workaround\000"
.LC1:
	.ascii	"FuriHalMemory\000"
@ Furi log format
.LC2:
	.ascii	"SRAM2A: 0x%p, %lu\000"
@ Furi log format
.LC3:
	.ascii	"SRAM2B: 0x%p, %lu\000"
@ Furi log format
.LC4:
	.ascii	"SRAM2B clear\000"
@ Furi log format
.LC5:
	.ascii	"SRAM2A clear\000"
@ Furi log format
.LC6:
	.ascii	"Enabled\000"
@ Furi log format
.LC7:
	.ascii	"No SRAM2 available\000"
	.section	.text.furi_hal_memory_init,"ax",%progbits
	.align	1
	.global	furi_hal_memory_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_memory_init, %function
furi_hal_memory_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	bl	furi_hal_rtc_get_boot_mode
	cmp	r0, #0
	bne	.L1
	movs	r0, #16
	bl	malloc
	ldr	r3, .L11
	ldr	r6, [r3, #132]
	ldr	r5, [r3, #132]
	ubfx	r5, r5, #25, #5
	cmp	r5, #11
	mov	r4, r0
	ubfx	r6, r6, #18, #5
	bls	.L3
	ldr	r2, .L11+4
	ldr	r1, .L11+8
	movs	r0, #2
	bl	furi_log_print_format
	subs	r5, r5, #2
.L3:
	ldr	r3, .L11+12
	ldr	r2, .L11+16
	ldr	r0, .L11+20
	str	r0, [r4, #8]
	subs	r0, r2, r3
	cmp	r0, r6, lsl #10
	it	cc
	subcc	r3, r3, r2
	lsl	r1, r6, #10
	ite	cc
	addcc	r3, r3, r1
	movcs	r3, #0
	lsls	r5, r5, #10
	str	r2, [r4]
	str	r3, [r4, #4]
	ldr	r2, .L11+24
	ldr	r1, .L11+8
	str	r5, [r4, #12]
	movs	r0, #4
	str	r3, [sp]
	ldr	r3, .L11+16
	bl	furi_log_print_format
	ldr	r3, [r4, #12]
	str	r3, [sp]
	ldr	r3, [r4, #8]
	ldr	r2, .L11+28
	ldr	r1, .L11+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r4, #4]
	cbnz	r3, .L5
	ldr	r3, [r4, #12]
	cbz	r3, .L6
.L8:
	ldr	r2, .L11+32
	ldr	r1, .L11+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r2, [r4, #12]
	ldr	r0, [r4, #8]
	movs	r1, #0
	bl	memset
.L7:
	ldr	r3, .L11+36
	ldr	r2, .L11+40
	ldr	r1, .L11+8
	str	r4, [r3]
	movs	r0, #4
.L10:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_log_print_format
.L5:
	ldr	r2, .L11+44
	ldr	r1, .L11+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r2, [r4, #4]
	ldr	r0, [r4]
	movs	r1, #0
	bl	memset
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L7
	b	.L8
.L6:
	mov	r0, r4
	bl	free
	ldr	r2, .L11+48
	ldr	r1, .L11+8
	movs	r0, #2
	b	.L10
.L1:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L12:
	.align	2
.L11:
	.word	1476411392
	.word	.LC0
	.word	.LC1
	.word	__sram2a_start__
	.word	__sram2a_free__
	.word	__sram2b_start__
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	furi_hal_memory
	.word	.LC6
	.word	.LC5
	.word	.LC7
	.size	furi_hal_memory_init, .-furi_hal_memory_init
	.section	.rodata.furi_hal_memory_alloc.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"memmgt in ISR\000"
	.section	.text.furi_hal_memory_alloc,"ax",%progbits
	.align	1
	.global	furi_hal_memory_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_memory_alloc, %function
furi_hal_memory_alloc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	.syntax unified
	MRS r4, ipsr
	.thumb
	.syntax unified
	cbz	r4, .L14
	ldr	ip, .L23
	.syntax unified
	sukima158:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r8, .L23+4
	ldr	r6, [r8]
	cbz	r6, .L13
	mov	r7, sp
	mov	r0, r7
	bl	__furi_critical_enter
	ldr	r1, [r8]
	ldr	r2, [r1, #4]
	cmp	r5, r2
	bls	.L18
	ldr	r2, [r1, #12]
	cmp	r5, r2
	bhi	.L19
	movs	r3, #1
.L16:
	ldr	r6, [r1, r3, lsl #3]
	add	r0, r1, r3, lsl #3
	adds	r4, r6, r5
	subs	r2, r2, r5
	str	r4, [r1, r3, lsl #3]
	str	r2, [r0, #4]
.L17:
	ldm	r7, {r0, r1}
	bl	__furi_critical_exit
.L13:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L18:
	mov	r3, r4
	b	.L16
.L19:
	mov	r6, r4
	b	.L17
.L24:
	.align	2
.L23:
	.word	.LC8
	.word	furi_hal_memory
	.size	furi_hal_memory_alloc, .-furi_hal_memory_alloc
	.section	.text.furi_hal_memory_get_free,"ax",%progbits
	.align	1
	.global	furi_hal_memory_get_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_memory_get_free, %function
furi_hal_memory_get_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L28
	ldr	r0, [r3]
	cbz	r0, .L25
	ldr	r3, [r0, #4]
	ldr	r0, [r0, #12]
	add	r0, r0, r3
.L25:
	bx	lr
.L29:
	.align	2
.L28:
	.word	furi_hal_memory
	.size	furi_hal_memory_get_free, .-furi_hal_memory_get_free
	.section	.text.furi_hal_memory_max_pool_block,"ax",%progbits
	.align	1
	.global	furi_hal_memory_max_pool_block
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_memory_max_pool_block, %function
furi_hal_memory_max_pool_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L33
	ldr	r0, [r3]
	cbz	r0, .L30
	ldr	r3, [r0, #4]
	ldr	r0, [r0, #12]
	cmp	r0, r3
	it	cc
	movcc	r0, r3
.L30:
	bx	lr
.L34:
	.align	2
.L33:
	.word	furi_hal_memory
	.size	furi_hal_memory_max_pool_block, .-furi_hal_memory_max_pool_block
	.section	.bss.furi_hal_memory,"aw",%nobits
	.align	2
	.type	furi_hal_memory, %object
	.size	furi_hal_memory, 4
furi_hal_memory:
	.space	4
