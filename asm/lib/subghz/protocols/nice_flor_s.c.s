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
	.section	.text.subghz_protocol_encoder_nice_flor_s_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flor_s_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flor_s_stop, %function
subghz_protocol_encoder_nice_flor_s_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_nice_flor_s_stop, .-subghz_protocol_encoder_nice_flor_s_stop
	.section	.text.subghz_protocol_encoder_nice_flor_s_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flor_s_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flor_s_yield, %function
subghz_protocol_encoder_nice_flor_s_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	cbz	r1, .L3
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbnz	r3, .L4
.L3:
	movs	r3, #0
	strb	r3, [r0, #4]
	mov	r0, r3
	bfi	r0, r3, #30, #2
.L5:
	pop	{r4, pc}
.L4:
	ldr	r2, [r0, #12]
	ldr	r3, [r0, #20]
	ldr	r4, [r0, #16]
	ldr	r3, [r3, r2, lsl #2]
	adds	r2, r2, #1
	cmp	r2, r4
	str	r2, [r0, #12]
	bne	.L6
	ldr	r2, .L11
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	cbnz	r2, .L7
	subs	r1, r1, #1
	str	r1, [r0, #8]
.L7:
	movs	r2, #0
	str	r2, [r0, #12]
.L6:
	mov	r0, r3
	b	.L5
.L12:
	.align	2
.L11:
	.word	subghz_block_generic_global
	.size	subghz_protocol_encoder_nice_flor_s_yield, .-subghz_protocol_encoder_nice_flor_s_yield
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
	.section	.text.subghz_protocol_decoder_nice_flor_s_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flor_s_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_reset, %function
subghz_protocol_decoder_nice_flor_s_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_nice_flor_s_reset, .-subghz_protocol_decoder_nice_flor_s_reset
	.section	.rodata.subghz_protocol_encoder_nice_flor_s_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Nice FloR-S\000"
.LC1:
	.ascii	"Loading rainbow table from %s\000"
.LC2:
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
	mov	r5, r0
	movs	r0, #80
	bl	malloc
	ldr	r3, .L22
	str	r3, [r0]
	ldr	r3, .L22+4
	str	r3, [r0, #24]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_nice_flor_s_rainbow_table_file_name
	mov	r3, r0
	str	r0, [r4, #72]
	cbz	r0, .L18
	ldr	r2, .L22+8
	ldr	r1, .L22+12
	movs	r0, #5
	bl	furi_log_print_format
.L18:
	movs	r3, #1
	str	r3, [r4, #8]
	mov	r3, #2400
	str	r3, [r4, #16]
	mov	r0, #9600
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L23:
	.align	2
.L22:
	.word	subghz_protocol_nice_flor_s
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_encoder_nice_flor_s_alloc, .-subghz_protocol_encoder_nice_flor_s_alloc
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
	mov	r5, r0
	movs	r0, #96
	bl	malloc
	ldr	r3, .L29
	str	r3, [r0]
	ldr	r3, .L29+4
	str	r3, [r0, #40]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_nice_flor_s_rainbow_table_file_name
	mov	r3, r0
	str	r0, [r4, #88]
	cbz	r0, .L24
	ldr	r2, .L29+8
	ldr	r1, .L29+12
	movs	r0, #5
	bl	furi_log_print_format
.L24:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L30:
	.align	2
.L29:
	.word	subghz_protocol_nice_flor_s
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_decoder_nice_flor_s_alloc, .-subghz_protocol_decoder_nice_flor_s_alloc
	.section	.text.subghz_protocol_encoder_nice_flor_s_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flor_s_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flor_s_free, %function
subghz_protocol_encoder_nice_flor_s_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_nice_flor_s_free, .-subghz_protocol_encoder_nice_flor_s_free
	.section	.text.subghz_protocol_decoder_nice_flor_s_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flor_s_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_free, %function
subghz_protocol_decoder_nice_flor_s_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_nice_flor_s_free, .-subghz_protocol_decoder_nice_flor_s_free
	.section	.rodata.subghz_protocol_decoder_nice_flor_s_deserialize.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Wrong number of bits in key\000"
.LC4:
	.ascii	"Rewind error\000"
.LC5:
	.ascii	"Data\000"
.LC6:
	.ascii	"Missing Data\000"
.LC7:
	.ascii	"CounterMode\000"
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
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	mov	r4, r0
	cbnz	r0, .L33
	ldrh	r3, [r6, #68]
	cmp	r3, #52
	beq	.L35
	cmp	r3, #72
	beq	.L36
	ldr	r2, .L48
	ldr	r1, .L48+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #10
.L33:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L36:
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L37
	ldr	r2, .L48+8
.L47:
	ldr	r1, .L48+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
	b	.L33
.L37:
	ldr	r1, .L48+12
	str	r4, [sp, #4]
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbnz	r0, .L39
	ldr	r2, .L48+16
	b	.L47
.L39:
	ldr	r3, [sp, #4]
	strd	r3, r4, [r6, #56]
.L35:
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L40
	ldr	r2, .L48+8
	ldr	r1, .L48+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L33
.L40:
	ldr	r1, .L48+20
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L41
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
.L41:
	ldr	r3, .L48+24
	strb	r0, [r3]
	b	.L33
.L49:
	.align	2
.L48:
	.word	.LC3
	.word	.LC2
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	nice_flors_counter_mode
	.size	subghz_protocol_decoder_nice_flor_s_deserialize, .-subghz_protocol_decoder_nice_flor_s_deserialize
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
	beq	.L56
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
	beq	.L57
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
.L54:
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
	bne	.L53
	ldrd	r3, r2, [sp]
.L52:
	uxth	r4, r3
	lsrs	r3, r3, #16
	orr	r3, r3, r2, lsl #16
	bic	r3, r3, #-268435456
	ubfx	r2, r2, #16, #4
.L51:
	str	r4, [r5, #32]
	str	r3, [r5, #24]
	strb	r2, [r5, #30]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L55
	ldrb	r0, [r5, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L55:
	movs	r0, #4
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	subghz_custom_btn_set_max
.L53:
	ldrb	r3, [sp, #1]	@ zero_extendqisi2
	strb	r3, [sp]
	movs	r4, #1
	b	.L54
.L57:
	mov	r2, r0
	b	.L52
.L56:
	mov	r3, r1
	mov	r2, r1
	b	.L51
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
.L62:
	mov	r1, r6
	mov	r0, r4
	bl	subghz_protocol_blocks_get_bit_array
	cbz	r0, .L66
	eor	r3, r5, #1
.L60:
	lsls	r0, r3, #31
	lsr	r5, r5, #1
	it	mi
	eormi	r5, r5, #151
	add	r6, r6, #1
	it	mi
	uxtbmi	r5, r5
	cmp	r6, #68
	bne	.L62
	movs	r2, #0
	mov	r3, r2
.L64:
	asr	r1, r5, r2
	lsls	r3, r3, #1
	lsls	r1, r1, #31
	uxtb	r3, r3
	add	r2, r2, #1
	it	mi
	orrmi	r3, r3, #1
	cmp	r2, #8
	bne	.L64
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	orr	r2, r2, r3, lsr #4
	lsls	r3, r3, #4
	strb	r2, [r4, #8]
	strb	r3, [r4, #9]
	pop	{r4, r5, r6, pc}
.L66:
	mov	r3, r5
	b	.L60
	.size	subghz_protocol_nice_one_get_data, .-subghz_protocol_nice_one_get_data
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
	bhi	.L75
	tbb	[pc, r3]
.L78:
	.byte	(.L82-.L78)/2
	.byte	(.L81-.L78)/2
	.byte	(.L80-.L78)/2
	.byte	(.L79-.L78)/2
	.byte	(.L77-.L78)/2
	.p2align 1
.L82:
	cmp	r1, #0
	bne	.L75
	movw	r3, #18999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #18944
	subhi	r2, r2, #18944
	addls	r2, r2, #56
	subhi	r2, r2, #56
	movw	r3, #11399
	cmp	r2, r3
	bhi	.L75
	movs	r3, #1
.L128:
	str	r3, [r4, #16]
	b	.L75
.L81:
	cbz	r1, .L87
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #900
	bcs	.L87
	movs	r3, #2
	b	.L128
.L87:
	movs	r3, #0
	b	.L128
.L80:
	cmp	r1, #0
	bne	.L87
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #900
	bcs	.L87
	movs	r3, #3
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L75:
	pop	{r4, r6, r7, pc}
.L79:
	cmp	r1, #0
	beq	.L75
	movw	r3, #1499
	cmp	r2, r3
	itte	ls
	rsbls	r3, r2, #1496
	addls	r3, r3, #4
	subwhi	r3, r2, #1500
	cmp	r3, #300
	bcs	.L94
	movs	r3, #0
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #52
	beq	.L95
	cmp	r3, #72
	bne	.L75
.L95:
	ldrd	r0, [r4, #56]
	ldrd	r6, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	strd	r6, [r4, #56]
	strd	r0, [r4, #24]
	cmp	r3, #0
	beq	.L75
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, r6, r7, lr}
	bx	r3	@ indirect register sibling call
.L94:
	str	r2, [r4, #20]
	movs	r3, #4
	b	.L128
.L77:
	cmp	r1, #0
	bne	.L112
	ldr	r3, [r4, #20]
	cmp	r3, #500
	bcs	.L97
	rsb	r3, r3, #500
	cmp	r3, #300
	bcc	.L98
.L96:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	str	r1, [r4, #16]
	cmp	r3, #52
	bne	.L75
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #56]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	b	.L75
.L97:
	sub	r0, r3, #500
	cmp	r0, #300
	bcs	.L99
	cmp	r2, #1000
	bcs	.L100
	rsb	r1, r2, #1000
	cmp	r1, #300
	bcs	.L102
.L101:
	movs	r1, #0
.L127:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r1, #3
	b	.L96
.L98:
	cmp	r2, #1000
	bcs	.L100
	rsb	r2, r2, #1000
.L126:
	cmp	r2, #300
	bcs	.L96
	b	.L101
.L100:
	sub	r2, r2, #1000
	b	.L126
.L99:
	cmp	r3, #1000
	bcs	.L105
.L102:
	rsb	r3, r3, #1000
.L106:
	cmp	r3, #300
	bcs	.L112
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #300
	bcs	.L112
	movs	r1, #1
	b	.L127
.L105:
	sub	r3, r3, #1000
	b	.L106
.L112:
	movs	r1, #0
	b	.L96
	.size	subghz_protocol_decoder_nice_flor_s_feed, .-subghz_protocol_decoder_nice_flor_s_feed
	.section	.text.subghz_protocol_decoder_nice_flor_s_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flor_s_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flor_s_get_hash_data, %function
subghz_protocol_decoder_nice_flor_s_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_nice_flor_s_get_hash_data, .-subghz_protocol_decoder_nice_flor_s_get_hash_data
	.section	.rodata.subghz_protocol_decoder_nice_flor_s_serialize.str1.1,"aMS",%progbits,1
.LC8:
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
	bne	.L130
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L132
	ldr	r2, .L136
.L135:
	ldr	r1, .L136+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L130:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L132:
	cmp	r4, #0
	bne	.L130
	ldr	r1, .L136+8
	movs	r3, #1
	add	r2, r5, #56
	mov	r0, r6
	bl	flipper_format_insert_or_update_uint32
	cmp	r0, #0
	bne	.L130
	ldr	r2, .L136+12
	b	.L135
.L137:
	.align	2
.L136:
	.word	.LC4
	.word	.LC2
	.word	.LC5
	.word	.LC8
	.size	subghz_protocol_decoder_nice_flor_s_serialize, .-subghz_protocol_decoder_nice_flor_s_serialize
	.section	.rodata.subghz_protocol_decoder_nice_flor_s_get_string.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Nice One\000"
.LC10:
	.ascii	"%s %dbit\015\012Key:%013llX%llX\015\012Sn:%05lX\015"
	.ascii	"\012Cnt:%04lX Btn:%02X\015\012\000"
.LC11:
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
	ldr	r3, .L141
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
	bne	.L139
	strd	r2, r1, [sp, #20]
	str	r0, [sp, #16]
	ldrd	r0, [r4, #56]
	ldr	r2, .L141+4
	strd	r0, [sp, #8]
	strd	r6, [sp]
	ldr	r1, .L141+8
	mov	r0, r5
	bl	furi_string_cat_printf
.L138:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L139:
	strd	r2, r1, [sp, #12]
	strd	r6, [sp]
	str	r0, [sp, #8]
	ldr	r2, [r4, #40]
	ldr	r1, .L141+12
	mov	r0, r5
	bl	furi_string_cat_printf
	b	.L138
.L142:
	.align	2
.L141:
	.word	subghz_block_generic_global
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.size	subghz_protocol_decoder_nice_flor_s_get_string, .-subghz_protocol_decoder_nice_flor_s_get_string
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
	beq	.L144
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
	beq	.L144
	movs	r4, #2
.L147:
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
	bne	.L145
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
.L143:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, pc}
.L145:
	strb	r3, [sp]
	strb	r1, [sp, #1]
	movs	r4, #1
	b	.L147
.L144:
	movs	r0, #0
	movs	r1, #0
	b	.L143
	.size	subghz_protocol_nice_flor_s_encrypt, .-subghz_protocol_nice_flor_s_encrypt
	.section	.rodata.subghz_protocol_encoder_nice_flor_s_deserialize.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"Deserialize error\000"
.LC13:
	.ascii	"Repeat\000"
.LC14:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC15:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC16:
	.ascii	"Key\000"
.LC17:
	.ascii	"Unable to update Key\000"
.LC18:
	.ascii	"Unable to update Data\000"
	.section	.text.subghz_protocol_encoder_nice_flor_s_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flor_s_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flor_s_deserialize, %function
subghz_protocol_encoder_nice_flor_s_deserialize:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r8, r0, #24
	sub	sp, sp, #44
	mov	r4, r0
	mov	r0, r8
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	str	r0, [sp, #4]
	cbz	r0, .L155
	ldr	r2, .L239
.L237:
	ldr	r1, .L239+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r3, #-1
	str	r3, [sp, #4]
.L154:
	ldr	r0, [sp, #4]
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L155:
	ldr	r1, .L239+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L157
.L238:
	ldr	r2, .L239+12
	b	.L237
.L157:
	ldr	r1, .L239+16
	movs	r3, #1
	add	r2, sp, #20
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbz	r0, .L201
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
.L158:
	ldr	r6, .L239+20
	ldr	r1, [r4, #72]
	strb	r3, [r6]
	mov	r0, r8
	bl	subghz_protocol_nice_flor_s_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r8, [r4, #72]
	strb	r3, [sp, #24]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L159
	ldrb	r0, [sp, #24]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L159:
	bl	subghz_custom_btn_get
	mov	r9, r0
	bl	subghz_custom_btn_get_original
	cmp	r9, #0
	beq	.L160
	add	r3, r9, #-1
	cmp	r3, #3
	bhi	.L160
	tbb	[pc, r3]
.L162:
	.byte	(.L165-.L162)/2
	.byte	(.L164-.L162)/2
	.byte	(.L163-.L162)/2
	.byte	(.L161-.L162)/2
	.p2align 1
.L201:
	ldr	r3, [sp, #4]
	b	.L158
.L165:
	cmp	r0, #4
	bhi	.L166
	cmp	r0, #1
	bhi	.L205
	beq	.L203
.L160:
	strb	r0, [sp, #24]
	add	r0, sp, #24
	bl	subghz_block_generic_global_button_override_get
	ldr	r9, .L239+40
	cbz	r0, .L172
	movs	r3, #1
	strb	r3, [r9]
	ldr	r2, .L239+24
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldr	r1, .L239+4
	movs	r0, #5
	bl	furi_log_print_format
.L172:
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	add	r3, r3, #656
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L173
	ldr	r2, .L239+28
	ldr	r1, .L239+4
	movs	r0, #2
	bl	furi_log_print_format
.L174:
	ldr	r3, .L239+32
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	cbz	r3, .L175
	movs	r3, #1
	strb	r3, [r9]
.L175:
	ldrb	r2, [r6]	@ zero_extendqisi2
	cbz	r2, .L176
	ldrb	r3, [r9]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L177
.L176:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L239+36
	cmp	r0, r3
	bne	.L178
	ldrb	r3, [r9]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L179
.L178:
	movs	r3, #0
	add	r0, r4, #56
	strb	r3, [r9]
	bl	subghz_block_generic_global_counter_override_get
	cmp	r0, #0
	bne	.L180
	ldr	r6, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r6
	cmp	r0, #65536
	bcc	.L181
.L182:
	movs	r3, #0
.L236:
	str	r3, [r4, #56]
	b	.L180
.L166:
	cmp	r0, #8
	it	eq
	moveq	r0, r9
	b	.L160
.L164:
	cmp	r0, #4
	beq	.L205
	bhi	.L167
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #2
	it	ls
	movls	r0, #4
	b	.L160
.L167:
	cmp	r0, #8
	it	eq
	moveq	r0, #4
	b	.L160
.L163:
	cmp	r0, #4
	bhi	.L168
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	lsls	r0, r0, #3
	b	.L160
.L168:
	cmp	r0, #8
	it	eq
	moveq	r0, #2
	b	.L160
.L161:
	subs	r3, r0, #1
	cmp	r3, #7
	bhi	.L160
	adr	r2, .L170
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L170:
	.word	.L208+1
	.word	.L208+1
	.word	.L203+1
	.word	.L208+1
	.word	.L160+1
	.word	.L160+1
	.word	.L160+1
	.word	.L208+1
	.p2align 1
.L203:
	movs	r0, #2
	b	.L160
.L205:
	mov	r0, r9
	b	.L160
.L208:
	movs	r0, #3
	b	.L160
.L173:
	str	r2, [r4, #16]
	b	.L174
.L181:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L236
.L179:
	ldr	r3, [r4, #56]
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L182
	cbz	r3, .L183
	movw	r1, #65534
	cmp	r3, r1
	beq	.L183
.L185:
	movw	r3, #65534
	b	.L236
.L240:
	.align	2
.L239:
	.word	.LC12
	.word	.LC2
	.word	.LC13
	.word	.LC4
	.word	.LC7
	.word	nice_flors_counter_mode
	.word	.LC14
	.word	.LC15
	.word	subghz_block_generic_global
	.word	-2147483647
	.word	bypass
.L183:
	str	r2, [r4, #56]
.L180:
	ldr	r1, [r4, #48]
	ldr	r0, [r4, #56]
	ldr	fp, .L241+32
	orr	r0, r0, r1, lsl #16
	mov	r2, r8
	lsrs	r1, r1, #16
	bl	subghz_protocol_nice_flor_s_encrypt
	strd	r0, r1, [sp, #8]
	movs	r6, #0
.L193:
	ldrb	r1, [sp, #24]	@ zero_extendqisi2
	ldrb	r2, [fp], #8	@ zero_extendqisi2
	ldr	r0, .L241
	ldr	r7, .L241+4
	eor	r3, r1, r2
	eor	r3, r3, #15
	orr	r3, r3, r1, lsl #4
	ldr	r1, [sp, #12]
	uxtb	r3, r3
	orr	r3, r1, r3, lsl #12
	ldr	r1, [sp, #8]
	strd	r1, r3, [r4, #32]
	ldr	r1, [r4, #20]
	str	r0, [r1, r6, lsl #2]
	add	r0, r1, r6, lsl #2
	lsl	r8, r6, #2
	str	r7, [r0, #4]
	add	r7, r7, #-1073741824
	str	r7, [r0, #8]
	add	r0, r8, #12
	add	r1, r1, r0
	movs	r0, #51
.L188:
	ldr	r7, [sp, #8]
	rsb	r9, r0, #32
	sub	lr, r0, #32
	lsr	ip, r7, r0
	lsl	r9, r3, r9
	lsr	lr, r3, lr
	orr	ip, ip, r9
	orr	ip, ip, lr
	tst	ip, #1
	add	r10, r1, #4
	ittee	eq
	moveq	lr, #500
	moveq	ip, #1000
	movne	lr, #1000
	movne	ip, #500
	orr	lr, lr, #-2147483648
	orr	ip, ip, #1073741824
	subs	r0, r0, #1
	str	lr, [r1], #8
	str	ip, [r10]
	bcs	.L188
	ldrh	r0, [r4, #52]
	cmp	r0, #72
	add	r1, r6, #107
	bne	.L189
	movs	r1, #0
	add	lr, sp, #28
	strd	r1, r1, [sp, #28]
	strh	r1, [sp, #36]	@ movhi
	mov	r0, lr
	movs	r1, #48
.L190:
	ldr	r7, [sp, #8]
	rsb	r10, r1, #32
	sub	r9, r1, #32
	lsr	ip, r7, r1
	lsl	r10, r3, r10
	orr	ip, ip, r10
	lsr	r9, r3, r9
	subs	r1, r1, #8
	orr	ip, ip, r9
	cmn	r1, #8
	strb	ip, [lr], #1
	bne	.L190
	mov	r1, r2
	bl	subghz_protocol_nice_one_get_data
	ldrb	r3, [sp, #35]	@ zero_extendqisi2
	ldrb	r2, [sp, #36]	@ zero_extendqisi2
	ldr	r9, [r4, #20]
	lsls	r3, r3, #8
	adds	r3, r3, r2
	ldrb	r2, [sp, #37]	@ zero_extendqisi2
	ite	cs
	movcs	r1, #1
	movcc	r1, #0
	lsls	r3, r3, #8
	adds	r3, r3, r2
	lsl	r1, r1, #8
	adc	r1, r1, #0
	strd	r3, r1, [r4, #40]
	add	r2, r8, #428
	movs	r0, #23
.L192:
	rsb	r8, r0, #32
	sub	lr, r0, #32
	lsr	ip, r3, r0
	lsl	r8, r1, r8
	lsr	lr, r1, lr
	orr	ip, ip, r8
	orr	ip, ip, lr
	tst	ip, #1
	add	r7, r9, r2
	add	r10, r2, #4
	ittee	eq
	moveq	lr, #500
	moveq	ip, #1000
	movne	lr, #1000
	movne	ip, #500
	subs	r0, r0, #1
	orr	lr, lr, #-2147483648
	orr	ip, ip, #1073741824
	cmp	r0, #3
	str	lr, [r7]
	add	r2, r2, #8
	str	ip, [r9, r10]
	bne	.L192
	add	r1, r6, #147
.L189:
	ldr	r3, [r4, #20]
	ldr	r2, .L241+4
	str	r2, [r3, r1, lsl #2]
	ldr	r3, .L241+8
	cmp	r3, fp
	add	r6, r1, #1
	bne	.L193
	str	r6, [r4, #16]
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L238
	movs	r3, #0
	strd	r3, r3, [sp, #28]
	ldrd	lr, ip, [r4, #32]
	add	r6, sp, #36
.L195:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, lr, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r6, #-1]!
	bne	.L195
	ldr	r1, .L241+12
	movs	r3, #8
	add	r2, sp, #28
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L196
	ldr	r2, .L241+16
	b	.L237
.L177:
	cmp	r2, #1
	ldr	r3, [r4, #56]
	bne	.L184
	movw	r2, #65534
	cmp	r3, r2
	bne	.L185
.L186:
	movs	r3, #1
	b	.L236
.L184:
	cmp	r3, #0
	bne	.L182
	b	.L186
.L196:
	ldrh	r3, [r4, #52]
	cmp	r3, #72
	bne	.L197
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L238
	ldr	r3, [r4, #40]
	ldr	r1, .L241+20
	ubfx	r3, r3, #4, #20
	str	r3, [sp, #24]
	add	r2, sp, #24
	movs	r3, #1
	mov	r0, r5
	bl	flipper_format_update_uint32
	cbnz	r0, .L197
	ldr	r2, .L241+24
	ldr	r1, .L241+28
	movs	r0, #2
	bl	furi_log_print_format
.L197:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L154
.L242:
	.align	2
.L241:
	.word	1073760324
	.word	-2147482148
	.word	loops.0+128
	.word	.LC16
	.word	.LC17
	.word	.LC5
	.word	.LC18
	.word	.LC2
	.word	loops.0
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
	bne	.L245
	strd	r6, r6, [sp, #4]
	add	r3, sp, #4
	strh	r6, [sp, #12]	@ movhi
	movs	r2, #48
	mov	r0, r3
.L246:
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
	bne	.L246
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
.L245:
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
	.section	.rodata.loops.0,"a"
	.align	3
	.type	loops.0, %object
	.size	loops.0, 128
loops.0:
	.word	0
	.word	0
	.word	1
	.word	0
	.word	2
	.word	0
	.word	3
	.word	0
	.word	4
	.word	0
	.word	5
	.word	0
	.word	6
	.word	0
	.word	7
	.word	0
	.word	8
	.word	0
	.word	9
	.word	0
	.word	10
	.word	0
	.word	11
	.word	0
	.word	12
	.word	0
	.word	13
	.word	0
	.word	14
	.word	0
	.word	15
	.word	0
	.global	subghz_protocol_nice_flor_s
	.section	.rodata.subghz_protocol_nice_flor_s,"a"
	.align	2
	.type	subghz_protocol_nice_flor_s, %object
	.size	subghz_protocol_nice_flor_s, 20
subghz_protocol_nice_flor_s:
	.word	.LC0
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
