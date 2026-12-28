@ Main firmware build of lib/nfc/protocols/iso15693_3/iso15693_3_listener.c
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
	.file	"iso15693_3_listener.c"
	.text
	.section	.text.iso15693_3_listener_set_callback,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_set_callback, %function
iso15693_3_listener_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #40]
	bx	lr
	.size	iso15693_3_listener_set_callback, .-iso15693_3_listener_set_callback
	.section	.text.iso15693_3_listener_get_data,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_get_data, %function
iso15693_3_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	iso15693_3_listener_get_data, .-iso15693_3_listener_get_data
	.section	.text.iso15693_3_listener_alloc,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_alloc, %function
iso15693_3_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #56
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	strd	r6, r5, [r0]
	movw	r0, #259
	bl	bit_buffer_alloc
	add	r3, r4, #36
	str	r3, [r4, #32]
	movs	r3, #4
	strb	r3, [r4, #16]
	add	r3, r4, #28
	str	r0, [r4, #12]
	str	r3, [r4, #24]
	ldr	r0, [r4]
	str	r4, [r4, #20]
	mov	r1, #4320
	bl	nfc_set_fdt_listen_fc
	ldr	r0, [r4]
	movs	r2, #2
	movs	r1, #1
	bl	nfc_config
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	iso15693_3_listener_alloc, .-iso15693_3_listener_alloc
	.section	.text.iso15693_3_listener_free,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_free, %function
iso15693_3_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso15693_3_listener_free, .-iso15693_3_listener_free
	.section	.rodata.iso15693_3_listener_run.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Wrong CRC, buffer size: %zu\000"
.LC1:
	.ascii	"Iso15693_3Listener\000"
	.section	.text.iso15693_3_listener_run,"ax",%progbits
	.align	1
	.global	iso15693_3_listener_run
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_listener_run, %function
iso15693_3_listener_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #6
	mov	r6, r2
	bne	.L12
	ldr	r5, [r2, #4]
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	mov	r1, r5
	movs	r0, #0
	bl	iso13239_crc_check
	cbz	r0, .L8
	mov	r0, r5
	bl	iso13239_crc_trim
	mov	r1, r5
	mov	r0, r4
	bl	iso15693_3_listener_process_request
	cmp	r0, #9
	bne	.L9
	ldr	r6, [r4, #40]
	cbz	r6, .L12
	movs	r3, #1
	strb	r3, [r4, #28]
	ldr	r3, [r4, #32]
	adds	r4, r4, #16
	str	r5, [r3]
	ldr	r3, [r4, #28]
	ldm	r4, {r0, r1, r2}
	mov	ip, r6
.L19:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	ip
.L9:
	cmp	r0, #10
	bne	.L12
	mov	r1, r5
	mov	r0, r4
	bl	iso15693_3_listener_process_uid_mismatch
.L12:
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L8:
	mov	r0, r5
	bl	bit_buffer_get_size
	cbnz	r0, .L11
	mov	r0, r4
	bl	iso15693_3_listener_process_single_eof
	cmp	r0, #12
	bne	.L12
	ldr	r5, [r4, #40]
	cmp	r5, #0
	beq	.L12
	movs	r3, #2
	strb	r3, [r4, #28]
	ldr	r3, [r4, #44]
	adds	r4, r4, #16
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	b	.L19
.L11:
	ldr	r0, [r6, #4]
	bl	bit_buffer_get_size
	ldr	r2, .L20
	ldr	r1, .L20+4
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	b	.L12
.L21:
	.align	2
.L20:
	.word	.LC0
	.word	.LC1
	.size	iso15693_3_listener_run, .-iso15693_3_listener_run
	.global	nfc_listener_iso15693_3
	.section	.rodata.nfc_listener_iso15693_3,"a"
	.align	2
	.type	nfc_listener_iso15693_3, %object
	.size	nfc_listener_iso15693_3, 20
nfc_listener_iso15693_3:
	.word	iso15693_3_listener_alloc
	.word	iso15693_3_listener_free
	.word	iso15693_3_listener_set_callback
	.word	iso15693_3_listener_run
	.word	iso15693_3_listener_get_data
