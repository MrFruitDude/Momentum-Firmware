@ Main firmware build of lib/nfc/protocols/felica/felica_i.c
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
	.file	"felica_i.c"
	.text
	.section	.text.felica_system_init,"ax",%progbits
	.align	1
	.global	felica_system_init
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_system_init, %function
felica_system_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, lr}
	mov	r4, r0
	strh	r3, [r0, #2]	@ movhi
	strb	r3, [r0]
	ldr	r0, .L2
	bl	simple_array_alloc
	str	r0, [r4, #4]
	ldr	r0, .L2+4
	bl	simple_array_alloc
	str	r0, [r4, #8]
	ldr	r0, .L2+8
	bl	simple_array_alloc
	str	r0, [r4, #12]
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	felica_service_array_cfg
	.word	felica_area_array_cfg
	.word	felica_public_block_array_cfg
	.size	felica_system_init, .-felica_system_init
	.section	.text.felica_system_reset,"ax",%progbits
	.align	1
	.global	felica_system_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_system_reset, %function
felica_system_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L5
.L10:
	mov	ip, #2
	.syntax unified
	sukima48:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	movs	r5, #0
	strh	r5, [r0, #2]	@ movhi
	strb	r5, [r0]
	ldr	r0, [r0, #4]
	cmp	r0, #0
	beq	.L10
	ldr	r3, [r4, #8]
	cmp	r3, #0
	beq	.L10
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L10
	bl	simple_array_free
	ldr	r0, [r4, #8]
	bl	simple_array_free
	ldr	r0, [r4, #12]
	bl	simple_array_free
	mov	r1, r5
	mov	r0, r4
	movs	r2, #16
	pop	{r3, r4, r5, lr}
	b	memset
	.size	felica_system_reset, .-felica_system_reset
	.section	.text.felica_system_copy,"ax",%progbits
	.align	1
	.global	felica_system_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_system_copy, %function
felica_system_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L12
.L14:
	mov	ip, #2
	.syntax unified
	sukima93:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	cmp	r1, #0
	beq	.L14
	ldrh	r3, [r1, #2]
	strh	r3, [r0, #2]	@ movhi
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [r0]
	ldr	r1, [r1, #4]
	ldr	r0, [r0, #4]
	bl	simple_array_copy
	ldr	r1, [r5, #8]
	ldr	r0, [r4, #8]
	bl	simple_array_copy
	ldr	r1, [r5, #12]
	ldr	r0, [r4, #12]
	pop	{r3, r4, r5, lr}
	b	simple_array_copy
	.size	felica_system_copy, .-felica_system_copy
	.global	felica_system_array_cfg
	.section	.rodata.felica_system_array_cfg,"a"
	.align	2
	.type	felica_system_array_cfg, %object
	.size	felica_system_array_cfg, 16
felica_system_array_cfg:
	.word	felica_system_init
	.word	felica_system_reset
	.word	felica_system_copy
	.word	16
	.global	felica_public_block_array_cfg
	.section	.rodata.felica_public_block_array_cfg,"a"
	.align	2
	.type	felica_public_block_array_cfg, %object
	.size	felica_public_block_array_cfg, 16
felica_public_block_array_cfg:
	.word	0
	.word	0
	.word	0
	.word	22
	.global	felica_area_array_cfg
	.section	.rodata.felica_area_array_cfg,"a"
	.align	2
	.type	felica_area_array_cfg, %object
	.size	felica_area_array_cfg, 16
felica_area_array_cfg:
	.word	0
	.word	0
	.word	0
	.word	6
	.global	felica_service_array_cfg
	.section	.rodata.felica_service_array_cfg,"a"
	.align	2
	.type	felica_service_array_cfg, %object
	.size	felica_service_array_cfg, 16
felica_service_array_cfg:
	.word	0
	.word	0
	.word	0
	.word	4
