@ Main firmware build of lib/subghz/protocols/faac_slh.c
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
	.file	"faac_slh.c"
	.text
	.section	.text.subghz_protocol_encoder_faac_slh_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_faac_slh_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_faac_slh_stop, %function
subghz_protocol_encoder_faac_slh_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_faac_slh_stop, .-subghz_protocol_encoder_faac_slh_stop
	.section	.text.subghz_protocol_encoder_faac_slh_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_faac_slh_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_faac_slh_yield, %function
subghz_protocol_encoder_faac_slh_yield:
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
	.size	subghz_protocol_encoder_faac_slh_yield, .-subghz_protocol_encoder_faac_slh_yield
	.section	.text.subghz_protocol_decoder_faac_slh_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_faac_slh_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_faac_slh_reset, %function
subghz_protocol_decoder_faac_slh_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_faac_slh_reset, .-subghz_protocol_decoder_faac_slh_reset
	.section	.rodata.subghz_protocol_encoder_faac_slh_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Faac SLH\000"
	.section	.text.subghz_protocol_encoder_faac_slh_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_faac_slh_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_faac_slh_alloc, %function
subghz_protocol_encoder_faac_slh_alloc:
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
	movs	r3, #3
	str	r3, [r4, #8]
	mov	r3, #256
	str	r0, [r4, #72]
	str	r3, [r4, #16]
	mov	r0, #1024
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_faac_slh
	.word	.LC0
	.size	subghz_protocol_encoder_faac_slh_alloc, .-subghz_protocol_encoder_faac_slh_alloc
	.section	.text.subghz_protocol_decoder_faac_slh_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_faac_slh_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_faac_slh_alloc, %function
subghz_protocol_decoder_faac_slh_alloc:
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
	str	r0, [r4, #88]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_faac_slh
	.word	.LC0
	.size	subghz_protocol_decoder_faac_slh_alloc, .-subghz_protocol_decoder_faac_slh_alloc
	.section	.text.subghz_protocol_encoder_faac_slh_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_faac_slh_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_faac_slh_free, %function
subghz_protocol_encoder_faac_slh_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_faac_slh_free, .-subghz_protocol_encoder_faac_slh_free
	.section	.text.subghz_protocol_decoder_faac_slh_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_faac_slh_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_faac_slh_free, %function
subghz_protocol_decoder_faac_slh_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_faac_slh_free, .-subghz_protocol_decoder_faac_slh_free
	.section	.rodata.subghz_protocol_decoder_faac_slh_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Deserialize error\000"
.LC2:
	.ascii	"SubGhzProtocolFaacSLH\000"
.LC3:
	.ascii	"Wrong number of bits in key\000"
.LC4:
	.ascii	"Seed\000"
.LC5:
	.ascii	"Missing Seed\000"
.LC6:
	.ascii	"AllowZeroSeed\000"
.LC7:
	.ascii	"Rewind error\000"
	.section	.text.subghz_protocol_decoder_faac_slh_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_faac_slh_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_faac_slh_deserialize, %function
subghz_protocol_decoder_faac_slh_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_deserialize
	mov	r5, r0
	cbz	r0, .L23
	ldr	r2, .L29
.L28:
	ldr	r1, .L29+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r5, #-1
.L22:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L23:
	ldrh	r3, [r4, #68]
	cmp	r3, #64
	beq	.L25
	ldr	r2, .L29+8
	b	.L28
.L25:
	ldr	r3, [r4, #80]
	ldr	r1, .L29+12
	rev	r3, r3
	str	r3, [sp, #4]
	movs	r3, #4
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_read_hex
	cbnz	r0, .L26
	ldr	r2, .L29+16
	b	.L28
.L26:
	movs	r3, #1
	ldr	r1, .L29+20
	add	r2, sp, #3
	mov	r0, r6
	bl	flipper_format_read_bool
	ldr	r3, .L29+24
	strb	r0, [r3]
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [r4, #80]
	mov	r0, r6
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L22
	ldr	r2, .L29+28
	b	.L28
.L30:
	.align	2
.L29:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	allow_zero_seed
	.word	.LC7
	.size	subghz_protocol_decoder_faac_slh_deserialize, .-subghz_protocol_decoder_faac_slh_deserialize
	.section	.rodata.subghz_protocol_faac_slh_check_remote_controller.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"FAAC_SLH\000"
	.section	.text.subghz_protocol_faac_slh_check_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_faac_slh_check_remote_controller, %function
subghz_protocol_faac_slh_check_remote_controller:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrd	r6, r4, [r0, #8]
	mov	r5, r0
	mov	r9, r1
	mov	r8, r2
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L32
	movs	r0, #15
	bl	subghz_custom_btn_set_original
.L32:
	movs	r0, #1
	bl	subghz_custom_btn_set_max
	lsrs	r2, r4, #24
	cmp	r2, #82
	ldr	r0, .L49
	uxtb	r3, r4
	bne	.L33
	ubfx	r2, r4, #16, #8
	cmp	r2, #15
	bne	.L34
	uxtb	r2, r6
	cmp	r2, #0
	bne	.L34
	mov	ip, #1
	strb	ip, [r0]
	ubfx	r1, r6, #8, #8
	ubfx	r2, r6, #16, #8
	lsr	lr, r6, #24
	ubfx	r7, r4, #8, #8
	ubfx	r0, r6, #8, #4
.L35:
	cbnz	r0, .L36
	eors	r3, r3, r1
	eors	r7, r7, r1
	and	r4, r4, #16711680
	eors	r2, r2, r1
	lsl	ip, r3, #16
	orr	r4, r4, r7, lsl #8
	eor	r0, r1, lr
	orrs	r4, r4, r3
	orr	ip, ip, r7, lsl #24
	lsls	r3, r2, #16
	orr	r3, r3, r0, lsl #24
	orr	ip, ip, r2
	and	r6, r6, #65280
	orrs	r6, r6, r3
	orr	ip, ip, r0, lsl #8
	ldr	r3, .L49+4
	str	ip, [r5, #40]
	orr	r4, r4, #1375731712
	strd	r6, r4, [r5, #16]
	str	r1, [r5, #32]
	str	r3, [r8]
.L31:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L36:
	lsl	r9, r3, #7
	lsl	ip, lr, #7
	orr	ip, ip, r2, lsr #1
	orr	lr, r9, lr, lsr #1
	lsls	r2, r2, #7
	lsl	r9, r7, #7
	orr	r2, r2, r7, lsr #1
	orr	r3, r9, r3, lsr #1
	subs	r0, r0, #1
	uxtb	r7, r2
	uxtb	lr, lr
	uxtb	r3, r3
	uxtb	r0, r0
	uxtb	r2, ip
	b	.L35
.L33:
	cbz	r4, .L38
.L34:
	ldr	r2, .L49+8
	and	r3, r3, #15
	str	r4, [r2]
	lsrs	r2, r4, #4
	str	r2, [r5, #24]
	strb	r3, [r5, #30]
.L38:
	movs	r7, #0
	strb	r7, [r0]
	mov	r0, r9
	bl	subghz_keystore_get_data
	movs	r2, #24
	mov	r9, r0
.L39:
	ldr	r3, [r9]
	cmp	r3, r7
	bls	.L42
	mul	r10, r2, r7
	ldr	fp, [r9, #8]
	add	r3, fp, r10
	ldr	r0, [fp, r10]
	str	r3, [sp, #4]
	bl	furi_string_get_cstr
	ldr	r1, .L49+4
	bl	strcmp
	adds	r7, r7, #1
	ldr	r3, [sp, #4]
	movs	r2, #24
	cmp	r0, #0
	bne	.L39
	ldrd	r2, [r3, #8]
	ldr	r0, [r5, #40]
	bl	subghz_protocol_keeloq_common_faac_learning
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r6, r0
	ldr	r0, [fp, r10]
	bl	furi_string_get_cstr
	str	r0, [r8]
.L40:
	ubfx	r6, r6, #0, #20
	str	r6, [r5, #32]
	cmp	r4, #0
	beq	.L31
	ldr	r3, .L49+12
	str	r6, [r3]
	b	.L31
.L42:
	movs	r6, #0
	b	.L40
.L50:
	.align	2
.L49:
	.word	faac_prog_mode
	.word	.LC8
	.word	temp_fix_backup
	.word	temp_counter_backup
	.size	subghz_protocol_faac_slh_check_remote_controller, .-subghz_protocol_faac_slh_check_remote_controller
	.section	.text.subghz_protocol_decoder_faac_slh_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_faac_slh_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_faac_slh_feed, %function
subghz_protocol_decoder_faac_slh_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L51
	tbb	[pc, r3]
.L54:
	.byte	(.L57-.L54)/2
	.byte	(.L56-.L54)/2
	.byte	(.L55-.L54)/2
	.byte	(.L53-.L54)/2
	.p2align 1
.L57:
	cbz	r1, .L51
	movw	r3, #1189
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1184
	addls	r2, r2, #6
	subwhi	r2, r2, #1190
	cmp	r2, #300
	bcs	.L51
	movs	r3, #1
.L92:
	str	r3, [r4, #16]
	b	.L51
.L56:
	cmp	r1, #0
	bne	.L60
	movw	r3, #1189
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1184
	addls	r2, r2, #6
	subwhi	r2, r2, #1190
	cmp	r2, #300
	bcs	.L60
	movs	r3, #2
	str	r3, [r4, #16]
.L65:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L51:
	pop	{r4, pc}
.L55:
	cbz	r1, .L60
	cmp	r2, #864
	bls	.L63
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #64
	bne	.L65
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L65
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L65
.L63:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L92
.L53:
	cbnz	r1, .L60
	ldr	r3, [r4, #20]
	cmp	r3, #254
	bhi	.L67
	rsb	r3, r3, #255
	cmp	r3, #99
	bls	.L68
.L60:
	movs	r3, #0
	b	.L92
.L67:
	sub	r1, r3, #255
	cmp	r1, #99
	movw	r1, #594
	bhi	.L69
	cmp	r2, r1
.L93:
	bhi	.L70
	rsb	r2, r2, #592
	adds	r2, r2, #3
.L88:
	cmp	r2, #99
	bhi	.L60
	movs	r1, #0
.L91:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L92
.L68:
	movw	r3, #594
	cmp	r2, r3
	b	.L93
.L70:
	subw	r2, r2, #595
	b	.L88
.L69:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #592
	addls	r3, r3, #3
	subwhi	r3, r3, #595
	cmp	r3, #99
	bhi	.L60
	cmp	r2, #254
	ite	ls
	rsbls	r2, r2, #255
	subhi	r2, r2, #255
	cmp	r2, #99
	bhi	.L60
	movs	r1, #1
	b	.L91
	.size	subghz_protocol_decoder_faac_slh_feed, .-subghz_protocol_decoder_faac_slh_feed
	.section	.text.subghz_protocol_decoder_faac_slh_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_faac_slh_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_faac_slh_get_hash_data, %function
subghz_protocol_decoder_faac_slh_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_faac_slh_get_hash_data, .-subghz_protocol_decoder_faac_slh_get_hash_data
	.section	.rodata.subghz_protocol_decoder_faac_slh_serialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Unable to add Seed\000"
	.section	.text.subghz_protocol_decoder_faac_slh_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_faac_slh_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_faac_slh_serialize, %function
subghz_protocol_decoder_faac_slh_serialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	str	r3, [r0, #80]
	ldr	r0, .L97
	add	r7, r4, #40
	str	r3, [r0]
	mov	r0, r7
	mov	r6, r1
	bl	subghz_block_generic_serialize
	ldr	r3, [r4, #80]
	rev	r3, r3
	str	r3, [sp, #4]
	mov	r5, r0
	cbnz	r0, .L96
	movs	r3, #4
	ldr	r1, .L97+4
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L96
	ldr	r2, .L97+8
	ldr	r1, .L97+12
	movs	r0, #2
	bl	furi_log_print_format
	mov	r5, #-1
.L96:
	ldr	r3, [sp, #4]
	ldr	r1, [r4, #88]
	rev	r3, r3
	mov	r0, r7
	str	r3, [r4, #80]
	add	r2, r4, #92
	bl	subghz_protocol_faac_slh_check_remote_controller
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L98:
	.align	2
.L97:
	.word	temp_fix_backup
	.word	.LC4
	.word	.LC9
	.word	.LC2
	.size	subghz_protocol_decoder_faac_slh_serialize, .-subghz_protocol_decoder_faac_slh_serialize
	.section	.rodata.subghz_protocol_decoder_faac_slh_get_string.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"%s %dbit\015\012Master Remote Prog Mode\015\012Ke:%"
	.ascii	"lX%08lX\015\012Kd:%lX%08lX\015\012Seed:%08lX mCnt:%"
	.ascii	"02X\000"
.LC11:
	.ascii	"%s %dbit\015\012Key:%lX%08lX\015\012Fix:%08lX\015\012"
	.ascii	"Hop:%08lX    Btn:%X\015\012Sn:%07lX Sd:Unknown\000"
.LC12:
	.ascii	"%s %dbit\015\012Key:%lX%08lX\015\012Fix:%08lX    Cn"
	.ascii	"t:%05lX\015\012Hop:%08lX    Btn:%X\015\012Sn:%07lX "
	.ascii	"Sd:%08lX\000"
	.section	.text.subghz_protocol_decoder_faac_slh_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_faac_slh_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_faac_slh_get_string, %function
subghz_protocol_decoder_faac_slh_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	add	r2, r0, #92
	mov	r4, r0
	sub	sp, sp, #32
	adds	r0, r0, #40
	mov	r6, r1
	ldr	r1, [r0, #48]
	bl	subghz_protocol_faac_slh_check_remote_controller
	ldr	r3, .L104
	ldr	r2, [r4, #80]
	ldrb	r5, [r3]	@ zero_extendqisi2
	ldrh	r3, [r4, #68]
	ldrd	r0, r1, [r4, #48]
	cbz	r5, .L100
	ldrb	r5, [r4, #72]	@ zero_extendqisi2
	ldr	r7, [r4, #56]
	str	r7, [sp, #12]
	strd	r2, r5, [sp, #16]
	ldr	r2, [r4, #60]
	str	r1, [sp]
	strd	r0, r2, [sp, #4]
	ldr	r1, .L104+4
	ldr	r2, [r4, #40]
.L103:
	mov	r0, r6
	bl	furi_string_cat_printf
.L99:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L100:
	ldr	r5, .L104+8
	ldrb	r7, [r4, #70]	@ zero_extendqisi2
	ldrb	r8, [r5]	@ zero_extendqisi2
	ldr	ip, [r4, #40]
	ldr	lr, [r4, #64]
	ldr	r5, .L104+12
	cmp	r8, #0
	bne	.L102
	cbnz	r2, .L102
	mov	r2, #260
	strh	r2, [r5, #14]	@ movhi
	strb	r7, [r5, #11]
	mov	r2, ip
	strd	r1, r0, [sp, #8]
	strd	r1, r0, [sp]
	strd	r7, lr, [sp, #16]
	ldr	r1, .L104+16
	b	.L103
.L102:
	mov	r8, #1
	ldr	r4, [r4, #72]
	strb	r8, [r5, #10]
	mov	r8, #20
	strb	r8, [r5, #9]
	mov	r8, #260
	str	r4, [r5]
	strb	r7, [r5, #11]
	strh	r8, [r5, #14]	@ movhi
	strd	r1, r0, [sp]
	strd	lr, r2, [sp, #24]
	strd	r0, r7, [sp, #16]
	strd	r1, r4, [sp, #8]
	mov	r2, ip
	ldr	r1, .L104+20
	mov	r0, r6
	bl	furi_string_cat_printf
	b	.L99
.L105:
	.align	2
.L104:
	.word	faac_prog_mode
	.word	.LC10
	.word	allow_zero_seed
	.word	subghz_block_generic_global
	.word	.LC11
	.word	.LC12
	.size	subghz_protocol_decoder_faac_slh_get_string, .-subghz_protocol_decoder_faac_slh_get_string
	.section	.text.subghz_protocol_faac_slh_encrypt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_faac_slh_encrypt, %function
subghz_protocol_faac_slh_encrypt:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r0, #48]
	ldrb	r5, [r0, #54]	@ zero_extendqisi2
	orr	r5, r5, r3, lsl #4
	movs	r3, #0
	strd	r3, r3, [sp]
	mov	r4, r0
	mov	r1, sp
	movs	r3, #32
.L107:
	subs	r3, r3, #4
	lsr	r2, r5, r3
	and	r2, r2, #15
	strb	r2, [r1], #1
	cmp	r3, #0
	bne	.L107
	ldr	r3, [r4, #56]
	ubfx	r6, r3, #0, #20
	lsls	r3, r3, #31
	bmi	.L108
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldrb	r2, [sp, #6]	@ zero_extendqisi2
	lsls	r3, r3, #24
	orr	r3, r3, r2, lsl #28
	ldrb	r2, [sp, #5]	@ zero_extendqisi2
.L116:
	ldr	r0, [r4, #72]
	ldr	r9, .L117
	orr	r3, r3, r2, lsl #20
	orrs	r6, r6, r3
	bl	subghz_keystore_get_data
	movs	r7, #0
	mov	r8, r0
	mov	fp, #24
.L110:
	ldr	r3, [r8]
	cmp	r7, r3
	bcs	.L112
	mul	r3, fp, r7
	ldr	r2, [r8, #8]
	ldr	r0, [r2, r3]
	add	r10, r2, r3
	bl	furi_string_get_cstr
	mov	r1, r9
	bl	strcmp
	adds	r7, r7, #1
	cmp	r0, #0
	bne	.L110
	ldrd	r2, [r10, #8]
	ldr	r0, [r4, #64]
	bl	subghz_protocol_keeloq_common_faac_learning
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	bl	subghz_protocol_keeloq_common_encrypt
	cbnz	r0, .L111
.L112:
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L108:
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	ldrb	r2, [sp, #2]	@ zero_extendqisi2
	lsls	r3, r3, #24
	orr	r3, r3, r2, lsl #28
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	b	.L116
.L111:
	strd	r0, r5, [r4, #32]
	b	.L112
.L118:
	.align	2
.L117:
	.word	.LC8
	.size	subghz_protocol_faac_slh_encrypt, .-subghz_protocol_faac_slh_encrypt
	.section	.rodata.subghz_protocol_encoder_faac_slh_deserialize.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Repeat\000"
.LC14:
	.ascii	"Button sucessfully changed to 0x%X\000"
.LC15:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC16:
	.ascii	"Key\000"
.LC17:
	.ascii	"Unable to add Key\000"
	.section	.text.subghz_protocol_encoder_faac_slh_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_faac_slh_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_faac_slh_deserialize, %function
subghz_protocol_encoder_faac_slh_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r8, r0, #24
	mov	r4, r0
	mov	r0, r8
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	mov	r6, r0
	cbz	r0, .L120
	ldr	r2, .L181
.L180:
	ldr	r1, .L181+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r6, #-1
.L119:
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L120:
	ldr	r3, [r4, #64]
	ldr	r1, .L181+8
	rev	r3, r3
	str	r3, [sp, #4]
	movs	r3, #4
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L122
	ldr	r2, .L181+12
	b	.L180
.L122:
	ldr	r1, .L181+16
	ldr	r7, .L181+20
	movs	r3, #1
	add	r2, sp, #3
	mov	r0, r5
	bl	flipper_format_read_bool
	ldr	r3, [sp, #4]
	ldr	r1, [r4, #72]
	strb	r0, [r7]
	rev	r3, r3
	str	r3, [r4, #64]
	add	r2, r4, #76
	mov	r0, r8
	bl	subghz_protocol_faac_slh_check_remote_controller
	ldr	r1, .L181+24
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	add	r0, r4, #54
	bl	subghz_block_generic_global_button_override_get
	cbz	r0, .L123
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L181+28
	ldr	r1, .L181+4
	movs	r0, #5
	bl	furi_log_print_format
.L124:
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbnz	r3, .L143
	ldr	r3, [r4, #64]
	cbz	r3, .L144
.L143:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L181+32
	cmp	r0, r3
	beq	.L145
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	cbnz	r0, .L144
	ldr	r7, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r7
	cmp	r0, #1048576
	bcc	.L147
.L149:
	movs	r3, #0
.L178:
	str	r3, [r4, #56]
.L144:
	mov	r0, r4
	bl	subghz_protocol_faac_slh_encrypt
	b	.L128
.L123:
	bl	subghz_custom_btn_get_original
	cbnz	r0, .L125
	movs	r0, #15
	bl	subghz_custom_btn_set_original
.L125:
	bl	subghz_custom_btn_get
	cmp	r0, #1
	ldrb	r3, [r7]	@ zero_extendqisi2
	bne	.L126
	cbnz	r3, .L127
	ldr	r3, [r4, #64]
	cmp	r3, #0
	beq	.L128
.L127:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L181+32
	cmp	r0, r3
	beq	.L129
	add	r0, r4, #56
	bl	subghz_block_generic_global_counter_override_get
	mov	r7, r0
	cbnz	r0, .L130
	ldr	r8, [r4, #56]
	bl	furi_hal_subghz_get_rolling_counter_mult
	add	r0, r0, r8
	cmp	r0, #1048576
	bcc	.L131
	str	r7, [r4, #56]
.L130:
	ldr	r7, .L181+36
	ldr	r3, [r7]
	cbz	r3, .L133
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, .L181+32
	cmp	r0, r3
	beq	.L134
	mov	r0, r7
	bl	subghz_block_generic_global_counter_override_get
	mov	r8, r0
	cbnz	r0, .L133
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r7]
	add	r0, r0, r3
	cmp	r0, #1048576
	bcc	.L136
	str	r8, [r7]
.L133:
	ldr	r1, [r4, #56]
	ldr	r7, [r4, #64]
	uxtb	r0, r1
	eor	r2, r0, r7
	eor	ip, r0, r7, lsr #8
	eor	r3, r0, r7, lsr #16
	uxtb	r2, r2
	eor	r7, r0, r7, lsr #24
	uxtb	ip, ip
	uxtb	r3, r3
	and	r0, r0, #15
.L137:
	cmp	r0, #0
	bne	.L138
	lsls	r2, r2, #16
	lsls	r1, r1, #8
	orr	r3, r3, r7, lsl #8
	orr	r2, r2, ip, lsl #24
	uxth	r1, r1
	orr	r3, r3, #1375731712
	orrs	r2, r2, r1
	orr	r3, r3, #983040
	strd	r2, r3, [r4, #32]
.L128:
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L150
	ldr	r2, .L181+40
	ldr	r1, .L181+4
	movs	r0, #2
	bl	furi_log_print_format
.L151:
	mov	r0, r5
	bl	flipper_format_rewind
	cmp	r0, #0
	bne	.L155
	ldr	r2, .L181+44
	b	.L180
.L131:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
.L176:
	str	r3, [r4, #56]
	b	.L130
.L129:
	ldr	r3, [r4, #56]
	adds	r3, r3, #1
	b	.L176
.L136:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r7]
	add	r3, r3, r0
.L177:
	str	r3, [r7]
	b	.L133
.L134:
	ldr	r3, [r7]
	adds	r3, r3, #1
	b	.L177
.L138:
	lsl	lr, r7, #1
	orr	lr, lr, r3, lsr #7
	lsls	r3, r3, #1
	orr	r3, r3, ip, lsr #7
	lsl	ip, ip, #1
	orr	ip, ip, r2, lsr #7
	lsls	r2, r2, #1
	orr	r2, r2, r7, lsr #7
	subs	r0, r0, #1
	uxtb	r3, r3
	uxtb	ip, ip
	uxtb	r2, r2
	uxtb	r0, r0
	uxtb	r7, lr
	b	.L137
.L126:
	cbnz	r3, .L139
	ldr	r3, [r4, #64]
	cmp	r3, #0
	beq	.L128
.L139:
	ldr	r2, .L181+48
	ldr	r3, [r4, #48]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L140
	cmp	r3, #0
	bne	.L124
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L124
	ldr	r3, .L181+52
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L124
	b	.L128
.L140:
	cmp	r3, #0
	bne	.L124
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L124
	ldr	r3, .L181+52
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L124
	lsrs	r2, r3, #4
	and	r3, r3, #15
	strb	r3, [r4, #54]
	ldr	r3, .L181+36
	str	r2, [r4, #48]
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L124
	str	r3, [r4, #56]
	b	.L124
.L147:
	bl	furi_hal_subghz_get_rolling_counter_mult
	ldr	r3, [r4, #56]
	add	r3, r3, r0
	b	.L178
.L145:
	ldr	r3, [r4, #56]
	ldr	r2, .L181+56
	cmp	r3, r2
	bhi	.L148
	cmp	r3, #0
	bne	.L149
	ldr	r3, .L181+60
	b	.L178
.L148:
	bl	furi_hal_subghz_get_rolling_counter_mult
	cmp	r0, #0
	bne	.L149
	b	.L144
.L182:
	.align	2
.L181:
	.word	.LC1
	.word	.LC2
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	allow_zero_seed
	.word	.LC13
	.word	.LC14
	.word	-2147483647
	.word	temp_counter_backup
	.word	.LC15
	.word	.LC7
	.word	faac_prog_mode
	.word	temp_fix_backup
	.word	1048574
	.word	1048575
.L150:
	ldr	r0, [r4, #20]
	ldr	r2, .L183
	str	r1, [r4, #16]
	str	r2, [r0]
	add	r2, r2, #-1073741824
	str	r2, [r0, #4]
	uxtb	r3, r3
	adds	r0, r0, #8
.L179:
	subs	r3, r3, #1
	bcc	.L151
	ldrd	r2, lr, [r4, #32]
	rsb	r7, r3, #32
	sub	r1, r3, #32
	lsrs	r2, r2, r3
	lsl	r7, lr, r7
	lsr	r1, lr, r1
	orrs	r2, r2, r7
	orrs	r2, r2, r1
	lsls	r2, r2, #31
	add	ip, r0, #4
	ittee	pl
	movpl	r1, #255
	movwpl	r2, #595
	movwmi	r1, #595
	movmi	r2, #255
	orr	r1, r1, #-2147483648
	orr	r2, r2, #1073741824
	str	r1, [r0], #8
	str	r2, [ip]
	b	.L179
.L155:
	movs	r3, #0
	strd	r3, r3, [sp, #8]
	ldrd	lr, ip, [r4, #32]
	add	r7, sp, #16
.L156:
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
	bne	.L156
	movs	r3, #8
	ldr	r1, .L183+4
	add	r2, sp, r3
	mov	r0, r5
	bl	flipper_format_update_hex
	cbnz	r0, .L157
	ldr	r2, .L183+8
	b	.L180
.L157:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L119
.L184:
	.align	2
.L183:
	.word	-2147482458
	.word	.LC16
	.word	.LC17
	.size	subghz_protocol_encoder_faac_slh_deserialize, .-subghz_protocol_encoder_faac_slh_deserialize
	.section	.text.faac_slh_reset_prog_mode,"ax",%progbits
	.align	1
	.global	faac_slh_reset_prog_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	faac_slh_reset_prog_mode, %function
faac_slh_reset_prog_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L186
	movs	r3, #0
	str	r3, [r2]
	ldr	r2, .L186+4
	str	r3, [r2]
	ldr	r2, .L186+8
	strb	r3, [r2]
	ldr	r2, .L186+12
	strb	r3, [r2]
	bx	lr
.L187:
	.align	2
.L186:
	.word	temp_fix_backup
	.word	temp_counter_backup
	.word	faac_prog_mode
	.word	allow_zero_seed
	.size	faac_slh_reset_prog_mode, .-faac_slh_reset_prog_mode
	.section	.text.subghz_protocol_faac_slh_create_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_faac_slh_create_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_faac_slh_create_data, %function
subghz_protocol_faac_slh_create_data:
	@ args = 16, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	strb	r3, [r0, #54]
	ldr	r3, [sp, #16]
	str	r2, [r0, #48]
	ubfx	r3, r3, #0, #20
	str	r3, [r0, #56]
	ldr	r3, [sp, #20]
	str	r3, [r0, #64]
	ldr	r3, [sp, #24]
	str	r3, [r0, #76]
	movs	r3, #64
	strh	r3, [r0, #52]	@ movhi
	ldr	r3, .L193
	movs	r2, #1
	mov	r4, r0
	mov	r5, r1
	strb	r2, [r3]
	bl	subghz_protocol_faac_slh_encrypt
	cbz	r0, .L189
	ldr	r2, [sp, #28]
	mov	r1, r5
	add	r0, r4, #24
	bl	subghz_block_generic_serialize
	clz	r0, r0
	lsrs	r0, r0, #5
.L189:
	pop	{r3, r4, r5, pc}
.L194:
	.align	2
.L193:
	.word	allow_zero_seed
	.size	subghz_protocol_faac_slh_create_data, .-subghz_protocol_faac_slh_create_data
	.global	subghz_protocol_faac_slh
	.section	.rodata.subghz_protocol_faac_slh,"a"
	.align	2
	.type	subghz_protocol_faac_slh, %object
	.size	subghz_protocol_faac_slh, 20
subghz_protocol_faac_slh:
	.word	.LC0
	.byte	2
	.space	1
	.short	954
	.word	subghz_protocol_faac_slh_encoder
	.word	subghz_protocol_faac_slh_decoder
	.space	4
	.global	subghz_protocol_faac_slh_encoder
	.section	.rodata.subghz_protocol_faac_slh_encoder,"a"
	.align	2
	.type	subghz_protocol_faac_slh_encoder, %object
	.size	subghz_protocol_faac_slh_encoder, 20
subghz_protocol_faac_slh_encoder:
	.word	subghz_protocol_encoder_faac_slh_alloc
	.word	subghz_protocol_encoder_faac_slh_free
	.word	subghz_protocol_encoder_faac_slh_deserialize
	.word	subghz_protocol_encoder_faac_slh_stop
	.word	subghz_protocol_encoder_faac_slh_yield
	.global	subghz_protocol_faac_slh_decoder
	.section	.rodata.subghz_protocol_faac_slh_decoder,"a"
	.align	2
	.type	subghz_protocol_faac_slh_decoder, %object
	.size	subghz_protocol_faac_slh_decoder, 40
subghz_protocol_faac_slh_decoder:
	.word	subghz_protocol_decoder_faac_slh_alloc
	.word	subghz_protocol_decoder_faac_slh_free
	.word	subghz_protocol_decoder_faac_slh_feed
	.word	subghz_protocol_decoder_faac_slh_reset
	.word	0
	.word	subghz_protocol_decoder_faac_slh_get_string
	.word	subghz_protocol_decoder_faac_slh_serialize
	.word	subghz_protocol_decoder_faac_slh_deserialize
	.word	subghz_protocol_decoder_faac_slh_get_hash_data
	.word	0
	.section	.bss.allow_zero_seed,"aw",%nobits
	.type	allow_zero_seed, %object
	.size	allow_zero_seed, 1
allow_zero_seed:
	.space	1
	.section	.bss.faac_prog_mode,"aw",%nobits
	.type	faac_prog_mode, %object
	.size	faac_prog_mode, 1
faac_prog_mode:
	.space	1
	.section	.bss.temp_counter_backup,"aw",%nobits
	.align	2
	.type	temp_counter_backup, %object
	.size	temp_counter_backup, 4
temp_counter_backup:
	.space	4
	.section	.bss.temp_fix_backup,"aw",%nobits
	.align	2
	.type	temp_fix_backup, %object
	.size	temp_fix_backup, 4
temp_fix_backup:
	.space	4
