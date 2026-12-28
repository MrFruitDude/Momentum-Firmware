@ Main firmware build of applications/system/updater/scenes/updater_scene_main.c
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
	.file	"updater_scene_main.c"
	.text
	.section	.text.sd_mount_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_mount_callback, %function
sd_mount_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0]	@ zero_extendqisi2
	mov	r3, r1
	cbz	r2, .L2
	cmp	r2, #1
	beq	.L3
	bx	lr
.L2:
	movs	r1, #1
.L6:
	ldr	r0, [r3, #12]
	b	view_dispatcher_send_custom_event
.L3:
	movs	r1, #4
	b	.L6
	.size	sd_mount_callback, .-sd_mount_callback
	.section	.text.updater_scene_main_on_enter,"ax",%progbits
	.align	1
	.global	updater_scene_main_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_main_on_enter, %function
updater_scene_main_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r1, .L9
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	notification_message
	ldrd	r0, r5, [r4, #16]
	bl	storage_get_pubsub
	ldr	r1, .L9+4
	mov	r2, r4
	bl	furi_pubsub_subscribe
	mov	r1, r0
	mov	r0, r5
	bl	updater_main_set_storage_pubsub
	ldr	r0, [r4, #16]
	bl	storage_sd_status
	cbnz	r0, .L8
	ldr	r0, [r4, #12]
	movs	r1, #1
	bl	view_dispatcher_send_custom_event
.L8:
	ldr	r1, [r4, #12]
	mov	r0, r5
	bl	updater_main_set_view_dispatcher
	ldr	r0, [r4, #12]
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L10:
	.align	2
.L9:
	.word	sequence_display_backlight_enforce_on
	.word	sd_mount_callback
	.size	updater_scene_main_on_enter, .-updater_scene_main_on_enter
	.section	.text.updater_scene_main_on_event,"ax",%progbits
	.align	1
	.global	updater_scene_main_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_main_on_event, %function
updater_scene_main_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r3, [sp]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r4, r0
	bne	.L12
	ldr	r0, [r0, #32]
	bl	update_task_is_running
	cbnz	r0, .L13
	ldr	r3, [r4, #44]
	adds	r2, r3, #1
	str	r2, [r4, #44]
	ldr	r2, .L27
	cmp	r3, r2
	ble	.L18
.L23:
	bl	update_operation_disarm
	bl	furi_hal_power_reset
.L13:
	movs	r3, #0
	str	r3, [r4, #44]
.L18:
	movs	r0, #0
.L15:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L12:
	cmp	r3, #0
	bne	.L18
	ldr	r3, [sp, #4]
	cmp	r3, #2
	bhi	.L16
	cmp	r3, #0
	beq	.L18
	ldr	r0, [r0, #32]
	bl	update_task_is_running
	cbnz	r0, .L21
	ldr	r0, [r4, #32]
	bl	update_task_get_state
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #17
	beq	.L21
	ldr	r0, [r4, #32]
	bl	update_task_start
.L21:
	movs	r0, #1
	b	.L15
.L16:
	cmp	r3, #3
	bne	.L18
	ldr	r0, [r0, #32]
	bl	update_task_is_running
	cmp	r0, #0
	bne	.L21
	b	.L23
.L28:
	.align	2
.L27:
	.word	4294966
	.size	updater_scene_main_on_event, .-updater_scene_main_on_event
	.section	.text.updater_scene_main_on_exit,"ax",%progbits
	.align	1
	.global	updater_scene_main_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_main_on_exit, %function
updater_scene_main_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r1, .L30
	ldr	r0, [r0, #4]
	bl	notification_message
	ldr	r0, [r4, #16]
	bl	storage_get_pubsub
	mov	r5, r0
	ldr	r0, [r4, #20]
	bl	updater_main_get_storage_pubsub
	mov	r1, r0
	mov	r0, r5
	bl	furi_pubsub_unsubscribe
	movs	r2, #0
	ldr	r0, [r4, #8]
	mov	r1, r2
	pop	{r3, r4, r5, lr}
	b	scene_manager_set_scene_state
.L31:
	.align	2
.L30:
	.word	sequence_display_backlight_enforce_auto
	.size	updater_scene_main_on_exit, .-updater_scene_main_on_exit
