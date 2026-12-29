@ Main firmware build of applications/services/storage/storage_external_api.c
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
	.file	"storage_external_api.c"
	.text
	.section	.text.storage_internal_equivalent_path,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_internal_equivalent_path, %function
storage_internal_equivalent_path:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	sub	sp, sp, #40
	mov	r7, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L2
.L4:
	mov	ip, #2
	.syntax unified
	sukima16:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	bl	furi_event_flag_alloc
	strd	r8, r7, [sp, #8]
	mov	r4, r0
	strb	r6, [sp, #16]
	bl	furi_thread_get_current_id
	movs	r3, #27
	strd	r0, r4, [sp, #20]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r3, [sp, #32]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L4
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	storage_internal_equivalent_path, .-storage_internal_equivalent_path
	.section	.text.storage_file_close_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_close_callback, %function
storage_file_close_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	ldrb	r3, [r3]	@ zero_extendqisi2
	subs	r3, r3, #3
	cmp	r3, #1
	bhi	.L5
	movs	r1, #1
	b	furi_event_flag_set
.L5:
	bx	lr
	.size	storage_file_close_callback, .-storage_file_close_callback
	.section	.text.storage_file_read_underlying,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_read_underlying, %function
storage_file_read_underlying:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #40
	cmp	r2, #0
	beq	.L13
	cbnz	r0, .L9
.L16:
	mov	ip, #2
	.syntax unified
	sukima95:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldr	r5, [r0, #16]
	cmp	r5, #0
	beq	.L16
	tst	r2, #65536
	ite	eq
	moveq	r6, #2
	movne	r6, #35
	strd	r0, r1, [sp, #8]
	strh	r2, [sp, #16]	@ movhi
	str	r3, [sp, #20]
	bl	furi_event_flag_alloc
	strb	r6, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r5]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L16
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrh	r0, [sp]
.L8:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L13:
	mov	r0, r2
	b	.L8
	.size	storage_file_read_underlying, .-storage_file_read_underlying
	.section	.text.storage_file_exists.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_exists.part.0, %function
storage_file_exists.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima156:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	storage_file_exists.part.0, .-storage_file_exists.part.0
	.thumb_set storage_simply_mkdir.part.0,storage_file_exists.part.0
	.thumb_set storage_simply_remove.part.0,storage_file_exists.part.0
	.thumb_set storage_get_pubsub.part.0,storage_file_exists.part.0
	.thumb_set storage_file_is_dir.part.0,storage_file_exists.part.0
	.thumb_set storage_file_is_open.part.0,storage_file_exists.part.0
	.thumb_set storage_file_alloc.part.0,storage_file_exists.part.0
	.thumb_set storage_file_write.part.0,storage_file_exists.part.0
	.thumb_set storage_file_get_error.part.0,storage_file_exists.part.0
	.thumb_set storage_common_exists.part.0,storage_file_exists.part.0
	.thumb_set storage_dir_exists.part.0,storage_file_exists.part.0
	.section	.rodata.storage_file_close.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"File %p - %p closed\000"
.LC1:
	.ascii	"StorageApi\000"
	.section	.text.storage_file_close,"ax",%progbits
	.align	1
	.global	storage_file_close
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_close, %function
storage_file_close:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #52
	cbnz	r0, .L19
.L23:
	mov	ip, #2
	.syntax unified
	sukima172:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	ldr	r5, [r0, #16]
	cmp	r5, #0
	beq	.L23
	bl	furi_event_flag_alloc
	movs	r7, #1
	movs	r3, #0
	strd	r3, r3, [sp, #20]
	str	r3, [sp, #28]
	strb	r7, [sp, #36]
	add	r3, sp, #16
	str	r0, [sp, #32]
	str	r3, [sp, #40]
	mov	r6, r0
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #16]
	mov	r2, #-1
	add	r1, sp, #32
	str	r3, [sp, #44]
	bl	furi_message_queue_put
	mov	r5, r0
	cmp	r0, #0
	bne	.L23
	mov	r2, r0
	mov	r1, r7
	mov	r3, #-1
	mov	r0, r6
	bl	furi_event_flag_wait
	mov	r0, r6
	bl	furi_event_flag_free
	ldr	r3, [r4]
	ldr	r2, .L24
	ldr	r1, .L24+4
	add	r3, r3, #-536870912
	str	r3, [sp]
	movs	r0, #6
	add	r3, r4, #-536870912
	bl	furi_log_print_format
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	strb	r5, [r4, #4]
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L25:
	.align	2
.L24:
	.word	.LC0
	.word	.LC1
	.size	storage_file_close, .-storage_file_close
	.section	.text.storage_file_read_at,"ax",%progbits
	.align	1
	.global	storage_file_read_at
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_read_at, %function
storage_file_read_at:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	mov	r4, r1
	mov	r1, r2
	mov	r2, r3
	orr	r2, r2, #65536
	mov	r3, r4
	ldr	r4, [sp], #4
	b	storage_file_read_underlying
	.size	storage_file_read_at, .-storage_file_read_at
	.section	.text.storage_file_seek,"ax",%progbits
	.align	1
	.global	storage_file_seek
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_seek, %function
storage_file_seek:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	sub	sp, sp, #40
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L28
.L32:
	mov	ip, #2
	.syntax unified
	sukima271:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r8, [r0, #16]
	cmp	r8, #0
	beq	.L32
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	movs	r3, #4
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r8]
	strb	r6, [sp, #16]
	strd	r5, r7, [sp, #8]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L32
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	storage_file_seek, .-storage_file_seek
	.section	.text.storage_file_tell,"ax",%progbits
	.align	1
	.global	storage_file_tell
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_tell, %function
storage_file_tell:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	cbnz	r0, .L34
.L38:
	mov	ip, #2
	.syntax unified
	sukima330:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L38
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #5
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r6]
	str	r5, [sp, #8]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L38
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrd	r0, [sp]
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_file_tell, .-storage_file_tell
	.section	.text.storage_file_expand,"ax",%progbits
	.align	1
	.global	storage_file_expand
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_expand, %function
storage_file_expand:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r2
	sub	sp, sp, #40
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L40
.L44:
	mov	ip, #2
	.syntax unified
	sukima392:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	ldr	r8, [r0, #16]
	cmp	r8, #0
	beq	.L44
	bl	furi_event_flag_alloc
	movs	r3, #28
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r8]
	str	r5, [sp, #8]
	strd	r7, r6, [sp, #16]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L44
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	storage_file_expand, .-storage_file_expand
	.section	.text.storage_file_truncate,"ax",%progbits
	.align	1
	.global	storage_file_truncate
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_truncate, %function
storage_file_truncate:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	cbnz	r0, .L46
.L50:
	mov	ip, #2
	.syntax unified
	sukima449:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L50
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #6
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r6]
	str	r5, [sp, #8]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L50
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_file_truncate, .-storage_file_truncate
	.section	.text.storage_file_size,"ax",%progbits
	.align	1
	.global	storage_file_size
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_size, %function
storage_file_size:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	cbnz	r0, .L52
.L56:
	mov	ip, #2
	.syntax unified
	sukima509:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L56
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #7
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r6]
	str	r5, [sp, #8]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L56
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrd	r0, [sp]
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_file_size, .-storage_file_size
	.section	.text.storage_file_sync,"ax",%progbits
	.align	1
	.global	storage_file_sync
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_sync, %function
storage_file_sync:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	cbnz	r0, .L58
.L62:
	mov	ip, #2
	.syntax unified
	sukima569:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L62
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #8
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, r3
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r6]
	str	r5, [sp, #8]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L62
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_file_sync, .-storage_file_sync
	.section	.text.storage_file_eof,"ax",%progbits
	.align	1
	.global	storage_file_eof
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_eof, %function
storage_file_eof:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	cbnz	r0, .L64
.L68:
	mov	ip, #2
	.syntax unified
	sukima629:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L68
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #9
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r6]
	str	r5, [sp, #8]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L68
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_file_eof, .-storage_file_eof
	.section	.rodata.storage_dir_close.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Dir %p - %p closed\000"
	.section	.text.storage_dir_close,"ax",%progbits
	.align	1
	.global	storage_dir_close
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_dir_close, %function
storage_dir_close:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	sp, sp, #48
	cbnz	r0, .L70
.L74:
	mov	ip, #2
	.syntax unified
	sukima689:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	ldr	r5, [r0, #16]
	cmp	r5, #0
	beq	.L74
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #20]
	str	r3, [sp, #28]
	movs	r3, #11
	strb	r3, [sp, #36]
	add	r3, sp, #16
	str	r0, [sp, #32]
	str	r3, [sp, #40]
	mov	r6, r0
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #16]
	mov	r2, #-1
	add	r1, sp, #32
	str	r3, [sp, #44]
	bl	furi_message_queue_put
	mov	r5, r0
	cmp	r0, #0
	bne	.L74
	mov	r2, r0
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r6
	bl	furi_event_flag_wait
	mov	r0, r6
	bl	furi_event_flag_free
	ldr	r3, [r4]
	ldr	r2, .L75
	ldr	r1, .L75+4
	add	r3, r3, #-536870912
	str	r3, [sp]
	movs	r0, #6
	add	r3, r4, #-536870912
	bl	furi_log_print_format
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	strb	r5, [r4, #4]
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
.L76:
	.align	2
.L75:
	.word	.LC2
	.word	.LC1
	.size	storage_dir_close, .-storage_dir_close
	.section	.text.storage_dir_read,"ax",%progbits
	.align	1
	.global	storage_dir_read
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_dir_read, %function
storage_dir_read:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r1
	sub	sp, sp, #44
	mov	r7, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L78
.L82:
	mov	ip, #2
	.syntax unified
	sukima770:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	ldr	r9, [r0, #16]
	cmp	r9, #0
	beq	.L82
	bl	furi_event_flag_alloc
	movs	r3, #12
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r9]
	str	r7, [sp, #16]
	strd	r5, r8, [sp, #8]
	strh	r6, [sp, #20]	@ movhi
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L82
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	storage_dir_read, .-storage_dir_read
	.section	.text.storage_dir_rewind,"ax",%progbits
	.align	1
	.global	storage_dir_rewind
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_dir_rewind, %function
storage_dir_rewind:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	cbnz	r0, .L84
.L88:
	mov	ip, #2
	.syntax unified
	sukima828:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L88
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #13
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r6]
	str	r5, [sp, #8]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L88
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_dir_rewind, .-storage_dir_rewind
	.section	.text.storage_dir_tell,"ax",%progbits
	.align	1
	.global	storage_dir_tell
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_dir_tell, %function
storage_dir_tell:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r1
	sub	sp, sp, #44
	mov	r5, r0
	cbnz	r0, .L90
.L94:
	mov	ip, #2
	.syntax unified
	sukima889:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	ldr	r7, [r0, #16]
	cmp	r7, #0
	beq	.L94
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	movs	r3, #14
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r7]
	str	r3, [sp, #32]
	strd	r5, r6, [sp, #8]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L94
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	storage_dir_tell, .-storage_dir_tell
	.section	.text.storage_dir_seek,"ax",%progbits
	.align	1
	.global	storage_dir_seek
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_dir_seek, %function
storage_dir_seek:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r1
	sub	sp, sp, #44
	mov	r5, r0
	cbnz	r0, .L96
.L100:
	mov	ip, #2
	.syntax unified
	sukima948:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L96:
	ldr	r7, [r0, #16]
	cmp	r7, #0
	beq	.L100
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	movs	r3, #15
	strb	r3, [sp, #28]
	str	r0, [sp, #24]
	add	r3, sp, #8
	mov	r2, #-1
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r7]
	str	r3, [sp, #32]
	strd	r5, r6, [sp, #8]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L100
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	storage_dir_seek, .-storage_dir_seek
	.section	.text.storage_common_timestamp,"ax",%progbits
	.align	1
	.global	storage_common_timestamp
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_timestamp, %function
storage_common_timestamp:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	sub	sp, sp, #44
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L102
.L104:
	mov	ip, #2
	.syntax unified
	sukima1008:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L102:
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	mov	r4, r0
	strd	r7, r6, [sp, #8]
	bl	furi_thread_get_current_id
	movs	r3, #16
	str	r0, [sp, #16]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L104
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	storage_common_timestamp, .-storage_common_timestamp
	.section	.text.storage_common_stat,"ax",%progbits
	.align	1
	.global	storage_common_stat
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_stat, %function
storage_common_stat:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	sub	sp, sp, #44
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L106
.L108:
	mov	ip, #2
	.syntax unified
	sukima1067:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L106:
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	mov	r4, r0
	strd	r7, r6, [sp, #8]
	bl	furi_thread_get_current_id
	movs	r3, #17
	str	r0, [sp, #16]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L108
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	storage_common_stat, .-storage_common_stat
	.section	.text.storage_file_exists,"ax",%progbits
	.align	1
	.global	storage_file_exists
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_exists, %function
storage_file_exists:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L110
	bl	storage_file_exists.part.0
.L110:
	mov	r2, sp
	bl	storage_common_stat
	cbnz	r0, .L112
	mov	r0, sp
	bl	file_info_is_dir
	eor	r0, r0, #1
	uxtb	r0, r0
.L111:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L112:
	movs	r0, #0
	b	.L111
	.size	storage_file_exists, .-storage_file_exists
	.section	.text.storage_dir_exists,"ax",%progbits
	.align	1
	.global	storage_dir_exists
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_dir_exists, %function
storage_dir_exists:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L114
	bl	storage_dir_exists.part.0
.L114:
	mov	r2, sp
	bl	storage_common_stat
	cbnz	r0, .L116
	mov	r0, sp
	bl	file_info_is_dir
.L115:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L116:
	movs	r0, #0
	b	.L115
	.size	storage_dir_exists, .-storage_dir_exists
	.section	.text.storage_common_remove,"ax",%progbits
	.align	1
	.global	storage_common_remove
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_remove, %function
storage_common_remove:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #40
	mov	r5, r0
	cbnz	r0, .L118
.L120:
	mov	ip, #2
	.syntax unified
	sukima1202:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	mov	r4, r0
	str	r3, [sp, #20]
	str	r6, [sp, #8]
	bl	furi_thread_get_current_id
	movs	r3, #18
	str	r0, [sp, #12]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L120
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_common_remove, .-storage_common_remove
	.section	.text.storage_common_mkdir,"ax",%progbits
	.align	1
	.global	storage_common_mkdir
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_mkdir, %function
storage_common_mkdir:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #40
	mov	r5, r0
	cbnz	r0, .L122
.L124:
	mov	ip, #2
	.syntax unified
	sukima1262:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L122:
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	mov	r4, r0
	str	r3, [sp, #20]
	str	r6, [sp, #8]
	bl	furi_thread_get_current_id
	movs	r3, #19
	str	r0, [sp, #12]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L124
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_common_mkdir, .-storage_common_mkdir
	.section	.text.storage_common_fs_info,"ax",%progbits
	.align	1
	.global	storage_common_fs_info
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_fs_info, %function
storage_common_fs_info:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	sub	sp, sp, #40
	mov	r7, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L126
.L128:
	mov	ip, #2
	.syntax unified
	sukima1324:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L126:
	bl	furi_event_flag_alloc
	strd	r8, r7, [sp, #8]
	mov	r4, r0
	str	r6, [sp, #16]
	bl	furi_thread_get_current_id
	movs	r3, #20
	strd	r0, r4, [sp, #20]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r3, [sp, #32]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L128
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	storage_common_fs_info, .-storage_common_fs_info
	.section	.text.storage_common_resolve_path_and_ensure_app_directory,"ax",%progbits
	.align	1
	.global	storage_common_resolve_path_and_ensure_app_directory
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_resolve_path_and_ensure_app_directory, %function
storage_common_resolve_path_and_ensure_app_directory:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #40
	mov	r5, r0
	cbnz	r0, .L130
.L132:
	mov	ip, #2
	.syntax unified
	sukima1380:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L130:
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	mov	r4, r0
	str	r3, [sp, #20]
	str	r6, [sp, #8]
	bl	furi_thread_get_current_id
	movs	r3, #25
	str	r0, [sp, #12]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L132
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_common_resolve_path_and_ensure_app_directory, .-storage_common_resolve_path_and_ensure_app_directory
	.section	.text.storage_common_exists,"ax",%progbits
	.align	1
	.global	storage_common_exists
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_exists, %function
storage_common_exists:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L134
	bl	storage_common_exists.part.0
.L134:
	mov	r2, sp
	bl	storage_common_stat
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	storage_common_exists, .-storage_common_exists
	.section	.text.storage_common_equivalent_path,"ax",%progbits
	.align	1
	.global	storage_common_equivalent_path
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_equivalent_path, %function
storage_common_equivalent_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	b	storage_internal_equivalent_path
	.size	storage_common_equivalent_path, .-storage_common_equivalent_path
	.section	.text.storage_common_is_subdir,"ax",%progbits
	.align	1
	.global	storage_common_is_subdir
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_is_subdir, %function
storage_common_is_subdir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	b	storage_internal_equivalent_path
	.size	storage_common_is_subdir, .-storage_common_is_subdir
	.section	.rodata.storage_common_copy.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"%s%s\000"
	.section	.text.storage_common_copy,"ax",%progbits
	.align	1
	.global	storage_common_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_copy, %function
storage_common_copy:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r1
	sub	sp, sp, #44
	mov	r8, r2
	mov	r5, r0
	cbnz	r0, .L138
	mov	ip, #2
	.syntax unified
	sukima1483:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L138:
	add	r2, sp, #8
	bl	storage_common_stat
	mov	r4, r0
	cbnz	r0, .L139
	add	r0, sp, #8
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L140
	mov	r2, r8
	mov	r1, r9
	mov	r0, r5
	bl	storage_common_is_subdir
	cmp	r0, #0
	bne	.L151
	mov	r1, r8
	mov	r0, r5
	bl	storage_common_mkdir
	mov	r4, r0
	mov	r0, r5
	bl	dir_walk_alloc
	mov	r6, r0
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r10, r0
	bl	furi_string_alloc
	mov	fp, r0
	cbnz	r4, .L142
	mov	r1, r9
	mov	r0, r6
	bl	dir_walk_open
	cbnz	r0, .L143
.L163:
	mov	r0, r6
	bl	dir_walk_get_error
.L162:
	mov	r4, r0
.L142:
	mov	r0, r10
	bl	furi_string_free
	mov	r0, fp
	bl	furi_string_free
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	dir_walk_free
.L139:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L143:
	add	r2, sp, #24
	mov	r1, r7
	mov	r0, r6
	bl	dir_walk_read
	cmp	r0, #1
	beq	.L163
	cmp	r0, #2
	beq	.L142
	mov	r1, r7
	mov	r0, fp
	bl	furi_string_set
	mov	r0, r9
	bl	strlen
	mov	r1, r0
	mov	r0, r7
	bl	furi_string_right
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r1, .L164
	mov	r3, r0
	mov	r2, r8
	mov	r0, r10
	bl	furi_string_printf
	add	r0, sp, #24
	bl	file_info_is_dir
	cbz	r0, .L145
	mov	r0, r10
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	storage_common_mkdir
.L146:
	cmp	r0, #0
	beq	.L143
	b	.L162
.L145:
	mov	r0, fp
	bl	furi_string_get_cstr
	str	r0, [sp, #4]
	mov	r0, r10
	bl	furi_string_get_cstr
	ldr	r1, [sp, #4]
	mov	r2, r0
	mov	r0, r5
	bl	storage_common_copy
	b	.L146
.L151:
	movs	r4, #6
	b	.L139
.L140:
	mov	r0, r5
	bl	file_stream_alloc
	mov	r6, r0
	mov	r0, r5
	bl	file_stream_alloc
	movs	r3, #1
	mov	r5, r0
	mov	r2, r3
	mov	r1, r9
	mov	r0, r6
	bl	file_stream_open
	cbz	r0, .L148
	movs	r3, #8
	movs	r2, #2
	mov	r1, r8
	mov	r0, r5
	bl	file_stream_open
	cbz	r0, .L148
	mov	r1, r5
	mov	r0, r6
	bl	stream_copy_full
.L148:
	mov	r0, r6
	bl	file_stream_get_error
	mov	r4, r0
	cbnz	r0, .L150
	mov	r0, r5
	bl	file_stream_get_error
	mov	r4, r0
.L150:
	mov	r0, r6
	bl	stream_free
	mov	r0, r5
	bl	stream_free
	b	.L139
.L165:
	.align	2
.L164:
	.word	.LC3
	.size	storage_common_copy, .-storage_common_copy
	.section	.text.storage_error_get_desc,"ax",%progbits
	.align	1
	.global	storage_error_get_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_error_get_desc, %function
storage_error_get_desc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	filesystem_api_error_get_desc
	.size	storage_error_get_desc, .-storage_error_get_desc
	.section	.text.storage_file_get_error,"ax",%progbits
	.align	1
	.global	storage_file_get_error
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_get_error, %function
storage_file_get_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L168
	bl	storage_file_get_error.part.0
.L168:
	ldrb	r0, [r0, #5]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	storage_file_get_error, .-storage_file_get_error
	.section	.text.storage_file_read,"ax",%progbits
	.align	1
	.global	storage_file_read
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_read, %function
storage_file_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r0
	mov	r9, r1
	mov	r5, r2
	movs	r4, #0
	movw	r10, #65535
.L171:
	sub	r8, r5, r4
	cmp	r8, r10
	it	cs
	movcs	r8, r10
	add	r1, r9, r4
	movs	r3, #0
	mov	r2, r8
	mov	r0, r6
	bl	storage_file_read_underlying
	mov	r7, r0
	add	r4, r4, r0
	mov	r0, r6
	bl	storage_file_get_error
	cbnz	r0, .L169
	cmp	r8, r7
	bne	.L169
	cmp	r5, r4
	bne	.L171
.L169:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	storage_file_read, .-storage_file_read
	.section	.text.storage_file_write,"ax",%progbits
	.align	1
	.global	storage_file_write
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_write, %function
storage_file_write:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r6, r2
	str	r1, [sp]
	mov	r5, r0
	cbnz	r0, .L179
	bl	storage_file_write.part.0
.L179:
	movs	r4, #0
	movw	r10, #65535
	mov	r9, r4
	mov	fp, #3
.L174:
	cmp	r4, r6
	bne	.L175
	mov	r0, r5
	bl	storage_file_get_error
.L173:
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L175:
	ldr	r3, [r5, #16]
	cbnz	r3, .L177
.L181:
	mov	ip, #2
	.syntax unified
	sukima1794:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L177:
	sub	r8, r6, r4
	cmp	r8, r10
	it	cs
	movcs	r8, r10
	str	r3, [sp, #4]
	bl	furi_event_flag_alloc
	ldr	r3, [sp]
	strb	fp, [sp, #36]
	adds	r2, r3, r4
	add	r3, sp, #8
	str	r3, [sp, #44]
	ldr	r3, [sp, #4]
	str	r2, [sp, #20]
	add	r2, sp, #16
	str	r0, [sp, #32]
	str	r2, [sp, #40]
	mov	r7, r0
	mov	r2, #-1
	ldr	r0, [r3]
	str	r5, [sp, #16]
	add	r1, sp, #32
	strd	r9, r9, [sp, #24]
	strh	r8, [sp, #24]	@ movhi
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L181
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r7
	bl	furi_event_flag_wait
	mov	r0, r7
	bl	furi_event_flag_free
	ldrh	r7, [sp, #8]
	mov	r0, r5
	add	r4, r4, r7
	bl	storage_file_get_error
	cmp	r0, #0
	bne	.L173
	cmp	r8, r7
	bne	.L173
	cmp	r6, r4
	bne	.L174
	b	.L173
	.size	storage_file_write, .-storage_file_write
	.section	.text.storage_file_copy_to_file,"ax",%progbits
	.align	1
	.global	storage_file_copy_to_file
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_copy_to_file, %function
storage_file_copy_to_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r1
	mov	r4, r2
	mov	r7, r0
	cbnz	r0, .L183
.L190:
	mov	ip, #2
	.syntax unified
	sukima1864:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L183:
	cmp	r1, #0
	beq	.L190
	cmp	r2, #1
	mov	r0, r2
	it	cc
	movcc	r0, #1
	cmp	r0, #2048
	it	cs
	movcs	r0, #2048
	bl	malloc
	mov	r5, r0
.L185:
	cbnz	r4, .L189
.L188:
	mov	r0, r5
	bl	free
	clz	r0, r4
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L189:
	cmp	r4, #2048
	mov	r9, r4
	it	cs
	movcs	r9, #2048
	mov	r2, r9
	mov	r1, r5
	mov	r0, r7
	bl	storage_file_read
	cmp	r0, r9
	mov	r6, r0
	bne	.L188
	mov	r2, r0
	mov	r1, r5
	mov	r0, r8
	bl	storage_file_write
	cmp	r0, r6
	bne	.L188
	subs	r4, r4, r0
	b	.L185
	.size	storage_file_copy_to_file, .-storage_file_copy_to_file
	.section	.text.storage_file_get_internal_error,"ax",%progbits
	.align	1
	.global	storage_file_get_internal_error
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_get_internal_error, %function
storage_file_get_internal_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L192
	mov	ip, #2
	.syntax unified
	sukima1930:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L192:
	ldr	r0, [r0, #8]
	pop	{r3, pc}
	.size	storage_file_get_internal_error, .-storage_file_get_internal_error
	.section	.text.storage_file_get_error_desc,"ax",%progbits
	.align	1
	.global	storage_file_get_error_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_get_error_desc, %function
storage_file_get_error_desc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L194
	mov	ip, #2
	.syntax unified
	sukima1951:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L194:
	pop	{r3, lr}
	ldrb	r0, [r0, #5]	@ zero_extendqisi2
	b	filesystem_api_error_get_desc
	.size	storage_file_get_error_desc, .-storage_file_get_error_desc
	.section	.text.storage_sd_format,"ax",%progbits
	.align	1
	.global	storage_sd_format
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_sd_format, %function
storage_sd_format:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #44
	cbnz	r0, .L196
.L198:
	mov	ip, #2
	.syntax unified
	sukima1975:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L196:
	bl	furi_event_flag_alloc
	add	r3, sp, #8
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #21
	strb	r2, [sp, #28]
	str	r0, [sp, #32]
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L198
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
	.size	storage_sd_format, .-storage_sd_format
	.section	.text.storage_sd_unmount,"ax",%progbits
	.align	1
	.global	storage_sd_unmount
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_sd_unmount, %function
storage_sd_unmount:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #44
	cbnz	r0, .L200
.L202:
	mov	ip, #2
	.syntax unified
	sukima2030:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L200:
	bl	furi_event_flag_alloc
	add	r3, sp, #8
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #22
	strb	r2, [sp, #28]
	str	r0, [sp, #32]
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L202
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
	.size	storage_sd_unmount, .-storage_sd_unmount
	.section	.text.storage_sd_mount,"ax",%progbits
	.align	1
	.global	storage_sd_mount
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_sd_mount, %function
storage_sd_mount:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #44
	cbnz	r0, .L204
.L206:
	mov	ip, #2
	.syntax unified
	sukima2085:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L204:
	bl	furi_event_flag_alloc
	add	r3, sp, #8
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #26
	strb	r2, [sp, #28]
	str	r0, [sp, #32]
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L206
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
	.size	storage_sd_mount, .-storage_sd_mount
	.section	.text.storage_sd_info,"ax",%progbits
	.align	1
	.global	storage_sd_info
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_sd_info, %function
storage_sd_info:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #40
	mov	r5, r0
	cbnz	r0, .L208
.L210:
	mov	ip, #2
	.syntax unified
	sukima2141:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L208:
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	str	r3, [sp, #20]
	movs	r3, #23
	str	r0, [sp, #24]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	mov	r4, r0
	add	r1, sp, #24
	ldr	r0, [r5]
	str	r6, [sp, #8]
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L210
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_sd_info, .-storage_sd_info
	.section	.text.storage_sd_status,"ax",%progbits
	.align	1
	.global	storage_sd_status
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_sd_status, %function
storage_sd_status:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #44
	cbnz	r0, .L212
.L214:
	mov	ip, #2
	.syntax unified
	sukima2197:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L212:
	bl	furi_event_flag_alloc
	add	r3, sp, #8
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #24
	strb	r2, [sp, #28]
	str	r0, [sp, #32]
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L214
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
	.size	storage_sd_status, .-storage_sd_status
	.section	.rodata.storage_virtual_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"VirtualInit %p - %p %s\000"
	.section	.text.storage_virtual_init,"ax",%progbits
	.align	1
	.global	storage_virtual_init
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_virtual_init, %function
storage_virtual_init:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	sub	sp, sp, #48
	mov	r6, r0
	cbnz	r0, .L216
.L220:
	mov	ip, #2
	.syntax unified
	sukima2253:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L216:
	cmp	r1, #0
	beq	.L220
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #20]
	str	r3, [sp, #28]
	movs	r3, #30
	strb	r3, [sp, #36]
	add	r3, sp, #16
	str	r0, [sp, #32]
	str	r3, [sp, #40]
	mov	r2, #-1
	add	r3, sp, #8
	mov	r5, r0
	add	r1, sp, #32
	ldr	r0, [r6]
	str	r4, [sp, #16]
	str	r3, [sp, #44]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L220
	movs	r1, #1
	mov	r3, #-1
	mov	r0, r5
	bl	furi_event_flag_wait
	mov	r0, r5
	bl	furi_event_flag_free
	ldrb	r6, [sp, #8]	@ zero_extendqisi2
	ldr	r3, [r4]
	mov	r0, r6
	add	r5, r3, #-536870912
	bl	filesystem_api_error_get_desc
	ldr	r2, .L221
	ldr	r1, .L221+4
	strd	r5, r0, [sp]
	add	r3, r4, #-536870912
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r6
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
.L222:
	.align	2
.L221:
	.word	.LC4
	.word	.LC1
	.size	storage_virtual_init, .-storage_virtual_init
	.section	.rodata.storage_virtual_format.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"VirtualFormat %s\000"
	.section	.text.storage_virtual_format,"ax",%progbits
	.align	1
	.global	storage_virtual_format
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_virtual_format, %function
storage_virtual_format:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #44
	cbnz	r0, .L224
.L226:
	mov	ip, #2
	.syntax unified
	sukima2331:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L224:
	bl	furi_event_flag_alloc
	add	r3, sp, #8
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #31
	strb	r2, [sp, #28]
	str	r0, [sp, #32]
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L226
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r0, r4
	bl	filesystem_api_error_get_desc
	ldr	r2, .L227
	ldr	r1, .L227+4
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L228:
	.align	2
.L227:
	.word	.LC5
	.word	.LC1
	.size	storage_virtual_format, .-storage_virtual_format
	.section	.rodata.storage_virtual_mount.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"VirtualMount %s\000"
	.section	.text.storage_virtual_mount,"ax",%progbits
	.align	1
	.global	storage_virtual_mount
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_virtual_mount, %function
storage_virtual_mount:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #44
	cbnz	r0, .L230
.L232:
	mov	ip, #2
	.syntax unified
	sukima2401:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L230:
	bl	furi_event_flag_alloc
	add	r3, sp, #8
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #32
	strb	r2, [sp, #28]
	str	r0, [sp, #32]
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L232
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r0, r4
	bl	filesystem_api_error_get_desc
	ldr	r2, .L233
	ldr	r1, .L233+4
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L234:
	.align	2
.L233:
	.word	.LC6
	.word	.LC1
	.size	storage_virtual_mount, .-storage_virtual_mount
	.section	.rodata.storage_virtual_unmount.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"VirtualUnmount %s\000"
	.section	.text.storage_virtual_unmount,"ax",%progbits
	.align	1
	.global	storage_virtual_unmount
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_virtual_unmount, %function
storage_virtual_unmount:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #44
	cbnz	r0, .L236
.L238:
	mov	ip, #2
	.syntax unified
	sukima2471:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L236:
	bl	furi_event_flag_alloc
	add	r3, sp, #8
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #33
	strb	r2, [sp, #28]
	str	r0, [sp, #32]
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L238
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r0, r4
	bl	filesystem_api_error_get_desc
	ldr	r2, .L239
	ldr	r1, .L239+4
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L240:
	.align	2
.L239:
	.word	.LC7
	.word	.LC1
	.size	storage_virtual_unmount, .-storage_virtual_unmount
	.section	.rodata.storage_virtual_quit.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"VirtualQuit %s\000"
	.section	.text.storage_virtual_quit,"ax",%progbits
	.align	1
	.global	storage_virtual_quit
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_virtual_quit, %function
storage_virtual_quit:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #44
	cbnz	r0, .L242
.L244:
	mov	ip, #2
	.syntax unified
	sukima2541:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L242:
	bl	furi_event_flag_alloc
	add	r3, sp, #8
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, r3
	bl	memset
	movs	r2, #34
	strb	r2, [sp, #28]
	str	r0, [sp, #32]
	mov	r2, #-1
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L244
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r0, r4
	bl	filesystem_api_error_get_desc
	ldr	r2, .L245
	ldr	r1, .L245+4
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L246:
	.align	2
.L245:
	.word	.LC8
	.word	.LC1
	.size	storage_virtual_quit, .-storage_virtual_quit
	.section	.rodata.storage_file_alloc.str1.1,"aMS",%progbits,1
@ Furi log format
.LC9:
	.ascii	"File/Dir %p alloc\000"
	.section	.text.storage_file_alloc,"ax",%progbits
	.align	1
	.global	storage_file_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_alloc, %function
storage_file_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L248
	bl	storage_file_alloc.part.0
.L248:
	movs	r0, #24
	bl	malloc
	movs	r3, #0
	strd	r3, r5, [r0, #12]
	mov	r4, r0
	strb	r3, [r0, #4]
	ldr	r2, .L249
	ldr	r1, .L249+4
	add	r3, r0, #-536870912
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L250:
	.align	2
.L249:
	.word	.LC9
	.word	.LC1
	.size	storage_file_alloc, .-storage_file_alloc
	.section	.text.storage_file_set_dir,"ax",%progbits
	.align	1
	.global	storage_file_set_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_set_dir, %function
storage_file_set_dir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L252
	mov	ip, #2
	.syntax unified
	sukima2646:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L252:
	str	r1, [r0, #12]
	pop	{r3, pc}
	.size	storage_file_set_dir, .-storage_file_set_dir
	.section	.text.storage_file_is_open,"ax",%progbits
	.align	1
	.global	storage_file_is_open
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_is_open, %function
storage_file_is_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L254
	bl	storage_file_is_open.part.0
.L254:
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	storage_file_is_open, .-storage_file_is_open
	.section	.text.storage_file_is_dir,"ax",%progbits
	.align	1
	.global	storage_file_is_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_is_dir, %function
storage_file_is_dir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L256
	bl	storage_file_is_dir.part.0
.L256:
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	storage_file_is_dir, .-storage_file_is_dir
	.section	.rodata.storage_file_free.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"File/Dir %p free\000"
	.section	.text.storage_file_free,"ax",%progbits
	.align	1
	.global	storage_file_free
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_free, %function
storage_file_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L258
	mov	ip, #2
	.syntax unified
	sukima2713:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L258:
	bl	storage_file_is_open
	cbz	r0, .L259
	mov	r0, r4
	bl	storage_file_is_dir
	cbz	r0, .L260
	mov	r0, r4
	bl	storage_dir_close
.L259:
	add	r3, r4, #-536870912
	movs	r0, #6
	ldr	r2, .L264
	ldr	r1, .L264+4
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L260:
	mov	r0, r4
	bl	storage_file_close
	b	.L259
.L265:
	.align	2
.L264:
	.word	.LC10
	.word	.LC1
	.size	storage_file_free, .-storage_file_free
	.section	.text.storage_get_pubsub,"ax",%progbits
	.align	1
	.global	storage_get_pubsub
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_get_pubsub, %function
storage_get_pubsub:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L267
	bl	storage_get_pubsub.part.0
.L267:
	ldr	r0, [r0, #84]
	pop	{r3, pc}
	.size	storage_get_pubsub, .-storage_get_pubsub
	.section	.rodata.storage_open_or_wait.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"Dir %p - %p open (%s)\000"
.LC12:
	.ascii	"File %p - %p open (%s)\000"
	.section	.text.storage_open_or_wait,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_open_or_wait, %function
storage_open_or_wait:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #60
	mov	r6, r1
	str	r2, [sp, #12]
	mov	r8, r3
	mov	r4, r0
	cbnz	r0, .L281
.L287:
	mov	ip, #2
	.syntax unified
	sukima2792:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L281:
	mov	r9, #0
	mov	r5, r9
.L269:
	cmp	r8, #128
	ldr	r7, [r4, #16]
	bne	.L270
	cmp	r7, #0
	beq	.L287
	bl	furi_event_flag_alloc
	movs	r2, #0
	strd	r2, r2, [sp, #32]
	mov	r10, r0
	strd	r4, r6, [sp, #24]
	bl	furi_thread_get_current_id
	mov	fp, #1
	str	r0, [sp, #32]
	strb	fp, [r4, #4]
	str	r10, [sp, #40]
	movs	r2, #10
.L289:
	strb	r2, [sp, #44]
	add	r3, sp, #24
	str	r3, [sp, #48]
	mov	r2, #-1
	add	r3, sp, #16
	ldr	r0, [r7]
	str	r3, [sp, #52]
	add	r1, sp, #40
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L287
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r10
	bl	furi_event_flag_wait
	mov	r0, r10
	bl	furi_event_flag_free
	ldrb	r10, [sp, #16]	@ zero_extendqisi2
	cmp	r10, #0
	bne	.L276
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #9
	bne	.L276
	cbz	r5, .L277
	mov	r3, #-1
	mov	r2, r10
	movs	r1, #1
	mov	r0, r5
	bl	furi_event_flag_wait
	b	.L269
.L270:
	cmp	r7, #0
	beq	.L287
	bl	furi_event_flag_alloc
	ldr	r3, [sp, #12]
	strb	r3, [sp, #32]
	mov	r10, r0
	strd	r4, r6, [sp, #24]
	strb	r8, [sp, #33]
	bl	furi_thread_get_current_id
	mov	fp, #2
	str	r0, [sp, #36]
	strb	fp, [r4, #4]
	str	r10, [sp, #40]
	movs	r2, #0
	b	.L289
.L277:
	bl	furi_event_flag_alloc
	mov	r5, r0
	ldr	r0, [r4, #16]
	bl	storage_get_pubsub
	ldr	r1, .L290
	mov	r2, r5
	bl	furi_pubsub_subscribe
	mov	r9, r0
	b	.L269
.L276:
	cbz	r5, .L279
	ldr	r0, [r4, #16]
	bl	storage_get_pubsub
	mov	r1, r9
	bl	furi_pubsub_unsubscribe
	mov	r0, r5
	bl	furi_event_flag_free
.L279:
	str	r6, [sp, #4]
	ldr	r3, [r4]
	ldr	r1, .L290+4
	ldr	r2, .L290+8
	add	r3, r3, #-536870912
	str	r3, [sp]
	cmp	r8, #128
	it	ne
	movne	r2, r1
	add	r3, r4, #-536870912
	ldr	r1, .L290+12
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r10
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L291:
	.align	2
.L290:
	.word	storage_file_close_callback
	.word	.LC12
	.word	.LC11
	.word	.LC1
	.size	storage_open_or_wait, .-storage_open_or_wait
	.section	.text.storage_file_open,"ax",%progbits
	.align	1
	.global	storage_file_open
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_open, %function
storage_file_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	storage_open_or_wait
	.size	storage_file_open, .-storage_file_open
	.section	.text.storage_dir_open,"ax",%progbits
	.align	1
	.global	storage_dir_open
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_dir_open, %function
storage_dir_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #128
	movs	r2, #0
	b	storage_open_or_wait
	.size	storage_dir_open, .-storage_dir_open
	.section	.text.storage_simply_remove,"ax",%progbits
	.align	1
	.global	storage_simply_remove
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_simply_remove, %function
storage_simply_remove:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L295
	bl	storage_simply_remove.part.0
.L295:
	bl	storage_common_remove
	cbz	r0, .L297
	subs	r3, r0, #3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L296:
	pop	{r3, pc}
.L297:
	movs	r0, #1
	b	.L296
	.size	storage_simply_remove, .-storage_simply_remove
	.section	.rodata.storage_simply_remove_recursive.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"/%s\000"
.LC14:
	.ascii	"%s/%s\000"
	.section	.text.storage_simply_remove_recursive,"ax",%progbits
	.align	1
	.global	storage_simply_remove_recursive
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_simply_remove_recursive, %function
storage_simply_remove_recursive:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r1
	sub	sp, sp, #20
	mov	r8, r0
	cbnz	r0, .L299
.L315:
	mov	ip, #2
	.syntax unified
	sukima3004:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L299:
	cmp	r1, #0
	beq	.L315
	bl	storage_simply_remove
	mov	r5, r0
	cbnz	r0, .L301
	movs	r0, #254
	bl	malloc
	mov	r7, r0
	mov	r0, r8
	bl	storage_file_alloc
	mov	r6, r0
	mov	r0, r9
	bl	furi_string_alloc_set_str
	ldr	fp, .L316+4
	mov	r4, r0
.L305:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	storage_dir_open
	mov	r5, r0
	cbnz	r0, .L302
	mov	r0, r6
	bl	storage_dir_close
.L303:
	mov	r0, r6
	bl	storage_file_free
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r7
	bl	free
.L301:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L307:
	mov	r0, sp
	bl	file_info_is_dir
	cbz	r0, .L304
	mov	r2, r7
	mov	r1, fp
	mov	r0, r4
	bl	furi_string_cat_printf
	mov	r0, r6
	bl	storage_dir_close
	b	.L305
.L304:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r2, r7
	mov	r1, r0
	ldr	r0, .L316
	bl	furi_string_alloc_printf
	mov	r10, r0
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_remove
	cmp	r0, #0
	bne	.L315
	mov	r0, r10
	bl	furi_string_free
.L302:
	movs	r3, #254
	mov	r2, r7
	mov	r1, sp
	mov	r0, r6
	bl	storage_dir_read
	cmp	r0, #0
	bne	.L307
	mov	r0, r6
	bl	storage_dir_close
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_remove
	mov	r10, r0
	cmp	r0, #0
	bne	.L315
	mov	r1, r9
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L303
	mov	r2, r10
	movs	r1, #47
	mov	r0, r4
	bl	furi_string_search_rchar
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_left
	b	.L305
.L317:
	.align	2
.L316:
	.word	.LC14
	.word	.LC13
	.size	storage_simply_remove_recursive, .-storage_simply_remove_recursive
	.section	.text.storage_common_rename,"ax",%progbits
	.align	1
	.global	storage_common_rename
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_rename, %function
storage_common_rename:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	sub	sp, sp, #44
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L319
.L333:
	mov	ip, #2
	.syntax unified
	sukima3160:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L319:
	bl	storage_common_exists
	cmp	r0, #0
	beq	.L330
	mov	r1, r7
	mov	r0, r5
	bl	storage_dir_exists
	mov	r4, r0
	cmp	r0, #0
	beq	.L321
	mov	r1, r6
	mov	r0, r5
	bl	storage_file_exists
	cbz	r0, .L322
.L323:
	movs	r4, #6
.L329:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L322:
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	storage_common_is_subdir
	cmp	r0, #0
	bne	.L323
.L326:
	mov	r1, r6
	mov	r0, r5
	bl	storage_file_exists
	cbz	r0, .L325
	mov	r1, r6
	mov	r0, r5
	bl	storage_common_remove
.L325:
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	mov	r4, r0
	strd	r7, r6, [sp, #8]
	bl	furi_thread_get_current_id
	movs	r3, #29
	str	r0, [sp, #16]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L333
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	cmp	r4, #8
	bne	.L329
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	storage_common_copy
	mov	r4, r0
	cmp	r0, #0
	bne	.L329
	mov	r1, r7
	mov	r0, r5
	bl	storage_simply_remove_recursive
	cmp	r0, #0
	it	eq
	moveq	r4, #7
	b	.L329
.L321:
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	storage_common_equivalent_path
	cmp	r0, #0
	bne	.L329
	b	.L326
.L330:
	movs	r4, #3
	b	.L329
	.size	storage_common_rename, .-storage_common_rename
	.section	.text.storage_common_rename_safe,"ax",%progbits
	.align	1
	.global	storage_common_rename_safe
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_rename_safe, %function
storage_common_rename_safe:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r1
	sub	sp, sp, #44
	mov	r7, r2
	mov	r5, r0
	cbnz	r0, .L335
.L338:
	mov	ip, #2
	.syntax unified
	sukima3301:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L335:
	bl	storage_common_exists
	cmp	r0, #0
	beq	.L343
	mov	r1, r7
	mov	r0, r5
	bl	storage_common_exists
	cmp	r0, #0
	bne	.L344
	mov	r1, r6
	mov	r0, r5
	bl	storage_dir_exists
	mov	r4, r0
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	cmp	r4, #0
	beq	.L337
	bl	storage_common_is_subdir
	cmp	r0, #0
	bne	.L345
.L340:
	bl	furi_event_flag_alloc
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	mov	r4, r0
	strd	r6, r7, [sp, #8]
	bl	furi_thread_get_current_id
	movs	r3, #29
	str	r0, [sp, #16]
	strb	r3, [sp, #28]
	mov	r2, #-1
	add	r3, sp, #8
	ldr	r0, [r5]
	str	r4, [sp, #24]
	add	r1, sp, #24
	str	r3, [sp, #32]
	str	sp, [sp, #36]
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L338
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	cmp	r4, #8
	bne	.L342
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	storage_common_copy
	mov	r4, r0
	cbnz	r0, .L342
	mov	r1, r6
	mov	r0, r5
	bl	storage_simply_remove_recursive
	cmp	r0, #0
	it	eq
	moveq	r4, #7
	b	.L342
.L337:
	bl	storage_common_equivalent_path
	cmp	r0, #0
	beq	.L340
.L342:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L343:
	movs	r4, #3
	b	.L342
.L344:
	movs	r4, #2
	b	.L342
.L345:
	movs	r4, #6
	b	.L342
	.size	storage_common_rename_safe, .-storage_common_rename_safe
	.section	.text.storage_simply_mkdir,"ax",%progbits
	.align	1
	.global	storage_simply_mkdir
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_simply_mkdir, %function
storage_simply_mkdir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L350
	bl	storage_simply_mkdir.part.0
.L350:
	bl	storage_common_mkdir
	tst	r0, #253
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	pop	{r3, pc}
	.size	storage_simply_mkdir, .-storage_simply_mkdir
	.section	.rodata.storage_get_next_filename.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"%s/%s%s\000"
.LC16:
	.ascii	"%s/%s%d%s\000"
.LC17:
	.ascii	"%s%d\000"
.LC18:
	.ascii	"%s\000"
	.section	.text.storage_get_next_filename,"ax",%progbits
	.align	1
	.global	storage_get_next_filename
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_get_next_filename, %function
storage_get_next_filename:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r4, r2
	ldr	r8, [sp, #56]
	ldrb	r10, [sp, #60]	@ zero_extendqisi2
	str	r1, [sp, #12]
	mov	r7, r3
	mov	r6, r0
	cbnz	r0, .L352
	mov	ip, #2
	.syntax unified
	sukima3459:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L352:
	ldr	r0, .L360
	bl	furi_string_alloc_printf
	mov	fp, #0
	mov	r5, r0
.L353:
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r6
	bl	storage_common_stat
	add	r9, fp, #1
	cbz	r0, .L354
	uxth	r2, fp
	cbz	r2, .L355
	mov	r0, r4
	bl	strlen
	cmp	r10, r0
	bls	.L355
	ldr	r1, .L360+4
	uxth	r3, fp
	mov	r2, r4
	mov	r0, r8
	bl	furi_string_printf
.L356:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L354:
	uxth	r3, r9
	str	r3, [sp]
	ldr	r2, [sp, #12]
	ldr	r1, .L360+8
	str	r7, [sp, #4]
	mov	r3, r4
	mov	r0, r5
	bl	furi_string_printf
	mov	fp, r9
	b	.L353
.L355:
	ldr	r1, .L360+12
	mov	r2, r4
	mov	r0, r8
	bl	furi_string_printf
	b	.L356
.L361:
	.align	2
.L360:
	.word	.LC15
	.word	.LC17
	.word	.LC16
	.word	.LC18
	.size	storage_get_next_filename, .-storage_get_next_filename
	.section	.rodata._storage_common_merge.str1.1,"aMS",%progbits,1
.LC19:
	.ascii	"/%s%s\000"
	.section	.text._storage_common_merge,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_storage_common_merge, %function
_storage_common_merge:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r8, r1
	mov	r5, r2
	str	r3, [sp, #12]
	mov	r4, r0
	cbnz	r0, .L363
	mov	ip, #2
	.syntax unified
	sukima3554:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L363:
	bl	furi_string_alloc
	add	r2, sp, #16
	mov	r6, r0
	mov	r1, r8
	mov	r0, r4
	bl	storage_common_stat
	cmp	r0, #0
	bne	.L381
	add	r0, sp, #16
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L365
	ldr	r3, [sp, #12]
	cbz	r3, .L366
.L369:
	mov	r0, r4
	bl	dir_walk_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r10, r0
	bl	furi_string_alloc
	str	r0, [sp, #8]
	bl	furi_string_alloc
	mov	r1, r5
	mov	r9, r0
	mov	r0, r4
	bl	storage_simply_mkdir
	cmp	r0, #0
	beq	.L368
	movs	r1, #0
	mov	r0, r7
	bl	dir_walk_set_recursive
	mov	r1, r8
	mov	r0, r7
	bl	dir_walk_open
	cbnz	r0, .L370
.L393:
	mov	r0, r7
	bl	dir_walk_get_error
	mov	fp, r0
.L371:
	mov	r0, r9
	bl	furi_string_free
	ldr	r0, [sp, #8]
	bl	furi_string_free
	mov	r0, r10
	bl	furi_string_free
	mov	r0, r7
	bl	dir_walk_free
	b	.L364
.L366:
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	bl	storage_common_rename_safe
	mov	fp, r0
	cmp	r0, #0
	bne	.L369
.L364:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, fp
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L370:
	add	r2, sp, #32
	mov	r1, r10
	mov	r0, r7
	bl	dir_walk_read
	cmp	r0, #1
	beq	.L393
	cmp	r0, #2
	beq	.L368
	mov	r0, r10
	bl	furi_string_get_cstr
	ldr	r1, [sp, #8]
	bl	path_extract_basename
	ldr	r0, [sp, #8]
	bl	furi_string_get_cstr
	mov	r2, r9
	mov	r1, r0
	mov	r0, r5
	bl	path_concat
	add	r0, sp, #32
	bl	file_info_is_dir
	cbnz	r0, .L373
.L374:
	mov	r0, r10
	bl	furi_string_get_cstr
	mov	r8, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	ldr	r3, [sp, #12]
	mov	r2, r0
	mov	r1, r8
	mov	r0, r4
	bl	_storage_common_merge
	mov	fp, r0
	cmp	r0, #0
	beq	.L370
	b	.L371
.L373:
	mov	r0, r9
	bl	furi_string_get_cstr
	add	r2, sp, #32
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_stat
	cmp	r0, #0
	bne	.L374
	add	r0, sp, #32
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L374
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_mkdir
	tst	r0, #253
	mov	fp, r0
	bne	.L371
	b	.L374
.L368:
	mov	fp, #0
	b	.L371
.L365:
	add	r2, sp, #16
	mov	r1, r5
	mov	r0, r4
	bl	storage_common_stat
	cmp	r0, #0
	bne	.L375
	mov	r1, r5
	mov	r0, r6
	bl	furi_string_set_str
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r10, r0
	bl	furi_string_alloc
	movs	r2, #1
	mov	r9, r0
	mov	r1, r10
	mov	r0, r6
	bl	path_extract_filename
	mov	r0, r5
	mov	r1, r7
	bl	path_extract_dirname
	mov	r1, r9
	mov	r0, r6
	bl	path_extract_ext_str
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r5, r0
	mov	r0, r10
	bl	furi_string_get_cstr
	mov	fp, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	movs	r2, #255
	mov	r3, r0
	mov	r1, r5
	strd	r6, r2, [sp]
	mov	r0, r4
	mov	r2, fp
	bl	storage_get_next_filename
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r5, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r3, r0
	ldr	r1, .L394
	mov	r0, r7
	bl	furi_string_cat_printf
	mov	r1, r7
	mov	r0, r6
	bl	furi_string_set
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r10
	bl	furi_string_free
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r5, r0
.L375:
	ldr	r3, [sp, #12]
	cbz	r3, .L376
	mov	r0, r4
	bl	file_stream_alloc
	mov	r7, r0
	mov	r0, r4
	bl	file_stream_alloc
	movs	r3, #1
	mov	r4, r0
	mov	r2, r3
	mov	r1, r8
	mov	r0, r7
	bl	file_stream_open
	cbz	r0, .L378
	movs	r3, #8
	movs	r2, #2
	mov	r1, r5
	mov	r0, r4
	bl	file_stream_open
	cbz	r0, .L378
	mov	r1, r4
	mov	r0, r7
	bl	stream_copy_full
.L378:
	mov	r0, r7
	bl	file_stream_get_error
	mov	fp, r0
	cbnz	r0, .L380
	mov	r0, r4
	bl	file_stream_get_error
	mov	fp, r0
.L380:
	mov	r0, r7
	bl	stream_free
	mov	r0, r4
	bl	stream_free
	b	.L364
.L376:
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	bl	storage_common_rename_safe
.L381:
	mov	fp, r0
	b	.L364
.L395:
	.align	2
.L394:
	.word	.LC19
	.size	_storage_common_merge, .-_storage_common_merge
	.section	.text.storage_common_merge,"ax",%progbits
	.align	1
	.global	storage_common_merge
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_merge, %function
storage_common_merge:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	b	_storage_common_merge
	.size	storage_common_merge, .-storage_common_merge
	.section	.text.storage_common_migrate,"ax",%progbits
	.align	1
	.global	storage_common_migrate
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_common_migrate, %function
storage_common_migrate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L398
	mov	ip, #2
	.syntax unified
	sukima3886:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L398:
	bl	storage_common_exists
	cbnz	r0, .L399
.L401:
	movs	r0, #0
.L400:
	pop	{r4, r5, r6, pc}
.L399:
	movs	r3, #0
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	_storage_common_merge
	cmp	r0, #0
	bne	.L400
	mov	r1, r5
	mov	r0, r4
	bl	storage_simply_remove_recursive
	b	.L401
	.size	storage_common_migrate, .-storage_common_migrate
