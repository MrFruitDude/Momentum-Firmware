@ Main firmware build of targets/f7/ble_glue/extra_beacon.c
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
	.file	"extra_beacon.c"
	.text
	.section	.text.gap_extra_beacon_set_config,"ax",%progbits
	.align	1
	.global	gap_extra_beacon_set_config
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_extra_beacon_set_config, %function
gap_extra_beacon_set_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L13
	mov	r4, r0
	ldr	r0, [r5, #48]
	cbnz	r0, .L2
.L12:
	mov	ip, #2
	.syntax unified
	sukima14:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r4, #0
	beq	.L12
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	cmp	r2, r3
	bcc	.L12
	cmp	r3, #19
	bls	.L12
	ldrb	r3, [r5, #14]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L9
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r4, r5
	beq	.L7
	mov	r3, r4
	mov	r2, r5
	add	r6, r4, #8
.L8:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r4, r2
	stmia	r4!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, r6
	mov	r2, r4
	bne	.L8
	ldr	r0, [r3]	@ unaligned
	str	r0, [r4]
	ldrh	r3, [r3, #4]	@ unaligned
	strh	r3, [r4, #4]	@ unaligned
.L7:
	ldr	r0, [r5, #48]
	bl	furi_mutex_release
	movs	r0, #1
.L6:
	pop	{r4, r5, r6, pc}
.L9:
	movs	r0, #0
	b	.L6
.L14:
	.align	2
.L13:
	.word	extra_beacon
	.size	gap_extra_beacon_set_config, .-gap_extra_beacon_set_config
	.section	.rodata.gap_extra_beacon_start.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Starting\000"
.LC1:
	.ascii	"BleExtraBeacon\000"
@ Furi log format
.LC2:
	.ascii	"Failed to start: 0x%x\000"
	.section	.text.gap_extra_beacon_start,"ax",%progbits
	.align	1
	.global	gap_extra_beacon_start
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_extra_beacon_start, %function
gap_extra_beacon_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, .L22
	ldr	r3, [r4, #48]
	cbnz	r3, .L16
.L21:
	mov	ip, #2
	.syntax unified
	sukima92:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	ldrh	r3, [r4]
	cmp	r3, #19
	bls	.L21
	ldrb	r5, [r4, #14]	@ zero_extendqisi2
	cmp	r5, #1
	bne	.L18
	ldr	r2, .L22+4
	ldr	r1, .L22+8
	movs	r0, #4
	bl	furi_log_print_format
	mov	r1, #-1
	ldr	r0, [r4, #48]
	bl	furi_mutex_acquire
	ldrh	r3, [r4, #2]
	vmov	s15, r3	@ int
	ldrh	r3, [r4]
	vmov	s13, r3	@ int
	vcvt.f32.s32	s15, s15
	vcvt.f32.s32	s13, s13
	vmov.f32	s12, #6.25e-1
	vdiv.f32	s14, s15, s12
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	str	r3, [sp, #4]
	adds	r3, r4, #7
	str	r3, [sp]
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	vdiv.f32	s15, s13, s12
	vcvt.u32.f32	s14, s14
	vcvt.u32.f32	s15, s15
	vmov	r1, s14	@ int
	vmov	r0, s15	@ int
	uxth	r1, r1
	uxth	r0, r0
	bl	aci_gap_additional_beacon_start
	mov	r3, r0
	cbz	r0, .L19
	ldr	r2, .L22+12
	ldr	r1, .L22+8
	movs	r0, #2
	bl	furi_log_print_format
.L18:
	movs	r0, #0
.L20:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L19:
	movs	r3, #2
	mov	r0, r5
	strb	r3, [r4, #14]
	bl	gap_emit_ble_beacon_status_event
	ldr	r0, [r4, #48]
	bl	furi_mutex_release
	mov	r0, r5
	b	.L20
.L23:
	.align	2
.L22:
	.word	extra_beacon
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	gap_extra_beacon_start, .-gap_extra_beacon_start
	.section	.rodata.gap_extra_beacon_stop.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Stopping\000"
@ Furi log format
.LC4:
	.ascii	"Failed to stop: 0x%x\000"
	.section	.text.gap_extra_beacon_stop,"ax",%progbits
	.align	1
	.global	gap_extra_beacon_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_extra_beacon_stop, %function
gap_extra_beacon_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L29
	ldr	r3, [r5, #48]
	cbnz	r3, .L25
	mov	ip, #2
	.syntax unified
	sukima190:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldrb	r4, [r5, #14]	@ zero_extendqisi2
	cmp	r4, #2
	bne	.L26
	ldr	r2, .L29+4
	ldr	r1, .L29+8
	movs	r0, #4
	bl	furi_log_print_format
	mov	r1, #-1
	ldr	r0, [r5, #48]
	bl	furi_mutex_acquire
	bl	aci_gap_additional_beacon_stop
	mov	r3, r0
	cbz	r0, .L27
	ldr	r2, .L29+12
	ldr	r1, .L29+8
	mov	r0, r4
	bl	furi_log_print_format
.L26:
	movs	r0, #0
.L28:
	pop	{r3, r4, r5, pc}
.L27:
	movs	r4, #1
	strb	r4, [r5, #14]
	bl	gap_emit_ble_beacon_status_event
	ldr	r0, [r5, #48]
	bl	furi_mutex_release
	mov	r0, r4
	b	.L28
.L30:
	.align	2
.L29:
	.word	extra_beacon
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.size	gap_extra_beacon_stop, .-gap_extra_beacon_stop
	.section	.rodata.gap_extra_beacon_set_data.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Failed updating adv data: %d\000"
	.section	.text.gap_extra_beacon_set_data,"ax",%progbits
	.align	1
	.global	gap_extra_beacon_set_data
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_extra_beacon_set_data, %function
gap_extra_beacon_set_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L40
	mov	r5, r0
	ldr	r0, [r6, #48]
	mov	r4, r1
	cbnz	r0, .L32
.L39:
	mov	ip, #2
	.syntax unified
	sukima258:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	cmp	r5, #0
	beq	.L39
	cmp	r1, #31
	bhi	.L39
	mov	r1, #-1
	bl	furi_mutex_acquire
	add	r0, r6, #15
	cmp	r5, r0
	beq	.L35
	mov	r2, r4
	mov	r1, r5
	bl	memcpy
.L35:
	mov	r1, r5
	mov	r0, r4
	strb	r4, [r6, #46]
	bl	aci_gap_additional_beacon_set_data
	mov	r3, r0
	cbz	r0, .L36
	movs	r0, #2
	ldr	r2, .L40+4
	ldr	r1, .L40+8
	bl	furi_log_print_format
	movs	r0, #0
.L37:
	pop	{r4, r5, r6, pc}
.L36:
	ldr	r0, [r6, #48]
	bl	furi_mutex_release
	movs	r0, #1
	b	.L37
.L41:
	.align	2
.L40:
	.word	extra_beacon
	.word	.LC5
	.word	.LC1
	.size	gap_extra_beacon_set_data, .-gap_extra_beacon_set_data
	.section	.rodata.gap_extra_beacon_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Restoring state\000"
@ Furi log format
.LC7:
	.ascii	"Init\000"
	.section	.text.gap_extra_beacon_init,"ax",%progbits
	.align	1
	.global	gap_extra_beacon_init
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_extra_beacon_init, %function
gap_extra_beacon_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L45
	ldr	r5, [r4, #48]
	cbz	r5, .L43
	ldr	r2, .L45+4
	ldr	r1, .L45+8
	movs	r0, #4
	bl	furi_log_print_format
	ldrb	r1, [r4, #46]	@ zero_extendqisi2
	add	r0, r4, #15
	bl	gap_extra_beacon_set_data
	ldrb	r3, [r4, #14]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L42
	movs	r3, #1
	strb	r3, [r4, #14]
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	gap_extra_beacon_set_config
.L43:
	ldr	r2, .L45+12
	ldr	r1, .L45+8
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #1
	movs	r2, #31
	mov	r1, r5
	add	r0, r4, #15
	strb	r3, [r4, #14]
	strb	r5, [r4, #46]
	bl	memset
	mov	r0, r5
	bl	furi_mutex_alloc
	str	r0, [r4, #48]
.L42:
	pop	{r3, r4, r5, pc}
.L46:
	.align	2
.L45:
	.word	extra_beacon
	.word	.LC6
	.word	.LC1
	.word	.LC7
	.size	gap_extra_beacon_init, .-gap_extra_beacon_init
	.section	.text.gap_extra_beacon_get_data,"ax",%progbits
	.align	1
	.global	gap_extra_beacon_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_extra_beacon_get_data, %function
gap_extra_beacon_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L51
	mov	r5, r0
	ldr	r0, [r4, #48]
	cbnz	r0, .L48
.L50:
	mov	ip, #2
	.syntax unified
	sukima389:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	cmp	r5, #0
	beq	.L50
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldrb	r2, [r4, #46]	@ zero_extendqisi2
	add	r1, r4, #15
	mov	r0, r5
	bl	memcpy
	ldr	r0, [r4, #48]
	bl	furi_mutex_release
	ldrb	r0, [r4, #46]	@ zero_extendqisi2
	pop	{r3, r4, r5, pc}
.L52:
	.align	2
.L51:
	.word	extra_beacon
	.size	gap_extra_beacon_get_data, .-gap_extra_beacon_get_data
	.section	.text.gap_extra_beacon_get_state,"ax",%progbits
	.align	1
	.global	gap_extra_beacon_get_state
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_extra_beacon_get_state, %function
gap_extra_beacon_get_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L55
	ldr	r2, [r3, #48]
	cbnz	r2, .L54
	mov	ip, #2
	.syntax unified
	sukima431:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldrb	r0, [r3, #14]	@ zero_extendqisi2
	pop	{r3, pc}
.L56:
	.align	2
.L55:
	.word	extra_beacon
	.size	gap_extra_beacon_get_state, .-gap_extra_beacon_get_state
	.section	.text.gap_extra_beacon_get_config,"ax",%progbits
	.align	1
	.global	gap_extra_beacon_get_config
	.syntax unified
	.thumb
	.thumb_func
	.type	gap_extra_beacon_get_config, %function
gap_extra_beacon_get_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L61
	push	{r3, lr}
	ldr	r3, [r0, #48]
	cbnz	r3, .L58
	mov	ip, #2
	.syntax unified
	sukima461:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	ldrh	r3, [r0]
	cmp	r3, #20
	it	cc
	movcc	r0, #0
	pop	{r3, pc}
.L62:
	.align	2
.L61:
	.word	extra_beacon
	.size	gap_extra_beacon_get_config, .-gap_extra_beacon_get_config
	.section	.bss.extra_beacon,"aw",%nobits
	.align	2
	.type	extra_beacon, %object
	.size	extra_beacon, 52
extra_beacon:
	.space	52
