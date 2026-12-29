@ Main firmware build of lib/toolbox/cli/cli_ansi.c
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
	.file	"cli_ansi.c"
	.text
	.section	.text.cli_ansi_parser_alloc,"ax",%progbits
	.align	1
	.global	cli_ansi_parser_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_ansi_parser_alloc, %function
cli_ansi_parser_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #2
	b	malloc
	.size	cli_ansi_parser_alloc, .-cli_ansi_parser_alloc
	.section	.text.cli_ansi_parser_free,"ax",%progbits
	.align	1
	.global	cli_ansi_parser_free
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_ansi_parser_free, %function
cli_ansi_parser_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	cli_ansi_parser_free, .-cli_ansi_parser_free
	.section	.text.cli_ansi_parser_feed,"ax",%progbits
	.align	1
	.global	cli_ansi_parser_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_ansi_parser_feed, %function
cli_ansi_parser_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r2, [r0]	@ zero_extendqisi2
	movs	r3, #0
	cmp	r2, #5
	bhi	.L4
	tbb	[pc, r2]
.L6:
	.byte	(.L11-.L6)/2
	.byte	(.L10-.L6)/2
	.byte	(.L9-.L6)/2
	.byte	(.L8-.L6)/2
	.byte	(.L7-.L6)/2
	.byte	(.L5-.L6)/2
	.p2align 1
.L11:
	cmp	r1, #27
	mov	r3, #1
	beq	.L23
.L24:
	strh	r3, [sp, #4]	@ movhi
	strb	r1, [sp, #6]
.L13:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	movs	r0, #0
	bfi	r0, r3, #0, #8
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	bfi	r0, r3, #8, #8
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	bfi	r0, r3, #16, #8
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L10:
	cmp	r1, #27
	bne	.L14
	strb	r3, [r0]
	movs	r3, #1
	b	.L24
.L14:
	cmp	r1, #91
	beq	.L15
	movs	r3, #0
	strb	r3, [r0]
	movw	r3, #513
	b	.L24
.L15:
	movs	r3, #2
.L23:
	strb	r3, [r0]
.L4:
	movs	r3, #0
	strh	r3, [sp, #4]	@ movhi
	b	.L25
.L9:
	cmp	r1, #49
	beq	.L16
	subs	r1, r1, #65
	uxtb	r1, r1
	cmp	r1, #7
	strb	r3, [r0]
	itte	ls
	ldrls	r3, .L27
	ldrbls	r3, [r3, r1]	@ zero_extendqisi2
	movhi	r3, #0
.L26:
	movs	r2, #1
	strh	r2, [sp, #4]	@ movhi
.L25:
	strb	r3, [sp, #6]
	b	.L13
.L16:
	movs	r3, #3
	b	.L23
.L8:
	cmp	r1, #59
	beq	.L18
	strb	r3, [r0]
	b	.L26
.L18:
	movs	r3, #4
	b	.L23
.L7:
	subs	r1, r1, #48
	bic	r1, r1, #1
	strb	r1, [r0, #1]
	movs	r3, #5
	b	.L23
.L5:
	subs	r1, r1, #65
	uxtb	r1, r1
	cmp	r1, #7
	strb	r3, [r0]
	it	ls
	ldrls	r3, .L27
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	it	ls
	ldrbls	r3, [r3, r1]	@ zero_extendqisi2
	strb	r2, [sp, #5]
	mov	r1, #1
	it	hi
	movhi	r3, #0
	strb	r1, [sp, #4]
	b	.L25
.L28:
	.align	2
.L27:
	.word	CSWTCH.1
	.size	cli_ansi_parser_feed, .-cli_ansi_parser_feed
	.section	.text.cli_ansi_parser_feed_timeout,"ax",%progbits
	.align	1
	.global	cli_ansi_parser_feed_timeout
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_ansi_parser_feed_timeout, %function
cli_ansi_parser_feed_timeout:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0]	@ zero_extendqisi2
	movs	r3, #0
	cmp	r2, #1
	it	ne
	movne	r2, r3
	strb	r3, [r0]
	mov	r0, #0
	bfi	r0, r2, #0, #8
	ite	ne
	movne	r1, r3
	moveq	r1, #27
	bfi	r0, r3, #8, #8
	sub	sp, sp, #8
	bfi	r0, r1, #16, #8
	add	sp, sp, #8
	@ sp needed
	bx	lr
	.size	cli_ansi_parser_feed_timeout, .-cli_ansi_parser_feed_timeout
	.section	.rodata.CSWTCH.1,"a"
	.type	CSWTCH.1, %object
	.size	CSWTCH.1, 8
CSWTCH.1:
	.byte	-125
	.byte	-124
	.byte	-126
	.byte	-127
	.byte	0
	.byte	-122
	.byte	0
	.byte	-123
@ The same code is also used as:
	.global	pulse_glue_free
	.thumb_set	pulse_glue_free, cli_ansi_parser_free
	.global	stream_cache_free
	.thumb_set	stream_cache_free, cli_ansi_parser_free
