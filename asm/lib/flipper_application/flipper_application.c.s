@ Main firmware build of lib/flipper_application/flipper_application.c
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
	.file	"flipper_application.c"
	.text
	.section	.text.flipper_application_process_manifest_section,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_process_manifest_section, %function
flipper_application_process_manifest_section:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r3
	sub	r3, r2, #85
	cmp	r3, #1
	mov	r6, r0
	mov	r5, r2
	bls	.L2
.L6:
	movs	r0, #0
.L3:
	pop	{r4, r5, r6, pc}
.L2:
	cbz	r4, .L5
	movs	r2, #1
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L6
	mov	r2, r5
	mov	r1, r4
	mov	r0, r6
	bl	storage_file_read
	cmp	r0, r5
	bne	.L6
	cmp	r0, #85
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #85]
.L5:
	movs	r0, #1
	b	.L3
	.size	flipper_application_process_manifest_section, .-flipper_application_process_manifest_section
	.section	.text.flipper_application_process_assets_section,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_process_assets_section, %function
flipper_application_process_assets_section:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	mov	r4, r3
	mov	r3, r2
	mov	r2, r1
	ldr	r1, [r4]
	ldr	r4, [sp], #4
	b	flipper_application_assets_load
	.size	flipper_application_process_assets_section, .-flipper_application_process_assets_section
	.section	.rodata.flipper_application_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	".fapassets\000"
.LC1:
	.ascii	".fapmeta\000"
	.section	.text.flipper_application_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_load, %function
