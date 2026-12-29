@ Main firmware build of lib/toolbox/saved_struct.c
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
	.file	"saved_struct.c"
	.text
	.section	.rodata.saved_struct_save.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Saving \"%s\"\000"
.LC1:
	.ascii	"SavedStruct\000"
.LC2:
	.ascii	"storage\000"
@ Furi log format
.LC3:
	.ascii	"Open failed \"%s\". Error: '%s'\000"
@ Furi log format
.LC4:
	.ascii	"Write failed \"%s\". Error: '%s'\000"
	.section	.text.saved_struct_save,"ax",%progbits
	.align	1
	.global	saved_struct_save
	.syntax unified
	.thumb
	.thumb_func
	.type	saved_struct_save, %function
saved_struct_save:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r9, r3
	mov	r6, r0
	cbnz	r0, .L2
.L12:
	mov	ip, #2
	.syntax unified
	sukima16:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r1, #0
	beq	.L12
	cmp	r2, #0
	beq	.L12
	mov	r3, r0
	ldr	r2, .L13
	ldr	r1, .L13+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, .L13+8
	bl	furi_record_open
	bl	storage_file_alloc
	movs	r3, #16
	movs	r2, #2
	mov	r1, r6
	mov	r4, r0
	bl	storage_file_open
	mov	r8, r0
	cbnz	r0, .L5
	mov	r0, r4
	bl	storage_file_get_error_desc
	ldr	r2, .L13+12
	str	r0, [sp]
	mov	r3, r6
.L10:
	ldr	r1, .L13+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r8, #0
.L8:
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L13+8
	bl	furi_record_close
	mov	r0, r8
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L5:
	mov	r3, r7
	adds	r1, r5, r7
	movs	r2, #0
