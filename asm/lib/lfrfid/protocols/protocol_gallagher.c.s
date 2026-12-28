@ Main firmware build of lib/lfrfid/protocols/protocol_gallagher.c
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
	.file	"protocol_gallagher.c"
	.text
	.section	.text.protocol_gallagher_get_data,"ax",%progbits
	.align	1
	.global	protocol_gallagher_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_get_data, %function
protocol_gallagher_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	protocol_gallagher_get_data, .-protocol_gallagher_get_data
	.section	.text.protocol_gallagher_alloc,"ax",%progbits
	.align	1
	.global	protocol_gallagher_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_alloc, %function
protocol_gallagher_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #25
	b	malloc
	.size	protocol_gallagher_alloc, .-protocol_gallagher_alloc
	.section	.text.protocol_gallagher_free,"ax",%progbits
	.align	1
	.global	protocol_gallagher_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_free, %function
protocol_gallagher_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_gallagher_free, .-protocol_gallagher_free
	.section	.text.protocol_gallagher_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_gallagher_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_decoder_start, %function
protocol_gallagher_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r2, #14
	movs	r1, #0
	adds	r0, r0, #8
	bl	memset
	ldrb	r0, [r4, #24]	@ zero_extendqisi2
	add	r2, r4, #24
	movs	r3, #0
	pop	{r4, lr}
	movs	r1, #8
	b	manchester_advance
	.size	protocol_gallagher_decoder_start, .-protocol_gallagher_decoder_start
	.section	.text.protocol_gallagher_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_gallagher_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_encoder_yield, %function
protocol_gallagher_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldrb	r1, [r0, #22]	@ zero_extendqisi2
	adds	r0, r0, #8
	bl	bit_lib_get_bit
	ldrb	r3, [r4, #23]	@ zero_extendqisi2
	cbz	r3, .L6
	movs	r3, #0
	strb	r3, [r4, #23]
.L7:
	adds	r0, r0, #1
	lsls	r0, r0, #30
	orr	r0, r0, #16
	pop	{r4, pc}
.L6:
	movs	r3, #1
	strb	r3, [r4, #23]
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	movs	r2, #96
	adds	r3, r3, #1
	eor	r0, r0, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	uxtb	r0, r0
	strb	r3, [r4, #22]
	b	.L7
	.size	protocol_gallagher_encoder_yield, .-protocol_gallagher_encoder_yield
	.section	.rodata.protocol_gallagher_render_data_internal.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FC: %lu\012Card: %lu\000"
.LC1:
	.ascii	"FC: %lu\012Card: %lu\012Region: %u\012Issue Level: "
	.ascii	"%u\000"
	.section	.text.protocol_gallagher_render_data_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_render_data_internal, %function
protocol_gallagher_render_data_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	mov	r9, r2
	movs	r1, #0
	movs	r2, #4
	mov	r4, r0
	bl	bit_lib_get_bits
	movs	r2, #4
	mov	r1, r2
	mov	r7, r0
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #24
	movs	r1, #8
	mov	r8, r0
	mov	r0, r4
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r6, r0
	mov	r1, r2
	mov	r0, r4
	bl	bit_lib_get_bits_32
	mov	r3, r0
	cmp	r9, #0
	beq	.L9
	ldr	r1, .L10
	mov	r2, r6
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	furi_string_printf
.L9:
	strd	r7, r8, [sp]
	ldr	r1, .L10+4
	mov	r2, r6
	mov	r0, r5
	bl	furi_string_printf
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	.LC1
	.size	protocol_gallagher_render_data_internal, .-protocol_gallagher_render_data_internal
	.section	.text.protocol_gallagher_render_data,"ax",%progbits
	.align	1
	.global	protocol_gallagher_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_render_data, %function
protocol_gallagher_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	protocol_gallagher_render_data_internal
	.size	protocol_gallagher_render_data, .-protocol_gallagher_render_data
	.section	.text.protocol_gallagher_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_gallagher_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_render_brief_data, %function
protocol_gallagher_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #1
	b	protocol_gallagher_render_data_internal
	.size	protocol_gallagher_render_brief_data, .-protocol_gallagher_render_brief_data
	.section	.text.protocol_gallagher_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_decode, %function
protocol_gallagher_decode:
	@ args = 0, pretend = 0, frame = 256
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r3, #9
	sub	sp, sp, #256
	mov	r4, r0
	movs	r2, #72
	movs	r1, #16
	adds	r0, r0, #8
	bl	bit_lib_remove_bit_every_nth
	mov	r2, #256
	ldr	r1, .L17
	mov	r0, sp
	bl	memcpy
	add	r3, r4, #9
	add	r2, r4, #17
.L15:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	ldrb	r1, [sp, r1]	@ zero_extendqisi2
	strb	r1, [r3]
	cmp	r3, r2
	bne	.L15
	ldrb	r2, [r4, #13]	@ zero_extendqisi2
	mov	r0, r4
	movs	r3, #4
	ubfx	r2, r2, #1, #4
	movs	r1, #0
	bl	bit_lib_set_bits
	ldrb	r2, [r4, #17]	@ zero_extendqisi2
	movs	r3, #4
	mov	r1, r3
	and	r2, r2, #15
	mov	r0, r4
	bl	bit_lib_set_bits
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	ldrb	r2, [r4, #11]	@ zero_extendqisi2
	lsrs	r3, r3, #4
	orr	r3, r3, r2, lsl #4
	ldrb	r2, [r4, #15]	@ zero_extendqisi2
	lsls	r2, r2, #12
	uxth	r2, r2
	orrs	r3, r3, r2
	strb	r3, [r4, #3]
	lsrs	r3, r3, #8
	strb	r3, [r4, #2]
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	ldrb	r2, [r4, #10]	@ zero_extendqisi2
	lsls	r3, r3, #3
	orr	r3, r3, r2, lsl #16
	ldrb	r2, [r4, #13]	@ zero_extendqisi2
	orr	r3, r3, r2, lsr #5
	ldrb	r2, [r4, #14]	@ zero_extendqisi2
	lsls	r2, r2, #11
	uxth	r2, r2
	orrs	r3, r3, r2
	movs	r1, #0
	lsrs	r2, r3, #8
	strb	r3, [r4, #7]
	lsrs	r3, r3, #16
	strb	r1, [r4, #1]
	strb	r2, [r4, #6]
	strb	r3, [r4, #5]
	strb	r1, [r4, #4]
	add	sp, sp, #256
	@ sp needed
	pop	{r4, pc}
.L18:
	.align	2
.L17:
	.word	.LANCHOR0
	.size	protocol_gallagher_decode, .-protocol_gallagher_decode
	.section	.text.protocol_gallagher_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_gallagher_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_decoder_feed, %function
protocol_gallagher_decoder_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	r3, r2, #69
	cmp	r3, #118
	sub	sp, sp, #36
	mov	r5, r0
	bhi	.L20
	eor	r1, r1, #1
	lsls	r1, r1, #1
	uxtb	r1, r1
.L21:
	ldrb	r0, [r5, #24]	@ zero_extendqisi2
	add	r3, sp, #23
	add	r2, r5, #24
	bl	manchester_advance
	mov	r4, r0
	cbz	r0, .L28
	add	r6, r5, #8
	ldrb	r2, [sp, #23]	@ zero_extendqisi2
	movs	r1, #14
	mov	r0, r6
	bl	bit_lib_push_bit
	movs	r2, #16
	movs	r1, #0
	mov	r0, r6
	bl	bit_lib_get_bits_16
	movw	r3, #32746
	cmp	r0, r3
	mov	r7, r0
	beq	.L24
.L28:
	movs	r4, #0
	b	.L22
.L20:
	subs	r2, r2, #197
	cmp	r2, #118
	bhi	.L28
	cmp	r1, #0
	ite	eq
	moveq	r1, #6
	movne	r1, #4
	b	.L21
.L24:
	movs	r2, #16
	movs	r1, #96
	mov	r0, r6
	bl	bit_lib_get_bits_16
	cmp	r0, r7
	bne	.L28
	movs	r3, #0
	strd	r3, r3, [sp, #24]
	add	r9, sp, #24
	movs	r7, #16
	mov	r8, r9
.L27:
	mov	r1, r7
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	adds	r7, r7, #9
	cmp	r7, #88
	strb	r0, [r9], #1
	bne	.L27
	movs	r2, #8
	mov	r1, r7
	mov	r0, r6
	bl	bit_lib_get_bits
	movs	r3, #0
	strd	r3, r3, [sp, #4]
	mov	r6, r0
	str	r3, [sp]
	movs	r2, #7
	movs	r3, #44
	movs	r1, #8
	mov	r0, r8
	bl	bit_lib_crc8
	uxtb	r3, r0
	cmp	r6, r3
	bne	.L28
	mov	r0, r5
	bl	protocol_gallagher_decode
.L22:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	protocol_gallagher_decoder_feed, .-protocol_gallagher_decoder_feed
	.section	.text.protocol_gallagher_scramble.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_scramble.constprop.0, %function
protocol_gallagher_scramble.constprop.0:
	@ args = 0, pretend = 0, frame = 256
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #256
	mov	r4, r0
	ldr	r1, .L37
	mov	r2, #256
	mov	r0, sp
	bl	memcpy
	subs	r3, r4, #1
	adds	r4, r4, #7
.L35:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	ldrb	r2, [sp, r2]	@ zero_extendqisi2
	strb	r2, [r3]
	cmp	r3, r4
	bne	.L35
	add	sp, sp, #256
	@ sp needed
	pop	{r4, pc}
.L38:
	.align	2
.L37:
	.word	.LANCHOR0+256
	.size	protocol_gallagher_scramble.constprop.0, .-protocol_gallagher_scramble.constprop.0
	.section	.text.protocol_gallagher_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_gallagher_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_encoder_start, %function
protocol_gallagher_encoder_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	add	r6, r0, #8
	sub	sp, sp, #24
	mov	r8, r0
	movs	r3, #8
	movs	r2, #127
	movs	r1, #0
	mov	r0, r6
	bl	bit_lib_set_bits
	movs	r3, #8
	mov	r1, r3
	movs	r2, #234
	mov	r0, r6
	bl	bit_lib_set_bits
	movs	r2, #4
	movs	r1, #0
	mov	r0, r8
	bl	bit_lib_get_bits
	movs	r2, #4
	mov	r1, r2
	mov	r4, r0
	mov	r0, r8
	bl	bit_lib_get_bits
	movs	r2, #24
	mov	r5, r0
	movs	r1, #8
	mov	r0, r8
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r7, r0
	mov	r1, r2
	mov	r0, r8
	bl	bit_lib_get_bits_32
	movs	r3, #0
	str	r3, [sp, #20]
	lsrs	r3, r0, #16
	strb	r3, [sp, #16]
	lsrs	r3, r7, #4
	strb	r3, [sp, #17]
	lsls	r4, r4, #1
	lsrs	r3, r0, #3
	strb	r3, [sp, #18]
	and	r4, r4, #30
	ubfx	r3, r0, #11, #5
	and	r5, r5, #15
	orr	r4, r4, r0, lsl #5
	strb	r3, [sp, #20]
	orr	r5, r5, r7, lsl #4
	ubfx	r3, r7, #12, #4
	add	r0, sp, #16
	strb	r4, [sp, #19]
	strb	r5, [sp, #23]
	strb	r3, [sp, #21]
	bl	protocol_gallagher_scramble.constprop.0
	add	r5, sp, #16
	movs	r4, #16
.L40:
	mov	r1, r4
	ldrb	r2, [r5]	@ zero_extendqisi2
	movs	r3, #8
	mov	r0, r6
	bl	bit_lib_set_bits
	ldrb	r2, [r5], #1	@ zero_extendqisi2
	mvns	r2, r2
	add	r1, r4, #8
	and	r2, r2, #1
	mov	r0, r6
	adds	r4, r4, #9
	bl	bit_lib_set_bit
	cmp	r4, #88
	bne	.L40
	movs	r3, #0
	strd	r3, r3, [sp, #4]
	str	r3, [sp]
	movs	r2, #7
	movs	r3, #44
	movs	r1, #8
	add	r0, sp, #16
	bl	bit_lib_crc8
	movs	r3, #8
	uxtb	r2, r0
	mov	r1, r4
	mov	r0, r6
	bl	bit_lib_set_bits
	movs	r0, #1
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	protocol_gallagher_encoder_start, .-protocol_gallagher_encoder_start
	.section	.text.protocol_gallagher_write_data,"ax",%progbits
	.align	1
	.global	protocol_gallagher_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gallagher_write_data, %function
protocol_gallagher_write_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	bl	protocol_gallagher_encoder_start
	mov	r0, r6
	bl	protocol_gallagher_decode
	mov	r0, r6
	bl	protocol_gallagher_encoder_start
	ldrb	r1, [r5]	@ zero_extendqisi2
	cbnz	r1, .L43
	ldr	r3, .L49
	str	r3, [r5, #4]
	adds	r6, r6, #8
	movs	r2, #32
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r1, r2
	str	r0, [r5, #8]
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r5, #12]
	movs	r1, #64
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r3, #4
	str	r0, [r5, #16]
	str	r3, [r5, #36]
.L44:
	movs	r0, #1
.L45:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L43:
	cmp	r1, #1
	mov	r4, #0
	bne	.L47
	strd	r4, r4, [sp, #4]
	ldr	r3, .L49+4
	str	r3, [r5, #20]
	str	r4, [sp, #12]
	adds	r6, r6, #8
.L46:
	ubfx	r7, r4, #5, #3
	add	r3, sp, #16
	add	r7, r3, r7, lsl #2
	rsb	r1, r4, #96
	ldr	r3, [r7, #-12]
	mov	r0, r6
	lsl	r8, r3, #1
	bl	bit_lib_get_bit
	adds	r4, r4, #1
	orr	r0, r0, r8
	cmp	r4, #96
	str	r0, [r7, #-12]
	bne	.L46
	ldr	r3, [sp, #12]
	str	r3, [r5, #24]
	ldr	r3, [sp, #8]
	str	r3, [r5, #28]
	ldr	r3, [sp, #4]
	str	r3, [r5, #32]
	movs	r3, #240
	strh	r3, [r5, #68]	@ movhi
	b	.L44
.L47:
	mov	r0, r4
	b	.L45
.L50:
	.align	2
.L49:
	.word	557152
	.word	114767
	.size	protocol_gallagher_write_data, .-protocol_gallagher_write_data
	.global	protocol_gallagher
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Gallagher\000"
	.section	.rodata.protocol_gallagher,"a"
	.align	2
	.type	protocol_gallagher, %object
	.size	protocol_gallagher, 64
protocol_gallagher:
	.word	8
	.word	.LC4
	.word	.LC4
	.word	1
	.byte	3
	.space	3
	.word	protocol_gallagher_alloc
	.word	protocol_gallagher_free
	.word	protocol_gallagher_get_data
	.word	protocol_gallagher_decoder_start
	.word	protocol_gallagher_decoder_feed
	.word	protocol_gallagher_encoder_start
	.word	protocol_gallagher_encoder_yield
	.space	4
	.word	protocol_gallagher_render_data
	.word	protocol_gallagher_render_brief_data
	.word	protocol_gallagher_write_data
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC2:
	.ascii	"/n\335\337\035\017\260v\255\257\177\273w\205\021m\364"
	.ascii	"\322\204B\353\3674UJ:\020q\347\241b\032>L\024\323^\262"
	.ascii	"}V\274'\202`\343\256\037\233\252+\225Is\341\222y\221"
	.ascii	"8l\031\016\251\342\215f\307Z\365\034\200\231\276NA\360"
	.ascii	"\350\246 \253\207\310\036\240Y{\014\303<a\314@\236\006"
	.ascii	"R\0332\214\022\223\277\357;%\015\302\210\321\340\007"
	.ascii	"-p\306)jMG&\243\344\213\366\227,]=\327\226(\002\010"
	.ascii	"0\247\"\311e\370\267\264\212\312\271\362\320\027\377"
	.ascii	"F\373\232\272\217\266ih\216!o\304\313\263\316Q\324\201"
	.ascii	"\000.\234tcE\331\0265_\355x\237\001H\004\3013\326O\224"
	.ascii	"\3361\235\012\254\030K\315\230\2707\242\203\354\003"
	.ascii	"\330\332\345zkS\325\025\244C\351\220gX\300\245\372*"
	.ascii	"\261uP9\\\346\334\211\374\317\376\371WTd\250\356#\013"
	.ascii	"\361\352\375\333\275\011\265[\005\206\023\363$\305?"
	.ascii	"Dr|~6"
.LC3:
	.ascii	"\243\260\200\306\262\364\\l\201\361\273\353Ug<\005\032"
	.ascii	"\016a\366\"\316\252\217\275;\037^D\004Q.M\232\204\352"
	.ascii	"\370ft)\177p\3301zm\244\000\202\271_\264\026\253\377"
	.ascii	"\3029\334\031eW| \372ZI\023\320\373\250\221s\2613\030"
	.ascii	"\276!rH\266\333\240]\314\346\027'\345\324SB\363\335"
	.ascii	"{$\254+X\036\247\347\206@\323\230\227q\313:\017\001"
	.ascii	"\233n\033\3744\246\332\007\014\2567\312T\375&\376\012"
	.ascii	"E\242*\304\022\015\365Oi\340\212w`?\231\225\32286b\267"
	.ascii	"2~y\300F\223/\245\272[\257R\035\303u\317\326L\203\350"
	.ascii	"=0N\274\010-\011\006\331%\236\211\362\226\210\301\214"
	.ascii	"\224\013(\360Gc\325\263hV\234\371oAP\205\213\235Y\277"
	.ascii	"\237\342\216j\021#\241\315\265}\307\251\310\357\337"
	.ascii	"\002\270\003k5>,v\311\336\034K\321\355\024\305\255\351"
	.ascii	"dJ\354\215\367\020Cx\025\207\344\327\222\341\356\343"
	.ascii	"\220"
