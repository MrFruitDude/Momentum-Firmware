@ Main firmware build of lib/subghz/protocols/roger.c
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
	.file	"roger.c"
	.text
	.section	.text.subghz_protocol_encoder_roger_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_roger_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_roger_stop, %function
subghz_protocol_encoder_roger_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_roger_stop, .-subghz_protocol_encoder_roger_stop
	.section	.text.subghz_protocol_encoder_roger_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_roger_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_roger_yield, %function
subghz_protocol_encoder_roger_yield:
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
	.size	subghz_protocol_encoder_roger_yield, .-subghz_protocol_encoder_roger_yield
	.section	.text.subghz_protocol_decoder_roger_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_reset, %function
subghz_protocol_decoder_roger_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_roger_reset, .-subghz_protocol_decoder_roger_reset
	.section	.rodata.subghz_protocol_encoder_roger_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Roger\000"
	.section	.text.subghz_protocol_encoder_roger_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_roger_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_roger_alloc, %function
subghz_protocol_encoder_roger_alloc:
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
	.word	subghz_protocol_roger
	.word	.LC0
	.size	subghz_protocol_encoder_roger_alloc, .-subghz_protocol_encoder_roger_alloc
	.section	.text.subghz_protocol_decoder_roger_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_alloc, %function
subghz_protocol_decoder_roger_alloc:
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
	.word	subghz_protocol_roger
	.word	.LC0
	.size	subghz_protocol_decoder_roger_alloc, .-subghz_protocol_decoder_roger_alloc
	.section	.text.subghz_protocol_encoder_roger_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_roger_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_roger_free, %function
subghz_protocol_encoder_roger_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_roger_free, .-subghz_protocol_encoder_roger_free
	.section	.text.subghz_protocol_decoder_roger_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_free, %function
subghz_protocol_decoder_roger_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_roger_free, .-subghz_protocol_decoder_roger_free
	.section	.text.subghz_protocol_decoder_roger_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_deserialize, %function
subghz_protocol_decoder_roger_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #28
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_roger_deserialize, .-subghz_protocol_decoder_roger_deserialize
	.section	.text.subghz_protocol_roger_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_roger_check_remote_controller, %function
