@ Main firmware build of furi/core/log.c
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
	.file	"log.c"
	.text
	.section	.text.furi_log_init,"ax",%progbits
	.align	1
	.global	furi_log_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_init, %function
furi_log_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L2
	movs	r3, #4
	movs	r0, #1
	strb	r3, [r4]
	bl	furi_mutex_alloc
	movs	r3, #0
	str	r0, [r4, #4]
	str	r3, [r4, #8]
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	furi_log
	.size	furi_log_init, .-furi_log_init
	.section	.text.furi_log_add_handler,"ax",%progbits
	.align	1
	.global	furi_log_add_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_add_handler, %function
furi_log_add_handler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	mov	r4, sp
	stm	r4, {r0, r1}
	cbnz	r0, .L5
.L17:
	mov	ip, #2
	.syntax unified
	sukima38:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	ldr	r5, .L18
	mov	r1, #-1
	ldr	r0, [r5, #4]
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L17
	ldr	r8, [r5, #8]
	movs	r7, #1
	mov	r6, r8
.L7:
	cbz	r6, .L16
	add	r9, r6, #4
	b	.L8
.L11:
	mov	r7, r0
.L8:
	movs	r2, #8
	mov	r1, r4
	mov	r0, r9
	bl	memcmp
	cmp	r0, #0
	beq	.L11
	ldr	r6, [r6]
	b	.L7
.L16:
	cbz	r7, .L9
	ldm	r4, {r0, r1}
	add	r6, sp, #8
	stm	r6, {r0, r1}
	movs	r0, #12
	bl	malloc
	cbnz	r0, .L10
	bl	abort
.L10:
	str	r8, [r0]
	adds	r3, r0, #4
	str	r0, [r5, #8]
	ldm	r6, {r0, r1}
	stm	r3, {r0, r1}
.L9:
	ldr	r0, [r5, #4]
	bl	furi_mutex_release
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L19:
	.align	2
.L18:
	.word	furi_log
	.size	furi_log_add_handler, .-furi_log_add_handler
	.section	.text.furi_log_remove_handler,"ax",%progbits
	.align	1
	.global	furi_log_remove_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_remove_handler, %function
furi_log_remove_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldr	r6, .L27
	mov	r7, sp
	stm	r7, {r0, r1}
	ldr	r0, [r6, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	mov	r4, r0
	cbz	r0, .L21
	mov	ip, #2
	.syntax unified
	sukima134:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	ldr	r5, [r6, #8]
	mov	r9, r0
.L22:
	cbnz	r5, .L26
	ldr	r0, [r6, #4]
	bl	furi_mutex_release
	mov	r0, r9
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L26:
	movs	r2, #8
	mov	r1, r7
	adds	r0, r5, #4
	bl	memcmp
	ldr	r8, [r5]
	cbnz	r0, .L23
	cbnz	r4, .L24
	str	r8, [r6, #8]
.L25:
	mov	r0, r5
	bl	free
	mov	r5, r4
	mov	r9, #1
.L23:
	mov	r4, r5
	mov	r5, r8
	b	.L22
.L24:
	str	r8, [r4]
	b	.L25
.L28:
	.align	2
.L27:
	.word	furi_log
	.size	furi_log_remove_handler, .-furi_log_remove_handler
	.section	.text.furi_log_tx,"ax",%progbits
	.align	1
	.global	furi_log_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_tx, %function
furi_log_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r7, r1
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	ldr	r5, .L41
	ldr	r0, [r5, #4]
	cbnz	r3, .L30
	.syntax unified
	MRS r3, primask
	.thumb
	.syntax unified
	cbnz	r3, .L30
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima220:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	bl	furi_mutex_get_owner
	cbnz	r0, .L29
.L31:
	ldr	r4, [r5, #8]
.L32:
	cbnz	r4, .L33
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L29
	.syntax unified
	MRS r3, primask
	.thumb
	.syntax unified
	cbnz	r3, .L29
	ldr	r0, [r5, #4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_mutex_release
.L33:
	ldrd	r3, r2, [r4, #4]
	mov	r1, r7
	mov	r0, r6
	blx	r3
	ldr	r4, [r4]
	b	.L32
.L29:
	pop	{r3, r4, r5, r6, r7, pc}
.L42:
	.align	2
.L41:
	.word	furi_log
	.size	furi_log_tx, .-furi_log_tx
	.section	.text.furi_log_puts,"ax",%progbits
	.align	1
	.global	furi_log_puts
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_puts, %function
furi_log_puts:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L44
	mov	ip, #2
	.syntax unified
	sukima281:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	bl	strlen
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	b	furi_log_tx
	.size	furi_log_puts, .-furi_log_puts
	.section	.rodata.furi_log_print_format.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	" \000"
.LC1:
	.ascii	"\033[0m\000"
.LC2:
	.ascii	"%lu %s[%s][%s] \033[0m\000"
.LC3:
	.ascii	"\015\012\000"
	.section	.text.furi_log_print_format,"ax",%progbits
	.align	1
	.global	furi_log_print_format
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_print_format, %function
furi_log_print_format:
	@ args = 4, pretend = 8, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r10, .L64+32
	ldrb	r3, [r10]	@ zero_extendqisi2
	cmp	r3, r0
	sub	sp, sp, #28
	mov	r5, r0
	mov	r6, r1
	bcc	.L45
	ldr	r4, [r10, #4]
	bl	furi_kernel_is_running
	rsbs	r1, r0, #0
	mov	r0, r4
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L45
	bl	furi_string_alloc
	mov	r4, r0
	subs	r0, r5, #2
	uxtb	r0, r0
	cmp	r0, #4
	itett	ls
	ldrls	r3, .L64
	ldrhi	r7, .L64+4
	ldrls	r5, [r3, r0, lsl #2]
	ldrls	r3, .L64+8
	ite	hi
	ldrhi	r5, .L64+12
	ldrls	r7, [r3, r0, lsl #2]
	bl	furi_get_tick
	mov	r3, r5
	mov	r2, r0
	ldr	r1, .L64+16
	strd	r7, r6, [sp]
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	bl	furi_log_puts
	mov	r0, r4
	bl	furi_string_reset
	add	r3, sp, #68
	ldr	r2, [sp, #64]
	str	r3, [sp, #20]
	ldr	r3, .L64+20
	cmp	r2, r3
	bcs	.L48
.L50:
	ldr	r2, [sp, #20]
	ldr	r1, [sp, #64]
	mov	r0, r4
	bl	furi_string_vprintf
.L49:
	mov	r0, r4
	bl	furi_string_get_cstr
	bl	furi_log_puts
	mov	r0, r4
	bl	furi_string_free
	ldr	r0, .L64+24
	bl	furi_log_puts
	ldr	r0, [r10, #4]
	bl	furi_mutex_release
.L45:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	sp, sp, #8
	bx	lr
.L48:
	ldr	r3, [sp, #64]
	ldr	r2, .L64+28
	cmp	r3, r2
	bcs	.L50
	mov	r7, r3
	ldr	fp, .L64+36
	ldrb	r5, [r7], #1	@ zero_extendqisi2
	adds	r0, r5, #1
	bl	malloc
	mov	r6, r0
	mov	r3, r0
.L51:
	cbz	r5, .L54
	ldr	r2, .L64+28
	cmp	r7, r2
	bcc	.L55
.L54:
	movs	r2, #0
	strb	r2, [r3]
	cmp	r6, #0
	beq	.L50
	ldr	r2, [sp, #20]
	mov	r1, r6
	mov	r0, r4
	bl	furi_string_vprintf
	mov	r0, r6
	bl	free
	b	.L49
.L55:
	ldrb	r2, [r7], #1	@ zero_extendqisi2
	cmp	r2, #127
	bhi	.L52
	strb	r2, [r3], #1
	subs	r5, r5, #1
	b	.L51
.L52:
	sub	r1, r2, #128
	subs	r2, r2, #127
	ldrh	r8, [fp, r1, lsl #1]
	ldrh	r9, [fp, r2, lsl #1]
	sub	r2, r9, r8
	cmp	r5, r2
	bcc	.L54
	add	r1, fp, r8
	mov	r0, r3
	str	r2, [sp, #12]
	bl	memcpy
	ldr	r2, [sp, #12]
	mov	r3, r0
	add	r8, r8, r5
	add	r3, r3, r2
	sub	r5, r8, r9
	b	.L51
.L65:
	.align	2
.L64:
	.word	CSWTCH.28
	.word	.LC0
	.word	CSWTCH.29
	.word	.LC1
	.word	.LC2
	.word	__furi_log_formats__
	.word	.LC3
	.word	__furi_log_formats_end__
	.word	furi_log
	.word	__furi_log_words__
	.size	furi_log_print_format, .-furi_log_print_format
	.section	.text.furi_log_print_raw_format,"ax",%progbits
	.align	1
	.global	furi_log_print_raw_format
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_print_raw_format, %function
furi_log_print_raw_format:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, r4, r5, lr}
	ldr	r5, .L70
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, r0
	bcc	.L66
	ldr	r0, [r5, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbnz	r0, .L66
	bl	furi_string_alloc
	add	r2, sp, #24
	ldr	r1, [sp, #20]
	str	r2, [sp, #4]
	mov	r4, r0
	bl	furi_string_vprintf
	mov	r0, r4
	bl	furi_string_get_cstr
	bl	furi_log_puts
	mov	r0, r4
	bl	furi_string_free
	ldr	r0, [r5, #4]
	bl	furi_mutex_release
.L66:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, lr}
	add	sp, sp, #12
	bx	lr
.L71:
	.align	2
.L70:
	.word	furi_log
	.size	furi_log_print_raw_format, .-furi_log_print_raw_format
	.section	.text.furi_log_set_level,"ax",%progbits
	.align	1
	.global	furi_log_set_level
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_set_level, %function
furi_log_set_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #6
	push	{r3, lr}
	bls	.L73
	mov	ip, #2
	.syntax unified
	sukima523:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	ldr	r3, .L75
	cmp	r0, #0
	it	eq
	moveq	r0, #4
	strb	r0, [r3]
	pop	{r3, pc}
.L76:
	.align	2
.L75:
	.word	furi_log
	.size	furi_log_set_level, .-furi_log_set_level
	.section	.text.furi_log_get_level,"ax",%progbits
	.align	1
	.global	furi_log_get_level
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_get_level, %function
furi_log_get_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L78
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L79:
	.align	2
.L78:
	.word	furi_log
	.size	furi_log_get_level, .-furi_log_get_level
	.section	.text.furi_log_level_to_string,"ax",%progbits
	.align	1
	.global	furi_log_level_to_string
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_level_to_string, %function
furi_log_level_to_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L85
	movs	r3, #0
.L83:
	ldrb	r4, [r2, r3, lsl #3]	@ zero_extendqisi2
	cmp	r4, r0
	bne	.L81
	ldr	r2, .L85+4
	ldr	r3, [r2, r3, lsl #3]
	str	r3, [r1]
	movs	r0, #1
.L82:
	pop	{r4, pc}
.L81:
	adds	r3, r3, #1
	cmp	r3, #7
	bne	.L83
	movs	r0, #0
	b	.L82
.L86:
	.align	2
.L85:
	.word	FURI_LOG_LEVEL_DESCRIPTIONS+4
	.word	FURI_LOG_LEVEL_DESCRIPTIONS
	.size	furi_log_level_to_string, .-furi_log_level_to_string
	.section	.text.furi_log_level_from_string,"ax",%progbits
	.align	1
	.global	furi_log_level_from_string
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_log_level_from_string, %function
furi_log_level_from_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, .L92
	mov	r5, r0
	mov	r6, r1
	movs	r4, #0
.L90:
	ldr	r1, [r7, r4, lsl #3]
	mov	r0, r5
	add	r8, r7, r4, lsl #3
	bl	strcmp
	cbnz	r0, .L88
	ldrb	r3, [r8, #4]	@ zero_extendqisi2
	strb	r3, [r6]
	movs	r0, #1
.L89:
	pop	{r4, r5, r6, r7, r8, pc}
.L88:
	adds	r4, r4, #1
	cmp	r4, #7
	bne	.L90
	movs	r0, #0
	b	.L89
.L93:
	.align	2
.L92:
	.word	FURI_LOG_LEVEL_DESCRIPTIONS
	.size	furi_log_level_from_string, .-furi_log_level_from_string
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"E\000"
.LC5:
	.ascii	"W\000"
.LC6:
	.ascii	"I\000"
.LC7:
	.ascii	"D\000"
.LC8:
	.ascii	"T\000"
	.section	.rodata.CSWTCH.29,"a"
	.align	2
	.type	CSWTCH.29, %object
	.size	CSWTCH.29, 20
CSWTCH.29:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.section	.rodata.str1.1
.LC9:
	.ascii	"\033[0;31m\000"
.LC10:
	.ascii	"\033[0;33m\000"
.LC11:
	.ascii	"\033[0;32m\000"
.LC12:
	.ascii	"\033[0;34m\000"
.LC13:
	.ascii	"\033[0;35m\000"
	.section	.rodata.CSWTCH.28,"a"
	.align	2
	.type	CSWTCH.28, %object
	.size	CSWTCH.28, 20
CSWTCH.28:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.section	.rodata.str1.1
.LC14:
	.ascii	"default\000"
.LC15:
	.ascii	"none\000"
.LC16:
	.ascii	"error\000"
.LC17:
	.ascii	"warn\000"
.LC18:
	.ascii	"info\000"
.LC19:
	.ascii	"debug\000"
.LC20:
	.ascii	"trace\000"
	.section	.rodata.FURI_LOG_LEVEL_DESCRIPTIONS,"a"
	.align	2
	.type	FURI_LOG_LEVEL_DESCRIPTIONS, %object
	.size	FURI_LOG_LEVEL_DESCRIPTIONS, 56
FURI_LOG_LEVEL_DESCRIPTIONS:
	.word	.LC14
	.byte	0
	.space	3
	.word	.LC15
	.byte	1
	.space	3
	.word	.LC16
	.byte	2
	.space	3
	.word	.LC17
	.byte	3
	.space	3
	.word	.LC18
	.byte	4
	.space	3
	.word	.LC19
	.byte	5
	.space	3
	.word	.LC20
	.byte	6
	.space	3
	.section	.bss.furi_log,"aw",%nobits
	.align	2
	.type	furi_log, %object
	.size	furi_log, 12
furi_log:
	.space	12
	.weak	__furi_log_words__
	.weak	__furi_log_formats_end__
	.weak	__furi_log_formats__
