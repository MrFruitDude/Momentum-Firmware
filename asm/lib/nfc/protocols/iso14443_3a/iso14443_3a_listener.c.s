@ Main firmware build of lib/nfc/protocols/iso14443_3a/iso14443_3a_listener.c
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
	.file	"iso14443_3a_listener.c"
	.text
	.section	.text.iso14443_3a_listener_set_callback,"ax",%progbits
	.align	1
	.global	iso14443_3a_listener_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_listener_set_callback, %function
iso14443_3a_listener_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #40]
	bx	lr
	.size	iso14443_3a_listener_set_callback, .-iso14443_3a_listener_set_callback
	.section	.text.iso14443_3a_listener_get_data,"ax",%progbits
	.align	1
	.global	iso14443_3a_listener_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_listener_get_data, %function
iso14443_3a_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	iso14443_3a_listener_get_data, .-iso14443_3a_listener_get_data
	.section	.text.iso14443_3a_listener_alloc,"ax",%progbits
	.align	1
	.global	iso14443_3a_listener_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_listener_alloc, %function
iso14443_3a_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #48
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	strd	r6, r5, [r0]
	mov	r0, #256
	bl	bit_buffer_alloc
	add	r3, r4, #36
	str	r3, [r4, #32]
	movs	r5, #0
	add	r3, r4, #28
	str	r3, [r4, #24]
	str	r0, [r4, #12]
	strb	r5, [r4, #16]
	ldr	r0, [r4]
	str	r4, [r4, #20]
	movw	r1, #1172
	bl	nfc_set_fdt_listen_fc
	ldr	r0, [r4]
	mov	r2, r5
	movs	r1, #1
	bl	nfc_config
	ldr	r1, [r4, #4]
	ldrb	r3, [r1, #13]	@ zero_extendqisi2
	ldrb	r2, [r1, #10]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r0, [r4]
	add	r3, r1, #11
	bl	nfc_iso14443a_listener_set_col_res_data
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	iso14443_3a_listener_alloc, .-iso14443_3a_listener_alloc
	.section	.text.iso14443_3a_listener_free,"ax",%progbits
	.align	1
	.global	iso14443_3a_listener_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_listener_free, %function
iso14443_3a_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso14443_3a_listener_free, .-iso14443_3a_listener_free
	.section	.text.iso14443_3a_listener_run,"ax",%progbits
	.align	1
	.global	iso14443_3a_listener_run
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_listener_run, %function
iso14443_3a_listener_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #7
	mov	r5, r2
	bne	.L6
	movs	r3, #1
	strb	r3, [r4, #8]
.L7:
	movs	r0, #0
.L12:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L6:
	cmp	r3, #2
	bne	.L8
	ldr	r5, [r4, #40]
	movs	r3, #0
	strb	r3, [r4, #8]
	cbz	r5, .L10
.L27:
	strb	r3, [r4, #28]
	ldr	r3, [r4, #44]
	adds	r4, r4, #16
	ldm	r4, {r0, r1, r2}
	blx	r5
.L10:
	movs	r0, #3
	b	.L12
.L8:
	cmp	r3, #6
	bne	.L7
	ldr	r6, [r2, #4]
	mov	r0, r6
	bl	bit_buffer_get_size_bytes
	cmp	r0, #4
	bne	.L13
	mov	r1, r6
	movs	r0, #0
	bl	iso14443_crc_check
	cbz	r0, .L13
	movs	r1, #0
	mov	r0, r6
	bl	bit_buffer_get_byte
	cmp	r0, #80
	bne	.L13
	movs	r1, #1
	mov	r0, r6
	bl	bit_buffer_get_byte
	cbnz	r0, .L13
	ldr	r5, [r4, #40]
	cmp	r5, #0
	beq	.L10
	movs	r3, #1
	b	.L27
.L13:
	ldr	r1, [r5, #4]
	movs	r0, #0
	bl	iso14443_crc_check
	cbz	r0, .L15
	movs	r3, #2
	strb	r3, [r4, #28]
	ldr	r0, [r5, #4]
	bl	iso14443_crc_trim
.L16:
	ldr	r3, [r5, #4]
	ldr	r5, [r4, #40]
	str	r3, [r4, #36]
	cmp	r5, #0
	beq	.L7
	ldr	r3, [r4, #44]
	adds	r4, r4, #16
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	ip
.L15:
	movs	r3, #3
	strb	r3, [r4, #28]
	b	.L16
	.size	iso14443_3a_listener_run, .-iso14443_3a_listener_run
	.global	nfc_listener_iso14443_3a
	.section	.rodata.nfc_listener_iso14443_3a,"a"
	.align	2
	.type	nfc_listener_iso14443_3a, %object
	.size	nfc_listener_iso14443_3a, 20
nfc_listener_iso14443_3a:
	.word	iso14443_3a_listener_alloc
	.word	iso14443_3a_listener_free
	.word	iso14443_3a_listener_set_callback
	.word	iso14443_3a_listener_run
	.word	iso14443_3a_listener_get_data
