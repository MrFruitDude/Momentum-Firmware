@ Main firmware build of applications/main/subghz/scenes/subghz_scene_start.c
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
	.file	"subghz_scene_start.c"
	.text
	.section	.text.subghz_scene_start_submenu_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_start_submenu_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_start_submenu_callback, %function
subghz_scene_start_submenu_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_start_submenu_callback, .-subghz_scene_start_submenu_callback
	.section	.rodata.subghz_scene_start_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Read\000"
.LC1:
	.ascii	"Read RAW\000"
.LC2:
	.ascii	"Saved\000"
.LC3:
	.ascii	"Add Manually\000"
.LC4:
	.ascii	"Add Manually [Advanced]\000"
.LC5:
	.ascii	"Frequency Analyzer\000"
.LC6:
	.ascii	"Radio Settings\000"
	.section	.text.subghz_scene_start_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_start_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_start_on_enter, %function
subghz_scene_start_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldrb	r3, [r0, #116]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L3
	movs	r3, #1
	strb	r3, [r0, #116]
.L3:
	str	r4, [sp]
	ldr	r0, [r4, #20]
	ldr	r3, .L4
	ldr	r1, .L4+4
	movs	r2, #10
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r0, [r4, #20]
	ldr	r3, .L4
	ldr	r1, .L4+8
	movs	r2, #15
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r0, [r4, #20]
	ldr	r3, .L4
	ldr	r1, .L4+12
	movs	r2, #11
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r0, [r4, #20]
	ldr	r3, .L4
	ldr	r1, .L4+16
	movs	r2, #12
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r0, [r4, #20]
	ldr	r3, .L4
	ldr	r1, .L4+20
	movs	r2, #13
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r0, [r4, #20]
	ldr	r3, .L4
	ldr	r1, .L4+24
	movs	r2, #14
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r3, .L4
	ldr	r0, [r4, #20]
	ldr	r1, .L4+28
	movs	r2, #16
	bl	submenu_add_item
	ldr	r0, [r4, #12]
	ldr	r5, [r4, #20]
	movs	r1, #0
	bl	scene_manager_get_scene_state
	mov	r1, r0
	mov	r0, r5
	bl	submenu_set_selected_item
	ldr	r0, [r4, #16]
	movs	r1, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L5:
	.align	2
.L4:
	.word	subghz_scene_start_submenu_callback
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	subghz_scene_start_on_enter, .-subghz_scene_start_on_enter
	.section	.rodata.subghz_scene_start_on_event.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"AddManuallyAdvanced\000"
.LC8:
	.ascii	"AddManually\000"
.LC9:
	.ascii	"loader\000"
.LC10:
	.ascii	"/ext/apps/assets/subghz_add_manually.fap\000"
	.section	.text.subghz_scene_start_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_start_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_start_on_event, %function
subghz_scene_start_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r6, [sp]	@ zero_extendqisi2
	cmp	r6, #1
	mov	r4, r0
	mov	r5, r2
	bne	.L7
.L24:
	ldr	r0, [r4, #12]
	bl	scene_manager_stop
	ldr	r0, [r4, #16]
	bl	view_dispatcher_stop
	b	.L8
.L7:
	cbnz	r6, .L9
	ldr	r0, [r0, #12]
	mov	r1, r6
	bl	scene_manager_set_scene_state
	cmp	r5, #15
	bne	.L10
	mov	r1, r6
	mov	r0, r4
	bl	subghz_rx_key_state_set
	movs	r1, #11
.L25:
	ldr	r0, [r4, #12]
	bl	scene_manager_next_scene
.L8:
	movs	r0, #1
.L11:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L10:
	sub	r3, r5, #10
	cmp	r3, #6
	bhi	.L9
	tbb	[pc, r3]
.L13:
	.byte	(.L17-.L13)/2
	.byte	(.L16-.L13)/2
	.byte	(.L15-.L13)/2
	.byte	(.L15-.L13)/2
	.byte	(.L14-.L13)/2
	.byte	(.L9-.L13)/2
	.byte	(.L12-.L13)/2
	.p2align 1
.L9:
	movs	r0, #0
	b	.L11
.L17:
	movs	r1, #0
	mov	r0, r4
	bl	subghz_rx_key_state_set
	movs	r1, #1
	b	.L25
.L16:
	movs	r1, #4
	b	.L25
.L15:
	ldr	r3, .L26
	ldr	r7, .L26+4
	cmp	r5, #13
	it	eq
	moveq	r7, r3
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, .L26+8
	bl	furi_record_open
	mov	r1, r5
	mov	r6, r0
	bl	loader_get_application_launch_path
	cbnz	r0, .L19
	mov	ip, #2
	.syntax unified
	sukima192:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	ldr	r1, .L26+12
	movs	r3, #2
	mov	r2, r7
	mov	r0, r6
	bl	loader_enqueue_launch
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r3, #2
	mov	r1, r0
	mov	r2, r7
	mov	r0, r6
	bl	loader_enqueue_launch
	ldr	r0, .L26+8
	bl	furi_record_close
	mov	r0, r5
	bl	furi_string_free
.L20:
	ldr	r0, [r4, #12]
	bl	scene_manager_previous_scene
	cmp	r0, #0
	bne	.L20
	b	.L24
.L14:
	ldr	r0, [r4, #12]
	movs	r1, #9
	bl	scene_manager_next_scene
	movs	r0, #5
	bl	dolphin_deed
	b	.L8
.L12:
	movs	r1, #10
	b	.L25
.L27:
	.align	2
.L26:
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.size	subghz_scene_start_on_event, .-subghz_scene_start_on_event
