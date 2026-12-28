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
	sukima87:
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
	cbnz	r0, .L9
.L13:
	mov	ip, #2
	.syntax unified
	sukima103:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldr	r5, [r0, #16]
	cmp	r5, #0
	beq	.L13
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
	bne	.L13
	mov	r2, r0
	mov	r1, r7
	mov	r3, #-1
	mov	r0, r6
	bl	furi_event_flag_wait
	mov	r0, r6
	bl	furi_event_flag_free
	ldr	r3, [r4]
	ldr	r2, .L14
	ldr	r1, .L14+4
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
.L15:
	.align	2
.L14:
	.word	.LC0
	.word	.LC1
	.size	storage_file_close, .-storage_file_close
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
	cbnz	r0, .L17
.L21:
	mov	ip, #2
	.syntax unified
	sukima183:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r8, [r0, #16]
	cmp	r8, #0
	beq	.L21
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
	bne	.L21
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
	cbnz	r0, .L23
.L27:
	mov	ip, #2
	.syntax unified
	sukima242:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L27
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
	bne	.L27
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
	cbnz	r0, .L29
.L33:
	mov	ip, #2
	.syntax unified
	sukima304:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	ldr	r8, [r0, #16]
	cmp	r8, #0
	beq	.L33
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
	bne	.L33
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
	cbnz	r0, .L35
.L39:
	mov	ip, #2
	.syntax unified
	sukima361:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L39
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
	bne	.L39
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
	cbnz	r0, .L41
.L45:
	mov	ip, #2
	.syntax unified
	sukima421:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L45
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
	bne	.L45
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
	cbnz	r0, .L47
.L51:
	mov	ip, #2
	.syntax unified
	sukima481:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L51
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
	bne	.L51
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
	cbnz	r0, .L53
.L57:
	mov	ip, #2
	.syntax unified
	sukima541:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L57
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
	bne	.L57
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
	cbnz	r0, .L59
.L63:
	mov	ip, #2
	.syntax unified
	sukima601:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	ldr	r5, [r0, #16]
	cmp	r5, #0
	beq	.L63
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
	bne	.L63
	mov	r2, r0
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r6
	bl	furi_event_flag_wait
	mov	r0, r6
	bl	furi_event_flag_free
	ldr	r3, [r4]
	ldr	r2, .L64
	ldr	r1, .L64+4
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
.L65:
	.align	2
.L64:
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
	cbnz	r0, .L67
.L71:
	mov	ip, #2
	.syntax unified
	sukima682:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L67:
	ldr	r9, [r0, #16]
	cmp	r9, #0
	beq	.L71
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
	bne	.L71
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
	cbnz	r0, .L73
.L77:
	mov	ip, #2
	.syntax unified
	sukima740:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	ldr	r6, [r0, #16]
	cmp	r6, #0
	beq	.L77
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
	bne	.L77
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
	cbnz	r0, .L79
.L83:
	mov	ip, #2
	.syntax unified
	sukima801:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L79:
	ldr	r7, [r0, #16]
	cmp	r7, #0
	beq	.L83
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
	bne	.L83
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
	cbnz	r0, .L85
.L89:
	mov	ip, #2
	.syntax unified
	sukima860:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L85:
	ldr	r7, [r0, #16]
	cmp	r7, #0
	beq	.L89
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
	bne	.L89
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
	cbnz	r0, .L91
.L93:
	mov	ip, #2
	.syntax unified
	sukima920:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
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
	bne	.L93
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
	cbnz	r0, .L95
.L97:
	mov	ip, #2
	.syntax unified
	sukima979:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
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
	bne	.L97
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
	cbnz	r0, .L99
	bl	storage_file_exists.part.0
.L99:
	mov	r2, sp
	bl	storage_common_stat
	cbnz	r0, .L101
	mov	r0, sp
	bl	file_info_is_dir
	eor	r0, r0, #1
	uxtb	r0, r0
.L100:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L101:
	movs	r0, #0
	b	.L100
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
	cbnz	r0, .L103
	bl	storage_dir_exists.part.0
.L103:
	mov	r2, sp
	bl	storage_common_stat
	cbnz	r0, .L105
	mov	r0, sp
	bl	file_info_is_dir
.L104:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L105:
	movs	r0, #0
	b	.L104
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
	cbnz	r0, .L107
.L109:
	mov	ip, #2
	.syntax unified
	sukima1114:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L107:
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
	bne	.L109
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
	cbnz	r0, .L111
.L113:
	mov	ip, #2
	.syntax unified
	sukima1174:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L111:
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
	bne	.L113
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
	cbnz	r0, .L115
.L117:
	mov	ip, #2
	.syntax unified
	sukima1236:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L115:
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
	bne	.L117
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
	cbnz	r0, .L119
.L121:
	mov	ip, #2
	.syntax unified
	sukima1292:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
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
	bne	.L121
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
	cbnz	r0, .L123
	bl	storage_common_exists.part.0
.L123:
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
	cbnz	r0, .L127
	mov	ip, #2
	.syntax unified
	sukima1395:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L127:
	add	r2, sp, #8
	bl	storage_common_stat
	mov	r4, r0
	cbnz	r0, .L128
	add	r0, sp, #8
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L129
	mov	r2, r8
	mov	r1, r9
	mov	r0, r5
	bl	storage_common_is_subdir
	cmp	r0, #0
	bne	.L140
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
	cbnz	r4, .L131
	mov	r1, r9
	mov	r0, r6
	bl	dir_walk_open
	cbnz	r0, .L132
.L152:
	mov	r0, r6
	bl	dir_walk_get_error
.L151:
	mov	r4, r0
.L131:
	mov	r0, r10
	bl	furi_string_free
	mov	r0, fp
	bl	furi_string_free
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	dir_walk_free
.L128:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L132:
	add	r2, sp, #24
	mov	r1, r7
	mov	r0, r6
	bl	dir_walk_read
	cmp	r0, #1
	beq	.L152
	cmp	r0, #2
	beq	.L131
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
	ldr	r1, .L153
	mov	r3, r0
	mov	r2, r8
	mov	r0, r10
	bl	furi_string_printf
	add	r0, sp, #24
	bl	file_info_is_dir
	cbz	r0, .L134
	mov	r0, r10
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	storage_common_mkdir
.L135:
	cmp	r0, #0
	beq	.L132
	b	.L151
.L134:
	mov	r0, fp
	bl	furi_string_get_cstr
	str	r0, [sp, #4]
	mov	r0, r10
	bl	furi_string_get_cstr
	ldr	r1, [sp, #4]
	mov	r2, r0
	mov	r0, r5
	bl	storage_common_copy
	b	.L135
.L140:
	movs	r4, #6
	b	.L128
.L129:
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
	cbz	r0, .L137
	movs	r3, #8
	movs	r2, #2
	mov	r1, r8
	mov	r0, r5
	bl	file_stream_open
	cbz	r0, .L137
	mov	r1, r5
	mov	r0, r6
	bl	stream_copy_full
.L137:
	mov	r0, r6
	bl	file_stream_get_error
	mov	r4, r0
	cbnz	r0, .L139
	mov	r0, r5
	bl	file_stream_get_error
	mov	r4, r0
.L139:
	mov	r0, r6
	bl	stream_free
	mov	r0, r5
	bl	stream_free
	b	.L128
.L154:
	.align	2
.L153:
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
	cbnz	r0, .L157
	bl	storage_file_get_error.part.0
.L157:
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
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r6, r0
	str	r1, [sp]
	mov	r5, r2
	cbnz	r2, .L159
	bl	storage_file_get_error
	mov	r4, r5
.L158:
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L159:
	cbnz	r0, .L164
.L167:
	mov	ip, #2
	.syntax unified
	sukima1650:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L164:
	movs	r4, #0
	movw	r10, #65535
	mov	r9, r4
	mov	fp, #2
.L161:
	ldr	r3, [r6, #16]
	cmp	r3, #0
	beq	.L167
	sub	r8, r5, r4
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
	str	r6, [sp, #16]
	add	r1, sp, #32
	strd	r9, r9, [sp, #24]
	strh	r8, [sp, #24]	@ movhi
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L167
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r7
	bl	furi_event_flag_wait
	mov	r0, r7
	bl	furi_event_flag_free
	ldrh	r7, [sp, #8]
	mov	r0, r6
	add	r4, r4, r7
	bl	storage_file_get_error
	cmp	r0, #0
	bne	.L158
	cmp	r8, r7
	bne	.L158
	cmp	r5, r4
	bne	.L161
	b	.L158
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
	cbnz	r0, .L174
	bl	storage_file_write.part.0
.L174:
	movs	r4, #0
	movw	r10, #65535
	mov	r9, r4
	mov	fp, #3
.L169:
	cmp	r4, r6
	bne	.L170
	mov	r0, r5
	bl	storage_file_get_error
.L168:
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L170:
	ldr	r3, [r5, #16]
	cbnz	r3, .L172
.L176:
	mov	ip, #2
	.syntax unified
	sukima1762:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L172:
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
	bne	.L176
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
	bne	.L168
	cmp	r8, r7
	bne	.L168
	cmp	r6, r4
	bne	.L169
	b	.L168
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
	cbnz	r0, .L178
.L185:
	mov	ip, #2
	.syntax unified
	sukima1832:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L178:
	cmp	r1, #0
	beq	.L185
	cmp	r2, #1
	mov	r0, r2
	it	cc
	movcc	r0, #1
	cmp	r0, #2048
	it	cs
	movcs	r0, #2048
	bl	malloc
	mov	r5, r0
.L180:
	cbnz	r4, .L184
.L183:
	mov	r0, r5
	bl	free
	clz	r0, r4
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L184:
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
	bne	.L183
	mov	r2, r0
	mov	r1, r5
	mov	r0, r8
	bl	storage_file_write
	cmp	r0, r6
	bne	.L183
	subs	r4, r4, r0
	b	.L180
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
	cbnz	r0, .L187
	mov	ip, #2
	.syntax unified
	sukima1898:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L187:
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
	cbnz	r0, .L189
	mov	ip, #2
	.syntax unified
	sukima1919:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L189:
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
	cbnz	r0, .L191
.L193:
	mov	ip, #2
	.syntax unified
	sukima1943:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L191:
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
	bne	.L193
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
	cbnz	r0, .L195
.L197:
	mov	ip, #2
	.syntax unified
	sukima1998:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L195:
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
	bne	.L197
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
	cbnz	r0, .L199
.L201:
	mov	ip, #2
	.syntax unified
	sukima2053:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L199:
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
	bne	.L201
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
	cbnz	r0, .L203
.L205:
	mov	ip, #2
	.syntax unified
	sukima2109:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L203:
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
	bne	.L205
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
	cbnz	r0, .L207
.L209:
	mov	ip, #2
	.syntax unified
	sukima2165:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L207:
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
	bne	.L209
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
	cbnz	r0, .L211
.L215:
	mov	ip, #2
	.syntax unified
	sukima2221:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L211:
	cmp	r1, #0
	beq	.L215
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
	bne	.L215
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
	ldr	r2, .L216
	ldr	r1, .L216+4
	strd	r5, r0, [sp]
	add	r3, r4, #-536870912
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r6
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
.L217:
	.align	2
.L216:
	.word	.LC4
	.word	.LC1
	.size	storage_virtual_init, .-storage_virtual_init
	.section	.rodata.storage_virtual_format.str1.1,"aMS",%progbits,1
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
	cbnz	r0, .L219
.L221:
	mov	ip, #2
	.syntax unified
	sukima2299:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L219:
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
	bne	.L221
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r0, r4
	bl	filesystem_api_error_get_desc
	ldr	r2, .L222
	ldr	r1, .L222+4
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L223:
	.align	2
.L222:
	.word	.LC5
	.word	.LC1
	.size	storage_virtual_format, .-storage_virtual_format
	.section	.rodata.storage_virtual_mount.str1.1,"aMS",%progbits,1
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
	cbnz	r0, .L225
.L227:
	mov	ip, #2
	.syntax unified
	sukima2369:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L225:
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
	bne	.L227
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r0, r4
	bl	filesystem_api_error_get_desc
	ldr	r2, .L228
	ldr	r1, .L228+4
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L229:
	.align	2
.L228:
	.word	.LC6
	.word	.LC1
	.size	storage_virtual_mount, .-storage_virtual_mount
	.section	.rodata.storage_virtual_unmount.str1.1,"aMS",%progbits,1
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
	cbnz	r0, .L231
.L233:
	mov	ip, #2
	.syntax unified
	sukima2439:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L231:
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
	bne	.L233
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r0, r4
	bl	filesystem_api_error_get_desc
	ldr	r2, .L234
	ldr	r1, .L234+4
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L235:
	.align	2
.L234:
	.word	.LC7
	.word	.LC1
	.size	storage_virtual_unmount, .-storage_virtual_unmount
	.section	.rodata.storage_virtual_quit.str1.1,"aMS",%progbits,1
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
	cbnz	r0, .L237
.L239:
	mov	ip, #2
	.syntax unified
	sukima2509:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L237:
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
	bne	.L239
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	mov	r0, r4
	bl	filesystem_api_error_get_desc
	ldr	r2, .L240
	ldr	r1, .L240+4
	mov	r3, r0
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L241:
	.align	2
.L240:
	.word	.LC8
	.word	.LC1
	.size	storage_virtual_quit, .-storage_virtual_quit
	.section	.rodata.storage_file_alloc.str1.1,"aMS",%progbits,1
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
	cbnz	r0, .L243
	bl	storage_file_alloc.part.0
.L243:
	movs	r0, #24
	bl	malloc
	movs	r3, #0
	strd	r3, r5, [r0, #12]
	mov	r4, r0
	strb	r3, [r0, #4]
	ldr	r2, .L244
	ldr	r1, .L244+4
	add	r3, r0, #-536870912
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L245:
	.align	2
.L244:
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
	cbnz	r0, .L247
	mov	ip, #2
	.syntax unified
	sukima2614:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L247:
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
	cbnz	r0, .L249
	bl	storage_file_is_open.part.0
.L249:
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
	cbnz	r0, .L251
	bl	storage_file_is_dir.part.0
.L251:
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	storage_file_is_dir, .-storage_file_is_dir
	.section	.rodata.storage_file_free.str1.1,"aMS",%progbits,1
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
	cbnz	r0, .L253
	mov	ip, #2
	.syntax unified
	sukima2681:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L253:
	bl	storage_file_is_open
	cbz	r0, .L254
	mov	r0, r4
	bl	storage_file_is_dir
	cbz	r0, .L255
	mov	r0, r4
	bl	storage_dir_close
.L254:
	add	r3, r4, #-536870912
	movs	r0, #6
	ldr	r2, .L259
	ldr	r1, .L259+4
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L255:
	mov	r0, r4
	bl	storage_file_close
	b	.L254
.L260:
	.align	2
.L259:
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
	cbnz	r0, .L262
	bl	storage_get_pubsub.part.0
.L262:
	ldr	r0, [r0, #84]
	pop	{r3, pc}
	.size	storage_get_pubsub, .-storage_get_pubsub
	.section	.rodata.storage_file_open.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"File %p - %p open (%s)\000"
	.section	.text.storage_file_open,"ax",%progbits
	.align	1
	.global	storage_file_open
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_file_open, %function
storage_file_open:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r1
	sub	sp, sp, #60
	mov	r8, r2
	mov	fp, r3
	mov	r4, r0
	cbnz	r0, .L264
.L270:
	mov	ip, #2
	.syntax unified
	sukima2760:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L264:
	bl	furi_event_flag_alloc
	mov	r5, r0
	ldr	r0, [r4, #16]
	bl	storage_get_pubsub
	ldr	r1, .L271
	mov	r2, r5
	bl	furi_pubsub_subscribe
	mov	r9, #2
	str	r0, [sp, #8]
	mov	r10, #0
.L268:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	beq	.L270
	str	r3, [sp, #12]
	bl	furi_event_flag_alloc
	strd	r4, r7, [sp, #24]
	mov	r6, r0
	strb	r8, [sp, #32]
	strb	fp, [sp, #33]
	bl	furi_thread_get_current_id
	add	r3, sp, #24
	str	r3, [sp, #48]
	ldr	r3, [sp, #12]
	strb	r9, [r4, #4]
	strb	r10, [sp, #44]
	add	r2, sp, #16
	str	r0, [sp, #36]
	str	r2, [sp, #52]
	ldr	r0, [r3]
	str	r6, [sp, #40]
	mov	r2, #-1
	add	r1, sp, #40
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L270
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r6
	bl	furi_event_flag_wait
	mov	r0, r6
	bl	furi_event_flag_free
	ldrb	r6, [sp, #16]	@ zero_extendqisi2
	cbnz	r6, .L267
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #9
	bne	.L267
	mov	r3, #-1
	mov	r2, r6
	movs	r1, #1
	mov	r0, r5
	bl	furi_event_flag_wait
	b	.L268
.L267:
	ldr	r0, [r4, #16]
	bl	storage_get_pubsub
	ldr	r1, [sp, #8]
	bl	furi_pubsub_unsubscribe
	mov	r0, r5
	bl	furi_event_flag_free
	str	r7, [sp, #4]
	ldr	r3, [r4]
	ldr	r2, .L271+4
	ldr	r1, .L271+8
	add	r3, r3, #-536870912
	str	r3, [sp]
	movs	r0, #6
	add	r3, r4, #-536870912
	bl	furi_log_print_format
	mov	r0, r6
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L272:
	.align	2
.L271:
	.word	storage_file_close_callback
	.word	.LC11
	.word	.LC1
	.size	storage_file_open, .-storage_file_open
	.section	.rodata.storage_dir_open.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"Dir %p - %p open (%s)\000"
	.section	.text.storage_dir_open,"ax",%progbits
	.align	1
	.global	storage_dir_open
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_dir_open, %function
storage_dir_open:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r1
	sub	sp, sp, #60
	mov	r4, r0
	cbnz	r0, .L274
.L280:
	mov	ip, #2
	.syntax unified
	sukima2877:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L274:
	bl	furi_event_flag_alloc
	mov	r5, r0
	ldr	r0, [r4, #16]
	bl	storage_get_pubsub
	ldr	r1, .L281
	mov	r2, r5
	bl	furi_pubsub_subscribe
	mov	r9, #0
	mov	r8, r0
	mov	r10, #1
	mov	fp, #10
.L278:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	beq	.L280
	str	r3, [sp, #12]
	bl	furi_event_flag_alloc
	strd	r9, r9, [sp, #32]
	mov	r6, r0
	strd	r4, r7, [sp, #24]
	bl	furi_thread_get_current_id
	ldr	r3, [sp, #12]
	strb	r10, [r4, #4]
	add	r2, sp, #24
	strb	fp, [sp, #44]
	str	r2, [sp, #48]
	add	r2, sp, #16
	str	r0, [sp, #32]
	str	r2, [sp, #52]
	ldr	r0, [r3]
	str	r6, [sp, #40]
	mov	r2, #-1
	add	r1, sp, #40
	bl	furi_message_queue_put
	mov	r2, r0
	cmp	r0, #0
	bne	.L280
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r6
	bl	furi_event_flag_wait
	mov	r0, r6
	bl	furi_event_flag_free
	ldrb	r6, [sp, #16]	@ zero_extendqisi2
	cbnz	r6, .L277
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #9
	bne	.L277
	mov	r3, #-1
	mov	r2, r6
	movs	r1, #1
	mov	r0, r5
	bl	furi_event_flag_wait
	b	.L278
.L277:
	ldr	r0, [r4, #16]
	bl	storage_get_pubsub
	mov	r1, r8
	bl	furi_pubsub_unsubscribe
	mov	r0, r5
	bl	furi_event_flag_free
	str	r7, [sp, #4]
	ldr	r3, [r4]
	ldr	r2, .L281+4
	ldr	r1, .L281+8
	add	r3, r3, #-536870912
	str	r3, [sp]
	movs	r0, #6
	add	r3, r4, #-536870912
	bl	furi_log_print_format
	mov	r0, r6
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L282:
	.align	2
.L281:
	.word	storage_file_close_callback
	.word	.LC12
	.word	.LC1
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
	cbnz	r0, .L284
	bl	storage_simply_remove.part.0
.L284:
	bl	storage_common_remove
	cbz	r0, .L286
	subs	r3, r0, #3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L285:
	pop	{r3, pc}
.L286:
	movs	r0, #1
	b	.L285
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
	cbnz	r0, .L288
.L304:
	mov	ip, #2
	.syntax unified
	sukima3028:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L288:
	cmp	r1, #0
	beq	.L304
	bl	storage_simply_remove
	mov	r5, r0
	cbnz	r0, .L290
	movs	r0, #254
	bl	malloc
	mov	r7, r0
	mov	r0, r8
	bl	storage_file_alloc
	mov	r6, r0
	mov	r0, r9
	bl	furi_string_alloc_set_str
	ldr	fp, .L305+4
	mov	r4, r0
.L294:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	storage_dir_open
	mov	r5, r0
	cbnz	r0, .L291
	mov	r0, r6
	bl	storage_dir_close
.L292:
	mov	r0, r6
	bl	storage_file_free
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r7
	bl	free
.L290:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L296:
	mov	r0, sp
	bl	file_info_is_dir
	cbz	r0, .L293
	mov	r2, r7
	mov	r1, fp
	mov	r0, r4
	bl	furi_string_cat_printf
	mov	r0, r6
	bl	storage_dir_close
	b	.L294
.L293:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r2, r7
	mov	r1, r0
	ldr	r0, .L305
	bl	furi_string_alloc_printf
	mov	r10, r0
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_remove
	cmp	r0, #0
	bne	.L304
	mov	r0, r10
	bl	furi_string_free
.L291:
	movs	r3, #254
	mov	r2, r7
	mov	r1, sp
	mov	r0, r6
	bl	storage_dir_read
	cmp	r0, #0
	bne	.L296
	mov	r0, r6
	bl	storage_dir_close
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_remove
	mov	r10, r0
	cmp	r0, #0
	bne	.L304
	mov	r1, r9
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L292
	mov	r2, r10
	movs	r1, #47
	mov	r0, r4
	bl	furi_string_search_rchar
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_left
	b	.L294
.L306:
	.align	2
.L305:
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
	cbnz	r0, .L308
.L322:
	mov	ip, #2
	.syntax unified
	sukima3184:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L308:
	bl	storage_common_exists
	cmp	r0, #0
	beq	.L319
	mov	r1, r7
	mov	r0, r5
	bl	storage_dir_exists
	mov	r4, r0
	cmp	r0, #0
	beq	.L310
	mov	r1, r6
	mov	r0, r5
	bl	storage_file_exists
	cbz	r0, .L311
.L312:
	movs	r4, #6
.L318:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L311:
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	storage_common_is_subdir
	cmp	r0, #0
	bne	.L312
.L315:
	mov	r1, r6
	mov	r0, r5
	bl	storage_file_exists
	cbz	r0, .L314
	mov	r1, r6
	mov	r0, r5
	bl	storage_common_remove
.L314:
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
	bne	.L322
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	cmp	r4, #8
	bne	.L318
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	storage_common_copy
	mov	r4, r0
	cmp	r0, #0
	bne	.L318
	mov	r1, r7
	mov	r0, r5
	bl	storage_simply_remove_recursive
	cmp	r0, #0
	it	eq
	moveq	r4, #7
	b	.L318
.L310:
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	storage_common_equivalent_path
	cmp	r0, #0
	bne	.L318
	b	.L315
.L319:
	movs	r4, #3
	b	.L318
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
	cbnz	r0, .L324
.L327:
	mov	ip, #2
	.syntax unified
	sukima3325:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L324:
	bl	storage_common_exists
	cmp	r0, #0
	beq	.L332
	mov	r1, r7
	mov	r0, r5
	bl	storage_common_exists
	cmp	r0, #0
	bne	.L333
	mov	r1, r6
	mov	r0, r5
	bl	storage_dir_exists
	mov	r4, r0
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	cmp	r4, #0
	beq	.L326
	bl	storage_common_is_subdir
	cmp	r0, #0
	bne	.L334
.L329:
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
	bne	.L327
	mov	r3, #-1
	movs	r1, #1
	mov	r0, r4
	bl	furi_event_flag_wait
	mov	r0, r4
	bl	furi_event_flag_free
	ldrb	r4, [sp]	@ zero_extendqisi2
	cmp	r4, #8
	bne	.L331
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	storage_common_copy
	mov	r4, r0
	cbnz	r0, .L331
	mov	r1, r6
	mov	r0, r5
	bl	storage_simply_remove_recursive
	cmp	r0, #0
	it	eq
	moveq	r4, #7
	b	.L331
.L326:
	bl	storage_common_equivalent_path
	cmp	r0, #0
	beq	.L329
.L331:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L332:
	movs	r4, #3
	b	.L331
.L333:
	movs	r4, #2
	b	.L331
.L334:
	movs	r4, #6
	b	.L331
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
	cbnz	r0, .L339
	bl	storage_simply_mkdir.part.0
.L339:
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
	cbnz	r0, .L341
	mov	ip, #2
	.syntax unified
	sukima3483:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L341:
	ldr	r0, .L349
	bl	furi_string_alloc_printf
	mov	fp, #0
	mov	r5, r0
.L342:
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r6
	bl	storage_common_stat
	add	r9, fp, #1
	cbz	r0, .L343
	uxth	r2, fp
	cbz	r2, .L344
	mov	r0, r4
	bl	strlen
	cmp	r10, r0
	bls	.L344
	ldr	r1, .L349+4
	uxth	r3, fp
	mov	r2, r4
	mov	r0, r8
	bl	furi_string_printf
.L345:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L343:
	uxth	r3, r9
	str	r3, [sp]
	ldr	r2, [sp, #12]
	ldr	r1, .L349+8
	str	r7, [sp, #4]
	mov	r3, r4
	mov	r0, r5
	bl	furi_string_printf
	mov	fp, r9
	b	.L342
.L344:
	ldr	r1, .L349+12
	mov	r2, r4
	mov	r0, r8
	bl	furi_string_printf
	b	.L345
.L350:
	.align	2
.L349:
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
	cbnz	r0, .L352
	mov	ip, #2
	.syntax unified
	sukima3578:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L352:
	bl	furi_string_alloc
	add	r2, sp, #16
	mov	r6, r0
	mov	r1, r8
	mov	r0, r4
	bl	storage_common_stat
	cmp	r0, #0
	bne	.L370
	add	r0, sp, #16
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L354
	ldr	r3, [sp, #12]
	cbz	r3, .L355
.L358:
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
	beq	.L357
	movs	r1, #0
	mov	r0, r7
	bl	dir_walk_set_recursive
	mov	r1, r8
	mov	r0, r7
	bl	dir_walk_open
	cbnz	r0, .L359
.L382:
	mov	r0, r7
	bl	dir_walk_get_error
	mov	fp, r0
.L360:
	mov	r0, r9
	bl	furi_string_free
	ldr	r0, [sp, #8]
	bl	furi_string_free
	mov	r0, r10
	bl	furi_string_free
	mov	r0, r7
	bl	dir_walk_free
	b	.L353
.L355:
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	bl	storage_common_rename_safe
	mov	fp, r0
	cmp	r0, #0
	bne	.L358
.L353:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, fp
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L359:
	add	r2, sp, #32
	mov	r1, r10
	mov	r0, r7
	bl	dir_walk_read
	cmp	r0, #1
	beq	.L382
	cmp	r0, #2
	beq	.L357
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
	cbnz	r0, .L362
.L363:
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
	beq	.L359
	b	.L360
.L362:
	mov	r0, r9
	bl	furi_string_get_cstr
	add	r2, sp, #32
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_stat
	cmp	r0, #0
	bne	.L363
	add	r0, sp, #32
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L363
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_mkdir
	tst	r0, #253
	mov	fp, r0
	bne	.L360
	b	.L363
.L357:
	mov	fp, #0
	b	.L360
.L354:
	add	r2, sp, #16
	mov	r1, r5
	mov	r0, r4
	bl	storage_common_stat
	cmp	r0, #0
	bne	.L364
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
	ldr	r1, .L383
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
.L364:
	ldr	r3, [sp, #12]
	cbz	r3, .L365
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
	cbz	r0, .L367
	movs	r3, #8
	movs	r2, #2
	mov	r1, r5
	mov	r0, r4
	bl	file_stream_open
	cbz	r0, .L367
	mov	r1, r4
	mov	r0, r7
	bl	stream_copy_full
.L367:
	mov	r0, r7
	bl	file_stream_get_error
	mov	fp, r0
	cbnz	r0, .L369
	mov	r0, r4
	bl	file_stream_get_error
	mov	fp, r0
.L369:
	mov	r0, r7
	bl	stream_free
	mov	r0, r4
	bl	stream_free
	b	.L353
.L365:
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	bl	storage_common_rename_safe
.L370:
	mov	fp, r0
	b	.L353
.L384:
	.align	2
.L383:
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
	cbnz	r0, .L387
	mov	ip, #2
	.syntax unified
	sukima3910:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L387:
	bl	storage_common_exists
	cbnz	r0, .L388
.L390:
	movs	r0, #0
.L389:
	pop	{r4, r5, r6, pc}
.L388:
	movs	r3, #0
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	_storage_common_merge
	cmp	r0, #0
	bne	.L389
	mov	r1, r5
	mov	r0, r4
	bl	storage_simply_remove_recursive
	b	.L390
	.size	storage_common_migrate, .-storage_common_migrate
