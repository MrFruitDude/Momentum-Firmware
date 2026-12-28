@ Main firmware build of applications/services/dolphin/helpers/dolphin_state.c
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
	.file	"dolphin_state.c"
	.text
	.section	.text.dolphin_state_alloc,"ax",%progbits
	.align	1
	.global	dolphin_state_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_alloc, %function
dolphin_state_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #40
	b	malloc
	.size	dolphin_state_alloc, .-dolphin_state_alloc
	.section	.text.dolphin_state_free,"ax",%progbits
	.align	1
	.global	dolphin_state_free
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_free, %function
dolphin_state_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	dolphin_state_free, .-dolphin_state_free
	.section	.rodata.dolphin_state_save.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/int/.dolphin.state\000"
.LC1:
	.ascii	"State saved\000"
.LC2:
	.ascii	"DolphinState\000"
.LC3:
	.ascii	"Failed to save state\000"
	.section	.text.dolphin_state_save,"ax",%progbits
	.align	1
	.global	dolphin_state_save
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_save, %function
dolphin_state_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbz	r3, .L3
	movs	r3, #1
	str	r3, [sp]
	mov	r1, r0
	movs	r3, #208
	ldr	r0, .L9
	movs	r2, #32
	bl	saved_struct_save
	cbz	r0, .L5
	ldr	r2, .L9+4
	ldr	r1, .L9+8
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #0
	strb	r3, [r4, #32]
.L3:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L5:
	ldr	r2, .L9+12
	ldr	r1, .L9+8
	movs	r0, #2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_log_print_format
.L10:
	.align	2
.L9:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	dolphin_state_save, .-dolphin_state_save
	.section	.rodata.dolphin_state_load.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Reset Dolphin state\000"
	.section	.text.dolphin_state_load,"ax",%progbits
	.align	1
	.global	dolphin_state_load
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_load, %function
dolphin_state_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r3, #1
	mov	r4, r0
	str	r3, [sp]
	mov	r1, r0
	movs	r3, #208
	ldr	r0, .L17
	movs	r2, #32
	bl	saved_struct_load
	cbz	r0, .L12
	ldr	r3, [r4, #16]
	cmp	r3, #14
	bls	.L11
.L12:
	ldr	r2, .L17+4
	ldr	r1, .L17+8
	movs	r0, #3
	bl	furi_log_print_format
	movs	r2, #40
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r3, #1
	strb	r3, [r4, #32]
.L11:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L18:
	.align	2
.L17:
	.word	.LC0
	.word	.LC4
	.word	.LC2
	.size	dolphin_state_load, .-dolphin_state_load
	.section	.text.dolphin_state_timestamp,"ax",%progbits
	.align	1
	.global	dolphin_state_timestamp
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_timestamp, %function
dolphin_state_timestamp:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r0, sp, #4
	bl	furi_hal_rtc_get_datetime
	add	r0, sp, #4
	bl	datetime_datetime_to_timestamp
	movs	r1, #0
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	dolphin_state_timestamp, .-dolphin_state_timestamp
	.section	.text.dolphin_state_is_levelup,"ax",%progbits
	.align	1
	.global	dolphin_state_is_levelup
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_is_levelup, %function
dolphin_state_is_levelup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L25
	movs	r3, #0
.L22:
	ldr	r1, [r2], #4
	cmp	r1, r0
	beq	.L23
	adds	r3, r3, #1
	cmp	r3, #29
	bne	.L22
	movs	r0, #0
	bx	lr
.L23:
	movs	r0, #1
	bx	lr
.L26:
	.align	2
.L25:
	.word	DOLPHIN_LEVELS
	.size	dolphin_state_is_levelup, .-dolphin_state_is_levelup
	.section	.text.dolphin_get_level,"ax",%progbits
	.align	1
	.global	dolphin_get_level
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_get_level, %function
dolphin_get_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L32
	movs	r3, #0
.L30:
	ldr	r1, [r2], #4
	cmp	r1, r0
	add	r3, r3, #1
	bcc	.L28
	uxtb	r0, r3
	bx	lr
.L28:
	cmp	r3, #29
	bne	.L30
	movs	r0, #30
	bx	lr
.L33:
	.align	2
.L32:
	.word	DOLPHIN_LEVELS
	.size	dolphin_get_level, .-dolphin_get_level
	.section	.text.dolphin_state_xp_above_last_levelup,"ax",%progbits
	.align	1
	.global	dolphin_state_xp_above_last_levelup
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_xp_above_last_levelup, %function
dolphin_state_xp_above_last_levelup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	dolphin_get_level
	subs	r3, r0, #1
	ands	r3, r3, #255
	itttt	ne
	addne	r3, r3, #-1
	ldrne	r2, .L39
	ldrne	r3, [r2, r3, lsl #2]
	subne	r4, r4, r3
	mov	r0, r4
	pop	{r4, pc}
.L40:
	.align	2
.L39:
	.word	DOLPHIN_LEVELS
	.size	dolphin_state_xp_above_last_levelup, .-dolphin_state_xp_above_last_levelup
	.section	.text.dolphin_state_xp_to_levelup,"ax",%progbits
	.align	1
	.global	dolphin_state_xp_to_levelup
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_xp_to_levelup, %function
dolphin_state_xp_to_levelup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	dolphin_get_level
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #28
	ittet	ls
	ldrls	r2, .L44
	ldrls	r0, [r2, r3, lsl #2]
	movhi	r0, #-1
	subls	r0, r0, r4
	pop	{r4, pc}
.L45:
	.align	2
.L44:
	.word	DOLPHIN_LEVELS
	.size	dolphin_state_xp_to_levelup, .-dolphin_state_xp_to_levelup
	.section	.rodata.dolphin_state_on_deed.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"icounter %lu, butthurt %ld\000"
	.section	.text.dolphin_state_on_deed,"ax",%progbits
	.align	1
	.global	dolphin_state_on_deed
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_on_deed, %function
dolphin_state_on_deed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #34
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r1
	bls	.L47
	cmp	r1, #35
	bne	.L48
	ldr	r3, [r0, #16]
	adds	r3, r3, #1
	bic	r3, r3, r3, asr #31
	cmp	r3, #14
	it	ge
	movge	r3, #14
	str	r3, [r0, #16]
	ldr	r3, [r0, #12]
	cbz	r3, .L51
	subs	r3, r3, #1
.L60:
	str	r3, [r4, #12]
.L51:
	bl	dolphin_state_timestamp
	strd	r0, [r4, #24]
	movs	r3, #1
	strb	r3, [r4, #32]
.L46:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L48:
	cmp	r1, #36
	bne	.L46
	movs	r3, #0
	str	r3, [r0, #16]
	ldr	r3, [r0, #12]
	adds	r2, r3, #1
	beq	.L51
	adds	r3, r3, #1
	b	.L60
.L47:
	mov	r0, r1
	bl	dolphin_deed_get_app
	mov	r6, r0
	bl	dolphin_deed_get_app_limit
	ldrb	r3, [r4, r6]	@ zero_extendqisi2
	subs	r7, r0, r3
	mov	r0, r5
	bl	dolphin_deed_get_weight
	sxtb	r7, r7
	cmp	r0, r7
	it	ge
	movge	r0, r7
	ldr	r7, [r4, #12]
	mov	r5, r0
	mov	r0, r7
	bl	dolphin_state_xp_to_levelup
	uxtb	r2, r5
	cmp	r0, #0
	bne	.L52
	mov	r3, r2
.L53:
	ldrb	r0, [r4, #7]	@ zero_extendqisi2
	movs	r2, #15
	add	r3, r3, r0
	udiv	r1, r0, r2
	rsb	r5, r1, r1, lsl #4
	cmp	r3, #46
	sub	r0, r0, r5
	it	ge
	movge	r3, #46
	uxtb	r0, r0
	uxtb	r3, r3
	cmp	r0, #0
	it	ne
	addne	r1, r1, #1
	udiv	r2, r3, r2
	rsb	r0, r2, r2, lsl #4
	strb	r3, [r4, #7]
	subs	r3, r3, r0
	uxtb	r3, r3
	cmp	r3, #0
	it	ne
	addne	r2, r2, #1
	ldr	r3, [r4, #16]
	uxtb	r2, r2
	uxtb	r1, r1
	cmp	r1, r2
	it	ne
	subne	r3, r3, #1
	bic	r3, r3, r3, asr #31
	cmp	r3, #14
	it	ge
	movge	r3, #14
	str	r3, [r4, #16]
	bl	dolphin_state_timestamp
	movs	r3, #1
	strb	r3, [r4, #32]
	ldr	r3, [r4, #16]
	ldr	r2, .L61
	strd	r0, [r4, #24]
	str	r3, [sp]
	ldr	r3, [r4, #12]
	ldr	r1, .L61+4
	movs	r0, #5
	bl	furi_log_print_format
	b	.L46
.L52:
	cmp	r2, r0
	it	cs
	movcs	r2, r0
	add	r7, r7, r2
	str	r7, [r4, #12]
	ldrb	r1, [r4, r6]	@ zero_extendqisi2
	uxtb	r3, r2
	uxtab	r2, r1, r2
	strb	r2, [r4, r6]
	b	.L53
.L62:
	.align	2
.L61:
	.word	.LC5
	.word	.LC2
	.size	dolphin_state_on_deed, .-dolphin_state_on_deed
	.section	.text.dolphin_state_butthurted,"ax",%progbits
	.align	1
	.global	dolphin_state_butthurted
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_butthurted, %function
dolphin_state_butthurted:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #13
	push	{r4, lr}
	mov	r4, r0
	bgt	.L63
	adds	r3, r3, #1
	str	r3, [r0, #16]
	bl	dolphin_state_timestamp
	strd	r0, [r4, #24]
	movs	r3, #1
	strb	r3, [r4, #32]
.L63:
	pop	{r4, pc}
	.size	dolphin_state_butthurted, .-dolphin_state_butthurted
	.section	.text.dolphin_state_increase_level,"ax",%progbits
	.align	1
	.global	dolphin_state_increase_level
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_increase_level, %function
dolphin_state_increase_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #12]
	adds	r3, r3, #1
	str	r3, [r0, #12]
	movs	r3, #1
	strb	r3, [r0, #32]
	bx	lr
	.size	dolphin_state_increase_level, .-dolphin_state_increase_level
	.section	.text.dolphin_state_clear_limits,"ax",%progbits
	.align	1
	.global	dolphin_state_clear_limits
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_state_clear_limits, %function
dolphin_state_clear_limits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	movs	r3, #1
	strb	r3, [r0, #32]
	bx	lr
	.size	dolphin_state_clear_limits, .-dolphin_state_clear_limits
	.global	DOLPHIN_LEVEL_COUNT
	.section	.rodata.DOLPHIN_LEVEL_COUNT,"a"
	.align	2
	.type	DOLPHIN_LEVEL_COUNT, %object
	.size	DOLPHIN_LEVEL_COUNT, 4
DOLPHIN_LEVEL_COUNT:
	.word	29
	.global	DOLPHIN_LEVELS
	.section	.rodata.DOLPHIN_LEVELS,"a"
	.align	2
	.type	DOLPHIN_LEVELS, %object
	.size	DOLPHIN_LEVELS, 116
DOLPHIN_LEVELS:
	.word	100
	.word	200
	.word	300
	.word	450
	.word	600
	.word	750
	.word	950
	.word	1150
	.word	1350
	.word	1600
	.word	1850
	.word	2100
	.word	2400
	.word	2700
	.word	3000
	.word	3350
	.word	3700
	.word	4050
	.word	4450
	.word	4850
	.word	5250
	.word	5700
	.word	6150
	.word	6600
	.word	7100
	.word	7600
	.word	8100
	.word	8650
	.word	9999
