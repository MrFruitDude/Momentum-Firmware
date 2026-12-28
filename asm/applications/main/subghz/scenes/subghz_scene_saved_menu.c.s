@ Main firmware build of applications/main/subghz/scenes/subghz_scene_saved_menu.c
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
	.file	"subghz_scene_saved_menu.c"
	.text
	.section	.text.subghz_scene_saved_menu_submenu_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_saved_menu_submenu_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_saved_menu_submenu_callback, %function
subghz_scene_saved_menu_submenu_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_saved_menu_submenu_callback, .-subghz_scene_saved_menu_submenu_callback
	.section	.rodata.subghz_scene_saved_menu_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Emulate\000"
.LC1:
	.ascii	"Rename\000"
.LC2:
	.ascii	"Delete\000"
.LC3:
	.ascii	"Geographic info\000"
.LC4:
	.ascii	"Signal Settings\000"
.LC5:
	.ascii	"Enable\012Settings >\012System >\012Debug\000"
	.section	.text.subghz_scene_saved_menu_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_saved_menu_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_saved_menu_on_enter, %function
subghz_scene_saved_menu_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r4, r0
	str	r0, [sp]
	ldr	r3, .L6
	ldr	r1, .L6+4
	ldr	r0, [r0, #20]
	movs	r2, #0
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r3, .L6
	ldr	r1, .L6+8
	ldr	r0, [r4, #20]
	movs	r2, #1
	bl	submenu_add_item
	str	r4, [sp]
	ldr	r3, .L6
	ldr	r1, .L6+12
	ldr	r0, [r4, #20]
	movs	r2, #2
	bl	submenu_add_item
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_latitude
	vcmp.f32	s0, s0
	vmrs	APSR_nzcv, FPSCR
	bvs	.L3
.L5:
	str	r4, [sp]
	ldr	r3, .L6
	ldr	r1, .L6+16
	ldr	r0, [r4, #20]
	movs	r2, #3
	bl	submenu_add_item
.L4:
	movs	r0, #1
	ldr	r5, [r4, #20]
	bl	furi_hal_rtc_is_flag_set
	eor	r0, r0, #1
	ldr	r3, .L6+20
	str	r3, [sp, #8]
	uxtb	r0, r0
	ldr	r3, .L6
	ldr	r1, .L6+24
	movs	r2, #4
	strd	r4, r0, [sp]
	mov	r0, r5
	bl	submenu_add_lockable_item
	ldr	r0, [r4, #12]
	ldr	r5, [r4, #20]
	movs	r1, #6
	bl	scene_manager_get_scene_state
	mov	r1, r0
	mov	r0, r5
	bl	submenu_set_selected_item
	ldr	r0, [r4, #16]
	movs	r1, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L3:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_longitude
	vcmp.f32	s0, s0
	vmrs	APSR_nzcv, FPSCR
	bvc	.L5
	ldr	r3, [r4, #200]
	cmp	r3, #0
	bne	.L5
	b	.L4
.L7:
	.align	2
.L6:
	.word	subghz_scene_saved_menu_submenu_callback
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC5
	.word	.LC4
	.size	subghz_scene_saved_menu_on_enter, .-subghz_scene_saved_menu_on_enter
	.section	.text.subghz_scene_saved_menu_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_saved_menu_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_saved_menu_on_event, %function
subghz_scene_saved_menu_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r3, [sp]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L9
	mov	r5, r2
	ldr	r0, [r0, #12]
	movs	r1, #6
	bl	scene_manager_set_scene_state
	cbnz	r5, .L10
	movs	r1, #5
.L19:
	ldr	r0, [r4, #12]
	bl	scene_manager_next_scene
	movs	r0, #1
	b	.L17
.L10:
	subs	r5, r5, #1
	cmp	r5, #3
	bhi	.L9
	tbb	[pc, r5]
.L13:
	.byte	(.L16-.L13)/2
	.byte	(.L15-.L13)/2
	.byte	(.L14-.L13)/2
	.byte	(.L12-.L13)/2
	.p2align 1
.L9:
	movs	r0, #0
.L17:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L15:
	movs	r1, #7
	b	.L19
.L16:
	movs	r1, #19
	b	.L19
.L14:
	movs	r1, #17
	ldr	r0, [r4, #12]
	movs	r2, #1
	bl	scene_manager_set_scene_state
	movs	r1, #17
	b	.L19
.L12:
	movs	r1, #18
	b	.L19
	.size	subghz_scene_saved_menu_on_event, .-subghz_scene_saved_menu_on_event
