@ Main firmware build of lib/subghz/protocols/beninca_arc.c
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
	.file	"beninca_arc.c"
	.text
	.section	.text.subghz_protocol_encoder_beninca_arc_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_beninca_arc_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_beninca_arc_stop, %function
subghz_protocol_encoder_beninca_arc_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_beninca_arc_stop, .-subghz_protocol_encoder_beninca_arc_stop
	.section	.text.subghz_protocol_encoder_beninca_arc_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_beninca_arc_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_beninca_arc_yield, %function
subghz_protocol_encoder_beninca_arc_yield:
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
	.size	subghz_protocol_encoder_beninca_arc_yield, .-subghz_protocol_encoder_beninca_arc_yield
	.section	.text.subghz_protocol_decoder_beninca_arc_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_reset, %function
subghz_protocol_decoder_beninca_arc_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_beninca_arc_reset, .-subghz_protocol_decoder_beninca_arc_reset
	.section	.rodata.subghz_protocol_encoder_beninca_arc_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Beninca ARC\000"
	.section	.text.subghz_protocol_encoder_beninca_arc_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_beninca_arc_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_beninca_arc_alloc, %function
subghz_protocol_encoder_beninca_arc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #80
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	movs	r3, #1
	str	r3, [r4, #8]
	mov	r3, #800
	str	r0, [r4, #72]
	str	r3, [r4, #16]
	mov	r0, #3200
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_beninca_arc
	.word	.LC0
	.size	subghz_protocol_encoder_beninca_arc_alloc, .-subghz_protocol_encoder_beninca_arc_alloc
	.section	.text.subghz_protocol_decoder_beninca_arc_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_alloc, %function
subghz_protocol_decoder_beninca_arc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #96
	bl	malloc
	ldr	r3, .L18
	str	r3, [r0]
	ldr	r3, .L18+4
	str	r3, [r0, #40]
	mov	r4, r0
	mov	r0, r5
	bl	subghz_environment_get_keystore
	movs	r3, #0
	str	r0, [r4, #88]
	str	r3, [r4, #16]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_beninca_arc
	.word	.LC0
	.size	subghz_protocol_decoder_beninca_arc_alloc, .-subghz_protocol_decoder_beninca_arc_alloc
	.section	.text.subghz_protocol_encoder_beninca_arc_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_beninca_arc_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_beninca_arc_free, %function
subghz_protocol_encoder_beninca_arc_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_beninca_arc_free, .-subghz_protocol_encoder_beninca_arc_free
	.section	.text.subghz_protocol_decoder_beninca_arc_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_free, %function
subghz_protocol_decoder_beninca_arc_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_beninca_arc_free, .-subghz_protocol_decoder_beninca_arc_free
	.section	.rodata.subghz_protocol_decoder_beninca_arc_serialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Rewind error\000"
.LC2:
	.ascii	"BenincaARC\000"
.LC3:
	.ascii	"Data\000"
.LC4:
	.ascii	"Unable to add Data\000"
	.section	.text.subghz_protocol_decoder_beninca_arc_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_serialize, %function
subghz_protocol_decoder_beninca_arc_serialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	movs	r3, #0
	strd	r3, r3, [sp]
	ldrd	ip, r7, [r5, #56]
	mov	r4, r0
	add	r5, sp, #8
.L23:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, ip, r3
	lsl	r0, r7, r0
	orrs	r2, r2, r0
	lsr	r1, r7, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r5, #-1]!
	bne	.L23
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L24
	ldr	r2, .L29
.L28:
	ldr	r1, .L29+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L22:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L24:
	cmp	r4, #0
	bne	.L22
	ldr	r1, .L29+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_insert_or_update_hex
	cmp	r0, #0
	bne	.L22
	ldr	r2, .L29+12
	b	.L28
.L30:
	.align	2
.L29:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_decoder_beninca_arc_serialize, .-subghz_protocol_decoder_beninca_arc_serialize
	.section	.text.get_subghz_protocol_beninca_arc_aes_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_subghz_protocol_beninca_arc_aes_key, %function
get_subghz_protocol_beninca_arc_aes_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	bl	subghz_keystore_get_data
	ldr	r6, [r0]
	movs	r3, #0
	movs	r5, #24
.L32:
	cmp	r3, r6
	beq	.L37
	ldr	r2, [r0, #8]
	mla	r2, r5, r3, r2
	adds	r3, r3, #1
	ldrh	r1, [r2, #16]
	cmp	r1, #9
	bne	.L32
	ldrd	r3, r2, [r2, #8]
.L33:
	subs	r7, r4, #1
	movs	r1, #56
.L35:
	rsb	r6, r1, #32
	sub	r5, r1, #32
	lsr	r0, r3, r1
	lsl	r6, r2, r6
	orrs	r0, r0, r6
	lsr	r5, r2, r5
	subs	r1, r1, #8
	orrs	r0, r0, r5
	cmn	r1, #8
	strb	r0, [r7, #1]!
	bne	.L35
	rev	r1, r2
	rev	r3, r3
	adds	r4, r4, #7
	movs	r2, #56
.L36:
	rsb	r6, r2, #32
	sub	r5, r2, #32
	lsr	r0, r1, r2
	lsl	r6, r3, r6
	orrs	r0, r0, r6
	lsr	r5, r3, r5
	subs	r2, r2, #8
	orrs	r0, r0, r5
	cmn	r2, #8
	strb	r0, [r4, #1]!
	bne	.L36
	pop	{r3, r4, r5, r6, r7, pc}
.L37:
	movs	r3, #0
	mov	r2, r3
	b	.L33
	.size	get_subghz_protocol_beninca_arc_aes_key, .-get_subghz_protocol_beninca_arc_aes_key
	.section	.text.subghz_protocol_beninca_arc_encrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_beninca_arc_encrypt, %function
subghz_protocol_beninca_arc_encrypt:
	@ args = 0, pretend = 0, frame = 208
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #212
	ldr	r3, [r4, #24]
	strb	r2, [sp, #9]
	rev	r3, r3
	str	r3, [sp]
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	strb	r3, [sp, #4]
	ldr	r3, [r4, #32]
	ldrh	r2, [r4, #32]
	mov	r0, r1
	lsrs	r1, r3, #24
	lsrs	r3, r3, #16
	strb	r3, [sp, #11]
	ldrh	r3, [r4, #40]
	strb	r1, [sp, #10]
	rev16	r2, r2
	rev16	r3, r3
	movs	r5, #0
	add	r1, sp, #16
	strh	r2, [sp, #12]	@ movhi
	strh	r3, [sp, #14]	@ movhi
	strb	r5, [sp, #5]
	strh	r5, [sp, #6]	@ movhi
	strb	r5, [sp, #8]
	bl	get_subghz_protocol_beninca_arc_aes_key
	add	r1, sp, #32
	add	r0, sp, #16
	bl	aes_key_expansion
	mov	r1, sp
	add	r0, sp, #32
	bl	aes128_encrypt
	movs	r1, #16
	mov	r0, sp
	bl	reverse_bits_in_bytes
	ldrd	r6, r2, [r4, #8]
	ldrd	r0, r3, [r4, #16]
	mov	r1, sp
.L42:
	ldrb	r7, [r1], #1	@ zero_extendqisi2
	lsls	r2, r2, #8
	adds	r5, r5, #1
	orr	r2, r2, r6, lsr #24
	uxtb	r5, r5
	orr	r6, r7, r6, lsl #8
	ldrb	r7, [r1, #7]	@ zero_extendqisi2
	lsls	r3, r3, #8
	cmp	r5, #8
	orr	r3, r3, r0, lsr #24
	orr	r0, r7, r0, lsl #8
	bne	.L42
	strd	r6, r2, [r4, #8]
	strd	r0, r3, [r4, #16]
	add	sp, sp, #212
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	subghz_protocol_beninca_arc_encrypt, .-subghz_protocol_beninca_arc_encrypt
	.section	.text.subghz_protocol_beninca_arc_decrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_beninca_arc_decrypt, %function
subghz_protocol_beninca_arc_decrypt:
	@ args = 0, pretend = 0, frame = 208
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrd	r9, lr, [r0, #8]
	sub	sp, sp, #212
	ldrd	r8, ip, [r0, #16]
	mov	r5, sp
	mov	r4, r0
	mov	r6, r1
	movs	r3, #56
	mov	r7, r5
.L45:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, r9, r3
	lsl	r0, lr, r0
	orrs	r2, r2, r0
	lsr	r1, lr, r1
	orrs	r2, r2, r1
	rsb	r0, r3, #32
	strb	r2, [r5], #1
	sub	r1, r3, #32
	lsr	r2, r8, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	subs	r3, r3, #8
	orrs	r2, r2, r1
	cmn	r3, #8
	strb	r2, [r5, #7]
	bne	.L45
	movs	r1, #16
	mov	r0, r7
	bl	reverse_bits_in_bytes
	mov	r0, r6
	add	r1, sp, #16
	bl	get_subghz_protocol_beninca_arc_aes_key
	add	r1, sp, #32
	add	r0, sp, #16
	bl	aes_key_expansion
	mov	r1, r7
	add	r0, sp, #32
	bl	aes128_decrypt
	ldr	r3, [sp]
	ldrb	r5, [sp, #9]	@ zero_extendqisi2
	ldrb	r6, [sp, #5]	@ zero_extendqisi2
	rev	r3, r3
	str	r3, [r4, #24]
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	strb	r3, [r4, #30]
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	orr	r5, r5, r3, lsl #24
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	orr	r5, r5, r3, lsl #16
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	orr	r5, r5, r3, lsl #8
	ldr	r3, [sp, #10]	@ unaligned
	rev	r3, r3
	str	r3, [r4, #32]
	ldrh	r3, [sp, #14]
	rev16	r3, r3
	uxth	r3, r3
	str	r3, [r4, #40]
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L46
	ldrb	r0, [r4, #30]	@ zero_extendqisi2
	bl	subghz_custom_btn_set_original
.L46:
	movs	r0, #2
	bl	subghz_custom_btn_set_max
	mov	r0, r5
	mov	r1, r6
	add	sp, sp, #212
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	subghz_protocol_beninca_arc_decrypt, .-subghz_protocol_beninca_arc_decrypt
	.section	.rodata.subghz_protocol_encoder_beninca_arc_deserialize.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Deserialize error\000"
.LC6:
	.ascii	"Repeat\000"
.LC7:
	.ascii	"Missing Data\000"
.LC8:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC9:
	.ascii	"Key\000"
.LC10:
	.ascii	"Unable to update Key\000"
.LC11:
	.ascii	"Unable to update Data\000"
	.section	.text.subghz_protocol_encoder_beninca_arc_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_beninca_arc_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_beninca_arc_deserialize, %function
subghz_protocol_encoder_beninca_arc_deserialize:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r3, r0, #24
	sub	sp, sp, #28
	mov	r4, r0
	mov	r0, r3
	mov	r5, r1
	str	r3, [sp, #8]
	bl	subghz_block_generic_deserialize
	mov	r6, r0
	cbz	r0, .L49
	ldr	r2, .L95
.L94:
	ldr	r1, .L95+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r6, #-1
.L48:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L49:
	ldr	r1, .L95+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L51
.L64:
	ldr	r2, .L95+12
	b	.L94
.L51:
	ldr	r1, .L95+16
	movs	r3, #8
	add	r2, sp, #16
	mov	r0, r5
	strd	r6, r6, [sp, #16]
	bl	flipper_format_read_hex
	cbnz	r0, .L52
	ldr	r2, .L95+20
	b	.L94
.L52:
	ldrd	r0, r3, [r4, #40]
	add	r1, sp, #16
	movs	r2, #8
.L53:
	ldrb	r7, [r1], #1	@ zero_extendqisi2
	subs	r2, r2, #1
	lsls	r3, r3, #8
	ands	r2, r2, #255
	orr	r3, r3, r0, lsr #24
	orr	r0, r7, r0, lsl #8
	bne	.L53
	strd	r0, r3, [r4, #40]
	ldr	r1, [r4, #72]
	ldr	r0, [sp, #8]
	bl	subghz_protocol_beninca_arc_decrypt
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L95+24
	cmp	r0, r3
	beq	.L54
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L55
	bl	furi_hal_subghz_get_rolling_counter_mult
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
.L93:
	str	r3, [r4, #56]
.L55:
	bl	subghz_custom_btn_get
	mov	r7, r0
	bl	subghz_custom_btn_get_original
	mov	r3, r0
	cbz	r7, .L56
	cmp	r7, #1
	bne	.L57
	cmp	r0, #2
	beq	.L70
	cmp	r0, #4
	beq	.L71
	cmp	r0, #0
	it	eq
	moveq	r3, #4
.L56:
	mov	r0, r4
	strb	r3, [r0, #54]!
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L58
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L95+28
	ldr	r1, .L95+4
	movs	r0, #5
	bl	furi_log_print_format
.L58:
	movw	r7, #1028
	mov	r8, #2
	mov	fp, #0
.L63:
	mov	r2, r8
	mov	r3, fp
	ldr	r1, [r4, #72]
	ldr	r0, [sp, #8]
	bl	subghz_protocol_beninca_arc_encrypt
	ldr	r3, [r4, #32]
	str	r3, [sp, #12]
	ldr	r9, [r4, #36]
	ldr	r2, [r4, #20]
	subw	r3, r7, #1028
	str	r3, [sp, #4]
	movs	r3, #63
.L60:
	ldr	r1, [sp, #4]
	add	r10, r2, r1
	adds	r1, r1, #4
	mov	r0, r1
	ldr	r1, [sp, #12]
	rsb	lr, r3, #32
	sub	ip, r3, #32
	lsrs	r1, r1, r3
	lsl	lr, r9, lr
	lsr	ip, r9, ip
	orr	r1, r1, lr
	orr	r1, r1, ip
	lsls	r1, r1, #31
	ittee	pl
	movpl	ip, #600
	movpl	r1, #300
	movmi	ip, #300
	movmi	r1, #600
	orr	r1, r1, #1073741824
	orr	ip, ip, #-2147483648
	str	ip, [r10]
	str	r1, [r2, r0]
	ldr	r1, [sp, #4]
	subs	r3, r3, #1
	adds	r1, r1, #8
	str	r1, [sp, #4]
	adds	r1, r3, #1
	bne	.L60
	ldr	r3, [r4, #40]
	ldr	r9, [r4, #44]
	str	r3, [sp, #4]
	sub	r1, r7, #516
	add	r1, r1, r2
	movs	r3, #63
.L62:
	ldr	r0, [sp, #4]
	rsb	lr, r3, #32
	sub	ip, r3, #32
	lsrs	r0, r0, r3
	lsl	lr, r9, lr
	lsr	ip, r9, ip
	orr	r0, r0, lr
	orr	r0, r0, ip
	lsls	r0, r0, #31
	add	r10, r1, #4
	ittee	pl
	movpl	ip, #600
	movpl	r0, #300
	movmi	ip, #300
	movmi	r0, #600
	orr	ip, ip, #-2147483648
	orr	r0, r0, #1073741824
	subs	r3, r3, #1
	str	ip, [r1], #8
	str	r0, [r10]
	bcs	.L62
	adds	r3, r2, r7
	ldr	r1, .L95+32
	str	r1, [r3, #-4]
	ldr	r3, .L95+36
	str	r3, [r2, r7]
	adds	r8, r8, #2
	add	r7, r7, #1032
	movw	r3, #4124
	adc	fp, fp, #0
	cmp	r7, r3
	bne	.L63
	movw	r3, #774
	str	r3, [r4, #16]
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L64
	ldrd	r8, lr, [r4, #32]
	add	r7, sp, #24
	mov	ip, r7
	movs	r3, #0
.L65:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, r8, r3
	lsl	r0, lr, r0
	orrs	r2, r2, r0
	lsr	r1, lr, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [ip, #-1]!
	bne	.L65
	ldr	r1, .L95+40
	movs	r3, #8
	add	r2, sp, #16
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L66
	ldr	r2, .L95+44
	b	.L94
.L54:
	ldr	r3, [r4, #56]
	adds	r3, r3, #1
	b	.L93
.L57:
	cmp	r7, #2
	bne	.L56
	cmp	r0, #2
	beq	.L74
	cmp	r0, #4
	beq	.L74
	cmp	r0, #0
	it	eq
	moveq	r3, #2
	b	.L56
.L70:
	movs	r3, #4
	b	.L56
.L71:
	movs	r3, #2
	b	.L56
.L74:
	movs	r3, #0
	b	.L56
.L66:
	ldrd	lr, ip, [r4, #40]
	movs	r3, #0
.L67:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, lr, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r7, #-1]!
	bne	.L67
	ldr	r1, .L95+16
	movs	r3, #8
	add	r2, sp, #16
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L68
	ldr	r2, .L95+48
	b	.L94
.L68:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L48
.L96:
	.align	2
.L95:
	.word	.LC5
	.word	.LC2
	.word	.LC6
	.word	.LC1
	.word	.LC3
	.word	.LC7
	.word	-2147483647
	.word	.LC8
	.word	-2147483348
	.word	1073750824
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.size	subghz_protocol_encoder_beninca_arc_deserialize, .-subghz_protocol_encoder_beninca_arc_deserialize
	.section	.text.subghz_protocol_decoder_beninca_arc_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_feed, %function
subghz_protocol_decoder_beninca_arc_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, r6, r7, lr}
	mov	r4, r0
	beq	.L98
	cmp	r3, #2
	beq	.L99
	cbnz	r3, .L97
	cbnz	r1, .L97
	cmp	r2, #9600
	ite	cc
	rsbcc	r2, r2, #9600
	subcs	r2, r2, #9600
	movw	r3, #2324
	cmp	r2, r3
	bhi	.L97
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L129:
	movs	r3, #1
	b	.L127
.L98:
	cbz	r1, .L105
	movs	r3, #2
	str	r3, [r0, #16]
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	str	r2, [r0, #20]
	cmp	r3, #64
	bne	.L106
	ldrd	r2, r3, [r0, #24]
	orrs	r1, r2, r3
	beq	.L97
	strd	r2, r3, [r0, #48]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
.L97:
	pop	{r4, r6, r7, pc}
.L106:
	cmp	r3, #128
	bne	.L97
	ldrd	r6, [r0, #24]
	strh	r3, [r0, #68]	@ movhi
	movs	r3, #0
	str	r3, [r0, #16]
	ldr	r3, [r0, #4]
	strd	r6, [r0, #56]
	cmp	r3, #0
	beq	.L97
	pop	{r4, r6, r7, lr}
	ldr	r1, [r0, #8]
	bx	r3	@ indirect register sibling call
.L99:
	cbnz	r1, .L105
	ldr	r3, [r0, #20]
	cmp	r3, #300
	bcs	.L107
	rsb	r3, r3, #300
	cmp	r3, #154
	bls	.L108
.L105:
	movs	r3, #0
.L127:
	str	r3, [r4, #16]
	b	.L97
.L107:
	sub	r1, r3, #300
	cmp	r1, #154
	bhi	.L109
	cmp	r2, #600
	bcs	.L110
	rsb	r1, r2, #600
	cmp	r1, #154
	bhi	.L112
.L111:
	movs	r1, #1
.L128:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L129
.L108:
	cmp	r2, #600
	bcs	.L110
	rsb	r2, r2, #600
.L125:
	cmp	r2, #154
	bhi	.L105
	b	.L111
.L110:
	sub	r2, r2, #600
	b	.L125
.L109:
	cmp	r3, #600
	bcs	.L114
.L112:
	rsb	r3, r3, #600
.L115:
	cmp	r3, #154
	bhi	.L105
	cmp	r2, #300
	ite	cc
	rsbcc	r2, r2, #300
	subcs	r2, r2, #300
	cmp	r2, #154
	bhi	.L105
	movs	r1, #0
	b	.L128
.L114:
	sub	r3, r3, #600
	b	.L115
	.size	subghz_protocol_decoder_beninca_arc_feed, .-subghz_protocol_decoder_beninca_arc_feed
	.section	.text.subghz_protocol_decoder_beninca_arc_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_get_hash_data, %function
subghz_protocol_decoder_beninca_arc_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_beninca_arc_get_hash_data, .-subghz_protocol_decoder_beninca_arc_get_hash_data
	.section	.text.subghz_protocol_decoder_beninca_arc_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_deserialize, %function
subghz_protocol_decoder_beninca_arc_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #128
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L131
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L133
	ldr	r2, .L140
.L139:
	ldr	r1, .L140+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L131:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L133:
	ldr	r1, .L140+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	strd	r4, r4, [sp]
	bl	flipper_format_read_hex
	cbnz	r0, .L135
	ldr	r2, .L140+12
	b	.L139
.L135:
	ldrd	r0, r3, [r5, #56]
	mov	r1, sp
	mov	r2, r4
.L136:
	adds	r2, r2, #1
	ldrb	r6, [r1], #1	@ zero_extendqisi2
	uxtb	r2, r2
	lsls	r3, r3, #8
	cmp	r2, #8
	orr	r3, r3, r0, lsr #24
	orr	r0, r6, r0, lsl #8
	bne	.L136
	strd	r0, r3, [r5, #56]
	b	.L131
.L141:
	.align	2
.L140:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC7
	.size	subghz_protocol_decoder_beninca_arc_deserialize, .-subghz_protocol_decoder_beninca_arc_deserialize
	.section	.rodata.subghz_protocol_decoder_beninca_arc_get_string.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"%s %db\015\012Key1:%08llX\015\012Key2:%08llX\015\012"
	.ascii	"Sn:%08lX Btn:%02X\015\012Mc:%0lX Cnt:%0lX\015\012Fx"
	.ascii	":%04lX\000"
	.section	.text.subghz_protocol_decoder_beninca_arc_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_beninca_arc_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_beninca_arc_get_string, %function
subghz_protocol_decoder_beninca_arc_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	sp, sp, #40
	mov	r5, r1
	adds	r0, r0, #40
	ldr	r1, [r0, #48]
	bl	subghz_protocol_beninca_arc_decrypt
	ldr	r3, .L143
	ldr	r1, [r4, #72]
	str	r1, [r3]
	movs	r2, #1
	strb	r2, [r3, #10]
	movs	r2, #32
	strb	r2, [r3, #9]
	mov	r6, #264
	ldrb	r2, [r4, #70]	@ zero_extendqisi2
	strb	r2, [r3, #11]
	strh	r6, [r3, #14]	@ movhi
	ldrh	r3, [r4, #80]
	ldr	r6, [r4]
	strd	r1, r3, [sp, #28]
	strd	r2, r0, [sp, #20]
	ldr	r3, [r4, #64]
	str	r3, [sp, #16]
	ldrd	r2, [r4, #56]
	strd	r2, [sp, #8]
	ldrd	r2, [r4, #48]
	strd	r2, [sp]
	ldr	r1, .L143+4
	ldrh	r3, [r4, #68]
	ldr	r2, [r6]
	mov	r0, r5
	bl	furi_string_printf
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L144:
	.align	2
.L143:
	.word	subghz_block_generic_global
	.word	.LC12
	.size	subghz_protocol_decoder_beninca_arc_get_string, .-subghz_protocol_decoder_beninca_arc_get_string
	.section	.rodata.subghz_protocol_beninca_arc_create_data.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Unable to add Data2\000"
	.section	.text.subghz_protocol_beninca_arc_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_beninca_arc_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_beninca_arc_create_data, %function
subghz_protocol_beninca_arc_create_data:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	strb	r3, [r0, #54]
	ldr	r3, [sp, #32]
	str	r3, [r0, #56]
	movw	r3, #43605
	str	r3, [r0, #64]
	add	r5, r0, #24
	movs	r3, #128
	mov	r4, r0
	str	r2, [r0, #48]
	strh	r3, [r0, #52]	@ movhi
	mov	r6, r1
	movs	r3, #0
	ldr	r1, [r0, #72]
	movs	r2, #1
	mov	r0, r5
	bl	subghz_protocol_beninca_arc_encrypt
	mov	r0, r5
	ldr	r2, [sp, #36]
	mov	r1, r6
	bl	subghz_block_generic_serialize
	movs	r3, #0
	strd	r3, r3, [sp]
	ldrd	ip, r7, [r4, #40]
	mov	r5, r0
	add	r4, sp, #8
.L146:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, ip, r3
	lsl	r0, r7, r0
	orrs	r2, r2, r0
	lsr	r1, r7, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r4, #-1]!
	bne	.L146
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L147
	ldr	r2, .L152
.L151:
	ldr	r1, .L152+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L148:
	clz	r0, r5
	lsrs	r0, r0, #5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L147:
	cmp	r5, #0
	bne	.L148
	ldr	r1, .L152+8
	movs	r3, #8
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_insert_or_update_hex
	cmp	r0, #0
	bne	.L148
	ldr	r2, .L152+12
	b	.L151
.L153:
	.align	2
.L152:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC13
	.size	subghz_protocol_beninca_arc_create_data, .-subghz_protocol_beninca_arc_create_data
	.global	subghz_protocol_beninca_arc
	.section	.rodata.subghz_protocol_beninca_arc,"a"
	.align	2
	.type	subghz_protocol_beninca_arc, %object
	.size	subghz_protocol_beninca_arc, 20
subghz_protocol_beninca_arc:
	.word	.LC0
	.byte	2
	.space	1
	.short	938
	.word	subghz_protocol_beninca_arc_encoder
	.word	subghz_protocol_beninca_arc_decoder
	.space	4
	.global	subghz_protocol_beninca_arc_encoder
	.section	.rodata.subghz_protocol_beninca_arc_encoder,"a"
	.align	2
	.type	subghz_protocol_beninca_arc_encoder, %object
	.size	subghz_protocol_beninca_arc_encoder, 20
subghz_protocol_beninca_arc_encoder:
	.word	subghz_protocol_encoder_beninca_arc_alloc
	.word	subghz_protocol_encoder_beninca_arc_free
	.word	subghz_protocol_encoder_beninca_arc_deserialize
	.word	subghz_protocol_encoder_beninca_arc_stop
	.word	subghz_protocol_encoder_beninca_arc_yield
	.global	subghz_protocol_beninca_arc_decoder
	.section	.rodata.subghz_protocol_beninca_arc_decoder,"a"
	.align	2
	.type	subghz_protocol_beninca_arc_decoder, %object
	.size	subghz_protocol_beninca_arc_decoder, 40
subghz_protocol_beninca_arc_decoder:
	.word	subghz_protocol_decoder_beninca_arc_alloc
	.word	subghz_protocol_decoder_beninca_arc_free
	.word	subghz_protocol_decoder_beninca_arc_feed
	.word	subghz_protocol_decoder_beninca_arc_reset
	.word	0
	.word	subghz_protocol_decoder_beninca_arc_get_string
	.word	subghz_protocol_decoder_beninca_arc_serialize
	.word	subghz_protocol_decoder_beninca_arc_deserialize
	.word	subghz_protocol_decoder_beninca_arc_get_hash_data
	.word	0
