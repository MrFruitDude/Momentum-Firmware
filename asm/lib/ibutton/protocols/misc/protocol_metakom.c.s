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
	.section	.text.protocol_metakom_get_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_get_data, %function
protocol_metakom_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	protocol_metakom_get_data, .-protocol_metakom_get_data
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
	.section	.text.protocol_metakom_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_free, %function
protocol_metakom_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_metakom_free, .-protocol_metakom_free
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
	.section	.text.metakom_process_bit.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	metakom_process_bit.constprop.0, %function
metakom_process_bit.constprop.0:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r4, [r0, #55]	@ zero_extendqisi2
	cbz	r4, .L35
	cmp	r4, #1
	bne	.L36
	cbnz	r1, .L36
	ldr	r5, [sp, #16]
	ldr	r6, [r0, #4]
	str	r6, [r5]
	str	r2, [r3]
	strb	r1, [r0, #55]
	mov	r0, r4
.L37:
	pop	{r4, r5, r6, pc}
.L35:
	cbnz	r1, .L38
.L36:
	movs	r0, #0
	b	.L37
.L38:
	movs	r3, #1
	str	r2, [r0, #4]
	strb	r3, [r0, #55]
	b	.L36
	.size	metakom_process_bit.constprop.0, .-metakom_process_bit.constprop.0
	.section	.text.protocol_metakom_decoder_feed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_metakom_decoder_feed, %function
protocol_metakom_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	movs	r3, #0
	sub	sp, sp, #20
	strd	r3, r3, [sp, #8]
	ldrb	r3, [r4, #60]	@ zero_extendqisi2
	adds	r0, r0, #4
	cmp	r3, #4
	bhi	.L40
	tbb	[pc, r3]
.L42:
	.byte	(.L46-.L42)/2
	.byte	(.L45-.L42)/2
	.byte	(.L44-.L42)/2
	.byte	(.L43-.L42)/2
	.byte	(.L41-.L42)/2
	.p2align 1
.L46:
	add	r3, sp, #12
	str	r3, [sp]
	add	r3, sp, #8
	bl	metakom_process_bit.constprop.0
	cbz	r0, .L40
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	ldrd	r2, r0, [sp, #8]
	add	r1, r4, r3, lsl #2
	adds	r3, r3, #1
	uxtb	r3, r3
	add	r2, r2, r0
	cmp	r3, #10
	str	r2, [r1, #16]
	strb	r3, [r4, #12]
	bne	.L40
	ldr	r3, [r4, #4]
	add	r2, r4, #12
	add	r1, r4, #52
.L49:
	ldr	r0, [r2, #4]!
	cmp	r2, r1
	add	r3, r3, r0
	bne	.L49
	movs	r2, #10
	udiv	r3, r3, r2
	str	r3, [r4, #4]
	movs	r3, #1
.L82:
	strb	r3, [r4, #60]
.L40:
	movs	r0, #0
.L50:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L45:
	add	r3, sp, #12
	str	r3, [sp]
	add	r3, sp, #8
	bl	metakom_process_bit.constprop.0
	cmp	r0, #0
	beq	.L40
	ldrb	r3, [r4, #57]	@ zero_extendqisi2
	ldr	r1, [r4, #4]
	ldr	r2, [sp, #8]
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r1, r2
	strb	r3, [r4, #57]
	bcs	.L51
	movs	r3, #0
	strb	r3, [r4, #57]
	movs	r3, #2
	b	.L82
.L51:
	cmp	r3, #40
	bls	.L40
.L54:
	mov	r0, r4
	bl	protocol_metakom_decoder_start
	b	.L40
.L44:
	add	r3, sp, #12
	str	r3, [sp]
	add	r3, sp, #8
	bl	metakom_process_bit.constprop.0
	cmp	r0, #0
	beq	.L40
	ldr	r2, [sp, #12]
	ldr	r1, [r4, #4]
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cmp	r2, r1, lsr #1
	ldrb	r2, [r4, #57]	@ zero_extendqisi2
	lsl	r3, r3, #1
	add	r2, r2, #1
	it	cs
	orrcs	r3, r3, #1
	uxtb	r2, r2
	uxtb	r3, r3
	cmp	r2, #3
	strb	r3, [r4, #56]
	strb	r2, [r4, #57]
	bne	.L40
	cmp	r3, #2
	bne	.L54
	movs	r3, #0
	strh	r3, [r4, #56]	@ movhi
	strb	r2, [r4, #60]
	b	.L40
.L43:
	add	r3, sp, #12
	str	r3, [sp]
	add	r3, sp, #8
	bl	metakom_process_bit.constprop.0
	cmp	r0, #0
	beq	.L40
	ldr	r2, [sp, #12]
	ldr	r1, [r4, #4]
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cmp	r2, r1, lsr #1
	ldrb	r2, [r4, #57]	@ zero_extendqisi2
	lsl	r3, r3, #1
	add	r2, r2, #1
	it	cs
	orrcs	r3, r3, #1
	uxtb	r2, r2
	uxtb	r3, r3
	cmp	r2, #8
	strb	r3, [r4, #56]
	strb	r2, [r4, #57]
	bne	.L40
	movs	r0, #0
	mov	r2, r0
.L58:
	asr	r5, r3, r0
	lsls	r5, r5, #31
	it	mi
	addmi	r2, r2, #1
	add	r0, r0, #1
	it	mi
	uxtbmi	r2, r2
	cmp	r0, #8
	bne	.L58
	lsls	r2, r2, #31
	bmi	.L54
	ldr	r2, [r4]
	orr	r3, r3, r2, lsl #8
	str	r3, [r4]
	ldrb	r3, [r4, #58]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	movs	r2, #0
	cmp	r3, #4
	strb	r3, [r4, #58]
	strh	r2, [r4, #56]	@ movhi
	bne	.L40
	ldr	r2, [sp, #8]
	cmp	r1, r2
	bcc	.L82
	b	.L54
.L41:
	add	r3, sp, #12
	str	r3, [sp]
	add	r3, sp, #8
	bl	metakom_process_bit.constprop.0
	cmp	r0, #0
	beq	.L40
	ldr	r2, [sp, #12]
	ldr	r1, [r4, #4]
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cmp	r2, r1, lsr #1
	ldrb	r2, [r4, #57]	@ zero_extendqisi2
	lsl	r3, r3, #1
	add	r2, r2, #1
	it	cs
	orrcs	r3, r3, #1
	uxtb	r2, r2
	uxtb	r3, r3
	cmp	r2, #3
	strb	r3, [r4, #56]
	strb	r2, [r4, #57]
	bne	.L40
	cmp	r3, #2
	beq	.L50
	b	.L54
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
