@ Main firmware build of lib/nfc/protocols/st25tb/st25tb_poller_sync.c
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
	.file	"st25tb_poller_sync.c"
	.text
	.section	.text.st25tb_poller_cmd_execute,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_cmd_execute, %function
st25tb_poller_cmd_execute:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	furi_thread_get_current_id
	movs	r1, #11
	str	r0, [r4]
	mov	r0, r5
	bl	nfc_poller_alloc
	mov	r2, r4
	ldr	r1, .L2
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
	ldrb	r0, [r4, #4]	@ zero_extendqisi2
	pop	{r3, r4, r5, pc}
.L3:
	.align	2
.L2:
	.word	st25tb_poller_cmd_callback
	.size	st25tb_poller_cmd_execute, .-st25tb_poller_cmd_execute
	.section	.text.st25tb_poller_cmd_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_cmd_callback, %function
st25tb_poller_cmd_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	mov	r3, r2
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbnz	r2, .L5
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	ldr	r3, .L7
	ldr	r0, [sp, #8]
	ldr	r3, [r3, r2, lsl #2]
	add	r1, r4, #8
	blx	r3
.L6:
	strb	r0, [r4, #4]
	movs	r1, #1
	ldr	r0, [r4]
	bl	furi_thread_flags_set
	movs	r0, #2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L5:
	ldr	r3, [r3, #4]
	ldrb	r0, [r3]	@ zero_extendqisi2
	b	.L6
.L8:
	.align	2
.L7:
	.word	st25tb_poller_cmd_handlers
	.size	st25tb_poller_cmd_callback, .-st25tb_poller_cmd_callback
	.section	.text.st25tb_poller_write_block_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_write_block_handler, %function
st25tb_poller_write_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r1]	@ zero_extendqisi2
	ldr	r1, [r1, #4]
	b	st25tb_poller_write_block
	.size	st25tb_poller_write_block_handler, .-st25tb_poller_write_block_handler
	.section	.text.st25tb_poller_read_block_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_read_block_handler, %function
st25tb_poller_read_block_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r1]	@ zero_extendqisi2
	ldr	r1, [r1, #4]
	b	st25tb_poller_read_block
	.size	st25tb_poller_read_block_handler, .-st25tb_poller_read_block_handler
	.section	.text.st25tb_poller_detect_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_detect_handler, %function
st25tb_poller_detect_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r1
	mov	r1, sp
	bl	st25tb_poller_get_uid
	mov	r4, r0
	cbnz	r0, .L12
	mov	r0, sp
	ldr	r5, [r5]
	bl	st25tb_get_type_from_uid
	strb	r0, [r5]
.L12:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	st25tb_poller_detect_handler, .-st25tb_poller_detect_handler
	.section	.text.nfc_scene_read_poller_callback_st25tb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_scene_read_poller_callback_st25tb, %function
nfc_scene_read_poller_callback_st25tb:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	mov	r3, r2
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L14
	ldr	r3, [r3, #4]
	movs	r2, #0
	strb	r2, [r3]
.L15:
	movs	r0, #0
.L17:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L14:
	subs	r1, r2, #2
	cmp	r1, #1
	bhi	.L15
	cmp	r2, #3
	bne	.L18
	ldr	r0, [sp, #8]
	ldr	r5, [r4, #8]
	bl	st25tb_poller_get_data
	mov	r2, #528
	mov	r1, r0
	mov	r0, r5
	bl	memcpy
.L19:
	ldr	r0, [r4]
	movs	r1, #1
	bl	furi_thread_flags_set
	movs	r0, #2
	b	.L17
.L18:
	ldr	r3, [r3, #4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r4, #4]
	b	.L19
	.size	nfc_scene_read_poller_callback_st25tb, .-nfc_scene_read_poller_callback_st25tb
	.section	.text.st25tb_poller_sync_read_block,"ax",%progbits
	.align	1
	.global	st25tb_poller_sync_read_block
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_sync_read_block, %function
st25tb_poller_sync_read_block:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L21
.L23:
	mov	ip, #2
	.syntax unified
	sukima215:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	cmp	r2, #0
	beq	.L23
	movs	r3, #0
	strd	r3, r3, [sp]
	str	r3, [sp, #8]
	movs	r3, #1
	strb	r1, [sp, #8]
	mov	r1, sp
	strb	r3, [sp, #5]
	str	r2, [sp, #12]
	bl	st25tb_poller_cmd_execute
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	st25tb_poller_sync_read_block, .-st25tb_poller_sync_read_block
	.section	.text.st25tb_poller_sync_write_block,"ax",%progbits
	.align	1
	.global	st25tb_poller_sync_write_block
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_sync_write_block, %function
st25tb_poller_sync_write_block:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima251:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	movs	r3, #0
	strd	r3, r3, [sp]
	str	r3, [sp, #8]
	movs	r3, #2
	strb	r1, [sp, #8]
	mov	r1, sp
	strb	r3, [sp, #5]
	str	r2, [sp, #12]
	bl	st25tb_poller_cmd_execute
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	st25tb_poller_sync_write_block, .-st25tb_poller_sync_write_block
	.section	.text.st25tb_poller_sync_detect_type,"ax",%progbits
	.align	1
	.global	st25tb_poller_sync_detect_type
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_sync_detect_type, %function
st25tb_poller_sync_detect_type:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r1
	sub	sp, sp, #20
	mov	r4, r0
	cbnz	r0, .L27
.L29:
	mov	ip, #2
	.syntax unified
	sukima287:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	cmp	r1, #0
	beq	.L29
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	mov	r1, sp
	mov	r0, r4
	str	r5, [sp, #8]
	bl	st25tb_poller_cmd_execute
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	st25tb_poller_sync_detect_type, .-st25tb_poller_sync_detect_type
	.section	.text.st25tb_poller_sync_read,"ax",%progbits
	.align	1
	.global	st25tb_poller_sync_read
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_sync_read, %function
st25tb_poller_sync_read:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r1
	sub	sp, sp, #20
	mov	r4, r0
	cbnz	r0, .L31
.L33:
	mov	ip, #2
	.syntax unified
	sukima325:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	cmp	r1, #0
	beq	.L33
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	bl	furi_thread_get_current_id
	movs	r1, #11
	str	r0, [sp]
	mov	r0, r4
	str	r5, [sp, #8]
	bl	nfc_poller_alloc
	mov	r2, sp
	ldr	r1, .L34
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
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L35:
	.align	2
.L34:
	.word	nfc_scene_read_poller_callback_st25tb
	.size	st25tb_poller_sync_read, .-st25tb_poller_sync_read
	.section	.rodata.st25tb_poller_cmd_handlers,"a"
	.align	2
	.type	st25tb_poller_cmd_handlers, %object
	.size	st25tb_poller_cmd_handlers, 12
st25tb_poller_cmd_handlers:
	.word	st25tb_poller_detect_handler
	.word	st25tb_poller_read_block_handler
	.word	st25tb_poller_write_block_handler
