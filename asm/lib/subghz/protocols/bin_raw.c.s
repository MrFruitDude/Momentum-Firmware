@ Main firmware build of lib/subghz/protocols/bin_raw.c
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
	.file	"bin_raw.c"
	.text
	.section	.text.subghz_protocol_bin_raw_get_full_byte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_bin_raw_get_full_byte, %function
subghz_protocol_bin_raw_get_full_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	lsls	r3, r3, #29
	lsr	r0, r0, #3
	it	ne
	addne	r0, r0, #1
	bx	lr
	.size	subghz_protocol_bin_raw_get_full_byte, .-subghz_protocol_bin_raw_get_full_byte
	.section	.text.subghz_protocol_encoder_bin_raw_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bin_raw_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bin_raw_stop, %function
subghz_protocol_encoder_bin_raw_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_bin_raw_stop, .-subghz_protocol_encoder_bin_raw_stop
	.section	.text.subghz_protocol_encoder_bin_raw_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bin_raw_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bin_raw_yield, %function
subghz_protocol_encoder_bin_raw_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	cbz	r1, .L8
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbnz	r3, .L9
.L8:
	movs	r3, #0
	strb	r3, [r0, #4]
	mov	r0, r3
	bfi	r0, r3, #30, #2
.L10:
	pop	{r4, pc}
.L9:
	ldr	r2, [r0, #12]
	ldr	r3, [r0, #20]
	ldr	r4, [r0, #16]
	ldr	r3, [r3, r2, lsl #2]
	adds	r2, r2, #1
	cmp	r2, r4
	str	r2, [r0, #12]
	bne	.L11
	ldr	r2, .L16
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	cbnz	r2, .L12
	subs	r1, r1, #1
	str	r1, [r0, #8]
.L12:
	movs	r2, #0
	str	r2, [r0, #12]
.L11:
	mov	r0, r3
	b	.L10
.L17:
	.align	2
.L16:
	.word	subghz_block_generic_global
	.size	subghz_protocol_encoder_bin_raw_yield, .-subghz_protocol_encoder_bin_raw_yield
	.section	.text.subghz_protocol_decoder_bin_raw_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_reset, %function
subghz_protocol_decoder_bin_raw_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #3
	str	r3, [r0, #16]
	movs	r3, #0
	str	r3, [r0, #176]
	bx	lr
	.size	subghz_protocol_decoder_bin_raw_reset, .-subghz_protocol_decoder_bin_raw_reset
	.section	.text.subghz_protocol_decoder_bin_raw_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_get_hash_data, %function
subghz_protocol_decoder_bin_raw_get_hash_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r1, r0
	ldr	r4, [r0, #92]
	ldrh	r0, [r0, #98]
	movs	r2, #0
	str	r2, [sp, #4]
	bl	subghz_protocol_bin_raw_get_full_byte
	ldrh	r3, [r1, #96]
	adds	r1, r4, r3
	mov	r3, r2
.L20:
	cmp	r3, r0
	bcc	.L21
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L21:
	and	r2, r3, #3
	adds	r2, r2, #8
	add	r2, sp, r2
	ldrb	r4, [r1], #1	@ zero_extendqisi2
	ldrb	r5, [r2, #-4]	@ zero_extendqisi2
	eors	r4, r4, r5
	strb	r4, [r2, #-4]
	adds	r3, r3, #1
	b	.L20
	.size	subghz_protocol_decoder_bin_raw_get_hash_data, .-subghz_protocol_decoder_bin_raw_get_hash_data
	.section	.rodata.subghz_protocol_encoder_bin_raw_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"BinRAW\000"
	.section	.text.subghz_protocol_encoder_bin_raw_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bin_raw_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bin_raw_alloc, %function
subghz_protocol_encoder_bin_raw_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #160
	bl	malloc
	ldr	r3, .L23
	str	r3, [r0]
	ldr	r3, .L23+4
	str	r3, [r0, #24]
	mov	r5, #2560
	movs	r3, #3
	mov	r4, r0
	str	r3, [r0, #8]
	str	r5, [r0, #16]
	mov	r0, #10240
	bl	malloc
	str	r0, [r4, #20]
	mov	r0, r5
	bl	malloc
	movs	r2, #80
	str	r0, [r4, #72]
	movs	r1, #0
	add	r0, r4, #76
	bl	memset
	movs	r3, #0
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L24:
	.align	2
.L23:
	.word	subghz_protocol_bin_raw
	.word	.LC0
	.size	subghz_protocol_encoder_bin_raw_alloc, .-subghz_protocol_encoder_bin_raw_alloc
	.section	.text.subghz_protocol_decoder_bin_raw_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_alloc, %function
subghz_protocol_decoder_bin_raw_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #192
	bl	malloc
	ldr	r3, .L26
	str	r3, [r0]
	movs	r5, #0
	ldr	r3, .L26+4
	str	r3, [r0, #40]
	mov	r4, r0
	str	r5, [r0, #176]
	mov	r0, #8192
	bl	malloc
	str	r0, [r4, #88]
	mov	r0, #2048
	bl	malloc
	movs	r2, #80
	str	r0, [r4, #92]
	mov	r1, r5
	add	r0, r4, #96
	bl	memset
	ldr	r3, .L26+8
	str	r3, [r4, #184]	@ float
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L27:
	.align	2
.L26:
	.word	subghz_protocol_bin_raw
	.word	.LC0
	.word	-1029046272
	.size	subghz_protocol_decoder_bin_raw_alloc, .-subghz_protocol_decoder_bin_raw_alloc
	.section	.text.subghz_protocol_encoder_bin_raw_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bin_raw_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bin_raw_free, %function
subghz_protocol_encoder_bin_raw_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	ldr	r0, [r4, #72]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_bin_raw_free, .-subghz_protocol_encoder_bin_raw_free
	.section	.text.subghz_protocol_decoder_bin_raw_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_free, %function
subghz_protocol_decoder_bin_raw_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #88]
	bl	free
	ldr	r0, [r4, #92]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_decoder_bin_raw_free, .-subghz_protocol_decoder_bin_raw_free
	.section	.rodata.subghz_protocol_decoder_bin_raw_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Rewind error\000"
.LC2:
	.ascii	"SubGhzProtocolBinRaw\000"
.LC3:
	.ascii	"Bit\000"
.LC4:
	.ascii	"Missing Bit\000"
.LC5:
	.ascii	"TE\000"
.LC6:
	.ascii	"Missing TE\000"
.LC7:
	.ascii	"Markup overflow\000"
.LC8:
	.ascii	"Receive buffer overflow\000"
.LC9:
	.ascii	"Data_RAW\000"
.LC10:
	.ascii	"Missing Data_RAW\000"
.LC11:
	.ascii	"Bit_RAW\000"
	.section	.text.subghz_protocol_decoder_bin_raw_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_deserialize, %function
subghz_protocol_decoder_bin_raw_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	movs	r4, #0
	mov	r0, r1
	mov	r6, r1
	str	r4, [sp, #4]
	bl	flipper_format_rewind
	cbnz	r0, .L31
	movs	r0, #2
	ldr	r2, .L42
	ldr	r1, .L42+4
	bl	furi_log_print_format
	mvn	r0, #9
.L30:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L31:
	ldr	r1, .L42+8
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L33
	movs	r0, #2
	ldr	r2, .L42+12
	ldr	r1, .L42+4
	bl	furi_log_print_format
	mvn	r0, #6
	b	.L30
.L33:
	ldr	r3, [sp, #4]
	strh	r3, [r5, #68]	@ movhi
	ldr	r1, .L42+16
	movs	r3, #1
	add	r2, r5, #180
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L34
	movs	r0, #2
	ldr	r2, .L42+20
	ldr	r1, .L42+4
	bl	furi_log_print_format
	mvn	r0, #8
	b	.L30
.L34:
	movs	r2, #80
	mov	r1, r4
	add	r0, r5, #96
	str	r4, [sp, #4]
	bl	memset
	ldr	r10, .L42+36
	ldr	fp, .L42+40
	mov	r8, r5
	mov	r7, r4
.L35:
	movs	r3, #1
	add	r2, sp, #4
	mov	r1, r10
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L38
	cmp	r4, #20
	bne	.L36
	ldr	r2, .L42+24
.L41:
	ldr	r1, .L42+4
	movs	r0, #2
	bl	furi_log_print_format
.L38:
	movs	r0, #0
	b	.L30
.L36:
	ldrh	r2, [sp, #4]
	mov	r0, r2
	bl	subghz_protocol_bin_raw_get_full_byte
	add	r9, r7, r0
	uxth	r9, r9
	cmp	r9, #512
	mov	r3, r0
	bls	.L37
	ldr	r2, .L42+28
	b	.L41
.L37:
	strh	r2, [r8, #98]	@ movhi
	ldr	r2, [r5, #92]
	strh	r7, [r8, #96]	@ movhi
	add	r2, r2, r7
	mov	r1, fp
	mov	r0, r6
	bl	flipper_format_read_hex
	add	r8, r8, #4
	adds	r3, r4, #1
	cbnz	r0, .L40
	add	r4, r5, r4, lsl #2
	ldr	r2, .L42+32
	strh	r0, [r4, #98]	@ movhi
	b	.L41
.L40:
	mov	r4, r3
	mov	r7, r9
	b	.L35
.L43:
	.align	2
.L42:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC10
	.word	.LC11
	.word	.LC9
	.size	subghz_protocol_decoder_bin_raw_deserialize, .-subghz_protocol_decoder_bin_raw_deserialize
	.section	.rodata.subghz_protocol_encoder_bin_raw_deserialize.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_bin_raw_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bin_raw_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bin_raw_deserialize, %function
subghz_protocol_encoder_bin_raw_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r4, r0
	movs	r5, #0
	mov	r0, r1
	mov	r6, r1
	str	r5, [sp, #12]
	bl	flipper_format_rewind
	cbnz	r0, .L45
.L54:
	movs	r0, #2
	ldr	r2, .L65
	ldr	r1, .L65+4
	bl	furi_log_print_format
	mvn	r0, #9
.L44:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L45:
	ldr	r1, .L65+8
	movs	r3, #1
	add	r2, sp, #12
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L47
	movs	r0, #2
	ldr	r2, .L65+12
	ldr	r1, .L65+4
	bl	furi_log_print_format
	mvn	r0, #6
	b	.L44
.L47:
	ldr	r3, [sp, #12]
	strh	r3, [r4, #52]	@ movhi
	ldr	r1, .L65+16
	movs	r3, #1
	add	r2, r4, #156
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L48
	movs	r0, #2
	ldr	r2, .L65+20
	ldr	r1, .L65+4
	bl	furi_log_print_format
	mvn	r0, #8
	b	.L44
.L48:
	movs	r2, #80
	mov	r1, r5
	add	r0, r4, #76
	str	r5, [sp, #12]
	bl	memset
	ldr	fp, .L65+44
	mov	r7, r4
	mov	r9, r4
	mov	r8, r5
.L49:
	ldr	r1, .L65+24
	movs	r3, #1
	add	r2, sp, #12
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L51
	cmp	r5, #20
	bne	.L50
	ldr	r2, .L65+28
.L64:
	ldr	r1, .L65+4
	movs	r0, #2
	bl	furi_log_print_format
.L51:
	mov	r0, r6
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L54
	ldr	r1, .L65+32
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	add	r8, r4, #80
	movs	r5, #0
.L55:
	ldrh	r2, [r7, #78]
	cbz	r2, .L58
	mov	r0, r2
	bl	subghz_protocol_bin_raw_get_full_byte
	ldrh	r9, [r7, #76]
	rsb	r2, r2, r0, lsl #3
	rsb	r9, r5, r9, lsl #3
	uxtb	r6, r2
	uxth	r9, r9
.L56:
	ldrh	r0, [r7, #78]
	bl	subghz_protocol_bin_raw_get_full_byte
	ldrh	r3, [r7, #76]
	mov	r2, r0
	add	r1, r5, r9
	add	r3, r3, r2
	uxth	r1, r1
	rsb	r3, r6, r3, lsl #3
	cmp	r1, r3
	ldr	r0, [r4, #72]
	mov	r10, r5
	blt	.L57
	adds	r7, r7, #4
	cmp	r7, r8
	bne	.L55
.L58:
	movs	r6, #0
	str	r6, [sp, #4]
	ldr	r3, [r4, #156]
	str	r3, [sp]
	ldrd	r3, r2, [r4, #16]
	ldr	r0, [r4, #72]
	mov	r1, r5
	bl	subghz_protocol_blocks_get_upload_from_bit_array
	movs	r3, #1
	str	r0, [r4, #16]
	strb	r3, [r4, #4]
	mov	r0, r6
	b	.L44
.L50:
	ldrh	r2, [sp, #12]
	mov	r0, r2
	bl	subghz_protocol_bin_raw_get_full_byte
	add	r10, r8, r0
	uxth	r10, r10
	cmp	r10, #512
	mov	r3, r0
	bls	.L52
	ldr	r2, .L65+36
	b	.L64
.L52:
	strh	r2, [r9, #78]	@ movhi
	ldr	r2, [r4, #72]
	strh	r8, [r9, #76]	@ movhi
	add	r2, r2, r8
	mov	r1, fp
	mov	r0, r6
	bl	flipper_format_read_hex
	add	r9, r9, #4
	adds	r3, r5, #1
	cbnz	r0, .L60
	add	r5, r4, r5, lsl #2
	ldr	r2, .L65+40
	strh	r0, [r5, #78]	@ movhi
	b	.L64
.L60:
	mov	r5, r3
	mov	r8, r10
	b	.L49
.L57:
	add	r1, r1, r6
	bl	subghz_protocol_blocks_get_bit_array
	adds	r5, r5, #1
	ldr	r1, [r4, #72]
	mov	r3, #512
	mov	r2, r10
	uxth	r5, r5
	bl	subghz_protocol_blocks_set_bit_array
	b	.L56
.L66:
	.align	2
.L65:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC11
	.word	.LC7
	.word	.LC12
	.word	.LC8
	.word	.LC10
	.word	.LC9
	.size	subghz_protocol_encoder_bin_raw_deserialize, .-subghz_protocol_encoder_bin_raw_deserialize
	.section	.rodata.subghz_protocol_decoder_bin_raw_get_string.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"%s %dbit\015\012Key:\000"
.LC14:
	.ascii	"%02X\000"
.LC15:
	.ascii	"\015\012Te:%luus\015\012\000"
	.section	.text.subghz_protocol_decoder_bin_raw_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_get_string, %function
subghz_protocol_decoder_bin_raw_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L72
	ldr	r8, .L72+8
	mov	r0, r5
	bl	furi_string_cat_printf
	ldrh	r0, [r4, #68]
	bl	subghz_protocol_bin_raw_get_full_byte
	movs	r6, #0
	mov	r7, r0
.L68:
	cmp	r7, #35
	bhi	.L69
	cmp	r7, r6
	bhi	.L70
.L71:
	ldr	r2, [r4, #180]
	ldr	r1, .L72+4
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_cat_printf
.L69:
	cmp	r6, #35
	bhi	.L71
.L70:
	ldr	r3, [r4, #92]
	mov	r1, r8
	ldrb	r2, [r3, r6]	@ zero_extendqisi2
	mov	r0, r5
	bl	furi_string_cat_printf
	adds	r6, r6, #1
	b	.L68
.L73:
	.align	2
.L72:
	.word	.LC13
	.word	.LC15
	.word	.LC14
	.size	subghz_protocol_decoder_bin_raw_get_string, .-subghz_protocol_decoder_bin_raw_get_string
	.section	.text.subghz_protocol_decoder_bin_raw_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_feed, %function
subghz_protocol_decoder_bin_raw_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, lr}
	bne	.L74
	ldr	r3, [r0, #176]
	cmp	r3, #2048
	bne	.L76
	movs	r3, #2
	str	r3, [r0, #16]
.L74:
	pop	{r4, pc}
.L76:
	cbnz	r1, .L78
	rsbs	r2, r2, #0
.L78:
	ldr	r1, [r0, #88]
	adds	r4, r3, #1
	str	r4, [r0, #176]
	str	r2, [r1, r3, lsl #2]
	b	.L74
	.size	subghz_protocol_decoder_bin_raw_feed, .-subghz_protocol_decoder_bin_raw_feed
	.section	.rodata.subghz_protocol_decoder_bin_raw_serialize.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"Unable to add Bit\000"
.LC17:
	.ascii	"Unable to add TE\000"
.LC18:
	.ascii	"Unable to add Data_RAW\000"
	.section	.text.subghz_protocol_decoder_bin_raw_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_serialize, %function
subghz_protocol_decoder_bin_raw_serialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	ldr	r0, [r0, #40]
	mov	r7, r1
	bl	subghz_block_generic_serialize_common
	mov	r5, r0
	cbnz	r0, .L79
	ldrh	r3, [r4, #68]
	str	r3, [sp, #4]
	ldr	r1, .L92
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r7
	bl	flipper_format_write_uint32
	cbnz	r0, .L81
	ldr	r2, .L92+4
	ldr	r1, .L92+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #6
.L79:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L81:
	ldr	r1, .L92+12
	movs	r3, #1
	add	r2, r4, #180
	mov	r0, r7
	bl	flipper_format_write_uint32
	cbz	r0, .L83
	ldr	r9, .L92+16
	ldr	r10, .L92+28
	mov	r6, r4
	add	r8, r4, #80
.L84:
	ldrh	r3, [r6, #98]
	cmp	r3, #0
	beq	.L79
	str	r3, [sp, #4]
	add	r2, sp, #4
	movs	r3, #1
	mov	r1, r9
	mov	r0, r7
	bl	flipper_format_write_uint32
	cbnz	r0, .L85
	ldr	r2, .L92+16
.L91:
	ldr	r1, .L92+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L79
.L83:
	ldr	r2, .L92+20
	ldr	r1, .L92+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #8
	b	.L79
.L85:
	ldrh	r3, [r6, #96]
	ldr	r2, [r4, #92]
	ldrh	r0, [r6, #98]
	add	r2, r2, r3
	bl	subghz_protocol_bin_raw_get_full_byte
	mov	r1, r10
	mov	r3, r0
	mov	r0, r7
	bl	flipper_format_write_hex
	cbnz	r0, .L87
	ldr	r2, .L92+24
	b	.L91
.L87:
	adds	r6, r6, #4
	cmp	r6, r8
	bne	.L84
	b	.L79
.L93:
	.align	2
.L92:
	.word	.LC3
	.word	.LC16
	.word	.LC2
	.word	.LC5
	.word	.LC11
	.word	.LC17
	.word	.LC18
	.word	.LC9
	.size	subghz_protocol_decoder_bin_raw_serialize, .-subghz_protocol_decoder_bin_raw_serialize
	.section	.text.subghz_protocol_bin_raw_check_remote_controller.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_bin_raw_check_remote_controller.constprop.0, %function
subghz_protocol_bin_raw_check_remote_controller.constprop.0:
	@ args = 0, pretend = 0, frame = 272
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #276
	mov	r4, r0
	movs	r2, #160
	movs	r1, #0
	add	r0, sp, #112
	bl	memset
	add	r3, r4, #96
	movs	r1, #0
	movs	r2, #80
	mov	r0, r3
	str	r3, [sp, #4]
	bl	memset
	ldr	r1, [r4, #176]
	vldr.32	s11, .L223
	cmp	r1, #512
	ite	cc
	subcc	r7, r1, #100
	movcs	r7, #512
	movs	r0, #0
	vmov.f32	s12, #2.5e-1
	mov	ip, #1
.L96:
	cmp	r0, r7
	bne	.L105
	ldr	r3, .L223+4
	str	r3, [r4, #180]
.L106:
	movs	r2, #0
	add	r10, sp, #112
	str	r2, [sp, #8]
	mov	r3, r10
	movs	r2, #1
.L108:
	ldrh	r5, [r3, #12]
	ldrh	r0, [r3, #4]
	cmp	r5, r0
	bls	.L107
	vldr.32	s15, [r3]
	ldr	r6, [r3, #8]	@ float
	strh	r0, [r3, #12]	@ movhi
	vcvt.u32.f32	s15, s15
	movs	r0, #1
	vcvt.f32.u32	s15, s15
	str	r6, [r3]	@ float
	strh	r5, [r3, #4]	@ movhi
	vstr.32	s15, [r3, #8]
	str	r0, [sp, #8]
.L107:
	adds	r2, r2, #1
	cmp	r2, #20
	add	r3, r3, #8
	bne	.L108
	ldr	r3, [sp, #8]
	cmp	r3, #0
	bne	.L106
	ldrh	r3, [sp, #116]
	cmp	r3, #40
	bls	.L110
	ldrh	r3, [sp, #124]
	cmp	r3, #0
	bne	.L111
	vldr.32	s15, [sp, #112]
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [r4, #180]	@ int
.L112:
	movs	r6, #0
	mov	r5, r6
	b	.L170
.L105:
	ldr	r3, [r4, #88]
	add	r5, sp, #112
	add	lr, r3, r0, lsl #2
	movs	r2, #0
.L104:
	ldrh	r6, [r5, #4]
	ldr	r3, [lr]
	cbnz	r6, .L97
	cmp	r3, #0
	it	lt
	rsblt	r3, r3, #0
	vmov	s15, r3	@ int
	add	r5, sp, #272
	add	r2, r5, r2, lsl #3
	vcvt.f32.s32	s15, s15
	strh	ip, [r2, #-156]	@ movhi
	vstr.32	s15, [r2, #-160]
.L98:
	adds	r0, r0, #1
	b	.L96
.L97:
	cmp	r3, #0
	it	lt
	rsblt	r3, r3, #0
	vmov	s15, r3	@ int
	vldr.32	s14, [r5]
	vcvt.f32.s32	s15, s15
	vmul.f32	s10, s14, s12
	vcmpe.f32	s15, s14
	vmrs	APSR_nzcv, FPSCR
	ite	mi
	vsubmi.f32	s13, s14, s15
	vsubpl.f32	s13, s15, s14
	vcmpe.f32	s10, s13
	vmrs	APSR_nzcv, FPSCR
	ble	.L218
	vsub.f32	s15, s15, s14
	add	r3, sp, #272
	vfma.f32	s14, s15, s11
	add	r2, r3, r2, lsl #3
	adds	r6, r6, #1
	strh	r6, [r2, #-156]	@ movhi
	vstr.32	s14, [r2, #-160]
	b	.L98
.L218:
	adds	r2, r2, #1
	cmp	r2, #20
	add	r5, r5, #8
	bne	.L104
	b	.L98
.L110:
	bne	.L187
.L111:
	ldrh	r3, [sp, #124]
	cmp	r3, #19
	bls	.L187
	vldr.32	s15, [sp, #120]
	vldr.32	s14, [sp, #112]
	vldr.32	s11, .L223+8
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	itttt	gt
	vstrgt.32	s15, [sp, #112]
	vcvtgt.u32.f32	s15, s15
	vcvtgt.f32.u32	s15, s15
	vstrgt.32	s15, [sp, #120]
	vldr.32	s12, [sp, #120]
	vldr.32	s15, [sp, #112]
	vdiv.f32	s14, s12, s15
	vcvt.u32.f32	s13, s14
	vcvt.f32.u32	s13, s13
	vsub.f32	s14, s14, s13
	vcmpe.f32	s14, s11
	vmrs	APSR_nzcv, FPSCR
	bmi	.L179
	vldr.32	s10, .L223+12
	vcmpe.f32	s14, s10
	vmrs	APSR_nzcv, FPSCR
	bgt	.L179
	movs	r3, #2
.L118:
	cmp	r3, #5
	uxtb	r2, r3
	bne	.L121
.L187:
	ldr	r0, [sp, #8]
	add	sp, sp, #276
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L224:
	.align	2
.L223:
	.word	1028443341
	.word	130000
	.word	1045220557
	.word	1061997773
.L121:
	vmov	s14, r3	@ int
	vcvt.f32.s32	s14, s14
	vdiv.f32	s13, s15, s14
	vdiv.f32	s14, s12, s13
	vcvt.u32.f32	s13, s14
	vcvt.f32.u32	s13, s13
	vsub.f32	s14, s14, s13
	vcmpe.f32	s14, s11
	vmrs	APSR_nzcv, FPSCR
	bmi	.L117
	vcmpe.f32	s14, s10
	vmrs	APSR_nzcv, FPSCR
	add	r3, r3, #1
	ble	.L118
.L117:
	vcvt.u32.f32	s15, s15
	mov	r9, #0
	vmov	r3, s15	@ int
	mov	r8, r9
	udiv	r3, r3, r2
	movs	r0, #2
	str	r3, [r4, #180]
	add	r2, sp, #112
	movs	r5, #5
.L120:
	ldrh	r6, [r2, #20]
	cmp	r6, #2
	bls	.L122
	vmov	s14, r8	@ int
	vldr.32	s15, [r2, #16]
	vcvt.f32.u32	s14, s14
	vcmpe.f32	s15, s14
	vmrs	APSR_nzcv, FPSCR
	itttt	gt
	vcvtgt.u32.f32	s15, s15
	vmovgt	r8, s15	@ int
	udivgt	r9, r8, r5
	uxthgt	r9, r9
.L122:
	adds	r0, r0, #1
	cmp	r0, #20
	add	r2, r2, #8
	bne	.L120
	udiv	r3, r8, r3
	cmp	r3, #9
	bls	.L112
	ldr	r2, [r4, #88]
	subs	r1, r1, #1
.L124:
	subs	r7, r1, #1
	cbz	r1, .L125
	ldr	r3, [r2, r1, lsl #2]
	cmp	r3, #0
	it	lt
	rsblt	r3, r3, #0
	cmp	r3, r8
	ite	lt
	sublt	r3, r8, r3
	subge	r3, r3, r8
	cmp	r9, r3
	blt	.L128
.L125:
	uxth	r7, r7
	movs	r6, #0
	lsls	r7, r7, #2
	mov	r5, r6
	mov	fp, #4096
.L138:
	ldr	r3, [r4, #88]
	vldr.32	s15, [r4, #180]	@ int
	add	r3, r3, r7
	vldr.32	s0, [r3]	@ int
	vcvt.f32.u32	s15, s15
	vcvt.f32.s32	s0, s0
	vdiv.f32	s0, s0, s15
	bl	roundf
	vcvt.s32.f32	s15, s0
	vmov	r3, s15	@ int
	vstr.32	s15, [sp, #12]	@ int
	cmp	r3, #0
	bne	.L180
	adds	r6, r6, #1
	uxth	r6, r6
	mov	r2, fp
.L130:
	ldr	r3, [r4, #88]
	ldr	r3, [r3, r7]
	cmp	r3, #0
	it	lt
	rsblt	r3, r3, #0
	cmp	r3, r8
	ite	lt
	sublt	r3, r8, r3
	subge	r3, r3, r8
	cmp	r9, r3
	ble	.L136
	add	r3, r4, r5, lsl #2
	adds	r5, r5, #1
	uxth	r5, r5
	lsrs	r1, r2, #3
	cmp	r5, #20
	strh	r1, [r3, #96]	@ movhi
	strh	r6, [r3, #98]	@ movhi
	beq	.L137
	bic	r2, r2, #7
	movs	r6, #0
.L136:
	subs	r7, r7, #4
	adds	r3, r7, #4
	bne	.L181
	cmp	r5, #20
	bne	.L139
.L137:
	movs	r5, #20
.L140:
	movs	r1, #0
	movs	r2, #160
	add	r0, sp, #112
	bl	memset
	add	r7, r4, r5, lsl #2
	mov	r1, r4
	mov	ip, #1
.L141:
	cmp	r7, r1
	bne	.L146
	movs	r6, #0
	mov	r3, r6
.L148:
	ldrh	r2, [r10, #4]
	cmp	r2, #1
	bls	.L147
	cmp	r2, r6
	ittt	gt
	vldrgt.32	s15, [r10]
	vcvtgt.s32.f32	s15, s15
	vmovgt	r6, s15	@ int
.L147:
	adds	r3, r3, #1
	cmp	r3, #20
	add	r10, r10, #8
	bne	.L148
	cmp	r6, #0
	bne	.L182
	mov	r7, r6
.L220:
	subs	r3, r5, #2
	str	r3, [sp, #24]
	subs	r3, r5, #1
	mov	r9, #2
	str	r3, [sp, #28]
.L150:
	ldr	r3, [sp, #24]
	cmp	r7, r3
	blt	.L160
	cmp	r9, #2
	bne	.L161
	cmp	r6, #0
	beq	.L187
	ldr	r1, [sp, #4]
	movs	r2, #80
	add	r0, sp, #32
	bl	memcpy
	movs	r2, #80
	movs	r1, #0
	ldr	r0, [sp, #4]
	bl	memset
	uxth	r0, r6
	bl	subghz_protocol_bin_raw_get_full_byte
	add	r2, sp, #32
	mov	r5, r0
	sub	r7, sp, #48
	movs	r1, #0
.L163:
	ldrh	r6, [r2, #78]
	mov	r0, r6
	bl	subghz_protocol_bin_raw_get_full_byte
	cmp	r5, r0
	bne	.L162
	add	r3, r4, r1, lsl #2
	ldrh	r0, [r2, #76]
	strh	r6, [r3, #98]	@ movhi
	adds	r1, r1, #1
	strh	r0, [r3, #96]	@ movhi
	uxth	r1, r1
	mov	r9, #5
.L162:
	subs	r2, r2, #4
	cmp	r7, r2
	bne	.L163
	subs	r3, r9, #2
	it	ne
	movne	r3, #1
	b	.L222
.L179:
	movs	r2, #1
	b	.L117
.L128:
	mov	r1, r7
	b	.L124
.L181:
	mov	fp, r2
	b	.L138
.L133:
	adds	r6, r6, #1
	uxth	r6, r6
	cmp	r2, #0
	beq	.L130
	ldr	r3, [sp, #12]
	ldr	r1, [r4, #92]
	cmp	r3, #0
	add	r2, r2, #-1
	mov	r3, #512
	ite	gt
	movgt	r0, #1
	movle	r0, #0
	str	r2, [sp, #20]
	bl	subghz_protocol_blocks_set_bit_array
	ldr	r2, [sp, #20]
.L129:
	ldr	r1, [sp, #16]
	sub	r3, fp, r2
	cmp	r3, r1
	bcc	.L133
	b	.L130
.L180:
	ldr	r3, [sp, #12]
	eor	r1, r3, r3, asr #31
	sub	r1, r1, r3, asr #31
	mov	r2, fp
	str	r1, [sp, #16]
	b	.L129
.L139:
	cmp	r2, #0
	beq	.L140
	add	r3, r4, r5, lsl #2
	lsrs	r2, r2, #3
	adds	r5, r5, #1
	strh	r2, [r3, #96]	@ movhi
	uxth	r5, r5
	strh	r6, [r3, #98]	@ movhi
	b	.L140
.L146:
	ldrh	r6, [r1, #98]
	add	r0, sp, #112
	movs	r3, #0
.L145:
	ldrh	lr, [r0, #4]
	cmp	lr, #0
	bne	.L142
	vmov	s15, r6	@ int
	add	r2, sp, #272
	add	r3, r2, r3, lsl #3
	vcvt.f32.u32	s15, s15
	strh	ip, [r3, #-156]	@ movhi
	vstr.32	s15, [r3, #-160]
.L143:
	adds	r1, r1, #4
	b	.L141
.L142:
	vldr.32	s15, [r0]
	vcvt.u32.f32	s15, s15
	vmov	r2, s15	@ int
	uxth	r2, r2
	cmp	r2, r6
	bne	.L144
	add	r2, sp, #272
	add	r3, r2, r3, lsl #3
	add	lr, lr, #1
	strh	lr, [r3, #-156]	@ movhi
	b	.L143
.L144:
	adds	r3, r3, #1
	cmp	r3, #20
	add	r0, r0, #8
	bne	.L145
	b	.L143
.L152:
	add	r1, r4, r1, lsl #2
	ldrh	r3, [r1, #98]
	cmp	r3, r6
	bne	.L151
	ldrh	r3, [r1, #102]
	cmp	r3, r6
	bne	.L151
	mov	r0, r6
	bl	subghz_protocol_bin_raw_get_full_byte
	ldr	r3, [r4, #92]
	ldrh	r9, [r1, #96]
	ldrh	r1, [r1, #100]
	subs	r2, r0, #1
	add	r1, r1, r3
	add	r0, r3, r9
	bl	memcmp
	cbnz	r0, .L151
	strh	r6, [r4, #98]	@ movhi
	strh	r9, [r4, #96]	@ movhi
	str	r0, [r4, #100]
.L161:
	movs	r3, #1
.L222:
	str	r3, [sp, #8]
	b	.L187
.L151:
	adds	r7, r7, #1
.L149:
	uxth	r1, r7
	cmp	r1, r8
	blt	.L152
	movs	r7, #0
	b	.L220
.L182:
	movs	r7, #0
	add	r8, r5, #-1
	b	.L149
.L160:
	add	r3, r4, r7, lsl #2
	str	r3, [sp, #12]
	ldrh	r0, [r3, #98]
	bl	subghz_protocol_bin_raw_get_full_byte
	add	r8, r7, #1
	subs	r3, r0, #1
	str	r0, [sp, #16]
	uxth	r8, r8
	str	r3, [sp, #20]
.L154:
	ldr	r3, [sp, #28]
	cmp	r8, r3
	bge	.L158
	add	fp, r4, r8, lsl #2
	ldrh	r0, [fp, #98]
	bl	subghz_protocol_bin_raw_get_full_byte
	ldr	r3, [sp, #16]
	cmp	r3, r0
	bne	.L155
	ldr	r3, [sp, #12]
	ldr	r10, [r4, #92]
	ldrh	r1, [fp, #96]
	ldrh	r0, [r3, #96]
	ldr	r2, [sp, #20]
	add	r1, r1, r10
	add	r0, r0, r10
	bl	memcmp
	cbnz	r0, .L155
	ldr	r3, [sp, #12]
	ldrh	r1, [fp, #100]
	ldrh	r0, [r3, #100]
	ldr	r2, [sp, #20]
	add	r1, r1, r10
	add	r0, r0, r10
	bl	memcmp
	mov	r10, r0
	cbnz	r0, .L155
	ldr	r1, [sp, #4]
	movs	r2, #80
	add	r0, sp, #32
	bl	memcpy
	ldr	r0, [sp, #4]
	movs	r2, #80
	mov	r1, r10
	bl	memset
	uxtb	r3, r7
.L156:
	cmp	r3, r8
	bcc	.L157
	mov	r7, r5
	mov	r9, #4
.L158:
	adds	r7, r7, #1
	uxth	r7, r7
	b	.L150
.L157:
	sub	r2, r8, r3
	add	r1, sp, #272
	add	r2, r1, r2, lsl #2
	ldr	r1, [r2, #-244]
	subs	r2, r3, r7
	add	r2, r4, r2, lsl #2
	adds	r3, r3, #1
	str	r1, [r2, #96]
	uxtb	r3, r3
	b	.L156
.L155:
	add	r8, r8, #1
	uxth	r8, r8
	b	.L154
.L171:
	ldr	r3, [r4, #88]
	vldr.32	s15, [r4, #180]	@ int
	add	r3, r3, r6, lsl #2
	vldr.32	s0, [r3]	@ int
	vcvt.f32.u32	s15, s15
	vcvt.f32.s32	s0, s0
	vdiv.f32	s0, s0, s15
	bl	roundf
	vcvt.s32.f32	s15, s0
	vmov	r8, s15	@ int
	cmp	r8, #0
	beq	.L164
	eor	r7, r8, r8, asr #31
	sub	r7, r7, r8, asr #31
	add	r7, r7, r5
.L169:
	cmp	r8, #0
	mov	r2, r5
	ite	gt
	movgt	r0, #1
	movle	r0, #0
	ldr	r1, [r4, #92]
	adds	r5, r5, #1
	mov	r3, #512
	bl	subghz_protocol_blocks_set_bit_array
	cmp	r5, #4096
	bne	.L167
	ldr	r6, [r4, #176]
	mov	r7, r5
.L168:
	adds	r6, r6, #1
	mov	r5, r7
.L170:
	ldr	r3, [r4, #176]
	cmp	r6, r3
	bcc	.L171
.L164:
	cmp	r5, #0
	beq	.L187
	uxth	r1, r5
	mov	r0, r1
	bl	subghz_protocol_bin_raw_get_full_byte
	movs	r3, #0
.L172:
	cmp	r3, r0
	bcs	.L187
	ldr	r2, [r4, #92]
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	cbnz	r2, .L173
	adds	r3, r3, #1
	b	.L172
.L167:
	cmp	r5, r7
	bne	.L169
	b	.L168
.L175:
	subs	r7, r0, #1
	ldrb	r6, [r3, r0]	@ zero_extendqisi2
	ldrb	r2, [r3, r7]	@ zero_extendqisi2
	asrs	r6, r6, r5
	lsl	r2, r2, ip
	orrs	r2, r2, r6
	strb	r2, [r3, r0]
	mov	r0, r7
.L176:
	ldr	r3, [r4, #92]
	cmp	r0, #0
	bne	.L175
	ldrb	r2, [r3]	@ zero_extendqisi2
	asrs	r2, r2, r5
	strb	r2, [r3]
	strh	r1, [r4, #98]	@ movhi
	strh	r0, [r4, #96]	@ movhi
	b	.L161
.L173:
	rsb	r5, r5, r0, lsl #3
	uxtb	r5, r5
	subs	r0, r0, #1
	rsb	ip, r5, #8
	b	.L176
	.size	subghz_protocol_bin_raw_check_remote_controller.constprop.0, .-subghz_protocol_bin_raw_check_remote_controller.constprop.0
	.section	.text.subghz_protocol_decoder_bin_raw_data_input_rssi,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bin_raw_data_input_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_data_input_rssi, %function
subghz_protocol_decoder_bin_raw_data_input_rssi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L226
	mov	ip, #2
	.syntax unified
	sukima1728:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L226:
	vldr.32	s14, [r0, #184]
	ldr	r5, [r0, #16]
	vmov.f32	s15, #7.0e+0
	vadd.f32	s15, s14, s15
	cbz	r5, .L227
	subs	r5, r5, #1
	cmp	r5, #1
	bls	.L244
	vcmpe.f32	s15, s0
	vmrs	APSR_nzcv, FPSCR
	ble	.L225
	movs	r3, #0
	b	.L246
.L227:
	vcmpe.f32	s15, s0
	vmrs	APSR_nzcv, FPSCR
	bpl	.L245
	str	r5, [r0, #176]
	mov	r2, #8192
	mov	r1, r5
	ldr	r0, [r0, #88]
	bl	memset
	ldr	r0, [r4, #92]
	mov	r2, #2048
	mov	r1, r5
	bl	memset
	movs	r3, #1
.L246:
	str	r3, [r4, #16]
	b	.L225
.L245:
	vsub.f32	s0, s0, s14
	vldr.32	s15, .L247
	vfma.f32	s14, s0, s15
	vstr.32	s14, [r0, #184]
.L225:
	pop	{r4, r5, r6, pc}
.L244:
	vcmpe.f32	s15, s0
	vmrs	APSR_nzcv, FPSCR
	ble	.L225
	movs	r3, #0
	str	r3, [r0, #16]
	strh	r3, [r0, #68]	@ movhi
	ldr	r3, [r0, #176]
	cmp	r3, #127
	bls	.L225
	bl	subghz_protocol_bin_raw_check_remote_controller.constprop.0
	cmp	r0, #0
	beq	.L225
	mov	r2, r4
	add	r1, r4, #80
.L236:
	ldrh	r3, [r2, #98]
	cbz	r3, .L239
	ldrh	r0, [r4, #68]
	adds	r2, r2, #4
	add	r3, r3, r0
	cmp	r2, r1
	strh	r3, [r4, #68]	@ movhi
	bne	.L236
.L239:
	ldr	r3, [r4, #4]
	cmp	r3, #0
	beq	.L225
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L248:
	.align	2
.L247:
	.word	1045220557
	.size	subghz_protocol_decoder_bin_raw_data_input_rssi, .-subghz_protocol_decoder_bin_raw_data_input_rssi
	.global	subghz_protocol_bin_raw
	.section	.rodata.subghz_protocol_bin_raw,"a"
	.align	2
	.type	subghz_protocol_bin_raw, %object
	.size	subghz_protocol_bin_raw, 20
subghz_protocol_bin_raw:
	.word	.LC0
	.byte	6
	.space	1
	.short	2044
	.word	subghz_protocol_bin_raw_encoder
	.word	subghz_protocol_bin_raw_decoder
	.space	4
	.global	subghz_protocol_bin_raw_encoder
	.section	.rodata.subghz_protocol_bin_raw_encoder,"a"
	.align	2
	.type	subghz_protocol_bin_raw_encoder, %object
	.size	subghz_protocol_bin_raw_encoder, 20
subghz_protocol_bin_raw_encoder:
	.word	subghz_protocol_encoder_bin_raw_alloc
	.word	subghz_protocol_encoder_bin_raw_free
	.word	subghz_protocol_encoder_bin_raw_deserialize
	.word	subghz_protocol_encoder_bin_raw_stop
	.word	subghz_protocol_encoder_bin_raw_yield
	.global	subghz_protocol_bin_raw_decoder
	.section	.rodata.subghz_protocol_bin_raw_decoder,"a"
	.align	2
	.type	subghz_protocol_bin_raw_decoder, %object
	.size	subghz_protocol_bin_raw_decoder, 40
subghz_protocol_bin_raw_decoder:
	.word	subghz_protocol_decoder_bin_raw_alloc
	.word	subghz_protocol_decoder_bin_raw_free
	.word	subghz_protocol_decoder_bin_raw_feed
	.word	subghz_protocol_decoder_bin_raw_reset
	.word	0
	.word	subghz_protocol_decoder_bin_raw_get_string
	.word	subghz_protocol_decoder_bin_raw_serialize
	.word	subghz_protocol_decoder_bin_raw_deserialize
	.word	subghz_protocol_decoder_bin_raw_get_hash_data
	.word	0
