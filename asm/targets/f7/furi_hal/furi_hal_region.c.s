@ Main firmware build of targets/f7/furi_hal/furi_hal_region.c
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
	.file	"furi_hal_region.c"
	.text
	.section	.text.furi_hal_region_init,"ax",%progbits
	.align	1
	.global	furi_hal_region_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_region_init, %function
furi_hal_region_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r3, .L2
	str	r0, [r3]
	pop	{r3, pc}
.L3:
	.align	2
.L2:
	.word	furi_hal_dynamic_region_mutex
	.size	furi_hal_region_init, .-furi_hal_region_init
	.section	.text.furi_hal_region_get,"ax",%progbits
	.align	1
	.global	furi_hal_region_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_region_get, %function
furi_hal_region_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	bl	furi_hal_version_get_hw_region
	ldr	r6, .L9
	mov	r4, r0
	mov	r1, #-1
	ldr	r0, [r6]
	bl	furi_mutex_acquire
	cbz	r0, .L5
.L8:
	mov	ip, #2
	.syntax unified
	sukima38:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	ldr	r3, .L9+4
	cmp	r4, #3
	ldr	r5, [r3]
	bhi	.L6
	cbnz	r5, .L6
	ldr	r3, .L9+8
	ldr	r5, [r3, r4, lsl #2]
.L6:
	ldr	r0, [r6]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L8
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L10:
	.align	2
.L9:
	.word	furi_hal_dynamic_region_mutex
	.word	furi_hal_dynamic_region
	.word	furi_hal_static_regions
	.size	furi_hal_region_get, .-furi_hal_region_get
	.section	.text.furi_hal_region_set,"ax",%progbits
	.align	1
	.global	furi_hal_region_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_region_set, %function
furi_hal_region_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L12
.L20:
	mov	ip, #2
	.syntax unified
	sukima86:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	ldr	r5, .L21
	mov	r1, #-1
	ldr	r0, [r5]
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L20
	ldr	r6, .L21+4
	ldr	r0, [r6]
	cbz	r0, .L14
	bl	free
.L14:
	ldr	r0, [r5]
	str	r4, [r6]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L20
	pop	{r4, r5, r6, pc}
.L22:
	.align	2
.L21:
	.word	furi_hal_dynamic_region_mutex
	.word	furi_hal_dynamic_region
	.size	furi_hal_region_set, .-furi_hal_region_set
	.section	.text.furi_hal_region_is_provisioned,"ax",%progbits
	.align	1
	.global	furi_hal_region_is_provisioned
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_region_is_provisioned, %function
furi_hal_region_is_provisioned:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_region_get
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	furi_hal_region_is_provisioned, .-furi_hal_region_is_provisioned
	.section	.rodata.furi_hal_region_get_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"--\000"
	.section	.text.furi_hal_region_get_name,"ax",%progbits
	.align	1
	.global	furi_hal_region_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_region_get_name, %function
furi_hal_region_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_region_get
	ldr	r3, .L27
	cmp	r0, #0
	it	eq
	moveq	r0, r3
	pop	{r3, pc}
.L28:
	.align	2
.L27:
	.word	.LC0
	.size	furi_hal_region_get_name, .-furi_hal_region_get_name
	.section	.text.furi_hal_region_is_frequency_allowed,"ax",%progbits
	.align	1
	.global	furi_hal_region_is_frequency_allowed
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_region_is_frequency_allowed, %function
furi_hal_region_is_frequency_allowed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_subghz_is_tx_allowed
	.size	furi_hal_region_is_frequency_allowed, .-furi_hal_region_is_frequency_allowed
	.section	.text.furi_hal_region_get_band,"ax",%progbits
	.align	1
	.global	furi_hal_region_get_band
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_region_get_band, %function
furi_hal_region_get_band:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	furi_hal_region_get
	cbz	r0, .L30
	ldrh	r1, [r0, #4]
	mov	r2, r0
	movs	r3, #0
.L32:
	cmp	r1, r3
	bhi	.L34
	movs	r0, #0
	b	.L30
.L34:
	ldr	r5, [r2, #8]
	cmp	r5, r4
	bhi	.L33
	ldr	r5, [r2, #12]
	cmp	r5, r4
	bcc	.L33
	movs	r2, #12
	mla	r0, r2, r3, r0
	adds	r0, r0, #8
.L30:
	pop	{r3, r4, r5, pc}
.L33:
	adds	r3, r3, #1
	adds	r2, r2, #12
	b	.L32
	.size	furi_hal_region_get_band, .-furi_hal_region_get_band
	.section	.text._furi_hal_region_is_frequency_allowed,"ax",%progbits
	.align	1
	.global	_furi_hal_region_is_frequency_allowed
	.syntax unified
	.thumb
	.thumb_func
	.type	_furi_hal_region_is_frequency_allowed, %function
_furi_hal_region_is_frequency_allowed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_region_get_band
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	_furi_hal_region_is_frequency_allowed, .-_furi_hal_region_is_frequency_allowed
	.section	.bss.furi_hal_dynamic_region_mutex,"aw",%nobits
	.align	2
	.type	furi_hal_dynamic_region_mutex, %object
	.size	furi_hal_dynamic_region_mutex, 4
furi_hal_dynamic_region_mutex:
	.space	4
	.section	.bss.furi_hal_dynamic_region,"aw",%nobits
	.align	2
	.type	furi_hal_dynamic_region, %object
	.size	furi_hal_dynamic_region, 4
furi_hal_dynamic_region:
	.space	4
	.section	.rodata.furi_hal_static_regions,"a"
	.align	2
	.type	furi_hal_static_regions, %object
	.size	furi_hal_static_regions, 16
furi_hal_static_regions:
	.word	furi_hal_region_zero
	.word	furi_hal_region_eu_ru
	.word	furi_hal_region_us_ca_au
	.word	furi_hal_region_jp
	.global	furi_hal_region_jp
	.section	.rodata.furi_hal_region_jp,"a"
	.align	2
	.type	furi_hal_region_jp, %object
	.size	furi_hal_region_jp, 32
furi_hal_region_jp:
	.ascii	"JP\000"
	.space	1
	.short	2
	.space	2
	.word	312000000
	.word	315250000
	.byte	12
	.byte	50
	.space	2
	.word	920500000
	.word	923500000
	.byte	12
	.byte	50
	.space	2
	.global	furi_hal_region_us_ca_au
	.section	.rodata.furi_hal_region_us_ca_au,"a"
	.align	2
	.type	furi_hal_region_us_ca_au, %object
	.size	furi_hal_region_us_ca_au, 44
furi_hal_region_us_ca_au:
	.ascii	"US\000"
	.space	1
	.short	3
	.space	2
	.word	304100000
	.word	321950000
	.byte	12
	.byte	50
	.space	2
	.word	433050000
	.word	434790000
	.byte	12
	.byte	50
	.space	2
	.word	915000000
	.word	928000000
	.byte	12
	.byte	50
	.space	2
	.global	furi_hal_region_eu_ru
	.section	.rodata.furi_hal_region_eu_ru,"a"
	.align	2
	.type	furi_hal_region_eu_ru, %object
	.size	furi_hal_region_eu_ru, 32
furi_hal_region_eu_ru:
	.ascii	"EU\000"
	.space	1
	.short	2
	.space	2
	.word	433050000
	.word	434790000
	.byte	12
	.byte	50
	.space	2
	.word	868150000
	.word	868550000
	.byte	12
	.byte	50
	.space	2
	.global	furi_hal_region_zero
	.section	.rodata.furi_hal_region_zero,"a"
	.align	2
	.type	furi_hal_region_zero, %object
	.size	furi_hal_region_zero, 20
furi_hal_region_zero:
	.ascii	"00\000"
	.space	1
	.short	1
	.space	2
	.word	0
	.word	1000000000
	.byte	12
	.byte	50
	.space	2
