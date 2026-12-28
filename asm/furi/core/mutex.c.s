@ Main firmware build of furi/core/mutex.c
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
	.file	"mutex.c"
	.text
	.section	.text.furi_mutex_event_loop_get_link,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_event_loop_get_link, %function
furi_mutex_event_loop_get_link:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #80
	bx	lr
	.size	furi_mutex_event_loop_get_link, .-furi_mutex_event_loop_get_link
	.section	.text.furi_mutex_alloc,"ax",%progbits
	.align	1
	.global	furi_mutex_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_alloc, %function
furi_mutex_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	.syntax unified
	MRS r6, ipsr
	.thumb
	.syntax unified
	cbz	r6, .L3
.L10:
	mov	ip, #2
	b	.L9
.L3:
	movs	r0, #88
	bl	malloc
	mov	r4, r0
	cbnz	r5, .L4
	mov	r1, r0
	movs	r0, #1
.L8:
	bl	xQueueCreateMutexStatic
	cmp	r0, r4
	bne	.L10
	pop	{r4, r5, r6, pc}
.L4:
	cmp	r5, #1
	bne	.L6
	mov	r1, r0
	movs	r0, #4
	b	.L8
.L6:
	mov	ip, r6
.L9:
	.syntax unified
	sukima61:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_mutex_alloc, .-furi_mutex_alloc
	.section	.text.furi_mutex_free,"ax",%progbits
	.align	1
	.global	furi_mutex_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_free, %function
furi_mutex_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L12
.L17:
	mov	ip, #2
	.syntax unified
	sukima77:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	cmp	r0, #0
	beq	.L17
	ldr	r3, [r0, #80]
	cmp	r3, #0
	bne	.L17
	ldr	r3, [r0, #84]
	cmp	r3, #0
	bne	.L17
	bl	vQueueDelete
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	furi_mutex_free, .-furi_mutex_free
	.section	.text.furi_mutex_acquire,"ax",%progbits
	.align	1
	.global	furi_mutex_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_acquire, %function
furi_mutex_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L19
	mov	ip, #2
.L23:
	.syntax unified
	sukima113:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	ldrb	r3, [r0, #76]	@ zero_extendqisi2
	.syntax unified
	MRS ip, ipsr
	.thumb
	.syntax unified
	cmp	ip, #0
	bne	.L25
	cmp	r3, #4
	bne	.L21
	bl	xQueueTakeMutexRecursive
.L30:
	cmp	r0, #1
	beq	.L22
	cmp	r5, #0
	ite	ne
	mvnne	r0, #1
	mvneq	r0, #2
.L18:
	pop	{r3, r4, r5, pc}
.L21:
	cmp	r3, #1
	bne	.L23
	bl	xQueueSemaphoreTake
	b	.L30
.L22:
	add	r0, r4, #80
	movs	r1, #2
	bl	furi_event_loop_link_notify
	movs	r0, #0
	b	.L18
.L25:
	mvn	r0, #5
	b	.L18
	.size	furi_mutex_acquire, .-furi_mutex_acquire
	.section	.text.furi_mutex_release,"ax",%progbits
	.align	1
	.global	furi_mutex_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_release, %function
furi_mutex_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L32
	mov	ip, #2
.L44:
	.syntax unified
	sukima177:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	ldrb	r2, [r0, #76]	@ zero_extendqisi2
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L38
	cmp	r2, #4
	bne	.L34
	bl	xQueueGiveMutexRecursive
.L43:
	cmp	r0, #1
	beq	.L35
	mvn	r0, #2
.L31:
	pop	{r4, pc}
.L34:
	cmp	r2, #1
	bne	.L36
	mov	r2, r3
	mov	r1, r3
	bl	xQueueGenericSend
	b	.L43
.L36:
	mov	ip, r3
	b	.L44
.L35:
	add	r0, r4, #80
	movs	r1, #1
	bl	furi_event_loop_link_notify
	movs	r0, #0
	b	.L31
.L38:
	mvn	r0, #5
	b	.L31
	.size	furi_mutex_release, .-furi_mutex_release
	.section	.text.furi_mutex_get_owner,"ax",%progbits
	.align	1
	.global	furi_mutex_get_owner
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_get_owner, %function
furi_mutex_get_owner:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L46
	mov	ip, #2
	.syntax unified
	sukima244:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L47
	pop	{r3, lr}
	b	xQueueGetMutexHolderFromISR
.L47:
	pop	{r3, lr}
	b	xQueueGetMutexHolder
	.size	furi_mutex_get_owner, .-furi_mutex_get_owner
	.section	.text.furi_mutex_event_loop_get_level,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_event_loop_get_level, %function
furi_mutex_event_loop_get_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #1
	cmp	r1, #1
	push	{r3, lr}
	bls	.L51
	mov	ip, #0
	.syntax unified
	sukima275:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	bl	furi_mutex_get_owner
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	furi_mutex_event_loop_get_level, .-furi_mutex_event_loop_get_level
	.global	furi_mutex_event_loop_contract
	.section	.rodata.furi_mutex_event_loop_contract,"a"
	.align	2
	.type	furi_mutex_event_loop_contract, %object
	.size	furi_mutex_event_loop_contract, 8
furi_mutex_event_loop_contract:
	.word	furi_mutex_event_loop_get_link
	.word	furi_mutex_event_loop_get_level
