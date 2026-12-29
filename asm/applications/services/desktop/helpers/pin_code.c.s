@ Main firmware build of applications/services/desktop/helpers/pin_code.c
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
	.file	"pin_code.c"
	.text
	.section	.text.desktop_pin_code_pack,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_pin_code_pack, %function
desktop_pin_code_pack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbnz	r0, .L2
.L8:
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldrb	r4, [r0, #10]	@ zero_extendqisi2
	cmp	r4, #10
	bhi	.L8
	movs	r3, #0
	mov	r1, r3
	b	.L3
.L5:
	ldrb	r2, [r0, r3]	@ zero_extendqisi2
	cmp	r2, #3
	bhi	.L8
	lsls	r5, r3, #1
	lsls	r2, r2, r5
	orrs	r1, r1, r2
	adds	r3, r3, #1
.L3:
	uxtb	r2, r3
	cmp	r4, r2
	bhi	.L5
	orr	r0, r1, r4, lsl #28
	pop	{r3, r4, r5, pc}
	.size	desktop_pin_code_pack, .-desktop_pin_code_pack
	.section	.text.desktop_pin_code_is_set,"ax",%progbits
	.align	1
	.global	desktop_pin_code_is_set
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_pin_code_is_set, %function
desktop_pin_code_is_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_rtc_get_pin_value
	lsrs	r0, r0, #28
	subs	r0, r0, #4
	cmp	r0, #6
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	pop	{r3, pc}
	.size	desktop_pin_code_is_set, .-desktop_pin_code_is_set
	.section	.text.desktop_pin_code_set,"ax",%progbits
	.align	1
	.global	desktop_pin_code_set
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_pin_code_set, %function
desktop_pin_code_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	desktop_pin_code_pack
	pop	{r3, lr}
	b	furi_hal_rtc_set_pin_value
	.size	desktop_pin_code_set, .-desktop_pin_code_set
	.section	.text.desktop_pin_code_reset,"ax",%progbits
	.align	1
	.global	desktop_pin_code_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_pin_code_reset, %function
desktop_pin_code_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	b	furi_hal_rtc_set_pin_value
	.size	desktop_pin_code_reset, .-desktop_pin_code_reset
	.section	.text.desktop_pin_code_check,"ax",%progbits
	.align	1
	.global	desktop_pin_code_check
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_pin_code_check, %function
desktop_pin_code_check:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	furi_hal_rtc_get_pin_value
	mov	r4, r0
	mov	r0, r5
	bl	desktop_pin_code_pack
	subs	r3, r4, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, r4, r5, pc}
	.size	desktop_pin_code_check, .-desktop_pin_code_check
	.section	.text.desktop_pin_code_is_equal,"ax",%progbits
	.align	1
	.global	desktop_pin_code_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_pin_code_is_equal, %function
desktop_pin_code_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L14
.L21:
	mov	ip, #2
	.syntax unified
	sukima120:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldrb	r2, [r0, #10]	@ zero_extendqisi2
	cmp	r2, #10
	bhi	.L21
	cmp	r1, #0
	beq	.L21
	ldrb	r3, [r1, #10]	@ zero_extendqisi2
	cmp	r3, #10
	bhi	.L21
	cmp	r2, r3
	bne	.L19
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
.L18:
	pop	{r3, pc}
.L19:
	movs	r0, #0
	b	.L18
	.size	desktop_pin_code_is_equal, .-desktop_pin_code_is_equal
	.section	.rodata.desktop_pin_lock_error_notify.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"notification\000"
	.section	.text.desktop_pin_lock_error_notify,"ax",%progbits
	.align	1
	.global	desktop_pin_lock_error_notify
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_pin_lock_error_notify, %function
desktop_pin_lock_error_notify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L23
	mov	r0, r4
	bl	furi_record_open
	ldr	r1, .L23+4
	bl	notification_message
	mov	r0, r4
	pop	{r4, lr}
	b	furi_record_close
.L24:
	.align	2
.L23:
	.word	.LC0
	.word	sequence_pin_fail
	.size	desktop_pin_lock_error_notify, .-desktop_pin_lock_error_notify
	.section	.text.desktop_pin_lock_get_fail_timeout,"ax",%progbits
	.align	1
	.global	desktop_pin_lock_get_fail_timeout
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_pin_lock_get_fail_timeout, %function
desktop_pin_lock_get_fail_timeout:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_rtc_get_pin_fails
	cmp	r0, #2
	bls	.L29
	movs	r2, #0
	movs	r3, #1
	subs	r0, r0, #3
.L27:
	cmp	r0, r2
	bhi	.L28
	movs	r2, #30
	mul	r0, r2, r3
.L25:
	pop	{r3, pc}
.L28:
	lsls	r3, r3, #1
	adds	r2, r2, #1
	b	.L27
.L29:
	movs	r0, #0
	b	.L25
	.size	desktop_pin_lock_get_fail_timeout, .-desktop_pin_lock_get_fail_timeout
	.section	.rodata.sequence_pin_fail,"a"
	.align	2
	.type	sequence_pin_fail, %object
	.size	sequence_pin_fail, 52
sequence_pin_fail:
	.word	message_display_backlight_on
	.word	message_red_255
	.word	message_vibro_on
	.word	message_delay_100
	.word	message_vibro_off
	.word	message_red_0
	.word	message_delay_250
	.word	message_red_255
	.word	message_vibro_on
	.word	message_delay_100
	.word	message_vibro_off
	.word	message_red_0
	.word	0
