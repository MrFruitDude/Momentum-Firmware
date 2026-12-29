@ Main firmware build of lib/subghz/protocols/came_atomo.c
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
	.file	"came_atomo.c"
	.text
	.section	.text.subghz_protocol_encoder_came_atomo_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_atomo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_atomo_alloc, %function
subghz_protocol_encoder_came_atomo_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L14
	movs	r3, #1
	mov	r2, #900
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L15:
	.align	2
.L14:
	.word	subghz_protocol_came_atomo
	.size	subghz_protocol_encoder_came_atomo_alloc, .-subghz_protocol_encoder_came_atomo_alloc
	.section	.text.subghz_protocol_decoder_came_atomo_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_alloc, %function
subghz_protocol_decoder_came_atomo_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L21:
	.align	2
.L20:
	.word	subghz_protocol_came_atomo
	.size	subghz_protocol_decoder_came_atomo_alloc, .-subghz_protocol_decoder_came_atomo_alloc
	.section	.text.subghz_protocol_decoder_came_atomo_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_reset, %function
subghz_protocol_decoder_came_atomo_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	add	r2, r0, #88
	movs	r1, #8
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	b	manchester_advance
	.size	subghz_protocol_decoder_came_atomo_reset, .-subghz_protocol_decoder_came_atomo_reset
	.section	.text.subghz_protocol_decoder_came_atomo_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_feed, %function
subghz_protocol_decoder_came_atomo_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbz	r3, .L24
	cmp	r3, #1
	beq	.L25
.L23:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L24:
	cmp	r1, #0
	bne	.L23
	movw	r3, #11999
	cmp	r2, r3
	bhi	.L27
	rsb	r2, r2, #11968
	adds	r2, r2, #32
	movw	r3, #4999
.L56:
	cmp	r2, r3
	bhi	.L23
