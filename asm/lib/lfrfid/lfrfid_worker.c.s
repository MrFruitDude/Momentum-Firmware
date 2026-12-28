@ Main firmware build of lib/lfrfid/lfrfid_worker.c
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
	.file	"lfrfid_worker.c"
	.text
	.section	.text.lfrfid_worker_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_thread, %function
lfrfid_worker_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L35
	mov	r4, r0
	movs	r5, #0
.L2:
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #255
	bl	furi_thread_flags_wait
	adds	r2, r0, #2
	beq	.L2
	lsls	r3, r0, #31
	bmi	.L3
	lsls	r1, r0, #29
	itt	mi
	movmi	r3, #1
	strbmi	r3, [r4, #4]
	lsls	r2, r0, #28
	itt	mi
	movmi	r3, #2
	strbmi	r3, [r4, #4]
	lsls	r3, r0, #27
	itt	mi
	movmi	r3, #3
	strbmi	r3, [r4, #4]
	lsls	r1, r0, #26
	itt	mi
	movmi	r3, #4
	strbmi	r3, [r4, #4]
	lsls	r2, r0, #25
	itt	mi
	movmi	r3, #5
	strbmi	r3, [r4, #4]
	lsls	r3, r0, #24
	itt	mi
	movmi	r3, #6
	strbmi	r3, [r4, #4]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	ldr	r3, [r6, r3, lsl #2]
	cbz	r3, .L10
	mov	r0, r4
	blx	r3
.L10:
	strb	r5, [r4, #4]
	b	.L2
.L3:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L36:
	.align	2
.L35:
	.word	lfrfid_worker_modes
	.size	lfrfid_worker_thread, .-lfrfid_worker_thread
	.section	.rodata.lfrfid_worker_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"LfrfidWorker\000"
	.section	.text.lfrfid_worker_alloc,"ax",%progbits
	.align	1
	.global	lfrfid_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_alloc, %function
lfrfid_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima82:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	movs	r0, #52
	bl	malloc
	movs	r3, #0
	mov	r4, r0
	strd	r3, r3, [r0, #24]
	strb	r3, [r0, #4]
	str	r3, [r0, #40]
	str	r3, [r0]
	str	r3, [r0, #8]
	ldr	r2, .L39
	mov	r3, r0
	mov	r1, #2048
	ldr	r0, .L39+4
	bl	furi_thread_alloc_ex
	str	r5, [r4, #44]
	str	r0, [r4, #16]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L40:
	.align	2
.L39:
	.word	lfrfid_worker_thread
	.word	.LC0
	.size	lfrfid_worker_alloc, .-lfrfid_worker_alloc
	.section	.text.lfrfid_worker_free,"ax",%progbits
	.align	1
	.global	lfrfid_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_free, %function
lfrfid_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L42
	mov	ip, #2
	.syntax unified
	sukima127:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	ldr	r0, [r0]
	cbz	r0, .L43
	bl	free
.L43:
	ldr	r0, [r4, #16]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	lfrfid_worker_free, .-lfrfid_worker_free
	.section	.text.lfrfid_worker_read_start,"ax",%progbits
	.align	1
	.global	lfrfid_worker_read_start
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_read_start, %function
lfrfid_worker_read_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L48
.L50:
	mov	ip, #2
	.syntax unified
	sukima157:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	cmp	r4, #0
	bne	.L50
	strb	r1, [r0, #20]
	str	r2, [r0, #24]
	str	r3, [r0, #40]
	ldr	r0, [r0, #16]
	bl	furi_thread_get_id
	pop	{r4, lr}
	movs	r1, #4
	b	furi_thread_flags_set
	.size	lfrfid_worker_read_start, .-lfrfid_worker_read_start
	.section	.text.lfrfid_worker_write_start,"ax",%progbits
	.align	1
	.global	lfrfid_worker_write_start
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_write_start, %function
lfrfid_worker_write_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	cbz	r4, .L52
	mov	ip, #2
	.syntax unified
	sukima187:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	strb	r1, [r0, #48]
	str	r2, [r0, #28]
	str	r3, [r0, #40]
	ldr	r0, [r0, #16]
	bl	furi_thread_get_id
	pop	{r4, lr}
	movs	r1, #8
	b	furi_thread_flags_set
	.size	lfrfid_worker_write_start, .-lfrfid_worker_write_start
	.section	.text.lfrfid_worker_write_and_set_pass_start,"ax",%progbits
	.align	1
	.global	lfrfid_worker_write_and_set_pass_start
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_write_and_set_pass_start, %function
lfrfid_worker_write_and_set_pass_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	strb	r1, [r0, #48]
	str	r3, [r0, #40]
	str	r2, [r0, #28]
	ldr	r0, [r0, #16]
	bl	furi_thread_get_id
	pop	{r3, lr}
	movs	r1, #16
	b	furi_thread_flags_set
	.size	lfrfid_worker_write_and_set_pass_start, .-lfrfid_worker_write_and_set_pass_start
	.section	.text.lfrfid_worker_emulate_start,"ax",%progbits
	.align	1
	.global	lfrfid_worker_emulate_start
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_emulate_start, %function
lfrfid_worker_emulate_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L55
.L57:
	mov	ip, #2
	.syntax unified
	sukima232:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L57
	strb	r1, [r0, #48]
	ldr	r0, [r0, #16]
	bl	furi_thread_get_id
	pop	{r3, lr}
	movs	r1, #32
	b	furi_thread_flags_set
	.size	lfrfid_worker_emulate_start, .-lfrfid_worker_emulate_start
	.section	.text.lfrfid_worker_set_filename,"ax",%progbits
	.align	1
	.global	lfrfid_worker_set_filename
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_set_filename, %function
lfrfid_worker_set_filename:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	cbz	r0, .L59
	bl	free
.L59:
	mov	r0, r5
	bl	strdup
	str	r0, [r4]
	pop	{r3, r4, r5, pc}
	.size	lfrfid_worker_set_filename, .-lfrfid_worker_set_filename
	.section	.text.lfrfid_worker_read_raw_start,"ax",%progbits
	.align	1
	.global	lfrfid_worker_read_raw_start
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_read_raw_start, %function
lfrfid_worker_read_raw_start:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, [sp, #16]
	mov	r4, r0
	cbnz	r0, .L64
.L66:
	mov	ip, #2
	.syntax unified
	sukima284:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	ldrb	r6, [r0, #4]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L66
	strb	r2, [r0, #20]
	str	r3, [r0, #32]
	str	r5, [r0, #40]
	bl	lfrfid_worker_set_filename
	ldr	r0, [r4, #16]
	bl	furi_thread_get_id
	pop	{r4, r5, r6, lr}
	movs	r1, #64
	b	furi_thread_flags_set
	.size	lfrfid_worker_read_raw_start, .-lfrfid_worker_read_raw_start
	.section	.text.lfrfid_worker_emulate_raw_start,"ax",%progbits
	.align	1
	.global	lfrfid_worker_emulate_raw_start
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_emulate_raw_start, %function
lfrfid_worker_emulate_raw_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L68
.L70:
	mov	ip, #2
	.syntax unified
	sukima318:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L70
	bl	lfrfid_worker_set_filename
	strd	r6, r5, [r4, #36]
	ldr	r0, [r4, #16]
	bl	furi_thread_get_id
	pop	{r4, r5, r6, lr}
	movs	r1, #128
	b	furi_thread_flags_set
	.size	lfrfid_worker_emulate_raw_start, .-lfrfid_worker_emulate_raw_start
	.section	.text.lfrfid_worker_stop,"ax",%progbits
	.align	1
	.global	lfrfid_worker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_stop, %function
lfrfid_worker_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima346:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	ldr	r0, [r0, #16]
	bl	furi_thread_get_id
	pop	{r3, lr}
	movs	r1, #2
	b	furi_thread_flags_set
	.size	lfrfid_worker_stop, .-lfrfid_worker_stop
	.section	.text.lfrfid_worker_start_thread,"ax",%progbits
	.align	1
	.global	lfrfid_worker_start_thread
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_start_thread, %function
lfrfid_worker_start_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L74
	mov	ip, #2
	.syntax unified
	sukima368:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L74:
	pop	{r3, lr}
	ldr	r0, [r0, #16]
	b	furi_thread_start
	.size	lfrfid_worker_start_thread, .-lfrfid_worker_start_thread
	.section	.text.lfrfid_worker_stop_thread,"ax",%progbits
	.align	1
	.global	lfrfid_worker_stop_thread
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_stop_thread, %function
lfrfid_worker_stop_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L76
	mov	ip, #2
	.syntax unified
	sukima389:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L76:
	ldr	r0, [r0, #16]
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
	ldr	r0, [r4, #16]
	pop	{r4, lr}
	b	furi_thread_join
	.size	lfrfid_worker_stop_thread, .-lfrfid_worker_stop_thread
	.section	.text.lfrfid_worker_check_for_stop,"ax",%progbits
	.align	1
	.global	lfrfid_worker_check_for_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_check_for_stop, %function
lfrfid_worker_check_for_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_thread_flags_get
	ubfx	r0, r0, #1, #1
	pop	{r3, pc}
	.size	lfrfid_worker_check_for_stop, .-lfrfid_worker_check_for_stop
	.section	.text.lfrfid_worker_dict_get_data_size,"ax",%progbits
	.align	1
	.global	lfrfid_worker_dict_get_data_size
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_worker_dict_get_data_size, %function
lfrfid_worker_dict_get_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #44]
	b	protocol_dict_get_data_size
	.size	lfrfid_worker_dict_get_data_size, .-lfrfid_worker_dict_get_data_size
