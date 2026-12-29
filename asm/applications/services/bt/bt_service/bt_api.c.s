@ Main firmware build of applications/services/bt/bt_service/bt_api.c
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
	.file	"bt_api.c"
	.text
	.section	.text.bt_profile_start,"ax",%progbits
	.align	1
	.global	bt_profile_start
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_profile_start, %function
bt_profile_start:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #32
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L2
.L4:
	mov	ip, #2
	.syntax unified
	sukima15:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r1, #0
	movs	r2, #24
	add	r0, sp, #8
	str	r1, [sp, #4]
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #5
	str	r0, [sp, #8]
	strb	r3, [sp, #12]
	mov	r2, #-1
	add	r3, sp, #4
	ldr	r0, [r4, #24]
	str	r3, [sp, #28]
	add	r1, sp, #8
	strd	r6, r5, [sp, #16]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L4
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #8]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #8]
	bl	furi_event_flag_free
	ldr	r0, [sp, #4]
	str	r0, [r4, #20]
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	bt_profile_start, .-bt_profile_start
	.section	.text.bt_profile_restore_default,"ax",%progbits
	.align	1
	.global	bt_profile_restore_default
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_profile_restore_default, %function
bt_profile_restore_default:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L6
	push	{r4, lr}
	ldr	r1, [r3]
	movs	r2, #0
	mov	r4, r0
	bl	bt_profile_start
	str	r0, [r4, #20]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	ble_profile_serial
	.size	bt_profile_restore_default, .-bt_profile_restore_default
	.section	.text.bt_disconnect,"ax",%progbits
	.align	1
	.global	bt_disconnect
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_disconnect, %function
bt_disconnect:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #24
	cbnz	r0, .L9
.L11:
	mov	ip, #2
	.syntax unified
	sukima97:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #6
	str	r0, [sp]
	mov	r2, #-1
	ldr	r0, [r4, #24]
	strb	r3, [sp, #4]
	mov	r1, sp
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L11
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp]
	bl	furi_event_flag_wait
	ldr	r0, [sp]
	bl	furi_event_flag_free
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	bt_disconnect, .-bt_disconnect
	.section	.text.bt_set_status_changed_callback,"ax",%progbits
	.align	1
	.global	bt_set_status_changed_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_set_status_changed_callback, %function
bt_set_status_changed_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L13
	mov	ip, #2
	.syntax unified
	sukima142:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	strd	r1, r2, [r0, #76]
	pop	{r3, pc}
	.size	bt_set_status_changed_callback, .-bt_set_status_changed_callback
	.section	.text.bt_forget_bonded_devices,"ax",%progbits
	.align	1
	.global	bt_forget_bonded_devices
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_forget_bonded_devices, %function
bt_forget_bonded_devices:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #24
	cbnz	r0, .L15
.L17:
	mov	ip, #2
	.syntax unified
	sukima164:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #7
	ldr	r0, [r4, #24]
	strb	r3, [sp, #4]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L17
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	bt_forget_bonded_devices, .-bt_forget_bonded_devices
	.section	.rodata.bt_keys_storage_set_storage_path.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
	.section	.text.bt_keys_storage_set_storage_path,"ax",%progbits
	.align	1
	.global	bt_keys_storage_set_storage_path
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_set_storage_path, %function
bt_keys_storage_set_storage_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L19
.L23:
	mov	ip, #2
	.syntax unified
	sukima203:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	ldr	r3, [r0, #12]
	cmp	r3, #0
	beq	.L23
	cmp	r1, #0
	beq	.L23
	ldr	r0, .L24
	bl	furi_record_open
	mov	r6, r0
	mov	r0, r4
	bl	furi_string_alloc_set_str
	mov	r4, r0
	mov	r1, r0
	mov	r0, r6
	bl	storage_common_resolve_path_and_ensure_app_directory
	mov	r0, r4
	ldr	r5, [r5, #12]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	bt_keys_storage_set_file_path
	mov	r0, r4
	bl	furi_string_free
	pop	{r4, r5, r6, lr}
	ldr	r0, .L24
	b	furi_record_close
.L25:
	.align	2
.L24:
	.word	.LC0
	.size	bt_keys_storage_set_storage_path, .-bt_keys_storage_set_storage_path
	.section	.rodata.bt_keys_storage_set_default_path.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"/int/.bt.keys\000"
	.section	.text.bt_keys_storage_set_default_path,"ax",%progbits
	.align	1
	.global	bt_keys_storage_set_default_path
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_set_default_path, %function
bt_keys_storage_set_default_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L27
.L29:
	mov	ip, #2
	.syntax unified
	sukima255:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	ldr	r0, [r0, #12]
	cmp	r0, #0
	beq	.L29
	pop	{r3, lr}
	ldr	r1, .L30
	b	bt_keys_storage_set_file_path
.L31:
	.align	2
.L30:
	.word	.LC1
	.size	bt_keys_storage_set_default_path, .-bt_keys_storage_set_default_path
