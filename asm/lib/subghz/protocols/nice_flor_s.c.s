@ Main firmware build of lib/subghz/protocols/nice_flor_s.c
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
	.file	"nice_flor_s.c"
	.text
	.section	.text.subghz_protocol_decoder_nice_flor_s_magic_xor,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_magic_xor, %function
subghz_protocol_decoder_nice_flor_s_magic_xor:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r2, r0, #5
.L14:
	ldrb	r3, [r0, #1]!	@ zero_extendqisi2
	eors	r3, r3, r1
	cmp	r0, r2
	strb	r3, [r0]
	bne	.L14
	bx	lr
	.size	subghz_protocol_decoder_nice_flor_s_magic_xor, .-subghz_protocol_decoder_nice_flor_s_magic_xor
	.section	.rodata.subghz_protocol_encoder_nice_flor_s_alloc.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Loading rainbow table from %s\000"
.LC1:
	.ascii	"SubGhzProtocolNiceFlorS\000"
	.section	.text.subghz_protocol_encoder_nice_flor_s_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flor_s_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flor_s_alloc, %function
subghz_protocol_encoder_nice_flor_s_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, #2400
	movs	r3, #1
	mov	r5, r0
	movs	r1, #80
	ldr	r0, .L22
	bl	subghz_block_encoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_nice_flor_s_rainbow_table_file_name
	mov	r3, r0
	str	r0, [r4, #72]
	cbz	r0, .L17
	ldr	r2, .L22+4
	ldr	r1, .L22+8
	movs	r0, #5
	bl	furi_log_print_format
.L17:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L23:
	.align	2
.L22:
	.word	subghz_protocol_nice_flor_s
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_encoder_nice_flor_s_alloc, .-subghz_protocol_encoder_nice_flor_s_alloc
	.section	.text.subghz_protocol_nice_flor_s_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_nice_flor_s_remote_controller, %function
subghz_protocol_nice_flor_s_remote_controller:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #40
	mov	r4, r1
	cmp	r1, #0
	beq	.L32
	ldrd	r6, r7, [r0, #8]
	mov	r8, #0
	movs	r2, #28
	mov	r1, r8
	add	r0, sp, #12
	strd	r6, r7, [sp]
	str	r8, [sp, #8]
	bl	memset
	movs	r3, #32
	add	r2, sp, #8
	mov	r1, r8
	mov	r0, r4
	bl	subghz_keystore_raw_get_data
	mov	r3, r0
	cmp	r0, #0
	beq	.L33
	ubfx	r3, r7, #8, #8
	mvns	r3, r3
	strb	r3, [sp, #5]
	ubfx	r3, r6, #16, #8
	mvns	r3, r3
	mvn	r1, r6, lsr #24
	strb	r3, [sp, #4]
	mvns	r3, r6
	ubfx	r6, r6, #8, #8
	mvns	r7, r7
	mvns	r6, r6
	strb	r3, [sp, #2]
	strb	r7, [sp]
	uxtb	r1, r1
	strb	r6, [sp, #3]
	movs	r4, #2
.L30:
	ldrb	r3, [sp]	@ zero_extendqisi2
	strb	r1, [sp, #1]
	add	r2, sp, #40
	add	r3, r2, r3, lsr #3
	mov	r0, sp
	ldrb	r1, [r3, #-32]	@ zero_extendqisi2
	adds	r1, r1, #37
	uxtb	r1, r1
	bl	subghz_protocol_decoder_nice_flor_s_magic_xor
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	and	r3, r3, #15
	strb	r3, [sp, #5]
	ldrb	r3, [sp]	@ zero_extendqisi2
	and	r1, r1, #7
	eors	r1, r1, r3
	strb	r1, [sp]
	and	r1, r1, #31
	add	r3, r1, #40
	add	r1, sp, r3
	mov	r0, sp
	ldrb	r1, [r1, #-32]	@ zero_extendqisi2
	bl	subghz_protocol_decoder_nice_flor_s_magic_xor
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	and	r3, r3, #15
	strb	r3, [sp, #5]
	ldrb	r3, [sp]	@ zero_extendqisi2
	bic	r1, r1, #31
	eors	r1, r1, r3
	cmp	r4, #1
	strb	r1, [sp]
	bne	.L29
	ldrd	r3, r2, [sp]
.L28:
	uxth	r4, r3
	lsrs	r3, r3, #16
	orr	r3, r3, r2, lsl #16
	bic	r3, r3, #-268435456
	ubfx	r2, r2, #16, #4
.L27:
	str	r4, [r5, #32]
	str	r3, [r5, #24]
	strb	r2, [r5, #30]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L31
	ldrb	r0, [r5, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L31:
	movs	r0, #4
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	subghz_custom_btn_set_max
.L29:
	ldrb	r3, [sp, #1]	@ zero_extendqisi2
	strb	r3, [sp]
	movs	r4, #1
	b	.L30
.L33:
	mov	r2, r0
	b	.L28
.L32:
	mov	r3, r1
	mov	r2, r1
	b	.L27
	.size	subghz_protocol_nice_flor_s_remote_controller, .-subghz_protocol_nice_flor_s_remote_controller
	.section	.text.subghz_protocol_nice_one_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_nice_one_get_data, %function
subghz_protocol_nice_one_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	mov	r4, r0
	mvns	r3, r3
	ldrb	r0, [r0, #1]	@ zero_extendqisi2
	and	r3, r3, #15
	eors	r3, r3, r1
	and	r0, r0, #15
	orr	r3, r0, r3, lsl #4
	cmp	r1, #4
	strb	r3, [r4, #1]
	ite	cc
	movcc	r3, #143
	movcs	r3, #128
	eors	r1, r1, r3
	subs	r2, r2, #0
	strb	r1, [r4, #7]
	it	ne
	movne	r2, #1
	lsls	r1, r1, #4
	eor	r1, r1, r2, lsl #4
	strb	r1, [r4, #8]
	movs	r6, #4
	movs	r5, #255
.L38:
	mov	r1, r6
	mov	r0, r4
	bl	subghz_protocol_blocks_get_bit_array
	cbz	r0, .L42
	eor	r3, r5, #1
.L36:
	lsls	r0, r3, #31
	lsr	r5, r5, #1
	it	mi
	eormi	r5, r5, #151
	add	r6, r6, #1
	it	mi
	uxtbmi	r5, r5
	cmp	r6, #68
	bne	.L38
	movs	r2, #0
	mov	r3, r2
.L40:
	asr	r1, r5, r2
	lsls	r3, r3, #1
	lsls	r1, r1, #31
	uxtb	r3, r3
	add	r2, r2, #1
	it	mi
	orrmi	r3, r3, #1
	cmp	r2, #8
	bne	.L40
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	orr	r2, r2, r3, lsr #4
	lsls	r3, r3, #4
	strb	r2, [r4, #8]
	strb	r3, [r4, #9]
	pop	{r4, r5, r6, pc}
.L42:
	mov	r3, r5
	b	.L36
	.size	subghz_protocol_nice_one_get_data, .-subghz_protocol_nice_one_get_data
	.section	.text.subghz_protocol_decoder_nice_flor_s_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flor_s_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_alloc, %function
subghz_protocol_decoder_nice_flor_s_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #96
	mov	r5, r0
	ldr	r0, .L56
	bl	subghz_block_decoder_alloc
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_nice_flor_s_rainbow_table_file_name
	mov	r3, r0
	str	r0, [r4, #88]
	cbz	r0, .L51
	ldr	r2, .L56+4
	ldr	r1, .L56+8
	movs	r0, #5
	bl	furi_log_print_format
.L51:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L57:
	.align	2
.L56:
	.word	subghz_protocol_nice_flor_s
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_decoder_nice_flor_s_alloc, .-subghz_protocol_decoder_nice_flor_s_alloc
	.section	.text.subghz_protocol_decoder_nice_flor_s_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flor_s_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_feed, %function
subghz_protocol_decoder_nice_flor_s_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, r6, r7, lr}
	mov	r4, r0
	cmp	r3, #4
	bhi	.L58
	tbb	[pc, r3]
.L61:
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.p2align 1
.L65:
	cmp	r1, #0
	bne	.L58
	movw	r3, #18999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #18944
	subhi	r2, r2, #18944
	addls	r2, r2, #56
	subhi	r2, r2, #56
	movw	r3, #11399
	cmp	r2, r3
	bhi	.L58
	movs	r3, #1
.L111:
	str	r3, [r4, #16]
	b	.L58
.L64:
	cbz	r1, .L70
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #900
	bcs	.L70
	movs	r3, #2
	b	.L111
.L70:
	movs	r3, #0
	b	.L111
.L63:
	cmp	r1, #0
	bne	.L70
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #900
	bcs	.L70
	movs	r3, #3
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L58:
	pop	{r4, r6, r7, pc}
.L62:
	cmp	r1, #0
	beq	.L58
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r3, r2, #1496
	addls	r3, r3, #4
	subwhi	r3, r2, #1500
	cmp	r3, #300
	bcs	.L77
	movs	r3, #0
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #52
	beq	.L78
	cmp	r3, #72
	bne	.L58
.L78:
	ldrd	r0, [r4, #56]
	ldrd	r6, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	strd	r6, [r4, #56]
	strd	r0, [r4, #24]
	cmp	r3, #0
	beq	.L58
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, r6, r7, lr}
	bx	r3	@ indirect register sibling call
.L77:
	str	r2, [r4, #20]
	movs	r3, #4
	b	.L111
.L60:
	cmp	r1, #0
	bne	.L95
	ldr	r3, [r4, #20]
	cmp	r3, #500
	bcs	.L80
	rsb	r3, r3, #500
	cmp	r3, #300
	bcc	.L81
.L79:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	str	r1, [r4, #16]
	cmp	r3, #52
	bne	.L58
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #56]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	b	.L58
.L80:
	sub	r0, r3, #500
	cmp	r0, #300
	bcs	.L82
	cmp	r2, #1000
	bcs	.L83
	rsb	r1, r2, #1000
	cmp	r1, #300
	bcs	.L85
.L84:
	movs	r1, #0
.L110:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r1, #3
	b	.L79
.L81:
	cmp	r2, #1000
	bcs	.L83
	rsb	r2, r2, #1000
.L109:
	cmp	r2, #300
	bcs	.L79
	b	.L84
.L83:
	sub	r2, r2, #1000
	b	.L109
.L82:
	cmp	r3, #1000
	bcs	.L88
.L85:
	rsb	r3, r3, #1000
.L89:
	cmp	r3, #300
	bcs	.L95
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #300
	bcs	.L95
	movs	r1, #1
	b	.L110
.L88:
	sub	r3, r3, #1000
	b	.L89
.L95:
	movs	r1, #0
	b	.L79
	.size	subghz_protocol_decoder_nice_flor_s_feed, .-subghz_protocol_decoder_nice_flor_s_feed
	.section	.rodata.subghz_protocol_decoder_nice_flor_s_serialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Rewind error\000"
.LC3:
	.ascii	"Data\000"
@ Furi log format
.LC4:
	.ascii	"Unable to add Data\000"
	.section	.text.subghz_protocol_decoder_nice_flor_s_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flor_s_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_serialize, %function
subghz_protocol_decoder_nice_flor_s_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	ldrh	r3, [r5, #68]
	cmp	r3, #72
	mov	r4, r0
	bne	.L113
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L115
	ldr	r2, .L119
.L118:
	ldr	r1, .L119+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L113:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L115:
	cmp	r4, #0
	bne	.L113
	ldr	r1, .L119+8
	movs	r3, #1
	add	r2, r5, #56
	mov	r0, r6
	bl	flipper_format_insert_or_update_uint32
	cmp	r0, #0
	bne	.L113
	ldr	r2, .L119+12
	b	.L118
.L120:
	.align	2
.L119:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_decoder_nice_flor_s_serialize, .-subghz_protocol_decoder_nice_flor_s_serialize
	.section	.rodata.subghz_protocol_decoder_nice_flor_s_get_string.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Nice One\000"
.LC6:
	.ascii	"%s %dbit\015\012Key:%013llX%llX\015\012Sn:%05lX\015"
	.ascii	"\012Cnt:%04lX Btn:%02X\015\012\000"
.LC7:
	.ascii	"%s %dbit\015\012Key:0x%013llX\015\012Sn:%05lX\015\012"
	.ascii	"Cnt:%04lX Btn:%02X\015\012\000"
	.section	.text.subghz_protocol_decoder_nice_flor_s_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flor_s_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_get_string, %function
subghz_protocol_decoder_nice_flor_s_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #36
	adds	r0, r0, #40
	mov	r5, r1
	ldr	r1, [r0, #48]
	bl	subghz_protocol_nice_flor_s_remote_controller
	ldr	r3, .L124
	ldrb	r1, [r4, #70]	@ zero_extendqisi2
	strb	r1, [r3, #11]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	mov	r0, #260
	ldr	r2, [r4, #72]
	strh	r0, [r3, #14]	@ movhi
	str	r2, [r3]
	ldrh	r3, [r4, #68]
	ldr	r0, [r4, #64]
	cmp	r3, #72
	ldrd	r6, [r4, #48]
	bne	.L122
	strd	r2, r1, [sp, #20]
	str	r0, [sp, #16]
	ldrd	r0, [r4, #56]
	ldr	r2, .L124+4
	strd	r0, [sp, #8]
	strd	r6, [sp]
	ldr	r1, .L124+8
	mov	r0, r5
	bl	furi_string_cat_printf
.L121:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L122:
	strd	r2, r1, [sp, #12]
	strd	r6, [sp]
	str	r0, [sp, #8]
	ldr	r2, [r4, #40]
	ldr	r1, .L124+12
	mov	r0, r5
	bl	furi_string_cat_printf
	b	.L121
.L125:
	.align	2
.L124:
	.word	subghz_block_generic_global
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	subghz_protocol_decoder_nice_flor_s_get_string, .-subghz_protocol_decoder_nice_flor_s_get_string
	.section	.rodata.subghz_protocol_decoder_nice_flor_s_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"Wrong number of bits in key\000"
@ Furi log format
.LC9:
	.ascii	"Missing Data\000"
	.section	.text.subghz_protocol_decoder_nice_flor_s_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flor_s_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_deserialize, %function
subghz_protocol_decoder_nice_flor_s_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize
	mov	r4, r0
	cbnz	r0, .L126
	ldrh	r3, [r5, #68]
	cmp	r3, #52
	beq	.L128
	cmp	r3, #72
	beq	.L129
	ldr	r2, .L137
	ldr	r1, .L137+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #10
.L126:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L129:
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L130
	ldr	r2, .L137+8
.L136:
	ldr	r1, .L137+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
	b	.L126
.L130:
	ldr	r1, .L137+12
	str	r4, [sp, #4]
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L132
	ldr	r2, .L137+16
	b	.L136
.L132:
	ldr	r3, [sp, #4]
	strd	r3, r4, [r5, #56]
.L128:
	ldr	r1, .L137+20
	mov	r0, r6
	bl	subghz_block_read_counter_mode
	b	.L126
.L138:
	.align	2
.L137:
	.word	.LC8
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC9
	.word	nice_flors_counter_mode
	.size	subghz_protocol_decoder_nice_flor_s_deserialize, .-subghz_protocol_decoder_nice_flor_s_deserialize
	.section	.text.subghz_protocol_nice_flor_s_encrypt,"ax",%progbits
	.align	1
	.global	subghz_protocol_nice_flor_s_encrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_nice_flor_s_encrypt, %function
subghz_protocol_nice_flor_s_encrypt:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #44
	strd	r0, [sp]
	mov	r4, r2
	cmp	r2, #0
	beq	.L140
	movs	r5, #0
	movs	r2, #28
	mov	r1, r5
	add	r0, sp, #12
	str	r5, [sp, #8]
	bl	memset
	movs	r3, #32
	add	r2, sp, #8
	mov	r1, r5
	mov	r0, r4
	bl	subghz_keystore_raw_get_data
	cmp	r0, #0
	beq	.L140
	movs	r4, #2
.L143:
	ldrb	r3, [sp]	@ zero_extendqisi2
	and	r3, r3, #31
	adds	r3, r3, #40
	add	r3, sp, r3
	mov	r0, sp
	ldrb	r1, [r3, #-32]	@ zero_extendqisi2
	bl	subghz_protocol_decoder_nice_flor_s_magic_xor
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	and	r3, r3, #15
	strb	r3, [sp, #5]
	ldrb	r3, [sp]	@ zero_extendqisi2
	bic	r1, r1, #31
	eors	r1, r1, r3
	add	r3, sp, #40
	strb	r1, [sp]
	add	r1, r3, r1, lsr #3
	mov	r0, sp
	ldrb	r1, [r1, #-32]	@ zero_extendqisi2
	adds	r1, r1, #37
	uxtb	r1, r1
	bl	subghz_protocol_decoder_nice_flor_s_magic_xor
	ldrb	r2, [sp, #5]	@ zero_extendqisi2
	ldrb	r3, [sp]	@ zero_extendqisi2
	and	r2, r2, #15
	and	r1, r1, #7
	cmp	r4, #1
	eor	r1, r1, r3
	strb	r2, [sp, #5]
	ldrb	r3, [sp, #1]	@ zero_extendqisi2
	bne	.L141
	eor	r2, r2, #15
	strb	r2, [sp, #5]
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	mvns	r1, r1
	mvns	r2, r2
	strb	r1, [sp, #4]
	ldrb	r1, [sp, #2]	@ zero_extendqisi2
	strb	r2, [sp, #2]
	ldrb	r2, [sp, #3]	@ zero_extendqisi2
	mvns	r1, r1
	mvns	r2, r2
	mvns	r3, r3
	strb	r1, [sp]
	strb	r3, [sp, #3]
	strb	r2, [sp, #1]
	ldrd	r0, [sp]
.L139:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L141:
	strb	r3, [sp]
	strb	r1, [sp, #1]
	movs	r4, #1
	b	.L143
.L140:
	movs	r0, #0
	movs	r1, #0
	b	.L139
	.size	subghz_protocol_nice_flor_s_encrypt, .-subghz_protocol_nice_flor_s_encrypt
	.section	.rodata.subghz_protocol_encoder_nice_flor_s_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC11:
	.ascii	"Key\000"
@ Furi log format
.LC12:
	.ascii	"Unable to update Data\000"
	.section	.text.subghz_protocol_encoder_nice_flor_s_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flor_s_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flor_s_deserialize, %function
subghz_protocol_encoder_nice_flor_s_deserialize:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #0
	sub	sp, sp, #36
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r7, r0
	cmp	r0, #0
	bne	.L152
	ldr	r1, .L218
	mov	r0, r6
	bl	subghz_block_read_counter_mode
	cmp	r0, #0
	beq	.L152
	ldr	r1, [r4, #72]
	add	r0, r4, #24
	bl	subghz_protocol_nice_flor_s_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r8, [r4, #72]
	strb	r3, [sp, #19]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L154
	ldrb	r0, [sp, #19]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L154:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	cbz	r5, .L155
	subs	r3, r5, #1
	cmp	r3, #3
	bhi	.L155
	tbh	[pc, r3, lsl #1]
.L157:
	.2byte	(.L160-.L157)/2
	.2byte	(.L159-.L157)/2
	.2byte	(.L158-.L157)/2
	.2byte	(.L156-.L157)/2
	.p2align 1
.L160:
	cmp	r0, #4
	bhi	.L161
	cmp	r0, #1
	bhi	.L185
	beq	.L183
.L155:
	strb	r0, [sp, #19]
	add	r0, sp, #19
	bl	subghz_block_generic_global_button_override_get
	ldr	r5, .L218+4
	cbz	r0, .L167
	movs	r3, #1
	strb	r3, [r5]
	ldr	r2, .L218+8
	ldrb	r3, [sp, #19]	@ zero_extendqisi2
	ldr	r1, .L218+12
	movs	r0, #5
	bl	furi_log_print_format
.L167:
	ldr	r3, .L218+16
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	cbz	r3, .L168
	movs	r3, #1
	strb	r3, [r5]
.L168:
	ldr	r3, .L218
	ldrb	r1, [r3]	@ zero_extendqisi2
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r1, .L169
	cmp	r3, #0
	beq	.L170
.L169:
	movw	r2, #65535
	movs	r1, #0
	add	r0, r4, #56
	bl	subghz_block_counter_next
	movs	r3, #0
	strb	r3, [r5]
.L171:
	ldr	r1, [r4, #48]
	ldr	r0, [r4, #56]
	mov	r2, r8
	orr	r0, r0, r1, lsl #16
	lsrs	r1, r1, #16
	bl	subghz_protocol_nice_flor_s_encrypt
	ldr	r5, [r4, #20]
	str	r1, [sp, #12]
	mov	r9, r0
	mov	r8, #0
.L177:
	ldrb	r2, [sp, #19]	@ zero_extendqisi2
	ldr	r1, .L218+20
	uxtb	r10, r8
	eor	r3, r2, r10
	eor	r3, r3, #15
	orr	r3, r3, r2, lsl #4
	ldr	r2, [sp, #12]
	mov	r0, r5
	uxtb	r3, r3
	orr	r3, r2, r3, lsl #12
	ldr	r2, .L218+24
	strd	r9, r3, [r4, #32]
	str	r2, [r0], #12
	ldr	r2, .L218+28
	str	r2, [r5, #4]
	add	r2, r2, #-1073741824
	str	r2, [r5, #8]
	movs	r2, #52
	movs	r5, #1
	strd	r2, r5, [sp]
	mov	r2, r9
	bl	subghz_block_upload_bits
	ldrh	r3, [r4, #52]
	cmp	r3, #72
	mov	fp, #0
	mov	r5, r0
	bne	.L175
	strd	fp, fp, [sp, #20]
	strh	fp, [sp, #28]	@ movhi
	ldrd	fp, lr, [r4, #32]
	add	r1, sp, #20
	movs	r3, #48
.L176:
	rsb	ip, r3, #32
	sub	r0, r3, #32
	lsr	r2, fp, r3
	lsl	ip, lr, ip
	orr	r2, r2, ip
	lsr	r0, lr, r0
	subs	r3, r3, #8
	orrs	r2, r2, r0
	cmn	r3, #8
	strb	r2, [r1], #1
	bne	.L176
	mov	r2, r10
	mov	r1, r10
	add	r0, sp, #20
	bl	subghz_protocol_nice_one_get_data
	ldrb	r2, [sp, #28]	@ zero_extendqisi2
	ldrb	r3, [sp, #27]	@ zero_extendqisi2
	lsls	r2, r2, #8
	orr	r2, r2, r3, lsl #16
	ldrb	r3, [sp, #29]	@ zero_extendqisi2
	orrs	r2, r2, r3
	movs	r3, #0
	str	r3, [r4, #44]
	movs	r1, #1
	movs	r3, #20
	str	r2, [r4, #40]
	mov	r0, r5
	strd	r3, r1, [sp]
	lsrs	r2, r2, #4
	ldr	r1, .L218+20
	movs	r3, #0
	bl	subghz_block_upload_bits
	mov	r5, r0
.L175:
	add	r8, r8, #1
	ldr	r3, .L218+28
	str	r3, [r5], #4
	cmp	r8, #16
	bne	.L177
	ldr	r3, [r4, #20]
	subs	r5, r5, r3
	asrs	r5, r5, #2
	str	r5, [r4, #16]
	mov	r0, r6
	bl	subghz_block_rewind
	cbz	r0, .L152
	ldrd	r2, [r4, #32]
	ldr	r1, .L218+32
	mov	r0, r6
	bl	subghz_block_update_hex64
	cbz	r0, .L152
	ldrh	r3, [r4, #52]
	cmp	r3, #72
	bne	.L178
	mov	r0, r6
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L179
	ldr	r2, .L218+36
	ldr	r1, .L218+12
	movs	r0, #2
	bl	furi_log_print_format
.L152:
	mov	r7, #-1
.L150:
	mov	r0, r7
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L161:
	cmp	r0, #8
	it	eq
	moveq	r0, r5
	b	.L155
.L159:
	cmp	r0, #4
	beq	.L185
	bhi	.L162
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #2
	it	ls
	movls	r0, #4
	b	.L155
.L162:
	cmp	r0, #8
	it	eq
	moveq	r0, #4
	b	.L155
.L158:
	cmp	r0, #4
	bhi	.L163
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	lsls	r0, r0, #3
	b	.L155
.L163:
	cmp	r0, #8
	it	eq
	moveq	r0, #2
	b	.L155
.L156:
	subs	r3, r0, #1
	cmp	r3, #7
	bhi	.L155
	adr	r2, .L165
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L165:
	.word	.L188+1
	.word	.L188+1
	.word	.L183+1
	.word	.L188+1
	.word	.L155+1
	.word	.L155+1
	.word	.L155+1
	.word	.L188+1
	.p2align 1
.L183:
	movs	r0, #2
	b	.L155
.L185:
	mov	r0, r5
	b	.L155
.L188:
	movs	r0, #3
	b	.L155
.L170:
	cmp	r1, #1
	ldr	r2, [r4, #56]
	bne	.L172
	movw	r3, #65534
	cmp	r2, r3
	bne	.L217
.L174:
	movs	r3, #1
.L217:
	str	r3, [r4, #56]
	b	.L171
.L172:
	cmp	r2, #0
	beq	.L174
	b	.L217
.L179:
	ldr	r3, [r4, #40]
	ldr	r1, .L218+40
	ubfx	r3, r3, #4, #20
	str	r3, [sp, #20]
	add	r2, sp, #20
	movs	r3, #1
	mov	r0, r6
	bl	flipper_format_update_uint32
	cbnz	r0, .L178
	ldr	r2, .L218+44
	ldr	r1, .L218+12
	movs	r0, #2
	bl	furi_log_print_format
.L178:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L150
.L219:
	.align	2
.L218:
	.word	nice_flors_counter_mode
	.word	bypass
	.word	.LC10
	.word	.LC1
	.word	subghz_block_generic_global
	.word	subghz_protocol_nice_flor_s_bits
	.word	1073760324
	.word	-2147482148
	.word	.LC11
	.word	.LC2
	.word	.LC3
	.word	.LC12
	.size	subghz_protocol_encoder_nice_flor_s_deserialize, .-subghz_protocol_encoder_nice_flor_s_deserialize
	.section	.text.subghz_protocol_nice_flor_s_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_nice_flor_s_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_nice_flor_s_create_data, %function
subghz_protocol_nice_flor_s_create_data:
	@ args = 12, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r8, r3
	ldrb	r3, [sp, #48]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r3, #0
	ldrh	r0, [sp, #40]
	str	r2, [r4, #48]
	ite	eq
	moveq	r3, #52
	movne	r3, #72
	mov	r5, r1
	mov	r1, r2
	str	r0, [r4, #56]
	strh	r3, [r4, #52]	@ movhi
	orr	r0, r0, r1, lsl #16
	ldr	r2, [r4, #72]
	lsrs	r1, r1, #16
	bl	subghz_protocol_nice_flor_s_encrypt
	eor	r3, r8, #12
	orr	r3, r3, r8, lsl #4
	uxtb	r3, r3
	orr	r1, r1, r3, lsl #12
	ldrh	r3, [r4, #52]
	mov	r7, r0
	cmp	r3, #72
	strd	r7, r1, [r4, #32]
	mov	r6, #0
	bne	.L222
	strd	r6, r6, [sp, #4]
	add	r3, sp, #4
	strh	r6, [sp, #12]	@ movhi
	movs	r2, #48
	mov	r0, r3
.L223:
	rsb	lr, r2, #32
	sub	ip, r2, #32
	lsr	r6, r7, r2
	lsl	lr, r1, lr
	orr	r6, r6, lr
	lsr	ip, r1, ip
	subs	r2, r2, #8
	orr	r6, r6, ip
	cmn	r2, #8
	strb	r6, [r3], #1
	bne	.L223
	movs	r2, #0
	mov	r1, r2
	bl	subghz_protocol_nice_one_get_data
	ldrb	r3, [sp, #11]	@ zero_extendqisi2
	ldrb	r2, [sp, #12]	@ zero_extendqisi2
	ldrb	r1, [sp, #13]	@ zero_extendqisi2
	lsls	r3, r3, #8
	adds	r3, r3, r2
	ite	cs
	movcs	r2, #1
	movcc	r2, #0
	lsls	r3, r3, #8
	adds	r3, r3, r1
	lsl	r2, r2, #8
	adc	r2, r2, #0
	strd	r3, r2, [r4, #40]
.L222:
	ldr	r2, [sp, #44]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	subghz_protocol_nice_flor_s_create_data, .-subghz_protocol_nice_flor_s_create_data
	.section	.rodata.subghz_protocol_nice_flor_s_bits,"a"
	.align	1
	.type	subghz_protocol_nice_flor_s_bits, %object
	.size	subghz_protocol_nice_flor_s_bits, 10
subghz_protocol_nice_flor_s_bits:
	.short	500
	.short	1000
	.short	1000
	.short	500
	.byte	1
	.space	1
	.global	subghz_protocol_nice_flor_s
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Nice FloR-S\000"
	.section	.rodata.subghz_protocol_nice_flor_s,"a"
	.align	2
	.type	subghz_protocol_nice_flor_s, %object
	.size	subghz_protocol_nice_flor_s, 20
subghz_protocol_nice_flor_s:
	.word	.LC13
	.byte	2
	.space	1
	.short	954
	.word	subghz_protocol_nice_flor_s_encoder
	.word	subghz_protocol_nice_flor_s_decoder
	.byte	16
	.space	3
	.global	subghz_protocol_nice_flor_s_encoder
	.section	.rodata.subghz_protocol_nice_flor_s_encoder,"a"
	.align	2
	.type	subghz_protocol_nice_flor_s_encoder, %object
	.size	subghz_protocol_nice_flor_s_encoder, 20
subghz_protocol_nice_flor_s_encoder:
	.word	subghz_protocol_encoder_nice_flor_s_alloc
	.word	subghz_protocol_encoder_nice_flor_s_free
	.word	subghz_protocol_encoder_nice_flor_s_deserialize
	.word	subghz_protocol_encoder_nice_flor_s_stop
	.word	subghz_protocol_encoder_nice_flor_s_yield
	.global	subghz_protocol_nice_flor_s_decoder
	.section	.rodata.subghz_protocol_nice_flor_s_decoder,"a"
	.align	2
	.type	subghz_protocol_nice_flor_s_decoder, %object
	.size	subghz_protocol_nice_flor_s_decoder, 40
subghz_protocol_nice_flor_s_decoder:
	.word	subghz_protocol_decoder_nice_flor_s_alloc
	.word	subghz_protocol_decoder_nice_flor_s_free
	.word	subghz_protocol_decoder_nice_flor_s_feed
	.word	subghz_protocol_decoder_nice_flor_s_reset
	.word	0
	.word	subghz_protocol_decoder_nice_flor_s_get_string
	.word	subghz_protocol_decoder_nice_flor_s_serialize
	.word	subghz_protocol_decoder_nice_flor_s_deserialize
	.word	subghz_protocol_decoder_nice_flor_s_get_hash_data
	.word	0
	.section	.bss.nice_flors_counter_mode,"aw",%nobits
	.type	nice_flors_counter_mode, %object
	.size	nice_flors_counter_mode, 1
nice_flors_counter_mode:
	.space	1
	.section	.bss.bypass,"aw",%nobits
	.type	bypass, %object
	.size	bypass, 1
bypass:
	.space	1
