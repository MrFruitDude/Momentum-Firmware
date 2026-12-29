@ Main firmware build of lib/flipper_application/api_hashtable/api_hashtable.cpp
@ hand-written: elf_resolve_from_hashtable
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
@ Furi log format
.LC0:
	.ascii	"Can't find symbol with hash %lx @ %p!\000"
.LC1:
	.ascii	"ApiHashtable\000"
@ bool elf_resolve_from_hashtable(const ElfApiInterface* interface, uint32_t hash, Elf32_Addr* address)
@
@ interface: +8 first entry, +12 end of the table. Entry: +0 hash, +4 address, sorted by hash.
@ Hashes are spread evenly, so the place of an entry can be calculated: for the firmware table the first
@ guess is about 20 entries off, a second one from there only a few. The search from there on finds the
@ first entry that is not below the hash, no matter how good the guess was.
	.section	.text.elf_resolve_from_hashtable,"ax",%progbits
	.align	3
	.global	elf_resolve_from_hashtable
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_resolve_from_hashtable, %function

elf_resolve_from_hashtable:
	push	{r4, r5, r6, lr}
	cbz	r0, .Lcheck
	cbz	r2, .Lcheck
	ldrd	r4, r5, [r0, #8]		@ r4 first entry, r5 end
	subs	r6, r5, r4
	beq	.Lnone
	asrs	r6, r6, #3			@ r6 number of entries

	umull	r3, r0, r1, r6			@ r0 first guess: hash / 2^32 * entries, always below entries
	ldr	r3, [r4, r0, lsl #3]
	subs	r3, r1, r3
	smull	r12, r3, r3, r6			@ how far the hash is from there
	adds	r0, r0, r3
	bic	r0, r0, r0, asr #31		@ not below 0
	cmp	r0, r6
	it	ge
	subge	r0, r6, #1			@ not behind the last one
	add	r0, r4, r0, lsl #3

	ldr	r3, [r0]
	cmp	r3, r1
	bhs	2f
1:	adds	r0, r0, #8			@ this one is below the hash: go up
	cmp	r0, r5
	beq	.Lnone
	ldr	r3, [r0]
	cmp	r3, r1
	blo	1b
	b	3f

2:	cmp	r0, r4				@ this one is not: go down while the one before is not either
	beq	3f
	ldr	r12, [r0, #-8]
	cmp	r12, r1
	blo	3f
	subs	r0, r0, #8
	mov	r3, r12
	b	2b

3:	cmp	r3, r1
	bne	.Lnone
	ldr	r3, [r0, #4]
	str	r3, [r2]
	movs	r0, #1
	pop	{r4, r5, r6, pc}

.Lnone:	sub	sp, sp, #8
	str	r4, [sp]
	mov	r3, r1
	movs	r0, #6				@ trace
	adr	r1, .Ltag
	adr	r2, .Ltext
	bl	furi_log_print_format
	movs	r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

.Lcheck:
	mov	ip, #2				@ furi_check
	bl	__furi_crash_implementation
	.align	2
.Ltag:	.asciz	"ApiHashtable"
	.align	2
.Ltext:	.asciz	"Can't find symbol with hash %lx @ %p!"
	.align	1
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
