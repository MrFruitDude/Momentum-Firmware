@ Main firmware build of targets/f7/src/update.c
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
	.file	"update.c"
	.text
	.section	.rodata.flipper_update_get_manifest_path.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/.fupdate\000"
	.section	.text.flipper_update_get_manifest_path,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_update_get_manifest_path, %function
flipper_update_get_manifest_path:
	@ args = 0, pretend = 0, frame = 1152
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #1152
	movs	r1, #0
	mov	r4, r0
	movs	r2, #250
	add	r0, sp, #12
	strh	r1, [sp, #6]	@ movhi
	str	r1, [sp, #8]
	bl	memset
	mov	r0, r4
	bl	furi_string_reset
	ldr	r0, .L12
	add	r1, sp, #264
	bl	f_stat
	cbz	r0, .L2
.L4:
	movs	r0, #0
.L3:
	add	sp, sp, #1152
	@ sp needed
	pop	{r4, pc}
.L2:
	ldr	r1, .L12
	movs	r2, #1
	add	r0, sp, #552
	bl	f_open
	cmp	r0, #0
	bne	.L4
	add	r3, sp, #6
	movs	r2, #254
	add	r1, sp, #8
	add	r0, sp, #552
	bl	f_read
	cbnz	r0, .L5
	ldrh	r3, [sp, #6]
	cbz	r3, .L5
	cmp	r3, #254
	beq	.L5
	add	r1, sp, #8
	mov	r0, r4
	bl	furi_string_set_str
	movs	r1, #4
	mov	r0, r4
	bl	furi_string_right
.L5:
	add	r0, sp, #552
	bl	f_close
	mov	r0, r4
	bl	furi_string_empty
	eor	r0, r0, #1
	uxtb	r0, r0
	b	.L3
.L13:
	.align	2
.L12:
	.word	.LC0
	.size	flipper_update_get_manifest_path, .-flipper_update_get_manifest_path
	.section	.text.flipper_update_process_manifest,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_update_process_manifest, %function
flipper_update_process_manifest:
	@ args = 0, pretend = 0, frame = 896
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #900
	mov	r4, r0
	bl	furi_string_get_cstr
	add	r1, sp, #8
	bl	f_stat
	cbz	r0, .L15
.L17:
	movs	r5, #0
.L14:
	mov	r0, r5
	add	sp, sp, #900
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L15:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #1
	mov	r1, r0
	add	r0, sp, #296
	bl	f_open
	mov	r4, r0
	cmp	r0, #0
	bne	.L17
	ldr	r0, [sp, #8]
	bl	malloc
	mov	r7, r4	@ movhi
	mov	r6, r0
	movw	r5, #65535
.L19:
	add	r3, sp, #6
	movw	r2, #65535
	adds	r1, r6, r4
	add	r0, sp, #296
	strh	r7, [sp, #6]	@ movhi
	bl	f_read
	cbnz	r0, .L20
	ldrh	r3, [sp, #6]
	add	r4, r4, r3
	cmp	r4, r5
	beq	.L19
.L20:
	ldrd	r2, r3, [sp, #8]
	cmp	r3, #0
	it	eq
	cmpeq	r4, r2
	bne	.L21
	bl	update_manifest_alloc
	uxth	r2, r4
	mov	r1, r6
	mov	r5, r0
	bl	update_manifest_init_mem
	cbnz	r0, .L22
	mov	r0, r5
	bl	update_manifest_free
.L21:
	movs	r5, #0
.L22:
	add	r0, sp, #296
	bl	f_close
	mov	r0, r6
	bl	free
	b	.L14
	.size	flipper_update_process_manifest, .-flipper_update_process_manifest
	.section	.text.flipper_update_load_stage,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_update_load_stage, %function
flipper_update_load_stage:
	@ args = 0, pretend = 0, frame = 896
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #900
	mov	r6, r1
	bl	furi_string_alloc_set
	mov	r5, r0
	ldr	r0, [r6, #12]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	path_append
	mov	r0, r5
	bl	furi_string_get_cstr
	add	r1, sp, #8
	bl	f_stat
	cbz	r0, .L25
.L27:
	mov	r0, r5
	bl	furi_string_free
.L26:
	movs	r0, #0
	b	.L31
.L25:
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #1
	mov	r1, r0
	add	r0, sp, #296
	bl	f_open
	mov	r4, r0
	cmp	r0, #0
	bne	.L27
	ldrd	r3, r2, [sp, #8]
	orrs	r3, r3, r2
	beq	.L27
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, [sp, #8]
	bl	malloc
	mov	r7, r4
	mov	r5, r0
	strh	r4, [sp, #6]	@ movhi
	movw	r9, #65535
.L29:
	add	r8, r5, r7
	add	r3, sp, #6
	movw	r2, #65535
	mov	r1, r8
	add	r0, sp, #296
	bl	f_read
	cbnz	r0, .L28
	mov	r0, r4
	ldrh	r2, [sp, #6]
	mov	r1, r8
	bl	crc32_calc_buffer
	ldrh	r3, [sp, #6]
	cmp	r3, r9
	mov	r4, r0
	add	r7, r7, r3
	beq	.L29
.L28:
	ldrd	r2, r3, [sp, #8]
	mov	r8, #0
	cmp	r8, r3
	it	eq
	cmpeq	r7, r2
	bne	.L30
	ldr	r3, [r6, #16]
	cmp	r3, r4
	bne	.L30
	.syntax unified
	cpsid i
	.thumb
	.syntax unified
	mov	r0, #536870912
	ldr	r2, [sp, #8]
	mov	r1, r5
	bl	memmove
	ldr	r2, .L33
	ldr	r3, [r2]
	bic	r3, r3, #7
	orr	r3, r3, #3
	mov	r0, r8
	str	r3, [r2]
	bl	furi_hal_switch
	movs	r0, #1
.L31:
	add	sp, sp, #900
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L30:
	mov	r0, r5
	bl	free
	b	.L26
.L34:
	.align	2
.L33:
	.word	1073807360
	.size	flipper_update_load_stage, .-flipper_update_load_stage
	.section	.rodata.flipper_boot_update_exec.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"/\000"
	.section	.text.flipper_boot_update_exec,"ax",%progbits
	.align	1
	.global	flipper_boot_update_exec
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_boot_update_exec, %function
flipper_boot_update_exec:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r0, #20
	bl	furi_hal_bus_enable
	movs	r0, #21
	bl	furi_hal_bus_enable
	movs	r0, #19
	bl	furi_hal_bus_enable
	movs	r0, #38
	bl	furi_hal_bus_enable
	bl	furi_hal_clock_init
	bl	furi_hal_rtc_init
	bl	furi_hal_interrupt_init
	bl	furi_hal_spi_config_init
	bl	fatfs_init
	bl	furi_hal_sd_is_present
	cbz	r0, .L35
	mov	r0, #568
	bl	malloc
	ldr	r7, .L50
	ldr	r5, .L50+4
	str	r0, [r7]
	movs	r4, #0
.L38:
	bl	furi_hal_sd_max_mount_retry_count
	cmp	r4, r0
	blt	.L42
.L35:
	pop	{r3, r4, r5, r6, r7, pc}
.L42:
	and	r0, r4, #1
	eor	r0, r0, #1
	bl	furi_hal_sd_init
	cbz	r0, .L39
	mov	r0, #1000
	bl	furi_delay_ms
.L40:
	adds	r4, r4, #1
	b	.L38
.L39:
	ldr	r0, [r7]
	movs	r2, #1
	mov	r1, r5
	bl	f_mount
	cmp	r0, #0
	bne	.L40
	bl	furi_string_alloc
	mov	r4, r0
	bl	furi_string_alloc
	mov	r5, r0
	bl	flipper_update_get_manifest_path
	cbz	r0, .L44
	mov	r0, r5
	bl	flipper_update_process_manifest
	mov	r6, r0
	cbz	r0, .L44
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r4
	bl	path_extract_dirname
	mov	r1, r6
	mov	r0, r4
	bl	flipper_update_load_stage
	cbnz	r0, .L44
	mov	r0, r6
	bl	update_manifest_free
.L44:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	ldr	r0, [r7]
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L51:
	.align	2
.L50:
	.word	pfs
	.word	.LC1
	.size	flipper_boot_update_exec, .-flipper_boot_update_exec
	.section	.bss.pfs,"aw",%nobits
	.align	2
	.type	pfs, %object
	.size	pfs, 4
pfs:
	.space	4
