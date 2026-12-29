@ Main firmware build of lib/nfc/protocols/mf_classic/mf_classic_poller_sync.c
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
	.file	"mf_classic_poller_sync.c"
	.text
	.section	.text.mf_classic_poller_cmd_execute,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_cmd_execute, %function
mf_classic_poller_cmd_execute:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	furi_thread_get_current_id
	movs	r1, #7
	str	r0, [r4, #4]
	mov	r0, r5
	bl	nfc_poller_alloc
	mov	r2, r4
	ldr	r1, .L2
	mov	r5, r0
	bl	nfc_poller_start_ex
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #1
	bl	furi_thread_flags_wait
	movs	r0, #1
	bl	furi_thread_flags_clear
	mov	r0, r5
	bl	nfc_poller_stop
	mov	r0, r5
	bl	nfc_poller_free
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	pop	{r3, r4, r5, pc}
.L3:
	.align	2
.L2:
	.word	mf_classic_poller_cmd_callback
	.size	mf_classic_poller_cmd_execute, .-mf_classic_poller_cmd_execute
	.section	.text.mf_classic_poller_cmd_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_cmd_callback, %function
mf_classic_poller_cmd_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r2
	ldrb	r2, [r1]	@ zero_extendqisi2
	add	r3, sp, #8
	cmp	r2, #1
	stmdb	r3, {r0, r1}
	bne	.L5
	mov	r1, r4
	ldr	r3, .L8
	ldrb	r2, [r1], #16	@ zero_extendqisi2
	ldr	r3, [r3, r2, lsl #2]
	blx	r3
.L7:
	strb	r0, [r4, #8]
.L6:
	ldr	r0, [r4, #4]
	movs	r1, #1
	bl	furi_thread_flags_set
	movs	r0, #2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L5:
	cmp	r2, #0
	bne	.L6
	ldr	r3, [r1, #4]
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	mf_classic_process_error
	b	.L7
.L9:
	.align	2
.L8:
	.word	mf_classic_poller_cmd_handlers
	.size	mf_classic_poller_cmd_callback, .-mf_classic_poller_cmd_callback
	.section	.text.mf_classic_poller_auth_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_auth_handler, %function
mf_classic_poller_auth_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r2, r1
	mov	r3, r1
	movs	r4, #0
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strd	r3, r4, [sp]
	ldrb	r3, [r3, #7]	@ zero_extendqisi2
	bl	mf_classic_poller_auth
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	mf_classic_poller_auth_handler, .-mf_classic_poller_auth_handler
	.section	.text.mf_classic_poller_change_value_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_change_value_handler, %function
mf_classic_poller_change_value_handler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r2, r1
	sub	sp, sp, #24
	movs	r3, #0
	mov	r5, r1
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strd	r3, r3, [sp]
	ldrb	r3, [r5, #7]	@ zero_extendqisi2
	mov	r6, r0
	bl	mf_classic_poller_auth
	mov	r4, r0
	cbnz	r0, .L13
	ldr	r3, [r5, #12]
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	ldrb	r1, [r5]	@ zero_extendqisi2
	mov	r0, r6
	bl	mf_classic_poller_value_cmd
	mov	r4, r0
	cbnz	r0, .L13
	ldrb	r1, [r5]	@ zero_extendqisi2
	mov	r0, r6
	bl	mf_classic_poller_value_transfer
	mov	r4, r0
	cbnz	r0, .L13
	mov	r1, r0
	movs	r2, #16
	add	r0, sp, #8
	bl	memset
	ldrb	r1, [r5]	@ zero_extendqisi2
	add	r2, sp, #8
	mov	r0, r6
	bl	mf_classic_poller_read_block
	mov	r4, r0
	cbnz	r0, .L13
	mov	r0, r6
	bl	mf_classic_poller_halt
	mov	r4, r0
	cbnz	r0, .L13
	mov	r2, r0
	add	r1, r5, #16
	add	r0, sp, #8
	bl	mf_classic_block_to_value
	cmp	r0, #0
	it	eq
	moveq	r4, #2
.L13:
	mov	r0, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mf_classic_poller_change_value_handler, .-mf_classic_poller_change_value_handler
	.section	.text.mf_classic_poller_read_value_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_read_value_handler, %function
mf_classic_poller_read_value_handler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r2, r1
	sub	sp, sp, #28
	movs	r3, #0
	mov	r4, r1
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strd	r3, r3, [sp]
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	mov	r5, r0
	bl	mf_classic_poller_auth
	cbnz	r0, .L16
	mov	r1, r0
	movs	r2, #16
	add	r0, sp, #8
	bl	memset
	ldrb	r1, [r4]	@ zero_extendqisi2
	add	r2, sp, #8
	mov	r0, r5
	bl	mf_classic_poller_read_block
	cbnz	r0, .L16
	mov	r2, r0
	add	r1, r4, #8
	add	r0, sp, #8
	bl	mf_classic_block_to_value
	cbz	r0, .L17
	mov	r0, r5
	bl	mf_classic_poller_halt
.L16:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L17:
	movs	r0, #2
	b	.L16
	.size	mf_classic_poller_read_value_handler, .-mf_classic_poller_read_value_handler
	.section	.text.mf_classic_poller_collect_nt_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_collect_nt_handler, %function
mf_classic_poller_collect_nt_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #0
	str	r3, [sp]
	ldrb	r2, [r1, #1]	@ zero_extendqisi2
	adds	r3, r1, #2
	ldrb	r1, [r1]	@ zero_extendqisi2
	bl	mf_classic_poller_get_nt
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	mf_classic_poller_collect_nt_handler, .-mf_classic_poller_collect_nt_handler
	.section	.text.mf_classic_poller_read_block_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_read_block_handler, %function
mf_classic_poller_read_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r2, r1
	movs	r3, #0
	mov	r4, r1
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strd	r3, r3, [sp]
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	mov	r5, r0
	bl	mf_classic_poller_auth
	cbnz	r0, .L20
	mov	r2, r4
	mov	r0, r5
	ldrb	r1, [r2], #8	@ zero_extendqisi2
	bl	mf_classic_poller_read_block
	cbnz	r0, .L20
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	mf_classic_poller_halt
.L20:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	mf_classic_poller_read_block_handler, .-mf_classic_poller_read_block_handler
	.section	.text.mf_classic_poller_write_block_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_write_block_handler, %function
mf_classic_poller_write_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r2, r1
	movs	r3, #0
	mov	r4, r1
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strd	r3, r3, [sp]
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	mov	r5, r0
	bl	mf_classic_poller_auth
	cbnz	r0, .L22
	mov	r2, r4
	mov	r0, r5
	ldrb	r1, [r2], #8	@ zero_extendqisi2
	bl	mf_classic_poller_write_block
	cbnz	r0, .L22
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	mf_classic_poller_halt
.L22:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	mf_classic_poller_write_block_handler, .-mf_classic_poller_write_block_handler
	.section	.text.mf_classic_poller_read_callback,"ax",%progbits
	.align	1
	.global	mf_classic_poller_read_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_read_callback, %function
mf_classic_poller_read_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrb	r5, [r2]	@ zero_extendqisi2
	sub	sp, sp, #28
	add	r4, sp, #4
	cmp	r5, #13
	stm	r4, {r0, r1, r2}
	bne	.L24
	movs	r2, #1
	strb	r2, [r3, #8]
.L25:
	ldr	r0, [r3, #4]
	movs	r1, #1
	bl	furi_thread_flags_set
	movs	r0, #2
	b	.L34
.L24:
	cbnz	r5, .L26
	ldr	r3, [r2, #4]
	strb	r5, [r3]
.L27:
	movs	r0, #0
.L34:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L26:
	cmp	r5, #1
	bne	.L28
	ldr	r7, [r2, #4]
	ldrb	r2, [r3, #512]	@ zero_extendqisi2
.L29:
	uxtb	ip, r2
	cmp	ip, #39
	bls	.L32
	movs	r3, #0
.L33:
	strb	r3, [r7, #8]
	b	.L27
.L32:
	ldrd	lr, r6, [r3, #16]
	rsb	r8, r2, #32
	lsl	r8, r6, r8
	sub	r4, r2, #32
	lsr	r0, lr, r2
	orr	r0, r0, r8
	lsr	r4, r6, r4
	orrs	r0, r0, r4
	ands	r4, r0, #1
	mov	r1, r2
	rsb	r8, r2, #32
	sub	r0, r2, #32
	beq	.L30
	movs	r4, #1
	lsl	r1, r4, r0
	lsr	r0, r4, r8
	orrs	r1, r1, r0
	lsls	r4, r4, r2
	bic	r6, r6, r1
	bic	r4, lr, r4
	movs	r1, #6
	strd	r4, r6, [r3, #16]
	mla	r3, r1, r2, r3
	movs	r5, #0
	ldr	r0, [r3, #24]	@ unaligned
	ldrh	r3, [r3, #28]	@ unaligned
	str	r0, [sp, #16]
	strh	r3, [sp, #20]	@ unaligned
.L31:
	mov	r3, r7
	ldr	r0, [sp, #16]
	strb	ip, [r3], #1
	ldrh	r2, [sp, #20]	@ unaligned
	str	r0, [r7, #1]	@ unaligned
	strh	r2, [r3, #4]	@ unaligned
	strb	r5, [r7, #7]
	movs	r3, #1
	b	.L33
.L30:
	ldrd	lr, r6, [r3, #264]
	rsb	r9, r1, #32
	sub	r8, r1, #32
	lsr	r0, lr, r1
	lsl	r9, r6, r9
	lsr	r8, r6, r8
	orr	r0, r0, r9
	orr	r0, r0, r8
	and	r0, r0, #1
	orrs	r0, r0, r4
	add	r2, r2, #1
	rsb	r8, r1, #32
	sub	r0, r1, #32
	beq	.L29
	movs	r4, #1
	lsl	r2, r4, r0
	lsr	r0, r4, r8
	orrs	r2, r2, r0
	bic	r6, r6, r2
	movs	r2, #6
	lsls	r4, r4, r1
	mla	r1, r2, r1, r3
	bic	r4, lr, r4
	ldr	r0, [r1, #272]	@ unaligned
	ldrh	r2, [r1, #276]	@ unaligned
	str	r0, [sp, #16]
	strd	r4, r6, [r3, #264]
	strh	r2, [sp, #20]	@ unaligned
	strb	ip, [r3, #512]
	b	.L31
.L28:
	cmp	r5, #14
	bne	.L27
	b	.L25
	.size	mf_classic_poller_read_callback, .-mf_classic_poller_read_callback
	.section	.text.mf_classic_poller_sync_collect_nt,"ax",%progbits
	.align	1
	.global	mf_classic_poller_sync_collect_nt
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_sync_collect_nt, %function
mf_classic_poller_sync_collect_nt:
	@ args = 0, pretend = 0, frame = 520
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	sub	sp, sp, #524
	mov	r6, r2
	mov	r4, r3
	mov	r5, r0
	cbnz	r0, .L40
	mov	ip, #2
	.syntax unified
	sukima528:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	movs	r1, #0
	mov	r2, #520
	mov	r0, sp
	bl	memset
	mov	r1, sp
	mov	r0, r5
	strb	r7, [sp, #16]
	strb	r6, [sp, #17]
	bl	mf_classic_poller_cmd_execute
	cbnz	r0, .L41
	cbz	r4, .L41
	ldr	r3, [sp, #18]	@ unaligned
	str	r3, [r4]	@ unaligned
.L41:
	add	sp, sp, #524
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	mf_classic_poller_sync_collect_nt, .-mf_classic_poller_sync_collect_nt
	.section	.text.mf_classic_poller_sync_auth,"ax",%progbits
	.align	1
	.global	mf_classic_poller_sync_auth
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_sync_auth, %function
mf_classic_poller_sync_auth:
	@ args = 4, pretend = 0, frame = 520
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #520
	mov	r8, r1
	ldr	r4, [sp, #544]
	mov	r5, r2
	mov	r7, r3
	mov	r6, r0
	cbnz	r0, .L46
.L54:
	mov	ip, #2
	.syntax unified
	sukima578:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	cmp	r2, #0
	beq	.L54
	mov	r2, #520
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #1
	strb	r3, [sp]
	ldr	r3, [r5]	@ unaligned
	str	r3, [sp, #17]	@ unaligned
	mov	r1, sp
	ldrh	r3, [r5, #4]	@ unaligned
	strb	r8, [sp, #16]
	mov	r0, r6
	strh	r3, [sp, #21]	@ unaligned
	strb	r7, [sp, #23]
	bl	mf_classic_poller_cmd_execute
	mov	r5, r0
	cbnz	r0, .L48
	cbz	r4, .L48
	mov	r3, r4
	add	r6, sp, #16
	add	r4, sp, #40
.L49:
	mov	r2, r6
	ldmia	r2!, {r0, r1}
	cmp	r2, r4
	str	r0, [r3]	@ unaligned
	str	r1, [r3, #4]	@ unaligned
	mov	r6, r2
	add	r3, r3, #8
	bne	.L49
.L48:
	mov	r0, r5
	add	sp, sp, #520
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	mf_classic_poller_sync_auth, .-mf_classic_poller_sync_auth
	.section	.text.mf_classic_poller_sync_read_block,"ax",%progbits
	.align	1
	.global	mf_classic_poller_sync_read_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_sync_read_block, %function
mf_classic_poller_sync_read_block:
	@ args = 4, pretend = 0, frame = 520
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #520
	mov	r8, r1
	ldr	r4, [sp, #544]
	mov	r5, r2
	mov	r7, r3
	mov	r6, r0
	cbnz	r0, .L56
.L63:
	mov	ip, #2
	.syntax unified
	sukima650:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	cmp	r2, #0
	beq	.L63
	cmp	r4, #0
	beq	.L63
	mov	r2, #520
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #2
	strb	r3, [sp]
	ldr	r3, [r5]	@ unaligned
	str	r3, [sp, #17]	@ unaligned
	mov	r1, sp
	ldrh	r3, [r5, #4]	@ unaligned
	strb	r8, [sp, #16]
	mov	r0, r6
	strh	r3, [sp, #21]	@ unaligned
	strb	r7, [sp, #23]
	bl	mf_classic_poller_cmd_execute
	mov	r5, r0
	cbnz	r0, .L59
	mov	r3, r4
	add	r6, sp, #24
	add	r4, sp, #40
.L60:
	mov	r2, r6
	ldmia	r2!, {r0, r1}
	cmp	r2, r4
	str	r0, [r3]	@ unaligned
	str	r1, [r3, #4]	@ unaligned
	mov	r6, r2
	add	r3, r3, #8
	bne	.L60
.L59:
	mov	r0, r5
	add	sp, sp, #520
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	mf_classic_poller_sync_read_block, .-mf_classic_poller_sync_read_block
	.section	.text.mf_classic_poller_sync_write_block,"ax",%progbits
	.align	1
	.global	mf_classic_poller_sync_write_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_sync_write_block, %function
mf_classic_poller_sync_write_block:
	@ args = 4, pretend = 0, frame = 520
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #520
	mov	r8, r1
	ldr	r4, [sp, #544]
	mov	r5, r2
	mov	r7, r3
	mov	r6, r0
	cbnz	r0, .L65
.L71:
	mov	ip, #2
	.syntax unified
	sukima722:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	cmp	r2, #0
	beq	.L71
	cmp	r4, #0
	beq	.L71
	mov	r2, #520
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #3
	strb	r3, [sp]
	ldr	r3, [r5]	@ unaligned
	str	r3, [sp, #17]	@ unaligned
	ldrh	r3, [r5, #4]	@ unaligned
	strh	r3, [sp, #21]	@ unaligned
	mov	r3, r4
	strb	r8, [sp, #16]
	strb	r7, [sp, #23]
	add	r4, sp, #24
	add	r5, r3, #16
.L68:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r2, r4
	stmia	r2!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, r5
	mov	r4, r2
	bne	.L68
	mov	r1, sp
	mov	r0, r6
	bl	mf_classic_poller_cmd_execute
	add	sp, sp, #520
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	mf_classic_poller_sync_write_block, .-mf_classic_poller_sync_write_block
	.section	.text.mf_classic_poller_sync_read_value,"ax",%progbits
	.align	1
	.global	mf_classic_poller_sync_read_value
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_sync_read_value, %function
mf_classic_poller_sync_read_value:
	@ args = 4, pretend = 0, frame = 520
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #520
	mov	r7, r1
	ldr	r8, [sp, #544]
	mov	r4, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L73
.L78:
	mov	ip, #2
	.syntax unified
	sukima788:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	cmp	r2, #0
	beq	.L78
	cmp	r8, #0
	beq	.L78
	movs	r1, #0
	mov	r2, #520
	mov	r0, sp
	bl	memset
	movs	r3, #4
	strb	r3, [sp]
	ldr	r3, [r4]	@ unaligned
	str	r3, [sp, #17]	@ unaligned
	mov	r1, sp
	ldrh	r3, [r4, #4]	@ unaligned
	strb	r7, [sp, #16]
	mov	r0, r5
	strh	r3, [sp, #21]	@ unaligned
	strb	r6, [sp, #23]
	bl	mf_classic_poller_cmd_execute
	cbnz	r0, .L76
	ldr	r3, [sp, #24]
	str	r3, [r8]
.L76:
	add	sp, sp, #520
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	mf_classic_poller_sync_read_value, .-mf_classic_poller_sync_read_value
	.section	.text.mf_classic_poller_sync_change_value,"ax",%progbits
	.align	1
	.global	mf_classic_poller_sync_change_value
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_sync_change_value, %function
mf_classic_poller_sync_change_value:
	@ args = 8, pretend = 0, frame = 520
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #520
	ldrd	r6, r9, [sp, #552]
	mov	r10, r1
	mov	r4, r2
	mov	r8, r3
	mov	r5, r0
	cbnz	r0, .L80
.L88:
	mov	ip, #2
	.syntax unified
	sukima847:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	cmp	r2, #0
	beq	.L88
	cmp	r9, #0
	beq	.L88
	cmp	r6, #0
	bgt	.L85
	beq	.L86
	rsbs	r6, r6, #0
	movs	r7, #1
.L83:
	movs	r1, #0
	mov	r2, #520
	mov	r0, sp
	bl	memset
	movs	r3, #5
	strb	r3, [sp]
	ldr	r3, [r4]	@ unaligned
	str	r3, [sp, #17]	@ unaligned
	mov	r1, sp
	ldrh	r3, [r4, #4]	@ unaligned
	strb	r10, [sp, #16]
	mov	r0, r5
	strh	r3, [sp, #21]	@ unaligned
	strb	r8, [sp, #23]
	strb	r7, [sp, #24]
	str	r6, [sp, #28]
	bl	mf_classic_poller_cmd_execute
	cbnz	r0, .L84
	ldr	r3, [sp, #32]
	str	r3, [r9]
.L84:
	add	sp, sp, #520
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L85:
	movs	r7, #0
	b	.L83
.L86:
	movs	r7, #2
	b	.L83
	.size	mf_classic_poller_sync_change_value, .-mf_classic_poller_sync_change_value
	.section	.text.mf_classic_poller_sync_read,"ax",%progbits
	.align	1
	.global	mf_classic_poller_sync_read
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_sync_read, %function
mf_classic_poller_sync_read:
	@ args = 0, pretend = 0, frame = 528
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	sub	sp, sp, #528
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L90
.L96:
	mov	ip, #2
	.syntax unified
	sukima925:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	cmp	r1, #0
	beq	.L96
	cmp	r2, #0
	beq	.L96
	mov	r2, #520
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	bl	furi_thread_get_current_id
	mov	r2, #496
	mov	r1, r5
	str	r0, [sp, #12]
	add	r0, sp, #24
	bl	memcpy
	movs	r1, #7
	mov	r0, r4
	bl	nfc_poller_alloc
	ldr	r1, .L97
	add	r2, sp, #8
	mov	r5, r0
	bl	nfc_poller_start
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #1
	bl	furi_thread_flags_wait
	movs	r0, #1
	bl	furi_thread_flags_clear
	mov	r0, r5
	bl	nfc_poller_stop
	mov	r0, r5
	bl	nfc_poller_get_data
	movs	r3, #0
	add	r2, sp, #7
	add	r1, sp, #6
	strb	r3, [sp, #6]
	strb	r3, [sp, #7]
	mov	r4, r0
	bl	mf_classic_get_read_sectors_and_keys
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	orrs	r3, r3, r2
	beq	.L94
	mov	r1, r4
	mov	r0, r6
	bl	mf_classic_copy
	mov	r0, r4
	bl	mf_classic_is_card_read
	eor	r4, r0, #1
	lsls	r4, r4, #2
	uxtb	r4, r4
.L93:
	mov	r0, r5
	bl	nfc_poller_free
	mov	r0, r4
	add	sp, sp, #528
	@ sp needed
	pop	{r4, r5, r6, pc}
.L94:
	movs	r4, #1
	b	.L93
.L98:
	.align	2
.L97:
	.word	mf_classic_poller_read_callback
	.size	mf_classic_poller_sync_read, .-mf_classic_poller_sync_read
	.section	.text.mf_classic_poller_sync_detect_type,"ax",%progbits
	.align	1
	.global	mf_classic_poller_sync_detect_type
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_sync_detect_type, %function
mf_classic_poller_sync_detect_type:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r5, r0
	cbnz	r0, .L100
.L106:
	mov	ip, #2
	.syntax unified
	sukima1027:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	cmp	r1, #0
	beq	.L106
	ldr	r3, .L107
	ldrh	r2, [r3]	@ unaligned
	ldrb	r3, [r3, #2]	@ zero_extendqisi2
	strh	r2, [sp, #4]	@ unaligned
	strb	r3, [sp, #6]
	add	r7, sp, #7
	movs	r4, #0
.L104:
	movs	r3, #0
	ldrb	r1, [r7, #-1]!	@ zero_extendqisi2
	mov	r2, r3
	mov	r0, r5
	bl	mf_classic_poller_sync_collect_nt
	cbnz	r0, .L102
	rsb	r4, r4, #2
	strb	r4, [r6]
.L103:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L102:
	adds	r4, r4, #1
	cmp	r4, #3
	bne	.L104
	b	.L103
.L108:
	.align	2
.L107:
	.word	.LANCHOR0
	.size	mf_classic_poller_sync_detect_type, .-mf_classic_poller_sync_detect_type
	.section	.rodata.mf_classic_poller_cmd_handlers,"a"
	.align	2
	.type	mf_classic_poller_cmd_handlers, %object
	.size	mf_classic_poller_cmd_handlers, 24
mf_classic_poller_cmd_handlers:
	.word	mf_classic_poller_collect_nt_handler
	.word	mf_classic_poller_auth_handler
	.word	mf_classic_poller_read_block_handler
	.word	mf_classic_poller_write_block_handler
	.word	mf_classic_poller_read_value_handler
	.word	mf_classic_poller_change_value_handler
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC0:
	.ascii	"\000>\376"
