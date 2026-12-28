@ Main firmware build of furi/core/thread.c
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
	.file	"thread.c"
	.text
	.section	.text.furi_thread_set_state,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_state, %function
furi_thread_set_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #152]
	strb	r1, [r0, #136]
	cbz	r4, .L1
	mov	r3, r4
	ldr	r2, [r0, #156]
	ldr	r4, [sp], #4
	bx	r3	@ indirect register sibling call
.L1:
	ldr	r4, [sp], #4
	bx	lr
	.size	furi_thread_set_state, .-furi_thread_set_state
	.section	.text.furi_thread_set_name.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_name.part.0, %function
furi_thread_set_name.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima30:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_thread_set_name.part.0, .-furi_thread_set_name.part.0
	.thumb_set furi_thread_set_context.part.0,furi_thread_set_name.part.0
	.thumb_set furi_thread_set_callback.part.0,furi_thread_set_name.part.0
	.thumb_set furi_thread_set_appid.part.0,furi_thread_set_name.part.0
	.section	.text.__furi_thread_stdout_flush,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_thread_stdout_flush, %function
__furi_thread_stdout_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, [r0, #192]
	mov	r5, r0
	mov	r0, r6
	bl	furi_string_size
	mov	r4, r0
	cbz	r0, .L5
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r3, [r5, #188]
	cbz	r3, .L6
	ldr	r2, [r5, #196]
	mov	r1, r4
	blx	r3
.L7:
	mov	r0, r6
	bl	furi_string_reset
.L5:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L6:
	mov	r1, r4
	bl	furi_log_tx
	b	.L7
	.size	__furi_thread_stdout_flush, .-__furi_thread_stdout_flush
	.section	.rodata.furi_thread_catch.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"You are doing it wrong\000"
	.section	.text.furi_thread_catch,"ax",%progbits
	.align	1
	.global	furi_thread_catch
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_catch, %function
furi_thread_catch:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.syntax unified
	nop
	.thumb
	.syntax unified
	ldr	ip, .L12
	.syntax unified
	sukima81:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	.align	2
.L12:
	.word	.LC0
	.size	furi_thread_catch, .-furi_thread_catch
	.section	.text.furi_thread_init,"ax",%progbits
	.align	1
	.global	furi_thread_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_init, %function
furi_thread_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r1, #4
	movs	r0, #8
	bl	furi_message_queue_alloc
	ldr	r3, .L15
	str	r0, [r3]
	pop	{r3, pc}
.L16:
	.align	2
.L15:
	.word	furi_thread_scrub_message_queue
	.size	furi_thread_init, .-furi_thread_init
	.section	.text.furi_thread_scrub,"ax",%progbits
	.align	1
	.global	furi_thread_scrub
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_scrub, %function
furi_thread_scrub:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #0
	ldr	r6, .L22
	str	r3, [sp, #4]
.L20:
	ldr	r0, [r6]
	mov	r2, #-1
	add	r1, sp, #4
	bl	furi_message_queue_get
	mov	r4, r0
	cbz	r0, .L18
.L21:
	mov	ip, #2
	.syntax unified
	sukima133:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	ldr	r5, [sp, #4]
	mov	r0, r5
	bl	vTaskDelete
	mov	r1, r4
	mov	r0, r5
	bl	pvTaskGetThreadLocalStoragePointer
	ldr	r3, [sp, #4]
	cmp	r3, r0
	bne	.L21
	mov	r1, r4
	mov	r0, r5
	mov	r2, r4
	bl	vTaskSetThreadLocalStoragePointer
	ldr	r0, [sp, #4]
	mov	r1, r4
	bl	furi_thread_set_state
	b	.L20
.L23:
	.align	2
.L22:
	.word	furi_thread_scrub_message_queue
	.size	furi_thread_scrub, .-furi_thread_scrub
	.section	.text.furi_thread_set_name,"ax",%progbits
	.align	1
	.global	furi_thread_set_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_name, %function
furi_thread_set_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima176:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L26
	bl	furi_thread_set_name.part.0
.L26:
	ldr	r0, [r0, #168]
	cbz	r0, .L27
	bl	free
.L27:
	cbz	r4, .L28
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L28:
	str	r4, [r5, #168]
	pop	{r3, r4, r5, pc}
	.size	furi_thread_set_name, .-furi_thread_set_name
	.section	.text.furi_thread_set_appid,"ax",%progbits
	.align	1
	.global	furi_thread_set_appid
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_appid, %function
furi_thread_set_appid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima221:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L37
	bl	furi_thread_set_appid.part.0
.L37:
	ldr	r0, [r0, #172]
	cbz	r0, .L38
	bl	free
.L38:
	cbz	r4, .L39
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L39:
	str	r4, [r5, #172]
	pop	{r3, r4, r5, pc}
	.size	furi_thread_set_appid, .-furi_thread_set_appid
	.section	.text.furi_thread_free,"ax",%progbits
	.align	1
	.global	furi_thread_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_free, %function
furi_thread_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L47
.L55:
	mov	ip, #2
	.syntax unified
	sukima266:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	ldrb	r3, [r0, #212]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L55
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	and	r5, r3, #255
	cmp	r3, #0
	bne	.L55
	mov	r1, r5
	bl	furi_thread_set_name
	mov	r0, r4
	mov	r1, r5
	bl	furi_thread_set_appid
	ldr	r0, [r4, #132]
	cbz	r0, .L50
	bl	free
.L50:
	ldr	r0, [r4, #192]
	bl	furi_string_free
	ldr	r0, [r4, #204]
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	furi_thread_free, .-furi_thread_free
	.section	.rodata.furi_thread_init_common.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"unknown\000"
.LC2:
	.ascii	"driver\000"
	.section	.text.furi_thread_init_common,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_init_common, %function
furi_thread_init_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #192]
	bl	furi_string_alloc
	str	r0, [r4, #204]
	bl	xTaskGetSchedulerState
	cmp	r0, #1
	beq	.L57
	movs	r1, #0
	mov	r0, r1
	bl	pvTaskGetThreadLocalStoragePointer
	mov	r5, r0
	cbz	r0, .L58
	ldr	r1, [r0, #172]
	cbz	r1, .L58
.L76:
	mov	r0, r4
	bl	furi_thread_set_appid
.L59:
	movs	r3, #16
	strb	r3, [r4, #176]
	bl	furi_hal_rtc_get_heap_track_mode
	cmp	r0, #3
	bne	.L61
	movs	r3, #1
.L77:
	strb	r3, [r4, #213]
.L56:
	pop	{r3, r4, r5, pc}
.L58:
	ldr	r1, .L78
	b	.L76
.L57:
	ldr	r1, .L78+4
	mov	r0, r4
	bl	furi_thread_set_appid
	movs	r5, #0
	b	.L59
.L61:
	cmp	r0, #2
	bne	.L63
	bl	xTaskGetCurrentTaskHandle
	cbz	r0, .L63
	cmp	r5, #0
	beq	.L56
	ldrb	r3, [r5, #213]	@ zero_extendqisi2
	b	.L77
.L63:
	movs	r3, #0
	b	.L77
.L79:
	.align	2
.L78:
	.word	.LC1
	.word	.LC2
	.size	furi_thread_init_common, .-furi_thread_init_common
	.section	.text.furi_thread_alloc,"ax",%progbits
	.align	1
	.global	furi_thread_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_alloc, %function
furi_thread_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #216
	bl	malloc
	mov	r4, r0
	bl	furi_thread_init_common
	mov	r0, r4
	pop	{r4, pc}
	.size	furi_thread_alloc, .-furi_thread_alloc
	.section	.text.furi_thread_set_stack_size,"ax",%progbits
	.align	1
	.global	furi_thread_set_stack_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_stack_size, %function
furi_thread_set_stack_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L82
.L93:
	mov	ip, #2
	.syntax unified
	sukima419:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L93
	cmp	r1, #0
	beq	.L93
	ldr	r3, .L94
	cmp	r1, r3
	bhi	.L93
	lsls	r3, r1, #30
	bne	.L93
	ldrb	r3, [r0, #212]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L93
	ldr	r0, [r0, #132]
	cbz	r0, .L88
	bl	free
.L88:
	mov	r0, r5
	bl	malloc
	str	r5, [r4, #180]
	str	r0, [r4, #132]
	pop	{r3, r4, r5, pc}
.L95:
	.align	2
.L94:
	.word	262140
	.size	furi_thread_set_stack_size, .-furi_thread_set_stack_size
	.section	.text.furi_thread_set_callback,"ax",%progbits
	.align	1
	.global	furi_thread_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_callback, %function
furi_thread_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L97
	mov	ip, #2
	.syntax unified
	sukima475:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L97:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L98
	bl	furi_thread_set_callback.part.0
.L98:
	str	r1, [r0, #144]
	pop	{r3, pc}
	.size	furi_thread_set_callback, .-furi_thread_set_callback
	.section	.text.furi_thread_set_context,"ax",%progbits
	.align	1
	.global	furi_thread_set_context
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_context, %function
furi_thread_set_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L100
	mov	ip, #2
	.syntax unified
	sukima503:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L101
	bl	furi_thread_set_context.part.0
.L101:
	str	r1, [r0, #148]
	pop	{r3, pc}
	.size	furi_thread_set_context, .-furi_thread_set_context
	.section	.text.furi_thread_alloc_ex,"ax",%progbits
	.align	1
	.global	furi_thread_alloc_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_alloc_ex, %function
furi_thread_alloc_ex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r2
	mov	r5, r3
	mov	r7, r1
	mov	r8, r0
	bl	furi_thread_alloc
	mov	r1, r8
	mov	r4, r0
	bl	furi_thread_set_name
	mov	r1, r7
	mov	r0, r4
	bl	furi_thread_set_stack_size
	mov	r1, r6
	mov	r0, r4
	bl	furi_thread_set_callback
	mov	r0, r4
	mov	r1, r5
	bl	furi_thread_set_context
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	.size	furi_thread_alloc_ex, .-furi_thread_alloc_ex
	.section	.text.furi_thread_alloc_service,"ax",%progbits
	.align	1
	.global	furi_thread_alloc_service
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_alloc_service, %function
furi_thread_alloc_service:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	movs	r0, #216
	mov	r7, r2
	mov	r5, r1
	mov	r6, r3
	bl	memmgr_alloc_from_pool
	mov	r4, r0
	bl	furi_thread_init_common
	mov	r0, r5
	bl	memmgr_alloc_from_pool
	movs	r3, #1
	strb	r3, [r4, #212]
	str	r0, [r4, #132]
	mov	r1, r8
	mov	r0, r4
	str	r5, [r4, #180]
	bl	furi_thread_set_name
	mov	r1, r7
	mov	r0, r4
	bl	furi_thread_set_callback
	mov	r0, r4
	mov	r1, r6
	bl	furi_thread_set_context
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	.size	furi_thread_alloc_service, .-furi_thread_alloc_service
	.section	.text.furi_thread_set_priority,"ax",%progbits
	.align	1
	.global	furi_thread_set_priority
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_priority, %function
furi_thread_set_priority:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L105
.L109:
	mov	ip, #2
	.syntax unified
	sukima595:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L105:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L109
	cmp	r1, #31
	bhi	.L109
	strb	r1, [r0, #176]
	pop	{r3, pc}
	.size	furi_thread_set_priority, .-furi_thread_set_priority
	.section	.text.furi_thread_get_priority,"ax",%progbits
	.align	1
	.global	furi_thread_get_priority
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_priority, %function
furi_thread_get_priority:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L111
	mov	ip, #2
	.syntax unified
	sukima623:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L111:
	bl	uxTaskPriorityGet
	uxtb	r0, r0
	pop	{r3, pc}
	.size	furi_thread_get_priority, .-furi_thread_get_priority
	.section	.text.furi_thread_set_current_priority,"ax",%progbits
	.align	1
	.global	furi_thread_set_current_priority
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_current_priority, %function
furi_thread_set_current_priority:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #31
	push	{r3, lr}
	mov	r1, r0
	bls	.L113
	mov	ip, #2
	.syntax unified
	sukima647:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L113:
	pop	{r3, lr}
	movs	r0, #0
	b	vTaskPrioritySet
	.size	furi_thread_set_current_priority, .-furi_thread_set_current_priority
	.section	.text.furi_thread_get_current_priority,"ax",%progbits
	.align	1
	.global	furi_thread_get_current_priority
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_current_priority, %function
furi_thread_get_current_priority:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #0
	bl	uxTaskPriorityGet
	uxtb	r0, r0
	pop	{r3, pc}
	.size	furi_thread_get_current_priority, .-furi_thread_get_current_priority
	.section	.text.furi_thread_set_state_callback,"ax",%progbits
	.align	1
	.global	furi_thread_set_state_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_state_callback, %function
furi_thread_set_state_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L116
.L118:
	mov	ip, #2
	.syntax unified
	sukima683:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L116:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L118
	str	r1, [r0, #152]
	pop	{r3, pc}
	.size	furi_thread_set_state_callback, .-furi_thread_set_state_callback
	.section	.text.furi_thread_set_state_context,"ax",%progbits
	.align	1
	.global	furi_thread_set_state_context
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_state_context, %function
furi_thread_set_state_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L120
.L122:
	mov	ip, #2
	.syntax unified
	sukima708:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L120:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L122
	str	r1, [r0, #156]
	pop	{r3, pc}
	.size	furi_thread_set_state_context, .-furi_thread_set_state_context
	.section	.text.furi_thread_get_state,"ax",%progbits
	.align	1
	.global	furi_thread_get_state
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_state, %function
furi_thread_get_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L124
	mov	ip, #2
	.syntax unified
	sukima732:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L124:
	ldrb	r0, [r0, #136]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	furi_thread_get_state, .-furi_thread_get_state
	.section	.text.furi_thread_get_signal_callback,"ax",%progbits
	.align	1
	.global	furi_thread_get_signal_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_signal_callback, %function
furi_thread_get_signal_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L126
	mov	ip, #2
	.syntax unified
	sukima753:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L126:
	ldr	r0, [r0, #160]
	pop	{r3, pc}
	.size	furi_thread_get_signal_callback, .-furi_thread_get_signal_callback
	.section	.text.furi_thread_signal,"ax",%progbits
	.align	1
	.global	furi_thread_signal
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_signal, %function
furi_thread_signal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	mov	r1, r2
	cbnz	r3, .L128
	mov	ip, #2
	.syntax unified
	sukima777:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L128:
	ldr	r4, [r3, #160]
	cbz	r4, .L129
	ldr	r2, [r3, #164]
	mov	r3, r4
	pop	{r4, lr}
	bx	r3
.L129:
	mov	r0, r4
	pop	{r4, pc}
	.size	furi_thread_signal, .-furi_thread_signal
	.section	.text.furi_thread_start,"ax",%progbits
	.align	1
	.global	furi_thread_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_start, %function
furi_thread_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	cbnz	r0, .L131
.L137:
	mov	ip, #2
	.syntax unified
	sukima811:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L131:
	ldr	r3, [r0, #144]
	cmp	r3, #0
	beq	.L137
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L137
	ldr	r3, [r0, #180]
	cmp	r3, #0
	beq	.L137
	movs	r1, #2
	bl	furi_thread_set_state
	ldr	r2, [r4, #180]
	str	r4, [sp, #8]
	ldr	r3, [r4, #132]
	str	r3, [sp, #4]
	ldrb	r3, [r4, #176]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r1, [r4, #168]
	ldr	r0, .L138
	mov	r3, r4
	lsrs	r2, r2, #2
	bl	xTaskCreateStatic
	cmp	r4, r0
	bne	.L137
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L139:
	.align	2
.L138:
	.word	furi_thread_body
	.size	furi_thread_start, .-furi_thread_start
	.section	.text.furi_thread_get_id,"ax",%progbits
	.align	1
	.global	furi_thread_get_id
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_id, %function
furi_thread_get_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L141
	mov	ip, #2
	.syntax unified
	sukima870:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L141:
	pop	{r3, pc}
	.size	furi_thread_get_id, .-furi_thread_get_id
	.section	.text.furi_thread_enable_heap_trace,"ax",%progbits
	.align	1
	.global	furi_thread_enable_heap_trace
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_enable_heap_trace, %function
furi_thread_enable_heap_trace:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L143
.L145:
	mov	ip, #2
	.syntax unified
	sukima890:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L143:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L145
	movs	r3, #1
	strb	r3, [r0, #213]
	pop	{r3, pc}
	.size	furi_thread_enable_heap_trace, .-furi_thread_enable_heap_trace
	.section	.text.furi_thread_disable_heap_trace,"ax",%progbits
	.align	1
	.global	furi_thread_disable_heap_trace
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_disable_heap_trace, %function
furi_thread_disable_heap_trace:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L147
.L149:
	mov	ip, #2
	.syntax unified
	sukima916:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L147:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	and	r2, r3, #255
	cmp	r3, #0
	bne	.L149
	strb	r2, [r0, #213]
	pop	{r3, pc}
	.size	furi_thread_disable_heap_trace, .-furi_thread_disable_heap_trace
	.section	.text.furi_thread_get_heap_size,"ax",%progbits
	.align	1
	.global	furi_thread_get_heap_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_heap_size, %function
furi_thread_get_heap_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L151
.L153:
	mov	ip, #2
	.syntax unified
	sukima941:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L151:
	ldrb	r3, [r0, #213]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L153
	ldr	r0, [r0, #184]
	pop	{r3, pc}
	.size	furi_thread_get_heap_size, .-furi_thread_get_heap_size
	.section	.text.furi_thread_get_return_code,"ax",%progbits
	.align	1
	.global	furi_thread_get_return_code
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_return_code, %function
furi_thread_get_return_code:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L155
.L157:
	mov	ip, #2
	.syntax unified
	sukima967:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L155:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L157
	ldr	r0, [r0, #140]
	pop	{r3, pc}
	.size	furi_thread_get_return_code, .-furi_thread_get_return_code
	.section	.text.furi_thread_get_current_id,"ax",%progbits
	.align	1
	.global	furi_thread_get_current_id
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_current_id, %function
furi_thread_get_current_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	xTaskGetCurrentTaskHandle
	.size	furi_thread_get_current_id, .-furi_thread_get_current_id
	.section	.text.furi_thread_get_current,"ax",%progbits
	.align	1
	.global	furi_thread_get_current
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_current, %function
furi_thread_get_current:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	mov	r0, r1
	b	pvTaskGetThreadLocalStoragePointer
	.size	furi_thread_get_current, .-furi_thread_get_current
	.section	.text.furi_thread_set_signal_callback,"ax",%progbits
	.align	1
	.global	furi_thread_set_signal_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_signal_callback, %function
furi_thread_set_signal_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L161
.L166:
	mov	ip, #2
	.syntax unified
	sukima1013:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L161:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L162
	bl	furi_thread_get_current
	cmp	r4, r0
	bne	.L166
.L162:
	strd	r6, r5, [r4, #160]
	pop	{r4, r5, r6, pc}
	.size	furi_thread_set_signal_callback, .-furi_thread_set_signal_callback
	.section	.text.furi_thread_join,"ax",%progbits
	.align	1
	.global	furi_thread_join
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_join, %function
furi_thread_join:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L168
.L174:
	mov	ip, #2
	.syntax unified
	sukima1045:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L168:
	ldrb	r3, [r0, #212]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L174
	bl	furi_thread_get_current
	cmp	r4, r0
	beq	.L174
.L170:
	ldrb	r3, [r4, #136]	@ zero_extendqisi2
	cbnz	r3, .L171
	movs	r0, #1
	pop	{r4, pc}
.L171:
	movs	r0, #2
	bl	furi_delay_tick
	b	.L170
	.size	furi_thread_join, .-furi_thread_join
	.section	.text.furi_thread_yield,"ax",%progbits
	.align	1
	.global	furi_thread_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_yield, %function
furi_thread_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L176
	mov	ip, #2
	.syntax unified
	sukima1087:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L176:
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
	pop	{r3, pc}
	.size	furi_thread_yield, .-furi_thread_yield
	.section	.text.furi_thread_flags_set,"ax",%progbits
	.align	1
	.global	furi_thread_flags_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_flags_set, %function
furi_thread_flags_set:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r2, r1
	mov	r4, r0
	cbz	r0, .L178
	cmp	r1, #0
	bge	.L179
.L178:
	mvn	r3, #3
	str	r3, [sp, #8]
.L180:
	mov	r0, r4
	bl	furi_event_loop_thread_flag_callback
	ldr	r0, [sp, #8]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L179:
	mov	r3, #-1
	str	r3, [sp, #8]
	.syntax unified
	MRS r5, ipsr
	.thumb
	.syntax unified
	add	r6, sp, #8
	cbz	r5, .L181
	movs	r5, #0
	add	r3, sp, #12
	strd	r5, r3, [sp]
	movs	r3, #1
	mov	r1, r3
	str	r5, [sp, #12]
	bl	xTaskGenericNotifyFromISR
	mov	r3, r5
	strd	r6, r5, [sp]
	mov	r2, r5
	movs	r1, #1
	mov	r0, r4
	bl	xTaskGenericNotifyFromISR
	ldr	r3, [sp, #12]
	cmp	r3, #0
	beq	.L180
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
	b	.L180
.L181:
	movs	r3, #1
	mov	r1, r3
	str	r5, [sp]
	bl	xTaskGenericNotify
	str	r6, [sp]
	mov	r3, r5
	mov	r2, r5
	movs	r1, #1
	mov	r0, r4
	bl	xTaskGenericNotify
	b	.L180
	.size	furi_thread_flags_set, .-furi_thread_flags_set
	.section	.text.furi_thread_flags_clear,"ax",%progbits
	.align	1
	.global	furi_thread_flags_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_flags_clear, %function
furi_thread_flags_clear:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #20
	.syntax unified
	MRS r6, ipsr
	.thumb
	.syntax unified
	cbnz	r6, .L191
	cmp	r0, #0
	blt	.L192
	bl	xTaskGetCurrentTaskHandle
	add	r3, sp, #12
	str	r3, [sp]
	movs	r1, #1
	mov	r3, r6
	mov	r2, r6
	mov	r7, r0
	bl	xTaskGenericNotify
	cmp	r0, #1
	mov	r1, r0
	bne	.L190
	ldr	r5, [sp, #12]
	str	r6, [sp]
	bic	r2, r5, r4
	movs	r3, #3
	mov	r0, r7
	str	r2, [sp, #12]
	bl	xTaskGenericNotify
	cmp	r0, #1
	beq	.L188
.L190:
	mov	r5, #-1
.L188:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L191:
	mvn	r5, #5
	b	.L188
.L192:
	mvn	r5, #3
	b	.L188
	.size	furi_thread_flags_clear, .-furi_thread_flags_clear
	.section	.text.furi_thread_flags_get,"ax",%progbits
	.align	1
	.global	furi_thread_flags_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_flags_get, %function
furi_thread_flags_get:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	.syntax unified
	MRS r4, ipsr
	.thumb
	.syntax unified
	cbz	r4, .L197
	mvn	r3, #5
.L202:
	str	r3, [sp, #12]
.L198:
	ldr	r0, [sp, #12]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L197:
	bl	xTaskGetCurrentTaskHandle
	add	r3, sp, #12
	str	r3, [sp]
	mov	r2, r4
	mov	r3, r4
	movs	r1, #1
	bl	xTaskGenericNotify
	cmp	r0, #1
	beq	.L198
	mov	r3, #-1
	b	.L202
	.size	furi_thread_flags_get, .-furi_thread_flags_get
	.section	.text.furi_thread_flags_wait,"ax",%progbits
	.align	1
	.global	furi_thread_flags_wait
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_flags_wait, %function
furi_thread_flags_wait:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r0
	mov	r9, r1
	mov	r7, r2
	.syntax unified
	MRS r4, ipsr
	.thumb
	.syntax unified
	cmp	r4, #0
	bne	.L214
	cmp	r0, #0
	blt	.L215
	tst	r1, #2
	ite	eq
	moveq	r10, r0
	movne	r10, #0
	bl	xTaskGetTickCount
	mov	r5, r7
	mov	r8, r0
.L212:
	str	r5, [sp]
	add	r3, sp, #12
	mov	r2, r10
	movs	r1, #0
	movs	r0, #1
	bl	xTaskGenericNotifyWait
	cmp	r0, #1
	bne	.L206
	ldr	r3, [sp, #12]
	ands	r4, r4, r6
	orrs	r4, r4, r3
	tst	r9, #1
	and	r3, r6, r4
	beq	.L207
	cmp	r6, r3
	beq	.L203
.L209:
	cbnz	r7, .L223
	mvn	r4, #2
	b	.L203
.L207:
	cmp	r3, #0
	beq	.L209
.L203:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L223:
	bl	xTaskGetTickCount
	sub	r3, r0, r8
	cmp	r5, r3
	bcc	.L218
	add	r5, r5, r8
	subs	r5, r5, r0
	b	.L212
.L206:
	cmp	r7, #0
	ite	ne
	mvnne	r4, #1
	mvneq	r4, #2
	cmp	r0, #0
	bne	.L212
	b	.L203
.L214:
	mvn	r4, #5
	b	.L203
.L215:
	mvn	r4, #3
	b	.L203
.L218:
	movs	r5, #0
	b	.L212
	.size	furi_thread_flags_wait, .-furi_thread_flags_wait
	.section	.text.furi_thread_get_name,"ax",%progbits
	.align	1
	.global	furi_thread_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_name, %function
furi_thread_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r2, ipsr
	.thumb
	.syntax unified
	cbnz	r2, .L225
	cbz	r0, .L225
	b	pcTaskGetName
.L225:
	movs	r0, #0
	bx	lr
	.size	furi_thread_get_name, .-furi_thread_get_name
	.section	.rodata.furi_thread_get_appid.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"system\000"
	.section	.text.furi_thread_get_appid,"ax",%progbits
	.align	1
	.global	furi_thread_get_appid
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_appid, %function
furi_thread_get_appid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	.syntax unified
	MRS r1, ipsr
	.thumb
	.syntax unified
	cbz	r1, .L231
.L233:
	ldr	r0, .L241
.L230:
	pop	{r4, pc}
.L231:
	cmp	r0, #0
	beq	.L233
	bl	pvTaskGetThreadLocalStoragePointer
	cbz	r0, .L234
	ldr	r0, [r0, #172]
	b	.L230
.L234:
	bl	xTimerGetTimerDaemonTaskHandle
	cmp	r4, r0
	bne	.L233
	bl	furi_timer_get_current_name
	cmp	r0, #0
	bne	.L230
	b	.L233
.L242:
	.align	2
.L241:
	.word	.LC3
	.size	furi_thread_get_appid, .-furi_thread_get_appid
	.section	.text.furi_thread_get_stack_space,"ax",%progbits
	.align	1
	.global	furi_thread_get_stack_space
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_stack_space, %function
furi_thread_get_stack_space:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L245
	cbz	r0, .L243
	bl	uxTaskGetStackHighWaterMark
	lsls	r3, r0, #2
.L243:
	mov	r0, r3
	pop	{r3, pc}
.L245:
	movs	r3, #0
	b	.L243
	.size	furi_thread_get_stack_space, .-furi_thread_get_stack_space
	.section	.rodata.furi_thread_body.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Thread\000"
.LC5:
	.ascii	"Service threads MUST NOT return\000"
.LC6:
	.ascii	"Stack watermark is too low %zu < THREAD_STACK_WATER"
	.ascii	"MARK_MIN. Increase stack size.\000"
.LC7:
	.ascii	"%s allocation balance: %zu\000"
.LC8:
	.ascii	"FuriThread\000"
	.section	.text.furi_thread_body,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_body, %function
furi_thread_body:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	cbnz	r0, .L250
.L271:
	mov	ip, #2
	b	.L272
.L250:
	movs	r1, #0
	str	r0, [sp, #12]
	mov	r0, r1
	bl	pvTaskGetThreadLocalStoragePointer
	mov	r1, r0
	cmp	r0, #0
	bne	.L271
	ldr	r2, [sp, #12]
	bl	vTaskSetThreadLocalStoragePointer
	ldr	r0, [sp, #12]
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #2
	uxtb	r4, r3
	bne	.L271
	movs	r1, #3
	bl	furi_thread_set_state
	ldr	r0, [sp, #12]
	ldrb	r3, [r0, #213]	@ zero_extendqisi2
	cbz	r3, .L253
	bl	memmgr_heap_enable_thread_trace
.L253:
	ldr	r5, [sp, #12]
	ldrd	r3, r0, [r5, #144]
	blx	r3
	str	r0, [r5, #140]
	ldr	r0, [sp, #12]
	ldrb	r3, [r0, #212]	@ zero_extendqisi2
	cbz	r3, .L254
	ldr	ip, .L273+20
.L272:
	.syntax unified
	sukima1536:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L254:
	bl	furi_thread_get_stack_space
	cmp	r0, #255
	mov	r3, r0
	bhi	.L255
	ldr	r2, [sp, #12]
	ldr	r0, .L273
	ldr	r1, [r2, #168]
	ldr	r2, .L273+4
	cmp	r1, #0
	it	eq
	moveq	r1, r0
	movs	r0, #2
	bl	furi_log_print_format
.L255:
	ldr	r3, [sp, #12]
	ldrb	r3, [r3, #213]	@ zero_extendqisi2
	cbz	r3, .L257
	movs	r0, #33
	bl	furi_delay_ms
	ldr	r5, [sp, #12]
	mov	r0, r5
	bl	memmgr_heap_get_thread_memory
	ldr	r3, [sp, #12]
	str	r0, [r5, #184]
	ldr	r2, [r3, #184]
	ldr	r3, [r3, #168]
	str	r2, [sp]
	cmp	r2, #0
	ldr	r2, .L273
	ldr	r1, .L273+8
	it	eq
	moveq	r4, #4
	mov	r0, r4
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	ldr	r2, .L273+12
	bl	furi_log_print_format
	ldr	r0, [sp, #12]
	bl	memmgr_heap_disable_thread_trace
.L257:
	ldr	r0, [sp, #12]
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L271
	bl	__furi_thread_stdout_flush
	ldr	r0, [sp, #12]
	movs	r1, #1
	bl	furi_thread_set_state
	ldr	r3, .L273+16
	mov	r2, #-1
	ldr	r0, [r3]
	add	r1, sp, #12
	bl	furi_message_queue_put
	movs	r0, #0
	bl	vTaskSuspend
	bl	furi_thread_catch
.L274:
	.align	2
.L273:
	.word	.LC4
	.word	.LC6
	.word	.LC8
	.word	.LC7
	.word	furi_thread_scrub_message_queue
	.word	.LC5
	.size	furi_thread_body, .-furi_thread_body
	.section	.rodata.furi_thread_enumerate.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"?\000"
	.section	.text.furi_thread_enumerate,"ax",%progbits
	.align	1
	.global	furi_thread_enumerate
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_enumerate, %function
furi_thread_enumerate:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r0
	sub	sp, sp, #20
	cbnz	r0, .L276
.L285:
	mov	ip, #2
	.syntax unified
	sukima1631:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L276:
	.syntax unified
	MRS r7, ipsr
	.thumb
	.syntax unified
	cmp	r7, #0
	bne	.L285
	bl	vTaskSuspendAll
	bl	furi_get_tick
	mov	r9, r0
	bl	uxTaskGetNumberOfTasks
	mov	r4, r0
	movs	r0, #36
	muls	r0, r4, r0
	bl	pvPortMalloc
	mov	r5, r0
	cbz	r0, .L278
	add	r2, sp, #12
	mov	r1, r4
	bl	uxTaskGetSystemState
	mov	r6, r5
	str	r0, [sp, #4]
.L279:
	ldr	r1, [sp, #4]
	cmp	r7, r1
	bne	.L282
	mov	r0, r5
	bl	vPortFree
	ldr	r1, [sp, #12]
	mov	r2, r9
	mov	r0, r8
	bl	furi_thread_list_process
	movs	r5, #1
.L278:
	bl	xTaskResumeAll
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L282:
	ldr	fp, [r6]
	mov	r0, r8
	mov	r1, fp
	bl	furi_thread_list_get_or_insert
	ldr	r10, [r6]
	str	r10, [r0]
	mov	r4, r0
	mov	r0, r10
	bl	furi_thread_get_appid
	str	r0, [r4, #4]
	ldr	r0, [r6, #4]
	str	r0, [r4, #8]
	ldr	r0, [r6, #16]
	strb	r0, [r4, #12]
	ldr	r0, [fp, #48]
	str	r0, [r4, #16]
	mov	r0, r10
	bl	memmgr_heap_get_thread_memory
	adds	r3, r0, #1
	it	eq
	moveq	r0, #0
	ldr	r1, [fp, #48]
	str	r0, [r4, #20]
	ldr	r0, [fp, #84]
	subs	r0, r0, r1
	adds	r0, r0, #4
	str	r0, [r4, #24]
	mov	r0, r10
	bl	furi_thread_get_stack_space
	str	r0, [r4, #28]
	ldrb	r1, [r6, #12]	@ zero_extendqisi2
	ldr	r3, .L286
	ldr	r2, .L286+4
	cmp	r1, #5
	ite	ls
	ldrls	r1, [r2, r1, lsl #2]
	movhi	r1, r3
	str	r1, [r4, #32]
	ldr	r1, [r4, #44]
	str	r1, [r4, #40]
	ldr	r1, [r6, #24]
	adds	r7, r7, #1
	strd	r1, r9, [r4, #44]
	adds	r6, r6, #36
	b	.L279
.L287:
	.align	2
.L286:
	.word	.LC9
	.word	CSWTCH.44
	.size	furi_thread_enumerate, .-furi_thread_enumerate
	.section	.text.furi_thread_get_stdout_callback,"ax",%progbits
	.align	1
	.global	furi_thread_get_stdout_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_stdout_callback, %function
furi_thread_get_stdout_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bl	furi_thread_get_current
	cbnz	r0, .L289
.L293:
	mov	ip, #2
	.syntax unified
	sukima1754:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L289:
	cmp	r5, #0
	beq	.L293
	cmp	r4, #0
	beq	.L293
	ldr	r3, [r0, #188]
	str	r3, [r5]
	ldr	r3, [r0, #196]
	str	r3, [r4]
	pop	{r3, r4, r5, pc}
	.size	furi_thread_get_stdout_callback, .-furi_thread_get_stdout_callback
	.section	.text.furi_thread_get_stdin_callback,"ax",%progbits
	.align	1
	.global	furi_thread_get_stdin_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_get_stdin_callback, %function
furi_thread_get_stdin_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bl	furi_thread_get_current
	cbnz	r0, .L295
.L299:
	mov	ip, #2
	.syntax unified
	sukima1786:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L295:
	cmp	r5, #0
	beq	.L299
	cmp	r4, #0
	beq	.L299
	ldr	r3, [r0, #200]
	str	r3, [r5]
	ldr	r3, [r0, #208]
	str	r3, [r4]
	pop	{r3, r4, r5, pc}
	.size	furi_thread_get_stdin_callback, .-furi_thread_get_stdin_callback
	.section	.text.furi_thread_set_stdout_callback,"ax",%progbits
	.align	1
	.global	furi_thread_set_stdout_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_stdout_callback, %function
furi_thread_set_stdout_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r1
	bl	furi_thread_get_current
	mov	r4, r0
	cbnz	r0, .L301
	mov	ip, #2
	.syntax unified
	sukima1818:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L301:
	bl	__furi_thread_stdout_flush
	str	r6, [r4, #188]
	str	r5, [r4, #196]
	pop	{r4, r5, r6, pc}
	.size	furi_thread_set_stdout_callback, .-furi_thread_set_stdout_callback
	.section	.text.furi_thread_set_stdin_callback,"ax",%progbits
	.align	1
	.global	furi_thread_set_stdin_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_set_stdin_callback, %function
furi_thread_set_stdin_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bl	furi_thread_get_current
	cbnz	r0, .L303
	mov	ip, #2
	.syntax unified
	sukima1842:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L303:
	str	r5, [r0, #200]
	str	r4, [r0, #208]
	pop	{r3, r4, r5, pc}
	.size	furi_thread_set_stdin_callback, .-furi_thread_set_stdin_callback
	.section	.text.furi_thread_stdout_write,"ax",%progbits
	.align	1
	.global	furi_thread_stdout_write
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_stdout_write, %function
furi_thread_stdout_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	bl	furi_thread_get_current
	mov	r5, r0
	cbnz	r0, .L305
	mov	ip, #2
	.syntax unified
	sukima1866:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L305:
	cbz	r6, .L306
	cbz	r4, .L306
	adds	r7, r4, r6
	ldrb	r3, [r7, #-1]	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L313
	bl	__furi_thread_stdout_flush
	ldr	r3, [r5, #188]
	cbz	r3, .L309
	ldr	r2, [r5, #196]
	mov	r1, r6
	mov	r0, r4
	blx	r3
.L311:
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
.L306:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	__furi_thread_stdout_flush
.L309:
	mov	r1, r6
	mov	r0, r4
	bl	furi_log_tx
	b	.L311
.L313:
	ldrb	r1, [r4]	@ zero_extendqisi2
	ldr	r0, [r5, #192]
	bl	furi_string_push_back
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L312
	mov	r0, r5
	bl	__furi_thread_stdout_flush
.L312:
	cmp	r4, r7
	bne	.L313
	b	.L311
	.size	furi_thread_stdout_write, .-furi_thread_stdout_write
	.section	.text.furi_thread_stdout_flush,"ax",%progbits
	.align	1
	.global	furi_thread_stdout_flush
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_stdout_flush, %function
furi_thread_stdout_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_thread_get_current
	cbnz	r0, .L323
	mov	ip, #2
	.syntax unified
	sukima1943:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L323:
	pop	{r3, lr}
	b	__furi_thread_stdout_flush
	.size	furi_thread_stdout_flush, .-furi_thread_stdout_flush
	.section	.text.furi_thread_stdin_read,"ax",%progbits
	.align	1
	.global	furi_thread_stdin_read
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_stdin_read, %function
furi_thread_stdin_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r0
	mov	r8, r1
	mov	r9, r2
	bl	furi_thread_get_current
	mov	r5, r0
	cbnz	r0, .L325
	mov	ip, #2
	.syntax unified
	sukima1967:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L325:
	ldr	r0, [r0, #204]
	bl	furi_string_size
	ldr	r4, [r5, #200]
	cmp	r0, r8
	it	cs
	movcs	r0, r8
	mov	r6, r0
	cbz	r4, .L326
	sub	r1, r8, r0
	ldr	r3, [r5, #208]
	mov	r2, r9
	adds	r0, r7, r0
	blx	r4
	mov	r4, r0
.L326:
	ldr	r0, [r5, #204]
	bl	furi_string_get_cstr
	mov	r2, r6
	mov	r1, r0
	mov	r0, r7
	bl	memcpy
	ldr	r0, [r5, #204]
	mov	r1, r6
	bl	furi_string_right
	adds	r0, r6, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	furi_thread_stdin_read, .-furi_thread_stdin_read
	.section	.text.furi_thread_stdin_unread,"ax",%progbits
	.align	1
	.global	furi_thread_stdin_unread
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_stdin_unread, %function
furi_thread_stdin_unread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r7, r1
	bl	furi_thread_get_current
	mov	r4, r0
	cbnz	r0, .L329
	mov	ip, #2
	.syntax unified
	sukima2022:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L329:
	bl	furi_string_alloc
	mov	r2, r7
	mov	r5, r0
	mov	r1, r6
	bl	furi_string_set_strn
	ldr	r1, [r4, #204]
	mov	r0, r5
	bl	furi_string_cat
	ldr	r0, [r4, #204]
	bl	furi_string_free
	str	r5, [r4, #204]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	furi_thread_stdin_unread, .-furi_thread_stdin_unread
	.section	.text.furi_thread_suspend,"ax",%progbits
	.align	1
	.global	furi_thread_suspend
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_suspend, %function
furi_thread_suspend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L331
	mov	ip, #2
	.syntax unified
	sukima2052:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L331:
	pop	{r3, lr}
	b	vTaskSuspend
	.size	furi_thread_suspend, .-furi_thread_suspend
	.section	.text.furi_thread_resume,"ax",%progbits
	.align	1
	.global	furi_thread_resume
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_resume, %function
furi_thread_resume:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L333
	mov	ip, #2
	.syntax unified
	sukima2072:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L333:
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L334
	pop	{r3, lr}
	b	xTaskResumeFromISR
.L334:
	pop	{r3, lr}
	b	vTaskResume
	.size	furi_thread_resume, .-furi_thread_resume
	.section	.text.furi_thread_is_suspended,"ax",%progbits
	.align	1
	.global	furi_thread_is_suspended
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_thread_is_suspended, %function
furi_thread_is_suspended:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L336
	mov	ip, #2
	.syntax unified
	sukima2102:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L336:
	bl	eTaskGetState
	subs	r3, r0, #3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	furi_thread_is_suspended, .-furi_thread_is_suspended
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"Running\000"
.LC11:
	.ascii	"Ready\000"
.LC12:
	.ascii	"Blocked\000"
.LC13:
	.ascii	"Suspended\000"
.LC14:
	.ascii	"Deleted\000"
.LC15:
	.ascii	"Invalid\000"
	.section	.rodata.CSWTCH.44,"a"
	.align	2
	.type	CSWTCH.44, %object
	.size	CSWTCH.44, 24
CSWTCH.44:
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.section	.bss.furi_thread_scrub_message_queue,"aw",%nobits
	.align	2
	.type	furi_thread_scrub_message_queue, %object
	.size	furi_thread_scrub_message_queue, 4
furi_thread_scrub_message_queue:
	.space	4
