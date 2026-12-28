@ Main firmware build of lib/nfc/protocols/slix/slix_listener.c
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
	.file	"slix_listener.c"
	.text
	.section	.text.slix_listener_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_set_callback, %function
slix_listener_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #44]
	bx	lr
	.size	slix_listener_set_callback, .-slix_listener_set_callback
	.section	.text.slix_listener_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_get_data, %function
slix_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	slix_listener_get_data, .-slix_listener_get_data
	.section	.text.slix_listener_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_run, %function
slix_listener_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	ip, sp, #16
	stmdb	ip, {r0, r1, r2}
	mov	r0, r3
	mov	r3, r2
	ldr	r2, [r2, #4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	ldr	r1, [r2]
	cmp	r3, #1
	beq	.L4
.L6:
	movs	r0, #0
.L5:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L4:
	bl	slix_listener_process_request
	cmp	r0, #5
	bne	.L6
	movs	r0, #3
	b	.L5
	.size	slix_listener_run, .-slix_listener_run
	.section	.text.slix_listener_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_free, %function
slix_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #16]
	bl	bit_buffer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	slix_listener_free, .-slix_listener_free
	.section	.text.slix_listener_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_listener_alloc, %function
slix_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #52
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	strd	r6, r5, [r0]
	movs	r0, #64
	bl	bit_buffer_alloc
	add	r3, r4, #40
	str	r3, [r4, #36]
	movs	r3, #10
	strb	r3, [r4, #20]
	add	r3, r4, #32
	str	r0, [r4, #16]
	str	r4, [r4, #24]
	str	r3, [r4, #28]
	mov	r0, r4
	bl	slix_listener_init_iso15693_3_extensions
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	slix_listener_alloc, .-slix_listener_alloc
	.global	nfc_listener_slix
	.section	.rodata.nfc_listener_slix,"a"
	.align	2
	.type	nfc_listener_slix, %object
	.size	nfc_listener_slix, 20
nfc_listener_slix:
	.word	slix_listener_alloc
	.word	slix_listener_free
	.word	slix_listener_set_callback
	.word	slix_listener_run
	.word	slix_listener_get_data
