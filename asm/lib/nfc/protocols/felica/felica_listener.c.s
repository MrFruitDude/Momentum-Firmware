@ Main firmware build of lib/nfc/protocols/felica/felica_listener.c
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
	.file	"felica_listener.c"
	.text
	.section	.text.felica_listener_set_callback,"ax",%progbits
	.align	1
	.global	felica_listener_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_set_callback, %function
felica_listener_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	felica_listener_set_callback, .-felica_listener_set_callback
	.section	.text.felica_listener_get_data,"ax",%progbits
	.align	1
	.global	felica_listener_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_get_data, %function
felica_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	felica_listener_get_data, .-felica_listener_get_data
	.section	.text.felica_listener_alloc,"ax",%progbits
	.align	1
	.global	felica_listener_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_alloc, %function
felica_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r0, #484
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	strd	r6, r5, [r0]
	movs	r0, #128
	bl	bit_buffer_alloc
	str	r0, [r4, #456]
	movs	r0, #128
	bl	bit_buffer_alloc
	str	r0, [r4, #460]
	add	r0, r4, #12
	bl	mbedtls_des3_init
	ldr	r0, [r4]
	movs	r1, #0
	bl	nfc_set_fdt_listen_fc
	ldr	r7, [r4, #4]
	add	ip, r4, #432
	add	r3, r7, #434
	add	lr, r7, #450
.L4:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r2, ip
	stmia	r2!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, lr
	mov	ip, r2
	bne	.L4
	movs	r3, #0
	ldr	r0, [r4]
	strb	r3, [r7, #488]
	movs	r2, #3
	movs	r1, #1
	bl	nfc_config
	ldrh	r3, [r5, #380]
	str	r3, [sp, #4]
	movs	r2, #8
	str	r2, [sp]
	adds	r3, r5, r2
	mov	r1, r5
	mov	r0, r6
	bl	nfc_felica_listener_set_sensf_res_data
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	felica_listener_alloc, .-felica_listener_alloc
	.section	.text.felica_listener_free,"ax",%progbits
	.align	1
	.global	felica_listener_free
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_free, %function
felica_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #456]
	bl	bit_buffer_free
	ldr	r0, [r4, #460]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	felica_listener_free, .-felica_listener_free
	.section	.rodata.felica_listener_run.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Field On\000"
.LC1:
	.ascii	"FelicaListener\000"
@ Furi log format
.LC2:
	.ascii	"Activated\000"
@ Furi log format
.LC3:
	.ascii	"Field Off\000"
@ Furi log format
.LC4:
	.ascii	"Rx Done\000"
@ Furi log format
.LC5:
	.ascii	"Wrong CRC\000"
@ Furi log format
.LC6:
	.ascii	"Wrong request length\000"
@ Furi log format
.LC7:
	.ascii	"Error when handling Polling with System"
	.ascii	" Code: %2X\000"
@ Furi log format
.LC8:
	.ascii	"Hardware Polling command leaking throug"
	.ascii	"h\000"
@ Furi log format
.LC9:
	.ascii	"Wrong IDm\000"
@ Furi log format
.LC10:
	.ascii	"Read cmd\000"
@ Furi log format
.LC11:
	.ascii	"Write cmd\000"
@ Furi log format
.LC12:
	.ascii	"FeliCa incorrect command\000"
@ Furi log format
.LC13:
	.ascii	"Processing error: %2X\000"
	.section	.text.felica_listener_run,"ax",%progbits
	.align	1
	.global	felica_listener_run
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_listener_run, %function
felica_listener_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r8, r2
	bne	.L8
	ldr	r2, .L66
.L62:
	ldr	r1, .L66+4
	movs	r0, #5
	bl	furi_log_print_format
.L9:
	movs	r4, #0
.L11:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L8:
	cmp	r3, #7
	bne	.L10
	movs	r3, #1
	ldr	r2, .L66+8
	strb	r3, [r4, #8]
	b	.L62
.L10:
	cmp	r3, #2
	bne	.L12
	movs	r3, #0
	ldr	r2, .L66+12
	ldr	r1, .L66+4
	strb	r3, [r4, #8]
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r4
	bl	felica_listener_reset
	b	.L9
.L12:
	cmp	r3, #6
	bne	.L9
	movs	r0, #5
	ldr	r2, .L66+16
	ldr	r1, .L66+4
	bl	furi_log_print_format
	ldr	r0, [r8, #4]
	bl	felica_crc_check
	cbnz	r0, .L13
	ldr	r2, .L66+20
.L63:
	ldr	r1, .L66+4
	movs	r0, #2
	bl	furi_log_print_format
.L14:
	movs	r4, #0
.L16:
	ldr	r0, [r8, #4]
	bl	bit_buffer_reset
	b	.L11
.L13:
	ldr	r0, [r8, #4]
	bl	bit_buffer_get_data
	mov	r5, r0
	ldr	r0, [r8, #4]
	bl	bit_buffer_get_size_bytes
	ldrb	r3, [r5]	@ zero_extendqisi2
	subs	r0, r0, #2
	uxtb	r0, r0
	cmp	r3, r0
	beq	.L15
.L17:
	ldr	r2, .L66+24
	b	.L63
.L15:
	mov	r1, r5
	mov	r0, r4
	bl	felica_listener_check_block_list_size
	cmp	r0, #0
	beq	.L17
	ldrb	r1, [r5, #1]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L18
	ldr	r0, [r4]
	bl	nfc_felica_listener_timer_anticol_start
	ldrh	r7, [r5, #2]	@ unaligned
	movw	r3, #65535
	cmp	r7, r3
	beq	.L19
	movw	r3, #64530
	cmp	r7, r3
	beq	.L20
	movw	r3, #64767
	cmp	r7, r3
	bne	.L21
.L65:
	ldr	r3, [r4, #4]
	ldrb	r3, [r3, #437]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L44
.L23:
	movs	r4, #1
	b	.L16
.L20:
	ldr	r3, [r4, #4]
	ldrb	r3, [r3, #437]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L23
.L22:
	movs	r0, #20
	bl	malloc
	ldr	r3, [r4, #4]
	mov	r2, r3
	mov	r6, r0
	ldmia	r2!, {r0, r1}
	mov	r3, r2
	str	r0, [r6, #2]	@ unaligned
	str	r1, [r6, #6]	@ unaligned
	ldmia	r3!, {r0, r1}
	mov	r3, #276
	strh	r3, [r6]	@ movhi
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	str	r0, [r6, #10]	@ unaligned
	cmp	r3, #1
	str	r1, [r6, #14]	@ unaligned
	bne	.L25
	strh	r7, [r6, #18]	@ movhi
.L26:
	ldr	r0, [r4, #456]
	bl	bit_buffer_reset
	ldrb	r2, [r6]	@ zero_extendqisi2
	ldr	r0, [r4, #456]
	mov	r1, r6
	bl	bit_buffer_append_bytes
	mov	r0, r6
	bl	free
	ldr	r1, [r4, #456]
	mov	r0, r4
	bl	felica_listener_frame_exchange
	cmp	r0, #9
	mov	r3, r0
	beq	.L23
	cmp	r0, #0
	beq	.L14
	ldr	r2, .L66+28
.L64:
	ldr	r1, .L66+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L14
.L21:
	movw	r3, #65298
	cmp	r7, r3
	beq	.L65
	movw	r3, #46216
	cmp	r7, r3
	beq	.L22
	movw	r2, #46335
	cmp	r7, r2
	beq	.L45
	movw	r2, #65416
	cmp	r7, r2
	bne	.L23
.L45:
	mov	r7, r3
	b	.L22
.L44:
	movw	r7, #64530
	b	.L22
.L25:
	cmp	r3, #2
	itete	eq
	moveq	r3, #33536
	movne	r3, #18
	strheq	r3, [r6, #18]	@ movhi
	strbne	r3, [r6]
	b	.L26
.L19:
	ldr	r2, .L66+32
	b	.L63
.L18:
	adds	r7, r5, #2
	mov	r1, r7
	mov	r0, r4
	bl	felica_listener_check_idm
	cbnz	r0, .L29
	ldr	r2, .L66+36
	b	.L63
.L29:
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
	cmp	r3, #6
	beq	.L30
	cmp	r3, #8
	beq	.L31
	ldr	r2, .L66+40
	ldr	r1, .L66+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #1
	b	.L41
.L30:
	ldr	r2, .L66+44
	ldr	r1, .L66+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #77
	bl	malloc
	ldr	r3, [r5, #2]	@ unaligned
	str	r3, [r0, #2]	@ unaligned
	ldr	r3, [r7, #4]	@ unaligned
	str	r3, [r0, #6]	@ unaligned
	movw	r3, #1804
	mov	r6, r0
	strh	r3, [r0]	@ movhi
	mov	r2, r0
	mov	r1, r5
	mov	r0, r4
	bl	felica_listener_validate_read_request_and_set_sf
	cbz	r0, .L33
	ldrb	r3, [r5, #13]	@ zero_extendqisi2
	strb	r3, [r6, #12]
	ldrb	r3, [r6]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r6]
.L34:
	movs	r7, #0
	mov	r1, r5
	strb	r7, [r4, #454]
	str	r7, [r4, #450]	@ unaligned
	mov	r0, r4
	bl	felica_listener_block_list_item_get_first
	mov	r5, r0
.L35:
	ldrb	r3, [r6, #12]	@ zero_extendqisi2
	uxtb	r9, r7
	cmp	r3, r9
	bhi	.L36
.L38:
	ldr	r0, [r4, #456]
	bl	bit_buffer_reset
	ldrb	r2, [r6]	@ zero_extendqisi2
	ldr	r0, [r4, #456]
	mov	r1, r6
	bl	bit_buffer_append_bytes
	mov	r0, r6
	bl	free
	ldr	r1, [r4, #456]
	mov	r0, r4
	bl	felica_listener_frame_exchange
	mov	r3, r0
	cmp	r0, #0
	beq	.L14
.L41:
	ldr	r2, .L66+48
	b	.L64
.L33:
	strb	r0, [r6, #12]
	b	.L34
.L36:
	add	r3, r4, r9
	ldrb	r0, [r5, #1]	@ zero_extendqisi2
	strb	r0, [r3, #450]
	bl	felica_listener_get_read_block_handler
	ldrb	r1, [r5, #1]	@ zero_extendqisi2
	mov	r10, r0
	mov	r3, r6
	mov	r2, r9
	mov	r0, r4
	blx	r10
	mov	r1, r5
	mov	r0, r4
	bl	felica_listener_block_list_item_get_next
	adds	r7, r7, #1
	mov	r5, r0
	b	.L35
.L31:
	ldr	r2, .L66+52
	ldr	r1, .L66+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r1, r5
	mov	r0, r4
	bl	felica_listener_get_write_request_data_pointer
	mov	r9, r0
	movs	r0, #12
	bl	malloc
	ldr	r3, [r5, #2]	@ unaligned
	str	r3, [r0, #2]	@ unaligned
	ldr	r3, [r7, #4]	@ unaligned
	str	r3, [r0, #6]	@ unaligned
	movw	r3, #2316
	strh	r3, [r0]	@ movhi
	mov	r6, r0
	mov	r3, r0
	mov	r2, r9
	mov	r1, r5
	mov	r0, r4
	bl	felica_listener_validate_write_request_and_set_sf
	cmp	r0, #0
	beq	.L38
	mov	r1, r5
	mov	r0, r4
	bl	felica_listener_block_list_item_get_first
	mov	r10, #0
	mov	r7, r0
.L39:
	ldrb	r3, [r5, #13]	@ zero_extendqisi2
	uxtb	fp, r10
	cmp	r3, fp
	bhi	.L40
	ldr	r0, [r4, #4]
	bl	felica_wcnt_increment
	b	.L38
.L40:
	ldrb	r0, [r7, #1]	@ zero_extendqisi2
	bl	felica_listener_get_write_block_handler
	ldrb	r1, [r7, #1]	@ zero_extendqisi2
	mov	r3, r0
	add	r2, r9, fp, lsl #4
	mov	r0, r4
	blx	r3
	mov	r1, r7
	mov	r0, r4
	bl	felica_listener_block_list_item_get_next
	add	r10, r10, #1
	mov	r7, r0
	b	.L39
.L67:
	.align	2
.L66:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC12
	.word	.LC10
	.word	.LC13
	.word	.LC11
	.size	felica_listener_run, .-felica_listener_run
	.global	nfc_listener_felica
	.section	.rodata.nfc_listener_felica,"a"
	.align	2
	.type	nfc_listener_felica, %object
	.size	nfc_listener_felica, 20
nfc_listener_felica:
	.word	felica_listener_alloc
	.word	felica_listener_free
	.word	felica_listener_set_callback
	.word	felica_listener_run
	.word	felica_listener_get_data
@ The same code is also used as:
	.global	iso14443_3a_listener_get_data
	.thumb_set	iso14443_3a_listener_get_data, felica_listener_get_data
	.global	iso15693_3_listener_get_data
	.thumb_set	iso15693_3_listener_get_data, felica_listener_get_data
	.global	mf_plus_poller_get_data
	.thumb_set	mf_plus_poller_get_data, felica_listener_get_data
