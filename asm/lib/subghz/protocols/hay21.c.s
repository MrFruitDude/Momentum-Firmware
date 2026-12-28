@ Main firmware build of lib/subghz/protocols/hay21.c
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
	.file	"hay21.c"
	.text
	.section	.text.subghz_protocol_encoder_hay21_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hay21_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hay21_stop, %function
subghz_protocol_encoder_hay21_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_hay21_stop, .-subghz_protocol_encoder_hay21_stop
	.section	.text.subghz_protocol_encoder_hay21_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hay21_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hay21_yield, %function
subghz_protocol_encoder_hay21_yield:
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
	.size	subghz_protocol_encoder_hay21_yield, .-subghz_protocol_encoder_hay21_yield
	.section	.text.subghz_protocol_decoder_hay21_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_reset, %function
subghz_protocol_decoder_hay21_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_hay21_reset, .-subghz_protocol_decoder_hay21_reset
	.section	.rodata.subghz_protocol_encoder_hay21_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Hay21\000"
	.section	.text.subghz_protocol_encoder_hay21_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hay21_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hay21_alloc, %function
subghz_protocol_encoder_hay21_alloc:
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
	movs	r3, #64
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #256
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_hay21
	.word	.LC0
	.size	subghz_protocol_encoder_hay21_alloc, .-subghz_protocol_encoder_hay21_alloc
	.section	.text.subghz_protocol_decoder_hay21_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_alloc, %function
subghz_protocol_decoder_hay21_alloc:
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
	.word	subghz_protocol_hay21
	.word	.LC0
	.size	subghz_protocol_decoder_hay21_alloc, .-subghz_protocol_decoder_hay21_alloc
	.section	.text.subghz_protocol_encoder_hay21_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hay21_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hay21_free, %function
subghz_protocol_encoder_hay21_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_hay21_free, .-subghz_protocol_encoder_hay21_free
	.section	.text.subghz_protocol_decoder_hay21_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_free, %function
subghz_protocol_decoder_hay21_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_hay21_free, .-subghz_protocol_decoder_hay21_free
	.section	.text.subghz_protocol_decoder_hay21_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_deserialize, %function
subghz_protocol_decoder_hay21_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #21
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_hay21_deserialize, .-subghz_protocol_decoder_hay21_deserialize
	.section	.text.subghz_protocol_hay21_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_hay21_remote_controller, %function
