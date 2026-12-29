@ Main firmware build of applications/services/power/power_service/power_api.c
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
	.file	"power_api.c"
	.text
	.section	.text.power_off,"ax",%progbits
	.align	1
	.global	power_off
	.syntax unified
	.thumb
	.thumb_func
	.type	power_off, %function
power_off:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L2
.L4:
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r3, #0
	ldr	r0, [r0, #12]
	str	r3, [sp, #12]
	mov	r2, #-1
	add	r1, sp, #4
	strd	r3, r3, [sp, #4]
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L4
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	power_off, .-power_off
	.section	.text.power_reboot,"ax",%progbits
	.align	1
	.global	power_reboot
	.syntax unified
	.thumb
	.thumb_func
	.type	power_reboot, %function
power_reboot:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #0
	strd	r3, r3, [sp, #4]
	str	r3, [sp, #12]
	strb	r1, [sp, #8]
	movs	r3, #1
	ldr	r0, [r0, #12]
	strb	r3, [sp, #4]
	mov	r2, #-1
	add	r1, sp, #4
	bl	furi_message_queue_put
	cbz	r0, .L5
	mov	ip, #2
	.syntax unified
	sukima58:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	power_reboot, .-power_reboot
	.section	.text.power_get_info,"ax",%progbits
	.align	1
	.global	power_get_info
	.syntax unified
	.thumb
	.thumb_func
	.type	power_get_info, %function
power_get_info:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	cbnz	r0, .L8
.L11:
	mov	ip, #2
	.syntax unified
	sukima82:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	cmp	r1, #0
	beq	.L11
	movs	r5, #2
	str	r1, [sp, #8]
	strb	r5, [sp, #4]
	bl	furi_event_flag_alloc
	mov	r2, #-1
	str	r0, [sp, #12]
	add	r1, sp, #4
	ldr	r0, [r4, #12]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L11
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	power_get_info, .-power_get_info
	.section	.text.power_get_pubsub,"ax",%progbits
	.align	1
	.global	power_get_pubsub
	.syntax unified
	.thumb
	.thumb_func
	.type	power_get_pubsub, %function
power_get_pubsub:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L13
	mov	ip, #2
	.syntax unified
	sukima127:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	ldr	r0, [r0, #4]
	pop	{r3, pc}
	.size	power_get_pubsub, .-power_get_pubsub
	.section	.text.power_is_battery_healthy,"ax",%progbits
	.align	1
	.global	power_is_battery_healthy
	.syntax unified
	.thumb
	.thumb_func
	.type	power_is_battery_healthy, %function
power_is_battery_healthy:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	cbnz	r0, .L15
.L17:
	mov	ip, #2
	.syntax unified
	sukima150:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	movs	r3, #0
	strb	r3, [sp, #3]
	movs	r3, #3
	strb	r3, [sp, #4]
	add	r3, sp, r3
	str	r3, [sp, #8]
	bl	furi_event_flag_alloc
	mov	r2, #-1
	str	r0, [sp, #12]
	add	r1, sp, #4
	ldr	r0, [r4, #12]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L17
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	power_is_battery_healthy, .-power_is_battery_healthy
	.section	.text.power_enable_low_battery_level_notification,"ax",%progbits
	.align	1
	.global	power_enable_low_battery_level_notification
	.syntax unified
	.thumb
	.thumb_func
	.type	power_enable_low_battery_level_notification, %function
power_enable_low_battery_level_notification:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	strb	r1, [sp, #7]
	cbnz	r0, .L19
.L21:
	mov	ip, #2
	.syntax unified
	sukima201:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	movs	r3, #0
	str	r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #4
	strb	r3, [sp, #12]
	ldr	r0, [r0, #12]
	add	r3, sp, #7
	mov	r2, #-1
	add	r1, sp, #12
	str	r3, [sp, #16]
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L21
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	power_enable_low_battery_level_notification, .-power_enable_low_battery_level_notification
	.section	.text.power_enable_otg,"ax",%progbits
	.align	1
	.global	power_enable_otg
	.syntax unified
	.thumb
	.thumb_func
	.type	power_enable_otg, %function
power_enable_otg:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	mov	r4, r0
	strb	r1, [sp, #7]
	cbnz	r0, .L23
.L25:
	mov	ip, #2
	.syntax unified
	sukima243:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	movs	r3, #5
	strb	r3, [sp, #12]
	add	r3, sp, #7
	str	r3, [sp, #16]
	bl	furi_event_flag_alloc
	mov	r2, #-1
	str	r0, [sp, #20]
	add	r1, sp, #12
	ldr	r0, [r4, #12]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L25
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #20]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #20]
	bl	furi_event_flag_free
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	power_enable_otg, .-power_enable_otg
	.section	.text.power_is_otg_enabled,"ax",%progbits
	.align	1
	.global	power_is_otg_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	power_is_otg_enabled, %function
power_is_otg_enabled:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima286:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	ldrb	r0, [r0, #82]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	power_is_otg_enabled, .-power_is_otg_enabled
	.section	.text.power_api_get_settings,"ax",%progbits
	.align	1
	.global	power_api_get_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	power_api_get_settings, %function
power_api_get_settings:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #6
	mov	r4, r0
	strb	r3, [sp, #4]
	str	r1, [sp, #8]
	bl	furi_event_flag_alloc
	mov	r2, #-1
	str	r0, [sp, #12]
	add	r1, sp, #4
	ldr	r0, [r4, #12]
	bl	furi_message_queue_put
	mov	r2, r0
	cbz	r0, .L29
	mov	ip, #2
	.syntax unified
	sukima322:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	power_api_get_settings, .-power_api_get_settings
	.section	.text.power_api_set_settings,"ax",%progbits
	.align	1
	.global	power_api_set_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	power_api_set_settings, %function
power_api_set_settings:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #7
	mov	r4, r0
	strb	r3, [sp, #4]
	str	r1, [sp, #8]
	bl	furi_event_flag_alloc
	mov	r2, #-1
	str	r0, [sp, #12]
	add	r1, sp, #4
	ldr	r0, [r4, #12]
	bl	furi_message_queue_put
	mov	r2, r0
	cbz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima363:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	power_api_set_settings, .-power_api_set_settings
