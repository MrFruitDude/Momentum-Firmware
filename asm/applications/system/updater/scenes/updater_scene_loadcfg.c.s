@ Main firmware build of applications/system/updater/scenes/updater_scene_loadcfg.c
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
	.file	"updater_scene_loadcfg.c"
	.text
	.section	.text.updater_scene_loadcfg_apply_callback,"ax",%progbits
	.align	1
	.global	updater_scene_loadcfg_apply_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_loadcfg_apply_callback, %function
updater_scene_loadcfg_apply_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #2
	bne	.L1
	cmp	r0, #2
	bne	.L3
	movs	r1, #1
.L4:
	ldr	r0, [r2, #12]
	b	view_dispatcher_send_custom_event
.L3:
	cbnz	r0, .L1
	movs	r1, #3
	b	.L4
.L1:
	bx	lr
	.size	updater_scene_loadcfg_apply_callback, .-updater_scene_loadcfg_apply_callback
	.section	.rodata.updater_scene_loadcfg_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Update\000"
.LC1:
	.ascii	"Install\000"
.LC2:
	.ascii	"Invalid manifest\000"
.LC3:
	.ascii	"Cancel\000"
	.section	.text.updater_scene_loadcfg_on_enter,"ax",%progbits
	.align	1
	.global	updater_scene_loadcfg_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_loadcfg_on_enter, %function
updater_scene_loadcfg_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	mov	r4, r0
	bl	update_manifest_alloc
	mov	r5, r0
	str	r0, [r4, #24]
	ldr	r0, [r4, #40]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	update_manifest_init
	cmp	r0, #0
	beq	.L6
	ldr	r3, .L8
	str	r3, [sp, #8]
	movs	r6, #4
	movs	r3, #0
	strd	r6, r3, [sp]
	movs	r2, #12
	mov	r3, r6
	movs	r1, #64
	ldr	r0, [r4, #36]
	bl	widget_add_string_element
	ldr	r0, [r5, #4]
	ldr	r7, [r4, #36]
	bl	furi_string_get_cstr
	movs	r3, #1
	strd	r0, r3, [sp, #12]
	movs	r3, #32
	str	r3, [sp]
	movs	r2, #20
	movs	r3, #118
	movs	r1, #5
	strd	r6, r6, [sp, #4]
	mov	r0, r7
	bl	widget_add_text_box_element
	str	r4, [sp]
	ldr	r3, .L8+4
	ldr	r2, .L8+8
	ldr	r0, [r4, #36]
	movs	r1, #2
	bl	widget_add_button_element
.L7:
	str	r4, [sp]
	ldr	r0, [r4, #36]
	ldr	r3, .L8+4
	ldr	r2, .L8+12
	movs	r1, #0
	bl	widget_add_button_element
	ldr	r0, [r4, #12]
	movs	r1, #1
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	view_dispatcher_switch_to_view
.L6:
	ldr	r3, .L8+16
	strd	r0, r3, [sp, #4]
	movs	r3, #4
	str	r3, [sp]
	ldr	r0, [r4, #36]
	movs	r2, #24
	movs	r1, #64
	bl	widget_add_string_element
	b	.L7
.L9:
	.align	2
.L8:
	.word	.LC0
	.word	updater_scene_loadcfg_apply_callback
	.word	.LC1
	.word	.LC3
	.word	.LC2
	.size	updater_scene_loadcfg_on_enter, .-updater_scene_loadcfg_on_enter
	.section	.text.updater_scene_loadcfg_on_event,"ax",%progbits
	.align	1
	.global	updater_scene_loadcfg_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_loadcfg_on_event, %function
updater_scene_loadcfg_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r4, r0
	ldrb	r0, [sp]	@ zero_extendqisi2
	cmp	r0, #1
	bne	.L11
.L15:
	ldr	r0, [r4, #12]
	bl	view_dispatcher_stop
	b	.L12
.L11:
	cbnz	r0, .L17
	ldr	r3, [sp, #4]
	cmp	r3, #1
	beq	.L14
	cmp	r3, #3
	beq	.L15
.L13:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L14:
	ldr	r0, [r4, #40]
	bl	furi_string_get_cstr
	bl	update_operation_prepare
	strb	r0, [r4, #28]
	cbnz	r0, .L16
	bl	furi_hal_power_reset
.L16:
	ldr	r0, [r4, #8]
	movs	r1, #2
	bl	scene_manager_next_scene
.L12:
	movs	r0, #1
	b	.L13
.L17:
	movs	r0, #0
	b	.L13
	.size	updater_scene_loadcfg_on_event, .-updater_scene_loadcfg_on_event
	.section	.text.updater_scene_loadcfg_on_exit,"ax",%progbits
	.align	1
	.global	updater_scene_loadcfg_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_scene_loadcfg_on_exit, %function
updater_scene_loadcfg_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #36]
	bl	widget_reset
	ldr	r0, [r4, #24]
	cbz	r0, .L18
	pop	{r4, lr}
	b	update_manifest_free
.L18:
	pop	{r4, pc}
	.size	updater_scene_loadcfg_on_exit, .-updater_scene_loadcfg_on_exit
