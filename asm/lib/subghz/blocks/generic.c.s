@ Main firmware build of lib/subghz/blocks/generic.c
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
	.file	"generic.c"
	.text
	.section	.text.subghz_block_generic_global_counter_override_set,"ax",%progbits
	.align	1
	.global	subghz_block_generic_global_counter_override_set
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_global_counter_override_set, %function
subghz_block_generic_global_counter_override_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	movs	r2, #1
	str	r0, [r3, #4]
	strb	r2, [r3, #8]
	bx	lr
.L3:
	.align	2
.L2:
	.word	subghz_block_generic_global
	.size	subghz_block_generic_global_counter_override_set, .-subghz_block_generic_global_counter_override_set
	.section	.text.subghz_block_generic_global_counter_override_get,"ax",%progbits
	.align	1
	.global	subghz_block_generic_global_counter_override_get
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_global_counter_override_get, %function
subghz_block_generic_global_counter_override_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L9
	mov	r1, r0
	ldrb	r0, [r2, #8]	@ zero_extendqisi2
	push	{r4, lr}
	cbz	r0, .L5
	ldrb	r4, [r2, #9]	@ zero_extendqisi2
	mov	r3, #-1
	rsb	r4, r4, #32
	lsrs	r3, r3, r4
	ldr	r4, [r2, #4]
	ands	r3, r3, r4
	str	r3, [r1]
	movs	r3, #0
	strb	r3, [r2, #8]
.L5:
	pop	{r4, pc}
.L10:
	.align	2
.L9:
	.word	subghz_block_generic_global
	.size	subghz_block_generic_global_counter_override_get, .-subghz_block_generic_global_counter_override_get
	.section	.text.subghz_block_generic_global_button_override_set,"ax",%progbits
	.align	1
	.global	subghz_block_generic_global_button_override_set
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_global_button_override_set, %function
subghz_block_generic_global_button_override_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L12
	movs	r2, #1
	strb	r0, [r3, #12]
	strb	r2, [r3, #13]
	bx	lr
.L13:
	.align	2
.L12:
	.word	subghz_block_generic_global
	.size	subghz_block_generic_global_button_override_set, .-subghz_block_generic_global_button_override_set
	.section	.text.subghz_block_generic_global_button_override_get,"ax",%progbits
	.align	1
	.global	subghz_block_generic_global_button_override_get
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_global_button_override_get, %function
subghz_block_generic_global_button_override_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L19
	mov	r1, r0
	ldrb	r0, [r2, #13]	@ zero_extendqisi2
	push	{r4, lr}
	cbz	r0, .L15
	ldrb	r4, [r2, #14]	@ zero_extendqisi2
	movs	r3, #255
	rsb	r4, r4, #8
	asrs	r3, r3, r4
	ldrb	r4, [r2, #12]	@ zero_extendqisi2
	ands	r3, r3, r4
	strb	r3, [r1]
	movs	r3, #0
	strb	r3, [r2, #13]
.L15:
	pop	{r4, pc}
.L20:
	.align	2
.L19:
	.word	subghz_block_generic_global
	.size	subghz_block_generic_global_button_override_get, .-subghz_block_generic_global_button_override_get
	.section	.text.subghz_block_generic_global_reset,"ax",%progbits
	.align	1
	.global	subghz_block_generic_global_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_global_reset, %function
subghz_block_generic_global_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L22
	push	{r4, lr}
	movs	r2, #20
	movs	r1, #0
	mov	r0, r3
	ldrb	r4, [r3, #16]	@ zero_extendqisi2
	bl	memset
	strb	r4, [r0, #16]
	pop	{r4, pc}
.L23:
	.align	2
.L22:
	.word	subghz_block_generic_global
	.size	subghz_block_generic_global_reset, .-subghz_block_generic_global_reset
	.section	.rodata.subghz_block_generic_get_preset_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FuriHalSubGhzPresetOok270Async\000"
.LC1:
	.ascii	"FuriHalSubGhzPresetOok650Async\000"
.LC2:
	.ascii	"FuriHalSubGhzPreset2FSKDev238Async\000"
.LC3:
	.ascii	"FuriHalSubGhzPreset2FSKDev12KAsync\000"
.LC4:
	.ascii	"FuriHalSubGhzPreset2FSKDev476Async\000"
.LC5:
	.ascii	"FuriHalSubGhzPresetCustom\000"
.LC6:
	.ascii	"AM270\000"
.LC7:
	.ascii	"AM650\000"
.LC8:
	.ascii	"FM238\000"
.LC9:
	.ascii	"FM12K\000"
.LC10:
	.ascii	"FM476\000"
	.section	.text.subghz_block_generic_get_preset_name,"ax",%progbits
	.align	1
	.global	subghz_block_generic_get_preset_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_get_preset_name, %function
subghz_block_generic_get_preset_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	ldr	r1, .L31
	mov	r4, r0
	bl	strcmp
	cbz	r0, .L26
	ldr	r1, .L31+4
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L27
	ldr	r1, .L31+8
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L28
	ldr	r1, .L31+12
	mov	r0, r4
	bl	strcmp
	cbz	r0, .L29
	ldr	r1, .L31+16
	mov	r0, r4
	bl	strcmp
	ldr	r3, .L31+20
	ldr	r1, .L31+24
	cmp	r0, #0
	it	ne
	movne	r1, r3
.L25:
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	furi_string_set_str
.L26:
	ldr	r1, .L31+28
	b	.L25
.L27:
	ldr	r1, .L31+32
	b	.L25
.L28:
	ldr	r1, .L31+36
	b	.L25
.L29:
	ldr	r1, .L31+40
	b	.L25
.L32:
	.align	2
.L31:
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC5
	.word	.LC4
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	subghz_block_generic_get_preset_name, .-subghz_block_generic_get_preset_name
	.section	.rodata.subghz_block_generic_serialize_common.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"Flipper SubGhz Key File\000"
.LC12:
	.ascii	"Unable to add header\000"
.LC13:
	.ascii	"SubGhzBlockGeneric\000"
.LC14:
	.ascii	"Frequency\000"
.LC15:
	.ascii	"Unable to add Frequency\000"
.LC16:
	.ascii	"Preset\000"
.LC17:
	.ascii	"Unable to add Preset\000"
.LC18:
	.ascii	"CC1101\000"
.LC19:
	.ascii	"Custom_preset_module\000"
.LC20:
	.ascii	"Unable to add Custom_preset_module\000"
.LC21:
	.ascii	"Custom_preset_data\000"
.LC22:
	.ascii	"Unable to add Custom_preset_data\000"
.LC23:
	.ascii	"Lat\000"
.LC24:
	.ascii	"Unable to add Lat\000"
.LC25:
	.ascii	"Lon\000"
.LC26:
	.ascii	"Unable to add Lon\000"
.LC27:
	.ascii	"Protocol\000"
.LC28:
	.ascii	"Unable to add Protocol\000"
	.section	.text.subghz_block_generic_serialize_common,"ax",%progbits
	.align	1
	.global	subghz_block_generic_serialize_common
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_serialize_common, %function
subghz_block_generic_serialize_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r5, r2
	mov	r7, r0
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r4
	bl	flipper_format_get_raw_stream
	bl	stream_clean
	ldr	r1, .L45
	movs	r2, #1
	mov	r0, r4
	bl	flipper_format_write_header_cstr
	cbnz	r0, .L34
	ldr	r2, .L45+4
	ldr	r1, .L45+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #1
.L35:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L34:
	ldr	r1, .L45+12
	movs	r3, #1
	adds	r2, r5, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbnz	r0, .L36
	ldr	r2, .L45+16
	ldr	r1, .L45+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #2
	b	.L35
.L36:
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	mov	r1, r6
	bl	subghz_block_generic_get_preset_name
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r1, .L45+20
	mov	r2, r0
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L37
	ldr	r2, .L45+24
	ldr	r1, .L45+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #3
	b	.L35
.L37:
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r1, .L45+28
	bl	strcmp
	cbnz	r0, .L38
	ldr	r2, .L45+32
	ldr	r1, .L45+36
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L39
	ldr	r2, .L45+40
.L44:
	ldr	r1, .L45+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #4
	b	.L35
.L39:
	ldrh	r3, [r5, #12]
	ldr	r2, [r5, #8]
	ldr	r1, .L45+44
	mov	r0, r4
	bl	flipper_format_write_hex
	cbnz	r0, .L38
	ldr	r2, .L45+48
	b	.L44
.L38:
	ldr	r1, .L45+52
	movs	r3, #1
	add	r2, r5, #16
	mov	r0, r4
	bl	flipper_format_write_float
	cbnz	r0, .L41
	ldr	r2, .L45+56
	ldr	r1, .L45+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #13
	b	.L35
.L41:
	ldr	r1, .L45+60
	movs	r3, #1
	add	r2, r5, #20
	mov	r0, r4
	bl	flipper_format_write_float
	cbnz	r0, .L42
	ldr	r2, .L45+64
	ldr	r1, .L45+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #14
	b	.L35
.L42:
	ldr	r1, .L45+68
	mov	r2, r7
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L43
	ldr	r2, .L45+72
	ldr	r1, .L45+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #5
	b	.L35
.L43:
	movs	r4, #0
	b	.L35
.L46:
	.align	2
.L45:
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC5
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
	.word	.LC28
	.size	subghz_block_generic_serialize_common, .-subghz_block_generic_serialize_common
	.section	.rodata.subghz_block_generic_serialize.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"Bit\000"
.LC30:
	.ascii	"Unable to add Bit\000"
.LC31:
	.ascii	"Key\000"
.LC32:
	.ascii	"Unable to add Key\000"
.LC33:
	.ascii	"Nice FloR-S\000"
.LC34:
	.ascii	"Data\000"
.LC35:
	.ascii	"Unable to add Data\000"
	.section	.text.subghz_block_generic_serialize,"ax",%progbits
	.align	1
	.global	subghz_block_generic_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_serialize, %function
subghz_block_generic_serialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r1
	sub	sp, sp, #20
	mov	r5, r0
	cbnz	r0, .L48
	mov	ip, #2
	.syntax unified
	sukima431:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r0, [r0]
	bl	subghz_block_generic_serialize_common
	mov	r4, r0
	cbnz	r0, .L47
	ldrh	r3, [r5, #28]
	str	r3, [sp]
	ldr	r1, .L57
	movs	r3, #1
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L50
	ldr	r2, .L57+4
	ldr	r1, .L57+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #6
.L47:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L50:
	strd	r4, r4, [sp, #8]
	ldrd	lr, ip, [r5, #8]
	add	r7, sp, #16
	mov	r3, r4
.L52:
	rsb	r0, r3, #32
	sub	r1, r3, #32
	lsr	r2, lr, r3
	lsl	r0, ip, r0
	orrs	r2, r2, r0
	lsr	r1, ip, r1
	adds	r3, r3, #8
	orrs	r2, r2, r1
	cmp	r3, #64
	strb	r2, [r7, #-1]!
	bne	.L52
	movs	r3, #8
	ldr	r1, .L57+12
	add	r2, sp, r3
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L53
	ldr	r2, .L57+16
	ldr	r1, .L57+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #7
	b	.L47
.L53:
	ldrh	r3, [r5, #28]
	cmp	r3, #72
	bne	.L47
	ldr	r1, .L57+20
	ldr	r0, [r5]
	bl	strcmp
	cmp	r0, #0
	bne	.L47
	ldr	r3, [r5, #16]
	ldr	r1, .L57+24
	ubfx	r3, r3, #4, #20
	str	r3, [sp, #4]
	add	r2, sp, #4
	movs	r3, #1
	mov	r0, r6
	bl	flipper_format_write_uint32
	cmp	r0, #0
	bne	.L47
	ldr	r2, .L57+28
	ldr	r1, .L57+8
	movs	r0, #2
	bl	furi_log_print_format
	mov	r4, #-1
	b	.L47
.L58:
	.align	2
.L57:
	.word	.LC29
	.word	.LC30
	.word	.LC13
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.size	subghz_block_generic_serialize, .-subghz_block_generic_serialize
	.section	.rodata.subghz_block_generic_deserialize.str1.1,"aMS",%progbits,1
.LC36:
	.ascii	"Rewind error\000"
.LC37:
	.ascii	"Missing Bit\000"
.LC38:
	.ascii	"Missing Key\000"
	.section	.text.subghz_block_generic_deserialize,"ax",%progbits
	.align	1
	.global	subghz_block_generic_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_deserialize, %function
subghz_block_generic_deserialize:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r5, r0
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima568:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	bl	furi_string_alloc
	movs	r7, #0
	mov	r6, r0
	mov	r0, r4
	str	r7, [sp, #4]
	bl	flipper_format_rewind
	cbnz	r0, .L61
	ldr	r2, .L68
	ldr	r1, .L68+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L66:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L61:
	ldr	r1, .L68+8
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L63
	ldr	r2, .L68+12
	ldr	r1, .L68+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #6
	b	.L66
.L63:
	ldr	r3, [sp, #4]
	strh	r3, [r5, #28]	@ movhi
	movs	r3, #8
	ldr	r1, .L68+16
	add	r2, sp, r3
	mov	r0, r4
	strd	r7, r7, [sp, #8]
	bl	flipper_format_read_hex
	cbnz	r0, .L64
	ldr	r2, .L68+20
	ldr	r1, .L68+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #7
	b	.L66
.L64:
	ldrd	r1, r3, [r5, #8]
	add	r2, sp, #8
	movs	r4, #8
.L65:
	ldrb	r0, [r2], #1	@ zero_extendqisi2
	subs	r4, r4, #1
	lsls	r3, r3, #8
	ands	r4, r4, #255
	orr	r3, r3, r1, lsr #24
	orr	r1, r0, r1, lsl #8
	bne	.L65
	strd	r1, r3, [r5, #8]
	b	.L66
.L69:
	.align	2
.L68:
	.word	.LC36
	.word	.LC13
	.word	.LC29
	.word	.LC37
	.word	.LC31
	.word	.LC38
	.size	subghz_block_generic_deserialize, .-subghz_block_generic_deserialize
	.section	.rodata.subghz_block_generic_deserialize_check_count_bit.str1.1,"aMS",%progbits,1
.LC39:
	.ascii	"Wrong number of bits in key\000"
	.section	.text.subghz_block_generic_deserialize_check_count_bit,"ax",%progbits
	.align	1
	.global	subghz_block_generic_deserialize_check_count_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_generic_deserialize_check_count_bit, %function
subghz_block_generic_deserialize_check_count_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L71
	mov	ip, #2
	.syntax unified
	sukima684:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L70
	ldrh	r3, [r4, #28]
	cmp	r3, r5
	beq	.L70
	movs	r0, #5
	ldr	r2, .L73
	ldr	r1, .L73+4
	bl	furi_log_print_format
	mvn	r0, #10
.L70:
	pop	{r3, r4, r5, pc}
.L74:
	.align	2
.L73:
	.word	.LC39
	.word	.LC13
	.size	subghz_block_generic_deserialize_check_count_bit, .-subghz_block_generic_deserialize_check_count_bit
	.global	subghz_block_generic_global
	.section	.bss.subghz_block_generic_global,"aw",%nobits
	.align	2
	.type	subghz_block_generic_global, %object
	.size	subghz_block_generic_global, 20
subghz_block_generic_global:
	.space	20
