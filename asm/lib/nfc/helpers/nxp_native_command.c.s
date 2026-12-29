@ Main firmware build of lib/nfc/helpers/nxp_native_command.c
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
	.file	"nxp_native_command.c"
	.text
	.section	.rodata.nxp_native_command_iso14443_4a_poller.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"RX buffer overflow: ignoring %zu bytes\000"
.LC1:
	.ascii	"NxpNativeCommand\000"
	.section	.text.nxp_native_command_iso14443_4a_poller,"ax",%progbits
	.align	1
	.global	nxp_native_command_iso14443_4a_poller
	.syntax unified
	.thumb
	.thumb_func
	.type	nxp_native_command_iso14443_4a_poller, %function
nxp_native_command_iso14443_4a_poller:
	@ args = 12, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	ldrd	r4, r5, [sp, #52]
	ldrb	r10, [sp, #48]	@ zero_extendqisi2
	str	r0, [sp, #4]
	mov	r8, r2
	mov	r7, r3
	cbnz	r0, .L2
.L36:
	mov	ip, #2
	.syntax unified
	sukima17:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r4, #0
	beq	.L36
	cmp	r5, #0
	beq	.L36
	cmp	r2, #0
	beq	.L36
	cmp	r7, #0
	beq	.L36
	cmp	r10, #1
	bhi	.L36
	mov	r9, #0
	strb	r9, [r1]
	mov	r0, r4
	bl	bit_buffer_reset
	cmp	r10, #0
	bne	.L8
	mov	r1, r8
	mov	r0, r4
	bl	bit_buffer_append
.L9:
	mov	r0, r5
	bl	bit_buffer_reset
	ldr	r0, [sp, #4]
	mov	r2, r5
	mov	r1, r4
	bl	iso14443_4a_poller_send_block
	mov	r9, r0
	cmp	r0, #0
	bne	.L11
	mov	r0, r4
	bl	bit_buffer_reset
	cmp	r10, #0
	bne	.L12
	movs	r1, #175
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	movs	r3, #126
	mov	r8, r0
	strb	r3, [r6]
	mov	r0, r7
	bl	bit_buffer_reset
	cmp	r8, #0
	beq	.L17
	mov	r1, r10
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r8, #1
	strb	r0, [r6]
	beq	.L17
	movs	r2, #1
	mov	r1, r5
	mov	r0, r7
	bl	bit_buffer_copy_right
	b	.L17
.L8:
	movs	r1, #144
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r1, r9
	mov	r0, r8
	bl	bit_buffer_get_byte
	mov	r1, r0
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r1, r9
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r1, r9
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r0, r8
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	bls	.L10
	mov	r0, r8
	bl	bit_buffer_get_size_bytes
	subs	r1, r0, #1
	uxtb	r1, r1
	mov	r0, r4
	bl	bit_buffer_append_byte
	movs	r2, #1
	mov	r1, r8
	mov	r0, r4
	bl	bit_buffer_append_right
.L10:
	movs	r1, #0
	mov	r0, r4
	bl	bit_buffer_append_byte
	b	.L9
.L12:
	movs	r1, #144
	mov	r0, r4
	bl	bit_buffer_append_byte
	movs	r1, #175
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r1, r9
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r1, r9
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r1, r9
	mov	r0, r4
	bl	bit_buffer_append_byte
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	movs	r3, #126
	mov	r8, r0
	strb	r3, [r6]
	mov	r0, r7
	bl	bit_buffer_reset
	cmp	r8, #1
	bhi	.L15
.L17:
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #175
	beq	.L26
.L11:
	mov	r0, r9
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L15:
	sub	fp, r8, #2
	mov	r1, fp
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r0, #145
	bne	.L17
	add	r1, r8, #-1
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r8, #2
	strb	r0, [r6]
	beq	.L17
	mov	r2, fp
	mov	r1, r5
	mov	r0, r7
	bl	bit_buffer_copy_left
	b	.L17
.L26:
	mov	r0, r5
	bl	bit_buffer_reset
	ldr	r0, [sp, #4]
	mov	r2, r5
	mov	r1, r4
	bl	iso14443_4a_poller_send_block
	cmp	r0, #0
	bne	.L27
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	mov	fp, r0
	mov	r0, r7
	bl	bit_buffer_get_capacity_bytes
	mov	r8, r0
	mov	r0, r7
	bl	bit_buffer_get_size_bytes
	sub	r8, r8, r0
	cmp	r10, #0
	bne	.L18
	cmp	fp, #0
	bne	.L19
	movs	r3, #126
	strb	r3, [r6]
.L20:
	movs	r2, #1
	mov	r1, r5
	mov	r0, r7
	bl	bit_buffer_append_right
	b	.L17
.L19:
	mov	r1, r10
	mov	r0, r5
	bl	bit_buffer_get_byte
	add	r8, r8, #1
	cmp	r8, fp
	strb	r0, [r6]
	bcs	.L20
	add	r3, fp, #-1
.L34:
	ldr	r2, .L37
	ldr	r1, .L37+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L17
.L18:
	sub	r3, fp, #2
	cmp	fp, #1
	str	r3, [sp]
	bls	.L23
	mov	r1, r3
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r0, #145
	bne	.L23
	add	r1, fp, #-1
	mov	r0, r5
	bl	bit_buffer_get_byte
.L24:
	add	r8, r8, #2
	cmp	r8, fp
	strb	r0, [r6]
	bcc	.L25
	ldr	r1, [sp]
	mov	r0, r5
	bl	bit_buffer_set_size_bytes
	mov	r1, r5
	mov	r0, r7
	bl	bit_buffer_append
	b	.L17
.L23:
	movs	r0, #126
	b	.L24
.L25:
	ldr	r3, [sp]
	b	.L34
.L27:
	mov	r9, r0
	b	.L11
.L38:
	.align	2
.L37:
	.word	.LC0
	.word	.LC1
	.size	nxp_native_command_iso14443_4a_poller, .-nxp_native_command_iso14443_4a_poller
