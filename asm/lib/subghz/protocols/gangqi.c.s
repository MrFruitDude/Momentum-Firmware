@ Main firmware build of lib/subghz/protocols/gangqi.c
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
	.file	"gangqi.c"
	.text
	.section	.text.subghz_protocol_encoder_gangqi_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gangqi_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gangqi_stop, %function
subghz_protocol_encoder_gangqi_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_gangqi_stop, .-subghz_protocol_encoder_gangqi_stop
	.section	.text.subghz_protocol_encoder_gangqi_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gangqi_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gangqi_yield, %function
subghz_protocol_encoder_gangqi_yield:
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
	.size	subghz_protocol_encoder_gangqi_yield, .-subghz_protocol_encoder_gangqi_yield
	.section	.text.subghz_protocol_decoder_gangqi_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_reset, %function
subghz_protocol_decoder_gangqi_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_gangqi_reset, .-subghz_protocol_decoder_gangqi_reset
	.section	.rodata.subghz_protocol_encoder_gangqi_alloc.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"GangQi\000"
	.section	.text.subghz_protocol_encoder_gangqi_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gangqi_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gangqi_alloc, %function
subghz_protocol_encoder_gangqi_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	mov	r3, #256
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #1024
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_gangqi
	.word	.LC17
	.size	subghz_protocol_encoder_gangqi_alloc, .-subghz_protocol_encoder_gangqi_alloc
	.section	.text.subghz_protocol_decoder_gangqi_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_alloc, %function
subghz_protocol_decoder_gangqi_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #88
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_gangqi
	.word	.LC17
	.size	subghz_protocol_decoder_gangqi_alloc, .-subghz_protocol_decoder_gangqi_alloc
	.section	.text.subghz_protocol_encoder_gangqi_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gangqi_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gangqi_free, %function
subghz_protocol_encoder_gangqi_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_gangqi_free, .-subghz_protocol_encoder_gangqi_free
	.section	.text.subghz_protocol_decoder_gangqi_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_free, %function
subghz_protocol_decoder_gangqi_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_gangqi_free, .-subghz_protocol_decoder_gangqi_free
	.section	.text.subghz_protocol_decoder_gangqi_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_deserialize, %function
subghz_protocol_decoder_gangqi_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #34
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_gangqi_deserialize, .-subghz_protocol_decoder_gangqi_deserialize
	.section	.text.subghz_protocol_gangqi_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_gangqi_remote_controller, %function
