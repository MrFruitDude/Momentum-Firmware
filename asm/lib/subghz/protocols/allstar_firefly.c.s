@ Main firmware build of lib/subghz/protocols/allstar_firefly.c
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
	.file	"allstar_firefly.c"
	.text
	.section	.text.subghz_protocol_encoder_allstar_firefly_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_stop, %function
subghz_protocol_encoder_allstar_firefly_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_allstar_firefly_stop, .-subghz_protocol_encoder_allstar_firefly_stop
	.section	.text.subghz_protocol_encoder_allstar_firefly_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_yield, %function
subghz_protocol_encoder_allstar_firefly_yield:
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
	.size	subghz_protocol_encoder_allstar_firefly_yield, .-subghz_protocol_encoder_allstar_firefly_yield
	.section	.text.subghz_protocol_decoder_allstar_firefly_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_reset, %function
subghz_protocol_decoder_allstar_firefly_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_allstar_firefly_reset, .-subghz_protocol_decoder_allstar_firefly_reset
	.section	.text.subghz_protocol_encoder_allstar_firefly_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_alloc, %function
subghz_protocol_encoder_allstar_firefly_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #5
	mov	r2, #256
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_allstar_firefly
	.size	subghz_protocol_encoder_allstar_firefly_alloc, .-subghz_protocol_encoder_allstar_firefly_alloc
	.section	.text.subghz_protocol_encoder_allstar_firefly_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_free, %function
subghz_protocol_encoder_allstar_firefly_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_allstar_firefly_free, .-subghz_protocol_encoder_allstar_firefly_free
	.section	.text.subghz_protocol_decoder_allstar_firefly_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_free, %function
subghz_protocol_decoder_allstar_firefly_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_allstar_firefly_free, .-subghz_protocol_decoder_allstar_firefly_free
	.section	.text.subghz_protocol_encoder_allstar_firefly_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_allstar_firefly_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_allstar_firefly_deserialize, %function
subghz_protocol_encoder_allstar_firefly_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_allstar_firefly_pwm
	.size	subghz_protocol_encoder_allstar_firefly_deserialize, .-subghz_protocol_encoder_allstar_firefly_deserialize
	.section	.text.subghz_protocol_decoder_allstar_firefly_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_alloc, %function
subghz_protocol_decoder_allstar_firefly_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_allstar_firefly
	.size	subghz_protocol_decoder_allstar_firefly_alloc, .-subghz_protocol_decoder_allstar_firefly_alloc
	.section	.text.subghz_protocol_decoder_allstar_firefly_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_feed, %function
