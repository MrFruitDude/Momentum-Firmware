@ static bool elf_relocate_symbol(ELFFile* elf, Elf32_Addr relAddr, ELFRelocationTarget* target)
@
@ target: +0 type, +4 address of the symbol, +8 its trampoline (0: not known yet)
@ Runs once for every place in an app that uses a symbol, several thousand times for a big app.
@ The places may be at addresses that are not a multiple of 4: only LDR, STR, LDRH and STRH are used on them.
@ Halfwords of a jump: hi = 11110 S imm10, lo = 1x J1 x J2 imm11, with I1 = not(J1 ^ S), I2 = not(J2 ^ S)
@ and distance = S:I1:I2:imm10:imm11:0, sign-extended.
	.section	.text.elf_relocate_symbol,"ax",%progbits
	.align	3
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_relocate_symbol, %function

elf_relocate_symbol:
	ldr	r3, [r2]			@ type
	cmp	r3, #2				@ R_ARM_ABS32
	bne	1f
.Labs:	ldr	r3, [r2, #4]
	ldr	r0, [r1]
	add	r0, r0, r3
	str	r0, [r1]
	movs	r0, #1
	bx	lr

1:	cmp	r3, #10				@ R_ARM_THM_PC22 (bl)
	it	ne
	cmpne	r3, #30				@ R_ARM_THM_JUMP24 (b.w)
	it	ne
	cmpne	r3, #28				@ R_ARM_CALL
	bne	.Lother

	@ r0 elf (until the trampoline is known), r1 place, r2 target, r3 hi, r4 lo, r5 distance in the
	@ instruction, r6 address of the symbol
	push	{r3, r4, r5, r6, r7, lr}
	ldrh	r3, [r1]
	ldrh	r4, [r1, #2]
	ldr	r6, [r2, #4]
	ubfx	r5, r4, #0, #11			@ imm11
	bfi	r5, r3, #11, #10		@ imm10
	sbfx	r7, r3, #10, #1			@ all bits S
	bfi	r5, r7, #23, #9			@ S and the sign
	eor	r7, r7, r4
	mvns	r7, r7				@ bit 13: I1, bit 11: I2
	ubfx	r12, r7, #11, #1
	bfi	r5, r12, #21, #1
	ubfx	r12, r7, #13, #1
	bfi	r5, r12, #22, #1
	lsls	r5, r5, #1
	subs	r5, r5, r1			@ from here on: distance - place
	lsls	r7, r6, #31			@ Thumb code?
	beq	.Leven

	adds	r7, r5, r6
	sbfx	r12, r7, #0, #25		@ in reach (-0x1000000 to 0xffffff)?
	cmp	r12, r7
	bne	.Lfar
.Lbl:	mov	r12, #1				@ stays bl or b.w

	@ r7 new distance, r12 bit 12 of lo
.Lstore:
	ubfx	r0, r7, #12, #10
	bfi	r3, r0, #0, #10			@ imm10
	sbfx	r0, r7, #24, #1			@ all bits S
	bfi	r3, r0, #10, #1			@ S
	strh	r3, [r1]
	eors	r0, r0, r7
	mvns	r0, r0				@ bit 23: J1, bit 22: J2
	lsrs	r7, r7, #1
	bfi	r4, r7, #0, #11			@ imm11
	lsrs	r0, r0, #22
	bfi	r4, r0, #11, #1			@ J2
	bfi	r4, r12, #12, #1
	lsrs	r0, r0, #1
	bfi	r4, r0, #13, #1			@ J1
	strh	r4, [r1, #2]
	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}

.Lfar:	ldr	r7, [r2, #8]
	cbz	r7, .Lget
.Ljump:	add	r7, r7, r5			@ go to the trampoline instead
	b	.Lbl

	@ Code that is not Thumb: only a bl can be changed to reach it (blx)
.Leven:	ldr	r7, [r2]
	cmp	r7, #10
	bne	.Lfar
	mov	r7, r6
	tst	r6, #2				@ not even a multiple of 4?
	beq	2f
	ldr	r7, [r2, #8]
	cbz	r7, .Lget
2:	add	r7, r7, r5
	adds	r7, r7, #3			@ blx counts from a multiple of 4
	bic	r7, r7, #3
	mov	r12, #0				@ bl -> blx
	b	.Lstore

	@ First place that needs the trampoline. r7 and the stack slot of r3 keep the arguments, so that
	@ no more stack is needed here. hi is still in memory
.Lget:	str	r2, [sp]
	mov	r7, r1
	mov	r1, r6
	bl	elf_get_trampoline
	ldr	r2, [sp]
	mov	r1, r7
	mov	r7, r0
	str	r7, [r2, #8]
	ldrh	r3, [r1]
	lsls	r0, r6, #31
	bne	.Ljump
	ldr	r0, [r2]
	cmp	r0, #10
	bne	.Ljump
	b	2b

.Lother:
	cmp	r3, #38				@ R_ARM_TARGET1
	beq	.Labs
	cmp	r3, #3				@ R_ARM_REL32
	bne	3f
	ldr	r3, [r2, #4]
	ldr	r0, [r1]
	subs	r3, r3, r1
	add	r0, r0, r3
	str	r0, [r1]
	movs	r0, #1
	bx	lr

3:	sub	r0, r3, #47			@ 0: R_ARM_THM_MOVW_ABS_NC, 1: R_ARM_THM_MOVT_ABS
	cmp	r0, #1
	bhi	.Lbad
	@ hi = 11110 i 10x100 imm4, lo = 0 imm3 Rd imm8, value = imm4:i:imm3:imm8
	push	{r4, lr}
	ldrh	r3, [r1]
	ldrh	r4, [r1, #2]
	lsls	r0, r0, #4			@ 0 or 16
	uxtb	r12, r4				@ imm8
	ubfx	lr, r4, #12, #3
	bfi	r12, lr, #8, #3			@ imm3
	ubfx	lr, r3, #10, #1
	bfi	r12, lr, #11, #1		@ i
	bfi	r12, r3, #12, #4		@ imm4
	ldr	r2, [r2, #4]
	add	r2, r2, r12
	lsrs	r2, r2, r0			@ the half that belongs into this instruction
	ubfx	r0, r2, #12, #4
	bfi	r3, r0, #0, #4
	ubfx	r0, r2, #11, #1
	bfi	r3, r0, #10, #1
	strh	r3, [r1]
	bfi	r4, r2, #0, #8
	ubfx	r0, r2, #8, #3
	bfi	r4, r0, #12, #3
	strh	r4, [r1, #2]
	movs	r0, #1
	pop	{r4, pc}

.Lbad:	push	{r4, lr}
	movs	r0, #2				@ error
	adr	r1, .Ltag
	adr	r2, .Ltext
	bl	furi_log_print_format		@ r3: type
	movs	r0, #0
	pop	{r4, pc}
	.align	2
.Ltag:	.asciz	"Elf"
	.align	2
.Ltext:	.asciz	"  Undefined relocation %d"
	.align	1
	.size	elf_relocate_symbol, .-elf_relocate_symbol
