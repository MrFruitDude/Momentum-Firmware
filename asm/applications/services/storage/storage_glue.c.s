@ Main firmware build of applications/services/storage/storage_glue.c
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
	.file	"storage_glue.c"
	.text
	.section	.text.storage_get_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_get_file, %function
storage_get_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r0, [r1, #16]
.L2:
	cbnz	r0, .L5
	bx	lr
.L5:
	ldr	r2, [r0, #4]
	ldr	r1, [r2]
	ldr	r2, [r3]
	cmp	r1, r2
	bne	.L3
	adds	r0, r0, #4
	bx	lr
.L3:
	ldr	r0, [r0]
	b	.L2
	.size	storage_get_file, .-storage_get_file
	.section	.text.storage_file_init,"ax",%progbits
	.align	1
	.global	storage_file_init
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_init, %function
storage_file_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r3, #0
	strd	r3, r3, [r0]
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #8]
	pop	{r4, pc}
	.size	storage_file_init, .-storage_file_init
	.section	.text.storage_file_init_set,"ax",%progbits
	.align	1
	.global	storage_file_init_set
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_init_set, %function
storage_file_init_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r1]
	push	{r4, lr}
	str	r3, [r0]
	ldr	r3, [r1, #4]
	str	r3, [r0, #4]
	mov	r4, r0
	ldr	r0, [r1, #8]
	bl	furi_string_alloc_set
	str	r0, [r4, #8]
	pop	{r4, pc}
	.size	storage_file_init_set, .-storage_file_init_set
	.section	.text.storage_file_set,"ax",%progbits
	.align	1
	.global	storage_file_set
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_set, %function
storage_file_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1]
	str	r3, [r0]
	ldr	r3, [r1, #4]
	str	r3, [r0, #4]
	ldr	r1, [r1, #8]
	ldr	r0, [r0, #8]
	b	furi_string_set
	.size	storage_file_set, .-storage_file_set
	.section	.text.storage_file_clear,"ax",%progbits
	.align	1
	.global	storage_file_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_clear, %function
storage_file_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	furi_string_free
	.size	storage_file_clear, .-storage_file_clear
	.section	.text.storage_data_init,"ax",%progbits
	.align	1
	.global	storage_data_init
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_data_init, %function
storage_data_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	movs	r2, #1
	str	r3, [r0, #8]
	strb	r2, [r0, #12]
	str	r3, [r0, #16]
	bx	lr
	.size	storage_data_init, .-storage_data_init
	.section	.text.storage_data_status,"ax",%progbits
	.align	1
	.global	storage_data_status
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_data_status, %function
storage_data_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #12]	@ zero_extendqisi2
	bx	lr
	.size	storage_data_status, .-storage_data_status
	.section	.rodata.storage_data_status_text.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"unknown\000"
	.section	.text.storage_data_status_text,"ax",%progbits
	.align	1
	.global	storage_data_status_text
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_data_status_text, %function
storage_data_status_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cmp	r3, #5
	itte	ls
	ldrls	r2, .L15
	ldrls	r0, [r2, r3, lsl #2]
	ldrhi	r0, .L15+4
	bx	lr
.L16:
	.align	2
.L15:
	.word	CSWTCH.22
	.word	.LC0
	.size	storage_data_status_text, .-storage_data_status_text
	.section	.text.storage_data_timestamp,"ax",%progbits
	.align	1
	.global	storage_data_timestamp
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_data_timestamp, %function
storage_data_timestamp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_rtc_get_timestamp
	str	r0, [r4, #20]
	pop	{r4, pc}
	.size	storage_data_timestamp, .-storage_data_timestamp
	.section	.text.storage_data_get_timestamp,"ax",%progbits
	.align	1
	.global	storage_data_get_timestamp
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_data_get_timestamp, %function
storage_data_get_timestamp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #20]
	bx	lr
	.size	storage_data_get_timestamp, .-storage_data_get_timestamp
	.section	.text.storage_has_file,"ax",%progbits
	.align	1
	.global	storage_has_file
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_has_file, %function
storage_has_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	storage_get_file
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	storage_has_file, .-storage_has_file
	.section	.text.storage_path_already_open,"ax",%progbits
	.align	1
	.global	storage_path_already_open
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_path_already_open, %function
storage_path_already_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, [r1, #16]
	mov	r5, r0
.L21:
	cbnz	r4, .L23
	mov	r0, r4
.L22:
	pop	{r3, r4, r5, pc}
.L23:
	ldr	r0, [r4, #12]
	mov	r1, r5
	bl	furi_string_cmp
	cbz	r0, .L24
	ldr	r4, [r4]
	b	.L21
.L24:
	movs	r0, #1
	b	.L22
	.size	storage_path_already_open, .-storage_path_already_open
	.section	.text.storage_set_storage_file_data,"ax",%progbits
	.align	1
	.global	storage_set_storage_file_data
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_set_storage_file_data, %function
storage_set_storage_file_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r2
	bl	storage_get_file
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima232:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	str	r4, [r0, #4]
	pop	{r4, pc}
	.size	storage_set_storage_file_data, .-storage_set_storage_file_data
	.section	.text.storage_get_storage_file_data,"ax",%progbits
	.align	1
	.global	storage_get_storage_file_data
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_get_storage_file_data, %function
storage_get_storage_file_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	storage_get_file
	cbnz	r0, .L28
	mov	ip, #2
	.syntax unified
	sukima252:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r0, [r0, #4]
	pop	{r3, pc}
	.size	storage_get_storage_file_data, .-storage_get_storage_file_data
	.section	.text.storage_push_storage_file,"ax",%progbits
	.align	1
	.global	storage_push_storage_file
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_push_storage_file, %function
storage_push_storage_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	movs	r0, #16
	mov	r8, r1
	mov	r7, r2
	bl	malloc
	mov	r4, r0
	cbnz	r0, .L30
	bl	abort
.L30:
	mov	r6, r0
	ldr	r3, [r7, #16]
	str	r3, [r6], #4
	str	r0, [r7, #16]
	mov	r0, r6
	bl	storage_file_init
	ldr	r0, [r4, #12]
	str	r6, [r5]
	str	r5, [r4, #4]
	mov	r1, r8
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_set
	.size	storage_push_storage_file, .-storage_push_storage_file
	.section	.text.storage_pop_storage_file,"ax",%progbits
	.align	1
	.global	storage_pop_storage_file
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_pop_storage_file, %function
storage_pop_storage_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, [r1, #16]
	movs	r2, #0
.L32:
	cbnz	r4, .L34
	mov	r0, r4
.L39:
	pop	{r3, r4, r5, pc}
.L34:
	ldr	r3, [r4, #4]
	ldr	r5, [r3]
	ldr	r3, [r0]
	cmp	r5, r3
	ldr	r3, [r4]
	beq	.L33
	mov	r2, r4
	mov	r4, r3
	b	.L32
.L40:
	str	r3, [r2]
	b	.L36
.L33:
	cmp	r2, #0
	bne	.L40
	str	r3, [r1, #16]
.L36:
	adds	r0, r4, #4
	bl	storage_file_clear
	mov	r0, r4
	bl	free
	movs	r0, #1
	b	.L39
	.size	storage_pop_storage_file, .-storage_pop_storage_file
	.section	.text.storage_open_files_count,"ax",%progbits
	.align	1
	.global	storage_open_files_count
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_open_files_count, %function
storage_open_files_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	movs	r0, #0
.L42:
	cbnz	r3, .L43
	bx	lr
.L43:
	ldr	r3, [r3]
	adds	r0, r0, #1
	b	.L42
	.size	storage_open_files_count, .-storage_open_files_count
	.section	.rodata.storage_file_get_path.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"\000"
	.section	.text.storage_file_get_path,"ax",%progbits
	.align	1
	.global	storage_file_get_path
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_get_path, %function
storage_file_get_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	storage_get_file
	cbz	r0, .L45
	pop	{r3, lr}
	ldr	r0, [r0, #8]
	b	furi_string_get_cstr
.L45:
	ldr	r0, .L46
	pop	{r3, pc}
.L47:
	.align	2
.L46:
	.word	.LC1
	.size	storage_file_get_path, .-storage_file_get_path
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"ok\000"
.LC3:
	.ascii	"not ready\000"
.LC4:
	.ascii	"not mounted\000"
.LC5:
	.ascii	"no filesystem\000"
.LC6:
	.ascii	"not accessible\000"
.LC7:
	.ascii	"internal\000"
	.section	.rodata.CSWTCH.22,"a"
	.align	2
	.type	CSWTCH.22, %object
	.size	CSWTCH.22, 24
CSWTCH.22:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
