@ Main firmware build of applications/services/expansion/expansion.c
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
	.file	"expansion.c"
	.text
	.section	.text.expansion_control_handler_connection_established,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control_handler_connection_established, %function
expansion_control_handler_connection_established:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	subs	r3, r3, #2
	cmp	r3, #1
	itt	ls
	movls	r3, #3
	strbls	r3, [r0, #16]
	bx	lr
	.size	expansion_control_handler_connection_established, .-expansion_control_handler_connection_established
	.section	.text.expansion_control_handler_is_connected,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control_handler_is_connected, %function
expansion_control_handler_is_connected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	ldr	r2, [r1]
	subs	r1, r3, #3
	rsbs	r3, r1, #0
	adcs	r3, r3, r1
	strb	r3, [r2]
	bx	lr
	.size	expansion_control_handler_is_connected, .-expansion_control_handler_is_connected
	.section	.text.expansion_detect_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_detect_callback, %function
expansion_detect_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #4
	movs	r2, #0
	add	r1, sp, r3
	ldr	r0, [r0, #4]
	str	r2, [sp, #12]
	strd	r2, r2, [sp, #4]
	strb	r3, [sp, #4]
	bl	furi_message_queue_put
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	expansion_detect_callback, .-expansion_detect_callback
	.section	.text.expansion_control,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control, %function
expansion_control:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L14
	sub	sp, sp, #20
	mov	r4, r0
.L9:
	ldr	r0, [r4, #4]
	mov	r2, #-1
	add	r1, sp, #4
	bl	furi_message_queue_get
	cbz	r0, .L6
.L13:
	mov	ip, #2
	.syntax unified
	sukima75:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	cmp	r3, #7
	bhi	.L13
	mov	r0, r4
	ldr	r3, [r5, r3, lsl #2]
	add	r1, sp, #8
	blx	r3
	ldr	r0, [sp, #12]
	cmp	r0, #0
	beq	.L9
	movs	r1, #1
	bl	furi_event_flag_set
	b	.L9
.L15:
	.align	2
.L14:
	.word	expansion_control_handlers
	.size	expansion_control, .-expansion_control
	.section	.rodata.expansion_control_handler_set_listen_serial.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Listen serial changed to %s\000"
.LC1:
	.ascii	"ExpansionSrv\000"
	.section	.text.expansion_control_handler_set_listen_serial,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control_handler_set_listen_serial, %function
expansion_control_handler_set_listen_serial:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	ldrb	r2, [r1]	@ zero_extendqisi2
	mov	r4, r0
	mov	r5, r1
	cbz	r3, .L17
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	cmp	r0, r2
	beq	.L16
	subs	r2, r3, #2
	cmp	r2, #1
	bhi	.L19
	ldr	r0, [r4, #12]
	bl	expansion_worker_stop
	ldr	r0, [r4, #12]
	bl	expansion_worker_free
.L17:
	movs	r3, #1
	strb	r3, [r4, #16]
	ldrb	r0, [r5]	@ zero_extendqisi2
	strb	r0, [r4, #8]
	mov	r2, r4
	ldr	r1, .L23
	bl	furi_hal_serial_control_set_expansion_callback
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	ldr	r3, .L23+4
	ldr	r1, .L23+8
	ldr	r3, [r3, r2, lsl #2]
	ldr	r2, .L23+12
	pop	{r4, r5, r6, lr}
	movs	r0, #5
	b	furi_log_print_format
.L19:
	cmp	r3, #1
	bne	.L17
	movs	r2, #0
	mov	r1, r2
	bl	furi_hal_serial_control_set_expansion_callback
	b	.L17
.L16:
	pop	{r4, r5, r6, pc}
.L24:
	.align	2
.L23:
	.word	expansion_detect_callback
	.word	expansion_uart_names
	.word	.LC1
	.word	.LC0
	.size	expansion_control_handler_set_listen_serial, .-expansion_control_handler_set_listen_serial
	.section	.text.expansion_storage_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_storage_callback, %function
expansion_storage_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	mov	r4, r1
	cbnz	r3, .L25
	strd	r3, r3, [sp, #4]
	str	r3, [sp, #12]
	ldr	r0, [r4, #4]
	movs	r3, #3
	mov	r2, #-1
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	furi_message_queue_put
	cbz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima198:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	expansion_storage_callback, .-expansion_storage_callback
	.section	.text.expansion_control_handler_module_disconnected,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control_handler_module_disconnected, %function
expansion_control_handler_module_disconnected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	subs	r3, r3, #2
	cmp	r3, #1
	mov	r4, r0
	bhi	.L31
	movs	r3, #1
	strb	r3, [r0, #16]
	ldr	r0, [r0, #12]
	bl	expansion_worker_free
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	ldr	r1, .L33
	mov	r2, r4
	pop	{r4, lr}
	b	furi_hal_serial_control_set_expansion_callback
.L31:
	pop	{r4, pc}
.L34:
	.align	2
.L33:
	.word	expansion_detect_callback
	.size	expansion_control_handler_module_disconnected, .-expansion_control_handler_module_disconnected
	.section	.text.expansion_control_handler_module_connected,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control_handler_module_connected, %function
expansion_control_handler_module_connected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r4, r0
	bne	.L35
	movs	r2, #0
	mov	r1, r2
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	bl	furi_hal_serial_control_set_expansion_callback
	movs	r3, #2
	strb	r3, [r4, #16]
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	bl	expansion_worker_alloc
	mov	r2, r4
	str	r0, [r4, #12]
	ldr	r1, .L37
	bl	expansion_worker_set_callback
	ldr	r0, [r4, #12]
	pop	{r4, lr}
	b	expansion_worker_start
.L35:
	pop	{r4, pc}
.L38:
	.align	2
.L37:
	.word	expansion_worker_callback
	.size	expansion_control_handler_module_connected, .-expansion_control_handler_module_connected
	.section	.rodata.expansion_control_handler_enable.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Detection enabled on %s\000"
	.section	.text.expansion_control_handler_enable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control_handler_enable, %function
expansion_control_handler_enable:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L39
	add	r0, sp, #4
	bl	expansion_settings_load
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	cmp	r0, #1
	bhi	.L39
	movs	r3, #1
	ldr	r1, .L42
	strb	r3, [r4, #16]
	strb	r0, [r4, #8]
	mov	r2, r4
	bl	furi_hal_serial_control_set_expansion_callback
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	ldr	r3, .L42+4
	ldr	r1, .L42+8
	ldr	r3, [r3, r2, lsl #2]
	ldr	r2, .L42+12
	movs	r0, #5
	bl	furi_log_print_format
.L39:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L43:
	.align	2
.L42:
	.word	expansion_detect_callback
	.word	expansion_uart_names
	.word	.LC1
	.word	.LC2
	.size	expansion_control_handler_enable, .-expansion_control_handler_enable
	.section	.rodata.expansion_control_handler_disable.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Detection disabled\000"
	.section	.text.expansion_control_handler_disable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control_handler_disable, %function
expansion_control_handler_disable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r3, .L44
	subs	r3, r3, #2
	cmp	r3, #1
	bhi	.L46
	ldr	r0, [r0, #12]
	bl	expansion_worker_stop
	ldr	r0, [r4, #12]
	bl	expansion_worker_free
.L47:
	movs	r3, #0
	strb	r3, [r4, #16]
	pop	{r4, lr}
	ldr	r2, .L48
	ldr	r1, .L48+4
	movs	r0, #5
	b	furi_log_print_format
.L46:
	movs	r2, #0
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	mov	r1, r2
	bl	furi_hal_serial_control_set_expansion_callback
	b	.L47
.L44:
	pop	{r4, pc}
.L49:
	.align	2
.L48:
	.word	.LC3
	.word	.LC1
	.size	expansion_control_handler_disable, .-expansion_control_handler_disable
	.section	.text.expansion_control_handler_reload_settings,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_control_handler_reload_settings, %function
expansion_control_handler_reload_settings:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	mov	r0, sp
	bl	expansion_settings_load
	ldrb	r3, [sp]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L51
	movs	r2, #0
	add	r1, sp, #4
	mov	r0, r4
	str	r2, [sp, #4]
	strb	r3, [sp, #4]
	bl	expansion_control_handler_set_listen_serial
.L50:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L51:
	movs	r1, #0
	mov	r0, r4
	bl	expansion_control_handler_disable
	b	.L50
	.size	expansion_control_handler_reload_settings, .-expansion_control_handler_reload_settings
	.section	.text.expansion_worker_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_callback, %function
expansion_worker_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	cbz	r1, .L54
	cmp	r1, #1
	beq	.L55
.L56:
	ldr	r0, [r4, #4]
	mov	r2, #-1
	add	r1, sp, #4
	bl	furi_message_queue_put
	cbz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima447:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	movs	r3, #5
	strb	r3, [sp, #4]
	str	r1, [sp, #12]
	b	.L56
.L55:
	movs	r3, #6
	strb	r3, [sp, #4]
	bl	furi_event_flag_alloc
	str	r0, [sp, #12]
	b	.L56
.L53:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	expansion_worker_callback, .-expansion_worker_callback
	.section	.text.expansion_enable,"ax",%progbits
	.align	1
	.global	expansion_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_enable, %function
expansion_enable:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #20
	cbnz	r0, .L59
	mov	ip, #2
	.syntax unified
	sukima486:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	movs	r4, #0
	strd	r4, r4, [sp, #4]
	str	r4, [sp, #12]
	bl	furi_event_flag_alloc
	add	r1, sp, #4
	str	r0, [sp, #12]
	mov	r2, #-1
	ldr	r0, [r5, #4]
	bl	furi_message_queue_put
	mov	r3, #-1
	mov	r2, r4
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	expansion_enable, .-expansion_enable
	.section	.rodata.expansion_on_system_start.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"expansion\000"
.LC5:
	.ascii	"storage\000"
@ Furi log format
.LC6:
	.ascii	"SD Card not ready, skipping settings\000"
	.section	.text.expansion_on_system_start,"ax",%progbits
	.align	1
	.global	expansion_on_system_start
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_on_system_start, %function
expansion_on_system_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #20
	bl	malloc
	movs	r1, #12
	mov	r4, r0
	movs	r0, #8
	bl	furi_message_queue_alloc
	ldr	r2, .L62
	str	r0, [r4, #4]
	mov	r3, r4
	mov	r1, #768
	ldr	r0, .L62+4
	bl	furi_thread_alloc_ex
	mov	r1, r4
	str	r0, [r4]
	ldr	r0, .L62+8
	bl	furi_record_create
	ldr	r0, [r4]
	bl	furi_thread_start
	ldr	r0, .L62+12
	bl	furi_record_open
	mov	r5, r0
	bl	storage_get_pubsub
	ldr	r1, .L62+16
	mov	r2, r4
	bl	furi_pubsub_subscribe
	mov	r0, r5
	bl	storage_sd_status
	cbz	r0, .L61
	pop	{r3, r4, r5, lr}
	ldr	r2, .L62+20
	ldr	r1, .L62+4
	movs	r0, #5
	b	furi_log_print_format
.L61:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	expansion_enable
.L63:
	.align	2
.L62:
	.word	expansion_control
	.word	.LC1
	.word	.LC4
	.word	.LC5
	.word	expansion_storage_callback
	.word	.LC6
	.size	expansion_on_system_start, .-expansion_on_system_start
	.section	.text.expansion_disable,"ax",%progbits
	.align	1
	.global	expansion_disable
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_disable, %function
expansion_disable:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L65
	mov	ip, #2
	.syntax unified
	sukima590:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	movs	r4, #0
	movs	r6, #1
	strd	r4, r4, [sp, #4]
	str	r4, [sp, #12]
	strb	r6, [sp, #4]
	bl	furi_event_flag_alloc
	add	r1, sp, #4
	str	r0, [sp, #12]
	mov	r2, #-1
	ldr	r0, [r5, #4]
	bl	furi_message_queue_put
	mov	r3, #-1
	mov	r2, r4
	mov	r1, r6
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	expansion_disable, .-expansion_disable
	.section	.text.expansion_is_connected,"ax",%progbits
	.align	1
	.global	expansion_is_connected
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_is_connected, %function
expansion_is_connected:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	cbnz	r0, .L67
	mov	ip, #2
	.syntax unified
	sukima632:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L67:
	movs	r3, #7
	strb	r3, [sp, #4]
	add	r3, sp, #3
	str	r3, [sp, #8]
	bl	furi_event_flag_alloc
	add	r1, sp, #4
	str	r0, [sp, #12]
	mov	r2, #-1
	ldr	r0, [r4, #4]
	bl	furi_message_queue_put
	mov	r3, #-1
	movs	r2, #0
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	expansion_is_connected, .-expansion_is_connected
	.section	.text.expansion_set_listen_serial,"ax",%progbits
	.align	1
	.global	expansion_set_listen_serial
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_set_listen_serial, %function
expansion_set_listen_serial:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #20
	cbnz	r0, .L69
.L71:
	mov	ip, #2
	.syntax unified
	sukima678:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	cmp	r1, #1
	bhi	.L71
	movs	r4, #0
	movs	r3, #2
	strd	r4, r4, [sp, #4]
	str	r4, [sp, #12]
	strb	r3, [sp, #4]
	strb	r1, [sp, #8]
	bl	furi_event_flag_alloc
	add	r1, sp, #4
	str	r0, [sp, #12]
	mov	r2, #-1
	ldr	r0, [r5, #4]
	bl	furi_message_queue_put
	mov	r3, #-1
	mov	r2, r4
	movs	r1, #1
	ldr	r0, [sp, #12]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #12]
	bl	furi_event_flag_free
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	expansion_set_listen_serial, .-expansion_set_listen_serial
	.section	.rodata.expansion_control_handlers,"a"
	.align	2
	.type	expansion_control_handlers, %object
	.size	expansion_control_handlers, 32
expansion_control_handlers:
	.word	expansion_control_handler_enable
	.word	expansion_control_handler_disable
	.word	expansion_control_handler_set_listen_serial
	.word	expansion_control_handler_reload_settings
	.word	expansion_control_handler_module_connected
	.word	expansion_control_handler_module_disconnected
	.word	expansion_control_handler_connection_established
	.word	expansion_control_handler_is_connected
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"USART\000"
.LC8:
	.ascii	"LPUART\000"
	.section	.rodata.expansion_uart_names,"a"
	.align	2
	.type	expansion_uart_names, %object
	.size	expansion_uart_names, 8
expansion_uart_names:
	.word	.LC7
	.word	.LC8