subghz_protocol_hay21_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	lsrs	r2, r3, #13
	push	{r4, lr}
	strb	r2, [r0, #30]
	ubfx	r2, r3, #5, #8
	ubfx	r3, r3, #1, #4
	str	r2, [r0, #24]
	str	r3, [r0, #32]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L24
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L24:
	pop	{r4, lr}
	movs	r0, #2
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_hay21_remote_controller, .-subghz_protocol_hay21_remote_controller
	.section	.rodata.subghz_protocol_encoder_hay21_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Repeat\000"
.LC2:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC3:
	.ascii	"SubGhzProtocolHay21\000"
.LC4:
	.ascii	"Rewind error\000"
.LC5:
	.ascii	"Key\000"
.LC6:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_hay21_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hay21_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hay21_deserialize, %function
subghz_protocol_encoder_hay21_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r5, r0, #24
	sub	sp, sp, #20
	mov	r4, r0
	movs	r2, #21
	mov	r0, r5
	mov	r7, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	str	r0, [sp, #4]
	cmp	r0, #0
	bne	.L25
	movs	r3, #1
	ldr	r1, .L68
	add	r2, r4, #8
	mov	r0, r7
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	subghz_protocol_hay21_remote_controller
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L27
	cmp	r5, #1
	bne	.L28
	cmp	r0, #136
	beq	.L45
	cmp	r0, #195
	beq	.L45
	cmp	r0, #90
	it	eq
	moveq	r3, #195
.L27:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L29
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L68+4
	ldr	r1, .L68+8
	movs	r0, #5
	bl	furi_log_print_format
.L29:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L68+12
	cmp	r0, r3
	beq	.L30
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L31
	ldr	r5, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r5
	cmp	r0, #15
	bls	.L32
.L33:
	movs	r3, #0
.L66:
	str	r3, [r4, #56]
.L31:
	ldr	r2, [r4, #56]
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r6, [r4, #48]
	ldrb	r8, [r4, #52]	@ zero_extendqisi2
	lsls	r2, r2, #1
	orr	r2, r2, r3, lsl #13
	orr	r2, r2, r6, lsl #5
	orr	r2, r2, #1
	lsrs	r6, r6, #27
	strd	r2, r6, [r4, #32]
	mov	r5, r8
	movs	r3, #0
.L35:
	cmp	r5, #0
	bne	.L39
	lsl	r3, r8, #1
	str	r3, [r4, #16]
	mov	r0, r7
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L40
	ldr	r2, .L68+16
.L67:
	ldr	r1, .L68+8
	movs	r0, #2
	bl	furi_log_print_format
.L25:
	ldr	r0, [sp, #4]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L28:
	cmp	r5, #2
	bne	.L27
	cmp	r0, #136
	beq	.L47
	cmp	r0, #195
	beq	.L48
	cmp	r0, #90
	it	eq
	moveq	r3, #136
	b	.L27
.L45:
	movs	r3, #90
	b	.L27
.L47:
	movs	r3, #195
	b	.L27
.L48:
	movs	r3, #136
	b	.L27
.L32:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L66
.L30:
	ldr	r3, [r4, #56]
	adds	r2, r3, #1
	cmp	r2, #15
	bhi	.L33
	cbz	r3, .L34
	cmp	r3, #14
	beq	.L34
	movs	r3, #14
	b	.L66
.L34:
	str	r2, [r4, #56]
	b	.L31
.L36:
	cmp	r5, #1
	beq	.L51
	mov	r5, #300
	mov	r1, #700
.L38:
	orr	r5, r5, #-2147483648
	orr	r1, r1, #1073741824
	str	r5, [fp]
	str	r1, [ip, r10]
	mov	r5, r0
.L39:
	subs	r0, r5, #1
	rsb	r9, r5, #33
	sub	lr, r5, #33
	lsr	r1, r2, r0
	lsl	r9, r6, r9
	orr	r1, r1, r9
	lsr	lr, r6, lr
	ldr	ip, [r4, #20]
	orr	r1, r1, lr
	tst	r1, #1
	add	fp, ip, r3
	add	r10, r3, #4
	uxtb	r5, r5
	add	r3, r3, #8
	beq	.L36
	cmp	r5, #1
	beq	.L50
	mov	r5, #700
	mov	r1, #300
	b	.L38
.L50:
	mov	r1, #700
.L37:
	orr	r1, r1, #-2147483648
	str	r1, [fp]
	ldr	r1, .L68+20
	str	r1, [ip, r10]
	mov	r5, r0
	b	.L35
.L51:
	mov	r1, #300
	b	.L37
.L40:
	strd	r5, r5, [sp, #8]
	ldrd	ip, r6, [r4, #32]
	add	r0, sp, #16
.L41:
	rsb	r1, r5, #32
	sub	r2, r5, #32
	lsr	r3, ip, r5
	lsl	r1, r6, r1
	orrs	r3, r3, r1
	lsr	r2, r6, r2
	adds	r5, r5, #8
	orrs	r3, r3, r2
	cmp	r5, #64
	strb	r3, [r0, #-1]!
	bne	.L41
	movs	r3, #8
	ldr	r1, .L68+24
	add	r2, sp, r3
	mov	r0, r7
	bl	flipper_format_update_hex
	cbnz	r0, .L42
	ldr	r2, .L68+28
	b	.L67
.L42:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L25
.L69:
	.align	2
.L68:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	-2147483647
	.word	.LC4
	.word	1073746024
	.word	.LC5
	.word	.LC6
	.size	subghz_protocol_encoder_hay21_deserialize, .-subghz_protocol_encoder_hay21_deserialize
	.section	.text.subghz_protocol_decoder_hay21_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_feed, %function
subghz_protocol_decoder_hay21_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L71
	cmp	r3, #2
	beq	.L72
	cbnz	r3, .L70
	cbnz	r1, .L70
	ldr	r2, [sp, #4]
	movw	r3, #4199
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #4192
	subhi	r3, r3, #4192
	addls	r3, r3, #8
	subhi	r3, r3, #8
	cmp	r3, #450
	bcs	.L70
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L104:
	movs	r3, #1
	b	.L102
.L71:
	cbz	r1, .L76
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L102:
	str	r3, [r4, #16]
.L70:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L76:
	movs	r3, #0
	b	.L102
.L72:
	cmp	r1, #0
	bne	.L76
	ldr	r3, [r0, #20]
	cmp	r3, #700
	bcs	.L77
	rsb	r1, r3, #700
	cmp	r1, #149
	bls	.L78
.L79:
	cmp	r3, #300
	ite	cc
	rsbcc	r3, r3, #300
	subcs	r3, r3, #300
	cmp	r3, #149
	bhi	.L80
	ldr	r3, [sp, #4]
	cmp	r3, #700
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #700
	subcs	r3, r3, #700
	cmp	r3, #149
	bhi	.L80
	movs	r1, #0
	b	.L103
.L77:
	sub	r1, r3, #700
	cmp	r1, #149
	bhi	.L80
.L78:
	ldr	r2, [sp, #4]
	cmp	r2, #300
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #300
	subcs	r2, r2, #300
	cmp	r2, #149
	bhi	.L79
	movs	r1, #1
.L103:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L104
.L80:
	ldr	r2, [sp, #4]
	movw	r3, #4199
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #4192
	subhi	r3, r3, #4192
	addls	r3, r3, #8
	subhi	r3, r3, #8
	cmp	r3, #300
	bcs	.L76
	cmp	r1, #149
	bhi	.L89
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L89:
	ldr	r3, [r4, #20]
	cmp	r3, #300
	ite	cc
	rsbcc	r3, r3, #300
	subcs	r3, r3, #300
	cmp	r3, #149
	bhi	.L92
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L92:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #21
	bne	.L94
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L94
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L94:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L102
	.size	subghz_protocol_decoder_hay21_feed, .-subghz_protocol_decoder_hay21_feed
	.section	.text.subghz_protocol_decoder_hay21_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_get_hash_data, %function
subghz_protocol_decoder_hay21_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_hay21_get_hash_data, .-subghz_protocol_decoder_hay21_get_hash_data
	.section	.text.subghz_protocol_decoder_hay21_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_serialize, %function
subghz_protocol_decoder_hay21_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_hay21_serialize, .-subghz_protocol_decoder_hay21_serialize
	.section	.rodata.subghz_protocol_decoder_hay21_get_string.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"On/Off\000"
.LC8:
	.ascii	"Mode\000"
.LC9:
	.ascii	"Hold\000"
.LC10:
	.ascii	"Unknown\000"
.LC11:
	.ascii	"%s - %dbit\015\012Key:0x%06lX\015\012Serial:0x%02X\015"
	.ascii	"\012Btn:0x%01X - %s\015\012Cnt:%01X\015\012\000"
	.section	.text.subghz_protocol_decoder_hay21_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hay21_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hay21_get_string, %function
subghz_protocol_decoder_hay21_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #28
	adds	r0, r0, #40
	mov	r7, r1
	bl	subghz_protocol_hay21_remote_controller
	ldr	r3, .L112
	ldrb	r5, [r4, #70]	@ zero_extendqisi2
	ldr	r6, [r4, #72]
	str	r6, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #8
	strb	r2, [r3, #9]
	cmp	r5, #136
	mov	r2, #264
	strh	r2, [r3, #14]	@ movhi
	strb	r5, [r3, #11]
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	ldr	r1, [r4, #48]
	ldrb	r0, [r4, #64]	@ zero_extendqisi2
	beq	.L109
	cmp	r5, #195
	beq	.L110
	ldr	r4, .L112+4
	ldr	ip, .L112+20
	cmp	r5, #90
	it	ne
	movne	r4, ip
.L108:
	and	r6, r6, #15
	strd	r0, r5, [sp, #4]
	str	r1, [sp]
	strd	r4, r6, [sp, #12]
	ldr	r1, .L112+8
	mov	r0, r7
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L109:
	ldr	r4, .L112+12
	b	.L108
.L110:
	ldr	r4, .L112+16
	b	.L108
.L113:
	.align	2
.L112:
	.word	subghz_block_generic_global
	.word	.LC7
	.word	.LC11
	.word	.LC9
	.word	.LC8
	.word	.LC10
	.size	subghz_protocol_decoder_hay21_get_string, .-subghz_protocol_decoder_hay21_get_string
	.global	subghz_protocol_hay21
	.section	.rodata.subghz_protocol_hay21,"a"
	.align	2
	.type	subghz_protocol_hay21, %object
	.size	subghz_protocol_hay21, 20
subghz_protocol_hay21:
	.word	.LC0
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_hay21_encoder
	.word	subghz_protocol_hay21_decoder
	.space	4
	.global	subghz_protocol_hay21_encoder
	.section	.rodata.subghz_protocol_hay21_encoder,"a"
	.align	2
	.type	subghz_protocol_hay21_encoder, %object
	.size	subghz_protocol_hay21_encoder, 20
subghz_protocol_hay21_encoder:
	.word	subghz_protocol_encoder_hay21_alloc
	.word	subghz_protocol_encoder_hay21_free
	.word	subghz_protocol_encoder_hay21_deserialize
	.word	subghz_protocol_encoder_hay21_stop
	.word	subghz_protocol_encoder_hay21_yield
	.global	subghz_protocol_hay21_decoder
	.section	.rodata.subghz_protocol_hay21_decoder,"a"
	.align	2
	.type	subghz_protocol_hay21_decoder, %object
	.size	subghz_protocol_hay21_decoder, 40
subghz_protocol_hay21_decoder:
	.word	subghz_protocol_decoder_hay21_alloc
	.word	subghz_protocol_decoder_hay21_free
	.word	subghz_protocol_decoder_hay21_feed
	.word	subghz_protocol_decoder_hay21_reset
	.word	0
	.word	subghz_protocol_decoder_hay21_get_string
	.word	subghz_protocol_decoder_hay21_serialize
	.word	subghz_protocol_decoder_hay21_deserialize
	.word	subghz_protocol_decoder_hay21_get_hash_data
	.word	0
