@ Main firmware build of lib/subghz/subghz_file_encoder_worker.c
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
	.file	"subghz_file_encoder_worker.c"
	.text
	.section	.text.subghz_file_encoder_worker_callback_end,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_callback_end
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_callback_end, %function
subghz_file_encoder_worker_callback_end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #32]
	bx	lr
	.size	subghz_file_encoder_worker_callback_end, .-subghz_file_encoder_worker_callback_end
	.section	.text.subghz_file_encoder_worker_add_level_duration,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_add_level_duration
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_add_level_duration, %function
subghz_file_encoder_worker_add_level_duration:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	str	r1, [sp, #4]
.L3:
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbz	r3, .L2
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	cbnz	r3, .L2
	movs	r2, #4
	ldr	r0, [r4, #4]
	movs	r3, #100
	add	r1, sp, r2
	bl	furi_stream_buffer_send
	cmp	r0, #4
	bne	.L3
.L2:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	subghz_file_encoder_worker_add_level_duration, .-subghz_file_encoder_worker_add_level_duration
	.section	.rodata.subghz_file_encoder_worker_data_parse.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"RAW_Data: \000"
	.section	.text.subghz_file_encoder_worker_data_parse,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_data_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_data_parse, %function
subghz_file_encoder_worker_data_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	ldr	r1, .L21
	bl	strstr
	cbz	r0, .L12
	movs	r1, #32
	bl	strchr
	ldr	r5, .L21+4
.L13:
	str	r0, [sp]
.L17:
	ldr	r0, [sp]
	movs	r3, #10
	add	r2, sp, #4
	mov	r1, sp
	bl	strint_to_int32
	cbz	r0, .L18
	movs	r0, #1
.L12:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L18:
	ldr	r1, [sp, #4]
	add	r3, r1, #999424
	add	r3, r3, #576
	cmp	r3, r5
	bls	.L14
	cmp	r1, #0
	ite	gt
	movgt	r1, #100
	mvnle	r1, #99
.L14:
	mov	r0, r4
	bl	subghz_file_encoder_worker_add_level_duration
	ldr	r0, [sp]
	ldrb	r2, [r0]	@ zero_extendqisi2
	cmp	r2, #44
	bne	.L17
	adds	r0, r0, #1
	b	.L13
.L22:
	.align	2
.L21:
	.word	.LC0
	.word	2000000
	.size	subghz_file_encoder_worker_data_parse, .-subghz_file_encoder_worker_data_parse
	.section	.rodata.subghz_file_encoder_worker_thread.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Worker start\000"
.LC2:
	.ascii	"SubGhzFileEncoderWorker\000"
@ Furi log format
.LC3:
	.ascii	"Unable to open file for read: %s\000"
.LC4:
	.ascii	"Protocol\000"
@ Furi log format
.LC5:
	.ascii	"Missing Protocol\000"
@ Furi log format
.LC6:
	.ascii	"Start transmission\000"
.LC7:
	.ascii	"  \012\015\011\000"
@ Furi log format
.LC8:
	.ascii	"Storage is slow\000"
@ Furi log format
.LC9:
	.ascii	"End read file\000"
@ Furi log format
.LC10:
	.ascii	"End transmission\000"
@ Furi log format
.LC11:
	.ascii	"Worker stop\000"
	.section	.text.subghz_file_encoder_worker_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_thread, %function
subghz_file_encoder_worker_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r1, .L53
	ldr	r2, .L53+4
	movs	r0, #4
	movs	r6, #0
	bl	furi_log_print_format
	ldr	r0, [r4, #12]
	strb	r6, [r4, #18]
	bl	flipper_format_get_raw_stream
	mov	r5, r0
	ldr	r0, [r4, #24]
	ldr	r7, [r4, #12]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	flipper_format_file_open_existing
	cbnz	r0, .L24
	ldr	r0, [r4, #24]
	bl	furi_string_get_cstr
	ldr	r2, .L53+8
	ldr	r1, .L53
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
.L31:
	ldrb	r3, [r4, #18]	@ zero_extendqisi2
	cbz	r3, .L33
	ldr	r2, .L53+12
	ldr	r1, .L53
	movs	r0, #2
	bl	furi_log_print_format
.L33:
	ldr	r2, .L53+16
	ldr	r1, .L53
	movs	r0, #4
	bl	furi_log_print_format
.L34:
	ldr	r0, [r4, #28]
	cmp	r0, #0
	bne	.L35
.L37:
	ldr	r2, .L53+20
	ldr	r1, .L53
	movs	r0, #4
	bl	furi_log_print_format
.L36:
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	and	r5, r3, #255
	cmp	r3, #0
	bne	.L40
	ldr	r0, [r4, #12]
	bl	flipper_format_file_close
	ldr	r2, .L53+24
	ldr	r1, .L53
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L24:
	ldr	r2, [r4, #20]
	ldr	r1, .L53+28
	ldr	r0, [r4, #12]
	bl	flipper_format_read_string
	cbnz	r0, .L26
	ldr	r2, .L53+32
	ldr	r1, .L53
	movs	r0, #2
	bl	furi_log_print_format
	b	.L31
.L26:
	mov	r2, r6
	movs	r1, #1
	mov	r0, r5
	bl	stream_seek
	strb	r6, [r4, #17]
	ldr	r2, .L53+36
	ldr	r1, .L53
	ldr	r6, .L53+40
	movs	r0, #4
	bl	furi_log_print_format
.L27:
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L31
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_spaces_available
	cmp	r0, #2048
	bcc	.L28
	ldr	r1, [r4, #20]
	mov	r0, r5
	bl	stream_read_line
	cbz	r0, .L29
	mov	r1, r6
	ldr	r0, [r4, #20]
	bl	furi_string_trim
	ldr	r0, [r4, #20]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	subghz_file_encoder_worker_data_parse
	cmp	r0, #0
	bne	.L27
.L29:
	movs	r1, #0
	mov	r0, r4
	bl	subghz_file_encoder_worker_add_level_duration
	b	.L31
.L28:
	movs	r0, #1
	bl	furi_delay_ms
	b	.L27
.L35:
	bl	subghz_devices_is_async_complete_tx
	cmp	r0, #0
	bne	.L37
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L37
	movs	r0, #5
	bl	furi_delay_ms
	b	.L34
.L40:
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	cbz	r3, .L39
	ldr	r3, [r4, #32]
	cbz	r3, .L39
	ldr	r0, [r4, #36]
	blx	r3
.L39:
	movs	r0, #50
	bl	furi_delay_ms
	b	.L36
.L54:
	.align	2
.L53:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	subghz_file_encoder_worker_thread, .-subghz_file_encoder_worker_thread
	.section	.rodata.subghz_file_encoder_worker_get_text_progress.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"%03u%%\000"
	.section	.text.subghz_file_encoder_worker_get_text_progress,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_get_text_progress
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_get_text_progress, %function
subghz_file_encoder_worker_get_text_progress:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r0, #12]
	mov	r6, r1
	bl	flipper_format_get_raw_stream
	mov	r4, r0
	bl	stream_size
	mov	r7, r0
	mov	r0, r4
	bl	stream_tell
	mov	r4, r0
	ldr	r0, [r5, #4]
	bl	furi_stream_buffer_bytes_available
	movs	r3, #100
	subs	r4, r4, r0
	muls	r4, r3, r4
	mov	r0, r6
	udiv	r2, r4, r7
	ldr	r1, .L56
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_printf
.L57:
	.align	2
.L56:
	.word	.LC12
	.size	subghz_file_encoder_worker_get_text_progress, .-subghz_file_encoder_worker_get_text_progress
	.section	.rodata.subghz_file_encoder_worker_get_level_duration.str1.1,"aMS",%progbits,1
@ Furi log format
.LC13:
	.ascii	"Stop transmission\000"
	.section	.text.subghz_file_encoder_worker_get_level_duration,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_get_level_duration
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_get_level_duration, %function
subghz_file_encoder_worker_get_level_duration:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movs	r2, #4
	mov	r5, r0
	movs	r3, #0
	ldr	r0, [r0, #4]
	add	r1, sp, r2
	bl	furi_stream_buffer_receive
	cmp	r0, #4
	bne	.L59
	ldr	r4, [sp, #4]
	cmp	r4, #0
	bge	.L60
	rsbs	r6, r4, #0
	bic	r6, r6, #-1073741824
	movs	r4, #1
.L61:
	movs	r7, #0
	bfi	r7, r6, #0, #30
.L63:
	bfi	r7, r4, #30, #2
	mov	r0, r7
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L60:
	beq	.L62
	bic	r6, r4, #-1073741824
	movs	r4, #2
	b	.L61
.L62:
	ldr	r2, .L64
	ldr	r1, .L64+4
	bl	furi_log_print_format
	movs	r3, #1
	movs	r6, #0
	strb	r3, [r5, #17]
	b	.L61
.L59:
	movs	r3, #1
	strb	r3, [r5, #18]
	movs	r4, #3
	b	.L63
.L65:
	.align	2
.L64:
	.word	.LC13
	.word	.LC2
	.size	subghz_file_encoder_worker_get_level_duration, .-subghz_file_encoder_worker_get_level_duration
	.section	.rodata.subghz_file_encoder_worker_alloc.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"SubGhzFEWorker\000"
.LC15:
	.ascii	"storage\000"
	.section	.text.subghz_file_encoder_worker_alloc,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_alloc, %function
subghz_file_encoder_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #40
	bl	malloc
	ldr	r2, .L67
	mov	r4, r0
	mov	r3, r0
	mov	r1, #2048
	ldr	r0, .L67+4
	bl	furi_thread_alloc_ex
	movs	r1, #4
	str	r0, [r4]
	mov	r0, #8192
	bl	furi_stream_buffer_alloc
	str	r0, [r4, #4]
	ldr	r0, .L67+8
	bl	furi_record_open
	str	r0, [r4, #8]
	bl	flipper_format_file_alloc
	str	r0, [r4, #12]
	bl	furi_string_alloc
	str	r0, [r4, #20]
	bl	furi_string_alloc
	movs	r3, #1
	str	r0, [r4, #24]
	strb	r3, [r4, #17]
	mov	r0, r4
	pop	{r4, pc}
.L68:
	.align	2
.L67:
	.word	subghz_file_encoder_worker_thread
	.word	.LC14
	.word	.LC15
	.size	subghz_file_encoder_worker_alloc, .-subghz_file_encoder_worker_alloc
	.section	.text.subghz_file_encoder_worker_free,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_free, %function
subghz_file_encoder_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	furi_stream_buffer_free
	ldr	r0, [r4]
	bl	furi_thread_free
	ldr	r0, [r4, #20]
	bl	furi_string_free
	ldr	r0, [r4, #24]
	bl	furi_string_free
	ldr	r0, [r4, #12]
	bl	flipper_format_free
	ldr	r0, .L70
	bl	furi_record_close
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L71:
	.align	2
.L70:
	.word	.LC15
	.size	subghz_file_encoder_worker_free, .-subghz_file_encoder_worker_free
	.section	.text.subghz_file_encoder_worker_start,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_start, %function
subghz_file_encoder_worker_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	ldr	r0, [r0, #4]
	mov	r6, r1
	mov	r5, r2
	bl	furi_stream_buffer_reset
	ldr	r0, [r4, #24]
	mov	r1, r6
	bl	furi_string_set_str
	cbz	r5, .L73
	mov	r0, r5
	bl	subghz_devices_get_by_name
	str	r0, [r4, #28]
.L73:
	movs	r5, #1
	ldr	r0, [r4]
	strb	r5, [r4, #16]
	bl	furi_thread_start
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	.size	subghz_file_encoder_worker_start, .-subghz_file_encoder_worker_start
	.section	.text.subghz_file_encoder_worker_stop,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_stop, %function
subghz_file_encoder_worker_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	movs	r3, #0
	strb	r3, [r0, #16]
	ldr	r0, [r0]
	b	furi_thread_join
	.size	subghz_file_encoder_worker_stop, .-subghz_file_encoder_worker_stop
	.section	.text.subghz_file_encoder_worker_is_running,"ax",%progbits
	.align	1
	.global	subghz_file_encoder_worker_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_encoder_worker_is_running, %function
subghz_file_encoder_worker_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #16]	@ zero_extendqisi2
	bx	lr
	.size	subghz_file_encoder_worker_is_running, .-subghz_file_encoder_worker_is_running
