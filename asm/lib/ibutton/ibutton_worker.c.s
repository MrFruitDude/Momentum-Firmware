@ Main firmware build of lib/ibutton/ibutton_worker.c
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
	.file	"ibutton_worker.c"
	.text
	.section	.rodata.ibutton_worker_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"iButtonWorker\000"
	.section	.text.ibutton_worker_alloc,"ax",%progbits
	.align	1
	.global	ibutton_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_alloc, %function
ibutton_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r0, #36
	bl	malloc
	movs	r1, #8
	mov	r4, r0
	str	r5, [r0, #4]
	movs	r0, #1
	bl	furi_message_queue_alloc
	movs	r3, #0
	str	r0, [r4, #12]
	strb	r3, [r4, #8]
	ldr	r2, .L3
	ldr	r0, .L3+4
	mov	r3, r4
	mov	r1, #2048
	bl	furi_thread_alloc_ex
	str	r0, [r4, #16]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L4:
	.align	2
.L3:
	.word	ibutton_worker_thread
	.word	.LC0
	.size	ibutton_worker_alloc, .-ibutton_worker_alloc
	.section	.text.ibutton_worker_read_set_callback,"ax",%progbits
	.align	1
	.global	ibutton_worker_read_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_read_set_callback, %function
ibutton_worker_read_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L6
.L8:
	mov	ip, #2
	.syntax unified
	sukima57:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L8
	str	r1, [r0, #20]
	str	r2, [r0, #32]
	pop	{r3, pc}
	.size	ibutton_worker_read_set_callback, .-ibutton_worker_read_set_callback
	.section	.text.ibutton_worker_write_set_callback,"ax",%progbits
	.align	1
	.global	ibutton_worker_write_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_write_set_callback, %function
ibutton_worker_write_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L10
.L12:
	mov	ip, #2
	.syntax unified
	sukima82:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L12
	str	r1, [r0, #24]
	str	r2, [r0, #32]
	pop	{r3, pc}
	.size	ibutton_worker_write_set_callback, .-ibutton_worker_write_set_callback
	.section	.text.ibutton_worker_emulate_set_callback,"ax",%progbits
	.align	1
	.global	ibutton_worker_emulate_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_emulate_set_callback, %function
ibutton_worker_emulate_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L14
.L16:
	mov	ip, #2
	.syntax unified
	sukima107:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L16
	strd	r1, r2, [r0, #28]
	pop	{r3, pc}
	.size	ibutton_worker_emulate_set_callback, .-ibutton_worker_emulate_set_callback
	.section	.text.ibutton_worker_read_start,"ax",%progbits
	.align	1
	.global	ibutton_worker_read_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_read_start, %function
ibutton_worker_read_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	cbnz	r0, .L18
.L20:
	mov	ip, #2
	.syntax unified
	sukima131:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	movs	r4, #2
	str	r1, [sp, #4]
	ldr	r0, [r0, #12]
	strb	r4, [sp]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L20
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	ibutton_worker_read_start, .-ibutton_worker_read_start
	.section	.text.ibutton_worker_write_id_start,"ax",%progbits
	.align	1
	.global	ibutton_worker_write_id_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_write_id_start, %function
ibutton_worker_write_id_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L22
.L26:
	mov	ip, #2
	.syntax unified
	sukima165:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	cmp	r1, #0
	beq	.L26
	movs	r3, #3
	str	r1, [sp, #4]
	ldr	r0, [r0, #12]
	strb	r3, [sp]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L26
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ibutton_worker_write_id_start, .-ibutton_worker_write_id_start
	.section	.text.ibutton_worker_write_copy_start,"ax",%progbits
	.align	1
	.global	ibutton_worker_write_copy_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_write_copy_start, %function
ibutton_worker_write_copy_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L28
.L32:
	mov	ip, #2
	.syntax unified
	sukima202:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	cmp	r1, #0
	beq	.L32
	movs	r3, #4
	str	r1, [sp, #4]
	ldr	r0, [r0, #12]
	strb	r3, [sp]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L32
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ibutton_worker_write_copy_start, .-ibutton_worker_write_copy_start
	.section	.text.ibutton_worker_emulate_start,"ax",%progbits
	.align	1
	.global	ibutton_worker_emulate_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_emulate_start, %function
ibutton_worker_emulate_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L34
.L36:
	mov	ip, #2
	.syntax unified
	sukima239:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	movs	r3, #5
	str	r1, [sp, #4]
	ldr	r0, [r0, #12]
	strb	r3, [sp]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L36
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ibutton_worker_emulate_start, .-ibutton_worker_emulate_start
	.section	.text.ibutton_worker_stop,"ax",%progbits
	.align	1
	.global	ibutton_worker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_stop, %function
ibutton_worker_stop:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L38
.L40:
	mov	ip, #2
	.syntax unified
	sukima273:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	movs	r3, #0
	strd	r3, r3, [sp]
	ldr	r0, [r0, #12]
	movs	r3, #1
	mov	r2, #-1
	mov	r1, sp
	strb	r3, [sp]
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L40
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ibutton_worker_stop, .-ibutton_worker_stop
	.section	.text.ibutton_worker_free,"ax",%progbits
	.align	1
	.global	ibutton_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_free, %function
ibutton_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L42
	mov	ip, #2
	.syntax unified
	sukima308:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	ldr	r0, [r0, #12]
	bl	furi_message_queue_free
	ldr	r0, [r4, #16]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	ibutton_worker_free, .-ibutton_worker_free
	.section	.text.ibutton_worker_start_thread,"ax",%progbits
	.align	1
	.global	ibutton_worker_start_thread
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_start_thread, %function
ibutton_worker_start_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L44
	mov	ip, #2
	.syntax unified
	sukima332:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	pop	{r3, lr}
	ldr	r0, [r0, #16]
	b	furi_thread_start
	.size	ibutton_worker_start_thread, .-ibutton_worker_start_thread
	.section	.text.ibutton_worker_stop_thread,"ax",%progbits
	.align	1
	.global	ibutton_worker_stop_thread
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_stop_thread, %function
ibutton_worker_stop_thread:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L46
.L48:
	mov	ip, #2
	.syntax unified
	sukima354:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	movs	r3, #0
	ldr	r0, [r0, #12]
	mov	r2, #-1
	mov	r1, sp
	strd	r3, r3, [sp]
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L48
	ldr	r0, [r4, #16]
	bl	furi_thread_join
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	ibutton_worker_stop_thread, .-ibutton_worker_stop_thread
	.section	.text.ibutton_worker_switch_mode,"ax",%progbits
	.align	1
	.global	ibutton_worker_switch_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_switch_mode, %function
ibutton_worker_switch_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L50
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	add	r3, r5, r3, lsl #4
	mov	r4, r0
	mov	r6, r1
	ldr	r3, [r3, #12]
	add	r5, r5, r6, lsl #4
	blx	r3
	strb	r6, [r4, #8]
	ldr	r3, [r5, #4]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L51:
	.align	2
.L50:
	.word	ibutton_worker_modes
	.size	ibutton_worker_switch_mode, .-ibutton_worker_switch_mode
	.section	.rodata.ibutton_worker_thread.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"iButton worker error\000"
	.section	.text.ibutton_worker_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_thread, %function
ibutton_worker_thread:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r5, .L74
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	add	r3, r5, r3, lsl #4
	mov	r4, r0
	ldr	r3, [r3, #4]
.L72:
	blx	r3
	b	.L53
.L64:
	ldrb	r3, [sp]	@ zero_extendqisi2
	cmp	r3, #6
	bhi	.L53
	tbb	[pc, r3]
.L56:
	.byte	(.L62-.L56)/2
	.byte	(.L61-.L56)/2
	.byte	(.L60-.L56)/2
	.byte	(.L59-.L56)/2
	.byte	(.L58-.L56)/2
	.byte	(.L57-.L56)/2
	.byte	(.L55-.L56)/2
	.p2align 1
.L61:
	movs	r1, #0
	mov	r0, r4
	bl	ibutton_worker_switch_mode
	movs	r3, #0
	str	r3, [r4]
.L53:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	ldr	r0, [r4, #12]
	lsls	r3, r3, #4
	mov	r1, sp
	ldr	r2, [r5, r3]
	bl	furi_message_queue_get
	cmp	r0, #0
	beq	.L64
	adds	r0, r0, #2
	bne	.L63
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	add	r3, r5, r3, lsl #4
	mov	r0, r4
	ldr	r3, [r3, #8]
	b	.L72
.L60:
	ldr	r3, [sp, #4]
	str	r3, [r4]
	movs	r1, #1
.L73:
	mov	r0, r4
	bl	ibutton_worker_switch_mode
	b	.L53
.L59:
	ldr	r3, [sp, #4]
	str	r3, [r4]
	movs	r1, #2
	b	.L73
.L58:
	ldr	r3, [sp, #4]
	str	r3, [r4]
	movs	r1, #3
	b	.L73
.L57:
	ldr	r3, [sp, #4]
	str	r3, [r4]
	movs	r1, #4
	b	.L73
.L55:
	ldr	r3, [r4, #28]
	cmp	r3, #0
	beq	.L53
	ldr	r0, [r4, #32]
	movs	r1, #1
	blx	r3
	b	.L53
.L63:
	ldr	ip, .L74+4
	.syntax unified
	sukima505:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L62:
	movs	r1, #0
	mov	r0, r4
	bl	ibutton_worker_switch_mode
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	add	r3, r5, r3, lsl #4
	movs	r6, #0
	mov	r0, r4
	ldr	r3, [r3, #12]
	str	r6, [r4]
	blx	r3
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L75:
	.align	2
.L74:
	.word	ibutton_worker_modes
	.word	.LC1
	.size	ibutton_worker_thread, .-ibutton_worker_thread
	.section	.text.ibutton_worker_notify_emulate,"ax",%progbits
	.align	1
	.global	ibutton_worker_notify_emulate
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_notify_emulate, %function
ibutton_worker_notify_emulate:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #6
	movs	r2, #0
	mov	r1, sp
	ldr	r0, [r0, #12]
	strd	r2, r2, [sp]
	strb	r3, [sp]
	bl	furi_message_queue_put
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	ibutton_worker_notify_emulate, .-ibutton_worker_notify_emulate
	.section	.text.ibutton_worker_set_key_p,"ax",%progbits
	.align	1
	.global	ibutton_worker_set_key_p
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_set_key_p, %function
ibutton_worker_set_key_p:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0]
	bx	lr
	.size	ibutton_worker_set_key_p, .-ibutton_worker_set_key_p
