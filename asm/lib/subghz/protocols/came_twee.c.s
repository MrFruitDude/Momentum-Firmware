@ Main firmware build of lib/subghz/protocols/came_twee.c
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
	.file	"came_twee.c"
	.text
	.section	.text.subghz_protocol_encoder_came_twee_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_twee_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_stop, %function
subghz_protocol_encoder_came_twee_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_came_twee_stop, .-subghz_protocol_encoder_came_twee_stop
	.section	.text.subghz_protocol_encoder_came_twee_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_twee_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_alloc, %function
subghz_protocol_encoder_came_twee_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L14
	movs	r3, #1
	mov	r2, #1536
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L15:
	.align	2
.L14:
	.word	subghz_protocol_came_twee
	.size	subghz_protocol_encoder_came_twee_alloc, .-subghz_protocol_encoder_came_twee_alloc
	.section	.text.subghz_protocol_came_twee_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_came_twee_remote_controller, %function
subghz_protocol_came_twee_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	and	r2, r3, #15
	cmp	r2, #15
	ittt	ne
	ldrne	r1, .L23
	ldrne	r2, [r1, r2, lsl #2]
	eorne	r3, r3, r2
	ubfx	r2, r3, #6, #4
	push	{r4, lr}
	movs	r1, #0
	strb	r2, [r0, #30]
	mov	r4, r0
	str	r3, [r0, #24]
	movs	r2, #16
	lsrs	r0, r3, #18
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r0, r0, #6, #10
	str	r0, [r4, #32]
	pop	{r4, pc}
.L24:
	.align	2
.L23:
	.word	came_twee_magic_numbers_xor
	.size	subghz_protocol_came_twee_remote_controller, .-subghz_protocol_came_twee_remote_controller
	.section	.text.subghz_protocol_decoder_came_twee_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_alloc, %function
subghz_protocol_decoder_came_twee_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L26
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L27:
	.align	2
.L26:
	.word	subghz_protocol_came_twee
	.size	subghz_protocol_decoder_came_twee_alloc, .-subghz_protocol_decoder_came_twee_alloc
	.section	.text.subghz_protocol_decoder_came_twee_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_feed, %function
subghz_protocol_decoder_came_twee_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	cbz	r3, .L30
	cmp	r3, #1
	beq	.L31
.L29:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L30:
	cmp	r1, #0
	bne	.L29
	movw	r3, #50999
	cmp	r2, r3
	movw	r1, #4999
	bhi	.L33
	rsb	r3, r2, #50944
	adds	r3, r3, #56
	cmp	r3, r1
	bhi	.L62
.L34:
	movs	r3, #1
	str	r3, [r4, #16]
.L44:
	movs	r5, #0
	add	r6, r4, #88
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	strb	r5, [r4, #32]
	mov	r3, r5
	mov	r2, r6
	movs	r1, #4
	bl	manchester_advance
	mov	r3, r5
	mov	r2, r6
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	movs	r1, #6
	bl	manchester_advance
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	mov	r3, r5
	mov	r2, r6
	mov	r1, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	manchester_advance
.L33:
	sub	r2, r2, #50944
	subs	r2, r2, #56
	cmp	r2, r1
.L64:
	bls	.L34
	b	.L29
.L62:
	movw	r3, #11999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #11968
	subhi	r2, r2, #11968
	addls	r2, r2, #32
	subhi	r2, r2, #32
	movw	r3, #2499
	cmp	r2, r3
	b	.L64
.L31:
	cbnz	r1, .L38
	cmp	r2, #500
	bcs	.L39
	rsb	r2, r2, #500
	cmp	r2, #249
	bls	.L40
.L41:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L29
.L39:
	sub	r3, r2, #500
	cmp	r3, #249
	bls	.L40
	cmp	r2, #1000
	bcs	.L42
	rsb	r2, r2, #1000
	cmp	r2, #250
	beq	.L41
.L53:
	movs	r1, #4
	b	.L40
.L42:
	sub	r3, r2, #1000
	cmp	r3, #249
	bls	.L53
	movw	r3, #2249
	cmp	r2, r3
	bls	.L41
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #54
	bne	.L44
	ldrd	r0, [r0, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L44
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L44
.L38:
	cmp	r2, #500
	bcs	.L46
	rsb	r2, r2, #500
	cmp	r2, #249
	bhi	.L41
.L55:
	movs	r1, #2
	b	.L40
.L46:
	sub	r3, r2, #500
	cmp	r3, #249
	bls	.L55
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #249
	bhi	.L41
	movs	r1, #6
.L40:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L29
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
	b	.L29
	.size	subghz_protocol_decoder_came_twee_feed, .-subghz_protocol_decoder_came_twee_feed
	.section	.text.subghz_protocol_decoder_came_twee_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_deserialize, %function
subghz_protocol_decoder_came_twee_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #54
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_came_twee_deserialize, .-subghz_protocol_decoder_came_twee_deserialize
	.section	.rodata.subghz_protocol_decoder_came_twee_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key:0x%lX%08lX\015\012Btn:%X\015\012\000"
.LC1:
	.ascii	"DIP:jihgfedcba\015\012\000"
	.section	.text.subghz_protocol_decoder_came_twee_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_twee_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_twee_get_string, %function
subghz_protocol_decoder_came_twee_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_protocol_came_twee_remote_controller
	ldrd	r0, r1, [r4, #48]
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	ldr	r2, .L69
	movs	r6, #4
	strb	r3, [r2, #11]
	strh	r6, [r2, #14]	@ movhi
	strd	r0, r3, [sp, #4]
	str	r1, [sp]
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	ldr	r1, .L69+4
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r2, .L69+8
	ldr	r1, [r4, #72]
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	subghz_block_cat_dip
.L70:
	.align	2
.L69:
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_decoder_came_twee_get_string, .-subghz_protocol_decoder_came_twee_get_string
	.section	.text.subghz_protocol_encoder_came_twee_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_twee_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_twee_deserialize, %function
subghz_protocol_encoder_came_twee_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #54
	mov	r4, r0
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbnz	r0, .L71
	add	r0, r4, #24
	ldr	r6, .L75
	ldr	r8, .L75+4
	bl	subghz_protocol_came_twee_remote_controller
	ldr	r0, [r4, #20]
	sub	r7, r6, #60
	mov	r9, #500
.L73:
	ldr	r3, [r6, #-4]!
	ldr	r2, [r4, #48]
	str	r9, [sp, #4]
	ldrb	r1, [r4, #52]	@ zero_extendqisi2
	str	r1, [sp]
	eors	r2, r2, r3
	movs	r1, #2
	mov	r3, r8
	bl	subghz_block_upload_manchester
	movw	r1, #51000
	bl	subghz_block_upload_pause
	cmp	r7, r6
	bne	.L73
	ldr	r3, [r4, #20]
	subs	r3, r0, r3
	asrs	r3, r3, #2
	strd	r5, r3, [r4, #12]
	movs	r3, #1
	strb	r3, [r4, #4]
.L71:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L76:
	.align	2
.L75:
	.word	came_twee_magic_numbers_xor+60
	.word	4194162
	.size	subghz_protocol_encoder_came_twee_deserialize, .-subghz_protocol_encoder_came_twee_deserialize
	.global	subghz_protocol_came_twee
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"CAME TWEE\000"
	.section	.rodata.subghz_protocol_came_twee,"a"
	.align	2
	.type	subghz_protocol_came_twee, %object
	.size	subghz_protocol_came_twee, 20
subghz_protocol_came_twee:
	.word	.LC2
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_came_twee_encoder
	.word	subghz_protocol_came_twee_decoder
	.space	4
	.global	subghz_protocol_came_twee_encoder
	.section	.rodata.subghz_protocol_came_twee_encoder,"a"
	.align	2
	.type	subghz_protocol_came_twee_encoder, %object
	.size	subghz_protocol_came_twee_encoder, 20
subghz_protocol_came_twee_encoder:
	.word	subghz_protocol_encoder_came_twee_alloc
	.word	subghz_protocol_encoder_came_twee_free
	.word	subghz_protocol_encoder_came_twee_deserialize
	.word	subghz_protocol_encoder_came_twee_stop
	.word	subghz_protocol_encoder_came_twee_yield
	.global	subghz_protocol_came_twee_decoder
	.section	.rodata.subghz_protocol_came_twee_decoder,"a"
	.align	2
	.type	subghz_protocol_came_twee_decoder, %object
	.size	subghz_protocol_came_twee_decoder, 40
subghz_protocol_came_twee_decoder:
	.word	subghz_protocol_decoder_came_twee_alloc
	.word	subghz_protocol_decoder_came_twee_free
	.word	subghz_protocol_decoder_came_twee_feed
	.word	subghz_protocol_decoder_came_twee_reset
	.word	0
	.word	subghz_protocol_decoder_came_twee_get_string
	.word	subghz_protocol_decoder_came_twee_serialize
	.word	subghz_protocol_decoder_came_twee_deserialize
	.word	subghz_protocol_decoder_came_twee_get_hash_data
	.word	0
	.section	.rodata.came_twee_magic_numbers_xor,"a"
	.align	2
	.type	came_twee_magic_numbers_xor, %object
	.size	came_twee_magic_numbers_xor, 60
came_twee_magic_numbers_xor:
	.word	235802112
	.word	488447249
	.word	741092386
	.word	993737523
	.word	1246382660
	.word	1499027797
	.word	1751672934
	.word	2004318071
	.word	-2038004088
	.word	-1785358951
	.word	-1532713814
	.word	-1280068677
	.word	-1027423540
	.word	-774778403
	.word	-522133266
@ The same code is also used as:
	.global	subghz_protocol_encoder_hormann_stop
	.thumb_set	subghz_protocol_encoder_hormann_stop, subghz_protocol_encoder_came_twee_stop
	.global	subghz_protocol_encoder_intertechno_v3_stop
	.thumb_set	subghz_protocol_encoder_intertechno_v3_stop, subghz_protocol_encoder_came_twee_stop
	.global	subghz_protocol_encoder_keeloq_stop
	.thumb_set	subghz_protocol_encoder_keeloq_stop, subghz_protocol_encoder_came_twee_stop
	.global	subghz_protocol_encoder_magellan_stop
	.thumb_set	subghz_protocol_encoder_magellan_stop, subghz_protocol_encoder_came_twee_stop
	.global	subghz_protocol_encoder_marantec_stop
	.thumb_set	subghz_protocol_encoder_marantec_stop, subghz_protocol_encoder_came_twee_stop
	.global	subghz_protocol_encoder_power_smart_stop
	.thumb_set	subghz_protocol_encoder_power_smart_stop, subghz_protocol_encoder_came_twee_stop
	.global	subghz_protocol_encoder_secplus_v2_stop
	.thumb_set	subghz_protocol_encoder_secplus_v2_stop, subghz_protocol_encoder_came_twee_stop
	.global	subghz_protocol_decoder_ditec_gol4_deserialize
	.thumb_set	subghz_protocol_decoder_ditec_gol4_deserialize, subghz_protocol_decoder_came_twee_deserialize
