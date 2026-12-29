@ Main firmware build of furi/core/event_flag.c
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
	.file	"event_flag.c"
	.text
	.section	.text.furi_event_flag_event_loop_get_link,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_flag_event_loop_get_link, %function
furi_event_flag_event_loop_get_link:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #32
	bx	lr
	.size	furi_event_flag_event_loop_get_link, .-furi_event_flag_event_loop_get_link
	.section	.text.furi_event_flag_alloc,"ax",%progbits
	.align	1
	.global	furi_event_flag_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_flag_alloc, %function
furi_event_flag_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L3
.L5:
	mov	ip, #2
	.syntax unified
	sukima24:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	movs	r0, #40
	bl	malloc
	mov	r4, r0
	bl	xEventGroupCreateStatic
	cmp	r4, r0
	bne	.L5
	pop	{r4, pc}
	.size	furi_event_flag_alloc, .-furi_event_flag_alloc
	.section	.text.furi_event_flag_free,"ax",%progbits
	.align	1
	.global	furi_event_flag_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_flag_free, %function
furi_event_flag_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L7
.L11:
	mov	ip, #2
	.syntax unified
	sukima54:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldr	r3, [r0, #32]
	cmp	r3, #0
	bne	.L11
	ldr	r3, [r0, #36]
	cmp	r3, #0
	bne	.L11
	bl	vEventGroupDelete
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	furi_event_flag_free, .-furi_event_flag_free
	.section	.text.furi_event_flag_set,"ax",%progbits
	.align	1
	.global	furi_event_flag_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_flag_set, %function
furi_event_flag_set:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r6, r0
	cbnz	r0, .L13
.L26:
	mov	ip, #2
	.syntax unified
	sukima87:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	cmp	r1, #16777216
	bcs	.L26
	add	r7, sp, #8
	mov	r0, r7
	bl	__furi_critical_enter
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L15
	movs	r3, #0
	add	r2, sp, #4
	mov	r1, r4
	mov	r0, r6
	str	r3, [sp, #4]
	bl	xEventGroupSetBitsFromISR
	cbz	r0, .L19
	ldr	r3, [sp, #4]
	cbz	r3, .L17
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L17:
	mov	r5, r4
.L16:
	tst	r5, r4
	beq	.L18
	movs	r1, #1
	add	r0, r6, #32
	bl	furi_event_loop_link_notify
.L18:
	ldm	r7, {r0, r1}
	bl	__furi_critical_exit
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L15:
	mov	r1, r4
	mov	r0, r6
	bl	xEventGroupSetBits
	mov	r5, r0
	b	.L16
.L19:
	mvn	r5, #2
	b	.L16
	.size	furi_event_flag_set, .-furi_event_flag_set
	.section	.text.furi_event_flag_clear,"ax",%progbits
	.align	1
	.global	furi_event_flag_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_flag_clear, %function
furi_event_flag_clear:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r5, r0
	cbnz	r0, .L28
.L37:
	mov	ip, #2
	.syntax unified
	sukima173:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	cmp	r1, #16777216
	bcs	.L37
	mov	r7, sp
	mov	r0, r7
	bl	__furi_critical_enter
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L30
	mov	r0, r5
	bl	xEventGroupGetBitsFromISR
	mov	r1, r6
	mov	r4, r0
	mov	r0, r5
	bl	xEventGroupClearBitsFromISR
	cbz	r0, .L33
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L31:
	tst	r4, r6
	beq	.L32
	movs	r1, #2
	add	r0, r5, #32
	bl	furi_event_loop_link_notify
.L32:
	ldm	r7, {r0, r1}
	bl	__furi_critical_exit
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L30:
	mov	r1, r6
	mov	r0, r5
	bl	xEventGroupClearBits
	mov	r4, r0
	b	.L31
.L33:
	mvn	r4, #2
	b	.L31
	.size	furi_event_flag_clear, .-furi_event_flag_clear
	.section	.text.furi_event_flag_get,"ax",%progbits
	.align	1
	.global	furi_event_flag_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_flag_get, %function
furi_event_flag_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima249:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	.syntax unified
	MRS r1, ipsr
	.thumb
	.syntax unified
	cbz	r1, .L40
	pop	{r3, lr}
	b	xEventGroupGetBitsFromISR
.L40:
	pop	{r3, lr}
	b	xEventGroupClearBits
	.size	furi_event_flag_get, .-furi_event_flag_get
	.section	.text.furi_event_flag_event_loop_get_level,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_flag_event_loop_get_level, %function
furi_event_flag_event_loop_get_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r3, lr}
	bne	.L42
	bl	furi_event_flag_get
.L45:
	bics	r3, r0, #-16777216
	ite	ne
	movne	r0, #1
	moveq	r0, #0
	pop	{r3, pc}
.L42:
	cmp	r1, #2
	bne	.L44
	bl	furi_event_flag_get
	mvns	r0, r0
	b	.L45
.L44:
	mov	ip, #0
	.syntax unified
	sukima302:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_event_flag_event_loop_get_level, .-furi_event_flag_event_loop_get_level
	.section	.text.furi_event_flag_wait,"ax",%progbits
	.align	1
	.global	furi_event_flag_wait
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_flag_wait, %function
furi_event_flag_wait:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	mov	r7, r3
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L47
.L60:
	mov	ip, #2
	.syntax unified
	sukima320:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	cmp	r0, #0
	beq	.L60
	cmp	r1, #16777216
	bcs	.L60
	and	r8, r2, #1
	eor	r2, r2, #2
	ubfx	r2, r2, #1, #1
	str	r7, [sp]
	mov	r3, r8
	bl	xEventGroupWaitBits
	mov	r4, r0
	and	r2, r5, r0
	cmp	r8, #0
	beq	.L50
	cmp	r2, r5
	beq	.L51
.L53:
	cmp	r7, #0
	ite	ne
	mvnne	r4, #1
	mvneq	r4, #2
.L46:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L50:
	cmp	r2, #0
	beq	.L53
.L51:
	cmp	r4, #0
	blt	.L46
	movs	r1, #2
	add	r0, r6, #32
	bl	furi_event_loop_link_notify
	b	.L46
	.size	furi_event_flag_wait, .-furi_event_flag_wait
	.global	furi_event_flag_event_loop_contract
	.section	.rodata.furi_event_flag_event_loop_contract,"a"
	.align	2
	.type	furi_event_flag_event_loop_contract, %object
	.size	furi_event_flag_event_loop_contract, 8
furi_event_flag_event_loop_contract:
	.word	furi_event_flag_event_loop_get_link
	.word	furi_event_flag_event_loop_get_level
