@ Main firmware build of lib/subghz/protocols/hollarm.c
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
	.file	"hollarm.c"
	.text
	.section	.text.subghz_protocol_encoder_hollarm_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hollarm_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hollarm_stop, %function
subghz_protocol_encoder_hollarm_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_hollarm_stop, .-subghz_protocol_encoder_hollarm_stop
	.section	.text.subghz_protocol_encoder_hollarm_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hollarm_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hollarm_yield, %function
subghz_protocol_encoder_hollarm_yield:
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
	.size	subghz_protocol_encoder_hollarm_yield, .-subghz_protocol_encoder_hollarm_yield
	.section	.text.subghz_protocol_decoder_hollarm_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_reset, %function
subghz_protocol_decoder_hollarm_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_hollarm_reset, .-subghz_protocol_decoder_hollarm_reset
	.section	.rodata.subghz_protocol_encoder_hollarm_alloc.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"Hollarm\000"
	.section	.text.subghz_protocol_encoder_hollarm_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hollarm_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hollarm_alloc, %function
subghz_protocol_encoder_hollarm_alloc:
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
	movs	r3, #128
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #512
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_hollarm
	.word	.LC17
	.size	subghz_protocol_encoder_hollarm_alloc, .-subghz_protocol_encoder_hollarm_alloc
	.section	.text.subghz_protocol_decoder_hollarm_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_alloc, %function
subghz_protocol_decoder_hollarm_alloc:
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
	.word	subghz_protocol_hollarm
	.word	.LC17
	.size	subghz_protocol_decoder_hollarm_alloc, .-subghz_protocol_decoder_hollarm_alloc
	.section	.text.subghz_protocol_encoder_hollarm_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hollarm_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hollarm_free, %function
subghz_protocol_encoder_hollarm_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_hollarm_free, .-subghz_protocol_encoder_hollarm_free
	.section	.text.subghz_protocol_decoder_hollarm_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_free, %function
subghz_protocol_decoder_hollarm_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_hollarm_free, .-subghz_protocol_decoder_hollarm_free
	.section	.text.subghz_protocol_decoder_hollarm_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_deserialize, %function
subghz_protocol_decoder_hollarm_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #42
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_hollarm_deserialize, .-subghz_protocol_decoder_hollarm_deserialize
	.section	.text.subghz_protocol_hollarm_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_hollarm_remote_controller, %function
