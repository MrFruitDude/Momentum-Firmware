@ bool elf_resolve_from_hashtable(const ElfApiInterface* interface, uint32_t hash, Elf32_Addr* address)
@
@ The version for the machine code, it replaces the one in asm/hand/. interface: +8 first entry, +12 end.
@ Tables of apps have entries of 8 bytes (+0 hash, +4 address, sorted by hash) and are searched as before.
@ The table of the firmware is packed, see asm_data.py. For it, first entry and end are both API_TABLE:
@   -1 - b             how many entries further the hashes with first byte b begin than b * COUNT / 256 (signed)
@   + 2 * i            bits 8..23 of the hash
@   + 2 * COUNT + 3.5i 28 bits: bits 0..7 of the hash, then 20 bits of the address (from 0xf0000 on: in RAM)
@ The interface of the firmware has the address of .LAPI_ENTRY, so that it does not need the checks before it.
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
	beq	.Lempty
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

.Lcheck:
	mov	ip, #2				@ furi_check
	bl	__furi_crash_implementation

.Lempty:
	movw	r3, #:lower16:.LAPI_TABLE
	movt	r3, #:upper16:.LAPI_TABLE
	cmp	r3, r4
	bne	.Lnone

	b	1f
	.align	3
.LAPI_ENTRY:
	push	{r4, r5, r6, lr}
	cbz	r0, .Lcheck2
	cbz	r2, .Lcheck2
	ldr	r4, [r0, #8]
	@ r3 first and r0 end of the entries with the same first byte
1:	lsrs	r5, r1, #24
	movw	r6, #API_COUNT
	sub	r12, r4, r5
	muls	r5, r6, r5
	ldrsb	r3, [r12, #-1]
	ldrsb	r0, [r12, #-2]
	add	r3, r3, r5, lsr #8
	add	r5, r5, r6
	add	r0, r0, r5, lsr #8
	subs	r6, r0, r3
	beq	.Lnone
	ubfx	r5, r1, #8, #16			@ r5 bits 8..23 of the hash
	muls	r6, r5, r6
	add	r12, r3, r6, lsr #16		@ guess, always below the end
	add	r12, r4, r12, lsl #1
	ldrh	r6, [r12]
	cmp	r6, r5
	bhs	5f
	add	r0, r4, r0, lsl #1
4:	add	r12, r12, #2			@ below: go up
	cmp	r12, r0
	beq	.Lnone
	ldrh	r6, [r12]
	cmp	r6, r5
	blo	4b
	bne	.Lnone
	b	7f

.Lcheck2:
	b	.Lcheck

5:	add	r3, r4, r3, lsl #1
	add	r0, r4, r0, lsl #1
6:	cmp	r12, r3				@ not below: go down while the one before is not either
	beq	8f
	ldrh	lr, [r12, #-2]
	cmp	lr, r5
	blo	8f
	sub	r12, r12, #2
	mov	r6, lr
	b	6b

8:	cmp	r6, r5
	bne	.Lnone
7:	sub	r3, r12, r4
	lsrs	r3, r3, #1			@ r3 number of the entry
	rsb	r3, r3, r3, lsl #3
	movw	r6, #2 * API_COUNT
	add	r6, r6, r4
	lsrs	r3, r3, #1			@ 3.5 * number, carry: the half byte before belongs to another one
	ldr	r3, [r6, r3]
	it	cs
	lsrcs	r3, r3, #4
	eor	r6, r3, r1
	lsls	r6, r6, #24
	bne	9f
	ubfx	r3, r3, #8, #20
	cmp	r3, #0xf0000
	itee	lo
	addlo	r3, r3, #0x08000000
	bichs	r3, r3, #0xf0000
	orrhs	r3, r3, #0x20000000
	str	r3, [r2]
	movs	r0, #1
	pop	{r4, r5, r6, pc}

9:	add	r12, r12, #2			@ two hashes can differ in the last byte only
	cmp	r12, r0
	beq	.Lnone
	ldrh	r6, [r12]
	b	8b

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
	.align	2
.Ltag:	.asciz	"ApiHashtable"
	.align	2
.Ltext:	.asciz	"Can't find symbol with hash %lx @ %p!"
	.align	1
	.size	elf_resolve_from_hashtable, .-elf_resolve_from_hashtable
