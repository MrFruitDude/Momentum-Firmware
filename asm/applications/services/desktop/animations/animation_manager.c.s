@ Main firmware build of applications/services/desktop/animations/animation_manager.c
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
	.file	"animation_manager.c"
	.text
	.section	.text.animation_manager_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_timer_callback, %function
animation_manager_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #32]
	cbz	r3, .L1
	ldr	r0, [r0, #40]
	bx	r3	@ indirect register sibling call
.L1:
	bx	lr
	.size	animation_manager_timer_callback, .-animation_manager_timer_callback
	.section	.text.animation_manager_interact_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_interact_callback, %function
animation_manager_interact_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #28]
	cbz	r3, .L3
	ldr	r0, [r0, #40]
	bx	r3	@ indirect register sibling call
.L3:
	bx	lr
	.size	animation_manager_interact_callback, .-animation_manager_interact_callback
	.section	.rodata.animation_manager_replace_current_animation.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Select '%s' animation\000"
.LC1:
	.ascii	"AnimationManager\000"
	.section	.text.animation_manager_replace_current_animation,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_replace_current_animation, %function
animation_manager_replace_current_animation:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0, #24]
	str	r3, [sp, #4]
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	animation_storage_get_bubble_animation
	mov	r1, r0
	ldr	r0, [r4, #12]
	bl	bubble_animation_view_set_animation
	mov	r0, r5
	bl	animation_storage_get_meta
	ldr	r2, .L10
	ldr	r3, [r0]
	ldr	r1, .L10+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [sp, #4]
	str	r5, [r4, #24]
	cbz	r3, .L5
	add	r0, sp, #4
	bl	animation_storage_free_storage_animation
.L5:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	.LC1
	.size	animation_manager_replace_current_animation, .-animation_manager_replace_current_animation
	.section	.rodata.animation_manager_check_blocking.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"storage\000"
.LC3:
	.ascii	"L0_SdBad_128x51\000"
.LC4:
	.ascii	"L0_SdOk_128x51\000"
.LC5:
	.ascii	"/ext/Manifest\000"
.LC6:
	.ascii	"L0_NoDb_128x51\000"
.LC7:
	.ascii	"L0_Url_128x51\000"
.LC8:
	.ascii	"dolphin\000"
.LC9:
	.ascii	"L0_NewMail_128x51\000"
	.section	.text.animation_manager_check_blocking,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_check_blocking, %function
animation_manager_check_blocking:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #24
	ldr	r0, .L31
	bl	furi_record_open
	mov	r4, r0
	bl	storage_sd_status
	cmp	r0, #7
	mov	r6, r0
	bne	.L13
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	lsls	r0, r3, #29
	bpl	.L14
.L17:
	movs	r4, #0
.L15:
	ldr	r0, .L31+4
	bl	furi_record_open
	mov	r1, r0
	mov	r0, sp
	bl	dolphin_stats
	ldr	r0, .L31+4
	bl	furi_record_close
	cmp	r4, #0
	bne	.L21
	ldrb	r3, [sp, #17]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L22
	ldr	r0, .L31+8
	bl	animation_storage_find_animation
	mov	r4, r0
	cmp	r0, #0
	bne	.L23
	mov	ip, #2
	.syntax unified
	sukima130:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r0, .L31+12
	bl	animation_storage_find_animation
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	mov	r4, r0
	orr	r3, r3, #4
.L30:
	strb	r3, [r5, #56]
	b	.L15
.L13:
	cmp	r0, #1
	bne	.L16
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	bic	r3, r3, #28
	strb	r3, [r5, #56]
	b	.L17
.L16:
	cmp	r0, #0
	bne	.L17
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bmi	.L19
	ldr	r0, .L31+16
	bl	animation_storage_find_animation
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	mov	r4, r0
	orr	r3, r3, #16
	b	.L30
.L19:
	lsls	r2, r3, #28
	bmi	.L20
	ldr	r1, .L31+20
	mov	r0, r4
	bl	storage_file_exists
	cmp	r0, #0
	bne	.L17
	ldr	r0, .L31+24
	bl	animation_storage_find_animation
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	bic	r3, r3, #10
	mov	r4, r0
	orr	r3, r3, #10
	b	.L30
.L20:
	lsls	r3, r3, #30
	bpl	.L17
	ldr	r0, .L31+28
	bl	animation_storage_find_animation
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	mov	r4, r0
	bfi	r3, r6, #1, #1
	b	.L30
.L23:
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	orr	r3, r3, #32
	strb	r3, [r5, #56]
.L21:
	ldr	r0, [r5, #20]
	bl	furi_timer_stop
	mov	r1, r4
	mov	r0, r5
	bl	animation_manager_replace_current_animation
	movs	r3, #1
	strb	r3, [r5]
.L22:
	ldr	r0, .L31
	bl	furi_record_close
	subs	r0, r4, #0
	it	ne
	movne	r0, #1
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L32:
	.align	2
.L31:
	.word	.LC2
	.word	.LC8
	.word	.LC9
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	animation_manager_check_blocking, .-animation_manager_check_blocking
	.section	.rodata.animation_manager_is_valid_idle_animation.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"L1_BadBattery_128x47\000"
.LC11:
	.ascii	"power\000"
.LC12:
	.ascii	"L1_NoSd_128x49\000"
	.section	.text.animation_manager_is_valid_idle_animation,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_is_valid_idle_animation, %function
animation_manager_is_valid_idle_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	ldr	r0, [r0]
	ldr	r1, .L42
	bl	strcmp
	cmp	r0, #0
	bne	.L38
	ldr	r0, .L42+4
	bl	furi_record_open
	bl	power_is_battery_healthy
	mov	r4, r0
	ldr	r0, .L42+4
	bl	furi_record_close
	eor	r4, r4, #1
	uxtb	r4, r4
.L34:
	ldr	r1, .L42+8
	ldr	r0, [r5]
	bl	strcmp
	cbnz	r0, .L35
	ldr	r0, .L42+12
	bl	furi_record_open
	bl	storage_sd_status
	mov	r4, r0
	ldr	r0, .L42+12
	bl	furi_record_close
	subs	r3, r4, #1
	rsbs	r4, r3, #0
	adcs	r4, r4, r3
.L35:
	ldr	r3, .L42+16
	ldrb	r0, [r3, #40]	@ zero_extendqisi2
	cbnz	r0, .L39
	ldr	r3, [r6, #4]
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	cmp	r3, r2
	bcc	.L40
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cmp	r3, r2
	it	hi
	movhi	r4, #0
.L37:
	ldrb	r3, [r6, #16]	@ zero_extendqisi2
	ldrb	r2, [r5, #6]	@ zero_extendqisi2
	cmp	r2, r3
	bhi	.L36
	ldrb	r2, [r5, #7]	@ zero_extendqisi2
	cmp	r2, r3
	it	cs
	movcs	r0, r4
.L36:
	pop	{r4, r5, r6, pc}
.L38:
	movs	r4, #1
	b	.L34
.L40:
	mov	r4, r0
	b	.L37
.L39:
	mov	r0, r4
	b	.L36
.L43:
	.align	2
.L42:
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC2
	.word	momentum_settings
	.size	animation_manager_is_valid_idle_animation, .-animation_manager_is_valid_idle_animation
	.section	.text.animation_manager_dolphin_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_dolphin_callback, %function
animation_manager_dolphin_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L44
	ldr	r3, [r1, #36]
	cbz	r3, .L44
	ldr	r0, [r1, #40]
	bx	r3	@ indirect register sibling call
.L44:
	bx	lr
	.size	animation_manager_dolphin_callback, .-animation_manager_dolphin_callback
	.section	.text.animation_manager_storage_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_storage_callback, %function
animation_manager_storage_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #2
	bhi	.L49
	ldr	r3, [r1, #36]
	cbz	r3, .L49
	ldr	r0, [r1, #40]
	bx	r3	@ indirect register sibling call
.L49:
	bx	lr
	.size	animation_manager_storage_callback, .-animation_manager_storage_callback
	.section	.rodata.animation_manager_start_new_idle.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"L1_AnimationError_128x64\000"
@ Furi log format
.LC14:
	.ascii	"Can't find valid animation in manifest\000"
@ Furi log format
.LC15:
	.ascii	"Can't upload animation described in man"
	.ascii	"ifest: '%s'\000"
	.section	.text.animation_manager_start_new_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_start_new_idle, %function
animation_manager_start_new_idle:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r7, [r0, #24]
	sub	sp, sp, #32
	mov	r6, r0
	cbz	r7, .L55
	mov	r0, r7
	bl	animation_storage_get_meta
	ldr	r7, [r0]
.L55:
	ldr	r9, .L102+12
	mov	r0, sp
	movs	r4, #0
	str	r4, [sp]
	bl	animation_storage_fill_animation_list
	ldr	r0, .L102
	bl	furi_record_open
	mov	r1, r0
	add	r0, sp, #8
	bl	dolphin_stats
	ldr	r0, .L102
	bl	furi_record_close
	ldr	r5, [sp]
.L56:
	cbnz	r5, .L61
	ldr	r4, [sp]
	mov	r8, r4
.L62:
	cmp	r8, #0
	bne	.L63
	cmp	r5, #1
	it	eq
	moveq	r7, #0
	mov	r5, r8
.L65:
	cmp	r4, #0
	bne	.L70
	bl	furi_hal_random_get
	udiv	r3, r0, r5
	mls	r7, r3, r5, r0
	ldr	r5, [sp]
	str	r4, [sp, #4]
.L71:
	cbz	r5, .L72
	cmp	r7, r4
	bcs	.L73
.L72:
	ldr	r4, [sp]
.L74:
	cmp	r4, #0
	beq	.L75
	ldr	r2, [r4, #4]
	ldr	r3, [sp, #4]
	cmp	r2, r3
	beq	.L77
	adds	r0, r4, #4
	bl	animation_storage_free_storage_animation
.L77:
	ldr	r4, [r4]
	b	.L74
.L61:
	ldr	r0, [r5, #4]
	str	r0, [sp, #4]
	bl	animation_storage_get_meta
	add	r1, sp, #8
	mov	r10, r0
	bl	animation_manager_is_valid_idle_animation
	mov	r1, r9
	mov	r8, r0
	ldr	r0, [r10]
	bl	strcmp
	cbz	r0, .L57
	cmp	r8, #0
	beq	.L57
	ldr	r8, [r5]
	mov	r4, r5
.L58:
	mov	r5, r8
	b	.L56
.L57:
	add	r0, sp, #4
	bl	animation_storage_free_storage_animation
	ldr	r8, [r5]
	cbnz	r4, .L59
	str	r8, [sp]
.L60:
	mov	r0, r5
	bl	free
	b	.L58
.L59:
	str	r8, [r4]
	b	.L60
.L63:
	ldr	r8, [r8]
	adds	r5, r5, #1
	b	.L62
.L70:
	ldr	r0, [r4, #4]
	str	r0, [sp, #4]
	bl	animation_storage_get_meta
	mov	r9, r0
	cbz	r7, .L66
	ldr	r0, [r0]
	mov	r1, r7
	bl	strcmp
	cbnz	r0, .L66
	add	r0, sp, #4
	bl	animation_storage_free_storage_animation
	ldr	r9, [r4]
	cmp	r8, #0
	bne	.L67
	str	r9, [sp]
.L68:
	mov	r0, r4
	bl	free
.L69:
	mov	r4, r9
	b	.L65
.L67:
	str	r9, [r8]
	b	.L68
.L66:
	ldrb	r3, [r9, #8]	@ zero_extendqisi2
	ldr	r9, [r4]
	add	r5, r5, r3
	mov	r8, r4
	b	.L69
.L73:
	ldr	r0, [r5, #4]
	bl	animation_storage_get_meta
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	add	r4, r4, r3
	ldr	r3, [r5, #4]
	str	r3, [sp, #4]
	ldr	r5, [r5]
	b	.L71
.L75:
	ldr	r0, [sp]
	str	r4, [sp]
.L78:
	cbnz	r0, .L79
	ldr	r0, [sp, #4]
	cbnz	r0, .L80
	ldr	r2, .L102+4
	ldr	r1, .L102+8
	movs	r0, #2
	bl	furi_log_print_format
.L101:
	ldr	r0, .L102+12
	bl	animation_storage_find_animation
	str	r0, [sp, #4]
.L81:
	ldr	r1, [sp, #4]
	mov	r0, r6
	bl	animation_manager_replace_current_animation
	ldr	r0, [r6, #24]
	bl	animation_storage_get_bubble_animation
	movs	r3, #0
	strb	r3, [r6]
	ldr	r3, .L102+16
	ldr	r1, [r3, #36]
	cbnz	r1, .L82
	ldrh	r1, [r0, #28]
.L82:
	ldr	r0, [r6, #20]
	cmp	r1, #0
	itte	gt
	movgt	r3, #1000
	mulgt	r1, r3, r1
	movle	r1, #0
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_timer_start
.L79:
	ldr	r4, [r0]
	bl	free
	mov	r0, r4
	b	.L78
.L80:
	bl	animation_storage_get_bubble_animation
	cmp	r0, #0
	bne	.L81
	ldr	r0, [sp, #4]
	bl	animation_storage_get_meta
	ldr	r2, .L102+20
	ldr	r3, [r0]
	ldr	r1, .L102+8
	movs	r0, #2
	bl	furi_log_print_format
	add	r0, sp, #4
	bl	animation_storage_free_storage_animation
	b	.L101
.L103:
	.align	2
.L102:
	.word	.LC8
	.word	.LC14
	.word	.LC1
	.word	.LC13
	.word	momentum_settings
	.word	.LC15
	.size	animation_manager_start_new_idle, .-animation_manager_start_new_idle
	.section	.text.animation_manager_set_context,"ax",%progbits
	.align	1
	.global	animation_manager_set_context
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_set_context, %function
animation_manager_set_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #40]
	bx	lr
	.size	animation_manager_set_context, .-animation_manager_set_context
	.section	.text.animation_manager_set_new_idle_callback,"ax",%progbits
	.align	1
	.global	animation_manager_set_new_idle_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_set_new_idle_callback, %function
animation_manager_set_new_idle_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #32]
	bx	lr
	.size	animation_manager_set_new_idle_callback, .-animation_manager_set_new_idle_callback
	.section	.text.animation_manager_set_check_callback,"ax",%progbits
	.align	1
	.global	animation_manager_set_check_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_set_check_callback, %function
animation_manager_set_check_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #36]
	bx	lr
	.size	animation_manager_set_check_callback, .-animation_manager_set_check_callback
	.section	.text.animation_manager_set_interact_callback,"ax",%progbits
	.align	1
	.global	animation_manager_set_interact_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_set_interact_callback, %function
animation_manager_set_interact_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #28]
	bx	lr
	.size	animation_manager_set_interact_callback, .-animation_manager_set_interact_callback
	.section	.text.animation_manager_check_blocking_process,"ax",%progbits
	.align	1
	.global	animation_manager_check_blocking_process
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_check_blocking_process, %function
animation_manager_check_blocking_process:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	sub	sp, sp, #24
	mov	r4, r0
	cbnz	r3, .L108
	bl	animation_manager_check_blocking
	cbnz	r0, .L108
	ldr	r0, .L113
	bl	furi_record_open
	mov	r1, r0
	mov	r0, sp
	bl	dolphin_stats
	ldr	r0, .L113
	bl	furi_record_close
	ldr	r0, [r4, #24]
	bl	animation_storage_get_meta
	mov	r1, sp
	bl	animation_manager_is_valid_idle_animation
	cbnz	r0, .L108
	mov	r0, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, lr}
	b	animation_manager_start_new_idle
.L108:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L114:
	.align	2
.L113:
	.word	.LC8
	.size	animation_manager_check_blocking_process, .-animation_manager_check_blocking_process
	.section	.text.animation_manager_new_idle_process,"ax",%progbits
	.align	1
	.global	animation_manager_new_idle_process
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_new_idle_process, %function
animation_manager_new_idle_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L115
	b	animation_manager_start_new_idle
.L115:
	bx	lr
	.size	animation_manager_new_idle_process, .-animation_manager_new_idle_process
	.section	.text.animation_manager_interact_process,"ax",%progbits
	.align	1
	.global	animation_manager_interact_process
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_interact_process, %function
animation_manager_interact_process:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrb	r3, [r0, #56]	@ zero_extendqisi2
	ands	r7, r3, #32
	sub	sp, sp, #28
	mov	r4, r0
	beq	.L118
	bic	r3, r3, #96
	orr	r3, r3, #64
	strb	r3, [r0, #56]
	ldr	r0, .L127
	bl	furi_record_open
	mov	r1, r0
	mov	r0, sp
	bl	dolphin_stats
	ldr	r0, .L127
	ldrb	r7, [sp, #16]	@ zero_extendqisi2
	bl	furi_record_close
	bl	one_shot_view_alloc
	ldr	r1, .L127+4
	str	r0, [r4, #16]
	mov	r2, r4
	bl	one_shot_view_set_interact_callback
	ldr	r0, [r4, #12]
	bl	bubble_animation_get_view
	mov	r6, r0
	ldr	r0, [r4, #16]
	bl	one_shot_view_get_view
	mov	r1, r6
	mov	r5, r0
	ldr	r0, [r4, #52]
	bl	view_stack_remove_view
	ldr	r0, [r4, #52]
	mov	r1, r5
	bl	view_stack_add_view
	cbz	r7, .L119
	ldr	r3, .L127+8
	ldr	r3, [r3]
	adds	r3, r3, #1
	cmp	r7, r3
	bhi	.L119
	ldr	r1, .L127+12
	ldr	r0, [r4, #16]
	bl	one_shot_view_start_animation
	ldr	r0, .L127
	bl	furi_record_open
	bl	dolphin_upgrade_level
	ldr	r0, .L127
	bl	furi_record_close
.L120:
	movs	r0, #1
.L122:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L119:
	mov	ip, #0
	.syntax unified
	sukima881:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	ands	r2, r3, #64
	beq	.L121
	bfi	r3, r7, #6, #1
	strb	r3, [r0, #56]
	bl	animation_manager_start_new_idle
	ldr	r0, [r4, #16]
	bl	one_shot_view_get_view
	mov	r6, r0
	ldr	r0, [r4, #12]
	bl	bubble_animation_get_view
	mov	r1, r6
	mov	r5, r0
	ldr	r0, [r4, #52]
	bl	view_stack_remove_view
	ldr	r0, [r4, #52]
	mov	r1, r5
	bl	view_stack_add_view
	ldr	r0, [r4, #16]
	bl	one_shot_view_free
	str	r7, [r4, #16]
	b	.L120
.L121:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L123
	bl	animation_manager_check_blocking
	cmp	r0, #0
	bne	.L120
	mov	r0, r4
	bl	animation_manager_start_new_idle
	b	.L120
.L123:
	mov	r0, r2
	b	.L122
.L128:
	.align	2
.L127:
	.word	.LC8
	.word	animation_manager_interact_callback
	.word	DOLPHIN_LEVEL_COUNT
	.word	A_Levelup_128x64
	.size	animation_manager_interact_process, .-animation_manager_interact_process
	.section	.text.animation_manager_alloc,"ax",%progbits
	.align	1
	.global	animation_manager_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_alloc, %function
animation_manager_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #60
	bl	malloc
	mov	r4, r0
	bl	bubble_animation_view_alloc
	str	r0, [r4, #12]
	bl	view_stack_alloc
	str	r0, [r4, #52]
	ldr	r0, [r4, #12]
	bl	bubble_animation_get_view
	mov	r1, r0
	ldr	r0, [r4, #52]
	bl	view_stack_add_view
	bl	furi_string_alloc
	mov	r2, r4
	str	r0, [r4, #44]
	movs	r1, #0
	ldr	r0, .L131
	bl	furi_timer_alloc
	ldr	r1, .L131+4
	str	r0, [r4, #20]
	mov	r2, r4
	ldr	r0, [r4, #12]
	bl	bubble_animation_view_set_interact_callback
	ldr	r0, .L131+8
	bl	furi_record_open
	bl	storage_get_pubsub
	ldr	r1, .L131+12
	mov	r2, r4
	bl	furi_pubsub_subscribe
	str	r0, [r4, #4]
	ldr	r0, .L131+8
	bl	furi_record_close
	ldr	r0, .L131+16
	bl	furi_record_open
	bl	dolphin_get_pubsub
	ldr	r1, .L131+20
	mov	r2, r4
	bl	furi_pubsub_subscribe
	str	r0, [r4, #8]
	ldr	r0, .L131+16
	bl	furi_record_close
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	orr	r3, r3, #16
	strb	r3, [r4, #56]
	mov	r0, r4
	bl	animation_manager_check_blocking
	cbnz	r0, .L129
	mov	r0, r4
	bl	animation_manager_start_new_idle
.L129:
	mov	r0, r4
	pop	{r4, pc}
.L132:
	.align	2
.L131:
	.word	animation_manager_timer_callback
	.word	animation_manager_interact_callback
	.word	.LC2
	.word	animation_manager_storage_callback
	.word	.LC8
	.word	animation_manager_dolphin_callback
	.size	animation_manager_alloc, .-animation_manager_alloc
	.section	.text.animation_manager_free,"ax",%progbits
	.align	1
	.global	animation_manager_free
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_free, %function
animation_manager_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L134
	mov	r4, r0
	mov	r0, r5
	bl	furi_record_open
	bl	dolphin_get_pubsub
	ldr	r1, [r4, #8]
	bl	furi_pubsub_unsubscribe
	mov	r0, r5
	ldr	r5, .L134+4
	bl	furi_record_close
	mov	r0, r5
	bl	furi_record_open
	bl	storage_get_pubsub
	ldr	r1, [r4, #4]
	bl	furi_pubsub_unsubscribe
	mov	r0, r5
	bl	furi_record_close
	ldr	r0, [r4, #44]
	bl	furi_string_free
	ldr	r0, [r4, #12]
	bl	bubble_animation_get_view
	mov	r1, r0
	ldr	r0, [r4, #52]
	bl	view_stack_remove_view
	ldr	r0, [r4, #12]
	bl	bubble_animation_view_free
	ldr	r0, [r4, #20]
	pop	{r3, r4, r5, lr}
	b	furi_timer_free
.L135:
	.align	2
.L134:
	.word	.LC8
	.word	.LC2
	.size	animation_manager_free, .-animation_manager_free
	.section	.text.animation_manager_get_animation_view,"ax",%progbits
	.align	1
	.global	animation_manager_get_animation_view
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_get_animation_view, %function
animation_manager_get_animation_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #52]
	b	view_stack_get_view
	.size	animation_manager_get_animation_view, .-animation_manager_get_animation_view
	.section	.text.animation_manager_is_animation_loaded,"ax",%progbits
	.align	1
	.global	animation_manager_is_animation_loaded
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_is_animation_loaded, %function
animation_manager_is_animation_loaded:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
	.size	animation_manager_is_animation_loaded, .-animation_manager_is_animation_loaded
	.section	.rodata.animation_manager_unload_and_stall_animation.str1.1,"aMS",%progbits,1
@ Furi log format
.LC16:
	.ascii	"Unload animation '%s'\000"
	.section	.text.animation_manager_unload_and_stall_animation,"ax",%progbits
	.align	1
	.global	animation_manager_unload_and_stall_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_unload_and_stall_animation, %function
animation_manager_unload_and_stall_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #44]
	bl	furi_string_size
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L139
	movs	r3, #3
	strb	r3, [r4]
.L140:
	ldr	r0, [r4, #24]
	bl	animation_storage_get_meta
	ldr	r2, .L142
	ldr	r3, [r0]
	ldr	r1, .L142+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #24]
	bl	animation_storage_get_meta
	ldr	r1, [r0]
	ldr	r0, [r4, #44]
	bl	furi_string_set_str
	ldr	r0, [r4, #12]
	bl	bubble_animation_freeze
	add	r0, r4, #24
	pop	{r3, r4, r5, lr}
	b	animation_storage_free_storage_animation
.L139:
	cbnz	r3, .L141
	movs	r3, #2
	strb	r3, [r4]
	ldr	r0, [r4, #20]
	bl	furi_timer_get_expire_time
	mov	r5, r0
	bl	furi_get_tick
	subs	r5, r5, r0
	bic	r5, r5, r5, asr #31
	ldr	r0, [r4, #20]
	str	r5, [r4, #48]
	bl	furi_timer_stop
	b	.L140
.L141:
	mov	ip, #0
	.syntax unified
	sukima1154:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L143:
	.align	2
.L142:
	.word	.LC16
	.word	.LC1
	.size	animation_manager_unload_and_stall_animation, .-animation_manager_unload_and_stall_animation
	.section	.rodata.animation_manager_load_and_continue_animation.str1.1,"aMS",%progbits,1
@ Furi log format
.LC17:
	.ascii	"Failed to restore '%s'\000"
@ Furi log format
.LC18:
	.ascii	"Load animation '%s'\000"
	.section	.text.animation_manager_load_and_continue_animation,"ax",%progbits
	.align	1
	.global	animation_manager_load_and_continue_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	animation_manager_load_and_continue_animation, %function
animation_manager_load_and_continue_animation:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	sp, sp, #32
	ldr	r0, [r0, #44]
	bl	furi_string_size
	ldrb	r6, [r4]	@ zero_extendqisi2
	cmp	r6, #3
	bne	.L145
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	bl	animation_storage_find_animation
	mov	r1, r0
	mov	r0, r4
	bl	animation_manager_replace_current_animation
	movs	r3, #1
	strb	r3, [r4]
.L146:
	ldr	r3, [r4, #24]
	cbnz	r3, .L155
	mov	r0, r4
	bl	animation_manager_start_new_idle
.L155:
	ldr	r0, [r4, #24]
	bl	animation_storage_get_meta
	ldr	r2, .L163
	ldr	r3, [r0]
	ldr	r1, .L163+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #12]
	bl	bubble_animation_unfreeze
	ldr	r0, [r4, #44]
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_reset
.L145:
	cmp	r6, #2
	bne	.L147
	mov	r0, r4
	bl	animation_manager_check_blocking
	mov	r5, r0
	cmp	r0, #0
	bne	.L146
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	bl	animation_storage_find_animation
	str	r0, [sp, #4]
	cmp	r0, #0
	beq	.L148
	ldr	r0, .L163+8
	bl	furi_record_open
	mov	r1, r0
	add	r0, sp, #8
	bl	dolphin_stats
	ldr	r0, .L163+8
	bl	furi_record_close
	ldr	r0, [sp, #4]
	bl	animation_storage_get_meta
	add	r1, sp, #8
	mov	r6, r0
	bl	animation_manager_is_valid_idle_animation
	cbz	r0, .L149
	ldr	r1, .L163+12
	ldr	r0, [r6]
	bl	strcmp
	cbz	r0, .L149
	ldr	r1, [sp, #4]
	mov	r0, r4
	bl	animation_manager_replace_current_animation
	ldr	r1, [r4, #48]
	strb	r5, [r4]
	cbz	r1, .L150
	ldr	r0, [r4, #20]
.L153:
	bl	furi_timer_start
	b	.L146
.L150:
	ldr	r0, [r4, #24]
	bl	animation_storage_get_bubble_animation
	ldr	r3, .L163+16
	ldr	r1, [r3, #36]
	cbnz	r1, .L152
	ldrh	r1, [r0, #28]
.L152:
	ldr	r0, [r4, #20]
	cmp	r1, #0
	itte	gt
	movgt	r3, #1000
	mulgt	r1, r3, r1
	movle	r1, #0
	b	.L153
.L149:
	add	r0, sp, #4
	bl	animation_storage_free_storage_animation
	b	.L146
.L148:
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	ldr	r2, .L163+20
	ldr	r1, .L163+4
	mov	r3, r0
	mov	r0, r6
	bl	furi_log_print_format
	b	.L146
.L147:
	mov	ip, #0
	.syntax unified
	sukima1313:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L164:
	.align	2
.L163:
	.word	.LC18
	.word	.LC1
	.word	.LC8
	.word	.LC13
	.word	momentum_settings
	.word	.LC17
	.size	animation_manager_load_and_continue_animation, .-animation_manager_load_and_continue_animation
