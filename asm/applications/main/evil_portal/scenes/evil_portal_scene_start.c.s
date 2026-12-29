@ Main firmware build of applications/main/evil_portal/scenes/evil_portal_scene_start.c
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
	.file	"evil_portal_scene_start.c"
	.text
	.section	.text.evil_portal_scene_start_var_list_change_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_start_var_list_change_callback, %function
evil_portal_scene_start_var_list_change_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	bl	variable_item_get_context
	ldr	r7, [r0, #52]
	mov	r4, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	movs	r3, #21
	mla	r7, r3, r7, r0
	ldr	r3, .L2
	add	r3, r3, r7, lsl #2
	mov	r5, r0
	ldr	r1, [r3, #4]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	ldr	r3, [r4, #52]
	adds	r3, r3, #14
	str	r5, [r4, r3, lsl #2]
	pop	{r3, r4, r5, r6, r7, pc}
.L3:
	.align	2
.L2:
	.word	items
	.size	evil_portal_scene_start_var_list_change_callback, .-evil_portal_scene_start_var_list_change_callback
	.section	.text.evil_portal_scene_start_var_list_enter_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_start_var_list_enter_callback, %function
evil_portal_scene_start_var_list_enter_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r3, r1, #14
	push	{r4}
	ldr	r4, [r0, r3, lsl #2]
	ldr	r2, .L7
	str	r1, [r0, #52]
	movs	r3, #21
	mla	r3, r3, r1, r4
	add	r3, r2, r3, lsl #2
	ldr	r3, [r3, #44]
	str	r3, [r0, #80]
	movs	r3, #1
	strh	r3, [r0, #84]	@ movhi
	movs	r3, #84
	mla	r3, r3, r1, r2
	ldrb	r3, [r3, #81]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L5
	clz	r3, r4
	lsrs	r3, r3, #5
.L6:
	strb	r3, [r0, #86]
	movs	r3, #84
	mla	r2, r3, r1, r2
	ldr	r4, [sp], #4
	ldrb	r3, [r2, #82]	@ zero_extendqisi2
	strb	r3, [r0, #87]
	movs	r1, #1
	ldr	r0, [r0, #4]
	b	view_dispatcher_send_custom_event
.L5:
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	b	.L6
.L8:
	.align	2
.L7:
	.word	items
	.size	evil_portal_scene_start_var_list_enter_callback, .-evil_portal_scene_start_var_list_enter_callback
	.section	.text.evil_portal_scene_start_on_enter,"ax",%progbits
	.align	1
	.global	evil_portal_scene_start_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_start_on_enter, %function
evil_portal_scene_start_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r7, [r0, #32]
	ldr	r1, .L12
	ldr	r6, .L12+4
	mov	r4, r0
	mov	r2, r0
	mov	r0, r7
	bl	variable_item_list_set_enter_callback
	ldr	r3, .L12+8
	add	r9, r4, #52
	movs	r5, #0
	mov	r10, r6
	mov	fp, #21
.L10:
	str	r4, [sp]
	ldrb	r2, [r6, #40]	@ zero_extendqisi2
	ldr	r1, [r6], #84
	mov	r0, r7
	bl	variable_item_list_add
	ldrb	r1, [r9, #4]!	@ zero_extendqisi2
	mov	r8, r0
	bl	variable_item_set_current_value_index
	ldr	r2, [r9]
	mla	r2, fp, r5, r2
	add	r2, r10, r2, lsl #2
	mov	r0, r8
	ldr	r1, [r2, #4]
	adds	r5, r5, #1
	bl	variable_item_set_current_value_text
	cmp	r5, #6
	ldr	r3, .L12+8
	bne	.L10
	ldr	r0, [r4, #8]
	movs	r1, #0
	bl	scene_manager_get_scene_state
	uxtb	r1, r0
	mov	r0, r7
	bl	variable_item_list_set_selected_item
	ldr	r0, [r4, #4]
	movs	r1, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	view_dispatcher_switch_to_view
.L13:
	.align	2
.L12:
	.word	evil_portal_scene_start_var_list_enter_callback
	.word	items
	.word	evil_portal_scene_start_var_list_change_callback
	.size	evil_portal_scene_start_on_enter, .-evil_portal_scene_start_on_enter
	.section	.text.evil_portal_scene_start_on_event,"ax",%progbits
	.align	1
	.global	evil_portal_scene_start_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_start_on_event, %function
evil_portal_scene_start_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r1, [sp]	@ zero_extendqisi2
	mov	r4, r0
	mov	r5, r2
	cbnz	r1, .L15
	cmp	r2, #3
	bne	.L16
	ldr	r2, [r0, #52]
	ldr	r0, [r0, #8]
	bl	scene_manager_set_scene_state
	movs	r1, #2
.L21:
	ldr	r0, [r4, #8]
	bl	scene_manager_next_scene
	b	.L17
.L16:
	cmp	r2, #2
	bne	.L18
	ldr	r2, [r0, #52]
	ldr	r0, [r0, #8]
	bl	scene_manager_set_scene_state
.L17:
	movs	r0, #1
.L19:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L18:
	cmp	r2, #1
	bne	.L17
	ldr	r2, [r0, #52]
	ldr	r0, [r0, #8]
	bl	scene_manager_set_scene_state
	mov	r1, r5
	b	.L21
.L15:
	cmp	r1, #2
	bne	.L20
	ldr	r0, [r0, #32]
	bl	variable_item_list_get_selected_item_index
	str	r0, [r4, #52]
	b	.L17
.L20:
	movs	r0, #0
	b	.L19
	.size	evil_portal_scene_start_on_event, .-evil_portal_scene_start_on_event
	.global	items
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Scan & Start\000"
.LC1:
	.ascii	"\000"
.LC2:
	.ascii	"scanstart\000"
.LC3:
	.ascii	"Stop portal\000"
.LC4:
	.ascii	"reset\000"
.LC5:
	.ascii	"Save logs\000"
.LC6:
	.ascii	"savelogs\000"
.LC7:
	.ascii	"Set AP name\000"
.LC8:
	.ascii	"setapname\000"
.LC9:
	.ascii	"Select HTML\000"
.LC10:
	.ascii	"selecthtml\000"
.LC11:
	.ascii	"Help\000"
.LC12:
	.ascii	"help\000"
	.section	.rodata.items,"a"
	.align	2
	.type	items, %object
	.size	items, 504
items:
	.word	.LC0
	.word	.LC1
	.space	32
	.word	1
	.word	.LC2
	.space	32
	.byte	0
	.byte	0
	.byte	1
	.space	1
	.word	.LC3
	.word	.LC1
	.space	32
	.word	1
	.word	.LC4
	.space	32
	.byte	0
	.byte	1
	.byte	1
	.space	1
	.word	.LC5
	.word	.LC1
	.space	32
	.word	1
	.word	.LC6
	.space	32
	.byte	0
	.byte	1
	.byte	1
	.space	1
	.word	.LC7
	.word	.LC1
	.space	32
	.word	1
	.word	.LC8
	.space	32
	.byte	0
	.byte	1
	.byte	1
	.space	1
	.word	.LC9
	.word	.LC1
	.space	32
	.word	1
	.word	.LC10
	.space	32
	.byte	0
	.byte	1
	.byte	1
	.space	1
	.word	.LC11
	.word	.LC1
	.space	32
	.word	1
	.word	.LC12
	.space	32
	.byte	0
	.byte	1
	.byte	1
	.space	1
