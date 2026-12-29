@ Main firmware build of lib/nfc/nfc_poller.c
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
	.file	"nfc_poller.c"
	.text
	.section	.text.nfc_poller_start_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_start_callback, %function
nfc_poller_start_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	mov	r3, sp
	mov	r4, r2
	stm	r3, {r0, r1}
	movs	r2, #16
	strb	r2, [sp, #12]
	ldr	r2, [r4, #4]
	strd	r2, r3, [sp, #16]
	ldrb	r3, [sp]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L4
	ldr	r3, [r4, #8]
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #4]
	ldr	r5, [r2, #12]
	add	r2, sp, #24
	ldmdb	r2, {r0, r1, r2}
	blx	r5
.L2:
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #2
	it	eq
	moveq	r0, r3
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L4:
	movs	r0, #0
	b	.L2
	.size	nfc_poller_start_callback, .-nfc_poller_start_callback
	.section	.text.nfc_poller_start_ex_tail_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_start_ex_tail_callback, %function
nfc_poller_start_ex_tail_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	sub	sp, sp, #28
	add	r4, sp, #4
	stm	r4, {r0, r1, r2}
	ldr	r2, [r3, #12]
	ldr	r2, [r2, #4]
	str	r2, [sp, #16]
	ldr	r2, [sp, #12]
	str	r2, [sp, #20]
	ldrd	r4, r2, [r3, #20]
	add	r3, sp, #24
	ldmdb	r3, {r0, r1}
	mov	r3, r4
	add	sp, sp, #28
	@ sp needed
	ldr	r4, [sp], #4
	bx	r3
	.size	nfc_poller_start_ex_tail_callback, .-nfc_poller_start_ex_tail_callback
	.section	.text.nfc_poller_detect_tail_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_detect_tail_callback, %function
nfc_poller_detect_tail_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r4, sp, #4
	stm	r4, {r0, r1, r2}
	mov	r5, r3
	ldr	r3, [r3, #12]
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #4]
	ldr	r6, [r2, #16]
	ldm	r4, {r0, r1, r2}
	blx	r6
	strb	r0, [r5, #17]
	movs	r0, #2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	nfc_poller_detect_tail_callback, .-nfc_poller_detect_tail_callback
	.section	.text.nfc_poller_detect_head_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_detect_head_callback, %function
nfc_poller_detect_head_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	mov	r5, sp
	mov	r4, r2
	stm	r5, {r0, r1}
	movs	r1, #16
	strb	r1, [sp, #12]
	ldr	r1, [r4, #4]
	strd	r1, r5, [sp, #16]
	ldrb	r1, [sp]	@ zero_extendqisi2
	cmp	r1, #8
	ldrd	r3, r2, [r2, #8]
	bne	.L12
	cmp	r2, r3
	add	r1, sp, #12
	bne	.L11
	ldr	r3, [r2, #8]
	ldr	r5, [r3, #16]
	ldr	r3, [r2, #4]
	ldm	r1, {r0, r1, r2}
	blx	r5
	strb	r0, [r4, #17]
	movs	r0, #2
.L10:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L11:
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #4]
	ldr	r4, [r2, #12]
	ldm	r1, {r0, r1, r2}
	blx	r4
	b	.L10
.L12:
	movs	r0, #0
	b	.L10
	.size	nfc_poller_detect_head_callback, .-nfc_poller_detect_head_callback
	.section	.text.nfc_poller_start_ex_head_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_start_ex_head_callback, %function
nfc_poller_start_ex_head_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	mov	r5, sp
	stm	r5, {r0, r1}
	ldrb	r0, [r2]	@ zero_extendqisi2
	mov	r4, r2
	bl	nfc_protocol_get_parent
	cmp	r0, #16
	add	r1, sp, #12
	bne	.L14
	ldr	r3, [r4, #12]
	ldr	r3, [r3, #4]
	strd	r3, r5, [sp, #12]
	ldrd	r3, r2, [r4, #20]
	ldm	r1, {r0, r1}
	blx	r3
.L15:
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #2
	it	eq
	moveq	r0, r3
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L14:
	movs	r3, #16
	strb	r3, [sp, #12]
	ldr	r3, [r4, #4]
	strd	r3, r5, [sp, #16]
	ldr	r3, [r4, #8]
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #4]
	ldr	r5, [r2, #12]
	ldm	r1, {r0, r1, r2}
	blx	r5
	b	.L15
	.size	nfc_poller_start_ex_head_callback, .-nfc_poller_start_ex_head_callback
	.section	.text.nfc_poller_alloc,"ax",%progbits
	.align	1
	.global	nfc_poller_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_alloc, %function
nfc_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L20
.L26:
	mov	ip, #2
	.syntax unified
	sukima214:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	cmp	r1, #14
	bhi	.L26
	movs	r0, #28
	bl	malloc
	movs	r7, #0
	mov	r4, r0
	str	r6, [r0, #4]
	strb	r7, [r0, #16]
	strb	r5, [r0]
	ldr	r6, .L27
	movs	r0, #16
	bl	malloc
	ldr	r3, [r6, r5, lsl #2]
	str	r0, [r4, #8]
	strd	r3, r7, [r0, #8]
	strb	r5, [r0]
	str	r0, [r4, #12]
.L23:
	ldr	r3, [r4, #8]
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	nfc_protocol_get_parent
	cmp	r0, #16
	mov	r5, r0
	beq	.L22
	movs	r0, #16
	bl	malloc
	ldr	r3, [r6, r5, lsl #2]
	str	r3, [r0, #8]
	ldr	r3, [r4, #8]
	strb	r5, [r0]
	str	r3, [r0, #12]
	str	r0, [r4, #8]
	b	.L23
.L22:
	ldr	r5, [r4, #8]
	ldr	r0, [r4, #4]
	ldr	r3, [r5, #8]
	ldr	r3, [r3]
	blx	r3
	str	r0, [r5, #4]
.L25:
	ldr	r6, [r5, #12]
	cbz	r6, .L19
	ldr	r3, [r6, #8]
	ldr	r0, [r5, #4]
	ldr	r3, [r3]
	blx	r3
	ldr	r3, [r5, #12]
	ldr	r2, [r5, #8]
	ldr	r1, [r3, #8]
	str	r0, [r6, #4]
	ldr	r0, [r5, #4]
	ldr	r6, [r2, #8]
	ldr	r1, [r1, #12]
	ldr	r2, [r3, #4]
	blx	r6
	ldr	r5, [r5, #12]
	b	.L25
.L19:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L28:
	.align	2
.L27:
	.word	nfc_pollers_api
	.size	nfc_poller_alloc, .-nfc_poller_alloc
	.section	.text.nfc_poller_free,"ax",%progbits
	.align	1
	.global	nfc_poller_free
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_free, %function
nfc_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L30
	mov	ip, #2
	.syntax unified
	sukima313:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldr	r3, [r4, #8]
	ldr	r2, [r3, #8]
	ldr	r0, [r3, #4]
	ldr	r2, [r2, #4]
	blx	r2
	ldr	r0, [r4, #8]
	ldr	r5, [r0, #12]
	bl	free
	cbz	r5, .L31
	str	r5, [r4, #8]
	b	.L30
.L31:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	nfc_poller_free, .-nfc_poller_free
	.section	.text.nfc_poller_start,"ax",%progbits
	.align	1
	.global	nfc_poller_start
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_start, %function
nfc_poller_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L34
.L38:
	mov	ip, #2
	.syntax unified
	sukima351:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	cmp	r1, #0
	beq	.L38
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L38
	ldr	r3, [r0, #12]
	ldr	r0, [r3, #8]
	ldr	r5, [r0, #8]
	ldr	r0, [r3, #4]
	blx	r5
	movs	r3, #1
	strb	r3, [r4, #16]
	ldr	r0, [r4, #4]
	ldr	r1, .L39
	mov	r2, r4
	pop	{r3, r4, r5, lr}
	b	nfc_start
.L40:
	.align	2
.L39:
	.word	nfc_poller_start_callback
	.size	nfc_poller_start, .-nfc_poller_start
	.section	.text.nfc_poller_start_ex,"ax",%progbits
	.align	1
	.global	nfc_poller_start_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_start_ex, %function
nfc_poller_start_ex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L42
.L52:
	mov	ip, #2
	.syntax unified
	sukima395:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	cmp	r1, #0
	beq	.L52
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L52
	strd	r1, r2, [r0, #20]
	ldrb	r0, [r0]	@ zero_extendqisi2
	bl	nfc_protocol_get_parent
	cmp	r0, #16
	beq	.L45
	ldr	r3, [r4, #8]
.L46:
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, r0
	bne	.L47
	ldr	r2, [r3, #8]
	ldr	r1, .L53
	ldr	r5, [r2, #8]
	ldr	r0, [r3, #4]
	mov	r2, r4
	blx	r5
.L45:
	movs	r3, #1
	strb	r3, [r4, #16]
	ldr	r0, [r4, #4]
	ldr	r1, .L53+4
	mov	r2, r4
	pop	{r3, r4, r5, lr}
	b	nfc_start
.L47:
	ldr	r3, [r3, #12]
	b	.L46
.L54:
	.align	2
.L53:
	.word	nfc_poller_start_ex_tail_callback
	.word	nfc_poller_start_ex_head_callback
	.size	nfc_poller_start_ex, .-nfc_poller_start_ex
	.section	.text.nfc_poller_stop,"ax",%progbits
	.align	1
	.global	nfc_poller_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_stop, %function
nfc_poller_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L56
.L58:
	mov	ip, #2
	.syntax unified
	sukima462:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldr	r0, [r0, #4]
	cmp	r0, #0
	beq	.L58
	movs	r3, #2
	strb	r3, [r4, #16]
	bl	nfc_stop
	movs	r3, #0
	strb	r3, [r4, #16]
	pop	{r4, pc}
	.size	nfc_poller_stop, .-nfc_poller_stop
	.section	.text.nfc_poller_detect,"ax",%progbits
	.align	1
	.global	nfc_poller_detect
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_detect, %function
nfc_poller_detect:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbnz	r0, .L60
.L66:
	mov	ip, #2
	.syntax unified
	sukima491:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L66
	ldrd	r5, r6, [r0, #8]
	movs	r3, #1
	cmp	r6, r5
	strb	r3, [r0, #16]
	beq	.L62
.L63:
	mov	r7, r5
	ldr	r5, [r5, #12]
	cmp	r5, r6
	bne	.L63
	ldr	r3, [r7, #8]
	ldr	r1, .L67
	ldr	r3, [r3, #8]
	ldr	r0, [r7, #4]
	mov	r2, r4
	blx	r3
	mov	r5, r7
.L62:
	ldr	r1, .L67+4
	ldr	r0, [r4, #4]
	mov	r2, r4
	bl	nfc_start
	ldr	r0, [r4, #4]
	bl	nfc_stop
	ldr	r3, [r4, #8]
	cmp	r3, r6
	beq	.L64
	ldr	r1, [r6, #8]
	ldr	r3, [r5, #8]
	ldr	r2, [r6, #4]
	ldr	r3, [r3, #8]
	ldr	r1, [r1, #12]
	ldr	r0, [r5, #4]
	blx	r3
.L64:
	ldrb	r0, [r4, #17]	@ zero_extendqisi2
	pop	{r3, r4, r5, r6, r7, pc}
.L68:
	.align	2
.L67:
	.word	nfc_poller_detect_tail_callback
	.word	nfc_poller_detect_head_callback
	.size	nfc_poller_detect, .-nfc_poller_detect
	.section	.text.nfc_poller_get_protocol,"ax",%progbits
	.align	1
	.global	nfc_poller_get_protocol
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_get_protocol, %function
nfc_poller_get_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L70
	mov	ip, #2
	.syntax unified
	sukima564:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	ldrb	r0, [r0]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	nfc_poller_get_protocol, .-nfc_poller_get_protocol
	.section	.text.nfc_poller_get_data,"ax",%progbits
	.align	1
	.global	nfc_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_get_data, %function
nfc_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima586:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	ldr	r3, [r0, #12]
	ldr	r2, [r3, #8]
	ldr	r0, [r3, #4]
	ldr	r2, [r2, #20]
	pop	{r4, lr}
	bx	r2
	.size	nfc_poller_get_data, .-nfc_poller_get_data