subghz_protocol_roger_check_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrd	r3, r1, [r0, #8]
	lsrs	r2, r3, #12
	orr	r2, r2, r1, lsl #20
	ubfx	r3, r3, #8, #4
	push	{r4, lr}
	str	r2, [r0, #24]
	strb	r3, [r0, #30]
	mov	r4, r0
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L24
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L24:
	pop	{r4, lr}
	movs	r0, #3
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_roger_check_remote_controller, .-subghz_protocol_roger_check_remote_controller
	.section	.rodata.subghz_protocol_encoder_roger_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Repeat\000"
.LC2:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC3:
	.ascii	"SubGhzProtocolRoger\000"
.LC4:
	.ascii	"Key\000"
.LC5:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_roger_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_roger_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_roger_deserialize, %function
subghz_protocol_encoder_roger_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r5, r0, #24
	sub	sp, sp, #20
	mov	r4, r0
	movs	r2, #28
	mov	r0, r5
	str	r1, [sp, #4]
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r6, r0
	cmp	r0, #0
	bne	.L25
	movs	r3, #1
	ldr	r1, .L65
	ldr	r0, [sp, #4]
	add	r2, r4, #8
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	subghz_protocol_roger_check_remote_controller
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r3, [sp, #8]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L27
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L27:
	bl	subghz_custom_btn_get
	mov	r5, r0
	bl	subghz_custom_btn_get_original
	cbz	r5, .L28
	cmp	r5, #1
	bne	.L29
	subs	r3, r0, #1
	cmp	r3, #7
	bhi	.L28
	tbb	[pc, r3]
.L31:
	.byte	(.L32-.L31)/2
	.byte	(.L48-.L31)/2
	.byte	(.L28-.L31)/2
	.byte	(.L48-.L31)/2
	.byte	(.L28-.L31)/2
	.byte	(.L28-.L31)/2
	.byte	(.L28-.L31)/2
	.byte	(.L48-.L31)/2
	.p2align 1
.L32:
	movs	r0, #2
.L28:
	strb	r0, [sp, #8]
	add	r0, sp, #8
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L36
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	ldr	r2, .L65+4
	ldr	r1, .L65+8
	movs	r0, #5
	bl	furi_log_print_format
.L36:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	ldrb	r2, [r4, #54]	@ zero_extendqisi2
	cmp	r3, r2
	bne	.L37
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	ldr	r2, [r4, #48]
	movw	r1, #257
	umull	r3, r1, r3, r1
	orr	r3, r3, r2, lsl #12
	lsrs	r2, r2, #20
.L64:
	strd	r3, r2, [r4, #32]
.L38:
	ldrb	r0, [r4, #52]	@ zero_extendqisi2
	ldrd	r7, r1, [r4, #32]
	mov	r3, r0
	movs	r2, #0
.L40:
	cmp	r3, #0
	bne	.L44
	strd	r3, r3, [sp, #8]
	lsls	r0, r0, #1
	str	r0, [r4, #16]
	add	ip, sp, #16
.L45:
	rsb	r5, r3, #32
	sub	r0, r3, #32
	lsr	r2, r7, r3
	lsl	r5, r1, r5
	orrs	r2, r2, r5
	lsr	r0, r1, r0
	adds	r3, r3, #8
	orrs	r2, r2, r0
	cmp	r3, #64
	strb	r2, [ip, #-1]!
	bne	.L45
	movs	r3, #8
	ldr	r1, .L65+12
	ldr	r0, [sp, #4]
	add	r2, sp, r3
	bl	flipper_format_update_hex
	cmp	r0, #0
	bne	.L46
	ldr	r2, .L65+16
	ldr	r1, .L65+8
	movs	r0, #2
	bl	furi_log_print_format
.L25:
	mov	r0, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L29:
	cmp	r5, #2
	bne	.L33
	cmp	r0, #4
	beq	.L32
	bhi	.L34
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #1
	it	ls
	movls	r0, #4
	b	.L28
.L34:
	cmp	r0, #8
	it	eq
	moveq	r0, #4
	b	.L28
.L33:
	cmp	r5, #3
	bne	.L28
	cmp	r0, #4
	beq	.L51
	bhi	.L35
	subs	r3, r0, #1
	uxtb	r3, r3
	cmp	r3, #1
	it	ls
	movls	r0, #8
	b	.L28
.L35:
	cmp	r0, #8
	it	eq
	moveq	r0, #2
	b	.L28
.L48:
	movs	r0, #1
	b	.L28
.L51:
	movs	r0, #8
	b	.L28
.L37:
	cmp	r3, #35
	bne	.L39
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L38
	ldr	r3, [r4, #48]
	lsrs	r2, r3, #20
	lsls	r3, r3, #12
	orr	r3, r3, #288
	b	.L64
.L39:
	cmp	r3, #32
	bne	.L38
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L38
	ldr	r2, [r4, #48]
	movw	r3, #547
	lsrs	r1, r2, #20
	orr	r3, r3, r2, lsl #12
	strd	r3, r1, [r4, #32]
	b	.L38
.L41:
	cmp	r3, #1
	beq	.L54
	mov	r5, #500
	mov	r3, #1000
.L43:
	orr	r3, r3, #1073741824
	orr	r5, r5, #-2147483648
	str	r5, [fp]
	str	r3, [lr, r10]
	mov	r3, ip
.L44:
	add	ip, r3, #-1
	rsb	r9, r3, #33
	sub	r8, r3, #33
	lsr	r5, r7, ip
	lsl	r9, r1, r9
	orr	r5, r5, r9
	lsr	r8, r1, r8
	ldr	lr, [r4, #20]
	orr	r5, r5, r8
	tst	r5, #1
	add	fp, lr, r2
	add	r10, r2, #4
	uxtb	r3, r3
	add	r2, r2, #8
	beq	.L41
	cmp	r3, #1
	beq	.L53
	mov	r5, #1000
	mov	r3, #500
	b	.L43
.L53:
	mov	r3, #1000
.L42:
	orr	r3, r3, #-2147483648
	str	r3, [fp]
	ldr	r3, .L65+20
	str	r3, [lr, r10]
	mov	r3, ip
	b	.L40
.L54:
	mov	r3, #500
	b	.L42
.L46:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L25
.L66:
	.align	2
.L65:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	1073751324
	.size	subghz_protocol_encoder_roger_deserialize, .-subghz_protocol_encoder_roger_deserialize
	.section	.text.subghz_protocol_decoder_roger_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_feed, %function
subghz_protocol_decoder_roger_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L68
	cmp	r3, #2
	beq	.L69
	cbnz	r3, .L67
	cbnz	r1, .L67
	ldr	r2, [sp, #4]
	movw	r3, #9499
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #9472
	subhi	r3, r3, #9472
	addls	r3, r3, #28
	subhi	r3, r3, #28
	movw	r2, #1349
	cmp	r3, r2
	bhi	.L67
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L101:
	movs	r3, #1
	b	.L99
.L68:
	cbz	r1, .L73
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L99:
	str	r3, [r4, #16]
.L67:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L73:
	movs	r3, #0
	b	.L99
.L69:
	cmp	r1, #0
	bne	.L73
	ldr	r3, [r0, #20]
	cmp	r3, #1000
	bcs	.L74
	rsb	r1, r3, #1000
	cmp	r1, #270
	bcc	.L75
.L76:
	cmp	r3, #500
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #270
	bcs	.L77
	ldr	r3, [sp, #4]
	cmp	r3, #1000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #270
	bcs	.L77
	movs	r1, #0
	b	.L100
.L74:
	sub	r1, r3, #1000
	cmp	r1, #270
	bcs	.L77
.L75:
	ldr	r2, [sp, #4]
	cmp	r2, #500
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #270
	bcs	.L76
	movs	r1, #1
.L100:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L101
.L77:
	ldr	r2, [sp, #4]
	movw	r3, #9499
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #9472
	subhi	r3, r3, #9472
	addls	r3, r3, #28
	subhi	r3, r3, #28
	movw	r2, #1349
	cmp	r3, r2
	bhi	.L73
	cmp	r1, #270
	bcs	.L86
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L86:
	ldr	r3, [r4, #20]
	cmp	r3, #500
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #270
	bcs	.L89
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L89:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #28
	bne	.L91
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L91
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L91:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L99
	.size	subghz_protocol_decoder_roger_feed, .-subghz_protocol_decoder_roger_feed
	.section	.text.subghz_protocol_decoder_roger_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_get_hash_data, %function
subghz_protocol_decoder_roger_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data
	.size	subghz_protocol_decoder_roger_get_hash_data, .-subghz_protocol_decoder_roger_get_hash_data
	.section	.text.subghz_protocol_decoder_roger_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_serialize, %function
subghz_protocol_decoder_roger_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_roger_serialize, .-subghz_protocol_decoder_roger_serialize
	.section	.rodata.subghz_protocol_decoder_roger_get_string.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"%s %db\015\012Key: 0x%07lX\015\012Serial: 0x%04lX\015"
	.ascii	"\012End: 0x%02lX\015\012Btn: %01X\000"
	.section	.text.subghz_protocol_decoder_roger_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_roger_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_roger_get_string, %function
subghz_protocol_decoder_roger_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_roger_check_remote_controller
	ldr	r3, .L105
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	mov	r1, #260
	strh	r1, [r3, #14]	@ movhi
	ldr	r3, [r4, #48]
	str	r2, [sp, #12]
	uxtb	r2, r3
	str	r2, [sp, #8]
	ldr	r2, [r4, #64]
	str	r2, [sp, #4]
	bic	r3, r3, #-268435456
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L105+4
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L106:
	.align	2
.L105:
	.word	subghz_block_generic_global
	.word	.LC6
	.size	subghz_protocol_decoder_roger_get_string, .-subghz_protocol_decoder_roger_get_string
	.global	subghz_protocol_roger
	.section	.rodata.subghz_protocol_roger,"a"
	.align	2
	.type	subghz_protocol_roger, %object
	.size	subghz_protocol_roger, 20
subghz_protocol_roger:
	.word	.LC0
	.byte	1
	.space	1
	.short	954
	.word	subghz_protocol_roger_encoder
	.word	subghz_protocol_roger_decoder
	.space	4
	.global	subghz_protocol_roger_encoder
	.section	.rodata.subghz_protocol_roger_encoder,"a"
	.align	2
	.type	subghz_protocol_roger_encoder, %object
	.size	subghz_protocol_roger_encoder, 20
subghz_protocol_roger_encoder:
	.word	subghz_protocol_encoder_roger_alloc
	.word	subghz_protocol_encoder_roger_free
	.word	subghz_protocol_encoder_roger_deserialize
	.word	subghz_protocol_encoder_roger_stop
	.word	subghz_protocol_encoder_roger_yield
	.global	subghz_protocol_roger_decoder
	.section	.rodata.subghz_protocol_roger_decoder,"a"
	.align	2
	.type	subghz_protocol_roger_decoder, %object
	.size	subghz_protocol_roger_decoder, 40
subghz_protocol_roger_decoder:
	.word	subghz_protocol_decoder_roger_alloc
	.word	subghz_protocol_decoder_roger_free
	.word	subghz_protocol_decoder_roger_feed
	.word	subghz_protocol_decoder_roger_reset
	.word	subghz_protocol_decoder_roger_get_hash_data
	.word	subghz_protocol_decoder_roger_get_string
	.word	subghz_protocol_decoder_roger_serialize
	.word	subghz_protocol_decoder_roger_deserialize
	.space	8
