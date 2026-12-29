@ Main firmware build of lib/nfc/protocols/felica/felica_poller_sync.c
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
	.file	"felica_poller_sync.c"
	.text
	.section	.text.felica_poller_read_callback,"ax",%progbits
	.align	1
	.global	felica_poller_read_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_read_callback, %function
felica_poller_read_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	mov	r3, r2
	ldrb	r2, [r2]	@ zero_extendqisi2
	subs	r0, r2, #1
	cmp	r0, #1
	bhi	.L2
	ldr	r1, [r1, #428]
	ldr	r0, [r4, #28]
	bl	felica_copy
.L3:
	ldr	r0, [r4, #20]
	movs	r1, #1
	bl	furi_thread_flags_set
	movs	r0, #2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L2:
	cmp	r2, #3
	bne	.L3
	ldr	r3, [r3, #4]
	mov	r2, r4
	ldr	r3, [r3]
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strb	r1, [r3], #1
	add	r1, r4, #17
.L4:
	ldr	r0, [r2], #4	@ unaligned
	str	r0, [r3], #4	@ unaligned
	cmp	r2, r1
	bne	.L4
	b	.L3
	.size	felica_poller_read_callback, .-felica_poller_read_callback
	.section	.text.felica_poller_sync_read,"ax",%progbits
	.align	1
	.global	felica_poller_sync_read
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_sync_read, %function
felica_poller_sync_read:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	sub	sp, sp, #32
	mov	r4, r2
	mov	r6, r0
	cbnz	r0, .L7
.L14:
	mov	ip, #2
	.syntax unified
	sukima69:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	cmp	r1, #0
	beq	.L14
	movs	r2, #32
	movs	r1, #0
	mov	r0, sp
	bl	memset
	cbnz	r4, .L9
	movs	r3, #1
	strb	r3, [sp]
.L10:
	bl	furi_thread_get_current_id
	str	r0, [sp, #20]
	bl	felica_alloc
	movs	r1, #5
	str	r0, [sp, #28]
	mov	r0, r6
	bl	nfc_poller_alloc
	ldr	r1, .L15
	mov	r2, sp
	mov	r4, r0
	bl	nfc_poller_start
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #1
	bl	furi_thread_flags_wait
	movs	r0, #1
	bl	furi_thread_flags_clear
	mov	r0, r4
	bl	nfc_poller_stop
	mov	r0, r4
	bl	nfc_poller_free
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cbnz	r3, .L12
	ldr	r1, [sp, #28]
	mov	r0, r5
	bl	felica_copy
.L12:
	ldr	r0, [sp, #28]
	bl	felica_free
	ldrb	r0, [sp, #24]	@ zero_extendqisi2
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L9:
	mov	r2, r4
	add	r3, sp, #1
	add	r1, r4, #16
.L11:
	ldr	r0, [r2], #4	@ unaligned
	str	r0, [r3], #4	@ unaligned
	cmp	r2, r1
	bne	.L11
	b	.L10
.L16:
	.align	2
.L15:
	.word	felica_poller_read_callback
	.size	felica_poller_sync_read, .-felica_poller_sync_read
