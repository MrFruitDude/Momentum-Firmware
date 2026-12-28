@ Main firmware build of lib/subghz/protocols/feron.c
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
	.file	"feron.c"
	.text
	.section	.text.subghz_protocol_encoder_feron_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_feron_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_feron_stop, %function
subghz_protocol_encoder_feron_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_feron_stop, .-subghz_protocol_encoder_feron_stop
	.section	.text.subghz_protocol_encoder_feron_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_feron_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_feron_yield, %function
subghz_protocol_encoder_feron_yield:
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
	.size	subghz_protocol_encoder_feron_yield, .-subghz_protocol_encoder_feron_yield
	.section	.text.subghz_protocol_decoder_feron_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_feron_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_feron_reset, %function
subghz_protocol_decoder_feron_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_feron_reset, .-subghz_protocol_decoder_feron_reset
	.section	.rodata.subghz_protocol_encoder_feron_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Feron\000"
	.section	.text.subghz_protocol_encoder_feron_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_feron_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_feron_alloc, %function
subghz_protocol_encoder_feron_alloc:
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
	.word	subghz_protocol_feron
	.word	.LC0
	.size	subghz_protocol_encoder_feron_alloc, .-subghz_protocol_encoder_feron_alloc
	.section	.text.subghz_protocol_decoder_feron_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_feron_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_feron_alloc, %function
subghz_protocol_decoder_feron_alloc:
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
	.word	subghz_protocol_feron
	.word	.LC0
	.size	subghz_protocol_decoder_feron_alloc, .-subghz_protocol_decoder_feron_alloc
	.section	.text.subghz_protocol_encoder_feron_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_feron_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_feron_free, %function
subghz_protocol_encoder_feron_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_feron_free, .-subghz_protocol_encoder_feron_free
	.section	.text.subghz_protocol_decoder_feron_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_feron_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_feron_free, %function
subghz_protocol_decoder_feron_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_feron_free, .-subghz_protocol_decoder_feron_free
	.section	.text.subghz_protocol_decoder_feron_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_feron_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_feron_deserialize, %function
subghz_protocol_decoder_feron_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #32
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_feron_deserialize, .-subghz_protocol_decoder_feron_deserialize
	.section	.rodata.subghz_protocol_encoder_feron_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_feron_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_feron_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_feron_deserialize, %function
