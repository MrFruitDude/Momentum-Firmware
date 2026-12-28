@ Main firmware build of lib/nfc/protocols/mf_desfire/mf_desfire_poller_i.c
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
	.file	"mf_desfire_poller_i.c"
	.text
	.section	.text.mf_desfire_process_error,"ax",%progbits
	.align	1
	.global	mf_desfire_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_process_error, %function
mf_desfire_process_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #4
	it	cs
	movcs	r0, #2
	bx	lr
	.size	mf_desfire_process_error, .-mf_desfire_process_error
	.section	.text.mf_desfire_process_status_code,"ax",%progbits
	.align	1
	.global	mf_desfire_process_status_code
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_process_status_code, %function
mf_desfire_process_status_code:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #28
	beq	.L6
	cmp	r0, #174
	beq	.L7
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	lsls	r0, r0, #1
	bx	lr
.L6:
	movs	r0, #5
	bx	lr
.L7:
	movs	r0, #4
	bx	lr
	.size	mf_desfire_process_status_code, .-mf_desfire_process_status_code
	.section	.text.mf_desfire_poller_set_command_mode,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_set_command_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_set_command_mode, %function
mf_desfire_poller_set_command_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L9
.L13:
	mov	ip, #2
	.syntax unified
	sukima55:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldrb	r3, [r0, #6]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L13
	cmp	r1, #1
	bhi	.L13
	strb	r1, [r0, #4]
	pop	{r3, pc}
	.size	mf_desfire_poller_set_command_mode, .-mf_desfire_poller_set_command_mode
	.section	.text.mf_desfire_poller_send_chunks,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_send_chunks
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_send_chunks, %function
mf_desfire_poller_send_chunks:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r3, r2
	cbnz	r0, .L15
	mov	ip, #2
	.syntax unified
	sukima82:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	movs	r2, #0
	strb	r2, [sp, #23]
	ldr	r2, [r0, #16]
	str	r2, [sp, #8]
	ldr	r2, [r0, #12]
	str	r2, [sp, #4]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	str	r2, [sp]
	ldr	r0, [r0]
	mov	r2, r1
	add	r1, sp, #23
	bl	nxp_native_command_iso14443_4a_poller
	cbnz	r0, .L20
	ldrb	r0, [sp, #23]	@ zero_extendqisi2
	add	sp, sp, #28
	@ sp needed
	ldr	lr, [sp], #4
	b	mf_desfire_process_status_code
.L20:
	cmp	r0, #4
	it	cs
	movcs	r0, #2
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	mf_desfire_poller_send_chunks, .-mf_desfire_poller_send_chunks
	.section	.rodata.mf_desfire_poller_read_file.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Read %zu out of %zu bytes\000"
.LC1:
	.ascii	"MfDesfirePoller\000"
	.section	.text.mf_desfire_poller_read_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_file, %function
mf_desfire_poller_read_file:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	ldrd	r8, r6, [sp, #56]
	mov	r10, r1
	mov	fp, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L22
.L29:
	mov	ip, #2
	.syntax unified
	sukima140:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	cmp	r6, #0
	beq	.L29
	ldr	r0, [r6]
	mov	r1, r8
	bl	simple_array_init
	ldr	r0, [r4, #24]
	bl	bit_buffer_get_capacity_bytes
	movs	r7, #0
	mov	r9, r0
	str	r5, [sp, #8]
.L24:
	cmp	r7, r8
	bcc	.L27
	movs	r5, #0
.L28:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L27:
	sub	r3, r8, r7
	ldr	r0, [r4, #20]
	cmp	r3, r9
	ite	ls
	strls	r3, [sp, #12]
	strhi	r9, [sp, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	mov	r1, fp
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	mov	r1, r10
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	movs	r2, #3
	add	r1, sp, #8
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #20]
	movs	r2, #3
	add	r1, sp, #12
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	mov	r5, r0
	cbnz	r0, .L25
	ldr	r0, [r4, #24]
	bl	bit_buffer_get_size_bytes
	ldr	r2, [sp, #12]
	cmp	r2, r0
	mov	r3, r0
	beq	.L26
	str	r2, [sp]
	ldr	r1, .L30
	ldr	r2, .L30+4
	movs	r0, #3
	bl	furi_log_print_format
	movs	r5, #2
.L25:
	ldr	r0, [r6]
	bl	simple_array_reset
	b	.L28
.L26:
	ldr	r0, [r6]
	bl	simple_array_get_data
	ldrd	r1, r2, [sp, #8]
	add	r1, r1, r0
	ldr	r0, [r4, #24]
	bl	bit_buffer_write_bytes
	ldr	r2, [sp, #12]
	ldr	r3, [sp, #8]
	add	r3, r3, r2
	add	r7, r7, r2
	str	r3, [sp, #8]
	b	.L24
.L31:
	.align	2
.L30:
	.word	.LC1
	.word	.LC0
	.size	mf_desfire_poller_read_file, .-mf_desfire_poller_read_file
	.section	.text.mf_desfire_poller_read_version,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_version
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_version, %function
mf_desfire_poller_read_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima257:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #96
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	cbnz	r0, .L34
	ldr	r1, [r4, #24]
	mov	r0, r5
	bl	mf_desfire_version_parse
	eor	r0, r0, #1
	lsls	r0, r0, #1
	uxtb	r0, r0
.L34:
	pop	{r3, r4, r5, pc}
	.size	mf_desfire_poller_read_version, .-mf_desfire_poller_read_version
	.section	.text.mf_desfire_poller_read_free_memory,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_free_memory
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_free_memory, %function
mf_desfire_poller_read_free_memory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima298:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #110
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	cbnz	r0, .L37
	ldr	r1, [r4, #24]
	mov	r0, r5
	bl	mf_desfire_free_memory_parse
	eor	r0, r0, #1
	uxtb	r0, r0
.L37:
	pop	{r3, r4, r5, pc}
	.size	mf_desfire_poller_read_free_memory, .-mf_desfire_poller_read_free_memory
	.section	.text.mf_desfire_poller_read_key_settings,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_key_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_key_settings, %function
mf_desfire_poller_read_key_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima338:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #69
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	cbnz	r0, .L40
	ldr	r1, [r4, #24]
	mov	r0, r5
	bl	mf_desfire_key_settings_parse
	eor	r0, r0, #1
	lsls	r0, r0, #1
	uxtb	r0, r0
.L40:
	pop	{r3, r4, r5, pc}
	.size	mf_desfire_poller_read_key_settings, .-mf_desfire_poller_read_key_settings
	.section	.text.mf_desfire_poller_read_key_version,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_key_version
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_key_version, %function
mf_desfire_poller_read_key_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L42
.L45:
	mov	ip, #2
	.syntax unified
	sukima381:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	cmp	r2, #0
	beq	.L45
	ldr	r0, [r0, #20]
	movs	r1, #2
	bl	bit_buffer_set_size_bytes
	ldr	r0, [r4, #20]
	movs	r2, #100
	movs	r1, #0
	bl	bit_buffer_set_byte
	ldr	r0, [r4, #20]
	mov	r2, r6
	movs	r1, #1
	bl	bit_buffer_set_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	cbnz	r0, .L44
	ldr	r1, [r4, #24]
	mov	r0, r5
	bl	mf_desfire_key_version_parse
	eor	r0, r0, #1
	lsls	r0, r0, #1
	uxtb	r0, r0
.L44:
	pop	{r4, r5, r6, pc}
	.size	mf_desfire_poller_read_key_version, .-mf_desfire_poller_read_key_version
	.section	.text.mf_desfire_poller_read_key_versions,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_key_versions
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_key_versions, %function
mf_desfire_poller_read_key_versions:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r6, r0
	cbnz	r0, .L47
.L52:
	mov	ip, #2
	.syntax unified
	sukima433:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	cmp	r2, #0
	beq	.L52
	mov	r1, r2
	mov	r0, r7
	bl	simple_array_init
	movs	r4, #0
.L50:
	mov	r1, r4
	mov	r0, r7
	bl	simple_array_get
	uxtb	r1, r4
	mov	r2, r0
	mov	r0, r6
	bl	mf_desfire_poller_read_key_version
	cbnz	r0, .L49
	adds	r4, r4, #1
	cmp	r5, r4
	bne	.L50
.L49:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_desfire_poller_read_key_versions, .-mf_desfire_poller_read_key_versions
	.section	.text.mf_desfire_poller_read_application_ids,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_application_ids
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_application_ids, %function
mf_desfire_poller_read_application_ids:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r4, r0
	cbnz	r0, .L54
.L62:
	mov	ip, #2
	.syntax unified
	sukima481:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	cmp	r1, #0
	beq	.L62
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #106
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	mov	r6, r0
	cbnz	r0, .L56
	ldr	r0, [r4, #24]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	bls	.L56
	movs	r3, #3
	udiv	r5, r0, r3
	mov	r0, r8
	mov	r1, r5
	bl	simple_array_init
	mov	r7, r6
.L58:
	mov	r1, r7
	mov	r0, r8
	bl	simple_array_get
	ldr	r2, [r4, #24]
	mov	r1, r7
	bl	mf_desfire_application_id_parse
	cbz	r0, .L60
	adds	r7, r7, #1
	cmp	r5, r7
	bhi	.L58
.L56:
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L60:
	movs	r6, #2
	b	.L56
	.size	mf_desfire_poller_read_application_ids, .-mf_desfire_poller_read_application_ids
	.section	.text.mf_desfire_poller_select_application,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_select_application
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_select_application, %function
mf_desfire_poller_select_application:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L64
	mov	ip, #2
	.syntax unified
	sukima551:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #90
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	mov	r1, r5
	movs	r2, #3
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	mf_desfire_poller_send_chunks
	.size	mf_desfire_poller_select_application, .-mf_desfire_poller_select_application
	.section	.text.mf_desfire_poller_read_file_ids,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_file_ids
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_file_ids, %function
mf_desfire_poller_read_file_ids:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r4, r0
	cbnz	r0, .L66
.L74:
	mov	ip, #2
	.syntax unified
	sukima584:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L66:
	cmp	r1, #0
	beq	.L74
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #111
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	mov	r5, r0
	cbnz	r0, .L68
	ldr	r0, [r4, #24]
	bl	bit_buffer_get_size_bytes
	mov	r7, r0
	cbz	r0, .L68
	mov	r1, r0
	mov	r0, r8
	bl	simple_array_init
	mov	r6, r5
.L70:
	mov	r1, r6
	mov	r0, r8
	bl	simple_array_get
	ldr	r2, [r4, #24]
	mov	r1, r6
	bl	mf_desfire_file_id_parse
	cbz	r0, .L72
	adds	r6, r6, #1
	cmp	r7, r6
	bne	.L70
.L68:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L72:
	movs	r5, #2
	b	.L68
	.size	mf_desfire_poller_read_file_ids, .-mf_desfire_poller_read_file_ids
	.section	.text.mf_desfire_poller_read_file_settings,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_file_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_file_settings, %function
mf_desfire_poller_read_file_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L76
.L79:
	mov	ip, #2
	.syntax unified
	sukima655:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L76:
	cmp	r2, #0
	beq	.L79
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #245
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	mov	r1, r6
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	cbnz	r0, .L78
	ldr	r1, [r4, #24]
	mov	r0, r5
	bl	mf_desfire_file_settings_parse
	eor	r0, r0, #1
	lsls	r0, r0, #1
	uxtb	r0, r0
.L78:
	pop	{r4, r5, r6, pc}
	.size	mf_desfire_poller_read_file_settings, .-mf_desfire_poller_read_file_settings
	.section	.text.mf_desfire_poller_read_file_settings_multi,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_file_settings_multi
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_file_settings_multi, %function
mf_desfire_poller_read_file_settings_multi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r1
	mov	r7, r2
	mov	r8, r0
	cbnz	r0, .L81
.L92:
	mov	ip, #2
	.syntax unified
	sukima704:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L81:
	cmp	r1, #0
	beq	.L92
	cmp	r2, #0
	beq	.L92
	mov	r0, r1
	bl	simple_array_get_count
	mov	r4, r0
	cbz	r0, .L84
	mov	r1, r0
	mov	r0, r7
	bl	simple_array_init
	movs	r5, #0
.L85:
	cmp	r5, r4
	bne	.L87
.L84:
	movs	r0, #0
.L86:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L87:
	mov	r1, r5
	mov	r0, r6
	bl	simple_array_cget
	mov	r1, r5
	ldrb	r9, [r0]	@ zero_extendqisi2
	mov	r0, r7
	bl	simple_array_get
	mov	r1, r9
	mov	r2, r0
	mov	r0, r8
	bl	mf_desfire_poller_read_file_settings
	cmp	r0, #0
	bne	.L86
	adds	r5, r5, #1
	b	.L85
	.size	mf_desfire_poller_read_file_settings_multi, .-mf_desfire_poller_read_file_settings_multi
	.section	.text.mf_desfire_poller_create_application,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_create_application
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_create_application, %function
mf_desfire_poller_create_application:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldr	r7, [sp, #40]
	ldrb	r8, [sp, #44]	@ zero_extendqisi2
	mov	r9, r1
	mov	r5, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L94
.L103:
	mov	ip, #2
	.syntax unified
	sukima776:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L94:
	cmp	r2, #0
	beq	.L103
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #202
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	mov	r1, r9
	movs	r2, #3
	bl	bit_buffer_append_bytes
	ldr	r1, [r4, #20]
	mov	r0, r5
	bl	mf_desfire_key_settings_dump
	cbz	r7, .L96
	cmp	r8, #0
	beq	.L96
	ldr	r0, [r4, #20]
	bl	bit_buffer_get_size_bytes
	subs	r5, r0, #1
	uxtb	r5, r5
	mov	r1, r5
	ldr	r0, [r4, #20]
	bl	bit_buffer_get_byte
	orr	r2, r0, #32
	uxtb	r2, r2
	ldr	r0, [r4, #20]
	mov	r1, r5
	bl	bit_buffer_set_byte
	add	r3, sp, #4
	movs	r2, #2
	mov	r0, r6
	movs	r1, #0
	bl	bit_lib_num_to_bytes_le
	ldr	r0, [r4, #20]
	movs	r2, #2
	add	r1, sp, #4
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #20]
	mov	r2, r8
	mov	r1, r7
	bl	bit_buffer_append_bytes
.L96:
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	mf_desfire_poller_send_chunks
	.size	mf_desfire_poller_create_application, .-mf_desfire_poller_create_application
	.section	.text.mf_desfire_poller_create_file,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_create_file
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_create_file, %function
mf_desfire_poller_create_file:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L105
.L118:
	mov	ip, #2
	.syntax unified
	sukima858:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L105:
	cmp	r2, #0
	beq	.L118
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldrb	r2, [r5]	@ zero_extendqisi2
	ldr	r0, [r4, #20]
	cmp	r2, #0
	beq	.L112
	subs	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #3
	bhi	.L113
	ldr	r3, .L119
	ldrb	r1, [r3, r2]	@ zero_extendqisi2
.L107:
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	mov	r1, r7
	bl	bit_buffer_append_byte
	cbz	r6, .L108
	movs	r2, #2
	mov	r0, r6
	movs	r1, #0
	add	r3, sp, #12
	bl	bit_lib_num_to_bytes_le
	ldr	r0, [r4, #20]
	movs	r2, #2
	add	r1, sp, #12
	bl	bit_buffer_append_bytes
.L108:
	ldrb	r1, [r5, #1]	@ zero_extendqisi2
	ldr	r0, [r4, #20]
	bl	bit_buffer_append_byte
	ldrb	r2, [r5, #30]	@ zero_extendqisi2
	ldr	r0, [r4, #20]
	lsls	r2, r2, #1
	adds	r1, r5, #2
	bl	bit_buffer_append_bytes
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L109
	ldr	r0, [r5, #32]
	add	r3, sp, #12
	movs	r2, #3
.L117:
	movs	r1, #0
	bl	bit_lib_num_to_bytes_le
	ldr	r0, [r4, #20]
	movs	r2, #3
	add	r1, sp, #12
	bl	bit_buffer_append_bytes
	b	.L110
.L112:
	movs	r1, #205
	b	.L107
.L113:
	movs	r1, #0
	b	.L107
.L109:
	cmp	r3, #2
	bne	.L111
	add	r3, sp, #4
	ldr	r0, [r5, #32]
	movs	r2, #4
	movs	r1, #0
	bl	bit_lib_num_to_bytes_le
	movs	r2, #4
	add	r1, sp, r2
	ldr	r0, [r4, #20]
	bl	bit_buffer_append_bytes
	add	r3, sp, #8
	ldr	r0, [r5, #36]
	movs	r2, #4
	movs	r1, #0
	bl	bit_lib_num_to_bytes_le
	ldr	r0, [r4, #20]
	movs	r2, #4
	add	r1, sp, #8
	bl	bit_buffer_append_bytes
	ldr	r0, [r5, #40]
	add	r3, sp, #12
	movs	r2, #4
	movs	r1, #0
	bl	bit_lib_num_to_bytes_le
	ldr	r0, [r4, #20]
	add	r1, sp, #12
	movs	r2, #4
	bl	bit_buffer_append_bytes
	ldrb	r1, [r5, #44]	@ zero_extendqisi2
	ldr	r0, [r4, #20]
	bl	bit_buffer_append_byte
.L110:
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	mf_desfire_poller_send_chunks
.L111:
	subs	r3, r3, #3
	cmp	r3, #1
	bhi	.L110
	add	r3, sp, #8
	ldr	r0, [r5, #32]
	movs	r2, #3
	movs	r1, #0
	bl	bit_lib_num_to_bytes_le
	ldr	r0, [r4, #20]
	movs	r2, #3
	add	r1, sp, #8
	bl	bit_buffer_append_bytes
	ldr	r0, [r5, #36]
	add	r3, sp, #12
	movs	r2, #3
	b	.L117
.L120:
	.align	2
.L119:
	.word	CSWTCH.31
	.size	mf_desfire_poller_create_file, .-mf_desfire_poller_create_file
	.section	.text.mf_desfire_poller_read_file_data,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_file_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_file_data, %function
mf_desfire_poller_read_file_data:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, [sp, #16]
	strd	r3, r4, [sp]
	mov	r3, r2
	movs	r2, #189
	bl	mf_desfire_poller_read_file
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	mf_desfire_poller_read_file_data, .-mf_desfire_poller_read_file_data
	.section	.text.mf_desfire_poller_read_file_value,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_file_value
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_file_value, %function
mf_desfire_poller_read_file_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L123
.L126:
	mov	ip, #2
	.syntax unified
	sukima1060:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	cmp	r2, #0
	beq	.L126
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #108
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	mov	r1, r6
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_desfire_poller_send_chunks
	cbnz	r0, .L125
	ldr	r1, [r4, #24]
	mov	r0, r5
	bl	mf_desfire_file_data_parse
	eor	r0, r0, #1
	lsls	r0, r0, #1
	uxtb	r0, r0
.L125:
	pop	{r4, r5, r6, pc}
	.size	mf_desfire_poller_read_file_value, .-mf_desfire_poller_read_file_value
	.section	.text.mf_desfire_poller_read_file_records,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_file_records
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_file_records, %function
mf_desfire_poller_read_file_records:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, [sp, #16]
	strd	r3, r4, [sp]
	mov	r3, r2
	movs	r2, #187
	bl	mf_desfire_poller_read_file
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	mf_desfire_poller_read_file_records, .-mf_desfire_poller_read_file_records
	.section	.rodata.mf_desfire_poller_read_file_data_multi.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Can't read file %zu data without authentication\000"
	.section	.text.mf_desfire_poller_read_file_data_multi,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_file_data_multi
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_file_data_multi, %function
mf_desfire_poller_read_file_data_multi:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r1
	sub	sp, sp, #28
	mov	r9, r2
	mov	r10, r3
	mov	r7, r0
	cbnz	r0, .L129
.L159:
	mov	ip, #2
	.syntax unified
	sukima1131:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L129:
	cmp	r1, #0
	beq	.L159
	cmp	r2, #0
	beq	.L159
	cmp	r3, #0
	beq	.L159
	mov	r0, r1
	bl	simple_array_get_count
	mov	r4, r0
	mov	r0, r9
	bl	simple_array_get_count
	cmp	r4, r0
	bne	.L159
	mov	r0, r8
	bl	simple_array_get_count
	mov	r6, r0
	cmp	r0, #0
	beq	.L147
	mov	r1, r0
	mov	r0, r10
	bl	simple_array_init
	movs	r5, #0
	mov	r4, r5
.L135:
	cmp	r5, r6
	bne	.L143
.L155:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L143:
	mov	r1, r5
	mov	r0, r8
	bl	simple_array_cget
	mov	r1, r5
	ldrb	fp, [r0]	@ zero_extendqisi2
	mov	r0, r9
	bl	simple_array_cget
	ldrb	r2, [r0]	@ zero_extendqisi2
	mov	r1, r5
	strd	r2, r0, [sp, #12]
	mov	r0, r10
	bl	simple_array_get
	ldr	r3, [sp, #16]
	ldrb	r2, [r3, #30]	@ zero_extendqisi2
	str	r2, [sp, #16]
	ldr	r2, [sp, #12]
	mov	lr, r3
	mov	ip, #0
.L136:
	ldr	r1, [sp, #16]
	cmp	r1, ip
	bhi	.L138
	ldr	r2, .L160
	ldr	r1, .L160+4
	mov	r3, r5
	movs	r0, #5
	bl	furi_log_print_format
	b	.L140
.L138:
	ldrh	r1, [lr, #2]!
	str	r1, [sp, #12]
	ubfx	r1, r1, #4, #4
	str	r1, [sp, #20]
	ldr	r1, [sp, #12]
	lsrs	r1, r1, #12
	cmp	r1, #14
	beq	.L137
	ldr	r1, [sp, #20]
	cmp	r1, #14
	beq	.L137
	add	ip, ip, #1
	b	.L136
.L156:
	cmp	r2, #2
	bne	.L141
	mov	r2, r0
	mov	r1, fp
	mov	r0, r7
	bl	mf_desfire_poller_read_file_value
	b	.L157
.L141:
	subs	r2, r2, #3
	cmp	r2, #1
	bhi	.L140
	str	r0, [sp]
	ldr	r3, [r3, #32]
	movs	r2, #0
	mov	r1, fp
	mov	r0, r7
	bl	mf_desfire_poller_read_file_records
	b	.L157
.L147:
	mov	r4, r0
	b	.L155
.L137:
	cmp	r2, #1
	bhi	.L156
	str	r0, [sp]
	ldr	r3, [r3, #32]
	movs	r2, #0
	mov	r1, fp
	mov	r0, r7
	bl	mf_desfire_poller_read_file_data
.L157:
	mov	r4, r0
.L140:
	adds	r5, r5, #1
	b	.L135
.L161:
	.align	2
.L160:
	.word	.LC2
	.word	.LC1
	.size	mf_desfire_poller_read_file_data_multi, .-mf_desfire_poller_read_file_data_multi
	.section	.rodata.mf_desfire_poller_read_application.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Auth is required to read master key settings and ap"
	.ascii	"p ids\000"
.LC4:
	.ascii	"Failed to read key version: %d\000"
.LC5:
	.ascii	"Failed to read file ids: %d\000"
.LC6:
	.ascii	"Failed to read file settings: %d\000"
	.section	.text.mf_desfire_poller_read_application,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_application
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_application, %function
mf_desfire_poller_read_application:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L163
.L171:
	mov	ip, #2
	.syntax unified
	sukima1306:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L163:
	cmp	r1, #0
	beq	.L171
	bl	mf_desfire_poller_read_key_settings
	cmp	r0, #4
	mov	r4, r0
	bne	.L165
	movs	r0, #5
	ldr	r2, .L172
	ldr	r1, .L172+4
	bl	furi_log_print_format
	movs	r0, #0
	strb	r0, [r5, #1]
	mov	r4, r0
.L166:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L165:
	cmp	r0, #0
	bne	.L166
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	ldr	r1, [r5, #8]
	mov	r0, r6
	bl	mf_desfire_poller_read_key_versions
	mov	r4, r0
	cbz	r0, .L167
	ldr	r2, .L172+8
	mov	r3, r0
.L170:
	ldr	r1, .L172+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L166
.L167:
	ldr	r1, [r5, #12]
	mov	r0, r6
	bl	mf_desfire_poller_read_file_ids
	mov	r4, r0
	cbz	r0, .L168
	ldr	r2, .L172+12
	mov	r3, r0
	b	.L170
.L168:
	ldrd	r1, r2, [r5, #12]
	mov	r0, r6
	bl	mf_desfire_poller_read_file_settings_multi
	mov	r4, r0
	cbz	r0, .L169
	ldr	r2, .L172+16
	mov	r3, r0
	b	.L170
.L169:
	ldrd	r2, r3, [r5, #16]
	ldr	r1, [r5, #12]
	mov	r0, r6
	pop	{r4, r5, r6, lr}
	b	mf_desfire_poller_read_file_data_multi
.L173:
	.align	2
.L172:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	mf_desfire_poller_read_application, .-mf_desfire_poller_read_application
	.section	.rodata.mf_desfire_poller_read_applications.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Selecting app %zu\000"
.LC8:
	.ascii	"Reading app %zu\000"
	.section	.text.mf_desfire_poller_read_applications,"ax",%progbits
	.align	1
	.global	mf_desfire_poller_read_applications
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_poller_read_applications, %function
mf_desfire_poller_read_applications:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L175
.L182:
	mov	ip, #2
	.syntax unified
	sukima1415:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L175:
	cmp	r2, #0
	beq	.L182
	mov	r0, r1
	bl	simple_array_get_count
	mov	r4, r0
	cbz	r0, .L177
	mov	r1, r0
	mov	fp, #0
	mov	r0, r6
	ldr	r9, .L183
	ldr	r8, .L183+4
	ldr	r10, .L183+8
	bl	simple_array_init
	mov	r0, fp
.L178:
	cmp	fp, r4
	bne	.L180
.L177:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L180:
	mov	r3, fp
	mov	r2, r9
	mov	r1, r8
	movs	r0, #5
	bl	furi_log_print_format
	mov	r1, fp
	mov	r0, r7
	bl	simple_array_cget
	mov	r1, r0
	mov	r0, r5
	bl	mf_desfire_poller_select_application
	cbnz	r0, .L179
	mov	r3, fp
	mov	r2, r10
	mov	r1, r8
	movs	r0, #5
	bl	furi_log_print_format
	mov	r1, fp
	mov	r0, r6
	bl	simple_array_get
	mov	r1, r0
	mov	r0, r5
	bl	mf_desfire_poller_read_application
.L179:
	add	fp, fp, #1
	b	.L178
.L184:
	.align	2
.L183:
	.word	.LC7
	.word	.LC1
	.word	.LC8
	.size	mf_desfire_poller_read_applications, .-mf_desfire_poller_read_applications
	.section	.rodata.CSWTCH.31,"a"
	.type	CSWTCH.31, %object
	.size	CSWTCH.31, 4
CSWTCH.31:
	.byte	-53
	.byte	-52
	.byte	-63
	.byte	-64
