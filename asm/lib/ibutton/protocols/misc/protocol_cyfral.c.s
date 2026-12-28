@ Main firmware build of lib/ibutton/protocols/misc/protocol_cyfral.c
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
	.file	"protocol_cyfral.c"
	.text
	.section	.text.protocol_cyfral_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_get_data, %function
protocol_cyfral_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	protocol_cyfral_get_data, .-protocol_cyfral_get_data
	.section	.text.protocol_cyfral_encoder_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_encoder_start, %function
protocol_cyfral_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #0
	ldrh	r4, [r0]
	str	r2, [r0, #24]
	mov	r3, r2
.L8:
	asr	r1, r4, r2
	and	r1, r1, #3
	cmp	r1, #2
	lsl	r3, r3, #4
	beq	.L3
	cmp	r1, #3
	beq	.L4
	cmp	r1, #1
	bne	.L10
	adds	r3, r3, #13
	b	.L7
.L4:
	adds	r3, r3, #7
.L7:
	adds	r2, r2, #2
	cmp	r2, #16
	bne	.L8
	str	r3, [r0, #20]
	movs	r0, #1
	pop	{r4, pc}
.L3:
	adds	r3, r3, #11
	b	.L7
.L10:
	adds	r3, r3, #14
	b	.L7
	.size	protocol_cyfral_encoder_start, .-protocol_cyfral_encoder_start
	.section	.rodata.protocol_cyfral_render_uid.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ID: \000"
.LC1:
	.ascii	"%02X \000"
	.section	.text.protocol_cyfral_render_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_render_uid, %function
protocol_cyfral_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	ldr	r6, .L12
	ldr	r1, .L12+4
	mov	r0, r4
	bl	furi_string_cat_printf
	ldrb	r2, [r5]	@ zero_extendqisi2
	mov	r1, r6
	mov	r0, r4
	bl	furi_string_cat_printf
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
	mov	r1, r6
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_printf
.L13:
	.align	2
.L12:
	.word	.LC1
	.word	.LC0
	.size	protocol_cyfral_render_uid, .-protocol_cyfral_render_uid
	.section	.text.protocol_cyfral_render_brief_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_render_brief_data, %function
protocol_cyfral_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	protocol_cyfral_render_uid
	.size	protocol_cyfral_render_brief_data, .-protocol_cyfral_render_brief_data
	.section	.text.protocol_cyfral_encoder_yield,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_encoder_yield, %function
protocol_cyfral_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #24]
	cmp	r3, #7
	mov	r4, r0
	bhi	.L16
	subs	r3, r3, #1
	movs	r5, #125
	cmp	r3, #6
	bhi	.L28
	tbb	[pc, r3]
.L19:
	.byte	(.L29-.L19)/2
	.byte	(.L28-.L19)/2
	.byte	(.L29-.L19)/2
	.byte	(.L28-.L19)/2
	.byte	(.L29-.L19)/2
	.byte	(.L33-.L19)/2
	.byte	(.L34-.L19)/2
	.p2align 1
.L16:
	subs	r3, r3, #8
	ldr	r2, [r0, #20]
	ubfx	r1, r3, #1, #7
	lsrs	r2, r2, r1
	lsls	r3, r3, #31
	and	r2, r2, #1
	mov	r5, #125
	bmi	.L27
	cbz	r2, .L28
.L33:
	bl	furi_hal_cortex_instructions_per_microsecond
	mul	r3, r5, r0
	vmov	s15, r3	@ int
	vldr.32	s14, .L35
	vcvt.f32.u32	s15, s15
.L31:
	vmul.f32	s15, s15, s14
	movs	r0, #1
	vcvt.u32.f32	s15, s15
	vmov	r3, s15	@ int
	bic	r3, r3, #-1073741824
.L26:
	ldr	r2, [r4, #24]
	adds	r2, r2, #1
	cmp	r2, #72
	it	cs
	movcs	r2, #0
	str	r2, [r4, #24]
	orr	r0, r3, r0, lsl #30
	pop	{r3, r4, r5, pc}
.L28:
	bl	furi_hal_cortex_instructions_per_microsecond
	mul	r3, r5, r0
	vmov	s15, r3	@ int
	vldr.32	s14, .L35+4
	vcvt.f32.u32	s15, s15
	b	.L31
.L27:
	cbz	r2, .L29
.L34:
	bl	furi_hal_cortex_instructions_per_microsecond
	mul	r3, r5, r0
	vmov	s15, r3	@ int
	vldr.32	s14, .L35+4
	vcvt.f32.u32	s15, s15
.L32:
	vmul.f32	s15, s15, s14
	movs	r0, #2
	vcvt.u32.f32	s15, s15
	vmov	r3, s15	@ int
	bic	r3, r3, #-1073741824
	b	.L26
.L29:
	bl	furi_hal_cortex_instructions_per_microsecond
	mul	r3, r5, r0
	vmov	s15, r3	@ int
	vldr.32	s14, .L35
	vcvt.f32.u32	s15, s15
	b	.L32
.L36:
	.align	2
.L35:
	.word	1051260355
	.word	1059648963
	.size	protocol_cyfral_encoder_yield, .-protocol_cyfral_encoder_yield
	.section	.text.protocol_cyfral_decoder_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_decoder_start, %function
protocol_cyfral_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r3, #256
	movs	r5, #0
	strd	r5, r3, [r0, #8]
	strh	r3, [r0, #4]	@ movhi
	mov	r4, r0
	bl	furi_hal_cortex_instructions_per_microsecond
	movs	r3, #230
	muls	r0, r3, r0
	str	r0, [r4, #16]
	strh	r5, [r4]	@ movhi
	pop	{r3, r4, r5, pc}
	.size	protocol_cyfral_decoder_start, .-protocol_cyfral_decoder_start
	.section	.text.protocol_cyfral_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_free, %function
protocol_cyfral_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_cyfral_free, .-protocol_cyfral_free
	.section	.text.protocol_cyfral_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_alloc, %function
protocol_cyfral_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #28
	b	malloc
	.size	protocol_cyfral_alloc, .-protocol_cyfral_alloc
	.section	.text.protocol_cyfral_decoder_process_bit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_decoder_process_bit, %function
protocol_cyfral_decoder_process_bit:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movs	r6, #0
	strb	r6, [r3]
	ldrb	r5, [r4, #1]	@ zero_extendqisi2
	mov	r0, r1
	cbz	r5, .L41
	cmp	r5, #1
	bne	.L42
	cbz	r1, .L43
	ldr	r1, [r4, #4]
	add	r1, r1, r2
	str	r1, [r4, #4]
	strb	r5, [r3]
	ldr	r3, [r4, #12]
	cmp	r1, r3
	bhi	.L45
	cmp	r2, r1, lsr #1
	ldr	r3, [sp, #16]
	ite	cs
	movcs	r2, #1
	movcc	r2, r6
	strb	r2, [r3]
.L44:
	movs	r3, #0
	strb	r3, [r4, #1]
.L43:
	pop	{r4, r5, r6, pc}
.L45:
	mov	r0, r6
	b	.L44
.L41:
	cbnz	r1, .L46
	movs	r3, #1
	str	r2, [r4, #4]
	strb	r3, [r4, #1]
.L42:
	movs	r0, #1
	b	.L43
.L46:
	mov	r0, r5
	b	.L43
	.size	protocol_cyfral_decoder_process_bit, .-protocol_cyfral_decoder_process_bit
	.section	.text.protocol_cyfral_decoder_feed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_decoder_feed, %function
protocol_cyfral_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	ldrb	r5, [r4, #4]	@ zero_extendqisi2
	cmp	r5, #1
	add	r0, r0, #4
	beq	.L51
	cmp	r5, #2
	beq	.L52
	cbnz	r5, .L54
	add	r3, sp, #15
	str	r3, [sp]
	add	r3, sp, #14
	bl	protocol_cyfral_decoder_process_bit
	cmp	r0, #0
	beq	.L55
	ldrb	r3, [sp, #14]	@ zero_extendqisi2
	cbz	r3, .L54
	ldrb	r2, [r4, #12]	@ zero_extendqisi2
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #1
	and	r3, r3, #15
	cmp	r3, #1
	beq	.L57
	strb	r3, [r4, #12]
.L54:
	movs	r0, #0
.L59:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L57:
	strb	r5, [r4, #12]
.L85:
	strb	r3, [r4, #4]
	b	.L54
.L51:
	add	r3, sp, #15
	str	r3, [sp]
	add	r3, sp, #14
	bl	protocol_cyfral_decoder_process_bit
	cmp	r0, #0
	beq	.L55
	ldrb	r3, [sp, #14]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L54
	ldrb	r2, [r4, #12]	@ zero_extendqisi2
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #1
	ldrb	r2, [r4, #15]	@ zero_extendqisi2
	adds	r2, r2, #1
	uxtb	r2, r2
	sxtb	r3, r3
	cmp	r2, #4
	strb	r3, [r4, #12]
	strb	r2, [r4, #15]
	bne	.L60
	subs	r3, r3, #7
	cmp	r3, #7
	bhi	.L61
	tbb	[pc, r3]
.L63:
	.byte	(.L66-.L63)/2
	.byte	(.L61-.L63)/2
	.byte	(.L61-.L63)/2
	.byte	(.L61-.L63)/2
	.byte	(.L65-.L63)/2
	.byte	(.L61-.L63)/2
	.byte	(.L64-.L63)/2
	.byte	(.L62-.L63)/2
	.p2align 1
.L62:
	ldrh	r3, [r4]
	lsls	r3, r3, #2
	orr	r3, r3, #3
.L86:
	strh	r3, [r4]	@ movhi
.L67:
	movs	r3, #0
	strb	r3, [r4, #12]
	strb	r3, [r4, #15]
	ldrb	r3, [r4, #14]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #14]
.L60:
	ldrb	r3, [r4, #14]	@ zero_extendqisi2
	cmp	r3, #8
	bne	.L54
	movs	r3, #2
	b	.L85
.L64:
	ldrh	r3, [r4]
	lsls	r3, r3, #2
	orr	r3, r3, #2
	b	.L86
.L65:
	ldrh	r3, [r4]
	lsls	r3, r3, #2
	orr	r3, r3, #1
	b	.L86
.L66:
	ldrh	r3, [r4]
	lsls	r3, r3, #2
	b	.L86
.L61:
	movs	r3, #0
	strb	r3, [r4, #13]
	b	.L67
.L52:
	add	r3, sp, #15
	str	r3, [sp]
	add	r3, sp, #14
	bl	protocol_cyfral_decoder_process_bit
	cbz	r0, .L55
	ldrb	r3, [sp, #14]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L54
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	orr	r2, r2, r3, lsl #1
	ldrb	r3, [r4, #15]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	and	r2, r2, #15
	cmp	r3, #3
	strb	r2, [r4, #12]
	strb	r3, [r4, #15]
	bls	.L54
	cmp	r3, #4
	bne	.L55
	cmp	r2, #1
	bne	.L55
	ldrb	r0, [r4, #13]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L59
.L55:
	mov	r0, r4
	bl	protocol_cyfral_decoder_start
	b	.L54
	.size	protocol_cyfral_decoder_feed, .-protocol_cyfral_decoder_feed
	.global	ibutton_protocol_misc_cyfral
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Cyfral\000"
	.section	.rodata.ibutton_protocol_misc_cyfral,"a"
	.align	2
	.type	ibutton_protocol_misc_cyfral, %object
	.size	ibutton_protocol_misc_cyfral, 64
ibutton_protocol_misc_cyfral:
	.word	2
	.word	.LC2
	.word	.LC2
	.space	8
	.word	protocol_cyfral_alloc
	.word	protocol_cyfral_free
	.word	protocol_cyfral_get_data
	.word	protocol_cyfral_decoder_start
	.word	protocol_cyfral_decoder_feed
	.word	protocol_cyfral_encoder_start
	.word	protocol_cyfral_encoder_yield
	.word	protocol_cyfral_render_uid
	.space	4
	.word	protocol_cyfral_render_brief_data
	.space	4
