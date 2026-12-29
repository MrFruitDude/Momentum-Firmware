@ Main firmware build of lib/subghz/protocols/phoenix_v2.c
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
	.file	"phoenix_v2.c"
	.text
	.section	.text.subghz_protocol_phoenix_v2_encrypt_counter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_phoenix_v2_encrypt_counter, %function
subghz_protocol_phoenix_v2_encrypt_counter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	lsrs	r3, r2, #8
	lsrs	r6, r0, #24
	uxtb	r2, r2
	ubfx	r0, r0, #16, #8
	movs	r1, #16
.L16:
	lsls	r5, r3, #24
	and	r4, r3, #128
	itt	pl
	eorpl	r3, r3, r0
	eorpl	r2, r2, r6
	lsls	r3, r3, #1
	and	r5, r2, #1
	uxtb	r3, r3
	subs	r1, r1, #1
	orr	r3, r3, r5
	orr	r2, r4, r2, lsr #1
	bne	.L16
	orr	r0, r3, r2, lsl #8
	uxth	r0, r0
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_phoenix_v2_encrypt_counter, .-subghz_protocol_phoenix_v2_encrypt_counter
	.section	.text.subghz_protocol_encoder_phoenix_v2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_phoenix_v2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_phoenix_v2_alloc, %function
subghz_protocol_encoder_phoenix_v2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L19
	movs	r3, #3
	movs	r2, #128
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L20:
	.align	2
.L19:
	.word	subghz_protocol_phoenix_v2
	.size	subghz_protocol_encoder_phoenix_v2_alloc, .-subghz_protocol_encoder_phoenix_v2_alloc
	.section	.text.subghz_protocol_phoenix_v2_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_phoenix_v2_check_remote_controller, %function
