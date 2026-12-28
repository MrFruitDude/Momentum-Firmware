@ Main firmware build of lib/subghz/protocols/power_smart.c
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
	.file	"power_smart.c"
	.text
	.section	.text.subghz_protocol_power_smart_remote_controller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_power_smart_remote_controller, %function
subghz_protocol_power_smart_remote_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #12]
	lsrs	r2, r3, #22
	ubfx	r1, r3, #8, #1
	and	r2, r2, #2
	orrs	r2, r2, r1
	strb	r2, [r0, #30]
	ldr	r2, .L2
	uxtb	r1, r3
	and	r2, r2, r3, lsr #1
	orrs	r2, r2, r1
	ubfx	r3, r3, #17, #6
	str	r2, [r0, #24]
	str	r3, [r0, #32]
	bx	lr
.L3:
	.align	2
.L2:
	.word	4194048
	.size	subghz_protocol_power_smart_remote_controller, .-subghz_protocol_power_smart_remote_controller
	.section	.text.subghz_protocol_encoder_power_smart_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_power_smart_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_power_smart_stop, %function
subghz_protocol_encoder_power_smart_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	str	r3, [r0, #12]
	bx	lr
	.size	subghz_protocol_encoder_power_smart_stop, .-subghz_protocol_encoder_power_smart_stop
	.section	.text.subghz_protocol_encoder_power_smart_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_power_smart_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_power_smart_yield, %function
subghz_protocol_encoder_power_smart_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	cbz	r1, .L6
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbnz	r3, .L7
.L6:
	movs	r3, #0
	strb	r3, [r0, #4]
	mov	r0, r3
	bfi	r0, r3, #30, #2
.L8:
	pop	{r4, pc}
.L7:
	ldr	r2, [r0, #12]
	ldr	r3, [r0, #20]
	ldr	r4, [r0, #16]
	ldr	r3, [r3, r2, lsl #2]
	adds	r2, r2, #1
	cmp	r2, r4
	str	r2, [r0, #12]
	bne	.L9
	ldr	r2, .L14
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	cbnz	r2, .L10
	subs	r1, r1, #1
	str	r1, [r0, #8]
.L10:
	movs	r2, #0
	str	r2, [r0, #12]
.L9:
	mov	r0, r3
	b	.L8
.L15:
	.align	2
.L14:
	.word	subghz_block_generic_global
	.size	subghz_protocol_encoder_power_smart_yield, .-subghz_protocol_encoder_power_smart_yield
	.section	.rodata.subghz_protocol_encoder_power_smart_alloc.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Power Smart\000"
	.section	.text.subghz_protocol_encoder_power_smart_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_power_smart_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_power_smart_alloc, %function
subghz_protocol_encoder_power_smart_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L17
	str	r3, [r0]
	ldr	r3, .L17+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	mov	r3, #1024
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #4096
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L18:
	.align	2
.L17:
	.word	subghz_protocol_power_smart
	.word	.LC5
	.size	subghz_protocol_encoder_power_smart_alloc, .-subghz_protocol_encoder_power_smart_alloc
	.section	.text.subghz_protocol_decoder_power_smart_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_alloc, %function
subghz_protocol_decoder_power_smart_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L20
	str	r2, [r0]
	ldr	r2, .L20+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L21:
	.align	2
.L20:
	.word	subghz_protocol_power_smart
	.word	.LC5
	.size	subghz_protocol_decoder_power_smart_alloc, .-subghz_protocol_decoder_power_smart_alloc
	.section	.text.subghz_protocol_encoder_power_smart_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_power_smart_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_power_smart_free, %function
subghz_protocol_encoder_power_smart_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_power_smart_free, .-subghz_protocol_encoder_power_smart_free
	.section	.text.subghz_protocol_decoder_power_smart_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_free, %function
subghz_protocol_decoder_power_smart_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_power_smart_free, .-subghz_protocol_decoder_power_smart_free
	.section	.text.subghz_protocol_decoder_power_smart_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_deserialize, %function
subghz_protocol_decoder_power_smart_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #64
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_power_smart_deserialize, .-subghz_protocol_decoder_power_smart_deserialize
	.section	.text.subghz_protocol_decoder_power_smart_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_reset, %function
subghz_protocol_decoder_power_smart_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r2, r0, #88
	movs	r3, #0
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	movs	r1, #8
	b	manchester_advance
	.size	subghz_protocol_decoder_power_smart_reset, .-subghz_protocol_decoder_power_smart_reset
	.section	.text.subghz_protocol_decoder_power_smart_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_get_hash_data, %function
subghz_protocol_decoder_power_smart_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_power_smart_get_hash_data, .-subghz_protocol_decoder_power_smart_get_hash_data
	.section	.text.subghz_protocol_decoder_power_smart_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_serialize, %function
subghz_protocol_decoder_power_smart_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_power_smart_serialize, .-subghz_protocol_decoder_power_smart_serialize
	.section	.rodata.subghz_protocol_decoder_power_smart_get_string.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"%s %db\015\012Key:0x%lX%08lX\015\012Sn:0x%07lX \015"
	.ascii	"\012Btn:%s\015\012Channel:%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_power_smart_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_get_string, %function
subghz_protocol_decoder_power_smart_get_string:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #56
	adds	r0, r0, #40
	mov	r8, r1
	bl	subghz_protocol_power_smart_remote_controller
	ldr	r3, .L41
	ldrb	ip, [r4, #70]	@ zero_extendqisi2
	strb	ip, [r3, #11]
	movs	r2, #2
	strh	r2, [r3, #14]	@ movhi
	ldr	r3, .L41+4
	ldm	r3, {r0, r1, r2, r3}
	add	r5, sp, #56
	stmdb	r5, {r0, r1, r2, r3}
	ldr	r3, [r4, #72]
	tst	r3, #1
	ite	ne
	movne	r1, #42
	moveq	r1, #45
	tst	r3, #2
	ite	ne
	movne	r0, #42
	moveq	r0, #45
	and	ip, ip, #3
	tst	r3, #4
	add	ip, r5, ip, lsl #2
	ite	ne
	movne	r5, #42
	moveq	r5, #45
	tst	r3, #8
	ite	ne
	movne	r6, #42
	moveq	r6, #45
	tst	r3, #16
	ite	ne
	movne	r7, #42
	moveq	r7, #45
	tst	r3, #32
	ite	eq
	moveq	r3, #45
	movne	r3, #42
	ldr	r2, [ip, #-16]
	str	r2, [sp, #12]
	strd	r1, r0, [sp, #16]
	strd	r7, r3, [sp, #32]
	strd	r5, r6, [sp, #24]
	ldr	r3, [r4, #64]
	str	r3, [sp, #8]
	ldr	r3, [r4, #48]
	str	r3, [sp, #4]
	ldr	r3, [r4, #52]
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L41+8
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L42:
	.align	2
.L41:
	.word	subghz_block_generic_global
	.word	.LANCHOR0
	.word	.LC7
	.size	subghz_protocol_decoder_power_smart_get_string, .-subghz_protocol_decoder_power_smart_get_string
	.section	.rodata.subghz_protocol_encoder_power_smart_add_duration_to_upload.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"SubGhz: ManchesterEncoderResult is incorrect.\000"
	.section	.text.subghz_protocol_encoder_power_smart_add_duration_to_upload,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_power_smart_add_duration_to_upload, %function
subghz_protocol_encoder_power_smart_add_duration_to_upload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, lr}
	bls	.L48
	ldr	ip, .L49+8
	.syntax unified
	sukima322:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r2, .L49
	ldr	r3, .L49+4
	ldrb	r2, [r2, r0]	@ zero_extendqisi2
	ldrh	r3, [r3, r0, lsl #1]
	cmp	r2, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #2
	orr	r0, r3, r0, lsl #30
	pop	{r3, pc}
.L50:
	.align	2
.L49:
	.word	CSWTCH.53
	.word	CSWTCH.52
	.word	.LC8
	.size	subghz_protocol_encoder_power_smart_add_duration_to_upload, .-subghz_protocol_encoder_power_smart_add_duration_to_upload
	.section	.rodata.subghz_protocol_encoder_power_smart_deserialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_power_smart_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_power_smart_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_power_smart_deserialize, %function
subghz_protocol_encoder_power_smart_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r7, r0, #24
	sub	sp, sp, #20
	mov	r4, r0
	movs	r2, #64
	mov	r0, r7
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r6, r0
	cbnz	r0, .L51
	ldr	r1, .L61
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	mov	r0, r7
	bl	subghz_protocol_power_smart_remote_controller
	add	r0, sp, #12
	bl	manchester_encoder_reset
	movs	r7, #8
	mov	r10, r6
.L56:
	ldrb	r5, [r4, #52]	@ zero_extendqisi2
	subs	r5, r5, #1
.L53:
	adds	r3, r5, #1
	add	r8, r10, #1
	lsl	r9, r10, #2
	bne	.L55
	subs	r7, r7, #1
	bne	.L56
	add	r0, sp, #12
	bl	manchester_encoder_finish
	bl	subghz_protocol_encoder_power_smart_add_duration_to_upload
	ldr	r5, [r4, #20]
	ldr	r3, .L61+4
	str	r0, [r5, r9]
	ubfx	r0, r0, #24, #8
	and	r0, r0, #192
	cmp	r0, #128
	it	ne
	movne	r8, r10
	str	r3, [r5, r8, lsl #2]
	add	r3, r8, #1
	strd	r7, r3, [r4, #12]
	movs	r3, #1
	strb	r3, [r4, #4]
.L51:
	mov	r0, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L55:
	ldrd	r1, r0, [r4, #32]
	rsb	r2, r5, #32
	lsl	r2, r0, r2
	sub	r3, r5, #32
	lsrs	r1, r1, r5
	lsr	r3, r0, r3
	orrs	r1, r1, r2
	orrs	r1, r1, r3
	mvns	r1, r1
	add	r2, sp, #11
	and	r1, r1, #1
	add	r0, sp, #12
	bl	manchester_encoder_advance
	rsb	fp, r5, #32
	sub	r3, r5, #32
	cbnz	r0, .L54
	ldrb	r0, [sp, #11]	@ zero_extendqisi2
	str	r3, [sp, #4]
	bl	subghz_protocol_encoder_power_smart_add_duration_to_upload
	ldr	r2, [r4, #20]
	ldr	r3, [sp, #4]
	str	r0, [r2, r9]
	ldrd	r1, r2, [r4, #32]
	lsl	fp, r2, fp
	lsrs	r1, r1, r5
	lsrs	r2, r2, r3
	orr	r1, r1, fp
	orrs	r1, r1, r2
	mvns	r1, r1
	add	r2, sp, #11
	and	r1, r1, #1
	add	r0, sp, #12
	bl	manchester_encoder_advance
	mov	r10, r8
.L54:
	ldrb	r0, [sp, #11]	@ zero_extendqisi2
	bl	subghz_protocol_encoder_power_smart_add_duration_to_upload
	ldr	r3, [r4, #20]
	add	r8, r10, #1
	str	r0, [r3, r10, lsl #2]
	subs	r5, r5, #1
	mov	r10, r8
	b	.L53
.L62:
	.align	2
.L61:
	.word	.LC9
	.word	1074241774
	.size	subghz_protocol_encoder_power_smart_deserialize, .-subghz_protocol_encoder_power_smart_deserialize
	.section	.text.subghz_protocol_power_smart_check_valid,"ax",%progbits
	.align	1
	.global	subghz_protocol_power_smart_check_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_power_smart_check_valid, %function
subghz_protocol_power_smart_check_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mvns	r3, r0
	eors	r3, r3, r1
	ubfx	r3, r3, #8, #16
	cbnz	r3, .L65
	rsb	r0, r0, #254
	uxtb	r1, r1
	uxtb	r0, r0
	subs	r3, r1, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
.L65:
	movs	r0, #0
	bx	lr
	.size	subghz_protocol_power_smart_check_valid, .-subghz_protocol_power_smart_check_valid
	.section	.text.subghz_protocol_decoder_power_smart_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_power_smart_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_power_smart_feed, %function
subghz_protocol_decoder_power_smart_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r4, r0
	str	r2, [sp, #4]
	ldr	r3, [sp, #4]
	add	r2, r0, #88
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	cbnz	r1, .L67
	cmp	r3, #224
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #225
	subhi	r3, r3, #225
	cmp	r3, #99
	bls	.L82
	ldr	r3, [sp, #4]
	cmp	r3, #450
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #450
	subcs	r3, r3, #450
	cmp	r3, #199
	bls	.L83
.L73:
	movs	r6, #0
	movs	r7, #0
	movs	r3, #0
	movs	r1, #8
	strd	r6, [r4, #24]
	strb	r3, [r4, #32]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	manchester_advance
.L67:
	cmp	r3, #224
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #225
	subhi	r3, r3, #225
	cmp	r3, #99
	bls	.L84
	ldr	r3, [sp, #4]
	cmp	r3, #450
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #450
	subcs	r3, r3, #450
	cmp	r3, #199
	bhi	.L73
	movs	r1, #6
.L70:
	add	r3, sp, #15
	bl	manchester_advance
	cbz	r0, .L78
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #15]	@ zero_extendqisi2
	adds	r3, r3, r3
	eor	r1, r1, #1
	adcs	r2, r2, r2
	orrs	r3, r3, r1
	strd	r3, r2, [r4, #24]
.L78:
	ldrd	r5, r2, [r4, #24]
	and	r1, r5, #-16777216
	and	r3, r2, #-16777216
	cmp	r3, #-50331648
	it	eq
	cmpeq	r1, #-1442840576
	bne	.L66
	mov	r0, r5
	mov	r1, r2
	bl	subghz_protocol_power_smart_check_valid
	cbz	r0, .L66
	movs	r3, #64
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r5, r2, [r4, #48]
	cbz	r3, .L80
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L80:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L66:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L82:
	movs	r1, #0
	b	.L70
.L83:
	movs	r1, #4
	b	.L70
.L84:
	movs	r1, #2
	b	.L70
	.size	subghz_protocol_decoder_power_smart_feed, .-subghz_protocol_decoder_power_smart_feed
	.section	.rodata.CSWTCH.53,"a"
	.type	CSWTCH.53, %object
	.size	CSWTCH.53, 4
CSWTCH.53:
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.section	.rodata.CSWTCH.52,"a"
	.align	1
	.type	CSWTCH.52, %object
	.size	CSWTCH.52, 8
CSWTCH.52:
	.short	225
	.short	450
	.short	450
	.short	225
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC1:
	.ascii	"Down\000"
.LC2:
	.ascii	"Up\000"
.LC3:
	.ascii	"Stop\000"
	.global	subghz_protocol_power_smart
	.section	.rodata.subghz_protocol_power_smart,"a"
	.align	2
	.type	subghz_protocol_power_smart, %object
	.size	subghz_protocol_power_smart, 20
subghz_protocol_power_smart:
	.word	.LC5
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_power_smart_encoder
	.word	subghz_protocol_power_smart_decoder
	.space	4
	.global	subghz_protocol_power_smart_encoder
	.section	.rodata.subghz_protocol_power_smart_encoder,"a"
	.align	2
	.type	subghz_protocol_power_smart_encoder, %object
	.size	subghz_protocol_power_smart_encoder, 20
subghz_protocol_power_smart_encoder:
	.word	subghz_protocol_encoder_power_smart_alloc
	.word	subghz_protocol_encoder_power_smart_free
	.word	subghz_protocol_encoder_power_smart_deserialize
	.word	subghz_protocol_encoder_power_smart_stop
	.word	subghz_protocol_encoder_power_smart_yield
	.global	subghz_protocol_power_smart_decoder
	.section	.rodata.subghz_protocol_power_smart_decoder,"a"
	.align	2
	.type	subghz_protocol_power_smart_decoder, %object
	.size	subghz_protocol_power_smart_decoder, 40
subghz_protocol_power_smart_decoder:
	.word	subghz_protocol_decoder_power_smart_alloc
	.word	subghz_protocol_decoder_power_smart_free
	.word	subghz_protocol_decoder_power_smart_feed
	.word	subghz_protocol_decoder_power_smart_reset
	.word	0
	.word	subghz_protocol_decoder_power_smart_get_string
	.word	subghz_protocol_decoder_power_smart_serialize
	.word	subghz_protocol_decoder_power_smart_deserialize
	.word	subghz_protocol_decoder_power_smart_get_hash_data
	.word	0
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC6:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
