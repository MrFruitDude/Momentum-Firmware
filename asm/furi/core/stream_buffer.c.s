@ Main firmware build of furi/core/stream_buffer.c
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
	.file	"stream_buffer.c"
	.text
	.section	.text.furi_stream_buffer_event_loop_get_link,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_event_loop_get_link, %function
furi_stream_buffer_event_loop_get_link:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #36
	bx	lr
	.size	furi_stream_buffer_event_loop_get_link, .-furi_stream_buffer_event_loop_get_link
	.section	.text.furi_stream_buffer_event_loop_get_level,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_event_loop_get_level, %function
furi_stream_buffer_event_loop_get_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, lr}
	bne	.L3
	bl	xStreamBufferBytesAvailable
.L6:
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
.L3:
	cmp	r1, #2
	bne	.L5
	bl	xStreamBufferSpacesAvailable
	b	.L6
.L5:
	mov	ip, #0
	.syntax unified
	sukima44:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_stream_buffer_event_loop_get_level, .-furi_stream_buffer_event_loop_get_level
	.section	.text.furi_stream_buffer_alloc,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_alloc, %function
furi_stream_buffer_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r0
	cbnz	r0, .L8
.L10:
	mov	ip, #2
	.syntax unified
	sukima60:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	adds	r0, r0, #45
	bl	malloc
	movs	r2, #0
	mov	r4, r0
	str	r0, [sp]
	add	r3, r0, #44
	strd	r2, r2, [sp, #4]
	mov	r1, r6
	adds	r0, r5, #1
	bl	xStreamBufferGenericCreateStatic
	cmp	r4, r0
	bne	.L10
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	furi_stream_buffer_alloc, .-furi_stream_buffer_alloc
	.section	.text.furi_stream_buffer_free,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_free, %function
furi_stream_buffer_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L12
.L16:
	mov	ip, #2
	.syntax unified
	sukima101:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	ldr	r3, [r0, #36]
	cmp	r3, #0
	bne	.L16
	ldr	r3, [r0, #40]
	cmp	r3, #0
	bne	.L16
	bl	vStreamBufferDelete
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	furi_stream_buffer_free, .-furi_stream_buffer_free
	.section	.text.furi_stream_set_trigger_level,"ax",%progbits
	.align	1
	.global	furi_stream_set_trigger_level
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_set_trigger_level, %function
furi_stream_set_trigger_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L18
	mov	ip, #2
	.syntax unified
	sukima131:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	bl	xStreamBufferSetTriggerLevel
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	furi_stream_set_trigger_level, .-furi_stream_set_trigger_level
	.section	.text.furi_stream_get_trigger_level,"ax",%progbits
	.align	1
	.global	furi_stream_get_trigger_level
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_get_trigger_level, %function
furi_stream_get_trigger_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L20
	mov	ip, #2
	.syntax unified
	sukima158:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	ldr	r0, [r0, #12]
	pop	{r3, pc}
	.size	furi_stream_get_trigger_level, .-furi_stream_get_trigger_level
	.section	.text.furi_stream_buffer_send,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_send
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_send, %function
furi_stream_buffer_send:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L22
	mov	ip, #2
	.syntax unified
	sukima180:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	.syntax unified
	MRS r4, ipsr
	.thumb
	.syntax unified
	cbz	r4, .L23
	add	r3, sp, #4
	bl	xStreamBufferSendFromISR
	ldr	r3, [sp, #4]
	mov	r4, r0
	cbz	r3, .L25
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L25:
	cbz	r4, .L21
	mov	r0, r5
	bl	xStreamBufferBytesAvailable
	ldr	r3, [r5, #12]
	cmp	r0, r3
	bcc	.L21
	movs	r1, #1
	add	r0, r5, #36
	bl	furi_event_loop_link_notify
.L21:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L23:
	bl	xStreamBufferSend
	mov	r4, r0
	b	.L25
	.size	furi_stream_buffer_send, .-furi_stream_buffer_send
	.section	.text.furi_stream_buffer_receive,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_receive
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_receive, %function
furi_stream_buffer_receive:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima245:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	.syntax unified
	MRS r4, ipsr
	.thumb
	.syntax unified
	cbz	r4, .L34
	add	r3, sp, #4
	bl	xStreamBufferReceiveFromISR
	ldr	r3, [sp, #4]
	mov	r4, r0
	cbz	r3, .L36
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L36:
	cbz	r4, .L32
	movs	r1, #2
	add	r0, r5, #36
	bl	furi_event_loop_link_notify
.L32:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L34:
	bl	xStreamBufferReceive
	mov	r4, r0
	b	.L36
	.size	furi_stream_buffer_receive, .-furi_stream_buffer_receive
	.section	.text.furi_stream_buffer_bytes_available,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_bytes_available
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_bytes_available, %function
furi_stream_buffer_bytes_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L45
	mov	ip, #2
	.syntax unified
	sukima303:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L45:
	pop	{r3, lr}
	b	xStreamBufferBytesAvailable
	.size	furi_stream_buffer_bytes_available, .-furi_stream_buffer_bytes_available
	.section	.text.furi_stream_buffer_spaces_available,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_spaces_available
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_spaces_available, %function
furi_stream_buffer_spaces_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L47
	mov	ip, #2
	.syntax unified
	sukima323:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	pop	{r3, lr}
	b	xStreamBufferSpacesAvailable
	.size	furi_stream_buffer_spaces_available, .-furi_stream_buffer_spaces_available
	.section	.text.furi_stream_buffer_is_full,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_is_full
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_is_full, %function
furi_stream_buffer_is_full:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L49
	mov	ip, #2
	.syntax unified
	sukima343:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	bl	xStreamBufferIsFull
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	furi_stream_buffer_is_full, .-furi_stream_buffer_is_full
	.section	.text.furi_stream_buffer_is_empty,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_is_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_is_empty, %function
furi_stream_buffer_is_empty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L51
	mov	ip, #2
	.syntax unified
	sukima371:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	bl	xStreamBufferIsEmpty
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	furi_stream_buffer_is_empty, .-furi_stream_buffer_is_empty
	.section	.text.furi_stream_buffer_reset,"ax",%progbits
	.align	1
	.global	furi_stream_buffer_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_stream_buffer_reset, %function
furi_stream_buffer_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima399:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	bl	xStreamBufferReset
	cmp	r0, #1
	bne	.L55
	add	r0, r4, #36
	movs	r1, #2
	bl	furi_event_loop_link_notify
	movs	r0, #0
.L52:
	pop	{r4, pc}
.L55:
	mov	r0, #-1
	b	.L52
	.size	furi_stream_buffer_reset, .-furi_stream_buffer_reset
	.global	furi_stream_buffer_event_loop_contract
	.section	.rodata.furi_stream_buffer_event_loop_contract,"a"
	.align	2
	.type	furi_stream_buffer_event_loop_contract, %object
	.size	furi_stream_buffer_event_loop_contract, 8
furi_stream_buffer_event_loop_contract:
	.word	furi_stream_buffer_event_loop_get_link
	.word	furi_stream_buffer_event_loop_get_level