subghz_protocol_phoenix_v2_check_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r2, [r0, #28]
	adds	r2, r2, #4
	push	{r3, r4, r5, r6, r7, lr}
	uxtb	r2, r2
	mov	r4, r0
	ldrd	r0, [r0, #8]
	bl	subghz_protocol_blocks_reverse_key
	movs	r6, #16
	str	r0, [r4, #24]
	lsr	ip, r0, #24
	ubfx	r3, r1, #16, #8
	ubfx	r2, r1, #8, #8
	ubfx	r0, r0, #16, #8
.L26:
	bic	r7, r3, #127
	and	r5, r2, #1
	orr	r2, r7, r2, lsr #1
	lsls	r7, r3, #1
	uxtb	r7, r7
	lsls	r3, r3, #24
	orr	r5, r5, r7
	ittte	pl
	eorpl	r2, r2, r0
	eorpl	r3, ip, r5
	andpl	r2, r2, #127
	movmi	r3, r5
	subs	r6, r6, #1
	bne	.L26
	orr	r3, r3, r2, lsl #8
	and	r1, r1, #15
	str	r3, [r4, #32]
	strb	r1, [r4, #30]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L27
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L27:
	pop	{r3, r4, r5, r6, r7, lr}
	movs	r0, #4
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_phoenix_v2_check_remote_controller, .-subghz_protocol_phoenix_v2_check_remote_controller
	.section	.text.subghz_protocol_decoder_phoenix_v2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_alloc, %function
subghz_protocol_decoder_phoenix_v2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L31
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L32:
	.align	2
.L31:
	.word	subghz_protocol_phoenix_v2
	.size	subghz_protocol_decoder_phoenix_v2_alloc, .-subghz_protocol_decoder_phoenix_v2_alloc
	.section	.text.subghz_protocol_decoder_phoenix_v2_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_feed, %function
subghz_protocol_decoder_phoenix_v2_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L33
	tbb	[pc, r3]
.L36:
	.byte	(.L39-.L36)/2
	.byte	(.L38-.L36)/2
	.byte	(.L37-.L36)/2
	.byte	(.L35-.L36)/2
	.p2align 1
.L39:
	cbnz	r1, .L33
	movw	r3, #25619
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #25600
	subhi	r2, r2, #25600
	addls	r2, r2, #20
	subhi	r2, r2, #20
	movw	r3, #2999
	cmp	r2, r3
	bhi	.L33
	movs	r3, #1
.L74:
	str	r3, [r4, #16]
	b	.L33
.L38:
	cmp	r1, #0
	beq	.L42
	movw	r3, #2561
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #2560
	addls	r2, r2, #2
	subwhi	r2, r2, #2562
	cmp	r2, #400
	bcs	.L42
	movs	r3, #2
	str	r3, [r4, #16]
.L47:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L33:
	pop	{r4, pc}
.L37:
	cmp	r1, #0
	bne	.L33
	movw	r3, #4369
	cmp	r2, r3
	bls	.L45
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #52
	bne	.L47
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L47
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L47
.L45:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L74
.L35:
	cbz	r1, .L42
	ldr	r3, [r4, #20]
	cmp	r3, #426
	bhi	.L49
	rsb	r3, r3, #426
	adds	r3, r3, #1
	cmp	r3, #99
	bls	.L75
.L42:
	movs	r3, #0
	b	.L74
.L49:
	mvn	ip, #426
	add	r1, r3, ip
	cmp	r1, #99
	bhi	.L51
.L75:
	cmp	r2, #852
	itete	ls
	rsbls	r2, r2, #852
	mvnhi	r0, #852
	addls	r2, r2, #1
	addhi	r2, r2, r0
	cmp	r2, #300
	bcs	.L42
	movs	r1, #1
.L73:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L74
.L51:
	cmp	r3, #852
	itete	ls
	rsbls	r3, r3, #852
	mvnhi	r1, #852
	addls	r3, r3, #1
	addhi	r3, r3, r1
	cmp	r3, #300
	bcs	.L42
	cmp	r2, #426
	itete	ls
	rsbls	r2, r2, #426
	mvnhi	r3, #426
	addls	r2, r2, #1
	addhi	r2, r2, r3
	cmp	r2, #99
	bhi	.L42
	movs	r1, #0
	b	.L73
	.size	subghz_protocol_decoder_phoenix_v2_feed, .-subghz_protocol_decoder_phoenix_v2_feed
	.section	.text.subghz_protocol_decoder_phoenix_v2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_deserialize, %function
subghz_protocol_decoder_phoenix_v2_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #52
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	ldr	r1, .L80
	mov	r4, r0
	mov	r0, r5
	bl	subghz_block_read_counter_mode
	cmp	r0, #0
	ite	ne
	movne	r0, r4
	moveq	r0, #-1
	pop	{r3, r4, r5, pc}
.L81:
	.align	2
.L80:
	.word	v2_phoenix_counter_mode
	.size	subghz_protocol_decoder_phoenix_v2_deserialize, .-subghz_protocol_decoder_phoenix_v2_deserialize
	.section	.rodata.subghz_protocol_decoder_phoenix_v2_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"V2 Phoenix %dbit\015\012Key:%05lX%08lX\015\012Sn:0x"
	.ascii	"%07lX \015\012Cnt:%04lX\015\012Btn:%X\015\012\000"
	.section	.text.subghz_protocol_decoder_phoenix_v2_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_phoenix_v2_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_phoenix_v2_get_string, %function
subghz_protocol_decoder_phoenix_v2_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_phoenix_v2_check_remote_controller
	ldr	r3, .L83
	ldrb	r1, [r4, #70]	@ zero_extendqisi2
	strb	r1, [r3, #11]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	ldr	r2, [r4, #72]
	str	r2, [r3]
	mov	r0, #260
	strh	r0, [r3, #14]	@ movhi
	ldr	r3, [r4, #48]
	strd	r2, r1, [sp, #8]
	ldr	r2, [r4, #64]
	ldr	r1, .L83+4
	strd	r3, r2, [sp]
	mov	r0, r5
	ldr	r3, [r4, #52]
	ldrh	r2, [r4, #68]
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L84:
	.align	2
.L83:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_phoenix_v2_get_string, .-subghz_protocol_decoder_phoenix_v2_get_string
	.section	.rodata.subghz_protocol_encoder_phoenix_v2_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC2:
	.ascii	"SubGhzProtocolPhoenixV2\000"
	.section	.text.subghz_protocol_encoder_phoenix_v2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_phoenix_v2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_phoenix_v2_deserialize, %function
subghz_protocol_encoder_phoenix_v2_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movs	r2, #52
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cmp	r0, #0
	bne	.L85
	ldr	r1, .L132
	mov	r0, r6
	bl	subghz_block_read_counter_mode
	cmp	r0, #0
	beq	.L85
	add	r0, r4, #24
	bl	subghz_protocol_phoenix_v2_check_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #7]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L88
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L88:
	bl	subghz_custom_btn_get
	mov	r7, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r7, .L89
	subs	r2, r7, #1
	cmp	r2, #3
	bhi	.L89
	tbb	[pc, r2]
.L91:
	.byte	(.L94-.L91)/2
	.byte	(.L93-.L91)/2
	.byte	(.L92-.L91)/2
	.byte	(.L90-.L91)/2
	.p2align 1
.L94:
	cmp	r0, #4
	bhi	.L95
	cmp	r0, #1
	bhi	.L110
	ite	eq
	moveq	r3, #1
	movne	r3, #0
	lsls	r3, r3, #1
.L89:
	add	r0, sp, #7
	strb	r3, [sp, #7]
	bl	subghz_block_generic_global_button_override_get
	ldr	r7, .L132+4
	cbz	r0, .L101
	movs	r3, #1
	strb	r3, [r7]
	ldr	r2, .L132+8
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r1, .L132+12
	movs	r0, #5
	bl	furi_log_print_format
.L101:
	ldr	r3, .L132+16
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	cbz	r3, .L102
	movs	r3, #1
	strb	r3, [r7]
.L102:
	ldr	r3, .L132
	ldrb	r2, [r3]	@ zero_extendqisi2
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbz	r2, .L103
	cmp	r3, #0
	beq	.L104
.L103:
	movw	r2, #65535
	movs	r1, #0
	add	r0, r4, #56
	bl	subghz_block_counter_next
	movs	r3, #0
	strb	r3, [r7]
.L105:
	ldrh	r2, [r4, #52]
	adds	r2, r2, #4
	uxtb	r2, r2
	ldrd	r0, [r4, #32]
	bl	subghz_protocol_blocks_reverse_key
	ldrh	r2, [r4, #56]
	bl	subghz_protocol_phoenix_v2_encrypt_counter
	ldrh	r2, [r4, #52]
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	mov	r1, r0
	adds	r2, r2, #4
	uxtb	r2, r2
	ldr	r0, [r4, #48]
	orr	r1, r3, r1, lsl #8
	bl	subghz_protocol_blocks_reverse_key
	movs	r2, #1
	strd	r0, [r4, #32]
	ldr	r1, .L132+20
	mov	r0, r4
	bl	subghz_block_encoder_upload
	cmp	r0, #0
	beq	.L114
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_save
.L85:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L95:
	cmp	r0, #8
	it	eq
	moveq	r3, r7
	b	.L89
.L93:
	cmp	r0, #4
	beq	.L110
	bhi	.L96
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #2
	ite	hi
	movhi	r3, #0
	movls	r3, #1
	lsls	r3, r3, #2
	b	.L89
.L96:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L89
.L92:
	cmp	r0, #4
	bhi	.L97
	subs	r3, r0, #0
	it	ne
	movne	r3, #1
	lsls	r3, r3, #3
	b	.L89
.L97:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L89
.L90:
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L89
	adr	r1, .L99
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L99:
	.word	.L113+1
	.word	.L113+1
	.word	.L100+1
	.word	.L113+1
	.word	.L89+1
	.word	.L89+1
	.word	.L89+1
	.word	.L113+1
	.p2align 1
.L100:
	movs	r3, #2
	b	.L89
.L110:
	mov	r3, r7
	b	.L89
.L113:
	movs	r3, #3
	b	.L89
.L104:
	cmp	r2, #1
	bne	.L106
	movw	r2, #65535
	mov	r1, r3
	add	r0, r4, #56
	bl	subghz_block_counter_jump
	b	.L105
.L106:
	ldr	r2, [r4, #56]
	cmp	r2, #3
	itet	ls
	addls	r2, r2, #1
	strhi	r3, [r4, #56]
	strls	r2, [r4, #56]
	b	.L105
.L114:
	mvn	r5, #11
	b	.L85
.L133:
	.align	2
.L132:
	.word	v2_phoenix_counter_mode
	.word	bypass
	.word	.LC1
	.word	.LC2
	.word	subghz_block_generic_global
	.word	subghz_protocol_phoenix_v2_pwm
	.size	subghz_protocol_encoder_phoenix_v2_deserialize, .-subghz_protocol_encoder_phoenix_v2_deserialize
	.section	.text.subghz_protocol_phoenix_v2_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_phoenix_v2_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_phoenix_v2_create_data, %function
subghz_protocol_phoenix_v2_create_data:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r2, r3
	movs	r3, #1
	mov	r6, r1
	strb	r3, [r0, #54]
	lsls	r1, r2, #8
	movs	r3, #52
	strh	r3, [r0, #52]	@ movhi
	mov	r4, r0
	str	r5, [r0, #48]
	str	r2, [r0, #56]
	orr	r1, r1, #1
	mov	r0, r5
	bl	subghz_protocol_phoenix_v2_encrypt_counter
	lsls	r1, r0, #8
	movs	r2, #56
	mov	r0, r5
	orr	r1, r1, #1
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r1, r1, #0, #20
	strd	r0, r1, [r4, #32]
	ldr	r2, [sp, #16]
	mov	r1, r6
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_phoenix_v2_create_data, .-subghz_protocol_phoenix_v2_create_data
	.section	.rodata.subghz_protocol_phoenix_v2_pwm,"a"
	.align	1
	.type	subghz_protocol_phoenix_v2_pwm, %object
	.size	subghz_protocol_phoenix_v2_pwm, 26
subghz_protocol_phoenix_v2_pwm:
	.short	853
	.short	427
	.short	427
	.short	853
	.space	2
	.space	1
	.byte	2
	.space	6
	.short	25620
	.short	2562
	.space	4
	.section	.bss.v2_phoenix_counter_mode,"aw",%nobits
	.type	v2_phoenix_counter_mode, %object
	.size	v2_phoenix_counter_mode, 1
v2_phoenix_counter_mode:
	.space	1
	.global	subghz_protocol_phoenix_v2
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Phoenix_V2\000"
	.section	.rodata.subghz_protocol_phoenix_v2,"a"
	.align	2
	.type	subghz_protocol_phoenix_v2, %object
	.size	subghz_protocol_phoenix_v2, 20
subghz_protocol_phoenix_v2:
	.word	.LC3
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_phoenix_v2_encoder
	.word	subghz_protocol_phoenix_v2_decoder
	.space	4
	.global	subghz_protocol_phoenix_v2_encoder
	.section	.rodata.subghz_protocol_phoenix_v2_encoder,"a"
	.align	2
	.type	subghz_protocol_phoenix_v2_encoder, %object
	.size	subghz_protocol_phoenix_v2_encoder, 20
subghz_protocol_phoenix_v2_encoder:
	.word	subghz_protocol_encoder_phoenix_v2_alloc
	.word	subghz_protocol_encoder_phoenix_v2_free
	.word	subghz_protocol_encoder_phoenix_v2_deserialize
	.word	subghz_protocol_encoder_phoenix_v2_stop
	.word	subghz_protocol_encoder_phoenix_v2_yield
	.global	subghz_protocol_phoenix_v2_decoder
	.section	.rodata.subghz_protocol_phoenix_v2_decoder,"a"
	.align	2
	.type	subghz_protocol_phoenix_v2_decoder, %object
	.size	subghz_protocol_phoenix_v2_decoder, 40
subghz_protocol_phoenix_v2_decoder:
	.word	subghz_protocol_decoder_phoenix_v2_alloc
	.word	subghz_protocol_decoder_phoenix_v2_free
	.word	subghz_protocol_decoder_phoenix_v2_feed
	.word	subghz_protocol_decoder_phoenix_v2_reset
	.word	0
	.word	subghz_protocol_decoder_phoenix_v2_get_string
	.word	subghz_protocol_decoder_phoenix_v2_serialize
	.word	subghz_protocol_decoder_phoenix_v2_deserialize
	.word	subghz_protocol_decoder_phoenix_v2_get_hash_data
	.word	0
	.section	.bss.bypass,"aw",%nobits
	.type	bypass, %object
	.size	bypass, 1
bypass:
	.space	1
