@ Main firmware build of lib/toolbox/protocols/protocol_dict.c
@ hand-written: protocol_dict_decoders_feed protocol_dict_decoders_feed_by_feature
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
	.file	"protocol_dict.c"
	.text
	.section	.text.protocol_dict_alloc,"ax",%progbits
	.align	1
	.global	protocol_dict_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_alloc, %function
protocol_dict_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima12:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	adds	r0, r1, #2
	lsls	r0, r0, #2
	bl	malloc
	str	r6, [r0]
	mov	r6, r0
	mov	r4, r0
	str	r5, [r6, #4]!
	movs	r5, #0
.L3:
	ldr	r3, [r4, #4]
	cmp	r3, r5
	bhi	.L4
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L4:
	ldr	r3, [r4]
	ldr	r3, [r3, r5, lsl #2]
	ldr	r3, [r3, #20]
	blx	r3
	adds	r5, r5, #1
	str	r0, [r6, #4]!
	b	.L3
	.size	protocol_dict_alloc, .-protocol_dict_alloc
	.section	.text.protocol_dict_free,"ax",%progbits
	.align	1
	.global	protocol_dict_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_free, %function
protocol_dict_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbz	r0, .L6
	adds	r6, r0, #4
	movs	r5, #0
.L7:
	ldr	r3, [r4, #4]
	cmp	r3, r5
	bhi	.L8
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
.L6:
	mov	ip, #2
	.syntax unified
	sukima74:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldr	r3, [r4]
	ldr	r0, [r6, #4]!
	ldr	r3, [r3, r5, lsl #2]
	ldr	r3, [r3, #24]
	blx	r3
	adds	r5, r5, #1
	b	.L7
	.size	protocol_dict_free, .-protocol_dict_free
	.section	.text.protocol_dict_set_data,"ax",%progbits
	.align	1
	.global	protocol_dict_set_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_set_data, %function
protocol_dict_set_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r3
	ldr	r3, [r0, #4]
	cmp	r3, r1
	mov	r5, r0
	mov	r4, r1
	mov	r6, r2
	bhi	.L10
.L14:
	mov	ip, #2
	.syntax unified
	sukima103:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldr	r3, [r3, #28]
	cmp	r3, #0
	beq	.L14
	adds	r2, r1, #2
	ldr	r0, [r0, r2, lsl #2]
	blx	r3
	ldr	r3, [r5]
	ldr	r3, [r3, r4, lsl #2]
	ldr	r2, [r3]
	cmp	r2, r7
	bhi	.L14
	mov	r1, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	memcpy
	.size	protocol_dict_set_data, .-protocol_dict_set_data
	.section	.text.protocol_dict_get_data,"ax",%progbits
	.align	1
	.global	protocol_dict_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_data, %function
protocol_dict_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r3
	ldr	r3, [r0, #4]
	cmp	r3, r1
	mov	r5, r0
	mov	r4, r1
	mov	r6, r2
	bhi	.L16
.L20:
	mov	ip, #2
	.syntax unified
	sukima144:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldr	r3, [r3, #28]
	cmp	r3, #0
	beq	.L20
	adds	r2, r1, #2
	ldr	r0, [r0, r2, lsl #2]
	blx	r3
	ldr	r3, [r5]
	ldr	r3, [r3, r4, lsl #2]
	ldr	r2, [r3]
	cmp	r2, r7
	mov	r1, r0
	bhi	.L20
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	memcpy
	.size	protocol_dict_get_data, .-protocol_dict_get_data
	.section	.text.protocol_dict_get_data_size,"ax",%progbits
	.align	1
	.global	protocol_dict_get_data_size
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_data_size, %function
protocol_dict_get_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bhi	.L22
	mov	ip, #2
	.syntax unified
	sukima181:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldr	r0, [r3]
	pop	{r3, pc}
	.size	protocol_dict_get_data_size, .-protocol_dict_get_data_size
	.section	.text.protocol_dict_get_max_data_size,"ax",%progbits
	.align	1
	.global	protocol_dict_get_max_data_size
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_max_data_size, %function
protocol_dict_get_max_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	cbz	r0, .L24
	movs	r3, #0
	ldr	r1, [r0, #4]
	mov	r0, r3
.L25:
	cmp	r1, r3
	bne	.L26
	pop	{r4, pc}
.L24:
	mov	ip, #2
	.syntax unified
	sukima219:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldr	r4, [r2]
	ldr	r4, [r4, r3, lsl #2]
	ldr	r4, [r4]
	cmp	r0, r4
	it	cc
	movcc	r0, r4
	adds	r3, r3, #1
	b	.L25
	.size	protocol_dict_get_max_data_size, .-protocol_dict_get_max_data_size
	.section	.text.protocol_dict_get_name,"ax",%progbits
	.align	1
	.global	protocol_dict_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_name, %function
protocol_dict_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bhi	.L28
	mov	ip, #2
	.syntax unified
	sukima243:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldr	r0, [r3, #4]
	pop	{r3, pc}
	.size	protocol_dict_get_name, .-protocol_dict_get_name
	.section	.text.protocol_dict_get_manufacturer,"ax",%progbits
	.align	1
	.global	protocol_dict_get_manufacturer
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_manufacturer, %function
protocol_dict_get_manufacturer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bhi	.L30
	mov	ip, #2
	.syntax unified
	sukima267:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldr	r0, [r3, #8]
	pop	{r3, pc}
	.size	protocol_dict_get_manufacturer, .-protocol_dict_get_manufacturer
	.section	.text.protocol_dict_decoders_start,"ax",%progbits
	.align	1
	.global	protocol_dict_decoders_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_decoders_start, %function
protocol_dict_decoders_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L35
	mov	ip, #2
	.syntax unified
	sukima291:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	ldr	r3, [r4]
	ldr	r3, [r3, r5, lsl #2]
	ldr	r3, [r3, #32]
	cbz	r3, .L33
	ldr	r0, [r6, r5, lsl #2]
	blx	r3
.L33:
	adds	r5, r5, #1
.L32:
	ldr	r3, [r4, #4]
	cmp	r3, r5
	bhi	.L34
	pop	{r4, r5, r6, pc}
.L35:
	movs	r5, #0
	add	r6, r0, #8
	b	.L32
	.size	protocol_dict_decoders_start, .-protocol_dict_decoders_start
	.section	.text.protocol_dict_get_features,"ax",%progbits
	.align	1
	.global	protocol_dict_get_features
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_features, %function
protocol_dict_get_features:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bhi	.L40
	mov	ip, #2
	.syntax unified
	sukima333:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldr	r0, [r3, #12]
	pop	{r3, pc}
	.size	protocol_dict_get_features, .-protocol_dict_get_features
@ ProtocolId protocol_dict_decoders_feed(ProtocolDict* dict, bool level, uint32_t duration)
@
@ Calls feed of every protocol. All of them get the pulse, the
@ result is the first one that has decoded something.
@ ProtocolDict: 0 base (list of protocols), 4 count, 8 data      ProtocolBase: 12 features, 36 feed
@
@ r4 next in base     r5 next in data     r6 how many are left     r7 result, PROTOCOL_NO = -1
@ r8 level            r9 duration         r10 count
	.section	.text.protocol_dict_decoders_feed,"ax",%progbits
	.align	3
	.global	protocol_dict_decoders_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_decoders_feed, %function
protocol_dict_decoders_feed:
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	cbz	r0, 5f
	mov	r8, r1
	mov	r9, r2
	ldr	r4, [r0]
	ldr	r6, [r0, #4]
	add	r5, r0, #8
	mov	r7, #-1
	mov	r10, r6
	cbz	r6, 4f
	.align	3
1:	ldr	r3, [r4], #4
	ldr	r0, [r5], #4
	ldr	r3, [r3, #36]
	cbz	r3, 2f
	mov	r1, r8
	mov	r2, r9
	blx	r3
	cbnz	r0, 3f
2:	subs	r6, r6, #1
	bne	1b
4:	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}

3:	cmp	r7, #-1
	it	eq
	subeq	r7, r10, r6
	b	2b

5:	mov	ip, #2
	bl	__furi_crash_implementation
	.size	protocol_dict_decoders_feed, .-protocol_dict_decoders_feed
@ ProtocolId protocol_dict_decoders_feed_by_feature(ProtocolDict* dict, uint32_t feature, bool level, uint32_t duration)
@
@ Calls feed of every protocol with this feature. All of them get the pulse, the
@ result is the first one that has decoded something.
@ ProtocolDict: 0 base (list of protocols), 4 count, 8 data      ProtocolBase: 12 features, 36 feed
@
@ r4 next in base     r5 next in data     r6 how many are left     r7 result, PROTOCOL_NO = -1
@ r8 level            r9 duration         r10 count               r11 feature
	.section	.text.protocol_dict_decoders_feed_by_feature,"ax",%progbits
	.align	3
	.global	protocol_dict_decoders_feed_by_feature
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_decoders_feed_by_feature, %function
protocol_dict_decoders_feed_by_feature:
	push	{r4, r5, r6, r7, r8, r9, r10, r11, r12, lr}
	cbz	r0, 5f
	mov	r8, r2
	mov	r9, r3
	mov	r11, r1
	ldr	r4, [r0]
	ldr	r6, [r0, #4]
	add	r5, r0, #8
	mov	r7, #-1
	mov	r10, r6
	cbz	r6, 4f
	.align	3
1:	ldr	r3, [r4], #4
	ldr	r0, [r5], #4
	ldr	r1, [r3, #12]
	ldr	r3, [r3, #36]
	tst	r1, r11
	beq	2f
	cbz	r3, 2f
	mov	r1, r8
	mov	r2, r9
	blx	r3
	cbnz	r0, 3f
2:	subs	r6, r6, #1
	bne	1b
4:	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, r12, pc}

3:	cmp	r7, #-1
	it	eq
	subeq	r7, r10, r6
	b	2b

5:	mov	ip, #2
	bl	__furi_crash_implementation
	.size	protocol_dict_decoders_feed_by_feature, .-protocol_dict_decoders_feed_by_feature
	.section	.text.protocol_dict_decoders_feed_by_id,"ax",%progbits
	.align	1
	.global	protocol_dict_decoders_feed_by_id
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_decoders_feed_by_id, %function
protocol_dict_decoders_feed_by_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r1, r2
	mov	r2, r3
	ldr	r3, [r0, #4]
	cmp	r3, r4
	bhi	.L65
	mov	ip, #2
	.syntax unified
	sukima478:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	ldr	r3, [r0]
	ldr	r3, [r3, r4, lsl #2]
	ldr	r3, [r3, #36]
	cbnz	r3, .L66
.L68:
	mov	r0, #-1
.L64:
	pop	{r3, r4, r5, pc}
.L66:
	adds	r5, r4, #2
	ldr	r0, [r0, r5, lsl #2]
	blx	r3
	cmp	r0, #0
	beq	.L68
	mov	r0, r4
	b	.L64
	.size	protocol_dict_decoders_feed_by_id, .-protocol_dict_decoders_feed_by_id
	.section	.text.protocol_dict_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_dict_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_encoder_start, %function
protocol_dict_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #4]
	cmp	r3, r1
	push	{r4, lr}
	bhi	.L73
	mov	ip, #2
	.syntax unified
	sukima520:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldr	r3, [r3, #40]
	cbz	r3, .L74
	adds	r1, r1, #2
	pop	{r4, lr}
	ldr	r0, [r0, r1, lsl #2]
	bx	r3
.L74:
	mov	r0, r3
	pop	{r4, pc}
	.size	protocol_dict_encoder_start, .-protocol_dict_encoder_start
	.section	.text.protocol_dict_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_dict_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_encoder_yield, %function
protocol_dict_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #4]
	cmp	r3, r1
	push	{r4, lr}
	bhi	.L76
	mov	ip, #2
	.syntax unified
	sukima555:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L76:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldr	r3, [r3, #44]
	cbz	r3, .L77
	adds	r1, r1, #2
	pop	{r4, lr}
	ldr	r0, [r0, r1, lsl #2]
	bx	r3
.L77:
	lsls	r0, r3, #30
	pop	{r4, pc}
	.size	protocol_dict_encoder_yield, .-protocol_dict_encoder_yield
	.section	.text.protocol_dict_render_uid,"ax",%progbits
	.align	1
	.global	protocol_dict_render_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_render_uid, %function
protocol_dict_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #4]
	cmp	r3, r2
	push	{r4, lr}
	bhi	.L79
	mov	ip, #2
	.syntax unified
	sukima592:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L79:
	ldr	r3, [r0]
	ldr	r3, [r3, r2, lsl #2]
	ldr	r3, [r3, #48]
	cbz	r3, .L78
	adds	r2, r2, #2
	pop	{r4, lr}
	ldr	r0, [r0, r2, lsl #2]
	bx	r3	@ indirect register sibling call
.L78:
	pop	{r4, pc}
	.size	protocol_dict_render_uid, .-protocol_dict_render_uid
	.section	.text.protocol_dict_render_data,"ax",%progbits
	.align	1
	.global	protocol_dict_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_render_data, %function
protocol_dict_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #4]
	cmp	r3, r2
	push	{r4, lr}
	bhi	.L82
	mov	ip, #2
	.syntax unified
	sukima625:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	ldr	r3, [r0]
	ldr	r3, [r3, r2, lsl #2]
	ldr	r3, [r3, #52]
	cbz	r3, .L81
	adds	r2, r2, #2
	pop	{r4, lr}
	ldr	r0, [r0, r2, lsl #2]
	bx	r3	@ indirect register sibling call
.L81:
	pop	{r4, pc}
	.size	protocol_dict_render_data, .-protocol_dict_render_data
	.section	.text.protocol_dict_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_dict_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_render_brief_data, %function
protocol_dict_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #4]
	cmp	r3, r2
	push	{r4, lr}
	bhi	.L85
	mov	ip, #2
	.syntax unified
	sukima658:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L85:
	ldr	r3, [r0]
	ldr	r3, [r3, r2, lsl #2]
	ldr	r3, [r3, #56]
	cbz	r3, .L84
	adds	r2, r2, #2
	pop	{r4, lr}
	ldr	r0, [r0, r2, lsl #2]
	bx	r3	@ indirect register sibling call
.L84:
	pop	{r4, pc}
	.size	protocol_dict_render_brief_data, .-protocol_dict_render_brief_data
	.section	.text.protocol_dict_get_validate_count,"ax",%progbits
	.align	1
	.global	protocol_dict_get_validate_count
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_validate_count, %function
protocol_dict_get_validate_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bhi	.L88
	mov	ip, #2
	.syntax unified
	sukima691:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	ldr	r3, [r0]
	ldr	r3, [r3, r1, lsl #2]
	ldrb	r0, [r3, #16]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	protocol_dict_get_validate_count, .-protocol_dict_get_validate_count
	.section	.text.protocol_dict_get_protocol_by_name,"ax",%progbits
	.align	1
	.global	protocol_dict_get_protocol_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_protocol_by_name, %function
protocol_dict_get_protocol_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r5, r0
	cbnz	r0, .L90
.L91:
	mov	ip, #2
	.syntax unified
	sukima717:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	cmp	r1, #0
	beq	.L91
	ldr	r7, [r0, #4]
	movs	r4, #0
.L92:
	cmp	r7, r4
	bne	.L95
	mov	r0, #-1
	b	.L89
.L95:
	mov	r1, r4
	mov	r0, r5
	bl	protocol_dict_get_name
	mov	r1, r0
	mov	r0, r6
	bl	strcmp
	cbnz	r0, .L93
	mov	r0, r4
.L89:
	pop	{r3, r4, r5, r6, r7, pc}
.L93:
	adds	r4, r4, #1
	b	.L92
	.size	protocol_dict_get_protocol_by_name, .-protocol_dict_get_protocol_by_name
	.section	.text.protocol_dict_get_write_data,"ax",%progbits
	.align	1
	.global	protocol_dict_get_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_get_write_data, %function
protocol_dict_get_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r1
	mov	r1, r2
	ldr	r2, [r0, #4]
	cmp	r2, r3
	push	{r4, lr}
	bhi	.L97
.L99:
	mov	ip, #2
	.syntax unified
	sukima774:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L97:
	ldr	r2, [r0]
	ldr	r2, [r2, r3, lsl #2]
	ldr	r2, [r2, #60]
	cmp	r2, #0
	beq	.L99
	adds	r3, r3, #2
	pop	{r4, lr}
	ldr	r0, [r0, r3, lsl #2]
	bx	r2
	.size	protocol_dict_get_write_data, .-protocol_dict_get_write_data
