@ Main firmware build of lib/nfc/protocols/type_4_tag/type_4_tag_poller_i.c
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
	.file	"type_4_tag_poller_i.c"
	.text
	.section	.rodata.type_4_tag_apdu_trx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"APDU failed: %02X%02X\000"
.LC1:
	.ascii	"Type4TagPoller\000"
	.section	.text.type_4_tag_apdu_trx,"ax",%progbits
	.align	1
	.global	type_4_tag_apdu_trx
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_apdu_trx, %function
type_4_tag_apdu_trx:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima13:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	mov	r0, r2
	bl	bit_buffer_reset
	ldr	r0, [r5]
	mov	r2, r4
	mov	r1, r6
	bl	iso14443_4a_poller_send_block
	mov	r5, r0
	mov	r0, r6
	bl	bit_buffer_reset
	cbz	r5, .L3
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	type_4_tag_process_error
.L3:
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	mov	r6, r0
	bls	.L5
	sub	r8, r0, #2
	mov	r1, r8
	mov	r0, r4
	bl	bit_buffer_get_byte
	subs	r1, r6, #1
	strb	r0, [sp, #12]
	mov	r7, r0
	mov	r0, r4
	bl	bit_buffer_get_byte
	mov	r1, r8
	strb	r0, [sp, #13]
	mov	r6, r0
	mov	r0, r4
	bl	bit_buffer_set_size_bytes
	ldr	r1, .L10
	movs	r2, #2
	add	r0, sp, #12
	bl	memcmp
	cbz	r0, .L6
	ldr	r2, .L10+4
	ldr	r1, .L10+8
	str	r6, [sp]
	mov	r3, r7
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #6
.L6:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L5:
	movs	r5, #4
	b	.L6
.L11:
	.align	2
.L10:
	.word	success.4
	.word	.LC0
	.word	.LC1
	.size	type_4_tag_apdu_trx, .-type_4_tag_apdu_trx
	.section	.text.type_4_tag_poller_iso_select_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_iso_select_file, %function
type_4_tag_poller_iso_select_file:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	add	r3, sp, #4
	mov	r0, r1
	movs	r2, #2
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	ldr	r0, [r4, #12]
	ldr	r1, .L14
	movs	r2, #5
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #12]
	add	r1, sp, #4
	movs	r2, #2
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #12]
	mov	r0, r4
	bl	type_4_tag_apdu_trx
	cmp	r0, #6
	it	eq
	moveq	r0, #7
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	type_4_tag_iso_select_file_apdu.2
	.size	type_4_tag_poller_iso_select_file, .-type_4_tag_poller_iso_select_file
	.section	.rodata.type_4_tag_poller_iso_read.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"File too large: %zu bytes\000"
@ Furi log format
.LC3:
	.ascii	"Wrong chunk len: %zu != %zu\000"
	.section	.text.type_4_tag_poller_iso_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_iso_read, %function
type_4_tag_poller_iso_read:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r3
	ldr	r3, [r0, #8]
	mov	r5, r2
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	sub	sp, sp, #20
	mov	r4, r0
	mov	r7, r1
	cbz	r2, .L25
	ldrh	r8, [r3, #18]
	cmp	r8, #246
	it	cs
	movcs	r8, #246
	uxtb	r8, r8
.L17:
	add	r3, r8, #32640
	adds	r2, r7, r5
	adds	r3, r3, #125
	cmp	r2, r3
	bhi	.L27
	ldr	r10, .L28+12
.L18:
	cbnz	r5, .L24
	mov	r0, r5
	b	.L19
.L25:
	mov	r8, #246
	b	.L17
.L27:
	movs	r0, #2
	ldr	r2, .L28
	ldr	r1, .L28+4
	mov	r3, r5
	bl	furi_log_print_format
	movs	r0, #5
.L19:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L24:
	cmp	r5, r8
	add	r3, sp, #12
	mov	r2, #2
	mov	r0, r7
	mov	r1, #0
	mov	fp, r5
	it	cs
	movcs	fp, r8
	bl	bit_lib_num_to_bytes_be
	ldr	r0, [r4, #12]
	movs	r2, #2
	mov	r1, r10
	bl	bit_buffer_append_bytes
	movs	r2, #2
	ldr	r0, [r4, #12]
	add	r1, sp, #12
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #12]
	uxtb	r1, fp
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	mov	r0, r4
	bl	type_4_tag_apdu_trx
	cmp	r0, #0
	bne	.L19
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	mov	r6, r0
	cmp	r6, fp
	ldr	r0, [r4, #16]
	beq	.L23
	bl	bit_buffer_get_size_bytes
	ldr	r2, .L28+8
	ldr	r1, .L28+4
	str	fp, [sp]
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
	movs	r0, #4
	b	.L19
.L23:
	bl	bit_buffer_get_data
	uxtah	r7, r7, r6
	mov	r1, r0
	mov	r2, r6
	mov	r0, r9
	add	r9, r9, r6
	subs	r6, r5, r6
	bl	memcpy
	uxth	r7, r7
	uxth	r5, r6
	b	.L18
.L29:
	.align	2
.L28:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	type_4_tag_iso_read_apdu.1
	.size	type_4_tag_poller_iso_read, .-type_4_tag_poller_iso_read
	.section	.text.type_4_tag_poller_iso_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_iso_write, %function
type_4_tag_poller_iso_write:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r9, r3
	ldr	r3, [r0, #8]
	mov	r5, r2
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	mov	r4, r0
	mov	r6, r1
	cbz	r2, .L39
	ldrh	r7, [r3, #20]
	cmp	r7, #246
	it	cs
	movcs	r7, #246
	uxtb	r7, r7
.L31:
	add	r3, r7, #32640
	adds	r2, r6, r5
	adds	r3, r3, #125
	cmp	r2, r3
	bhi	.L42
	ldr	r10, .L43+8
.L32:
	cbnz	r5, .L38
	mov	r0, r5
	b	.L33
.L39:
	movs	r7, #246
	b	.L31
.L42:
	movs	r0, #2
	ldr	r2, .L43
	ldr	r1, .L43+4
	mov	r3, r5
	bl	furi_log_print_format
	movs	r0, #5
.L33:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L38:
	cmp	r5, r7
	add	r3, sp, #4
	mov	r2, #2
	mov	r0, r6
	mov	r1, #0
	mov	r8, r5
	it	cs
	movcs	r8, r7
	bl	bit_lib_num_to_bytes_be
	ldr	r0, [r4, #12]
	movs	r2, #2
	mov	r1, r10
	bl	bit_buffer_append_bytes
	movs	r2, #2
	ldr	r0, [r4, #12]
	add	r1, sp, #4
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #12]
	uxtb	r1, r8
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	mov	r2, r8
	mov	r1, r9
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #12]
	mov	r0, r4
	bl	type_4_tag_apdu_trx
	cmp	r0, #6
	beq	.L40
	cmp	r0, #0
	bne	.L33
	add	r6, r6, r8
	add	r9, r9, r8
	sub	r8, r5, r8
	uxth	r6, r6
	uxth	r5, r8
	b	.L32
.L40:
	movs	r0, #8
	b	.L33
.L44:
	.align	2
.L43:
	.word	.LC2
	.word	.LC1
	.word	type_4_tag_iso_write_apdu.0
	.size	type_4_tag_poller_iso_write, .-type_4_tag_poller_iso_write
	.section	.rodata.type_4_tag_poller_detect_platform.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Detect NTAG4xx\000"
@ Furi log format
.LC5:
	.ascii	"Detect DESFire\000"
	.section	.text.type_4_tag_poller_detect_platform,"ax",%progbits
	.align	1
	.global	type_4_tag_poller_detect_platform
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_detect_platform, %function
type_4_tag_poller_detect_platform:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #28
	cbnz	r0, .L46
	mov	ip, #2
	.syntax unified
	sukima401:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	movs	r3, #0
	str	r3, [sp, #8]
	ldr	r3, [r0]
	str	r3, [sp, #16]
	movs	r4, #1
	add	r3, sp, #4
	mov	r9, #2
	str	r3, [sp, #20]
	strb	r4, [sp, #4]
	strb	r9, [sp, #12]
	bl	nfc_device_alloc
	ldr	fp, .L53+12
	ldr	r2, .L53
	ldr	r1, .L53+4
	mov	r6, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [fp]
	ldr	r0, [r5]
	blx	r3
	add	r8, sp, #12
	ldr	r7, [fp, #16]
	mov	r3, r0
	mov	r10, r0
	ldm	r8, {r0, r1, r2}
	blx	r7
	ldr	r7, [fp, #4]
	cbnz	r0, .L47
	mov	r0, r10
	ldr	r10, .L53+16
	blx	r7
	ldr	r2, .L53+8
	ldr	r1, .L53+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r10]
	ldr	r0, [r5]
	blx	r3
	mov	r1, r4
	mov	r7, r0
	bl	mf_desfire_poller_set_command_mode
	ldm	r8, {r0, r1, r2}
	ldr	r4, [r10, #16]
	mov	r3, r7
	blx	r4
	ldr	r8, [r10, #4]
	mov	r4, r0
	cbnz	r0, .L48
	mov	r0, r7
	blx	r8
	ldr	r3, [r5, #8]
	ldr	r0, [r3, #12]
	bl	furi_string_reset
	movs	r7, #5
.L51:
	ldr	r3, [r5, #8]
	mov	r0, r6
	strb	r4, [r3, #9]
	bl	nfc_device_free
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L47:
	ldr	r3, [fp, #20]
	mov	r0, r10
	blx	r3
	movs	r1, #12
	mov	r2, r0
	mov	r0, r6
	bl	nfc_device_set_data
	mov	r0, r10
	blx	r7
.L50:
	ldr	r3, [r5, #8]
	movs	r1, #0
	mov	r0, r6
	ldr	r7, [r3, #12]
	bl	nfc_device_get_name
	mov	r1, r0
	mov	r0, r7
	bl	furi_string_set_str
	movs	r7, #0
	b	.L51
.L48:
	ldr	r3, [r10, #20]
	mov	r0, r7
	blx	r3
	movs	r1, #9
	mov	r2, r0
	mov	r0, r6
	bl	nfc_device_set_data
	mov	r0, r7
	blx	r8
	mov	r4, r9
	b	.L50
.L54:
	.align	2
.L53:
	.word	.LC4
	.word	.LC1
	.word	.LC5
	.word	ntag4xx_poller
	.word	mf_desfire_poller
	.size	type_4_tag_poller_detect_platform, .-type_4_tag_poller_detect_platform
	.section	.rodata.type_4_tag_poller_select_app.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Select application\000"
	.section	.text.type_4_tag_poller_select_app,"ax",%progbits
	.align	1
	.global	type_4_tag_poller_select_app
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_select_app, %function
type_4_tag_poller_select_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L56
	mov	ip, #2
	.syntax unified
	sukima541:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldr	r2, .L58
	ldr	r1, .L58+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #12]
	ldr	r1, .L58+8
	movs	r2, #4
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #12]
	movs	r1, #7
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	ldr	r1, .L58+12
	movs	r2, #7
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #12]
	mov	r0, r4
	bl	type_4_tag_apdu_trx
	cmp	r0, #6
	it	eq
	moveq	r0, #7
	pop	{r4, pc}
.L59:
	.align	2
.L58:
	.word	.LC6
	.word	.LC1
	.word	type_4_tag_iso_select_name_apdu.3
	.word	type_4_tag_iso_df_name
	.size	type_4_tag_poller_select_app, .-type_4_tag_poller_select_app
	.section	.rodata.type_4_tag_poller_read_cc.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Select CC\000"
@ Furi log format
.LC8:
	.ascii	"Read CC len\000"
@ Furi log format
.LC9:
	.ascii	"Read CC\000"
@ Furi log format
.LC10:
	.ascii	"Detected NDEF file ID %04X\000"
	.section	.text.type_4_tag_poller_read_cc,"ax",%progbits
	.align	1
	.global	type_4_tag_poller_read_cc
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_read_cc, %function
type_4_tag_poller_read_cc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #8
	mov	r5, r0
	add	r7, sp, #0
	cbnz	r0, .L61
	mov	ip, #2
	.syntax unified
	sukima594:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	ldr	r2, .L64
	ldr	r1, .L64+4
	movs	r0, #5
	bl	furi_log_print_format
	movw	r1, #57603
	mov	r0, r5
	bl	type_4_tag_poller_iso_select_file
	mov	r8, sp
	mov	r4, r0
	cbnz	r0, .L62
	ldr	r2, .L64+8
	ldr	r1, .L64+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r1, r4
	adds	r3, r7, #4
	movs	r2, #2
	mov	r0, r5
	bl	type_4_tag_poller_iso_read
	mov	r4, r0
	cbnz	r0, .L62
	movs	r1, #2
	adds	r0, r7, #4
	bl	bit_lib_bytes_to_num_be
	ldr	r2, .L64+12
	ldr	r1, .L64+4
	uxth	r6, r0
	movs	r0, #5
	bl	furi_log_print_format
	adds	r3, r6, #7
	lsrs	r3, r3, #3
	sub	r3, r8, r3, lsl #3
	mov	r1, r4
	mov	sp, r3
	mov	r2, r6
	mov	r0, r5
	bl	type_4_tag_poller_iso_read
	mov	r4, r0
	cbnz	r0, .L62
	ldr	r0, [r5, #8]
	mov	r2, r6
	mov	r1, sp
	bl	type_4_tag_cc_parse
	mov	r4, r0
	cbnz	r0, .L62
	ldr	r3, [r5, #8]
	ldr	r1, .L64+4
	movs	r2, #1
	strb	r2, [r3, #8]
	movs	r0, #5
	ldrh	r3, [r3, #22]
	ldr	r2, .L64+16
	bl	furi_log_print_format
.L62:
	mov	r0, r4
	mov	sp, r8
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L65:
	.align	2
.L64:
	.word	.LC7
	.word	.LC1
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.size	type_4_tag_poller_read_cc, .-type_4_tag_poller_read_cc
	.section	.rodata.type_4_tag_poller_read_ndef.str1.1,"aMS",%progbits,1
@ Furi log format
.LC11:
	.ascii	"Select NDEF\000"
@ Furi log format
.LC12:
	.ascii	"Read NDEF len\000"
@ Furi log format
.LC13:
	.ascii	"NDEF file is empty\000"
@ Furi log format
.LC14:
	.ascii	"Read NDEF\000"
@ Furi log format
.LC15:
	.ascii	"Read %hu bytes from NDEF file %04X\000"
	.section	.text.type_4_tag_poller_read_ndef,"ax",%progbits
	.align	1
	.global	type_4_tag_poller_read_ndef
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_read_ndef, %function
type_4_tag_poller_read_ndef:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L67
	mov	ip, #2
	.syntax unified
	sukima699:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L67:
	ldr	r2, .L71
	ldr	r1, .L71+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	mov	r0, r5
	ldrh	r1, [r3, #22]
	bl	type_4_tag_poller_iso_select_file
	mov	r4, r0
	cbnz	r0, .L70
	ldr	r2, .L71+8
	ldr	r1, .L71+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r1, r4
	add	r3, sp, #12
	movs	r2, #2
	mov	r0, r5
	bl	type_4_tag_poller_iso_read
	mov	r4, r0
	cbnz	r0, .L70
	movs	r1, #2
	add	r0, sp, #12
	bl	bit_lib_bytes_to_num_be
	uxth	r6, r0
	cbnz	r6, .L69
	ldr	r2, .L71+12
	ldr	r1, .L71+4
	movs	r0, #5
	bl	furi_log_print_format
.L70:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L69:
	ldr	r2, .L71+16
	ldr	r1, .L71+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	mov	r1, r6
	ldr	r0, [r3, #28]
	bl	simple_array_init
	ldr	r3, [r5, #8]
	ldr	r0, [r3, #28]
	bl	simple_array_get_data
	mov	r2, r6
	mov	r3, r0
	movs	r1, #2
	mov	r0, r5
	bl	type_4_tag_poller_iso_read
	mov	r4, r0
	cmp	r0, #0
	bne	.L70
	ldr	r3, [r5, #8]
	ldr	r2, .L71+20
	ldrh	r3, [r3, #22]
	str	r3, [sp]
	ldr	r1, .L71+4
	mov	r3, r6
	movs	r0, #5
	bl	furi_log_print_format
	b	.L70
.L72:
	.align	2
.L71:
	.word	.LC11
	.word	.LC1
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.size	type_4_tag_poller_read_ndef, .-type_4_tag_poller_read_ndef
	.section	.rodata.type_4_tag_poller_create_app.str1.1,"aMS",%progbits,1
@ Furi log format
.LC16:
	.ascii	"Select DESFire PICC\000"
@ Furi log format
.LC17:
	.ascii	"Create DESFire T4T app\000"
	.section	.text.type_4_tag_poller_create_app,"ax",%progbits
	.align	1
	.global	type_4_tag_poller_create_app
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_create_app, %function
type_4_tag_poller_create_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r3, [r0, #8]
	ldrb	r3, [r3, #9]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L78
	ldr	r6, .L85
	ldr	r0, [r0]
	ldr	r3, [r6]
	blx	r3
	movs	r1, #1
	mov	r5, r0
	bl	mf_desfire_poller_set_command_mode
	ldr	r1, .L85+4
	ldr	r2, .L85+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, .L85+12
	mov	r0, r5
	bl	mf_desfire_poller_select_application
	cbz	r0, .L75
.L77:
	movs	r4, #2
.L76:
	ldr	r3, [r6, #4]
	mov	r0, r5
	blx	r3
.L74:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L75:
	ldr	r2, .L85+16
	ldr	r1, .L85+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #7
	str	r3, [sp, #4]
	ldr	r3, .L85+20
	str	r3, [sp]
	ldr	r2, .L85+24
	ldr	r1, .L85+28
	movw	r3, #57616
	mov	r0, r5
	bl	mf_desfire_poller_create_application
	mov	r4, r0
	cmp	r0, #0
	beq	.L76
	and	r4, r0, #253
	cmp	r4, #1
	beq	.L77
	movs	r4, #8
	b	.L76
.L78:
	movs	r4, #5
	b	.L74
.L86:
	.align	2
.L85:
	.word	mf_desfire_poller
	.word	.LC1
	.word	.LC16
	.word	mf_des_picc_app_id
	.word	.LC17
	.word	type_4_tag_iso_df_name
	.word	mf_des_t4t_app_key_settings
	.word	mf_des_t4t_app_id
	.size	type_4_tag_poller_create_app, .-type_4_tag_poller_create_app
	.section	.rodata.type_4_tag_poller_create_cc.str1.1,"aMS",%progbits,1
@ Furi log format
.LC18:
	.ascii	"Create DESFire CC\000"
@ Furi log format
.LC19:
	.ascii	"Write DESFire CC\000"
	.section	.text.type_4_tag_poller_create_cc,"ax",%progbits
	.align	1
	.global	type_4_tag_poller_create_cc
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_create_cc, %function
type_4_tag_poller_create_cc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r3, [r0, #8]
	ldrb	r4, [r3, #9]	@ zero_extendqisi2
	cmp	r4, #2
	sub	sp, sp, #20
	mov	r5, r0
	bne	.L92
	ldr	r7, .L95
	ldr	r0, [r0]
	ldr	r3, [r7]
	blx	r3
	movs	r1, #1
	mov	r6, r0
	bl	mf_desfire_poller_set_command_mode
	ldr	r2, .L95+4
	ldr	r1, .L95+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r2, .L95+12
	movw	r3, #57603
	movs	r1, #1
	mov	r0, r6
	bl	mf_desfire_poller_create_file
	cbz	r0, .L89
	and	r3, r0, #253
	cmp	r3, #1
	it	ne
	movne	r4, #8
.L91:
	ldr	r3, [r7, #4]
	mov	r0, r6
	blx	r3
.L88:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L89:
	ldr	r2, .L95+16
	ldr	r1, .L95+8
	movs	r0, #5
	bl	furi_log_print_format
	movw	r1, #57603
	mov	r0, r5
	bl	type_4_tag_poller_iso_select_file
	mov	r4, r0
	cmp	r0, #0
	bne	.L91
	ldr	r2, .L95+20
	ldr	r1, .L95+8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r5, #8]
	ldr	r2, .L95+24
	movs	r3, #32
	strb	r3, [r0, #16]
	movs	r3, #58
	strh	r3, [r0, #18]	@ movhi
	movw	r3, #2046
	strd	r2, r3, [r0, #20]
	movs	r3, #1
	strb	r3, [r0, #8]
	movs	r2, #15
	mov	r1, sp
	bl	type_4_tag_cc_dump
	mov	r1, r4
	mov	r3, sp
	movs	r2, #15
	mov	r0, r5
	bl	type_4_tag_poller_iso_write
	mov	r4, r0
	b	.L91
.L92:
	movs	r4, #5
	b	.L88
.L96:
	.align	2
.L95:
	.word	mf_desfire_poller
	.word	.LC18
	.word	.LC1
	.word	mf_des_t4t_cc_file
	.word	.LC7
	.word	.LC19
	.word	-519831500
	.size	type_4_tag_poller_create_cc, .-type_4_tag_poller_create_cc
	.section	.rodata.type_4_tag_poller_create_ndef.str1.1,"aMS",%progbits,1
@ Furi log format
.LC20:
	.ascii	"Create DESFire NDEF\000"
	.section	.text.type_4_tag_poller_create_ndef,"ax",%progbits
	.align	1
	.global	type_4_tag_poller_create_ndef
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_create_ndef, %function
type_4_tag_poller_create_ndef:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r3, [r0, #8]
	ldrb	r7, [r3, #9]	@ zero_extendqisi2
	cmp	r7, #2
	sub	sp, sp, #52
	mov	r4, r0
	bne	.L102
	ldr	r6, .L109
	ldr	r0, [r0]
	ldr	r3, [r6]
	blx	r3
	movs	r1, #1
	mov	r5, r0
	bl	mf_desfire_poller_set_command_mode
	ldr	r2, .L109+4
	ldr	r1, .L109+8
	movs	r0, #5
	bl	furi_log_print_format
	movs	r2, #48
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movw	r3, #61152
	strh	r3, [sp, #2]	@ movhi
	movs	r3, #1
	strb	r3, [sp, #30]
	ldr	r3, [r4, #8]
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	cbz	r2, .L103
	ldrh	r3, [r3, #24]
	adds	r3, r3, #2
.L99:
	str	r3, [sp, #32]
	mov	r2, sp
	movw	r3, #57604
	movs	r1, #2
	mov	r0, r5
	bl	mf_desfire_poller_create_file
	mov	r4, r0
	cbz	r0, .L100
	and	r4, r0, #253
	cmp	r4, #1
	ite	eq
	moveq	r4, r7
	movne	r4, #8
.L100:
	ldr	r3, [r6, #4]
	mov	r0, r5
	blx	r3
.L98:
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L103:
	mov	r3, #2048
	b	.L99
.L102:
	movs	r4, #5
	b	.L98
.L110:
	.align	2
.L109:
	.word	mf_desfire_poller
	.word	.LC20
	.word	.LC1
	.size	type_4_tag_poller_create_ndef, .-type_4_tag_poller_create_ndef
	.section	.rodata.type_4_tag_poller_write_ndef.str1.1,"aMS",%progbits,1
@ Furi log format
.LC21:
	.ascii	"Write NDEF len\000"
@ Furi log format
.LC22:
	.ascii	"Write NDEF\000"
@ Furi log format
.LC23:
	.ascii	"Wrote %hu bytes to NDEF file %04X\000"
	.section	.text.type_4_tag_poller_write_ndef,"ax",%progbits
	.align	1
	.global	type_4_tag_poller_write_ndef
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_poller_write_ndef, %function
type_4_tag_poller_write_ndef:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r0
	sub	sp, sp, #20
	cbnz	r0, .L112
	mov	ip, #2
	.syntax unified
	sukima1097:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L112:
	ldr	r2, .L116
	ldr	r1, .L116+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	mov	r0, r5
	ldrh	r1, [r3, #22]
	bl	type_4_tag_poller_iso_select_file
	mov	r4, r0
	cbnz	r0, .L115
	ldr	r2, .L116+8
	ldr	r1, .L116+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	ldr	r0, [r3, #28]
	bl	simple_array_get_count
	uxth	r7, r0
	mov	r1, r4
	add	r3, sp, #12
	movs	r2, #2
	mov	r6, r0
	mov	r0, r7
	bl	bit_lib_num_to_bytes_be
	mov	r1, r4
	add	r3, sp, #12
	movs	r2, #2
	mov	r0, r5
	bl	type_4_tag_poller_iso_write
	mov	r4, r0
	cbnz	r0, .L115
	cbnz	r7, .L114
	ldr	r2, .L116+12
	ldr	r1, .L116+4
	movs	r0, #5
	bl	furi_log_print_format
.L115:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L114:
	ldr	r2, .L116+16
	ldr	r1, .L116+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	ldr	r0, [r3, #28]
	bl	simple_array_get_data
	mov	r2, r7
	mov	r3, r0
	movs	r1, #2
	mov	r0, r5
	bl	type_4_tag_poller_iso_write
	mov	r4, r0
	cmp	r0, #0
	bne	.L115
	ldr	r3, [r5, #8]
	ldr	r2, .L116+20
	ldrh	r3, [r3, #22]
	str	r3, [sp]
	ldr	r1, .L116+4
	uxth	r3, r6
	movs	r0, #5
	bl	furi_log_print_format
	b	.L115
.L117:
	.align	2
.L116:
	.word	.LC11
	.word	.LC1
	.word	.LC21
	.word	.LC13
	.word	.LC22
	.word	.LC23
	.size	type_4_tag_poller_write_ndef, .-type_4_tag_poller_write_ndef
	.section	.rodata.type_4_tag_iso_write_apdu.0,"a"
	.type	type_4_tag_iso_write_apdu.0, %object
	.size	type_4_tag_iso_write_apdu.0, 2
type_4_tag_iso_write_apdu.0:
	.ascii	"\000\326"
	.section	.rodata.type_4_tag_iso_read_apdu.1,"a"
	.type	type_4_tag_iso_read_apdu.1, %object
	.size	type_4_tag_iso_read_apdu.1, 2
type_4_tag_iso_read_apdu.1:
	.ascii	"\000\260"
	.section	.rodata.type_4_tag_iso_select_file_apdu.2,"a"
	.type	type_4_tag_iso_select_file_apdu.2, %object
	.size	type_4_tag_iso_select_file_apdu.2, 5
type_4_tag_iso_select_file_apdu.2:
	.ascii	"\000\244\000\014\002"
	.section	.rodata.type_4_tag_iso_select_name_apdu.3,"a"
	.type	type_4_tag_iso_select_name_apdu.3, %object
	.size	type_4_tag_iso_select_name_apdu.3, 4
type_4_tag_iso_select_name_apdu.3:
	.ascii	"\000\244\004\014"
	.section	.rodata.success.4,"a"
	.type	success.4, %object
	.size	success.4, 2
success.4:
	.ascii	"\220\000"
	.section	.rodata.mf_des_t4t_cc_file,"a"
	.align	2
	.type	mf_des_t4t_cc_file, %object
	.size	mf_des_t4t_cc_file, 48
mf_des_t4t_cc_file:
	.byte	0
	.byte	0
	.short	-4370
	.space	26
	.byte	1
	.space	1
	.word	15
	.space	12
	.section	.rodata.mf_des_t4t_app_key_settings,"a"
	.type	mf_des_t4t_app_key_settings, %object
	.size	mf_des_t4t_app_key_settings, 7
mf_des_t4t_app_key_settings:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	0
	.byte	1
	.byte	0
	.section	.rodata.mf_des_t4t_app_id,"a"
	.type	mf_des_t4t_app_id, %object
	.size	mf_des_t4t_app_id, 3
mf_des_t4t_app_id:
	.ascii	"\020\356\356"
	.section	.rodata.mf_des_picc_app_id,"a"
	.type	mf_des_picc_app_id, %object
	.size	mf_des_picc_app_id, 3
mf_des_picc_app_id:
	.space	3
