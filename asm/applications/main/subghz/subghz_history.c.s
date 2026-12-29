@ Main firmware build of applications/main/subghz/subghz_history.c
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
	.file	"subghz_history.c"
	.text
	.section	.text.subghz_history_memory_full.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_memory_full.isra.0, %function
subghz_history_memory_full.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrd	r3, r2, [r0]
	cmp	r3, r2
	bne	.L2
	cmp	r3, #8
	it	cc
	movcc	r3, #8
	movs	r2, #96
	mul	r4, r2, r3
	lsrs	r5, r4, #1
	add	r5, r5, #6144
.L3:
	bl	memmgr_get_free_heap
	cmp	r0, r5
	bcc	.L5
	cbz	r4, .L8
	bl	memmgr_heap_get_max_free_block
	add	r3, r4, #16
	cmp	r0, r3
	ite	cs
	movcs	r0, #0
	movcc	r0, #1
	b	.L7
.L2:
	subs	r2, r3, #1
	tst	r2, r3
	beq	.L4
	bl	memmgr_get_free_heap
	cmp	r0, #6144
	bcc	.L5
.L8:
	movs	r0, #0
.L7:
	pop	{r3, r4, r5, pc}
.L5:
	movs	r0, #1
	b	.L7
.L4:
	movs	r2, #24
	mul	r4, r2, r3
	mov	r5, #6144
	b	.L3
	.size	subghz_history_memory_full.isra.0, .-subghz_history_memory_full.isra.0
	.section	.rodata.subghz_history_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"rpc\000"
	.section	.text.subghz_history_alloc,"ax",%progbits
	.align	1
	.global	subghz_history_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_alloc, %function
