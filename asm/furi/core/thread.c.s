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
	cbz	r6, .L6
	mov	r0, r6
	bl	furi_string_size
	mov	r4, r0
	cbz	r0, .L6
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r3, [r5, #188]
	cbz	r3, .L8
	ldr	r2, [r5, #196]
	mov	r1, r4
	blx	r3
.L9:
	mov	r0, r6
	bl	furi_string_reset
.L6:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L8:
	mov	r1, r4
	bl	furi_log_tx
	b	.L9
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
	ldr	ip, .L14
	.syntax unified
	sukima84:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	.align	2
.L14:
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
	ldr	r3, .L17
	str	r0, [r3]
	pop	{r3, pc}
.L18:
	.align	2
.L17:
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
	ldr	r6, .L24
	str	r3, [sp, #4]
.L22:
	ldr	r0, [r6]
	mov	r2, #-1
	add	r1, sp, #4
	bl	furi_message_queue_get
	mov	r4, r0
	cbz	r0, .L20
.L23:
	mov	ip, #2
	.syntax unified
	sukima136:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	ldr	r5, [sp, #4]
	mov	r0, r5
	bl	vTaskDelete
	mov	r1, r4
	mov	r0, r5
	bl	pvTaskGetThreadLocalStoragePointer
	ldr	r3, [sp, #4]
	cmp	r3, r0
	bne	.L23
	mov	r1, r4
	mov	r0, r5
	mov	r2, r4
	bl	vTaskSetThreadLocalStoragePointer
	ldr	r0, [sp, #4]
	mov	r1, r4
	bl	furi_thread_set_state
	b	.L22
.L25:
	.align	2
.L24:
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
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima179:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L28
	bl	furi_thread_set_name.part.0
.L28:
	ldr	r0, [r0, #168]
	cbz	r0, .L29
	bl	free
.L29:
	cbz	r4, .L30
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L30:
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
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima224:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L39
	bl	furi_thread_set_appid.part.0
.L39:
	ldr	r0, [r0, #172]
	cbz	r0, .L40
	bl	free
.L40:
	cbz	r4, .L41
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L41:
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
	cbnz	r0, .L49
.L65:
	mov	ip, #2
	.syntax unified
	sukima269:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	ldrb	r3, [r0, #212]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L65
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	and	r5, r3, #255
	cmp	r3, #0
	bne	.L65
	mov	r1, r5
	bl	furi_thread_set_name
	mov	r0, r4
	mov	r1, r5
	bl	furi_thread_set_appid
	ldr	r0, [r4, #132]
	cbz	r0, .L52
	bl	free
.L52:
	ldr	r0, [r4, #192]
	cbz	r0, .L53
	bl	furi_string_free
.L53:
	ldr	r0, [r4, #204]
	cbz	r0, .L54
	bl	furi_string_free
.L54:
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
	bl	xTaskGetSchedulerState
	cmp	r0, #1
	beq	.L67
	movs	r1, #0
	mov	r0, r1
	bl	pvTaskGetThreadLocalStoragePointer
	mov	r5, r0
	cbz	r0, .L68
	ldr	r1, [r0, #172]
	cbz	r1, .L68
.L86:
	mov	r0, r4
	bl	furi_thread_set_appid
.L69:
	movs	r3, #16
	strb	r3, [r4, #176]
	bl	furi_hal_rtc_get_heap_track_mode
	cmp	r0, #3
	bne	.L71
	movs	r3, #1
.L87:
	strb	r3, [r4, #213]
.L66:
	pop	{r3, r4, r5, pc}
.L68:
	ldr	r1, .L88
	b	.L86
.L67:
	ldr	r1, .L88+4
	mov	r0, r4
	bl	furi_thread_set_appid
	movs	r5, #0
	b	.L69
.L71:
	cmp	r0, #2
	bne	.L73
	bl	xTaskGetCurrentTaskHandle
	cbz	r0, .L73
	cmp	r5, #0
	beq	.L66
	ldrb	r3, [r5, #213]	@ zero_extendqisi2
	b	.L87
.L73:
	movs	r3, #0
	b	.L87
.L89:
	.align	2
.L88:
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
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L92
.L103:
	mov	ip, #2
	.syntax unified
	sukima426:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L92:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L103
	cmp	r1, #0
	beq	.L103
	ldr	r3, .L104
	cmp	r1, r3
	bhi	.L103
	lsls	r3, r1, #30
	bne	.L103
	ldrb	r6, [r0, #212]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L103
	ldr	r0, [r0, #132]
	cbz	r0, .L98
	bl	free
	str	r6, [r4, #132]
.L98:
	str	r5, [r4, #180]
	pop	{r4, r5, r6, pc}
.L105:
	.align	2
.L104:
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
	cbnz	r0, .L107
	mov	ip, #2
	.syntax unified
	sukima479:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L107:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L108
	bl	furi_thread_set_callback.part.0
.L108:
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
	cbnz	r0, .L110
	mov	ip, #2
	.syntax unified
	sukima507:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L110:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L111
	bl	furi_thread_set_context.part.0
.L111:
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
	cbnz	r0, .L115
.L119:
	mov	ip, #2
	.syntax unified
	sukima599:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L115:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L119
	cmp	r1, #31
	bhi	.L119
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
	cbnz	r0, .L121
	mov	ip, #2
	.syntax unified
	sukima627:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L121:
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
	bls	.L123
	mov	ip, #2
	.syntax unified
	sukima651:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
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
	cbnz	r0, .L126
.L128:
	mov	ip, #2
	.syntax unified
	sukima687:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L126:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L128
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
	cbnz	r0, .L130
.L132:
	mov	ip, #2
	.syntax unified
	sukima712:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L130:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L132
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
	cbnz	r0, .L134
	mov	ip, #2
	.syntax unified
	sukima736:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L134:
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
	cbnz	r0, .L136
	mov	ip, #2
	.syntax unified
	sukima757:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L136:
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
	cbnz	r3, .L138
	mov	ip, #2
	.syntax unified
	sukima781:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L138:
	ldr	r4, [r3, #160]
	cbz	r4, .L139
	ldr	r2, [r3, #164]
	mov	r3, r4
	pop	{r4, lr}
	bx	r3
.L139:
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
	cbnz	r0, .L141
.L148:
	mov	ip, #2
	.syntax unified
	sukima815:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L141:
	ldr	r3, [r0, #144]
	cmp	r3, #0
	beq	.L148
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L148
	ldr	r0, [r0, #180]
	cmp	r0, #0
	beq	.L148
	ldr	r3, [r4, #132]
	cbnz	r3, .L145
	bl	malloc
	str	r0, [r4, #132]
.L145:
	movs	r1, #2
	mov	r0, r4
	bl	furi_thread_set_state
	ldr	r2, [r4, #180]
	str	r4, [sp, #8]
	ldr	r3, [r4, #132]
	str	r3, [sp, #4]
	ldrb	r3, [r4, #176]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r1, [r4, #168]
	ldr	r0, .L149
	mov	r3, r4
	lsrs	r2, r2, #2
	bl	xTaskCreateStatic
	cmp	r4, r0
	bne	.L148
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L150:
	.align	2
.L149:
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
	cbnz	r0, .L152
	mov	ip, #2
	.syntax unified
	sukima884:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L152:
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
	cbnz	r0, .L154
.L156:
	mov	ip, #2
	.syntax unified
	sukima904:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L154:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L156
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
	cbnz	r0, .L158
.L160:
	mov	ip, #2
	.syntax unified
	sukima930:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L158:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	and	r2, r3, #255
	cmp	r3, #0
	bne	.L160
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
	cbnz	r0, .L162
.L164:
	mov	ip, #2
	.syntax unified
	sukima955:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L162:
	ldrb	r3, [r0, #213]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L164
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
	cbnz	r0, .L166
.L168:
	mov	ip, #2
	.syntax unified
	sukima981:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L166:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L168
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
	cbnz	r0, .L172
.L177:
	mov	ip, #2
	.syntax unified
	sukima1027:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L172:
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cbz	r3, .L173
	bl	furi_thread_get_current
	cmp	r4, r0
	bne	.L177
.L173:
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
	cbnz	r0, .L179
.L185:
	mov	ip, #2
	.syntax unified
	sukima1059:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L179:
	ldrb	r3, [r0, #212]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L185
	bl	furi_thread_get_current
	cmp	r4, r0
	beq	.L185
.L181:
	ldrb	r3, [r4, #136]	@ zero_extendqisi2
	cbnz	r3, .L182
	movs	r0, #1
	pop	{r4, pc}
.L182:
	movs	r0, #2
	bl	furi_delay_tick
	b	.L181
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
	cbz	r3, .L187
	mov	ip, #2
	.syntax unified
	sukima1101:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L187:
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
	cbz	r0, .L189
	cmp	r1, #0
	bge	.L190
.L189:
	mvn	r3, #3
	str	r3, [sp, #8]
.L191:
	mov	r0, r4
	bl	furi_event_loop_thread_flag_callback
	ldr	r0, [sp, #8]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L190:
	mov	r3, #-1
	str	r3, [sp, #8]
	.syntax unified
	MRS r5, ipsr
	.thumb
	.syntax unified
	add	r6, sp, #8
	cbz	r5, .L192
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
	beq	.L191
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
	b	.L191
.L192:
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
	b	.L191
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
	cbnz	r6, .L202
	cmp	r0, #0
	blt	.L203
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
	bne	.L201
	ldr	r5, [sp, #12]
	str	r6, [sp]
	bic	r2, r5, r4
	movs	r3, #3
	mov	r0, r7
	str	r2, [sp, #12]
	bl	xTaskGenericNotify
	cmp	r0, #1
	beq	.L199
.L201:
	mov	r5, #-1
.L199:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L202:
	mvn	r5, #5
	b	.L199
.L203:
	mvn	r5, #3
	b	.L199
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
	cbz	r4, .L208
	mvn	r3, #5
.L213:
	str	r3, [sp, #12]
.L209:
	ldr	r0, [sp, #12]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L208:
	bl	xTaskGetCurrentTaskHandle
	add	r3, sp, #12
	str	r3, [sp]
	mov	r2, r4
	mov	r3, r4
	movs	r1, #1
	bl	xTaskGenericNotify
	cmp	r0, #1
	beq	.L209
	mov	r3, #-1
	b	.L213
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
	bne	.L225
	cmp	r0, #0
	blt	.L226
	tst	r1, #2
	ite	eq
	moveq	r10, r0
	movne	r10, #0
	bl	xTaskGetTickCount
	mov	r5, r7
	mov	r8, r0
.L223:
	str	r5, [sp]
	add	r3, sp, #12
	mov	r2, r10
	movs	r1, #0
	movs	r0, #1
	bl	xTaskGenericNotifyWait
	cmp	r0, #1
	bne	.L217
	ldr	r3, [sp, #12]
	ands	r4, r4, r6
	orrs	r4, r4, r3
	tst	r9, #1
	and	r3, r6, r4
	beq	.L218
	cmp	r6, r3
	beq	.L214
.L220:
	cbnz	r7, .L234
	mvn	r4, #2
	b	.L214
.L218:
	cmp	r3, #0
	beq	.L220
.L214:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L234:
	bl	xTaskGetTickCount
	sub	r3, r0, r8
	cmp	r5, r3
	bcc	.L229
	add	r5, r5, r8
	subs	r5, r5, r0
	b	.L223
.L217:
	cmp	r7, #0
	ite	ne
	mvnne	r4, #1
	mvneq	r4, #2
	cmp	r0, #0
	bne	.L223
	b	.L214
.L225:
	mvn	r4, #5
	b	.L214
.L226:
	mvn	r4, #3
	b	.L214
.L229:
	movs	r5, #0
	b	.L223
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
	cbnz	r2, .L236
	cbz	r0, .L236
	b	pcTaskGetName
.L236:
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
	cbz	r1, .L242
.L244:
	ldr	r0, .L252
.L241:
	pop	{r4, pc}
.L242:
	cmp	r0, #0
	beq	.L244
	bl	pvTaskGetThreadLocalStoragePointer
	cbz	r0, .L245
	ldr	r0, [r0, #172]
	b	.L241
.L245:
	bl	xTimerGetTimerDaemonTaskHandle
	cmp	r4, r0
	bne	.L244
	bl	furi_timer_get_current_name
	cmp	r0, #0
	bne	.L241
	b	.L244
.L253:
	.align	2
.L252:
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
	cbnz	r3, .L256
	cbz	r0, .L254
	bl	uxTaskGetStackHighWaterMark
	lsls	r3, r0, #2
.L254:
	mov	r0, r3
	pop	{r3, pc}
.L256:
	movs	r3, #0
	b	.L254
	.size	furi_thread_get_stack_space, .-furi_thread_get_stack_space
	.section	.rodata.furi_thread_body.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Thread\000"
.LC5:
	.ascii	"Service threads MUST NOT return\000"
@ Furi log format
.LC6:
	.ascii	"Stack watermark is too low %zu < THREAD"
	.ascii	"_STACK_WATERMARK_MIN. Increase stack size.\000"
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
	cbnz	r0, .L261
.L282:
	mov	ip, #2
	b	.L283
.L261:
	movs	r1, #0
	str	r0, [sp, #12]
	mov	r0, r1
	bl	pvTaskGetThreadLocalStoragePointer
	mov	r1, r0
	cmp	r0, #0
	bne	.L282
	ldr	r2, [sp, #12]
	bl	vTaskSetThreadLocalStoragePointer
	ldr	r0, [sp, #12]
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #2
	uxtb	r4, r3
	bne	.L282
	movs	r1, #3
	bl	furi_thread_set_state
	ldr	r0, [sp, #12]
	ldrb	r3, [r0, #213]	@ zero_extendqisi2
	cbz	r3, .L264
	bl	memmgr_heap_enable_thread_trace
.L264:
	ldr	r5, [sp, #12]
	ldrd	r3, r0, [r5, #144]
	blx	r3
	str	r0, [r5, #140]
	ldr	r0, [sp, #12]
	ldrb	r3, [r0, #212]	@ zero_extendqisi2
	cbz	r3, .L265
	ldr	ip, .L284+20
.L283:
	.syntax unified
	sukima1550:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L265:
	bl	furi_thread_get_stack_space
	cmp	r0, #255
	mov	r3, r0
	bhi	.L266
	ldr	r2, [sp, #12]
	ldr	r0, .L284
	ldr	r1, [r2, #168]
	ldr	r2, .L284+4
	cmp	r1, #0
	it	eq
	moveq	r1, r0
	movs	r0, #2
	bl	furi_log_print_format
.L266:
	ldr	r3, [sp, #12]
	ldrb	r3, [r3, #213]	@ zero_extendqisi2
	cbz	r3, .L268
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
	ldr	r2, .L284
	ldr	r1, .L284+8
	it	eq
	moveq	r4, #4
	mov	r0, r4
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	ldr	r2, .L284+12
	bl	furi_log_print_format
	ldr	r0, [sp, #12]
	bl	memmgr_heap_disable_thread_trace
.L268:
	ldr	r0, [sp, #12]
	ldrb	r3, [r0, #136]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L282
	bl	__furi_thread_stdout_flush
	ldr	r0, [sp, #12]
	movs	r1, #1
	bl	furi_thread_set_state
	ldr	r3, .L284+16
	mov	r2, #-1
	ldr	r0, [r3]
	add	r1, sp, #12
	bl	furi_message_queue_put
	movs	r0, #0
	bl	vTaskSuspend
	bl	furi_thread_catch
.L285:
	.align	2
.L284:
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
	cbnz	r0, .L287
.L296:
	mov	ip, #2
	.syntax unified
	sukima1645:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L287:
	.syntax unified
	MRS r7, ipsr
	.thumb
	.syntax unified
	cmp	r7, #0
	bne	.L296
	bl	vTaskSuspendAll
	bl	furi_get_tick
	mov	r9, r0
	bl	uxTaskGetNumberOfTasks
	mov	r4, r0
	movs	r0, #36
	muls	r0, r4, r0
	bl	pvPortMalloc
	mov	r5, r0
	cbz	r0, .L289
	add	r2, sp, #12
	mov	r1, r4
	bl	uxTaskGetSystemState
	mov	r6, r5
	str	r0, [sp, #4]
.L290:
	ldr	r1, [sp, #4]
	cmp	r7, r1
	bne	.L293
	mov	r0, r5
	bl	vPortFree
	ldr	r1, [sp, #12]
	mov	r2, r9
	mov	r0, r8
	bl	furi_thread_list_process
	movs	r5, #1
.L289:
	bl	xTaskResumeAll
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L293:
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
	ldr	r3, .L297
	ldr	r2, .L297+4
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
	b	.L290
.L298:
	.align	2
.L297:
	.word	.LC9
	.word	CSWTCH.45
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
	cbnz	r0, .L300
.L304:
	mov	ip, #2
	.syntax unified
	sukima1768:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L300:
	cmp	r5, #0
	beq	.L304
	cmp	r4, #0
	beq	.L304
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
	cbnz	r0, .L306
.L310:
	mov	ip, #2
	.syntax unified
	sukima1800:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L306:
	cmp	r5, #0
	beq	.L310
	cmp	r4, #0
	beq	.L310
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
	cbnz	r0, .L312
	mov	ip, #2
	.syntax unified
	sukima1832:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L312:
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
	cbnz	r0, .L314
	mov	ip, #2
	.syntax unified
	sukima1856:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L314:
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
	cbnz	r0, .L316
	mov	ip, #2
	.syntax unified
	sukima1880:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L316:
	cbz	r6, .L317
	cbnz	r4, .L318
.L317:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	__furi_thread_stdout_flush
.L318:
	adds	r7, r4, r6
	ldr	r0, [r0, #192]
	ldrb	r3, [r7, #-1]	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L319
	cmp	r6, #32
	bls	.L320
.L323:
	mov	r0, r5
	bl	__furi_thread_stdout_flush
	ldr	r3, [r5, #188]
	cbnz	r3, .L321
	mov	r1, r6
	mov	r0, r4
	bl	furi_log_tx
	b	.L329
.L320:
	cmp	r0, #0
	beq	.L323
	bl	furi_string_empty
	cmp	r0, #0
	bne	.L323
.L319:
	ldr	r3, [r5, #192]
	cbnz	r3, .L328
	bl	furi_string_alloc
	str	r0, [r5, #192]
.L328:
	ldrb	r1, [r4]	@ zero_extendqisi2
	ldr	r0, [r5, #192]
	bl	furi_string_push_back
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L327
	mov	r0, r5
	bl	__furi_thread_stdout_flush
.L327:
	cmp	r4, r7
	bne	.L328
	b	.L329
.L321:
	ldr	r2, [r5, #196]
	mov	r1, r6
	mov	r0, r4
	blx	r3
.L329:
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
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
	cbnz	r0, .L339
	mov	ip, #2
	.syntax unified
	sukima1982:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L339:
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
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r8, r0
	mov	r7, r1
	mov	r10, r2
	bl	furi_thread_get_current
	mov	r6, r0
	cbnz	r0, .L341
	mov	ip, #2
	.syntax unified
	sukima2006:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L341:
	ldr	r9, [r0, #204]
	cmp	r9, #0
	bne	.L342
	ldr	r4, [r0, #200]
	cbnz	r4, .L346
	mov	r5, r4
.L344:
	adds	r0, r5, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L342:
	mov	r0, r9
	bl	furi_string_size
	ldr	r4, [r6, #200]
	cmp	r0, r7
	it	cs
	movcs	r0, r7
	mov	r5, r0
	cbz	r4, .L345
	subs	r7, r7, r0
	add	r0, r8, r0
.L343:
	ldr	r3, [r6, #208]
	mov	r2, r10
	mov	r1, r7
	blx	r4
	mov	r4, r0
.L345:
	cmp	r5, #0
	beq	.L344
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r8
	bl	memcpy
	mov	r1, r5
	mov	r0, r9
	bl	furi_string_right
	b	.L344
.L346:
	mov	r0, r8
	mov	r5, r9
	b	.L343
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
	cbnz	r0, .L352
	mov	ip, #2
	.syntax unified
	sukima2086:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L352:
	bl	furi_string_alloc
	mov	r1, r6
	mov	r2, r7
	mov	r5, r0
	bl	furi_string_set_strn
	ldr	r1, [r4, #204]
	cbz	r1, .L353
	mov	r0, r5
	bl	furi_string_cat
	ldr	r0, [r4, #204]
	bl	furi_string_free
.L353:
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
	cbnz	r0, .L358
	mov	ip, #2
	.syntax unified
	sukima2121:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L358:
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
	cbnz	r0, .L360
	mov	ip, #2
	.syntax unified
	sukima2141:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L360:
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L361
	pop	{r3, lr}
	b	xTaskResumeFromISR
.L361:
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
	cbnz	r0, .L363
	mov	ip, #2
	.syntax unified
	sukima2171:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L363:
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
	.section	.rodata.CSWTCH.45,"a"
	.align	2
	.type	CSWTCH.45, %object
	.size	CSWTCH.45, 24
CSWTCH.45:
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