flipper_application_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #120]	@ zero_extendqisi2
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	cmp	r3, #0
	bne	.L13
	ldr	r0, [r0, #108]
	bl	elf_file_open
	cbnz	r0, .L14
.L17:
	movs	r0, #1
.L43:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L14:
	cbz	r5, .L16
.L25:
	ldr	r0, [r4, #108]
	bl	elf_file_load_section_table
	cmp	r0, #0
	beq	.L17
	cmp	r0, #1
	beq	.L26
	ldr	r2, .L45
	ldr	r1, .L45+4
	ldr	r0, [r4, #108]
	str	r6, [sp, #4]
	add	r3, sp, #4
	bl	elf_process_section
	cmp	r0, #1
	beq	.L17
	ldrb	r3, [r4, #120]	@ zero_extendqisi2
	cbnz	r3, .L20
.L19:
	ldr	r2, .L45+8
	ldr	r1, .L45+12
	ldr	r0, [r4, #108]
	add	r3, r4, #20
	bl	elf_process_section
	cmp	r0, #2
	bne	.L17
	cbnz	r5, .L20
	b	.L24
.L26:
	movs	r0, #2
	b	.L43
.L16:
	ldrb	r3, [r4, #120]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L19
.L24:
	movs	r3, #1
	strb	r3, [r4, #120]
.L20:
	add	r5, r4, #20
	mov	r0, r5
	bl	flipper_application_manifest_is_valid
	cbz	r0, .L27
	mov	r0, r5
	bl	flipper_application_manifest_is_target_compatible
	cbz	r0, .L28
	ldr	r0, [r4, #108]
	bl	elf_file_get_api_interface
	mov	r1, r0
	mov	r0, r5
	bl	flipper_application_manifest_is_too_old
	cbz	r0, .L29
	ldr	r0, [r4, #108]
	bl	elf_file_get_api_interface
	mov	r1, r0
	mov	r0, r5
	bl	flipper_application_manifest_is_too_new
	cmp	r0, #0
	ite	eq
	moveq	r0, #5
	movne	r0, #0
	b	.L43
.L27:
	movs	r0, #3
	b	.L43
.L28:
	movs	r0, #6
	b	.L43
.L29:
	movs	r0, #4
	b	.L43
.L13:
	cmp	r2, #0
	beq	.L24
	b	.L25
.L46:
	.align	2
.L45:
	.word	flipper_application_process_assets_section
	.word	.LC0
	.word	flipper_application_process_manifest_section
	.word	.LC1
	.size	flipper_application_load, .-flipper_application_load
	.section	.rodata.flipper_application_thread.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"notification\000"
	.section	.text.flipper_application_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_thread, %function
flipper_application_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L48
	mov	ip, #2
	.syntax unified
	sukima232:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r0, [r0, #108]
	bl	elf_file_call_init
	ldr	r0, [r4, #108]
	bl	elf_file_get_entry_point
	mov	r3, r0
	ldr	r0, [r4, #116]
	blx	r3
	mov	r5, r0
	ldr	r0, [r4, #108]
	bl	elf_file_call_fini
	ldr	r0, .L49
	bl	furi_record_open
	ldr	r1, .L49+4
	bl	notification_message_block
	ldr	r0, .L49
	bl	furi_record_close
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L50:
	.align	2
.L49:
	.word	.LC2
	.word	sequence_empty
	.size	flipper_application_thread, .-flipper_application_thread
	.section	.text.flipper_application_alloc.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_alloc.part.0, %function
flipper_application_alloc.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima273:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	flipper_application_alloc.part.0, .-flipper_application_alloc.part.0
	.thumb_set flipper_application_get_manifest.part.0,flipper_application_alloc.part.0
	.thumb_set flipper_application_preload_manifest.part.0,flipper_application_alloc.part.0
	.thumb_set flipper_application_is_plugin.part.0,flipper_application_alloc.part.0
	.section	.text.flipper_application_alloc,"ax",%progbits
	.align	1
	.global	flipper_application_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_alloc, %function
flipper_application_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r0
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima288:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	cbnz	r1, .L54
	bl	flipper_application_alloc.part.0
.L54:
	movs	r0, #124
	bl	malloc
	mov	r1, r6
	mov	r4, r0
	mov	r0, r5
	bl	elf_file_alloc
	movs	r3, #0
	str	r0, [r4, #108]
	strd	r3, r3, [r4, #112]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	flipper_application_alloc, .-flipper_application_alloc
	.section	.text.flipper_application_is_plugin,"ax",%progbits
	.align	1
	.global	flipper_application_is_plugin
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_is_plugin, %function
flipper_application_is_plugin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L56
	bl	flipper_application_is_plugin.part.0
.L56:
	ldrh	r0, [r0, #34]
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	flipper_application_is_plugin, .-flipper_application_is_plugin
	.section	.text.flipper_application_free,"ax",%progbits
	.align	1
	.global	flipper_application_free
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_free, %function
flipper_application_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L58
.L82:
	mov	ip, #2
	.syntax unified
	sukima350:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	ldr	r0, [r0, #112]
	cbz	r0, .L59
	bl	furi_thread_join
	ldr	r0, [r4, #112]
	bl	furi_thread_free
.L59:
	ldr	r3, [r4, #16]
	cbz	r3, .L60
	ldr	r3, .L83
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L82
	ldr	r1, .L83+4
	ldr	r0, [r1]
	movs	r3, #0
.L62:
	cbz	r0, .L60
	ldrd	r2, r5, [r0]
	cmp	r4, r5
	bne	.L69
	cbnz	r3, .L63
	str	r2, [r1]
.L64:
	bl	free
.L60:
	mov	r0, r4
	bl	elf_file_clear_debug_info
	ldr	r0, [r4, #108]
	bl	elf_file_is_init_complete
	cbz	r0, .L67
	ldr	r0, [r4, #108]
	bl	elf_file_call_fini
.L67:
	ldr	r0, [r4, #108]
	bl	elf_file_free
	ldr	r0, [r4, #116]
	cbz	r0, .L68
	bl	free
.L68:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L63:
	str	r2, [r3]
	b	.L64
.L69:
	mov	r3, r0
	mov	r0, r2
	b	.L62
.L84:
	.align	2
.L83:
	.word	flipper_application_loaded_app_list_initialized
	.word	flipper_application_loaded_app_list
	.size	flipper_application_free, .-flipper_application_free
	.section	.text.flipper_application_preload_manifest,"ax",%progbits
	.align	1
	.global	flipper_application_preload_manifest
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_preload_manifest, %function
flipper_application_preload_manifest:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L86
	mov	ip, #2
	.syntax unified
	sukima449:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
	cbnz	r1, .L87
	bl	flipper_application_preload_manifest.part.0
.L87:
	pop	{r3, lr}
	movs	r2, #0
	b	flipper_application_load
	.size	flipper_application_preload_manifest, .-flipper_application_preload_manifest
	.section	.text.flipper_application_preload,"ax",%progbits
	.align	1
	.global	flipper_application_preload
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_preload, %function
flipper_application_preload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L89
.L91:
	mov	ip, #2
	.syntax unified
	sukima478:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L89:
	cmp	r1, #0
	beq	.L91
	pop	{r3, lr}
	movs	r2, #1
	b	flipper_application_load
	.size	flipper_application_preload, .-flipper_application_preload
	.section	.text.flipper_application_get_manifest,"ax",%progbits
	.align	1
	.global	flipper_application_get_manifest
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_get_manifest, %function
flipper_application_get_manifest:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L93
	bl	flipper_application_get_manifest.part.0
.L93:
	adds	r0, r0, #20
	pop	{r3, pc}
	.size	flipper_application_get_manifest, .-flipper_application_get_manifest
	.section	.text.flipper_application_map_to_memory,"ax",%progbits
	.align	1
	.global	flipper_application_map_to_memory
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_map_to_memory, %function
flipper_application_map_to_memory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L95
	mov	ip, #2
	.syntax unified
	sukima521:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
	ldr	r0, [r0, #108]
	bl	elf_file_load_sections
	mov	r4, r0
	cbz	r0, .L96
	cmp	r0, #2
	it	ne
	movne	r4, #1
.L97:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L96:
	ldr	r0, [r5, #108]
	ldr	r6, .L102
	mov	r1, r5
	bl	elf_file_init_debug_info
	ldr	r3, .L102+4
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbnz	r2, .L98
	movs	r2, #1
	str	r4, [r6]
	strb	r2, [r3]
.L98:
	movs	r0, #8
	bl	malloc
	cbnz	r0, .L99
	bl	abort
.L99:
	ldr	r3, [r6]
	str	r3, [r0]
	str	r0, [r6]
	str	r5, [r0, #4]
	b	.L97
.L103:
	.align	2
.L102:
	.word	flipper_application_loaded_app_list
	.word	flipper_application_loaded_app_list_initialized
	.size	flipper_application_map_to_memory, .-flipper_application_map_to_memory
	.section	.text.flipper_application_alloc_thread,"ax",%progbits
	.align	1
	.global	flipper_application_alloc_thread
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_alloc_thread, %function
flipper_application_alloc_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	cbnz	r0, .L105
.L117:
	mov	ip, #2
	.syntax unified
	sukima592:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L105:
	ldr	r3, [r0, #112]
	cmp	r3, #0
	bne	.L117
	bl	flipper_application_is_plugin
	cmp	r0, #0
	bne	.L117
	ldr	r0, [r4, #116]
	cbz	r0, .L108
	bl	free
.L108:
	cbz	r5, .L109
	mov	r0, r5
	bl	strdup
	mov	r5, r0
.L109:
	ldr	r2, .L118
	ldrh	r1, [r4, #34]	@ unaligned
	str	r5, [r4, #116]
	mov	r3, r4
	add	r0, r4, #40
	bl	furi_thread_alloc_ex
	str	r0, [r4, #112]
	pop	{r3, r4, r5, pc}
.L119:
	.align	2
.L118:
	.word	flipper_application_thread
	.size	flipper_application_alloc_thread, .-flipper_application_alloc_thread
	.section	.rodata.flipper_application_preload_status_to_string.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Unknown error\000"
	.section	.text.flipper_application_preload_status_to_string,"ax",%progbits
	.align	1
	.global	flipper_application_preload_status_to_string
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_preload_status_to_string, %function
flipper_application_preload_status_to_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #6
	itte	ls
	ldrls	r3, .L123
	ldrls	r0, [r3, r0, lsl #2]
	ldrhi	r0, .L123+4
	bx	lr
.L124:
	.align	2
.L123:
	.word	CSWTCH.31
	.word	.LC3
	.size	flipper_application_preload_status_to_string, .-flipper_application_preload_status_to_string
	.section	.rodata.flipper_application_load_status_to_string.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Success\000"
.LC5:
	.ascii	"Update Application or Firmware to compatible versio"
	.ascii	"ns (MissingImports)\000"
	.section	.text.flipper_application_load_status_to_string,"ax",%progbits
	.align	1
	.global	flipper_application_load_status_to_string
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_load_status_to_string, %function
flipper_application_load_status_to_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	cbz	r0, .L127
	ldr	r3, .L129
	ldr	r0, .L129+4
	cmp	r2, #2
	it	eq
	moveq	r0, r3
	bx	lr
.L127:
	ldr	r0, .L129+8
	bx	lr
.L130:
	.align	2
.L129:
	.word	.LC5
	.word	.LC3
	.word	.LC4
	.size	flipper_application_load_status_to_string, .-flipper_application_load_status_to_string
	.section	.rodata.flipper_application_plugin_get_descriptor.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Library for %s, API v. %lu loaded\000"
.LC7:
	.ascii	"Fap\000"
	.section	.text.flipper_application_plugin_get_descriptor,"ax",%progbits
	.align	1
	.global	flipper_application_plugin_get_descriptor
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_plugin_get_descriptor, %function
flipper_application_plugin_get_descriptor:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L132
.L137:
	mov	ip, #2
	.syntax unified
	sukima707:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L132:
	bl	flipper_application_is_plugin
	mov	r4, r0
	cbz	r0, .L131
	ldr	r0, [r5, #108]
	bl	elf_file_is_init_complete
	cbnz	r0, .L134
	ldr	r0, [r5, #108]
	bl	elf_file_call_init
.L134:
	ldr	r0, [r5, #108]
	bl	elf_file_get_entry_point
	cmp	r0, #0
	beq	.L137
	blx	r0
	ldr	r3, [r0, #4]
	str	r3, [sp]
	ldr	r3, [r0]
	ldr	r2, .L138
	ldr	r1, .L138+4
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
.L131:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L139:
	.align	2
.L138:
	.word	.LC6
	.word	.LC7
	.size	flipper_application_plugin_get_descriptor, .-flipper_application_plugin_get_descriptor
	.section	.rodata.flipper_application_load_name_and_icon.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"Failed to preload %s\000"
	.section	.text.flipper_application_load_name_and_icon,"ax",%progbits
	.align	1
	.global	flipper_application_load_name_and_icon
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_load_name_and_icon, %function
flipper_application_load_name_and_icon:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L141
.L167:
	mov	ip, #2
	.syntax unified
	sukima773:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L141:
	cmp	r1, #0
	beq	.L167
	cmp	r2, #0
	beq	.L167
	cmp	r3, #0
	beq	.L167
	mov	r1, r0
	add	r2, sp, #4
	mov	r0, r5
	bl	storage_get_data
	cbz	r0, .L145
.L149:
	ldr	r3, .L168
	mov	r0, r5
	ldr	r1, [r3]
	bl	flipper_application_alloc
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	flipper_application_preload_manifest
	cbz	r0, .L146
	subs	r1, r0, #4
	uxtb	r1, r1
	cmp	r1, #1
	bhi	.L150
.L146:
	cbnz	r5, .L151
	bl	flipper_application_get_manifest.part.0
.L145:
	ldr	r1, [sp, #4]
	mov	r0, r4
	bl	storage_path_already_open
	cmp	r0, #0
	beq	.L149
.L148:
	movs	r2, #0
	movs	r1, #47
	mov	r0, r4
	bl	furi_string_search_rchar
	adds	r3, r0, #1
	mov	r5, r0
	beq	.L155
	mov	r0, r4
	bl	furi_string_size
	subs	r3, r0, r5
	subs	r3, r3, #1
	adds	r2, r5, #1
	mov	r1, r4
	mov	r0, r6
	bl	furi_string_set_n
.L156:
	movs	r0, #0
	b	.L154
.L151:
	ldrb	r3, [r5, #72]	@ zero_extendqisi2
	cbz	r3, .L152
	ldr	r2, [r7]
	add	r3, r5, #73
	add	r1, r5, #105
.L153:
	ldr	r0, [r3], #4	@ unaligned
	str	r0, [r2], #4	@ unaligned
	cmp	r3, r1
	bne	.L153
.L152:
	add	r1, r5, #40
	mov	r0, r6
	bl	furi_string_set_str
	mov	r0, r5
	bl	flipper_application_free
	movs	r0, #1
.L154:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L150:
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r2, .L168+4
	ldr	r1, .L168+8
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r5
	bl	flipper_application_free
	b	.L148
.L155:
	mov	r1, r4
	mov	r0, r6
	bl	furi_string_set
	b	.L156
.L169:
	.align	2
.L168:
	.word	firmware_api_interface
	.word	.LC8
	.word	.LC7
	.size	flipper_application_load_name_and_icon, .-flipper_application_load_name_and_icon
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Invalid file\000"
.LC10:
	.ascii	"Not enough memory\000"
.LC11:
	.ascii	"Invalid file manifest\000"
.LC12:
	.ascii	"Update Application to use with this Firmware (ApiTo"
	.ascii	"oOld)\000"
.LC13:
	.ascii	"Update Firmware to use with this Application (ApiTo"
	.ascii	"oNew)\000"
.LC14:
	.ascii	"Hardware target mismatch\000"
	.section	.rodata.CSWTCH.31,"a"
	.align	2
	.type	CSWTCH.31, %object
	.size	CSWTCH.31, 28
CSWTCH.31:
	.word	.LC4
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.section	.bss.flipper_application_loaded_app_list_initialized,"aw",%nobits
	.type	flipper_application_loaded_app_list_initialized, %object
	.size	flipper_application_loaded_app_list_initialized, 1
flipper_application_loaded_app_list_initialized:
	.space	1
	.global	flipper_application_loaded_app_list
	.section	.bss.flipper_application_loaded_app_list,"aw",%nobits
	.align	2
	.type	flipper_application_loaded_app_list, %object
	.size	flipper_application_loaded_app_list, 4
flipper_application_loaded_app_list:
	.space	4
