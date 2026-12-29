@ Main firmware build of applications/services/notification/notification_app.c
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
	.file	"notification_app.c"
	.text
	.section	.text.notification_is_any_led_layer_internal_and_not_empty,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_is_any_led_layer_internal_and_not_empty, %function
notification_is_any_led_layer_internal_and_not_empty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #22]	@ zero_extendqisi2
	cbz	r3, .L2
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	cbz	r3, .L2
	ldrb	r3, [r0, #34]	@ zero_extendqisi2
	cbnz	r3, .L4
.L2:
	ldrb	r3, [r0, #20]	@ zero_extendqisi2
	cbnz	r3, .L6
	ldrb	r3, [r0, #26]	@ zero_extendqisi2
	cbnz	r3, .L6
	ldrb	r0, [r0, #32]	@ zero_extendqisi2
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
.L4:
	movs	r0, #0
	bx	lr
.L6:
	movs	r0, #1
	bx	lr
	.size	notification_is_any_led_layer_internal_and_not_empty, .-notification_is_any_led_layer_internal_and_not_empty
	.section	.text.ascii_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ascii_event_callback, %function
ascii_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	ldr	r1, .L14
	b	notification_message
.L15:
	.align	2
.L14:
	.word	sequence_display_backlight_on
	.size	ascii_event_callback, .-ascii_event_callback
	.section	.text.notification_display_timer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_display_timer, %function
notification_display_timer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L17
	b	notification_message
.L18:
	.align	2
.L17:
	.word	sequence_display_backlight_off
	.size	notification_display_timer, .-notification_display_timer
	.section	.rodata.notification_apply_lcd_contrast.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"gui\000"
	.section	.text.notification_apply_lcd_contrast,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_apply_lcd_contrast, %function
notification_apply_lcd_contrast:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L20
	mov	r4, r0
	mov	r0, r5
	bl	furi_record_open
	ldrsb	r1, [r4, #60]
	ldr	r0, [r0, #72]
	bl	u8x8_d_st756x_set_contrast
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	furi_record_close
.L21:
	.align	2
.L20:
	.word	.LC0
	.size	notification_apply_lcd_contrast, .-notification_apply_lcd_contrast
	.section	.text.notification_reset_notification_led_layer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_reset_notification_led_layer, %function
notification_reset_notification_led_layer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	ldrb	r1, [r0, #2]	@ zero_extendqisi2
	strb	r3, [r0, #3]
	strb	r3, [r0, #4]
	ldrb	r0, [r0, #5]	@ zero_extendqisi2
	b	furi_hal_light_set
	.size	notification_reset_notification_led_layer, .-notification_reset_notification_led_layer
	.section	.text.notification_storage_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_storage_callback, %function
notification_storage_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	mov	r4, r1
	cbnz	r3, .L23
	strd	r3, r3, [sp, #4]
	str	r3, [sp, #12]
	ldr	r0, [r4]
	movs	r3, #3
	mov	r2, #-1
	add	r1, sp, #4
	strb	r3, [sp, #8]
	bl	furi_message_queue_put
	cbz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima145:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	notification_storage_callback, .-notification_storage_callback
	.section	.text.input_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	input_event_callback, %function
input_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	ldrb	r3, [r3]	@ zero_extendqisi2
	lsls	r3, r3, #30
	bne	.L29
	ldr	r1, .L31
	b	notification_message
.L29:
	bx	lr
.L32:
	.align	2
.L31:
	.word	sequence_display_backlight_on
	.size	input_event_callback, .-input_event_callback
	.section	.text.notification_sound_off,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_sound_off, %function
notification_sound_off:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_speaker_is_mine
	cbz	r0, .L33
	bl	furi_hal_speaker_stop
	pop	{r3, lr}
	b	furi_hal_speaker_release
.L33:
	pop	{r3, pc}
	.size	notification_sound_off, .-notification_sound_off
	.section	.text.notification_apply_internal_led_layer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_apply_internal_led_layer, %function
notification_apply_internal_led_layer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	strb	r1, [r0, #2]
	cbnz	r3, .L35
	ldrb	r0, [r0, #5]	@ zero_extendqisi2
	b	furi_hal_light_set
.L35:
	bx	lr
	.size	notification_apply_internal_led_layer, .-notification_apply_internal_led_layer
	.section	.text.notification_apply_notification_leds,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_apply_notification_leds, %function
notification_apply_notification_leds:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	subs	r6, r1, #1
	mov	r4, r0
	add	r7, r0, #18
	mov	r8, #1
.L38:
	ldrb	r3, [r6, #1]!	@ zero_extendqisi2
	vldr.32	s14, [r5, #48]
	ldrb	r0, [r4, #23]	@ zero_extendqisi2
	strb	r8, [r4, #22]
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	adds	r4, r4, #6
	vmul.f32	s15, s15, s14
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #4]	@ int
	ldrb	r1, [sp, #4]	@ zero_extendqisi2
	strb	r1, [r4, #15]
	bl	furi_hal_light_set
	cmp	r4, r7
	bne	.L38
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	notification_apply_notification_leds, .-notification_apply_notification_leds
	.section	.text.notification_message_save_settings,"ax",%progbits
	.align	1
	.global	notification_message_save_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_message_save_settings, %function
notification_message_save_settings:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	movs	r3, #0
	movs	r5, #2
	strd	r3, r3, [sp, #4]
	mov	r4, r0
	str	r3, [sp, #12]
	strb	r5, [sp, #8]
	bl	furi_event_flag_alloc
	mov	r2, #-1
	str	r0, [sp, #12]
	add	r1, sp, #4
	ldr	r0, [r4]
	bl	furi_message_queue_put
	mov	r2, r0
	cbz	r0, .L41
	mov	ip, r5
	.syntax unified
	sukima288:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	notification_message_save_settings, .-notification_message_save_settings
	.section	.rodata.notification_srv.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"input_events\000"
.LC2:
	.ascii	"ascii_events\000"
.LC3:
	.ascii	"storage\000"
@ Furi log format
.LC4:
	.ascii	"SD Card not ready, skipping settings\000"
.LC5:
	.ascii	"NotificationSrv\000"
.LC6:
	.ascii	"/int/.notification.settings\000"
.LC7:
	.ascii	"notification\000"
@ Furi log format
.LC9:
	.ascii	"Incorrect BacklightEnforce use\000"
	.section	.text.notification_srv,"ax",%progbits
	.align	1
	.global	notification_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_srv, %function
notification_srv:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8, d9}
	movs	r0, #68
	sub	sp, sp, #60
	bl	malloc
	movs	r1, #12
	mov	r4, r0
	movs	r0, #8
	bl	furi_message_queue_alloc
	movs	r1, #0
	str	r0, [r4]
	mov	r2, r4
	ldr	r0, .L175
	bl	furi_timer_alloc
	mov	r3, #1065353216
	str	r3, [r4, #52]	@ float
	str	r3, [r4, #44]	@ float
	str	r3, [r4, #48]	@ float
	movw	r3, #30000
	str	r3, [r4, #56]
	movs	r3, #1
	strb	r3, [r4, #61]
	movs	r3, #0
	strh	r3, [r4, #14]	@ movhi
	mov	r2, #2048
	strh	r3, [r4, #26]	@ movhi
	mov	r3, #512
	str	r0, [r4, #8]
	strh	r2, [r4, #16]	@ movhi
	strh	r3, [r4, #28]	@ movhi
	mov	r2, #16777216
	mov	r3, #67108864
	ldr	r0, .L175+4
	str	r3, [r4, #32]
	movs	r6, #2
	str	r2, [r4, #20]
	strb	r6, [r4, #40]
	bl	furi_record_open
	ldr	r1, .L175+8
	str	r0, [r4, #4]
	mov	r2, r4
	bl	furi_pubsub_subscribe
	ldr	r0, .L175+12
	bl	furi_record_open
	mov	r2, r4
	ldr	r1, .L175+16
	str	r0, [r4, #64]
	bl	furi_pubsub_subscribe
	ldr	r1, .L175+20
	mov	r0, r4
	bl	notification_message
	ldr	r0, .L175+24
	bl	furi_record_open
	mov	r5, r0
	bl	storage_get_pubsub
	ldr	r1, .L175+28
	mov	r2, r4
	bl	furi_pubsub_subscribe
	mov	r0, r5
	bl	storage_sd_status
	cbz	r0, .L43
	ldr	r2, .L175+32
	ldr	r1, .L175+36
	movs	r0, #5
	bl	furi_log_print_format
.L44:
	movs	r0, #0
	add	r8, r4, #12
	bl	furi_hal_vibro_on
	bl	notification_sound_off
	movs	r1, #0
	mov	r0, r8
	bl	notification_apply_internal_led_layer
	add	r3, r4, #18
	mov	r0, r3
	movs	r1, #0
	str	r3, [sp, #12]
	bl	notification_apply_internal_led_layer
	add	r3, r4, #24
	mov	r0, r3
	movs	r1, #0
	str	r3, [sp, #16]
	bl	notification_apply_internal_led_layer
	add	r3, r4, #30
	mov	r0, r3
	movs	r1, #0
	str	r3, [sp, #20]
	bl	notification_apply_internal_led_layer
	ldr	r0, .L175+40
	mov	r1, r4
	bl	furi_record_create
	mov	fp, #6
.L115:
	ldr	r0, [r4]
	mov	r2, #-1
	add	r1, sp, #44
	bl	furi_message_queue_get
	cbz	r0, .L45
.L174:
	mov	ip, #2
	.syntax unified
	sukima424:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	str	r6, [sp]
	movs	r3, #22
	movs	r2, #24
	add	r1, r4, #40
	ldr	r0, .L175+44
	bl	saved_struct_load
	mov	r0, r4
	bl	notification_apply_lcd_contrast
	b	.L44
.L45:
	ldrb	r5, [sp, #48]	@ zero_extendqisi2
	cmp	r5, #3
	bhi	.L46
	tbh	[pc, r5, lsl #1]
.L48:
	.2byte	(.L51-.L48)/2
	.2byte	(.L50-.L48)/2
	.2byte	(.L49-.L48)/2
	.2byte	(.L47-.L48)/2
	.p2align 1
.L51:
	ldr	r3, [sp, #44]
	vldr.32	s17, [r4, #52]
	ldr	r6, [r3]
	ldr	r3, .L175+48
	vldr.32	s16, [r4, #44]
	ldrh	r2, [r3]	@ unaligned
	ldrb	r3, [r3, #2]	@ zero_extendqisi2
	strb	r3, [sp, #42]
	movs	r7, #0
	strd	r7, r7, [sp, #28]
	ldrb	r3, [r4, #61]	@ zero_extendqisi2
	strh	r2, [sp, #40]	@ unaligned
	str	r3, [sp, #24]
	mov	r9, #1
	mov	r10, r7
.L52:
	cmp	r6, #0
	bne	.L95
	cmp	r7, #0
	beq	.L96
	mov	r0, r4
	bl	notification_is_any_led_layer_internal_and_not_empty
	add	r1, sp, #40
	mov	r6, r0
	mov	r0, r4
	bl	notification_apply_notification_leds
	orr	r5, r5, #7
	cmp	r6, #0
	beq	.L96
	cmp	r9, #0
	beq	.L46
	mov	r0, r4
	ldr	r1, .L175+52
	bl	notification_apply_notification_leds
	movs	r0, #100
	bl	furi_delay_ms
.L99:
	lsls	r3, r5, #25
	bpl	.L101
	bl	furi_hal_light_blink_stop
.L101:
	lsls	r7, r5, #31
	bpl	.L102
	ldr	r0, [sp, #12]
	bl	notification_reset_notification_led_layer
.L102:
	lsls	r6, r5, #30
	bpl	.L103
	ldr	r0, [sp, #16]
	bl	notification_reset_notification_led_layer
.L103:
	lsls	r0, r5, #29
	bpl	.L104
	ldr	r0, [sp, #20]
	bl	notification_reset_notification_led_layer
.L104:
	lsls	r1, r5, #28
	bpl	.L105
	movs	r0, #0
	bl	furi_hal_vibro_on
.L105:
	lsls	r2, r5, #27
	bpl	.L106
	bl	notification_sound_off
.L106:
	lsls	r3, r5, #26
	bpl	.L46
	vldr.32	s1, [r4, #44]
	vmov.f32	s0, s16
	bl	float_is_equal
	cbnz	r0, .L107
	vldr.32	s15, [r4, #44]
	vldr.32	s14, .L175+56
	vmul.f32	s15, s15, s14
	movs	r0, #8
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #24]	@ int
	ldrb	r1, [sp, #24]	@ zero_extendqisi2
	bl	furi_hal_light_set
.L107:
	vldr.32	s15, [r4, #56]	@ int
	ldr	r5, [r4, #8]
	vcvt.f32.u32	s16, s15
	bl	furi_kernel_get_tick_frequency
	vmov	s15, r0	@ int
	vldr.32	s13, .L175+60
	vcvt.f32.u32	s15, s15
	mov	r0, r5
	vdiv.f32	s14, s13, s15
	vdiv.f32	s15, s16, s14
	vcvt.u32.f32	s15, s15
	vmov	r1, s15	@ int
	bl	furi_timer_start
	b	.L46
.L95:
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #18
	bhi	.L60
	tbh	[pc, r3, lsl #1]
.L55:
	.2byte	(.L73-.L55)/2
	.2byte	(.L72-.L55)/2
	.2byte	(.L71-.L55)/2
	.2byte	(.L70-.L55)/2
	.2byte	(.L69-.L55)/2
	.2byte	(.L68-.L55)/2
	.2byte	(.L67-.L55)/2
	.2byte	(.L66-.L55)/2
	.2byte	(.L65-.L55)/2
	.2byte	(.L64-.L55)/2
	.2byte	(.L63-.L55)/2
	.2byte	(.L62-.L55)/2
	.2byte	(.L61-.L55)/2
	.2byte	(.L117-.L55)/2
	.2byte	(.L59-.L55)/2
	.2byte	(.L58-.L55)/2
	.2byte	(.L57-.L55)/2
	.2byte	(.L56-.L55)/2
	.2byte	(.L54-.L55)/2
	.p2align 1
.L56:
	ldrb	r3, [r4, #19]	@ zero_extendqisi2
	strb	r3, [sp, #40]
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	strb	r3, [sp, #41]
	ldrb	r3, [r4, #31]	@ zero_extendqisi2
	strb	r3, [sp, #42]
	orr	r5, r5, #7
.L170:
	movs	r7, #1
	b	.L60
.L63:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cbz	r3, .L74
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	movs	r3, #1
	vmul.f32	s15, s15, s16
	ldrb	r0, [r4, #17]	@ zero_extendqisi2
	strb	r3, [r4, #16]
	vcvt.u32.f32	s15, s15
	orr	r5, r5, #32
	vstr.32	s15, [sp, #36]	@ int
	ldrb	r1, [sp, #36]	@ zero_extendqisi2
	strb	r1, [r4, #15]
	bl	furi_hal_light_set
.L60:
	ldr	r3, [sp, #44]
	add	r10, r10, #1
	ldr	r6, [r3, r10, lsl #2]
	b	.L52
.L74:
	mov	r0, r8
	bl	notification_reset_notification_led_layer
	ldr	r0, [r4, #8]
	bl	furi_timer_is_running
	cbnz	r0, .L75
.L76:
	and	r5, r5, #223
	b	.L60
.L75:
	ldr	r0, [r4, #8]
	bl	furi_timer_stop
	b	.L76
.L176:
	.align	2
.L175:
	.word	notification_display_timer
	.word	.LC1
	.word	input_event_callback
	.word	.LC2
	.word	ascii_event_callback
	.word	sequence_display_backlight_on
	.word	.LC3
	.word	notification_storage_callback
	.word	.LC4
	.word	.LC5
	.word	.LC7
	.word	.LC6
	.word	.LANCHOR0
	.word	led_off_values
	.word	1132396544
	.word	1148846080
.L62:
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	cmp	r3, #255
	beq	.L174
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #1
	strb	r3, [r4, #36]
	bne	.L60
.L171:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	mov	r0, r8
	vmul.f32	s15, s15, s16
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #36]	@ int
	ldrb	r1, [sp, #36]	@ zero_extendqisi2
	bl	notification_apply_internal_led_layer
	b	.L60
.L61:
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	cbz	r3, .L79
	subs	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r4, #36]
	cmp	r3, #0
	bne	.L60
	b	.L171
.L79:
	ldr	r2, .L177
	ldr	r1, .L177+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L60
.L70:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	strb	r3, [sp, #40]
	strb	r3, [r4, #19]
	orr	r5, r5, #1
	b	.L170
.L69:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	strb	r3, [sp, #41]
	strb	r3, [r4, #25]
	orr	r5, r5, #2
	b	.L170
.L68:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	strb	r3, [sp, #42]
	strb	r3, [r4, #31]
	orr	r5, r5, #4
	b	.L170
.L67:
	vldr.32	s15, [r4, #48]
	vldr.32	s14, .L177+8
	ldrh	r3, [r6, #6]
	ldrh	r2, [r6, #4]
	ldrb	r0, [r6, #8]	@ zero_extendqisi2
	vmul.f32	s15, s15, s14
	orr	r5, r5, #71
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #36]	@ int
	ldrb	r1, [sp, #36]	@ zero_extendqisi2
	bl	furi_hal_light_blink_start
	b	.L170
.L65:
	ldrb	r0, [r6, #8]	@ zero_extendqisi2
	bl	furi_hal_light_blink_set_color
	b	.L170
.L66:
	and	r5, r5, #191
	bl	furi_hal_light_blink_stop
	orr	r5, r5, #7
	b	.L60
.L73:
	ldrb	r0, [r6, #4]	@ zero_extendqisi2
	cbz	r0, .L82
	ldr	r3, [sp, #24]
	cbz	r3, .L84
	movs	r0, #64
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L85
	ldr	r3, [sp, #28]
	cbz	r3, .L84
.L85:
	movs	r0, #1
.L82:
	bl	furi_hal_vibro_on
.L84:
	orr	r5, r5, #8
	b	.L60
.L72:
	movs	r0, #64
	vldr.32	s18, [r6, #4]
	vldr.32	s19, [r6, #8]
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L87
	ldr	r3, [sp, #32]
	cbz	r3, .L172
.L87:
	bl	furi_hal_speaker_is_mine
	cbz	r0, .L89
.L90:
	vmul.f32	s1, s19, s17
	vmov.f32	s0, s18
	bl	furi_hal_speaker_start
.L172:
	orr	r5, r5, #16
	b	.L60
.L89:
	movs	r0, #30
	bl	furi_hal_speaker_acquire
	cmp	r0, #0
	bne	.L90
	b	.L172
.L71:
	bl	notification_sound_off
	b	.L172
.L64:
	cbz	r7, .L92
	mov	r0, r4
	bl	notification_is_any_led_layer_internal_and_not_empty
	cbz	r0, .L93
	mov	r0, r4
	ldr	r1, .L177+12
	bl	notification_apply_notification_leds
	movs	r0, #100
	bl	furi_delay_ms
.L93:
	add	r1, sp, #40
	mov	r0, r4
	bl	notification_apply_notification_leds
	orr	r5, r5, #7
.L92:
	ldr	r0, [r6, #4]
	bl	furi_delay_ms
	movs	r7, #0
	b	.L60
.L59:
	movs	r3, #1
	vldr.32	s17, [r6, #4]
	str	r3, [sp, #32]
	b	.L60
.L58:
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	str	r3, [sp, #24]
	movs	r3, #1
	str	r3, [sp, #28]
	b	.L60
.L57:
	vldr.32	s16, [r6, #12]
	b	.L60
.L54:
	mov	r0, r4
	bl	notification_apply_lcd_contrast
	b	.L60
.L117:
	mov	r9, #0
	b	.L60
.L96:
	cmp	r9, #0
	bne	.L99
.L46:
	ldr	r0, [sp, #52]
	cmp	r0, #0
	beq	.L115
	movs	r1, #1
	bl	furi_event_flag_set
	b	.L115
.L50:
	ldr	r3, [sp, #44]
	ldr	r3, [r3]
	movs	r5, #0
	movs	r6, #18
.L108:
	cmp	r3, #0
	beq	.L46
	ldrb	r0, [r3]	@ zero_extendqisi2
	cmp	r0, #10
	beq	.L109
	bhi	.L110
	subs	r0, r0, #3
	uxtb	r0, r0
	cmp	r0, #2
	bls	.L167
.L111:
	ldr	r3, [sp, #44]
	adds	r5, r5, #1
	ldr	r3, [r3, r5, lsl #2]
	b	.L108
.L110:
	cmp	r0, #17
	bne	.L111
	movs	r7, #18
.L113:
	ldrb	r3, [r4, r7]	@ zero_extendqisi2
	vldr.32	s14, [r4, #48]
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	adds	r0, r4, r7
	vmul.f32	s15, s15, s14
	adds	r7, r7, #6
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #24]	@ int
	ldrb	r1, [sp, #24]	@ zero_extendqisi2
	bl	notification_apply_internal_led_layer
	cmp	r7, #36
	bne	.L113
	b	.L111
.L109:
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	vldr.32	s14, [r4, #44]
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	mov	r0, r8
	vmul.f32	s15, s15, s14
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #24]	@ int
	ldrb	r1, [sp, #24]	@ zero_extendqisi2
.L173:
	bl	notification_apply_internal_led_layer
	b	.L111
.L167:
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	mla	r2, fp, r0, r4
	vmov	s15, r3	@ int
	strb	r3, [r2, #18]
	vcvt.f32.s32	s15, s15
	vldr.32	s14, [r4, #48]
	vmul.f32	s15, s15, s14
	smlabb	r0, fp, r0, r6
	vcvt.u32.f32	s15, s15
	add	r0, r0, r4
	vstr.32	s15, [sp, #24]	@ int
	ldrb	r1, [sp, #24]	@ zero_extendqisi2
	b	.L173
.L49:
	movs	r3, #2
	str	r3, [sp]
	movs	r2, #24
	movs	r3, #22
	add	r1, r4, #40
	ldr	r0, .L177+16
	bl	saved_struct_save
	b	.L46
.L47:
	movs	r3, #2
	str	r3, [sp]
	movs	r2, #24
	movs	r3, #22
	add	r1, r4, #40
	ldr	r0, .L177+16
	bl	saved_struct_load
	b	.L46
.L178:
	.align	2
.L177:
	.word	.LC9
	.word	.LC5
	.word	1132396544
	.word	led_off_values
	.word	.LC6
	.size	notification_srv, .-notification_srv
	.section	.rodata.led_off_values,"a"
	.type	led_off_values, %object
	.size	led_off_values, 3
led_off_values:
	.space	3
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC8:
	.ascii	"\000\000\000"