subghz_protocol_gangqi_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r2, [r0, #8]
	ubfx	r1, r3, #10, #4
	lsrs	r3, r3, #16
	orr	r3, r3, r2, lsl #16
	ubfx	r3, r3, #0, #20
	push	{r4, lr}
	strb	r1, [r0, #30]
	str	r3, [r0, #24]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L24
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L24:
	pop	{r4, lr}
	movs	r0, #3
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_gangqi_remote_controller, .-subghz_protocol_gangqi_remote_controller
	.section	.rodata.subghz_protocol_encoder_gangqi_deserialize.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"Repeat\000"
.LC19:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC20:
	.ascii	"SubGhzProtocolGangQi\000"
.LC21:
	.ascii	"Rewind error\000"
.LC22:
	.ascii	"Key\000"
.LC23:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_gangqi_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gangqi_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gangqi_deserialize, %function
subghz_protocol_encoder_gangqi_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r4, r0, #24
	sub	sp, sp, #20
	mov	r5, r0
	movs	r2, #34
	mov	r0, r4
	mov	r7, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	str	r0, [sp, #4]
	cmp	r0, #0
	bne	.L25
	movs	r3, #1
	ldr	r1, .L62
	add	r2, r5, #8
	mov	r0, r7
	bl	flipper_format_read_uint32
	mov	r0, r4
	bl	subghz_protocol_gangqi_remote_controller
	bl	subghz_custom_btn_get
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r4, .L27
	cmp	r4, #1
	bne	.L28
	subs	r2, r0, #7
	cmp	r2, #7
	bhi	.L27
	tbb	[pc, r2]
.L30:
	.byte	(.L45-.L30)/2
	.byte	(.L27-.L30)/2
	.byte	(.L27-.L30)/2
	.byte	(.L27-.L30)/2
	.byte	(.L45-.L30)/2
	.byte	(.L27-.L30)/2
	.byte	(.L46-.L30)/2
	.byte	(.L45-.L30)/2
	.p2align 1
.L28:
	cmp	r4, #2
	bne	.L32
	cmp	r0, #11
	beq	.L46
	bhi	.L33
	cmp	r0, #7
	it	eq
	moveq	r3, #14
.L27:
	mov	r0, r5
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L35
	ldrb	r3, [r5, #54]	@ zero_extendqisi2
	ldr	r2, .L62+4
	ldr	r1, .L62+8
	movs	r0, #5
	bl	furi_log_print_format
.L35:
	ldrd	r3, r6, [r5, #32]
	ldrb	r0, [r5, #54]	@ zero_extendqisi2
	ldrb	r8, [r5, #52]	@ zero_extendqisi2
	lsrs	r1, r3, #18
	orn	r2, r0, #47
	orr	r1, r1, r6, lsl #14
	rsb	r2, r2, #200
	subs	r2, r2, r1
	bic	r3, r3, #16320
	sub	r2, r2, r1, lsr #8
	bic	r3, r3, #63
	and	r2, r2, #255
	orr	r3, r3, r0, lsl #10
	orr	r3, r3, r2, lsl #2
	str	r3, [r5, #32]
	mov	r4, r8
	movs	r2, #0
.L36:
	cmp	r4, #0
	bne	.L40
	lsl	r3, r8, #1
	str	r3, [r5, #16]
	mov	r0, r7
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L41
	ldr	r2, .L62+12
.L61:
	ldr	r1, .L62+8
	movs	r0, #2
	bl	furi_log_print_format
.L25:
	ldr	r0, [sp, #4]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L33:
	sub	r2, r0, #13
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #11
	b	.L27
.L32:
	cmp	r4, #3
	bne	.L27
	cmp	r0, #11
	beq	.L48
	bhi	.L34
	cmp	r0, #7
	it	eq
	moveq	r3, #11
	b	.L27
.L34:
	sub	r2, r0, #13
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #7
	b	.L27
.L45:
	movs	r3, #13
	b	.L27
.L46:
	movs	r3, #14
	b	.L27
.L48:
	movs	r3, #7
	b	.L27
.L37:
	cmp	r4, #1
	beq	.L51
	mov	r4, #500
	mov	r1, #1200
.L39:
	orr	r4, r4, #-2147483648
	orr	r1, r1, #1073741824
	str	r4, [fp]
	str	r1, [ip, r10]
	mov	r4, r0
.L40:
	subs	r0, r4, #1
	rsb	r9, r4, #33
	sub	lr, r4, #33
	lsr	r1, r3, r0
	lsl	r9, r6, r9
	orr	r1, r1, r9
	lsr	lr, r6, lr
	ldr	ip, [r5, #20]
	orr	r1, r1, lr
	tst	r1, #1
	add	fp, ip, r2
	add	r10, r2, #4
	uxtb	r4, r4
	add	r2, r2, #8
	beq	.L37
	cmp	r4, #1
	beq	.L50
	mov	r4, #1200
	mov	r1, #500
	b	.L39
.L50:
	mov	r1, #1200
.L38:
	orr	r1, r1, #-2147483648
	str	r1, [fp]
	ldr	r1, .L62+16
	str	r1, [ip, r10]
	mov	r4, r0
	b	.L36
.L51:
	mov	r1, #500
	b	.L38
.L41:
	strd	r4, r4, [sp, #8]
	ldrd	ip, r6, [r5, #32]
	add	r0, sp, #16
.L42:
	rsb	r1, r4, #32
	sub	r2, r4, #32
	lsr	r3, ip, r4
	lsl	r1, r6, r1
	orrs	r3, r3, r1
	lsr	r2, r6, r2
	adds	r4, r4, #8
	orrs	r3, r3, r2
	cmp	r4, #64
	strb	r3, [r0, #-1]!
	bne	.L42
	movs	r3, #8
	ldr	r1, .L62+20
	add	r2, sp, r3
	mov	r0, r7
	bl	flipper_format_update_hex
	cbnz	r0, .L43
	ldr	r2, .L62+24
	b	.L61
.L43:
	movs	r3, #1
	strb	r3, [r5, #4]
	b	.L25
.L63:
	.align	2
.L62:
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	1073744024
	.word	.LC22
	.word	.LC23
	.size	subghz_protocol_encoder_gangqi_deserialize, .-subghz_protocol_encoder_gangqi_deserialize
	.section	.text.subghz_protocol_decoder_gangqi_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_feed, %function
subghz_protocol_decoder_gangqi_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L65
	cmp	r3, #2
	beq	.L66
	cbnz	r3, .L64
	cbnz	r1, .L64
	ldr	r3, [sp, #4]
	cmp	r3, #2400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2400
	subcs	r3, r3, #2400
	cmp	r3, #600
	bcs	.L64
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L98:
	movs	r3, #1
	b	.L96
.L65:
	cbz	r1, .L70
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L96:
	str	r3, [r4, #16]
.L64:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L70:
	movs	r3, #0
	b	.L96
.L66:
	cmp	r1, #0
	bne	.L70
	ldr	r3, [r0, #20]
	cmp	r3, #500
	bcs	.L71
	rsb	r1, r3, #500
	cmp	r1, #199
	bls	.L72
.L73:
	ldr	r3, [sp, #4]
	cmp	r3, #2400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2400
	subcs	r3, r3, #2400
	cmp	r3, #600
	bcs	.L70
	cmp	r1, #199
	bhi	.L83
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L83:
	ldr	r3, [r4, #20]
	cmp	r3, #1200
	ite	cc
	rsbcc	r3, r3, #1200
	subcs	r3, r3, #1200
	cmp	r3, #199
	bhi	.L86
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L86:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #34
	bne	.L88
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L88
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L88:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L96
.L71:
	sub	r1, r3, #500
	cmp	r1, #199
	bhi	.L74
.L72:
	ldr	r2, [sp, #4]
	cmp	r2, #1200
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #1200
	subcs	r2, r2, #1200
	cmp	r2, #199
	bhi	.L74
	movs	r1, #0
.L97:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L98
.L74:
	cmp	r3, #1200
	ite	cc
	rsbcc	r3, r3, #1200
	subcs	r3, r3, #1200
	cmp	r3, #199
	bhi	.L73
	ldr	r3, [sp, #4]
	cmp	r3, #500
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #199
	bhi	.L73
	movs	r1, #1
	b	.L97
	.size	subghz_protocol_decoder_gangqi_feed, .-subghz_protocol_decoder_gangqi_feed
	.section	.text.subghz_protocol_decoder_gangqi_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_get_hash_data, %function
subghz_protocol_decoder_gangqi_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_gangqi_get_hash_data, .-subghz_protocol_decoder_gangqi_get_hash_data
	.section	.text.subghz_protocol_decoder_gangqi_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_serialize, %function
subghz_protocol_decoder_gangqi_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_gangqi_serialize, .-subghz_protocol_decoder_gangqi_serialize
	.section	.rodata.subghz_protocol_decoder_gangqi_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC25:
	.ascii	"%s %db\015\012Key: 0x%X%08lX\015\012Serial: 0x%05lX"
	.ascii	"\015\012Sum: 0x%02X   Sum2: 0x%02X\015\012Btn: 0x%0"
	.ascii	"1X - %s\015\012\000"
	.section	.text.subghz_protocol_decoder_gangqi_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gangqi_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gangqi_get_string, %function
subghz_protocol_decoder_gangqi_get_string:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #108
	adds	r0, r0, #40
	mov	r8, r1
	bl	subghz_protocol_gangqi_remote_controller
	ldrd	lr, r2, [r4, #48]
	ldrb	r7, [r4, #70]	@ zero_extendqisi2
	ldr	r5, .L104
	ldrh	r10, [r4, #68]
	ldr	fp, [r4, #64]
	lsr	r3, lr, #18
	orr	r3, r3, r2, lsl #14
	orn	r6, r7, #47
	add	r6, r6, r3
	add	r6, r6, r3, lsr #8
	ldr	r3, .L104+4
	mov	r1, #260
	strb	r7, [r3, #11]
	strh	r1, [r3, #14]	@ movhi
	ldr	r3, [r4, #40]
	str	r3, [sp, #36]
	uxtb	r9, r2
	ldmia	r5!, {r0, r1, r2, r3}
	add	r4, sp, #40
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	cmp	r7, #15
	itt	ls
	addls	r3, sp, #104
	addls	r3, r3, r7, lsl #2
	and	r6, r6, #255
	ite	ls
	ldrls	r3, [r3, #-64]
	ldrhi	r3, .L104+8
	ldr	r2, [sp, #36]
	ldr	r1, .L104+12
	str	r9, [sp]
	rsb	ip, r6, #200
	adds	r6, r6, #2
	uxtb	ip, ip
	uxtb	r6, r6
	strd	r7, r3, [sp, #20]
	strd	ip, r6, [sp, #12]
	strd	lr, fp, [sp, #4]
	mov	r3, r10
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L105:
	.align	2
.L104:
	.word	.LANCHOR0
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC25
	.size	subghz_protocol_decoder_gangqi_get_string, .-subghz_protocol_decoder_gangqi_get_string
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Exit settings\000"
.LC2:
	.ascii	"Volume setting\000"
.LC3:
	.ascii	"0x3\000"
.LC4:
	.ascii	"Vibro sens. setting\000"
.LC5:
	.ascii	"Settings mode\000"
.LC6:
	.ascii	"Ringtone setting\000"
.LC7:
	.ascii	"Ring\000"
.LC8:
	.ascii	"0x8\000"
.LC9:
	.ascii	"0x9\000"
.LC10:
	.ascii	"0xA\000"
.LC11:
	.ascii	"Alarm\000"
.LC12:
	.ascii	"0xC\000"
.LC13:
	.ascii	"Arm\000"
.LC14:
	.ascii	"Disarm\000"
.LC15:
	.ascii	"0xF\000"
	.global	subghz_protocol_gangqi
	.section	.rodata.subghz_protocol_gangqi,"a"
	.align	2
	.type	subghz_protocol_gangqi, %object
	.size	subghz_protocol_gangqi, 20
subghz_protocol_gangqi:
	.word	.LC17
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_gangqi_encoder
	.word	subghz_protocol_gangqi_decoder
	.byte	2
	.space	3
	.global	subghz_protocol_gangqi_encoder
	.section	.rodata.subghz_protocol_gangqi_encoder,"a"
	.align	2
	.type	subghz_protocol_gangqi_encoder, %object
	.size	subghz_protocol_gangqi_encoder, 20
subghz_protocol_gangqi_encoder:
	.word	subghz_protocol_encoder_gangqi_alloc
	.word	subghz_protocol_encoder_gangqi_free
	.word	subghz_protocol_encoder_gangqi_deserialize
	.word	subghz_protocol_encoder_gangqi_stop
	.word	subghz_protocol_encoder_gangqi_yield
	.global	subghz_protocol_gangqi_decoder
	.section	.rodata.subghz_protocol_gangqi_decoder,"a"
	.align	2
	.type	subghz_protocol_gangqi_decoder, %object
	.size	subghz_protocol_gangqi_decoder, 40
subghz_protocol_gangqi_decoder:
	.word	subghz_protocol_decoder_gangqi_alloc
	.word	subghz_protocol_decoder_gangqi_free
	.word	subghz_protocol_decoder_gangqi_feed
	.word	subghz_protocol_decoder_gangqi_reset
	.word	0
	.word	subghz_protocol_decoder_gangqi_get_string
	.word	subghz_protocol_decoder_gangqi_serialize
	.word	subghz_protocol_decoder_gangqi_deserialize
	.word	subghz_protocol_decoder_gangqi_get_hash_data
	.word	0
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC24:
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