subghz_protocol_hollarm_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r2, [r0, #8]
	ubfx	r1, r3, #8, #4
	lsrs	r3, r3, #16
	orr	r3, r3, r2, lsl #16
	bic	r3, r3, #-268435456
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
	.size	subghz_protocol_hollarm_remote_controller, .-subghz_protocol_hollarm_remote_controller
	.section	.rodata.subghz_protocol_encoder_hollarm_deserialize.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"Repeat\000"
.LC19:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC20:
	.ascii	"SubGhzProtocolHollarm\000"
.LC21:
	.ascii	"Rewind error\000"
.LC22:
	.ascii	"Key\000"
.LC23:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_hollarm_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_hollarm_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_hollarm_deserialize, %function
subghz_protocol_encoder_hollarm_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r5, r0, #24
	sub	sp, sp, #20
	mov	r4, r0
	movs	r2, #42
	mov	r0, r5
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r7, r0
	cmp	r0, #0
	bne	.L25
	movs	r3, #1
	ldr	r1, .L61
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	subghz_protocol_hollarm_remote_controller
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r5, .L27
	cmp	r5, #1
	bne	.L28
	subs	r2, r0, #1
	cmp	r2, #7
	bhi	.L27
	tbb	[pc, r2]
.L30:
	.byte	(.L31-.L30)/2
	.byte	(.L44-.L30)/2
	.byte	(.L27-.L30)/2
	.byte	(.L44-.L30)/2
	.byte	(.L27-.L30)/2
	.byte	(.L27-.L30)/2
	.byte	(.L27-.L30)/2
	.byte	(.L44-.L30)/2
	.p2align 1
.L31:
	movs	r3, #2
.L27:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L35
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L61+4
	ldr	r1, .L61+8
	movs	r0, #5
	bl	furi_log_print_format
.L35:
	ldr	r1, [r4, #32]
	ldr	r3, [r4, #36]
	ldrb	r0, [r4, #54]	@ zero_extendqisi2
	bic	r1, r1, #4080
	bic	r1, r1, #15
	lsrs	r2, r1, #24
	orr	r0, r1, r0, lsl #8
	orr	r2, r2, r3, lsl #8
	lsrs	r1, r1, #16
	orr	r1, r1, r3, lsl #16
	add	r2, r2, r3
	add	r2, r2, r1
	add	r2, r2, r0, lsr #8
	and	r2, r2, #255
	orrs	r2, r2, r0
	ldrb	r1, [r4, #52]	@ zero_extendqisi2
	str	r2, [r4, #32]
	lsls	r3, r3, #2
	orr	r3, r3, r2, lsr #30
	lsls	r2, r2, #2
	str	r2, [sp, #4]
	mov	r5, r1
	movs	r0, #0
.L36:
	cbnz	r5, .L39
	lsls	r1, r1, #1
	str	r1, [r4, #16]
	mov	r0, r6
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L40
	ldr	r2, .L61+12
.L60:
	ldr	r1, .L61+8
	movs	r0, #2
	bl	furi_log_print_format
.L25:
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L28:
	cmp	r5, #2
	bne	.L32
	cmp	r0, #4
	beq	.L31
	bhi	.L33
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #4
	b	.L27
.L33:
	cmp	r0, #8
	it	eq
	moveq	r3, #4
	b	.L27
.L32:
	cmp	r5, #3
	bne	.L27
	cmp	r0, #4
	beq	.L47
	bhi	.L34
	subs	r2, r0, #1
	uxtb	r2, r2
	cmp	r2, #1
	it	ls
	movls	r3, #8
	b	.L27
.L34:
	cmp	r0, #8
	it	eq
	moveq	r3, #2
	b	.L27
.L44:
	movs	r3, #1
	b	.L27
.L47:
	movs	r3, #8
	b	.L27
.L39:
	ldr	r2, [sp, #4]
	ldr	r9, [r4, #20]
	add	r8, r5, #-1
	rsb	lr, r5, #33
	sub	ip, r5, #33
	lsr	r2, r2, r8
	lsl	lr, r3, lr
	orr	r2, r2, lr
	lsr	ip, r3, ip
	orr	r2, r2, ip
	tst	r2, #1
	add	fp, r9, r0
	add	r10, r0, #4
	beq	.L37
	cmp	r5, #1
	it	ne
	movne	r2, #1600
.L59:
	it	eq
	moveq	r2, #2400
	ldr	r5, .L61+16
	str	r5, [fp]
	orr	r2, r2, #1073741824
	str	r2, [r9, r10]
	adds	r0, r0, #8
	mov	r5, r8
	b	.L36
.L37:
	cmp	r5, #1
	it	ne
	movne	r2, #1000
	b	.L59
.L40:
	strd	r5, r5, [sp, #8]
	ldrd	lr, ip, [r4, #32]
	add	r0, sp, #16
.L41:
	rsb	r1, r5, #32
	sub	r2, r5, #32
	lsr	r3, lr, r5
	lsl	r1, ip, r1
	orrs	r3, r3, r1
	lsr	r2, ip, r2
	adds	r5, r5, #8
	orrs	r3, r3, r2
	cmp	r5, #64
	strb	r3, [r0, #-1]!
	bne	.L41
	movs	r3, #8
	ldr	r1, .L61+20
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_update_hex
	cbnz	r0, .L42
	ldr	r2, .L61+24
	b	.L60
.L42:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L25
.L62:
	.align	2
.L61:
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	-2147483448
	.word	.LC22
	.word	.LC23
	.size	subghz_protocol_encoder_hollarm_deserialize, .-subghz_protocol_encoder_hollarm_deserialize
	.section	.text.subghz_protocol_decoder_hollarm_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_feed, %function
subghz_protocol_decoder_hollarm_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L64
	cmp	r3, #2
	beq	.L65
	cmp	r3, #0
	bne	.L63
	cmp	r1, #0
	bne	.L63
	ldr	r3, [sp, #4]
	cmp	r3, #2400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2400
	subcs	r3, r3, #2400
	cmp	r3, #400
	bcs	.L63
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L91:
	movs	r3, #1
	b	.L90
.L64:
	cbz	r1, .L69
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L90:
	str	r3, [r4, #16]
	b	.L63
.L69:
	movs	r3, #0
	b	.L90
.L65:
	cmp	r1, #0
	bne	.L69
	ldr	r3, [r0, #20]
	cmp	r3, #199
	ite	ls
	rsbls	r3, r3, #200
	subhi	r3, r3, #200
	cmp	r3, #199
	bhi	.L72
	ldr	r3, [sp, #4]
	cmp	r3, #1000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bhi	.L75
	movs	r1, #0
.L92:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L91
.L75:
	ldr	r3, [sp, #4]
	cmp	r3, #1600
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1600
	subcs	r3, r3, #1600
	cmp	r3, #199
	bhi	.L72
	movs	r1, #1
	b	.L92
.L72:
	ldr	r3, [sp, #4]
	cmp	r3, #2400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2400
	subcs	r3, r3, #2400
	cmp	r3, #199
	bhi	.L69
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	ldrb	r5, [r4, #32]	@ zero_extendqisi2
	cmp	r5, #42
	bne	.L81
	ldrd	r1, r0, [r4, #24]
	strh	r5, [r4, #68]	@ movhi
	lsrs	r2, r1, #2
	lsrs	r5, r1, #26
	orr	r2, r2, r0, lsl #30
	lsrs	r3, r0, #2
	orr	r5, r5, r0, lsl #6
	strd	r2, r3, [r4, #48]
	add	r3, r3, r5
	lsrs	r5, r1, #18
	orr	r5, r5, r0, lsl #14
	add	r3, r3, r5
	add	r3, r3, r1, lsr #10
	and	r3, r3, #255
	movs	r1, #0
	and	r2, r2, #255
	cmp	r1, r1
	it	eq
	cmpeq	r3, r2
	beq	.L82
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #48]
	strd	r2, [r4, #24]
	strh	r1, [r4, #68]	@ movhi
	strb	r1, [r4, #32]
	str	r1, [r4, #16]
.L63:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L82:
	ldr	r3, [r4, #4]
	cbz	r3, .L81
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L81:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L90
	.size	subghz_protocol_decoder_hollarm_feed, .-subghz_protocol_decoder_hollarm_feed
	.section	.text.subghz_protocol_decoder_hollarm_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_get_hash_data, %function
subghz_protocol_decoder_hollarm_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_hollarm_get_hash_data, .-subghz_protocol_decoder_hollarm_get_hash_data
	.section	.text.subghz_protocol_decoder_hollarm_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_serialize, %function
subghz_protocol_decoder_hollarm_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_hollarm_serialize, .-subghz_protocol_decoder_hollarm_serialize
	.section	.rodata.subghz_protocol_decoder_hollarm_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC25:
	.ascii	"%s %db\015\012Key: 0x%02lX%08lX\015\012Serial: 0x%0"
	.ascii	"6lX  Sum: %02X\015\012Btn: 0x%01X - %s\015\012\000"
	.section	.text.subghz_protocol_decoder_hollarm_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_hollarm_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_hollarm_get_string, %function
subghz_protocol_decoder_hollarm_get_string:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #92
	adds	r0, r0, #40
	mov	r8, r1
	bl	subghz_protocol_hollarm_remote_controller
	ldrd	r7, r6, [r4, #48]
	ldr	r3, .L98
	ldrb	ip, [r4, #70]	@ zero_extendqisi2
	strb	ip, [r3, #11]
	mov	r2, #260
	strh	r2, [r3, #14]	@ movhi
	lsrs	r3, r7, #24
	orr	r3, r3, r6, lsl #8
	add	fp, r3, r6
	ldr	r5, .L98+4
	ldr	lr, [r4, #40]
	ldrh	r9, [r4, #68]
	ldr	r10, [r4, #64]
	lsrs	r3, r7, #16
	orr	r3, r3, r6, lsl #16
	add	fp, fp, r3
	ldmia	r5!, {r0, r1, r2, r3}
	add	r4, sp, #24
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	cmp	ip, #15
	ittet	ls
	addls	r3, sp, #88
	addls	r3, r3, ip, lsl #2
	ldrhi	r3, .L98+8
	ldrls	r3, [r3, #-64]
	ldr	r1, .L98+12
	add	fp, fp, r7, lsr #8
	and	fp, fp, #255
	strd	ip, r3, [sp, #16]
	strd	r10, fp, [sp, #8]
	strd	r6, r7, [sp]
	mov	r3, r9
	mov	r2, lr
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L99:
	.align	2
.L98:
	.word	subghz_block_generic_global
	.word	.LANCHOR0
	.word	.LC0
	.word	.LC25
	.size	subghz_protocol_decoder_hollarm_get_string, .-subghz_protocol_decoder_hollarm_get_string
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Disarm\000"
.LC2:
	.ascii	"Arm\000"
.LC3:
	.ascii	"0x3\000"
.LC4:
	.ascii	"Ringtone/Alarm\000"
.LC5:
	.ascii	"0x5\000"
.LC6:
	.ascii	"0x6\000"
.LC7:
	.ascii	"0x7\000"
.LC8:
	.ascii	"Ring\000"
.LC9:
	.ascii	"Settings mode\000"
.LC10:
	.ascii	"Exit settings\000"
.LC11:
	.ascii	"Vibro sens. setting\000"
.LC12:
	.ascii	"Not used\012(in settings)\000"
.LC13:
	.ascii	"Volume setting\000"
.LC14:
	.ascii	"0xE\000"
.LC15:
	.ascii	"0xF\000"
	.global	subghz_protocol_hollarm
	.section	.rodata.subghz_protocol_hollarm,"a"
	.align	2
	.type	subghz_protocol_hollarm, %object
	.size	subghz_protocol_hollarm, 20
subghz_protocol_hollarm:
	.word	.LC17
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_hollarm_encoder
	.word	subghz_protocol_hollarm_decoder
	.byte	2
	.space	3
	.global	subghz_protocol_hollarm_encoder
	.section	.rodata.subghz_protocol_hollarm_encoder,"a"
	.align	2
	.type	subghz_protocol_hollarm_encoder, %object
	.size	subghz_protocol_hollarm_encoder, 20
subghz_protocol_hollarm_encoder:
	.word	subghz_protocol_encoder_hollarm_alloc
	.word	subghz_protocol_encoder_hollarm_free
	.word	subghz_protocol_encoder_hollarm_deserialize
	.word	subghz_protocol_encoder_hollarm_stop
	.word	subghz_protocol_encoder_hollarm_yield
	.global	subghz_protocol_hollarm_decoder
	.section	.rodata.subghz_protocol_hollarm_decoder,"a"
	.align	2
	.type	subghz_protocol_hollarm_decoder, %object
	.size	subghz_protocol_hollarm_decoder, 40
subghz_protocol_hollarm_decoder:
	.word	subghz_protocol_decoder_hollarm_alloc
	.word	subghz_protocol_decoder_hollarm_free
	.word	subghz_protocol_decoder_hollarm_feed
	.word	subghz_protocol_decoder_hollarm_reset
	.word	0
	.word	subghz_protocol_decoder_hollarm_get_string
	.word	subghz_protocol_decoder_hollarm_serialize
	.word	subghz_protocol_decoder_hollarm_deserialize
	.word	subghz_protocol_decoder_hollarm_get_hash_data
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
