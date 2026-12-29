@ Main firmware build of lib/subghz/protocols/princeton.c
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
	.file	"princeton.c"
	.text
	.section	.text.subghz_protocol_encoder_princeton_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_princeton_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_princeton_alloc, %function
subghz_protocol_encoder_princeton_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #52
	movs	r1, #80
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_princeton
	.size	subghz_protocol_encoder_princeton_alloc, .-subghz_protocol_encoder_princeton_alloc
	.section	.text.subghz_protocol_princeton_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_princeton_check_remote_controller, %function
subghz_protocol_princeton_check_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r2, [r0, #8]
	push	{r4, lr}
	mov	r4, r0
	and	r0, r3, #255
	cmp	r0, #48
	uxtb	r1, r3
	beq	.L20
	cmp	r0, #192
	bne	.L21
.L20:
	lsrs	r3, r3, #8
	orr	r3, r3, r2, lsl #24
.L22:
	str	r3, [r4, #24]
	strb	r1, [r4, #30]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L25
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L25:
	pop	{r4, lr}
	movs	r0, #4
	b	subghz_custom_btn_set_max
.L21:
	cmp	r0, #3
	beq	.L23
	cmp	r0, #12
	bne	.L24
.L23:
	lsrs	r3, r3, #8
	orr	r3, r3, r2, lsl #24
	orr	r1, r1, #240
	b	.L22
.L24:
	lsrs	r3, r3, #4
	orr	r3, r3, r2, lsl #28
	and	r1, r1, #15
	b	.L22
	.size	subghz_protocol_princeton_check_remote_controller, .-subghz_protocol_princeton_check_remote_controller
	.section	.rodata.subghz_protocol_encoder_princeton_deserialize.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Guard_time\000"
@ Furi log format
.LC1:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC2:
	.ascii	"SubGhzProtocolPrinceton\000"
	.section	.text.subghz_protocol_encoder_princeton_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_princeton_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_princeton_deserialize, %function
subghz_protocol_encoder_princeton_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	add	r7, r0, #24
	mov	r4, r0
	movs	r2, #24
	mov	r0, r7
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cmp	r0, #0
	bne	.L26
	add	r1, r4, #72
	mov	r0, r6
	bl	subghz_block_read_te
	mov	r5, r0
	cmp	r0, #0
	bne	.L26
	ldr	r1, .L95
	movs	r3, #1
	add	r2, r4, #76
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L28
.L30:
	movs	r3, #30
	str	r3, [r4, #76]
.L29:
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	mov	r0, r7
	bl	subghz_protocol_princeton_check_remote_controller
	bl	subghz_custom_btn_get
	mov	r7, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r7, .L31
	subs	r2, r7, #1
	cmp	r2, #3
	bhi	.L31
	tbb	[pc, r2]
.L33:
	.byte	(.L36-.L33)/2
	.byte	(.L35-.L33)/2
	.byte	(.L34-.L33)/2
	.byte	(.L32-.L33)/2
	.p2align 1
.L28:
	ldr	r3, [r4, #76]
	subs	r3, r3, #15
	cmp	r3, #57
	bhi	.L30
	b	.L29
.L36:
	cmp	r0, #15
	bhi	.L37
	cbz	r0, .L31
	movs	r2, #1
	lsls	r2, r2, r0
	movw	r1, #33042
	tst	r2, r1
	bne	.L56
	cmp	r0, #2
	it	eq
	moveq	r3, r7
.L31:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L50
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L95+4
	ldr	r1, .L95+8
	movs	r0, #5
	bl	furi_log_print_format
.L50:
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, [r4, #48]
	cmp	r3, #48
	beq	.L94
	cmp	r3, #192
	bne	.L52
.L94:
	orr	r3, r3, r2, lsl #8
	lsrs	r2, r2, #24
.L53:
	strd	r3, r2, [r4, #32]
	ldr	r1, .L95+12
	ldr	r2, [r4, #72]
	mov	r0, r4
	bl	subghz_block_encoder_upload
	cmp	r0, #0
	beq	.L73
	ldr	r3, [r4, #16]
	ldr	r1, [r4, #20]
	ldrd	r2, r0, [r4, #72]
	add	r3, r3, #1073741824
	subs	r3, r3, #1
	muls	r2, r0, r2
	ldr	r0, [r1, r3, lsl #2]
	bfi	r0, r2, #0, #30
	str	r0, [r1, r3, lsl #2]
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_save
.L26:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L37:
	cmp	r0, #192
	beq	.L69
	bhi	.L38
	cmp	r0, #48
.L93:
	it	eq
	moveq	r3, #192
	b	.L31
.L38:
	cmp	r0, #243
	beq	.L60
	cmp	r0, #252
	b	.L93
.L35:
	cmp	r0, #48
	beq	.L65
	bhi	.L39
	subs	r2, r0, #1
	uxtb	r1, r2
	cmp	r1, #14
	bhi	.L31
	cmp	r2, #14
	bhi	.L31
	adr	r1, .L42
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L42:
	.word	.L68+1
	.word	.L68+1
	.word	.L31+1
	.word	.L41+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L41+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L41+1
	.p2align 1
.L41:
	movs	r3, #1
	b	.L31
.L39:
	cmp	r0, #243
	beq	.L69
	cmp	r0, #252
	beq	.L65
	cmp	r0, #192
	it	eq
	moveq	r3, #243
	b	.L31
.L34:
	cmp	r0, #48
	beq	.L70
	bhi	.L43
	subs	r2, r0, #1
	uxtb	r1, r2
	cmp	r1, #14
	bhi	.L31
	cmp	r2, #14
	bhi	.L31
	adr	r1, .L45
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L45:
	.word	.L48+1
	.word	.L48+1
	.word	.L31+1
	.word	.L48+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L68+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L68+1
	.p2align 1
.L43:
	cmp	r0, #252
	beq	.L69
	bhi	.L31
	cmp	r0, #192
	beq	.L70
	cmp	r0, #243
	it	eq
	moveq	r3, #252
	b	.L31
.L32:
	subs	r2, r0, #1
	cmp	r2, #14
	bhi	.L31
	adr	r1, .L49
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.L49:
	.word	.L72+1
	.word	.L72+1
	.word	.L31+1
	.word	.L72+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L72+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L31+1
	.word	.L48+1
	.p2align 1
.L48:
	movs	r3, #8
	b	.L31
.L56:
	movs	r3, #2
	b	.L31
.L60:
	movs	r3, #192
	b	.L31
.L65:
	movs	r3, #243
	b	.L31
.L68:
	movs	r3, #4
	b	.L31
.L69:
	movs	r3, #48
	b	.L31
.L70:
	movs	r3, #252
	b	.L31
.L72:
	movs	r3, #15
	b	.L31
.L52:
	cmp	r3, #243
	beq	.L54
	cmp	r3, #252
	bne	.L55
.L54:
	and	r3, r3, #15
	b	.L94
.L55:
	orr	r3, r3, r2, lsl #4
	lsrs	r2, r2, #28
	b	.L53
.L73:
	mvn	r5, #11
	b	.L26
.L96:
	.align	2
.L95:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	subghz_protocol_princeton_pwm
	.size	subghz_protocol_encoder_princeton_deserialize, .-subghz_protocol_encoder_princeton_deserialize
	.section	.text.subghz_protocol_decoder_princeton_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_alloc, %function
subghz_protocol_decoder_princeton_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L98
	movs	r1, #104
	b	subghz_block_decoder_alloc
.L99:
	.align	2
.L98:
	.word	subghz_protocol_princeton
	.size	subghz_protocol_decoder_princeton_alloc, .-subghz_protocol_decoder_princeton_alloc
	.section	.text.subghz_protocol_decoder_princeton_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_feed, %function
subghz_protocol_decoder_princeton_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	beq	.L101
	cmp	r3, #2
	beq	.L102
	cbnz	r3, .L100
	cbnz	r1, .L100
	movw	r3, #14039
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #14016
	subhi	r2, r2, #14016
	addls	r2, r2, #24
	subhi	r2, r2, #24
	movw	r3, #10799
	cmp	r2, r3
	bhi	.L100
	movs	r3, #1
	str	r3, [r0, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
	str	r3, [r0, #88]
	movs	r3, #30
	str	r3, [r0, #96]
.L100:
	pop	{r4, r5, r6, pc}
.L101:
	cmp	r1, #0
	beq	.L100
	ldr	r3, [r0, #88]
	str	r2, [r0, #20]
	add	r3, r3, r2
	str	r3, [r0, #88]
	movs	r3, #2
.L136:
	str	r3, [r4, #16]
	b	.L100
.L102:
	cmp	r1, #0
	bne	.L106
	movw	r3, #2339
	cmp	r2, r3
	bls	.L107
	movs	r3, #1
	str	r3, [r0, #16]
	ldrb	r0, [r0, #32]	@ zero_extendqisi2
	cmp	r0, #24
	bne	.L108
	ldrd	r6, r5, [r4, #24]
	ldr	r3, [r4, #92]
	cmp	r1, r5
	it	eq
	cmpeq	r3, r6
	bne	.L110
	cbz	r3, .L110
	vmov	s15, r2	@ int
	ldr	r3, [r4, #88]
	strh	r0, [r4, #68]	@ movhi
	movs	r1, #97
	udiv	r3, r3, r1
	vmov	s14, r3	@ int
	vcvt.f32.u32	s15, s15
	vcvt.f32.s32	s0, s14
	str	r3, [r4, #88]
	vdiv.f32	s0, s15, s0
	strd	r6, r5, [r4, #48]
	bl	roundf
	vcvt.u32.f32	s15, s0
	vmov	r3, s15	@ int
	sub	r2, r3, #15
	cmp	r2, #58
	it	cs
	movcs	r3, #30
	str	r3, [r4, #96]
	ldr	r3, [r4, #4]
	cbz	r3, .L110
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L110:
	ldr	r3, [r4, #24]
	str	r3, [r4, #92]
.L108:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	str	r3, [r4, #88]
	b	.L100
.L107:
	ldr	r3, [r0, #88]
	add	r3, r3, r2
	str	r3, [r0, #88]
	ldr	r3, [r0, #20]
	cmp	r3, #390
	bcs	.L113
	rsb	r1, r3, #390
	cmp	r1, #300
	bcc	.L114
.L115:
	rsb	r3, r3, #1168
	adds	r3, r3, #2
.L122:
	cmp	r3, #900
	bcs	.L106
	cmp	r2, #390
	bcs	.L123
.L119:
	rsb	r2, r2, #390
.L124:
	cmp	r2, #300
	bcs	.L106
	movs	r1, #1
	b	.L137
.L113:
	sub	r1, r3, #390
	cmp	r1, #300
	movw	r1, #1169
	bcs	.L116
	cmp	r2, r1
	bls	.L117
.L135:
	subw	r2, r2, #1170
	cmp	r2, #900
	bcs	.L106
	b	.L118
.L117:
	rsb	r3, r2, #1168
	adds	r3, r3, #2
	cmp	r3, #900
	bcs	.L119
.L118:
	movs	r1, #0
.L137:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L136
.L114:
	movw	r1, #1169
	cmp	r2, r1
	bhi	.L135
	movw	r1, #1170
	subs	r0, r1, r2
	cmp	r0, #900
	bcc	.L118
	subs	r1, r1, r3
	cmp	r1, #900
	bcc	.L119
.L106:
	movs	r3, #0
	b	.L136
.L116:
	cmp	r3, r1
	bls	.L115
	subw	r3, r3, #1170
	b	.L122
.L123:
	sub	r2, r2, #390
	b	.L124
	.size	subghz_protocol_decoder_princeton_feed, .-subghz_protocol_decoder_princeton_feed
	.section	.rodata.subghz_protocol_decoder_princeton_get_string.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"%s %dbit\015\012Key:0x%08lX\015\012Yek:0x%08lX\015\012"
	.ascii	"Sn:0x%05lX Btn:%02X (8b)\015\012Te:%luus  GT:Te*%lu"
	.ascii	"\015\012\000"
.LC4:
	.ascii	"%s %dbit\015\012Key:0x%08lX\015\012Yek:0x%08lX\015\012"
	.ascii	"Sn:0x%05lX Btn:%01X (4b)\015\012Te:%luus  GT:Te*%lu"
	.ascii	"\015\012\000"
	.section	.text.subghz_protocol_decoder_princeton_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_get_string, %function
subghz_protocol_decoder_princeton_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #24
	adds	r0, r0, #40
	mov	r8, r1
	bl	subghz_protocol_princeton_check_remote_controller
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	ldr	r7, .L151
	ldrd	r0, [r4, #48]
	bl	subghz_protocol_blocks_reverse_key
	ldrb	r5, [r4, #70]	@ zero_extendqisi2
	ldr	r2, [r4, #40]
	ldr	r6, [r4, #48]
	strb	r5, [r7, #11]
	movs	r3, #1
	cmp	r5, #48
	strb	r3, [r7, #15]
	ldrh	r3, [r4, #68]
	bne	.L140
	movs	r1, #8
	strb	r1, [r7, #14]
	ldr	r1, [r4, #64]
	bic	r6, r6, #-16777216
.L145:
	ldr	r7, [r4, #96]
	str	r7, [sp, #20]
	ldr	r4, [r4, #88]
	str	r6, [sp]
	strd	r5, r4, [sp, #12]
	strd	r0, r1, [sp, #4]
	ldr	r1, .L151+4
.L150:
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L140:
	cmp	r5, #192
	ldr	r1, [r4, #64]
	ldr	ip, [r4, #88]
	ldr	lr, [r4, #96]
	bic	r6, r6, #-16777216
	beq	.L142
	cmp	r5, #243
	beq	.L143
	cmp	r5, #252
	bne	.L144
.L143:
	mov	ip, #8
	strb	ip, [r7, #14]
	and	r5, r5, #15
	b	.L145
.L142:
	mov	ip, #8
	strb	ip, [r7, #14]
	b	.L145
.L144:
	movs	r4, #4
	strb	r4, [r7, #14]
	strd	r1, r5, [sp, #8]
	strd	ip, lr, [sp, #16]
	strd	r6, r0, [sp]
	ldr	r1, .L151+8
	b	.L150
.L152:
	.align	2
.L151:
	.word	subghz_block_generic_global
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_decoder_princeton_get_string, .-subghz_protocol_decoder_princeton_get_string
	.section	.text.subghz_protocol_decoder_princeton_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_deserialize, %function
subghz_protocol_decoder_princeton_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #24
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L153
	add	r1, r5, #88
	mov	r0, r6
	bl	subghz_block_read_te
	mov	r4, r0
	cbnz	r0, .L153
	ldr	r1, .L158
	movs	r3, #1
	add	r2, r5, #96
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L155
.L157:
	movs	r3, #30
	str	r3, [r5, #96]
.L153:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L155:
	ldr	r3, [r5, #96]
	subs	r3, r3, #15
	cmp	r3, #57
	bhi	.L157
	b	.L153
.L159:
	.align	2
.L158:
	.word	.LC0
	.size	subghz_protocol_decoder_princeton_deserialize, .-subghz_protocol_decoder_princeton_deserialize
	.section	.rodata.subghz_protocol_decoder_princeton_serialize.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"TE\000"
@ Furi log format
.LC6:
	.ascii	"Unable to add TE\000"
@ Furi log format
.LC7:
	.ascii	"Unable to add Guard_time\000"
	.section	.text.subghz_protocol_decoder_princeton_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_princeton_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_princeton_serialize, %function
subghz_protocol_decoder_princeton_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	cbnz	r0, .L160
	ldr	r1, .L163
	movs	r3, #1
	add	r2, r5, #88
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L162
	ldr	r2, .L163+4
	ldr	r1, .L163+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
.L160:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L162:
	ldr	r1, .L163+12
	movs	r3, #1
	add	r2, r5, #96
	mov	r0, r6
	bl	flipper_format_write_uint32
	cmp	r0, #0
	bne	.L160
	ldr	r2, .L163+16
	ldr	r1, .L163+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
	b	.L160
.L164:
	.align	2
.L163:
	.word	.LC5
	.word	.LC6
	.word	.LC2
	.word	.LC0
	.word	.LC7
	.size	subghz_protocol_decoder_princeton_serialize, .-subghz_protocol_decoder_princeton_serialize
	.section	.rodata.subghz_protocol_princeton_pwm,"a"
	.align	1
	.type	subghz_protocol_princeton_pwm, %object
	.size	subghz_protocol_princeton_pwm, 26
subghz_protocol_princeton_pwm:
	.short	1
	.short	3
	.short	3
	.short	1
	.byte	1
	.space	1
	.space	2
	.byte	2
	.space	5
	.short	1
	.short	30
	.space	4
	.global	subghz_protocol_princeton
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Princeton\000"
	.section	.rodata.subghz_protocol_princeton,"a"
	.align	2
	.type	subghz_protocol_princeton, %object
	.size	subghz_protocol_princeton, 20
subghz_protocol_princeton:
	.word	.LC8
	.byte	1
	.space	1
	.short	958
	.word	subghz_protocol_princeton_encoder
	.word	subghz_protocol_princeton_decoder
	.byte	8
	.space	3
	.global	subghz_protocol_princeton_encoder
	.section	.rodata.subghz_protocol_princeton_encoder,"a"
	.align	2
	.type	subghz_protocol_princeton_encoder, %object
	.size	subghz_protocol_princeton_encoder, 20
subghz_protocol_princeton_encoder:
	.word	subghz_protocol_encoder_princeton_alloc
	.word	subghz_protocol_encoder_princeton_free
	.word	subghz_protocol_encoder_princeton_deserialize
	.word	subghz_protocol_encoder_princeton_stop
	.word	subghz_protocol_encoder_princeton_yield
	.global	subghz_protocol_princeton_decoder
	.section	.rodata.subghz_protocol_princeton_decoder,"a"
	.align	2
	.type	subghz_protocol_princeton_decoder, %object
	.size	subghz_protocol_princeton_decoder, 40
subghz_protocol_princeton_decoder:
	.word	subghz_protocol_decoder_princeton_alloc
	.word	subghz_protocol_decoder_princeton_free
	.word	subghz_protocol_decoder_princeton_feed
	.word	subghz_protocol_decoder_princeton_reset
	.word	0
	.word	subghz_protocol_decoder_princeton_get_string
	.word	subghz_protocol_decoder_princeton_serialize
	.word	subghz_protocol_decoder_princeton_deserialize
	.word	subghz_protocol_decoder_princeton_get_hash_data
	.word	0
