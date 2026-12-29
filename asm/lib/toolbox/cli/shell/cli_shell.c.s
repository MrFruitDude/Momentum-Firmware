@ Main firmware build of lib/toolbox/cli/shell/cli_shell.c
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
	.file	"cli_shell.c"
	.text
	.section	.text.CliCommandDict_next,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	CliCommandDict_next, %function
CliCommandDict_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r0, #12]
	str	r3, [r0, #8]
	ldr	r3, [r3]
	str	r3, [r0, #12]
.L2:
	ldr	r2, [r0, #12]
	cbz	r2, .L4
.L1:
	pop	{r4, pc}
.L4:
	ldr	r1, [r0, #4]
	ldr	r3, [r0]
	ldr	r4, [r1]
	adds	r3, r3, #1
	cmp	r4, r3
	str	r3, [r0]
	bls	.L1
	ldr	r1, [r1, #8]
	ldr	r3, [r1, r3, lsl #2]
	strd	r2, r3, [r0, #8]
	b	.L2
	.size	CliCommandDict_next, .-CliCommandDict_next
	.section	.text.cli_shell_process_parser_result,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_process_parser_result, %function
cli_shell_process_parser_result:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	str	r1, [sp, #4]
	uxtb	r1, r1
	cbz	r1, .L6
	ldrb	r5, [sp, #6]	@ zero_extendqisi2
	ldrb	r7, [sp, #5]	@ zero_extendqisi2
	strb	r7, [sp, #12]
	strb	r5, [sp, #13]
	cbz	r5, .L6
	ldr	r8, .L25
	add	r4, r0, #48
	add	r10, r8, #8
.L13:
	ldr	r9, [r8], #4
	ldr	r1, [r4, #4]!
	mov	r6, r9
	mov	fp, #0
.L8:
	ldr	r3, [r9, #4]
	cmp	r3, fp
	bhi	.L11
	ldr	r3, [r9]
	cbnz	r3, .L12
.L14:
	cmp	r8, r10
	bne	.L13
	b	.L6
.L11:
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	cmp	r3, r7
	beq	.L9
.L10:
	add	fp, fp, #1
	adds	r6, r6, #8
	b	.L8
.L9:
	ldrb	r3, [r6, #9]	@ zero_extendqisi2
	cmp	r3, r5
	bne	.L10
	strb	r7, [sp, #12]
	strb	r5, [sp, #13]
	ldr	r3, [r6, #12]
	ldr	r0, [sp, #12]
	str	r1, [sp]
	blx	r3
	ldr	r1, [sp]
	cmp	r0, #0
	beq	.L10
.L6:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L12:
	strb	r7, [sp, #12]
	strb	r5, [sp, #13]
	ldr	r0, [sp, #12]
	blx	r3
	cmp	r0, #0
	beq	.L14
	b	.L6
.L26:
	.align	2
.L25:
	.word	component_key_combo_sets
	.size	cli_shell_process_parser_result, .-cli_shell_process_parser_result
	.section	.text.cli_command_exit,"ax",%progbits
	.align	1
	.global	cli_command_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_exit, %function
cli_command_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r2
	ldr	r0, [r2, #56]
	bl	cli_shell_line_set_about_to_exit
	ldr	r0, [r4, #28]
	pop	{r4, lr}
	b	furi_event_loop_stop
	.size	cli_command_exit, .-cli_command_exit
	.section	.text.cli_command_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_thread, %function
cli_command_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0]
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	lsls	r3, r3, #29
	mov	r4, r0
	bmi	.L29
	ldr	r0, [r0, #4]
	bl	pipe_install_as_stdio
.L29:
	ldr	r3, [r4]
	ldrd	r0, r1, [r4, #4]
	ldrd	r2, r5, [r3]
	blx	r5
	ldr	r3, .L30
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L31:
	.align	2
.L30:
	.word	_impure_ptr
	.size	cli_command_thread, .-cli_command_thread
	.section	.text.cli_shell_install_pipe,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_install_pipe, %function
cli_shell_install_pipe:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	pipe_install_as_stdio
	ldr	r1, [r4, #28]
	ldr	r0, [r4, #8]
	bl	pipe_attach_to_event_loop
	ldr	r0, [r4, #8]
	mov	r1, r4
	bl	pipe_set_callback_context
	ldr	r0, [r4, #8]
	ldr	r1, .L33
	movs	r2, #0
	bl	pipe_set_data_arrived_callback
	ldr	r0, [r4, #8]
	ldr	r1, .L33+4
	pop	{r4, lr}
	movs	r2, #0
	b	pipe_set_broken_callback
.L34:
	.align	2
.L33:
	.word	cli_shell_data_available
	.word	cli_shell_pipe_broken
	.size	cli_shell_install_pipe, .-cli_shell_install_pipe
	.section	.text.cli_shell_data_available,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_data_available, %function
cli_shell_data_available:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r0, #10
	mov	r4, r1
	ldr	r5, [r1, #36]
	bl	furi_ms_to_ticks
	mov	r1, r0
	mov	r0, r5
	bl	furi_event_loop_timer_start
	bl	getchar
	uxtb	r1, r0
	ldr	r0, [r4, #32]
	bl	cli_ansi_parser_feed
	strb	r0, [sp, #4]
	ubfx	r3, r0, #8, #8
	ubfx	r0, r0, #16, #8
	strb	r0, [sp, #6]
	strb	r3, [sp, #5]
	ldr	r1, [sp, #4]
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	cli_shell_process_parser_result
	.size	cli_shell_data_available, .-cli_shell_data_available
	.section	.text.cli_shell_timer_expired,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_timer_expired, %function
cli_shell_timer_expired:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #32]
	bl	cli_ansi_parser_feed_timeout
	ubfx	r3, r0, #8, #8
	strb	r3, [sp, #5]
	ubfx	r3, r0, #16, #8
	strb	r0, [sp, #4]
	strb	r3, [sp, #6]
	ldr	r1, [sp, #4]
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	cli_shell_process_parser_result
	.size	cli_shell_timer_expired, .-cli_shell_timer_expired
	.section	.rodata.cli_command_reload_external.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"OK!\000"
	.section	.text.cli_command_reload_external,"ax",%progbits
	.align	1
	.global	cli_command_reload_external
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_reload_external, %function
cli_command_reload_external:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r2, #16]
	push	{r3, lr}
	cbnz	r1, .L38
	mov	ip, #2
	.syntax unified
	sukima287:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	ldr	r0, [r2, #12]
	bl	cli_registry_reload_external_commands
	pop	{r3, lr}
	ldr	r0, .L39
	b	printf
.L40:
	.align	2
.L39:
	.word	.LC0
	.size	cli_command_reload_external, .-cli_command_reload_external
	.section	.text.cli_shell_pipe_broken,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_pipe_broken, %function
cli_shell_pipe_broken:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	bl	pipe_bytes_available
	cbnz	r0, .L41
	ldr	r0, [r4, #28]
	pop	{r4, lr}
	b	furi_event_loop_stop
.L41:
	pop	{r4, pc}
	.size	cli_shell_pipe_broken, .-cli_shell_pipe_broken
	.section	.text.cli_shell_storage_internal_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_storage_internal_event, %function
cli_shell_storage_internal_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, lr}
	mov	r2, r3
	mov	r4, r1
	movs	r1, #1
	bl	furi_event_flag_wait
	lsls	r3, r0, #30
	bpl	.L44
	ldr	r0, [r4, #12]
	pop	{r4, lr}
	b	cli_registry_remove_external_commands
.L44:
	ands	ip, r0, #1
	beq	.L45
	ldrd	r0, r1, [r4, #12]
	pop	{r4, lr}
	b	cli_registry_reload_external_commands
.L45:
	.syntax unified
	sukima360:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	cli_shell_storage_internal_event, .-cli_shell_storage_internal_event
	.section	.text.cli_shell_detach_pipe.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_detach_pipe.isra.0, %function
cli_shell_detach_pipe.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	pipe_detach_from_event_loop
	movs	r1, #0
	mov	r0, r1
	bl	furi_thread_set_stdin_callback
	movs	r1, #0
	pop	{r3, lr}
	mov	r0, r1
	b	furi_thread_set_stdout_callback
	.size	cli_shell_detach_pipe.isra.0, .-cli_shell_detach_pipe.isra.0
	.section	.rodata.cli_shell_thread.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"help\000"
.LC2:
	.ascii	"?\000"
.LC3:
	.ascii	"exit\000"
.LC4:
	.ascii	"reload_ext_cmds\000"
.LC5:
	.ascii	"storage\000"
@ Furi log format
.LC6:
	.ascii	"Started\000"
.LC7:
	.ascii	"CliShell\000"
@ Furi log format
.LC8:
	.ascii	"Stopped\000"
	.section	.text.cli_shell_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_thread, %function
cli_shell_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	movs	r5, #10
.L49:
	movs	r0, #10
	bl	furi_delay_ms
	ldr	r0, [r4, #8]
	bl	pipe_state
	cmp	r0, #1
	beq	.L48
	subs	r5, r5, #1
	bne	.L49
	str	r4, [sp]
	ldr	r3, .L58
	ldr	r1, .L58+4
	ldr	r0, [r4, #12]
	movs	r2, #9
	bl	cli_registry_add_command
	str	r4, [sp]
	ldr	r3, .L58
	ldr	r1, .L58+8
	ldr	r0, [r4, #12]
	movs	r2, #9
	bl	cli_registry_add_command
	str	r4, [sp]
	ldr	r3, .L58+12
	ldr	r1, .L58+16
	ldr	r0, [r4, #12]
	movs	r2, #9
	bl	cli_registry_add_command
	ldr	r3, [r4, #16]
	cbz	r3, .L50
	str	r4, [sp]
	ldr	r1, .L58+20
	ldr	r0, [r4, #12]
	ldr	r3, .L58+24
	movs	r2, #8
	bl	cli_registry_add_command
	ldrd	r0, r1, [r4, #12]
	bl	cli_registry_reload_external_commands
.L50:
	mov	r0, r4
	bl	cli_shell_line_alloc
	mov	r1, r4
	mov	r2, r0
	str	r0, [r4, #56]
	ldr	r0, [r4, #12]
	bl	cli_shell_completions_alloc
	str	r0, [r4, #52]
	bl	cli_ansi_parser_alloc
	str	r0, [r4, #32]
	bl	furi_event_loop_alloc
	ldr	r1, .L58+28
	str	r0, [r4, #28]
	mov	r3, r4
	movs	r2, #0
	bl	furi_event_loop_timer_alloc
	str	r0, [r4, #36]
	bl	furi_event_flag_alloc
	str	r0, [r4, #48]
	str	r4, [sp]
	ldr	r3, .L58+32
	mov	r1, r0
	movs	r2, #1
	ldr	r0, [r4, #28]
	bl	furi_event_loop_subscribe_event_flag
	ldr	r0, .L58+36
	bl	furi_record_open
	str	r0, [r4, #40]
	bl	storage_get_pubsub
	ldr	r1, .L58+40
	mov	r2, r4
	bl	furi_pubsub_subscribe
	str	r0, [r4, #44]
	mov	r0, r4
	bl	cli_shell_install_pipe
	ldr	r2, .L58+44
	ldr	r1, .L58+48
	movs	r0, #5
	bl	furi_log_print_format
	ldrd	r3, r0, [r4]
	blx	r3
	ldr	r0, [r4, #56]
	bl	cli_shell_line_prompt
	ldr	r0, [r4, #28]
	bl	furi_event_loop_run
	ldr	r2, .L58+52
	ldr	r1, .L58+48
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #40]
	bl	storage_get_pubsub
	ldr	r1, [r4, #44]
	bl	furi_pubsub_unsubscribe
	ldr	r0, .L58+36
	bl	furi_record_close
	ldr	r1, [r4, #48]
	ldr	r0, [r4, #28]
	bl	furi_event_loop_unsubscribe
	ldr	r0, [r4, #48]
	bl	furi_event_flag_free
	ldr	r0, [r4, #52]
	bl	cli_shell_completions_free
	ldr	r0, [r4, #56]
	bl	cli_shell_line_free
	ldr	r0, [r4, #8]
	bl	cli_shell_detach_pipe.isra.0
	ldr	r0, [r4, #36]
	bl	furi_event_loop_timer_free
	ldr	r0, [r4, #28]
	bl	furi_event_loop_free
	ldr	r0, [r4, #32]
	bl	cli_ansi_parser_free
.L48:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L59:
	.align	2
.L58:
	.word	cli_command_help
	.word	.LC1
	.word	.LC2
	.word	cli_command_exit
	.word	.LC3
	.word	.LC4
	.word	cli_command_reload_external
	.word	cli_shell_timer_expired
	.word	cli_shell_storage_internal_event
	.word	.LC5
	.word	cli_shell_storage_event
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	cli_shell_thread, .-cli_shell_thread
	.section	.text.cli_shell_signal_storage_event.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_signal_storage_event.isra.0, %function
cli_shell_signal_storage_event.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_event_flag_set
	cmp	r0, #0
	bge	.L60
	mov	ip, #2
	.syntax unified
	sukima552:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	pop	{r3, pc}
	.size	cli_shell_signal_storage_event.isra.0, .-cli_shell_signal_storage_event.isra.0
	.section	.text.cli_shell_storage_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_storage_event, %function
cli_shell_storage_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0]	@ zero_extendqisi2
	mov	r3, r1
	cbnz	r2, .L63
	movs	r1, #1
.L65:
	ldr	r0, [r3, #48]
	b	cli_shell_signal_storage_event.isra.0
.L63:
	cmp	r2, #1
	bne	.L62
	movs	r1, #2
	b	.L65
.L62:
	bx	lr
	.size	cli_shell_storage_event, .-cli_shell_storage_event
	.section	.text.CliCommandDict_it,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	CliCommandDict_it, %function
CliCommandDict_it:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	add	r2, r1, #12
	str	r2, [r0, #4]
	ldr	r2, [r1, #20]
	push	{r4, lr}
	ldr	r4, [r2]
	movs	r3, #0
	strd	r3, r4, [r0, #8]
	str	r3, [r0]
.L67:
	ldr	r3, [r0, #12]
	cbz	r3, .L69
.L66:
	pop	{r4, pc}
.L69:
	ldr	r3, [r0]
	ldr	r4, [r1, #12]
	adds	r3, r3, #1
	cmp	r4, r3
	str	r3, [r0]
	bls	.L66
	ldr	r3, [r2, r3, lsl #2]
	str	r3, [r0, #12]
	b	.L67
	.size	CliCommandDict_it, .-CliCommandDict_it
	.section	.rodata.cli_command_help.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Available commands:\015\012\033[32m\000"
.LC10:
	.ascii	"%-30s\000"
.LC11:
	.ascii	"\015\000"
.LC12:
	.ascii	"\033[0m\015\012If you added a new external command "
	.ascii	"and can't see it above, run `reload_ext_cmds`\000"
.LC13:
	.ascii	"\033[0m\015\012Find out more: https://docs.flipper."
	.ascii	"net/development/cli\000"
	.section	.text.cli_command_help,"ax",%progbits
	.align	1
	.global	cli_command_help
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_help, %function
cli_command_help:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, [r2, #12]
	ldr	r0, .L79
	ldr	r8, .L79+12
	ldr	r9, .L79+16
	ldr	r10, .L79+20
	mov	r4, r2
	bl	printf
	mov	r0, r6
	bl	cli_registry_lock
	mov	r0, r6
	bl	cli_registry_get_commands
	ldr	r7, [r0]
	mov	r1, r0
	mov	r0, sp
	bl	CliCommandDict_it
	movs	r5, #0
.L72:
	cmp	r5, r7
	bne	.L74
	ldr	r3, [r4, #16]
	cbz	r3, .L75
	ldr	r0, .L79+4
	bl	printf
.L75:
	ldr	r0, .L79+8
	bl	printf
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	cli_registry_unlock
.L74:
	ldr	r3, [sp, #12]
	ldr	r0, [r3, #4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	printf
	mov	r0, sp
	bl	CliCommandDict_next
	mul	r3, r9, r5
	add	r3, r3, #-1431655766
	cmp	r3, #1431655765
	bcs	.L73
	mov	r0, r10
	bl	puts
.L73:
	adds	r5, r5, #1
	b	.L72
.L80:
	.align	2
.L79:
	.word	.LC9
	.word	.LC12
	.word	.LC13
	.word	.LC10
	.word	-1431655765
	.word	.LC11
	.size	cli_command_help, .-cli_command_help
	.section	.rodata.cli_shell_execute_command.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"loader\000"
.LC15:
	.ascii	"\033[31mcould not find command `%s`, try `help`\033"
	.ascii	"[0m\000"
.LC16:
	.ascii	"\033[31mcould not find command `%s`, did you mean `"
	.ascii	"%s`? Use `help` to list all available commands\033["
	.ascii	"0m\000"
.LC17:
	.ascii	"%s/%s%s.fal\000"
.LC18:
	.ascii	"\033[31mfailed to load external command\033[0m\000"
.LC19:
	.ascii	"\033[31mthis command cannot be run while an applica"
	.ascii	"tion is open\033[0m\000"
	.section	.text.cli_shell_execute_command,"ax",%progbits
	.align	1
	.global	cli_shell_execute_command
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_execute_command, %function
cli_shell_execute_command:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	sub	sp, sp, #44
	mov	r5, r0
	movs	r2, #0
	movs	r1, #32
	mov	r0, r6
	bl	furi_string_search_char
	mov	r7, r0
	adds	r0, r7, #1
	bne	.L82
	mov	r0, r6
	bl	furi_string_size
	mov	r7, r0
.L82:
	mov	r0, r6
	bl	furi_string_alloc_set
	mov	r1, r7
	mov	r4, r0
	bl	furi_string_left
	mov	r0, r6
	bl	furi_string_alloc_set
	adds	r1, r7, #1
	mov	r6, r0
	bl	furi_string_right
	ldr	r0, .L119
	bl	furi_record_open
	add	r2, sp, #8
	mov	r9, r0
	mov	r1, r4
	ldr	r0, [r5, #12]
	bl	cli_registry_get_command
	cmp	r0, #0
	bne	.L83
	bl	furi_string_alloc
	mov	r7, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	str	r0, [sp, #4]
	bl	strlen
	add	r8, r0, #1
	mov	r0, r7
	bl	furi_string_reset
	ldr	r0, [r5, #12]
	bl	cli_registry_lock
	ldr	r0, [r5, #12]
	bl	cli_registry_get_commands
	mov	r1, r0
	add	r0, sp, #24
	bl	CliCommandDict_it
	lsr	r8, r8, #1
	mov	r9, #-1
.L84:
	ldr	r3, [sp, #36]
	cbz	r3, .L86
	ldr	r0, [r3, #4]
	bl	furi_string_get_cstr
	ldr	lr, [sp, #4]
	mov	r1, r0
	mov	r10, r0
	mov	ip, #0
.L87:
	mov	r3, lr
	mov	r2, r10
	ldrb	fp, [r3], #1	@ zero_extendqisi2
	ldrb	r0, [r2], #1	@ zero_extendqisi2
	cmp	fp, #0
	beq	.L106
	cbnz	r0, .L90
.L106:
	mov	r2, lr
.L91:
	mov	r3, r2
	ldrb	r0, [r2], #1	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L91
	mov	r0, r10
.L92:
	mov	r2, r0
	ldrb	fp, [r0], #1	@ zero_extendqisi2
	cmp	fp, #0
	bne	.L92
	sub	ip, ip, lr
	add	r3, r3, ip
	sub	r3, r3, r10
	add	r10, r2, r3
	cmp	r9, r10
	bls	.L85
	cmp	r8, r10
	bcc	.L85
	mov	r0, r7
	bl	furi_string_set_str
	mov	r9, r10
.L85:
	add	r0, sp, #24
	bl	CliCommandDict_next
	b	.L84
.L90:
	cmp	fp, r0
	it	ne
	addne	ip, ip, #1
	mov	r10, r2
	mov	lr, r3
	b	.L87
.L86:
	ldr	r0, [r5, #12]
	bl	cli_registry_unlock
	mov	r0, r7
	bl	furi_string_empty
	cbz	r0, .L94
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L119+4
	bl	printf
.L95:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	ldr	r0, .L119
	bl	furi_record_close
.L81:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L94:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r5, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r1, r5
	mov	r2, r0
	ldr	r0, .L119+8
	bl	printf
	b	.L95
.L83:
	ldrb	r7, [sp, #16]	@ zero_extendqisi2
	ands	r7, r7, #16
	beq	.L97
	ldr	r3, .L119+12
	ldr	r8, [r5, #16]
	ldr	r2, [r3]
	ldr	r0, [r8, #8]
	movs	r1, #1
	bl	plugin_manager_alloc
	mov	r7, r0
	mov	r0, r4
	ldrd	r10, r8, [r8]
	bl	furi_string_get_cstr
	mov	r2, r8
	mov	r3, r0
	mov	r1, r10
	ldr	r0, .L119+16
	bl	furi_string_alloc_printf
	mov	r8, r0
	mov	r0, r7
	bl	plugin_manager_get_count
	mov	r10, r0
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	plugin_manager_load_single
	mov	fp, r0
	mov	r0, r8
	bl	furi_string_free
	cmp	fp, #0
	beq	.L98
	ldr	r0, .L119+20
.L117:
	bl	printf
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
.L99:
	ldr	r0, .L119
	bl	furi_record_close
	cmp	r7, #0
	beq	.L81
	mov	r0, r7
	bl	plugin_manager_free
	b	.L81
.L98:
	mov	r1, r10
	mov	r0, r7
	bl	plugin_manager_get_ep
	ldr	r1, [r0]
	mov	r8, r0
	mov	r0, r4
	bl	furi_string_cmp_str
	cbz	r0, .L100
.L118:
	mov	ip, #2
	.syntax unified
	sukima962:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	ldr	r3, [r8, #4]
	str	r3, [sp, #12]
	ldrb	r3, [r8, #8]	@ zero_extendqisi2
	orr	r2, r3, #16
	strb	r2, [sp, #16]
	lsls	r1, r3, #28
	ldr	r2, [r8, #12]
	str	r2, [sp, #20]
	bmi	.L118
.L97:
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	lsls	r2, r3, #31
	bmi	.L108
	mov	r0, r9
	bl	loader_lock
	mov	r8, r0
	cbnz	r0, .L101
	ldr	r0, .L119+24
	b	.L117
.L108:
	mov	r8, #0
.L101:
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	ldr	r0, [r5, #8]
	lsls	r3, r3, #28
	bpl	.L103
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	mov	r1, r6
	blx	r3
.L104:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	cmp	r8, #0
	beq	.L99
	mov	r0, r9
	bl	loader_unlock
	b	.L99
.L103:
	bl	cli_shell_detach_pipe.isra.0
	add	r3, sp, #8
	str	r3, [sp, #24]
	ldr	r3, [r5, #8]
	mov	r0, r4
	strd	r3, r6, [sp, #28]
	bl	furi_string_get_cstr
	ldr	r2, .L119+28
	ldr	r1, [sp, #20]
	add	r3, sp, #24
	bl	furi_thread_alloc_ex
	mov	r10, r0
	bl	furi_thread_start
	mov	r0, r10
	bl	furi_thread_join
	mov	r0, r10
	bl	furi_thread_free
	mov	r0, r5
	bl	cli_shell_install_pipe
	b	.L104
.L120:
	.align	2
.L119:
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	firmware_api_interface
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	cli_command_thread
	.size	cli_shell_execute_command, .-cli_shell_execute_command
	.section	.text.cli_shell_get_prompt,"ax",%progbits
	.align	1
	.global	cli_shell_get_prompt
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_get_prompt, %function
cli_shell_get_prompt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	bx	lr
	.size	cli_shell_get_prompt, .-cli_shell_get_prompt
	.section	.text.cli_shell_alloc,"ax",%progbits
	.align	1
	.global	cli_shell_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_alloc, %function
cli_shell_alloc:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r6, r2
	mov	r5, r3
	mov	r7, r0
	cbnz	r0, .L123
.L127:
	mov	ip, #2
	.syntax unified
	sukima1088:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	cmp	r2, #0
	beq	.L127
	cmp	r3, #0
	beq	.L127
	movs	r0, #60
	bl	malloc
	movs	r2, #60
	mov	r4, r0
	movs	r1, #0
	bl	memset
	ldr	r3, [sp, #24]
	str	r3, [r4, #16]
	strd	r7, r8, [r4]
	strd	r6, r5, [r4, #8]
	ldr	r2, .L128
	ldr	r0, .L128+4
	mov	r3, r4
	mov	r1, #4096
	bl	furi_thread_alloc_ex
	str	r0, [r4, #20]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L129:
	.align	2
.L128:
	.word	cli_shell_thread
	.word	.LC7
	.size	cli_shell_alloc, .-cli_shell_alloc
	.section	.text.cli_shell_free,"ax",%progbits
	.align	1
	.global	cli_shell_free
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_free, %function
cli_shell_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L131
	mov	ip, #2
	.syntax unified
	sukima1139:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L131:
	ldr	r0, [r0, #20]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	cli_shell_free, .-cli_shell_free
	.section	.text.cli_shell_start,"ax",%progbits
	.align	1
	.global	cli_shell_start
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_start, %function
cli_shell_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L133
	mov	ip, #2
	.syntax unified
	sukima1161:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L133:
	pop	{r3, lr}
	ldr	r0, [r0, #20]
	b	furi_thread_start
	.size	cli_shell_start, .-cli_shell_start
	.section	.text.cli_shell_join,"ax",%progbits
	.align	1
	.global	cli_shell_join
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_join, %function
cli_shell_join:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L135
	mov	ip, #2
	.syntax unified
	sukima1181:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L135:
	pop	{r3, lr}
	ldr	r0, [r0, #20]
	b	furi_thread_join
	.size	cli_shell_join, .-cli_shell_join
	.section	.text.cli_shell_set_prompt,"ax",%progbits
	.align	1
	.global	cli_shell_set_prompt
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_shell_set_prompt, %function
cli_shell_set_prompt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L137
.L139:
	mov	ip, #2
	.syntax unified
	sukima1204:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L137:
	ldr	r0, [r0, #20]
	bl	furi_thread_get_state
	cmp	r0, #0
	bne	.L139
	str	r5, [r4, #24]
	pop	{r3, r4, r5, pc}
	.size	cli_shell_set_prompt, .-cli_shell_set_prompt
	.global	component_key_combo_sets
	.section	.data.component_key_combo_sets,"aw"
	.align	2
	.type	component_key_combo_sets, %object
	.size	component_key_combo_sets, 8
component_key_combo_sets:
	.word	cli_shell_completions_key_combo_set
	.word	cli_shell_line_key_combo_set
