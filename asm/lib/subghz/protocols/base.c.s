@ Main firmware build of lib/subghz/protocols/base.c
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
	.file	"base.c"
	.text
	.section	.text.subghz_protocol_decoder_base_set_decoder_callback,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_base_set_decoder_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_base_set_decoder_callback, %function
subghz_protocol_decoder_base_set_decoder_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima10:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	strd	r1, r2, [r0, #4]
	pop	{r3, pc}
	.size	subghz_protocol_decoder_base_set_decoder_callback, .-subghz_protocol_decoder_base_set_decoder_callback
	.section	.text.subghz_protocol_decoder_base_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_base_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_base_get_string, %function
subghz_protocol_decoder_base_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L4
.L10:
	mov	ip, #2
	.syntax unified
	sukima32:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	cmp	r1, #0
	beq	.L10
	movs	r0, #0
	bl	subghz_block_generic_global_reset
	ldr	r0, [r4]
	cbz	r0, .L6
	ldr	r0, [r0, #12]
	cbz	r0, .L6
	ldr	r3, [r0, #20]
	cbz	r3, .L9
	mov	r0, r4
	mov	r1, r5
	blx	r3
	movs	r0, #1
.L6:
	pop	{r3, r4, r5, pc}
.L9:
	mov	r0, r3
	b	.L6
	.size	subghz_protocol_decoder_base_get_string, .-subghz_protocol_decoder_base_get_string
	.section	.text.subghz_protocol_decoder_base_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_base_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_base_serialize, %function
subghz_protocol_decoder_base_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L12
.L21:
	mov	ip, #2
	.syntax unified
	sukima80:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	cmp	r1, #0
	beq	.L21
	ldr	r3, [r0]
	cbz	r3, .L11
	ldr	r3, [r3, #12]
	cbz	r3, .L11
	ldr	r3, [r3, #24]
	cbz	r3, .L11
	pop	{r4, lr}
	bx	r3
.L11:
	mov	r0, #-1
	pop	{r4, pc}
	.size	subghz_protocol_decoder_base_serialize, .-subghz_protocol_decoder_base_serialize
	.section	.text.subghz_protocol_decoder_base_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_base_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_base_deserialize, %function
subghz_protocol_decoder_base_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima121:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	ldr	r3, [r0]
	cbz	r3, .L22
	ldr	r3, [r3, #12]
	cbz	r3, .L22
	ldr	r3, [r3, #28]
	cbz	r3, .L22
	pop	{r4, lr}
	bx	r3
.L22:
	mov	r0, #-1
	pop	{r4, pc}
	.size	subghz_protocol_decoder_base_deserialize, .-subghz_protocol_decoder_base_deserialize
	.section	.text.subghz_protocol_decoder_base_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_base_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_base_get_hash_data, %function
subghz_protocol_decoder_base_get_hash_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	cbnz	r0, .L32
	mov	ip, #2
	.syntax unified
	sukima159:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	ldr	r3, [r0]
	cbz	r3, .L38
	ldr	r3, [r3, #12]
	cbz	r3, .L38
	ldr	r4, [r3, #16]
	cbz	r4, .L34
	mov	r3, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	bx	r3
.L34:
	ldr	r3, [r3, #32]
	cbz	r3, .L38
	blx	r3
	add	r2, sp, #4
	str	r0, [sp, #4]
	mov	r3, r4
	mov	r0, r4
.L35:
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	adds	r3, r3, #1
	cmp	r3, #4
	eor	r0, r0, r1
	bne	.L35
.L33:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L38:
	mov	r0, r3
	b	.L33
	.size	subghz_protocol_decoder_base_get_hash_data, .-subghz_protocol_decoder_base_get_hash_data
	.section	.text.subghz_protocol_decoder_base_get_hash_data_long,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_base_get_hash_data_long
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_base_get_hash_data_long, %function
subghz_protocol_decoder_base_get_hash_data_long:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	push	{r4, lr}
	cbz	r3, .L45
	ldr	r3, [r3, #12]
	cbz	r3, .L45
	ldr	r2, [r3, #16]
	cbz	r2, .L42
	blx	r2
.L40:
	pop	{r4, pc}
.L42:
	ldr	r3, [r3, #32]
	cbz	r3, .L45
	pop	{r4, lr}
	bx	r3
.L45:
	mov	r0, r3
	b	.L40
	.size	subghz_protocol_decoder_base_get_hash_data_long, .-subghz_protocol_decoder_base_get_hash_data_long
