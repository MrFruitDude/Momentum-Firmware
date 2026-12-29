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
	.set	protocol_cyfral_get_data, folded_lib_ibutton_ibutton_worker_modes_c_ibutton_worker_mode_emulate_tick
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
	.section	.text.protocol_cyfral_decoder_feed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_cyfral_decoder_feed, %function
protocol_cyfral_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	cbz	r3, .L39
	cmp	r3, #1
	bne	.L40
	cbz	r1, .L43
	ldr	r3, [r0, #8]
	ldr	r1, [r0, #16]
	add	r3, r3, r2
	cmp	r3, r1
	mov	r1, #0
	str	r3, [r0, #8]
	strb	r1, [r0, #5]
	bls	.L42
.L43:
	bl	protocol_cyfral_decoder_start
	b	.L40
.L42:
	cmp	r2, r3, lsr #1
	ldrb	r1, [r0, #12]	@ zero_extendqisi2
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	ite	cs
	movcs	r2, #1
	movcc	r2, #0
	orr	r2, r2, r1, lsl #1
	sxtb	r3, r2
	and	r2, r2, #15
	strb	r2, [r0, #12]
	cbnz	r4, .L61
	cmp	r2, #1
	bne	.L40
	strb	r4, [r0, #12]
	strb	r2, [r0, #4]
	b	.L40
.L39:
	cmp	r1, #0
	bne	.L43
	movs	r3, #1
	str	r2, [r0, #8]
	strb	r3, [r0, #5]
.L40:
	movs	r3, #0
.L46:
	mov	r0, r3
	pop	{r4, pc}
.L61:
	ldrb	r1, [r0, #15]	@ zero_extendqisi2
	adds	r1, r1, #1
	uxtb	r1, r1
	cmp	r1, #3
	strb	r1, [r0, #15]
	bls	.L40
	cmp	r4, #1
	bne	.L49
	mvns	r3, r3
	ands	r3, r3, #15
	beq	.L50
	subs	r2, r3, #1
	tst	r2, r3
	bne	.L50
	rbit	r3, r3
	ldrh	r2, [r0]
	clz	r3, r3
	rsb	r3, r3, #3
	orr	r3, r3, r2, lsl #2
	strh	r3, [r0]	@ movhi
.L51:
	movs	r3, #0
	strb	r3, [r0, #12]
	strb	r3, [r0, #15]
	ldrb	r3, [r0, #14]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #8
	strb	r3, [r0, #14]
	bne	.L40
	movs	r3, #2
	strb	r3, [r0, #4]
	b	.L40
.L50:
	movs	r3, #0
	strb	r3, [r0, #13]
	b	.L51
.L49:
	cmp	r1, #4
	bne	.L43
	cmp	r2, #1
	bne	.L43
	ldrb	r3, [r0, #13]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L43
	b	.L46
	.size	protocol_cyfral_decoder_feed, .-protocol_cyfral_decoder_feed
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
@ The same code is also used as:
	.global	folded_lib_ibutton_protocols_misc_protocol_cyfral_c_protocol_cyfral_free
	.thumb_set	folded_lib_ibutton_protocols_misc_protocol_cyfral_c_protocol_cyfral_free, protocol_cyfral_free
