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
	@ link register save eliminated.
	ldr	r0, .L14
	movs	r3, #3
	mov	r2, #512
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L15:
	.align	2
.L14:
	.word	subghz_protocol_somfy_keytis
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
	@ link register save eliminated.
	ldr	r0, .L17
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L18:
	.align	2
.L17:
	.word	subghz_protocol_somfy_keytis
	.size	subghz_protocol_decoder_somfy_keytis_alloc, .-subghz_protocol_decoder_somfy_keytis_alloc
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
@ Furi log format
.LC17:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC18:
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
	beq	.L83
	cmp	r0, #4
	it	eq
	moveq	r0, #3
.L78:
	strb	r0, [sp, #7]
	add	r0, sp, #7
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L79
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldr	r2, .L91
	ldr	r1, .L91+4
	movs	r0, #5
	bl	furi_log_print_format
.L79:
	movs	r3, #0
	movw	r2, #65535
	mov	r1, r3
	add	r0, r4, #56
	bl	subghz_block_counter_next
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
	strb	r2, [sp, #17]
	mov	r5, r0
	movs	r2, #7
	movs	r3, #0
.L80:
	ldrb	r1, [r5], #1	@ zero_extendqisi2
	subs	r2, r2, #1
	eor	r1, r1, r1, lsr #4
	ands	r2, r2, #255
	eor	r3, r3, r1
	bne	.L80
	orn	r3, r3, #15
	strb	r3, [sp, #13]
	mov	r2, r0
	movs	r3, #6
.L81:
	ldrb	r1, [r2, #1]	@ zero_extendqisi2
	ldrb	r5, [r2]	@ zero_extendqisi2
	subs	r3, r3, #1
	eors	r1, r1, r5
	ands	r3, r3, #255
	strb	r1, [r2, #1]!
	bne	.L81
	movs	r1, #7
	mov	r2, r3
.L82:
	ldrb	r5, [r0], #1	@ zero_extendqisi2
	subs	r1, r1, #1
	lsls	r2, r2, #8
	ands	r1, r1, #255
	orr	r2, r2, r3, lsr #24
	orr	r3, r5, r3, lsl #8
	bne	.L82
	strd	r3, r2, [r4, #32]
	ldr	r3, .L91+8
	str	r3, [r4, #64]
	movs	r0, #1
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L83:
	movs	r0, #4
	b	.L78
.L92:
	.align	2
.L91:
	.word	.LC17
	.word	.LC18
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
	cbnz	r0, .L94
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L94:
	pop	{r4, lr}
	movs	r0, #1
	b	subghz_custom_btn_set_max
	.size	subghz_protocol_somfy_keytis_check_remote_controller, .-subghz_protocol_somfy_keytis_check_remote_controller
	.section	.rodata.subghz_protocol_decoder_somfy_keytis_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC20:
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
	ldr	r3, .L99
	ldr	r5, .L99+4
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
	ldrhi	r3, .L99+8
	ldrls	r3, [r3, #-64]
	ldr	r1, .L99+12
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
.L100:
	.align	2
.L99:
	.word	subghz_block_generic_global
	.word	.LANCHOR0
	.word	.LC0
	.word	.LC20
	.size	subghz_protocol_decoder_somfy_keytis_get_string, .-subghz_protocol_decoder_somfy_keytis_get_string
	.section	.rodata.subghz_protocol_decoder_somfy_keytis_serialize.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"Duration_Counter\000"
@ Furi log format
.LC22:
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
	cbnz	r0, .L101
	ldr	r1, .L103
	movs	r3, #1
	add	r2, r5, #80
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L101
	ldr	r2, .L103+4
	ldr	r1, .L103+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L101:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L104:
	.align	2
.L103:
	.word	.LC21
	.word	.LC22
	.word	.LC18
	.size	subghz_protocol_decoder_somfy_keytis_serialize, .-subghz_protocol_decoder_somfy_keytis_serialize
	.section	.rodata.subghz_protocol_decoder_somfy_keytis_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC23:
	.ascii	"Rewind error\000"
@ Furi log format
.LC24:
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
	cbnz	r0, .L105
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L107
	ldr	r2, .L110
.L109:
	ldr	r1, .L110+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L105:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L107:
	ldr	r1, .L110+8
	movs	r3, #1
	add	r2, r6, #80
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	bne	.L105
	ldr	r2, .L110+12
	b	.L109
.L111:
	.align	2
.L110:
	.word	.LC23
	.word	.LC18
	.word	.LC21
	.word	.LC24
	.size	subghz_protocol_decoder_somfy_keytis_deserialize, .-subghz_protocol_decoder_somfy_keytis_deserialize
	.section	.rodata.subghz_protocol_encoder_somfy_keytis_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC25:
	.ascii	"Size upload exceeds allocated encoder b"
	.ascii	"uffer.\000"
	.section	.text.subghz_protocol_encoder_somfy_keytis_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_somfy_keytis_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_somfy_keytis_deserialize, %function
subghz_protocol_encoder_somfy_keytis_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #0
	mov	r4, r0
	mov	r5, r1
	bl	subghz_block_encoder_deserialize
	mov	r6, r0
	cmp	r0, #0
	bne	.L118
	add	r0, r4, #24
	bl	subghz_protocol_somfy_keytis_check_remote_controller
	ldrb	r1, [r4, #54]	@ zero_extendqisi2
	mov	r0, r4
	bl	subghz_protocol_somfy_keytis_gen_data
	cmp	r0, #0
	beq	.L114
	ldr	r3, [r4, #20]
	ldr	r2, .L123
	ldr	r7, .L123+4
	ldr	r8, .L123+20
	mov	r0, r3
	movs	r1, #12
	str	r2, [r0], #8
	ldr	r2, .L123+8
	str	r2, [r3, #4]
.L116:
	mov	r2, #2560
	bl	subghz_block_upload_pairs
	mov	r3, r0
	mov	r9, #640
	str	r7, [r0], #8
	str	r8, [r3, #4]
	str	r9, [sp, #4]
	ldrh	r3, [r4, #52]
	subs	r3, r3, #24
	uxtb	r3, r3
	str	r3, [sp]
	ldrd	r2, [r4, #32]
	movs	r1, #1
	bl	subghz_block_upload_manchester
	movs	r3, #24
	str	r3, [sp]
	str	r9, [sp, #4]
	ldr	r2, [r4, #64]
	movs	r3, #0
	movs	r1, #1
	bl	subghz_block_upload_manchester
	ldrb	r3, [r0, #-1]	@ zero_extendqisi2
	and	r3, r3, #192
	cmp	r3, #128
	itt	eq
	moveq	r3, #1073741824
	streq	r3, [r0], #4
	ldr	r2, [r0, #-4]
	ubfx	r3, r2, #0, #30
	add	r3, r3, #1920
	adds	r6, r6, #1
	bfi	r2, r3, #0, #30
	cmp	r6, #3
	str	r2, [r0, #-4]
	mov	r1, #6
	bne	.L116
	bic	r3, r3, #-1073741824
	add	r3, r3, #28416
	adds	r3, r3, #79
	bfi	r2, r3, #0, #30
	ldr	r3, [r4, #20]
	ldr	r1, [r4, #16]
	str	r2, [r0, #-4]
	subs	r3, r0, r3
	cmp	r1, r3, asr #2
	asr	r2, r3, #2
	bcs	.L117
	ldr	r2, .L123+12
	ldr	r1, .L123+16
	movs	r0, #2
	bl	furi_log_print_format
.L114:
	mov	r1, r5
	mov	r0, r4
	bl	subghz_block_encoder_save
	subs	r0, r0, #1
.L112:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L117:
	str	r2, [r4, #16]
	b	.L114
.L118:
	mov	r0, #-1
	b	.L112
.L124:
	.align	2
.L123:
	.word	-2147474233
	.word	-2147479098
	.word	1073831389
	.word	.LC25
	.word	.LC18
	.word	1073742464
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
	cbnz	r0, .L126
	ldr	r2, .L130
.L129:
	ldr	r1, .L130+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L127:
	clz	r0, r5
	lsrs	r0, r0, #5
	pop	{r4, r5, r6, pc}
.L126:
	cmp	r5, #0
	bne	.L127
	ldr	r1, .L130+8
	movs	r3, #1
	add	r2, r4, #64
	mov	r0, r6
	bl	flipper_format_insert_or_update_uint32
	cmp	r0, #0
	bne	.L127
	ldr	r2, .L130+12
	b	.L129
.L131:
	.align	2
.L130:
	.word	.LC23
	.word	.LC18
	.word	.LC21
	.word	.LC22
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
	.section	.rodata.str1.1
.LC26:
	.ascii	"Somfy Keytis\000"
	.section	.rodata.subghz_protocol_somfy_keytis,"a"
	.align	2
	.type	subghz_protocol_somfy_keytis, %object
	.size	subghz_protocol_somfy_keytis, 20
subghz_protocol_somfy_keytis:
	.word	.LC26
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
.LC19:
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
@ The same code is also used as:
	.global	subghz_protocol_decoder_somfy_telis_reset
	.thumb_set	subghz_protocol_decoder_somfy_telis_reset, subghz_protocol_decoder_somfy_keytis_reset