subghz_protocol_encoder_feron_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #32
	mov	r4, r0
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r6, r0
	cbnz	r0, .L23
	movs	r3, #1
	add	r2, r4, #8
	ldr	r1, .L34
	ldr	fp, .L34+12
	mov	r0, r5
	bl	flipper_format_read_uint32
	ldrd	r10, ip, [r4, #32]
	lsr	r3, r10, #16
	orr	r3, r3, ip, lsl #16
	ldrb	r2, [r4, #52]	@ zero_extendqisi2
	str	r3, [r4, #48]
	mov	r3, r6
.L25:
	cbnz	r2, .L29
	str	r3, [r4, #16]
	movs	r3, #1
	strb	r3, [r4, #4]
.L23:
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L30:
	mov	r2, #350
.L27:
	orr	r2, r2, #1073741824
	str	r2, [r5, r1]
	adds	r3, r3, #2
	mov	r2, lr
.L29:
	add	lr, r2, #-1
	rsb	r9, r2, #33
	sub	r8, r2, #33
	lsr	r0, r10, lr
	lsl	r9, ip, r9
	orr	r0, r0, r9
	lsr	r8, ip, r8
	ldr	r5, [r4, #20]
	orr	r0, r0, r8
	lsls	r1, r3, #2
	tst	r0, #1
	add	r7, r5, r3, lsl #2
	add	r1, r1, #4
	uxtb	r2, r2
	beq	.L26
	cmp	r2, #1
	str	fp, [r5, r3, lsl #2]
	bne	.L30
.L33:
	ldr	r2, .L34+4
	str	r2, [r5, r1]
	add	r2, r2, #1073741824
	str	r2, [r7, #8]
	add	r2, r2, #-1073741824
	add	r2, r2, #4000
	str	r2, [r7, #12]
	adds	r3, r3, #4
	mov	r2, lr
	b	.L25
.L26:
	ldr	r0, .L34+8
	str	r0, [r5, r3, lsl #2]
	cmp	r2, #1
	beq	.L33
	movw	r2, #750
	b	.L27
.L35:
	.align	2
.L34:
	.word	.LC1
	.word	1073742324
	.word	-2147483298
	.word	-2147482898
	.size	subghz_protocol_encoder_feron_deserialize, .-subghz_protocol_encoder_feron_deserialize
	.section	.text.subghz_protocol_decoder_feron_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_feron_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_feron_feed, %function
subghz_protocol_decoder_feron_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L37
	cmp	r3, #2
	beq	.L38
	cbnz	r3, .L36
	cbnz	r1, .L36
	ldr	r2, [sp, #4]
	movw	r3, #4499
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #4480
	subhi	r3, r3, #4480
	addls	r3, r3, #20
	subhi	r3, r3, #20
	cmp	r3, #600
	bcs	.L36
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L70:
	movs	r3, #1
	b	.L68
.L37:
	cbz	r1, .L42
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L68:
	str	r3, [r4, #16]
.L36:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L42:
	movs	r3, #0
	b	.L68
.L38:
	cmp	r1, #0
	bne	.L42
	ldr	r3, [r0, #20]
	cmp	r3, #350
	bcs	.L43
	rsb	r1, r3, #350
	cmp	r1, #149
	bls	.L44
.L45:
	ldr	r3, [sp, #4]
	cmp	r3, #500
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #149
	bhi	.L42
	cmp	r1, #149
	bhi	.L55
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L55:
	ldr	r3, [r4, #20]
	movw	r2, #749
	cmp	r3, r2
	itte	ls
	rsbls	r3, r3, #748
	addls	r3, r3, #2
	subwhi	r3, r3, #750
	cmp	r3, #149
	bhi	.L58
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L58:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #32
	bne	.L60
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L60
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L60:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L68
.L43:
	sub	r1, r3, #350
	cmp	r1, #149
	bhi	.L46
.L44:
	ldr	r0, [sp, #4]
	movw	r2, #749
	cmp	r0, r2
	ldr	r2, [sp, #4]
	itte	ls
	rsbls	r2, r2, #748
	addls	r2, r2, #2
	subwhi	r2, r2, #750
	cmp	r2, #149
	bhi	.L46
	movs	r1, #0
.L69:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L70
.L46:
	movw	r2, #749
	cmp	r3, r2
	itte	ls
	rsbls	r3, r3, #748
	addls	r3, r3, #2
	subwhi	r3, r3, #750
	cmp	r3, #149
	bhi	.L45
	ldr	r3, [sp, #4]
	cmp	r3, #350
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #350
	subcs	r3, r3, #350
	cmp	r3, #149
	bhi	.L45
	movs	r1, #1
	b	.L69
	.size	subghz_protocol_decoder_feron_feed, .-subghz_protocol_decoder_feron_feed
	.section	.text.subghz_protocol_decoder_feron_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_feron_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_feron_get_hash_data, %function
subghz_protocol_decoder_feron_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_feron_get_hash_data, .-subghz_protocol_decoder_feron_get_hash_data
	.section	.text.subghz_protocol_decoder_feron_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_feron_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_feron_serialize, %function
subghz_protocol_decoder_feron_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_feron_serialize, .-subghz_protocol_decoder_feron_serialize
	.section	.rodata.subghz_protocol_decoder_feron_get_string.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"%s %db\015\012Key: 0x%08lX\015\012Serial: 0x%04lX\015"
	.ascii	"\012Command: 0x%04lX\015\012\000"
	.section	.text.subghz_protocol_decoder_feron_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_feron_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_feron_get_string, %function
subghz_protocol_decoder_feron_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r2, r0
	mov	r0, r1
	ldrd	r1, r4, [r2, #48]
	lsrs	r3, r1, #16
	orr	r3, r3, r4, lsl #16
	uxth	r4, r1
	str	r3, [r2, #64]
	strd	r3, r4, [sp, #4]
	str	r1, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L74
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L75:
	.align	2
.L74:
	.word	.LC2
	.size	subghz_protocol_decoder_feron_get_string, .-subghz_protocol_decoder_feron_get_string
	.global	subghz_protocol_feron
	.section	.rodata.subghz_protocol_feron,"a"
	.align	2
	.type	subghz_protocol_feron, %object
	.size	subghz_protocol_feron, 20
subghz_protocol_feron:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_feron_encoder
	.word	subghz_protocol_feron_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_feron_encoder
	.section	.rodata.subghz_protocol_feron_encoder,"a"
	.align	2
	.type	subghz_protocol_feron_encoder, %object
	.size	subghz_protocol_feron_encoder, 20
subghz_protocol_feron_encoder:
	.word	subghz_protocol_encoder_feron_alloc
	.word	subghz_protocol_encoder_feron_free
	.word	subghz_protocol_encoder_feron_deserialize
	.word	subghz_protocol_encoder_feron_stop
	.word	subghz_protocol_encoder_feron_yield
	.global	subghz_protocol_feron_decoder
	.section	.rodata.subghz_protocol_feron_decoder,"a"
	.align	2
	.type	subghz_protocol_feron_decoder, %object
	.size	subghz_protocol_feron_decoder, 40
subghz_protocol_feron_decoder:
	.word	subghz_protocol_decoder_feron_alloc
	.word	subghz_protocol_decoder_feron_free
	.word	subghz_protocol_decoder_feron_feed
	.word	subghz_protocol_decoder_feron_reset
	.word	0
	.word	subghz_protocol_decoder_feron_get_string
	.word	subghz_protocol_decoder_feron_serialize
	.word	subghz_protocol_decoder_feron_deserialize
	.word	subghz_protocol_decoder_feron_get_hash_data
	.word	0
