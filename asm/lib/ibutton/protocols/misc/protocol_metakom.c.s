@ Main firmware build of lib/ibutton/protocols/misc/protocol_metakom.c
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
	.file	"protocol_metakom.c"
	.text
	.set	protocol_metakom_get_data, folded_lib_ibutton_ibutton_worker_modes_c_ibutton_worker_mode_emulate_tick
	.section	.text.protocol_metakom_decoder_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_decoder_start, %function
protocol_metakom_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r5, #0
	mov	r4, r0
	strb	r5, [r0, #12]
	str	r5, [r0, #4]
	movs	r2, #40
	mov	r1, r5
	adds	r0, r0, #16
	bl	memset
	mov	r3, #16777216
	str	r3, [r4, #56]
	strb	r5, [r4, #60]
	str	r5, [r4, #8]
	str	r5, [r4]
	pop	{r3, r4, r5, pc}
	.size	protocol_metakom_decoder_start, .-protocol_metakom_decoder_start
	.section	.text.protocol_metakom_encoder_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_encoder_start, %function
protocol_metakom_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #64]
	movs	r0, #1
	bx	lr
	.size	protocol_metakom_encoder_start, .-protocol_metakom_encoder_start
	.section	.rodata.protocol_metakom_render_uid.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ID: \000"
.LC1:
	.ascii	"%02X \000"
	.section	.text.protocol_metakom_render_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_render_uid, %function
protocol_metakom_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r4, r0
	ldr	r1, .L7
	ldr	r7, .L7+4
	mov	r0, r5
	bl	furi_string_cat_printf
	subs	r6, r4, #1
	adds	r4, r4, #3
.L5:
	ldrb	r2, [r6, #1]!	@ zero_extendqisi2
	mov	r1, r7
	mov	r0, r5
	bl	furi_string_cat_printf
	cmp	r6, r4
	bne	.L5
	pop	{r3, r4, r5, r6, r7, pc}
.L8:
	.align	2
.L7:
	.word	.LC0
	.word	.LC1
	.size	protocol_metakom_render_uid, .-protocol_metakom_render_uid
	.section	.text.protocol_metakom_render_brief_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_render_brief_data, %function
protocol_metakom_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	protocol_metakom_render_uid
	.size	protocol_metakom_render_brief_data, .-protocol_metakom_render_brief_data
	.section	.text.protocol_metakom_encoder_yield,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_encoder_yield, %function
protocol_metakom_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #64]
	mov	r4, r0
	cbnz	r3, .L11
	bl	furi_hal_cortex_instructions_per_microsecond
	movs	r3, #125
	muls	r3, r0, r3
.L28:
	bic	r3, r3, #-1073741824
	movs	r0, #1
	b	.L12
.L11:
	cmp	r3, #6
	bhi	.L13
	subs	r3, r3, #2
	movs	r5, #125
	cmp	r3, #4
	bhi	.L22
	tbb	[pc, r3]
.L16:
	.byte	(.L23-.L16)/2
	.byte	(.L27-.L16)/2
	.byte	(.L29-.L16)/2
	.byte	(.L22-.L16)/2
	.byte	(.L23-.L16)/2
	.p2align 1
.L13:
	subs	r3, r3, #7
	ubfx	r1, r3, #1, #7
	ldr	r2, [r0]
	rsb	r1, r1, #31
	lsrs	r2, r2, r1
	lsls	r3, r3, #31
	and	r2, r2, #1
	mov	r5, #125
	bmi	.L21
	cbz	r2, .L22
.L27:
	bl	furi_hal_cortex_instructions_per_microsecond
	mul	r3, r5, r0
	vmov	s15, r3	@ int
	vldr.32	s14, .L30
	vcvt.f32.u32	s15, s15
.L25:
	vmul.f32	s15, s15, s14
	movs	r0, #2
	vcvt.u32.f32	s15, s15
	vmov	r3, s15	@ int
	bic	r3, r3, #-1073741824
.L12:
	ldr	r2, [r4, #64]
	adds	r2, r2, #1
	cmp	r2, #71
	it	cs
	movcs	r2, #0
	str	r2, [r4, #64]
	orr	r0, r3, r0, lsl #30
	pop	{r3, r4, r5, pc}
.L22:
	bl	furi_hal_cortex_instructions_per_microsecond
	mul	r3, r5, r0
	vmov	s15, r3	@ int
	vldr.32	s14, .L30+4
	vcvt.f32.u32	s15, s15
	b	.L25
.L21:
	cbz	r2, .L23
.L29:
	bl	furi_hal_cortex_instructions_per_microsecond
	mul	r3, r5, r0
	vmov	s15, r3	@ int
	vldr.32	s14, .L30+4
	vcvt.f32.u32	s15, s15
.L26:
	vmul.f32	s15, s15, s14
	vcvt.u32.f32	s15, s15
	vmov	r3, s15	@ int
	b	.L28
.L23:
	bl	furi_hal_cortex_instructions_per_microsecond
	mul	r3, r5, r0
	vmov	s15, r3	@ int
	vldr.32	s14, .L30
	vcvt.f32.u32	s15, s15
	b	.L26
.L31:
	.align	2
.L30:
	.word	1059648963
	.word	1051260355
	.size	protocol_metakom_encoder_yield, .-protocol_metakom_encoder_yield
	.set	protocol_metakom_free, folded_lib_ibutton_protocols_misc_protocol_cyfral_c_protocol_cyfral_free
	.section	.text.protocol_metakom_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_alloc, %function
protocol_metakom_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #68
	b	malloc
	.size	protocol_metakom_alloc, .-protocol_metakom_alloc
	.section	.text.protocol_metakom_decoder_feed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_decoder_feed, %function
protocol_metakom_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldrb	r5, [r0, #59]	@ zero_extendqisi2
	cbz	r5, .L35
	cmp	r5, #1
	bne	.L36
	cbnz	r1, .L36
	ldrb	r6, [r0, #60]	@ zero_extendqisi2
	ldr	ip, [r0, #8]
	strb	r1, [r0, #59]
	cbnz	r6, .L56
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	add	r1, r0, r3, lsl #2
	adds	r3, r3, #1
	uxtb	r3, r3
	add	r2, r2, ip
	cmp	r3, #10
	str	r2, [r1, #16]
	strb	r3, [r0, #12]
	bne	.L36
	ldr	r3, [r0, #4]
	add	r2, r0, #12
	add	r1, r0, #52
.L41:
	ldr	r4, [r2, #4]!
	cmp	r2, r1
	add	r3, r3, r4
	bne	.L41
	movs	r2, #10
	udiv	r3, r3, r2
	str	r3, [r0, #4]
	movs	r3, #1
.L57:
	strb	r3, [r0, #60]
	b	.L36
.L35:
	cbz	r1, .L36
	movs	r3, #1
	str	r2, [r0, #8]
	strb	r3, [r0, #59]
.L36:
	movs	r0, #0
.L42:
	pop	{r3, r4, r5, r6, r7, pc}
.L56:
	ldrb	r4, [r0, #57]	@ zero_extendqisi2
	ldr	r7, [r0, #4]
	adds	r4, r4, #1
	uxtb	r4, r4
	cmp	r6, #1
	strb	r4, [r0, #57]
	bne	.L43
	cmp	r2, r7
	bls	.L44
	strb	r1, [r0, #57]
	movs	r3, #2
	b	.L57
.L44:
	cmp	r4, #40
	bls	.L36
.L47:
	bl	protocol_metakom_decoder_start
	b	.L36
.L43:
	cmp	ip, r7, lsr #1
	ldrb	lr, [r0, #56]	@ zero_extendqisi2
	ite	cs
	movcs	r3, #1
	movcc	r3, #0
	orr	r3, r3, lr, lsl #1
	uxtb	r3, r3
	cmp	r6, #3
	strb	r3, [r0, #56]
	bne	.L45
	cmp	r4, #8
	bne	.L36
	ldr	r4, .L58
	eor	r5, r3, r3, lsr #4
	and	r5, r5, #15
	asrs	r4, r4, r5
	lsls	r4, r4, #31
	bpl	.L47
	ldr	r4, [r0]
	strh	r1, [r0, #56]	@ movhi
	orr	r3, r3, r4, lsl #8
	str	r3, [r0]
	ldrb	r3, [r0, #58]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #4
	strb	r3, [r0, #58]
	bne	.L36
	cmp	r2, r7
	bls	.L47
	b	.L57
.L45:
	cmp	r4, #3
	bne	.L36
	cmp	r3, #2
	bne	.L47
	cmp	r6, #4
	beq	.L48
	strh	r1, [r0, #56]	@ movhi
	strb	r4, [r0, #60]
	b	.L36
.L48:
	mov	r0, r5
	b	.L42
.L59:
	.align	2
.L58:
	.word	-27031
	.size	protocol_metakom_decoder_feed, .-protocol_metakom_decoder_feed
	.global	ibutton_protocol_misc_metakom
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Metakom\000"
	.section	.rodata.ibutton_protocol_misc_metakom,"a"
	.align	2
	.type	ibutton_protocol_misc_metakom, %object
	.size	ibutton_protocol_misc_metakom, 64
ibutton_protocol_misc_metakom:
	.word	4
	.word	.LC2
	.word	.LC2
	.space	8
	.word	protocol_metakom_alloc
	.word	protocol_metakom_free
	.word	protocol_metakom_get_data
	.word	protocol_metakom_decoder_start
	.word	protocol_metakom_decoder_feed
	.word	protocol_metakom_encoder_start
	.word	protocol_metakom_encoder_yield
	.word	protocol_metakom_render_uid
	.space	4
	.word	protocol_metakom_render_brief_data
	.space	4
