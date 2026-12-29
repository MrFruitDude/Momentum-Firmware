@ Main firmware build of applications/services/gui/view_port.c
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
	.file	"view_port.c"
	.text
	.section	.text.view_port_alloc,"ax",%progbits
	.align	1
	.global	view_port_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_alloc, %function
view_port_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #36
	bl	malloc
	mov	r4, r0
	movs	r0, #1
	strh	r0, [r4, #8]	@ movhi
	bl	furi_mutex_alloc
	str	r0, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
	.size	view_port_alloc, .-view_port_alloc
	.section	.text.view_port_free,"ax",%progbits
	.align	1
	.global	view_port_free
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_free, %function
view_port_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L3
.L8:
	mov	ip, #2
	.syntax unified
	sukima31:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L8
	ldr	r3, [r4]
	cmp	r3, #0
	bne	.L8
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L8
	ldr	r0, [r4, #4]
	bl	furi_mutex_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	view_port_free, .-view_port_free
	.section	.text.view_port_set_width,"ax",%progbits
	.align	1
	.global	view_port_set_width
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_set_width, %function
view_port_set_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L10
.L14:
	mov	ip, #2
	.syntax unified
	sukima73:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L14
	ldr	r0, [r4, #4]
	strb	r5, [r4, #10]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L14
	pop	{r3, r4, r5, pc}
	.size	view_port_set_width, .-view_port_set_width
	.section	.text.view_port_get_width,"ax",%progbits
	.align	1
	.global	view_port_get_width
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_get_width, %function
view_port_get_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L16
.L20:
	mov	ip, #2
	.syntax unified
	sukima107:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L20
	ldr	r0, [r4, #4]
	ldrb	r5, [r4, #10]	@ zero_extendqisi2
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L20
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	view_port_get_width, .-view_port_get_width
	.section	.text.view_port_set_height,"ax",%progbits
	.align	1
	.global	view_port_set_height
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_set_height, %function
view_port_set_height:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L22
.L26:
	mov	ip, #2
	.syntax unified
	sukima144:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L26
	ldr	r0, [r4, #4]
	strb	r5, [r4, #11]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L26
	pop	{r3, r4, r5, pc}
	.size	view_port_set_height, .-view_port_set_height
	.section	.text.view_port_get_height,"ax",%progbits
	.align	1
	.global	view_port_get_height
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_get_height, %function
view_port_get_height:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L28
.L32:
	mov	ip, #2
	.syntax unified
	sukima178:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L32
	ldr	r0, [r4, #4]
	ldrb	r5, [r4, #11]	@ zero_extendqisi2
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L32
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	view_port_get_height, .-view_port_get_height
	.section	.rodata.view_port_enabled_set.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"applications/services/gui/view_port.c\000"
@ Furi log format
.LC1:
	.ascii	"ViewPort lockup: see %s:%d\000"
.LC2:
	.ascii	"ViewPort\000"
	.section	.text.view_port_enabled_set,"ax",%progbits
	.align	1
	.global	view_port_enabled_set
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_enabled_set, %function
view_port_enabled_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L34
	mov	ip, #2
	.syntax unified
	sukima214:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	ldr	r0, [r0, #4]
	movs	r1, #2
	bl	furi_mutex_acquire
	cbz	r0, .L35
	movs	r3, #143
	str	r3, [sp]
	ldr	r2, .L45
	ldr	r3, .L45+4
	ldr	r1, .L45+8
	movs	r0, #3
	bl	furi_log_print_format
.L35:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, r5
	beq	.L37
	ldr	r0, [r4]
	strb	r5, [r4, #8]
	cbz	r0, .L37
	bl	gui_update
.L37:
	ldr	r0, [r4, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_mutex_release
.L46:
	.align	2
.L45:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.size	view_port_enabled_set, .-view_port_enabled_set
	.section	.text.view_port_is_enabled,"ax",%progbits
	.align	1
	.global	view_port_is_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_is_enabled, %function
view_port_is_enabled:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L48
.L52:
	mov	ip, #2
	.syntax unified
	sukima275:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L52
	ldr	r0, [r4, #4]
	ldrb	r5, [r4, #8]	@ zero_extendqisi2
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L52
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	view_port_is_enabled, .-view_port_is_enabled
	.section	.text.view_port_draw_callback_set,"ax",%progbits
	.align	1
	.global	view_port_draw_callback_set
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_draw_callback_set, %function
view_port_draw_callback_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L54
.L58:
	mov	ip, #2
	.syntax unified
	sukima313:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L58
	strd	r6, r5, [r4, #12]
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L58
	pop	{r4, r5, r6, pc}
	.size	view_port_draw_callback_set, .-view_port_draw_callback_set
	.section	.text.view_port_input_callback_set,"ax",%progbits
	.align	1
	.global	view_port_input_callback_set
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_input_callback_set, %function
view_port_input_callback_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L60
.L64:
	mov	ip, #2
	.syntax unified
	sukima349:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L64
	strd	r6, r5, [r4, #20]
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L64
	pop	{r4, r5, r6, pc}
	.size	view_port_input_callback_set, .-view_port_input_callback_set
	.section	.text.view_port_ascii_callback_set,"ax",%progbits
	.align	1
	.global	view_port_ascii_callback_set
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_ascii_callback_set, %function
view_port_ascii_callback_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	ldr	r0, [r0, #4]
	mov	r1, #-1
	mov	r5, r2
	bl	furi_mutex_acquire
	cbz	r0, .L66
.L68:
	mov	ip, #2
	.syntax unified
	sukima389:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L66:
	strd	r6, r5, [r4, #28]
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L68
	pop	{r4, r5, r6, pc}
	.size	view_port_ascii_callback_set, .-view_port_ascii_callback_set
	.section	.text.view_port_update,"ax",%progbits
	.align	1
	.global	view_port_update
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_update, %function
view_port_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L70
	mov	ip, #2
	.syntax unified
	sukima415:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	ldr	r0, [r0, #4]
	movs	r1, #2
	bl	furi_mutex_acquire
	cbz	r0, .L71
	movs	r3, #196
	str	r3, [sp]
	ldr	r2, .L82
	ldr	r3, .L82+4
	ldr	r1, .L82+8
	movs	r0, #3
	bl	furi_log_print_format
.L71:
	ldr	r0, [r4]
	cbz	r0, .L72
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cbz	r3, .L72
	bl	gui_update
.L72:
	ldr	r0, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_mutex_release
.L83:
	.align	2
.L82:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.size	view_port_update, .-view_port_update
	.section	.text.view_port_gui_set,"ax",%progbits
	.align	1
	.global	view_port_gui_set
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_gui_set, %function
view_port_gui_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L85
.L89:
	mov	ip, #2
	.syntax unified
	sukima476:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L85:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L89
	ldr	r0, [r4, #4]
	str	r5, [r4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L89
	pop	{r3, r4, r5, pc}
	.size	view_port_gui_set, .-view_port_gui_set
	.section	.text.view_port_draw,"ax",%progbits
	.align	1
	.global	view_port_draw
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_draw, %function
view_port_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L91
.L108:
	mov	ip, #2
	.syntax unified
	sukima511:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	cmp	r1, #0
	beq	.L108
	ldr	r0, [r0, #4]
	movs	r1, #2
	bl	furi_mutex_acquire
	cbz	r0, .L93
	movs	r3, #217
	str	r3, [sp]
	ldr	r2, .L109
	ldr	r3, .L109+4
	ldr	r1, .L109+8
	movs	r0, #3
	bl	furi_log_print_format
.L93:
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L108
	ldr	r3, [r4, #12]
	cbz	r3, .L95
	ldrb	r3, [r4, #9]	@ zero_extendqisi2
	ldr	r2, .L109+12
	movs	r0, #16
	ldrb	r5, [r2, r3]	@ zero_extendqisi2
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L96
	cbz	r5, .L97
	cmp	r5, #1
	it	eq
	moveq	r5, #0
.L96:
	mov	r1, r5
	mov	r0, r6
	bl	canvas_set_orientation
	ldrd	r3, r1, [r4, #12]
	mov	r0, r6
	blx	r3
.L95:
	ldr	r0, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_mutex_release
.L97:
	movs	r5, #1
	b	.L96
.L110:
	.align	2
.L109:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.word	view_port_orientation_mapping
	.size	view_port_draw, .-view_port_draw
	.section	.text.view_port_set_orientation,"ax",%progbits
	.align	1
	.global	view_port_set_orientation
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_set_orientation, %function
view_port_set_orientation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L112
.L116:
	mov	ip, #2
	.syntax unified
	sukima602:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L112:
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L116
	ldr	r0, [r4, #4]
	strb	r5, [r4, #9]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L116
	pop	{r3, r4, r5, pc}
	.size	view_port_set_orientation, .-view_port_set_orientation
	.section	.text.view_port_get_orientation,"ax",%progbits
	.align	1
	.global	view_port_get_orientation
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_get_orientation, %function
view_port_get_orientation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L118
	mov	ip, #2
	.syntax unified
	sukima635:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	ldr	r0, [r0, #4]
	movs	r1, #2
	bl	furi_mutex_acquire
	cbz	r0, .L119
	movw	r3, #303
	str	r3, [sp]
	ldr	r2, .L123
	ldr	r3, .L123+4
	ldr	r1, .L123+8
	movs	r0, #3
	bl	furi_log_print_format
.L119:
	ldr	r0, [r4, #4]
	ldrb	r5, [r4, #9]	@ zero_extendqisi2
	bl	furi_mutex_release
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L124:
	.align	2
.L123:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.size	view_port_get_orientation, .-view_port_get_orientation
	.section	.text.view_port_input,"ax",%progbits
	.align	1
	.global	view_port_input
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_input, %function
view_port_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L126
.L145:
	mov	ip, #2
	.syntax unified
	sukima688:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L126:
	cmp	r1, #0
	beq	.L145
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L145
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L145
	ldr	r3, [r4, #20]
	cbz	r3, .L130
	mov	r0, r4
	bl	view_port_get_orientation
	cmp	r0, #3
	mov	r6, r0
	bhi	.L145
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L145
	ldrb	r3, [r5]	@ zero_extendqisi2
	lsls	r3, r3, #30
	bne	.L133
	cmp	r0, #1
	bhi	.L135
	movs	r0, #16
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L135
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	ldr	r2, .L146
	ldrb	r3, [r2, r3]	@ zero_extendqisi2
	strb	r3, [r5, #4]
.L135:
	ldr	r3, .L146+4
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	movs	r1, #6
	mla	r3, r1, r6, r3
	ldrb	r3, [r3, r2]	@ zero_extendqisi2
	strb	r3, [r5, #4]
.L133:
	ldrd	r3, r1, [r4, #20]
	mov	r0, r5
	blx	r3
.L130:
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L145
	pop	{r4, r5, r6, pc}
.L147:
	.align	2
.L146:
	.word	view_port_left_hand_input_mapping
	.word	view_port_input_mapping
	.size	view_port_input, .-view_port_input
	.section	.text.view_port_ascii,"ax",%progbits
	.align	1
	.global	view_port_ascii
	.syntax unified
	.thumb
	.thumb_func
	.type	view_port_ascii, %function
view_port_ascii:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L149
.L162:
	mov	ip, #2
	.syntax unified
	sukima789:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L149:
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L162
	ldr	r3, [r4, #28]
	cbnz	r3, .L151
.L156:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #20
	bhi	.L152
	cmp	r3, #16
	bhi	.L153
	cmp	r3, #8
	beq	.L160
	cmp	r3, #13
	beq	.L159
.L155:
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L162
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L152:
	cmp	r3, #27
	bne	.L155
.L160:
	movs	r3, #5
	b	.L154
.L151:
	ldr	r1, [r4, #32]
	mov	r0, r5
	blx	r3
	cmp	r0, #0
	bne	.L155
	b	.L156
.L153:
	subs	r3, r3, #17
	uxtb	r3, r3
.L154:
	movs	r2, #0
	mov	r1, sp
	mov	r0, r4
	strd	r2, r2, [sp]
	strb	r3, [sp, #4]
	bl	view_port_input
	movs	r3, #2
	mov	r1, sp
	mov	r0, r4
	strb	r3, [sp, #5]
	bl	view_port_input
	movs	r3, #1
	mov	r1, sp
	mov	r0, r4
	strb	r3, [sp, #5]
	bl	view_port_input
	b	.L155
.L159:
	movs	r3, #4
	b	.L154
	.size	view_port_ascii, .-view_port_ascii
	.section	.rodata.view_port_orientation_mapping,"a"
	.type	view_port_orientation_mapping, %object
	.size	view_port_orientation_mapping, 4
view_port_orientation_mapping:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.section	.rodata.view_port_left_hand_input_mapping,"a"
	.type	view_port_left_hand_input_mapping, %object
	.size	view_port_left_hand_input_mapping, 6
view_port_left_hand_input_mapping:
	.byte	1
	.byte	0
	.byte	3
	.byte	2
	.byte	4
	.byte	5
	.section	.rodata.view_port_input_mapping,"a"
	.type	view_port_input_mapping, %object
	.size	view_port_input_mapping, 24
view_port_input_mapping:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.byte	4
	.byte	5
	.byte	1
	.byte	0
	.byte	3
	.byte	2
	.byte	4
	.byte	5
	.byte	2
	.byte	3
	.byte	1
	.byte	0
	.byte	4
	.byte	5
	.byte	3
	.byte	2
	.byte	0
	.byte	1
	.byte	4
	.byte	5
