@ Main firmware build of applications/main/subghz/scenes/subghz_scene_show_gps.c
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
	.file	"subghz_scene_show_gps.c"
	.text
	.global	__aeabi_f2d
	.section	.rodata.subghz_scene_show_gps_draw_satellites.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Captured at: %f,\015\012%f\015\012\015\012\000"
	.section	.text.subghz_scene_show_gps_draw_satellites,"ax",%progbits
	.align	1
	.global	subghz_scene_show_gps_draw_satellites
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_gps_draw_satellites, %function
subghz_scene_show_gps_draw_satellites:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	vpush.64	{d8}
	mov	r4, r0
	sub	sp, sp, #28
	ldr	r0, [r0, #36]
	bl	widget_reset
	ldr	r0, [r4, #12]
	movs	r1, #17
	bl	scene_manager_get_scene_state
	cmp	r0, #0
	beq	.L2
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_latitude
	ldr	r0, [r4, #8]
	vmov.f32	s16, s0
	bl	subghz_txrx_get_longitude
.L9:
	vmov	r0, s16
	vmov.f32	s17, s0
	bl	__aeabi_f2d
	mov	r6, r0
	vmov	r0, s17
	mov	r7, r1
	bl	__aeabi_f2d
	mov	r3, r7
	strd	r0, [sp]
	mov	r2, r6
	ldr	r0, .L10
	bl	furi_string_alloc_printf
	ldr	r3, [r4, #200]
	mov	r5, r0
	cbz	r3, .L4
	add	r0, sp, #12
	bl	furi_hal_rtc_get_datetime
	ldr	r0, [r4, #200]
	ldrb	r3, [sp, #14]	@ zero_extendqisi2
	ldrb	r2, [r0, #1056]	@ zero_extendqisi2
	subs	r3, r3, r2
	cmp	r3, #15
	ble	.L5
	addw	r3, r0, #1044
	ldr	r2, .L10+4
	str	r2, [r3]	@ float
	add	r3, r0, #1048
	str	r2, [r3]	@ float
	movs	r3, #0
	str	r3, [r0, #1052]
	strh	r3, [r0, #1056]	@ movhi
	strb	r3, [r0, #1058]
.L5:
	ldr	r3, [r0, #1064]
	vmov.f32	s1, s17
	vmov.f32	s0, s16
	mov	r1, r5
	blx	r3
.L4:
	mov	r0, r5
	ldr	r4, [r4, #36]
	bl	furi_string_get_cstr
	movs	r2, #0
	movs	r3, #64
	str	r0, [sp, #4]
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #128
	mov	r1, r2
	bl	widget_add_text_scroll_element
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_free
.L2:
	ldrh	r1, [r4, #206]
	ldr	r0, [r4, #196]
	bl	subghz_history_get_latitude
	ldrh	r1, [r4, #206]
	ldr	r0, [r4, #196]
	vmov.f32	s16, s0
	bl	subghz_history_get_longitude
	b	.L9
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	2143289344
	.size	subghz_scene_show_gps_draw_satellites, .-subghz_scene_show_gps_draw_satellites
	.section	.text.subghz_scene_show_gps_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_show_gps_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_gps_on_enter, %function
subghz_scene_show_gps_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	subghz_scene_show_gps_draw_satellites
	ldr	r5, [r4, #200]
	cbz	r5, .L13
	movs	r1, #1
	ldr	r0, .L17
	mov	r2, r4
	bl	furi_timer_alloc
	ldr	r3, [r4, #200]
	str	r0, [r5, #1040]
	ldr	r0, [r3, #1040]
	mov	r1, #1000
	bl	furi_timer_start
.L13:
	ldr	r0, [r4, #16]
	movs	r1, #5
	pop	{r3, r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L18:
	.align	2
.L17:
	.word	subghz_scene_show_gps_draw_satellites
	.size	subghz_scene_show_gps_on_enter, .-subghz_scene_show_gps_on_enter
	.section	.text.subghz_scene_show_gps_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_show_gps_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_gps_on_event, %function
subghz_scene_show_gps_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r4, r0
	movs	r1, #17
	ldr	r0, [r0, #12]
	bl	scene_manager_get_scene_state
	cbnz	r0, .L20
	ldrb	r3, [sp]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L20
	ldrb	r3, [r4, #116]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L20
	ldr	r3, [r4, #200]
	ldr	r0, [r4, #4]
	cbz	r3, .L21
	ldr	r3, [r3, #1052]
	cmp	r3, #0
	ite	gt
	ldrgt	r1, .L24
	ldrle	r1, .L24+4
.L23:
	bl	notification_message
.L20:
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L21:
	ldr	r1, .L24+8
	b	.L23
.L25:
	.align	2
.L24:
	.word	sequence_blink_green_10
	.word	sequence_blink_red_10
	.word	sequence_blink_cyan_10
	.size	subghz_scene_show_gps_on_event, .-subghz_scene_show_gps_on_event
	.section	.text.subghz_scene_show_gps_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_show_gps_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_gps_on_exit, %function
subghz_scene_show_gps_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #200]
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L27
	ldr	r0, [r3, #1040]
	bl	furi_timer_stop
	ldr	r3, [r4, #200]
	ldr	r0, [r3, #1040]
	bl	furi_timer_free
.L27:
	ldr	r0, [r4, #36]
	pop	{r4, lr}
	b	widget_reset
	.size	subghz_scene_show_gps_on_exit, .-subghz_scene_show_gps_on_exit
