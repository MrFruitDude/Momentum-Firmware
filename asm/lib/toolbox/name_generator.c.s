@ Main firmware build of lib/toolbox/name_generator.c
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
	.file	"name_generator.c"
	.text
	.section	.rodata.name_generator_make_random_prefixed.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s-%s_%s\000"
.LC1:
	.ascii	"%s_%s-%s\000"
.LC2:
	.ascii	"%s-%s\000"
	.section	.text.name_generator_make_random_prefixed,"ax",%progbits
	.align	1
	.global	name_generator_make_random_prefixed
	.syntax unified
	.thumb
	.thumb_func
	.type	name_generator_make_random_prefixed, %function
name_generator_make_random_prefixed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r9, r3
	mov	r4, r0
	cbnz	r0, .L2
.L9:
	mov	ip, #2
	.syntax unified
	sukima15:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r1, #0
	beq	.L9
	bl	rand
	mov	r8, #19
	udiv	r3, r0, r8
	mls	r6, r3, r8, r0
	bl	rand
	ldr	r2, .L10
	udiv	r3, r0, r8
	mls	r0, r3, r8, r0
	ldr	r3, .L10+4
	cbz	r7, .L4
	ldr	r3, [r3, r6, lsl #2]
	ldr	r2, [r2, r0, lsl #2]
	cmp	r9, #0
	beq	.L5
	strd	r2, r7, [sp]
	ldr	r2, .L10+8
.L8:
	mov	r1, r5
	mov	r0, r4
	bl	snprintf
.L6:
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r2, .L10+12
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	and	r2, r2, #3
	cmp	r2, #2
	itt	eq
	subeq	r3, r3, #32
	strbeq	r3, [r4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L5:
	strd	r3, r2, [sp]
	ldr	r2, .L10+16
	mov	r3, r7
	b	.L8
.L4:
	ldr	r2, [r2, r0, lsl #2]
	str	r2, [sp]
	ldr	r3, [r3, r6, lsl #2]
	ldr	r2, .L10+20
	mov	r1, r5
	mov	r0, r4
	bl	snprintf
	b	.L6
.L11:
	.align	2
.L10:
	.word	name_generator_right
	.word	name_generator_left
	.word	.LC0
	.word	_ctype_+1
	.word	.LC1
	.word	.LC2
	.size	name_generator_make_random_prefixed, .-name_generator_make_random_prefixed
	.section	.text.name_generator_make_random,"ax",%progbits
	.align	1
	.global	name_generator_make_random
	.syntax unified
	.thumb
	.thumb_func
	.type	name_generator_make_random, %function
name_generator_make_random:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L13
	movs	r2, #0
	ldrb	r3, [r3, #82]	@ zero_extendqisi2
	b	name_generator_make_random_prefixed
.L14:
	.align	2
.L13:
	.word	momentum_settings
	.size	name_generator_make_random, .-name_generator_make_random
	.section	.rodata.name_generator_make_detailed_datetime.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"%.4d-%.2d-%.2d_%.2d,%.2d,%.2d_%s\000"
.LC4:
	.ascii	"%s_%.4d-%.2d-%.2d_%.2d,%.2d,%.2d\000"
.LC5:
	.ascii	"%.4d-%.2d-%.2d_%.2d,%.2d,%.2d\000"
	.section	.text.name_generator_make_detailed_datetime,"ax",%progbits
	.align	1
	.global	name_generator_make_detailed_datetime
	.syntax unified
	.thumb
	.thumb_func
	.type	name_generator_make_detailed_datetime, %function
name_generator_make_detailed_datetime:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #44
	mov	r5, r1
	ldrb	r7, [sp, #64]	@ zero_extendqisi2
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L16
.L25:
	mov	ip, #2
	.syntax unified
	sukima129:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	cmp	r1, #0
	beq	.L25
	cbz	r3, .L18
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	ldrh	r3, [r3, #8]	@ unaligned
	add	r2, sp, #28
	stmia	r2!, {r0, r1}
	strh	r3, [r2]	@ unaligned
.L19:
	ldrh	r3, [sp, #34]
	ldrb	r2, [sp, #32]	@ zero_extendqisi2
	ldrb	r1, [sp, #31]	@ zero_extendqisi2
	ldrb	r0, [sp, #28]	@ zero_extendqisi2
	ldrb	ip, [sp, #29]	@ zero_extendqisi2
	ldrb	lr, [sp, #30]	@ zero_extendqisi2
	cbz	r6, .L20
	cbz	r7, .L21
	strd	lr, r6, [sp, #16]
	strd	r0, ip, [sp, #8]
	strd	r2, r1, [sp]
	ldr	r2, .L26
.L24:
	mov	r1, r5
	mov	r0, r4
	bl	snprintf
.L22:
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r2, .L26+4
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	and	r2, r2, #3
	cmp	r2, #2
	itt	eq
	subeq	r3, r3, #32
	strbeq	r3, [r4]
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L18:
	add	r0, sp, #28
	bl	furi_hal_rtc_get_datetime
	b	.L19
.L21:
	strd	r3, r2, [sp]
	strd	ip, lr, [sp, #16]
	strd	r1, r0, [sp, #8]
	ldr	r2, .L26+8
	mov	r3, r6
	b	.L24
.L20:
	strd	r1, r0, [sp, #4]
	str	r2, [sp]
	strd	ip, lr, [sp, #12]
	ldr	r2, .L26+12
	mov	r1, r5
	mov	r0, r4
	bl	snprintf
	b	.L22
.L27:
	.align	2
.L26:
	.word	.LC3
	.word	_ctype_+1
	.word	.LC4
	.word	.LC5
	.size	name_generator_make_detailed_datetime, .-name_generator_make_detailed_datetime
	.section	.text.name_generator_make_auto_datetime,"ax",%progbits
	.align	1
	.global	name_generator_make_auto_datetime
	.syntax unified
	.thumb
	.thumb_func
	.type	name_generator_make_auto_datetime, %function
name_generator_make_auto_datetime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	movs	r0, #128
	mov	r7, r3
	mov	r5, r1
	mov	r6, r2
	bl	furi_hal_rtc_is_flag_set
	ldr	r3, .L32
	ldrb	r3, [r3, #82]	@ zero_extendqisi2
	cbnz	r0, .L29
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r7
	mov	r1, r5
	mov	r0, r4
	bl	name_generator_make_detailed_datetime
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L29:
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	name_generator_make_random_prefixed
.L33:
	.align	2
.L32:
	.word	momentum_settings
	.size	name_generator_make_auto_datetime, .-name_generator_make_auto_datetime
	.section	.text.name_generator_make_auto,"ax",%progbits
	.align	1
	.global	name_generator_make_auto
	.syntax unified
	.thumb
	.thumb_func
	.type	name_generator_make_auto, %function
name_generator_make_auto:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	b	name_generator_make_auto_datetime
	.size	name_generator_make_auto, .-name_generator_make_auto
	.section	.text.name_generator_make_auto_basic,"ax",%progbits
	.align	1
	.global	name_generator_make_auto_basic
	.syntax unified
	.thumb
	.thumb_func
	.type	name_generator_make_auto_basic, %function
name_generator_make_auto_basic:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	movs	r0, #128
	mov	r5, r1
	mov	r6, r2
	bl	furi_hal_rtc_is_flag_set
	mov	r3, r0
	cbnz	r0, .L36
	ldr	r2, .L39
	ldrb	r2, [r2, #82]	@ zero_extendqisi2
	str	r2, [sp]
	mov	r1, r5
	mov	r2, r6
	mov	r0, r4
	bl	name_generator_make_detailed_datetime
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L36:
	mov	r1, r5
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	name_generator_make_random
.L40:
	.align	2
.L39:
	.word	momentum_settings
	.size	name_generator_make_auto_basic, .-name_generator_make_auto_basic
	.section	.text.name_generator_make_detailed,"ax",%progbits
	.align	1
	.global	name_generator_make_detailed
	.syntax unified
	.thumb
	.thumb_func
	.type	name_generator_make_detailed, %function
name_generator_make_detailed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r3, .L42
	ldrb	r3, [r3, #82]	@ zero_extendqisi2
	str	r3, [sp]
	movs	r3, #0
	bl	name_generator_make_detailed_datetime
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L43:
	.align	2
.L42:
	.word	momentum_settings
	.size	name_generator_make_detailed, .-name_generator_make_detailed
	.global	name_generator_right
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"bidet\000"
.LC7:
	.ascii	"sus\000"
.LC8:
	.ascii	"fed\000"
.LC9:
	.ascii	"moroder\000"
.LC10:
	.ascii	"bobr\000"
.LC11:
	.ascii	"chomik\000"
.LC12:
	.ascii	"sidorovich\000"
.LC13:
	.ascii	"stalker\000"
.LC14:
	.ascii	"yapper\000"
.LC15:
	.ascii	"bnuuy\000"
.LC16:
	.ascii	"jezyk\000"
.LC17:
	.ascii	"juzyk\000"
.LC18:
	.ascii	"cult\000"
.LC19:
	.ascii	"pp\000"
.LC20:
	.ascii	"zalaz\000"
.LC21:
	.ascii	"breeky\000"
.LC22:
	.ascii	"bunker\000"
.LC23:
	.ascii	"pingwin\000"
.LC24:
	.ascii	"kot\000"
	.section	.rodata.name_generator_right,"a"
	.align	2
	.type	name_generator_right, %object
	.size	name_generator_right, 76
name_generator_right:
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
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
	.global	name_generator_left
	.section	.rodata.str1.1
.LC25:
	.ascii	"super\000"
.LC26:
	.ascii	"big\000"
.LC27:
	.ascii	"little\000"
.LC28:
	.ascii	"liquid\000"
.LC29:
	.ascii	"qq\000"
.LC30:
	.ascii	"cheeky\000"
.LC31:
	.ascii	"thick\000"
.LC32:
	.ascii	"sneaky\000"
.LC33:
	.ascii	"silly\000"
.LC34:
	.ascii	"quick\000"
.LC35:
	.ascii	"quantum\000"
.LC36:
	.ascii	"kurwa\000"
.LC37:
	.ascii	"feral\000"
.LC38:
	.ascii	"smart\000"
.LC39:
	.ascii	"yappy\000"
.LC40:
	.ascii	"ultra\000"
.LC41:
	.ascii	"whois\000"
.LC42:
	.ascii	"random\000"
.LC43:
	.ascii	"looshite\000"
	.section	.rodata.name_generator_left,"a"
	.align	2
	.type	name_generator_left, %object
	.size	name_generator_left, 76
name_generator_left:
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
