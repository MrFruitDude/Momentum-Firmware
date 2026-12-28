@ Main firmware build of lib/nfc/protocols/iso14443_3a/iso14443_3a_poller_sync.c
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
	.file	"iso14443_3a_poller_sync.c"
	.text
	.section	.text.iso14443_3a_poller_read_callback,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_read_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_read_callback, %function
iso14443_3a_poller_read_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r5, r2
	bne	.L2
	ldr	r1, [r1, #28]
	add	r0, r4, #9
	bl	iso14443_3a_copy
.L2:
	ldr	r3, [r5, #4]
	ldr	r0, [r4, #4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r4, #8]
	movs	r1, #1
	bl	furi_thread_flags_set
	movs	r0, #2
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	iso14443_3a_poller_read_callback, .-iso14443_3a_poller_read_callback
	.section	.text.iso14443_3a_poller_sync_read,"ax",%progbits
	.align	1
	.global	iso14443_3a_poller_sync_read
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_poller_sync_read, %function
iso14443_3a_poller_sync_read:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r1
	sub	sp, sp, #28
	mov	r5, r0
	cbnz	r0, .L4
.L9:
	mov	ip, #2
	.syntax unified
	sukima50:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	cmp	r1, #0
	beq	.L9
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	memset
	bl	furi_thread_get_current_id
	movs	r1, #0
	str	r0, [sp, #4]
	mov	r0, r5
	bl	nfc_poller_alloc
	ldr	r1, .L10
	mov	r2, sp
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
	bl	nfc_poller_free
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	cbnz	r0, .L6
	add	r3, sp, #9
	mov	r1, r4
	add	r2, sp, #21
.L7:
	ldr	r4, [r3], #4	@ unaligned
	str	r4, [r1], #4	@ unaligned
	cmp	r3, r2
	bne	.L7
	ldrh	r3, [r3]	@ unaligned
	strh	r3, [r1]	@ unaligned
.L6:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L11:
	.align	2
.L10:
	.word	iso14443_3a_poller_read_callback
	.size	iso14443_3a_poller_sync_read, .-iso14443_3a_poller_sync_read
