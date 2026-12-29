@ Main firmware build of lib/nfc/protocols/felica/felica_poller.c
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
	.file	"felica_poller.c"
	.text
	.section	.text.felica_poller_get_data,"ax",%progbits
	.align	1
	.global	felica_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_get_data, %function
felica_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #428]
	bx	lr
	.size	felica_poller_get_data, .-felica_poller_get_data
	.section	.text.felica_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_set_callback, %function
felica_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #464]
	str	r2, [r0, #472]
	bx	lr
	.size	felica_poller_set_callback, .-felica_poller_set_callback
	.section	.rodata.felica_poller_state_handler_select_system_idx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Select System Index %d\000"
.LC1:
	.ascii	"FelicaPoller\000"
	.section	.text.felica_poller_state_handler_select_system_idx,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_select_system_idx
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_select_system_idx, %function
felica_poller_state_handler_select_system_idx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldrb	r3, [r0, #469]	@ zero_extendqisi2
	ldr	r2, .L4
	ldr	r1, .L4+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r2, [r4, #428]
	ldrb	r1, [r4, #469]	@ zero_extendqisi2
	ldrb	r3, [r2]	@ zero_extendqisi2
	and	r3, r3, #15
	orr	r3, r3, r1, lsl #4
	strb	r3, [r2]
	movs	r3, #6
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L5:
	.align	2
.L4:
	.word	.LC0
	.word	.LC1
	.size	felica_poller_state_handler_select_system_idx, .-felica_poller_state_handler_select_system_idx
	.section	.rodata.felica_poller_state_handler_read_failed.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Read Fail\000"
	.section	.text.felica_poller_state_handler_read_failed,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_read_failed
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_read_failed, %function
felica_poller_state_handler_read_failed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r2, .L7
	ldr	r1, .L7+4
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
	add	r2, r4, #440
	ldm	r2, {r0, r1, r2}
	ldr	r3, [r4, #472]
	ldr	r5, [r4, #464]
	blx	r5
	ldr	r2, [r4, #428]
	ldrb	r3, [r2]	@ zero_extendqisi2
	and	r3, r3, #15
	strb	r3, [r2]
	movs	r0, #2
	pop	{r3, r4, r5, pc}
.L8:
	.align	2
.L7:
	.word	.LC2
	.word	.LC1
	.size	felica_poller_state_handler_read_failed, .-felica_poller_state_handler_read_failed
	.section	.rodata.felica_poller_state_handler_idle.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Idle\000"
	.section	.text.felica_poller_state_handler_idle,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_idle, %function
felica_poller_state_handler_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r2, .L10
	ldr	r1, .L10+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #428]
	bl	felica_reset
	movs	r3, #1
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L11:
	.align	2
.L10:
	.word	.LC3
	.word	.LC1
	.size	felica_poller_state_handler_idle, .-felica_poller_state_handler_idle
	.section	.rodata.felica_poller_state_handler_list_system.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"List System\000"
	.section	.text.felica_poller_state_handler_list_system,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_list_system
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_list_system, %function
felica_poller_state_handler_list_system:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r2, .L21
	ldr	r1, .L21+4
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
	add	r1, sp, #4
	mov	r0, r4
	bl	felica_poller_list_system_code
	ldr	r3, [sp, #4]
	ldrb	r1, [r3, #10]	@ zero_extendqisi2
	ldr	r3, [r4, #428]
	strb	r1, [r4, #470]
	mov	r5, r0
	ldr	r0, [r3, #524]
	bl	simple_array_init
	ldr	r7, [sp, #4]
	mov	r8, #0
	adds	r7, r7, #11
.L13:
	ldrb	r3, [r4, #470]	@ zero_extendqisi2
	uxtb	r6, r8
	cmp	r3, r6
	bhi	.L14
	cbnz	r5, .L15
	movs	r3, #3
.L20:
	strb	r3, [r4, #4]
.L16:
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L14:
	ldr	r3, [r4, #428]
	mov	r1, r6
	ldr	r0, [r3, #524]
	bl	simple_array_get
	add	r3, r7, r6, lsl #1
	ldrb	r2, [r7, r6, lsl #1]	@ zero_extendqisi2
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	strb	r6, [r0]
	orr	r3, r3, r2, lsl #8
	strh	r3, [r0, #2]	@ movhi
	add	r8, r8, #1
	b	.L13
.L15:
	cmp	r5, #8
	beq	.L16
	movs	r3, #0
	strb	r3, [r4, #452]
	strb	r5, [r4, #460]
	movs	r3, #10
	b	.L20
.L22:
	.align	2
.L21:
	.word	.LC4
	.word	.LC1
	.size	felica_poller_state_handler_list_system, .-felica_poller_state_handler_list_system
	.section	.rodata.felica_poller_state_handler_auth_internal.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Auth Internal\000"
	.section	.text.felica_poller_state_handler_auth_internal,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_auth_internal
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_auth_internal, %function
felica_poller_state_handler_auth_internal:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r2, .L34
	ldr	r1, .L34+4
	sub	sp, sp, #28
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r2, [r4, #428]
	add	r6, r4, #8
	add	r7, r4, #392
	mov	r3, r7
	add	r2, r2, #290
	addw	r1, r4, #409
	mov	r0, r6
	bl	felica_calculate_session_key
	ldr	r3, [r4, #428]
	ldrb	r2, [r3, #528]	@ zero_extendqisi2
	cmp	r2, #1
	beq	.L28
	cmp	r2, #2
	ite	eq
	moveq	r2, #8
	movne	r2, #9
.L24:
	strb	r2, [r4, #4]
	ldr	r2, .L34+8
	ldrh	r1, [r2]	@ unaligned
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	strb	r2, [sp, #14]
	add	r2, sp, #16
	strh	r1, [sp, #12]	@ unaligned
	str	r2, [sp]
	add	r3, r3, #290
	add	r2, sp, #12
	movs	r1, #1
	mov	r0, r4
	bl	felica_poller_write_blocks
	cmp	r0, #0
	bne	.L27
	ldr	r3, [sp, #16]
	ldrb	r2, [r3, #10]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L27
	ldrb	r3, [r3, #11]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L27
	movw	r3, #36994
	strh	r3, [sp, #12]	@ movhi
	movs	r3, #145
	strb	r3, [sp, #14]
	add	r3, sp, #20
	str	r3, [sp]
	add	r2, sp, #12
	movs	r3, #11
	movs	r1, #3
	mov	r0, r4
	bl	felica_poller_read_blocks
	cbnz	r0, .L27
	ldr	r3, [sp, #20]
	ldrb	r2, [r3, #10]	@ zero_extendqisi2
	cbnz	r2, .L27
	ldrb	r5, [r3, #11]	@ zero_extendqisi2
	cbnz	r5, .L27
	add	r1, r3, #13
	ldr	r2, [r4, #428]
	str	r1, [sp, #4]
	ldrb	r3, [r3, #12]	@ zero_extendqisi2
	str	r3, [sp]
	add	r2, r2, #290
	add	r3, sp, #12
	mov	r1, r7
	mov	r0, r6
	bl	felica_check_mac
	cbz	r0, .L27
	ldrb	r3, [r4, #425]	@ zero_extendqisi2
	ldr	r2, [sp, #20]
	orr	r3, r3, #1
	strb	r3, [r4, #425]
	ldr	r3, [r4, #428]
	add	r1, r2, #29
	strh	r5, [r3, #450]	@ movhi
	adds	r2, r2, #45
	add	r3, r3, #452
.L26:
	ldr	r0, [r1], #4	@ unaligned
	str	r0, [r3], #4	@ unaligned
	cmp	r1, r2
	bne	.L26
	movs	r3, #5
	strb	r3, [r4, #4]
.L27:
	movs	r0, #0
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L28:
	movs	r2, #6
	b	.L24
.L35:
	.align	2
.L34:
	.word	.LC5
	.word	.LC1
	.word	.LANCHOR0
	.size	felica_poller_state_handler_auth_internal, .-felica_poller_state_handler_auth_internal
	.section	.rodata.felica_poller_state_handler_read_success.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Read Success\000"
	.section	.text.felica_poller_state_handler_read_success,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_read_success
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_read_success, %function
felica_poller_state_handler_read_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r2, .L49
	ldr	r1, .L49+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r2, [r4, #425]	@ zero_extendqisi2
	ldr	r3, [r4, #428]
	tst	r2, #1
	beq	.L37
	lsls	r2, r2, #30
	bmi	.L38
.L37:
	ldrb	r1, [r3, #528]	@ zero_extendqisi2
	cmp	r1, #2
	bne	.L38
	ldrb	r2, [r3, #17]	@ zero_extendqisi2
	cbz	r2, .L40
	subs	r2, r2, #1
	strb	r2, [r3, #17]
.L40:
	ldr	r2, [r4, #428]
	strb	r1, [r4, #452]
	ldrb	r3, [r2]	@ zero_extendqisi2
	and	r3, r3, #15
	strb	r3, [r2]
	ldr	r5, [r4, #464]
	movs	r3, #0
	strb	r3, [r4, #460]
	ldr	r3, [r4, #472]
	add	r4, r4, #440
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L38:
	addw	r2, r4, #409
	add	r3, r3, #416
	addw	r1, r4, #425
.L41:
	ldr	r0, [r2], #4	@ unaligned
	str	r0, [r3], #4	@ unaligned
	cmp	r2, r1
	bne	.L41
	movs	r1, #1
	b	.L40
.L50:
	.align	2
.L49:
	.word	.LC7
	.word	.LC1
	.size	felica_poller_state_handler_read_success, .-felica_poller_state_handler_read_success
	.section	.rodata.felica_poller_state_handler_auth_external.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"Auth External\000"
	.section	.text.felica_poller_state_handler_auth_external,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_auth_external
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_auth_external, %function
felica_poller_state_handler_auth_external:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #60
	ldr	r2, .L63
	ldr	r1, .L63+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r2, [r4, #428]
	movs	r3, #1
	strb	r3, [r2, #488]
	add	r3, r2, #470
	str	r3, [sp, #4]
	add	r3, r2, #488
	str	r3, [sp]
	add	r1, r4, #392
	add	r3, r2, #452
	add	r0, r4, #8
	add	r2, r2, #290
	bl	felica_calculate_mac_write
	ldr	r3, [r4, #428]
	ldrh	r2, [r3, #452]	@ unaligned
	strh	r2, [r3, #478]	@ unaligned
	ldrb	r2, [r3, #454]	@ zero_extendqisi2
	strb	r2, [r3, #480]
	ldr	r3, [r4, #428]
	add	r6, sp, #24
	add	r2, r3, #488
	add	r7, r3, #504
.L52:
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	mov	r5, r6
	stmia	r5!, {r0, r1}
	adds	r2, r2, #8
	cmp	r2, r7
	mov	r6, r5
	bne	.L52
	add	r2, r3, #470
	add	r6, sp, #40
	add	r3, r3, #486
.L53:
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	mov	r5, r6
	stmia	r5!, {r0, r1}
	adds	r2, r2, #8
	cmp	r2, r3
	mov	r6, r5
	bne	.L53
	movw	r3, #37266
	strh	r3, [sp, #12]	@ movhi
	add	r3, sp, #16
	str	r3, [sp]
	add	r2, sp, #12
	add	r3, sp, #24
	movs	r1, #2
	mov	r0, r4
	bl	felica_poller_write_blocks
	cbnz	r0, .L56
	ldr	r3, [sp, #16]
	ldrb	r2, [r3, #10]	@ zero_extendqisi2
	cbnz	r2, .L56
	ldrb	r3, [r3, #11]	@ zero_extendqisi2
	cbnz	r3, .L56
	add	r3, sp, #20
	str	r3, [sp]
	add	r2, sp, #12
	movs	r3, #11
	movs	r1, #1
	mov	r0, r4
	bl	felica_poller_read_blocks
	cbnz	r0, .L56
	ldr	r3, [sp, #20]
	ldr	r2, [r4, #428]
	ldrb	r1, [r3, #10]	@ zero_extendqisi2
	cbnz	r1, .L56
	ldrb	r1, [r3, #11]	@ zero_extendqisi2
	cbnz	r1, .L56
	strh	r1, [r2, #486]	@ movhi
	add	r1, r3, #13
	add	r2, r2, #488
	adds	r3, r3, #29
.L55:
	ldr	r0, [r1], #4	@ unaligned
	str	r0, [r2], #4	@ unaligned
	cmp	r1, r3
	bne	.L55
	ldr	r3, [r4, #428]
	ldrb	r2, [r4, #425]	@ zero_extendqisi2
	ldrb	r3, [r3, #488]	@ zero_extendqisi2
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	bfi	r2, r3, #1, #1
	strb	r2, [r4, #425]
.L56:
	ldr	r3, [r4, #428]
	ldrb	r3, [r3, #528]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L58
	cmp	r3, #2
	ite	eq
	moveq	r3, #8
	movne	r3, #9
.L57:
	movs	r0, #0
	strb	r3, [r4, #4]
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L58:
	movs	r3, #6
	b	.L57
.L64:
	.align	2
.L63:
	.word	.LC8
	.word	.LC1
	.size	felica_poller_state_handler_auth_external, .-felica_poller_state_handler_auth_external
	.section	.rodata.felica_poller_state_handler_read_lite_blocks.str1.1,"aMS",%progbits,1
@ Furi log format
.LC9:
	.ascii	"Read Lite Blocks\000"
	.section	.text.felica_poller_state_handler_read_lite_blocks,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_read_lite_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_read_lite_blocks, %function
felica_poller_state_handler_read_lite_blocks:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L77
	ldr	r1, .L77+4
	sub	sp, sp, #20
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r2, [r4, #468]	@ zero_extendqisi2
	movs	r3, #0
	str	r3, [sp, #8]
	adds	r3, r2, #1
	uxtb	r3, r3
	cmp	r3, #15
	beq	.L72
	cmp	r3, #137
	beq	.L73
	cmp	r3, #147
	it	eq
	moveq	r3, #160
.L66:
	strb	r3, [r4, #468]
	add	r3, sp, #12
	strb	r2, [sp, #8]
	str	r3, [sp]
	movs	r1, #1
	movs	r3, #11
	add	r2, sp, #8
	mov	r0, r4
	bl	felica_poller_read_blocks
	mov	r1, r0
	cmp	r0, #0
	bne	.L67
	ldr	r3, [sp, #12]
	ldrb	r5, [r3, #10]	@ zero_extendqisi2
	ldr	r3, [r4, #428]
	add	r0, r3, #18
	ldrb	r3, [r3, #16]	@ zero_extendqisi2
	add	r3, r3, r3, lsl #3
	add	r2, r0, r3, lsl #1
	strb	r5, [r0, r3, lsl #1]
	ldr	r3, [sp, #12]
	ldrb	r3, [r3, #11]	@ zero_extendqisi2
	strb	r3, [r2, #1]
	ldr	r3, [sp, #12]
	adds	r0, r2, #2
	ldrb	r2, [r3, #10]	@ zero_extendqisi2
	cbnz	r2, .L68
	ldr	r1, [r4, #428]
	ldrb	r2, [r1, #17]	@ zero_extendqisi2
	adds	r2, r2, #1
	strb	r2, [r1, #17]
	add	r2, r3, #13
	adds	r3, r3, #29
.L69:
	ldr	r1, [r2], #4	@ unaligned
	str	r1, [r0], #4	@ unaligned
	cmp	r2, r3
	bne	.L69
.L70:
	ldr	r2, [r4, #428]
	ldrb	r3, [r2, #16]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #28
	strb	r3, [r2, #16]
	bne	.L71
	movs	r3, #9
.L76:
	strb	r3, [r4, #4]
.L71:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L72:
	movs	r3, #128
	b	.L66
.L73:
	movs	r3, #144
	b	.L66
.L68:
	movs	r2, #16
	bl	memset
	b	.L70
.L67:
	movs	r3, #0
	strb	r3, [r4, #452]
	strb	r0, [r4, #460]
	movs	r3, #10
	b	.L76
.L78:
	.align	2
.L77:
	.word	.LC9
	.word	.LC1
	.size	felica_poller_state_handler_read_lite_blocks, .-felica_poller_state_handler_read_lite_blocks
	.section	.rodata.felica_poller_state_handler_traverse_standard_system.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Traverse Standard System\000"
@ Furi log format
.LC11:
	.ascii	"Error %d at cursor %04X\000"
@ Furi log format
.LC12:
	.ascii	"Bad command resp length 0x%02X at curso"
	.ascii	"r 0x%04X\000"
@ Furi log format
.LC13:
	.ascii	"Traverse complete\000"
@ Furi log format
.LC14:
	.ascii	"Service %04X\000"
@ Furi log format
.LC15:
	.ascii	"Services found: %lu, Areas found: %lu\000"
	.section	.text.felica_poller_state_handler_traverse_standard_system,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_traverse_standard_system
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_traverse_standard_system, %function
felica_poller_state_handler_traverse_standard_system:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	movs	r4, #0
	ldr	r2, .L112
	ldr	r1, .L112+4
	mov	fp, r0
	movs	r0, #5
	bl	furi_log_print_format
	mov	r6, r4
	mov	r10, r4
	mov	r5, r4
	mov	r7, r4
	str	r4, [sp, #12]
	mov	r8, r4
.L98:
	add	r2, sp, #28
	uxth	r1, r4
	mov	r0, fp
	bl	felica_poller_list_service_by_cursor
	mov	r3, r0
	cmp	r0, #0
	beq	.L80
	ldr	r2, .L112+8
	str	r4, [sp]
.L111:
	ldr	r1, .L112+4
	movs	r0, #2
	bl	furi_log_print_format
.L81:
	ldr	r3, [fp, #428]
	ldrb	r1, [fp, #469]	@ zero_extendqisi2
	ldr	r0, [r3, #524]
	bl	simple_array_get
	mov	r4, r0
	cmp	r8, #0
	beq	.L99
	ldr	r0, [r0, #4]
	mov	r1, r8
	bl	simple_array_init
	movs	r1, #0
	ldr	r0, [r4, #4]
	bl	simple_array_get
	lsl	r2, r8, #2
	mov	r1, r7
	bl	memcpy
.L100:
	ldr	r0, [r4, #8]
	cmp	r5, #0
	beq	.L101
	mov	r1, r5
	bl	simple_array_init
	movs	r1, #0
	ldr	r0, [r4, #8]
	bl	simple_array_get
	movs	r2, #6
	muls	r2, r5, r2
	mov	r1, r6
	bl	memcpy
.L102:
	ldr	r0, [r4, #4]
	bl	simple_array_get_count
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	simple_array_get_count
	mov	r3, r5
	ldr	r2, .L112+12
	ldr	r1, .L112+4
	str	r0, [sp]
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r7
	bl	free
	mov	r0, r6
	bl	free
	movs	r3, #7
	movs	r0, #0
	strb	r3, [fp, #4]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L80:
	ldr	r3, [sp, #28]
	ldrb	r2, [r3]	@ zero_extendqisi2
	ldrh	r3, [r3, #10]	@ unaligned
	cmp	r2, #12
	beq	.L82
	cmp	r2, #14
	beq	.L83
	mov	r3, r2
	str	r4, [sp]
	ldr	r2, .L112+16
	b	.L111
.L82:
	movw	r2, #65535
	cmp	r3, r2
	bne	.L110
.L84:
	ldr	r2, .L112+20
	ldr	r1, .L112+4
	movs	r0, #5
	bl	furi_log_print_format
	b	.L81
.L83:
	movw	r2, #65535
	cmp	r3, r2
	beq	.L84
	cmp	r5, r10
	add	r2, r5, #1
	bcs	.L87
	movs	r1, #6
	mla	r1, r1, r5, r6
	mov	r9, r10
	mov	r5, r2
.L88:
	movs	r2, #0
	strh	r2, [r1, #4]	@ movhi
	strh	r3, [r1]	@ movhi
	strh	r8, [r1, #2]	@ movhi
	mov	r10, r9
.L93:
	adds	r4, r4, #1
	movw	r3, #65535
	cmp	r4, r3
	bne	.L98
	b	.L81
.L87:
	mov	r1, r10
	cmp	r1, #8
	it	cc
	movcc	r1, #8
	cmp	r10, r1, lsl #1
	lsl	r9, r1, #1
	bcc	.L89
.L91:
	bl	abort
.L89:
	ldr	r0, .L112+24
	cmp	r9, r0
	strd	r3, r2, [sp, #16]
	bhi	.L91
	movs	r0, #12
	muls	r1, r0, r1
	mov	r0, r6
	bl	realloc
	mov	r6, r0
	cmp	r0, #0
	beq	.L91
	ldr	r2, [sp, #20]
	ldr	r3, [sp, #16]
	movs	r1, #6
	mla	r1, r1, r5, r0
	mov	r5, r2
	b	.L88
.L110:
	ldr	r2, [sp, #12]
	cmp	r8, r2
	add	r2, r8, #1
	lsl	r9, r8, #2
	str	r2, [sp, #16]
	bcc	.L94
	ldr	r1, [sp, #12]
	str	r3, [sp, #20]
	cmp	r1, #8
	ldr	r3, [sp, #12]
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r2, r1, #1
	bcs	.L91
	cmp	r2, #1073741824
	str	r2, [sp, #12]
	bcs	.L91
	mov	r0, r7
	lsls	r1, r1, #3
	bl	realloc
	mov	r7, r0
	cmp	r0, #0
	beq	.L91
	ldrd	r8, r3, [sp, #16]
	add	r9, r9, r0
.L95:
	movs	r2, #0
	strb	r2, [r9, #3]
	and	r2, r3, #63
	strb	r2, [r9, #2]
	ldr	r1, .L112+4
	ldr	r2, .L112+28
	strh	r3, [r9]	@ movhi
	movs	r0, #5
	bl	furi_log_print_format
	cmp	r5, #0
	beq	.L93
	ldr	r3, [sp, #16]
	movs	r2, #6
	mla	r2, r2, r5, r6
	subs	r3, r3, #1
	strh	r3, [r2, #-2]	@ movhi
	b	.L93
.L94:
	ldr	r8, [sp, #16]
	add	r9, r9, r7
	b	.L95
.L99:
	ldr	r0, [r0, #4]
	bl	simple_array_reset
	b	.L100
.L101:
	bl	simple_array_reset
	b	.L102
.L113:
	.align	2
.L112:
	.word	.LC10
	.word	.LC1
	.word	.LC11
	.word	.LC15
	.word	.LC12
	.word	.LC13
	.word	715827882
	.word	.LC14
	.size	felica_poller_state_handler_traverse_standard_system, .-felica_poller_state_handler_traverse_standard_system
	.section	.rodata.felica_poller_state_handler_read_standard_blocks.str1.1,"aMS",%progbits,1
@ Furi log format
.LC16:
	.ascii	"Read Standard Blocks\000"
	.section	.text.felica_poller_state_handler_read_standard_blocks,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_read_standard_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_read_standard_blocks, %function
felica_poller_state_handler_read_standard_blocks:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #36
	ldr	r2, .L144
	ldr	r1, .L144+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5, #428]
	ldrb	r1, [r5, #469]	@ zero_extendqisi2
	ldr	r0, [r3, #524]
	bl	simple_array_get
	mov	r7, r0
	ldr	r0, [r0, #4]
	bl	simple_array_get_count
	movs	r4, #0
	str	r0, [sp, #16]
	mov	r10, r4
	mov	r6, r4
	str	r4, [sp, #12]
	mov	fp, r4
.L115:
	ldrd	r3, r2, [sp, #12]
	cmp	r3, r2
	bne	.L128
	ldrb	r3, [r5, #469]	@ zero_extendqisi2
	ldrb	r2, [r5, #470]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r5, #469]
	cmp	r2, r3
	ite	ne
	movne	r3, #3
	moveq	r3, #9
	b	.L143
.L128:
	ldr	r1, [sp, #12]
	ldr	r0, [r7, #4]
	bl	simple_array_get
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	lsls	r3, r3, #31
	mov	r9, r0
	bpl	.L116
	mov	r3, #0
	strb	r3, [sp, #24]
.L127:
	add	r2, sp, #28
	ldrh	r3, [r9]
	str	r2, [sp]
	movs	r1, #1
	add	r2, sp, #24
	mov	r0, r5
	bl	felica_poller_read_blocks
	cbz	r0, .L117
	movs	r3, #0
	strb	r3, [r5, #452]
	strb	r0, [r5, #460]
	movs	r3, #10
.L143:
	strb	r3, [r5, #4]
	cmp	fp, #0
	beq	.L130
	ldr	r0, [r7, #12]
	mov	r1, r6
	bl	simple_array_init
	movs	r1, #0
	ldr	r0, [r7, #12]
	bl	simple_array_get
	movs	r2, #22
	muls	r2, r6, r2
	mov	r1, r4
	bl	memcpy
.L130:
	mov	r0, r4
	bl	free
	movs	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L117:
	ldr	r8, [sp, #28]
	ldrb	r3, [r8, #10]	@ zero_extendqisi2
	cbnz	r3, .L116
	ldrb	r3, [r8, #11]	@ zero_extendqisi2
	cbnz	r3, .L116
	cmp	r6, r10
	add	r2, r6, #1
	bcs	.L120
	movs	r3, #22
	mla	r3, r3, r6, r4
	mov	r6, r2
.L121:
	movs	r2, #22
	movs	r1, #0
	mov	r0, r3
	bl	memset
	add	r2, r8, #13
	mov	r3, r0
	adds	r1, r0, #2
	add	r8, r8, #29
.L126:
	ldr	r0, [r2], #4	@ unaligned
	str	r0, [r1], #4	@ unaligned
	cmp	r2, r8
	bne	.L126
	ldrh	r2, [r9]
	strh	r2, [r3, #18]	@ movhi
	ldrb	r2, [sp, #24]	@ zero_extendqisi2
	strb	r2, [r3, #20]
	adds	r3, r2, #1
	uxtb	r3, r3
	cmp	r3, #255
	strb	r3, [sp, #24]
	mov	fp, #1
	bne	.L127
.L116:
	ldr	r3, [sp, #12]
	adds	r3, r3, #1
	str	r3, [sp, #12]
	b	.L115
.L120:
	mov	r3, r10
	cmp	r3, #8
	it	cc
	movcc	r3, #8
	cmp	r10, r3, lsl #1
	lsl	fp, r3, #1
	bcc	.L122
.L124:
	bl	abort
.L122:
	str	r2, [sp, #20]
	ldr	r2, .L144+8
	cmp	fp, r2
	bhi	.L124
	movs	r1, #44
	mov	r0, r4
	muls	r1, r3, r1
	bl	realloc
	mov	r4, r0
	cmp	r0, #0
	beq	.L124
	ldr	r2, [sp, #20]
	movs	r3, #22
	mla	r3, r3, r6, r0
	mov	r10, fp
	mov	r6, r2
	b	.L121
.L145:
	.align	2
.L144:
	.word	.LC16
	.word	.LC1
	.word	195225786
	.size	felica_poller_state_handler_read_standard_blocks, .-felica_poller_state_handler_read_standard_blocks
	.section	.text.felica_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_free, %function
felica_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #8
	bl	mbedtls_des3_free
	ldr	r0, [r4, #432]
	bl	bit_buffer_free
	ldr	r0, [r4, #436]
	bl	bit_buffer_free
	ldr	r0, [r4, #428]
	bl	felica_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	felica_poller_free, .-felica_poller_free
	.section	.text.felica_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_alloc, %function
felica_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, #476
	bl	malloc
	mov	r4, r0
	str	r5, [r0]
	mov	r0, #256
	bl	bit_buffer_alloc
	str	r0, [r4, #432]
	mov	r0, #256
	bl	bit_buffer_alloc
	movs	r2, #3
	str	r0, [r4, #436]
	movs	r1, #0
	ldr	r0, [r4]
	bl	nfc_config
	mov	r5, r4
	ldr	r0, [r4]
	movw	r1, #20000
	bl	nfc_set_guard_time_us
	ldr	r0, [r4]
	movw	r1, #10000
	bl	nfc_set_fdt_poll_fc
	ldr	r0, [r5], #8
	mov	r1, #1280
	bl	nfc_set_fdt_poll_poll_us
	mov	r0, r5
	bl	mbedtls_des3_init
	bl	felica_alloc
	add	r3, r4, #460
	str	r3, [r4, #456]
	movs	r3, #5
	strb	r3, [r4, #440]
	add	r3, r4, #452
	strd	r4, r3, [r4, #444]
	movs	r3, #0
	strb	r3, [r4, #469]
	strb	r3, [r4, #470]
	str	r0, [r4, #428]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	felica_poller_alloc, .-felica_poller_alloc
	.section	.text.felica_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_run, %function
felica_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #16
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L149
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r3, .L150
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #16
	@ sp needed
	bx	r3
.L149:
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	bx	lr
.L151:
	.align	2
.L150:
	.word	felica_poller_handler
	.size	felica_poller_run, .-felica_poller_run
	.section	.text.felica_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_detect, %function
felica_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L154
	ldr	r1, [r0, #428]
	bl	felica_poller_activate
	clz	r0, r0
	lsrs	r0, r0, #5
.L153:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L154:
	movs	r0, #0
	b	.L153
	.size	felica_poller_detect, .-felica_poller_detect
	.section	.rodata.felica_poller_state_handler_activate.str1.1,"aMS",%progbits,1
@ Furi log format
.LC17:
	.ascii	"Activate\000"
	.section	.text.felica_poller_state_handler_activate,"ax",%progbits
	.align	1
	.global	felica_poller_state_handler_activate
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_state_handler_activate, %function
felica_poller_state_handler_activate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r1, .L167
	ldr	r2, .L167+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, [r4, #428]
	mov	r0, r4
	bl	felica_poller_activate
	cbnz	r0, .L156
	ldr	r0, [r4, #428]
	movs	r1, #16
	add	r0, r0, #290
	bl	furi_hal_random_fill_buf
	ldr	r0, [r4, #428]
	bl	felica_get_workflow_type
	movs	r3, #3
	strb	r3, [r4, #452]
	add	r2, r4, #440
	add	r3, r4, #408
	str	r3, [r4, #460]
	ldm	r2, {r0, r1, r2}
	ldr	r3, [r4, #472]
	ldr	r5, [r4, #464]
	blx	r5
	ldr	r3, [r4, #428]
	ldrb	r3, [r3, #528]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L161
	cmp	r3, #2
	ite	eq
	moveq	r3, #8
	movne	r3, #9
.L157:
	strb	r3, [r4, #4]
	ldrb	r3, [r4, #408]	@ zero_extendqisi2
	cbnz	r3, .L159
	movs	r3, #4
.L166:
	strb	r3, [r4, #4]
.L159:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L161:
	movs	r3, #2
	b	.L157
.L156:
	cmp	r0, #8
	beq	.L159
	movs	r3, #0
	strb	r3, [r4, #452]
	strb	r0, [r4, #460]
	movs	r3, #10
	b	.L166
.L168:
	.align	2
.L167:
	.word	.LC1
	.word	.LC17
	.size	felica_poller_state_handler_activate, .-felica_poller_state_handler_activate
	.global	nfc_poller_felica
	.section	.rodata.nfc_poller_felica,"a"
	.align	2
	.type	nfc_poller_felica, %object
	.size	nfc_poller_felica, 24
nfc_poller_felica:
	.word	felica_poller_alloc
	.word	felica_poller_free
	.word	felica_poller_set_callback
	.word	felica_poller_run
	.word	felica_poller_detect
	.word	felica_poller_get_data
	.section	.rodata.felica_poller_handler,"a"
	.align	2
	.type	felica_poller_handler, %object
	.size	felica_poller_handler, 44
felica_poller_handler:
	.word	felica_poller_state_handler_idle
	.word	felica_poller_state_handler_activate
	.word	felica_poller_state_handler_list_system
	.word	felica_poller_state_handler_select_system_idx
	.word	felica_poller_state_handler_auth_internal
	.word	felica_poller_state_handler_auth_external
	.word	felica_poller_state_handler_traverse_standard_system
	.word	felica_poller_state_handler_read_standard_blocks
	.word	felica_poller_state_handler_read_lite_blocks
	.word	felica_poller_state_handler_read_success
	.word	felica_poller_state_handler_read_failed
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC6:
	.ascii	"\200\000\000"
