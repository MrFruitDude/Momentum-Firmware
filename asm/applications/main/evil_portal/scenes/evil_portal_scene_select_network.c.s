@ Main firmware build of applications/main/evil_portal/scenes/evil_portal_scene_select_network.c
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
	.file	"evil_portal_scene_select_network.c"
	.text
	.section	.rodata.evil_portal_scene_select_network_enter_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"sethtml\000"
	.section	.text.evil_portal_scene_select_network_enter_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_select_network_enter_callback, %function
evil_portal_scene_select_network_enter_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #1424]	@ zero_extendqisi2
	cmp	r3, r1
	mov	r4, r0
	bls	.L2
	movs	r3, #44
	mla	r1, r3, r1, r0
	movs	r2, #129
	add	r1, r1, #368
	adds	r0, r0, #96
	bl	strlcpy
	mov	r0, r4
	bl	evil_portal_write_ap_name
.L2:
	ldr	r3, .L3
	str	r3, [r4, #80]
	ldr	r3, .L3+4
	ldr	r0, [r4, #4]
	str	r3, [r4, #84]
	movs	r1, #1
	pop	{r4, lr}
	b	view_dispatcher_send_custom_event
.L4:
	.align	2
.L3:
	.word	.LC0
	.word	16777217
	.size	evil_portal_scene_select_network_enter_callback, .-evil_portal_scene_select_network_enter_callback
	.section	.rodata.evil_portal_scene_select_network_on_enter.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Choose WiFi network\000"
.LC2:
	.ascii	"%d dBm\000"
	.section	.text.evil_portal_scene_select_network_on_enter,"ax",%progbits
	.align	1
	.global	evil_portal_scene_select_network_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_select_network_on_enter, %function
evil_portal_scene_select_network_on_enter:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, [r0, #32]
	ldr	r9, .L8+8
	sub	sp, sp, #24
	mov	r4, r0
	mov	r0, r6
	bl	variable_item_list_reset
	ldr	r1, .L8
	mov	r0, r6
	bl	variable_item_list_set_header
	ldr	r1, .L8+4
	mov	r2, r4
	mov	r0, r6
	bl	variable_item_list_set_enter_callback
	movs	r7, #0
	mov	r8, #44
.L6:
	ldrb	r3, [r4, #1424]	@ zero_extendqisi2
	uxtb	r5, r7
	cmp	r3, r5
	bhi	.L7
	mov	r0, r6
	movs	r1, #0
	bl	variable_item_list_set_selected_item
	ldr	r0, [r4, #4]
	movs	r1, #0
	bl	view_dispatcher_switch_to_view
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L7:
	mul	r5, r8, r5
	add	r1, r5, #368
	movs	r3, #0
	movs	r2, #1
	add	r1, r1, r4
	str	r4, [sp]
	mov	r0, r6
	bl	variable_item_list_add
	add	r5, r5, r4
	mov	r10, r0
	ldr	r3, [r5, #404]
	mov	r2, r9
	movs	r1, #16
	add	r0, sp, #8
	bl	snprintf
	add	r1, sp, #8
	mov	r0, r10
	bl	variable_item_set_current_value_text
	adds	r7, r7, #1
	b	.L6
.L9:
	.align	2
.L8:
	.word	.LC1
	.word	evil_portal_scene_select_network_enter_callback
	.word	.LC2
	.size	evil_portal_scene_select_network_on_enter, .-evil_portal_scene_select_network_on_enter
	.section	.text.evil_portal_scene_select_network_on_event,"ax",%progbits
	.align	1
	.global	evil_portal_scene_select_network_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_select_network_on_event, %function
evil_portal_scene_select_network_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r3, [sp]	@ zero_extendqisi2
	cbnz	r3, .L11
	cmp	r2, #1
	mov	r1, r2
	bne	.L15
	ldr	r0, [r0, #8]
	bl	scene_manager_next_scene
.L13:
	movs	r0, #1
.L12:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L11:
	cmp	r3, #1
	bne	.L15
	movs	r1, #0
	ldr	r0, [r0, #8]
	bl	scene_manager_search_and_switch_to_previous_scene
	b	.L13
.L15:
	movs	r0, #0
	b	.L12
	.size	evil_portal_scene_select_network_on_event, .-evil_portal_scene_select_network_on_event
