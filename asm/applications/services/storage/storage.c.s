@ Main firmware build of applications/services/storage/storage.c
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
	.file	"storage.c"
	.text
	.section	.rodata.sd_mount_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
	.section	.text.sd_mount_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_mount_callback, %function
sd_mount_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r4, #0
	mov	r5, r0
	mov	r1, r4
	add	r0, sp, #4
	strb	r4, [sp, #4]
	bl	flipper_mount_callback
	ldr	r0, [r5, #84]
	add	r1, sp, #4
	bl	furi_pubsub_publish
	ldr	r0, .L2
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	sd_mount_callback, .-sd_mount_callback
	.section	.text.storage_app_sd_icon_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_app_sd_icon_draw_callback, %function
storage_app_sd_icon_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r1, #16]	@ zero_extendqisi2
	cbz	r2, .L5
	cmp	r2, #1
	beq	.L4
	ldr	r3, .L10
	movs	r2, #0
	b	.L9
.L5:
	ldr	r3, .L10+4
.L9:
	mov	r1, r2
	b	canvas_draw_icon
.L4:
	bx	lr
.L11:
	.align	2
.L10:
	.word	I_SDcardFail_11x8
	.word	I_SDcardMounted_11x8
	.size	storage_app_sd_icon_draw_callback, .-storage_app_sd_icon_draw_callback
	.section	.text.storage_app_alloc,"ax",%progbits
	.align	1
	.global	storage_app_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_app_alloc, %function
storage_app_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #88
	bl	malloc
	movs	r1, #16
	mov	r4, r0
	movs	r0, #8
	bl	furi_message_queue_alloc
	str	r0, [r4]
	bl	furi_pubsub_alloc
	adds	r6, r4, #4
	str	r0, [r4, #84]
	mov	r0, r6
	bl	storage_data_init
	add	r5, r4, #28
	mov	r0, r6
	bl	storage_data_timestamp
	mov	r0, r5
	bl	storage_data_init
	mov	r0, r5
	add	r5, r4, #52
	bl	storage_data_timestamp
	mov	r0, r5
	bl	storage_data_init
	mov	r0, r5
	bl	storage_data_timestamp
	mov	r0, r6
	bl	storage_ext_init
	mov	r0, r5
	bl	storage_mnt_init
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	subs	r3, r3, #1
	it	ne
	movne	r3, #1
	strb	r3, [r4, #80]
	bl	view_port_alloc
	mov	r5, r0
	str	r0, [r4, #76]
	ldr	r0, .L13
	bl	icon_get_width
	uxtb	r1, r0
	mov	r0, r5
	bl	view_port_set_width
	ldr	r0, [r4, #76]
	ldr	r1, .L13+4
	mov	r2, r4
	bl	view_port_draw_callback_set
	ldr	r0, [r4, #76]
	ldrb	r1, [r4, #80]	@ zero_extendqisi2
	bl	view_port_enabled_set
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L14:
	.align	2
.L13:
	.word	I_SDcardMounted_11x8
	.word	storage_app_sd_icon_draw_callback
	.size	storage_app_alloc, .-storage_app_alloc
	.section	.rodata.storage_tick.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"SD card unmount\000"
.LC2:
	.ascii	"Storage\000"
@ Furi log format
.LC3:
	.ascii	"SD card mount\000"
@ Furi log format
.LC4:
	.ascii	"SD card mount error\000"
	.section	.text.storage_tick,"ax",%progbits
	.align	1
	.global	storage_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_tick, %function
storage_tick:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	adds	r5, r0, #4
	add	r6, r0, #76
.L17:
	ldr	r3, [r5, #4]
	cbz	r3, .L16
	mov	r0, r5
	blx	r3
.L16:
	adds	r5, r5, #24
	cmp	r5, r6
	bne	.L17
	ldrb	r5, [r4, #16]	@ zero_extendqisi2
	cmp	r5, #1
	bne	.L18
	ldrb	r3, [r4, #80]	@ zero_extendqisi2
	cbz	r3, .L18
	movs	r1, #0
	ldr	r0, [r4, #76]
	strb	r1, [r4, #80]
	bl	view_port_enabled_set
	ldr	r1, .L32
	ldr	r2, .L32+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #84]
	strb	r5, [sp, #4]
	add	r1, sp, #4
	bl	furi_pubsub_publish
.L18:
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbz	r3, .L19
	subs	r3, r3, #2
	cmp	r3, #3
	bhi	.L15
.L19:
	ldrb	r3, [r4, #80]	@ zero_extendqisi2
	cbnz	r3, .L15
	movs	r1, #1
	ldr	r0, [r4, #76]
	strb	r1, [r4, #80]
	bl	view_port_enabled_set
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L21
	ldr	r2, .L32+8
	ldr	r1, .L32
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, .L32+12
	mov	r2, #3072
	mov	r1, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	run_parallel
.L21:
	ldr	r1, .L32
	ldr	r2, .L32+16
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #2
	ldr	r0, [r4, #84]
	strb	r3, [sp, #4]
	add	r1, sp, #4
	bl	furi_pubsub_publish
.L15:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L33:
	.align	2
.L32:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	sd_mount_callback
	.word	.LC4
	.size	storage_tick, .-storage_tick
	.section	.text.storage_srv,"ax",%progbits
	.align	1
	.global	storage_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_srv, %function
storage_srv:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	bl	storage_app_alloc
	mov	r4, r0
	mov	r1, r0
	ldr	r0, .L38
	bl	furi_record_create
.L35:
	ldr	r0, [r4]
	mov	r2, #1000
	mov	r1, sp
	bl	furi_message_queue_get
	cbnz	r0, .L36
	mov	r1, sp
	mov	r0, r4
	bl	storage_process_message
	b	.L35
.L36:
	mov	r0, r4
	bl	storage_tick
	b	.L35
.L39:
	.align	2
.L38:
	.word	.LC0
	.size	storage_srv, .-storage_srv
