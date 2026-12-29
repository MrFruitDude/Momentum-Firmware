@ Main firmware build of lib/subghz/receiver.c
@ hand-written: subghz_receiver_decode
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
	.file	"receiver.c"
	.text
	.section	.text.subghz_receiver_feed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_feed, %function
subghz_receiver_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r6}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldr	r3, [r0]
	ldrh	r5, [r4, #12]
	ldrh	r6, [r3, #6]
	tst	r6, r5
	beq	.L1
	ldrb	r5, [r3, #16]	@ zero_extendqisi2
	ldrb	r4, [r4, #14]	@ zero_extendqisi2
	tst	r5, r4
	bne	.L1
	ldr	r3, [r3, #12]
	pop	{r4, r5, r6}
	ldr	r3, [r3, #8]
	bx	r3	@ indirect register sibling call
.L1:
	pop	{r4, r5, r6}
	bx	lr
	.size	subghz_receiver_feed, .-subghz_receiver_feed
	.section	.text.subghz_receiver_rx_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_rx_callback, %function
subghz_receiver_rx_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r1, #16]
	mov	r3, r0
	mov	r0, r1
	cbz	r4, .L6
	ldr	r2, [r1, #20]
	mov	r1, r3
	mov	r3, r4
	ldr	r4, [sp], #4
	bx	r3	@ indirect register sibling call
.L6:
	ldr	r4, [sp], #4
	bx	lr
	.size	subghz_receiver_rx_callback, .-subghz_receiver_rx_callback
	.section	.text.subghz_receiver_alloc_init,"ax",%progbits
	.align	1
	.global	subghz_receiver_alloc_init
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_alloc_init, %function
subghz_receiver_alloc_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r0
	movs	r0, #32
	bl	malloc
	movs	r5, #0
	strd	r5, r5, [r0]
	str	r5, [r0, #8]
	mov	r4, r0
	mov	r0, r9
	bl	subghz_environment_get_protocol_registry
	mov	r10, r5
	mov	r8, r0
.L9:
	mov	r0, r8
	bl	subghz_protocol_registry_count
	cmp	r0, r5
	bhi	.L17
	ldr	r3, [r4]
	ldr	r1, .L33
	sub	r5, r3, #58
	rsbs	r3, r5, #0
	adcs	r3, r3, r5
	movs	r2, #0
.L18:
	cbz	r3, .L19
	cmp	r2, #232
	bne	.L20
.L19:
	strb	r3, [r4, #15]
	mov	r0, r4
	movs	r3, #0
	strd	r3, r3, [r4, #16]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L17:
	mov	r1, r5
	mov	r0, r8
	bl	subghz_protocol_registry_get_by_index
	ldr	r3, [r0, #12]
	mov	fp, r0
	cbz	r3, .L10
	ldr	r3, [r3]
	cbz	r3, .L10
	ldrd	r7, r2, [r4]
	cmp	r7, r2
	lsl	r6, r7, #2
	add	r7, r7, #1
	bcs	.L11
	ldr	r3, [r4, #8]
	add	r6, r6, r3
.L12:
	str	r10, [r6]	@ unaligned
	ldr	r3, [fp, #12]
	str	r7, [r4]
	ldr	r3, [r3]
	mov	r0, r9
	blx	r3
	str	r0, [r6]
.L10:
	adds	r5, r5, #1
	b	.L9
.L11:
	cmp	r2, #8
	mov	r1, r2
	it	cc
	movcc	r1, #8
	cmp	r2, r1, lsl #1
	lsl	r3, r1, #1
	bcc	.L13
.L15:
	bl	abort
.L13:
	cmp	r3, #1073741824
	str	r3, [sp, #4]
	bcs	.L15
	ldr	r0, [r4, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L15
	ldr	r3, [sp, #4]
	str	r0, [r4, #8]
	str	r3, [r4, #4]
	add	r6, r6, r0
	b	.L12
.L20:
	ldr	r3, [r4, #8]
	ldr	r0, [r1], #4
	ldr	r3, [r3, r2]
	ldr	r3, [r3]
	subs	r0, r3, r0
	rsbs	r3, r0, #0
	adcs	r3, r3, r0
	adds	r2, r2, #4
	b	.L18
.L34:
	.align	2
.L33:
	.word	subghz_receiver_known
	.size	subghz_receiver_alloc_init, .-subghz_receiver_alloc_init
	.section	.text.subghz_receiver_free,"ax",%progbits
	.align	1
	.global	subghz_receiver_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_free, %function
subghz_receiver_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima214:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	movs	r4, #0
	strd	r4, r4, [r0, #16]
	mov	r7, r4
.L38:
	ldr	r3, [r5]
	ldr	r6, [r5, #8]
	cmp	r3, r4
	bls	.L37
	ldr	r0, [r6, r4, lsl #2]
	ldr	r3, [r0]
	ldr	r3, [r3, #12]
	ldr	r3, [r3, #4]
	blx	r3
	str	r7, [r6, r4, lsl #2]
	adds	r4, r4, #1
	b	.L38
.L37:
	mov	r0, r6
	bl	free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
	.size	subghz_receiver_free, .-subghz_receiver_free
@ void subghz_receiver_decode(SubGhzReceiver* instance, bool level, uint32_t duration)
@
@ Runs for every received pulse, with nearly 60 decoders. Only those that are in the
@ middle of a signal (their bit in active is set) or that want this pulse as first pulse
@ (subghz_receiver_first_pulses, see receiver.c) are called, in the same order as in C.
@
@ active is right after every pulse: only a feed that is called here takes a decoder out
@ of step 0, and its parser_step is read right after that. A reset leaves the bit set, then
@ the decoder gets one more pulse in step 0. That does nothing and the bit is cleared.
@
@ r4 decoders to call, the next one is the highest bit     r5 word of the masks (0, 1), level in bit 31
@ r6 instance      r7 duration      r8 decoder object
@ SubGhzReceiver: 0 slot count, 8 slots, 12 filter, 14 ignore_filter, 15 is_known, 24 active[2]
@ SubGhzProtocol: 6 flag, 12 decoder (8 feed), 16 filter      decoder object: 16 parser_step
	.section	.text.subghz_receiver_decode,"ax",%progbits
	.align	3
	.global	subghz_receiver_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_decode, %function

	@ Calls feed of the decoder r8 if the filters allow it, else goes to \skip
	.macro	srd_call skip
	ldr	r3, [r8]		@ protocol
	ldrh	r2, [r6, #12]
	ldrh	r1, [r3, #6]
	tst	r1, r2
	beq	\skip
	ldrb	r1, [r3, #16]
	ldrb	r2, [r6, #14]
	tst	r1, r2
	bne	\skip
	ldr	r3, [r3, #12]
	mov	r0, r8
	ldr	r3, [r3, #8]
	lsrs	r1, r5, #31
	mov	r2, r7
	blx	r3
	.endm

subghz_receiver_decode:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r7, r2
	cmp	r0, #0
	beq	.Lsrd_crash
	ldrb	r3, [r0, #15]
	lsls	r5, r1, #31
	cmp	r3, #0
	beq	.Lsrd_plain

	@ Row of the table = 8 * power + (units >> power) - 7, for units = duration / 8
	@ from 8 << 0 to (16 << 10) - 1, else 0. The base below is 7 rows lower.
	lsrs	r2, r2, #3
	clz	r3, r2
	rsb	r3, r3, #28
	cmp	r3, #11			@ below 8 units it is negative
	itte	lo
	lsrlo	r2, r2, r3
	addlo	r2, r2, r3, lsl #3
	movhs	r2, #7
	movw	r3, #:lower16:(subghz_receiver_first_pulses - 7 * 8)
	movt	r3, #:upper16:(subghz_receiver_first_pulses - 7 * 8)
	cbz	r1, 1f
	add	r3, r3, #89 * 8		@ high level: skip 89 rows
1:	add	r3, r3, r2, lsl #3
	ldrd	r0, r1, [r3]
	ldrd	r4, r3, [r6, #24]
	orrs	r4, r4, r0
	orrs	r3, r3, r1
	strd	r4, r3, [r6, #24]
	cbz	r4, 5f

2:	clz	r0, r4
	ldr	r1, [r6, #8]
	add	r0, r0, r5, lsl #5	@ moves the level out
	ldr	r8, [r1, r0, lsl #2]
	srd_call 3f
3:	ldr	r0, [r8, #16]
	clz	r2, r4
	mov	r1, #0x80000000
	lsrs	r1, r1, r2
	cbnz	r0, 4f
	add	r3, r6, r5, lsl #2
	ldr	r2, [r3, #24]
	bics	r2, r2, r1
	str	r2, [r3, #24]
4:	bics	r4, r4, r1
	bne	2b

5:	lsls	r0, r5, #31		@ was this the second word?
	bne	.Lsrd_done
	adds	r5, r5, #1
	ldr	r4, [r6, #28]
	cmp	r4, #0
	bne	2b
.Lsrd_done:
	pop	{r4, r5, r6, r7, r8, pc}

	@ Another list of protocols: all decoders get the pulse. r4 = index
.Lsrd_plain:
	movs	r4, #0
6:	ldr	r1, [r6]
	cmp	r4, r1
	bhs	.Lsrd_done
	ldr	r0, [r6, #8]
	ldr	r8, [r0, r4, lsl #2]
	adds	r4, r4, #1
	srd_call 6b
	b	6b

.Lsrd_crash:
	mov	ip, #2
	bl	__furi_crash_implementation
	.purgem	srd_call
	.size	subghz_receiver_decode, .-subghz_receiver_decode
	.section	.text.subghz_receiver_reset,"ax",%progbits
	.align	1
	.global	subghz_receiver_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_reset, %function
subghz_receiver_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L57
	mov	ip, #2
	.syntax unified
	sukima379:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	movs	r5, #0
.L55:
	ldr	r3, [r4]
	cmp	r5, r3
	bcs	.L54
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r5, lsl #2]
	ldr	r3, [r0]
	ldr	r3, [r3, #12]
	ldr	r3, [r3, #12]
	blx	r3
	adds	r5, r5, #1
	b	.L55
.L54:
	pop	{r3, r4, r5, pc}
	.size	subghz_receiver_reset, .-subghz_receiver_reset
	.section	.text.subghz_receiver_set_rx_callback,"ax",%progbits
	.align	1
	.global	subghz_receiver_set_rx_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_set_rx_callback, %function
subghz_receiver_set_rx_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L61
	mov	ip, #2
	.syntax unified
	sukima418:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	ldr	r8, .L62
	movs	r5, #0
.L59:
	ldr	r3, [r4]
	cmp	r5, r3
	bcs	.L60
	ldr	r3, [r4, #8]
	mov	r2, r4
	ldr	r0, [r3, r5, lsl #2]
	mov	r1, r8
	bl	subghz_protocol_decoder_base_set_decoder_callback
	adds	r5, r5, #1
	b	.L59
.L60:
	strd	r7, r6, [r4, #16]
	pop	{r4, r5, r6, r7, r8, pc}
.L63:
	.align	2
.L62:
	.word	subghz_receiver_rx_callback
	.size	subghz_receiver_set_rx_callback, .-subghz_receiver_set_rx_callback
	.section	.text.subghz_receiver_set_filter,"ax",%progbits
	.align	1
	.global	subghz_receiver_set_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_set_filter, %function
subghz_receiver_set_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L65
	mov	ip, #2
	.syntax unified
	sukima461:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	strh	r1, [r0, #12]	@ movhi
	pop	{r3, pc}
	.size	subghz_receiver_set_filter, .-subghz_receiver_set_filter
	.section	.text.subghz_receiver_set_ignore_filter,"ax",%progbits
	.align	1
	.global	subghz_receiver_set_ignore_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_set_ignore_filter, %function
subghz_receiver_set_ignore_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #14]
	bx	lr
	.size	subghz_receiver_set_ignore_filter, .-subghz_receiver_set_ignore_filter
	.section	.text.subghz_receiver_search_decoder_base_by_name,"ax",%progbits
	.align	1
	.global	subghz_receiver_search_decoder_base_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_search_decoder_base_by_name, %function
subghz_receiver_search_decoder_base_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r4, r0
	cbnz	r0, .L68
	mov	ip, #2
	.syntax unified
	sukima493:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldrb	r3, [r0, #15]	@ zero_extendqisi2
	cbz	r3, .L69
	mov	r2, #-1
	mvn	r3, #63
	strd	r2, r3, [r0, #24]
.L69:
	ldr	r8, [r4]
	movs	r5, #0
.L71:
	cmp	r5, r8
	beq	.L72
	ldr	r3, [r4, #8]
	ldr	r6, [r3, r5, lsl #2]
	ldr	r3, [r6]
	mov	r1, r7
	ldr	r0, [r3]
	bl	strcmp
	adds	r5, r5, #1
	cmp	r0, #0
	bne	.L71
.L67:
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L72:
	movs	r6, #0
	b	.L67
	.size	subghz_receiver_search_decoder_base_by_name, .-subghz_receiver_search_decoder_base_by_name
	.section	.rodata.subghz_receiver_first_pulses,"a"
	.align	2
	.type	subghz_receiver_first_pulses, %object
	.size	subghz_receiver_first_pulses, 1424
subghz_receiver_first_pulses:
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66072
	.word	18939904
	.word	66072
	.word	18939904
	.word	66072
	.word	18939904
	.word	66072
	.word	18939904
	.word	66064
	.word	18939904
	.word	66064
	.word	18939904
	.word	66064
	.word	18939904
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	19922944
	.word	66064
	.word	20185088
	.word	66064
	.word	20185088
	.word	66064
	.word	20185088
	.word	66064
	.word	20185088
	.word	66064
	.word	19922944
	.word	197136
	.word	18874624
	.word	197136
	.word	18874624
	.word	197136
	.word	19005696
	.word	197136
	.word	19038464
	.word	197136
	.word	19038464
	.word	197136
	.word	1633845504
	.word	197136
	.word	1633685504
	.word	197136
	.word	1633685632
	.word	197136
	.word	1767903360
	.word	16974352
	.word	1767899264
	.word	84083216
	.word	1767901312
	.word	84083218
	.word	1763723392
	.word	352518930
	.word	1763723392
	.word	386077458
	.word	1763723264
	.word	386077458
	.word	689989632
	.word	-1761404142
	.word	555755520
	.word	-1761404270
	.word	555753472
	.word	-1761404272
	.word	27795456
	.word	-1761404272
	.word	-2119688192
	.word	-1761371503
	.word	-2120220672
	.word	-1224500591
	.word	-2120220672
	.word	-1224504751
	.word	-2128608768
	.word	-1224506799
	.word	-2128608768
	.word	922976881
	.word	-2128608768
	.word	922976880
	.word	18874880
	.word	922813040
	.word	18874944
	.word	654377552
	.word	18874432
	.word	587268624
	.word	287309888
	.word	50398736
	.word	287309824
	.word	50398736
	.word	287309824
	.word	50398736
	.word	18874368
	.word	50405904
	.word	18874368
	.word	50405904
	.word	18874368
	.word	50422288
	.word	18874368
	.word	16867856
	.word	18874368
	.word	16867856
	.word	18874368
	.word	16867856
	.word	18874368
	.word	16859664
	.word	18874368
	.word	16843280
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66068
	.word	18874368
	.word	66068
	.word	18874368
	.word	66068
	.word	18874368
	.word	1114644
	.word	18874368
	.word	1114644
	.word	18874368
	.word	1114644
	.word	18874368
	.word	1114644
	.word	18874368
	.word	9503252
	.word	18874368
	.word	9503252
	.word	18874368
	.word	1083245076
	.word	18874368
	.word	1083245076
	.word	18875392
	.word	1083245076
	.word	18875392
	.word	1083245076
	.word	119538688
	.word	1082196500
	.word	119538688
	.word	1082196496
	.word	119538688
	.word	1082196496
	.word	119538688
	.word	1082196496
	.word	119538688
	.word	1082196496
	.word	119538688
	.word	1082196496
	.word	119538688
	.word	1073807888
	.word	119538688
	.word	1073807888
	.word	119538688
	.word	1073807888
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	134283792
	.word	18874368
	.word	134283792
	.word	18874368
	.word	134283792
	.word	18874368
	.word	134283792
	.word	18874368
	.word	134283792
	.word	18874368
	.word	134283792
	.word	18874368
	.word	134283792
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	852496
	.word	18874368
	.word	4260368
	.word	18874368
	.word	4260368
	.word	18874368
	.word	4260368
	.word	18874368
	.word	4260368
	.word	18874368
	.word	4260368
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	2163216
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.word	66064
	.word	18874368
	.section	.rodata.subghz_receiver_known,"a"
	.align	2
	.type	subghz_receiver_known, %object
	.size	subghz_receiver_known, 232
subghz_receiver_known:
	.word	subghz_protocol_gate_tx
	.word	subghz_protocol_keeloq
	.word	subghz_protocol_nice_flo
	.word	subghz_protocol_came
	.word	subghz_protocol_faac_slh
	.word	subghz_protocol_nice_flor_s
	.word	subghz_protocol_came_twee
	.word	subghz_protocol_came_atomo
	.word	subghz_protocol_nero_sketch
	.word	subghz_protocol_ido
	.word	subghz_protocol_hormann
	.word	subghz_protocol_nero_radio
	.word	subghz_protocol_somfy_telis
	.word	subghz_protocol_somfy_keytis
	.word	subghz_protocol_princeton
	.word	subghz_protocol_raw
	.word	subghz_protocol_linear
	.word	subghz_protocol_secplus_v2
	.word	subghz_protocol_secplus_v1
	.word	subghz_protocol_megacode
	.word	subghz_protocol_holtek
	.word	subghz_protocol_chamb_code
	.word	subghz_protocol_power_smart
	.word	subghz_protocol_marantec
	.word	subghz_protocol_bett
	.word	subghz_protocol_doitrand
	.word	subghz_protocol_phoenix_v2
	.word	subghz_protocol_honeywell
	.word	subghz_protocol_honeywell_wdb
	.word	subghz_protocol_magellan
	.word	subghz_protocol_intertechno_v3
	.word	subghz_protocol_clemsa
	.word	subghz_protocol_ansonic
	.word	subghz_protocol_smc5326
	.word	subghz_protocol_holtek_th12x
	.word	subghz_protocol_linear_delta3
	.word	subghz_protocol_dooya
	.word	subghz_protocol_alutech_at_4n
	.word	subghz_protocol_kinggates_stylo_4k
	.word	subghz_protocol_bin_raw
	.word	subghz_protocol_mastercode
	.word	subghz_protocol_legrand
	.word	subghz_protocol_dickert_mahs
	.word	subghz_protocol_gangqi
	.word	subghz_protocol_marantec24
	.word	subghz_protocol_hollarm
	.word	subghz_protocol_hay21
	.word	subghz_protocol_revers_rb2
	.word	subghz_protocol_feron
	.word	subghz_protocol_roger
	.word	subghz_protocol_elplast
	.word	subghz_protocol_treadmill37
	.word	subghz_protocol_beninca_arc
	.word	subghz_protocol_jarolift
	.word	subghz_protocol_ditec_gol4
	.word	subghz_protocol_keyfinder
	.word	subghz_protocol_nord_ice
	.word	subghz_protocol_allstar_firefly
