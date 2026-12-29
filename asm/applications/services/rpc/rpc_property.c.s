@ Main firmware build of applications/services/rpc/rpc_property.c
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
	.file	"rpc_property.c"
	.text
	.section	.rodata.rpc_system_property_get_process.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"GetProperty\000"
.LC1:
	.ascii	"RpcProperty\000"
.LC2:
	.ascii	"devinfo\000"
.LC3:
	.ascii	"pwrinfo\000"
.LC4:
	.ascii	"pwrdebug\000"
	.section	.text.rpc_system_property_get_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_property_get_process, %function
rpc_system_property_get_process:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	ldr	r2, .L8
	mov	r7, r0
	mov	r8, r1
	movs	r0, #5
	ldr	r1, .L8+4
	bl	furi_log_print_format
	bl	furi_string_alloc
	mov	r4, r0
	ldr	r0, [r7, #24]
	bl	furi_string_alloc_set_str
	movs	r2, #0
	movs	r1, #46
	mov	r6, r0
	bl	furi_string_search_char
	adds	r3, r0, #1
	mov	r5, r0
	bne	.L2
	mov	r1, r6
	mov	r0, r4
	bl	furi_string_swap
.L3:
	mov	r0, #544
	bl	malloc
	ldr	r3, [r7]
	str	r3, [r0]
	mov	r3, #256
	strh	r3, [r0, #4]	@ movhi
	movs	r3, #62
	strd	r8, r0, [sp, #4]
	mov	r5, r0
	strh	r3, [r0, #16]	@ movhi
	ldr	r1, .L8+8
	str	r6, [sp, #12]
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L4
	ldr	r0, .L8+12
	add	r2, sp, #4
	movs	r1, #46
	bl	furi_hal_info_get
.L5:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	free
.L2:
	mov	r3, r0
	mov	r1, r6
	mov	r0, r4
	movs	r2, #0
	bl	furi_string_set_n
	adds	r1, r5, #1
	mov	r0, r6
	bl	furi_string_right
	b	.L3
.L4:
	ldr	r1, .L8+16
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L6
	ldr	r0, .L8+12
	add	r2, sp, #4
	movs	r1, #46
	bl	furi_hal_power_info_get
	b	.L5
.L6:
	ldr	r1, .L8+20
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L7
	ldr	r0, .L8+12
	add	r1, sp, #4
	bl	furi_hal_power_debug_get
	b	.L5
.L7:
	ldr	r1, [r7]
	movs	r2, #15
	mov	r0, r8
	bl	rpc_send_and_release_empty
	b	.L5
.L9:
	.align	2
.L8:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	rpc_system_property_get_callback
	.word	.LC3
	.word	.LC4
	.size	rpc_system_property_get_process, .-rpc_system_property_get_process
	.section	.text.rpc_system_property_get_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_property_get_callback, %function
rpc_system_property_get_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r0
	ldr	r0, [r3, #8]
	mov	r8, r1
	mov	r7, r2
	mov	r4, r3
	ldrd	r10, r5, [r3]
	bl	furi_string_get_cstr
	mov	r9, r0
	ldr	r0, [r4, #8]
	bl	furi_string_size
	mov	r1, r9
	mov	r2, r0
	mov	r0, r6
	bl	strncmp
	cbnz	r0, .L11
	mov	r0, r6
	bl	strdup
	str	r0, [r5, #24]
	mov	r0, r8
	bl	strdup
	mov	r1, r5
	str	r0, [r5, #28]
	mov	r0, r10
	bl	rpc_send_and_release
.L11:
	cbz	r7, .L10
	ldr	r1, [r5]
	mov	r0, r10
	movs	r2, #0
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	rpc_send_and_release_empty
.L10:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	rpc_system_property_get_callback, .-rpc_system_property_get_callback
	.section	.text.rpc_system_property_alloc,"ax",%progbits
	.align	1
	.global	rpc_system_property_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_property_alloc, %function
rpc_system_property_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r1, r0
	ldr	r2, .L14
	movs	r3, #1
	bl	rpc_add_handlers
	movs	r0, #0
	pop	{r3, pc}
.L15:
	.align	2
.L14:
	.word	rpc_property_handlers
	.size	rpc_system_property_alloc, .-rpc_system_property_alloc
	.section	.rodata.rpc_property_handlers,"a"
	.align	2
	.type	rpc_property_handlers, %object
	.size	rpc_property_handlers, 8
rpc_property_handlers:
	.word	rpc_system_property_get_process
	.short	61
	.space	2
