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
	ldr	r2, [r0, #92]
	ldrh	r1, [r0, #96]
	movs	r3, #0
	str	r3, [sp, #4]
	cbz	r2, .L23
	ldrh	r0, [r0, #98]
	bl	subghz_protocol_bin_raw_get_full_byte
.L20:
	add	r2, r2, r1
	movs	r3, #0
.L21:
	cmp	r0, r3
	bne	.L22
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L23:
	mov	r0, r2
	b	.L20
.L22:
	and	r1, r3, #3
	adds	r1, r1, #8
	add	r1, sp, r1
	ldrb	r4, [r2], #1	@ zero_extendqisi2
	ldrb	r5, [r1, #-4]	@ zero_extendqisi2
	eors	r4, r4, r5
	strb	r4, [r1, #-4]
	adds	r3, r3, #1
	b	.L21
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
	ldr	r3, .L25
	str	r3, [r0]
	ldr	r3, .L25+4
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
.L26:
	.align	2
.L25:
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
	push	{r4, lr}
	movs	r0, #192
	bl	malloc
	ldr	r3, .L28
	str	r3, [r0]
	movs	r1, #0
	ldr	r3, .L28+4
	str	r3, [r0, #40]
	mov	r4, r0
	str	r1, [r0, #176]
	movs	r2, #80
	adds	r0, r0, #96
	bl	memset
	ldr	r3, .L28+8
	str	r3, [r4, #188]	@ float
	mov	r0, r4
	pop	{r4, pc}
.L29:
	.align	2
.L28:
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
	.section	.rodata.subghz_protocol_encoder_bin_raw_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Rewind error\000"
.LC2:
	.ascii	"SubGhzProtocolBinRaw\000"
.LC3:
	.ascii	"Bit\000"
@ Furi log format
.LC4:
	.ascii	"Missing Bit\000"
.LC5:
	.ascii	"TE\000"
@ Furi log format
.LC6:
	.ascii	"Missing TE\000"
@ Furi log format
.LC7:
	.ascii	"Markup overflow\000"
@ Furi log format
.LC8:
	.ascii	"Receive buffer overflow\000"
.LC9:
	.ascii	"Data_RAW\000"
@ Furi log format
.LC10:
	.ascii	"Missing Data_RAW\000"
.LC11:
	.ascii	"Bit_RAW\000"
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
	cbnz	r0, .L33
.L42:
	movs	r0, #2
	ldr	r2, .L53
	ldr	r1, .L53+4
	bl	furi_log_print_format
	mvn	r0, #9
.L32:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L33:
	ldr	r1, .L53+8
	movs	r3, #1
	add	r2, sp, #12
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L35
	movs	r0, #2
	ldr	r2, .L53+12
	ldr	r1, .L53+4
	bl	furi_log_print_format
	mvn	r0, #6
	b	.L32
.L35:
	ldr	r3, [sp, #12]
	strh	r3, [r4, #52]	@ movhi
	ldr	r1, .L53+16
	movs	r3, #1
	add	r2, r4, #156
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L36
	movs	r0, #2
	ldr	r2, .L53+20
	ldr	r1, .L53+4
	bl	furi_log_print_format
	mvn	r0, #8
	b	.L32
.L36:
	movs	r2, #80
	mov	r1, r5
	add	r0, r4, #76
	str	r5, [sp, #12]
	bl	memset
	ldr	fp, .L53+44
	mov	r7, r4
	mov	r9, r4
	mov	r8, r5
.L37:
	ldr	r1, .L53+24
	movs	r3, #1
	add	r2, sp, #12
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L39
	cmp	r5, #20
	bne	.L38
	ldr	r2, .L53+28
.L52:
	ldr	r1, .L53+4
	movs	r0, #2
	bl	furi_log_print_format
.L39:
	mov	r0, r6
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L42
	ldr	r1, .L53+32
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	add	r8, r4, #80
	movs	r5, #0
.L43:
	ldrh	r2, [r7, #78]
	cbz	r2, .L46
	mov	r0, r2
	bl	subghz_protocol_bin_raw_get_full_byte
	ldrh	r9, [r7, #76]
	rsb	r2, r2, r0, lsl #3
	rsb	r9, r5, r9, lsl #3
	uxtb	r6, r2
	uxth	r9, r9
.L44:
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
	blt	.L45
	adds	r7, r7, #4
	cmp	r7, r8
	bne	.L43
.L46:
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
	b	.L32
.L38:
	ldrh	r2, [sp, #12]
	mov	r0, r2
	bl	subghz_protocol_bin_raw_get_full_byte
	add	r10, r8, r0
	uxth	r10, r10
	cmp	r10, #512
	mov	r3, r0
	bls	.L40
	ldr	r2, .L53+36
	b	.L52
.L40:
	strh	r2, [r9, #78]	@ movhi
	ldr	r2, [r4, #72]
	strh	r8, [r9, #76]	@ movhi
	add	r2, r2, r8
	mov	r1, fp
	mov	r0, r6
	bl	flipper_format_read_hex
	add	r9, r9, #4
	adds	r3, r5, #1
	cbnz	r0, .L48
	add	r5, r4, r5, lsl #2
	ldr	r2, .L53+40
	strh	r0, [r5, #78]	@ movhi
	b	.L52
.L48:
	mov	r5, r3
	mov	r8, r10
	b	.L37
.L45:
	add	r1, r1, r6
	bl	subghz_protocol_blocks_get_bit_array
	adds	r5, r5, #1
	ldr	r1, [r4, #72]
	mov	r3, #512
	mov	r2, r10
	uxth	r5, r5
	bl	subghz_protocol_blocks_set_bit_array
	b	.L44
.L54:
	.align	2
.L53:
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
	mov	r6, r1
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L62
	mov	r0, r6
	bl	furi_string_cat_printf
	ldr	r5, [r4, #92]
	cbz	r5, .L56
	ldrh	r0, [r4, #68]
	bl	subghz_protocol_bin_raw_get_full_byte
	mov	r5, r0
.L56:
	ldr	r8, .L62+8
	movs	r7, #0
.L57:
	cmp	r5, #35
	bhi	.L58
	cmp	r5, r7
	bhi	.L59
.L60:
	ldr	r2, [r4, #184]
	ldr	r1, .L62+4
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_cat_printf
.L58:
	cmp	r7, #35
	bhi	.L60
.L59:
	ldr	r3, [r4, #92]
	mov	r1, r8
	ldrb	r2, [r3, r7]	@ zero_extendqisi2
	mov	r0, r6
	bl	furi_string_cat_printf
	adds	r7, r7, #1
	b	.L57
.L63:
	.align	2
.L62:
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
	movs	r3, #1
	strb	r3, [r0, #180]
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, lr}
	bne	.L64
	ldr	r3, [r0, #176]
	cmp	r3, #2048
	bne	.L66
	movs	r3, #2
	str	r3, [r0, #16]
.L64:
	pop	{r4, pc}
.L66:
	cbnz	r1, .L68
	rsbs	r2, r2, #0
.L68:
	ldr	r1, [r0, #88]
	adds	r4, r3, #1
	str	r4, [r0, #176]
	str	r2, [r1, r3, lsl #2]
	b	.L64
	.size	subghz_protocol_decoder_bin_raw_feed, .-subghz_protocol_decoder_bin_raw_feed
	.section	.rodata.subghz_protocol_decoder_bin_raw_alloc_buffer.str1.1,"aMS",%progbits,1
@ Furi log format
.LC16:
	.ascii	"Not enough memory\000"
	.section	.text.subghz_protocol_decoder_bin_raw_alloc_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bin_raw_alloc_buffer, %function
subghz_protocol_decoder_bin_raw_alloc_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	mov	r5, r0
	mov	r6, r1
	cbnz	r4, .L70
	bl	memmgr_heap_get_max_free_block
	add	r3, r6, #4096
	cmp	r0, r3
	bcs	.L71
	movs	r0, #2
	ldr	r2, .L73
	ldr	r1, .L73+4
	bl	furi_log_print_format
	mov	r0, r4
.L72:
	pop	{r4, r5, r6, pc}
.L71:
	mov	r0, r6
	bl	malloc
	str	r0, [r5]
.L70:
	movs	r0, #1
	b	.L72
.L74:
	.align	2
.L73:
	.word	.LC16
	.word	.LC2
	.size	subghz_protocol_decoder_bin_raw_alloc_buffer, .-subghz_protocol_decoder_bin_raw_alloc_buffer
	.section	.rodata.subghz_protocol_decoder_bin_raw_serialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC17:
	.ascii	"Unable to add Bit\000"
@ Furi log format
.LC18:
	.ascii	"Unable to add TE\000"
@ Furi log format
.LC19:
	.ascii	"Bit_RAW\000"
@ Furi log format
.LC20:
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
	cbnz	r0, .L75
	ldrh	r3, [r4, #68]
	str	r3, [sp, #4]
	ldr	r1, .L88
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r7
	bl	flipper_format_write_uint32
	cbnz	r0, .L77
	ldr	r2, .L88+4
	ldr	r1, .L88+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #6
.L75:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L77:
	ldr	r1, .L88+12
	movs	r3, #1
	add	r2, r4, #184
	mov	r0, r7
	bl	flipper_format_write_uint32
	cbz	r0, .L79
	ldr	r9, .L88+28
	ldr	r10, .L88+32
	mov	r6, r4
	add	r8, r4, #80
.L80:
	ldrh	r3, [r6, #98]
	cmp	r3, #0
	beq	.L75
	str	r3, [sp, #4]
	add	r2, sp, #4
	movs	r3, #1
	mov	r1, r9
	mov	r0, r7
	bl	flipper_format_write_uint32
	cbnz	r0, .L81
	ldr	r2, .L88+16
.L87:
	ldr	r1, .L88+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L75
.L79:
	ldr	r2, .L88+20
	ldr	r1, .L88+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #8
	b	.L75
.L81:
	ldrh	r3, [r6, #96]
	ldr	r2, [r4, #92]
	ldrh	r0, [r6, #98]
	add	r2, r2, r3
	bl	subghz_protocol_bin_raw_get_full_byte
	mov	r1, r10
	mov	r3, r0
	mov	r0, r7
	bl	flipper_format_write_hex
	cbnz	r0, .L83
	ldr	r2, .L88+24
	b	.L87
.L83:
	adds	r6, r6, #4
	cmp	r6, r8
	bne	.L80
	b	.L75
.L89:
	.align	2
.L88:
	.word	.LC3
	.word	.LC17
	.word	.LC2
	.word	.LC5
	.word	.LC19
	.word	.LC18
	.word	.LC20
	.word	.LC11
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
	vldr.32	s11, .L219
	cmp	r1, #512
	ite	cc
	subcc	r7, r1, #100
	movcs	r7, #512
	movs	r0, #0
	vmov.f32	s12, #2.5e-1
	mov	ip, #1
.L92:
	cmp	r0, r7
	bne	.L101
	ldr	r3, .L219+4
	str	r3, [r4, #184]
.L102:
	movs	r2, #0
	add	r10, sp, #112
	str	r2, [sp, #8]
	mov	r3, r10
	movs	r2, #1
.L104:
	ldrh	r5, [r3, #12]
	ldrh	r0, [r3, #4]
	cmp	r5, r0
	bls	.L103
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
.L103:
	adds	r2, r2, #1
	cmp	r2, #20
	add	r3, r3, #8
	bne	.L104
	ldr	r3, [sp, #8]
	cmp	r3, #0
	bne	.L102
	ldrh	r3, [sp, #116]
	cmp	r3, #40
	bls	.L106
	ldrh	r3, [sp, #124]
	cmp	r3, #0
	bne	.L107
	vldr.32	s15, [sp, #112]
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [r4, #184]	@ int
.L108:
	movs	r6, #0
	mov	r5, r6
	b	.L166
.L101:
	ldr	r3, [r4, #88]
	add	r5, sp, #112
	add	lr, r3, r0, lsl #2
	movs	r2, #0
.L100:
	ldrh	r6, [r5, #4]
	ldr	r3, [lr]
	cbnz	r6, .L93
	cmp	r3, #0
	it	lt
	rsblt	r3, r3, #0
	vmov	s15, r3	@ int
	add	r5, sp, #272
	add	r2, r5, r2, lsl #3
	vcvt.f32.s32	s15, s15
	strh	ip, [r2, #-156]	@ movhi
	vstr.32	s15, [r2, #-160]
.L94:
	adds	r0, r0, #1
	b	.L92
.L93:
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
	ble	.L214
	vsub.f32	s15, s15, s14
	add	r3, sp, #272
	vfma.f32	s14, s15, s11
	add	r2, r3, r2, lsl #3
	adds	r6, r6, #1
	strh	r6, [r2, #-156]	@ movhi
	vstr.32	s14, [r2, #-160]
	b	.L94
.L214:
	adds	r2, r2, #1
	cmp	r2, #20
	add	r5, r5, #8
	bne	.L100
	b	.L94
.L106:
	bne	.L183
.L107:
	ldrh	r3, [sp, #124]
	cmp	r3, #19
	bls	.L183
	vldr.32	s15, [sp, #120]
	vldr.32	s14, [sp, #112]
	vldr.32	s11, .L219+8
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
	bmi	.L175
	vldr.32	s10, .L219+12
	vcmpe.f32	s14, s10
	vmrs	APSR_nzcv, FPSCR
	bgt	.L175
	movs	r3, #2
.L114:
	cmp	r3, #5
	uxtb	r2, r3
	bne	.L117
.L183:
	ldr	r0, [sp, #8]
	add	sp, sp, #276
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L220:
	.align	2
.L219:
	.word	1028443341
	.word	130000
	.word	1045220557
	.word	1061997773
.L117:
	vmov	s14, r3	@ int
	vcvt.f32.s32	s14, s14
	vdiv.f32	s13, s15, s14
	vdiv.f32	s14, s12, s13
	vcvt.u32.f32	s13, s14
	vcvt.f32.u32	s13, s13
	vsub.f32	s14, s14, s13
	vcmpe.f32	s14, s11
	vmrs	APSR_nzcv, FPSCR
	bmi	.L113
	vcmpe.f32	s14, s10
	vmrs	APSR_nzcv, FPSCR
	add	r3, r3, #1
	ble	.L114
.L113:
	vcvt.u32.f32	s15, s15
	mov	r9, #0
	vmov	r3, s15	@ int
	mov	r8, r9
	udiv	r3, r3, r2
	movs	r0, #2
	str	r3, [r4, #184]
	add	r2, sp, #112
	movs	r5, #5
.L116:
	ldrh	r6, [r2, #20]
	cmp	r6, #2
	bls	.L118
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
.L118:
	adds	r0, r0, #1
	cmp	r0, #20
	add	r2, r2, #8
	bne	.L116
	udiv	r3, r8, r3
	cmp	r3, #9
	bls	.L108
	ldr	r2, [r4, #88]
	subs	r1, r1, #1
.L120:
	subs	r7, r1, #1
	cbz	r1, .L121
	ldr	r3, [r2, r1, lsl #2]
	cmp	r3, #0
	it	lt
	rsblt	r3, r3, #0
	cmp	r3, r8
	ite	lt
	sublt	r3, r8, r3
	subge	r3, r3, r8
	cmp	r9, r3
	blt	.L124
.L121:
	uxth	r7, r7
	movs	r6, #0
	lsls	r7, r7, #2
	mov	r5, r6
	mov	fp, #4096
.L134:
	ldr	r3, [r4, #88]
	vldr.32	s15, [r4, #184]	@ int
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
	bne	.L176
	adds	r6, r6, #1
	uxth	r6, r6
	mov	r2, fp
.L126:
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
	ble	.L132
	add	r3, r4, r5, lsl #2
	adds	r5, r5, #1
	uxth	r5, r5
	lsrs	r1, r2, #3
	cmp	r5, #20
	strh	r1, [r3, #96]	@ movhi
	strh	r6, [r3, #98]	@ movhi
	beq	.L133
	bic	r2, r2, #7
	movs	r6, #0
.L132:
	subs	r7, r7, #4
	adds	r3, r7, #4
	bne	.L177
	cmp	r5, #20
	bne	.L135
.L133:
	movs	r5, #20
.L136:
	movs	r1, #0
	movs	r2, #160
	add	r0, sp, #112
	bl	memset
	add	r7, r4, r5, lsl #2
	mov	r1, r4
	mov	ip, #1
.L137:
	cmp	r7, r1
	bne	.L142
	movs	r6, #0
	mov	r3, r6
.L144:
	ldrh	r2, [r10, #4]
	cmp	r2, #1
	bls	.L143
	cmp	r2, r6
	ittt	gt
	vldrgt.32	s15, [r10]
	vcvtgt.s32.f32	s15, s15
	vmovgt	r6, s15	@ int
.L143:
	adds	r3, r3, #1
	cmp	r3, #20
	add	r10, r10, #8
	bne	.L144
	cmp	r6, #0
	bne	.L178
	mov	r7, r6
.L216:
	subs	r3, r5, #2
	str	r3, [sp, #24]
	subs	r3, r5, #1
	mov	r9, #2
	str	r3, [sp, #28]
.L146:
	ldr	r3, [sp, #24]
	cmp	r7, r3
	blt	.L156
	cmp	r9, #2
	bne	.L157
	cmp	r6, #0
	beq	.L183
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
.L159:
	ldrh	r6, [r2, #78]
	mov	r0, r6
	bl	subghz_protocol_bin_raw_get_full_byte
	cmp	r5, r0
	bne	.L158
	add	r3, r4, r1, lsl #2
	ldrh	r0, [r2, #76]
	strh	r6, [r3, #98]	@ movhi
	adds	r1, r1, #1
	strh	r0, [r3, #96]	@ movhi
	uxth	r1, r1
	mov	r9, #5
.L158:
	subs	r2, r2, #4
	cmp	r7, r2
	bne	.L159
	subs	r3, r9, #2
	it	ne
	movne	r3, #1
	b	.L218
.L175:
	movs	r2, #1
	b	.L113
.L124:
	mov	r1, r7
	b	.L120
.L177:
	mov	fp, r2
	b	.L134
.L129:
	adds	r6, r6, #1
	uxth	r6, r6
	cmp	r2, #0
	beq	.L126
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
.L125:
	ldr	r1, [sp, #16]
	sub	r3, fp, r2
	cmp	r3, r1
	bcc	.L129
	b	.L126
.L176:
	ldr	r3, [sp, #12]
	eor	r1, r3, r3, asr #31
	sub	r1, r1, r3, asr #31
	mov	r2, fp
	str	r1, [sp, #16]
	b	.L125
.L135:
	cmp	r2, #0
	beq	.L136
	add	r3, r4, r5, lsl #2
	lsrs	r2, r2, #3
	adds	r5, r5, #1
	strh	r2, [r3, #96]	@ movhi
	uxth	r5, r5
	strh	r6, [r3, #98]	@ movhi
	b	.L136
.L142:
	ldrh	r6, [r1, #98]
	add	r0, sp, #112
	movs	r3, #0
.L141:
	ldrh	lr, [r0, #4]
	cmp	lr, #0
	bne	.L138
	vmov	s15, r6	@ int
	add	r2, sp, #272
	add	r3, r2, r3, lsl #3
	vcvt.f32.u32	s15, s15
	strh	ip, [r3, #-156]	@ movhi
	vstr.32	s15, [r3, #-160]
.L139:
	adds	r1, r1, #4
	b	.L137
.L138:
	vldr.32	s15, [r0]
	vcvt.u32.f32	s15, s15
	vmov	r2, s15	@ int
	uxth	r2, r2
	cmp	r2, r6
	bne	.L140
	add	r2, sp, #272
	add	r3, r2, r3, lsl #3
	add	lr, lr, #1
	strh	lr, [r3, #-156]	@ movhi
	b	.L139
.L140:
	adds	r3, r3, #1
	cmp	r3, #20
	add	r0, r0, #8
	bne	.L141
	b	.L139
.L148:
	add	r1, r4, r1, lsl #2
	ldrh	r3, [r1, #98]
	cmp	r3, r6
	bne	.L147
	ldrh	r3, [r1, #102]
	cmp	r3, r6
	bne	.L147
	mov	r0, r6
	bl	subghz_protocol_bin_raw_get_full_byte
	ldr	r3, [r4, #92]
	ldrh	r9, [r1, #96]
	ldrh	r1, [r1, #100]
	subs	r2, r0, #1
	add	r1, r1, r3
	add	r0, r3, r9
	bl	memcmp
	cbnz	r0, .L147
	strh	r6, [r4, #98]	@ movhi
	strh	r9, [r4, #96]	@ movhi
	str	r0, [r4, #100]
.L157:
	movs	r3, #1
.L218:
	str	r3, [sp, #8]
	b	.L183
.L147:
	adds	r7, r7, #1
.L145:
	uxth	r1, r7
	cmp	r1, r8
	blt	.L148
	movs	r7, #0
	b	.L216
.L178:
	movs	r7, #0
	add	r8, r5, #-1
	b	.L145
.L156:
	add	r3, r4, r7, lsl #2
	str	r3, [sp, #12]
	ldrh	r0, [r3, #98]
	bl	subghz_protocol_bin_raw_get_full_byte
	add	r8, r7, #1
	subs	r3, r0, #1
	str	r0, [sp, #16]
	uxth	r8, r8
	str	r3, [sp, #20]
.L150:
	ldr	r3, [sp, #28]
	cmp	r8, r3
	bge	.L154
	add	fp, r4, r8, lsl #2
	ldrh	r0, [fp, #98]
	bl	subghz_protocol_bin_raw_get_full_byte
	ldr	r3, [sp, #16]
	cmp	r3, r0
	bne	.L151
	ldr	r3, [sp, #12]
	ldr	r10, [r4, #92]
	ldrh	r1, [fp, #96]
	ldrh	r0, [r3, #96]
	ldr	r2, [sp, #20]
	add	r1, r1, r10
	add	r0, r0, r10
	bl	memcmp
	cbnz	r0, .L151
	ldr	r3, [sp, #12]
	ldrh	r1, [fp, #100]
	ldrh	r0, [r3, #100]
	ldr	r2, [sp, #20]
	add	r1, r1, r10
	add	r0, r0, r10
	bl	memcmp
	mov	r10, r0
	cbnz	r0, .L151
	ldr	r1, [sp, #4]
	movs	r2, #80
	add	r0, sp, #32
	bl	memcpy
	ldr	r0, [sp, #4]
	movs	r2, #80
	mov	r1, r10
	bl	memset
	uxtb	r3, r7
.L152:
	cmp	r3, r8
	bcc	.L153
	mov	r7, r5
	mov	r9, #4
.L154:
	adds	r7, r7, #1
	uxth	r7, r7
	b	.L146
.L153:
	sub	r2, r8, r3
	add	r1, sp, #272
	add	r2, r1, r2, lsl #2
	ldr	r1, [r2, #-244]
	subs	r2, r3, r7
	add	r2, r4, r2, lsl #2
	adds	r3, r3, #1
	str	r1, [r2, #96]
	uxtb	r3, r3
	b	.L152
.L151:
	add	r8, r8, #1
	uxth	r8, r8
	b	.L150
.L167:
	ldr	r3, [r4, #88]
	vldr.32	s15, [r4, #184]	@ int
	add	r3, r3, r6, lsl #2
	vldr.32	s0, [r3]	@ int
	vcvt.f32.u32	s15, s15
	vcvt.f32.s32	s0, s0
	vdiv.f32	s0, s0, s15
	bl	roundf
	vcvt.s32.f32	s15, s0
	vmov	r8, s15	@ int
	cmp	r8, #0
	beq	.L160
	eor	r7, r8, r8, asr #31
	sub	r7, r7, r8, asr #31
	add	r7, r7, r5
.L165:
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
	bne	.L163
	ldr	r6, [r4, #176]
	mov	r7, r5
.L164:
	adds	r6, r6, #1
	mov	r5, r7
.L166:
	ldr	r3, [r4, #176]
	cmp	r6, r3
	bcc	.L167
.L160:
	cmp	r5, #0
	beq	.L183
	uxth	r1, r5
	mov	r0, r1
	bl	subghz_protocol_bin_raw_get_full_byte
	movs	r3, #0
.L168:
	cmp	r3, r0
	bcs	.L183
	ldr	r2, [r4, #92]
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	cbnz	r2, .L169
	adds	r3, r3, #1
	b	.L168
.L163:
	cmp	r5, r7
	bne	.L165
	b	.L164
.L171:
	subs	r7, r0, #1
	ldrb	r6, [r3, r0]	@ zero_extendqisi2
	ldrb	r2, [r3, r7]	@ zero_extendqisi2
	asrs	r6, r6, r5
	lsl	r2, r2, ip
	orrs	r2, r2, r6
	strb	r2, [r3, r0]
	mov	r0, r7
.L172:
	ldr	r3, [r4, #92]
	cmp	r0, #0
	bne	.L171
	ldrb	r2, [r3]	@ zero_extendqisi2
	asrs	r2, r2, r5
	strb	r2, [r3]
	strh	r1, [r4, #98]	@ movhi
	strh	r0, [r4, #96]	@ movhi
	b	.L157
.L169:
	rsb	r5, r5, r0, lsl #3
	uxtb	r5, r5
	subs	r0, r0, #1
	rsb	ip, r5, #8
	b	.L172
	.size	subghz_protocol_bin_raw_check_remote_controller.constprop.0, .-subghz_protocol_bin_raw_check_remote_controller.constprop.0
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
	mov	r6, r1
	movs	r4, #0
	mov	r1, #2048
	adds	r0, r0, #92
	str	r4, [sp, #4]
	bl	subghz_protocol_decoder_bin_raw_alloc_buffer
	cbz	r0, .L222
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L223
	ldr	r2, .L237
	ldr	r1, .L237+4
	movs	r0, #2
	bl	furi_log_print_format
.L222:
	mvn	r0, #9
	b	.L221
.L223:
	ldr	r1, .L237+8
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L224
	movs	r0, #2
	ldr	r2, .L237+12
	ldr	r1, .L237+4
	bl	furi_log_print_format
	mvn	r0, #6
.L221:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L224:
	ldr	r3, [sp, #4]
	strh	r3, [r5, #68]	@ movhi
	ldr	r1, .L237+16
	movs	r3, #1
	add	r2, r5, #184
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L226
	movs	r0, #2
	ldr	r2, .L237+20
	ldr	r1, .L237+4
	bl	furi_log_print_format
	mvn	r0, #8
	b	.L221
.L226:
	movs	r2, #80
	mov	r1, r4
	add	r0, r5, #96
	str	r4, [sp, #4]
	bl	memset
	ldr	r10, .L237+36
	ldr	fp, .L237+40
	mov	r8, r5
	mov	r7, r4
.L227:
	movs	r3, #1
	add	r2, sp, #4
	mov	r1, r10
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L230
	cmp	r4, #20
	bne	.L228
	ldr	r2, .L237+24
.L236:
	ldr	r1, .L237+4
	movs	r0, #2
	bl	furi_log_print_format
.L230:
	movs	r0, #0
	b	.L221
.L228:
	ldrh	r2, [sp, #4]
	mov	r0, r2
	bl	subghz_protocol_bin_raw_get_full_byte
	add	r9, r7, r0
	uxth	r9, r9
	cmp	r9, #512
	mov	r3, r0
	bls	.L229
	ldr	r2, .L237+28
	b	.L236
.L229:
	strh	r2, [r8, #98]	@ movhi
	ldr	r2, [r5, #92]
	strh	r7, [r8, #96]	@ movhi
	add	r2, r2, r7
	mov	r1, fp
	mov	r0, r6
	bl	flipper_format_read_hex
	add	r8, r8, #4
	adds	r3, r4, #1
	cbnz	r0, .L232
	add	r4, r5, r4, lsl #2
	ldr	r2, .L237+32
	strh	r0, [r4, #98]	@ movhi
	b	.L236
.L232:
	mov	r4, r3
	mov	r7, r9
	b	.L227
.L238:
	.align	2
.L237:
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
	cbnz	r0, .L240
	mov	ip, #2
	.syntax unified
	sukima1794:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L240:
	vldr.32	s14, [r0, #188]
	ldr	r5, [r0, #16]
	vmov.f32	s15, #7.0e+0
	vadd.f32	s15, s14, s15
	cbz	r5, .L241
	subs	r5, r5, #1
	cmp	r5, #1
	bls	.L266
	vcmpe.f32	s15, s0
	vmrs	APSR_nzcv, FPSCR
	ble	.L239
	movs	r3, #0
	b	.L268
.L241:
	vcmpe.f32	s15, s0
	vmrs	APSR_nzcv, FPSCR
	bpl	.L267
	ldrb	r3, [r0, #180]	@ zero_extendqisi2
	cbz	r3, .L239
	mov	r1, #2048
	adds	r0, r0, #92
	bl	subghz_protocol_decoder_bin_raw_alloc_buffer
	cbz	r0, .L239
	mov	r1, #8192
	add	r0, r4, #88
	bl	subghz_protocol_decoder_bin_raw_alloc_buffer
	cbz	r0, .L239
	mov	r2, #8192
	mov	r1, r5
	ldr	r0, [r4, #88]
	str	r5, [r4, #176]
	bl	memset
	ldr	r0, [r4, #92]
	mov	r2, #2048
	mov	r1, r5
	bl	memset
	movs	r3, #1
.L268:
	str	r3, [r4, #16]
	b	.L239
.L267:
	vsub.f32	s0, s0, s14
	vldr.32	s15, .L269
	vfma.f32	s14, s0, s15
	vstr.32	s14, [r0, #188]
.L239:
	pop	{r4, r5, r6, pc}
.L266:
	vcmpe.f32	s15, s0
	vmrs	APSR_nzcv, FPSCR
	ble	.L239
	movs	r3, #0
	str	r3, [r0, #16]
	strh	r3, [r0, #68]	@ movhi
	ldr	r3, [r0, #176]
	cmp	r3, #127
	bls	.L239
	bl	subghz_protocol_bin_raw_check_remote_controller.constprop.0
	cmp	r0, #0
	beq	.L239
	mov	r2, r4
	add	r1, r4, #80
.L251:
	ldrh	r3, [r2, #98]
	cbz	r3, .L254
	ldrh	r0, [r4, #68]
	adds	r2, r2, #4
	add	r3, r3, r0
	cmp	r2, r1
	strh	r3, [r4, #68]	@ movhi
	bne	.L251
.L254:
	ldr	r3, [r4, #4]
	cmp	r3, #0
	beq	.L239
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L270:
	.align	2
.L269:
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
