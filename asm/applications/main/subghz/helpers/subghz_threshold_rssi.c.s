@ Main firmware build of applications/main/subghz/helpers/subghz_threshold_rssi.c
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
	.file	"subghz_threshold_rssi.c"
	.text
	.section	.text.subghz_threshold_rssi_alloc,"ax",%progbits
	.align	1
	.global	subghz_threshold_rssi_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_threshold_rssi_alloc, %function
subghz_threshold_rssi_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #8
	bl	malloc
	ldr	r2, .L2
	str	r2, [r0]	@ float
	movs	r2, #10
	strb	r2, [r0, #4]
	pop	{r3, pc}
.L3:
	.align	2
.L2:
	.word	-1028390912
	.size	subghz_threshold_rssi_alloc, .-subghz_threshold_rssi_alloc
	.section	.text.subghz_threshold_rssi_free,"ax",%progbits
	.align	1
	.global	subghz_threshold_rssi_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_threshold_rssi_free, %function
subghz_threshold_rssi_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_threshold_rssi_free, .-subghz_threshold_rssi_free
	.section	.text.subghz_threshold_rssi_set,"ax",%progbits
	.align	1
	.global	subghz_threshold_rssi_set
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_threshold_rssi_set, %function
subghz_threshold_rssi_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vstr.32	s0, [r0]
	bx	lr
	.size	subghz_threshold_rssi_set, .-subghz_threshold_rssi_set
	.section	.text.subghz_threshold_rssi_get,"ax",%progbits
	.align	1
	.global	subghz_threshold_rssi_get
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_threshold_rssi_get, %function
subghz_threshold_rssi_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vldr.32	s0, [r0]
	bx	lr
	.size	subghz_threshold_rssi_get, .-subghz_threshold_rssi_get
	.section	.text.subghz_threshold_get_rssi_data,"ax",%progbits
	.align	1
	.global	subghz_threshold_get_rssi_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_threshold_get_rssi_data, %function
subghz_threshold_get_rssi_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	vldr.32	s1, .L15
	vpush.64	{d8}
	vmov.f32	s16, s0
	vldr.32	s0, [r1]
	mov	r5, r0
	mov	r4, r1
	bl	float_is_equal
	mov	r3, r0
	cbnz	r0, .L11
	vldr.32	s15, [r4]
	vcmpe.f32	s15, s16
	vmrs	APSR_nzcv, FPSCR
	ble	.L9
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #10
	it	cs
	movcs	r3, #10
.L9:
	strb	r3, [r4, #4]
	subs	r3, r3, #10
	it	ne
	movne	r3, #1
.L8:
	vstr.32	s16, [r5]
	vldm	sp!, {d8}
	mov	r0, r5
	strb	r3, [r5, #4]
	pop	{r3, r4, r5, pc}
.L11:
	movs	r3, #1
	b	.L8
.L16:
	.align	2
.L15:
	.word	-1028390912
	.size	subghz_threshold_get_rssi_data, .-subghz_threshold_get_rssi_data
@ The same code is also used as:
	.global	subghz_last_settings_free
	.thumb_set	subghz_last_settings_free, subghz_threshold_rssi_free
	.global	dolphin_state_free
	.thumb_set	dolphin_state_free, subghz_threshold_rssi_free
