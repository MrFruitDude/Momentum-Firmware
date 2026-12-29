@ Main firmware build of lib/flipper_application/elf/elf_file.c
@ hand-written: address_cache_get elf_relocate_symbol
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
	.file	"elf_file.c"
	.text
	.section	.text.m_core_cstr_hash,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_core_cstr_hash, %function
m_core_cstr_hash:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L4
	subs	r3, r0, #1
	movs	r0, #0
.L2:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	cbnz	r2, .L3
	orr	r0, r0, r0, lsr #16
	bx	lr
.L3:
	muls	r0, r1, r0
	eors	r0, r0, r2
	b	.L2
.L5:
	.align	2
.L4:
	.word	-2128831035
	.size	m_core_cstr_hash, .-m_core_cstr_hash
	.section	.text.ELFSectionDict_next,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ELFSectionDict_next, %function
ELFSectionDict_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r0, #12]
	str	r3, [r0, #8]
	ldr	r3, [r3]
	str	r3, [r0, #12]
.L7:
	ldr	r2, [r0, #12]
	cbz	r2, .L9
.L6:
	pop	{r4, pc}
.L9:
	ldr	r1, [r0, #4]
	ldr	r3, [r0]
	ldr	r4, [r1]
	adds	r3, r3, #1
	cmp	r4, r3
	str	r3, [r0]
	bls	.L6
	ldr	r1, [r1, #8]
	ldr	r3, [r1, r3, lsl #2]
	strd	r2, r3, [r0, #8]
	b	.L7
	.size	ELFSectionDict_next, .-ELFSectionDict_next
	.section	.text.elf_file_call_section_list,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_call_section_list, %function
elf_file_call_section_list:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbz	r0, .L11
	ldr	r4, [r0, #4]
	cbz	r4, .L11
	ldr	r5, [r0]
	add	r4, r4, r5
	cbnz	r1, .L14
.L15:
	cmp	r5, r4
	bcs	.L11
	ldr	r3, [r5], #4
	blx	r3
	b	.L15
.L16:
	ldr	r3, [r4, #-4]!
	blx	r3
.L14:
	cmp	r4, r5
	bhi	.L16
.L11:
	pop	{r3, r4, r5, pc}
	.size	elf_file_call_section_list, .-elf_file_call_section_list
	.section	.text.elf_read_string_from_offset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_read_string_from_offset, %function
elf_read_string_from_offset:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #44
	movs	r3, #0
	strb	r3, [sp, #36]
	mov	r5, r0
	mov	r7, r2
	ldr	r0, [r0, #104]
	movs	r3, #32
	add	r2, sp, #4
	bl	storage_file_read_at
	mov	r4, r0
	cbz	r0, .L23
.L25:
	add	r1, sp, #4
	mov	r0, r7
	bl	furi_string_cat_str
	add	r0, sp, #4
	bl	strlen
	cmp	r0, #32
	mov	r6, r0
	bne	.L26
	ldr	r0, [r5, #104]
	bl	storage_file_get_error
	cbnz	r0, .L23
	cbz	r4, .L23
	ldr	r0, [r5, #104]
	mov	r2, r6
	add	r1, sp, #4
	bl	storage_file_read
	mov	r4, r0
	b	.L25
.L23:
	movs	r0, #0
.L24:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L26:
	movs	r0, #1
	b	.L24
	.size	elf_read_string_from_offset, .-elf_read_string_from_offset
	.section	.text.elf_read_section,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_read_section, %function
elf_read_section:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	mov	r5, r3
	movs	r3, #40
	mla	r1, r3, r1, r0
	ldr	r0, [r4, #104]
	mov	r6, r2
	bl	storage_file_read_at
	cmp	r0, #40
	bne	.L35
	ldr	r3, [r6]
	cbz	r3, .L36
	ldr	r1, [r4, #8]
	mov	r2, r5
	mov	r0, r4
	add	r1, r1, r3
	pop	{r4, r5, r6, lr}
	b	elf_read_string_from_offset
.L35:
	movs	r0, #0
.L34:
	pop	{r4, r5, r6, pc}
.L36:
	movs	r0, #1
	b	.L34
	.size	elf_read_section, .-elf_read_section
	.section	.text.str_prefix,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	str_prefix, %function
str_prefix:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r1
	bl	strlen
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	bl	strncmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, pc}
	.size	str_prefix, .-str_prefix
	.section	.rodata.elf_load_section_data.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Not enough memory to load section data\000"
.LC1:
	.ascii	"Elf\000"
@ Furi log format
.LC2:
	.ascii	"    seek/read fail\000"
	.section	.text.elf_load_section_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_load_section_data, %function
elf_load_section_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, [r2, #20]
	mov	r6, r0
	mov	r4, r1
	mov	r5, r2
	cbnz	r7, .L39
.L42:
	movs	r0, #0
.L40:
	pop	{r3, r4, r5, r6, r7, pc}
.L39:
	bl	furi_kernel_lock
	bl	memmgr_heap_get_max_free_block
	add	r7, r7, #1024
	cmp	r0, r7
	bcs	.L41
	bl	furi_kernel_unlock
	movs	r0, #2
	ldr	r2, .L49
	ldr	r1, .L49+4
	bl	furi_log_print_format
	movs	r0, #1
	b	.L40
.L41:
	ldr	r1, [r5, #32]
	ldr	r0, [r5, #20]
	bl	aligned_malloc
	ldr	r3, [r5, #20]
	str	r3, [r4, #4]
	str	r0, [r4]
	bl	furi_kernel_unlock
	ldr	r3, [r5, #4]
	cmp	r3, #8
	beq	.L42
	ldr	r3, [r4, #4]
	ldr	r0, [r6, #104]
	ldr	r1, [r5, #16]
	cmp	r3, #65536
	bcs	.L43
	ldr	r2, [r4]
	uxth	r3, r3
	bl	storage_file_read_at
.L44:
	ldr	r3, [r4, #4]
	cmp	r3, r0
	beq	.L42
	movs	r0, #2
	ldr	r2, .L49+8
	ldr	r1, .L49+4
	bl	furi_log_print_format
	movs	r0, #2
	b	.L40
.L43:
	movs	r2, #1
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L44
	ldrd	r1, r2, [r4]
	ldr	r0, [r6, #104]
	bl	storage_file_read
	b	.L44
.L50:
	.align	2
.L49:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	elf_load_section_data, .-elf_load_section_data
	.section	.text.elf_read_symbol,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_read_symbol, %function
elf_read_symbol:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #40
	ldr	r0, [r0, #104]
	mov	r8, r1
	mov	r5, r2
	mov	r6, r3
	bl	storage_file_tell
	ldr	r1, [r4, #16]
	mov	r7, r0
	movs	r3, #16
	ldr	r0, [r4, #104]
	mov	r2, r5
	add	r1, r1, r8, lsl #4
	bl	storage_file_read_at
	cmp	r0, #16
	bne	.L54
	ldr	r3, [r5]
	cbz	r3, .L53
	ldr	r1, [r4, #20]
	mov	r2, r6
	add	r1, r1, r3
	mov	r0, r4
	bl	elf_read_string_from_offset
.L55:
	mov	r5, r0
.L52:
	ldr	r0, [r4, #104]
	movs	r2, #1
	mov	r1, r7
	bl	storage_file_seek
	mov	r0, r5
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L53:
	ldrh	r1, [r5, #14]
	mov	r3, r6
	mov	r2, sp
	mov	r0, r4
	bl	elf_read_section
	b	.L55
.L54:
	movs	r5, #0
	b	.L52
	.size	elf_read_symbol, .-elf_read_symbol
	.set	ELFSectionDict_array_list_pair_resize, AddressCache_array_list_pair_resize
	.section	.text.AddressCache_array_list_pair_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	AddressCache_array_list_pair_resize, %function
AddressCache_array_list_pair_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	cmp	r3, r1
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	bhi	.L87
	bcs	.L74
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L81
	cmp	r1, #1073741824
	bcc	.L82
.L83:
	bl	abort
.L79:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r6, lsl #2]
	str	r7, [r3, r6, lsl #2]
.L77:
	cbnz	r0, .L78
	adds	r6, r6, #1
.L75:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L79
.L86:
	str	r5, [r4]
.L74:
	pop	{r4, r5, r6, r7, r8, pc}
.L78:
	ldr	r8, [r0]
	bl	free
	mov	r0, r8
	b	.L77
.L87:
	mov	r6, r1
	movs	r7, #0
	b	.L75
.L82:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L83
	strd	r5, r0, [r4, #4]
.L81:
	ldr	r3, [r4]
	movs	r2, #0
.L84:
	cmp	r5, r3
	bls	.L86
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L84
	.size	AddressCache_array_list_pair_resize, .-AddressCache_array_list_pair_resize
	.section	.rodata.elf_section_search_start.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	".fapassets\000"
.LC4:
	.ascii	".fapmeta\000"
	.section	.text.elf_section_search_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_section_search_start, %function
elf_section_search_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	ldr	r1, .L96
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L93
	add	r0, r4, #134
.L92:
	pop	{r3, r4, r5, pc}
.L93:
	ldr	r1, .L96+4
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L95
	add	r0, r4, #136
	b	.L92
.L95:
	movs	r0, #0
	b	.L92
.L97:
	.align	2
.L96:
	.word	.LC3
	.word	.LC4
	.size	elf_section_search_start, .-elf_section_search_start
	.section	.text.m_core_hash.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_core_hash.constprop.0, %function
m_core_hash.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r0, .L99
	eors	r0, r0, r3
	ldr	r3, .L99+4
	muls	r0, r3, r0
	eor	r0, r0, r0, lsr #16
	bx	lr
.L100:
	.align	2
.L99:
	.word	-2128831035
	.word	709607
	.size	m_core_hash.constprop.0, .-m_core_hash.constprop.0
	.section	.text.AddressCache_set_at,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	AddressCache_set_at, %function
AddressCache_set_at:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r0
	sub	sp, sp, #20
	add	r0, sp, #12
	str	r1, [sp, #12]
	mov	r5, r2
	bl	m_core_hash.constprop.0
	ldr	r9, [r8, #12]
	ldr	r10, [r8, #20]
	ldr	r7, [sp, #12]
	add	r6, r9, #-1
	ands	r6, r6, r0
	ldr	fp, [r10, r6, lsl #2]
	mov	r4, fp
.L102:
	cbnz	r4, .L105
	movs	r0, #12
	bl	malloc
	cbnz	r0, .L106
.L108:
	bl	abort
.L105:
	ldr	r3, [r4, #4]
	cmp	r3, r7
	bne	.L103
	str	r5, [r4, #8]
.L101:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L103:
	ldr	r4, [r4]
	b	.L102
.L106:
	ldr	r3, [r8]
	ldr	r2, [r8, #8]
	str	fp, [r0]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r0, [r10, r6, lsl #2]
	strd	r7, r5, [r0, #4]
	str	r3, [r8]
	bls	.L101
	cmp	r9, r9, lsl #1
	lsl	r6, r9, #1
	bcs	.L108
	mov	r1, r6
	add	r0, r8, #12
	bl	AddressCache_array_list_pair_resize
	lsl	r10, r9, #2
	subs	r3, r6, #1
	mov	fp, r10
	str	r3, [sp]
.L109:
	cmp	r9, r4
	bne	.L116
	cmp	r6, #16
	ite	hi
	lsrhi	r6, r6, #2
	movls	r6, #0
	movs	r3, #3
	str	r6, [r8, #4]
	udiv	r3, r10, r3
	str	r3, [r8, #8]
	b	.L101
.L116:
	ldr	r7, [r8, #20]
	ldr	r5, [r7, r4, lsl #2]
	add	r1, r7, r4, lsl #2
	cbnz	r5, .L110
.L115:
	adds	r4, r4, #1
	add	fp, fp, #4
	b	.L109
.L110:
	add	r7, r7, fp
	movs	r3, #0
.L114:
	adds	r0, r5, #4
	strd	r3, r1, [sp, #4]
	bl	m_core_hash.constprop.0
	ldr	r3, [sp]
	ldr	r1, [sp, #8]
	ands	r0, r0, r3
	cmp	r9, r0
	mov	r2, r5
	ldr	r5, [r5]
	bhi	.L118
	ldr	r3, [sp, #4]
	cbnz	r3, .L112
	str	r5, [r1]
.L113:
	ldr	r0, [r7]
	str	r0, [r2]
	str	r2, [r7]
.L111:
	cmp	r5, #0
	bne	.L114
	b	.L115
.L112:
	str	r5, [r3]
	b	.L113
.L118:
	mov	r3, r2
	b	.L111
	.size	AddressCache_set_at, .-AddressCache_set_at
@ static bool address_cache_get(AddressCache_t cache, int symEntry, Elf32_Addr* symAddr)
@
@ cache: +12 number of buckets (a power of 2), +20 the buckets. Item: +0 next, +4 key, +8 address.
@ The hash of the key has to be the same as in m-core.h (M_HASH_INIT, M_HASH_UP, M_HASH_FINAL).
	.section	.text.address_cache_get,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	address_cache_get, %function

address_cache_get:
	movw	r3, #0x9dc5
	movt	r3, #0x811c
	eors	r3, r3, r1
	movw	r12, #0xd3e7
	movt	r12, #0x000a
	mul	r3, r3, r12
	eor	r3, r3, r3, lsr #16		@ hash
	ldr	r12, [r0, #12]
	ldr	r0, [r0, #20]
	sub	r12, r12, #1
	and	r3, r3, r12
	ldr	r0, [r0, r3, lsl #2]
1:	cbz	r0, 3f				@ end of the list: false
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bne	2f
	ldr	r3, [r0, #8]
	str	r3, [r2]
	movs	r0, #1
	bx	lr
2:	ldr	r0, [r0]
	b	1b
3:	bx	lr
	.size	address_cache_get, .-address_cache_get
	.section	.text.elf_get_trampoline,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_get_trampoline, %function
elf_get_trampoline:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	add	r6, r0, #76
	mov	r7, r0
	add	r2, sp, #4
	mov	r0, r6
	mov	r5, r1
	bl	address_cache_get
	cbnz	r0, .L127
	ldr	r4, [r7, #100]
	cbz	r4, .L128
	ldr	r3, [r4, #4]
	cmp	r3, #32
	bne	.L129
.L128:
	mov	r0, #264
	bl	malloc
	str	r4, [r0]
	str	r0, [r7, #100]
	mov	r4, r0
.L129:
	ldr	r3, [r4, #4]
	ldr	r1, .L133
	adds	r2, r3, #1
	add	r3, r4, r3, lsl #3
	str	r2, [r4, #4]
	mov	r0, r6
	strd	r1, r5, [r3, #8]
	add	r2, r4, r2, lsl #3
	mov	r1, r5
	str	r2, [sp, #4]
	bl	AddressCache_set_at
.L127:
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L134:
	.align	2
.L133:
	.word	-268371745
	.size	elf_get_trampoline, .-elf_get_trampoline
	.section	.rodata.elf_relocate_symbol.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"  Undefined relocation %d\000"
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
	.section	.text.AddressCache_array_list_pair_clear,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	AddressCache_array_list_pair_clear, %function
AddressCache_array_list_pair_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r5, #0
	mov	r4, r0
	mov	r6, r5
.L191:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	cmp	r5, r3
	bcc	.L194
	str	r6, [r4]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r4, #4]
	pop	{r3, r4, r5, r6, r7, pc}
.L194:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L192:
	cbnz	r3, .L193
	adds	r5, r5, #1
	b	.L191
.L193:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L192
	.size	AddressCache_array_list_pair_clear, .-AddressCache_array_list_pair_clear
	.section	.text.ELFSectionDict_it,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ELFSectionDict_it, %function
ELFSectionDict_it:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	add	r2, r1, #12
	str	r2, [r0, #4]
	ldr	r2, [r1, #20]
	push	{r4, lr}
	ldr	r4, [r2]
	movs	r3, #0
	strd	r3, r4, [r0, #8]
	str	r3, [r0]
.L196:
	ldr	r3, [r0, #12]
	cbz	r3, .L198
.L195:
	pop	{r4, pc}
.L198:
	ldr	r3, [r0]
	ldr	r4, [r1, #12]
	adds	r3, r3, #1
	cmp	r4, r3
	str	r3, [r0]
	bls	.L195
	ldr	r3, [r2, r3, lsl #2]
	str	r3, [r0, #12]
	b	.L196
	.size	ELFSectionDict_it, .-ELFSectionDict_it
	.section	.text.ELFSectionDict_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ELFSectionDict_get, %function
ELFSectionDict_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	m_core_cstr_hash
	ldr	r3, [r4, #12]
	ldr	r2, [r4, #20]
	subs	r3, r3, #1
	ands	r3, r3, r0
	ldr	r4, [r2, r3, lsl #2]
.L201:
	cbz	r4, .L200
	ldr	r0, [r4, #4]
	mov	r1, r5
	bl	strcmp
	cbnz	r0, .L202
	adds	r4, r4, #8
.L200:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L202:
	ldr	r4, [r4]
	b	.L201
	.size	ELFSectionDict_get, .-ELFSectionDict_get
	.section	.text.elf_file_get_or_put_section,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_get_or_put_section, %function
elf_file_get_or_put_section:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r9, r0, #28
	sub	sp, sp, #76
	mov	r5, r0
	mov	r0, r9
	str	r1, [sp, #4]
	bl	ELFSectionDict_get
	mov	r4, r0
	cmp	r0, #0
	bne	.L205
	ldr	r0, [sp, #4]
	bl	strdup
	movs	r2, #24
	mov	r1, r4
	mov	r7, r0
	add	r0, sp, r2
	bl	memset
	mov	r0, r7
	bl	m_core_cstr_hash
	ldr	r6, [r5, #40]
	ldr	r10, [r5, #48]
	add	r8, r6, #-1
	and	r8, r8, r0
	ldr	fp, [r10, r8, lsl #2]
	mov	r4, fp
.L207:
	cbnz	r4, .L211
	movs	r0, #32
	bl	malloc
	mov	ip, r0
	cbnz	r0, .L212
.L214:
	bl	abort
.L211:
	ldr	r0, [r4, #4]
	mov	r1, r7
	bl	strcmp
	cbnz	r0, .L208
	add	r2, sp, #24
	adds	r4, r4, #8
	add	r5, sp, #48
.L209:
	mov	r3, r2
	ldmia	r3!, {r0, r1}
	cmp	r3, r5
	str	r0, [r4]	@ unaligned
	str	r1, [r4, #4]	@ unaligned
	mov	r2, r3
	add	r4, r4, #8
	bne	.L209
.L210:
	ldr	r1, [sp, #4]
	mov	r0, r9
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	ELFSectionDict_get
.L208:
	ldr	r4, [r4]
	b	.L207
.L212:
	add	lr, sp, #24
	str	fp, [r0]
	str	r0, [r10, r8, lsl #2]
	ldmia	lr!, {r0, r1, r2, r3}
	add	r8, sp, #48
	stmia	r8!, {r0, r1, r2, r3}
	ldm	lr, {r0, r1}
	stm	r8, {r0, r1}
	str	r7, [ip, #4]
	add	r7, ip, #8
	add	ip, sp, #48
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r7!, {r0, r1, r2, r3}
	ldr	r3, [r5, #28]
	ldr	r2, [r5, #36]
	ldm	r8, {r0, r1}
	adds	r3, r3, #1
	cmp	r3, r2
	stm	r7, {r0, r1}
	str	r3, [r5, #28]
	bls	.L210
	cmp	r6, r6, lsl #1
	lsl	r8, r6, #1
	bcs	.L214
	mov	r1, r8
	add	r0, r5, #40
	bl	ELFSectionDict_array_list_pair_resize
	lsl	fp, r6, #2
	add	r2, r8, #-1
	mov	r3, fp
	str	r2, [sp, #12]
.L215:
	cmp	r6, r4
	bne	.L223
	cmp	r8, #16
	mov	r3, #3
	udiv	r3, fp, r3
	str	r3, [r5, #36]
	ite	hi
	lsrhi	r3, r8, #2
	movls	r3, #0
	str	r3, [r5, #32]
	b	.L210
.L223:
	ldr	r2, [r5, #48]
	ldr	r7, [r2, r4, lsl #2]
	add	r1, r2, r4, lsl #2
	str	r1, [sp, #8]
	cbnz	r7, .L216
.L222:
	adds	r4, r4, #1
	adds	r3, r3, #4
	b	.L215
.L216:
	add	r10, r2, r3
	movs	r2, #0
.L221:
	ldr	r0, [r7, #4]
	strd	r2, r3, [sp, #16]
	bl	m_core_cstr_hash
	ldr	r3, [sp, #12]
	ldr	r1, [r7]
	ands	r0, r0, r3
	cmp	r6, r0
	ldr	r3, [sp, #20]
	bhi	.L217
	ldr	r2, [sp, #16]
	cbnz	r2, .L218
	ldr	r0, [sp, #8]
	str	r1, [r0]
.L219:
	ldr	r0, [r10]
	str	r0, [r7]
	str	r7, [r10]
.L228:
	mov	r7, r1
	cmp	r1, #0
	bne	.L221
	b	.L222
.L218:
	str	r1, [r2]
	b	.L219
.L217:
	mov	r2, r7
	b	.L228
.L205:
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	elf_file_get_or_put_section, .-elf_file_get_or_put_section
	.section	.text.elf_file_alloc,"ax",%progbits
	.align	1
	.global	elf_file_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_alloc, %function
elf_file_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #140
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	mov	r0, r6
	bl	storage_file_alloc
	strd	r0, r5, [r4, #104]
	movs	r5, #0
	add	r0, r4, #40
	strd	r5, r5, [r4, #40]
	str	r5, [r4, #28]
	str	r5, [r4, #48]
	movs	r1, #16
	bl	ELFSectionDict_array_list_pair_resize
	movs	r3, #10
	str	r5, [r4, #32]
	str	r3, [r4, #36]
	strb	r5, [r4, #132]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	elf_file_alloc, .-elf_file_alloc
	.section	.rodata.elf_file_free.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Init array was called, but fini array w"
	.ascii	"asn't\000"
	.section	.text.elf_file_free,"ax",%progbits
	.align	1
	.global	elf_file_free
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_free, %function
elf_file_free:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrb	r3, [r0, #132]	@ zero_extendqisi2
	sub	sp, sp, #20
	mov	r4, r0
	cbz	r3, .L231
	ldr	r1, .L255
	ldr	r2, .L255+4
	movs	r0, #3
	bl	furi_log_print_format
	ldr	r0, [r4, #128]
	movs	r1, #1
	bl	elf_file_call_section_list
.L231:
	add	r1, r4, #28
	mov	r0, sp
	bl	ELFSectionDict_it
.L232:
	ldr	r5, [sp, #12]
	cbnz	r5, .L234
	mov	r6, r5
.L235:
	ldr	r3, [r4, #40]
	ldr	r0, [r4, #48]
	cmp	r5, r3
	bcc	.L238
	str	r6, [r4, #40]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r4, #44]
.L239:
	ldr	r0, [r4, #100]
	cbnz	r0, .L240
	ldr	r0, [r4, #116]
	cbz	r0, .L241
	bl	free
.L241:
	ldr	r0, [r4, #104]
	cbz	r0, .L242
	bl	storage_file_free
.L242:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	free
.L234:
	ldr	r0, [r5, #8]
	bl	aligned_free
	ldr	r3, [r5, #24]
	cbz	r3, .L233
	ldr	r0, [r3]
	bl	aligned_free
	ldr	r0, [r5, #24]
	bl	free
.L233:
	ldr	r0, [r5, #4]
	bl	free
	mov	r0, sp
	bl	ELFSectionDict_next
	b	.L232
.L238:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L236:
	cbnz	r3, .L237
	adds	r5, r5, #1
	b	.L235
.L237:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L236
.L240:
	ldr	r3, [r0]
	str	r3, [r4, #100]
	bl	free
	b	.L239
.L256:
	.align	2
.L255:
	.word	.LC1
	.word	.LC6
	.size	elf_file_free, .-elf_file_free
	.section	.text.elf_file_open,"ax",%progbits
	.align	1
	.global	elf_file_open
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_open, %function
elf_file_open:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r3, #1
	sub	sp, sp, #96
	mov	r4, r0
	mov	r2, r3
	ldr	r0, [r0, #104]
	bl	storage_file_open
	cbnz	r0, .L258
.L260:
	movs	r5, #0
.L259:
	mov	r0, r5
	add	sp, sp, #96
	@ sp needed
	pop	{r4, r5, r6, pc}
.L258:
	ldr	r0, [r4, #104]
	movs	r2, #1
	movs	r1, #0
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L260
	ldr	r0, [r4, #104]
	movs	r2, #52
	add	r1, sp, #44
	bl	storage_file_read
	cmp	r0, #52
	bne	.L260
	ldrh	r1, [sp, #94]
	ldr	r3, [sp, #76]
	ldr	r0, [r4, #104]
	movs	r6, #40
	movs	r2, #1
	mla	r1, r6, r1, r3
	bl	storage_file_seek
	mov	r5, r0
	cmp	r0, #0
	beq	.L260
	ldr	r0, [r4, #104]
	mov	r2, r6
	add	r1, sp, #4
	bl	storage_file_read
	cmp	r0, r6
	bne	.L260
	ldr	r3, [sp, #68]
	str	r3, [r4, #24]
	ldrh	r3, [sp, #92]
	str	r3, [r4]
	ldr	r3, [sp, #76]
	str	r3, [r4, #4]
	ldr	r3, [sp, #20]
	str	r3, [r4, #8]
	b	.L259
	.size	elf_file_open, .-elf_file_open
	.section	.rodata.elf_file_load_section_table.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	".ARM.\000"
.LC8:
	.ascii	".rel.ARM.\000"
.LC9:
	.ascii	".fast.rel.ARM.\000"
@ Furi log format
.LC10:
	.ascii	"Error loading section '%s'\000"
.LC11:
	.ascii	".rel\000"
@ Furi log format
.LC12:
	.ascii	"Unknown link info section '%s'\000"
.LC13:
	.ascii	".fast.rel\000"
.LC14:
	.ascii	".symtab\000"
.LC15:
	.ascii	".strtab\000"
.LC16:
	.ascii	".gnu_debuglink\000"
@ Furi log format
.LC17:
	.ascii	"Not enough memory\000"
@ Furi log format
.LC18:
	.ascii	"No valid sections found\000"
@ Furi log format
.LC19:
	.ascii	"Error loading section\000"
	.section	.text.elf_file_load_section_table,"ax",%progbits
	.align	1
	.global	elf_file_load_section_table
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_load_section_table, %function
elf_file_load_section_table:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	mov	r4, r0
	bl	furi_string_alloc
	ldr	r10, .L314+48
	ldr	fp, .L314+52
	mov	r8, r0
	mov	r9, #1
	movs	r5, #0
.L268:
	ldr	r3, [r4]
	cmp	r3, r9
	bls	.L293
	mov	r0, r8
	bl	furi_string_reset
	mov	r3, r8
	mov	r2, sp
	mov	r1, r9
	mov	r0, r4
	bl	elf_read_section
	cmp	r0, #0
	beq	.L269
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	elf_section_search_start
	cbz	r0, .L270
	ldrh	r3, [r0]
	cbnz	r3, .L270
	strh	r9, [r0]	@ movhi
.L270:
	mov	r0, r8
	bl	furi_string_get_cstr
	ldr	r1, .L314
	mov	r6, r0
	bl	str_prefix
	cbnz	r0, .L287
	mov	r1, r10
	mov	r0, r6
	bl	str_prefix
	cbnz	r0, .L287
	mov	r1, fp
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L272
.L287:
	orr	r5, r5, #1
	b	.L273
.L272:
	ldr	r3, [sp, #8]
	lsls	r1, r3, #30
	bpl	.L274
	mov	r1, r6
	mov	r0, r4
	bl	elf_file_get_or_put_section
	ldr	r3, [sp, #4]
	strh	r9, [r0, #20]	@ movhi
	cmp	r3, #16
	mov	r1, r0
	bne	.L275
	str	r0, [r4, #120]
.L276:
	mov	r2, sp
	mov	r0, r4
	bl	elf_load_section_data
	mov	r7, r0
	cmp	r0, #0
	bne	.L284
	orr	r5, r5, #2
.L273:
	add	r9, r9, #1
	b	.L268
.L275:
	cmp	r3, #14
	bne	.L277
	str	r0, [r4, #124]
	b	.L276
.L277:
	cmp	r3, #15
	it	eq
	streq	r0, [r4, #128]
	b	.L276
.L274:
	lsls	r2, r3, #25
	bpl	.L280
	ldr	r1, .L314+4
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L281
	adds	r1, r6, #4
	mov	r0, r4
	bl	elf_file_get_or_put_section
	ldr	r3, [sp, #20]
	lsrs	r3, r3, #3
	str	r3, [r0, #8]
	ldr	r3, [sp, #16]
	str	r3, [r0, #12]
	orr	r5, r5, #4
	b	.L273
.L281:
	ldr	r2, .L314+8
	ldr	r1, .L314+12
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
.L282:
	ldr	r2, .L314+16
	ldr	r1, .L314+12
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r8
	bl	furi_string_free
	b	.L298
.L280:
	ldr	r1, .L314+20
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L283
	adds	r6, r6, #9
	mov	r1, r6
	mov	r0, r4
	bl	elf_file_get_or_put_section
	mov	r7, r0
	movs	r0, #24
	bl	malloc
	mov	r2, sp
	str	r0, [r7, #16]
	mov	r1, r0
	mov	r0, r4
	bl	elf_load_section_data
	mov	r7, r0
	cbnz	r0, .L284
	orr	r5, r5, #64
	b	.L273
.L284:
	ldr	r2, .L314+24
	ldr	r1, .L314+12
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r7, #1
	bne	.L289
	movs	r0, #2
	ldr	r2, .L314+28
	ldr	r1, .L314+12
	bl	furi_log_print_format
	mov	r0, r8
	bl	furi_string_free
.L312:
	mov	r0, r7
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L283:
	ldr	r1, .L314+32
	mov	r0, r6
	bl	strcmp
	cbnz	r0, .L285
	ldr	r3, [sp, #16]
	str	r3, [r4, #16]
	ldr	r3, [sp, #20]
	lsrs	r3, r3, #4
	str	r3, [r4, #12]
	orr	r5, r5, #8
	b	.L273
.L285:
	ldr	r1, .L314+36
	mov	r0, r6
	bl	strcmp
	cbnz	r0, .L286
	ldr	r3, [sp, #16]
	str	r3, [r4, #20]
	orr	r5, r5, #16
	b	.L273
.L286:
	ldr	r1, .L314+40
	mov	r0, r6
	bl	strcmp
	cmp	r0, #0
	bne	.L287
	ldr	r0, [sp, #20]
	str	r0, [r4, #112]
	bl	malloc
	ldr	r1, [sp, #16]
	str	r0, [r4, #116]
	movs	r2, #1
	ldr	r0, [r4, #104]
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L282
	ldr	r2, [sp, #20]
	ldr	r1, [r4, #116]
	ldr	r0, [r4, #104]
	bl	storage_file_read
	ldr	r3, [sp, #20]
	cmp	r0, r3
	bne	.L282
	orr	r5, r5, #32
	b	.L273
.L289:
	cmp	r7, #2
	beq	.L282
	mov	r0, r8
	bl	furi_string_free
.L292:
	ldr	r2, .L314+44
	ldr	r1, .L314+12
	movs	r0, #2
	bl	furi_log_print_format
.L298:
	movs	r7, #0
	b	.L312
.L269:
	mov	r5, r0
.L293:
	mov	r0, r8
	bl	furi_string_free
	and	r3, r5, #24
	cmp	r3, #24
	beq	.L299
	lsls	r3, r5, #25
	bpl	.L292
.L299:
	ldrh	r3, [r4, #134]
	cbnz	r3, .L296
	ldr	r3, [r4]
	strh	r3, [r4, #134]	@ movhi
.L296:
	ldrh	r3, [r4, #136]
	cbnz	r3, .L297
	ldr	r3, [r4]
	strh	r3, [r4, #136]	@ movhi
.L297:
	movs	r7, #2
	b	.L312
.L315:
	.align	2
.L314:
	.word	.LC7
	.word	.LC11
	.word	.LC12
	.word	.LC1
	.word	.LC19
	.word	.LC13
	.word	.LC10
	.word	.LC17
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC18
	.word	.LC8
	.word	.LC9
	.size	elf_file_load_section_table, .-elf_file_load_section_table
	.section	.text.elf_process_section,"ax",%progbits
	.align	1
	.global	elf_process_section
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_process_section, %function
elf_process_section:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #44
	mov	r6, r0
	mov	r7, r1
	mov	r8, r2
	mov	r9, r3
	bl	furi_string_alloc
	mov	r1, r7
	mov	r5, r0
	mov	r0, r6
	bl	elf_section_search_start
	cbz	r0, .L324
	ldrh	r4, [r0]
	cmp	r4, #0
	it	eq
	moveq	r4, #1
.L321:
	ldr	r3, [r6]
	cmp	r3, r4
	bls	.L323
	mov	r0, r5
	bl	furi_string_reset
	mov	r3, r5
	mov	r2, sp
	mov	r1, r4
	mov	r0, r6
	bl	elf_read_section
	cbnz	r0, .L318
.L323:
	movs	r4, #0
.L319:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L318:
	mov	r1, r7
	mov	r0, r5
	bl	furi_string_cmp_str
	cbz	r0, .L320
	adds	r4, r4, #1
	b	.L321
.L324:
	movs	r4, #1
	b	.L321
.L320:
	ldrd	r1, r2, [sp, #16]
	ldr	r0, [r6, #104]
	mov	r3, r9
	blx	r8
	adds	r4, r0, #1
	uxtb	r4, r4
	b	.L319
	.size	elf_process_section, .-elf_process_section
	.section	.rodata.elf_file_load_sections.str1.1,"aMS",%progbits,1
@ Furi log format
.LC20:
	.ascii	"Unsupported fast relocation version %d\000"
@ Furi log format
.LC21:
	.ascii	"Failed to resolve address for symbol %s"
	.ascii	" (hash %lX)\000"
@ Furi log format
.LC22:
	.ascii	"Failed to resolve address for hash %lX "
	.ascii	"(string not found)\000"
@ Furi log format
.LC23:
	.ascii	"  reloc read fail\000"
@ Furi log format
.LC24:
	.ascii	"  symbol read fail\000"
@ Furi log format
.LC25:
	.ascii	"  No symbol address of %s\000"
@ Furi log format
.LC26:
	.ascii	"Error relocating section '%s'\000"
.LC27:
	.ascii	".text\000"
@ Furi log format
.LC28:
	.ascii	"No .text section found\000"
@ Furi log format
.LC29:
	.ascii	"Total size of loaded sections: %zu\000"
	.section	.text.elf_file_load_sections,"ax",%progbits
	.align	1
	.global	elf_file_load_sections
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_load_sections, %function
elf_file_load_sections:
	@ args = 0, pretend = 0, frame = 104
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r0, #104]
	sub	sp, sp, #116
	mov	r4, r0
	cbnz	r3, .L327
	mov	ip, #2
	.syntax unified
	sukima2206:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L327:
	add	r3, r0, #52
	movs	r5, #0
	str	r3, [sp, #36]
	add	r3, r0, #64
	strd	r5, r5, [r0, #64]
	str	r5, [r0, #52]
	str	r5, [r0, #72]
	movs	r1, #16
	mov	r0, r3
	str	r3, [sp, #44]
	movs	r6, #10
	bl	AddressCache_array_list_pair_resize
	add	r3, r4, #88
	mov	r0, r3
	movs	r1, #16
	strd	r5, r5, [r4, #88]
	str	r5, [r4, #56]
	str	r6, [r4, #60]
	str	r5, [r4, #76]
	str	r5, [r4, #96]
	str	r3, [sp, #40]
	bl	AddressCache_array_list_pair_resize
	add	r3, r4, #28
	strd	r5, r6, [r4, #80]
	mov	r1, r3
	add	r0, sp, #64
	str	r3, [sp, #16]
	bl	ELFSectionDict_it
	str	r5, [sp, #24]
.L328:
	ldr	r5, [sp, #76]
	cmp	r5, #0
	bne	.L379
	ldr	r3, [sp, #24]
	cbnz	r3, .L380
	ldr	r1, .L409
	ldr	r0, [sp, #16]
	bl	ELFSectionDict_get
	cmp	r0, #0
	bne	.L381
	ldr	r2, .L409+4
	ldr	r1, .L409+8
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #1
	str	r3, [sp, #24]
.L380:
	ldr	r0, [sp, #44]
	bl	AddressCache_array_list_pair_clear
	ldr	r0, [sp, #40]
	bl	AddressCache_array_list_pair_clear
	ldr	r1, [sp, #16]
	add	r0, sp, #64
	bl	ELFSectionDict_it
	movs	r6, #0
.L382:
	ldr	r5, [sp, #76]
	cmp	r5, #0
	bne	.L383
	movs	r0, #4
	ldr	r2, .L409+12
	ldr	r1, .L409+8
	mov	r3, r6
	bl	furi_log_print_format
	ldr	r0, [r4, #104]
	cbz	r0, .L384
	bl	storage_file_free
	str	r5, [r4, #104]
.L384:
	ldr	r0, [sp, #24]
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L379:
	ldr	r7, [r5, #24]
	cmp	r7, #0
	beq	.L329
	ldr	r3, [r7]
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #1
	beq	.L330
	mov	r3, r2
	ldr	r1, .L409+8
	ldr	r2, .L409+16
	movs	r0, #2
	bl	furi_log_print_format
.L331:
	ldr	r3, [r5, #4]
	ldr	r2, .L409+20
	ldr	r1, .L409+8
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #2
	str	r3, [sp, #24]
	b	.L378
.L330:
	ldr	r1, [r3, #1]
	str	r1, [sp, #20]
	add	fp, r3, #5
	mov	r3, #-1
	strd	r3, r2, [sp, #28]
	movs	r6, #0
.L332:
	ldr	r3, [sp, #20]
	cbnz	r3, .L356
	ldr	r3, [r5, #24]
	ldr	r0, [r3]
	bl	aligned_free
	ldr	r0, [r5, #24]
	bl	free
	ldr	r3, [sp, #20]
	str	r3, [r5, #24]
.L357:
	ldr	r3, [sp, #32]
	cmp	r3, #0
	beq	.L331
.L378:
	add	r0, sp, #64
	bl	ELFSectionDict_next
	b	.L328
.L356:
	ldrb	r9, [fp]	@ zero_extendqisi2
	ldr	r8, [fp, #1]
	ldr	r10, [fp, #5]
	lsrs	r2, r9, #7
	bne	.L333
	ldr	r0, [r4, #108]
	str	r2, [sp, #96]
	add	r3, fp, #9
	str	r3, [sp, #12]
	add	r2, sp, #96
	ldr	r3, [r0, #4]
	mov	r1, r8
	blx	r3
	cmp	r0, #0
	beq	.L406
	ldr	r3, [sp, #96]
	mov	r7, r10
	b	.L342
.L333:
	add	r3, fp, #13
	str	r3, [sp, #12]
	ldr	r3, [sp, #28]
	ldr	r7, [fp, #9]
	cmp	r8, r3
	beq	.L336
	ldr	r1, [sp, #16]
	add	r0, sp, #96
	bl	ELFSectionDict_it
.L337:
	ldr	r6, [sp, #108]
	cbnz	r6, .L340
	str	r8, [sp, #28]
.L385:
	mov	r3, r6
	b	.L341
.L340:
	ldrh	r3, [r6, #28]
	cmp	r8, r3
	bne	.L338
	adds	r6, r6, #8
	str	r8, [sp, #28]
.L339:
	ldr	r3, [r6]
	add	r3, r3, r10
.L342:
	adds	r1, r3, #1
	beq	.L343
.L341:
	and	r9, r9, #127
	strd	r9, r3, [sp, #96]
	ldr	r3, [sp, #12]
	movs	r2, #0
	add	r7, r7, r7, lsl #1
	str	r2, [sp, #104]
	add	fp, r3, r7
.L349:
	ldr	r3, [sp, #12]
	cmp	r3, fp
	beq	.L348
	ldr	r3, [sp, #12]
	ldr	r10, [r5, #8]
	ldr	r7, [r3], #3
	str	r3, [sp, #12]
	bic	r7, r7, #-16777216
	cmp	r9, #2
	add	r8, r10, r7
	bne	.L350
	ldr	r2, [r10, r7]
	ldr	r1, [sp, #100]
	add	r2, r2, r1
.L407:
	str	r2, [r10, r7]
	b	.L349
.L338:
	add	r0, sp, #96
	bl	ELFSectionDict_next
	b	.L337
.L336:
	cmp	r6, #0
	bne	.L339
	b	.L385
.L406:
	mov	r7, r10
.L343:
	bl	furi_string_alloc
	mov	r10, r0
	bl	furi_string_alloc
	mov	fp, #0
	mov	r9, r0
.L344:
	ldr	r3, [r4, #12]
	cmp	fp, r3
	mov	r0, r9
	bcc	.L347
	bl	furi_string_free
	ldr	r2, .L409+24
	ldr	r1, .L409+8
	mov	r3, r8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L346
.L347:
	bl	furi_string_reset
	mov	r3, r9
	add	r2, sp, #96
	mov	r1, fp
	mov	r0, r4
	bl	elf_read_symbol
	cbz	r0, .L345
	mov	r0, r9
	bl	furi_string_get_cstr
	bl	elf_symbolname_hash
	cmp	r8, r0
	bne	.L345
	mov	r1, r9
	mov	r0, r10
	bl	furi_string_set
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r10
	bl	furi_string_get_cstr
	ldr	r2, .L409+28
	ldr	r1, .L409+8
	str	r8, [sp]
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
.L346:
	mov	r0, r10
	bl	furi_string_free
	ldr	r2, [sp, #12]
	add	r3, r7, r7, lsl #1
	add	r2, r2, r3
	movs	r3, #0
	mov	fp, r2
	str	r3, [sp, #32]
.L348:
	ldr	r3, [sp, #20]
	subs	r3, r3, #1
	str	r3, [sp, #20]
	b	.L332
.L345:
	add	fp, fp, #1
	b	.L344
.L350:
	cmp	r9, #10
	bne	.L352
	ldr	r2, [r10, r7]
	mvn	r3, #67584
	cmp	r2, r3
	bne	.L352
	ldr	r1, [sp, #100]
	lsls	r2, r1, #31
	bpl	.L352
	subs	r2, r1, #4
	sub	r2, r2, r8
	sbfx	r0, r2, #0, #25
	cmp	r2, r0
	beq	.L353
	ldr	r2, [sp, #104]
	cbnz	r2, .L354
	mov	r0, r4
	bl	elf_get_trampoline
	str	r0, [sp, #104]
.L354:
	ldr	r0, [sp, #104]
	subs	r0, r0, #4
	sub	r0, r0, r8
.L353:
	sbfx	r1, r0, #24, #1
	eors	r1, r1, r0
	mvns	r1, r1
	lsls	r2, r1, #5
	ubfx	ip, r0, #12, #10
	and	r2, r2, #134217728
	orr	r2, r2, ip
	ldr	r3, .L409+32
	lsr	ip, r0, #14
	and	ip, ip, #1024
	orr	r2, r2, ip
	and	r0, r3, r0, lsl #15
	lsls	r1, r1, #6
	orrs	r2, r2, r0
	and	r1, r1, #536870912
	orrs	r2, r2, r1
	orr	r2, r2, #-805306368
	orr	r2, r2, #61440
	b	.L407
.L352:
	add	r2, sp, #96
	mov	r1, r8
	mov	r0, r4
	bl	elf_relocate_symbol
	b	.L349
.L410:
	.align	2
.L409:
	.word	.LC27
	.word	.LC28
	.word	.LC1
	.word	.LC29
	.word	.LC20
	.word	.LC26
	.word	.LC22
	.word	.LC21
	.word	134152192
.L329:
	ldr	r3, [r5, #16]
	str	r3, [sp, #12]
	cmp	r3, #0
	beq	.L378
	ldr	r3, [r5, #8]
	cmp	r3, #0
	beq	.L331
	ldr	r1, [r5, #20]
	ldr	r0, [r4, #104]
	movs	r2, #1
	bl	storage_file_seek
	bl	furi_string_alloc
	mov	r8, #1
	mov	r6, r0
	mov	fp, #30
.L375:
	udiv	r3, r7, fp
	mls	r3, fp, r3, r7
	cbnz	r3, .L360
	movs	r0, #1
	bl	furi_delay_tick
.L360:
	ldr	r0, [r4, #104]
	movs	r2, #8
	add	r1, sp, #56
	bl	storage_file_read
	cmp	r0, #8
	beq	.L361
	ldr	r2, .L411
.L408:
	ldr	r1, .L411+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r6
	bl	furi_string_free
	b	.L331
.L361:
	ldr	r3, [sp, #60]
	str	r3, [sp, #20]
	lsr	r10, r3, #8
	ldr	r3, [r5, #8]
	str	r3, [sp, #28]
	ldr	r0, [sp, #36]
	ldr	r3, [sp, #56]
	str	r3, [sp, #32]
	add	r2, sp, #52
	mov	r1, r10
	bl	address_cache_get
	cbnz	r0, .L363
	mov	r0, r6
	bl	furi_string_reset
	mov	r3, r6
	add	r2, sp, #80
	mov	r1, r10
	mov	r0, r4
	bl	elf_read_symbol
	cbnz	r0, .L364
	ldr	r2, .L411+8
	b	.L408
.L364:
	mov	r0, r6
	bl	furi_string_get_cstr
	ldrh	r9, [sp, #94]
	cmp	r9, #0
	bne	.L365
	str	r9, [sp, #96]
	bl	elf_symbolname_hash
	mov	r1, r0
	ldr	r0, [r4, #108]
	add	r2, sp, #96
	ldr	r3, [r0, #4]
	blx	r3
	cbz	r0, .L368
	ldr	r2, [sp, #96]
.L367:
	ldr	r0, [sp, #36]
	str	r2, [sp, #52]
	mov	r1, r10
	bl	AddressCache_set_at
.L363:
	ldr	r2, [sp, #52]
	adds	r3, r2, #1
	beq	.L372
	movs	r3, #0
	str	r3, [sp, #104]
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	strd	r3, r2, [sp, #96]
	ldrd	r1, r3, [sp, #28]
	add	r2, sp, #96
	add	r1, r1, r3
	mov	r0, r4
	bl	elf_relocate_symbol
	cmp	r0, #0
	it	eq
	moveq	r8, #0
.L374:
	ldr	r3, [sp, #12]
	adds	r7, r7, #1
	cmp	r3, r7
	bne	.L375
	mov	r0, r6
	bl	furi_string_free
	and	r3, r8, #1
	str	r3, [sp, #32]
	b	.L357
.L365:
	ldr	r1, [sp, #16]
	add	r0, sp, #96
	bl	ELFSectionDict_it
.L369:
	ldr	r3, [sp, #108]
	cbnz	r3, .L371
.L368:
	mov	r2, #-1
	b	.L367
.L371:
	ldrh	r1, [r3, #28]
	cmp	r1, r9
	bne	.L370
	ldr	r2, [r3, #8]
	ldr	r3, [sp, #84]
	add	r2, r2, r3
	b	.L367
.L370:
	add	r0, sp, #96
	bl	ELFSectionDict_next
	b	.L369
.L372:
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r2, .L411+12
	ldr	r1, .L411+4
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
	mov	r8, #0
	b	.L374
.L381:
	ldr	r3, [r0]
	ldr	r2, [r4, #24]
	add	r3, r3, r2
	str	r3, [r4, #24]
	b	.L380
.L383:
	ldr	r3, [r5, #12]
	add	r0, sp, #64
	add	r6, r6, r3
	bl	ELFSectionDict_next
	b	.L382
.L412:
	.align	2
.L411:
	.word	.LC23
	.word	.LC1
	.word	.LC24
	.word	.LC25
	.size	elf_file_load_sections, .-elf_file_load_sections
	.section	.text.elf_file_call_init,"ax",%progbits
	.align	1
	.global	elf_file_call_init
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_call_init, %function
elf_file_call_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r5, [r0, #132]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r5, .L414
	mov	ip, #2
	.syntax unified
	sukima2877:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L414:
	ldr	r0, [r0, #120]
	mov	r1, r5
	bl	elf_file_call_section_list
	ldr	r0, [r4, #124]
	mov	r1, r5
	bl	elf_file_call_section_list
	movs	r3, #1
	strb	r3, [r4, #132]
	pop	{r3, r4, r5, pc}
	.size	elf_file_call_init, .-elf_file_call_init
	.section	.text.elf_file_is_init_complete,"ax",%progbits
	.align	1
	.global	elf_file_is_init_complete
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_is_init_complete, %function
elf_file_is_init_complete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #132]	@ zero_extendqisi2
	bx	lr
	.size	elf_file_is_init_complete, .-elf_file_is_init_complete
	.section	.text.elf_file_get_entry_point,"ax",%progbits
	.align	1
	.global	elf_file_get_entry_point
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_get_entry_point, %function
elf_file_get_entry_point:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldrb	r3, [r0, #132]	@ zero_extendqisi2
	cbnz	r3, .L417
	mov	ip, #2
	.syntax unified
	sukima2917:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L417:
	ldr	r0, [r0, #24]
	pop	{r3, pc}
	.size	elf_file_get_entry_point, .-elf_file_get_entry_point
	.section	.text.elf_file_call_fini,"ax",%progbits
	.align	1
	.global	elf_file_call_fini
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_call_fini, %function
elf_file_call_fini:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #132]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L419
	mov	ip, #2
	.syntax unified
	sukima2940:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L419:
	ldr	r0, [r0, #128]
	movs	r1, #1
	bl	elf_file_call_section_list
	movs	r3, #0
	strb	r3, [r4, #132]
	pop	{r4, pc}
	.size	elf_file_call_fini, .-elf_file_call_fini
	.section	.text.elf_file_get_api_interface,"ax",%progbits
	.align	1
	.global	elf_file_get_api_interface
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_get_api_interface, %function
elf_file_get_api_interface:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #108]
	bx	lr
	.size	elf_file_get_api_interface, .-elf_file_get_api_interface
	.section	.text.elf_file_init_debug_info,"ax",%progbits
	.align	1
	.global	elf_file_init_debug_info
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_init_debug_info, %function
elf_file_init_debug_info:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldr	r3, [r0, #24]
	str	r3, [r1, #16]
	ldr	r3, [r0, #112]	@ unaligned
	str	r3, [r1, #8]	@ unaligned
	ldr	r3, [r0, #116]	@ unaligned
	str	r3, [r1, #12]	@ unaligned
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r4, #28]!
	str	r0, [r1]
	lsls	r0, r0, #3
	bl	malloc
	mov	r1, r4
	str	r0, [r5, #4]
	mov	r6, r0
	mov	r0, sp
	bl	ELFSectionDict_it
	movs	r4, #0
.L422:
	ldr	r3, [sp, #12]
	cbnz	r3, .L424
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L424:
	ldr	r2, [r3, #8]
	cbz	r2, .L423
	add	r1, r6, r4, lsl #3
	ldr	r3, [r3, #4]
	str	r2, [r1, #4]
	str	r3, [r6, r4, lsl #3]
	adds	r4, r4, #1
.L423:
	mov	r0, sp
	bl	ELFSectionDict_next
	b	.L422
	.size	elf_file_init_debug_info, .-elf_file_init_debug_info
	.section	.text.elf_file_clear_debug_info,"ax",%progbits
	.align	1
	.global	elf_file_clear_debug_info
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_clear_debug_info, %function
elf_file_clear_debug_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r5, #0
	mov	r4, r0
	str	r5, [r0, #8]	@ unaligned
	str	r5, [r0, #12]	@ unaligned
	ldr	r0, [r0, #4]
	cbz	r0, .L429
	bl	free
	str	r5, [r4, #4]
.L429:
	str	r5, [r4]
	pop	{r3, r4, r5, pc}
	.size	elf_file_clear_debug_info, .-elf_file_clear_debug_info
@ The same code is also used as:
	.global	folded_lib_flipper_application_elf_elf_file_c_AddressCache_array_list_pair_resize
	.thumb_set	folded_lib_flipper_application_elf_elf_file_c_AddressCache_array_list_pair_resize, AddressCache_array_list_pair_resize
