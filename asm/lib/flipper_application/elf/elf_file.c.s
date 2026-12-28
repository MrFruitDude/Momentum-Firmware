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
	ldr	r0, [r6, #100]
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
	ldr	r0, [r6, #100]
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
	.section	.text.ELFSectionDict_array_list_pair_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ELFSectionDict_array_list_pair_resize, %function
ELFSectionDict_array_list_pair_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	cmp	r3, r1
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	bhi	.L48
	bcs	.L35
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L42
	cmp	r1, #1073741824
	bcc	.L43
.L44:
	bl	abort
.L40:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r6, lsl #2]
	str	r7, [r3, r6, lsl #2]
.L38:
	cbnz	r0, .L39
	adds	r6, r6, #1
.L36:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L40
.L47:
	str	r5, [r4]
.L35:
	pop	{r4, r5, r6, r7, r8, pc}
.L39:
	ldr	r8, [r0]
	bl	free
	mov	r0, r8
	b	.L38
.L48:
	mov	r6, r1
	movs	r7, #0
	b	.L36
.L43:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L44
	strd	r5, r0, [r4, #4]
.L42:
	ldr	r3, [r4]
	movs	r2, #0
.L45:
	cmp	r5, r3
	bls	.L47
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L45
	.size	ELFSectionDict_array_list_pair_resize, .-ELFSectionDict_array_list_pair_resize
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
	ldr	r0, [r0, #100]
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
	ldr	r0, [r5, #100]
	bl	storage_file_read
	add	r1, sp, #4
	mov	r6, r0
	mov	r0, r7
	bl	furi_string_cat_str
	add	r0, sp, #4
	bl	strlen
	cmp	r0, #32
	bne	.L72
	ldr	r0, [r5, #100]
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
	ldr	r0, [r0, #100]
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
	ldr	r0, [r4, #100]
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
	ldr	r0, [r0, #100]
	mov	r8, r1
	mov	r5, r2
	mov	r6, r3
	bl	storage_file_tell
	ldr	r1, [r4, #16]
	mov	r7, r0
	movs	r2, #1
	ldr	r0, [r4, #100]
	add	r1, r1, r8, lsl #4
	bl	storage_file_seek
	cbnz	r0, .L88
.L90:
	movs	r5, #0
.L89:
	ldr	r0, [r4, #100]
	movs	r2, #1
	mov	r1, r7
	bl	storage_file_seek
	mov	r0, r5
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L88:
	ldr	r0, [r4, #100]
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
	add	r0, r4, #130
.L93:
	pop	{r3, r4, r5, pc}
.L94:
	ldr	r1, .L97+4
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L96
	add	r0, r4, #132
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
.L103:
	cbz	r0, .L105
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bne	.L104
	ldr	r3, [r0, #8]
	str	r3, [r2]
	movs	r0, #1
.L105:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L104:
	ldr	r0, [r0]
	b	.L103
	.size	address_cache_get, .-address_cache_get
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
.L108:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	cmp	r5, r3
	bcc	.L111
	str	r6, [r4]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r4, #4]
	pop	{r3, r4, r5, r6, r7, pc}
.L111:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L109:
	cbnz	r3, .L110
	adds	r5, r5, #1
	b	.L108
.L110:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L109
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
.L113:
	ldr	r3, [r0, #12]
	cbz	r3, .L115
.L112:
	pop	{r4, pc}
.L115:
	ldr	r3, [r0]
	ldr	r4, [r1, #12]
	adds	r3, r3, #1
	cmp	r4, r3
	str	r3, [r0]
	bls	.L112
	ldr	r3, [r2, r3, lsl #2]
	str	r3, [r0, #12]
	b	.L113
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
.L118:
	cbz	r4, .L117
	ldr	r0, [r4, #4]
	mov	r1, r5
	bl	strcmp
	cbnz	r0, .L119
	adds	r4, r4, #8
.L117:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L119:
	ldr	r4, [r4]
	b	.L118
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
	bne	.L122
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
.L124:
	cbnz	r4, .L128
	movs	r0, #32
	bl	malloc
	mov	ip, r0
	cbnz	r0, .L129
.L131:
	bl	abort
.L128:
	ldr	r0, [r4, #4]
	mov	r1, r7
	bl	strcmp
	cbnz	r0, .L125
	add	r2, sp, #24
	adds	r4, r4, #8
	add	r5, sp, #48
.L126:
	mov	r3, r2
	ldmia	r3!, {r0, r1}
	cmp	r3, r5
	str	r0, [r4]	@ unaligned
	str	r1, [r4, #4]	@ unaligned
	mov	r2, r3
	add	r4, r4, #8
	bne	.L126
.L127:
	ldr	r1, [sp, #4]
	mov	r0, r9
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	ELFSectionDict_get
.L125:
	ldr	r4, [r4]
	b	.L124
.L129:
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
	bls	.L127
	cmp	r6, r6, lsl #1
	lsl	r8, r6, #1
	bcs	.L131
	mov	r1, r8
	add	r0, r5, #40
	bl	ELFSectionDict_array_list_pair_resize
	lsl	fp, r6, #2
	add	r2, r8, #-1
	mov	r3, fp
	str	r2, [sp, #12]
.L132:
	cmp	r6, r4
	bne	.L140
	cmp	r8, #16
	mov	r3, #3
	udiv	r3, fp, r3
	str	r3, [r5, #36]
	ite	hi
	lsrhi	r3, r8, #2
	movls	r3, #0
	str	r3, [r5, #32]
	b	.L127
.L140:
	ldr	r2, [r5, #48]
	ldr	r7, [r2, r4, lsl #2]
	add	r1, r2, r4, lsl #2
	str	r1, [sp, #8]
	cbnz	r7, .L133
.L139:
	adds	r4, r4, #1
	adds	r3, r3, #4
	b	.L132
.L133:
	add	r10, r2, r3
	movs	r2, #0
.L138:
	ldr	r0, [r7, #4]
	strd	r2, r3, [sp, #16]
	bl	m_core_cstr_hash
	ldr	r3, [sp, #12]
	ldr	r1, [r7]
	ands	r0, r0, r3
	cmp	r6, r0
	ldr	r3, [sp, #20]
	bhi	.L134
	ldr	r2, [sp, #16]
	cbnz	r2, .L135
	ldr	r0, [sp, #8]
	str	r1, [r0]
.L136:
	ldr	r0, [r10]
	str	r0, [r7]
	str	r7, [r10]
.L145:
	mov	r7, r1
	cmp	r1, #0
	bne	.L138
	b	.L139
.L135:
	str	r1, [r2]
	b	.L136
.L134:
	mov	r2, r7
	b	.L145
.L122:
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	elf_file_get_or_put_section, .-elf_file_get_or_put_section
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
.L147:
	cbnz	r4, .L150
	movs	r0, #12
	bl	malloc
	cbnz	r0, .L151
.L153:
	bl	abort
.L150:
	ldr	r3, [r4, #4]
	cmp	r3, r8
	bne	.L148
	str	r5, [r4, #8]
.L146:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L148:
	ldr	r4, [r4]
	b	.L147
.L151:
	ldr	r3, [r6]
	ldr	r2, [r6, #8]
	str	fp, [r0]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r0, [r10, r9, lsl #2]
	strd	r8, r5, [r0, #4]
	str	r3, [r6]
	bls	.L146
	cmp	r7, r7, lsl #1
	lsl	r5, r7, #1
	bcs	.L153
	mov	r1, r5
	add	r0, r6, #12
	bl	AddressCache_array_list_pair_resize
	lsl	r8, r7, #2
	mov	r9, r8
	add	fp, r5, #-1
.L154:
	cmp	r7, r4
	bne	.L161
	cmp	r5, #16
	ite	hi
	lsrhi	r5, r5, #2
	movls	r5, #0
	movs	r3, #3
	str	r5, [r6, #4]
	udiv	r3, r8, r3
	str	r3, [r6, #8]
	b	.L146
.L161:
	ldr	r1, [r6, #20]
	ldr	r2, [r1, r4, lsl #2]
	add	r3, r1, r4, lsl #2
	str	r3, [sp]
	cbnz	r2, .L155
.L160:
	adds	r4, r4, #1
	add	r9, r9, #4
	b	.L154
.L155:
	add	r1, r1, r9
	mov	r10, #0
.L159:
	adds	r0, r2, #4
	bl	m_core_hash.constprop.0
	and	r0, fp, r0
	cmp	r7, r0
	mov	r3, r2
	ldr	r2, [r2]
	bhi	.L163
	cmp	r10, #0
	bne	.L157
	ldr	r0, [sp]
	str	r2, [r0]
.L158:
	ldr	r0, [r1]
	str	r0, [r3]
	str	r3, [r1]
.L156:
	cmp	r2, #0
	bne	.L159
	b	.L160
.L157:
	str	r2, [r10]
	b	.L158
.L163:
	mov	r10, r3
	b	.L156
	.size	AddressCache_set_at, .-AddressCache_set_at
	.section	.rodata.elf_relocate_symbol.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"  Undefined relocation %d\000"
.LC5:
	.ascii	"\337\370\002\300`G\000"
	.section	.text.elf_relocate_symbol,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_relocate_symbol, %function
elf_relocate_symbol:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	cmp	r2, #28
	mov	r5, r1
	sub	sp, sp, #20
	mov	r7, r2
	mov	r1, r3
	beq	.L167
	bgt	.L168
	cmp	r2, #3
	beq	.L169
	cmp	r2, #10
	beq	.L167
	cmp	r2, #2
.L204:
	bne	.L171
.L206:
	ldr	r3, [r5]
	add	r3, r3, r1
	str	r3, [r5]
.L174:
	movs	r0, #1
.L173:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L168:
	cmp	r2, #48
	bgt	.L171
	cmp	r2, #46
	bgt	.L172
	cmp	r2, #30
	beq	.L167
	cmp	r2, #38
	b	.L204
.L169:
	subs	r1, r3, r5
	b	.L206
.L167:
	ldrh	r10, [r5]
	ldrh	r9, [r5, #2]
	asr	r3, r10, #10
	lsls	r2, r3, #24
	ubfx	r4, r9, #0, #11
	and	r2, r2, #16777216
	orr	r2, r2, r4, lsl #1
	ubfx	r4, r10, #0, #10
	orr	r2, r2, r4, lsl #12
	eor	r4, r3, r9, lsr #13
	eor	r6, r3, r9, lsr #11
	mvns	r4, r4
	lsls	r4, r4, #23
	mvns	r6, r6
	and	r4, r4, #8388608
	lsls	r6, r6, #22
	orrs	r2, r2, r4
	and	r6, r6, #4194304
	orrs	r6, r6, r2
	lsls	r3, r2, #7
	it	mi
	addmi	r6, r6, #-33554432
	subs	r4, r1, r5
	ands	fp, r1, #1
	add	r4, r4, r6
	beq	.L176
	cmp	r4, #16777216
	bge	.L185
	cmp	r4, #-16777216
	mov	r8, #4096
	bge	.L179
.L177:
	add	r4, r0, #76
	add	r2, sp, #12
	mov	r0, r4
	bl	address_cache_get
	cbnz	r0, .L180
	movs	r0, #10
	str	r1, [sp, #4]
	bl	malloc
	ldr	r3, .L207
	ldr	r1, [sp, #4]
	mov	r2, r0
	ldr	r0, [r3]	@ unaligned
	ldrh	r3, [r3, #4]	@ unaligned
	str	r0, [r2]
	strh	r3, [r2, #4]	@ unaligned
	str	r1, [r2, #6]	@ unaligned
	mov	r0, r4
	str	r2, [sp, #12]
	bl	AddressCache_set_at
.L180:
	ldr	r4, [sp, #12]
	subs	r4, r4, r5
	add	r4, r4, r6
	cmp	fp, #0
	bne	.L179
	cmp	r7, #10
	ittt	eq
	addeq	r4, r4, #3
	biceq	r4, r4, #3
	moveq	r8, fp
	b	.L179
.L176:
	cmp	r7, #10
	bne	.L185
	ands	r8, r1, #2
	bne	.L186
	adds	r4, r4, #3
	bic	r4, r4, #3
.L179:
	asrs	r2, r4, #24
	lsls	r1, r2, #10
	ubfx	r3, r4, #12, #10
	and	r10, r10, #63488
	and	r1, r1, #1024
	orr	r3, r3, r10
	orrs	r3, r3, r1
	strh	r3, [r5]	@ movhi
	eor	r3, r2, r4, asr #23
	mvns	r3, r3
	and	r9, r9, #49152
	eor	r2, r2, r4, asr #22
	lsls	r3, r3, #13
	ubfx	r1, r4, #1, #11
	orr	r9, r9, r8
	mvns	r2, r2
	and	r3, r3, #8192
	orr	r1, r1, r9
	lsls	r2, r2, #11
	orrs	r3, r3, r1
	and	r2, r2, #2048
	orrs	r3, r3, r2
.L205:
	strh	r3, [r5, #2]	@ movhi
	b	.L174
.L185:
	mov	r8, #4096
	b	.L177
.L186:
	mov	r8, fp
	b	.L177
.L172:
	ldrh	r2, [r5]
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	ldrh	r0, [r5, #2]
	and	r4, r2, #15
	orr	r3, r3, r4, lsl #12
	ubfx	r4, r2, #10, #1
	orr	r3, r3, r4, lsl #11
	ubfx	r4, r0, #12, #3
	orr	r3, r3, r4, lsl #8
	add	r3, r3, r1
	cmp	r7, #48
	ite	eq
	lsreq	r3, r3, #16
	uxthne	r3, r3
	bic	r2, r2, #1032
	lsrs	r1, r3, #1
	bic	r2, r2, #7
	orr	r2, r2, r3, lsr #12
	and	r1, r1, #1024
	orrs	r2, r2, r1
	strh	r2, [r5]	@ movhi
	and	r0, r0, #36608
	lsls	r2, r3, #4
	uxtb	r3, r3
	and	r2, r2, #28672
	orrs	r0, r0, r3
	orr	r3, r2, r0
	b	.L205
.L171:
	movs	r0, #2
	ldr	r2, .L207+4
	ldr	r1, .L207+8
	mov	r3, r7
	bl	furi_log_print_format
	movs	r0, #0
	b	.L173
.L208:
	.align	2
.L207:
	.word	.LC5
	.word	.LC6
	.word	.LC1
	.size	elf_relocate_symbol, .-elf_relocate_symbol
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
	movs	r0, #136
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	mov	r0, r6
	bl	storage_file_alloc
	strd	r0, r5, [r4, #100]
	movs	r5, #0
	add	r0, r4, #40
	movs	r6, #10
	strd	r5, r5, [r4, #40]
	str	r5, [r4, #28]
	str	r5, [r4, #48]
	movs	r1, #16
	bl	ELFSectionDict_array_list_pair_resize
	add	r0, r4, #88
	strd	r5, r5, [r4, #88]
	str	r5, [r4, #32]
	str	r6, [r4, #36]
	str	r5, [r4, #76]
	str	r5, [r4, #96]
	movs	r1, #16
	bl	AddressCache_array_list_pair_resize
	strd	r5, r6, [r4, #80]
	strb	r5, [r4, #128]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	elf_file_alloc, .-elf_file_alloc
	.section	.rodata.elf_file_free.str1.1,"aMS",%progbits,1
.LC7:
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
	ldrb	r3, [r0, #128]	@ zero_extendqisi2
	sub	sp, sp, #20
	mov	r4, r0
	cbz	r3, .L211
	ldr	r1, .L239
	ldr	r2, .L239+4
	movs	r0, #3
	bl	furi_log_print_format
	ldr	r0, [r4, #124]
	movs	r1, #1
	bl	elf_file_call_section_list
.L211:
	add	r1, r4, #28
	mov	r0, sp
	bl	ELFSectionDict_it
.L212:
	ldr	r5, [sp, #12]
	cbnz	r5, .L214
	mov	r6, r5
.L215:
	ldr	r3, [r4, #40]
	ldr	r0, [r4, #48]
	cmp	r5, r3
	bcc	.L218
	str	r6, [r4, #40]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r4, #44]
	ldr	r3, [r4, #96]
	ldr	r6, [r3]
	add	r7, r4, #88
	movs	r5, #0
.L219:
	cbz	r6, .L221
.L224:
	ldr	r0, [r6, #8]
	bl	free
	ldr	r6, [r6]
.L222:
	cmp	r6, #0
	bne	.L224
	ldr	r3, [r4, #88]
	adds	r5, r5, #1
	cmp	r5, r3
	bcs	.L220
	ldr	r3, [r4, #96]
	ldr	r6, [r3, r5, lsl #2]
	b	.L222
.L214:
	ldr	r0, [r5, #8]
	bl	aligned_free
	ldr	r3, [r5, #24]
	cbz	r3, .L213
	ldr	r0, [r3]
	bl	aligned_free
	ldr	r0, [r5, #24]
	bl	free
.L213:
	ldr	r0, [r5, #4]
	bl	free
	mov	r0, sp
	bl	ELFSectionDict_next
	b	.L212
.L218:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L216:
	cbnz	r3, .L217
	adds	r5, r5, #1
	b	.L215
.L217:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L216
.L221:
	ldr	r2, [r4, #88]
	adds	r5, r5, #1
	cmp	r5, r2
	bcs	.L220
	ldr	r6, [r3, r5, lsl #2]
	b	.L219
.L220:
	mov	r0, r7
	bl	AddressCache_array_list_pair_clear
	ldr	r0, [r4, #112]
	cbz	r0, .L225
	bl	free
.L225:
	ldr	r0, [r4, #100]
	cbz	r0, .L226
	bl	storage_file_free
.L226:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	free
.L240:
	.align	2
.L239:
	.word	.LC1
	.word	.LC7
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
	ldr	r0, [r0, #100]
	bl	storage_file_open
	cbnz	r0, .L242
.L244:
	movs	r5, #0
.L243:
	mov	r0, r5
	add	sp, sp, #96
	@ sp needed
	pop	{r4, r5, r6, pc}
.L242:
	ldr	r0, [r4, #100]
	movs	r2, #1
	movs	r1, #0
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L244
	ldr	r0, [r4, #100]
	movs	r2, #52
	add	r1, sp, #44
	bl	storage_file_read
	cmp	r0, #52
	bne	.L244
	ldrh	r1, [sp, #94]
	ldr	r3, [sp, #76]
	ldr	r0, [r4, #100]
	movs	r6, #40
	movs	r2, #1
	mla	r1, r6, r1, r3
	bl	storage_file_seek
	mov	r5, r0
	cmp	r0, #0
	beq	.L244
	ldr	r0, [r4, #100]
	mov	r2, r6
	add	r1, sp, #4
	bl	storage_file_read
	cmp	r0, r6
	bne	.L244
	ldr	r3, [sp, #68]
	str	r3, [r4, #24]
	ldrh	r3, [sp, #92]
	str	r3, [r4]
	ldr	r3, [sp, #76]
	str	r3, [r4, #4]
	ldr	r3, [sp, #20]
	str	r3, [r4, #8]
	b	.L243
	.size	elf_file_open, .-elf_file_open
	.section	.rodata.elf_file_load_section_table.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	".ARM.\000"
.LC9:
	.ascii	".rel.ARM.\000"
.LC10:
	.ascii	".fast.rel.ARM.\000"
.LC11:
	.ascii	"Error loading section '%s'\000"
.LC12:
	.ascii	".rel\000"
.LC13:
	.ascii	"Unknown link info section '%s'\000"
.LC14:
	.ascii	".fast.rel\000"
.LC15:
	.ascii	".symtab\000"
.LC16:
	.ascii	".strtab\000"
.LC17:
	.ascii	".gnu_debuglink\000"
.LC18:
	.ascii	"Not enough memory\000"
.LC19:
	.ascii	"No valid sections found\000"
.LC20:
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
	ldr	r10, .L298+48
	ldr	fp, .L298+52
	mov	r8, r0
	mov	r9, #1
	movs	r5, #0
.L252:
	ldr	r3, [r4]
	cmp	r3, r9
	bls	.L277
	mov	r0, r8
	bl	furi_string_reset
	mov	r3, r8
	mov	r2, sp
	mov	r1, r9
	mov	r0, r4
	bl	elf_read_section
	cmp	r0, #0
	beq	.L253
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	elf_section_search_start
	cbz	r0, .L254
	ldrh	r3, [r0]
	cbnz	r3, .L254
	strh	r9, [r0]	@ movhi
.L254:
	mov	r0, r8
	bl	furi_string_get_cstr
	ldr	r1, .L298
	mov	r6, r0
	bl	str_prefix
	cbnz	r0, .L271
	mov	r1, r10
	mov	r0, r6
	bl	str_prefix
	cbnz	r0, .L271
	mov	r1, fp
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L256
.L271:
	orr	r5, r5, #1
	b	.L257
.L256:
	ldr	r3, [sp, #8]
	lsls	r1, r3, #30
	bpl	.L258
	mov	r1, r6
	mov	r0, r4
	bl	elf_file_get_or_put_section
	ldr	r3, [sp, #4]
	strh	r9, [r0, #20]	@ movhi
	cmp	r3, #16
	mov	r1, r0
	bne	.L259
	str	r0, [r4, #116]
.L260:
	mov	r2, sp
	mov	r0, r4
	bl	elf_load_section_data
	mov	r7, r0
	cmp	r0, #0
	bne	.L268
	orr	r5, r5, #2
.L257:
	add	r9, r9, #1
	b	.L252
.L259:
	cmp	r3, #14
	bne	.L261
	str	r0, [r4, #120]
	b	.L260
.L261:
	cmp	r3, #15
	it	eq
	streq	r0, [r4, #124]
	b	.L260
.L258:
	lsls	r2, r3, #25
	bpl	.L264
	ldr	r1, .L298+4
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L265
	adds	r1, r6, #4
	mov	r0, r4
	bl	elf_file_get_or_put_section
	ldr	r3, [sp, #20]
	lsrs	r3, r3, #3
	str	r3, [r0, #8]
	ldr	r3, [sp, #16]
	str	r3, [r0, #12]
	orr	r5, r5, #4
	b	.L257
.L265:
	ldr	r2, .L298+8
	ldr	r1, .L298+12
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
.L266:
	ldr	r2, .L298+16
	ldr	r1, .L298+12
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r8
	bl	furi_string_free
	b	.L282
.L264:
	ldr	r1, .L298+20
	mov	r0, r6
	bl	str_prefix
	cbz	r0, .L267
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
	cbnz	r0, .L268
	orr	r5, r5, #64
	b	.L257
.L268:
	ldr	r2, .L298+24
	ldr	r1, .L298+12
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
	cmp	r7, #1
	bne	.L273
	movs	r0, #2
	ldr	r2, .L298+28
	ldr	r1, .L298+12
	bl	furi_log_print_format
	mov	r0, r8
	bl	furi_string_free
.L296:
	mov	r0, r7
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L267:
	ldr	r1, .L298+32
	mov	r0, r6
	bl	strcmp
	cbnz	r0, .L269
	ldr	r3, [sp, #16]
	str	r3, [r4, #16]
	ldr	r3, [sp, #20]
	lsrs	r3, r3, #4
	str	r3, [r4, #12]
	orr	r5, r5, #8
	b	.L257
.L269:
	ldr	r1, .L298+36
	mov	r0, r6
	bl	strcmp
	cbnz	r0, .L270
	ldr	r3, [sp, #16]
	str	r3, [r4, #20]
	orr	r5, r5, #16
	b	.L257
.L270:
	ldr	r1, .L298+40
	mov	r0, r6
	bl	strcmp
	cmp	r0, #0
	bne	.L271
	ldr	r0, [sp, #20]
	str	r0, [r4, #108]
	bl	malloc
	ldr	r1, [sp, #16]
	str	r0, [r4, #112]
	movs	r2, #1
	ldr	r0, [r4, #100]
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L266
	ldr	r2, [sp, #20]
	ldr	r1, [r4, #112]
	ldr	r0, [r4, #100]
	bl	storage_file_read
	ldr	r3, [sp, #20]
	cmp	r0, r3
	bne	.L266
	orr	r5, r5, #32
	b	.L257
.L273:
	cmp	r7, #2
	beq	.L266
	mov	r0, r8
	bl	furi_string_free
.L276:
	ldr	r2, .L298+44
	ldr	r1, .L298+12
	movs	r0, #2
	bl	furi_log_print_format
.L282:
	movs	r7, #0
	b	.L296
.L253:
	mov	r5, r0
.L277:
	mov	r0, r8
	bl	furi_string_free
	and	r3, r5, #24
	cmp	r3, #24
	beq	.L283
	lsls	r3, r5, #25
	bpl	.L276
.L283:
	ldrh	r3, [r4, #130]
	cbnz	r3, .L280
	ldr	r3, [r4]
	strh	r3, [r4, #130]	@ movhi
.L280:
	ldrh	r3, [r4, #132]
	cbnz	r3, .L281
	ldr	r3, [r4]
	strh	r3, [r4, #132]	@ movhi
.L281:
	movs	r7, #2
	b	.L296
.L299:
	.align	2
.L298:
	.word	.LC8
	.word	.LC12
	.word	.LC13
	.word	.LC1
	.word	.LC20
	.word	.LC14
	.word	.LC11
	.word	.LC18
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC19
	.word	.LC9
	.word	.LC10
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
	cbz	r0, .L308
	ldrh	r4, [r0]
	cmp	r4, #0
	it	eq
	moveq	r4, #1
.L305:
	ldr	r3, [r6]
	cmp	r3, r4
	bls	.L307
	mov	r0, r5
	bl	furi_string_reset
	mov	r3, r5
	mov	r2, sp
	mov	r1, r4
	mov	r0, r6
	bl	elf_read_section
	cbnz	r0, .L302
.L307:
	movs	r4, #0
.L303:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L302:
	mov	r1, r7
	mov	r0, r5
	bl	furi_string_cmp_str
	cbz	r0, .L304
	adds	r4, r4, #1
	b	.L305
.L308:
	movs	r4, #1
	b	.L305
.L304:
	ldrd	r1, r2, [sp, #16]
	ldr	r0, [r6, #100]
	mov	r3, r9
	blx	r8
	adds	r4, r0, #1
	uxtb	r4, r4
	b	.L303
	.size	elf_process_section, .-elf_process_section
	.section	.rodata.elf_file_load_sections.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"Unsupported fast relocation version %d\000"
.LC22:
	.ascii	"Failed to resolve address for symbol %s (hash %lX)\000"
.LC23:
	.ascii	"Failed to resolve address for hash %lX (string not "
	.ascii	"found)\000"
.LC24:
	.ascii	"  reloc read fail\000"
.LC25:
	.ascii	"  symbol read fail\000"
.LC26:
	.ascii	"  No symbol address of %s\000"
.LC27:
	.ascii	"Error relocating section '%s'\000"
.LC28:
	.ascii	".text\000"
.LC29:
	.ascii	"No .text section found\000"
.LC30:
	.ascii	"Total size of loaded sections: %zu\000"
	.section	.text.elf_file_load_sections,"ax",%progbits
	.align	1
	.global	elf_file_load_sections
	.syntax unified
	.thumb
	.thumb_func
	.type	elf_file_load_sections, %function
elf_file_load_sections:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r0, #100]
	sub	sp, sp, #108
	mov	r4, r0
	cbnz	r3, .L311
	mov	ip, #2
	.syntax unified
	sukima2164:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L311:
	add	r3, r0, #52
	movs	r5, #0
	str	r3, [sp, #20]
	add	r3, r0, #64
	strd	r5, r5, [r0, #64]
	str	r5, [r0, #52]
	str	r5, [r0, #72]
	movs	r1, #16
	mov	r0, r3
	str	r3, [sp, #24]
	bl	AddressCache_array_list_pair_resize
	movs	r3, #10
	str	r3, [r4, #60]
	add	r3, r4, #28
	str	r5, [r4, #56]
	mov	r1, r3
	add	r0, sp, #56
	str	r3, [sp, #8]
	bl	ELFSectionDict_it
	str	r5, [sp, #12]
.L312:
	ldr	r6, [sp, #68]
	cbnz	r6, .L356
	ldr	r3, [sp, #12]
	cbnz	r3, .L357
	ldr	r1, .L382
	ldr	r0, [sp, #8]
	bl	ELFSectionDict_get
	cmp	r0, #0
	bne	.L358
	ldr	r2, .L382+4
	ldr	r1, .L382+8
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #1
	str	r3, [sp, #12]
.L357:
	ldr	r0, [sp, #24]
	bl	AddressCache_array_list_pair_clear
	ldr	r1, [sp, #8]
	add	r0, sp, #56
	bl	ELFSectionDict_it
	movs	r6, #0
.L359:
	ldr	r5, [sp, #68]
	cmp	r5, #0
	bne	.L360
	movs	r0, #4
	ldr	r2, .L382+12
	ldr	r1, .L382+8
	mov	r3, r6
	bl	furi_log_print_format
	ldr	r0, [r4, #100]
	cbz	r0, .L361
	bl	storage_file_free
	str	r5, [r4, #100]
.L361:
	ldr	r0, [sp, #12]
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L356:
	ldr	r7, [r6, #24]
	cmp	r7, #0
	beq	.L313
	ldr	r5, [r7]
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L314
	ldr	r2, .L382+16
	ldr	r1, .L382+8
	movs	r0, #2
	bl	furi_log_print_format
.L315:
	ldr	r3, [r6, #4]
	ldr	r2, .L382+20
	ldr	r1, .L382+8
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #2
	str	r3, [sp, #12]
	b	.L355
.L314:
	ldr	r2, [r5, #1]
	str	r2, [sp, #32]
	movs	r2, #0
	adds	r5, r5, #5
	str	r2, [sp, #16]
	mov	r7, r3
.L316:
	ldr	r3, [sp, #32]
	ldr	r2, [sp, #16]
	cmp	r3, r2
	bne	.L333
	ldr	r3, [r6, #24]
	ldr	r0, [r3]
	bl	aligned_free
	ldr	r0, [r6, #24]
	bl	free
	movs	r3, #0
	str	r3, [r6, #24]
.L334:
	cmp	r7, #0
	beq	.L315
.L355:
	add	r0, sp, #56
	bl	ELFSectionDict_next
	b	.L312
.L333:
	ldrb	r9, [r5]	@ zero_extendqisi2
	ldr	r10, [r5, #1]
	ldr	r8, [r5, #5]
	lsrs	r3, r9, #7
	bne	.L317
	ldr	r0, [r4, #104]
	str	r3, [sp, #88]
	add	r2, sp, #88
	ldr	r3, [r0, #4]
	mov	r1, r10
	add	fp, r5, #9
	blx	r3
	cbz	r0, .L325
	ldr	r3, [sp, #88]
	b	.L322
.L317:
	ldr	r3, [r5, #9]
	ldr	r1, [sp, #8]
	str	r3, [sp, #28]
	add	r0, sp, #88
	add	fp, r5, #13
	bl	ELFSectionDict_it
.L320:
	ldr	r3, [sp, #100]
	cbnz	r3, .L323
	ldr	r8, [sp, #28]
.L324:
	add	r5, r8, r8, lsl #1
	and	r9, r9, #127
	add	r5, r5, fp
.L326:
	cmp	fp, r5
	beq	.L331
	ldr	r1, [fp], #3
	ldr	r0, [r6, #8]
	str	r3, [sp, #28]
	bic	r1, r1, #-16777216
	add	r1, r1, r0
	mov	r2, r9
	mov	r0, r4
	bl	elf_relocate_symbol
	ldr	r3, [sp, #28]
	b	.L326
.L323:
	ldrh	r2, [r3, #28]
	cmp	r10, r2
	bne	.L321
	ldr	r3, [r3, #8]
	add	r3, r3, r8
	ldr	r8, [sp, #28]
.L322:
	adds	r1, r3, #1
	bne	.L324
.L325:
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r9, #0
	mov	r5, r0
.L327:
	ldr	r3, [r4, #12]
	cmp	r9, r3
	mov	r0, r5
	bcc	.L330
	bl	furi_string_free
	ldr	r2, .L382+24
	ldr	r1, .L382+8
	mov	r3, r10
	movs	r0, #2
	bl	furi_log_print_format
	b	.L329
.L321:
	add	r0, sp, #88
	bl	ELFSectionDict_next
	b	.L320
.L330:
	bl	furi_string_reset
	mov	r3, r5
	add	r2, sp, #88
	mov	r1, r9
	mov	r0, r4
	bl	elf_read_symbol
	cbz	r0, .L328
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	elf_symbolname_hash
	cmp	r10, r0
	bne	.L328
	mov	r1, r5
	mov	r0, r7
	bl	furi_string_set
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, .L382+28
	ldr	r1, .L382+8
	str	r10, [sp]
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
.L329:
	mov	r0, r7
	bl	furi_string_free
	add	r8, r8, r8, lsl #1
	add	r5, fp, r8
	movs	r7, #0
.L331:
	ldr	r3, [sp, #16]
	adds	r3, r3, #1
	str	r3, [sp, #16]
	b	.L316
.L328:
	add	r9, r9, #1
	b	.L327
.L313:
	ldr	r3, [r6, #16]
	str	r3, [sp, #16]
	cmp	r3, #0
	beq	.L355
	ldr	r3, [r6, #8]
	cmp	r3, #0
	beq	.L315
	ldr	r1, [r6, #20]
	ldr	r0, [r4, #100]
	movs	r2, #1
	bl	storage_file_seek
	bl	furi_string_alloc
	movs	r3, #1
	mov	r5, r0
	str	r3, [sp, #28]
	mov	r8, r7
	mov	r10, #30
.L352:
	udiv	r3, r8, r10
	mls	r3, r10, r3, r8
	cbnz	r3, .L337
	movs	r0, #1
	bl	furi_delay_tick
.L337:
	ldr	r0, [r4, #100]
	movs	r2, #8
	add	r1, sp, #48
	bl	storage_file_read
	cmp	r0, #8
	beq	.L338
	ldr	r2, .L382+32
.L381:
	ldr	r1, .L382+8
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r5
	bl	furi_string_free
	b	.L315
.L338:
	ldr	r3, [sp, #52]
	str	r3, [sp, #32]
	lsr	r9, r3, #8
	ldr	r0, [sp, #20]
	ldr	r3, [r6, #8]
	ldr	fp, [sp, #48]
	str	r3, [sp, #36]
	add	r2, sp, #44
	mov	r1, r9
	bl	address_cache_get
	cbnz	r0, .L340
	mov	r0, r5
	bl	furi_string_reset
	mov	r3, r5
	add	r2, sp, #72
	mov	r1, r9
	mov	r0, r4
	bl	elf_read_symbol
	cbnz	r0, .L341
	ldr	r2, .L382+36
	b	.L381
.L341:
	mov	r0, r5
	bl	furi_string_get_cstr
	ldrh	r7, [sp, #86]
	cmp	r7, #0
	bne	.L342
	str	r7, [sp, #88]
	bl	elf_symbolname_hash
	mov	r1, r0
	ldr	r0, [r4, #104]
	add	r2, sp, #88
	ldr	r3, [r0, #4]
	blx	r3
	cmp	r0, #0
	beq	.L345
	ldr	r2, [sp, #88]
.L344:
	ldr	r0, [sp, #20]
	str	r2, [sp, #44]
	mov	r1, r9
	bl	AddressCache_set_at
.L340:
	ldr	r3, [sp, #44]
	adds	r2, r3, #1
	beq	.L349
	ldr	r1, [sp, #36]
	ldrb	r2, [sp, #32]	@ zero_extendqisi2
	add	r1, r1, fp
	mov	r0, r4
	bl	elf_relocate_symbol
	cbnz	r0, .L350
.L351:
	movs	r3, #0
	str	r3, [sp, #28]
.L350:
	ldr	r3, [sp, #16]
	add	r8, r8, #1
	cmp	r3, r8
	bne	.L352
	mov	r0, r5
	bl	furi_string_free
	ldr	r7, [sp, #28]
	b	.L334
.L383:
	.align	2
.L382:
	.word	.LC28
	.word	.LC29
	.word	.LC1
	.word	.LC30
	.word	.LC21
	.word	.LC27
	.word	.LC23
	.word	.LC22
	.word	.LC24
	.word	.LC25
.L342:
	ldr	r1, [sp, #8]
	add	r0, sp, #88
	bl	ELFSectionDict_it
.L346:
	ldr	r3, [sp, #100]
	cbnz	r3, .L348
.L345:
	mov	r2, #-1
	b	.L344
.L348:
	ldrh	r1, [r3, #28]
	cmp	r1, r7
	bne	.L347
	ldr	r2, [r3, #8]
	ldr	r3, [sp, #76]
	add	r2, r2, r3
	b	.L344
.L347:
	add	r0, sp, #88
	bl	ELFSectionDict_next
	b	.L346
.L349:
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r2, .L384
	ldr	r1, .L384+4
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
	b	.L351
.L358:
	ldr	r3, [r0]
	ldr	r2, [r4, #24]
	add	r3, r3, r2
	str	r3, [r4, #24]
	b	.L357
.L360:
	ldr	r3, [r5, #12]
	add	r0, sp, #56
	add	r6, r6, r3
	bl	ELFSectionDict_next
	b	.L359
.L385:
	.align	2
.L384:
	.word	.LC26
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
	ldrb	r5, [r0, #128]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r5, .L387
	mov	ip, #2
	.syntax unified
	sukima2712:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L387:
	ldr	r0, [r0, #116]
	mov	r1, r5
	bl	elf_file_call_section_list
	ldr	r0, [r4, #120]
	mov	r1, r5
	bl	elf_file_call_section_list
	movs	r3, #1
	strb	r3, [r4, #128]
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
	ldrb	r0, [r0, #128]	@ zero_extendqisi2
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
	ldrb	r3, [r0, #128]	@ zero_extendqisi2
	cbnz	r3, .L390
	mov	ip, #2
	.syntax unified
	sukima2752:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L390:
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
	ldrb	r3, [r0, #128]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L392
	mov	ip, #2
	.syntax unified
	sukima2775:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L392:
	ldr	r0, [r0, #124]
	movs	r1, #1
	bl	elf_file_call_section_list
	movs	r3, #0
	strb	r3, [r4, #128]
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
	ldr	r0, [r0, #104]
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
	ldr	r3, [r0, #108]	@ unaligned
	str	r3, [r1, #8]	@ unaligned
	ldr	r3, [r0, #112]	@ unaligned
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
.L395:
	ldr	r3, [sp, #12]
	cbnz	r3, .L397
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L397:
	ldr	r2, [r3, #8]
	cbz	r2, .L396
	add	r1, r6, r4, lsl #3
	ldr	r3, [r3, #4]
	str	r2, [r1, #4]
	str	r3, [r6, r4, lsl #3]
	adds	r4, r4, #1
.L396:
	mov	r0, sp
	bl	ELFSectionDict_next
	b	.L395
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
	cbz	r0, .L402
	bl	free
	str	r5, [r4, #4]
.L402:
	str	r5, [r4]
	pop	{r3, r4, r5, pc}
	.size	elf_file_clear_debug_info, .-elf_file_clear_debug_info
	.global	trampoline_code_little_endian
	.section	.rodata.trampoline_code_little_endian,"a"
	.type	trampoline_code_little_endian, %object
	.size	trampoline_code_little_endian, 6
trampoline_code_little_endian:
	.ascii	"\337\370\002\300`G"
