@ Main firmware build of lib/subghz/protocols/somfy_keytis.c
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
	.file	"somfy_keytis.c"
	.text
	.section	.text.subghz_protocol_encoder_somfy_keytis_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_keytis_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_keytis_stop, %function
subghz_protocol_encoder_somfy_keytis_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_somfy_keytis_stop, .-subghz_protocol_encoder_somfy_keytis_stop
	.section	.text.subghz_protocol_encoder_somfy_keytis_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_keytis_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_keytis_yield, %function
subghz_protocol_encoder_somfy_keytis_yield:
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
	.size	subghz_protocol_encoder_somfy_keytis_yield, .-subghz_protocol_encoder_somfy_keytis_yield
	.section	.rodata.subghz_protocol_encoder_somfy_keytis_alloc.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"Somfy Keytis\000"
	.section	.text.subghz_protocol_encoder_somfy_keytis_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_keytis_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_keytis_alloc, %function
subghz_protocol_encoder_somfy_keytis_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L14
	str	r3, [r0]
	ldr	r3, .L14+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	mov	r3, #512
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #2048
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	subghz_protocol_somfy_keytis
	.word	.LC17
	.size	subghz_protocol_encoder_somfy_keytis_alloc, .-subghz_protocol_encoder_somfy_keytis_alloc
	.section	.text.subghz_protocol_decoder_somfy_keytis_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_keytis_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_keytis_alloc, %function
subghz_protocol_decoder_somfy_keytis_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L17
	str	r2, [r0]
	ldr	r2, .L17+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L18:
	.align	2
.L17:
	.word	subghz_protocol_somfy_keytis
	.word	.LC17
	.size	subghz_protocol_decoder_somfy_keytis_alloc, .-subghz_protocol_decoder_somfy_keytis_alloc
	.section	.text.subghz_protocol_encoder_somfy_keytis_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_keytis_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_keytis_free, %function
subghz_protocol_encoder_somfy_keytis_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_somfy_keytis_free, .-subghz_protocol_encoder_somfy_keytis_free
	.section	.text.subghz_protocol_decoder_somfy_keytis_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_keytis_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_keytis_free, %function
subghz_protocol_decoder_somfy_keytis_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_somfy_keytis_free, .-subghz_protocol_decoder_somfy_keytis_free
	.section	.text.subghz_protocol_decoder_somfy_keytis_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_keytis_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_keytis_reset, %function
