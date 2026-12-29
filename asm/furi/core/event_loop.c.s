@ Main firmware build of furi/core/event_loop.c
@ hand-written: furi_event_loop_link_notify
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
	.file	"event_loop.c"
	.text
	.section	.text.FuriEventLoopTree_new_node,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FuriEventLoopTree_new_node, %function
FuriEventLoopTree_new_node:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #52
	bl	malloc
	cbnz	r0, .L2
	bl	abort
.L2:
	movs	r2, #0
	str	r2, [r0, #24]
	str	r2, [r0]
	pop	{r3, pc}
	.size	FuriEventLoopTree_new_node, .-FuriEventLoopTree_new_node
	.section	.text.furi_event_loop_notify,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_notify, %function
furi_event_loop_notify:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r2, r1
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	ldr	r0, [r0]
	cbz	r3, .L4
	movs	r3, #0
	add	r1, sp, #12
	strd	r3, r1, [sp]
	str	r3, [sp, #12]
	movs	r1, #2
	movs	r3, #1
	bl	xTaskGenericNotifyFromISR
	ldr	r3, [sp, #12]
	cbz	r3, .L3
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L3:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L4:
	str	r3, [sp]
	movs	r1, #2
	movs	r3, #1
	bl	xTaskGenericNotify
	b	.L3
	.size	furi_event_loop_notify, .-furi_event_loop_notify
	.section	.text.FuriEventLoopTree_search_for_leaf.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FuriEventLoopTree_search_for_leaf.isra.0, %function
FuriEventLoopTree_search_for_leaf.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r3, r0
	movs	r4, #0
	mov	r0, r1
.L11:
	ldr	r5, [r0]
	cmp	r5, #0
	bgt	.L14
	str	r4, [r3]
	pop	{r4, r5, r6, r7, pc}
.L14:
	mov	r6, r0
	movs	r1, #0
.L13:
	ldr	r7, [r6, #4]!
	cmp	r7, r2
	bcs	.L12
	adds	r1, r1, #1
	cmp	r1, r5
	bne	.L13
.L12:
	adds	r4, r4, #1
	add	r1, r0, r1, lsl #2
	str	r0, [r3, r4, lsl #2]
	ldr	r0, [r1, #28]
	b	.L11
	.size	FuriEventLoopTree_search_for_leaf.isra.0, .-FuriEventLoopTree_search_for_leaf.isra.0
	.section	.text.FuriEventLoopTree_get.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FuriEventLoopTree_get.isra.0, %function
FuriEventLoopTree_get.isra.0:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #140
	mov	r2, r1
	mov	r4, r1
	mov	r1, r0
	mov	r0, sp
	bl	FuriEventLoopTree_search_for_leaf.isra.0
	ldr	r3, [r0]
	mov	r1, r0
	rsbs	r2, r3, #0
	movs	r3, #0
.L17:
	cmp	r3, r2
	blt	.L20
.L21:
	movs	r0, #0
	b	.L16
.L20:
	ldr	r5, [r1, #4]!
	cmp	r4, r5
	bcc	.L21
	bne	.L19
	adds	r3, r3, #7
	add	r0, r0, r3, lsl #2
.L16:
	add	sp, sp, #140
	@ sp needed
	pop	{r4, r5, pc}
.L19:
	adds	r3, r3, #1
	b	.L17
	.size	FuriEventLoopTree_get.isra.0, .-FuriEventLoopTree_get.isra.0
	.section	.text.furi_event_loop_item_notify,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_item_notify, %function
furi_event_loop_item_notify:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, sp
	mov	r0, r6
	bl	__furi_critical_enter
	ldr	r3, [r4, #28]
	ldr	r5, [r4]
	cbnz	r3, .L23
	ldr	r3, [r4, #24]
	cbnz	r3, .L23
	ldr	r3, [r5, #24]
	add	r2, r4, #24
	add	r1, r5, #20
	str	r2, [r5, #24]
	str	r3, [r4, #28]
	str	r1, [r4, #24]
	str	r2, [r3]
.L23:
	ldm	r6, {r0, r1}
	bl	__furi_critical_exit
	movs	r1, #1
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_event_loop_notify
	.size	furi_event_loop_item_notify, .-furi_event_loop_item_notify
	.section	.text.furi_event_loop_object_subscribe,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_object_subscribe, %function
furi_event_loop_object_subscribe:
	@ args = 8, pretend = 0, frame = 160
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #164
	mov	r4, r3
	ldrd	fp, r3, [sp, #200]
	mov	r9, r1
	mov	r7, r2
	str	r3, [sp, #4]
	mov	r8, r0
	cbnz	r0, .L25
.L57:
	mov	ip, #2
.L55:
	.syntax unified
	sukima221:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldr	r5, [r0]
	bl	furi_thread_get_current_id
	cmp	r5, r0
	bne	.L57
	cmp	r9, #0
	beq	.L57
	cmp	fp, #0
	beq	.L57
	add	r0, sp, #16
	bl	__furi_critical_enter
	ldr	r10, [r8, #12]
	mov	r1, r9
	mov	r0, r10
	bl	FuriEventLoopTree_get.isra.0
	mov	r6, r0
	cmp	r0, #0
	bne	.L57
	movs	r0, #32
	bl	malloc
	ldr	r3, [sp, #4]
	str	r4, [r0, #4]
	strd	r9, r7, [r0, #8]
	str	r3, [r0, #20]
	strd	r6, r6, [r0, #24]
	str	r8, [r0]
	str	fp, [r0, #16]
	mov	r5, r0
	mov	r2, r9
	mov	r1, r10
	add	r0, sp, #24
	bl	FuriEventLoopTree_search_for_leaf.isra.0
	ldr	r7, [r0]
	cmp	r7, #0
	mov	r4, r0
	it	lt
	rsblt	r7, r7, #0
	mov	r3, r0
.L30:
	cmp	r7, r6
	bne	.L33
.L49:
	add	r6, r4, r6, lsl #2
	ldr	r2, [r8, #16]
	str	r9, [r6, #4]
	str	r5, [r6, #28]
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
	adds	r2, r2, #1
	adds	r3, r3, #4
	str	r2, [r8, #16]
	bge	.L36
	bl	FuriEventLoopTree_new_node
	movs	r2, #8
	mov	r6, r0
	add	r1, r4, #16
	adds	r0, r0, #4
	bl	memmove
	movs	r2, #8
	add	r1, r4, #40
	add	r0, r6, #28
	bl	memmove
	mvn	r3, #2
	str	r3, [r4]
	mvn	r3, #1
	str	r3, [r6]
	ldr	r3, [r4, #24]
	str	r3, [r6, #24]
	add	r10, r4, #12
	str	r6, [r4, #24]
.L40:
	ldr	r3, [sp, #24]
	cmp	r3, #0
	bne	.L35
	bl	FuriEventLoopTree_new_node
	movs	r3, #1
	str	r3, [r0]
	ldr	r3, [r10]
	str	r3, [r0, #4]
	strd	r4, r6, [r0, #28]
	str	r0, [r8, #12]
.L36:
	ldr	r3, [r5, #12]
	mov	r0, r9
	ldr	r3, [r3]
	blx	r3
	ldr	r3, [r5, #4]
	and	r1, r3, #3
	cmp	r1, #1
	bne	.L41
	ldr	r2, [r0]
	cmp	r2, #0
	bne	.L57
	str	r5, [r0]
.L43:
	lsls	r3, r3, #29
	bmi	.L47
	ldr	r3, [r5, #12]
	ldr	r0, [r5, #8]
	ldr	r3, [r3, #4]
	blx	r3
	cbz	r0, .L47
	mov	r0, r5
	bl	furi_event_loop_item_notify
.L47:
	ldrd	r0, r1, [sp, #16]
	add	sp, sp, #164
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	__furi_critical_exit
.L33:
	ldr	r2, [r3, #4]!
	cmp	r9, r2
	bcc	.L31
	beq	.L32
	adds	r6, r6, #1
	b	.L30
.L35:
	subs	r3, r3, #1
	add	r2, sp, #160
	str	r3, [sp, #24]
	add	r3, r2, r3, lsl #2
	ldr	r7, [r3, #-132]
	ldr	r3, [r10]
	str	r3, [sp, #8]
	mov	r1, r7
	movs	r3, #0
	ldr	r2, [r1], #24
	eor	r10, r2, r2, asr #31
	sub	r10, r10, r2, asr #31
	add	r2, r10, #1
.L37:
	str	r3, [sp, #4]
	adds	r3, r3, #1
	cmp	r3, r2
	beq	.L38
	ldr	r0, [r1, #4]!
	cmp	r4, r0
	bne	.L37
	str	r3, [sp, #12]
	ldr	r3, [sp, #4]
	add	fp, r3, #2
	lsl	fp, fp, #2
	sub	r10, r10, r3
	sub	r1, fp, #4
	lsl	r2, r10, #2
	add	r1, r1, r7
	add	r0, r7, fp
	bl	memmove
	add	r2, r10, #1
	add	r1, fp, #20
	add	r0, fp, #24
	lsls	r2, r2, #2
	add	r1, r1, r7
	add	r0, r0, r7
	bl	memmove
	ldr	r3, [sp, #12]
.L38:
	ldr	r2, [sp, #4]
	ldr	r1, [sp, #8]
	add	r2, r7, r2, lsl #2
	add	r3, r7, r3, lsl #2
	str	r1, [r2, #4]
	ldr	r1, [r7]
	adds	r1, r1, #1
	cmp	r1, #4
	str	r1, [r7]
	str	r4, [r2, #28]
	str	r6, [r3, #28]
	ble	.L36
	bl	FuriEventLoopTree_new_node
	movs	r2, #8
	mov	r6, r0
	add	r1, r7, #16
	adds	r0, r0, #4
	bl	memmove
	movs	r2, #12
	add	r1, r7, #40
	add	r0, r6, #28
	bl	memmove
	movs	r3, #2
	str	r3, [r7]
	str	r3, [r6]
	ldr	r3, [r7, #24]
	str	r3, [r6, #24]
	add	r10, r7, #12
	str	r6, [r7, #24]
	mov	r4, r7
	b	.L40
.L41:
	cmp	r1, #2
	bne	.L44
	ldr	r2, [r0, #4]
	cmp	r2, #0
	bne	.L57
	str	r5, [r0, #4]
	b	.L43
.L44:
	mov	ip, #0
	b	.L55
.L32:
	add	r6, r4, r6, lsl #2
	str	r5, [r6, #28]
	b	.L36
.L31:
	add	r10, r6, #2
	lsl	r10, r10, #2
	subs	r7, r7, r6
	lsls	r7, r7, #2
	sub	r1, r10, #4
	mov	r2, r7
	add	r1, r1, r4
	add	r0, r4, r10
	bl	memmove
	add	r1, r10, #20
	add	r0, r10, #24
	mov	r2, r7
	add	r1, r1, r4
	add	r0, r0, r4
	bl	memmove
	b	.L49
	.size	furi_event_loop_object_subscribe, .-furi_event_loop_object_subscribe
	.section	.text.furi_event_loop_alloc,"ax",%progbits
	.align	1
	.global	furi_event_loop_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_alloc, %function
furi_event_loop_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #80
	bl	malloc
	mov	r4, r0
	bl	furi_thread_get_current_id
	str	r0, [r4]
	mov	r5, r0
	bl	FuriEventLoopTree_new_node
	add	r2, r4, #20
	strd	r2, r2, [r4, #20]
	add	r2, r4, #28
	movs	r3, #0
	strd	r2, r2, [r4, #28]
	add	r2, r4, #36
	strd	r2, r2, [r4, #36]
	strd	r3, r3, [r4, #44]
	str	r0, [r4, #12]
	str	r3, [r4, #16]
	movs	r1, #2
	mov	r0, r5
	bl	xTaskGenericNotifyStateClear
	mov	r2, #-1
	movs	r1, #2
	mov	r0, r5
	bl	ulTaskGenericNotifyValueClear
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	furi_event_loop_alloc, .-furi_event_loop_alloc
	.section	.rodata.furi_event_loop_free.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Some events were not processed: 0x%lx\000"
.LC1:
	.ascii	"FuriEventLoop\000"
	.section	.text.furi_event_loop_free,"ax",%progbits
	.align	1
	.global	furi_event_loop_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_free, %function
furi_event_loop_free:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	sub	sp, sp, #144
	cbnz	r0, .L60
.L80:
	mov	ip, #2
	.syntax unified
	sukima566:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	ldr	r5, [r0]
	bl	furi_thread_get_current_id
	cmp	r5, r0
	bne	.L80
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L80
	mov	r0, r4
	bl	furi_event_loop_process_timer_queue
	ldr	r2, [r4, #28]
	add	r3, r4, #28
	cmp	r2, r3
	bne	.L80
	ldr	r2, [r4, #20]
	add	r3, r4, #20
	cmp	r2, r3
	bne	.L80
	ldrb	r5, [r4, #68]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L80
	add	r8, sp, #8
	ldr	r3, [r4, #12]
	mov	r2, r8
	mov	r9, r8
.L66:
	ldr	r1, [r3]
	cmp	r1, #0
	bgt	.L67
	add	r2, sp, #144
	add	r2, r2, r5, lsl #2
	movs	r7, #0
	str	r3, [r2, #-132]
.L71:
	ldr	r6, [r8, #4]!
.L68:
	cbnz	r6, .L70
	adds	r7, r7, #1
	cmp	r5, r7
	bge	.L71
	ldr	r0, [r4, #12]
	str	r6, [r4, #16]
	bl	free
	ldr	r1, [r4, #48]
	str	r6, [r4, #12]
.L72:
	cbnz	r1, .L73
	strd	r1, r1, [r4, #44]
	mov	r3, r9
	str	r1, [sp]
	movs	r2, #31
	movs	r0, #2
	str	r1, [sp, #8]
	bl	xTaskGenericNotifyWait
	cmp	r0, #1
	bne	.L74
	ldr	r3, [sp, #8]
	ldr	r2, .L81
	ldr	r1, .L81+4
	movs	r0, #5
	bl	furi_log_print_format
.L74:
	mov	r0, r4
	add	sp, sp, #144
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	free
.L67:
	str	r3, [r2, #4]!
	adds	r5, r5, #1
	ldr	r3, [r3, #28]
	b	.L66
.L70:
	ldr	r10, [r6, #24]
	cbz	r7, .L69
	mov	r0, r6
	bl	free
.L69:
	mov	r6, r10
	b	.L68
.L73:
	ldr	r5, [r1]
	mov	r0, r1
	bl	free
	mov	r1, r5
	b	.L72
.L82:
	.align	2
.L81:
	.word	.LC0
	.word	.LC1
	.size	furi_event_loop_free, .-furi_event_loop_free
	.section	.text.furi_event_loop_stop,"ax",%progbits
	.align	1
	.global	furi_event_loop_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_stop, %function
furi_event_loop_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L84
	mov	ip, #2
	.syntax unified
	sukima708:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	pop	{r3, lr}
	movs	r1, #2
	b	furi_event_loop_notify
	.size	furi_event_loop_stop, .-furi_event_loop_stop
	.section	.text.furi_event_loop_signal_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_signal_callback, %function
furi_event_loop_signal_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L87
	mov	r0, r2
	bl	furi_event_loop_stop
	movs	r0, #1
.L86:
	pop	{r3, pc}
.L87:
	movs	r0, #0
	b	.L86
	.size	furi_event_loop_signal_callback, .-furi_event_loop_signal_callback
	.section	.text.furi_event_loop_pend_callback,"ax",%progbits
	.align	1
	.global	furi_event_loop_pend_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_pend_callback, %function
furi_event_loop_pend_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L89
.L96:
	mov	ip, #2
	.syntax unified
	sukima756:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L89:
	ldr	r7, [r0]
	bl	furi_thread_get_current_id
	cmp	r7, r0
	bne	.L96
	cmp	r5, #0
	beq	.L96
	movs	r0, #12
	strd	r5, r6, [sp]
	bl	malloc
	cbnz	r0, .L92
	bl	abort
.L92:
	movs	r3, #0
	str	r3, [r0]
	ldr	r3, [r4, #44]
	cbz	r3, .L93
	str	r0, [r3]
.L94:
	add	r2, sp, #8
	adds	r3, r0, #4
	str	r0, [r4, #44]
	ldmdb	r2, {r0, r1}
	stm	r3, {r0, r1}
	movs	r1, #8
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_event_loop_notify
.L93:
	str	r0, [r4, #48]
	b	.L94
	.size	furi_event_loop_pend_callback, .-furi_event_loop_pend_callback
	.section	.text.furi_event_loop_subscribe_event_flag,"ax",%progbits
	.align	1
	.global	furi_event_loop_subscribe_event_flag
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_subscribe_event_flag, %function
furi_event_loop_subscribe_event_flag:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, [sp, #16]
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r2, .L98
	bl	furi_event_loop_object_subscribe
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L99:
	.align	2
.L98:
	.word	furi_event_flag_event_loop_contract
	.size	furi_event_loop_subscribe_event_flag, .-furi_event_loop_subscribe_event_flag
	.section	.text.furi_event_loop_subscribe_message_queue,"ax",%progbits
	.align	1
	.global	furi_event_loop_subscribe_message_queue
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_subscribe_message_queue, %function
furi_event_loop_subscribe_message_queue:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, [sp, #16]
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r2, .L101
	bl	furi_event_loop_object_subscribe
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L102:
	.align	2
.L101:
	.word	furi_message_queue_event_loop_contract
	.size	furi_event_loop_subscribe_message_queue, .-furi_event_loop_subscribe_message_queue
	.section	.text.furi_event_loop_subscribe_stream_buffer,"ax",%progbits
	.align	1
	.global	furi_event_loop_subscribe_stream_buffer
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_subscribe_stream_buffer, %function
furi_event_loop_subscribe_stream_buffer:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, [sp, #16]
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r2, .L104
	bl	furi_event_loop_object_subscribe
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L105:
	.align	2
.L104:
	.word	furi_stream_buffer_event_loop_contract
	.size	furi_event_loop_subscribe_stream_buffer, .-furi_event_loop_subscribe_stream_buffer
	.section	.text.furi_event_loop_subscribe_semaphore,"ax",%progbits
	.align	1
	.global	furi_event_loop_subscribe_semaphore
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_subscribe_semaphore, %function
furi_event_loop_subscribe_semaphore:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, [sp, #16]
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r2, .L107
	bl	furi_event_loop_object_subscribe
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L108:
	.align	2
.L107:
	.word	furi_semaphore_event_loop_contract
	.size	furi_event_loop_subscribe_semaphore, .-furi_event_loop_subscribe_semaphore
	.section	.text.furi_event_loop_subscribe_mutex,"ax",%progbits
	.align	1
	.global	furi_event_loop_subscribe_mutex
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_subscribe_mutex, %function
furi_event_loop_subscribe_mutex:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, [sp, #16]
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r2, .L110
	bl	furi_event_loop_object_subscribe
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L111:
	.align	2
.L110:
	.word	furi_mutex_event_loop_contract
	.size	furi_event_loop_subscribe_mutex, .-furi_event_loop_subscribe_mutex
	.section	.text.furi_event_loop_subscribe_thread_flags,"ax",%progbits
	.align	1
	.global	furi_event_loop_subscribe_thread_flags
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_subscribe_thread_flags, %function
furi_event_loop_subscribe_thread_flags:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L113
.L117:
	mov	ip, #2
	.syntax unified
	sukima950:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L113:
	cmp	r1, #0
	beq	.L117
	ldrb	r3, [r0, #68]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L117
	movs	r3, #1
	strd	r1, r2, [r0, #72]
	strb	r3, [r0, #68]
	pop	{r3, pc}
	.size	furi_event_loop_subscribe_thread_flags, .-furi_event_loop_subscribe_thread_flags
	.section	.text.furi_event_loop_unsubscribe_thread_flags,"ax",%progbits
	.align	1
	.global	furi_event_loop_unsubscribe_thread_flags
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_unsubscribe_thread_flags, %function
furi_event_loop_unsubscribe_thread_flags:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L119
.L121:
	mov	ip, #2
	.syntax unified
	sukima979:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
	ldrb	r3, [r0, #68]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L121
	movs	r3, #0
	strb	r3, [r0, #68]
	pop	{r3, pc}
	.size	furi_event_loop_unsubscribe_thread_flags, .-furi_event_loop_unsubscribe_thread_flags
	.section	.text.furi_event_loop_unsubscribe,"ax",%progbits
	.align	1
	.global	furi_event_loop_unsubscribe
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_unsubscribe, %function
furi_event_loop_unsubscribe:
	@ args = 0, pretend = 0, frame = 176
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #180
	mov	r8, r0
	str	r1, [sp, #4]
	cbnz	r0, .L123
.L170:
	mov	ip, #2
.L169:
	.syntax unified
	sukima1009:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	ldr	r4, [r0]
	bl	furi_thread_get_current_id
	cmp	r4, r0
	bne	.L170
	add	r0, sp, #32
	bl	__furi_critical_enter
	ldr	r4, [r8, #12]
	ldr	r1, [sp, #4]
	mov	r0, r4
	bl	FuriEventLoopTree_get.isra.0
	cmp	r0, #0
	beq	.L170
	ldr	r6, [r0]
	ldr	r2, [sp, #4]
	mov	r1, r4
	add	r0, sp, #40
	bl	FuriEventLoopTree_search_for_leaf.isra.0
	ldr	r5, [r0]
	cmp	r5, #0
	mov	r4, r0
	it	lt
	rsblt	r5, r5, #0
	mov	r2, r0
	movs	r3, #0
.L126:
	cmp	r5, r3
	beq	.L170
	ldr	r1, [r2, #4]!
	ldr	r7, [sp, #4]
	cmp	r7, r1
	add	r0, r3, #1
	bne	.L155
	subs	r5, r5, #1
	lsls	r7, r0, #2
	subs	r5, r5, r3
	lsls	r5, r5, #2
	adds	r1, r7, #4
	mov	r2, r5
	add	r1, r1, r4
	adds	r0, r4, r7
	bl	memmove
	add	r1, r7, #28
	add	r0, r7, #24
	mov	r2, r5
	add	r1, r1, r4
	add	r0, r0, r4
	bl	memmove
	ldr	r3, [r4]
	ldr	r2, [r8, #16]
	adds	r3, r3, #1
	cmp	r3, #0
	str	r3, [r4]
	it	lt
	rsblt	r3, r3, #0
	subs	r2, r2, #1
	cmp	r3, #1
	str	r2, [r8, #16]
	bgt	.L136
	ldr	r3, [sp, #40]
	cmp	r3, #0
	beq	.L136
	movs	r0, #1
.L143:
	ldr	r3, [sp, #40]
	add	r2, sp, #176
	subs	r3, r3, #1
	str	r3, [sp, #8]
	str	r3, [sp, #40]
	add	r3, r2, r3, lsl #2
	mov	r1, r4
	ldr	r4, [r3, #-132]
	mov	r3, r4
	ldr	r2, [r3], #24
	eor	r5, r2, r2, asr #31
	sub	r5, r5, r2, asr #31
	str	r5, [sp, #12]
	movs	r5, #0
.L131:
	ldr	r7, [r3, #4]!
	cmp	r1, r7
	beq	.L130
	ldr	r7, [sp, #12]
	adds	r5, r5, #1
	cmp	r7, r5
	bge	.L131
	mov	r5, #-1
.L132:
	add	r3, r4, r5, lsl #2
	ldr	r7, [r3, #32]
	ldr	ip, [r7]
	eor	r2, ip, ip, asr #31
	sub	r2, r2, ip, asr #31
	cmp	r2, #2
	str	r2, [sp, #16]
	ble	.L139
	ldr	r9, [r3, #28]
	str	r3, [sp, #28]
	ldr	r2, [r9]
	eor	r10, r2, r2, asr #31
	sub	r10, r10, r2, asr #31
	add	fp, r10, #1
	add	r3, r9, fp, lsl #2
	str	r3, [sp, #24]
	ldr	r3, [sp, #16]
	subs	r3, r3, #1
	str	r3, [sp, #8]
	lsls	r2, r3, #2
	add	r3, r7, #28
	str	r3, [sp, #12]
	cmp	ip, #0
	add	r3, r7, #32
	add	r0, r7, #4
	add	r1, r7, #8
	str	r3, [sp, #20]
	bgt	.L140
	ldr	r4, [r7, #4]	@ unaligned
	str	r4, [r9, fp, lsl #2]	@ unaligned
	str	r2, [sp, #8]
	bl	memmove
	ldr	r3, [sp, #24]
	ldr	r1, [r7, #28]	@ unaligned
	str	r1, [r3, #24]	@ unaligned
	ldr	r2, [sp, #8]
	ldr	r1, [sp, #20]
	ldr	r0, [sp, #12]
	bl	memmove
	ldr	r3, [sp, #16]
	rsb	r2, r3, #1
	str	r2, [r7]
	mvn	r2, r10
	str	r2, [r9]
	add	r9, r9, r10, lsl #2
	ldr	r3, [sp, #28]
	ldr	r2, [r9, #4]
	str	r2, [r3, #4]
	b	.L136
.L155:
	mov	r3, r0
	b	.L126
.L130:
	cmp	r5, #0
	beq	.L133
	add	r10, r4, r5, lsl #2
	ldr	r9, [r10, #24]
	ldr	r7, [r9]
	cmp	r7, #0
	it	lt
	rsblt	r7, r7, #0
	cmp	r7, #2
	ble	.L134
	ldr	r4, [r10, #28]
	mov	r1, r4
	add	r0, r4, #8
	ldr	r5, [r1], #4
	cmp	r5, #0
	it	lt
	rsblt	r5, r5, #0
	lsls	r2, r5, #2
	str	r2, [sp, #8]
	bl	memmove
	ldr	r3, [r9]
	ldr	r2, [sp, #8]
	cmp	r3, #0
	add	r0, r4, #32
	add	r1, r4, #28
	add	fp, r9, r7, lsl #2
	bgt	.L135
	bl	memmove
	ldr	r3, [r9, r7, lsl #2]	@ unaligned
	str	r3, [r4, #4]	@ unaligned
	ldr	r3, [fp, #24]	@ unaligned
	str	r3, [r4, #28]	@ unaligned
	mvns	r5, r5
	rsb	r3, r7, #1
	str	r5, [r4]
	str	r3, [r9]
	ldr	r3, [fp, #-4]
	str	r3, [r10]
.L136:
	cmp	r6, #0
	beq	.L170
	ldr	r3, [r6]
	cmp	r3, r8
	bne	.L170
	ldr	r3, [r6, #12]
	ldr	r0, [sp, #4]
	ldr	r3, [r3]
	blx	r3
	ldr	r3, [r6, #4]
	and	ip, r3, #3
	cmp	ip, #1
	bne	.L146
	ldr	r3, [r0]
	cmp	r3, r6
	bne	.L170
	movs	r3, #0
	str	r3, [r0]
.L148:
	ldrd	r2, r3, [r6, #24]
	cbnz	r3, .L151
	cbz	r2, .L152
.L151:
	str	r3, [r2, #4]
	str	r2, [r3]
	movs	r3, #0
	strd	r3, r3, [r6, #24]
.L152:
	ldr	r3, [r8, #8]
	cmp	r3, r6
	bne	.L153
	movs	r3, #0
	str	r3, [r6]
.L154:
	ldrd	r0, r1, [sp, #32]
	add	sp, sp, #180
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	__furi_critical_exit
.L135:
	adds	r2, r2, #4
	bl	memmove
	ldr	r3, [r10]	@ unaligned
	str	r3, [r4, #4]	@ unaligned
	add	r3, r9, r7, lsl #2
	adds	r5, r5, #1
	ldr	r3, [r3, #28]
	str	r3, [r4, #28]
	subs	r3, r7, #1
	str	r5, [r4]
	str	r3, [r9]
	ldr	r3, [r9, r7, lsl #2]	@ unaligned
	str	r3, [r10]	@ unaligned
	b	.L136
.L133:
	cmp	r2, #0
	bne	.L132
.L137:
	subs	r5, r5, #1
	b	.L139
.L134:
	ldr	r3, [sp, #12]
	cmp	r5, r3
	blt	.L132
	beq	.L137
.L139:
	add	fp, r4, r5, lsl #2
	ldrd	r9, r10, [fp, #28]
	mov	r1, r10
	ldr	r7, [r9]
	ldr	r3, [r1], #4
	eor	r2, r3, r3, asr #31
	sub	r2, r2, r3, asr #31
	cmp	r7, #0
	str	r2, [sp, #16]
	it	lt
	rsblt	r7, r7, #0
	lsls	r2, r2, #2
	cmp	r0, #0
	beq	.L141
	adds	r0, r7, #1
	lsl	fp, r0, #2
	add	r0, r9, r0, lsl #2
	str	r2, [sp, #20]
	bl	memmove
	add	r0, fp, #24
	ldr	r2, [sp, #20]
	add	r1, r10, #28
	add	r0, r0, r9
	bl	memmove
	ldr	r3, [sp, #16]
	rsbs	r7, r7, #0
	subs	r7, r7, r3
.L142:
	ldr	r3, [r10, #24]
	str	r7, [r9]
	str	r3, [r9, #24]
	mov	r0, r10
	bl	free
	ldr	r3, [sp, #12]
	adds	r7, r5, #1
	subs	r5, r3, r5
	lsls	r7, r7, #2
	subs	r5, r5, #1
	lsls	r5, r5, #2
	adds	r1, r7, #4
	mov	r2, r5
	add	r1, r1, r4
	adds	r0, r4, r7
	bl	memmove
	add	r1, r7, #32
	add	r0, r7, #28
	mov	r2, r5
	add	r1, r1, r4
	add	r0, r0, r4
	bl	memmove
	ldr	r3, [r4]
	subs	r3, r3, #1
	eor	r2, r3, r3, asr #31
	sub	r2, r2, r3, asr #31
	cmp	r2, #1
	str	r3, [r4]
	bgt	.L136
	ldr	r2, [sp, #8]
	movs	r0, #0
	cmp	r2, #0
	bne	.L143
	cmp	r3, #0
	bne	.L136
	ldr	r3, [r4, #28]
	str	r3, [r8, #12]
	mov	r0, r4
	bl	free
	b	.L136
.L140:
	adds	r5, r5, #1
	str	r2, [sp, #16]
	ldr	r3, [r4, r5, lsl #2]	@ unaligned
	str	r3, [r9, fp, lsl #2]	@ unaligned
	ldr	r3, [r7, #4]	@ unaligned
	str	r3, [r4, r5, lsl #2]	@ unaligned
	bl	memmove
	add	r3, r9, r10, lsl #2
	ldr	r2, [sp, #16]
	ldr	r1, [r7, #28]
	str	r1, [r3, #32]
	ldr	r0, [sp, #12]
	ldr	r1, [sp, #20]
	adds	r2, r2, #4
	bl	memmove
	ldr	r3, [sp, #8]
	str	r3, [r7]
	str	fp, [r9]
	b	.L136
.L141:
	adds	r0, r7, #2
	lsls	r3, r0, #2
	add	r0, r9, r0, lsl #2
	strd	r2, r3, [sp, #20]
	bl	memmove
	ldr	r3, [sp, #24]
	ldr	r2, [sp, #20]
	add	r0, r3, #24
	adds	r2, r2, #4
	add	r1, r10, #28
	add	r0, r0, r9
	bl	memmove
	add	r3, r9, r7, lsl #2
	ldr	r2, [fp, #4]
	str	r2, [r3, #4]
	ldr	r3, [sp, #16]
	adds	r7, r7, #1
	add	r7, r7, r3
	b	.L142
.L146:
	cmp	ip, #2
	bne	.L149
	ldr	r3, [r0, #4]
	cmp	r3, r6
	bne	.L169
	movs	r3, #0
	str	r3, [r0, #4]
	b	.L148
.L149:
	mov	ip, #0
	b	.L169
.L153:
	mov	r0, r6
	bl	free
	b	.L154
	.size	furi_event_loop_unsubscribe, .-furi_event_loop_unsubscribe
	.section	.text.furi_event_loop_run,"ax",%progbits
	.align	1
	.global	furi_event_loop_run
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_run, %function
furi_event_loop_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #28
	cbnz	r0, .L172
.L226:
	mov	ip, #2
.L197:
	.syntax unified
	sukima1490:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L172:
	ldr	r5, [r0]
	bl	furi_thread_get_current_id
	cmp	r5, r0
	bne	.L226
	bl	furi_thread_get_current
	mov	r7, r0
	bl	furi_thread_get_signal_callback
	cbnz	r0, .L174
	ldr	r1, .L227
	mov	r2, r4
	mov	r0, r7
	bl	furi_thread_set_signal_callback
.L174:
	mov	r0, r4
	bl	furi_event_loop_init_tick
	movs	r3, #1
	strb	r3, [r4, #4]
	mov	r8, #0
.L198:
	mov	r0, r4
	bl	furi_event_loop_get_timer_wait_time
	mov	r5, r0
	mov	r0, r4
	bl	furi_event_loop_get_tick_wait_time
	add	r3, sp, #12
	cmp	r5, r0
	ite	ls
	strls	r5, [sp]
	strhi	r0, [sp]
	movs	r2, #31
	movs	r1, #0
	movs	r0, #2
	str	r8, [sp, #12]
	bl	xTaskGenericNotifyWait
	cmp	r0, #1
	bne	.L175
	ldr	r2, [sp, #12]
	ands	fp, r2, #2
	beq	.L176
	strb	r8, [r4, #4]
	mov	r0, r7
	bl	furi_thread_get_signal_callback
	ldr	r3, .L227
	cmp	r3, r0
	bne	.L221
	movs	r2, #0
	mov	r1, r2
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_thread_set_signal_callback
.L176:
	ands	r6, r2, #1
	beq	.L179
	mov	r9, r4
	add	r6, sp, #16
	mov	r0, r6
	bl	__furi_critical_enter
	ldr	r5, [r9, #20]!
	cmp	r5, r9
	bne	.L180
.L188:
	ldm	r6, {r0, r1}
	bl	__furi_critical_exit
	ldr	r2, [sp, #12]
	bics	r2, r2, #1
	beq	.L198
	str	r8, [sp]
.L223:
	ldr	r0, [r4]
	movs	r3, #1
	movs	r1, #2
	bl	xTaskGenericNotify
	b	.L198
.L180:
	mov	r10, r5
	ldm	r6, {r0, r1}
	ldr	r3, [r10], #-24
	str	r3, [r4, #20]
	str	r9, [r3, #4]
	strd	fp, fp, [r5]
	bl	__furi_critical_exit
	ldr	r3, [r5, #-20]
	lsls	r0, r3, #28
	bpl	.L182
	ldr	r1, [r5, #-16]
	mov	r0, r4
	bl	furi_event_loop_unsubscribe
.L182:
	ldrd	r1, r0, [r5, #-20]
	ands	fp, r1, #4
	str	r10, [r4, #8]
	beq	.L183
	ldrd	r3, r1, [r5, #-8]
	blx	r3
	str	r8, [r4, #8]
.L225:
	ldr	r3, [r5, #-24]
	cbnz	r3, .L185
.L184:
	mov	r0, r10
	bl	free
	b	.L185
.L183:
	ldr	r3, [r5, #-12]
	ldr	r3, [r3, #4]
	blx	r3
	cbnz	r0, .L186
	str	r0, [r4, #8]
	b	.L225
.L186:
	ldrd	r3, r1, [r5, #-8]
	ldr	r0, [r5, #-16]
	blx	r3
	ldr	r3, [r5, #-12]
	ldrd	r1, r0, [r5, #-20]
	ldr	r3, [r3, #4]
	blx	r3
	ldr	r3, [r5, #-24]
	str	fp, [r4, #8]
	cmp	r3, #0
	beq	.L184
	cbz	r0, .L185
	mov	r0, r10
	bl	furi_event_loop_item_notify
.L185:
	mov	r0, r6
	bl	__furi_critical_enter
	ldr	r3, [r4, #20]
	cmp	r9, r3
	beq	.L188
	str	r8, [sp]
	movs	r3, #1
	ldr	r0, [r4]
	mov	r2, r3
	movs	r1, #2
	bl	xTaskGenericNotify
	b	.L188
.L179:
	lsls	r1, r2, #29
	bpl	.L191
	mov	r0, r4
	bl	furi_event_loop_process_timer_queue
	ldr	r2, [sp, #12]
	bics	r2, r2, #4
	beq	.L198
	str	r6, [sp]
	b	.L223
.L191:
	lsls	r3, r2, #28
	bpl	.L222
.L193:
	ldr	r3, [r4, #48]
	cmp	r3, #0
	beq	.L198
	ldrd	r2, r0, [r3, #4]
	blx	r2
	ldr	r5, [r4, #48]
	ldr	r3, [r5]
	str	r3, [r4, #48]
	mov	r0, r5
	bl	free
	ldr	r3, [r4, #44]
	cmp	r5, r3
	it	eq
	moveq	r3, #0
	str	r3, [r4, #44]
	b	.L193
.L222:
	ands	ip, r2, #16
	beq	.L197
	ldrb	r3, [r4, #68]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L198
	ldrd	r3, r0, [r4, #72]
	blx	r3
	b	.L198
.L175:
	mov	r0, r4
	bl	furi_event_loop_process_expired_timers
	cmp	r0, #0
	bne	.L198
	mov	r0, r4
	bl	furi_event_loop_process_tick
	b	.L198
.L221:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L228:
	.align	2
.L227:
	.word	furi_event_loop_signal_callback
	.size	furi_event_loop_run, .-furi_event_loop_run
	.section	.text.furi_event_loop_is_subscribed,"ax",%progbits
	.align	1
	.global	furi_event_loop_is_subscribed
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_is_subscribed, %function
furi_event_loop_is_subscribed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L230
.L232:
	mov	ip, #2
	.syntax unified
	sukima1771:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L230:
	ldr	r5, [r0]
	bl	furi_thread_get_current_id
	cmp	r5, r0
	bne	.L232
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	FuriEventLoopTree_get.isra.0
	mov	r4, r0
	ldm	r5, {r0, r1}
	bl	__furi_critical_exit
	subs	r0, r4, #0
	it	ne
	movne	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	furi_event_loop_is_subscribed, .-furi_event_loop_is_subscribed
	.section	.text.furi_event_loop_thread_flag_callback,"ax",%progbits
	.align	1
	.global	furi_event_loop_thread_flag_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_thread_flag_callback, %function
furi_event_loop_thread_flag_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L234
	movs	r3, #0
	add	r2, sp, #12
	strd	r3, r2, [sp]
	str	r3, [sp, #12]
	movs	r2, #16
	movs	r3, #1
	movs	r1, #2
	bl	xTaskGenericNotifyFromISR
	ldr	r3, [sp, #12]
	cbz	r3, .L233
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L233:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L234:
	str	r3, [sp]
	movs	r2, #16
	movs	r3, #1
	movs	r1, #2
	bl	xTaskGenericNotify
	b	.L233
	.size	furi_event_loop_thread_flag_callback, .-furi_event_loop_thread_flag_callback
@ void furi_event_loop_link_notify(FuriEventLoopLink* instance, FuriEventLoopEvent event)
@
@ Nearly every call finds nobody listening, and then there is nothing to do.
@ That is checked with one read, without the critical section: a pointer is
@ read in one piece, so the answer is one the locked version could give too.
@ If somebody listens, the pointer is read again inside the critical section.
@
@ The locked version leaves the interrupt mask as it was, except when a thread
@ has raised BASEPRI on its own. That case always takes the locked way.
	.section	.text.furi_event_loop_link_notify,"ax",%progbits
	.align	3
	.global	furi_event_loop_link_notify
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_link_notify, %function
furi_event_loop_link_notify:
	lsls	r3, r1, #31		@ N = FuriEventLoopEventIn, C = FuriEventLoopEventOut
	bpl	2f
	ldr	r3, [r0]		@ item_in
	mrs	r2, basepri
	orrs	r3, r3, r2
	bne	3f
	bx	lr
2:	bcc	3f			@ neither of them: crashes below
	ldr	r3, [r0, #4]		@ item_out
	mrs	r2, basepri
	orrs	r3, r3, r2
	bne	3f
	bx	lr

3:	push	{r0, r1, r4, r5, r6, lr}	@ the first two are room for the critical info
	mov	r5, r0
	mov	r4, r1
	mov	r0, sp
	bl	__furi_critical_enter
	lsls	r3, r4, #31
	bpl	5f
	ldr	r0, [r5]		@ item_in
4:	cbz	r0, 6f
	bl	furi_event_loop_item_notify
6:	pop	{r0, r1, r4, r5, r6, lr}
	b	__furi_critical_exit
5:	ands	ip, r4, #2
	beq	7f
	ldr	r0, [r5, #4]		@ item_out
	b	4b
7:	bl	__furi_crash_implementation	@ ip = 0: no message
	.size	furi_event_loop_link_notify, .-furi_event_loop_link_notify
