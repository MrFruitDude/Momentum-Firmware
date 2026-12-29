@ Main firmware build of applications/services/desktop/animations/animation_storage.c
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
	.file	"animation_storage.c"
	.text
	.section	.rodata.animation_storage_cast_align.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Bottom\000"
.LC1:
	.ascii	"Top\000"
.LC2:
	.ascii	"Left\000"
.LC3:
	.ascii	"Right\000"
.LC4:
	.ascii	"Center\000"
	.section	.text.animation_storage_cast_align,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_cast_align, %function
animation_storage_cast_align:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	ldr	r1, .L9
	mov	r4, r0
	bl	furi_string_cmp_str
	cbnz	r0, .L2
	movs	r0, #3
.L4:
	strb	r0, [r5]
	movs	r0, #1
.L3:
	pop	{r3, r4, r5, pc}
.L5:
	movs	r0, #2
	b	.L4
.L7:
	movs	r0, #1
	b	.L4
.L8:
	movs	r0, #4
	b	.L4
.L2:
	ldr	r1, .L9+4
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L5
	ldr	r1, .L9+8
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L4
	ldr	r1, .L9+12
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L7
	ldr	r1, .L9+16
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L8
	movs	r0, #0
	b	.L3
.L10:
	.align	2
.L9:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	animation_storage_cast_align, .-animation_storage_cast_align
	.section	.rodata.animation_storage_read_manifest_values.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Min butthurt\000"
.LC6:
	.ascii	"Max butthurt\000"
.LC7:
	.ascii	"Min level\000"
.LC8:
	.ascii	"Max level\000"
.LC9:
	.ascii	"Weight\000"
	.section	.text.animation_storage_read_manifest_values,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_read_manifest_values, %function
animation_storage_read_manifest_values:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #1
	mov	r4, r1
	add	r2, sp, #4
	ldr	r1, .L27
	mov	r5, r0
	bl	flipper_format_read_uint32
	cbnz	r0, .L12
.L14:
	movs	r0, #0
