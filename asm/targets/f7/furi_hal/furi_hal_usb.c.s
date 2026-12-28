@ Main firmware build of targets/f7/furi_hal/furi_hal_usb.c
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
	.file	"furi_hal_usb.c"
	.text
	.section	.rodata.usb_process_mode_start.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"USB Mode change done\000"
.LC1:
	.ascii	"FuriHalUsb\000"
	.section	.text.usb_process_mode_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usb_process_mode_start, %function
usb_process_mode_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, .L10
	ldr	r3, [r5, #12]
	mov	r4, r0
	mov	r6, r1
	cbz	r3, .L2
	ldr	r3, [r3, #4]
	ldr	r0, .L10+4
	blx	r3
.L2:
	.syntax unified
	cpsid i
	.thumb
	.syntax unified
	strd	r4, r6, [r5, #12]
	.syntax unified
	cpsie i
	.thumb
	.syntax unified
	cbz	r4, .L1
	ldr	r7, .L10+4
	ldr	r3, [r4]
	mov	r2, r6
	mov	r1, r4
	mov	r0, r7
	blx	r3
	ldr	r3, .L10+8
	ldr	r2, .L10+12
	ldr	r1, .L10+16
	str	r3, [r7, #20]
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #1
	strb	r3, [r5, #8]
.L1:
	pop	{r3, r4, r5, r6, r7, pc}
.L11:
	.align	2
.L10:
	.word	usb
	.word	udev
	.word	reset_evt
	.word	.LC0
	.word	.LC1
	.size	usb_process_mode_start, .-usb_process_mode_start
	.section	.text.reset_evt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	reset_evt, %function
reset_evt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L14
	ldr	r0, [r4]
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
	ldr	r3, [r4, #20]
	cbz	r3, .L12
	ldr	r1, [r4, #24]
	movs	r0, #0
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L12:
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	usb
	.size	reset_evt, .-reset_evt
	.section	.text.usb_descriptor_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usb_descriptor_get, %function
usb_descriptor_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L47
	ldrh	r3, [r0, #2]
	ldr	r0, [r4, #12]
	mov	r5, r2
	mov	r6, r1
	lsrs	r2, r3, #8
	cbz	r0, .L18
	cmp	r2, #2
	beq	.L19
	cmp	r2, #3
	beq	.L20
	cmp	r2, #1
	beq	.L21
.L18:
	movs	r0, #0
.L22:
	pop	{r4, r5, r6, pc}
.L21:
	ldr	r0, [r4]
	bl	furi_thread_get_id
	movs	r1, #2
	bl	furi_thread_flags_set
	ldr	r3, [r4, #20]
	cbz	r3, .L23
	ldr	r1, [r4, #24]
	movs	r0, #3
	blx	r3
.L23:
	ldr	r3, [r4, #12]
	ldr	r3, [r3, #16]
.L43:
	cbnz	r3, .L25
	b	.L18
.L19:
	ldr	r3, [r0, #32]
	ldrh	r2, [r3, #2]
	cbnz	r2, .L26
.L25:
	ldrb	r2, [r3]	@ zero_extendqisi2
.L26:
	str	r3, [r6]
	movs	r0, #1
	strh	r2, [r5]	@ movhi
	b	.L22
.L20:
	ands	r3, r3, #255
	beq	.L29
	cmp	r3, #1
	bne	.L27
	ldr	r3, [r0, #20]
	b	.L43
.L27:
	cmp	r3, #2
	bne	.L28
	ldr	r3, [r0, #24]
	b	.L43
.L28:
	cmp	r3, #3
	bne	.L18
	ldr	r3, [r0, #28]
	b	.L43
.L29:
	ldr	r3, .L47+4
	b	.L25
.L48:
	.align	2
.L47:
	.word	usb
	.word	dev_lang_desc
	.size	usb_descriptor_get, .-usb_descriptor_get
	.section	.text.wkup_evt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	wkup_evt, %function
wkup_evt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L55
	ldr	r3, [r4, #12]
	cbz	r3, .L50
	ldrb	r2, [r4, #9]	@ zero_extendqisi2
	cbnz	r2, .L50
	movs	r2, #1
	ldr	r3, [r3, #8]
	ldr	r0, .L55+4
	strb	r2, [r4, #9]
	blx	r3
	bl	furi_hal_power_insomnia_enter
.L50:
	ldr	r3, [r4, #20]
	cbz	r3, .L49
	ldr	r1, [r4, #24]
	movs	r0, #1
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L49:
	pop	{r4, pc}
.L56:
	.align	2
.L55:
	.word	usb
	.word	udev
	.size	wkup_evt, .-wkup_evt
	.section	.text.susp_evt,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	susp_evt, %function
susp_evt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L66
	ldr	r3, [r4, #12]
	cbz	r3, .L58
	ldrb	r2, [r4, #9]	@ zero_extendqisi2
	cbz	r2, .L58
	movs	r2, #0
	ldr	r3, [r3, #12]
	ldr	r0, .L66+4
	strb	r2, [r4, #9]
	blx	r3
	bl	furi_hal_power_insomnia_exit
.L58:
	ldr	r3, [r4, #20]
	cbz	r3, .L57
	ldr	r1, [r4, #24]
	movs	r0, #2
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L57:
	pop	{r4, pc}
.L67:
	.align	2
.L66:
	.word	usb
	.word	udev
	.size	susp_evt, .-susp_evt
	.section	.text.furi_hal_usb_send_message,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_send_message, %function
furi_hal_usb_send_message:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L69
	mov	r4, r0
	mov	r2, #-1
	mov	r1, r0
	ldr	r0, [r5, #4]
	bl	furi_message_queue_put
	ldr	r0, [r5]
	bl	furi_thread_get_id
	movs	r1, #4
	bl	furi_thread_flags_set
	ldr	r0, [r4]
	mov	r3, #-1
	movs	r2, #0
	movs	r1, #1
	bl	furi_event_flag_wait
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	furi_event_flag_free
.L70:
	.align	2
.L69:
	.word	usb
	.size	furi_hal_usb_send_message, .-furi_hal_usb_send_message
	.section	.text.NVIC_EncodePriority.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	NVIC_EncodePriority.constprop.0, %function
NVIC_EncodePriority.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	and	r0, r0, #7
	rsb	r2, r0, #7
	adds	r3, r0, #4
	cmp	r2, #4
	it	cs
	movcs	r2, #4
	cmp	r3, #6
	mov	r3, #-1
	lsl	r3, r3, r2
	ite	hi
	subhi	r0, r0, #3
	movls	r0, #0
	bic	r1, r1, r3
	lsl	r0, r1, r0
	bx	lr
	.size	NVIC_EncodePriority.constprop.0, .-NVIC_EncodePriority.constprop.0
	.section	.text.usbd_connect.constprop.0.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usbd_connect.constprop.0.isra.0, %function
usbd_connect.constprop.0.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L75
	ldr	r3, [r3]
	ldr	r3, [r3, #8]
	bx	r3
.L76:
	.align	2
.L75:
	.word	udev
	.size	usbd_connect.constprop.0.isra.0, .-usbd_connect.constprop.0.isra.0
	.section	.rodata.usb_process_mode_reinit.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"USB Reinit\000"
	.section	.text.usb_process_mode_reinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	usb_process_mode_reinit, %function
usb_process_mode_reinit:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r5, .L78
	ldr	r2, .L78+4
	ldr	r1, .L78+8
	ldr	r6, .L78+12
	movs	r4, #0
	movs	r0, #4
	str	r4, [r5, #20]
	bl	furi_log_print_format
	mov	r2, r4
	mov	r1, r4
	mov	r0, r5
	bl	susp_evt
	mov	r7, sp
	mov	r0, r4
	bl	usbd_connect.constprop.0.isra.0
	mov	r0, r7
	strb	r4, [r6, #8]
	bl	__furi_critical_enter
	ldr	r3, [r5]
	mov	r0, r4
	ldr	r3, [r3, #4]
	blx	r3
	ldr	r3, [r5]
	movs	r0, #1
	ldr	r3, [r3, #4]
	blx	r3
	ldm	r7, {r0, r1}
	bl	__furi_critical_exit
	mov	r0, #500
	bl	furi_delay_ms
	ldrd	r0, r1, [r6, #12]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	usb_process_mode_start
.L79:
	.align	2
.L78:
	.word	udev
	.word	.LC2
	.word	.LC1
	.word	usb
	.size	usb_process_mode_reinit, .-usb_process_mode_reinit
	.section	.rodata.furi_hal_usb_thread.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Mode lock\000"
.LC4:
	.ascii	"Mode unlock\000"
.LC5:
	.ascii	"USB Disable\000"
.LC6:
	.ascii	"USB Enable\000"
	.section	.text.furi_hal_usb_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_thread, %function
furi_hal_usb_thread:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, .L132
	sub	sp, sp, #28
	ldr	r0, [r4, #4]
	bl	furi_message_queue_get_count
	cbz	r0, .L81
	ldr	r0, [r4]
	bl	furi_thread_get_id
	movs	r1, #4
	bl	furi_thread_flags_set
.L81:
	movs	r5, #0
	ldr	r9, .L132+24
	mov	r6, r5
.L82:
	mov	r2, #500
	movs	r1, #0
	movs	r0, #7
	bl	furi_thread_flags_wait
	movs	r2, #0
	mov	r7, r0
	add	r1, sp, #4
	ldr	r0, [r4, #4]
	bl	furi_message_queue_get
	cbnz	r0, .L83
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cmp	r3, #8
	bhi	.L84
	tbb	[pc, r3]
.L86:
	.byte	(.L94-.L86)/2
	.byte	(.L93-.L86)/2
	.byte	(.L92-.L86)/2
	.byte	(.L91-.L86)/2
	.byte	(.L90-.L86)/2
	.byte	(.L89-.L86)/2
	.byte	(.L88-.L86)/2
	.byte	(.L87-.L86)/2
	.byte	(.L85-.L86)/2
	.p2align 1
.L94:
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	ldr	r10, [sp, #20]
	cbnz	r3, .L104
	ldrd	fp, r8, [sp, #12]
	ldr	r2, [r4, #12]
	cmp	fp, r2
	bne	.L96
	ldr	r2, [r4, #16]
	cmp	r8, r2
	beq	.L97
.L96:
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	cbz	r2, .L98
	movs	r2, #0
	mov	r1, r2
	ldr	r0, .L132+4
	bl	susp_evt
	movs	r0, #0
	bl	usbd_connect.constprop.0.isra.0
	movs	r2, #0
	mov	r0, #500
	strb	r2, [r4, #8]
	bl	furi_delay_ms
.L98:
	mov	r1, r8
	mov	r0, fp
	bl	usb_process_mode_start
.L97:
	movs	r3, #1
.L95:
	strb	r3, [r10]
.L84:
	ldr	r0, [sp, #4]
	movs	r1, #1
	bl	furi_event_flag_set
.L83:
	cmp	r7, #0
	blt	.L99
	lsls	r2, r7, #31
	bpl	.L100
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cbz	r3, .L100
	movs	r3, #1
	strb	r3, [r4, #11]
	movs	r5, #0
.L100:
	lsls	r3, r7, #30
	bpl	.L82
.L130:
	strb	r6, [r4, #11]
	b	.L82
.L104:
	movs	r3, #0
	b	.L95
.L93:
	ldr	r3, [sp, #20]
	ldr	r2, [r4, #12]
	str	r2, [r3]
	b	.L84
.L92:
	ldr	r2, .L132+8
	ldr	r1, .L132+12
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #1
	strb	r3, [r4, #10]
	b	.L84
.L91:
	ldr	r2, .L132+16
	ldr	r1, .L132+12
	movs	r0, #4
	bl	furi_log_print_format
	strb	r6, [r4, #10]
	b	.L84
.L90:
	ldr	r3, [sp, #20]
	ldrb	r2, [r4, #10]	@ zero_extendqisi2
	strb	r2, [r3]
	b	.L84
.L88:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L84
	movs	r2, #0
	mov	r1, r2
	ldr	r0, .L132+4
	bl	susp_evt
	movs	r0, #0
	bl	usbd_connect.constprop.0.isra.0
	strb	r6, [r4, #8]
	strb	r6, [r4, #11]
	mov	r2, r9
.L131:
	ldr	r1, .L132+12
	movs	r0, #4
	bl	furi_log_print_format
	b	.L84
.L89:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L84
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L84
	movs	r0, #1
	bl	usbd_connect.constprop.0.isra.0
	movs	r3, #1
	ldr	r2, .L132+20
	strb	r3, [r4, #8]
	b	.L131
.L87:
	bl	usb_process_mode_reinit
	b	.L84
.L85:
	ldr	r3, [sp, #12]
	str	r3, [r4, #20]
	ldr	r3, [sp, #16]
	str	r3, [r4, #24]
	b	.L84
.L99:
	ldrb	r3, [r4, #11]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L82
	adds	r5, r5, #1
	uxtb	r5, r5
	cmp	r5, #4
	bls	.L82
	bl	usb_process_mode_reinit
	b	.L130
.L133:
	.align	2
.L132:
	.word	usb
	.word	udev
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.word	.LC6
	.word	.LC5
	.size	furi_hal_usb_thread, .-furi_hal_usb_thread
	.section	.rodata.furi_hal_usb_init.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"UsbDriver\000"
.LC8:
	.ascii	"Init OK\000"
	.section	.text.furi_hal_usb_init,"ax",%progbits
	.align	1
	.global	furi_hal_usb_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_init, %function
furi_hal_usb_init:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #1476395008
	push	{r4, r5, r6, r7, lr}
	ldr	r3, [r2, #136]
	ldr	r4, .L135
	ldr	r7, .L135+4
	bic	r3, r3, #201326592
	orr	r3, r3, #67108864
	str	r3, [r2, #136]
	ldr	r3, [r2, #1028]
	orr	r3, r3, #1024
	sub	sp, sp, #36
	str	r3, [r2, #1028]
	mov	r2, #6144
	movs	r3, #2
	strd	r2, r3, [sp, #8]
	movs	r5, #0
	movs	r3, #3
	add	r1, sp, #8
	strd	r3, r5, [sp, #16]
	mov	r0, #1207959552
	movs	r3, #10
	str	r3, [sp, #28]
	str	r5, [sp, #24]
	bl	LL_GPIO_Init
	ldr	r3, .L135+8
	str	r3, [r4]
	movs	r3, #8
	strb	r3, [r4, #96]
	ldr	r3, .L135+12
	mov	r6, sp
	strd	r3, r3, [r4, #84]
	mov	r0, r6
	movs	r3, #120
	strh	r3, [r4, #94]	@ movhi
	bl	__furi_critical_enter
	ldr	r3, [r4]
	movs	r0, #1
	ldr	r3, [r3, #4]
	blx	r3
	ldm	r6, {r0, r1}
	bl	__furi_critical_exit
	ldr	r3, .L135+16
	str	r3, [r4, #16]
	ldr	r3, .L135+20
	ldr	r0, [r7, #12]
	str	r3, [r4, #28]
	ldr	r3, .L135+24
	str	r3, [r4, #32]
	ldr	r4, .L135+28
	ldr	r6, .L135+32
	strb	r5, [r4, #8]
	movs	r1, #5
	ubfx	r0, r0, #8, #3
	str	r5, [r4, #12]
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r6, #788]
	ldr	r0, [r7, #12]
	movs	r1, #15
	ubfx	r0, r0, #8, #3
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r6, #787]
	mov	r3, #1048576
	str	r3, [r6]
	mov	r3, #524288
	str	r3, [r6]
	movs	r1, #20
	movs	r0, #1
	bl	furi_message_queue_alloc
	mov	r3, r5
	ldr	r2, .L135+36
	str	r0, [r4, #4]
	mov	r1, #1024
	ldr	r0, .L135+40
	bl	furi_thread_alloc_service
	str	r0, [r4]
	bl	furi_thread_start
	ldr	r2, .L135+44
	ldr	r1, .L135+48
	movs	r0, #4
	bl	furi_log_print_format
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L136:
	.align	2
.L135:
	.word	udev
	.word	-536810240
	.word	usbd_devfs
	.word	ubuf
	.word	usb_descriptor_get
	.word	susp_evt
	.word	wkup_evt
	.word	usb
	.word	-536813312
	.word	furi_hal_usb_thread
	.word	.LC7
	.word	.LC8
	.word	.LC1
	.size	furi_hal_usb_init, .-furi_hal_usb_init
	.section	.text.furi_hal_usb_set_config,"ax",%progbits
	.align	1
	.global	furi_hal_usb_set_config
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_set_config, %function
furi_hal_usb_set_config:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #24
	movs	r6, #0
	mov	r4, r1
	mov	r5, r0
	str	r6, [sp]
	bl	furi_event_flag_alloc
	str	r0, [sp, #4]
	add	r0, sp, #4
	strd	r5, r4, [sp, #12]
	strb	r6, [sp, #8]
	str	sp, [sp, #20]
	bl	furi_hal_usb_send_message
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	furi_hal_usb_set_config, .-furi_hal_usb_set_config
	.section	.text.furi_hal_usb_get_config,"ax",%progbits
	.align	1
	.global	furi_hal_usb_get_config
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_get_config, %function
furi_hal_usb_get_config:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r1, #0
	movs	r2, #20
	add	r0, sp, #4
	str	r1, [sp]
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #1
	str	r0, [sp, #4]
	add	r0, sp, #4
	strb	r3, [sp, #8]
	str	sp, [sp, #20]
	bl	furi_hal_usb_send_message
	ldr	r0, [sp]
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_usb_get_config, .-furi_hal_usb_get_config
	.section	.text.furi_hal_usb_lock,"ax",%progbits
	.align	1
	.global	furi_hal_usb_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_lock, %function
furi_hal_usb_lock:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #4
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #2
	str	r0, [sp, #4]
	add	r0, sp, #4
	strb	r3, [sp, #8]
	bl	furi_hal_usb_send_message
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_usb_lock, .-furi_hal_usb_lock
	.section	.text.furi_hal_usb_unlock,"ax",%progbits
	.align	1
	.global	furi_hal_usb_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_unlock, %function
furi_hal_usb_unlock:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #4
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #3
	str	r0, [sp, #4]
	add	r0, sp, #4
	strb	r3, [sp, #8]
	bl	furi_hal_usb_send_message
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_usb_unlock, .-furi_hal_usb_unlock
	.section	.text.furi_hal_usb_is_locked,"ax",%progbits
	.align	1
	.global	furi_hal_usb_is_locked
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_is_locked, %function
furi_hal_usb_is_locked:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r1, #0
	movs	r2, #20
	add	r0, sp, #4
	str	r1, [sp]
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #4
	str	r0, [sp, #4]
	add	r0, sp, r3
	strb	r3, [sp, #8]
	str	sp, [sp, #20]
	bl	furi_hal_usb_send_message
	ldrb	r0, [sp]	@ zero_extendqisi2
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_usb_is_locked, .-furi_hal_usb_is_locked
	.section	.text.furi_hal_usb_disable,"ax",%progbits
	.align	1
	.global	furi_hal_usb_disable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_disable, %function
furi_hal_usb_disable:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #4
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #6
	str	r0, [sp, #4]
	add	r0, sp, #4
	strb	r3, [sp, #8]
	bl	furi_hal_usb_send_message
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_usb_disable, .-furi_hal_usb_disable
	.section	.text.furi_hal_usb_enable,"ax",%progbits
	.align	1
	.global	furi_hal_usb_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_enable, %function
furi_hal_usb_enable:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #4
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #5
	str	r0, [sp, #4]
	add	r0, sp, #4
	strb	r3, [sp, #8]
	bl	furi_hal_usb_send_message
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_usb_enable, .-furi_hal_usb_enable
	.section	.text.furi_hal_usb_reinit,"ax",%progbits
	.align	1
	.global	furi_hal_usb_reinit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_reinit, %function
furi_hal_usb_reinit:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #4
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #7
	str	r0, [sp, #4]
	add	r0, sp, #4
	strb	r3, [sp, #8]
	bl	furi_hal_usb_send_message
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_usb_reinit, .-furi_hal_usb_reinit
	.section	.text.furi_hal_usb_set_state_callback,"ax",%progbits
	.align	1
	.global	furi_hal_usb_set_state_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_usb_set_state_callback, %function
furi_hal_usb_set_state_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	movs	r2, #20
	mov	r5, r0
	mov	r4, r1
	add	r0, sp, #4
	movs	r1, #0
	bl	memset
	bl	furi_event_flag_alloc
	movs	r3, #8
	str	r0, [sp, #4]
	add	r0, sp, #4
	strd	r5, r4, [sp, #12]
	strb	r3, [sp, #8]
	bl	furi_hal_usb_send_message
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
	.size	furi_hal_usb_set_state_callback, .-furi_hal_usb_set_state_callback
	.section	.rodata.dev_lang_desc,"a"
	.align	1
	.type	dev_lang_desc, %object
	.size	dev_lang_desc, 4
dev_lang_desc:
	.byte	4
	.byte	3
	.short	1033
	.global	udev
	.section	MB_MEM2,"aw"
	.align	2
	.type	udev, %object
	.size	udev, 100
udev:
	.space	100
	.align	2
	.type	ubuf, %object
	.size	ubuf, 128
ubuf:
	.space	128
	.align	2
	.type	usb, %object
	.size	usb, 28
usb:
	.space	28
