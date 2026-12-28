@ Main firmware build of lib/flipper_application/api_hashtable/api_hashtable.cpp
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
	.file	"api_hashtable.cpp"
	.text
	.section	.rodata.elf_resolve_from_hashtable.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Can't find symbol with hash %lx @ %p!\000"
.LC1:
	.ascii	"ApiHashtable\000"
	.section	.text.elf_resolve_from_hashtable,"ax",%progbits
	.align	1
	.global	elf_resolve_from_hashtable
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_resolve_from_hashtable, %function
elf_resolve_from_hashtable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r3, r1
	cbnz	r0, .L2
.L11:
	mov	ip, #2
	.syntax unified
	sukima12:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r2, #0
	beq	.L11
	ldrd	r5, r6, [r0, #8]
	subs	r0, r6, r5
	asrs	r0, r0, #3
	mov	r4, r5
.L5:
	cmp	r0, #0
	bgt	.L6
	cmp	r6, r4
	beq	.L7
	ldr	r1, [r4]
	cmp	r1, r3
	beq	.L8
.L7:
	movs	r0, #6
	ldr	r2, .L12
	ldr	r1, .L12+4
	str	r5, [sp]
	bl	furi_log_print_format
	movs	r0, #0
.L9:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L6:
	asrs	r1, r0, #1
	add	ip, r4, r1, lsl #3
	ldr	r7, [r4, r1, lsl #3]
	cmp	r3, r7
	ittte	hi
	subhi	r0, r0, r1
	addhi	r4, ip, #8
	addhi	r0, r0, #-1
	movls	r0, r1
	b	.L5
.L8:
	ldr	r3, [r4, #4]
	str	r3, [r2]
	movs	r0, #1
	b	.L9
.L13:
	.align	2
.L12:
	.word	.LC0
	.word	.LC1
	.size	elf_resolve_from_hashtable, .-elf_resolve_from_hashtable
	.section	.text.elf_symbolname_hash,"ax",%progbits
	.align	1
	.global	elf_symbolname_hash
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_symbolname_hash, %function
elf_symbolname_hash:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r0
	cbnz	r0, .L15
	mov	ip, #2
	.syntax unified
	sukima90:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	ldrb	r1, [r0]	@ zero_extendqisi2
	movw	r0, #5381
.L16:
	cbnz	r1, .L17
	pop	{r3, pc}
.L17:
	add	r3, r0, r0, lsl #5
	adds	r0, r1, r3
	ldrb	r1, [r2, #1]!	@ zero_extendqisi2
	b	.L16
	.size	elf_symbolname_hash, .-elf_symbolname_hash
