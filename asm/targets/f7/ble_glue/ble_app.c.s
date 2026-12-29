@ Main firmware build of targets/f7/ble_glue/ble_app.c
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
	.file	"ble_app.c"
	.text
	.section	.text.ble_app_hci_status_not_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_app_hci_status_not_handler, %function
ble_app_hci_status_not_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L2
	bl	furi_hal_power_insomnia_enter
	ldr	r3, .L4
	ldr	r3, [r3]
	mov	r1, #-1
	ldr	r0, [r3]
	pop	{r3, lr}
	b	furi_mutex_acquire
.L2:
	cmp	r0, #1
	bne	.L1
	ldr	r3, .L4
	ldr	r3, [r3]
	ldr	r0, [r3]
	bl	furi_mutex_release
	pop	{r3, lr}
	b	furi_hal_power_insomnia_exit
.L1:
	pop	{r3, pc}
.L5:
	.align	2
.L4:
	.word	ble_app
	.size	ble_app_hci_status_not_handler, .-ble_app_hci_status_not_handler
	.section	.text.ble_app_hci_event_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_app_hci_event_handler, %function
ble_app_hci_event_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L8
	ldr	r3, [r3]
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L7
	mov	ip, #2
	.syntax unified
	sukima55:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldr	r0, [r0, #4]
	adds	r0, r0, #8
	bl	ble_event_dispatcher_process_event
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	strb	r0, [r4]
	pop	{r4, pc}
.L9:
	.align	2
.L8:
	.word	ble_app
	.size	ble_app_hci_event_handler, .-ble_app_hci_event_handler
	.section	.rodata.ble_app_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Failed to configure 2nd core: %d\000"
.LC1:
	.ascii	"Bt\000"
@ Furi log format
.LC2:
	.ascii	"Failed to start ble stack: %d\000"
@ Furi log format
.LC3:
	.ascii	"Failed to set flash activity control: %"
	.ascii	"d\000"
	.section	.text.ble_app_init,"ax",%progbits
	.align	1
	.global	ble_app_init
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_app_init, %function
ble_app_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #8
	bl	malloc
	ldr	r5, .L18
	mov	r4, r0
	str	r0, [r5]
	movs	r0, #0
	bl	furi_mutex_alloc
	movs	r1, #0
	str	r0, [r4]
	movs	r0, #1
	ldr	r4, [r5]
	bl	furi_semaphore_alloc
	ldr	r1, .L18+4
	str	r0, [r4, #4]
	ldr	r0, .L18+8
	bl	hci_init
	ldr	r0, .L18+12
	bl	SHCI_C2_Config
	mov	r4, r0
	cbz	r0, .L11
	ldr	r2, .L18+16
	mov	r3, r0
.L17:
	ldr	r1, .L18+20
	movs	r0, #2
	bl	furi_log_print_format
.L12:
	clz	r0, r4
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, pc}
.L11:
	ldr	r0, .L18+24
	bl	SHCI_C2_BLE_Init
	mov	r4, r0
	cbz	r0, .L13
	ldr	r2, .L18+28
	mov	r3, r0
	b	.L17
.L13:
	movs	r0, #1
	bl	SHCI_C2_SetFlashActivityControl
	mov	r4, r0
	cmp	r0, #0
	beq	.L12
	ldr	r2, .L18+32
	mov	r3, r0
	b	.L17
.L19:
	.align	2
.L18:
	.word	ble_app
	.word	hci_tl_config
	.word	ble_app_hci_event_handler
	.word	config_param
	.word	.LC0
	.word	.LC1
	.word	ble_init_cmd_packet
	.word	.LC2
	.word	.LC3
	.size	ble_app_init, .-ble_app_init
	.section	.text.ble_app_get_key_storage_buff,"ax",%progbits
	.align	1
	.global	ble_app_get_key_storage_buff
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_app_get_key_storage_buff, %function
ble_app_get_key_storage_buff:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L21
	str	r3, [r0]
	movw	r3, #2028
	strh	r3, [r1]	@ movhi
	bx	lr
.L22:
	.align	2
.L21:
	.word	ble_app_nvm
	.size	ble_app_get_key_storage_buff, .-ble_app_get_key_storage_buff
	.section	.text.ble_app_deinit,"ax",%progbits
	.align	1
	.global	ble_app_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_app_deinit, %function
ble_app_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L25
	ldr	r3, [r4]
	cbnz	r3, .L24
	mov	ip, #2
	.syntax unified
	sukima196:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	ldr	r0, [r3]
	bl	furi_mutex_free
	ldr	r3, [r4]
	ldr	r0, [r3, #4]
	bl	furi_semaphore_free
	ldr	r0, [r4]
	bl	free
	movs	r1, #0
	str	r1, [r4]
	ldr	r0, .L25+4
	pop	{r4, lr}
	movw	r2, #267
	b	memset
.L26:
	.align	2
.L25:
	.word	ble_app
	.word	ble_app_cmd_buffer
	.size	ble_app_deinit, .-ble_app_deinit
	.section	.text.hci_cmd_resp_release,"ax",%progbits
	.align	1
	.global	hci_cmd_resp_release
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_cmd_resp_release, %function
hci_cmd_resp_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L31
	ldr	r3, [r3]
	cbnz	r3, .L28
.L30:
	mov	ip, #2
	.syntax unified
	sukima236:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r0, [r3, #4]
	bl	furi_semaphore_release
	cmp	r0, #0
	bne	.L30
	pop	{r3, pc}
.L32:
	.align	2
.L31:
	.word	ble_app
	.size	hci_cmd_resp_release, .-hci_cmd_resp_release
	.section	.text.hci_cmd_resp_wait,"ax",%progbits
	.align	1
	.global	hci_cmd_resp_wait
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_cmd_resp_wait, %function
hci_cmd_resp_wait:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L37
	ldr	r3, [r3]
	mov	r1, r0
	cbnz	r3, .L34
.L36:
	mov	ip, #2
	.syntax unified
	sukima270:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	ldr	r0, [r3, #4]
	bl	furi_semaphore_acquire
	cmp	r0, #0
	bne	.L36
	pop	{r3, pc}
.L38:
	.align	2
.L37:
	.word	ble_app
	.size	hci_cmd_resp_wait, .-hci_cmd_resp_wait
	.section	.text.SVCCTL_ResumeUserEventFlow,"ax",%progbits
	.align	1
	.global	SVCCTL_ResumeUserEventFlow
	.syntax unified
	.thumb
	.thumb_func
	.type	SVCCTL_ResumeUserEventFlow, %function
SVCCTL_ResumeUserEventFlow:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	hci_resume_flow
	.size	SVCCTL_ResumeUserEventFlow, .-SVCCTL_ResumeUserEventFlow
	.section	.rodata.ble_init_cmd_packet,"a"
	.type	ble_init_cmd_packet, %object
	.size	ble_init_cmd_packet, 58
ble_init_cmd_packet:
	.4byte	0
	.4byte	0
	.4byte	0
	.4byte	0
	.4byte	0
	.2byte	68
	.2byte	8
	.2byte	1344
	.byte	2
	.byte	1
	.byte	46
	.byte	96
	.2byte	414
	.2byte	500
	.byte	0
	.byte	1
	.4byte	-1
	.2byte	328
	.byte	1
	.byte	28
	.byte	0
	.byte	32
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.2byte	1650
	.2byte	0
	.2byte	0
	.byte	13
	.byte	0
	.section	.rodata.config_param,"a"
	.type	config_param, %object
	.size	config_param, 16
config_param:
	.byte	15
	.byte	1
	.byte	2
	.space	1
	.4byte	ble_app_nvm
	.space	8
	.section	.rodata.hci_tl_config,"a"
	.align	2
	.type	hci_tl_config, %object
	.size	hci_tl_config, 8
hci_tl_config:
	.word	ble_app_cmd_buffer
	.word	ble_app_hci_status_not_handler
	.section	.bss.ble_app,"aw",%nobits
	.align	2
	.type	ble_app, %object
	.size	ble_app, 4
ble_app:
	.space	4
	.section	MB_MEM2,"aw"
	.align	2
	.type	ble_app_nvm, %object
	.size	ble_app_nvm, 2028
ble_app_nvm:
	.space	2028
	.section	MB_MEM1,"aw"
	.align	2
	.type	ble_app_cmd_buffer, %object
	.size	ble_app_cmd_buffer, 267
ble_app_cmd_buffer:
	.space	267
