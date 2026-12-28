@ Main firmware build of applications/services/gui/icon_animation.c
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
	.file	"icon_animation.c"
	.text
	.section	.text.icon_animation_alloc,"ax",%progbits
	.align	1
	.global	icon_animation_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_alloc, %function
icon_animation_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r0, #20
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	asset_packs_swap_icon
	mov	r2, r4
	str	r0, [r4]
	movs	r1, #1
	ldr	r0, .L3
	bl	furi_timer_alloc
	str	r0, [r4, #8]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L4:
	.align	2
.L3:
	.word	icon_animation_timer_callback
	.size	icon_animation_alloc, .-icon_animation_alloc
	.section	.text.icon_animation_set_update_callback,"ax",%progbits
	.align	1
	.global	icon_animation_set_update_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_set_update_callback, %function
icon_animation_set_update_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L6
	mov	ip, #2
	.syntax unified
	sukima50:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	strd	r1, r2, [r0, #12]
	pop	{r3, pc}
	.size	icon_animation_set_update_callback, .-icon_animation_set_update_callback
	.section	.text.icon_animation_get_data,"ax",%progbits
	.align	1
	.global	icon_animation_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_get_data, %function
icon_animation_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r3, [r3, #8]
	ldr	r0, [r3, r2, lsl #2]
	bx	lr
	.size	icon_animation_get_data, .-icon_animation_get_data
	.section	.text.icon_animation_next_frame,"ax",%progbits
	.align	1
	.global	icon_animation_next_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_next_frame, %function
icon_animation_next_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0]
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	ldrb	r2, [r2, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r0, #4]
	bx	lr
	.size	icon_animation_next_frame, .-icon_animation_next_frame
	.section	.text.icon_animation_timer_callback,"ax",%progbits
	.align	1
	.global	icon_animation_timer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_timer_callback, %function
icon_animation_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	push	{r4, lr}
	cbz	r3, .L9
	bl	icon_animation_next_frame
	ldr	r3, [r0, #12]
	cbz	r3, .L9
	pop	{r4, lr}
	ldr	r1, [r0, #16]
	bx	r3	@ indirect register sibling call
.L9:
	pop	{r4, pc}
	.size	icon_animation_timer_callback, .-icon_animation_timer_callback
	.section	.text.icon_animation_get_width,"ax",%progbits
	.align	1
	.global	icon_animation_get_width
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_get_width, %function
icon_animation_get_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima125:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r3, [r0]
	ldrb	r0, [r3]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	icon_animation_get_width, .-icon_animation_get_width
	.section	.text.icon_animation_get_height,"ax",%progbits
	.align	1
	.global	icon_animation_get_height
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_get_height, %function
icon_animation_get_height:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L19
	mov	ip, #2
	.syntax unified
	sukima148:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	ldr	r3, [r0]
	ldrb	r0, [r3, #2]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	icon_animation_get_height, .-icon_animation_get_height
	.section	.text.icon_animation_start,"ax",%progbits
	.align	1
	.global	icon_animation_start
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_start, %function
icon_animation_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L21
.L29:
	mov	ip, #2
	.syntax unified
	sukima173:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	cbnz	r3, .L20
	movs	r3, #1
	strb	r3, [r0, #5]
	ldr	r3, [r0]
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	cbz	r3, .L20
	ldr	r5, [r0, #8]
	bl	furi_kernel_get_tick_frequency
	ldr	r3, [r4]
	ldrb	r1, [r3, #5]	@ zero_extendqisi2
	udiv	r1, r0, r1
	mov	r0, r5
	bl	furi_timer_start
	cmp	r0, #0
	bne	.L29
.L20:
	pop	{r3, r4, r5, pc}
	.size	icon_animation_start, .-icon_animation_start
	.section	.text.icon_animation_stop,"ax",%progbits
	.align	1
	.global	icon_animation_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_stop, %function
icon_animation_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima217:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	cbz	r3, .L30
	movs	r5, #0
	strb	r5, [r0, #5]
	ldr	r0, [r0, #8]
	bl	furi_timer_stop
	strb	r5, [r4, #4]
.L30:
	pop	{r3, r4, r5, pc}
	.size	icon_animation_stop, .-icon_animation_stop
	.section	.text.icon_animation_free,"ax",%progbits
	.align	1
	.global	icon_animation_free
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_free, %function
icon_animation_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L37
	mov	ip, #2
	.syntax unified
	sukima247:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	bl	icon_animation_stop
	ldr	r0, [r4, #8]
	bl	furi_timer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	icon_animation_free, .-icon_animation_free
	.section	.text.icon_animation_is_last_frame,"ax",%progbits
	.align	1
	.global	icon_animation_is_last_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_animation_is_last_frame, %function
icon_animation_is_last_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima270:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	ldr	r3, [r0]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	subs	r0, r3, r2
	cmp	r0, #1
	ite	gt
	movgt	r0, #0
	movle	r0, #1
	pop	{r3, pc}
	.size	icon_animation_is_last_frame, .-icon_animation_is_last_frame
