@ Main firmware build of applications/main/archive/helpers/favorite_timeout.c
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
	.file	"favorite_timeout.c"
	.text
	.section	.text.favorite_timeout_callback,"ax",%progbits
	.align	1
	.global	favorite_timeout_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	favorite_timeout_callback, %function
favorite_timeout_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
.L2:
	ldr	r0, [r4, #4]
	bl	scene_manager_previous_scene
	cmp	r0, #0
	bne	.L2
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_dispatcher_stop
	.size	favorite_timeout_callback, .-favorite_timeout_callback
	.section	.rodata.process_favorite_launch.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"fav/\000"
	.section	.text.process_favorite_launch,"ax",%progbits
	.align	1
	.global	process_favorite_launch
	.syntax unified
	.thumb
	.thumb_func
	.type	process_favorite_launch, %function
process_favorite_launch:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, [r0]
	mov	r5, r0
	mov	r0, r4
	cbz	r4, .L5
	bl	strlen
	cmp	r0, #4
	bls	.L8
	ldr	r1, .L9
	movs	r2, #4
	mov	r0, r4
	bl	strncmp
	cbnz	r0, .L8
	adds	r4, r4, #3
	str	r4, [r5]
	movs	r0, #1
.L5:
	pop	{r3, r4, r5, pc}
.L8:
	movs	r0, #0
	b	.L5
.L10:
	.align	2
.L9:
	.word	.LC0
	.size	process_favorite_launch, .-process_favorite_launch
	.section	.text.favorite_timeout_run,"ax",%progbits
	.align	1
	.global	favorite_timeout_run
	.syntax unified
	.thumb
	.thumb_func
	.type	favorite_timeout_run, %function
favorite_timeout_run:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L13
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r6, [r3, #64]
	mov	r5, r0
	cbnz	r6, .L12
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	view_dispatcher_run
.L12:
	mov	r2, sp
	strd	r0, r1, [sp]
	movs	r1, #0
	ldr	r0, .L13+4
	bl	furi_timer_alloc
	mov	r4, r0
	bl	furi_kernel_get_tick_frequency
	mul	r1, r6, r0
	mov	r0, r4
	bl	furi_timer_start
	mov	r0, r5
	bl	view_dispatcher_run
	mov	r0, r4
	bl	furi_timer_stop
	mov	r0, r4
	bl	furi_timer_free
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L14:
	.align	2
.L13:
	.word	momentum_settings
	.word	favorite_timeout_callback
	.size	favorite_timeout_run, .-favorite_timeout_run
