@ Main firmware build of applications/system/updater/scenes/updater_scene_error.c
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
	.file	"updater_scene_error.c"
	.text
	.section	.text.updater_scene_error_callback,"ax",%progbits
	.align	1
	.global	updater_scene_error_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_error_callback, %function
updater_scene_error_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #2
	bne	.L1
	cbnz	r0, .L1
	ldr	r0, [r2, #12]
	movs	r1, #3
	b	view_dispatcher_send_custom_event
.L1:
	bx	lr
	.size	updater_scene_error_callback, .-updater_scene_error_callback
	.section	.rodata.updater_scene_error_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Exit\000"
.LC1:
	.ascii	"Error\000"
	.section	.text.updater_scene_error_on_enter,"ax",%progbits
	.align	1
	.global	updater_scene_error_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_error_on_enter, %function
updater_scene_error_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r4, r0
	str	r0, [sp]
	movs	r5, #4
	movs	r6, #0
	ldr	r3, .L4
	ldr	r2, .L4+4
	ldr	r0, [r0, #36]
	movs	r1, #0
	bl	widget_add_button_element
	strd	r5, r6, [sp]
	ldr	r3, .L4+8
	str	r3, [sp, #8]
	ldr	r0, [r4, #36]
	mov	r3, r5
	movs	r2, #13
	movs	r1, #64
	bl	widget_add_string_multiline_element
	ldrb	r0, [r4, #28]	@ zero_extendqisi2
	ldr	r7, [r4, #36]
	bl	update_operation_describe_preparation_result
	str	r5, [sp]
	strd	r6, r0, [sp, #4]
	mov	r3, r5
	mov	r0, r7
	movs	r2, #33
	movs	r1, #64
	bl	widget_add_string_multiline_element
	ldr	r0, [r4, #12]
	movs	r1, #1
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	view_dispatcher_switch_to_view
.L5:
	.align	2
.L4:
	.word	updater_scene_error_callback
	.word	.LC0
	.word	.LC1
	.size	updater_scene_error_on_enter, .-updater_scene_error_on_enter
	.section	.text.updater_scene_error_on_event,"ax",%progbits
	.align	1
	.global	updater_scene_error_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_error_on_event, %function
updater_scene_error_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r0
	add	r0, sp, #8
	stmdb	r0, {r1, r2}
	ldrb	r0, [sp]	@ zero_extendqisi2
	cmp	r0, #1
	bne	.L7
.L12:
	ldr	r0, [r3, #12]
	bl	view_dispatcher_stop
	movs	r0, #1
	b	.L9
.L7:
	cbnz	r0, .L10
	ldr	r2, [sp, #4]
	cmp	r2, #3
	beq	.L12
.L9:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L10:
	movs	r0, #0
	b	.L9
	.size	updater_scene_error_on_event, .-updater_scene_error_on_event
	.section	.text.updater_scene_error_on_exit,"ax",%progbits
	.align	1
	.global	updater_scene_error_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_error_on_exit, %function
updater_scene_error_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #36]
	bl	widget_reset
	ldr	r0, [r4, #24]
	cbz	r0, .L13
	pop	{r4, lr}
	b	update_manifest_free
.L13:
	pop	{r4, pc}
	.size	updater_scene_error_on_exit, .-updater_scene_error_on_exit
@ The same code is also used as:
	.global	updater_scene_loadcfg_on_exit
	.thumb_set	updater_scene_loadcfg_on_exit, updater_scene_error_on_exit
