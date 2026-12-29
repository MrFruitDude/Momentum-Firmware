@ Main firmware build of lib/nfc/protocols/mf_ultralight/mf_ultralight_poller_sync.c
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
	.file	"mf_ultralight_poller_sync.c"
	.text
	.section	.text.mf_ultralight_poller_read_page_handler,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_page_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_page_handler, %function
mf_ultralight_poller_read_page_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	ldrb	r1, [r1, #16]	@ zero_extendqisi2
	b	mf_ultralight_poller_read_page
	.size	mf_ultralight_poller_read_page_handler, .-mf_ultralight_poller_read_page_handler
	.section	.text.mf_ultralight_poller_write_page_handler,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_write_page_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_write_page_handler, %function
mf_ultralight_poller_write_page_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	ldrb	r1, [r1, #4]	@ zero_extendqisi2
	b	mf_ultralight_poller_write_page
	.size	mf_ultralight_poller_write_page_handler, .-mf_ultralight_poller_write_page_handler
	.section	.text.mf_ultralight_poller_read_version_handler,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_version_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_version_handler, %function
mf_ultralight_poller_read_version_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	mf_ultralight_poller_read_version
	.size	mf_ultralight_poller_read_version_handler, .-mf_ultralight_poller_read_version_handler
	.section	.text.mf_ultralight_poller_read_signature_handler,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_signature_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_signature_handler, %function
mf_ultralight_poller_read_signature_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	mf_ultralight_poller_read_signature
	.size	mf_ultralight_poller_read_signature_handler, .-mf_ultralight_poller_read_signature_handler
	.section	.text.mf_ultralight_poller_read_counter_handler,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_counter_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_counter_handler, %function
mf_ultralight_poller_read_counter_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	ldrb	r1, [r1, #4]	@ zero_extendqisi2
	b	mf_ultralight_poller_read_counter
	.size	mf_ultralight_poller_read_counter_handler, .-mf_ultralight_poller_read_counter_handler
	.section	.text.mf_ultralight_poller_read_tearing_flag_handler,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_read_tearing_flag_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_tearing_flag_handler, %function
mf_ultralight_poller_read_tearing_flag_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	ldrb	r1, [r1, #1]	@ zero_extendqisi2
	b	mf_ultralight_poller_read_tearing_flag
	.size	mf_ultralight_poller_read_tearing_flag_handler, .-mf_ultralight_poller_read_tearing_flag_handler
	.section	.text.mf_ultralight_poller_cmd_execute,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_cmd_execute, %function
mf_ultralight_poller_cmd_execute:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	furi_thread_get_current_id
	movs	r1, #6
	str	r0, [r4, #4]
	mov	r0, r5
	bl	nfc_poller_alloc
	mov	r2, r4
	ldr	r1, .L8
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
.L9:
	.align	2
.L8:
	.word	mf_ultralight_poller_cmd_callback
	.size	mf_ultralight_poller_cmd_execute, .-mf_ultralight_poller_cmd_execute
	.section	.text.mf_ultralight_poller_cmd_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_cmd_callback, %function
mf_ultralight_poller_cmd_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r2
	ldrb	r2, [r1]	@ zero_extendqisi2
	add	r3, sp, #8
	cmp	r2, #1
	stmdb	r3, {r0, r1}
	bne	.L11
	mov	r1, r4
	ldr	r3, .L14
	ldrb	r2, [r1], #12	@ zero_extendqisi2
	ldr	r3, [r3, r2, lsl #2]
	blx	r3
.L13:
	strb	r0, [r4, #8]
.L12:
	ldr	r0, [r4, #4]
	movs	r1, #1
	bl	furi_thread_flags_set
	movs	r0, #2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L11:
	cmp	r2, #0
	bne	.L12
	ldr	r3, [r1, #4]
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	mf_ultralight_process_error
	b	.L13
.L15:
	.align	2
.L14:
	.word	mf_ultralight_poller_cmd_handlers
	.size	mf_ultralight_poller_cmd_callback, .-mf_ultralight_poller_cmd_callback
	.section	.text.mf_ultralight_poller_read_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_read_callback, %function
mf_ultralight_poller_read_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r0, r1
	bne	.L17
	ldr	r5, [r4, #12]
	bl	mf_ultralight_poller_get_data
	mov	r1, r0
	mov	r0, r5
	bl	mf_ultralight_copy
	movs	r0, #0
.L18:
	strb	r0, [r4, #8]
	movs	r1, #1
	ldr	r0, [r4, #4]
	bl	furi_thread_flags_set
	movs	r0, #2
	b	.L25
.L17:
	cmp	r3, #5
	bne	.L19
	ldr	r3, [r1]
	ldrb	r0, [r3, #60]	@ zero_extendqisi2
	bl	mf_ultralight_process_error
	b	.L18
.L19:
	cmp	r3, #1
	bne	.L21
	ldr	r1, [r4, #44]
	ldr	r2, [r2, #4]
	cbz	r1, .L22
	mov	r3, r1
	add	r5, r1, #24
.L23:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r4, r2
	stmia	r4!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, r5
	mov	r2, r4
	bne	.L23
.L21:
	movs	r0, #0
.L25:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L22:
	strb	r3, [r2, #23]
	ldr	r3, [r0, #16]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L21
	strb	r1, [r2, #23]
	adds	r0, r0, #24
	movs	r2, #16
	bl	memset
	b	.L21
	.size	mf_ultralight_poller_read_callback, .-mf_ultralight_poller_read_callback
	.section	.text.mf_ultralight_poller_sync_read_page,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_sync_read_page
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_sync_read_page, %function
mf_ultralight_poller_sync_read_page:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #48
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L28
.L31:
	mov	ip, #2
	.syntax unified
	sukima256:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	cmp	r2, #0
	beq	.L31
	movs	r2, #48
	movs	r1, #0
	mov	r0, sp
	bl	memset
	mov	r1, sp
	mov	r0, r5
	strb	r6, [sp, #28]
	bl	mf_ultralight_poller_cmd_execute
	mov	r3, r0
	cbnz	r0, .L30
	ldr	r0, [sp, #12]
	str	r0, [r4]	@ unaligned
.L30:
	mov	r0, r3
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mf_ultralight_poller_sync_read_page, .-mf_ultralight_poller_sync_read_page
	.section	.text.mf_ultralight_poller_sync_write_page,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_sync_write_page
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_sync_write_page, %function
mf_ultralight_poller_sync_write_page:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #48
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L33
.L35:
	mov	ip, #2
	.syntax unified
	sukima304:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r2, #0
	beq	.L35
	movs	r2, #48
	movs	r1, #0
	mov	r0, sp
	bl	memset
	ldr	r0, [r5]	@ unaligned
	str	r0, [sp, #12]
	movs	r3, #1
	mov	r1, sp
	mov	r0, r4
	strb	r3, [sp]
	strb	r6, [sp, #16]
	bl	mf_ultralight_poller_cmd_execute
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mf_ultralight_poller_sync_write_page, .-mf_ultralight_poller_sync_write_page
	.section	.text.mf_ultralight_poller_sync_read_version,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_sync_read_version
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_sync_read_version, %function
mf_ultralight_poller_sync_read_version:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r1
	sub	sp, sp, #52
	mov	r5, r0
	cbnz	r0, .L37
.L40:
	mov	ip, #2
	.syntax unified
	sukima346:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	cmp	r1, #0
	beq	.L40
	movs	r2, #48
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #2
	mov	r1, sp
	mov	r0, r5
	strb	r3, [sp]
	bl	mf_ultralight_poller_cmd_execute
	mov	r3, r0
	cbnz	r0, .L39
	add	r2, sp, #12
	ldmia	r2!, {r0, r1}
	str	r0, [r4]	@ unaligned
	str	r1, [r4, #4]	@ unaligned
.L39:
	mov	r0, r3
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, pc}
	.size	mf_ultralight_poller_sync_read_version, .-mf_ultralight_poller_sync_read_version
	.section	.text.mf_ultralight_poller_sync_read_signature,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_sync_read_signature
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_sync_read_signature, %function
mf_ultralight_poller_sync_read_signature:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	sub	sp, sp, #48
	mov	r5, r0
	cbnz	r0, .L42
.L47:
	mov	ip, #2
	.syntax unified
	sukima396:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	cmp	r1, #0
	beq	.L47
	movs	r2, #48
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #3
	mov	r0, r5
	mov	r1, sp
	strb	r3, [sp]
	bl	mf_ultralight_poller_cmd_execute
	mov	r5, r0
	cbnz	r0, .L44
	mov	r3, r4
	add	r6, sp, #12
	add	r4, sp, #44
.L45:
	mov	r2, r6
	ldmia	r2!, {r0, r1}
	cmp	r2, r4
	str	r0, [r3]	@ unaligned
	str	r1, [r3, #4]	@ unaligned
	mov	r6, r2
	add	r3, r3, #8
	bne	.L45
.L44:
	mov	r0, r5
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mf_ultralight_poller_sync_read_signature, .-mf_ultralight_poller_sync_read_signature
	.section	.text.mf_ultralight_poller_sync_read_counter,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_sync_read_counter
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_sync_read_counter, %function
mf_ultralight_poller_sync_read_counter:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #48
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L49
.L52:
	mov	ip, #2
	.syntax unified
	sukima456:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	cmp	r2, #0
	beq	.L52
	movs	r1, #0
	movs	r2, #48
	mov	r0, sp
	bl	memset
	movs	r3, #4
	mov	r1, sp
	mov	r0, r5
	strb	r3, [sp]
	strb	r6, [sp, #16]
	bl	mf_ultralight_poller_cmd_execute
	cbnz	r0, .L51
	ldr	r3, [sp, #12]
	str	r3, [r4]
.L51:
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mf_ultralight_poller_sync_read_counter, .-mf_ultralight_poller_sync_read_counter
	.section	.text.mf_ultralight_poller_sync_read_tearing_flag,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_sync_read_tearing_flag
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_sync_read_tearing_flag, %function
mf_ultralight_poller_sync_read_tearing_flag:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #48
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L54
.L57:
	mov	ip, #2
	.syntax unified
	sukima504:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	cmp	r2, #0
	beq	.L57
	movs	r1, #0
	movs	r2, #48
	mov	r0, sp
	bl	memset
	movs	r3, #5
	mov	r1, sp
	mov	r0, r5
	strb	r3, [sp]
	strb	r6, [sp, #13]
	bl	mf_ultralight_poller_cmd_execute
	cbnz	r0, .L56
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	strb	r3, [r4]
.L56:
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mf_ultralight_poller_sync_read_tearing_flag, .-mf_ultralight_poller_sync_read_tearing_flag
	.section	.text.mf_ultralight_poller_sync_read_card,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_sync_read_card
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_sync_read_card, %function
mf_ultralight_poller_sync_read_card:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	sub	sp, sp, #48
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L59
.L62:
	mov	ip, #2
	.syntax unified
	sukima552:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	cmp	r1, #0
	beq	.L62
	movs	r2, #48
	movs	r1, #0
	mov	r0, sp
	bl	memset
	bl	furi_thread_get_current_id
	str	r0, [sp, #4]
	bl	mf_ultralight_alloc
	movs	r1, #6
	str	r0, [sp, #12]
	mov	r0, r5
	str	r6, [sp, #44]
	bl	nfc_poller_alloc
	ldr	r1, .L63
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
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cbnz	r3, .L61
	ldr	r1, [sp, #12]
	mov	r0, r4
	bl	mf_ultralight_copy
.L61:
	ldr	r0, [sp, #12]
	bl	mf_ultralight_free
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
.L64:
	.align	2
.L63:
	.word	mf_ultralight_poller_read_callback
	.size	mf_ultralight_poller_sync_read_card, .-mf_ultralight_poller_sync_read_card
	.section	.rodata.mf_ultralight_poller_cmd_handlers,"a"
	.align	2
	.type	mf_ultralight_poller_cmd_handlers, %object
	.size	mf_ultralight_poller_cmd_handlers, 24
mf_ultralight_poller_cmd_handlers:
	.word	mf_ultralight_poller_read_page_handler
	.word	mf_ultralight_poller_write_page_handler
	.word	mf_ultralight_poller_read_version_handler
	.word	mf_ultralight_poller_read_signature_handler
	.word	mf_ultralight_poller_read_counter_handler
	.word	mf_ultralight_poller_read_tearing_flag_handler
