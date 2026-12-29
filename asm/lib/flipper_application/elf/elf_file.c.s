@ Main firmware build of lib/flipper_application/elf/elf_file.c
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
.LC0:
	.ascii	"Not enough memory to load section data\000"
.LC1:
	.ascii	"Elf\000"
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
	mov	r5, r1
	mov	r4, r2
	cbnz	r7, .L24
.L27:
	movs	r0, #0
.L25:
	pop	{r3, r4, r5, r6, r7, pc}
.L24:
	bl	furi_kernel_lock
	bl	memmgr_heap_get_max_free_block
	add	r7, r7, #1024
	cmp	r0, r7
	bcs	.L26
	bl	furi_kernel_unlock
	movs	r0, #2
	ldr	r2, .L33
	ldr	r1, .L33+4
	bl	furi_log_print_format
	movs	r0, #1
	b	.L25
.L26:
	ldr	r1, [r4, #32]
	ldr	r0, [r4, #20]
	bl	aligned_malloc
	ldr	r3, [r4, #20]
	str	r3, [r5, #4]
	str	r0, [r5]
	bl	furi_kernel_unlock
	ldr	r3, [r4, #4]
	cmp	r3, #8
	beq	.L27
	ldr	r1, [r4, #16]
	ldr	r0, [r6, #104]
	movs	r2, #1
	bl	storage_file_seek
	cbnz	r0, .L28
.L29:
	movs	r0, #2
	ldr	r2, .L33+8
	ldr	r1, .L33+4
	bl	furi_log_print_format
	movs	r0, #2
	b	.L25
.L28:
	ldr	r2, [r4, #20]
	ldr	r1, [r5]
	ldr	r0, [r6, #104]
	bl	storage_file_read
	ldr	r3, [r4, #20]
	cmp	r0, r3
	beq	.L27
	b	.L29
.L34:
	.align	2
.L33:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	elf_load_section_data, .-elf_load_section_data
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
	bhi	.L66
	bcs	.L53
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L60
	cmp	r1, #1073741824
	bcc	.L61
.L62:
	bl	abort
.L58:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r6, lsl #2]
	str	r7, [r3, r6, lsl #2]
.L56:
	cbnz	r0, .L57
	adds	r6, r6, #1
.L54:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L58
.L65:
	str	r5, [r4]
.L53:
	pop	{r4, r5, r6, r7, r8, pc}
.L57:
	ldr	r8, [r0]
	bl	free
	mov	r0, r8
	b	.L56
.L66:
	mov	r6, r1
	movs	r7, #0
	b	.L54
.L61:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L62
	strd	r5, r0, [r4, #4]
.L60:
	ldr	r3, [r4]
	movs	r2, #0
.L63:
	cmp	r5, r3
	bls	.L65
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L63
	.size	AddressCache_array_list_pair_resize, .-AddressCache_array_list_pair_resize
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
	mov	r5, r0
	sub	sp, sp, #44
	ldr	r0, [r0, #104]
	mov	r7, r2
	movs	r2, #1
	bl	storage_file_seek
	mov	r4, r0
	cbz	r0, .L72
	movs	r3, #0
	strb	r3, [sp, #36]
.L74:
	movs	r2, #32
	add	r1, sp, #4
	ldr	r0, [r5, #104]
	bl	storage_file_read
	add	r1, sp, #4
	mov	r6, r0
	mov	r0, r7
	bl	furi_string_cat_str
	add	r0, sp, #4
	bl	strlen
	cmp	r0, #32
	bne	.L72
	ldr	r0, [r5, #104]
	bl	storage_file_get_error
	cbnz	r0, .L75
	cmp	r6, #0
	bne	.L74
.L75:
	movs	r4, #0
.L72:
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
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
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	ldr	r3, [r0, #4]
	mov	r8, #40
	mov	r4, r0
	mov	r6, r2
	ldr	r0, [r0, #104]
	movs	r2, #1
	mla	r1, r8, r1, r3
	bl	storage_file_seek
	mov	r5, r0
	cbnz	r0, .L81
.L83:
	movs	r5, #0
.L82:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L81:
	ldr	r0, [r4, #104]
	mov	r2, r8
	mov	r1, r6
	bl	storage_file_read
	cmp	r0, #40
	bne	.L83
	ldr	r3, [r6]
	cmp	r3, #0
	beq	.L82
	ldr	r1, [r4, #8]
	mov	r2, r7
	mov	r0, r4
	add	r1, r1, r3
	pop	{r4, r5, r6, r7, r8, lr}
	b	elf_read_string_from_offset
	.size	elf_read_section, .-elf_read_section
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
	movs	r2, #1
	ldr	r0, [r4, #104]
	add	r1, r1, r8, lsl #4
	bl	storage_file_seek
	cbnz	r0, .L88
.L90:
	movs	r5, #0
.L89:
	ldr	r0, [r4, #104]
	movs	r2, #1
	mov	r1, r7
	bl	storage_file_seek
	mov	r0, r5
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L88:
	ldr	r0, [r4, #104]
	movs	r2, #16
	mov	r1, r5
	bl	storage_file_read
	cmp	r0, #16
	bne	.L90
	ldr	r3, [r5]
	cbz	r3, .L91
	ldr	r1, [r4, #20]
	mov	r2, r6
	add	r1, r1, r3
	mov	r0, r4
	bl	elf_read_string_from_offset
.L92:
	mov	r5, r0
	b	.L89
.L91:
	ldrh	r1, [r5, #14]
	mov	r3, r6
	mov	r2, sp
	mov	r0, r4
	bl	elf_read_section
	b	.L92
	.size	elf_read_symbol, .-elf_read_symbol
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
	ldr	r1, .L97
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L94
	add	r0, r4, #134
.L93:
	pop	{r3, r4, r5, pc}
.L94:
	ldr	r1, .L97+4
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L96
	add	r0, r4, #136
	b	.L93
.L96:
	movs	r0, #0
	b	.L93
.L98:
	.align	2
.L97:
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
	ldr	r0, .L100
	eors	r0, r0, r3
	ldr	r3, .L100+4
	muls	r0, r3, r0
	eor	r0, r0, r0, lsr #16
	bx	lr
.L101:
	.align	2
.L100:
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r0
	add	r0, sp, #4
	str	r1, [sp, #4]
	bl	m_core_hash.constprop.0
	ldr	r7, [r6, #12]
	ldr	r10, [r6, #20]
	add	r9, r7, #-1
	and	r9, r9, r0
	mov	r5, r2
	ldr	fp, [r10, r9, lsl #2]
	mov	r8, r1
	mov	r4, fp
.L103:
	cbnz	r4, .L106
	movs	r0, #12
	bl	malloc
	cbnz	r0, .L107
.L109:
	bl	abort
.L106:
	ldr	r3, [r4, #4]
	cmp	r3, r8
	bne	.L104
	str	r5, [r4, #8]
.L102:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L104:
	ldr	r4, [r4]
	b	.L103
.L107:
	ldr	r3, [r6]
	ldr	r2, [r6, #8]
	str	fp, [r0]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r0, [r10, r9, lsl #2]
	strd	r8, r5, [r0, #4]
	str	r3, [r6]
	bls	.L102
	cmp	r7, r7, lsl #1
	lsl	r5, r7, #1
	bcs	.L109
	mov	r1, r5
	add	r0, r6, #12
	bl	AddressCache_array_list_pair_resize
	lsl	r8, r7, #2
	mov	r9, r8
	add	fp, r5, #-1
.L110:
	cmp	r7, r4
	bne	.L117
	cmp	r5, #16
	ite	hi
	lsrhi	r5, r5, #2
	movls	r5, #0
	movs	r3, #3
	str	r5, [r6, #4]
	udiv	r3, r8, r3
	str	r3, [r6, #8]
	b	.L102
.L117:
	ldr	r1, [r6, #20]
	ldr	r2, [r1, r4, lsl #2]
	add	r3, r1, r4, lsl #2
	str	r3, [sp]
	cbnz	r2, .L111
.L116:
	adds	r4, r4, #1
	add	r9, r9, #4
	b	.L110
.L111:
	add	r1, r1, r9
	mov	r10, #0
.L115:
	adds	r0, r2, #4
	bl	m_core_hash.constprop.0
	and	r0, fp, r0
	cmp	r7, r0
	mov	r3, r2
	ldr	r2, [r2]
	bhi	.L119
	cmp	r10, #0
	bne	.L113
	ldr	r0, [sp]
	str	r2, [r0]
.L114:
	ldr	r0, [r1]
	str	r0, [r3]
	str	r3, [r1]
.L112:
	cmp	r2, #0
	bne	.L115
	b	.L116
.L113:
	str	r2, [r10]
	b	.L114
.L119:
	mov	r10, r3
	b	.L112
	.size	AddressCache_set_at, .-AddressCache_set_at
	.section	.text.address_cache_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	address_cache_get, %function
address_cache_get:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	add	r0, sp, #4
	str	r1, [sp, #4]
	bl	m_core_hash.constprop.0
	ldr	r3, [r4, #12]
	subs	r3, r3, #1
	ands	r3, r3, r0
	ldr	r0, [r4, #20]
	ldr	r0, [r0, r3, lsl #2]
.L123:
	cbz	r0, .L125
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bne	.L124
	ldr	r3, [r0, #8]
	str	r3, [r2]
	movs	r0, #1
.L125:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L124:
	ldr	r0, [r0]
	b	.L123
	.size	address_cache_get, .-address_cache_get
	.section	.rodata.elf_relocate_symbol.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"  Undefined relocation %d\000"
	.section	.text.elf_relocate_symbol,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_relocate_symbol, %function
elf_relocate_symbol:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	cmp	r2, #28
	sub	sp, sp, #28
	mov	r9, r0
	mov	r4, r1
	mov	r6, r2
	mov	fp, r3
	beq	.L128
	bgt	.L129
	cmp	r2, #3
	beq	.L130
	cmp	r2, #10
	beq	.L128
	cmp	r2, #2
.L170:
	bne	.L132
	ldr	r3, [r4]
	add	r3, r3, fp
.L172:
	str	r3, [r4]
.L135:
	movs	r0, #1
.L134:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L129:
	cmp	r2, #48
	bgt	.L132
	cmp	r2, #46
	bgt	.L133
	cmp	r2, #30
	beq	.L128
	cmp	r2, #38
	b	.L170
.L130:
	subs	r1, r3, r1
	ldr	r3, [r4]
	add	r3, r3, r1
	b	.L172
.L128:
	ldrh	r8, [r4]
	ldrh	r7, [r4, #2]
	asr	r3, r8, #10
	lsls	r2, r3, #24
	ubfx	r0, r7, #0, #11
	and	r2, r2, #16777216
	orr	r2, r2, r0, lsl #1
	ubfx	r0, r8, #0, #10
	orr	r2, r2, r0, lsl #12
	eor	r0, r3, r7, lsr #13
	eor	r5, r3, r7, lsr #11
	mvns	r0, r0
	lsls	r0, r0, #23
	mvns	r5, r5
	and	r0, r0, #8388608
	lsls	r5, r5, #22
	orrs	r2, r2, r0
	and	r5, r5, #4194304
	orrs	r5, r5, r2
	lsls	r3, r2, #7
	it	mi
	addmi	r5, r5, #-33554432
	sub	r2, fp, r4
	ands	r3, fp, #1
	add	r2, r2, r5
	str	r3, [sp, #4]
	beq	.L137
	cmp	r2, #16777216
	bge	.L148
	cmp	r2, #-16777216
	mov	r10, #4096
	bge	.L140
.L138:
	add	r3, r9, #76
	add	r2, sp, #20
	mov	r1, fp
	mov	r0, r3
	str	r3, [sp, #8]
	bl	address_cache_get
	cbnz	r0, .L141
	ldr	r2, [r9, #100]
	cbz	r2, .L142
	ldr	r0, [r2, #4]
	cmp	r0, #32
	bne	.L143
.L142:
	mov	r0, #264
	str	r2, [sp, #12]
	bl	malloc
	ldr	r2, [sp, #12]
	str	r2, [r0]
	str	r0, [r9, #100]
	mov	r2, r0
.L143:
	ldr	r0, [r2, #4]
	ldr	r1, .L174
	adds	r3, r0, #1
	add	r0, r2, r0, lsl #3
	str	r3, [r2, #4]
	strd	r1, fp, [r0, #8]
	add	r2, r2, r3, lsl #3
	ldr	r0, [sp, #8]
	str	r2, [sp, #20]
	mov	r1, fp
	bl	AddressCache_set_at
.L141:
	ldr	r2, [sp, #20]
	ldr	r3, [sp, #4]
	subs	r2, r2, r4
	add	r2, r2, r5
	cbnz	r3, .L140
	cmp	r6, #10
	beq	.L173
.L140:
	asrs	r0, r2, #24
	lsls	r5, r0, #10
	ubfx	r1, r2, #12, #10
	and	r8, r8, #63488
	and	r5, r5, #1024
	orr	r1, r1, r8
	orrs	r1, r1, r5
	strh	r1, [r4]	@ movhi
	eor	r1, r0, r2, asr #23
	mvns	r1, r1
	and	r7, r7, #49152
	eor	r0, r0, r2, asr #22
	lsls	r1, r1, #13
	ubfx	r5, r2, #1, #11
	orr	r7, r7, r10
	mvns	r0, r0
	and	r1, r1, #8192
	orr	r3, r5, r7
	lsls	r0, r0, #11
	orrs	r3, r3, r1
	and	r0, r0, #2048
	orrs	r3, r3, r0
.L171:
	strh	r3, [r4, #2]	@ movhi
	b	.L135
.L137:
	cmp	r6, #10
	bne	.L148
	ands	r3, fp, #2
	bne	.L149
.L173:
	adds	r2, r2, #3
	bic	r2, r2, #3
	mov	r10, r3
	b	.L140
.L148:
	mov	r10, #4096
	b	.L138
.L149:
	ldr	r10, [sp, #4]
	b	.L138
.L133:
	ldrh	r2, [r1]
	ldrb	r3, [r1, #2]	@ zero_extendqisi2
	ldrh	r0, [r1, #2]
	and	r5, r2, #15
	orr	r3, r3, r5, lsl #12
	ubfx	r5, r2, #10, #1
	orr	r3, r3, r5, lsl #11
	ubfx	r5, r0, #12, #3
	orr	r3, r3, r5, lsl #8
	add	r3, r3, fp
	cmp	r6, #48
	ite	eq
	lsreq	r3, r3, #16
	uxthne	r3, r3
	bic	r2, r2, #1032
	lsrs	r1, r3, #1
	bic	r2, r2, #7
	orr	r2, r2, r3, lsr #12
	and	r1, r1, #1024
	orrs	r2, r2, r1
	strh	r2, [r4]	@ movhi
	and	r0, r0, #36608
	lsls	r2, r3, #4
	uxtb	r3, r3
	and	r2, r2, #28672
	orrs	r0, r0, r3
	orr	r3, r2, r0
	b	.L171
.L132:
	movs	r0, #2
	ldr	r2, .L174+4
	ldr	r1, .L174+8
	mov	r3, r6
	bl	furi_log_print_format
	movs	r0, #0
	b	.L134
.L175:
	.align	2
.L174:
	.word	-268371745
	.word	.LC5
	.word	.LC1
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
.L177:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	cmp	r5, r3
	bcc	.L180
	str	r6, [r4]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r4, #4]
	pop	{r3, r4, r5, r6, r7, pc}
.L180:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L178:
	cbnz	r3, .L179
	adds	r5, r5, #1
	b	.L177
.L179:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L178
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
.L182:
	ldr	r3, [r0, #12]
	cbz	r3, .L184
.L181:
	pop	{r4, pc}
.L184:
	ldr	r3, [r0]
	ldr	r4, [r1, #12]
	adds	r3, r3, #1
	cmp	r4, r3
	str	r3, [r0]
	bls	.L181
	ldr	r3, [r2, r3, lsl #2]
	str	r3, [r0, #12]
	b	.L182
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
.L187:
	cbz	r4, .L186
	ldr	r0, [r4, #4]
	mov	r1, r5
	bl	strcmp
	cbnz	r0, .L188
	adds	r4, r4, #8
.L186:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L188:
	ldr	r4, [r4]
	b	.L187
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
	bne	.L191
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
.L193:
	cbnz	r4, .L197
	movs	r0, #32
	bl	malloc
	mov	ip, r0
	cbnz	r0, .L198
.L200:
	bl	abort
.L197:
	ldr	r0, [r4, #4]
	mov	r1, r7
	bl	strcmp
	cbnz	r0, .L194
	add	r2, sp, #24
	adds	r4, r4, #8
	add	r5, sp, #48
.L195:
	mov	r3, r2
	ldmia	r3!, {r0, r1}
	cmp	r3, r5
	str	r0, [r4]	@ unaligned
	str	r1, [r4, #4]	@ unaligned
	mov	r2, r3
	add	r4, r4, #8
	bne	.L195
.L196:
	ldr	r1, [sp, #4]
	mov	r0, r9
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	ELFSectionDict_get
.L194:
	ldr	r4, [r4]
	b	.L193
.L198:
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
	bls	.L196
	cmp	r6, r6, lsl #1
	lsl	r8, r6, #1
	bcs	.L200
	mov	r1, r8
	add	r0, r5, #40
	bl	ELFSectionDict_array_list_pair_resize
	lsl	fp, r6, #2
	add	r2, r8, #-1
	mov	r3, fp
	str	r2, [sp, #12]
.L201:
	cmp	r6, r4
	bne	.L209
	cmp	r8, #16
	mov	r3, #3
	udiv	r3, fp, r3
	str	r3, [r5, #36]
	ite	hi
	lsrhi	r3, r8, #2
	movls	r3, #0
	str	r3, [r5, #32]
	b	.L196
.L209:
	ldr	r2, [r5, #48]
	ldr	r7, [r2, r4, lsl #2]
	add	r1, r2, r4, lsl #2
	str	r1, [sp, #8]
	cbnz	r7, .L202
.L208:
	adds	r4, r4, #1
	adds	r3, r3, #4
	b	.L201
.L202:
	add	r10, r2, r3
	movs	r2, #0
.L207:
	ldr	r0, [r7, #4]
	strd	r2, r3, [sp, #16]
	bl	m_core_cstr_hash
	ldr	r3, [sp, #12]
	ldr	r1, [r7]
	ands	r0, r0, r3
	cmp	r6, r0
	ldr	r3, [sp, #20]
	bhi	.L203
	ldr	r2, [sp, #16]
	cbnz	r2, .L204
	ldr	r0, [sp, #8]
	str	r1, [r0]
.L205:
	ldr	r0, [r10]
	str	r0, [r7]
	str	r7, [r10]
.L214:
	mov	r7, r1
	cmp	r1, #0
	bne	.L207
	b	.L208
.L204:
	str	r1, [r2]
	b	.L205
.L203:
	mov	r2, r7
	b	.L214
.L191:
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
.LC6:
	.ascii	"Init array was called, but fini array wasn't\000"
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
	cbz	r3, .L217
	ldr	r1, .L241
	ldr	r2, .L241+4
	movs	r0, #3
	bl	furi_log_print_format
	ldr	r0, [r4, #128]
	movs	r1, #1
	bl	elf_file_call_section_list
.L217:
	add	r1, r4, #28
	mov	r0, sp
	bl	ELFSectionDict_it
.L218:
	ldr	r5, [sp, #12]
	cbnz	r5, .L220
	mov	r6, r5
.L221:
	ldr	r3, [r4, #40]
	ldr	r0, [r4, #48]
	cmp	r5, r3
	bcc	.L224
	str	r6, [r4, #40]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r4, #44]
.L225:
	ldr	r0, [r4, #100]
	cbnz	r0, .L226
	ldr	r0, [r4, #116]
	cbz	r0, .L227
	bl	free
.L227:
	ldr	r0, [r4, #104]
	cbz	r0, .L228
	bl	storage_file_free
.L228:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	free
.L220:
	ldr	r0, [r5, #8]
	bl	aligned_free
	ldr	r3, [r5, #24]
	cbz	r3, .L219
	ldr	r0, [r3]
	bl	aligned_free
	ldr	r0, [r5, #24]
	bl	free
.L219:
	ldr	r0, [r5, #4]
	bl	free
	mov	r0, sp
	bl	ELFSectionDict_next
	b	.L218
.L224:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L222:
	cbnz	r3, .L223
	adds	r5, r5, #1
	b	.L221
.L223:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L222
.L226:
	ldr	r3, [r0]
	str	r3, [r4, #100]
	bl	free
	b	.L225
.L242:
	.align	2
.L241:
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
	cbnz	r0, .L244
.L246:
	movs	r5, #0
.L245:
	mov	r0, r5
	add	sp, sp, #96
	@ sp needed
	pop	{r4, r5, r6, pc}
.L244:
	ldr	r0, [r4, #104]
	movs	r2, #1
	movs	r1, #0
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L246
	ldr	r0, [r4, #104]
	movs	r2, #52
	add	r1, sp, #44
	bl	storage_file_read
	cmp	r0, #52
	bne	.L246
	ldrh	r1, [sp, #94]
	ldr	r3, [sp, #76]
	ldr	r0, [r4, #104]
	movs	r6, #40
	movs	r2, #1
	mla	r1, r6, r1, r3
	bl	storage_file_seek
	mov	r5, r0
	cmp	r0, #0
	beq	.L246
	ldr	r0, [r4, #104]
	mov	r2, r6
	add	r1, sp, #4
	bl	storage_file_read
	cmp	r0, r6
	bne	.L246
	ldr	r3, [sp, #68]
	str	r3, [r4, #24]
	ldrh	r3, [sp, #92]
	str	r3, [r4]
	ldr	r3, [sp, #76]
	str	r3, [r4, #4]
	ldr	r3, [sp, #20]
	str	r3, [r4, #8]
	b	.L245
	.size	elf_file_open, .-elf_file_open
	.section	.rodata.elf_file_load_section_table.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	".ARM.\000"
.LC8:
	.ascii	".rel.ARM.\000"
.LC9:
	.ascii	".fast.rel.ARM.\000"
.LC10:
	.ascii	"Error loading section '%s'\000"
.LC11:
	.ascii	".rel\000"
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
.LC17:
	.ascii	"Not enough memory\000"
.LC18:
	.ascii	"No valid sections found\000"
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
	ldr	r10, .L300+48
	ldr	fp, .L300+52
	mov	r8, r0
	mov	r9, #1
	movs	r5, #0
.L254:
	ldr	r3, [r4]
	cmp	r3, r9
	bls	.L279
	mov	r0, r8
	bl	furi_string_reset
	mov	r3, r8
	mov	r2, sp
	mov	r1, r9
	mov	r0, r4
	bl	elf_read_section
	cmp	r0, #0
	beq	.L255
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	elf_section_search_start
	cbz	r0, .L256
	ldrh	r3, [r0]
	cbnz	r3, .L256
	strh	r9, [r0]	@ movhi
.L256:
	mov	r0, r8
	bl	furi_string_get_cstr
	ldr	r1, .L300
	mov	r6, r0
	bl	str_prefix
	cbnz	r0, .L273
	mov	r1, r10
	mov	r0, r6
	bl	str_prefix
	cbnz	r0, .L273
	mov	r1, fp
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L258
.L273:
	orr	r5, r5, #1
	b	.L259
.L258:
	ldr	r3, [sp, #8]
	lsls	r1, r3, #30
	bpl	.L260
	mov	r1, r6
	mov	r0, r4
	bl	elf_file_get_or_put_section
	ldr	r3, [sp, #4]
	strh	r9, [r0, #20]	@ movhi
	cmp	r3, #16
	mov	r1, r0
	bne	.L261
	str	r0, [r4, #120]
.L262:
	mov	r2, sp
	mov	r0, r4
	bl	elf_load_section_data
	mov	r7, r0
	cmp	r0, #0
	bne	.L270
	orr	r5, r5, #2
.L259:
	add	r9, r9, #1
	b	.L254
.L261:
	cmp	r3, #14
	bne	.L263
	str	r0, [r4, #124]
	b	.L262
.L263:
	cmp	r3, #15
	it	eq
	streq	r0, [r4, #128]
	b	.L262
.L260:
	lsls	r2, r3, #25
	bpl	.L266
	ldr	r1, .L300+4
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L267
	adds	r1, r6, #4
	mov	r0, r4
	bl	elf_file_get_or_put_section
	ldr	r3, [sp, #20]
	lsrs	r3, r3, #3
	str	r3, [r0, #8]
	ldr	r3, [sp, #16]
	str	r3, [r0, #12]
	orr	r5, r5, #4
	b	.L259
.L267:
	ldr	r2, .L300+8
	ldr	r1, .L300+12
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
.L268:
	ldr	r2, .L300+16
	ldr	r1, .L300+12
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r8
	bl	furi_string_free
	b	.L284
.L266:
	ldr	r1, .L300+20
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L269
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
	cbnz	r0, .L270
	orr	r5, r5, #64
	b	.L259
.L270:
	ldr	r2, .L300+24
	ldr	r1, .L300+12
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r7, #1
	bne	.L275
	movs	r0, #2
	ldr	r2, .L300+28
	ldr	r1, .L300+12
	bl	furi_log_print_format
	mov	r0, r8
	bl	furi_string_free
.L298:
	mov	r0, r7
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L269:
	ldr	r1, .L300+32
	mov	r0, r6
	bl	strcmp
	cbnz	r0, .L271
	ldr	r3, [sp, #16]
	str	r3, [r4, #16]
	ldr	r3, [sp, #20]
	lsrs	r3, r3, #4
	str	r3, [r4, #12]
	orr	r5, r5, #8
	b	.L259
.L271:
	ldr	r1, .L300+36
	mov	r0, r6
	bl	strcmp
	cbnz	r0, .L272
	ldr	r3, [sp, #16]
	str	r3, [r4, #20]
	orr	r5, r5, #16
	b	.L259
.L272:
	ldr	r1, .L300+40
	mov	r0, r6
	bl	strcmp
	cmp	r0, #0
	bne	.L273
	ldr	r0, [sp, #20]
	str	r0, [r4, #112]
	bl	malloc
	ldr	r1, [sp, #16]
	str	r0, [r4, #116]
	movs	r2, #1
	ldr	r0, [r4, #104]
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L268
	ldr	r2, [sp, #20]
	ldr	r1, [r4, #116]
	ldr	r0, [r4, #104]
	bl	storage_file_read
	ldr	r3, [sp, #20]
	cmp	r0, r3
	bne	.L268
	orr	r5, r5, #32
	b	.L259
.L275:
	cmp	r7, #2
	beq	.L268
	mov	r0, r8
	bl	furi_string_free
.L278:
	ldr	r2, .L300+44
	ldr	r1, .L300+12
	movs	r0, #2
	bl	furi_log_print_format
.L284:
	movs	r7, #0
	b	.L298
.L255:
	mov	r5, r0
.L279:
	mov	r0, r8
	bl	furi_string_free
	and	r3, r5, #24
	cmp	r3, #24
	beq	.L285
	lsls	r3, r5, #25
	bpl	.L278
.L285:
	ldrh	r3, [r4, #134]
	cbnz	r3, .L282
	ldr	r3, [r4]
	strh	r3, [r4, #134]	@ movhi
.L282:
	ldrh	r3, [r4, #136]
	cbnz	r3, .L283
	ldr	r3, [r4]
	strh	r3, [r4, #136]	@ movhi
.L283:
	movs	r7, #2
	b	.L298
.L301:
	.align	2
.L300:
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
	cbz	r0, .L310
	ldrh	r4, [r0]
	cmp	r4, #0
	it	eq
	moveq	r4, #1
.L307:
	ldr	r3, [r6]
	cmp	r3, r4
	bls	.L309
	mov	r0, r5
	bl	furi_string_reset
	mov	r3, r5
	mov	r2, sp
	mov	r1, r4
	mov	r0, r6
	bl	elf_read_section
	cbnz	r0, .L304
.L309:
	movs	r4, #0
.L305:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L304:
	mov	r1, r7
	mov	r0, r5
	bl	furi_string_cmp_str
	cbz	r0, .L306
	adds	r4, r4, #1
	b	.L307
.L310:
	movs	r4, #1
	b	.L307
.L306:
	ldrd	r1, r2, [sp, #16]
	ldr	r0, [r6, #104]
	mov	r3, r9
	blx	r8
	adds	r4, r0, #1
	uxtb	r4, r4
	b	.L305
	.size	elf_process_section, .-elf_process_section
	.section	.rodata.elf_file_load_sections.str1.1,"aMS",%progbits,1
.LC20:
	.ascii	"Unsupported fast relocation version %d\000"
.LC21:
	.ascii	"Failed to resolve address for symbol %s (hash %lX)\000"
.LC22:
	.ascii	"Failed to resolve address for hash %lX (string not "
	.ascii	"found)\000"
.LC23:
	.ascii	"  reloc read fail\000"
.LC24:
	.ascii	"  symbol read fail\000"
.LC25:
	.ascii	"  No symbol address of %s\000"
.LC26:
	.ascii	"Error relocating section '%s'\000"
.LC27:
	.ascii	".text\000"
.LC28:
	.ascii	"No .text section found\000"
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
	cbnz	r3, .L313
	mov	ip, #2
	.syntax unified
	sukima2153:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L313:
	add	r3, r0, #52
	movs	r5, #0
	str	r3, [sp, #24]
	add	r3, r0, #64
	strd	r5, r5, [r0, #64]
	str	r5, [r0, #52]
	str	r5, [r0, #72]
	movs	r1, #16
	mov	r0, r3
	str	r3, [sp, #32]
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
	str	r3, [sp, #28]
	bl	AddressCache_array_list_pair_resize
	add	r3, r4, #28
	strd	r5, r6, [r4, #80]
	mov	r1, r3
	add	r0, sp, #64
	str	r3, [sp, #12]
	bl	ELFSectionDict_it
	str	r5, [sp, #16]
.L314:
	ldr	r6, [sp, #76]
	cmp	r6, #0
	bne	.L358
	ldr	r3, [sp, #16]
	cbnz	r3, .L359
	ldr	r1, .L384
	ldr	r0, [sp, #12]
	bl	ELFSectionDict_get
	cmp	r0, #0
	bne	.L360
	ldr	r2, .L384+4
	ldr	r1, .L384+8
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #1
	str	r3, [sp, #16]
.L359:
	ldr	r0, [sp, #32]
	bl	AddressCache_array_list_pair_clear
	ldr	r0, [sp, #28]
	bl	AddressCache_array_list_pair_clear
	ldr	r1, [sp, #12]
	add	r0, sp, #64
	bl	ELFSectionDict_it
	movs	r6, #0
.L361:
	ldr	r5, [sp, #76]
	cmp	r5, #0
	bne	.L362
	movs	r0, #4
	ldr	r2, .L384+12
	ldr	r1, .L384+8
	mov	r3, r6
	bl	furi_log_print_format
	ldr	r0, [r4, #104]
	cbz	r0, .L363
	bl	storage_file_free
	str	r5, [r4, #104]
.L363:
	ldr	r0, [sp, #16]
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L358:
	ldr	r7, [r6, #24]
	cmp	r7, #0
	beq	.L315
	ldr	r5, [r7]
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L316
	ldr	r2, .L384+16
	ldr	r1, .L384+8
	movs	r0, #2
	bl	furi_log_print_format
.L317:
	ldr	r3, [r6, #4]
	ldr	r2, .L384+20
	ldr	r1, .L384+8
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #2
	str	r3, [sp, #16]
	b	.L357
.L316:
	ldr	r2, [r5, #1]
	str	r2, [sp, #40]
	movs	r2, #0
	adds	r5, r5, #5
	str	r2, [sp, #20]
	mov	fp, r3
.L318:
	ldr	r3, [sp, #40]
	ldr	r2, [sp, #20]
	cmp	r3, r2
	bne	.L335
	ldr	r3, [r6, #24]
	ldr	r0, [r3]
	bl	aligned_free
	ldr	r0, [r6, #24]
	bl	free
	movs	r3, #0
	str	r3, [r6, #24]
.L336:
	cmp	fp, #0
	beq	.L317
.L357:
	add	r0, sp, #64
	bl	ELFSectionDict_next
	b	.L314
.L335:
	ldrb	r9, [r5]	@ zero_extendqisi2
	ldr	r10, [r5, #1]
	ldr	r7, [r5, #5]
	lsrs	r3, r9, #7
	bne	.L319
	ldr	r0, [r4, #108]
	str	r3, [sp, #96]
	add	r2, sp, #96
	ldr	r3, [r0, #4]
	mov	r1, r10
	add	r8, r5, #9
	blx	r3
	cbz	r0, .L327
	ldr	r3, [sp, #96]
	b	.L324
.L319:
	ldr	r3, [r5, #9]
	ldr	r1, [sp, #12]
	str	r3, [sp, #36]
	add	r0, sp, #96
	add	r8, r5, #13
	bl	ELFSectionDict_it
.L322:
	ldr	r3, [sp, #108]
	cbnz	r3, .L325
	ldr	r7, [sp, #36]
.L326:
	add	r5, r7, r7, lsl #1
	and	r9, r9, #127
	add	r5, r5, r8
.L328:
	cmp	r5, r8
	beq	.L333
	ldr	r1, [r8], #3
	ldr	r0, [r6, #8]
	str	r3, [sp, #36]
	bic	r1, r1, #-16777216
	add	r1, r1, r0
	mov	r2, r9
	mov	r0, r4
	bl	elf_relocate_symbol
	ldr	r3, [sp, #36]
	b	.L328
.L325:
	ldrh	r2, [r3, #28]
	cmp	r10, r2
	bne	.L323
	ldr	r3, [r3, #8]
	add	r3, r3, r7
	ldr	r7, [sp, #36]
.L324:
	adds	r1, r3, #1
	bne	.L326
.L327:
	bl	furi_string_alloc
	mov	r9, r0
	bl	furi_string_alloc
	mov	fp, #0
	mov	r5, r0
.L329:
	ldr	r3, [r4, #12]
	cmp	fp, r3
	mov	r0, r5
	bcc	.L332
	bl	furi_string_free
	ldr	r2, .L384+24
	ldr	r1, .L384+8
	mov	r3, r10
	movs	r0, #2
	bl	furi_log_print_format
	b	.L331
.L323:
	add	r0, sp, #96
	bl	ELFSectionDict_next
	b	.L322
.L332:
	bl	furi_string_reset
	mov	r3, r5
	add	r2, sp, #96
	mov	r1, fp
	mov	r0, r4
	bl	elf_read_symbol
	cbz	r0, .L330
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	elf_symbolname_hash
	cmp	r10, r0
	bne	.L330
	mov	r1, r5
	mov	r0, r9
	bl	furi_string_set
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r9
	bl	furi_string_get_cstr
	ldr	r2, .L384+28
	ldr	r1, .L384+8
	str	r10, [sp]
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
.L331:
	mov	r0, r9
	bl	furi_string_free
	add	r7, r7, r7, lsl #1
	add	r5, r8, r7
	mov	fp, #0
.L333:
	ldr	r3, [sp, #20]
	adds	r3, r3, #1
	str	r3, [sp, #20]
	b	.L318
.L330:
	add	fp, fp, #1
	b	.L329
.L315:
	ldr	r3, [r6, #16]
	str	r3, [sp, #20]
	cmp	r3, #0
	beq	.L357
	ldr	r3, [r6, #8]
	cmp	r3, #0
	beq	.L317
	ldr	r1, [r6, #20]
	ldr	r0, [r4, #104]
	movs	r2, #1
	bl	storage_file_seek
	bl	furi_string_alloc
	mov	r9, #1
	mov	r5, r0
	mov	fp, #30
.L354:
	udiv	r3, r7, fp
	mls	r3, fp, r3, r7
	cbnz	r3, .L339
	movs	r0, #1
	bl	furi_delay_tick
.L339:
	ldr	r0, [r4, #104]
	movs	r2, #8
	add	r1, sp, #56
	bl	storage_file_read
	cmp	r0, #8
	beq	.L340
	ldr	r2, .L384+32
.L383:
	ldr	r1, .L384+8
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r5
	bl	furi_string_free
	b	.L317
.L340:
	ldr	r3, [sp, #60]
	str	r3, [sp, #36]
	lsr	r8, r3, #8
	ldr	r3, [r6, #8]
	str	r3, [sp, #40]
	ldr	r0, [sp, #24]
	ldr	r3, [sp, #56]
	str	r3, [sp, #44]
	add	r2, sp, #52
	mov	r1, r8
	bl	address_cache_get
	cbnz	r0, .L342
	mov	r0, r5
	bl	furi_string_reset
	mov	r3, r5
	add	r2, sp, #80
	mov	r1, r8
	mov	r0, r4
	bl	elf_read_symbol
	cbnz	r0, .L343
	ldr	r2, .L384+36
	b	.L383
.L343:
	mov	r0, r5
	bl	furi_string_get_cstr
	ldrh	r10, [sp, #94]
	cmp	r10, #0
	bne	.L344
	str	r10, [sp, #96]
	bl	elf_symbolname_hash
	mov	r1, r0
	ldr	r0, [r4, #108]
	add	r2, sp, #96
	ldr	r3, [r0, #4]
	blx	r3
	cmp	r0, #0
	beq	.L347
	ldr	r2, [sp, #96]
.L346:
	ldr	r0, [sp, #24]
	str	r2, [sp, #52]
	mov	r1, r8
	bl	AddressCache_set_at
.L342:
	ldr	r3, [sp, #52]
	adds	r2, r3, #1
	beq	.L351
	ldrd	r1, r0, [sp, #40]
	ldrb	r2, [sp, #36]	@ zero_extendqisi2
	add	r1, r1, r0
	mov	r0, r4
	bl	elf_relocate_symbol
	cbnz	r0, .L352
.L353:
	mov	r9, #0
.L352:
	ldr	r3, [sp, #20]
	adds	r7, r7, #1
	cmp	r3, r7
	bne	.L354
	mov	r0, r5
	bl	furi_string_free
	mov	fp, r9
	b	.L336
.L385:
	.align	2
.L384:
	.word	.LC27
	.word	.LC28
	.word	.LC1
	.word	.LC29
	.word	.LC20
	.word	.LC26
	.word	.LC22
	.word	.LC21
	.word	.LC23
	.word	.LC24
.L344:
	ldr	r1, [sp, #12]
	add	r0, sp, #96
	bl	ELFSectionDict_it
.L348:
	ldr	r3, [sp, #108]
	cbnz	r3, .L350
.L347:
	mov	r2, #-1
	b	.L346
.L350:
	ldrh	r1, [r3, #28]
	cmp	r1, r10
	bne	.L349
	ldr	r2, [r3, #8]
	ldr	r3, [sp, #84]
	add	r2, r2, r3
	b	.L346
.L349:
	add	r0, sp, #96
	bl	ELFSectionDict_next
	b	.L348
.L351:
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r2, .L386
	ldr	r1, .L386+4
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
	b	.L353
.L360:
	ldr	r3, [r0]
	ldr	r2, [r4, #24]
	add	r3, r3, r2
	str	r3, [r4, #24]
	b	.L359
.L362:
	ldr	r3, [r5, #12]
	add	r0, sp, #64
	add	r6, r6, r3
	bl	ELFSectionDict_next
	b	.L361
.L387:
	.align	2
.L386:
	.word	.LC25
	.word	.LC1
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
	cbz	r5, .L389
	mov	ip, #2
	.syntax unified
	sukima2710:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L389:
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
	cbnz	r3, .L392
	mov	ip, #2
	.syntax unified
	sukima2750:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L392:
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
	cbnz	r3, .L394
	mov	ip, #2
	.syntax unified
	sukima2773:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L394:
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
.L397:
	ldr	r3, [sp, #12]
	cbnz	r3, .L399
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L399:
	ldr	r2, [r3, #8]
	cbz	r2, .L398
	add	r1, r6, r4, lsl #3
	ldr	r3, [r3, #4]
	str	r2, [r1, #4]
	str	r3, [r6, r4, lsl #3]
	adds	r4, r4, #1
.L398:
	mov	r0, sp
	bl	ELFSectionDict_next
	b	.L397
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
	cbz	r0, .L404
	bl	free
	str	r5, [r4, #4]
.L404:
	str	r5, [r4]
	pop	{r3, r4, r5, pc}
	.size	elf_file_clear_debug_info, .-elf_file_clear_debug_info
@ The same code is also used as:
	.global	folded_lib_flipper_application_elf_elf_file_c_AddressCache_array_list_pair_resize
	.thumb_set	folded_lib_flipper_application_elf_elf_file_c_AddressCache_array_list_pair_resize, AddressCache_array_list_pair_resize