subghz_protocol_decoder_somfy_keytis_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	add	r2, r0, #90
	movs	r1, #8
	ldrb	r0, [r0, #90]	@ zero_extendqisi2
	b	manchester_advance
	.size	subghz_protocol_decoder_somfy_keytis_reset, .-subghz_protocol_decoder_somfy_keytis_reset
	.section	.text.subghz_protocol_decoder_somfy_keytis_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_keytis_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_keytis_feed, %function
subghz_protocol_decoder_somfy_keytis_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	cmp	r3, #4
	bhi	.L22
	tbb	[pc, r3]
.L25:
	.byte	(.L28-.L25)/2
	.byte	(.L27-.L25)/2
	.byte	(.L26-.L25)/2
	.byte	(.L22-.L25)/2
	.byte	(.L24-.L25)/2
	.p2align 1
.L28:
	cbz	r1, .L22
	cmp	r2, #2560
	ite	cc
	rsbcc	r2, r2, #2560
	subcs	r2, r2, #2560
	cmp	r2, #1000
	bcs	.L22
	movs	r3, #2
	str	r3, [r4, #16]
	ldrh	r3, [r4, #88]
.L74:
	adds	r3, r3, #1
	strh	r3, [r4, #88]	@ movhi
	b	.L22
.L26:
	cbnz	r1, .L31
	cmp	r2, #2560
	ite	cc
	rsbcc	r2, r2, #2560
	subcs	r2, r2, #2560
	cmp	r2, #1000
	bcs	.L31
	movs	r3, #1
.L75:
	str	r3, [r4, #16]
	b	.L22
.L31:
	movs	r3, #0
	strh	r3, [r4, #88]	@ movhi
	b	.L75
.L27:
	cbz	r1, .L22
	cmp	r2, #2560
	ldrh	r3, [r4, #88]
	bcs	.L34
	rsb	r2, r2, #2560
	cmp	r2, #1000
	bcc	.L35
.L22:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L34:
	sub	r1, r2, #2560
	cmp	r1, #1000
	bcs	.L36
.L35:
	movs	r2, #2
	str	r2, [r4, #16]
	b	.L74
.L36:
	cmp	r3, #1
	bls	.L22
	cmp	r2, #4480
	ite	cc
	rsbcc	r2, r2, #4480
	subcs	r2, r2, #4480
	cmp	r2, #1000
	bcs	.L22
	movs	r3, #4
	movs	r5, #0
	str	r3, [r4, #16]
	add	r6, r4, #90
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	strb	r5, [r4, #32]
	mov	r3, r5
	mov	r2, r6
	str	r5, [r4, #80]
	movs	r1, #8
	bl	manchester_advance
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	movs	r1, #6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	manchester_advance
.L24:
	cmp	r1, #0
	bne	.L39
	cmp	r2, #640
	bcs	.L40
	rsb	r2, r2, #640
	cmp	r2, #249
	bls	.L41
.L42:
	movs	r3, #0
	b	.L75
.L40:
	sub	r3, r2, #640
	cmp	r3, #249
	bls	.L41
	cmp	r2, #1280
	bcs	.L43
	rsb	r2, r2, #1280
	cmp	r2, #249
	bhi	.L42
.L57:
	movs	r1, #4
	b	.L41
.L43:
	sub	r2, r2, #1280
	cmp	r2, #249
	bls	.L57
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #80
	bne	.L45
	ldrd	r2, r3, [r4, #48]
	lsrs	r5, r2, #8
	orr	r5, r5, r3, lsl #24
	eor	r3, r3, r3, lsr #8
	ubfx	ip, r3, #8, #4
	bic	r3, r3, #-16777216
	eors	r5, r5, r2
	bic	r3, r3, #3840
	mov	r0, r1
	mov	r6, r1
.L46:
	adds	r2, r0, #4
	rsb	lr, r0, #28
	sub	r7, r0, #28
	lsl	lr, r3, lr
	lsr	r2, r5, r2
	orr	r2, r2, lr
	lsr	r7, r3, r7
	rsb	r8, r0, #32
	orrs	r2, r2, r7
	sub	lr, r0, #32
	lsr	r7, r5, r0
	lsl	r8, r3, r8
	orr	r7, r7, r8
	lsr	lr, r3, lr
	orr	r7, r7, lr
	eors	r2, r2, r7
	adds	r0, r0, #8
	eors	r2, r2, r6
	cmp	r0, #56
	uxtb	r6, r2
	bne	.L46
	and	r6, r6, #15
	cmp	r1, #0
	it	eq
	cmpeq	ip, r6
	bne	.L45
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #48]
	movs	r3, #80
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	cbz	r3, .L45
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L45:
	movs	r5, #0
	movs	r2, #0
	movs	r3, #0
	add	r6, r4, #90
	strd	r2, [r4, #24]
	movs	r1, #8
	mov	r3, r5
	mov	r2, r6
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	strb	r5, [r4, #32]
	bl	manchester_advance
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	movs	r1, #6
	bl	manchester_advance
	str	r5, [r4, #16]
	b	.L22
.L39:
	cmp	r2, #640
	bcs	.L48
	rsb	r2, r2, #640
	cmp	r2, #249
	bhi	.L42
.L59:
	movs	r1, #2
	b	.L41
.L48:
	sub	r3, r2, #640
	cmp	r3, #249
	bls	.L59
	cmp	r2, #1280
	ite	cc
	rsbcc	r2, r2, #1280
	subcs	r2, r2, #1280
	cmp	r2, #249
	bhi	.L42
	movs	r1, #6
.L41:
	ldrb	r0, [r4, #90]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #90
	bl	manchester_advance
	cmp	r0, #0
	beq	.L22
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	cmp	r2, #55
	bhi	.L52
	ldrd	r3, r0, [r4, #24]
	adds	r3, r3, r3
	adcs	r0, r0, r0
	orrs	r3, r3, r1
	strd	r3, r0, [r4, #24]
.L53:
	adds	r2, r2, #1
	strb	r2, [r4, #32]
	b	.L22
.L52:
	ldr	r3, [r4, #80]
	orr	r1, r1, r3, lsl #1
	str	r1, [r4, #80]
	b	.L53
	.size	subghz_protocol_decoder_somfy_keytis_feed, .-subghz_protocol_decoder_somfy_keytis_feed
	.section	.rodata.subghz_protocol_somfy_keytis_gen_data.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC19:
	.ascii	"SubGhzProtocolSomfyKeytis\000"
	.section	.text.subghz_protocol_somfy_keytis_gen_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_somfy_keytis_gen_data, %function
subghz_protocol_somfy_keytis_gen_data:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	mov	r4, r0
	strb	r1, [sp, #7]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L77
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L77:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	cmp	r5, #1
	bne	.L78
	cmp	r0, #3
	beq	.L88
	cmp	r0, #4
	it	eq
	moveq	r0, #3
.L78:
	strb	r0, [sp, #7]
	add	r0, sp, #7
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L79
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L100
	ldr	r1, .L100+4
	movs	r0, #5
	bl	furi_log_print_format
.L79:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L100+8
	cmp	r0, r3
	beq	.L80
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L81
	ldr	r5, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r5
	cmp	r0, #65536
	bcc	.L82
.L83:
	movs	r3, #0
.L99:
	str	r3, [r4, #56]
.L81:
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	orn	r3, r3, #95
	strb	r3, [sp, #12]
	movs	r3, #240
	strb	r3, [sp, #13]
	ldrh	r3, [r4, #56]
	rev16	r3, r3
	strh	r3, [sp, #14]	@ movhi
	ldr	r3, [r4, #48]
	strb	r3, [sp, #18]
	lsrs	r2, r3, #16
	strb	r2, [sp, #16]
	add	r0, sp, #12
	lsrs	r2, r3, #8
	movs	r3, #0
	strb	r2, [sp, #17]
	mov	r5, r0
	mov	r2, r3
.L85:
	ldrb	r1, [r5], #1	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	eor	r1, r1, r1, lsr #4
	cmp	r3, #7
	eor	r2, r2, r1
	bne	.L85
	orn	r2, r2, #15
	strb	r2, [sp, #13]
	movs	r3, #1
	mov	r2, r0
.L86:
	ldrb	r1, [r2, #1]	@ zero_extendqisi2
	ldrb	r5, [r2]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	eors	r1, r1, r5
	cmp	r3, #7
	strb	r1, [r2, #1]!
	bne	.L86
	movs	r2, #0
	mov	r1, r2
	mov	r3, r2
.L87:
	adds	r2, r2, #1
	ldrb	r5, [r0], #1	@ zero_extendqisi2
	uxtb	r2, r2
	lsls	r3, r3, #8
	cmp	r2, #7
	orr	r3, r3, r1, lsr #24
	orr	r1, r5, r1, lsl #8
	bne	.L87
	strd	r1, r3, [r4, #32]
	ldr	r3, .L100+12
	str	r3, [r4, #64]
	movs	r0, #1
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L88:
	movs	r0, #4
	b	.L78
.L82:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L99
.L80:
	ldr	r3, [r4, #56]
	adds	r2, r3, #1
	cmp	r2, #65536
	bcs	.L83
	cbz	r3, .L84
	movw	r1, #65534
	cmp	r3, r1
	beq	.L84
	str	r1, [r4, #56]
	b	.L81
.L84:
	str	r2, [r4, #56]
	b	.L81
.L101:
	.align	2
.L100:
	.word	.LC18
	.word	.LC19
	.word	-2147483647
	.word	12845081
	.size	subghz_protocol_somfy_keytis_gen_data, .-subghz_protocol_somfy_keytis_gen_data
	.section	.text.subghz_protocol_somfy_keytis_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_somfy_keytis_check_remote_controller, %function
subghz_protocol_somfy_keytis_check_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r1, r2, [r0, #8]
	lsrs	r3, r1, #8
	orr	r3, r3, r2, lsl #24
	eor	r2, r2, r2, lsr #8
	eors	r3, r3, r1
	ubfx	r1, r2, #16, #4
	push	{r4, lr}
	strb	r1, [r0, #30]
	lsrs	r1, r3, #24
	orr	r1, r1, r2, lsl #8
	uxth	r1, r1
	bic	r3, r3, #-16777216
	str	r1, [r0, #32]
	str	r3, [r0, #24]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L103
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L103:
	pop	{r4, lr}
	movs	r0, #1
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_somfy_keytis_check_remote_controller, .-subghz_protocol_somfy_keytis_check_remote_controller
	.section	.text.subghz_protocol_decoder_somfy_keytis_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_keytis_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_keytis_get_hash_data, %function
subghz_protocol_decoder_somfy_keytis_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_somfy_keytis_get_hash_data, .-subghz_protocol_decoder_somfy_keytis_get_hash_data
	.section	.rodata.subghz_protocol_decoder_somfy_keytis_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC21:
	.ascii	"%s %db\015\012%lX%08lX%06lX\015\012Sn:0x%06lX \015\012"
	.ascii	"Cnt:%04lX\015\012Btn:%X - %s\015\012\000"
	.section	.text.subghz_protocol_decoder_somfy_keytis_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_keytis_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_keytis_get_string, %function
subghz_protocol_decoder_somfy_keytis_get_string:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #108
	mov	r4, r0
	adds	r0, r0, #40
	str	r1, [sp, #36]
	bl	subghz_protocol_somfy_keytis_check_remote_controller
	ldr	r3, .L108
	ldr	r5, .L108+4
	ldrb	r6, [r4, #70]	@ zero_extendqisi2
	ldr	ip, [r4, #72]
	str	ip, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #16
	strb	r2, [r3, #9]
	mov	r2, #260
	strb	r6, [r3, #11]
	strh	r2, [r3, #14]	@ movhi
	ldmia	r5!, {r0, r1, r2, r3}
	ldrd	r9, r7, [r4, #48]
	ldr	lr, [r4, #40]
	ldrh	r8, [r4, #68]
	ldr	r10, [r4, #80]
	ldr	fp, [r4, #64]
	add	r4, sp, #40
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	cmp	r6, #15
	ittet	ls
	addls	r3, sp, #104
	addls	r3, r3, r6, lsl #2
	ldrhi	r3, .L108+8
	ldrls	r3, [r3, #-64]
	ldr	r1, .L108+12
	ldr	r0, [sp, #36]
	str	r7, [sp]
	strd	r6, r3, [sp, #20]
	strd	fp, ip, [sp, #12]
	strd	r9, r10, [sp, #4]
	mov	r3, r8
	mov	r2, lr
	bl	furi_string_cat_printf
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L109:
	.align	2
.L108:
	.word	subghz_block_generic_global
	.word	.LANCHOR0
	.word	.LC0
	.word	.LC21
	.size	subghz_protocol_decoder_somfy_keytis_get_string, .-subghz_protocol_decoder_somfy_keytis_get_string
	.section	.rodata.subghz_protocol_decoder_somfy_keytis_serialize.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"Duration_Counter\000"
.LC23:
	.ascii	"Unable to add Duration_Counter\000"
	.section	.text.subghz_protocol_decoder_somfy_keytis_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_keytis_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_keytis_serialize, %function
subghz_protocol_decoder_somfy_keytis_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	cbnz	r0, .L110
	ldr	r1, .L112
	movs	r3, #1
	add	r2, r5, #80
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L110
	ldr	r2, .L112+4
	ldr	r1, .L112+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L110:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L113:
	.align	2
.L112:
	.word	.LC22
	.word	.LC23
	.word	.LC19
	.size	subghz_protocol_decoder_somfy_keytis_serialize, .-subghz_protocol_decoder_somfy_keytis_serialize
	.section	.rodata.subghz_protocol_decoder_somfy_keytis_deserialize.str1.1,"aMS",%progbits,1
.LC24:
	.ascii	"Rewind error\000"
.LC25:
	.ascii	"Missing Duration_Counter\000"
	.section	.text.subghz_protocol_decoder_somfy_keytis_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_somfy_keytis_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_somfy_keytis_deserialize, %function
subghz_protocol_decoder_somfy_keytis_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #80
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L114
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L116
	ldr	r2, .L119
.L118:
	ldr	r1, .L119+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L114:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L116:
	ldr	r1, .L119+8
	movs	r3, #1
	add	r2, r6, #80
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	bne	.L114
	ldr	r2, .L119+12
	b	.L118
.L120:
	.align	2
.L119:
	.word	.LC24
	.word	.LC19
	.word	.LC22
	.word	.LC25
	.size	subghz_protocol_decoder_somfy_keytis_deserialize, .-subghz_protocol_decoder_somfy_keytis_deserialize
	.section	.rodata.subghz_protocol_encoder_somfy_keytis_deserialize.str1.1,"aMS",%progbits,1
.LC26:
	.ascii	"Deserialize error\000"
.LC27:
	.ascii	"Repeat\000"
.LC28:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC29:
	.ascii	"Key\000"
.LC30:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_somfy_keytis_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_keytis_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_keytis_deserialize, %function
subghz_protocol_encoder_somfy_keytis_deserialize:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r5, r0, #24
	sub	sp, sp, #36
	mov	r4, r0
	mov	r0, r5
	str	r1, [sp, #8]
	bl	subghz_block_generic_deserialize
	str	r0, [sp, #4]
	cbz	r0, .L122
	ldr	r2, .L173
.L172:
	ldr	r1, .L173+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r3, #-1
	str	r3, [sp, #4]
.L121:
	ldr	r0, [sp, #4]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L122:
	ldr	r1, .L173+8
	ldr	r0, [sp, #8]
	movs	r3, #1
	add	r2, r4, #8
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	subghz_protocol_somfy_keytis_check_remote_controller
	ldrb	r1, [r4, #54]	@ zero_extendqisi2
	mov	r0, r4
	bl	subghz_protocol_somfy_keytis_gen_data
	cmp	r0, #0
	beq	.L124
	ldr	r3, [r4, #20]
	ldr	r2, .L173+12
	ldr	r7, .L173+16
	ldr	r5, .L173+20
	ldr	r0, .L173+24
	strd	r7, r2, [r3]
	add	r1, r3, #104
	add	r2, r3, #8
.L125:
	strd	r5, r0, [r2]
	adds	r2, r2, #8
	cmp	r1, r2
	bne	.L125
	ldr	r2, .L173+28
	ldr	lr, .L173+36
	ldr	r9, .L173+40
	strd	r2, lr, [r3, #104]
	ldrh	r2, [r4, #52]
	subs	r2, r2, #24
	uxtb	r2, r2
	subs	r2, r2, #1
	str	r2, [sp, #16]
	mov	r0, r2
	mvn	fp, #-1073741824
	movs	r2, #28
.L126:
	add	r5, r2, fp
	add	r1, r3, r5, lsl #2
	lsls	r6, r5, #2
	ldrb	r7, [r1, #3]	@ zero_extendqisi2
	add	r1, r6, #8
	str	r1, [sp, #12]
	adds	r1, r0, #1
	and	r7, r7, #192
	add	ip, r6, #4
	bne	.L132
	ldr	r1, [r4, #64]
	ldr	r10, .L173+40
	ldr	ip, .L173+36
	str	r1, [sp, #12]
	movs	r5, #23
	mvn	lr, #-1073741824
.L138:
	add	r0, r2, lr
	add	r6, r3, r0, lsl #2
	ldr	r7, [sp, #12]
	ldrb	r8, [r6, #3]	@ zero_extendqisi2
	lsr	r9, r7, r5
	lsls	r1, r0, #2
	tst	r9, #1
	add	r6, r1, #4
	and	r8, r8, #192
	add	r1, r1, #8
	beq	.L133
	cmp	r8, #64
	bne	.L134
	ldr	r1, [r3, r0, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	mov	r8, #2
.L137:
	ldr	r9, [r3, r0, lsl #2]
	lsl	r8, r8, #30
	bfi	r9, r1, #0, #30
	orr	r1, r8, #640
	str	r9, [r3, r0, lsl #2]
	str	r1, [r3, r6]
	adds	r2, r2, #1
.L135:
	subs	r5, r5, #1
	bcs	.L138
	add	r1, r2, #1073741824
	subs	r1, r1, #1
	add	r5, r3, r1, lsl #2
	ldr	ip, .L173+40
	ldrb	r0, [r5, #3]	@ zero_extendqisi2
	and	r0, r0, #192
	cmp	r0, #64
	iteet	eq
	ldreq	r0, [r3, r1, lsl #2]
	ldrne	r1, .L173+32
	strne	r1, [r5, #4]
	ubfxeq	r5, r0, #0, #30
	ittt	eq
	addeq	r5, r5, #1920
	bfieq	r0, r5, #0, #30
	streq	r0, [r3, r1, lsl #2]
	mov	r1, #2
	it	ne
	addne	r2, r2, #1
	str	r1, [sp, #20]
	mvn	fp, #-1073741824
.L141:
	add	r1, r3, r2, lsl #2
	add	r0, r3, #48
	add	r0, r0, r2, lsl #2
	mov	r5, r1
.L142:
	ldr	r7, .L173+20
	str	r7, [r1]
	add	r7, r7, #-1073741824
	str	r7, [r1, #4]
	adds	r1, r1, #8
	cmp	r0, r1
	bne	.L142
	ldr	r1, .L173+28
	str	r1, [r5, #48]
	ldr	r0, [sp, #16]
	ldr	r1, .L173+36
	str	r1, [r5, #52]
	adds	r2, r2, #14
.L143:
	add	r5, r2, fp
	add	r1, r3, r5, lsl #2
	lsls	r7, r5, #2
	ldrb	lr, [r1, #3]	@ zero_extendqisi2
	adds	r1, r0, #1
	and	lr, lr, #192
	add	r8, r7, #4
	bne	.L149
	movs	r7, #23
.L155:
	add	r0, r2, fp
	ldr	r6, [sp, #12]
	add	lr, r3, r0, lsl #2
	lsr	r8, r6, r7
	ldrb	r1, [lr, #3]	@ zero_extendqisi2
	lsls	r5, r0, #2
	tst	r8, #1
	and	r1, r1, #192
	add	r5, r5, #4
	beq	.L150
	cmp	r1, #64
	bne	.L151
	ldr	r1, [r3, r0, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	mov	lr, #2
.L154:
	ldr	r8, [r3, r0, lsl #2]
	lsl	lr, lr, #30
	bfi	r8, r1, #0, #30
	orr	r1, lr, #640
	str	r8, [r3, r0, lsl #2]
	str	r1, [r3, r5]
	adds	r2, r2, #1
.L152:
	subs	r7, r7, #1
	bcs	.L155
	add	r0, r2, fp
	add	r5, r3, r0, lsl #2
	ldrb	r1, [r5, #3]	@ zero_extendqisi2
	and	r1, r1, #192
	cmp	r1, #64
	iteet	eq
	ldreq	r1, [r3, r0, lsl #2]
	ldrne	r1, .L173+32
	strne	r1, [r5, #4]
	ubfxeq	r5, r1, #0, #30
	ittt	eq
	addeq	r5, r5, #1920
	bfieq	r1, r5, #0, #30
	streq	r1, [r3, r0, lsl #2]
	ldr	r1, [sp, #20]
	it	ne
	addne	r2, r2, #1
	cmp	r1, #1
	beq	.L158
	movs	r1, #1
	str	r1, [sp, #20]
	b	.L141
.L132:
	ldr	r6, [r4, #36]
	ldr	r1, [r4, #32]
	rsb	r10, r0, #32
	lsl	r10, r6, r10
	sub	r8, r0, #32
	lsrs	r1, r1, r0
	lsr	r8, r6, r8
	orr	r1, r1, r10
	orr	r1, r1, r8
	lsls	r6, r1, #31
	bpl	.L127
	cmp	r7, #64
	bne	.L128
	ldr	r1, [r3, r5, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	movs	r6, #2
.L131:
	ldr	r7, [r3, r5, lsl #2]
	lsls	r6, r6, #30
	bfi	r7, r1, #0, #30
	orr	r6, r6, #640
	str	r7, [r3, r5, lsl #2]
	str	r6, [r3, ip]
	adds	r2, r2, #1
.L129:
	subs	r0, r0, #1
	b	.L126
.L128:
	ldr	r1, [sp, #12]
	str	lr, [r3, ip]
	adds	r2, r2, #2
	str	r9, [r3, r1]
	b	.L129
.L127:
	cmp	r7, #128
	bne	.L130
	ldr	r1, [r3, r5, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	movs	r6, #1
	b	.L131
.L130:
	ldr	r1, [sp, #12]
	str	r9, [r3, ip]
	adds	r2, r2, #2
	str	lr, [r3, r1]
	b	.L129
.L134:
	str	ip, [r3, r6]
	adds	r2, r2, #2
	str	r10, [r3, r1]
	b	.L135
.L133:
	cmp	r8, #128
	bne	.L136
	ldr	r1, [r3, r0, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	mov	r8, #1
	b	.L137
.L136:
	str	r10, [r3, r6]
	adds	r2, r2, #2
	str	ip, [r3, r1]
	b	.L135
.L174:
	.align	2
.L173:
	.word	.LC26
	.word	.LC19
	.word	.LC27
	.word	1073831389
	.word	-2147474233
	.word	-2147481088
	.word	1073744384
	.word	-2147479098
	.word	1073743744
	.word	1073742464
	.word	-2147483008
.L149:
	ldr	r6, [r4, #36]
	ldr	r1, [r4, #32]
	rsb	r10, r0, #32
	lsl	r10, r6, r10
	sub	r9, r0, #32
	lsrs	r1, r1, r0
	lsr	r9, r6, r9
	orr	r1, r1, r10
	orr	r1, r1, r9
	lsls	r6, r1, #31
	add	r7, r7, #8
	bpl	.L144
	cmp	lr, #64
	bne	.L145
	ldr	r1, [r3, r5, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	movs	r7, #2
.L148:
	ldr	lr, [r3, r5, lsl #2]
	lsls	r7, r7, #30
	bfi	lr, r1, #0, #30
	orr	r7, r7, #640
	str	lr, [r3, r5, lsl #2]
	str	r7, [r3, r8]
	adds	r2, r2, #1
.L146:
	subs	r0, r0, #1
	b	.L143
.L145:
	ldr	r1, .L175
	str	r1, [r3, r8]
	adds	r2, r2, #2
	str	ip, [r3, r7]
	b	.L146
.L144:
	cmp	lr, #128
	bne	.L147
	ldr	r1, [r3, r5, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	movs	r7, #1
	b	.L148
.L147:
	ldr	r1, .L175
	str	ip, [r3, r8]
	adds	r2, r2, #2
	str	r1, [r3, r7]
	b	.L146
.L151:
	ldr	r1, .L175
	str	r1, [r3, r5]
	adds	r2, r2, #2
	str	ip, [lr, #8]
	b	.L152
.L150:
	cmp	r1, #128
	bne	.L153
	ldr	r1, [r3, r0, lsl #2]
	lsls	r1, r1, #1
	bic	r1, r1, #-1073741824
	bic	r1, r1, #1
	mov	lr, #1
	b	.L154
.L153:
	ldr	r1, .L175
	str	ip, [r3, r5]
	adds	r2, r2, #2
	str	r1, [lr, #8]
	b	.L152
.L158:
	add	r5, r2, #1073741824
	subs	r5, r5, #1
	ldr	r1, [r3, r5, lsl #2]
	ubfx	r0, r1, #0, #30
	add	r0, r0, #28416
	adds	r0, r0, #79
	bfi	r1, r0, #0, #30
	str	r1, [r3, r5, lsl #2]
	ldr	r3, [r4, #16]
	cmp	r3, r2
	bcs	.L159
	ldr	r2, .L175+4
	ldr	r1, .L175+8
	movs	r0, #2
	bl	furi_log_print_format
.L124:
	ldr	r0, [sp, #8]
	bl	flipper_format_rewind
	cbnz	r0, .L160
	ldr	r2, .L175+12
	b	.L172
.L159:
	str	r2, [r4, #16]
	b	.L124
.L160:
	movs	r3, #0
	strd	r3, r3, [sp, #24]
	ldrd	r7, r6, [r4, #32]
	add	r5, sp, #32
.L161:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, r7, r3
	lsl	r0, r6, r0
	orrs	r2, r2, r0
	lsr	r1, r6, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r5, #-1]!
	bne	.L161
	ldr	r1, .L175+16
	ldr	r0, [sp, #8]
	movs	r3, #8
	add	r2, sp, #24
	bl	flipper_format_update_hex
	cbnz	r0, .L162
	ldr	r2, .L175+20
	b	.L172
.L162:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L121
.L176:
	.align	2
.L175:
	.word	1073742464
	.word	.LC28
	.word	.LC19
	.word	.LC24
	.word	.LC29
	.word	.LC30
	.size	subghz_protocol_encoder_somfy_keytis_deserialize, .-subghz_protocol_encoder_somfy_keytis_deserialize
	.section	.text.subghz_protocol_somfy_keytis_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_somfy_keytis_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_somfy_keytis_create_data, %function
subghz_protocol_somfy_keytis_create_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	str	r2, [r0, #48]
	ldrh	r2, [sp, #16]
	str	r2, [r0, #56]
	movs	r2, #80
	mov	r6, r1
	mov	r4, r0
	mov	r1, r3
	strh	r2, [r0, #52]	@ movhi
	bl	subghz_protocol_somfy_keytis_gen_data
	ldr	r2, [sp, #20]
	mov	r1, r6
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	mov	r5, r0
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L178
	ldr	r2, .L182
.L181:
	ldr	r1, .L182+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L179:
	clz	r0, r5
	lsrs	r0, r0, #5
	pop	{r4, r5, r6, pc}
.L178:
	cmp	r5, #0
	bne	.L179
	ldr	r1, .L182+8
	movs	r3, #1
	add	r2, r4, #64
	mov	r0, r6
	bl	flipper_format_insert_or_update_uint32
	cmp	r0, #0
	bne	.L179
	ldr	r2, .L182+12
	b	.L181
.L183:
	.align	2
.L182:
	.word	.LC24
	.word	.LC19
	.word	.LC22
	.word	.LC23
	.size	subghz_protocol_somfy_keytis_create_data, .-subghz_protocol_somfy_keytis_create_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"0x01\000"
.LC2:
	.ascii	"0x02\000"
.LC3:
	.ascii	"Prog\000"
.LC4:
	.ascii	"Key_1\000"
.LC5:
	.ascii	"0x05\000"
.LC6:
	.ascii	"0x06\000"
.LC7:
	.ascii	"0x07\000"
.LC8:
	.ascii	"0x08\000"
.LC9:
	.ascii	"0x09\000"
.LC10:
	.ascii	"0x0A\000"
.LC11:
	.ascii	"0x0B\000"
.LC12:
	.ascii	"0x0C\000"
.LC13:
	.ascii	"0x0D\000"
.LC14:
	.ascii	"0x0E\000"
.LC15:
	.ascii	"0x0F\000"
	.global	subghz_protocol_somfy_keytis_encoder
	.section	.rodata.subghz_protocol_somfy_keytis_encoder,"a"
	.align	2
	.type	subghz_protocol_somfy_keytis_encoder, %object
	.size	subghz_protocol_somfy_keytis_encoder, 20
subghz_protocol_somfy_keytis_encoder:
	.word	subghz_protocol_encoder_somfy_keytis_alloc
	.word	subghz_protocol_encoder_somfy_keytis_free
	.word	subghz_protocol_encoder_somfy_keytis_deserialize
	.word	subghz_protocol_encoder_somfy_keytis_stop
	.word	subghz_protocol_encoder_somfy_keytis_yield
	.global	subghz_protocol_somfy_keytis
	.section	.rodata.subghz_protocol_somfy_keytis,"a"
	.align	2
	.type	subghz_protocol_somfy_keytis, %object
	.size	subghz_protocol_somfy_keytis, 20
subghz_protocol_somfy_keytis:
	.word	.LC17
	.byte	2
	.space	1
	.short	698
	.word	subghz_protocol_somfy_keytis_encoder
	.word	subghz_protocol_somfy_keytis_decoder
	.space	4
	.global	subghz_protocol_somfy_keytis_decoder
	.section	.rodata.subghz_protocol_somfy_keytis_decoder,"a"
	.align	2
	.type	subghz_protocol_somfy_keytis_decoder, %object
	.size	subghz_protocol_somfy_keytis_decoder, 40
subghz_protocol_somfy_keytis_decoder:
	.word	subghz_protocol_decoder_somfy_keytis_alloc
	.word	subghz_protocol_decoder_somfy_keytis_free
	.word	subghz_protocol_decoder_somfy_keytis_feed
	.word	subghz_protocol_decoder_somfy_keytis_reset
	.word	0
	.word	subghz_protocol_decoder_somfy_keytis_get_string
	.word	subghz_protocol_decoder_somfy_keytis_serialize
	.word	subghz_protocol_decoder_somfy_keytis_deserialize
	.word	subghz_protocol_decoder_somfy_keytis_get_hash_data
	.word	0
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC20:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