.L13:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L12:
	ldr	r3, [sp, #4]
	strb	r3, [r4, #4]
	ldr	r1, .L27+4
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L14
	ldr	r3, [sp, #4]
	strb	r3, [r4, #5]
	ldr	r1, .L27+8
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L14
	ldr	r3, [sp, #4]
	strb	r3, [r4, #6]
	ldr	r1, .L27+12
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L14
	ldr	r3, [sp, #4]
	strb	r3, [r4, #7]
	ldr	r1, .L27+16
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L14
	ldr	r3, [sp, #4]
	strb	r3, [r4, #8]
	b	.L13
.L28:
	.align	2
.L27:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	animation_storage_read_manifest_values, .-animation_storage_read_manifest_values
	.section	.text.animation_storage_free_bubbles.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_free_bubbles.part.0, %function
animation_storage_free_bubbles.part.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r4, #0
	mov	r5, r0
	mov	r7, r4
.L30:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	ldr	r0, [r5]
	cmp	r4, r3
	bge	.L31
	ldr	r3, [r0, r4, lsl #2]
	lsl	r8, r4, #2
	add	r6, r0, r4, lsl #2
	cbnz	r3, .L32
.L31:
	bl	free
	movs	r3, #0
	str	r3, [r5]
	pop	{r4, r5, r6, r7, r8, pc}
.L33:
	add	r6, r3, #16
.L32:
	ldr	r3, [r6]
	ldr	r2, [r3, #16]
	cmp	r2, #0
	bne	.L33
	ldr	r0, [r3, #4]
	cbz	r0, .L34
	bl	free
.L34:
	ldr	r3, [r5]
	ldr	r0, [r6]
	ldr	r3, [r3, r8]
	cmp	r0, r3
	it	eq
	addeq	r4, r4, #1
	bl	free
	str	r7, [r6]
	b	.L30
	.size	animation_storage_free_bubbles.part.0, .-animation_storage_free_bubbles.part.0
	.section	.text.animation_storage_free_animation,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_free_animation, %function
animation_storage_free_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	cbz	r0, .L43
	ldr	r3, [r0]
	cbz	r3, .L45
	bl	animation_storage_free_bubbles.part.0
.L45:
	ldr	r6, [r4]
	movs	r5, #0
.L46:
	ldrb	r3, [r6, #12]	@ zero_extendqisi2
	ldr	r0, [r6, #16]
	cmp	r5, r3
	blt	.L48
	bl	free
	ldr	r3, [r4]
	ldr	r0, [r3, #20]
	cbz	r0, .L49
	bl	free
.L49:
	ldr	r0, [r4]
	bl	free
	movs	r3, #0
	str	r3, [r4]
.L43:
	pop	{r4, r5, r6, pc}
.L48:
	ldr	r0, [r0, r5, lsl #2]
	cbz	r0, .L47
	bl	free
.L47:
	adds	r5, r5, #1
	b	.L46
	.size	animation_storage_free_animation, .-animation_storage_free_animation
	.section	.rodata.animation_storage_load_animation.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"storage\000"
.LC11:
	.ascii	"%s/%s/meta.txt\000"
.LC12:
	.ascii	"Flipper Animation\000"
.LC13:
	.ascii	"Width\000"
.LC14:
	.ascii	"Height\000"
.LC15:
	.ascii	"Passive frames\000"
.LC16:
	.ascii	"Active frames\000"
.LC17:
	.ascii	"Frames order\000"
@ Furi log format
.LC18:
	.ascii	"Error loading animation: frames order\000"
.LC19:
	.ascii	"AnimationStorage\000"
.LC20:
	.ascii	"%s/%s/frame_%d.bm\000"
@ Furi log format
.LC21:
	.ascii	"Can't open file '%s'\000"
@ Furi log format
.LC22:
	.ascii	"Filesize %llu, max: %zu (width %u, heig"
	.ascii	"ht %u)\000"
@ Furi log format
.LC23:
	.ascii	"Read failed: '%s'\000"
@ Furi log format
.LC24:
	.ascii	"Load '%s' failed, %ux%u, size: %llu\000"
.LC25:
	.ascii	"Active cycles\000"
.LC26:
	.ascii	"Frame rate\000"
.LC27:
	.ascii	"Duration\000"
.LC28:
	.ascii	"Active cooldown\000"
.LC29:
	.ascii	"Bubble slots\000"
.LC30:
	.ascii	"Slot\000"
.LC31:
	.ascii	"X\000"
.LC32:
	.ascii	"Y\000"
.LC33:
	.ascii	"Text\000"
.LC34:
	.ascii	"\012\000"
.LC35:
	.ascii	"\\n\000"
.LC36:
	.ascii	"AlignH\000"
.LC37:
	.ascii	"AlignV\000"
.LC38:
	.ascii	"StartFrame\000"
.LC39:
	.ascii	"EndFrame\000"
@ Furi log format
.LC40:
	.ascii	"Failed to load animation bubbles\000"
	.section	.text.animation_storage_load_animation,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_load_animation, %function
animation_storage_load_animation:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #92
	movs	r6, #0
	str	r0, [sp, #48]
	movs	r0, #32
	bl	malloc
	mov	r5, r0
	str	r0, [sp, #60]
	ldr	r0, .L170
	strd	r6, r6, [sp, #64]
	bl	furi_record_open
	mov	r7, r0
	bl	flipper_format_buffered_file_alloc
	movs	r1, #1
	mov	r4, r0
	bl	flipper_format_set_strict_mode
	bl	furi_string_alloc
	str	r6, [r5]
	mov	r9, r0
	mov	r0, r7
	bl	storage_sd_status
	cmp	r0, #0
	bne	.L64
	ldr	r1, .L170+4
	ldr	r3, [sp, #48]
	ldr	r2, .L170+8
	mov	r0, r9
	bl	furi_string_printf
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	flipper_format_buffered_file_open_existing
	cmp	r0, #0
	beq	.L64
	add	r2, sp, #72
	mov	r1, r9
	mov	r0, r4
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L64
	ldr	r1, .L170+12
	mov	r0, r9
	bl	furi_string_cmp_str
	mov	r10, r0
	cmp	r0, #0
	bne	.L64
	ldr	r1, .L170+16
	movs	r3, #1
	add	r2, sp, #68
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L64
	ldr	r1, .L170+20
	movs	r3, #1
	add	r2, sp, #64
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L64
	ldr	r1, .L170+24
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L64
	ldr	r3, [sp, #72]
	strb	r3, [r5, #24]
	ldr	r1, .L170+28
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L64
	ldrb	r6, [sp, #72]	@ zero_extendqisi2
	ldr	r1, .L170+32
	strb	r6, [r5, #25]
	add	r2, sp, #76
	mov	r0, r4
	ldrb	r8, [r5, #24]	@ zero_extendqisi2
	str	r10, [sp, #76]
	bl	flipper_format_get_value_count
	cbz	r0, .L64
	ldr	r3, [sp, #76]
	add	r6, r6, r8
	uxtb	r6, r6
	cmp	r6, r3
	beq	.L72
	ldr	r2, .L170+36
	ldr	r1, .L170+40
	movs	r0, #2
	bl	furi_log_print_format
.L64:
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
.L73:
	add	r0, sp, #60
	bl	animation_storage_free_animation
	b	.L106
.L171:
	.align	2
.L170:
	.word	.LC10
	.word	.LC11
	.word	ANIMATION_DIR
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
.L72:
	lsls	r0, r6, #2
	bl	malloc
	ldr	r1, .L172
	mov	fp, r0
	mov	r2, r0
	mov	r3, r6
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L87
	mov	r0, r6
	bl	malloc
	movs	r3, #0
	str	r0, [r5, #20]
.L75:
	cmp	r6, r3
	bgt	.L76
	ldrb	r3, [r5, #25]	@ zero_extendqisi2
	ldrb	r6, [r5, #24]	@ zero_extendqisi2
	ldrd	ip, r1, [sp, #64]
	add	r6, r6, r3
	movs	r3, #0
	mov	r0, r3
.L77:
	cmp	r3, r6
	blt	.L78
	cmp	r0, r6
	bcs	.L87
	cmp	r0, #255
	bhi	.L87
	uxtb	r3, r1
	str	r3, [sp, #28]
	adds	r0, r0, #1
	uxtb	r3, ip
	movs	r6, #0
	uxtb	r0, r0
	str	r3, [sp, #36]
	strh	r3, [r5, #10]	@ movhi
	ldr	r3, [sp, #28]
	strh	r3, [r5, #8]	@ movhi
	strb	r0, [r5, #12]
	strb	r6, [r5, #13]
	lsls	r0, r0, #2
	bl	malloc
	str	r0, [r5, #16]
	mov	r0, r7
	bl	storage_file_alloc
	str	r0, [sp, #24]
	bl	furi_string_alloc
	ldr	r3, [sp, #28]
	ldr	r2, [sp, #28]
	str	r6, [sp, #32]
	ands	r3, r3, #7
	it	ne
	movne	r3, #1
	add	r3, r3, r2, lsr #3
	ldr	r2, [sp, #36]
	str	r6, [sp, #44]
	muls	r3, r2, r3
	adds	r3, r3, #1
	mov	r7, r0
	str	r3, [sp, #40]
	mov	r8, r6
.L79:
	ldrb	r2, [r5, #12]	@ zero_extendqisi2
	cmp	r6, r2
	blt	.L85
	ldr	r3, [sp, #44]
	cmp	r3, #0
	beq	.L81
	ldr	r3, [r5, #16]
	cmp	r3, #0
	beq	.L169
	add	r2, r3, r2, lsl #2
.L89:
	cmp	r2, r3
	bne	.L90
	ldr	r0, [sp, #24]
	bl	storage_file_free
	mov	r0, r7
	bl	furi_string_free
	ldr	r1, .L172+4
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L87
	ldr	r3, [sp, #72]
	strb	r3, [r5, #26]
	ldr	r1, .L172+8
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L87
	ldr	r3, .L172+12
	ldr	r2, [sp, #72]
	ldr	r3, [r3, #32]
	ldr	r1, .L172+16
	muls	r2, r3, r2
	cmp	r2, #99
	mov	r3, #100
	udiv	r3, r2, r3
	str	r3, [sp, #72]
	it	ls
	movls	r3, #1
	strb	r3, [r5, #13]
	add	r2, sp, #72
	movs	r3, #1
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L87
	ldr	r3, [sp, #72]
	strh	r3, [r5, #28]	@ movhi
	ldr	r1, .L172+20
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L87
	ldr	r3, [sp, #72]
	strh	r3, [r5, #30]	@ movhi
	bl	furi_string_alloc
	ldr	r1, .L172+24
	mov	r6, r0
	movs	r3, #1
	add	r2, sp, #80
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L101
	ldr	r7, [sp, #80]
	cmp	r7, #20
	bhi	.L101
	strb	r7, [r5, #4]
	cmp	r7, #0
	beq	.L93
	lsls	r0, r7, #2
	bl	malloc
	movs	r3, #0
	str	r0, [r5]
	str	r3, [sp, #84]
.L94:
	movs	r0, #20
	ldr	r8, [r5]
	bl	malloc
	str	r0, [r8, r10, lsl #2]
	add	r10, r10, #1
	cmp	r10, r7
	blt	.L94
	ldr	r3, [r5]
	ldr	r10, .L172+80
	ldr	r7, [r3]
	mov	r8, #-1
.L100:
	ldr	r1, .L172+28
	movs	r3, #1
	add	r2, sp, #84
	mov	r0, r4
	bl	flipper_format_read_int32
	cmp	r0, #0
	beq	.L95
	ldr	r3, [sp, #84]
	cbz	r3, .L96
	cmp	r8, #-1
	beq	.L95
.L96:
	cmp	r3, r8
	bne	.L97
	movs	r0, #20
	bl	malloc
	str	r0, [r7, #16]
	mov	r7, r0
.L98:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r8, r3
	bge	.L95
	movs	r3, #1
	add	r2, sp, #80
	mov	r1, r10
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L95
	ldr	r3, [sp, #80]
	strb	r3, [r7]
	ldr	r1, .L172+32
	movs	r3, #1
	add	r2, sp, #80
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L95
	ldr	r3, [sp, #80]
	ldr	r1, .L172+36
	strb	r3, [r7, #1]
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L95
	mov	r0, r6
	bl	furi_string_size
	cmp	r0, #100
	bhi	.L95
	ldr	r2, .L172+40
	ldr	r1, .L172+44
	mov	r0, r6
	bl	furi_string_replace_all_str
	mov	r0, r6
	bl	furi_string_get_cstr
	bl	strdup
	ldr	r1, .L172+48
	str	r0, [r7, #4]
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L95
	add	r1, r7, #8
	mov	r0, r6
	bl	animation_storage_cast_align
	cmp	r0, #0
	beq	.L95
	ldr	r1, .L172+52
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L95
	add	r1, r7, #9
	mov	r0, r6
	bl	animation_storage_cast_align
	cmp	r0, #0
	beq	.L95
	ldr	r1, .L172+56
	movs	r3, #1
	add	r2, sp, #80
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L95
	ldr	r3, [sp, #80]
	strb	r3, [r7, #12]
	ldr	r1, .L172+60
	movs	r3, #1
	add	r2, sp, #80
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L95
	ldr	r3, [sp, #80]
	strb	r3, [r7, #13]
	b	.L100
.L76:
	ldr	r2, [r5, #20]
	ldr	r1, [fp, r3, lsl #2]
	strb	r1, [r2, r3]
	adds	r3, r3, #1
	b	.L75
.L78:
	ldr	r2, [fp, r3, lsl #2]
	cmp	r0, r2
	it	cc
	movcc	r0, r2
	adds	r3, r3, #1
	b	.L77
.L85:
	ldr	r3, [sp, #48]
	ldr	r2, .L172+64
	ldr	r1, .L172+68
	str	r6, [sp]
	mov	r0, r7
	bl	furi_string_printf
	mov	r0, r7
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	ldr	r0, [sp, #24]
	bl	storage_file_open
	str	r0, [sp, #44]
	cbnz	r0, .L80
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, .L172+72
	mov	r3, r0
.L166:
	ldr	r1, .L172+76
	movs	r0, #2
	bl	furi_log_print_format
	b	.L81
.L173:
	.align	2
.L172:
	.word	.LC17
	.word	.LC25
	.word	.LC26
	.word	momentum_settings
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	ANIMATION_DIR
	.word	.LC20
	.word	.LC21
	.word	.LC19
	.word	.LC31
.L80:
	ldr	r0, [sp, #24]
	bl	storage_file_size
	ldr	r3, [sp, #40]
	ldr	r2, [sp, #40]
	str	r1, [sp, #32]
	asrs	r3, r3, #31
	cmp	r2, r0
	sbcs	r3, r3, r1
	mov	r8, r0
	bcs	.L82
	ldr	r3, [sp, #36]
	str	r3, [sp, #16]
	ldr	r3, [sp, #28]
	str	r3, [sp, #12]
	ldr	r3, [sp, #40]
	str	r0, [sp]
	str	r1, [sp, #4]
	ldr	r2, .L174
	ldr	r1, .L174+4
	str	r3, [sp, #8]
	movs	r0, #2
	bl	furi_log_print_format
.L81:
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, [sp, #32]
	str	r2, [sp, #12]
	ldr	r2, [sp, #36]
	str	r2, [sp, #4]
	ldr	r2, [sp, #28]
	ldr	r1, .L174+4
	str	r2, [sp]
	mov	r3, r0
	ldr	r2, .L174+8
	str	r8, [sp, #8]
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [sp, #24]
	bl	storage_file_free
	mov	r0, r7
.L168:
	bl	furi_string_free
.L87:
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	cmp	fp, #0
	beq	.L73
	mov	r0, fp
	bl	free
	b	.L73
.L82:
	ldr	r3, [r5, #16]
	str	r3, [sp, #52]
	bl	malloc
	ldr	r3, [sp, #52]
	str	r0, [r3, r6, lsl #2]
	ldr	r3, [r5, #16]
	ldr	r0, [sp, #24]
	ldr	r1, [r3, r6, lsl #2]
	mov	r2, r8
	bl	storage_file_read
	ldr	r3, [sp, #32]
	cmp	r3, #0
	it	eq
	cmpeq	r8, r0
	beq	.L84
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, .L174+12
	mov	r3, r0
	b	.L166
.L84:
	ldr	r0, [sp, #24]
	bl	storage_file_close
	adds	r6, r6, #1
	b	.L79
.L90:
	ldr	r1, [r3], #4
	cmp	r1, #0
	bne	.L89
.L169:
	mov	ip, #2
	.syntax unified
	sukima952:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L97:
	add	r2, r8, #1
	cmp	r3, r2
	bne	.L95
	sxtb	r8, r3
	ldr	r3, [r5]
	ldr	r7, [r3, r8, lsl #2]
	b	.L98
.L95:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	add	r8, r8, #1
	cmp	r8, r3
	bne	.L101
.L93:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	cmp	fp, #0
	bne	.L105
.L106:
	ldr	r0, [sp, #60]
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L101:
	ldr	r3, [r5]
	cbnz	r3, .L103
.L167:
	mov	r0, r6
	b	.L168
.L103:
	ldr	r2, .L174+16
	ldr	r1, .L174+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L167
	mov	r0, r5
	bl	animation_storage_free_bubbles.part.0
	b	.L167
.L105:
	mov	r0, fp
	bl	free
	b	.L106
.L175:
	.align	2
.L174:
	.word	.LC22
	.word	.LC19
	.word	.LC24
	.word	.LC23
	.word	.LC40
	.size	animation_storage_load_animation, .-animation_storage_load_animation
	.section	.rodata.animation_handler_select_manifest.str1.1,"aMS",%progbits,1
.LC41:
	.ascii	"/ext/asset_packs\000"
.LC42:
	.ascii	"%s/%s/Anims\000"
.LC43:
	.ascii	"%s/manifest.txt\000"
@ Furi log format
.LC44:
	.ascii	"Custom manifest selected\000"
@ Furi log format
.LC45:
	.ascii	"Custom manifest does not exist!\000"
.LC46:
	.ascii	"/ext/dolphin\000"
@ Furi log format
.LC47:
	.ascii	"Base manifest selected\000"
	.section	.text.animation_handler_select_manifest,"ax",%progbits
	.align	1
	.global	animation_handler_select_manifest
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_handler_select_manifest, %function
animation_handler_select_manifest:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	bl	furi_string_alloc
	mov	r4, r0
	bl	furi_string_alloc
	ldr	r3, .L183
	ldrb	r2, [r3]	@ zero_extendqisi2
	mov	r5, r0
	cmp	r2, #0
	beq	.L177
	ldr	r2, .L183+4
	ldr	r1, .L183+8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L183+12
	mov	r2, r0
	mov	r0, r5
	bl	furi_string_printf
	ldr	r0, .L183+16
	bl	furi_record_open
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r6
	bl	storage_common_stat
	cbnz	r0, .L178
	movs	r0, #4
	ldr	r2, .L183+20
	ldr	r1, .L183+24
	bl	furi_log_print_format
	ldr	r0, .L183+16
	bl	furi_record_close
.L179:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #56
	mov	r1, r0
	ldr	r0, .L183+28
	bl	strlcpy
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #69
	mov	r1, r0
	ldr	r0, .L183+32
	bl	strlcpy
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	furi_string_free
.L178:
	movs	r0, #2
	ldr	r2, .L183+36
	ldr	r1, .L183+24
	bl	furi_log_print_format
	ldr	r0, .L183+16
	bl	furi_record_close
.L177:
	ldr	r1, .L183+40
	mov	r0, r4
	bl	furi_string_set_str
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L183+12
	mov	r2, r0
	mov	r0, r5
	bl	furi_string_printf
	ldr	r2, .L183+44
	ldr	r1, .L183+24
	movs	r0, #4
	bl	furi_log_print_format
	b	.L179
.L184:
	.align	2
.L183:
	.word	momentum_settings
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC10
	.word	.LC44
	.word	.LC19
	.word	ANIMATION_DIR
	.word	ANIMATION_MANIFEST_FILE
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.size	animation_handler_select_manifest, .-animation_handler_select_manifest
	.section	.text.animation_storage_get_meta,"ax",%progbits
	.align	1
	.global	animation_storage_get_meta
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_get_meta, %function
animation_storage_get_meta:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #8
	bx	lr
	.size	animation_storage_get_meta, .-animation_storage_get_meta
	.section	.text.animation_storage_cache_animation,"ax",%progbits
	.align	1
	.global	animation_storage_cache_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_cache_animation, %function
animation_storage_cache_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L186
	ldr	r3, [r0]
	cbnz	r3, .L186
	ldr	r0, [r0, #8]
	bl	animation_storage_load_animation
	str	r0, [r4]
.L186:
	pop	{r4, pc}
	.size	animation_storage_cache_animation, .-animation_storage_cache_animation
	.section	.text.animation_storage_get_bubble_animation,"ax",%progbits
	.align	1
	.global	animation_storage_get_bubble_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_get_bubble_animation, %function
animation_storage_get_bubble_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	animation_storage_cache_animation
	ldr	r0, [r4]
	pop	{r4, pc}
	.size	animation_storage_get_bubble_animation, .-animation_storage_get_bubble_animation
	.section	.text.animation_storage_free_storage_animation,"ax",%progbits
	.align	1
	.global	animation_storage_free_storage_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_free_storage_animation, %function
animation_storage_free_storage_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbz	r3, .L193
	bl	animation_storage_free_animation
	ldr	r3, [r4]
	ldr	r0, [r3, #8]
	cbz	r0, .L194
	bl	free
.L194:
	ldr	r0, [r4]
	bl	free
.L193:
	movs	r3, #0
	str	r3, [r4]
	pop	{r4, pc}
	.size	animation_storage_free_storage_animation, .-animation_storage_free_storage_animation
	.section	.rodata.animation_storage_fill_animation_list.str1.1,"aMS",%progbits,1
.LC48:
	.ascii	"Flipper Animation Manifest\000"
.LC49:
	.ascii	"Name\000"
	.section	.text.animation_storage_fill_animation_list,"ax",%progbits
	.align	1
	.global	animation_storage_fill_animation_list
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_fill_animation_list, %function
animation_storage_fill_animation_list:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [r0]
	sub	sp, sp, #20
	mov	r5, r0
.L202:
	cmp	r4, #0
	bne	.L203
	bl	animation_handler_select_manifest
	ldr	r0, .L227
	bl	furi_record_open
	mov	r8, r0
	bl	flipper_format_buffered_file_alloc
	movs	r1, #1
	mov	r6, r0
	bl	flipper_format_set_strict_mode
	bl	furi_string_alloc
	mov	r7, r0
	mov	r0, r8
	str	r4, [sp, #12]
	bl	storage_sd_status
	cmp	r0, #0
	bne	.L208
	ldr	r1, .L227+4
	mov	r0, r6
	bl	flipper_format_buffered_file_open_existing
	cmp	r0, #0
	beq	.L208
	add	r2, sp, #8
	mov	r1, r7
	mov	r0, r6
	bl	flipper_format_read_header
	cbz	r0, .L208
	ldr	r1, .L227+8
	mov	r0, r7
	bl	furi_string_cmp_str
	cbnz	r0, .L208
	ldr	r9, .L227+20
	mov	r8, #1
.L207:
	movs	r0, #20
	bl	malloc
	movs	r3, #0
	mov	r4, r0
	str	r0, [sp, #12]
	strb	r8, [r0, #4]
	str	r3, [r0]
	str	r3, [r0, #8]
	mov	r2, r7
	mov	r1, r9
	mov	r0, r6
	bl	flipper_format_read_string
	cbz	r0, .L205
	mov	r0, r7
	bl	furi_string_get_cstr
	bl	strdup
	mov	r1, r4
	str	r0, [r1, #8]!
	mov	r0, r6
	bl	animation_storage_read_manifest_values
	cbz	r0, .L205
	movs	r0, #8
	bl	malloc
	cbnz	r0, .L206
.L210:
	bl	abort
.L203:
	ldr	r4, [r4]
	b	.L202
.L206:
	ldr	r3, [r5]
	str	r3, [r0]
	str	r0, [r5]
	str	r4, [r0, #4]
	b	.L207
.L205:
	add	r0, sp, #12
	bl	animation_storage_free_storage_animation
.L208:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	flipper_format_free
	ldr	r3, .L227+12
	ldr	r7, .L227+16
	ldr	r3, [r3]
	str	r3, [sp, #4]
	movs	r6, #0
.L209:
	ldr	r3, [sp, #4]
	cmp	r3, r6
	bhi	.L211
	ldr	r0, .L227
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	furi_record_close
.L211:
	movs	r0, #8
	bl	malloc
	mov	r4, r7
	adds	r7, r7, #20
	cmp	r0, #0
	beq	.L210
	ldr	r3, [r5]
	str	r3, [r0]
	str	r0, [r5]
	str	r4, [r0, #4]
	adds	r6, r6, #1
	b	.L209
.L228:
	.align	2
.L227:
	.word	.LC10
	.word	ANIMATION_MANIFEST_FILE
	.word	.LC48
	.word	dolphin_internal_size
	.word	dolphin_internal
	.word	.LC49
	.size	animation_storage_fill_animation_list, .-animation_storage_fill_animation_list
	.section	.text.animation_storage_find_animation,"ax",%progbits
	.align	1
	.global	animation_storage_find_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_storage_find_animation, %function
animation_storage_find_animation:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L258
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r5, .L258+4
	ldr	r6, [r3]
	mov	r7, r0
	movs	r4, #0
	mov	r8, r5
.L230:
	cmp	r6, r4
	bne	.L233
	ldr	r3, .L258+8
	ldr	r5, .L258+12
	ldr	r6, [r3]
	movs	r4, #0
	mov	r8, r5
.L234:
	cmp	r6, r4
	bne	.L236
	movs	r0, #20
	bl	malloc
	movs	r5, #1
	strb	r5, [r0, #4]
	mov	r6, r0
	str	r0, [sp]
	bl	animation_handler_select_manifest
	ldr	r0, .L258+16
	bl	furi_record_open
	mov	r8, r0
	bl	flipper_format_buffered_file_alloc
	mov	r1, r5
	mov	r4, r0
	bl	flipper_format_set_strict_mode
	bl	furi_string_alloc
	mov	r5, r0
	mov	r0, r8
	bl	storage_sd_status
	cmp	r0, #0
	bne	.L237
	ldr	r1, .L258+20
	mov	r0, r4
	bl	flipper_format_buffered_file_open_existing
	cmp	r0, #0
	beq	.L237
	add	r2, sp, #4
	mov	r1, r5
	mov	r0, r4
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L237
	ldr	r1, .L258+24
	mov	r0, r5
	bl	furi_string_cmp_str
	mov	r1, r0
	cmp	r0, #0
	bne	.L237
	str	r0, [r6, #8]
	mov	r0, r4
	bl	flipper_format_set_strict_mode
	ldr	r8, .L258+28
.L240:
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	bne	.L238
.L241:
	mov	r1, r7
	mov	r0, r5
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L237
	movs	r1, #1
	mov	r0, r4
	bl	flipper_format_set_strict_mode
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	strdup
	mov	r1, r6
	str	r0, [r1, #8]!
	mov	r0, r4
	bl	animation_storage_read_manifest_values
	cbz	r0, .L237
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L258+16
	bl	furi_record_close
	mov	r0, r7
	bl	animation_storage_load_animation
	str	r0, [r6]
	cbnz	r0, .L244
.L242:
	mov	r0, sp
	bl	animation_storage_free_storage_animation
	b	.L244
.L233:
	ldr	r0, [r5, #8]
	mov	r1, r7
	bl	strcmp
	adds	r5, r5, #20
	cbnz	r0, .L231
.L257:
	movs	r3, #20
	mla	r3, r3, r4, r8
	str	r3, [sp]
.L244:
	ldr	r0, [sp]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L231:
	adds	r4, r4, #1
	b	.L230
.L236:
	ldr	r0, [r5, #8]
	mov	r1, r7
	bl	strcmp
	adds	r5, r5, #20
	cmp	r0, #0
	beq	.L257
	adds	r4, r4, #1
	b	.L234
.L238:
	mov	r1, r7
	mov	r0, r5
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L240
	b	.L241
.L237:
	ldr	r0, [r6, #8]
	cbnz	r0, .L243
.L256:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L258+16
	bl	furi_record_close
	b	.L242
.L243:
	bl	free
	movs	r3, #0
	str	r3, [r6, #8]
	b	.L256
.L259:
	.align	2
.L258:
	.word	dolphin_blocking_size
	.word	dolphin_blocking
	.word	dolphin_internal_size
	.word	dolphin_internal
	.word	.LC10
	.word	ANIMATION_MANIFEST_FILE
	.word	.LC48
	.word	.LC49
	.size	animation_storage_find_animation, .-animation_storage_find_animation
	.global	ANIMATION_MANIFEST_FILE
	.section	.bss.ANIMATION_MANIFEST_FILE,"aw",%nobits
	.type	ANIMATION_MANIFEST_FILE, %object
	.size	ANIMATION_MANIFEST_FILE, 69
ANIMATION_MANIFEST_FILE:
	.space	69
	.global	ANIMATION_DIR
	.section	.bss.ANIMATION_DIR,"aw",%nobits
	.type	ANIMATION_DIR, %object
	.size	ANIMATION_DIR, 56
ANIMATION_DIR:
	.space	56