.L7:
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	add	r2, r2, r0
	cmp	r3, r1
	uxtb	r2, r2
	bne	.L7
	ldrb	r3, [sp, #48]	@ zero_extendqisi2
	strb	r2, [sp, #10]
	movs	r2, #8
	add	r1, sp, r2
	strb	r3, [sp, #9]
	mov	r0, r4
	movs	r3, #0
	strb	r9, [sp, #8]
	strb	r3, [sp, #11]
	str	r3, [sp, #12]
	bl	storage_file_write
	mov	r2, r5
	mov	r9, r0
	mov	r1, r7
	mov	r0, r4
	bl	storage_file_write
	adds	r5, r5, #8
	add	r9, r9, r0
	cmp	r5, r9
	beq	.L8
	mov	r0, r4
	bl	storage_file_get_error_desc
	ldr	r2, .L13+16
	str	r0, [sp]
	mov	r3, r6
	b	.L10
.L14:
	.align	2
.L13:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	saved_struct_save, .-saved_struct_save
	.section	.rodata.saved_struct_load.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Loading \"%s\"\000"
@ Furi log format
.LC6:
	.ascii	"Failed to read \"%s\". Error: %s\000"
@ Furi log format
.LC7:
	.ascii	"Size mismatch of file \"%s\"\000"
@ Furi log format
.LC8:
	.ascii	"Magic(%d != %d) or Version(%d != %d) mi"
	.ascii	"smatch of file \"%s\"\000"
@ Furi log format
.LC9:
	.ascii	"Checksum(%d != %d) mismatch of file \"%"
	.ascii	"s\"\000"
	.section	.text.saved_struct_load,"ax",%progbits
	.align	1
	.global	saved_struct_load
	.syntax unified
	.thumb
	.thumb_func
	.type	saved_struct_load, %function
saved_struct_load:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	mov	r9, r1
	ldrb	fp, [sp, #72]	@ zero_extendqisi2
	mov	r5, r2
	mov	r10, r3
	mov	r4, r0
	cbnz	r0, .L16
.L31:
	mov	ip, #2
	.syntax unified
	sukima143:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	cmp	r1, #0
	beq	.L31
	cmp	r2, #0
	beq	.L31
	mov	r3, r0
	ldr	r2, .L32
	ldr	r1, .L32+4
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r5
	bl	malloc
	mov	r6, r0
	ldr	r0, .L32+8
	bl	furi_record_open
	bl	storage_file_alloc
	movs	r3, #1
	mov	r2, r3
	mov	r1, r4
	mov	r7, r0
	bl	storage_file_open
	mov	r8, r0
	cbz	r0, .L19
	movs	r2, #8
	add	r1, sp, #24
	mov	r0, r7
	bl	storage_file_read
	mov	r2, r5
	str	r0, [sp, #20]
	mov	r1, r6
	mov	r0, r7
	bl	storage_file_read
	ldr	r3, [sp, #20]
	add	r2, r5, #8
	add	r3, r3, r0
	cmp	r2, r3
	beq	.L29
	ldr	r2, .L32+12
	ldr	r1, .L32+4
	mov	r3, r4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L22
.L19:
	mov	r0, r7
	bl	storage_file_get_error_desc
	ldr	r2, .L32+16
	str	r0, [sp]
	ldr	r1, .L32+4
	mov	r3, r4
	movs	r0, #2
	bl	furi_log_print_format
.L22:
	mov	r8, #0
.L27:
	mov	r0, r7
	bl	storage_file_close
	mov	r0, r7
	bl	storage_file_free
	ldr	r0, .L32+8
	bl	furi_record_close
	mov	r0, r6
	bl	free
	mov	r0, r8
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L29:
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldrb	r2, [sp, #25]	@ zero_extendqisi2
	cmp	r3, r10
	bne	.L23
	cmp	r2, fp
	beq	.L24
.L23:
	strd	r10, r2, [sp]
	strd	fp, r4, [sp, #8]
	ldr	r2, .L32+20
	ldr	r1, .L32+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L22
.L24:
	mov	r3, r6
	adds	r1, r6, r5
	movs	r2, #0
.L25:
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	add	r2, r2, r0
	cmp	r3, r1
	uxtb	r2, r2
	bne	.L25
	ldrb	r3, [sp, #26]	@ zero_extendqisi2
	cmp	r3, r2
	beq	.L26
	strd	r2, r4, [sp]
	ldr	r1, .L32+4
	ldr	r2, .L32+24
	movs	r0, #2
	bl	furi_log_print_format
	b	.L22
.L26:
	mov	r2, r5
	mov	r1, r6
	mov	r0, r9
	bl	memcpy
	b	.L27
.L33:
	.align	2
.L32:
	.word	.LC5
	.word	.LC1
	.word	.LC2
	.word	.LC7
	.word	.LC6
	.word	.LC8
	.word	.LC9
	.size	saved_struct_load, .-saved_struct_load
	.section	.rodata.saved_struct_get_metadata.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Failed to read header\000"
	.section	.text.saved_struct_get_metadata,"ax",%progbits
	.align	1
	.global	saved_struct_get_metadata
	.syntax unified
	.thumb
	.thumb_func
	.type	saved_struct_get_metadata, %function
saved_struct_get_metadata:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r1
	sub	sp, sp, #20
	mov	r8, r2
	mov	r7, r3
	mov	r6, r0
	cbnz	r0, .L35
	mov	ip, #2
	.syntax unified
	sukima308:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	ldr	r0, .L50
	bl	furi_record_open
	bl	storage_file_alloc
	movs	r3, #1
	mov	r2, r3
	mov	r1, r6
	mov	r4, r0
	bl	storage_file_open
	mov	r5, r0
	cbnz	r0, .L36
	mov	r0, r4
	bl	storage_file_get_error_desc
	ldr	r2, .L50+4
	str	r0, [sp]
	ldr	r1, .L50+8
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
.L37:
	movs	r5, #0
.L39:
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L50
	bl	furi_record_close
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L36:
	movs	r2, #8
	add	r1, sp, r2
	mov	r0, r4
	bl	storage_file_read
	cmp	r0, #8
	beq	.L38
	ldr	r2, .L50+12
	ldr	r1, .L50+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L37
.L38:
	cmp	r9, #0
	beq	.L40
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	strb	r3, [r9]
.L40:
	cmp	r8, #0
	beq	.L41
	ldrb	r3, [sp, #9]	@ zero_extendqisi2
	strb	r3, [r8]
.L41:
	cmp	r7, #0
	beq	.L39
	mov	r0, r4
	bl	storage_file_size
	subs	r0, r0, #8
	str	r0, [r7]
	b	.L39
.L51:
	.align	2
.L50:
	.word	.LC2
	.word	.LC6
	.word	.LC1
	.word	.LC10
	.size	saved_struct_get_metadata, .-saved_struct_get_metadata
