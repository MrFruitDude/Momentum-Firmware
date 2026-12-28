@ Main firmware build of applications/services/rpc/rpc_app.c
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
	.file	"rpc_app.c"
	.text
	.section	.rodata.rpc_system_app_send_state_response.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s\000"
.LC1:
	.ascii	"RpcSystemApp\000"
	.section	.text.rpc_system_app_send_state_response,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_send_state_response, %function
rpc_system_app_send_state_response:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r0, #544
	mov	r7, r1
	mov	r6, r2
	bl	malloc
	movs	r3, #58
	mov	r4, r0
	strh	r3, [r0, #16]	@ movhi
	strb	r7, [r0, #24]
	mov	r3, r6
	ldr	r2, .L2
	ldr	r1, .L2+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r5]
	mov	r1, r4
	bl	rpc_send
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L3:
	.align	2
.L2:
	.word	.LC0
	.word	.LC1
	.size	rpc_system_app_send_state_response, .-rpc_system_app_send_state_response
	.section	.rodata.rpc_system_app_get_error_process.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"GetError\000"
	.section	.text.rpc_system_app_get_error_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_get_error_process, %function
rpc_system_app_get_error_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r0, #544
	mov	r5, r1
	bl	malloc
	ldr	r3, [r6]
	str	r3, [r0]
	movs	r3, #64
	strh	r3, [r0, #16]	@ movhi
	ldr	r3, [r5, #12]
	str	r3, [r0, #24]
	ldr	r3, [r5, #16]
	str	r3, [r0, #28]
	mov	r4, r0
	ldr	r2, .L5
	ldr	r1, .L5+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r5]
	mov	r1, r4
	bl	rpc_send
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
.L6:
	.align	2
.L5:
	.word	.LC2
	.word	.LC1
	.size	rpc_system_app_get_error_process, .-rpc_system_app_get_error_process
	.section	.text.rpc_system_app_set_error_code.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_set_error_code.part.0, %function
rpc_system_app_set_error_code.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima84:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	rpc_system_app_set_error_code.part.0, .-rpc_system_app_set_error_code.part.0
	.thumb_set rpc_system_app_error_reset.part.0,rpc_system_app_set_error_code.part.0
	.thumb_set rpc_system_app_set_error_text.part.0,rpc_system_app_set_error_code.part.0
	.section	.rodata.rpc_system_app_send_error_response.constprop.0.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"%s: %s, id %lu, status: %d\000"
.LC4:
	.ascii	"APP_NOT_RUNNING\000"
	.section	.text.rpc_system_app_send_error_response.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_send_error_response.constprop.0, %function
rpc_system_app_send_error_response.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r3, r2
	movs	r6, #21
	ldr	r2, .L9
	str	r2, [sp]
	strd	r1, r6, [sp, #4]
	mov	r5, r0
	mov	r4, r1
	ldr	r2, .L9+4
	ldr	r1, .L9+8
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r5]
	mov	r2, r6
	mov	r1, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L10:
	.align	2
.L9:
	.word	.LC4
	.word	.LC3
	.word	.LC1
	.size	rpc_system_app_send_error_response.constprop.0, .-rpc_system_app_send_error_response.constprop.0
	.section	.rodata.rpc_system_app_send_started.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"SendStarted\000"
	.section	.text.rpc_system_app_send_started,"ax",%progbits
	.align	1
	.global	rpc_system_app_send_started
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_send_started, %function
rpc_system_app_send_started:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L12
	mov	ip, #2
	.syntax unified
	sukima136:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	pop	{r3, lr}
	ldr	r2, .L13
	movs	r1, #1
	b	rpc_system_app_send_state_response
.L14:
	.align	2
.L13:
	.word	.LC5
	.size	rpc_system_app_send_started, .-rpc_system_app_send_started
	.section	.rodata.rpc_system_app_send_exited.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"SendExit\000"
	.section	.text.rpc_system_app_send_exited,"ax",%progbits
	.align	1
	.global	rpc_system_app_send_exited
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_send_exited, %function
rpc_system_app_send_exited:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L16
	mov	ip, #2
	.syntax unified
	sukima164:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	pop	{r3, lr}
	ldr	r2, .L17
	movs	r1, #0
	b	rpc_system_app_send_state_response
.L18:
	.align	2
.L17:
	.word	.LC6
	.size	rpc_system_app_send_exited, .-rpc_system_app_send_exited
	.section	.rodata.rpc_system_app_confirm.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"AppConfirm: event %d last_id %lu status %d\000"
	.section	.text.rpc_system_app_confirm,"ax",%progbits
	.align	1
	.global	rpc_system_app_confirm
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_confirm, %function
rpc_system_app_confirm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L20
.L26:
	mov	ip, #2
	.syntax unified
	sukima193:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	ldr	r5, [r0, #20]
	cmp	r5, #0
	beq	.L26
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	subs	r2, r3, #2
	cmp	r2, #5
	bhi	.L26
	movs	r2, #0
	cmp	r1, r2
	ite	ne
	movne	r6, r2
	moveq	r6, #22
	str	r2, [r0, #20]
	strb	r2, [r0, #24]
	ldr	r1, .L27
	ldr	r2, .L27+4
	strd	r5, r6, [sp]
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	mov	r2, r6
	mov	r1, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L28:
	.align	2
.L27:
	.word	.LC1
	.word	.LC7
	.size	rpc_system_app_confirm, .-rpc_system_app_confirm
	.section	.text.rpc_system_app_set_callback,"ax",%progbits
	.align	1
	.global	rpc_system_app_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_set_callback, %function
rpc_system_app_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L30
	mov	ip, #2
	.syntax unified
	sukima246:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	strd	r1, r2, [r0, #4]
	pop	{r3, pc}
	.size	rpc_system_app_set_callback, .-rpc_system_app_set_callback
	.section	.text.rpc_system_app_set_error_code,"ax",%progbits
	.align	1
	.global	rpc_system_app_set_error_code
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_set_error_code, %function
rpc_system_app_set_error_code:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L32
	bl	rpc_system_app_set_error_code.part.0
.L32:
	str	r1, [r0, #12]
	pop	{r3, pc}
	.size	rpc_system_app_set_error_code, .-rpc_system_app_set_error_code
	.section	.text.rpc_system_app_set_error_text,"ax",%progbits
	.align	1
	.global	rpc_system_app_set_error_text
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_set_error_text, %function
rpc_system_app_set_error_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L34
	bl	rpc_system_app_set_error_text.part.0
.L34:
	ldr	r0, [r0, #16]
	cbz	r0, .L35
	bl	free
.L35:
	cbz	r4, .L36
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L36:
	str	r4, [r5, #16]
	pop	{r3, r4, r5, pc}
	.size	rpc_system_app_set_error_text, .-rpc_system_app_set_error_text
	.section	.text.rpc_system_app_error_reset,"ax",%progbits
	.align	1
	.global	rpc_system_app_error_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_error_reset, %function
rpc_system_app_error_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L44
	bl	rpc_system_app_error_reset.part.0
.L44:
	movs	r1, #0
	bl	rpc_system_app_set_error_code
	mov	r0, r4
	movs	r1, #0
	pop	{r4, lr}
	b	rpc_system_app_set_error_text
	.size	rpc_system_app_error_reset, .-rpc_system_app_error_reset
	.section	.rodata.rpc_system_app_data_exchange_process.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"DataExchange\000"
	.section	.text.rpc_system_app_data_exchange_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_data_exchange_process, %function
rpc_system_app_data_exchange_process:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, [r1, #4]
	ldr	r2, .L51
	sub	sp, sp, #20
	mov	r5, r0
	mov	r4, r1
	cbz	r3, .L46
	ldr	r1, .L51+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r2, #7
	ldr	r3, [r5, #24]
	strb	r2, [sp]
	movs	r2, #3
	strb	r2, [sp, #4]
	cbz	r3, .L47
	adds	r2, r3, #2
	ldrh	r3, [r3]
	str	r2, [sp, #8]
.L48:
	mov	r0, r4
	str	r3, [sp, #12]
	bl	rpc_system_app_error_reset
	ldr	r3, [r5]
	str	r3, [r4, #20]
	ldrb	r3, [sp]	@ zero_extendqisi2
	strb	r3, [r4, #24]
	mov	r0, sp
	ldrd	r3, r1, [r4, #4]
	blx	r3
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L47:
	str	r3, [sp, #8]
	b	.L48
.L46:
	ldr	r1, [r0]
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	rpc_system_app_send_error_response.constprop.0
.L52:
	.align	2
.L51:
	.word	.LC8
	.word	.LC1
	.size	rpc_system_app_data_exchange_process, .-rpc_system_app_data_exchange_process
	.section	.rodata.rpc_system_app_button_press_release.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"ButtonPressRelease\000"
	.section	.text.rpc_system_app_button_press_release,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_button_press_release, %function
rpc_system_app_button_press_release:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, [r1, #4]
	ldr	r2, .L60
	sub	sp, sp, #20
	mov	r5, r0
	mov	r4, r1
	cbz	r3, .L54
	ldr	r1, .L60+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #6
	strb	r3, [sp]
	ldrb	r3, [r5, #24]	@ zero_extendqisi2
	cbz	r3, .L55
	movs	r3, #1
	strb	r3, [sp, #4]
	add	r3, r5, #24
.L59:
	mov	r0, r4
	str	r3, [sp, #8]
	bl	rpc_system_app_error_reset
	ldr	r3, [r5]
	str	r3, [r4, #20]
	ldrb	r3, [sp]	@ zero_extendqisi2
	strb	r3, [r4, #24]
	mov	r0, sp
	ldrd	r3, r1, [r4, #4]
	blx	r3
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L55:
	movs	r3, #2
	strb	r3, [sp, #4]
	ldr	r3, [r5, #540]
	b	.L59
.L54:
	ldr	r1, [r0]
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	rpc_system_app_send_error_response.constprop.0
.L61:
	.align	2
.L60:
	.word	.LC9
	.word	.LC1
	.size	rpc_system_app_button_press_release, .-rpc_system_app_button_press_release
	.section	.rodata.rpc_system_app_button_release.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"ButtonRelease\000"
	.section	.text.rpc_system_app_button_release,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_button_release, %function
rpc_system_app_button_release:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, [r1, #4]
	ldr	r2, .L66
	sub	sp, sp, #20
	mov	r5, r0
	mov	r4, r1
	cbz	r3, .L63
	ldr	r1, .L66+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #5
	mov	r0, r4
	strb	r3, [sp]
	bl	rpc_system_app_error_reset
	ldr	r3, [r5]
	str	r3, [r4, #20]
	ldrb	r3, [sp]	@ zero_extendqisi2
	strb	r3, [r4, #24]
	mov	r0, sp
	ldrd	r3, r1, [r4, #4]
	blx	r3
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L63:
	ldr	r1, [r0]
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	rpc_system_app_send_error_response.constprop.0
.L67:
	.align	2
.L66:
	.word	.LC10
	.word	.LC1
	.size	rpc_system_app_button_release, .-rpc_system_app_button_release
	.section	.rodata.rpc_system_app_button_press.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"ButtonPress\000"
	.section	.text.rpc_system_app_button_press,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_button_press, %function
rpc_system_app_button_press:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, [r1, #4]
	ldr	r2, .L75
	sub	sp, sp, #20
	mov	r5, r0
	mov	r4, r1
	cbz	r3, .L69
	ldr	r1, .L75+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #4
	strb	r3, [sp]
	ldrb	r3, [r5, #24]	@ zero_extendqisi2
	cbz	r3, .L70
	movs	r3, #1
	strb	r3, [sp, #4]
	add	r3, r5, #24
.L74:
	mov	r0, r4
	str	r3, [sp, #8]
	bl	rpc_system_app_error_reset
	ldr	r3, [r5]
	str	r3, [r4, #20]
	ldrb	r3, [sp]	@ zero_extendqisi2
	strb	r3, [r4, #24]
	mov	r0, sp
	ldrd	r3, r1, [r4, #4]
	blx	r3
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L70:
	movs	r3, #2
	strb	r3, [sp, #4]
	ldr	r3, [r5, #540]
	b	.L74
.L69:
	ldr	r1, [r0]
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	rpc_system_app_send_error_response.constprop.0
.L76:
	.align	2
.L75:
	.word	.LC11
	.word	.LC1
	.size	rpc_system_app_button_press, .-rpc_system_app_button_press
	.section	.rodata.rpc_system_app_load_file.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"LoadFile: id %lu\000"
.LC13:
	.ascii	"LoadFile\000"
	.section	.text.rpc_system_app_load_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_load_file, %function
rpc_system_app_load_file:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r2, [r1, #4]
	ldr	r3, [r0]
	sub	sp, sp, #20
	mov	r5, r0
	mov	r4, r1
	cbz	r2, .L78
	ldr	r2, .L81
	ldr	r1, .L81+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #3
	strb	r3, [sp]
	movs	r3, #1
	strb	r3, [sp, #4]
	mov	r0, r4
	add	r3, r5, #24
	str	r3, [sp, #8]
	bl	rpc_system_app_error_reset
	ldr	r3, [r5]
	str	r3, [r4, #20]
	ldrb	r3, [sp]	@ zero_extendqisi2
	strb	r3, [r4, #24]
	mov	r0, sp
	ldrd	r3, r1, [r4, #4]
	blx	r3
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L78:
	ldr	r2, .L81+8
	mov	r1, r3
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	rpc_system_app_send_error_response.constprop.0
.L82:
	.align	2
.L81:
	.word	.LC12
	.word	.LC1
	.word	.LC13
	.size	rpc_system_app_load_file, .-rpc_system_app_load_file
	.section	.rodata.rpc_system_app_exit_request.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"ExitRequest: id %lu\000"
.LC15:
	.ascii	"ExitRequest\000"
	.section	.text.rpc_system_app_exit_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_exit_request, %function
rpc_system_app_exit_request:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r2, [r1, #4]
	ldr	r3, [r0]
	sub	sp, sp, #20
	mov	r5, r0
	mov	r4, r1
	cbz	r2, .L84
	ldr	r2, .L87
	ldr	r1, .L87+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #2
	mov	r0, r4
	strb	r3, [sp]
	bl	rpc_system_app_error_reset
	ldr	r3, [r5]
	str	r3, [r4, #20]
	ldrb	r3, [sp]	@ zero_extendqisi2
	strb	r3, [r4, #24]
	mov	r0, sp
	ldrd	r3, r1, [r4, #4]
	blx	r3
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L84:
	ldr	r2, .L87+8
	mov	r1, r3
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	rpc_system_app_send_error_response.constprop.0
.L88:
	.align	2
.L87:
	.word	.LC14
	.word	.LC1
	.word	.LC15
	.size	rpc_system_app_exit_request, .-rpc_system_app_exit_request
	.section	.rodata.rpc_system_app_lock_status_process.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"LockStatus\000"
.LC17:
	.ascii	"loader\000"
.LC18:
	.ascii	"LockStatus: response\000"
	.section	.text.rpc_system_app_lock_status_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_lock_status_process, %function
rpc_system_app_lock_status_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, .L90
	mov	r6, r0
	mov	r0, r1
	mov	r5, r1
	bl	rpc_system_app_error_reset
	mov	r1, r7
	ldr	r2, .L90+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, #544
	bl	malloc
	ldr	r3, [r6]
	ldr	r6, .L90+8
	str	r3, [r0]
	movs	r3, #18
	strh	r3, [r0, #16]	@ movhi
	mov	r4, r0
	mov	r0, r6
	bl	furi_record_open
	bl	loader_is_locked
	strb	r0, [r4, #24]
	mov	r0, r6
	bl	furi_record_close
	mov	r1, r7
	ldr	r2, .L90+12
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r5]
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L91:
	.align	2
.L90:
	.word	.LC1
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.size	rpc_system_app_lock_status_process, .-rpc_system_app_lock_status_process
	.section	.rodata.rpc_system_app_start_process.str1.1,"aMS",%progbits,1
.LC19:
	.ascii	"StartProcess: id %lu\000"
.LC20:
	.ascii	"RPC\000"
.LC21:
	.ascii	"RPC %08lX\000"
.LC22:
	.ascii	"StartProcess: response id %lu, result %d\000"
	.section	.text.rpc_system_app_start_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_start_process, %function
rpc_system_app_start_process:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r3, [r0]
	ldr	r2, .L106
	sub	sp, sp, #24
	mov	r5, r0
	mov	r6, r1
	movs	r0, #5
	ldr	r1, .L106+4
	bl	furi_log_print_format
	ldr	r0, .L106+8
	bl	furi_record_open
	ldr	r8, [r5, #24]
	mov	r7, r0
	cmp	r8, #0
	beq	.L96
	mov	r0, r6
	bl	rpc_system_app_error_reset
	ldr	r4, [r5, #28]
	cbz	r4, .L94
	ldr	r1, .L106+12
	mov	r0, r4
	bl	strcmp
	cbnz	r0, .L94
	ldr	r2, .L106+16
	mov	r3, r6
	movs	r1, #16
	add	r0, sp, #8
	bl	snprintf
	add	r4, sp, #8
.L94:
	mov	r2, r4
	movs	r3, #0
	mov	r1, r8
	mov	r0, r7
	bl	loader_start
	cmp	r0, #1
	mov	r4, r0
	beq	.L97
	cmp	r0, #2
	beq	.L96
	cmp	r0, #3
	beq	.L99
	cbz	r0, .L93
	mov	ip, #0
	.syntax unified
	sukima834:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L97:
	movs	r4, #17
.L93:
	ldr	r0, .L106+8
	bl	furi_record_close
	str	r4, [sp]
	ldr	r3, [r5]
	ldr	r2, .L106+20
	ldr	r1, .L106+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, [r5]
	ldr	r0, [r6]
	mov	r2, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	rpc_send_and_release_empty
.L99:
	movs	r4, #16
	b	.L93
.L96:
	movs	r4, #15
	b	.L93
.L107:
	.align	2
.L106:
	.word	.LC19
	.word	.LC1
	.word	.LC17
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.size	rpc_system_app_start_process, .-rpc_system_app_start_process
	.section	.text.rpc_system_app_exchange_data,"ax",%progbits
	.align	1
	.global	rpc_system_app_exchange_data
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_exchange_data, %function
rpc_system_app_exchange_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r6, r0
	cbnz	r0, .L109
	mov	ip, #2
	.syntax unified
	sukima894:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L109:
	mov	r0, #544
	bl	malloc
	movs	r3, #65
	mov	r4, r0
	strh	r3, [r0, #16]	@ movhi
	cbz	r7, .L110
	cbz	r5, .L110
	adds	r0, r5, #2
	bl	malloc
	mov	r2, r5
	str	r0, [r4, #24]
	mov	r1, r7
	strh	r5, [r0], #2	@ movhi
	bl	memcpy
.L111:
	ldr	r0, [r6]
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L110:
	movs	r3, #0
	str	r3, [r4, #24]
	b	.L111
	.size	rpc_system_app_exchange_data, .-rpc_system_app_exchange_data
	.section	.text.rpc_system_app_alloc,"ax",%progbits
	.align	1
	.global	rpc_system_app_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_alloc, %function
rpc_system_app_alloc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	movs	r0, #28
	bl	malloc
	movs	r3, #0
	mov	r5, r0
	str	r4, [r0]
	str	r3, [sp, #4]
	str	r0, [sp, #12]
	ldr	r3, .L119
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #16
	bl	rpc_add_handler
	ldr	r3, .L119+4
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #17
	bl	rpc_add_handler
	ldr	r3, .L119+8
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #47
	bl	rpc_add_handler
	ldr	r3, .L119+12
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #48
	bl	rpc_add_handler
	ldr	r3, .L119+16
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #49
	bl	rpc_add_handler
	ldr	r3, .L119+20
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #50
	bl	rpc_add_handler
	ldr	r3, .L119+24
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #75
	bl	rpc_add_handler
	ldr	r3, .L119+28
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #63
	bl	rpc_add_handler
	ldr	r3, .L119+32
	str	r3, [sp, #8]
	mov	r0, r4
	add	r2, sp, #4
	movs	r1, #65
	bl	rpc_add_handler
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L120:
	.align	2
.L119:
	.word	rpc_system_app_start_process
	.word	rpc_system_app_lock_status_process
	.word	rpc_system_app_exit_request
	.word	rpc_system_app_load_file
	.word	rpc_system_app_button_press
	.word	rpc_system_app_button_release
	.word	rpc_system_app_button_press_release
	.word	rpc_system_app_get_error_process
	.word	rpc_system_app_data_exchange_process
	.size	rpc_system_app_alloc, .-rpc_system_app_alloc
	.section	.text.rpc_system_app_free,"ax",%progbits
	.align	1
	.global	rpc_system_app_free
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_app_free, %function
rpc_system_app_free:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, [r0, #4]
	sub	sp, sp, #20
	mov	r4, r0
	cbz	r5, .L122
	movs	r1, #0
	movs	r2, #16
	mov	r0, sp
	bl	memset
	movs	r3, #1
	ldr	r1, [r4, #8]
	strb	r3, [sp]
	mov	r0, sp
	blx	r5
.L123:
	ldr	r3, [r4, #4]
	cbnz	r3, .L124
.L122:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	free
.L124:
	movs	r0, #1
	bl	furi_delay_tick
	b	.L123
	.size	rpc_system_app_free, .-rpc_system_app_free
