@ Main firmware build of targets/f7/ble_glue/ble_glue.c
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
	.file	"ble_glue.c"
	.text
	.section	.rodata.ble_sys_user_event_callback.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Core2 started\000"
.LC1:
	.ascii	"Core2\000"
@ Furi log format
.LC2:
	.ascii	"Error during initialization\000"
	.section	.text.ble_sys_user_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_sys_user_event_callback, %function
ble_sys_user_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0, #4]
	ldrh	r3, [r4, #11]	@ unaligned
	cmp	r3, #37376
	bne	.L2
	ldr	r2, .L10
	ldr	r1, .L10+4
	movs	r0, #4
	bl	furi_log_print_format
	ldrb	r2, [r4, #13]	@ zero_extendqisi2
	ldr	r3, .L10+8
	cbnz	r2, .L3
	ldr	r2, [r3]
	movs	r1, #2
	strb	r1, [r2, #16]
.L4:
	ldr	r3, [r3]
	movs	r2, #2
	strb	r2, [r3, #8]
.L1:
	pop	{r4, pc}
.L3:
	cmp	r2, #1
	itt	eq
	ldreq	r1, [r3]
	strbeq	r2, [r1, #16]
	b	.L4
.L2:
	movw	r2, #37377
	cmp	r3, r2
	bne	.L6
	pop	{r4, lr}
	ldr	r2, .L10+12
	ldr	r1, .L10+4
	movs	r0, #2
	b	furi_log_print_format
.L6:
	movw	r2, #37378
	cmp	r3, r2
	bne	.L1
	ldr	r3, .L10+8
	ldr	r2, [r3]
	ldr	r3, [r2, #12]
	cmp	r3, #0
	beq	.L1
	ldr	r1, [r4, #17]	@ unaligned
	ldr	r0, [r4, #13]	@ unaligned
	ldr	r2, [r2, #56]
	pop	{r4, lr}
	uxth	r1, r1
	bx	r3	@ indirect register sibling call
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	.LC1
	.word	ble_glue
	.word	.LC2
	.size	ble_sys_user_event_callback, .-ble_sys_user_event_callback
	.section	.text.ble_sys_status_not_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_sys_status_not_callback, %function
ble_sys_status_not_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbz	r0, .L13
	cmp	r0, #1
	beq	.L14
.L12:
	pop	{r4, pc}
.L13:
	ldr	r3, .L24
	ldr	r3, [r3]
	ldr	r4, [r3]
	bl	furi_kernel_is_running
	rsbs	r1, r0, #0
	mov	r0, r4
	bl	furi_mutex_acquire
.L23:
	cmp	r0, #0
	beq	.L12
	mov	ip, #2
	.syntax unified
	sukima121:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r3, .L24
	ldr	r3, [r3]
	ldr	r0, [r3]
	bl	furi_mutex_release
	b	.L23
.L25:
	.align	2
.L24:
	.word	ble_glue
	.size	ble_sys_status_not_callback, .-ble_sys_status_not_callback
	.section	.text.ble_glue_set_key_storage_changed_callback,"ax",%progbits
	.align	1
	.global	ble_glue_set_key_storage_changed_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_set_key_storage_changed_callback, %function
ble_glue_set_key_storage_changed_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L30
	ldr	r3, [r3]
	cbnz	r3, .L27
.L29:
	mov	ip, #2
	.syntax unified
	sukima151:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	cmp	r0, #0
	beq	.L29
	str	r0, [r3, #12]
	str	r1, [r3, #56]
	pop	{r3, pc}
.L31:
	.align	2
.L30:
	.word	ble_glue
	.size	ble_glue_set_key_storage_changed_callback, .-ble_glue_set_key_storage_changed_callback
	.section	.text.ble_glue_init,"ax",%progbits
	.align	1
	.global	ble_glue_init
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_init, %function
ble_glue_init:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #60
	sub	sp, sp, #32
	bl	malloc
	ldr	r5, .L34
	movs	r6, #0
	mov	r2, r6
	mov	r4, r0
	str	r0, [r5]
	strb	r6, [r0, #8]
	movs	r1, #1
	ldr	r0, .L34+4
	bl	furi_timer_alloc
	ldr	r3, [r5]
	str	r0, [r4, #4]
	ldr	r0, [r3, #4]
	movw	r1, #5000
	bl	furi_timer_start
	bl	TL_Init
	mov	r0, r6
	ldr	r4, [r5]
	bl	furi_mutex_alloc
	ldr	r3, [r5]
	str	r0, [r4]
	ldr	r0, [r3]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	bl	ble_event_thread_start
	ldr	r3, .L34+8
	str	r3, [sp]
	mov	r1, sp
	ldr	r3, .L34+12
	ldr	r0, .L34+16
	str	r3, [sp, #4]
	bl	shci_init
	ldr	r3, .L34+20
	str	r3, [sp, #8]
	ldr	r3, .L34+24
	str	r3, [sp, #12]
	ldr	r3, .L34+28
	str	r3, [sp, #16]
	add	r0, sp, #8
	movw	r3, #1340
	str	r3, [sp, #20]
	bl	TL_MM_Init
	bl	TL_Enable
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L35:
	.align	2
.L34:
	.word	ble_glue
	.word	furi_hal_bt_hardfault_check
	.word	ble_glue_cmd_buff
	.word	ble_sys_status_not_callback
	.word	ble_sys_user_event_callback
	.word	ble_spare_event_buff
	.word	ble_glue_spare_event_buff
	.word	ble_event_pool
	.size	ble_glue_init, .-ble_glue_init
	.section	.text.ble_glue_get_c2_info,"ax",%progbits
	.align	1
	.global	ble_glue_get_c2_info
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_get_c2_info, %function
ble_glue_get_c2_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L37
	ldr	r0, [r3]
	adds	r0, r0, #16
	bx	lr
.L38:
	.align	2
.L37:
	.word	ble_glue
	.size	ble_glue_get_c2_info, .-ble_glue_get_c2_info
	.section	.text.ble_glue_get_c2_status,"ax",%progbits
	.align	1
	.global	ble_glue_get_c2_status
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_get_c2_status, %function
ble_glue_get_c2_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L40
	ldr	r3, [r3]
	ldrb	r0, [r3, #8]	@ zero_extendqisi2
	bx	lr
.L41:
	.align	2
.L40:
	.word	ble_glue
	.size	ble_glue_get_c2_status, .-ble_glue_get_c2_status
	.section	.rodata.ble_glue_wait_for_c2_start.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"FUS\000"
.LC4:
	.ascii	"Stack\000"
@ Furi log format
.LC5:
	.ascii	"C2 boot completed, mode: %s\000"
.LC6:
	.ascii	"%X\000"
.LC7:
	.ascii	"%d.%d.%d:%s\000"
@ Furi log format
.LC8:
	.ascii	"Core2: FUS: %d.%d.%d, mem %d/%d, flash "
	.ascii	"%d pages\000"
@ Furi log format
.LC9:
	.ascii	"Core2: Stack: %d.%d.%d, branch %d, relt"
	.ascii	"ype %d, stacktype %d, flash %d pages\000"
@ Furi log format
.LC10:
	.ascii	"C2 startup failed\000"
	.section	.text.ble_glue_wait_for_c2_start,"ax",%progbits
	.align	1
	.global	ble_glue_wait_for_c2_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_wait_for_c2_start, %function
ble_glue_wait_for_c2_start:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #52
	add	r4, sp, #24
	mov	r1, #1000
	muls	r1, r0, r1
	mov	r0, r4
	bl	furi_hal_cortex_timer_get
	ldr	r5, .L53
.L45:
	movs	r0, #1
	bl	furi_delay_tick
	ldr	r3, [r5]
	ldrb	r2, [r3, #8]	@ zero_extendqisi2
	cmp	r2, #2
	beq	.L43
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L45
	ldr	r2, .L53+4
	ldr	r1, .L53+8
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r5]
	movs	r2, #1
	strb	r2, [r3, #8]
	movs	r0, #0
	b	.L51
.L52:
	ldr	r3, .L53+12
	ldr	r3, [r3, r2, lsl #2]
.L47:
	ldr	r2, .L53+16
	str	r7, [sp]
	strd	r8, r3, [sp, #4]
	movs	r1, #20
	mov	r3, r6
	mov	r0, r9
	bl	snprintf
	ldrb	r3, [sp, #42]	@ zero_extendqisi2
	strb	r3, [r4, #47]
	ldrb	r3, [sp, #43]	@ zero_extendqisi2
	strb	r3, [r4, #48]
	ldrb	r3, [sp, #44]	@ zero_extendqisi2
	strb	r3, [r4, #49]
	ldrb	r3, [sp, #45]	@ zero_extendqisi2
	strb	r3, [r4, #50]
	ldrb	r3, [sp, #46]	@ zero_extendqisi2
	strb	r3, [r4, #51]
	ldrb	r3, [sp, #47]	@ zero_extendqisi2
	strb	r3, [r4, #52]
	ldr	r4, [r5]
	ldr	r1, .L53+8
	ldrb	r2, [r4, #52]	@ zero_extendqisi2
	ldrb	r3, [r4, #47]	@ zero_extendqisi2
	str	r2, [sp, #16]
	ldrb	r2, [r4, #51]	@ zero_extendqisi2
	str	r2, [sp, #12]
	ldrb	r2, [r4, #50]	@ zero_extendqisi2
	str	r2, [sp, #8]
	ldrb	r2, [r4, #49]	@ zero_extendqisi2
	str	r2, [sp, #4]
	ldrb	r2, [r4, #48]	@ zero_extendqisi2
	str	r2, [sp]
	movs	r0, #4
	ldr	r2, .L53+20
	bl	furi_log_print_format
	ldrb	r2, [r4, #25]	@ zero_extendqisi2
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	str	r2, [sp, #20]
	ldrb	r2, [r4, #26]	@ zero_extendqisi2
	str	r2, [sp, #16]
	ldrb	r2, [r4, #21]	@ zero_extendqisi2
	str	r2, [sp, #12]
	ldrb	r2, [r4, #20]	@ zero_extendqisi2
	str	r2, [sp, #8]
	ldrb	r2, [r4, #19]	@ zero_extendqisi2
	str	r2, [sp, #4]
	ldrb	r2, [r4, #18]	@ zero_extendqisi2
	str	r2, [sp]
	movs	r0, #4
	ldr	r2, .L53+24
	ldr	r1, .L53+8
	bl	furi_log_print_format
	movs	r0, #1
.L51:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L43:
	ldrb	r1, [r3, #16]	@ zero_extendqisi2
	ldr	r2, .L53+28
	ldr	r3, .L53+32
	movs	r0, #4
	cmp	r1, #1
	it	ne
	movne	r3, r2
	ldr	r2, .L53+36
	ldr	r1, .L53+8
	bl	furi_log_print_format
	add	r0, sp, #32
	bl	SHCI_GetWirelessFwInfo
	ldr	r4, [r5]
	ldrb	r3, [sp, #35]	@ zero_extendqisi2
	strb	r3, [r4, #20]
	ldrb	r3, [sp, #36]	@ zero_extendqisi2
	strb	r3, [r4, #21]
	ldrb	r3, [sp, #37]	@ zero_extendqisi2
	strb	r3, [r4, #22]
	ldrb	r3, [sp, #38]	@ zero_extendqisi2
	strb	r3, [r4, #23]
	ldrb	r3, [sp, #39]	@ zero_extendqisi2
	strb	r3, [r4, #24]
	ldrb	r3, [sp, #40]	@ zero_extendqisi2
	strb	r3, [r4, #25]
	ldrb	r3, [sp, #41]	@ zero_extendqisi2
	ldrb	r6, [sp, #32]	@ zero_extendqisi2
	ldrb	r7, [sp, #33]	@ zero_extendqisi2
	ldrb	r8, [sp, #34]	@ zero_extendqisi2
	strb	r6, [r4, #17]
	subs	r2, r3, #1
	uxtb	r2, r2
	cmp	r2, #6
	strb	r7, [r4, #18]
	strb	r8, [r4, #19]
	strb	r3, [r4, #26]
	add	r9, r4, #27
	bls	.L52
	ldr	r2, .L53+40
	ldr	r0, .L53+44
	movs	r1, #3
	bl	snprintf
	ldr	r3, .L53+44
	b	.L47
.L54:
	.align	2
.L53:
	.word	ble_glue
	.word	.LC10
	.word	.LC1
	.word	CSWTCH.53
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC4
	.word	.LC3
	.word	.LC5
	.word	.LC6
	.word	relcode.0
	.size	ble_glue_wait_for_c2_start, .-ble_glue_wait_for_c2_start
	.section	.rodata.ble_glue_start.str1.1,"aMS",%progbits,1
@ Furi log format
.LC11:
	.ascii	"Radio stack startup failed\000"
@ Furi log format
.LC12:
	.ascii	"Radio stack started\000"
	.section	.text.ble_glue_start,"ax",%progbits
	.align	1
	.global	ble_glue_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_start, %function
ble_glue_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L60
	ldr	r3, [r5]
	cbnz	r3, .L56
	mov	ip, #2
	.syntax unified
	sukima479:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldrb	r6, [r3, #8]	@ zero_extendqisi2
	cmp	r6, #2
	bne	.L57
	bl	ble_app_init
	mov	r4, r0
	cbnz	r0, .L58
	ldr	r2, .L60+4
	ldr	r1, .L60+8
	mov	r0, r6
	bl	furi_log_print_format
	ldr	r3, [r5]
	movs	r2, #4
	strb	r2, [r3, #8]
	bl	ble_app_deinit
.L57:
	movs	r4, #0
.L59:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L58:
	ldr	r2, .L60+12
	ldr	r1, .L60+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r5]
	movs	r2, #3
	strb	r2, [r3, #8]
	b	.L59
.L61:
	.align	2
.L60:
	.word	ble_glue
	.word	.LC11
	.word	.LC1
	.word	.LC12
	.size	ble_glue_start, .-ble_glue_start
	.section	.text.ble_glue_stop,"ax",%progbits
	.align	1
	.global	ble_glue_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_stop, %function
ble_glue_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L64
	ldr	r3, [r5]
	cbnz	r3, .L63
	mov	ip, #2
	.syntax unified
	sukima543:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L63:
	bl	ble_event_thread_stop
	ldr	r3, [r5]
	ldr	r0, [r3]
	bl	furi_mutex_free
	ldr	r3, [r5]
	movs	r4, #0
	ldr	r0, [r3, #4]
	str	r4, [r3]
	bl	furi_timer_free
	movw	r2, #1340
	mov	r1, r4
	ldr	r0, .L64+4
	ldr	r6, [r5]
	bl	memset
	movw	r2, #267
	mov	r1, r4
	ldr	r0, .L64+8
	bl	memset
	mov	r2, #266
	mov	r1, r4
	ldr	r0, .L64+12
	bl	memset
	mov	r2, #266
	mov	r1, r4
	ldr	r0, .L64+16
	bl	memset
	mov	r0, r6
	bl	free
	str	r4, [r5]
	pop	{r4, r5, r6, pc}
.L65:
	.align	2
.L64:
	.word	ble_glue
	.word	ble_event_pool
	.word	ble_glue_cmd_buff
	.word	ble_glue_spare_event_buff
	.word	ble_spare_event_buff
	.size	ble_glue_stop, .-ble_glue_stop
	.section	.text.ble_glue_is_alive,"ax",%progbits
	.align	1
	.global	ble_glue_is_alive
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_is_alive, %function
ble_glue_is_alive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L69
	ldr	r0, [r3]
	cbz	r0, .L67
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	cmp	r0, #1
	ite	ls
	movls	r0, #0
	movhi	r0, #1
.L67:
	bx	lr
.L70:
	.align	2
.L69:
	.word	ble_glue
	.size	ble_glue_is_alive, .-ble_glue_is_alive
	.section	.text.ble_glue_is_radio_stack_ready,"ax",%progbits
	.align	1
	.global	ble_glue_is_radio_stack_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_is_radio_stack_ready, %function
ble_glue_is_radio_stack_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L74
	ldr	r0, [r3]
	cbz	r0, .L72
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	subs	r3, r0, #3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L72:
	bx	lr
.L75:
	.align	2
.L74:
	.word	ble_glue
	.size	ble_glue_is_radio_stack_ready, .-ble_glue_is_radio_stack_ready
	.section	.rodata.ble_glue_force_c2_mode.str1.1,"aMS",%progbits,1
@ Furi log format
.LC13:
	.ascii	"Stack isn't installed!\000"
@ Furi log format
.LC14:
	.ascii	"Failed to start Radio Stack with status"
	.ascii	": %02X\000"
@ Furi log format
.LC15:
	.ascii	"FUS state: %X, error = %x\000"
@ Furi log format
.LC16:
	.ascii	"FUS state#2: %X, error = %x\000"
	.section	.text.ble_glue_force_c2_mode,"ax",%progbits
	.align	1
	.global	ble_glue_force_c2_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_force_c2_mode, %function
ble_glue_force_c2_mode:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	cbnz	r0, .L77
	mov	ip, #2
	.syntax unified
	sukima658:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
	ldr	r3, .L85
	ldr	r2, [r3]
	ldrb	r3, [r2, #16]	@ zero_extendqisi2
	cmp	r3, r0
	beq	.L83
	cmp	r3, #1
	bne	.L79
	cmp	r0, #2
	bne	.L80
	ldr	r3, [r2, #16]	@ unaligned
	bic	r3, r3, #-16777216
	bic	r3, r3, #255
	cbnz	r3, .L81
	ldr	r2, .L85+4
	ldr	r1, .L85+8
	movs	r0, #3
	bl	furi_log_print_format
.L80:
	movs	r0, #2
.L78:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L81:
	bl	SHCI_C2_FUS_StartWs
	mov	r3, r0
	cbz	r0, .L84
	ldr	r2, .L85+12
	ldr	r1, .L85+8
	mov	r0, r4
	bl	furi_log_print_format
	b	.L80
.L79:
	cmp	r3, #2
	bne	.L80
	cmp	r0, #1
	bne	.L80
	movs	r3, #0
	add	r0, sp, #15
	strb	r3, [sp, #15]
	bl	SHCI_C2_FUS_GetState
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	str	r3, [sp]
	mov	r5, r0
	mov	r3, r0
	ldr	r2, .L85+16
	ldr	r1, .L85+8
	movs	r0, #5
	bl	furi_log_print_format
	cmp	r5, #255
	bne	.L82
	add	r0, sp, #15
	bl	SHCI_C2_FUS_GetState
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	str	r2, [sp]
	mov	r3, r0
	ldr	r2, .L85+20
	ldr	r1, .L85+8
	movs	r0, #5
	bl	furi_log_print_format
	movs	r4, #3
.L82:
	mov	r0, r4
	b	.L78
.L83:
	movs	r0, #1
	b	.L78
.L84:
	movs	r0, #3
	b	.L78
.L86:
	.align	2
.L85:
	.word	ble_glue
	.word	.LC13
	.word	.LC1
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.size	ble_glue_force_c2_mode, .-ble_glue_force_c2_mode
	.section	.text.ble_glue_reinit_c2,"ax",%progbits
	.align	1
	.global	ble_glue_reinit_c2
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_reinit_c2, %function
ble_glue_reinit_c2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	SHCI_C2_Reinit
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	ble_glue_reinit_c2, .-ble_glue_reinit_c2
	.section	.rodata.ble_glue_fus_get_status.str1.1,"aMS",%progbits,1
@ Furi log format
.LC17:
	.ascii	"FUS state: %x, error: %x\000"
	.section	.text.ble_glue_fus_get_status,"ax",%progbits
	.align	1
	.global	ble_glue_fus_get_status
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_fus_get_status, %function
ble_glue_fus_get_status:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, .L94
	ldr	r3, [r3]
	ldrb	r5, [r3, #16]	@ zero_extendqisi2
	cmp	r5, #1
	sub	sp, sp, #20
	beq	.L89
	mov	ip, #2
	.syntax unified
	sukima803:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L89:
	movs	r3, #0
	add	r0, sp, #15
	strb	r3, [sp, #15]
	bl	SHCI_C2_FUS_GetState
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r2, .L94+4
	ldr	r1, .L94+8
	mov	r3, r0
	mov	r4, r0
	movs	r0, #4
	bl	furi_log_print_format
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	cbnz	r3, .L92
	cmp	r4, #255
	beq	.L92
	subs	r4, r4, #16
	uxtb	r4, r4
	cmp	r4, #47
	it	ls
	movls	r5, #4
.L90:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L92:
	movs	r5, #2
	b	.L90
.L95:
	.align	2
.L94:
	.word	ble_glue
	.word	.LC17
	.word	.LC1
	.size	ble_glue_fus_get_status, .-ble_glue_fus_get_status
	.section	.rodata.ble_glue_fus_stack_delete.str1.1,"aMS",%progbits,1
@ Furi log format
.LC18:
	.ascii	"Erasing stack\000"
@ Furi log format
.LC19:
	.ascii	"Cmd res = %x\000"
	.section	.text.ble_glue_fus_stack_delete,"ax",%progbits
	.align	1
	.global	ble_glue_fus_stack_delete
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_fus_stack_delete, %function
ble_glue_fus_stack_delete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L99
	ldr	r1, .L99+4
	movs	r0, #4
	bl	furi_log_print_format
	bl	SHCI_C2_FUS_FwDelete
	ldr	r2, .L99+8
	ldr	r1, .L99+4
	mov	r4, r0
	mov	r3, r0
	movs	r0, #4
	bl	furi_log_print_format
	cbz	r4, .L98
	bl	ble_glue_fus_get_status
	movs	r0, #2
.L97:
	pop	{r4, pc}
.L98:
	movs	r0, #4
	b	.L97
.L100:
	.align	2
.L99:
	.word	.LC18
	.word	.LC1
	.word	.LC19
	.size	ble_glue_fus_stack_delete, .-ble_glue_fus_stack_delete
	.section	.rodata.ble_glue_fus_stack_install.str1.1,"aMS",%progbits,1
@ Furi log format
.LC20:
	.ascii	"Installing stack\000"
	.section	.text.ble_glue_fus_stack_install,"ax",%progbits
	.align	1
	.global	ble_glue_fus_stack_install
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_fus_stack_install, %function
ble_glue_fus_stack_install:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r2, .L104
	mov	r4, r0
	mov	r5, r1
	movs	r0, #4
	ldr	r1, .L104+4
	bl	furi_log_print_format
	mov	r1, r5
	mov	r0, r4
	bl	SHCI_C2_FUS_FwUpgrade
	ldr	r2, .L104+8
	ldr	r1, .L104+4
	mov	r4, r0
	mov	r3, r0
	movs	r0, #4
	bl	furi_log_print_format
	cbz	r4, .L103
	bl	ble_glue_fus_get_status
	movs	r0, #2
.L102:
	pop	{r3, r4, r5, pc}
.L103:
	movs	r0, #4
	b	.L102
.L105:
	.align	2
.L104:
	.word	.LC20
	.word	.LC1
	.word	.LC19
	.size	ble_glue_fus_stack_install, .-ble_glue_fus_stack_install
	.section	.text.ble_glue_fus_wait_operation,"ax",%progbits
	.align	1
	.global	ble_glue_fus_wait_operation
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_fus_wait_operation, %function
ble_glue_fus_wait_operation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L111
	ldr	r3, [r3]
	ldrb	r4, [r3, #16]	@ zero_extendqisi2
	cmp	r4, #1
	beq	.L107
	mov	ip, #2
	.syntax unified
	sukima954:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L107:
	bl	ble_glue_fus_get_status
	cmp	r0, #4
	bne	.L108
	movs	r0, #20
	bl	furi_delay_ms
	b	.L107
.L108:
	cmp	r0, #2
	ite	ne
	movne	r0, r4
	moveq	r0, #2
	pop	{r4, pc}
.L112:
	.align	2
.L111:
	.word	ble_glue
	.size	ble_glue_fus_wait_operation, .-ble_glue_fus_wait_operation
	.section	.text.ble_glue_get_hardfault_info,"ax",%progbits
	.align	1
	.global	ble_glue_get_hardfault_info
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_glue_get_hardfault_info, %function
ble_glue_get_hardfault_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L116
	ldr	r2, .L116+4
	ldr	r0, [r3]
	cmp	r0, r2
	ite	eq
	moveq	r0, r3
	movne	r0, #0
	bx	lr
.L117:
	.align	2
.L116:
	.word	537067520
	.word	292617487
	.size	ble_glue_get_hardfault_info, .-ble_glue_get_hardfault_info
	.section	.rodata.furi_hal_bt_hardfault_check.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"ST(R) Copro(R) HardFault\000"
	.section	.text.furi_hal_bt_hardfault_check,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_hardfault_check, %function
furi_hal_bt_hardfault_check:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	ble_glue_get_hardfault_info
	cbz	r0, .L118
	ldr	ip, .L120
	.syntax unified
	sukima1017:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	pop	{r3, pc}
.L121:
	.align	2
.L120:
	.word	.LC21
	.size	furi_hal_bt_hardfault_check, .-furi_hal_bt_hardfault_check
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"F\000"
.LC23:
	.ascii	"H\000"
.LC24:
	.ascii	"L\000"
.LC25:
	.ascii	"Be\000"
.LC26:
	.ascii	"Ba\000"
.LC27:
	.ascii	"F+\000"
.LC28:
	.ascii	"H+\000"
	.section	.rodata.CSWTCH.53,"a"
	.align	2
	.type	CSWTCH.53, %object
	.size	CSWTCH.53, 28
CSWTCH.53:
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.section	.bss.relcode.0,"aw",%nobits
	.type	relcode.0, %object
	.size	relcode.0, 3
relcode.0:
	.space	3
	.section	.bss.ble_glue,"aw",%nobits
	.align	2
	.type	ble_glue, %object
	.size	ble_glue, 4
ble_glue:
	.space	4
	.section	MB_MEM2,"aw"
	.align	2
	.type	ble_spare_event_buff, %object
	.size	ble_spare_event_buff, 266
ble_spare_event_buff:
	.space	266
	.align	2
	.type	ble_glue_spare_event_buff, %object
	.size	ble_glue_spare_event_buff, 266
ble_glue_spare_event_buff:
	.space	266
	.align	2
	.type	ble_glue_cmd_buff, %object
	.size	ble_glue_cmd_buff, 267
ble_glue_cmd_buff:
	.space	267
	.align	2
	.type	ble_event_pool, %object
	.size	ble_event_pool, 1340
ble_event_pool:
	.space	1340
