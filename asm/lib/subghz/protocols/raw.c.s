@ Main firmware build of lib/subghz/protocols/raw.c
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
	.file	"raw.c"
	.text
	.section	.text.subghz_protocol_decoder_raw_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_raw_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_raw_alloc, %function
subghz_protocol_decoder_raw_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #44
	bl	malloc
	ldr	r3, .L2
	str	r3, [r0]
	movs	r3, #0
	str	r3, [r0, #12]
	strh	r3, [r0, #16]	@ movhi
	strb	r3, [r0, #40]
	str	r3, [r0, #28]
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #32]
	mov	r0, r4
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	subghz_protocol_raw
	.size	subghz_protocol_decoder_raw_alloc, .-subghz_protocol_decoder_raw_alloc
	.section	.text.subghz_protocol_encoder_raw_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_raw_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_raw_alloc, %function
subghz_protocol_encoder_raw_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #20
	bl	malloc
	ldr	r3, .L5
	str	r3, [r0]
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #8]
	bl	furi_string_alloc
	movs	r3, #0
	str	r0, [r4, #12]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L6:
	.align	2
.L5:
	.word	subghz_protocol_raw
	.size	subghz_protocol_encoder_raw_alloc, .-subghz_protocol_encoder_raw_alloc
	.section	.text.subghz_protocol_decoder_raw_reset.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_raw_reset.part.0, %function
subghz_protocol_decoder_raw_reset.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima67:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	subghz_protocol_decoder_raw_reset.part.0, .-subghz_protocol_decoder_raw_reset.part.0
	.thumb_set subghz_protocol_encoder_raw_yield.part.0,subghz_protocol_decoder_raw_reset.part.0
	.thumb_set subghz_protocol_encoder_raw_free.part.0,subghz_protocol_decoder_raw_reset.part.0
	.thumb_set subghz_protocol_encoder_raw_stop.part.0,subghz_protocol_decoder_raw_reset.part.0
	.thumb_set subghz_protocol_decoder_raw_get_string.part.0,subghz_protocol_decoder_raw_reset.part.0
	.thumb_set subghz_protocol_decoder_raw_free.part.0,subghz_protocol_decoder_raw_reset.part.0
	.thumb_set subghz_protocol_decoder_raw_deserialize.part.0,subghz_protocol_decoder_raw_reset.part.0
	.section	.text.subghz_protocol_decoder_raw_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_raw_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_raw_reset, %function
subghz_protocol_decoder_raw_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L9
	bl	subghz_protocol_decoder_raw_reset.part.0
.L9:
	movs	r3, #0
	strh	r3, [r0, #16]	@ movhi
	strb	r3, [r0, #40]
	pop	{r3, pc}
	.size	subghz_protocol_decoder_raw_reset, .-subghz_protocol_decoder_raw_reset
	.section	.text.subghz_protocol_decoder_raw_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_raw_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_raw_deserialize, %function
subghz_protocol_decoder_raw_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L11
	bl	subghz_protocol_decoder_raw_deserialize.part.0
.L11:
	movs	r0, #0
	pop	{r3, pc}
	.size	subghz_protocol_decoder_raw_deserialize, .-subghz_protocol_decoder_raw_deserialize
	.section	.text.subghz_protocol_decoder_raw_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_raw_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_raw_free, %function
subghz_protocol_decoder_raw_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L13
	bl	subghz_protocol_decoder_raw_free.part.0
.L13:
	ldr	r0, [r0, #32]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_decoder_raw_free, .-subghz_protocol_decoder_raw_free
	.section	.rodata.subghz_protocol_decoder_raw_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"RAW Data\000"
	.section	.text.subghz_protocol_decoder_raw_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_raw_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_raw_get_string, %function
subghz_protocol_decoder_raw_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	mov	r0, r1
	cbnz	r3, .L15
	bl	subghz_protocol_decoder_raw_get_string.part.0
.L15:
	pop	{r3, lr}
	ldr	r1, .L16
	b	furi_string_cat_printf
.L17:
	.align	2
.L16:
	.word	.LC0
	.size	subghz_protocol_decoder_raw_get_string, .-subghz_protocol_decoder_raw_get_string
	.section	.text.subghz_protocol_encoder_raw_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_raw_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_raw_stop, %function
subghz_protocol_encoder_raw_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L19
	bl	subghz_protocol_encoder_raw_stop.part.0
.L19:
	movs	r5, #0
	strb	r5, [r0, #4]
	ldr	r0, [r0, #16]
	cbz	r0, .L18
	bl	subghz_file_encoder_worker_is_running
	cbz	r0, .L18
	ldr	r0, [r4, #16]
	bl	subghz_file_encoder_worker_stop
	ldr	r0, [r4, #16]
	bl	subghz_file_encoder_worker_free
	str	r5, [r4, #16]
.L18:
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_encoder_raw_stop, .-subghz_protocol_encoder_raw_stop
	.section	.rodata.subghz_protocol_encoder_raw_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Rewind error\000"
.LC2:
	.ascii	"SubGhzProtocolRaw\000"
.LC3:
	.ascii	"File_name\000"
@ Furi log format
.LC4:
	.ascii	"Missing File_name\000"
.LC5:
	.ascii	"Radio_device_name\000"
@ Furi log format
.LC6:
	.ascii	"Missing Radio_device_name\000"
	.section	.text.subghz_protocol_encoder_raw_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_raw_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_raw_deserialize, %function
subghz_protocol_encoder_raw_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L27
.L38:
	mov	ip, #2
	.syntax unified
	sukima204:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	bl	furi_string_alloc
	mov	r5, r0
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L28
	ldr	r2, .L39
.L37:
	ldr	r1, .L39+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L31:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L28:
	ldr	r1, .L39+8
	mov	r2, r5
	mov	r0, r6
	bl	flipper_format_read_string
	cbnz	r0, .L30
	ldr	r2, .L39+12
	b	.L37
.L30:
	ldr	r0, [r4, #8]
	mov	r1, r5
	bl	furi_string_set
	ldr	r1, .L39+16
	mov	r2, r5
	mov	r0, r6
	bl	flipper_format_read_string
	cbnz	r0, .L32
	ldr	r2, .L39+20
	b	.L37
.L32:
	ldr	r0, [r4, #12]
	mov	r1, r5
	bl	furi_string_set
	ldr	r3, [r4, #16]
	cmp	r3, #0
	bne	.L38
	bl	subghz_file_encoder_worker_alloc
	mov	r6, r0
	str	r0, [r4, #16]
	ldr	r0, [r4, #8]
	bl	furi_string_get_cstr
	mov	r7, r0
	ldr	r0, [r4, #12]
	bl	furi_string_get_cstr
	mov	r1, r7
	mov	r2, r0
	mov	r0, r6
	bl	subghz_file_encoder_worker_start
	cbz	r0, .L34
	movs	r0, #100
	bl	furi_delay_ms
	movs	r3, #1
	strb	r3, [r4, #4]
.L35:
	movs	r4, #0
	b	.L31
.L34:
	mov	r0, r4
	bl	subghz_protocol_encoder_raw_stop
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L35
	mvn	r4, #11
	b	.L31
.L40:
	.align	2
.L39:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	subghz_protocol_encoder_raw_deserialize, .-subghz_protocol_encoder_raw_deserialize
	.section	.text.subghz_protocol_encoder_raw_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_raw_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_raw_free, %function
subghz_protocol_encoder_raw_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L42
	bl	subghz_protocol_encoder_raw_free.part.0
.L42:
	bl	subghz_protocol_encoder_raw_stop
	ldr	r0, [r4, #8]
	bl	furi_string_free
	ldr	r0, [r4, #12]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_raw_free, .-subghz_protocol_encoder_raw_free
	.section	.text.subghz_protocol_encoder_raw_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_raw_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_raw_yield, %function
subghz_protocol_encoder_raw_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L44
	bl	subghz_protocol_encoder_raw_yield.part.0
.L44:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbz	r3, .L48
	pop	{r3, lr}
	ldr	r0, [r0, #16]
	b	subghz_file_encoder_worker_get_level_duration
.L48:
	movs	r0, #0
	bfi	r0, r3, #30, #2
	pop	{r3, pc}
	.size	subghz_protocol_encoder_raw_yield, .-subghz_protocol_encoder_raw_yield
	.section	.rodata.subghz_protocol_raw_save_to_file_write.isra.0.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"RAW_Data\000"
@ Furi log format
.LC8:
	.ascii	"Unable to add RAW_Data\000"
	.section	.text.subghz_protocol_raw_save_to_file_write.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_raw_save_to_file_write.isra.0, %function
subghz_protocol_raw_save_to_file_write.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #28]
	cmp	r3, #1
	push	{r4, lr}
	mov	r4, r0
	bne	.L49
	ldrh	r3, [r0, #16]
	ldr	r2, [r0, #12]
	ldr	r1, .L52
	ldr	r0, [r0, #24]
	bl	flipper_format_write_int32
	cbnz	r0, .L51
	pop	{r4, lr}
	ldr	r2, .L52+4
	ldr	r1, .L52+8
	movs	r0, #2
	b	furi_log_print_format
.L51:
	ldrh	r2, [r4, #16]
	ldr	r3, [r4, #36]
	add	r3, r3, r2
	str	r3, [r4, #36]
	movs	r3, #0
	strh	r3, [r4, #16]	@ movhi
.L49:
	pop	{r4, pc}
.L53:
	.align	2
.L52:
	.word	.LC7
	.word	.LC8
	.word	.LC2
	.size	subghz_protocol_raw_save_to_file_write.isra.0, .-subghz_protocol_raw_save_to_file_write.isra.0
	.section	.text.subghz_protocol_decoder_raw_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_raw_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_raw_feed, %function
subghz_protocol_decoder_raw_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L55
	mov	ip, #2
	.syntax unified
	sukima432:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	ldrb	r3, [r0, #41]	@ zero_extendqisi2
	cbnz	r3, .L54
	ldr	r3, [r0, #12]
	cbz	r3, .L54
	ldr	r4, .L65
	cmp	r2, r4
	bhi	.L54
	cmp	r2, #50
	bls	.L59
	ldrb	r4, [r0, #40]	@ zero_extendqisi2
	cmp	r4, r1
	beq	.L59
	strb	r1, [r0, #40]
	cbnz	r1, .L61
	rsbs	r2, r2, #0
.L61:
	ldrh	r1, [r0, #16]
	adds	r4, r1, #1
	strh	r4, [r0, #16]	@ movhi
	str	r2, [r3, r1, lsl #2]
.L59:
	ldrh	r3, [r0, #16]
	cmp	r3, #512
	bne	.L54
	pop	{r4, lr}
	b	subghz_protocol_raw_save_to_file_write.isra.0
.L54:
	pop	{r4, pc}
.L66:
	.align	2
.L65:
	.word	999999
	.size	subghz_protocol_decoder_raw_feed, .-subghz_protocol_decoder_raw_feed
	.section	.rodata.subghz_protocol_raw_save_to_file_init.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"storage\000"
.LC10:
	.ascii	"/ext/subghz\000"
.LC11:
	.ascii	"%s/%s%s\000"
.LC12:
	.ascii	".sub\000"
@ Furi log format
.LC13:
	.ascii	"Unable to open file for write: %s\000"
.LC14:
	.ascii	"Flipper SubGhz RAW File\000"
@ Furi log format
.LC15:
	.ascii	"Unable to add header\000"
.LC16:
	.ascii	"Frequency\000"
@ Furi log format
.LC17:
	.ascii	"Unable to add Frequency\000"
.LC18:
	.ascii	"Preset\000"
@ Furi log format
.LC19:
	.ascii	"Unable to add Preset\000"
.LC20:
	.ascii	"FuriHalSubGhzPresetCustom\000"
.LC21:
	.ascii	"CC1101\000"
.LC22:
	.ascii	"Custom_preset_module\000"
@ Furi log format
.LC23:
	.ascii	"Unable to add Custom_preset_module\000"
.LC24:
	.ascii	"Custom_preset_data\000"
@ Furi log format
.LC25:
	.ascii	"Unable to add Custom_preset_data\000"
.LC26:
	.ascii	"Protocol\000"
@ Furi log format
.LC27:
	.ascii	"Unable to add Protocol\000"
	.section	.text.subghz_protocol_raw_save_to_file_init,"ax",%progbits
	.align	1
	.global	subghz_protocol_raw_save_to_file_init
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_raw_save_to_file_init, %function
subghz_protocol_raw_save_to_file_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L68
	mov	ip, #2
	.syntax unified
	sukima501:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldr	r0, .L84
	bl	furi_record_open
	str	r0, [r4, #20]
	bl	flipper_format_file_alloc
	str	r0, [r4, #24]
	bl	furi_string_alloc
	ldr	r1, .L84+4
	mov	r5, r0
	ldr	r0, [r4, #20]
	bl	storage_simply_mkdir
	cbz	r0, .L70
	mov	r1, r7
	ldr	r0, [r4, #32]
	bl	furi_string_set_str
	ldr	r3, .L84+8
	ldr	r1, .L84+12
	ldr	r2, .L84+4
	str	r3, [sp]
	mov	r0, r5
	mov	r3, r7
	bl	furi_string_printf
	mov	r0, r5
	ldr	r7, [r4, #20]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	storage_simply_remove
	cbz	r0, .L70
	mov	r0, r5
	ldr	r7, [r4, #24]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	flipper_format_file_open_always
	cbnz	r0, .L72
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r2, .L84+16
	ldr	r1, .L84+20
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
.L70:
	movs	r6, #0
.L73:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L72:
	ldr	r1, .L84+24
	ldr	r0, [r4, #24]
	movs	r2, #1
	bl	flipper_format_write_header_cstr
	cbnz	r0, .L74
	ldr	r2, .L84+28
.L83:
	ldr	r1, .L84+20
	movs	r0, #2
	bl	furi_log_print_format
	b	.L70
.L74:
	ldr	r1, .L84+32
	ldr	r0, [r4, #24]
	movs	r3, #1
	adds	r2, r6, #4
	bl	flipper_format_write_uint32
	cbnz	r0, .L75
	ldr	r2, .L84+36
	b	.L83
.L75:
	ldr	r0, [r6]
	bl	furi_string_get_cstr
	mov	r1, r5
	bl	subghz_block_generic_get_preset_name
	mov	r0, r5
	ldr	r7, [r4, #24]
	bl	furi_string_get_cstr
	ldr	r1, .L84+40
	mov	r2, r0
	mov	r0, r7
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L76
	ldr	r2, .L84+44
	b	.L83
.L76:
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r1, .L84+48
	bl	strcmp
	cbnz	r0, .L77
	ldr	r2, .L84+52
	ldr	r1, .L84+56
	ldr	r0, [r4, #24]
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L78
	ldr	r2, .L84+60
	b	.L83
.L78:
	ldrh	r3, [r6, #12]
	ldr	r2, [r6, #8]
	ldr	r1, .L84+64
	ldr	r0, [r4, #24]
	bl	flipper_format_write_hex
	cbnz	r0, .L77
	ldr	r2, .L84+68
	b	.L83
.L77:
	ldr	r3, [r4]
	ldr	r1, .L84+72
	ldr	r2, [r3]
	ldr	r0, [r4, #24]
	bl	flipper_format_write_string_cstr
	mov	r6, r0
	cbnz	r0, .L79
	ldr	r2, .L84+76
	b	.L83
.L79:
	mov	r0, #2048
	bl	malloc
	movs	r3, #1
	str	r3, [r4, #28]
	movs	r3, #0
	str	r0, [r4, #12]
	str	r3, [r4, #36]
	strh	r3, [r4, #40]	@ movhi
	b	.L73
.L85:
	.align	2
.L84:
	.word	.LC9
	.word	.LC10
	.word	.LC12
	.word	.LC11
	.word	.LC13
	.word	.LC2
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.size	subghz_protocol_raw_save_to_file_init, .-subghz_protocol_raw_save_to_file_init
	.section	.text.subghz_protocol_raw_save_to_file_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_raw_save_to_file_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_raw_save_to_file_stop, %function
subghz_protocol_raw_save_to_file_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L87
	mov	ip, #2
	.syntax unified
	sukima730:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	ldr	r3, [r0, #28]
	cmp	r3, #1
	bne	.L88
	ldrh	r3, [r0, #16]
	cbnz	r3, .L89
.L91:
	ldr	r0, [r4, #12]
	bl	free
	movs	r3, #0
	str	r3, [r4, #12]
	ldr	r0, [r4, #24]
	bl	flipper_format_file_close
	ldr	r0, [r4, #24]
	bl	flipper_format_free
	ldr	r0, .L92
	bl	furi_record_close
.L90:
	movs	r3, #0
	str	r3, [r4, #28]
	pop	{r4, pc}
.L89:
	bl	subghz_protocol_raw_save_to_file_write.isra.0
.L88:
	ldr	r3, [r4, #28]
	cmp	r3, #0
	beq	.L90
	b	.L91
.L93:
	.align	2
.L92:
	.word	.LC9
	.size	subghz_protocol_raw_save_to_file_stop, .-subghz_protocol_raw_save_to_file_stop
	.section	.text.subghz_protocol_raw_save_to_file_pause,"ax",%progbits
	.align	1
	.global	subghz_protocol_raw_save_to_file_pause
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_raw_save_to_file_pause, %function
subghz_protocol_raw_save_to_file_pause:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L95
	mov	ip, #2
	.syntax unified
	sukima788:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
	ldrb	r3, [r0, #41]	@ zero_extendqisi2
	cmp	r3, r1
	it	ne
	strbne	r1, [r0, #41]
	pop	{r3, pc}
	.size	subghz_protocol_raw_save_to_file_pause, .-subghz_protocol_raw_save_to_file_pause
	.section	.text.subghz_protocol_raw_get_sample_write,"ax",%progbits
	.align	1
	.global	subghz_protocol_raw_get_sample_write
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_raw_get_sample_write, %function
subghz_protocol_raw_get_sample_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L98
	mov	ip, #2
	.syntax unified
	sukima809:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L98:
	ldrh	r2, [r0, #16]
	ldr	r0, [r0, #36]
	add	r0, r0, r2
	pop	{r3, pc}
	.size	subghz_protocol_raw_get_sample_write, .-subghz_protocol_raw_get_sample_write
	.section	.text.subghz_protocol_raw_file_encoder_worker_set_callback_end,"ax",%progbits
	.align	1
	.global	subghz_protocol_raw_file_encoder_worker_set_callback_end
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_raw_file_encoder_worker_set_callback_end, %function
subghz_protocol_raw_file_encoder_worker_set_callback_end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L100
.L102:
	mov	ip, #2
	.syntax unified
	sukima833:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	cmp	r1, #0
	beq	.L102
	pop	{r3, lr}
	ldr	r0, [r0, #16]
	b	subghz_file_encoder_worker_callback_end
	.size	subghz_protocol_raw_file_encoder_worker_set_callback_end, .-subghz_protocol_raw_file_encoder_worker_set_callback_end
	.section	.rodata.subghz_protocol_raw_gen_fff_data.str1.1,"aMS",%progbits,1
.LC28:
	.ascii	"RAW\000"
@ Furi log format
.LC29:
	.ascii	"Unable to add File_name\000"
@ Furi log format
.LC30:
	.ascii	"Unable to add Radio_device_name\000"
	.section	.text.subghz_protocol_raw_gen_fff_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_raw_gen_fff_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_raw_gen_fff_data, %function
subghz_protocol_raw_gen_fff_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L104
	mov	ip, #2
	.syntax unified
	sukima859:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	bl	flipper_format_get_raw_stream
	bl	stream_clean
	ldr	r2, .L109
	ldr	r1, .L109+4
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L105
	ldr	r2, .L109+8
.L108:
	ldr	r1, .L109+12
	pop	{r4, r5, r6, lr}
	movs	r0, #2
	b	furi_log_print_format
.L105:
	ldr	r1, .L109+16
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L106
	ldr	r2, .L109+20
	b	.L108
.L106:
	ldr	r1, .L109+24
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L103
	ldr	r2, .L109+28
	b	.L108
.L103:
	pop	{r4, r5, r6, pc}
.L110:
	.align	2
.L109:
	.word	.LC28
	.word	.LC26
	.word	.LC27
	.word	.LC2
	.word	.LC3
	.word	.LC29
	.word	.LC5
	.word	.LC30
	.size	subghz_protocol_raw_gen_fff_data, .-subghz_protocol_raw_gen_fff_data
	.global	subghz_protocol_raw
	.section	.rodata.subghz_protocol_raw,"a"
	.align	2
	.type	subghz_protocol_raw, %object
	.size	subghz_protocol_raw, 20
subghz_protocol_raw:
	.word	.LC28
	.byte	3
	.space	1
	.short	1021
	.word	subghz_protocol_raw_encoder
	.word	subghz_protocol_raw_decoder
	.space	4
	.global	subghz_protocol_raw_encoder
	.section	.rodata.subghz_protocol_raw_encoder,"a"
	.align	2
	.type	subghz_protocol_raw_encoder, %object
	.size	subghz_protocol_raw_encoder, 20
subghz_protocol_raw_encoder:
	.word	subghz_protocol_encoder_raw_alloc
	.word	subghz_protocol_encoder_raw_free
	.word	subghz_protocol_encoder_raw_deserialize
	.word	subghz_protocol_encoder_raw_stop
	.word	subghz_protocol_encoder_raw_yield
	.global	subghz_protocol_raw_decoder
	.section	.rodata.subghz_protocol_raw_decoder,"a"
	.align	2
	.type	subghz_protocol_raw_decoder, %object
	.size	subghz_protocol_raw_decoder, 40
subghz_protocol_raw_decoder:
	.word	subghz_protocol_decoder_raw_alloc
	.word	subghz_protocol_decoder_raw_free
	.word	subghz_protocol_decoder_raw_feed
	.word	subghz_protocol_decoder_raw_reset
	.word	0
	.word	subghz_protocol_decoder_raw_get_string
	.word	0
	.word	subghz_protocol_decoder_raw_deserialize
	.word	0
	.word	0
