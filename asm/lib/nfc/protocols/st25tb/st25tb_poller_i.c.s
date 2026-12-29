@ Main firmware build of lib/nfc/protocols/st25tb/st25tb_poller_i.c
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
	.file	"st25tb_poller_i.c"
	.text
	.section	.rodata.st25tb_poller_send_frame.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"error during trx: %d\000"
.LC1:
	.ascii	"ST25TBPoller\000"
	.section	.text.st25tb_poller_send_frame,"ax",%progbits
	.align	1
	.global	st25tb_poller_send_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_send_frame, %function
st25tb_poller_send_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L2
.L10:
	mov	ip, #2
	.syntax unified
	sukima15:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r1, #0
	beq	.L10
	cmp	r2, #0
	beq	.L10
	mov	r0, r1
	bl	bit_buffer_get_size_bytes
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_capacity_bytes
	mov	r1, r5
	ldr	r0, [r4, #12]
	bl	bit_buffer_copy
	ldr	r1, [r4, #12]
	movs	r0, #1
	bl	iso14443_crc_append
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	mov	r3, r7
	bl	nfc_poller_trx
	mov	r5, r0
	cbz	r0, .L5
	mov	r3, r0
	ldr	r2, .L11
	ldr	r1, .L11+4
	movs	r0, #6
	bl	furi_log_print_format
	cmp	r5, #2
	ite	ne
	movne	r5, #1
	moveq	r5, #7
.L6:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L5:
	ldr	r1, [r4, #16]
	mov	r0, r6
	bl	bit_buffer_copy
	ldr	r1, [r4, #16]
	movs	r0, #1
	bl	iso14443_crc_check
	cbz	r0, .L8
	mov	r0, r6
	bl	iso14443_crc_trim
	b	.L6
.L8:
	movs	r5, #6
	b	.L6
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	.LC1
	.size	st25tb_poller_send_frame, .-st25tb_poller_send_frame
	.section	.rodata.st25tb_poller_initiate.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Unexpected Initiate response size\000"
@ Furi log format
.LC3:
	.ascii	"Got chip_id=0x%02X\000"
	.section	.text.st25tb_poller_initiate,"ax",%progbits
	.align	1
	.global	st25tb_poller_initiate
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_initiate, %function
st25tb_poller_initiate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L14
.L22:
	mov	ip, #2
	.syntax unified
	sukima100:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L22
	ldr	r0, [r0, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #6
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	movw	r3, #8494
	mov	r0, r4
	bl	st25tb_poller_send_frame
	mov	r5, r0
	cbnz	r0, .L16
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	beq	.L17
	ldr	r2, .L23
	ldr	r1, .L23+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #4
.L16:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L17:
	mov	r1, r5
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_byte
	ldr	r2, .L23+8
	ldr	r1, .L23+4
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	cmp	r6, #0
	beq	.L16
	ldr	r0, [r4, #16]
	mov	r1, r5
	bl	bit_buffer_get_byte
	strb	r0, [r6]
	b	.L16
.L24:
	.align	2
.L23:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.size	st25tb_poller_initiate, .-st25tb_poller_initiate
	.section	.rodata.st25tb_poller_get_uid.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Unexpected Get_UID() response size\000"
@ Furi log format
.LC5:
	.ascii	"Got tag with uid: %02X %02X %02X %02X %"
	.ascii	"02X %02X %02X %02X\000"
	.section	.text.st25tb_poller_get_uid,"ax",%progbits
	.align	1
	.global	st25tb_poller_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_get_uid, %function
st25tb_poller_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #36
	mov	r5, r0
	cbnz	r0, .L26
.L32:
	mov	ip, #2
	.syntax unified
	sukima188:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L32
	cmp	r1, #0
	beq	.L32
	ldr	r0, [r0, #12]
	bl	bit_buffer_reset
	ldr	r0, [r5, #16]
	bl	bit_buffer_reset
	ldr	r0, [r5, #12]
	movs	r1, #11
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r5, #12]
	movw	r3, #8494
	mov	r0, r5
	bl	st25tb_poller_send_frame
	mov	r6, r0
	cbnz	r0, .L29
	ldr	r0, [r5, #16]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #8
	mov	r2, r0
	beq	.L30
	ldr	r2, .L33
	ldr	r1, .L33+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r6, #4
.L29:
	mov	r0, r6
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L30:
	ldr	r0, [r5, #16]
	mov	r1, r4
	bl	bit_buffer_write_bytes
	ldrb	r1, [r4, #5]	@ zero_extendqisi2
	ldrb	r0, [r4, #4]	@ zero_extendqisi2
	ldrb	lr, [r4]	@ zero_extendqisi2
	ldrb	ip, [r4, #1]	@ zero_extendqisi2
	ldrb	r7, [r4, #2]	@ zero_extendqisi2
	ldrb	r5, [r4, #3]	@ zero_extendqisi2
	ldrb	r2, [r4, #6]	@ zero_extendqisi2
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	strb	r2, [r4, #1]
	strb	r1, [r4, #2]
	strb	r0, [r4, #3]
	strb	r3, [r4]
	strb	lr, [r4, #7]
	strb	ip, [r4, #6]
	strb	r7, [r4, #5]
	strb	r5, [r4, #4]
	strd	r1, r0, [sp, #4]
	str	r2, [sp]
	strd	ip, lr, [sp, #20]
	strd	r5, r7, [sp, #12]
	ldr	r2, .L33+8
	ldr	r1, .L33+4
	movs	r0, #4
	bl	furi_log_print_format
	b	.L29
.L34:
	.align	2
.L33:
	.word	.LC4
	.word	.LC1
	.word	.LC5
	.size	st25tb_poller_get_uid, .-st25tb_poller_get_uid
	.section	.rodata.st25tb_poller_select.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Unexpected Select response size\000"
@ Furi log format
.LC7:
	.ascii	"ChipID mismatch\000"
	.section	.text.st25tb_poller_select,"ax",%progbits
	.align	1
	.global	st25tb_poller_select
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_select, %function
st25tb_poller_select:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L36
.L44:
	mov	ip, #2
	.syntax unified
	sukima287:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L44
	cbz	r1, .L38
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [sp, #7]
.L39:
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #14
	bl	bit_buffer_append_byte
	ldrb	r6, [sp, #7]	@ zero_extendqisi2
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	movw	r3, #8494
	mov	r0, r4
	bl	st25tb_poller_send_frame
	mov	r5, r0
	cbnz	r0, .L43
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	beq	.L41
	ldr	r2, .L45
	ldr	r1, .L45+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #4
	b	.L43
.L38:
	add	r1, sp, #7
	bl	st25tb_poller_initiate
	mov	r5, r0
	cmp	r0, #0
	beq	.L39
.L43:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L41:
	ldr	r0, [r4, #16]
	mov	r1, r5
	bl	bit_buffer_get_byte
	cmp	r6, r0
	beq	.L42
	ldr	r2, .L45+8
	ldr	r1, .L45+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #2
	b	.L43
.L42:
	ldr	r1, [r4, #8]
	mov	r0, r4
	bl	st25tb_poller_get_uid
	mov	r5, r0
	cmp	r0, #0
	bne	.L43
	ldr	r4, [r4, #8]
	mov	r0, r4
	bl	st25tb_get_type_from_uid
	strb	r0, [r4, #8]
	b	.L43
.L46:
	.align	2
.L45:
	.word	.LC6
	.word	.LC1
	.word	.LC7
	.size	st25tb_poller_select, .-st25tb_poller_select
	.section	.rodata.st25tb_poller_read_block.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"reading block %d\000"
@ Furi log format
.LC9:
	.ascii	"Unexpected Read_block(Addr) response si"
	.ascii	"ze\000"
@ Furi log format
.LC10:
	.ascii	"Read_block(%d) result: %08lX\000"
	.section	.text.st25tb_poller_read_block,"ax",%progbits
	.align	1
	.global	st25tb_poller_read_block
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_read_block, %function
st25tb_poller_read_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L48
.L58:
	mov	ip, #2
	.syntax unified
	sukima407:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L58
	cmp	r1, #0
	beq	.L58
	ldr	r3, [r0, #8]
	ldrb	r0, [r3, #8]	@ zero_extendqisi2
	bl	st25tb_get_block_count
	cmp	r0, r5
	bcs	.L51
	cmp	r5, #255
	bne	.L58
.L51:
	ldr	r2, .L59
	ldr	r1, .L59+4
	mov	r3, r5
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #8
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	mov	r1, r5
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	movw	r3, #8494
	mov	r0, r4
	bl	st25tb_poller_send_frame
	mov	r6, r0
	cbnz	r0, .L52
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #4
	mov	r2, r0
	beq	.L53
	ldr	r2, .L59+8
	ldr	r1, .L59+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r6, #4
.L52:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L53:
	ldr	r0, [r4, #16]
	mov	r1, r7
	bl	bit_buffer_write_bytes
	ldr	r3, [r7]
	str	r3, [sp]
	ldr	r2, .L59+12
	ldr	r1, .L59+4
	mov	r3, r5
	movs	r0, #5
	bl	furi_log_print_format
	b	.L52
.L60:
	.align	2
.L59:
	.word	.LC8
	.word	.LC1
	.word	.LC9
	.word	.LC10
	.size	st25tb_poller_read_block, .-st25tb_poller_read_block
	.section	.text.st25tb_poller_read,"ax",%progbits
	.align	1
	.global	st25tb_poller_read
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_read, %function
st25tb_poller_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r5, r0
	ldr	r1, [r0, #8]
	mov	r2, #528
	mov	r0, r4
	bl	memcpy
	movs	r7, #0
.L62:
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	bl	st25tb_get_block_count
	uxtb	r6, r7
	cmp	r0, r6
	bhi	.L64
	add	r1, r4, #524
	mov	r0, r5
	movs	r2, #255
	pop	{r3, r4, r5, r6, r7, lr}
	b	st25tb_poller_read_block
.L64:
	adds	r1, r6, #3
	mov	r2, r6
	add	r1, r4, r1, lsl #2
	mov	r0, r5
	bl	st25tb_poller_read_block
	adds	r7, r7, #1
	cmp	r0, #0
	beq	.L62
	pop	{r3, r4, r5, r6, r7, pc}
	.size	st25tb_poller_read, .-st25tb_poller_read
	.section	.rodata.st25tb_poller_write_block.str1.1,"aMS",%progbits,1
@ Furi log format
.LC11:
	.ascii	"writing block %d\000"
@ Furi log format
.LC12:
	.ascii	"write verification failed: read error\000"
@ Furi log format
.LC13:
	.ascii	"write verification failed: wrote %08lX "
	.ascii	"but read back %08lX\000"
@ Furi log format
.LC14:
	.ascii	"wrote %08lX to block %d\000"
	.section	.text.st25tb_poller_write_block,"ax",%progbits
	.align	1
	.global	st25tb_poller_write_block
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_write_block, %function
st25tb_poller_write_block:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #24
	mov	r6, r2
	str	r1, [sp, #12]
	mov	r4, r0
	cbnz	r0, .L68
.L79:
	mov	ip, #2
	.syntax unified
	sukima563:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L79
	ldr	r3, [r0, #8]
	ldrb	r0, [r3, #8]	@ zero_extendqisi2
	bl	st25tb_get_block_count
	cmp	r0, r6
	bcs	.L70
	cmp	r6, #255
	bne	.L79
.L70:
	mov	r3, r6
	ldr	r2, .L80
	ldr	r1, .L80+4
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #9
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r2, #4
	add	r1, sp, #12
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #12]
	movw	r3, #8494
	mov	r0, r4
	bl	st25tb_poller_send_frame
	cmp	r0, #7
	mov	r5, r0
	bne	.L74
	bl	furi_delay_ms
	mov	r2, r6
	add	r1, sp, #20
	mov	r0, r4
	bl	st25tb_poller_read_block
	mov	r5, r0
	cbz	r0, .L72
	ldr	r2, .L80+8
	ldr	r1, .L80+4
	movs	r0, #2
	bl	furi_log_print_format
.L74:
	mov	r0, r5
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L72:
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #12]
	cmp	r3, r2
	beq	.L73
	str	r3, [sp]
	ldr	r1, .L80+4
	mov	r3, r2
	movs	r0, #2
	ldr	r2, .L80+12
	bl	furi_log_print_format
	movs	r5, #8
	b	.L74
.L73:
	ldr	r2, .L80+16
	ldr	r1, .L80+4
	str	r6, [sp]
	movs	r0, #5
	bl	furi_log_print_format
	b	.L74
.L81:
	.align	2
.L80:
	.word	.LC11
	.word	.LC1
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.size	st25tb_poller_write_block, .-st25tb_poller_write_block
	.section	.text.st25tb_poller_halt,"ax",%progbits
	.align	1
	.global	st25tb_poller_halt
	.syntax unified
	.thumb
	.thumb_func
	.type	st25tb_poller_halt, %function
st25tb_poller_halt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L83
	mov	ip, #2
	.syntax unified
	sukima680:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L83:
	ldr	r0, [r0, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #15
	bl	bit_buffer_append_byte
	movw	r3, #8494
	ldrd	r1, r2, [r4, #12]
	mov	r0, r4
	bl	st25tb_poller_send_frame
	cmp	r0, #7
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #4]
	pop	{r4, pc}
	.size	st25tb_poller_halt, .-st25tb_poller_halt
