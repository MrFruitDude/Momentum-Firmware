@ Main firmware build of lib/subghz/devices/registry.c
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
	.file	"registry.c"
	.text
	.section	.rodata.subghz_device_registry_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"subghz_radio_device\000"
.LC1:
	.ascii	"/ext/apps_data/subghz/plugins\000"
@ Furi log format
.LC2:
	.ascii	"Failed to load all libs\000"
.LC3:
	.ascii	"SubGhzDeviceRegistry\000"
@ Furi log format
.LC4:
	.ascii	"Loaded %zu radio device\000"
	.section	.text.subghz_device_registry_init,"ax",%progbits
	.align	1
	.global	subghz_device_registry_init
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_registry_init, %function
subghz_device_registry_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #12
	bl	malloc
	ldr	r3, .L8
	mov	r4, r0
	movs	r1, #1
	ldr	r2, [r3]
	ldr	r0, .L8+4
	bl	plugin_manager_alloc
	ldr	r1, .L8+8
	str	r0, [r4, #8]
	bl	plugin_manager_load_all
	cbz	r0, .L2
	ldr	r2, .L8+12
	ldr	r1, .L8+16
	movs	r0, #2
	bl	furi_log_print_format
.L2:
	ldr	r0, [r4, #8]
	bl	plugin_manager_get_count
	adds	r0, r0, #1
	str	r0, [r4, #4]
	lsls	r0, r0, #2
	bl	malloc
	ldr	r3, .L8+20
	str	r0, [r4]
	str	r3, [r0]
	movs	r5, #1
.L3:
	ldr	r3, [r4, #4]
	cmp	r3, r5
	bhi	.L4
	ldr	r2, .L8+24
	ldr	r1, .L8+16
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, .L8+28
	str	r4, [r3]
	pop	{r3, r4, r5, pc}
.L4:
	subs	r1, r5, #1
	ldr	r0, [r4, #8]
	bl	plugin_manager_get_ep
	ldr	r3, [r4]
	str	r0, [r3, r5, lsl #2]
	adds	r5, r5, #1
	b	.L3
.L9:
	.align	2
.L8:
	.word	firmware_api_interface
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	subghz_device_cc1101_int
	.word	.LC4
	.word	subghz_device_registry
	.size	subghz_device_registry_init, .-subghz_device_registry_init
	.section	.text.subghz_device_registry_deinit,"ax",%progbits
	.align	1
	.global	subghz_device_registry_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_registry_deinit, %function
subghz_device_registry_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L11
	ldr	r3, [r4]
	ldr	r0, [r3, #8]
	bl	plugin_manager_free
	ldr	r5, [r4]
	ldr	r0, [r5]
	bl	free
	mov	r0, r5
	bl	free
	movs	r3, #0
	str	r3, [r4]
	pop	{r3, r4, r5, pc}
.L12:
	.align	2
.L11:
	.word	subghz_device_registry
	.size	subghz_device_registry_deinit, .-subghz_device_registry_deinit
	.section	.text.subghz_device_registry_is_valid,"ax",%progbits
	.align	1
	.global	subghz_device_registry_is_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_registry_is_valid, %function
subghz_device_registry_is_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L14
	ldr	r0, [r3]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
.L15:
	.align	2
.L14:
	.word	subghz_device_registry
	.size	subghz_device_registry_is_valid, .-subghz_device_registry_is_valid
	.section	.text.subghz_device_registry_get_by_name,"ax",%progbits
	.align	1
	.global	subghz_device_registry_get_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_registry_get_by_name, %function
subghz_device_registry_get_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	cbz	r0, .L20
	ldr	r3, .L24
	ldr	r7, [r3]
	ldr	r8, [r7, #4]
	movs	r6, #0
.L18:
	cmp	r8, r6
	bne	.L19
	movs	r5, #0
.L16:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	ldr	r3, [r7]
	ldr	r5, [r3, r6, lsl #2]
	mov	r0, r4
	ldr	r1, [r5]
	bl	strcmp
	cmp	r0, #0
	beq	.L16
	adds	r6, r6, #1
	b	.L18
.L20:
	mov	r5, r0
	b	.L16
.L25:
	.align	2
.L24:
	.word	subghz_device_registry
	.size	subghz_device_registry_get_by_name, .-subghz_device_registry_get_by_name
	.section	.text.subghz_device_registry_get_by_index,"ax",%progbits
	.align	1
	.global	subghz_device_registry_get_by_index
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_registry_get_by_index, %function
subghz_device_registry_get_by_index:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L29
	ldr	r3, [r3]
	ldr	r2, [r3, #4]
	cmp	r2, r0
	itte	hi
	ldrhi	r3, [r3]
	ldrhi	r0, [r3, r0, lsl #2]
	movls	r0, #0
	bx	lr
.L30:
	.align	2
.L29:
	.word	subghz_device_registry
	.size	subghz_device_registry_get_by_index, .-subghz_device_registry_get_by_index
	.section	.bss.subghz_device_registry,"aw",%nobits
	.align	2
	.type	subghz_device_registry, %object
	.size	subghz_device_registry, 4
subghz_device_registry:
	.space	4
