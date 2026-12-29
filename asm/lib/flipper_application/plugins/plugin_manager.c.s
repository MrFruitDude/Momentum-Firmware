@ Main firmware build of lib/flipper_application/plugins/plugin_manager.c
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
	.file	"plugin_manager.c"
	.text
	.section	.rodata.plugin_manager_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
	.section	.text.plugin_manager_alloc,"ax",%progbits
	.align	1
	.global	plugin_manager_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	plugin_manager_alloc, %function
plugin_manager_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	movs	r0, #28
	mov	r6, r1
	mov	r5, r2
	bl	malloc
	strd	r7, r6, [r0]
	mov	r4, r0
	cbnz	r5, .L2
	ldr	r3, .L3
	ldr	r5, [r3]
.L2:
	str	r5, [r4, #24]
	ldr	r0, .L3+4
	bl	furi_record_open
	movs	r3, #0
	str	r0, [r4, #8]
	strd	r3, r3, [r4, #12]
	str	r3, [r4, #20]
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L4:
	.align	2
.L3:
	.word	firmware_api_interface
	.word	.LC0
	.size	plugin_manager_alloc, .-plugin_manager_alloc
	.section	.text.plugin_manager_free,"ax",%progbits
	.align	1
	.global	plugin_manager_free
	.syntax unified
	.thumb
	.thumb_func
	.type	plugin_manager_free, %function
plugin_manager_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L8
	mov	ip, #2
	.syntax unified
	sukima51:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	movs	r5, #0
.L6:
	ldr	r3, [r4, #12]
	ldr	r0, [r4, #20]
	cmp	r3, r5
	bls	.L7
	ldr	r0, [r0, r5, lsl #2]
	bl	flipper_application_free
	adds	r5, r5, #1
	b	.L6
.L7:
	movs	r5, #0
	str	r5, [r4, #12]
	bl	free
	movs	r3, #1
	strd	r3, r5, [r4, #16]
	ldr	r0, .L9
	bl	furi_record_close
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L10:
	.align	2
.L9:
	.word	.LC0
	.size	plugin_manager_free, .-plugin_manager_free
	.section	.rodata.plugin_manager_load_single.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Failed to preload %s\000"
.LC2:
	.ascii	"PluginManager\000"
@ Furi log format
.LC3:
	.ascii	"Not a plugin %s\000"
@ Furi log format
.LC4:
	.ascii	"Failed to load %s\000"
@ Furi log format
.LC5:
	.ascii	"Failed to get descriptor %s\000"
@ Furi log format
.LC6:
	.ascii	"Application id mismatch %s\000"
@ Furi log format
.LC7:
	.ascii	"API version mismatch %s\000"
	.section	.text.plugin_manager_load_single,"ax",%progbits
	.align	1
	.global	plugin_manager_load_single
	.syntax unified
	.thumb
	.thumb_func
	.type	plugin_manager_load_single, %function
plugin_manager_load_single:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L12
	mov	ip, #2
	.syntax unified
	sukima101:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	ldr	r1, [r0, #24]
	ldr	r0, [r0, #8]
	bl	flipper_application_alloc
	mov	r1, r5
	mov	r7, r0
	bl	flipper_application_preload
	cbz	r0, .L13
	ldr	r2, .L31
	mov	r3, r5
.L30:
	ldr	r1, .L31+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r6, #1
.L19:
	mov	r0, r7
	bl	flipper_application_free
	b	.L26
.L13:
	mov	r0, r7
	bl	flipper_application_is_plugin
	cbnz	r0, .L15
	ldr	r2, .L31+8
	mov	r3, r5
	b	.L30
.L15:
	mov	r0, r7
	bl	flipper_application_map_to_memory
	mov	r6, r0
	cbz	r0, .L16
	ldr	r2, .L31+12
	mov	r3, r5
	b	.L30
.L16:
	mov	r0, r7
	bl	flipper_application_plugin_get_descriptor
	mov	r8, r0
	cbnz	r0, .L17
	ldr	r2, .L31+16
	mov	r3, r5
	b	.L30
.L17:
	ldr	r1, [r4]
	ldr	r0, [r0]
	bl	strcmp
	cbz	r0, .L18
	ldr	r2, .L31+20
	ldr	r1, .L31+4
	mov	r3, r5
	movs	r0, #2
	bl	furi_log_print_format
	movs	r6, #2
	b	.L19
.L18:
	ldr	r2, [r8, #4]
	ldr	r3, [r4, #4]
	cmp	r2, r3
	beq	.L20
	ldr	r2, .L31+24
	ldr	r1, .L31+4
	mov	r3, r5
	movs	r0, #2
	bl	furi_log_print_format
	movs	r6, #3
	b	.L19
.L20:
	ldrd	r2, r3, [r4, #12]
	cmp	r2, r3
	bcc	.L21
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r5, r1, #1
	bcc	.L22
.L24:
	bl	abort
.L22:
	cmp	r5, #1073741824
	bcs	.L24
	ldr	r0, [r4, #20]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L24
	strd	r5, r0, [r4, #16]
.L21:
	ldr	r3, [r4, #12]
	ldr	r2, [r4, #20]
	adds	r1, r3, #1
	str	r1, [r4, #12]
	str	r7, [r2, r3, lsl #2]
.L26:
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L32:
	.align	2
.L31:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	plugin_manager_load_single, .-plugin_manager_load_single
	.section	.rodata.plugin_manager_load_all.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"Failed to open directory %s\000"
.LC9:
	.ascii	".fal\000"
@ Furi log format
.LC10:
	.ascii	"Loading %s\000"
	.section	.text.plugin_manager_load_all,"ax",%progbits
	.align	1
	.global	plugin_manager_load_all
	.syntax unified
	.thumb
	.thumb_func
	.type	plugin_manager_load_all, %function
plugin_manager_load_all:
	@ args = 0, pretend = 0, frame = 256
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r1
	sub	sp, sp, #256
	mov	r6, r0
	cbnz	r0, .L34
	mov	ip, #2
	.syntax unified
	sukima266:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	ldr	r0, [r0, #8]
	bl	storage_file_alloc
	mov	r5, r0
	bl	furi_string_alloc
	mov	r1, r7
	mov	r4, r0
	mov	r0, r5
	bl	storage_dir_open
	cbz	r0, .L46
	ldr	r10, .L48+12
	ldr	r9, .L48+16
	ldr	r8, .L48+8
.L37:
	mov	r3, #256
	mov	r2, sp
	movs	r1, #0
	mov	r0, r5
	bl	storage_dir_read
	cbz	r0, .L36
	mov	r1, sp
	mov	r0, r4
	bl	furi_string_set_str
	mov	r1, r10
	mov	r0, r4
	bl	furi_string_end_with_str
	cmp	r0, #0
	beq	.L37
	mov	r2, r4
	mov	r1, sp
	mov	r0, r7
	bl	path_concat
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r8
	mov	r3, r0
	mov	r2, r9
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	plugin_manager_load_single
	cmp	r0, #0
	beq	.L37
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r2, .L48
	mov	r3, r0
	b	.L47
.L46:
	ldr	r2, .L48+4
	mov	r3, r7
.L47:
	ldr	r1, .L48+8
	movs	r0, #2
	bl	furi_log_print_format
.L36:
	mov	r0, r5
	bl	storage_dir_close
	mov	r0, r5
	bl	storage_file_free
	mov	r0, r4
	bl	furi_string_free
	movs	r0, #0
	add	sp, sp, #256
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L49:
	.align	2
.L48:
	.word	.LC4
	.word	.LC8
	.word	.LC2
	.word	.LC9
	.word	.LC10
	.size	plugin_manager_load_all, .-plugin_manager_load_all
	.section	.text.plugin_manager_get_count,"ax",%progbits
	.align	1
	.global	plugin_manager_get_count
	.syntax unified
	.thumb
	.thumb_func
	.type	plugin_manager_get_count, %function
plugin_manager_get_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L51
	mov	ip, #2
	.syntax unified
	sukima381:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	ldr	r0, [r0, #12]
	pop	{r3, pc}
	.size	plugin_manager_get_count, .-plugin_manager_get_count
	.section	.text.plugin_manager_get,"ax",%progbits
	.align	1
	.global	plugin_manager_get
	.syntax unified
	.thumb
	.thumb_func
	.type	plugin_manager_get, %function
plugin_manager_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima402:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	ldr	r3, [r0, #20]
	ldr	r0, [r3, r1, lsl #2]
	pop	{r3, lr}
	b	flipper_application_plugin_get_descriptor
	.size	plugin_manager_get, .-plugin_manager_get
	.section	.text.plugin_manager_get_ep,"ax",%progbits
	.align	1
	.global	plugin_manager_get_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	plugin_manager_get_ep, %function
plugin_manager_get_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L55
.L57:
	mov	ip, #2
	.syntax unified
	sukima425:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	bl	plugin_manager_get
	cmp	r0, #0
	beq	.L57
	ldr	r0, [r0, #8]
	pop	{r3, pc}
	.size	plugin_manager_get_ep, .-plugin_manager_get_ep
