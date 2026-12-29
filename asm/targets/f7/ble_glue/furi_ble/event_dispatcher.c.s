@ Main firmware build of targets/f7/ble_glue/furi_ble/event_dispatcher.c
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
	.file	"event_dispatcher.c"
	.text
	.section	.text.ble_event_dispatcher_process_event,"ax",%progbits
	.align	1
	.global	ble_event_dispatcher_process_event
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_dispatcher_process_event, %function
ble_event_dispatcher_process_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, .L10
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r5, r0
	cbnz	r3, .L2
	mov	ip, #2
	.syntax unified
	sukima13:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r3, .L10+4
	ldr	r4, [r3]
	movs	r0, #0
.L3:
	cbnz	r4, .L5
.L4:
	cbnz	r0, .L9
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	ble_event_app_notification
.L5:
	ldrd	r1, r3, [r4, #4]
	mov	r0, r5
	blx	r3
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #1
	bls	.L4
	ldr	r4, [r4]
	b	.L3
.L9:
	subs	r0, r0, #2
	it	ne
	movne	r0, #1
	pop	{r3, r4, r5, pc}
.L11:
	.align	2
.L10:
	.word	initialized
	.word	handlers
	.size	ble_event_dispatcher_process_event, .-ble_event_dispatcher_process_event
	.section	.text.ble_event_dispatcher_init,"ax",%progbits
	.align	1
	.global	ble_event_dispatcher_init
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_dispatcher_init, %function
ble_event_dispatcher_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L14
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbnz	r2, .L12
	ldr	r1, .L14+4
	str	r2, [r1]
	movs	r2, #1
	strb	r2, [r3]
.L12:
	bx	lr
.L15:
	.align	2
.L14:
	.word	initialized
	.word	handlers
	.size	ble_event_dispatcher_init, .-ble_event_dispatcher_init
	.section	.text.ble_event_dispatcher_reset,"ax",%progbits
	.align	1
	.global	ble_event_dispatcher_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_dispatcher_reset, %function
ble_event_dispatcher_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L24
	ldrb	r3, [r3]	@ zero_extendqisi2
	push	{r4, lr}
	cbnz	r3, .L17
.L23:
	mov	ip, #2
	.syntax unified
	sukima104:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r1, .L24+4
	ldr	r0, [r1]
	movs	r3, #0
	mov	r2, r0
.L18:
	cbnz	r2, .L19
	cmp	r3, #0
	bne	.L23
	str	r3, [r1]
.L21:
	cbnz	r0, .L22
	pop	{r4, pc}
.L19:
	ldr	r2, [r2]
	adds	r3, r3, #1
	b	.L18
.L22:
	ldr	r4, [r0]
	bl	free
	mov	r0, r4
	b	.L21
.L25:
	.align	2
.L24:
	.word	initialized
	.word	handlers
	.size	ble_event_dispatcher_reset, .-ble_event_dispatcher_reset
	.section	.text.ble_event_dispatcher_register_svc_handler,"ax",%progbits
	.align	1
	.global	ble_event_dispatcher_register_svc_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_dispatcher_register_svc_handler, %function
ble_event_dispatcher_register_svc_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L27
.L32:
	mov	ip, #2
	.syntax unified
	sukima163:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	cmp	r1, #0
	beq	.L32
	ldr	r3, .L33
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L32
	movs	r0, #12
	bl	malloc
	cbnz	r0, .L30
	bl	abort
.L30:
	ldr	r3, .L33+4
	ldr	r2, [r3]
	str	r2, [r0]
	strd	r5, r4, [r0, #4]
	str	r0, [r3]
	adds	r0, r0, #4
	pop	{r3, r4, r5, pc}
.L34:
	.align	2
.L33:
	.word	initialized
	.word	handlers
	.size	ble_event_dispatcher_register_svc_handler, .-ble_event_dispatcher_register_svc_handler
	.section	.text.ble_event_dispatcher_unregister_svc_handler,"ax",%progbits
	.align	1
	.global	ble_event_dispatcher_unregister_svc_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_dispatcher_unregister_svc_handler, %function
ble_event_dispatcher_unregister_svc_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r3, r0
	cbnz	r0, .L36
.L42:
	mov	ip, #2
	.syntax unified
	sukima215:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	ldr	r5, .L43
	ldr	r0, [r5]
	movs	r2, #0
.L37:
	cmp	r0, #0
	beq	.L42
	mov	r4, r0
	ldr	r1, [r4], #4
	cmp	r3, r4
	bne	.L41
	cbnz	r2, .L38
	str	r1, [r5]
.L39:
	pop	{r3, r4, r5, lr}
	b	free
.L38:
	str	r1, [r2]
	b	.L39
.L41:
	mov	r2, r0
	mov	r0, r1
	b	.L37
.L44:
	.align	2
.L43:
	.word	handlers
	.size	ble_event_dispatcher_unregister_svc_handler, .-ble_event_dispatcher_unregister_svc_handler
	.section	.bss.initialized,"aw",%nobits
	.type	initialized, %object
	.size	initialized, 1
initialized:
	.space	1
	.section	.bss.handlers,"aw",%nobits
	.align	2
	.type	handlers, %object
	.size	handlers, 4
handlers:
	.space	4