.L28:
	movs	r0, #0
	movs	r1, #0
	strd	r0, [r4, #24]
	movs	r3, #1
	str	r3, [r4, #16]
.L57:
	add	r5, r4, #88
	strb	r3, [r4, #32]
	mov	r2, r5
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #8
	bl	manchester_advance
	movs	r3, #0
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	mov	r2, r5
	mov	r1, r3
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	manchester_advance
.L27:
	movw	r3, #21699
	cmp	r2, r3
	bls	.L28
	ldr	r3, .L58
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #71680
	subhi	r2, r2, #71680
	addls	r2, r2, #320
	subhi	r2, r2, #320
	movw	r3, #9999
	b	.L56
.L25:
	cbnz	r1, .L31
	cmp	r2, #600
	bcs	.L32
	rsb	r2, r2, #600
	cmp	r2, #249
	bls	.L33
.L34:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L23
.L32:
	sub	r3, r2, #600
	cmp	r3, #249
	bls	.L33
	cmp	r2, #1200
	bcs	.L35
	rsb	r2, r2, #1200
	cmp	r2, #249
	bhi	.L34
.L46:
	movs	r1, #4
	b	.L33
.L35:
	sub	r3, r2, #1200
	cmp	r3, #249
	bls	.L46
	movw	r3, #2649
	cmp	r2, r3
	bls	.L34
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #62
	bne	.L37
	ldrd	r0, [r0, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L37
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L37:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #1
	b	.L57
.L31:
	cmp	r2, #600
	bcs	.L39
	rsb	r2, r2, #600
	cmp	r2, #249
	bhi	.L34
.L48:
	movs	r1, #2
	b	.L33
.L39:
	sub	r3, r2, #600
	cmp	r3, #249
	bls	.L48
	cmp	r2, #1200
	ite	cc
	rsbcc	r2, r2, #1200
	subcs	r2, r2, #1200
	cmp	r2, #249
	bhi	.L34
	movs	r1, #6
.L33:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L23
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	adds	r3, r3, r3
	eor	r1, r1, #1
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #32]
	b	.L23
.L59:
	.align	2
.L58:
	.word	71999
	.size	subghz_protocol_decoder_came_atomo_feed, .-subghz_protocol_decoder_came_atomo_feed
	.section	.rodata.subghz_protocol_decoder_came_atomo_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Deserialize error\000"
.LC1:
	.ascii	"SubGhzProtocoCameAtomo\000"
@ Furi log format
.LC2:
	.ascii	"Wrong number of bits in key\000"
	.section	.text.subghz_protocol_decoder_came_atomo_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_deserialize, %function
subghz_protocol_decoder_came_atomo_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize
	mov	r4, r0
	cbz	r0, .L62
	ldr	r2, .L65
	ldr	r1, .L65+4
	movs	r0, #2
	bl	furi_log_print_format
.L61:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L62:
	ldrh	r3, [r5, #68]
	cmp	r3, #62
	beq	.L64
	ldr	r2, .L65+8
	ldr	r1, .L65+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #10
	b	.L61
.L64:
	ldr	r1, .L65+12
	mov	r0, r6
	bl	subghz_block_read_counter_mode
	subs	r4, r0, #1
	b	.L61
.L66:
	.align	2
.L65:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	came_atomo_counter_mode
	.size	subghz_protocol_decoder_came_atomo_deserialize, .-subghz_protocol_decoder_came_atomo_deserialize
	.section	.text.atomo_encrypt,"ax",%progbits
	.align	1
	.global	atomo_encrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	atomo_encrypt, %function
atomo_encrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0]	@ zero_extendqisi2
	rsbs	r3, r3, #0
	push	{r4, r5, r6, lr}
	and	r3, r3, #127
	movs	r2, #8
	movs	r5, #128
.L71:
	tst	r3, #24
	lsl	r1, r3, #1
	beq	.L68
	ubfx	r3, r3, #3, #2
	cmp	r3, #3
	it	ne
	orrne	r1, r1, #1
.L68:
	uxtb	r3, r1
	lsls	r1, r3, #24
	bpl	.L70
	lsrs	r4, r2, #3
	and	r1, r2, #7
	ldrb	r6, [r0, r4]	@ zero_extendqisi2
	asr	r1, r5, r1
	eors	r1, r1, r6
	strb	r1, [r0, r4]
.L70:
	adds	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #59
	bne	.L71
	ldrb	r3, [r0]	@ zero_extendqisi2
	eor	r3, r3, #5
	and	r3, r3, #127
	strb	r3, [r0]
	pop	{r4, r5, r6, pc}
	.size	atomo_encrypt, .-atomo_encrypt
	.section	.text.subghz_protocol_came_atomo_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_came_atomo_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_came_atomo_create_data, %function
subghz_protocol_came_atomo_create_data:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	movs	r1, #1
	strb	r1, [r0, #54]
	movs	r1, #62
	str	r2, [r0, #48]
	str	r3, [r0, #56]
	movs	r0, #126
	strh	r1, [r4, #52]	@ movhi
	lsrs	r1, r2, #24
	lsls	r2, r2, #8
	strb	r0, [r4, #60]
	strb	r0, [sp]
	strb	r3, [sp, #2]
	lsrs	r0, r3, #8
	orr	r1, r1, r3, lsl #8
	lsrs	r3, r2, #24
	orr	r1, r1, #2113929216
	strb	r3, [sp, #4]
	lsrs	r3, r2, #16
	strd	r2, r1, [r4, #40]
	strb	r0, [sp, #1]
	strb	r3, [sp, #5]
	lsrs	r2, r2, #8
	movs	r3, #0
	mov	r0, sp
	strb	r1, [sp, #3]
	strb	r2, [sp, #6]
	strb	r3, [sp, #7]
	bl	atomo_encrypt
	ldr	r3, [sp, #4]
	ldr	r2, [sp]
	rev	r3, r3
	rev	r2, r2
	mvns	r3, r3
	mvns	r2, r2
	lsrs	r3, r3, #4
	orr	r3, r3, r2, lsl #28
	lsrs	r2, r2, #4
	strd	r3, r2, [r4, #32]
	mov	r1, r5
	ldr	r2, [sp, #24]
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	subghz_protocol_came_atomo_create_data, .-subghz_protocol_came_atomo_create_data
	.section	.text.atomo_decrypt,"ax",%progbits
	.align	1
	.global	atomo_decrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	atomo_decrypt, %function
atomo_decrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0]	@ zero_extendqisi2
	eor	r3, r3, #5
	and	r3, r3, #127
	strb	r3, [r0]
	rsbs	r3, r3, #0
	push	{r4, r5, r6, lr}
	and	r3, r3, #127
	movs	r2, #8
	movs	r5, #128
.L84:
	tst	r3, #24
	lsl	r1, r3, #1
	beq	.L81
	ubfx	r3, r3, #3, #2
	cmp	r3, #3
	it	ne
	orrne	r1, r1, #1
.L81:
	uxtb	r3, r1
	lsls	r1, r3, #24
	bpl	.L83
	lsrs	r4, r2, #3
	and	r1, r2, #7
	ldrb	r6, [r0, r4]	@ zero_extendqisi2
	asr	r1, r5, r1
	eors	r1, r1, r6
	strb	r1, [r0, r4]
.L83:
	adds	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #59
	bne	.L84
	pop	{r4, r5, r6, pc}
	.size	atomo_decrypt, .-atomo_decrypt
	.section	.text.subghz_protocol_came_atomo_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_came_atomo_remote_controller, %function
subghz_protocol_came_atomo_remote_controller:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r2, r3, [r0, #8]
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mvns	r3, r3
	mvns	r2, r2
	lsls	r3, r3, #4
	orr	r3, r3, r2, lsr #28
	lsrs	r1, r3, #24
	lsls	r2, r2, #4
	strb	r1, [sp]
	lsrs	r1, r3, #16
	strd	r2, r3, [r0, #8]
	mov	r4, r0
	rev	r2, r2
	strb	r1, [sp, #1]
	mov	r0, sp
	lsrs	r1, r3, #8
	strb	r1, [sp, #2]
	strb	r3, [sp, #3]
	str	r2, [sp, #4]
	bl	atomo_decrypt
	ldrh	r2, [sp, #1]	@ unaligned
	ldr	r1, [sp, #3]	@ unaligned
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	ldrb	ip, [sp]	@ zero_extendqisi2
	ldrb	r3, [sp, #1]	@ zero_extendqisi2
	ldrb	r6, [sp, #2]	@ zero_extendqisi2
	ldrb	lr, [sp, #3]	@ zero_extendqisi2
	ldrb	r7, [sp, #4]	@ zero_extendqisi2
	ldrb	r5, [sp, #6]	@ zero_extendqisi2
	strb	ip, [r4, #36]
	rev	r1, r1
	rev16	r2, r2
	uxth	r2, r2
	str	r1, [r4, #24]
	lsrs	r1, r0, #4
	str	r2, [r4, #32]
	ldrb	r2, [sp, #5]	@ zero_extendqisi2
	bne	.L93
	movs	r1, #1
.L103:
	strb	r1, [r4, #30]
.L94:
	lsls	r3, r3, #16
	lsls	r2, r2, #16
	orr	r3, r3, ip, lsl #24
	orr	r2, r2, r7, lsl #24
	orr	r3, r3, lr
	orrs	r2, r2, r0
	orr	r3, r3, r6, lsl #8
	orr	r2, r2, r5, lsl #8
	strd	r2, r3, [r4, #16]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L101
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L101:
	movs	r0, #4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	subghz_custom_btn_set_max
.L93:
	subs	r1, r1, #2
	cmp	r1, #12
	bhi	.L94
	adr	r8, .L96
	ldr	pc, [r8, r1, lsl #2]
	.p2align 2
.L96:
	.word	.L100+1
	.word	.L94+1
	.word	.L99+1
	.word	.L94+1
	.word	.L98+1
	.word	.L94+1
	.word	.L94+1
	.word	.L94+1
	.word	.L94+1
	.word	.L94+1
	.word	.L97+1
	.word	.L94+1
	.word	.L95+1
	.p2align 1
.L100:
	movs	r1, #2
	b	.L103
.L99:
	movs	r1, #3
	b	.L103
.L98:
	movs	r1, #4
	b	.L103
.L97:
	movs	r1, #5
	b	.L103
.L95:
	movs	r1, #6
	b	.L103
	.size	subghz_protocol_came_atomo_remote_controller, .-subghz_protocol_came_atomo_remote_controller
	.section	.rodata.subghz_protocol_encoder_came_atomo_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Button sucessfully changed to 0x%X\000"
	.section	.text.subghz_protocol_encoder_came_atomo_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_atomo_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_atomo_deserialize, %function
subghz_protocol_encoder_came_atomo_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r2, #0
	sub	sp, sp, #24
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbz	r0, .L105
.L107:
	mov	r0, #-1
.L104:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L105:
	ldr	r1, .L192
	mov	r0, r6
	bl	subghz_block_read_counter_mode
	cmp	r0, #0
	beq	.L107
	add	r0, r4, #24
	bl	subghz_protocol_came_atomo_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #15]
	ldr	r3, .L192+4
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	strd	r5, r5, [sp, #16]
	ldr	r5, .L192+8
	cbnz	r2, .L108
	ldrb	r3, [r3, #13]	@ zero_extendqisi2
	cbz	r3, .L109
.L108:
	movs	r3, #1
	strb	r3, [r5]
.L109:
	ldr	r3, .L192
	ldrb	r2, [r3]	@ zero_extendqisi2
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r2, .L110
	cbz	r3, .L111
.L110:
	movw	r2, #65535
	movs	r1, #0
	add	r0, r4, #56
	bl	subghz_block_counter_next
	movs	r3, #0
	strb	r3, [r5]
.L112:
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L116
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L116:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	cmp	r5, #0
	beq	.L117
	subs	r5, r5, #1
	cmp	r5, #3
	bhi	.L117
	tbb	[pc, r5]
.L119:
	.byte	(.L122-.L119)/2
	.byte	(.L121-.L119)/2
	.byte	(.L120-.L119)/2
	.byte	(.L118-.L119)/2
	.p2align 1
.L111:
	cmp	r2, #1
	bne	.L113
	movw	r2, #65535
	mov	r1, r3
	add	r0, r4, #56
	bl	subghz_block_counter_jump
	b	.L112
.L113:
	cmp	r2, #2
	bne	.L112
	ldr	r3, [r4, #56]
	sub	r2, r3, #32768
	subs	r2, r2, #123
	cmp	r2, #1
	bls	.L114
	cmp	r3, #123
	beq	.L115
	movw	r3, #32891
.L189:
	str	r3, [r4, #56]
	b	.L112
.L114:
	movw	r2, #32892
	cmp	r3, r2
	bne	.L115
	movs	r3, #123
	b	.L189
.L115:
	adds	r3, r3, #1
	b	.L189
.L122:
	cmp	r0, #1
	beq	.L123
	subs	r2, r0, #2
	uxtb	r2, r2
	cmp	r2, #4
	bls	.L125
.L135:
	strb	r0, [sp, #15]
.L126:
	add	r0, sp, #15
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L139
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	ldr	r2, .L192+12
	ldr	r1, .L192+16
	movs	r0, #5
	bl	furi_log_print_format
.L139:
	ldr	r3, [r4, #20]
	ldr	r2, .L192+20
	ldr	r10, .L192+28
	ldr	r9, .L192+32
	ldr	r8, .L192+36
	mov	r5, r3
	movs	r7, #0
	str	r2, [r5], #8
	ldr	r2, .L192+24
	str	r2, [r3, #4]
.L149:
	ldr	r3, [r4, #56]
	strb	r3, [sp, #18]
	lsrs	r2, r3, #8
	strb	r2, [sp, #17]
	ldrd	r3, r2, [r4, #40]
	strb	r2, [sp, #19]
	lsrs	r2, r3, #24
	strb	r2, [sp, #20]
	lsrs	r2, r3, #16
	strb	r2, [sp, #21]
	lsrs	r3, r3, #8
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	strb	r3, [sp, #22]
	uxtb	r3, r7
	lsls	r2, r2, #4
	subs	r3, r3, #1
	uxtb	r2, r2
	cmp	r3, #6
	bhi	.L150
	tbb	[pc, r3]
.L142:
	.byte	(.L148-.L142)/2
	.byte	(.L147-.L142)/2
	.byte	(.L146-.L142)/2
	.byte	(.L145-.L142)/2
	.byte	(.L144-.L142)/2
	.byte	(.L143-.L142)/2
	.byte	(.L141-.L142)/2
	.p2align 1
.L121:
	cmp	r0, #2
	bhi	.L127
	cmp	r0, #0
	beq	.L135
.L128:
	movs	r3, #4
	b	.L191
.L127:
	subs	r2, r0, #3
	uxtb	r2, r2
	cmp	r2, #3
	bhi	.L135
.L123:
	movs	r3, #2
.L191:
	strb	r3, [sp, #15]
	b	.L126
.L120:
	cmp	r0, #4
	beq	.L128
	bhi	.L130
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #2
.L190:
	bhi	.L135
.L132:
	movs	r3, #6
	b	.L191
.L130:
	subs	r2, r0, #5
	uxtb	r2, r2
	cmp	r2, #1
	b	.L190
.L118:
	cmp	r0, #5
	beq	.L133
	bhi	.L134
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #3
	bhi	.L135
.L136:
	movs	r3, #12
	b	.L191
.L134:
	cmp	r0, #6
	beq	.L136
	b	.L135
.L117:
	cmp	r0, #1
	strb	r0, [sp, #15]
	bne	.L137
.L125:
	movs	r3, #0
	b	.L191
.L137:
	subs	r3, r0, #2
	cmp	r3, #4
	bhi	.L126
	adr	r2, .L138
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L138:
	.word	.L123+1
	.word	.L128+1
	.word	.L132+1
	.word	.L136+1
	.word	.L133+1
	.p2align 1
.L133:
	movs	r3, #14
	b	.L191
.L148:
	movs	r3, #30
.L140:
	add	r0, sp, #16
	strb	r2, [sp, #23]
	strb	r3, [sp, #16]
	bl	atomo_encrypt
	ldr	r2, [sp, #20]
	ldr	r3, [sp, #16]
	rev	r2, r2
	rev	r3, r3
	mvns	r2, r2
	mov	r0, r5
	mvns	r3, r3
	lsrs	r2, r2, #4
	orr	r2, r2, r3, lsl #28
	mov	r1, #600
	lsrs	r3, r3, #4
	strd	r2, r3, [r4, #32]
	str	r10, [r0], #8
	str	r9, [r5, #4]
	str	r1, [sp, #4]
	ldrh	r1, [r4, #52]
	subs	r1, r1, #2
	uxtb	r1, r1
	str	r1, [sp]
	movs	r1, #2
	bl	subghz_block_upload_manchester
	mov	r1, r8
	bl	subghz_block_upload_pause
	adds	r7, r7, #1
	cmp	r7, #8
	mov	r5, r0
	bne	.L149
	ldr	r3, [r4, #20]
	subs	r5, r0, r3
	ldrb	r3, [r4, #60]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r4, #60]
	strb	r3, [sp, #16]
	ldr	r3, [r4, #56]
	strb	r3, [sp, #18]
	lsrs	r2, r3, #8
	strb	r2, [sp, #17]
	ldrd	r3, r2, [r4, #40]
	strb	r2, [sp, #19]
	lsrs	r2, r3, #24
	strb	r2, [sp, #20]
	lsrs	r2, r3, #16
	lsrs	r3, r3, #8
	strb	r3, [sp, #22]
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	strb	r2, [sp, #21]
	asrs	r5, r5, #2
	lsls	r3, r3, #4
	add	r0, sp, #16
	str	r5, [r4, #16]
	strb	r3, [sp, #23]
	bl	atomo_encrypt
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #16]
	rev	r3, r3
	rev	r2, r2
	mvns	r3, r3
	mvns	r2, r2
	lsrs	r3, r3, #4
	orr	r3, r3, r2, lsl #28
	lsrs	r2, r2, #4
	strd	r3, r2, [r4, #32]
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_save
	subs	r0, r0, #1
	b	.L104
.L147:
	movs	r3, #125
	b	.L140
.L146:
	movs	r3, #126
	b	.L140
.L145:
	movs	r3, #127
	b	.L140
.L144:
	movs	r3, #0
	b	.L140
.L143:
	movs	r3, #1
	b	.L140
.L141:
	movs	r3, #3
	b	.L140
.L150:
	movs	r3, #10
	b	.L140
.L193:
	.align	2
.L192:
	.word	came_atomo_counter_mode
	.word	subghz_block_generic_global
	.word	bypass
	.word	.LC3
	.word	.LC1
	.word	-2147465648
	.word	1073813824
	.word	-2147482448
	.word	1073742424
	.word	68000
	.size	subghz_protocol_encoder_came_atomo_deserialize, .-subghz_protocol_encoder_came_atomo_deserialize
	.section	.rodata.subghz_protocol_decoder_came_atomo_get_string.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"%s %db\015\012Key:%08lX%08lX\015\012Sn:0x%08lX     "
	.ascii	"  Btn:%01X\015\012Cnt:%04lX\015\012Btn_Cnt:0x%02X\000"
	.section	.text.subghz_protocol_decoder_came_atomo_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_atomo_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_atomo_get_string, %function
subghz_protocol_decoder_came_atomo_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #28
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_came_atomo_remote_controller
	ldr	r3, .L195
	ldr	r1, [r4, #72]
	str	r1, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	mov	r7, #260
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	strh	r7, [r3, #14]	@ movhi
	ldrb	r3, [r4, #76]	@ zero_extendqisi2
	ldrd	r6, r0, [r4, #48]
	strd	r1, r3, [sp, #16]
	str	r2, [sp, #12]
	ldr	r3, [r4, #64]
	str	r0, [sp]
	strd	r6, r3, [sp, #4]
	ldr	r1, .L195+4
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L196:
	.align	2
.L195:
	.word	subghz_block_generic_global
	.word	.LC4
	.size	subghz_protocol_decoder_came_atomo_get_string, .-subghz_protocol_decoder_came_atomo_get_string
	.global	subghz_protocol_came_atomo
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"CAME Atomo\000"
	.section	.rodata.subghz_protocol_came_atomo,"a"
	.align	2
	.type	subghz_protocol_came_atomo, %object
	.size	subghz_protocol_came_atomo, 20
subghz_protocol_came_atomo:
	.word	.LC5
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_came_atomo_encoder
	.word	subghz_protocol_came_atomo_decoder
	.space	4
	.global	subghz_protocol_came_atomo_encoder
	.section	.rodata.subghz_protocol_came_atomo_encoder,"a"
	.align	2
	.type	subghz_protocol_came_atomo_encoder, %object
	.size	subghz_protocol_came_atomo_encoder, 20
subghz_protocol_came_atomo_encoder:
	.word	subghz_protocol_encoder_came_atomo_alloc
	.word	subghz_protocol_encoder_came_atomo_free
	.word	subghz_protocol_encoder_came_atomo_deserialize
	.word	subghz_protocol_encoder_came_atomo_stop
	.word	subghz_protocol_encoder_came_atomo_yield
	.global	subghz_protocol_came_atomo_decoder
	.section	.rodata.subghz_protocol_came_atomo_decoder,"a"
	.align	2
	.type	subghz_protocol_came_atomo_decoder, %object
	.size	subghz_protocol_came_atomo_decoder, 40
subghz_protocol_came_atomo_decoder:
	.word	subghz_protocol_decoder_came_atomo_alloc
	.word	subghz_protocol_decoder_came_atomo_free
	.word	subghz_protocol_decoder_came_atomo_feed
	.word	subghz_protocol_decoder_came_atomo_reset
	.word	0
	.word	subghz_protocol_decoder_came_atomo_get_string
	.word	subghz_protocol_decoder_came_atomo_serialize
	.word	subghz_protocol_decoder_came_atomo_deserialize
	.word	subghz_protocol_decoder_came_atomo_get_hash_data
	.word	0
	.section	.bss.came_atomo_counter_mode,"aw",%nobits
	.type	came_atomo_counter_mode, %object
	.size	came_atomo_counter_mode, 1
came_atomo_counter_mode:
	.space	1
	.section	.bss.bypass,"aw",%nobits
	.type	bypass, %object
	.size	bypass, 1
bypass:
	.space	1
@ The same code is also used as:
	.global	subghz_protocol_decoder_came_twee_reset
	.thumb_set	subghz_protocol_decoder_came_twee_reset, subghz_protocol_decoder_came_atomo_reset
	.global	subghz_protocol_decoder_marantec_reset
	.thumb_set	subghz_protocol_decoder_marantec_reset, subghz_protocol_decoder_came_atomo_reset
