@ Main firmware build of lib/subghz/subghz_setting.c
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
	.file	"subghz_setting.c"
	.text
	.section	.text.FrequencyList_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FrequencyList_reset, %function
FrequencyList_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	movs	r2, #0
	ldr	r0, [r0]
	str	r2, [r3]
.L2:
	cbnz	r0, .L3
	pop	{r4, pc}
.L3:
	ldr	r4, [r0]
	bl	free
	mov	r0, r4
	b	.L2
	.size	FrequencyList_reset, .-FrequencyList_reset
	.section	.text.FrequencyList_push_back,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FrequencyList_push_back, %function
FrequencyList_push_back:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r0, #8
	mov	r5, r1
	bl	malloc
	cbnz	r0, .L5
	bl	abort
.L5:
	ldr	r3, [r4]
	str	r3, [r0]
	str	r0, [r4]
	str	r5, [r0, #4]
	pop	{r3, r4, r5, pc}
	.size	FrequencyList_push_back, .-FrequencyList_push_back
	.section	.text.subghz_setting_load_frequencies,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_load_frequencies, %function
subghz_setting_load_frequencies:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	subs	r4, r1, #4
.L7:
	ldr	r1, [r4, #4]!
	cbnz	r1, .L8
	pop	{r3, r4, r5, pc}
.L8:
	mov	r0, r5
	bl	FrequencyList_push_back
	b	.L7
	.size	subghz_setting_load_frequencies, .-subghz_setting_load_frequencies
	.section	.text.SubGhzSettingCustomPresetItemArray_push_raw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	SubGhzSettingCustomPresetItemArray_push_raw, %function
SubGhzSettingCustomPresetItemArray_push_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrd	r3, r2, [r0]
	cmp	r3, r2
	mov	r4, r0
	bcc	.L10
	cmp	r2, #8
	mov	r3, r2
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r5, r3, #1
	bcc	.L11
.L13:
	bl	abort
.L11:
	ldr	r2, .L18
	cmp	r5, r2
	bhi	.L13
	movs	r1, #24
	ldr	r0, [r0, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L13
	strd	r5, r0, [r4, #4]
.L10:
	ldr	r3, [r4]
	ldr	r2, [r4, #8]
	adds	r1, r3, #1
	movs	r0, #12
	str	r1, [r4]
	mla	r0, r0, r3, r2
	pop	{r3, r4, r5, pc}
.L19:
	.align	2
.L18:
	.word	357913941
	.size	SubGhzSettingCustomPresetItemArray_push_raw, .-SubGhzSettingCustomPresetItemArray_push_raw
	.section	.text.subghz_setting_load_default_preset.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_load_default_preset.isra.0, %function
subghz_setting_load_default_preset.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r2
	bl	SubGhzSettingCustomPresetItemArray_push_raw
	mov	r5, r0
	bl	furi_string_alloc
	mov	r1, r4
	str	r0, [r5]
	bl	furi_string_set_str
	movs	r3, #0
.L21:
	ldrb	r2, [r6, r3]	@ zero_extendqisi2
	cbnz	r2, .L22
	add	r4, r3, #10
	str	r4, [r5, #8]
	mov	r0, r4
	bl	malloc
	mov	r2, r4
	str	r0, [r5, #4]
	mov	r1, r6
	pop	{r4, r5, r6, lr}
	b	memcpy
.L22:
	adds	r3, r3, #2
	b	.L21
	.size	subghz_setting_load_default_preset.isra.0, .-subghz_setting_load_default_preset.isra.0
	.section	.rodata.subghz_setting_load_default_region.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"AM270\000"
.LC1:
	.ascii	"AM650\000"
.LC2:
	.ascii	"FM238\000"
.LC3:
	.ascii	"FM476\000"
.LC4:
	.ascii	"FM12K\000"
	.section	.text.subghz_setting_load_default_region,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_load_default_region, %function
subghz_setting_load_default_region:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	bl	FrequencyList_reset
	adds	r0, r4, #4
	bl	FrequencyList_reset
	ldr	r6, [r4, #8]
	movs	r5, #0
	mov	r8, #12
.L25:
	ldr	r3, [r6]
	cmp	r3, r5
	bls	.L24
	ldr	r2, [r6, #8]
	mul	r3, r8, r5
	adds	r7, r2, r3
	ldr	r0, [r2, r3]
	bl	furi_string_free
	ldr	r0, [r7, #4]
	bl	free
	adds	r5, r5, #1
	b	.L25
.L24:
	ldr	r0, [r4, #8]
	ldr	r2, .L26
	ldr	r1, .L26+4
	movs	r3, #0
	str	r3, [r0]
	bl	subghz_setting_load_default_preset.isra.0
	ldr	r0, [r4, #8]
	ldr	r2, .L26+8
	ldr	r1, .L26+12
	bl	subghz_setting_load_default_preset.isra.0
	ldr	r0, [r4, #8]
	ldr	r2, .L26+16
	ldr	r1, .L26+20
	bl	subghz_setting_load_default_preset.isra.0
	ldr	r0, [r4, #8]
	ldr	r2, .L26+24
	ldr	r1, .L26+28
	bl	subghz_setting_load_default_preset.isra.0
	ldr	r0, [r4, #8]
	ldr	r2, .L26+32
	ldr	r1, .L26+36
	pop	{r4, r5, r6, r7, r8, lr}
	b	subghz_setting_load_default_preset.isra.0
.L27:
	.align	2
.L26:
	.word	subghz_device_cc1101_preset_ook_270khz_async_regs
	.word	.LC0
	.word	subghz_device_cc1101_preset_ook_650khz_async_regs
	.word	.LC1
	.word	subghz_device_cc1101_preset_2fsk_dev2_38khz_async_regs
	.word	.LC2
	.word	subghz_device_cc1101_preset_2fsk_dev47_6khz_async_regs
	.word	.LC3
	.word	subghz_device_cc1101_preset_2fsk_dev12khz_async_regs
	.word	.LC4
	.size	subghz_setting_load_default_region, .-subghz_setting_load_default_region
	.section	.text.FrequencyList_size.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FrequencyList_size.isra.0, %function
FrequencyList_size.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	movs	r0, #0
.L29:
	cbnz	r3, .L30
	bx	lr
.L30:
	ldr	r3, [r3]
	adds	r0, r0, #1
	b	.L29
	.size	FrequencyList_size.isra.0, .-FrequencyList_size.isra.0
	.section	.text.FrequencyList_get.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FrequencyList_get.isra.0, %function
FrequencyList_get.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r0
	bl	FrequencyList_size.isra.0
.L36:
	subs	r0, r0, #1
	cmp	r0, r1
	beq	.L35
	ldr	r2, [r2]
	b	.L36
.L35:
	adds	r0, r2, #4
	pop	{r3, pc}
	.size	FrequencyList_get.isra.0, .-FrequencyList_get.isra.0
	.section	.text.subghz_setting_alloc,"ax",%progbits
	.align	1
	.global	subghz_setting_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_alloc, %function
subghz_setting_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #12
	bl	malloc
	movs	r5, #0
	mov	r4, r0
	strd	r5, r5, [r0]
	movs	r0, #12
	bl	malloc
	strd	r5, r5, [r0]
	str	r0, [r4, #8]
	str	r5, [r0, #8]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	subghz_setting_alloc, .-subghz_setting_alloc
	.section	.text.subghz_setting_free,"ax",%progbits
	.align	1
	.global	subghz_setting_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_free, %function
subghz_setting_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima319:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	bl	FrequencyList_reset
	adds	r0, r4, #4
	bl	FrequencyList_reset
	ldr	r6, [r4, #8]
	movs	r5, #0
	mov	r8, #12
.L41:
	ldr	r3, [r6]
	cmp	r3, r5
	bls	.L40
	ldr	r2, [r6, #8]
	mul	r3, r8, r5
	adds	r7, r2, r3
	ldr	r0, [r2, r3]
	bl	furi_string_free
	ldr	r0, [r7, #4]
	bl	free
	adds	r5, r5, #1
	b	.L41
.L40:
	ldr	r5, [r4, #8]
	movs	r6, #0
	ldr	r0, [r5, #8]
	str	r6, [r5]
	bl	free
	movs	r3, #1
	ldr	r0, [r4, #8]
	strd	r3, r6, [r5, #4]
	bl	free
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	free
	.size	subghz_setting_free, .-subghz_setting_free
	.section	.text.subghz_setting_load_default,"ax",%progbits
	.align	1
	.global	subghz_setting_load_default
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_load_default, %function
subghz_setting_load_default:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	subghz_setting_load_default_region
	.size	subghz_setting_load_default, .-subghz_setting_load_default
	.section	.text.subghz_setting_set_default_frequency,"ax",%progbits
	.align	1
	.global	subghz_setting_set_default_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_set_default_frequency, %function
subghz_setting_set_default_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0]
	orr	r0, r1, #-2147483648
.L44:
	cbz	r2, .L43
	ldr	r3, [r2, #4]
	bic	r3, r3, #-2147483648
	cmp	r3, r1
	it	eq
	moveq	r3, r0
	str	r3, [r2, #4]
	ldr	r2, [r2]
	b	.L44
.L43:
	bx	lr
	.size	subghz_setting_set_default_frequency, .-subghz_setting_set_default_frequency
	.section	.text.subghz_setting_get_frequency_count,"ax",%progbits
	.align	1
	.global	subghz_setting_get_frequency_count
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_frequency_count, %function
subghz_setting_get_frequency_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L49
	mov	ip, #2
	.syntax unified
	sukima406:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	FrequencyList_size.isra.0
	.size	subghz_setting_get_frequency_count, .-subghz_setting_get_frequency_count
	.section	.text.subghz_setting_get_hopper_frequency_count,"ax",%progbits
	.align	1
	.global	subghz_setting_get_hopper_frequency_count
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_hopper_frequency_count, %function
subghz_setting_get_hopper_frequency_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L51
	mov	ip, #2
	.syntax unified
	sukima426:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	pop	{r3, lr}
	ldr	r0, [r0, #4]
	b	FrequencyList_size.isra.0
	.size	subghz_setting_get_hopper_frequency_count, .-subghz_setting_get_hopper_frequency_count
	.section	.text.subghz_setting_get_preset_count,"ax",%progbits
	.align	1
	.global	subghz_setting_get_preset_count
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_preset_count, %function
subghz_setting_get_preset_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima446:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	ldr	r3, [r0, #8]
	ldr	r0, [r3]
	pop	{r3, pc}
	.size	subghz_setting_get_preset_count, .-subghz_setting_get_preset_count
	.section	.text.subghz_setting_get_preset_name,"ax",%progbits
	.align	1
	.global	subghz_setting_get_preset_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_preset_name, %function
subghz_setting_get_preset_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L55
	mov	ip, #2
	.syntax unified
	sukima468:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	ldr	r3, [r0, #8]
	ldr	r2, [r3]
	ldr	r3, [r3, #8]
	cmp	r1, r2
	it	cs
	movcs	r1, #0
	movs	r2, #12
	muls	r1, r2, r1
	ldr	r0, [r3, r1]
	pop	{r3, lr}
	b	furi_string_get_cstr
	.size	subghz_setting_get_preset_name, .-subghz_setting_get_preset_name
	.section	.rodata.subghz_setting_get_inx_preset_by_name.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"SubGhz: No name preset.\000"
	.section	.text.subghz_setting_get_inx_preset_by_name,"ax",%progbits
	.align	1
	.global	subghz_setting_get_inx_preset_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_inx_preset_by_name, %function
subghz_setting_get_inx_preset_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	cbnz	r0, .L58
	mov	ip, #2
.L65:
	.syntax unified
	sukima498:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	ldr	r6, [r0, #8]
	movs	r4, #0
	movs	r7, #12
.L59:
	ldr	r3, [r6]
	cmp	r4, r3
	bcs	.L60
	ldr	r2, [r6, #8]
	mul	r3, r7, r4
	ldr	r0, [r2, r3]
	bl	furi_string_get_cstr
	mov	r1, r5
	bl	strcmp
	cbnz	r0, .L64
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L64:
	adds	r4, r4, #1
	b	.L59
.L60:
	ldr	ip, .L66
	b	.L65
.L67:
	.align	2
.L66:
	.word	.LC5
	.size	subghz_setting_get_inx_preset_by_name, .-subghz_setting_get_inx_preset_by_name
	.section	.rodata.subghz_setting_load_custom_preset.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Custom_preset_data\000"
@ Furi log format
.LC7:
	.ascii	"Integrity error Custom_preset_data\000"
.LC8:
	.ascii	"SubGhzSetting\000"
@ Furi log format
.LC9:
	.ascii	"Missing Custom_preset_data\000"
	.section	.text.subghz_setting_load_custom_preset,"ax",%progbits
	.align	1
	.global	subghz_setting_load_custom_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_load_custom_preset, %function
subghz_setting_load_custom_preset:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r2
	cbnz	r0, .L69
.L80:
	mov	ip, #2
	.syntax unified
	sukima556:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	cmp	r1, #0
	beq	.L80
	ldr	r0, [r0, #8]
	bl	SubGhzSettingCustomPresetItemArray_push_raw
	mov	r5, r0
	bl	furi_string_alloc
	mov	r1, r4
	str	r0, [r5]
	bl	furi_string_set_str
	ldr	r1, .L81
	add	r2, sp, #4
	mov	r0, r6
	bl	flipper_format_get_value_count
	cbnz	r0, .L71
.L75:
	movs	r0, #0
.L72:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L71:
	ldr	r4, [sp, #4]
	cbz	r4, .L73
	lsls	r3, r4, #31
	bpl	.L74
.L73:
	ldr	r2, .L81+4
.L79:
	ldr	r1, .L81+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L75
.L74:
	str	r4, [r5, #8]
	mov	r0, r4
	bl	malloc
	ldr	r1, .L81
	str	r0, [r5, #4]
	mov	r2, r0
	uxth	r3, r4
	mov	r0, r6
	bl	flipper_format_read_hex
	cmp	r0, #0
	bne	.L72
	ldr	r2, .L81+12
	b	.L79
.L82:
	.align	2
.L81:
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	subghz_setting_load_custom_preset, .-subghz_setting_load_custom_preset
	.section	.rodata.subghz_setting_load.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"storage\000"
@ Furi log format
.LC11:
	.ascii	"File is not used %s\000"
@ Furi log format
.LC12:
	.ascii	"Missing or incorrect header\000"
.LC13:
	.ascii	"Flipper SubGhz Setting File\000"
@ Furi log format
.LC14:
	.ascii	"Type or version mismatch\000"
.LC15:
	.ascii	"Add_standard_frequencies\000"
@ Furi log format
.LC16:
	.ascii	"Skipping standard frequencies\000"
@ Furi log format
.LC17:
	.ascii	"Adding standard frequencies\000"
@ Furi log format
.LC18:
	.ascii	"Rewind error\000"
@ Furi log format
.LC19:
	.ascii	"Frequency loaded %lu\000"
@ Furi log format
.LC20:
	.ascii	"Frequency not supported %lu\000"
.LC21:
	.ascii	"Frequency\000"
@ Furi log format
.LC22:
	.ascii	"Hopper frequency loaded %lu\000"
@ Furi log format
.LC23:
	.ascii	"Hopper frequency not supported %lu\000"
.LC24:
	.ascii	"Hopper_frequency\000"
.LC25:
	.ascii	"Default_frequency\000"
@ Furi log format
.LC26:
	.ascii	"Custom preset loaded %s\000"
.LC27:
	.ascii	"Custom_preset_name\000"
@ Furi log format
.LC28:
	.ascii	"Empty static frequency list, loading de"
	.ascii	"fault ones\000"
@ Furi log format
.LC29:
	.ascii	"Empty hopper frequency list, loading de"
	.ascii	"fault ones\000"
	.section	.text.subghz_setting_load,"ax",%progbits
	.align	1
	.global	subghz_setting_load
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_load, %function
subghz_setting_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r1
	mov	r5, r0
	cbnz	r0, .L84
	mov	ip, #2
	.syntax unified
	sukima650:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	ldr	r0, .L120
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r4, r0
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r5
	bl	subghz_setting_load_default_region
	add	r8, r5, #4
	cbz	r7, .L86
	mov	r1, r7
	mov	r0, r4
	bl	flipper_format_file_open_existing
	cbnz	r0, .L87
	ldr	r2, .L120+4
	ldr	r1, .L120+8
	mov	r3, r7
	movs	r0, #4
	bl	furi_log_print_format
.L86:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L120
	bl	furi_record_close
	ldr	r0, [r5]
	bl	FrequencyList_size.isra.0
	cbnz	r0, .L106
	ldr	r1, .L120+8
	ldr	r2, .L120+12
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r1, .L120+16
	mov	r0, r5
	bl	subghz_setting_load_frequencies
.L106:
	ldr	r0, [r5, #4]
	bl	FrequencyList_size.isra.0
	cbnz	r0, .L83
	ldr	r1, .L120+8
	ldr	r2, .L120+20
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r1, .L120+24
	mov	r0, r8
	bl	subghz_setting_load_frequencies
.L83:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L87:
	add	r2, sp, #4
	mov	r1, r6
	mov	r0, r4
	bl	flipper_format_read_header
	cbnz	r0, .L88
	ldr	r2, .L120+28
.L119:
	ldr	r1, .L120+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L86
.L88:
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r1, .L120+32
	bl	strcmp
	cbnz	r0, .L89
	ldr	r3, [sp, #4]
	cmp	r3, #1
	beq	.L90
.L89:
	ldr	r2, .L120+36
	b	.L119
.L90:
	ldr	r1, .L120+40
	strb	r3, [sp, #3]
	add	r2, sp, #3
	mov	r0, r4
	bl	flipper_format_read_bool
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L91
	ldr	r2, .L120+44
	ldr	r1, .L120+8
	movs	r0, #4
	bl	furi_log_print_format
.L92:
	mov	r0, r4
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L98
	ldr	r9, .L120+72
	ldr	r10, .L120+76
	ldr	r7, .L120+8
.L93:
	movs	r3, #1
	add	r2, sp, #4
	mov	r1, r9
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	bne	.L96
	mov	r0, r4
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L98
	ldr	r9, .L120+80
	ldr	r10, .L120+84
	ldr	r7, .L120+8
.L97:
	movs	r3, #1
	add	r2, sp, #4
	mov	r1, r9
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	bne	.L101
	mov	r0, r4
	bl	flipper_format_rewind
	cmp	r0, #0
	beq	.L98
	ldr	r1, .L120+48
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbz	r0, .L102
	ldr	r1, [sp, #4]
	mov	r0, r5
	bl	subghz_setting_set_default_frequency
.L102:
	mov	r0, r4
	bl	flipper_format_rewind
	cbz	r0, .L98
	mov	r0, r6
	bl	furi_string_reset
	ldr	r7, .L120+52
	ldr	r9, .L120+88
	ldr	r10, .L120+8
.L103:
	mov	r2, r6
	mov	r1, r7
	mov	r0, r4
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L86
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r9
	mov	r3, r0
	mov	r1, r10
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r5
	bl	subghz_setting_load_custom_preset
	b	.L103
.L91:
	ldr	r2, .L120+56
	ldr	r1, .L120+8
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r5
	ldr	r1, .L120+16
	bl	subghz_setting_load_frequencies
	ldr	r1, .L120+24
	mov	r0, r8
	bl	subghz_setting_load_frequencies
	b	.L92
.L98:
	ldr	r2, .L120+60
	b	.L119
.L96:
	ldr	r0, [sp, #4]
	bl	furi_hal_subghz_is_frequency_valid
	ldr	r3, [sp, #4]
	cbz	r0, .L94
	mov	r1, r7
	ldr	r2, .L120+64
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r1, [sp, #4]
	mov	r0, r5
	bl	FrequencyList_push_back
	b	.L93
.L94:
	mov	r2, r10
	mov	r1, r7
	movs	r0, #2
	bl	furi_log_print_format
	b	.L93
.L101:
	ldr	r0, [sp, #4]
	bl	furi_hal_subghz_is_frequency_valid
	ldr	r3, [sp, #4]
	cbz	r0, .L99
	mov	r1, r7
	ldr	r2, .L120+68
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r1, [sp, #4]
	mov	r0, r8
	bl	FrequencyList_push_back
	b	.L97
.L99:
	mov	r2, r10
	mov	r1, r7
	movs	r0, #2
	bl	furi_log_print_format
	b	.L97
.L121:
	.align	2
.L120:
	.word	.LC10
	.word	.LC11
	.word	.LC8
	.word	.LC28
	.word	subghz_frequency_list
	.word	.LC29
	.word	subghz_hopper_frequency_list
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC25
	.word	.LC27
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC22
	.word	.LC21
	.word	.LC20
	.word	.LC24
	.word	.LC23
	.word	.LC26
	.size	subghz_setting_load, .-subghz_setting_load
	.section	.text.subghz_setting_delete_custom_preset,"ax",%progbits
	.align	1
	.global	subghz_setting_delete_custom_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_delete_custom_preset, %function
subghz_setting_delete_custom_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r1
	mov	r5, r0
	cbnz	r0, .L123
.L129:
	mov	ip, #2
	.syntax unified
	sukima988:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	cmp	r1, #0
	beq	.L129
	ldr	r9, [r0, #8]
	ldr	r4, [r9]
	mov	r8, #12
	subs	r4, r4, #1
.L125:
	ldr	r3, [r9]
	cmp	r3, r4
	bhi	.L127
	movs	r0, #0
	b	.L126
.L127:
	ldr	r10, [r9, #8]
	mul	r6, r8, r4
	add	fp, r10, r6
	ldr	r0, [r10, r6]
	bl	furi_string_get_cstr
	mov	r1, r7
	bl	strcmp
	subs	r3, r4, #1
	cbnz	r0, .L128
	ldr	r0, [r10, r6]
	bl	furi_string_free
	ldr	r0, [fp, #4]
	bl	free
	ldr	r5, [r5, #8]
	ldr	r2, [r5]
	ldr	r0, [r5, #8]
	subs	r2, r2, r4
	mul	r2, r8, r2
	add	r1, r6, #12
	add	r1, r1, r0
	subs	r2, r2, #12
	add	r0, r0, r6
	bl	memmove
	ldr	r3, [r5]
	subs	r3, r3, #1
	str	r3, [r5]
	movs	r0, #1
.L126:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L128:
	mov	r4, r3
	b	.L125
	.size	subghz_setting_delete_custom_preset, .-subghz_setting_delete_custom_preset
	.section	.text.subghz_setting_get_preset_data,"ax",%progbits
	.align	1
	.global	subghz_setting_get_preset_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_preset_data, %function
subghz_setting_get_preset_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L131
	mov	ip, #2
	.syntax unified
	sukima1065:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L131:
	ldr	r3, [r0, #8]
	ldr	r3, [r3, #8]
	movs	r2, #12
	mla	r1, r2, r1, r3
	ldr	r0, [r1, #4]
	pop	{r3, pc}
	.size	subghz_setting_get_preset_data, .-subghz_setting_get_preset_data
	.section	.text.subghz_setting_get_preset_data_size,"ax",%progbits
	.align	1
	.global	subghz_setting_get_preset_data_size
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_preset_data_size, %function
subghz_setting_get_preset_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L133
	mov	ip, #2
	.syntax unified
	sukima1091:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L133:
	ldr	r3, [r0, #8]
	ldr	r3, [r3, #8]
	movs	r2, #12
	mla	r1, r2, r1, r3
	ldr	r0, [r1, #8]
	pop	{r3, pc}
	.size	subghz_setting_get_preset_data_size, .-subghz_setting_get_preset_data_size
	.section	.text.subghz_setting_get_preset_data_by_name,"ax",%progbits
	.align	1
	.global	subghz_setting_get_preset_data_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_preset_data_by_name, %function
subghz_setting_get_preset_data_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L135
	mov	ip, #2
	.syntax unified
	sukima1117:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L135:
	ldr	r4, [r0, #8]
	bl	subghz_setting_get_inx_preset_by_name
	ldr	r3, [r4, #8]
	movs	r2, #12
	mla	r3, r2, r0, r3
	ldr	r0, [r3, #4]
	pop	{r4, pc}
	.size	subghz_setting_get_preset_data_by_name, .-subghz_setting_get_preset_data_by_name
	.section	.text.subghz_setting_get_frequency,"ax",%progbits
	.align	1
	.global	subghz_setting_get_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_frequency, %function
subghz_setting_get_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L137
	mov	ip, #2
	.syntax unified
	sukima1145:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L137:
	ldr	r4, [r0]
	mov	r0, r4
	bl	FrequencyList_size.isra.0
	cmp	r0, r1
	bls	.L139
	mov	r0, r4
	bl	FrequencyList_get.isra.0
	ldr	r0, [r0]
	bic	r0, r0, #-2147483648
.L136:
	pop	{r4, pc}
.L139:
	movs	r0, #0
	b	.L136
	.size	subghz_setting_get_frequency, .-subghz_setting_get_frequency
	.section	.text.subghz_setting_get_hopper_frequency,"ax",%progbits
	.align	1
	.global	subghz_setting_get_hopper_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_hopper_frequency, %function
subghz_setting_get_hopper_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L141
	mov	ip, #2
	.syntax unified
	sukima1183:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L141:
	ldr	r4, [r0, #4]
	mov	r0, r4
	bl	FrequencyList_size.isra.0
	cmp	r0, r1
	bls	.L143
	mov	r0, r4
	bl	FrequencyList_get.isra.0
	ldr	r0, [r0]
.L140:
	pop	{r4, pc}
.L143:
	movs	r0, #0
	b	.L140
	.size	subghz_setting_get_hopper_frequency, .-subghz_setting_get_hopper_frequency
	.section	.text.subghz_setting_get_frequency_default_index,"ax",%progbits
	.align	1
	.global	subghz_setting_get_frequency_default_index
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_frequency_default_index, %function
subghz_setting_get_frequency_default_index:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbz	r0, .L145
	ldr	r4, [r0]
	movs	r1, #0
.L146:
	mov	r0, r4
	bl	FrequencyList_size.isra.0
	cmp	r0, r1
	bhi	.L148
	movs	r1, #0
.L144:
	mov	r0, r1
	pop	{r4, pc}
.L145:
	mov	ip, #2
	.syntax unified
	sukima1240:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L148:
	mov	r0, r4
	bl	FrequencyList_get.isra.0
	ldr	r3, [r0]
	cmp	r3, #0
	blt	.L144
	adds	r1, r1, #1
	b	.L146
	.size	subghz_setting_get_frequency_default_index, .-subghz_setting_get_frequency_default_index
	.section	.text.subghz_setting_get_default_frequency,"ax",%progbits
	.align	1
	.global	subghz_setting_get_default_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_get_default_frequency, %function
subghz_setting_get_default_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L150
	mov	ip, #2
	.syntax unified
	sukima1266:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L150:
	bl	subghz_setting_get_frequency_default_index
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	b	subghz_setting_get_frequency
	.size	subghz_setting_get_default_frequency, .-subghz_setting_get_default_frequency
	.section	.rodata.subghz_setting_customs_presets_to_log.str1.1,"aMS",%progbits,1
@ Furi log format
.LC30:
	.ascii	"Logging loaded presets allow only Debug"
	.ascii	" build\000"
	.section	.text.subghz_setting_customs_presets_to_log,"ax",%progbits
	.align	1
	.global	subghz_setting_customs_presets_to_log
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_customs_presets_to_log, %function
subghz_setting_customs_presets_to_log:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r2, .L152
	ldr	r1, .L152+4
	movs	r0, #4
	bl	furi_log_print_format
	movs	r0, #0
	pop	{r3, pc}
.L153:
	.align	2
.L152:
	.word	.LC30
	.word	.LC8
	.size	subghz_setting_customs_presets_to_log, .-subghz_setting_customs_presets_to_log
	.section	.rodata.subghz_hopper_frequency_list,"a"
	.align	2
	.type	subghz_hopper_frequency_list, %object
	.size	subghz_hopper_frequency_list, 28
subghz_hopper_frequency_list:
	.word	315000000
	.word	390000000
	.word	430500000
	.word	433920000
	.word	434420000
	.word	868350000
	.word	0
	.section	.rodata.subghz_frequency_list,"a"
	.align	2
	.type	subghz_frequency_list, %object
	.size	subghz_frequency_list, 252
subghz_frequency_list:
	.word	300000000
	.word	302757000
	.word	303000000
	.word	303875000
	.word	303900000
	.word	304250000
	.word	307000000
	.word	307500000
	.word	307800000
	.word	309000000
	.word	310000000
	.word	312000000
	.word	312100000
	.word	312200000
	.word	313000000
	.word	313850000
	.word	314000000
	.word	314350000
	.word	314980000
	.word	315000000
	.word	318000000
	.word	320000000
	.word	320150000
	.word	330000000
	.word	345000000
	.word	348000000
	.word	350000000
	.word	387000000
	.word	390000000
	.word	418000000
	.word	430000000
	.word	430500000
	.word	431000000
	.word	431500000
	.word	433075000
	.word	433220000
	.word	433420000
	.word	433657070
	.word	433889000
	.word	-1713563648
	.word	434075000
	.word	434176948
	.word	434190000
	.word	434390000
	.word	434420000
	.word	434620000
	.word	434775000
	.word	438900000
	.word	440175000
	.word	462750000
	.word	464000000
	.word	467750000
	.word	779000000
	.word	868350000
	.word	868400000
	.word	868460000
	.word	868800000
	.word	868950000
	.word	906400000
	.word	915000000
	.word	925000000
	.word	928000000
	.word	0
