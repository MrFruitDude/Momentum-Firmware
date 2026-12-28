@ Main firmware build of lib/nfc/protocols/slix/slix_poller.c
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
	.file	"slix_poller.c"
	.text
	.section	.text.slix_poller_get_data,"ax",%progbits
	.align	1
	.global	slix_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_get_data, %function
slix_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	slix_poller_get_data, .-slix_poller_get_data
	.section	.text.slix_poller_handler_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_handler_error, %function
slix_poller_handler_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r5, #0
	ldrb	r3, [r0, #13]	@ zero_extendqisi2
	strb	r5, [r0, #36]
	mov	r4, r0
	add	r2, r0, #44
	strb	r3, [r0, #28]
	ldrd	r6, r3, [r0, #56]
	ldm	r2, {r0, r1, r2}
	blx	r6
	strb	r5, [r4, #12]
	pop	{r4, r5, r6, pc}
	.size	slix_poller_handler_error, .-slix_poller_handler_error
	.section	.text.slix_poller_handler_ready,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_handler_ready, %function
slix_poller_handler_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	push	{r4}
	strb	r3, [r0, #36]
	ldrd	r4, r3, [r0, #56]
	adds	r0, r0, #44
	mov	ip, r4
	ldm	r0, {r0, r1, r2}
	ldr	r4, [sp], #4
	bx	ip
	.size	slix_poller_handler_ready, .-slix_poller_handler_ready
	.section	.text.slix_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_set_callback, %function
slix_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #56]
	bx	lr
	.size	slix_poller_set_callback, .-slix_poller_set_callback
	.section	.text.slix_poller_handler_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_handler_idle, %function
slix_poller_handler_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #8]
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r5, [r3]
	bl	iso15693_3_poller_get_data
	mov	r1, r0
	mov	r0, r5
	bl	iso15693_3_copy
	ldr	r0, [r4, #8]
	bl	slix_get_type
	cmp	r0, #3
	ittet	hi
	movhi	r3, #3
	strbhi	r3, [r4, #13]
	movls	r3, #1
	movhi	r3, #6
	strb	r0, [r4, #4]
	strb	r3, [r4, #12]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	slix_poller_handler_idle, .-slix_poller_handler_idle
	.section	.rodata.slix_poller_handler_privacy_unlock.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Trying to disable privacy mode with password: %08lX"
	.ascii	"\000"
.LC1:
	.ascii	"SlixPoller\000"
.LC2:
	.ascii	"Privacy mode disabled\000"
	.section	.text.slix_poller_handler_privacy_unlock,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_handler_privacy_unlock, %function
slix_poller_handler_privacy_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r3, #6
	movs	r7, #1
	strb	r3, [r0, #12]
	strb	r7, [r0, #36]
	add	r2, r0, #44
	ldrd	r5, r3, [r0, #56]
	mov	r4, r0
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	mov	r6, r0
	cbz	r3, .L10
	ldr	r8, [r4, #28]
	ldr	r2, .L16
	ldr	r1, .L16+4
	mov	r3, r8
	movs	r0, #4
	bl	furi_log_print_format
	add	r1, r4, #14
	mov	r0, r4
	bl	slix_poller_get_random_number
	strb	r0, [r4, #13]
	cbnz	r0, .L10
	ldrh	r3, [r4, #14]
	mov	r2, r8
	movs	r1, #2
	mov	r0, r4
	bl	slix_poller_set_password
	mov	r5, r0
	strb	r0, [r4, #13]
	cbnz	r0, .L12
	ldr	r2, .L16+8
	ldr	r1, .L16+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r4, #8]
	str	r8, [r3, #48]
	strb	r7, [r4, #16]
	strb	r5, [r4, #12]
.L11:
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L12:
	mov	r6, r7
.L10:
	mov	r3, #262
	strh	r3, [r4, #12]	@ movhi
	movs	r0, #100
	bl	furi_delay_ms
	b	.L11
.L17:
	.align	2
.L16:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	slix_poller_handler_privacy_unlock, .-slix_poller_handler_privacy_unlock
	.section	.text.slix_poller_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_free, %function
slix_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	slix_free
	ldr	r0, [r4, #20]
	bl	bit_buffer_free
	ldr	r0, [r4, #24]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	slix_poller_free, .-slix_poller_free
	.section	.text.slix_poller_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_alloc, %function
slix_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #64
	bl	malloc
	str	r5, [r0]
	mov	r4, r0
	bl	slix_alloc
	str	r0, [r4, #8]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #20]
	movs	r0, #64
	bl	bit_buffer_alloc
	add	r3, r4, #28
	str	r3, [r4, #40]
	movs	r3, #10
	strb	r3, [r4, #44]
	add	r3, r4, #36
	str	r0, [r4, #24]
	strd	r4, r3, [r4, #48]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	slix_poller_alloc, .-slix_poller_alloc
	.section	.text.slix_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_run, %function
slix_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #16
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L21
	ldrb	r2, [r0, #12]	@ zero_extendqisi2
	ldr	r3, .L23
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #16
	@ sp needed
	bx	r3
.L21:
	cbnz	r3, .L22
	movs	r3, #4
	strb	r3, [r0, #12]
	add	sp, sp, #16
	@ sp needed
	b	slix_poller_handler_privacy_unlock
.L22:
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	bx	lr
.L24:
	.align	2
.L23:
	.word	slix_poller_state_handler
	.size	slix_poller_run, .-slix_poller_run
	.section	.text.slix_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_detect, %function
slix_poller_detect:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldr	r3, [r3, #8]
	ldr	r0, [r4]
	ldr	r6, [r3]
	mov	r5, r2
	bl	iso15693_3_poller_get_data
	mov	r1, r0
	mov	r0, r6
	bl	iso15693_3_copy
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L27
	ldr	r0, [r4, #8]
	bl	slix_get_type
	cmp	r0, #3
	ite	hi
	movhi	r0, #0
	movls	r0, #1
.L26:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L27:
	movs	r0, #0
	b	.L26
	.size	slix_poller_detect, .-slix_poller_detect
	.section	.rodata.slix_poller_handler_check_privacy_password.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Trying to check privacy password: %08lX\000"
.LC4:
	.ascii	"Found privacy password\000"
	.section	.text.slix_poller_handler_check_privacy_password,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_handler_check_privacy_password, %function
slix_poller_handler_check_privacy_password:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r1, #4
	mov	r4, r0
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	bl	slix_type_has_features
	cbnz	r0, .L29
.L31:
	movs	r3, #5
	strb	r3, [r4, #12]
	movs	r5, #0
.L30:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L29:
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L31
	movs	r6, #1
	strb	r6, [r4, #36]
	add	r2, r4, #44
	ldrd	r5, r3, [r4, #56]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L32
	ldr	r7, [r4, #28]
	ldr	r2, .L38
	ldr	r1, .L38+4
	mov	r3, r7
	movs	r0, #4
	bl	furi_log_print_format
	add	r1, r4, #14
	mov	r0, r4
	bl	slix_poller_get_random_number
	strb	r0, [r4, #13]
	cbz	r0, .L33
.L32:
	movs	r3, #5
	strb	r3, [r4, #12]
	b	.L30
.L33:
	ldrh	r3, [r4, #14]
	mov	r2, r7
	movs	r1, #2
	mov	r0, r4
	bl	slix_poller_set_password
	strb	r0, [r4, #13]
	cbnz	r0, .L34
	ldr	r2, .L38+8
	ldr	r1, .L38+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r4, #8]
	str	r7, [r3, #48]
	strb	r6, [r4, #16]
	b	.L32
.L34:
	mov	r5, r6
	b	.L30
.L39:
	.align	2
.L38:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.size	slix_poller_handler_check_privacy_password, .-slix_poller_handler_check_privacy_password
	.section	.text.slix_poller_handler_read_signature,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_handler_read_signature, %function
slix_poller_handler_read_signature:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #32
	mov	r4, r0
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	bl	slix_type_has_features
	cbz	r0, .L41
	ldr	r1, [r4, #8]
	mov	r0, r4
	adds	r1, r1, #8
	bl	slix_poller_read_signature
	strb	r0, [r4, #13]
	cbnz	r0, .L43
.L41:
	movs	r3, #3
.L42:
	strb	r3, [r4, #12]
	movs	r0, #0
	pop	{r4, pc}
.L43:
	movs	r3, #6
	b	.L42
	.size	slix_poller_handler_read_signature, .-slix_poller_handler_read_signature
	.section	.text.slix_poller_handler_get_nxp_sys_info,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_handler_get_nxp_sys_info, %function
slix_poller_handler_get_nxp_sys_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #128
	mov	r4, r0
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	bl	slix_type_has_features
	cbz	r0, .L48
	ldr	r1, [r4, #8]
	mov	r0, r4
	adds	r1, r1, #4
	bl	slix_poller_get_nxp_system_info
	strb	r0, [r4, #13]
	cbnz	r0, .L50
.L48:
	movs	r3, #2
.L49:
	strb	r3, [r4, #12]
	movs	r0, #0
	pop	{r4, pc}
.L50:
	movs	r3, #6
	b	.L49
	.size	slix_poller_handler_get_nxp_sys_info, .-slix_poller_handler_get_nxp_sys_info
	.global	nfc_poller_slix
	.section	.rodata.nfc_poller_slix,"a"
	.align	2
	.type	nfc_poller_slix, %object
	.size	nfc_poller_slix, 24
nfc_poller_slix:
	.word	slix_poller_alloc
	.word	slix_poller_free
	.word	slix_poller_set_callback
	.word	slix_poller_run
	.word	slix_poller_detect
	.word	slix_poller_get_data
	.section	.rodata.slix_poller_state_handler,"a"
	.align	2
	.type	slix_poller_state_handler, %object
	.size	slix_poller_state_handler, 28
slix_poller_state_handler:
	.word	slix_poller_handler_idle
	.word	slix_poller_handler_get_nxp_sys_info
	.word	slix_poller_handler_read_signature
	.word	slix_poller_handler_check_privacy_password
	.word	slix_poller_handler_privacy_unlock
	.word	slix_poller_handler_ready
	.word	slix_poller_handler_error
