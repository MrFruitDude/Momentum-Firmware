@ Main firmware build of applications/main/subghz/scenes/subghz_scene_rpc.c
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
	.file	"subghz_scene_rpc.c"
	.text
	.section	.text.subghz_scene_rpc_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_rpc_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_rpc_on_enter, %function
subghz_scene_rpc_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	movs	r2, #0
	movs	r1, #16
	b	scene_manager_set_scene_state
	.size	subghz_scene_rpc_on_enter, .-subghz_scene_rpc_on_enter
	.section	.rodata.subghz_scene_rpc_on_event.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Transmission on this frequency is restricted in you"
	.ascii	"r settings\000"
.LC1:
	.ascii	"Error in protocol parameters description\000"
.LC2:
	.ascii	"loaded\012%s\000"
.LC3:
	.ascii	"Sub-GHz\000"
.LC4:
	.ascii	"Cannot parse file\000"
	.section	.text.subghz_scene_rpc_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_rpc_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_rpc_on_event, %function
subghz_scene_rpc_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	add	r3, sp, #16
	stmdb	r3, {r1, r2}
	mov	r4, r0
	movs	r1, #16
	ldr	r0, [r0, #12]
	ldrb	r7, [sp, #8]	@ zero_extendqisi2
	mov	r6, r2
	bl	scene_manager_get_scene_state
	uxtb	r5, r0
	cmp	r7, #0
	bne	.L3
	sub	r3, r6, #122
	cmp	r3, #6
	bhi	.L4
	tbb	[pc, r3]
.L6:
	.byte	(.L10-.L6)/2
	.byte	(.L4-.L6)/2
	.byte	(.L9-.L6)/2
	.byte	(.L8-.L6)/2
	.byte	(.L7-.L6)/2
	.byte	(.L4-.L6)/2
	.byte	(.L5-.L6)/2
	.p2align 1
.L10:
	ldr	r0, [r4, #12]
	bl	scene_manager_stop
	ldr	r0, [r4, #16]
	bl	view_dispatcher_stop
.L34:
	movs	r1, #1
.L32:
	ldr	r0, [r4, #220]
	bl	rpc_system_app_confirm
.L4:
	movs	r0, #1
.L11:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L5:
	ldr	r0, [r4, #12]
	bl	scene_manager_stop
	ldr	r0, [r4, #16]
	bl	view_dispatcher_stop
	b	.L4
.L8:
	cmp	r5, #1
	bne	.L12
	ldr	r7, [r4, #8]
	ldr	r6, .L35
	mov	r0, r7
	strb	r5, [r6, #16]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r7
	bl	subghz_txrx_tx_start
	cmp	r0, #1
	beq	.L13
	cmp	r0, #2
	beq	.L14
	mov	r0, r4
	bl	subghz_blink_start
	ldr	r0, [r4, #12]
	movs	r2, #2
	movs	r1, #16
	bl	scene_manager_set_scene_state
	b	.L34
.L13:
	movs	r3, #0
	movs	r1, #2
	ldr	r0, [r4, #220]
	strb	r3, [r6, #16]
	bl	rpc_system_app_set_error_code
	ldr	r1, .L35+4
.L33:
	ldr	r0, [r4, #220]
	bl	rpc_system_app_set_error_text
.L12:
	movs	r1, #0
	b	.L32
.L14:
	movs	r3, #0
	movs	r1, #3
	ldr	r0, [r4, #220]
	strb	r3, [r6, #16]
	bl	rpc_system_app_set_error_code
	ldr	r1, .L35+8
	b	.L33
.L7:
	cmp	r5, #2
	mov	r1, #0
	bne	.L32
	ldr	r3, .L35
	strb	r1, [r3, #16]
	b	.L34
.L9:
	cmp	r5, #0
	bne	.L18
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	bl	subghz_key_load
	mov	r6, r0
	cmp	r0, #0
	beq	.L19
	ldr	r9, [r4, #24]
	bl	furi_string_alloc
	movs	r2, #1
	mov	r7, r0
	mov	r1, r0
	ldr	r0, [r4, #44]
	bl	path_extract_filename
	mov	r0, r7
	bl	furi_string_get_cstr
	add	r8, r4, #52
	mov	r3, r0
	ldr	r2, .L35+12
	movs	r1, #64
	mov	r0, r8
	bl	snprintf
	mov	r0, r7
	bl	furi_string_free
	movs	r7, #4
	movs	r3, #3
	strd	r7, r3, [sp]
	ldr	r1, .L35+16
	movs	r3, #42
	movs	r2, #89
	mov	r0, r9
	bl	popup_set_header
	mov	r1, r5
	ldr	r3, .L35+20
	movs	r2, #12
	mov	r0, r9
	movs	r5, #2
	bl	popup_set_icon
	movs	r2, #89
	movs	r3, #44
	mov	r1, r8
	mov	r0, r9
	strd	r7, r5, [sp]
	bl	popup_set_text
	ldr	r0, [r4, #16]
	mov	r1, r5
	bl	view_dispatcher_switch_to_view
	ldr	r1, .L35+24
	ldr	r0, [r4, #4]
	bl	notification_message
	ldr	r0, [r4, #12]
	movs	r2, #1
	movs	r1, #16
	bl	scene_manager_set_scene_state
.L20:
	mov	r1, r6
	b	.L32
.L19:
	ldr	r0, [r4, #220]
	movs	r1, #1
	bl	rpc_system_app_set_error_code
	ldr	r1, .L35+28
	ldr	r0, [r4, #220]
	bl	rpc_system_app_set_error_text
.L18:
	movs	r6, #0
	b	.L20
.L3:
	cmp	r7, #2
	bne	.L22
	ldr	r3, [r4, #8]
	ldr	r0, [r3, #40]
	bl	subghz_devices_is_async_complete_tx
	mov	r6, r0
	cbz	r0, .L22
	cmp	r5, #2
	bne	.L26
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	mov	r0, r4
	bl	subghz_blink_stop
.L24:
	ldr	r0, [r4, #12]
	movs	r1, #16
	movs	r2, #0
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #220]
	mov	r1, r6
	bl	rpc_system_app_confirm
.L22:
	movs	r0, #0
	b	.L11
.L26:
	movs	r6, #0
	b	.L24
.L36:
	.align	2
.L35:
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	I_RFIDDolphinSend_97x61
	.word	sequence_display_backlight_on
	.word	.LC4
	.size	subghz_scene_rpc_on_event, .-subghz_scene_rpc_on_event
	.section	.text.subghz_scene_rpc_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_rpc_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_rpc_on_exit, %function
subghz_scene_rpc_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	movs	r1, #16
	ldr	r0, [r0, #12]
	bl	scene_manager_get_scene_state
	uxtb	r0, r0
	cmp	r0, #2
	bne	.L38
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	mov	r0, r4
	bl	subghz_blink_stop
.L38:
	ldr	r5, [r4, #24]
	movs	r6, #4
	movs	r3, #3
	strd	r6, r3, [sp]
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	mov	r0, r5
	bl	popup_set_header
	movs	r3, #2
	strd	r6, r3, [sp]
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	mov	r0, r5
	bl	popup_set_text
	movs	r3, #0
	mov	r0, r5
	mov	r2, r3
	mov	r1, r3
	bl	popup_set_icon
	ldr	r0, [r4, #8]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	subghz_txrx_reset_dynamic_and_custom_btns
	.size	subghz_scene_rpc_on_exit, .-subghz_scene_rpc_on_exit