subghz_history_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #24
	bl	malloc
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #12]
	movs	r0, #12
	bl	malloc
	movs	r3, #0
	strd	r3, r3, [r0]
	str	r0, [r4, #16]
	str	r3, [r0, #8]
	ldr	r0, .L13
	bl	furi_record_open
	str	r0, [r4, #20]
	mov	r0, r4
	pop	{r4, pc}
.L14:
	.align	2
.L13:
	.word	.LC0
	.size	subghz_history_alloc, .-subghz_history_alloc
	.section	.text.subghz_history_free,"ax",%progbits
	.align	1
	.global	subghz_history_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_free, %function
subghz_history_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	furi_string_free
	movs	r5, #0
	ldr	r7, [r4, #16]
	mov	r9, #48
	mov	r8, r5
.L17:
	ldr	r3, [r7]
	cmp	r3, r5
	bls	.L16
	ldr	r2, [r7, #8]
	mul	r3, r9, r5
	adds	r6, r2, r3
	ldr	r0, [r2, r3]
	bl	furi_string_free
	ldr	r3, [r6, #12]
	ldr	r0, [r3]
	bl	furi_string_free
	ldr	r0, [r6, #12]
	bl	free
	ldr	r0, [r6, #4]
	bl	flipper_format_free
	adds	r5, r5, #1
	strb	r8, [r6, #8]
	b	.L17
.L16:
	ldr	r5, [r4, #16]
	movs	r6, #0
	ldr	r0, [r5, #8]
	str	r6, [r5]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r5, #4]
	ldr	r0, [r4, #16]
	bl	free
	ldr	r0, .L18
	bl	furi_record_close
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	free
.L19:
	.align	2
.L18:
	.word	.LC0
	.size	subghz_history_free, .-subghz_history_free
	.section	.text.subghz_history_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_history_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_hash_data, %function
subghz_history_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	ldr	r0, [r3, #28]
	bx	lr
	.size	subghz_history_get_hash_data, .-subghz_history_get_hash_data
	.section	.text.subghz_history_get_protocol,"ax",%progbits
	.align	1
	.global	subghz_history_get_protocol
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_protocol, %function
subghz_history_get_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	ldr	r0, [r3, #32]
	bx	lr
	.size	subghz_history_get_protocol, .-subghz_history_get_protocol
	.section	.text.subghz_history_get_repeats,"ax",%progbits
	.align	1
	.global	subghz_history_get_repeats
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_repeats, %function
subghz_history_get_repeats:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	ldrh	r0, [r3, #36]
	bx	lr
	.size	subghz_history_get_repeats, .-subghz_history_get_repeats
	.section	.text.subghz_history_get_frequency,"ax",%progbits
	.align	1
	.global	subghz_history_get_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_frequency, %function
subghz_history_get_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	ldr	r3, [r3, #12]
	ldr	r0, [r3, #4]
	bx	lr
	.size	subghz_history_get_frequency, .-subghz_history_get_frequency
	.section	.text.subghz_history_get_radio_preset,"ax",%progbits
	.align	1
	.global	subghz_history_get_radio_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_radio_preset, %function
subghz_history_get_radio_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	ldr	r0, [r3, #12]
	bx	lr
	.size	subghz_history_get_radio_preset, .-subghz_history_get_radio_preset
	.section	.text.subghz_history_get_preset,"ax",%progbits
	.align	1
	.global	subghz_history_get_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_preset, %function
subghz_history_get_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	ldr	r3, [r3, #12]
	ldr	r0, [r3]
	b	furi_string_get_cstr
	.size	subghz_history_get_preset, .-subghz_history_get_preset
	.section	.text.subghz_history_get_latitude,"ax",%progbits
	.align	1
	.global	subghz_history_get_latitude
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_latitude, %function
subghz_history_get_latitude:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	vldr.32	s0, [r3, #40]
	bx	lr
	.size	subghz_history_get_latitude, .-subghz_history_get_latitude
	.section	.text.subghz_history_get_longitude,"ax",%progbits
	.align	1
	.global	subghz_history_get_longitude
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_longitude, %function
subghz_history_get_longitude:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	vldr.32	s0, [r3, #44]
	bx	lr
	.size	subghz_history_get_longitude, .-subghz_history_get_longitude
	.section	.text.subghz_history_reset,"ax",%progbits
	.align	1
	.global	subghz_history_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_reset, %function
subghz_history_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	furi_string_reset
	movs	r5, #0
	ldr	r7, [r4, #16]
	mov	r9, #48
	mov	r8, r5
.L30:
	ldr	r3, [r7]
	cmp	r3, r5
	bls	.L29
	ldr	r2, [r7, #8]
	mul	r3, r9, r5
	adds	r6, r2, r3
	ldr	r0, [r2, r3]
	bl	furi_string_free
	ldr	r3, [r6, #12]
	ldr	r0, [r3]
	bl	furi_string_free
	ldr	r0, [r6, #12]
	bl	free
	ldr	r0, [r6, #4]
	bl	flipper_format_free
	adds	r5, r5, #1
	strb	r8, [r6, #8]
	b	.L30
.L29:
	ldr	r2, [r4, #16]
	movs	r3, #0
	str	r3, [r2]
	strh	r3, [r4, #4]	@ movhi
	str	r3, [r4, #8]
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	subghz_history_reset, .-subghz_history_reset
	.section	.text.subghz_history_delete_item,"ax",%progbits
	.align	1
	.global	subghz_history_delete_item
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_delete_item, %function
subghz_history_delete_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, [r0, #16]
	ldr	r2, [r3]
	cmp	r1, r2
	mov	r5, r0
	mov	r4, r1
	bcs	.L31
	ldr	r3, [r3, #8]
	mov	r9, #48
	mul	r8, r9, r1
	add	r6, r3, r8
	ldr	r0, [r3, r8]
	bl	furi_string_free
	ldr	r3, [r6, #12]
	ldr	r0, [r3]
	bl	furi_string_free
	ldr	r0, [r6, #12]
	bl	free
	ldr	r0, [r6, #4]
	bl	flipper_format_free
	movs	r3, #0
	strb	r3, [r6, #8]
	ldr	r6, [r5, #16]
	ldr	r2, [r6]
	ldr	r0, [r6, #8]
	adds	r7, r4, #1
	subs	r2, r2, r7
	mla	r1, r9, r7, r0
	mul	r2, r9, r2
	add	r0, r0, r8
	bl	memmove
	ldr	r3, [r6]
	add	r4, r4, r3
	ldrh	r3, [r5, #4]
	subs	r4, r4, r7
	subs	r3, r3, #1
	str	r4, [r6]
	strh	r3, [r5, #4]	@ movhi
.L31:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	subghz_history_delete_item, .-subghz_history_delete_item
	.section	.text.subghz_history_get_item,"ax",%progbits
	.align	1
	.global	subghz_history_get_item
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_item, %function
subghz_history_get_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r0, [r0, #4]
	bx	lr
	.size	subghz_history_get_item, .-subghz_history_get_item
	.section	.text.subghz_history_get_type_protocol,"ax",%progbits
	.align	1
	.global	subghz_history_get_type_protocol
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_type_protocol, %function
subghz_history_get_type_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	ldrb	r0, [r3, #8]	@ zero_extendqisi2
	bx	lr
	.size	subghz_history_get_type_protocol, .-subghz_history_get_type_protocol
	.section	.rodata.subghz_history_get_protocol_name.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Missing Item\000"
.LC2:
	.ascii	"SubGhzHistory\000"
.LC3:
	.ascii	"Protocol\000"
@ Furi log format
.LC4:
	.ascii	"Missing Protocol\000"
	.section	.text.subghz_history_get_protocol_name,"ax",%progbits
	.align	1
	.global	subghz_history_get_protocol_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_protocol_name, %function
subghz_history_get_protocol_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	ldr	r5, [r3, #8]
	movs	r3, #48
	mla	r5, r3, r1, r5
	mov	r4, r0
	cbz	r5, .L36
	ldr	r0, [r5, #4]
	cbnz	r0, .L37
.L36:
	ldr	r2, .L43
.L42:
	ldr	r1, .L43+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r4, #12]
	bl	furi_string_reset
.L38:
	ldr	r0, [r4, #12]
	pop	{r3, r4, r5, lr}
	b	furi_string_get_cstr
.L37:
	bl	flipper_format_rewind
	ldr	r2, [r4, #12]
	ldr	r1, .L43+8
	ldr	r0, [r5, #4]
	bl	flipper_format_read_string
	cmp	r0, #0
	bne	.L38
	ldr	r2, .L43+12
	b	.L42
.L44:
	.align	2
.L43:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_history_get_protocol_name, .-subghz_history_get_protocol_name
	.section	.text.subghz_history_get_datetime,"ax",%progbits
	.align	1
	.global	subghz_history_get_datetime
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_datetime, %function
subghz_history_get_datetime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r1, #16]
	ldr	r3, [r3, #8]
	movs	r1, #48
	mla	r2, r1, r2, r3
	push	{r4, lr}
	mov	r4, r0
	cbz	r2, .L46
	adds	r2, r2, #16
	ldmia	r2!, {r0, r1}
	ldrh	r3, [r2]	@ unaligned
	str	r0, [r4]	@ unaligned
	str	r1, [r4, #4]	@ unaligned
	strh	r3, [r4, #8]	@ unaligned
.L45:
	mov	r0, r4
	pop	{r4, pc}
.L46:
	str	r2, [r0]	@ unaligned
	str	r2, [r0, #4]	@ unaligned
	strh	r2, [r0, #8]	@ movhi
	b	.L45
	.size	subghz_history_get_datetime, .-subghz_history_get_datetime
	.section	.text.subghz_history_get_raw_data,"ax",%progbits
	.align	1
	.global	subghz_history_get_raw_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_raw_data, %function
subghz_history_get_raw_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	ldr	r3, [r3, #8]
	movs	r2, #48
	mla	r3, r2, r1, r3
	ldr	r0, [r3, #4]
	bx	lr
	.size	subghz_history_get_raw_data, .-subghz_history_get_raw_data
	.section	.rodata.subghz_history_get_text_space_left.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Memory is FULL\000"
.LC6:
	.ascii	"History is FULL\000"
.LC7:
	.ascii	"%d\000"
.LC8:
	.ascii	"%02u\000"
	.section	.text.subghz_history_get_text_space_left,"ax",%progbits
	.align	1
	.global	subghz_history_get_text_space_left
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_text_space_left, %function
subghz_history_get_text_space_left:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	mov	r6, r3
	cbnz	r2, .L50
	ldr	r0, [r0, #16]
	bl	subghz_history_memory_full.isra.0
	cbz	r0, .L51
	cbz	r4, .L52
	ldr	r1, .L65
.L64:
	mov	r0, r4
	bl	furi_string_set_str
.L52:
	movs	r0, #1
	b	.L54
.L51:
	ldrh	r2, [r5, #4]
	movw	r3, #65535
	cmp	r2, r3
	bne	.L50
	cmp	r4, #0
	beq	.L52
	ldr	r1, .L65+4
	b	.L64
.L50:
	cbnz	r4, .L53
.L56:
	movs	r0, #0
.L54:
	pop	{r4, r5, r6, pc}
.L53:
	cbz	r6, .L55
	ldrb	r2, [sp, #16]	@ zero_extendqisi2
	ldr	r1, .L65+8
.L63:
	mov	r0, r4
	bl	furi_string_printf
	b	.L56
.L55:
	ldrh	r2, [r5, #4]
	ldr	r1, .L65+12
	b	.L63
.L66:
	.align	2
.L65:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	subghz_history_get_text_space_left, .-subghz_history_get_text_space_left
	.section	.text.subghz_history_get_text_item_menu,"ax",%progbits
	.align	1
	.global	subghz_history_get_text_item_menu
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_text_item_menu, %function
subghz_history_get_text_item_menu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	ldr	r1, [r0, #16]
	movs	r0, #48
	muls	r2, r0, r2
	ldr	r1, [r1, #8]
	mov	r0, r3
	ldr	r1, [r1, r2]
	b	furi_string_set
	.size	subghz_history_get_text_item_menu, .-subghz_history_get_text_item_menu
	.section	.rodata.subghz_history_get_time_item_menu.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"%.2d:%.2d:%.2d \000"
	.section	.text.subghz_history_get_time_item_menu,"ax",%progbits
	.align	1
	.global	subghz_history_get_time_item_menu
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_get_time_item_menu, %function
subghz_history_get_time_item_menu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r0, r1, r2, lr}
	ldr	r3, [r3, #16]
	mov	r0, r1
	ldr	r1, [r3, #8]
	movs	r3, #48
	mla	r1, r3, r2, r1
	ldrb	r3, [r1, #17]	@ zero_extendqisi2
	ldrb	r2, [r1, #16]	@ zero_extendqisi2
	ldrb	r1, [r1, #18]	@ zero_extendqisi2
	str	r1, [sp]
	ldr	r1, .L70
	bl	furi_string_printf
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L71:
	.align	2
.L70:
	.word	.LC9
	.size	subghz_history_get_time_item_menu, .-subghz_history_get_time_item_menu
	.section	.text.subghz_history_remove_duplicates,"ax",%progbits
	.align	1
	.global	subghz_history_remove_duplicates
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_remove_duplicates, %function
subghz_history_remove_duplicates:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r5, [r0, #16]
	ldr	r4, [r5]
	mov	r7, r0
	subs	r4, r4, #1
	mov	r9, #48
.L73:
	ldr	r3, [r5]
	cmp	r3, r4
	bhi	.L77
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L77:
	ldr	r3, [r5, #8]
	mla	r8, r9, r4, r3
	subs	r4, r4, #1
	mov	r6, r4
.L74:
	ldr	r3, [r5]
	cmp	r6, r3
	bcs	.L73
	ldr	r3, [r5, #8]
	ldr	r2, [r8, #28]
	mla	r3, r9, r6, r3
	ldr	r1, [r3, #28]
	cmp	r1, r2
	bne	.L75
	ldr	r2, [r3, #32]
	ldr	r3, [r8, #32]
	cmp	r2, r3
	bne	.L75
	uxth	r1, r6
	mov	r0, r7
	bl	subghz_history_delete_item
.L75:
	subs	r6, r6, #1
	b	.L74
	.size	subghz_history_remove_duplicates, .-subghz_history_remove_duplicates
	.section	.text.subghz_history_full,"ax",%progbits
	.align	1
	.global	subghz_history_full
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_full, %function
subghz_history_full:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #16]
	bl	subghz_history_memory_full.isra.0
	cbnz	r0, .L79
	ldrh	r0, [r4, #4]
	movw	r3, #65535
	subs	r3, r0, r3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L79:
	pop	{r4, pc}
	.size	subghz_history_full, .-subghz_history_full
	.section	.rodata.subghz_history_add_to_history.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Rewind error\000"
.LC11:
	.ascii	"KeeLoq\000"
.LC12:
	.ascii	"KL \000"
.LC13:
	.ascii	"Manufacture\000"
.LC14:
	.ascii	"Key\000"
@ Furi log format
.LC15:
	.ascii	"No Key\000"
.LC16:
	.ascii	"%s %lX\000"
.LC17:
	.ascii	"%s %lX%08lX\000"
.LC18:
	.ascii	"%s\000"
	.section	.text.subghz_history_add_to_history,"ax",%progbits
	.align	1
	.global	subghz_history_add_to_history
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_history_add_to_history, %function
subghz_history_add_to_history:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r4, r0
	mov	r6, r1
	mov	r7, r2
	mov	r8, r3
	bl	subghz_history_full
	cbnz	r0, .L81
	mov	r0, r6
	bl	subghz_protocol_decoder_base_get_hash_data_long
	mov	r10, r0
	bl	furi_get_tick
	ldr	r3, [r4, #8]
	cmp	r3, r10
	add	lr, r0, r8
	bne	.L82
	ldr	r3, [r4]
	sub	r3, lr, r3
	cmp	r3, #600
	bcs	.L82
	str	lr, [r4]
.L81:
	movs	r0, #0
.L83:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L82:
	ldr	r3, [r4, #16]
	ldr	r5, [r3]
	mov	r9, #48
	add	ip, r5, #-1
.L84:
	cmp	ip, r5
	bcc	.L87
	movs	r2, #0
	b	.L126
.L87:
	ldr	r2, [r3, #8]
	mla	r2, r9, ip, r2
	ldr	r1, [r2, #28]
	cmp	r1, r10
	bne	.L85
	ldr	r1, [r6]
	ldr	r0, [r2, #32]
	cmp	r0, r1
	bne	.L85
	ldrh	r2, [r2, #36]
	adds	r2, r2, #1
	uxth	r2, r2
.L126:
	ldr	r1, [r3, #4]
	str	r2, [sp, #8]
	cmp	r5, r1
	str	r10, [r4, #8]
	str	lr, [r4]
	bcc	.L88
	cmp	r1, #8
	mov	r2, r1
	it	cc
	movcc	r2, #8
	cmp	r1, r2, lsl #1
	lsl	r5, r2, #1
	bcc	.L89
.L91:
	bl	abort
.L85:
	add	ip, ip, #-1
	b	.L84
.L89:
	ldr	r1, .L129
	cmp	r5, r1
	bhi	.L91
	movs	r1, #96
	ldr	r0, [r3, #8]
	str	r3, [sp, #12]
	muls	r1, r2, r1
	bl	realloc
	cmp	r0, #0
	beq	.L91
	ldr	r3, [sp, #12]
	strd	r5, r0, [r3, #4]
.L88:
	ldr	r2, [r3]
	ldr	fp, [r3, #8]
	mov	r9, #48
	mul	r9, r9, r2
	adds	r2, r2, #1
	str	r2, [r3]
	movs	r0, #24
	bl	malloc
	add	r5, fp, r9
	ldr	r2, [r6]
	str	r0, [r5, #12]
	ldrb	r2, [r2, #4]	@ zero_extendqisi2
	strb	r2, [r5, #8]
	ldr	r2, [r7, #4]
	str	r2, [r0, #4]
	str	r0, [sp, #12]
	bl	furi_string_alloc
	ldr	r3, [sp, #12]
	ldr	r1, [r7]
	str	r0, [r3]
	ldr	r3, [r5, #12]
	ldr	r0, [r3]
	bl	furi_string_set
	ldr	r3, [r5, #12]
	ldr	r2, [r7, #8]
	str	r2, [r3, #8]
	ldr	r2, [r7, #12]
	str	r2, [r3, #12]
	add	r1, r5, #16
	cmp	r8, #0
	beq	.L93
	str	r1, [sp, #12]
	bl	furi_hal_rtc_get_timestamp
	mov	r3, #1000
	ldr	r1, [sp, #12]
	sdiv	r8, r8, r3
	add	r0, r0, r8
	bl	datetime_timestamp_to_datetime
.L94:
	ldr	r3, [r6]
	str	r3, [r5, #32]
	ldr	r3, [sp, #8]
	strh	r3, [r5, #36]	@ movhi
	ldr	r3, [r7, #16]	@ float
	str	r3, [r5, #40]	@ float
	ldr	r3, [r7, #20]	@ float
	str	r3, [r5, #44]	@ float
	str	r10, [r5, #28]
	bl	furi_string_alloc
	str	r0, [fp, r9]
	bl	flipper_format_string_alloc
	mov	r2, r7
	mov	r1, r0
	str	r0, [r5, #4]
	mov	r0, r6
	bl	subghz_protocol_decoder_base_serialize
	ldr	r3, [r6]
	cbz	r3, .L95
	ldr	r3, [r3, #12]
	cbz	r3, .L95
	ldr	r3, [r3, #36]
	cbz	r3, .L95
	ldr	r1, [fp, r9]
	mov	r0, r6
	blx	r3
.L128:
	ldrh	r3, [r4, #4]
	adds	r3, r3, #1
	uxth	r3, r3
	strh	r3, [r4, #4]	@ movhi
	movs	r0, #1
	b	.L83
.L93:
	mov	r0, r1
	bl	furi_hal_rtc_get_datetime
	b	.L94
.L95:
	bl	furi_string_alloc
	mov	r7, r0
	ldr	r0, [r5, #4]
	bl	flipper_format_rewind
	cbnz	r0, .L97
.L102:
	ldr	r2, .L129+4
.L127:
	ldr	r1, .L129+8
	movs	r0, #2
	bl	furi_log_print_format
.L98:
	mov	r0, r7
	bl	furi_string_free
	b	.L128
.L97:
	ldr	r2, [r4, #12]
	ldr	r1, .L129+12
	ldr	r0, [r5, #4]
	bl	flipper_format_read_string
	cbnz	r0, .L99
.L101:
	ldr	r2, .L129+16
	b	.L127
.L99:
	ldr	r0, [r4, #12]
	bl	furi_string_get_cstr
	ldr	r1, .L129+20
	bl	strcmp
	cbnz	r0, .L100
	ldr	r1, .L129+24
	ldr	r0, [r4, #12]
	bl	furi_string_set_str
	ldr	r1, .L129+28
	ldr	r0, [r5, #4]
	mov	r2, r7
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L101
	ldr	r0, [r4, #12]
	mov	r1, r7
	bl	furi_string_cat
.L100:
	ldr	r0, [r5, #4]
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L102
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	ldr	r1, .L129+32
	ldr	r0, [r5, #4]
	movs	r3, #8
	add	r2, sp, #16
	bl	flipper_format_read_hex
	cbnz	r0, .L103
	ldr	r2, .L129+36
	ldr	r1, .L129+8
	movs	r0, #5
	bl	furi_log_print_format
.L103:
	movs	r6, #0
	add	r3, sp, #16
	mov	r8, r6
	mov	r5, r6
.L104:
	adds	r6, r6, #1
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	uxtb	r6, r6
	lsls	r5, r5, #8
	cmp	r6, #8
	orr	r5, r5, r8, lsr #24
	orr	r8, r2, r8, lsl #8
	bne	.L104
	orrs	r3, r8, r5
	ldr	r6, [fp, r9]
	ldr	r0, [r4, #12]
	beq	.L105
	cbnz	r5, .L106
	bl	furi_string_get_cstr
	ldr	r1, .L129+40
	mov	r2, r0
	mov	r3, r8
	mov	r0, r6
	bl	furi_string_printf
	b	.L98
.L106:
	bl	furi_string_get_cstr
	ldr	r1, .L129+44
	str	r8, [sp]
	mov	r2, r0
	mov	r3, r5
	mov	r0, r6
	bl	furi_string_printf
	b	.L98
.L105:
	bl	furi_string_get_cstr
	ldr	r1, .L129+48
	mov	r2, r0
	mov	r0, r6
	bl	furi_string_printf
	b	.L98
.L130:
	.align	2
.L129:
	.word	89478485
	.word	.LC10
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.size	subghz_history_add_to_history, .-subghz_history_add_to_history
@ The same code is also used as:
	.global	subghz_history_get_last_index
	.thumb_set	subghz_history_get_last_index, subghz_history_get_item
