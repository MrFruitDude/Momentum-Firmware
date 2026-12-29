@ Main firmware build of lib/nfc/nfc_scanner.c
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
	.file	"nfc_scanner.c"
	.text
	.section	.text.nfc_scanner_worker,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_worker, %function
nfc_scanner_worker:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L4
	mov	r4, r0
.L2:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L3
	movs	r0, #0
	strb	r0, [r4, #115]
	strd	r0, r0, [r4, #28]
	strd	r0, r0, [r4, #72]
	str	r0, [r4, #96]
	str	r0, [r4, #52]
	pop	{r3, r4, r5, pc}
.L3:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	mov	r0, r4
	ldr	r3, [r5, r3, lsl #2]
	blx	r3
	b	.L2
.L5:
	.align	2
.L4:
	.word	nfc_scanner_state_handlers
	.size	nfc_scanner_worker, .-nfc_scanner_worker
	.section	.rodata.nfc_scanner_state_handler_idle.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Found %zu base protocols\000"
.LC1:
	.ascii	"NfcScanner\000"
	.section	.text.nfc_scanner_state_handler_idle,"ax",%progbits
	.align	1
	.global	nfc_scanner_state_handler_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_state_handler_idle, %function
nfc_scanner_state_handler_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movs	r5, #0
.L8:
	uxtb	r6, r5
	mov	r0, r6
	bl	nfc_protocol_get_parent
	cmp	r0, #16
	bne	.L7
	ldr	r3, [r4, #28]
	adds	r2, r4, r3
	adds	r3, r3, #1
	strb	r6, [r2, #36]
	str	r3, [r4, #28]
.L7:
	adds	r5, r5, #1
	cmp	r5, #15
	bne	.L8
	ldr	r3, [r4, #28]
	ldr	r2, .L10
	ldr	r1, .L10+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #16
	strb	r3, [r4, #24]
	movs	r3, #1
	strb	r3, [r4, #4]
	pop	{r4, r5, r6, pc}
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	.LC1
	.size	nfc_scanner_state_handler_idle, .-nfc_scanner_state_handler_idle
	.section	.text.nfc_scanner_state_handler_try_base_pollers,"ax",%progbits
	.align	1
	.global	nfc_scanner_state_handler_try_base_pollers
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_state_handler_try_base_pollers, %function
nfc_scanner_state_handler_try_base_pollers:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, [r0, #32]
	add	r3, r3, r0
	mov	r4, r0
	ldrb	r1, [r3, #36]	@ zero_extendqisi2
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	strb	r1, [r0, #115]
	cmp	r3, r1
	bne	.L13
	movs	r3, #2
	strb	r3, [r0, #4]
.L12:
	pop	{r4, r5, r6, pc}
.L13:
	ldr	r0, [r0]
	bl	nfc_poller_alloc
	mov	r6, r0
	bl	nfc_poller_detect
	mov	r5, r0
	mov	r0, r6
	bl	nfc_poller_free
	cbz	r5, .L16
	ldr	r3, [r4, #96]
	ldrb	r2, [r4, #115]	@ zero_extendqisi2
	adds	r1, r4, r3
	adds	r3, r3, #1
	strb	r2, [r1, #100]
	str	r3, [r4, #96]
	ldr	r3, [r4, #52]
	adds	r1, r4, r3
	adds	r3, r3, #1
	strb	r2, [r1, #56]
	str	r3, [r4, #52]
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	cmp	r3, #16
	itt	eq
	strbeq	r2, [r4, #24]
	strbeq	r3, [r4, #115]
.L16:
	ldr	r3, [r4, #32]
	ldr	r2, [r4, #28]
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	str	r3, [r4, #32]
	b	.L12
	.size	nfc_scanner_state_handler_try_base_pollers, .-nfc_scanner_state_handler_try_base_pollers
	.section	.text.nfc_scanner_state_handler_detect_children_protocols,"ax",%progbits
	.align	1
	.global	nfc_scanner_state_handler_detect_children_protocols
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_state_handler_detect_children_protocols, %function
nfc_scanner_state_handler_detect_children_protocols:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, [r0, #76]
	add	r3, r3, r0
	mov	r4, r0
	ldrb	r1, [r3, #80]	@ zero_extendqisi2
	strb	r1, [r0, #115]
	ldr	r0, [r0]
	bl	nfc_poller_alloc
	mov	r6, r0
	bl	nfc_poller_detect
	mov	r5, r0
	mov	r0, r6
	bl	nfc_poller_free
	cbz	r5, .L19
	ldr	r3, [r4, #96]
	ldrb	r1, [r4, #115]	@ zero_extendqisi2
	adds	r2, r4, r3
	adds	r3, r3, #1
	strb	r1, [r2, #100]
	str	r3, [r4, #96]
.L19:
	ldr	r3, [r4, #76]
	ldr	r2, [r4, #72]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r3, [r4, #76]
	itt	eq
	moveq	r3, #4
	strbeq	r3, [r4, #4]
	pop	{r4, r5, r6, pc}
	.size	nfc_scanner_state_handler_detect_children_protocols, .-nfc_scanner_state_handler_detect_children_protocols
	.section	.rodata.nfc_scanner_state_handler_find_children_protocols.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Found %zu children\000"
	.section	.text.nfc_scanner_state_handler_find_children_protocols,"ax",%progbits
	.align	1
	.global	nfc_scanner_state_handler_find_children_protocols
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_state_handler_find_children_protocols, %function
nfc_scanner_state_handler_find_children_protocols:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mvn	r8, #54
	mov	r4, r0
	movs	r5, #0
	sub	r8, r8, r0
.L25:
	add	r6, r4, #55
	uxtb	r7, r5
	b	.L29
.L27:
	ldrb	r1, [r6, #1]!	@ zero_extendqisi2
	mov	r0, r7
	bl	nfc_protocol_has_parent
	cbz	r0, .L29
	ldr	r3, [r4, #72]
	adds	r2, r4, r3
	adds	r3, r3, #1
	strb	r7, [r2, #80]
	str	r3, [r4, #72]
.L29:
	ldr	r2, [r4, #52]
	add	r3, r8, r6
	cmp	r2, r3
	bhi	.L27
	adds	r5, r5, #1
	cmp	r5, #15
	bne	.L25
	ldr	r3, [r4, #72]
	ldr	r1, .L35
	cmp	r3, #0
	ite	eq
	moveq	r2, #4
	movne	r2, #3
	strb	r2, [r4, #4]
	pop	{r4, r5, r6, r7, r8, lr}
	ldr	r2, .L35+4
	movs	r0, #5
	b	furi_log_print_format
.L36:
	.align	2
.L35:
	.word	.LC1
	.word	.LC2
	.size	nfc_scanner_state_handler_find_children_protocols, .-nfc_scanner_state_handler_find_children_protocols
	.section	.rodata.nfc_scanner_state_handler_complete.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Detected %zu protocols\000"
	.section	.text.nfc_scanner_state_handler_complete,"ax",%progbits
	.align	1
	.global	nfc_scanner_state_handler_complete
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_state_handler_complete, %function
nfc_scanner_state_handler_complete:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r3, [r0, #96]
	cmp	r3, #1
	mov	r4, r0
	mov	r7, sp
	add	r9, r0, #100
	bls	.L38
	movs	r2, #15
	movs	r1, #0
	mov	r0, r7
	bl	memset
	movs	r6, #0
	mov	r8, r9
	mov	r5, r6
.L39:
	ldr	r3, [r4, #96]
	cmp	r6, r3
	bcc	.L48
	str	r5, [r4, #96]
	mov	r2, r5
	mov	r1, r7
	mov	r0, r9
	bl	memcpy
.L38:
	ldr	r3, [r4, #96]
	ldr	r2, .L50
	ldr	r1, .L50+4
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #0
	strb	r3, [sp]
	ldr	r3, [r4, #96]
	strd	r3, r9, [sp, #4]
	ldrd	r5, r3, [r4, #8]
	ldm	r7, {r0, r1, r2}
	blx	r5
	bl	furi_get_tick
	mov	r6, r0
.L44:
	ldrb	r7, [r4, #5]	@ zero_extendqisi2
	cmp	r7, #1
	bne	.L37
	bl	furi_get_tick
	subs	r5, r0, r6
	movs	r0, #100
	bl	furi_ms_to_ticks
	cmp	r5, r0
	bcc	.L46
.L37:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L41:
	ldrb	r1, [r8]	@ zero_extendqisi2
	ldrb	r0, [r9, r10]	@ zero_extendqisi2
	bl	nfc_protocol_has_parent
	cbnz	r0, .L40
	add	r10, r10, #1
.L43:
	ldr	r3, [r4, #96]
	cmp	r10, r3
	bcc	.L41
	add	r3, r5, #16
	add	r3, sp, r3
	ldrb	r2, [r8]	@ zero_extendqisi2
	strb	r2, [r3, #-16]
	adds	r5, r5, #1
.L40:
	adds	r6, r6, #1
	add	r8, r8, #1
	b	.L39
.L48:
	mov	r10, r6
	b	.L43
.L46:
	mov	r0, r7
	bl	furi_delay_ms
	b	.L44
.L51:
	.align	2
.L50:
	.word	.LC3
	.word	.LC1
	.size	nfc_scanner_state_handler_complete, .-nfc_scanner_state_handler_complete
	.section	.text.nfc_scanner_alloc,"ax",%progbits
	.align	1
	.global	nfc_scanner_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_alloc, %function
nfc_scanner_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima372:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	movs	r0, #120
	bl	malloc
	str	r4, [r0]
	pop	{r4, pc}
	.size	nfc_scanner_alloc, .-nfc_scanner_alloc
	.section	.text.nfc_scanner_free,"ax",%progbits
	.align	1
	.global	nfc_scanner_free
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_free, %function
nfc_scanner_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L55
.L57:
	mov	ip, #2
	.syntax unified
	sukima396:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L57
	pop	{r3, lr}
	b	free
	.size	nfc_scanner_free, .-nfc_scanner_free
	.section	.rodata.nfc_scanner_start.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"NfcScanWorker\000"
	.section	.text.nfc_scanner_start,"ax",%progbits
	.align	1
	.global	nfc_scanner_start
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_start, %function
nfc_scanner_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L59
.L64:
	mov	ip, #2
	.syntax unified
	sukima421:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	cmp	r1, #0
	beq	.L64
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L64
	ldr	r3, [r0, #116]
	cmp	r3, #0
	bne	.L64
	movs	r3, #1
	strd	r1, r2, [r0, #8]
	strb	r3, [r0, #5]
	bl	furi_thread_alloc
	ldr	r1, .L65
	str	r0, [r4, #116]
	bl	furi_thread_set_name
	ldr	r0, [r4, #116]
	mov	r1, r4
	bl	furi_thread_set_context
	ldr	r0, [r4, #116]
	mov	r1, #4096
	bl	furi_thread_set_stack_size
	ldr	r0, [r4, #116]
	ldr	r1, .L65+4
	bl	furi_thread_set_callback
	ldr	r0, [r4, #116]
	pop	{r4, lr}
	b	furi_thread_start
.L66:
	.align	2
.L65:
	.word	.LC4
	.word	nfc_scanner_worker
	.size	nfc_scanner_start, .-nfc_scanner_start
	.section	.text.nfc_scanner_stop,"ax",%progbits
	.align	1
	.global	nfc_scanner_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scanner_stop, %function
nfc_scanner_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L68
.L70:
	mov	ip, #2
	.syntax unified
	sukima478:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldr	r0, [r0, #116]
	cmp	r0, #0
	beq	.L70
	movs	r3, #2
	movs	r5, #0
	strb	r3, [r4, #5]
	bl	furi_thread_join
	ldr	r0, [r4, #116]
	strb	r5, [r4, #5]
	bl	furi_thread_free
	strb	r5, [r4, #4]
	strd	r5, r5, [r4, #8]
	str	r5, [r4, #116]
	pop	{r3, r4, r5, pc}
	.size	nfc_scanner_stop, .-nfc_scanner_stop
	.section	.rodata.nfc_scanner_state_handlers,"a"
	.align	2
	.type	nfc_scanner_state_handlers, %object
	.size	nfc_scanner_state_handlers, 20
nfc_scanner_state_handlers:
	.word	nfc_scanner_state_handler_idle
	.word	nfc_scanner_state_handler_try_base_pollers
	.word	nfc_scanner_state_handler_find_children_protocols
	.word	nfc_scanner_state_handler_detect_children_protocols
	.word	nfc_scanner_state_handler_complete