subghz_protocol_decoder_allstar_firefly_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L26
	cmp	r3, #2
	beq	.L27
	cbnz	r3, .L25
	cbnz	r1, .L25
	ldr	r2, [sp, #4]
	movw	r3, #29999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #29952
	subhi	r3, r3, #29952
	addls	r3, r3, #48
	subhi	r3, r3, #48
	movw	r2, #1499
	cmp	r3, r2
	bhi	.L25
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L59:
	movs	r3, #1
	b	.L57
.L26:
	cbz	r1, .L31
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L57:
	str	r3, [r4, #16]
.L25:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L31:
	movs	r3, #0
	b	.L57
.L27:
	cmp	r1, #0
	bne	.L31
	ldr	r3, [r0, #20]
	cmp	r3, #4000
	bcs	.L32
	rsb	r1, r3, #4000
	cmp	r1, #300
	bcc	.L33
.L34:
	cmp	r3, #600
	ite	cc
	rsbcc	r3, r3, #600
	subcs	r3, r3, #600
	cmp	r3, #300
	bcs	.L35
	ldr	r3, [sp, #4]
	cmp	r3, #4000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #4000
	subcs	r3, r3, #4000
	cmp	r3, #300
	bcs	.L35
	movs	r1, #0
	b	.L58
.L32:
	sub	r1, r3, #4000
	cmp	r1, #300
	bcs	.L35
.L33:
	ldr	r2, [sp, #4]
	cmp	r2, #600
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #600
	subcs	r2, r2, #600
	cmp	r2, #300
	bcs	.L34
	movs	r1, #1
.L58:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L59
.L35:
	ldr	r2, [sp, #4]
	movw	r3, #29999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #29952
	subhi	r3, r3, #29952
	addls	r3, r3, #48
	subhi	r3, r3, #48
	movw	r2, #1499
	cmp	r3, r2
	bhi	.L31
	cmp	r1, #300
	bcs	.L44
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L44:
	ldr	r3, [r4, #20]
	cmp	r3, #600
	ite	cc
	rsbcc	r3, r3, #600
	subcs	r3, r3, #600
	cmp	r3, #300
	bcs	.L47
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L47:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L49
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L49
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L49:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L57
	.size	subghz_protocol_decoder_allstar_firefly_feed, .-subghz_protocol_decoder_allstar_firefly_feed
	.section	.text.subghz_protocol_decoder_allstar_firefly_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_get_hash_data, %function
subghz_protocol_decoder_allstar_firefly_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_allstar_firefly_get_hash_data, .-subghz_protocol_decoder_allstar_firefly_get_hash_data
	.section	.text.subghz_protocol_decoder_allstar_firefly_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_serialize, %function
subghz_protocol_decoder_allstar_firefly_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_allstar_firefly_serialize, .-subghz_protocol_decoder_allstar_firefly_serialize
	.section	.text.subghz_protocol_decoder_allstar_firefly_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_deserialize, %function
subghz_protocol_decoder_allstar_firefly_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #18
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_allstar_firefly_deserialize, .-subghz_protocol_decoder_allstar_firefly_deserialize
	.section	.rodata.subghz_protocol_decoder_allstar_firefly_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key:0x%05lX Yek:0x%05lX\015\012\000"
	.section	.text.subghz_protocol_decoder_allstar_firefly_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_allstar_firefly_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_allstar_firefly_get_string, %function
subghz_protocol_decoder_allstar_firefly_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	ldrd	r0, [r0, #48]
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r0, r0, #0, #20
	str	r0, [sp, #4]
	ldr	r3, [r4, #48]
	ldr	r1, .L64
	ubfx	r3, r3, #0, #20
	str	r3, [sp]
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r1, [r4, #48]
	movs	r2, #9
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	subghz_block_cat_dip3
.L65:
	.align	2
.L64:
	.word	.LC0
	.size	subghz_protocol_decoder_allstar_firefly_get_string, .-subghz_protocol_decoder_allstar_firefly_get_string
	.global	subghz_protocol_allstar_firefly
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Allstar Firefly\000"
	.section	.rodata.subghz_protocol_allstar_firefly,"a"
	.align	2
	.type	subghz_protocol_allstar_firefly, %object
	.size	subghz_protocol_allstar_firefly, 20
subghz_protocol_allstar_firefly:
	.word	.LC1
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_allstar_firefly_encoder
	.word	subghz_protocol_allstar_firefly_decoder
	.space	4
	.global	subghz_protocol_allstar_firefly_encoder
	.section	.rodata.subghz_protocol_allstar_firefly_encoder,"a"
	.align	2
	.type	subghz_protocol_allstar_firefly_encoder, %object
	.size	subghz_protocol_allstar_firefly_encoder, 20
subghz_protocol_allstar_firefly_encoder:
	.word	subghz_protocol_encoder_allstar_firefly_alloc
	.word	subghz_protocol_encoder_allstar_firefly_free
	.word	subghz_protocol_encoder_allstar_firefly_deserialize
	.word	subghz_protocol_encoder_allstar_firefly_stop
	.word	subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_allstar_firefly_decoder
	.section	.rodata.subghz_protocol_allstar_firefly_decoder,"a"
	.align	2
	.type	subghz_protocol_allstar_firefly_decoder, %object
	.size	subghz_protocol_allstar_firefly_decoder, 40
subghz_protocol_allstar_firefly_decoder:
	.word	subghz_protocol_decoder_allstar_firefly_alloc
	.word	subghz_protocol_decoder_allstar_firefly_free
	.word	subghz_protocol_decoder_allstar_firefly_feed
	.word	subghz_protocol_decoder_allstar_firefly_reset
	.word	0
	.word	subghz_protocol_decoder_allstar_firefly_get_string
	.word	subghz_protocol_decoder_allstar_firefly_serialize
	.word	subghz_protocol_decoder_allstar_firefly_deserialize
	.word	subghz_protocol_decoder_allstar_firefly_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_allstar_firefly_pwm,"a"
	.align	1
	.type	subghz_protocol_allstar_firefly_pwm, %object
	.size	subghz_protocol_allstar_firefly_pwm, 26
subghz_protocol_allstar_firefly_pwm:
	.short	600
	.short	4000
	.short	4000
	.short	600
	.byte	1
	.space	1
	.byte	18
	.space	3
	.short	30400
	.short	30400
	.space	8
@ The same code is also used as:
	.global	subghz_protocol_encoder_alutech_at_4n_stop
	.thumb_set	subghz_protocol_encoder_alutech_at_4n_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_ansonic_stop
	.thumb_set	subghz_protocol_encoder_ansonic_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_beninca_arc_stop
	.thumb_set	subghz_protocol_encoder_beninca_arc_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_bett_stop
	.thumb_set	subghz_protocol_encoder_bett_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_bin_raw_stop
	.thumb_set	subghz_protocol_encoder_bin_raw_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_came_stop
	.thumb_set	subghz_protocol_encoder_came_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_came_atomo_stop
	.thumb_set	subghz_protocol_encoder_came_atomo_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_chamb_code_stop
	.thumb_set	subghz_protocol_encoder_chamb_code_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_clemsa_stop
	.thumb_set	subghz_protocol_encoder_clemsa_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_dickert_mahs_stop
	.thumb_set	subghz_protocol_encoder_dickert_mahs_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_ditec_gol4_stop
	.thumb_set	subghz_protocol_encoder_ditec_gol4_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_doitrand_stop
	.thumb_set	subghz_protocol_encoder_doitrand_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_dooya_stop
	.thumb_set	subghz_protocol_encoder_dooya_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_elplast_stop
	.thumb_set	subghz_protocol_encoder_elplast_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_faac_slh_stop
	.thumb_set	subghz_protocol_encoder_faac_slh_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_feron_stop
	.thumb_set	subghz_protocol_encoder_feron_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_gangqi_stop
	.thumb_set	subghz_protocol_encoder_gangqi_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_gate_tx_stop
	.thumb_set	subghz_protocol_encoder_gate_tx_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_hay21_stop
	.thumb_set	subghz_protocol_encoder_hay21_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_hollarm_stop
	.thumb_set	subghz_protocol_encoder_hollarm_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_holtek_stop
	.thumb_set	subghz_protocol_encoder_holtek_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_holtek_th12x_stop
	.thumb_set	subghz_protocol_encoder_holtek_th12x_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_honeywell_stop
	.thumb_set	subghz_protocol_encoder_honeywell_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_honeywell_wdb_stop
	.thumb_set	subghz_protocol_encoder_honeywell_wdb_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_jarolift_stop
	.thumb_set	subghz_protocol_encoder_jarolift_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_keyfinder_stop
	.thumb_set	subghz_protocol_encoder_keyfinder_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_kinggates_stylo_4k_stop
	.thumb_set	subghz_protocol_encoder_kinggates_stylo_4k_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_legrand_stop
	.thumb_set	subghz_protocol_encoder_legrand_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_linear_stop
	.thumb_set	subghz_protocol_encoder_linear_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_linear_delta3_stop
	.thumb_set	subghz_protocol_encoder_linear_delta3_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_marantec24_stop
	.thumb_set	subghz_protocol_encoder_marantec24_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_mastercode_stop
	.thumb_set	subghz_protocol_encoder_mastercode_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_megacode_stop
	.thumb_set	subghz_protocol_encoder_megacode_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_nero_radio_stop
	.thumb_set	subghz_protocol_encoder_nero_radio_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_nero_sketch_stop
	.thumb_set	subghz_protocol_encoder_nero_sketch_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_nice_flo_stop
	.thumb_set	subghz_protocol_encoder_nice_flo_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_nice_flor_s_stop
	.thumb_set	subghz_protocol_encoder_nice_flor_s_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_nord_ice_stop
	.thumb_set	subghz_protocol_encoder_nord_ice_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_phoenix_v2_stop
	.thumb_set	subghz_protocol_encoder_phoenix_v2_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_princeton_stop
	.thumb_set	subghz_protocol_encoder_princeton_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_revers_rb2_stop
	.thumb_set	subghz_protocol_encoder_revers_rb2_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_roger_stop
	.thumb_set	subghz_protocol_encoder_roger_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_secplus_v1_stop
	.thumb_set	subghz_protocol_encoder_secplus_v1_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_smc5326_stop
	.thumb_set	subghz_protocol_encoder_smc5326_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_somfy_keytis_stop
	.thumb_set	subghz_protocol_encoder_somfy_keytis_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_somfy_telis_stop
	.thumb_set	subghz_protocol_encoder_somfy_telis_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_treadmill37_stop
	.thumb_set	subghz_protocol_encoder_treadmill37_stop, subghz_protocol_encoder_allstar_firefly_stop
	.global	subghz_protocol_encoder_alutech_at_4n_yield
	.thumb_set	subghz_protocol_encoder_alutech_at_4n_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_ansonic_yield
	.thumb_set	subghz_protocol_encoder_ansonic_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_beninca_arc_yield
	.thumb_set	subghz_protocol_encoder_beninca_arc_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_bett_yield
	.thumb_set	subghz_protocol_encoder_bett_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_bin_raw_yield
	.thumb_set	subghz_protocol_encoder_bin_raw_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_came_yield
	.thumb_set	subghz_protocol_encoder_came_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_came_atomo_yield
	.thumb_set	subghz_protocol_encoder_came_atomo_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_came_twee_yield
	.thumb_set	subghz_protocol_encoder_came_twee_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_chamb_code_yield
	.thumb_set	subghz_protocol_encoder_chamb_code_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_clemsa_yield
	.thumb_set	subghz_protocol_encoder_clemsa_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_dickert_mahs_yield
	.thumb_set	subghz_protocol_encoder_dickert_mahs_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_ditec_gol4_yield
	.thumb_set	subghz_protocol_encoder_ditec_gol4_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_doitrand_yield
	.thumb_set	subghz_protocol_encoder_doitrand_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_dooya_yield
	.thumb_set	subghz_protocol_encoder_dooya_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_elplast_yield
	.thumb_set	subghz_protocol_encoder_elplast_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_faac_slh_yield
	.thumb_set	subghz_protocol_encoder_faac_slh_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_feron_yield
	.thumb_set	subghz_protocol_encoder_feron_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_gangqi_yield
	.thumb_set	subghz_protocol_encoder_gangqi_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_gate_tx_yield
	.thumb_set	subghz_protocol_encoder_gate_tx_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_hay21_yield
	.thumb_set	subghz_protocol_encoder_hay21_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_hollarm_yield
	.thumb_set	subghz_protocol_encoder_hollarm_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_holtek_yield
	.thumb_set	subghz_protocol_encoder_holtek_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_holtek_th12x_yield
	.thumb_set	subghz_protocol_encoder_holtek_th12x_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_honeywell_yield
	.thumb_set	subghz_protocol_encoder_honeywell_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_honeywell_wdb_yield
	.thumb_set	subghz_protocol_encoder_honeywell_wdb_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_hormann_yield
	.thumb_set	subghz_protocol_encoder_hormann_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_intertechno_v3_yield
	.thumb_set	subghz_protocol_encoder_intertechno_v3_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_jarolift_yield
	.thumb_set	subghz_protocol_encoder_jarolift_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_keeloq_yield
	.thumb_set	subghz_protocol_encoder_keeloq_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_keyfinder_yield
	.thumb_set	subghz_protocol_encoder_keyfinder_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_kinggates_stylo_4k_yield
	.thumb_set	subghz_protocol_encoder_kinggates_stylo_4k_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_legrand_yield
	.thumb_set	subghz_protocol_encoder_legrand_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_linear_yield
	.thumb_set	subghz_protocol_encoder_linear_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_linear_delta3_yield
	.thumb_set	subghz_protocol_encoder_linear_delta3_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_magellan_yield
	.thumb_set	subghz_protocol_encoder_magellan_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_marantec_yield
	.thumb_set	subghz_protocol_encoder_marantec_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_marantec24_yield
	.thumb_set	subghz_protocol_encoder_marantec24_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_mastercode_yield
	.thumb_set	subghz_protocol_encoder_mastercode_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_megacode_yield
	.thumb_set	subghz_protocol_encoder_megacode_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_nero_radio_yield
	.thumb_set	subghz_protocol_encoder_nero_radio_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_nero_sketch_yield
	.thumb_set	subghz_protocol_encoder_nero_sketch_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_nice_flo_yield
	.thumb_set	subghz_protocol_encoder_nice_flo_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_nice_flor_s_yield
	.thumb_set	subghz_protocol_encoder_nice_flor_s_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_nord_ice_yield
	.thumb_set	subghz_protocol_encoder_nord_ice_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_phoenix_v2_yield
	.thumb_set	subghz_protocol_encoder_phoenix_v2_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_power_smart_yield
	.thumb_set	subghz_protocol_encoder_power_smart_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_princeton_yield
	.thumb_set	subghz_protocol_encoder_princeton_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_revers_rb2_yield
	.thumb_set	subghz_protocol_encoder_revers_rb2_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_roger_yield
	.thumb_set	subghz_protocol_encoder_roger_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_secplus_v1_yield
	.thumb_set	subghz_protocol_encoder_secplus_v1_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_secplus_v2_yield
	.thumb_set	subghz_protocol_encoder_secplus_v2_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_smc5326_yield
	.thumb_set	subghz_protocol_encoder_smc5326_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_somfy_keytis_yield
	.thumb_set	subghz_protocol_encoder_somfy_keytis_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_somfy_telis_yield
	.thumb_set	subghz_protocol_encoder_somfy_telis_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_encoder_treadmill37_yield
	.thumb_set	subghz_protocol_encoder_treadmill37_yield, subghz_protocol_encoder_allstar_firefly_yield
	.global	subghz_protocol_decoder_alutech_at_4n_reset
	.thumb_set	subghz_protocol_decoder_alutech_at_4n_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_ansonic_reset
	.thumb_set	subghz_protocol_decoder_ansonic_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_beninca_arc_reset
	.thumb_set	subghz_protocol_decoder_beninca_arc_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_bett_reset
	.thumb_set	subghz_protocol_decoder_bett_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_came_reset
	.thumb_set	subghz_protocol_decoder_came_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_chamb_code_reset
	.thumb_set	subghz_protocol_decoder_chamb_code_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_clemsa_reset
	.thumb_set	subghz_protocol_decoder_clemsa_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_dickert_mahs_reset
	.thumb_set	subghz_protocol_decoder_dickert_mahs_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_ditec_gol4_reset
	.thumb_set	subghz_protocol_decoder_ditec_gol4_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_doitrand_reset
	.thumb_set	subghz_protocol_decoder_doitrand_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_dooya_reset
	.thumb_set	subghz_protocol_decoder_dooya_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_elplast_reset
	.thumb_set	subghz_protocol_decoder_elplast_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_faac_slh_reset
	.thumb_set	subghz_protocol_decoder_faac_slh_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_feron_reset
	.thumb_set	subghz_protocol_decoder_feron_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_gangqi_reset
	.thumb_set	subghz_protocol_decoder_gangqi_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_gate_tx_reset
	.thumb_set	subghz_protocol_decoder_gate_tx_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_hay21_reset
	.thumb_set	subghz_protocol_decoder_hay21_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_hollarm_reset
	.thumb_set	subghz_protocol_decoder_hollarm_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_holtek_reset
	.thumb_set	subghz_protocol_decoder_holtek_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_holtek_th12x_reset
	.thumb_set	subghz_protocol_decoder_holtek_th12x_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_honeywell_wdb_reset
	.thumb_set	subghz_protocol_decoder_honeywell_wdb_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_hormann_reset
	.thumb_set	subghz_protocol_decoder_hormann_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_ido_reset
	.thumb_set	subghz_protocol_decoder_ido_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_intertechno_v3_reset
	.thumb_set	subghz_protocol_decoder_intertechno_v3_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_jarolift_reset
	.thumb_set	subghz_protocol_decoder_jarolift_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_keyfinder_reset
	.thumb_set	subghz_protocol_decoder_keyfinder_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_kinggates_stylo_4k_reset
	.thumb_set	subghz_protocol_decoder_kinggates_stylo_4k_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_linear_reset
	.thumb_set	subghz_protocol_decoder_linear_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_magellan_reset
	.thumb_set	subghz_protocol_decoder_magellan_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_marantec24_reset
	.thumb_set	subghz_protocol_decoder_marantec24_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_mastercode_reset
	.thumb_set	subghz_protocol_decoder_mastercode_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_megacode_reset
	.thumb_set	subghz_protocol_decoder_megacode_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_nero_radio_reset
	.thumb_set	subghz_protocol_decoder_nero_radio_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_nero_sketch_reset
	.thumb_set	subghz_protocol_decoder_nero_sketch_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_nice_flo_reset
	.thumb_set	subghz_protocol_decoder_nice_flo_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_nice_flor_s_reset
	.thumb_set	subghz_protocol_decoder_nice_flor_s_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_nord_ice_reset
	.thumb_set	subghz_protocol_decoder_nord_ice_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_phoenix_v2_reset
	.thumb_set	subghz_protocol_decoder_phoenix_v2_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_roger_reset
	.thumb_set	subghz_protocol_decoder_roger_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_decoder_treadmill37_reset
	.thumb_set	subghz_protocol_decoder_treadmill37_reset, subghz_protocol_decoder_allstar_firefly_reset
	.global	subghz_protocol_encoder_alutech_at_4n_free
	.thumb_set	subghz_protocol_encoder_alutech_at_4n_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_ansonic_free
	.thumb_set	subghz_protocol_encoder_ansonic_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_beninca_arc_free
	.thumb_set	subghz_protocol_encoder_beninca_arc_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_bett_free
	.thumb_set	subghz_protocol_encoder_bett_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_came_free
	.thumb_set	subghz_protocol_encoder_came_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_came_atomo_free
	.thumb_set	subghz_protocol_encoder_came_atomo_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_came_twee_free
	.thumb_set	subghz_protocol_encoder_came_twee_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_chamb_code_free
	.thumb_set	subghz_protocol_encoder_chamb_code_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_clemsa_free
	.thumb_set	subghz_protocol_encoder_clemsa_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_dickert_mahs_free
	.thumb_set	subghz_protocol_encoder_dickert_mahs_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_ditec_gol4_free
	.thumb_set	subghz_protocol_encoder_ditec_gol4_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_doitrand_free
	.thumb_set	subghz_protocol_encoder_doitrand_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_dooya_free
	.thumb_set	subghz_protocol_encoder_dooya_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_elplast_free
	.thumb_set	subghz_protocol_encoder_elplast_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_faac_slh_free
	.thumb_set	subghz_protocol_encoder_faac_slh_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_feron_free
	.thumb_set	subghz_protocol_encoder_feron_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_gangqi_free
	.thumb_set	subghz_protocol_encoder_gangqi_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_gate_tx_free
	.thumb_set	subghz_protocol_encoder_gate_tx_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_hay21_free
	.thumb_set	subghz_protocol_encoder_hay21_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_hollarm_free
	.thumb_set	subghz_protocol_encoder_hollarm_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_holtek_free
	.thumb_set	subghz_protocol_encoder_holtek_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_holtek_th12x_free
	.thumb_set	subghz_protocol_encoder_holtek_th12x_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_honeywell_free
	.thumb_set	subghz_protocol_encoder_honeywell_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_honeywell_wdb_free
	.thumb_set	subghz_protocol_encoder_honeywell_wdb_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_hormann_free
	.thumb_set	subghz_protocol_encoder_hormann_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_intertechno_v3_free
	.thumb_set	subghz_protocol_encoder_intertechno_v3_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_jarolift_free
	.thumb_set	subghz_protocol_encoder_jarolift_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_keyfinder_free
	.thumb_set	subghz_protocol_encoder_keyfinder_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_kinggates_stylo_4k_free
	.thumb_set	subghz_protocol_encoder_kinggates_stylo_4k_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_legrand_free
	.thumb_set	subghz_protocol_encoder_legrand_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_linear_free
	.thumb_set	subghz_protocol_encoder_linear_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_linear_delta3_free
	.thumb_set	subghz_protocol_encoder_linear_delta3_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_magellan_free
	.thumb_set	subghz_protocol_encoder_magellan_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_marantec_free
	.thumb_set	subghz_protocol_encoder_marantec_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_marantec24_free
	.thumb_set	subghz_protocol_encoder_marantec24_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_mastercode_free
	.thumb_set	subghz_protocol_encoder_mastercode_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_megacode_free
	.thumb_set	subghz_protocol_encoder_megacode_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_nero_radio_free
	.thumb_set	subghz_protocol_encoder_nero_radio_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_nero_sketch_free
	.thumb_set	subghz_protocol_encoder_nero_sketch_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_nice_flo_free
	.thumb_set	subghz_protocol_encoder_nice_flo_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_nice_flor_s_free
	.thumb_set	subghz_protocol_encoder_nice_flor_s_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_nord_ice_free
	.thumb_set	subghz_protocol_encoder_nord_ice_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_phoenix_v2_free
	.thumb_set	subghz_protocol_encoder_phoenix_v2_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_power_smart_free
	.thumb_set	subghz_protocol_encoder_power_smart_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_princeton_free
	.thumb_set	subghz_protocol_encoder_princeton_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_revers_rb2_free
	.thumb_set	subghz_protocol_encoder_revers_rb2_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_roger_free
	.thumb_set	subghz_protocol_encoder_roger_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_secplus_v1_free
	.thumb_set	subghz_protocol_encoder_secplus_v1_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_secplus_v2_free
	.thumb_set	subghz_protocol_encoder_secplus_v2_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_smc5326_free
	.thumb_set	subghz_protocol_encoder_smc5326_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_somfy_keytis_free
	.thumb_set	subghz_protocol_encoder_somfy_keytis_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_somfy_telis_free
	.thumb_set	subghz_protocol_encoder_somfy_telis_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_encoder_treadmill37_free
	.thumb_set	subghz_protocol_encoder_treadmill37_free, subghz_protocol_encoder_allstar_firefly_free
	.global	subghz_protocol_decoder_alutech_at_4n_free
	.thumb_set	subghz_protocol_decoder_alutech_at_4n_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_ansonic_free
	.thumb_set	subghz_protocol_decoder_ansonic_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_beninca_arc_free
	.thumb_set	subghz_protocol_decoder_beninca_arc_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_bett_free
	.thumb_set	subghz_protocol_decoder_bett_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_came_free
	.thumb_set	subghz_protocol_decoder_came_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_came_atomo_free
	.thumb_set	subghz_protocol_decoder_came_atomo_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_came_twee_free
	.thumb_set	subghz_protocol_decoder_came_twee_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_chamb_code_free
	.thumb_set	subghz_protocol_decoder_chamb_code_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_clemsa_free
	.thumb_set	subghz_protocol_decoder_clemsa_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_dickert_mahs_free
	.thumb_set	subghz_protocol_decoder_dickert_mahs_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_ditec_gol4_free
	.thumb_set	subghz_protocol_decoder_ditec_gol4_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_doitrand_free
	.thumb_set	subghz_protocol_decoder_doitrand_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_dooya_free
	.thumb_set	subghz_protocol_decoder_dooya_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_elplast_free
	.thumb_set	subghz_protocol_decoder_elplast_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_faac_slh_free
	.thumb_set	subghz_protocol_decoder_faac_slh_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_feron_free
	.thumb_set	subghz_protocol_decoder_feron_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_gangqi_free
	.thumb_set	subghz_protocol_decoder_gangqi_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_gate_tx_free
	.thumb_set	subghz_protocol_decoder_gate_tx_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_hay21_free
	.thumb_set	subghz_protocol_decoder_hay21_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_hollarm_free
	.thumb_set	subghz_protocol_decoder_hollarm_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_holtek_free
	.thumb_set	subghz_protocol_decoder_holtek_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_holtek_th12x_free
	.thumb_set	subghz_protocol_decoder_holtek_th12x_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_honeywell_free
	.thumb_set	subghz_protocol_decoder_honeywell_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_honeywell_wdb_free
	.thumb_set	subghz_protocol_decoder_honeywell_wdb_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_hormann_free
	.thumb_set	subghz_protocol_decoder_hormann_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_ido_free
	.thumb_set	subghz_protocol_decoder_ido_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_intertechno_v3_free
	.thumb_set	subghz_protocol_decoder_intertechno_v3_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_jarolift_free
	.thumb_set	subghz_protocol_decoder_jarolift_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_keyfinder_free
	.thumb_set	subghz_protocol_decoder_keyfinder_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_kinggates_stylo_4k_free
	.thumb_set	subghz_protocol_decoder_kinggates_stylo_4k_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_legrand_free
	.thumb_set	subghz_protocol_decoder_legrand_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_linear_free
	.thumb_set	subghz_protocol_decoder_linear_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_linear_delta3_free
	.thumb_set	subghz_protocol_decoder_linear_delta3_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_magellan_free
	.thumb_set	subghz_protocol_decoder_magellan_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_marantec_free
	.thumb_set	subghz_protocol_decoder_marantec_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_marantec24_free
	.thumb_set	subghz_protocol_decoder_marantec24_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_mastercode_free
	.thumb_set	subghz_protocol_decoder_mastercode_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_megacode_free
	.thumb_set	subghz_protocol_decoder_megacode_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_nero_radio_free
	.thumb_set	subghz_protocol_decoder_nero_radio_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_nero_sketch_free
	.thumb_set	subghz_protocol_decoder_nero_sketch_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_nice_flo_free
	.thumb_set	subghz_protocol_decoder_nice_flo_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_nice_flor_s_free
	.thumb_set	subghz_protocol_decoder_nice_flor_s_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_nord_ice_free
	.thumb_set	subghz_protocol_decoder_nord_ice_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_phoenix_v2_free
	.thumb_set	subghz_protocol_decoder_phoenix_v2_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_power_smart_free
	.thumb_set	subghz_protocol_decoder_power_smart_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_princeton_free
	.thumb_set	subghz_protocol_decoder_princeton_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_revers_rb2_free
	.thumb_set	subghz_protocol_decoder_revers_rb2_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_roger_free
	.thumb_set	subghz_protocol_decoder_roger_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_secplus_v1_free
	.thumb_set	subghz_protocol_decoder_secplus_v1_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_secplus_v2_free
	.thumb_set	subghz_protocol_decoder_secplus_v2_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_smc5326_free
	.thumb_set	subghz_protocol_decoder_smc5326_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_somfy_keytis_free
	.thumb_set	subghz_protocol_decoder_somfy_keytis_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_somfy_telis_free
	.thumb_set	subghz_protocol_decoder_somfy_telis_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_treadmill37_free
	.thumb_set	subghz_protocol_decoder_treadmill37_free, subghz_protocol_decoder_allstar_firefly_free
	.global	subghz_protocol_decoder_ansonic_get_hash_data
	.thumb_set	subghz_protocol_decoder_ansonic_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_beninca_arc_get_hash_data
	.thumb_set	subghz_protocol_decoder_beninca_arc_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_bett_get_hash_data
	.thumb_set	subghz_protocol_decoder_bett_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_came_get_hash_data
	.thumb_set	subghz_protocol_decoder_came_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_came_atomo_get_hash_data
	.thumb_set	subghz_protocol_decoder_came_atomo_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_came_twee_get_hash_data
	.thumb_set	subghz_protocol_decoder_came_twee_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_chamb_code_get_hash_data
	.thumb_set	subghz_protocol_decoder_chamb_code_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_clemsa_get_hash_data
	.thumb_set	subghz_protocol_decoder_clemsa_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_dickert_mahs_get_hash_data
	.thumb_set	subghz_protocol_decoder_dickert_mahs_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_ditec_gol4_get_hash_data
	.thumb_set	subghz_protocol_decoder_ditec_gol4_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_doitrand_get_hash_data
	.thumb_set	subghz_protocol_decoder_doitrand_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_dooya_get_hash_data
	.thumb_set	subghz_protocol_decoder_dooya_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_elplast_get_hash_data
	.thumb_set	subghz_protocol_decoder_elplast_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_faac_slh_get_hash_data
	.thumb_set	subghz_protocol_decoder_faac_slh_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_feron_get_hash_data
	.thumb_set	subghz_protocol_decoder_feron_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_gangqi_get_hash_data
	.thumb_set	subghz_protocol_decoder_gangqi_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_gate_tx_get_hash_data
	.thumb_set	subghz_protocol_decoder_gate_tx_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_hay21_get_hash_data
	.thumb_set	subghz_protocol_decoder_hay21_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_hollarm_get_hash_data
	.thumb_set	subghz_protocol_decoder_hollarm_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_holtek_get_hash_data
	.thumb_set	subghz_protocol_decoder_holtek_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_holtek_th12x_get_hash_data
	.thumb_set	subghz_protocol_decoder_holtek_th12x_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_honeywell_get_hash_data
	.thumb_set	subghz_protocol_decoder_honeywell_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_honeywell_wdb_get_hash_data
	.thumb_set	subghz_protocol_decoder_honeywell_wdb_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_hormann_get_hash_data
	.thumb_set	subghz_protocol_decoder_hormann_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_ido_get_hash_data
	.thumb_set	subghz_protocol_decoder_ido_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_intertechno_v3_get_hash_data
	.thumb_set	subghz_protocol_decoder_intertechno_v3_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_keeloq_get_hash_data
	.thumb_set	subghz_protocol_decoder_keeloq_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data
	.thumb_set	subghz_protocol_decoder_kinggates_stylo_4k_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_legrand_get_hash_data
	.thumb_set	subghz_protocol_decoder_legrand_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_linear_get_hash_data
	.thumb_set	subghz_protocol_decoder_linear_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_magellan_get_hash_data
	.thumb_set	subghz_protocol_decoder_magellan_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_marantec_get_hash_data
	.thumb_set	subghz_protocol_decoder_marantec_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_marantec24_get_hash_data
	.thumb_set	subghz_protocol_decoder_marantec24_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_mastercode_get_hash_data
	.thumb_set	subghz_protocol_decoder_mastercode_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_megacode_get_hash_data
	.thumb_set	subghz_protocol_decoder_megacode_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_nero_radio_get_hash_data
	.thumb_set	subghz_protocol_decoder_nero_radio_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_nero_sketch_get_hash_data
	.thumb_set	subghz_protocol_decoder_nero_sketch_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_nice_flo_get_hash_data
	.thumb_set	subghz_protocol_decoder_nice_flo_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_nice_flor_s_get_hash_data
	.thumb_set	subghz_protocol_decoder_nice_flor_s_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_nord_ice_get_hash_data
	.thumb_set	subghz_protocol_decoder_nord_ice_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_phoenix_v2_get_hash_data
	.thumb_set	subghz_protocol_decoder_phoenix_v2_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_power_smart_get_hash_data
	.thumb_set	subghz_protocol_decoder_power_smart_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_princeton_get_hash_data
	.thumb_set	subghz_protocol_decoder_princeton_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_secplus_v1_get_hash_data
	.thumb_set	subghz_protocol_decoder_secplus_v1_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_secplus_v2_get_hash_data
	.thumb_set	subghz_protocol_decoder_secplus_v2_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_smc5326_get_hash_data
	.thumb_set	subghz_protocol_decoder_smc5326_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_somfy_keytis_get_hash_data
	.thumb_set	subghz_protocol_decoder_somfy_keytis_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_somfy_telis_get_hash_data
	.thumb_set	subghz_protocol_decoder_somfy_telis_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_treadmill37_get_hash_data
	.thumb_set	subghz_protocol_decoder_treadmill37_get_hash_data, subghz_protocol_decoder_allstar_firefly_get_hash_data
	.global	subghz_protocol_decoder_ansonic_serialize
	.thumb_set	subghz_protocol_decoder_ansonic_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_bett_serialize
	.thumb_set	subghz_protocol_decoder_bett_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_came_serialize
	.thumb_set	subghz_protocol_decoder_came_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_came_atomo_serialize
	.thumb_set	subghz_protocol_decoder_came_atomo_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_came_twee_serialize
	.thumb_set	subghz_protocol_decoder_came_twee_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_chamb_code_serialize
	.thumb_set	subghz_protocol_decoder_chamb_code_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_clemsa_serialize
	.thumb_set	subghz_protocol_decoder_clemsa_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_dickert_mahs_serialize
	.thumb_set	subghz_protocol_decoder_dickert_mahs_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_ditec_gol4_serialize
	.thumb_set	subghz_protocol_decoder_ditec_gol4_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_doitrand_serialize
	.thumb_set	subghz_protocol_decoder_doitrand_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_dooya_serialize
	.thumb_set	subghz_protocol_decoder_dooya_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_elplast_serialize
	.thumb_set	subghz_protocol_decoder_elplast_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_feron_serialize
	.thumb_set	subghz_protocol_decoder_feron_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_gangqi_serialize
	.thumb_set	subghz_protocol_decoder_gangqi_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_gate_tx_serialize
	.thumb_set	subghz_protocol_decoder_gate_tx_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_hay21_serialize
	.thumb_set	subghz_protocol_decoder_hay21_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_hollarm_serialize
	.thumb_set	subghz_protocol_decoder_hollarm_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_holtek_serialize
	.thumb_set	subghz_protocol_decoder_holtek_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_honeywell_serialize
	.thumb_set	subghz_protocol_decoder_honeywell_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_honeywell_wdb_serialize
	.thumb_set	subghz_protocol_decoder_honeywell_wdb_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_hormann_serialize
	.thumb_set	subghz_protocol_decoder_hormann_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_ido_serialize
	.thumb_set	subghz_protocol_decoder_ido_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_intertechno_v3_serialize
	.thumb_set	subghz_protocol_decoder_intertechno_v3_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_keyfinder_serialize
	.thumb_set	subghz_protocol_decoder_keyfinder_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_linear_serialize
	.thumb_set	subghz_protocol_decoder_linear_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_linear_delta3_serialize
	.thumb_set	subghz_protocol_decoder_linear_delta3_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_magellan_serialize
	.thumb_set	subghz_protocol_decoder_magellan_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_marantec_serialize
	.thumb_set	subghz_protocol_decoder_marantec_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_marantec24_serialize
	.thumb_set	subghz_protocol_decoder_marantec24_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_mastercode_serialize
	.thumb_set	subghz_protocol_decoder_mastercode_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_megacode_serialize
	.thumb_set	subghz_protocol_decoder_megacode_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_nero_radio_serialize
	.thumb_set	subghz_protocol_decoder_nero_radio_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_nero_sketch_serialize
	.thumb_set	subghz_protocol_decoder_nero_sketch_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_nice_flo_serialize
	.thumb_set	subghz_protocol_decoder_nice_flo_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_nord_ice_serialize
	.thumb_set	subghz_protocol_decoder_nord_ice_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_phoenix_v2_serialize
	.thumb_set	subghz_protocol_decoder_phoenix_v2_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_power_smart_serialize
	.thumb_set	subghz_protocol_decoder_power_smart_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_revers_rb2_serialize
	.thumb_set	subghz_protocol_decoder_revers_rb2_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_roger_serialize
	.thumb_set	subghz_protocol_decoder_roger_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_secplus_v1_serialize
	.thumb_set	subghz_protocol_decoder_secplus_v1_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_somfy_telis_serialize
	.thumb_set	subghz_protocol_decoder_somfy_telis_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_treadmill37_serialize
	.thumb_set	subghz_protocol_decoder_treadmill37_serialize, subghz_protocol_decoder_allstar_firefly_serialize
	.global	subghz_protocol_decoder_bett_deserialize
	.thumb_set	subghz_protocol_decoder_bett_deserialize, subghz_protocol_decoder_allstar_firefly_deserialize
	.global	subghz_protocol_decoder_clemsa_deserialize
	.thumb_set	subghz_protocol_decoder_clemsa_deserialize, subghz_protocol_decoder_allstar_firefly_deserialize
	.global	subghz_protocol_decoder_elplast_deserialize
	.thumb_set	subghz_protocol_decoder_elplast_deserialize, subghz_protocol_decoder_allstar_firefly_deserialize
