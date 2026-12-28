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
.L12:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	ldr	r0, [r5]
	cmp	r4, r3
	bge	.L13
	ldr	r3, [r0, r4, lsl #2]
	lsl	r8, r4, #2
	add	r6, r0, r4, lsl #2
	cbnz	r3, .L14
.L13:
	bl	free
	movs	r3, #0
	str	r3, [r5]
	pop	{r4, r5, r6, r7, r8, pc}
.L15:
	add	r6, r3, #16
.L14:
	ldr	r3, [r6]
	ldr	r2, [r3, #16]
	cmp	r2, #0
	bne	.L15
	ldr	r0, [r3, #4]
	cbz	r0, .L16
	bl	free
.L16:
	ldr	r3, [r5]
	ldr	r0, [r6]
	ldr	r3, [r3, r8]
	cmp	r0, r3
	it	eq
	addeq	r4, r4, #1
	bl	free
	str	r7, [r6]
	b	.L12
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
	cbz	r0, .L25
	ldr	r3, [r0]
	cbz	r3, .L27
	bl	animation_storage_free_bubbles.part.0
.L27:
	ldr	r6, [r4]
	movs	r5, #0
.L28:
	ldrb	r3, [r6, #12]	@ zero_extendqisi2
	ldr	r0, [r6, #16]
	cmp	r5, r3
	blt	.L30
	bl	free
	ldr	r3, [r4]
	ldr	r0, [r3, #20]
	cbz	r0, .L31
	bl	free
.L31:
	ldr	r0, [r4]
	bl	free
	movs	r3, #0
	str	r3, [r4]
.L25:
	pop	{r4, r5, r6, pc}
.L30:
	ldr	r0, [r0, r5, lsl #2]
	cbz	r0, .L29
	bl	free
.L29:
	adds	r5, r5, #1
	b	.L28
	.size	animation_storage_free_animation, .-animation_storage_free_animation
	.section	.rodata.animation_storage_load_animation.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"storage\000"
.LC6:
	.ascii	"%s/%s/meta.txt\000"
.LC7:
	.ascii	"Flipper Animation\000"
.LC8:
	.ascii	"Width\000"
.LC9:
	.ascii	"Height\000"
.LC10:
	.ascii	"Passive frames\000"
.LC11:
	.ascii	"Active frames\000"
.LC12:
	.ascii	"Frames order\000"
.LC13:
	.ascii	"Error loading animation: frames order\000"
.LC14:
	.ascii	"AnimationStorage\000"
.LC15:
	.ascii	"%s/%s/frame_%d.bm\000"
.LC16:
	.ascii	"Can't open file '%s'\000"
.LC17:
	.ascii	"Filesize %llu, max: %zu (width %u, height %u)\000"
.LC18:
	.ascii	"Read failed: '%s'\000"
.LC19:
	.ascii	"Load '%s' failed, %ux%u, size: %llu\000"
.LC20:
	.ascii	"Active cycles\000"
.LC21:
	.ascii	"Frame rate\000"
.LC22:
	.ascii	"Duration\000"
.LC23:
	.ascii	"Active cooldown\000"
.LC24:
	.ascii	"Bubble slots\000"
.LC25:
	.ascii	"Slot\000"
.LC26:
	.ascii	"X\000"
.LC27:
	.ascii	"Y\000"
.LC28:
	.ascii	"Text\000"
.LC29:
	.ascii	"\012\000"
.LC30:
	.ascii	"\\n\000"
.LC31:
	.ascii	"AlignH\000"
.LC32:
	.ascii	"AlignV\000"
.LC33:
	.ascii	"StartFrame\000"
.LC34:
	.ascii	"EndFrame\000"
.LC35:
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
	ldr	r0, .L152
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
	bne	.L46
	ldr	r1, .L152+4
	ldr	r3, [sp, #48]
	ldr	r2, .L152+8
	mov	r0, r9
	bl	furi_string_printf
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	flipper_format_buffered_file_open_existing
	cmp	r0, #0
	beq	.L46
	add	r2, sp, #72
	mov	r1, r9
	mov	r0, r4
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L46
	ldr	r1, .L152+12
	mov	r0, r9
	bl	furi_string_cmp_str
	mov	r10, r0
	cmp	r0, #0
	bne	.L46
	ldr	r1, .L152+16
	movs	r3, #1
	add	r2, sp, #68
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L46
	ldr	r1, .L152+20
	movs	r3, #1
	add	r2, sp, #64
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L46
	ldr	r1, .L152+24
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L46
	ldr	r3, [sp, #72]
	strb	r3, [r5, #24]
	ldr	r1, .L152+28
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L46
	ldrb	r6, [sp, #72]	@ zero_extendqisi2
	ldr	r1, .L152+32
	strb	r6, [r5, #25]
	add	r2, sp, #76
	mov	r0, r4
	ldrb	r8, [r5, #24]	@ zero_extendqisi2
	str	r10, [sp, #76]
	bl	flipper_format_get_value_count
	cbz	r0, .L46
	ldr	r3, [sp, #76]
	add	r6, r6, r8
	uxtb	r6, r6
	cmp	r6, r3
	beq	.L54
	ldr	r2, .L152+36
	ldr	r1, .L152+40
	movs	r0, #2
	bl	furi_log_print_format
.L46:
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
.L55:
	add	r0, sp, #60
	bl	animation_storage_free_animation
	b	.L88
.L153:
	.align	2
.L152:
	.word	.LC5
	.word	.LC6
	.word	ANIMATION_DIR
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
.L54:
	lsls	r0, r6, #2
	bl	malloc
	ldr	r1, .L154
	mov	fp, r0
	mov	r2, r0
	mov	r3, r6
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L69
	mov	r0, r6
	bl	malloc
	movs	r3, #0
	str	r0, [r5, #20]
.L57:
	cmp	r6, r3
	bgt	.L58
	ldrb	r3, [r5, #25]	@ zero_extendqisi2
	ldrb	r6, [r5, #24]	@ zero_extendqisi2
	ldrd	ip, r1, [sp, #64]
	add	r6, r6, r3
	movs	r3, #0
	mov	r0, r3
.L59:
	cmp	r3, r6
	blt	.L60
	cmp	r0, r6
	bcs	.L69
	cmp	r0, #255
	bhi	.L69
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
.L61:
	ldrb	r2, [r5, #12]	@ zero_extendqisi2
	cmp	r6, r2
	blt	.L67
	ldr	r3, [sp, #44]
	cmp	r3, #0
	beq	.L63
	ldr	r3, [r5, #16]
	cmp	r3, #0
	beq	.L151
	add	r2, r3, r2, lsl #2
.L71:
	cmp	r2, r3
	bne	.L72
	ldr	r0, [sp, #24]
	bl	storage_file_free
	mov	r0, r7
	bl	furi_string_free
	ldr	r1, .L154+4
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L69
	ldr	r3, [sp, #72]
	strb	r3, [r5, #26]
	ldr	r1, .L154+8
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L69
	ldr	r3, .L154+12
	ldr	r2, [sp, #72]
	ldr	r3, [r3, #32]
	ldr	r1, .L154+16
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
	beq	.L69
	ldr	r3, [sp, #72]
	strh	r3, [r5, #28]	@ movhi
	ldr	r1, .L154+20
	movs	r3, #1
	add	r2, sp, #72
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L69
	ldr	r3, [sp, #72]
	strh	r3, [r5, #30]	@ movhi
	bl	furi_string_alloc
	ldr	r1, .L154+24
	mov	r6, r0
	movs	r3, #1
	add	r2, sp, #80
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L83
	ldr	r7, [sp, #80]
	cmp	r7, #20
	bhi	.L83
	strb	r7, [r5, #4]
	cmp	r7, #0
	beq	.L75
	lsls	r0, r7, #2
	bl	malloc
	movs	r3, #0
	str	r0, [r5]
	str	r3, [sp, #84]
.L76:
	movs	r0, #20
	ldr	r8, [r5]
	bl	malloc
	str	r0, [r8, r10, lsl #2]
	add	r10, r10, #1
	cmp	r10, r7
	blt	.L76
	ldr	r3, [r5]
	ldr	r10, .L154+80
	ldr	r7, [r3]
	mov	r8, #-1
.L82:
	ldr	r1, .L154+28
	movs	r3, #1
	add	r2, sp, #84
	mov	r0, r4
	bl	flipper_format_read_int32
	cmp	r0, #0
	beq	.L77
	ldr	r3, [sp, #84]
	cbz	r3, .L78
	cmp	r8, #-1
	beq	.L77
.L78:
	cmp	r3, r8
	bne	.L79
	movs	r0, #20
	bl	malloc
	str	r0, [r7, #16]
	mov	r7, r0
.L80:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r8, r3
	bge	.L77
	movs	r3, #1
	add	r2, sp, #80
	mov	r1, r10
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L77
	ldr	r3, [sp, #80]
	strb	r3, [r7]
	ldr	r1, .L154+32
	movs	r3, #1
	add	r2, sp, #80
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L77
	ldr	r3, [sp, #80]
	ldr	r1, .L154+36
	strb	r3, [r7, #1]
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L77
	mov	r0, r6
	bl	furi_string_size
	cmp	r0, #100
	bhi	.L77
	ldr	r2, .L154+40
	ldr	r1, .L154+44
	mov	r0, r6
	bl	furi_string_replace_all_str
	mov	r0, r6
	bl	furi_string_get_cstr
	bl	strdup
	ldr	r1, .L154+48
	str	r0, [r7, #4]
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L77
	add	r1, r7, #8
	mov	r0, r6
	bl	animation_storage_cast_align
	cmp	r0, #0
	beq	.L77
	ldr	r1, .L154+52
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L77
	add	r1, r7, #9
	mov	r0, r6
	bl	animation_storage_cast_align
	cmp	r0, #0
	beq	.L77
	ldr	r1, .L154+56
	movs	r3, #1
	add	r2, sp, #80
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L77
	ldr	r3, [sp, #80]
	strb	r3, [r7, #12]
	ldr	r1, .L154+60
	movs	r3, #1
	add	r2, sp, #80
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L77
	ldr	r3, [sp, #80]
	strb	r3, [r7, #13]
	b	.L82
.L58:
	ldr	r2, [r5, #20]
	ldr	r1, [fp, r3, lsl #2]
	strb	r1, [r2, r3]
	adds	r3, r3, #1
	b	.L57
.L60:
	ldr	r2, [fp, r3, lsl #2]
	cmp	r0, r2
	it	cc
	movcc	r0, r2
	adds	r3, r3, #1
	b	.L59
.L67:
	ldr	r3, [sp, #48]
	ldr	r2, .L154+64
	ldr	r1, .L154+68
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
	cbnz	r0, .L62
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, .L154+72
	mov	r3, r0
.L148:
	ldr	r1, .L154+76
	movs	r0, #2
	bl	furi_log_print_format
	b	.L63
.L155:
	.align	2
.L154:
	.word	.LC12
	.word	.LC20
	.word	.LC21
	.word	momentum_settings
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	ANIMATION_DIR
	.word	.LC15
	.word	.LC16
	.word	.LC14
	.word	.LC26
.L62:
	ldr	r0, [sp, #24]
	bl	storage_file_size
	ldr	r3, [sp, #40]
	ldr	r2, [sp, #40]
	str	r1, [sp, #32]
	asrs	r3, r3, #31
	cmp	r2, r0
	sbcs	r3, r3, r1
	mov	r8, r0
	bcs	.L64
	ldr	r3, [sp, #36]
	str	r3, [sp, #16]
	ldr	r3, [sp, #28]
	str	r3, [sp, #12]
	ldr	r3, [sp, #40]
	str	r0, [sp]
	str	r1, [sp, #4]
	ldr	r2, .L156
	ldr	r1, .L156+4
	str	r3, [sp, #8]
	movs	r0, #2
	bl	furi_log_print_format
.L63:
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, [sp, #32]
	str	r2, [sp, #12]
	ldr	r2, [sp, #36]
	str	r2, [sp, #4]
	ldr	r2, [sp, #28]
	ldr	r1, .L156+4
	str	r2, [sp]
	mov	r3, r0
	ldr	r2, .L156+8
	str	r8, [sp, #8]
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [sp, #24]
	bl	storage_file_free
	mov	r0, r7
.L150:
	bl	furi_string_free
.L69:
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	cmp	fp, #0
	beq	.L55
	mov	r0, fp
	bl	free
	b	.L55
.L64:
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
	beq	.L66
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, .L156+12
	mov	r3, r0
	b	.L148
.L66:
	ldr	r0, [sp, #24]
	bl	storage_file_close
	adds	r6, r6, #1
	b	.L61
.L72:
	ldr	r1, [r3], #4
	cmp	r1, #0
	bne	.L71
.L151:
	mov	ip, #2
	.syntax unified
	sukima865:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L79:
	add	r2, r8, #1
	cmp	r3, r2
	bne	.L77
	sxtb	r8, r3
	ldr	r3, [r5]
	ldr	r7, [r3, r8, lsl #2]
	b	.L80
.L77:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	add	r8, r8, #1
	cmp	r8, r3
	bne	.L83
.L75:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	cmp	fp, #0
	bne	.L87
.L88:
	ldr	r0, [sp, #60]
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L83:
	ldr	r3, [r5]
	cbnz	r3, .L85
.L149:
	mov	r0, r6
	b	.L150
.L85:
	ldr	r2, .L156+16
	ldr	r1, .L156+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L149
	mov	r0, r5
	bl	animation_storage_free_bubbles.part.0
	b	.L149
.L87:
	mov	r0, fp
	bl	free
	b	.L88
.L157:
	.align	2
.L156:
	.word	.LC17
	.word	.LC14
	.word	.LC19
	.word	.LC18
	.word	.LC35
	.size	animation_storage_load_animation, .-animation_storage_load_animation
	.section	.rodata.animation_handler_select_manifest.str1.1,"aMS",%progbits,1
.LC36:
	.ascii	"/ext/asset_packs\000"
.LC37:
	.ascii	"%s/%s/Anims\000"
.LC38:
	.ascii	"%s/manifest.txt\000"
.LC39:
	.ascii	"Custom manifest selected\000"
.LC40:
	.ascii	"Custom manifest does not exist!\000"
.LC41:
	.ascii	"/ext/dolphin\000"
.LC42:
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
	ldr	r3, .L165
	ldrb	r2, [r3]	@ zero_extendqisi2
	mov	r5, r0
	cmp	r2, #0
	beq	.L159
	ldr	r2, .L165+4
	ldr	r1, .L165+8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L165+12
	mov	r2, r0
	mov	r0, r5
	bl	furi_string_printf
	ldr	r0, .L165+16
	bl	furi_record_open
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r6
	bl	storage_common_stat
	cbnz	r0, .L160
	movs	r0, #4
	ldr	r2, .L165+20
	ldr	r1, .L165+24
	bl	furi_log_print_format
	ldr	r0, .L165+16
	bl	furi_record_close
.L161:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #56
	mov	r1, r0
	ldr	r0, .L165+28
	bl	strlcpy
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #69
	mov	r1, r0
	ldr	r0, .L165+32
	bl	strlcpy
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	furi_string_free
.L160:
	movs	r0, #2
	ldr	r2, .L165+36
	ldr	r1, .L165+24
	bl	furi_log_print_format
	ldr	r0, .L165+16
	bl	furi_record_close
.L159:
	ldr	r1, .L165+40
	mov	r0, r4
	bl	furi_string_set_str
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L165+12
	mov	r2, r0
	mov	r0, r5
	bl	furi_string_printf
	ldr	r2, .L165+44
	ldr	r1, .L165+24
	movs	r0, #4
	bl	furi_log_print_format
	b	.L161
.L166:
	.align	2
.L165:
	.word	momentum_settings
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC5
	.word	.LC39
	.word	.LC14
	.word	ANIMATION_DIR
	.word	ANIMATION_MANIFEST_FILE
	.word	.LC40
	.word	.LC41
	.word	.LC42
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
	cbz	r3, .L168
	ldr	r3, [r0]
	cbnz	r3, .L168
	ldr	r0, [r0, #8]
	bl	animation_storage_load_animation
	str	r0, [r4]
.L168:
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
	cbz	r3, .L175
	bl	animation_storage_free_animation
	ldr	r3, [r4]
	ldr	r0, [r3, #8]
	cbz	r0, .L176
	bl	free
.L176:
	ldr	r0, [r4]
	bl	free
.L175:
	movs	r3, #0
	str	r3, [r4]
	pop	{r4, pc}
	.size	animation_storage_free_storage_animation, .-animation_storage_free_storage_animation
	.section	.rodata.animation_storage_fill_animation_list.str1.1,"aMS",%progbits,1
.LC43:
	.ascii	"Flipper Animation Manifest\000"
.LC44:
	.ascii	"Name\000"
.LC45:
	.ascii	"Min butthurt\000"
.LC46:
	.ascii	"Max butthurt\000"
.LC47:
	.ascii	"Min level\000"
.LC48:
	.ascii	"Max level\000"
.LC49:
	.ascii	"Weight\000"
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
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, [r0]
	sub	sp, sp, #20
	mov	r6, r0
.L184:
	cmp	r4, #0
	bne	.L185
	bl	animation_handler_select_manifest
	ldr	r0, .L221
	bl	furi_record_open
	mov	r8, r0
	bl	flipper_format_buffered_file_alloc
	movs	r1, #1
	mov	r5, r0
	bl	flipper_format_set_strict_mode
	bl	furi_string_alloc
	mov	r7, r0
	mov	r0, r8
	str	r4, [sp, #12]
	bl	storage_sd_status
	cmp	r0, #0
	bne	.L190
	ldr	r1, .L221+4
	mov	r0, r5
	bl	flipper_format_buffered_file_open_existing
	cmp	r0, #0
	beq	.L190
	add	r2, sp, #8
	mov	r1, r7
	mov	r0, r5
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L190
	ldr	r1, .L221+8
	mov	r0, r7
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L190
	ldr	r8, .L221+32
	ldr	r9, .L221+36
	ldr	r10, .L221+40
.L189:
	movs	r0, #20
	bl	malloc
	mov	fp, #1
	movs	r3, #0
	mov	r4, r0
	str	r0, [sp, #12]
	strb	fp, [r0, #4]
	str	r3, [r0]
	str	r3, [r0, #8]
	mov	r2, r7
	mov	r1, r8
	mov	r0, r5
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L187
	mov	r0, r7
	bl	furi_string_get_cstr
	bl	strdup
	mov	r3, fp
	str	r0, [r4, #8]
	add	r2, sp, #8
	mov	r1, r9
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L187
	ldr	r3, [sp, #8]
	strb	r3, [r4, #12]
	add	r2, sp, #8
	mov	r3, fp
	mov	r1, r10
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L187
	ldr	r3, [sp, #8]
	strb	r3, [r4, #13]
	ldr	r1, .L221+12
	mov	r3, fp
	add	r2, sp, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L187
	ldr	r3, [sp, #8]
	strb	r3, [r4, #14]
	ldr	r1, .L221+16
	mov	r3, fp
	add	r2, sp, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L187
	ldr	r3, [sp, #8]
	strb	r3, [r4, #15]
	ldr	r1, .L221+20
	mov	r3, fp
	add	r2, sp, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L187
	ldr	r3, [sp, #8]
	strb	r3, [r4, #16]
	movs	r0, #8
	bl	malloc
	cbnz	r0, .L188
.L192:
	bl	abort
.L185:
	ldr	r4, [r4]
	b	.L184
.L188:
	ldr	r3, [r6]
	str	r3, [r0]
	str	r0, [r6]
	str	r4, [r0, #4]
	b	.L189
.L187:
	add	r0, sp, #12
	bl	animation_storage_free_storage_animation
.L190:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r5
	bl	flipper_format_free
	ldr	r3, .L221+24
	ldr	r7, .L221+28
	ldr	r3, [r3]
	str	r3, [sp, #4]
	movs	r5, #0
.L191:
	ldr	r3, [sp, #4]
	cmp	r3, r5
	bhi	.L193
	ldr	r0, .L221
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_record_close
.L193:
	movs	r0, #8
	bl	malloc
	mov	r4, r7
	adds	r7, r7, #20
	cmp	r0, #0
	beq	.L192
	ldr	r3, [r6]
	str	r3, [r0]
	str	r0, [r6]
	str	r4, [r0, #4]
	adds	r5, r5, #1
	b	.L191
.L222:
	.align	2
.L221:
	.word	.LC5
	.word	ANIMATION_MANIFEST_FILE
	.word	.LC43
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	dolphin_internal_size
	.word	dolphin_internal
	.word	.LC44
	.word	.LC45
	.word	.LC46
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
	ldr	r3, .L264
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r5, .L264+4
	ldr	r6, [r3]
	mov	r7, r0
	movs	r4, #0
	mov	r8, r5
.L224:
	cmp	r6, r4
	bne	.L227
	ldr	r3, .L264+8
	ldr	r5, .L264+12
	ldr	r6, [r3]
	movs	r4, #0
	mov	r8, r5
.L228:
	cmp	r6, r4
	bne	.L230
	movs	r0, #20
	bl	malloc
	movs	r6, #1
	strb	r6, [r0, #4]
	mov	r5, r0
	str	r0, [sp]
	bl	animation_handler_select_manifest
	ldr	r0, .L264+16
	bl	furi_record_open
	mov	r8, r0
	bl	flipper_format_buffered_file_alloc
	mov	r1, r6
	mov	r4, r0
	bl	flipper_format_set_strict_mode
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r8
	bl	storage_sd_status
	cmp	r0, #0
	bne	.L231
	ldr	r1, .L264+20
	mov	r0, r4
	bl	flipper_format_buffered_file_open_existing
	cmp	r0, #0
	beq	.L231
	add	r2, sp, #4
	mov	r1, r6
	mov	r0, r4
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L231
	ldr	r1, .L264+24
	mov	r0, r6
	bl	furi_string_cmp_str
	mov	r1, r0
	cmp	r0, #0
	bne	.L231
	str	r0, [r5, #8]
	mov	r0, r4
	bl	flipper_format_set_strict_mode
	ldr	r8, .L264+48
.L234:
	mov	r2, r6
	mov	r1, r8
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	bne	.L232
.L235:
	mov	r1, r7
	mov	r0, r6
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L231
	movs	r1, #1
	mov	r0, r4
	bl	flipper_format_set_strict_mode
	mov	r0, r6
	bl	furi_string_get_cstr
	bl	strdup
	ldr	r1, .L264+28
	str	r0, [r5, #8]
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L231
	ldr	r3, [sp, #4]
	strb	r3, [r5, #12]
	ldr	r1, .L264+32
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L231
	ldr	r3, [sp, #4]
	strb	r3, [r5, #13]
	ldr	r1, .L264+36
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L231
	ldr	r3, [sp, #4]
	strb	r3, [r5, #14]
	ldr	r1, .L264+40
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L231
	ldr	r3, [sp, #4]
	strb	r3, [r5, #15]
	ldr	r1, .L264+44
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L231
	ldr	r3, [sp, #4]
	strb	r3, [r5, #16]
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L264+16
	bl	furi_record_close
	mov	r0, r7
	bl	animation_storage_load_animation
	str	r0, [r5]
	cbnz	r0, .L238
.L236:
	mov	r0, sp
	bl	animation_storage_free_storage_animation
	b	.L238
.L227:
	ldr	r0, [r5, #8]
	mov	r1, r7
	bl	strcmp
	adds	r5, r5, #20
	cbnz	r0, .L225
.L263:
	movs	r3, #20
	mla	r3, r3, r4, r8
	str	r3, [sp]
.L238:
	ldr	r0, [sp]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L225:
	adds	r4, r4, #1
	b	.L224
.L230:
	ldr	r0, [r5, #8]
	mov	r1, r7
	bl	strcmp
	adds	r5, r5, #20
	cmp	r0, #0
	beq	.L263
	adds	r4, r4, #1
	b	.L228
.L232:
	mov	r1, r7
	mov	r0, r6
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L234
	b	.L235
.L231:
	ldr	r0, [r5, #8]
	cbnz	r0, .L237
.L262:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L264+16
	bl	furi_record_close
	b	.L236
.L237:
	bl	free
	movs	r3, #0
	str	r3, [r5, #8]
	b	.L262
.L265:
	.align	2
.L264:
	.word	dolphin_blocking_size
	.word	dolphin_blocking
	.word	dolphin_internal_size
	.word	dolphin_internal
	.word	.LC5
	.word	ANIMATION_MANIFEST_FILE
	.word	.LC43
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	.LC44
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
