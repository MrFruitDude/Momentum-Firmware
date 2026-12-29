@ Main firmware build of applications/services/rpc/rpc_system.c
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
	.file	"rpc_system.c"
	.text
	.section	.rodata.rpc_system_system_update_request_process.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SystemUpdate\000"
.LC1:
	.ascii	"RpcSystem\000"
	.section	.text.rpc_system_system_update_request_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_update_request_process, %function
rpc_system_system_update_request_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	ldr	r2, .L4
	mov	r7, r1
	movs	r0, #5
	ldr	r1, .L4+4
	bl	furi_log_print_format
	ldr	r0, [r6, #24]
	bl	update_operation_prepare
	mov	r5, r0
	mov	r0, #544
	bl	malloc
	ldr	r3, [r6]
	str	r3, [r0]
	movs	r3, #0
	cmp	r5, r3
	strb	r3, [r0, #5]
	it	ne
	movne	r3, #15
	strb	r3, [r0, #4]
	movs	r3, #46
	mov	r4, r0
	strh	r3, [r0, #16]	@ movhi
	strb	r5, [r0, #24]
	mov	r1, r0
	mov	r0, r7
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L5:
	.align	2
.L4:
	.word	.LC0
	.word	.LC1
	.size	rpc_system_system_update_request_process, .-rpc_system_system_update_request_process
	.section	.rodata.rpc_system_system_protobuf_version_process.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"ProtobufVersion\000"
	.section	.text.rpc_system_system_protobuf_version_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_protobuf_version_process, %function
rpc_system_system_protobuf_version_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r2, .L7
	mov	r6, r0
	mov	r5, r1
	movs	r0, #5
	ldr	r1, .L7+4
	bl	furi_log_print_format
	mov	r0, #544
	bl	malloc
	ldr	r3, [r6]
	str	r3, [r0]
	movs	r3, #0
	strh	r3, [r0, #4]	@ movhi
	str	r3, [r0, #24]
	movs	r2, #40
	movs	r3, #25
	mov	r4, r0
	strh	r2, [r0, #16]	@ movhi
	str	r3, [r0, #28]
	mov	r1, r0
	mov	r0, r5
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
.L8:
	.align	2
.L7:
	.word	.LC2
	.word	.LC1
	.size	rpc_system_system_protobuf_version_process, .-rpc_system_system_protobuf_version_process
	.section	.rodata.rpc_system_system_get_power_info_process.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"GetPowerInfo\000"
	.section	.text.rpc_system_system_get_power_info_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_get_power_info_process, %function
rpc_system_system_get_power_info_process:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r2, .L10
	mov	r6, r0
	mov	r5, r1
	movs	r0, #5
	ldr	r1, .L10+4
	bl	furi_log_print_format
	mov	r0, #544
	bl	malloc
	ldr	r3, [r6]
	str	r3, [r0]
	movs	r3, #45
	strh	r3, [r0, #16]	@ movhi
	movs	r3, #0
	strd	r5, r0, [sp]
	mov	r4, r0
	strb	r3, [r0, #4]
	mov	r2, sp
	ldr	r0, .L10+8
	movs	r1, #95
	bl	furi_hal_power_info_get
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	free
.L11:
	.align	2
.L10:
	.word	.LC3
	.word	.LC1
	.word	rpc_system_system_power_info_callback
	.size	rpc_system_system_get_power_info_process, .-rpc_system_system_get_power_info_process
	.section	.text.rpc_system_system_device_info_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_device_info_callback, %function
rpc_system_system_device_info_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r3
	mov	r4, r2
	bl	strdup
	mov	r6, r0
	mov	r0, r7
	bl	strdup
	ldr	r1, [r5, #4]
	eor	r4, r4, #1
	strd	r6, r0, [r1, #24]
	strb	r4, [r1, #5]
	ldr	r0, [r5]
	pop	{r3, r4, r5, r6, r7, lr}
	b	rpc_send_and_release
	.size	rpc_system_system_device_info_callback, .-rpc_system_system_device_info_callback
	.section	.text.rpc_system_system_power_info_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_power_info_callback, %function
rpc_system_system_power_info_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	rpc_system_system_device_info_callback
	.size	rpc_system_system_power_info_callback, .-rpc_system_system_power_info_callback
	.section	.rodata.rpc_system_system_play_audiovisual_alert_process.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Alert\000"
.LC5:
	.ascii	"notification\000"
	.section	.text.rpc_system_system_play_audiovisual_alert_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_play_audiovisual_alert_process, %function
rpc_system_system_play_audiovisual_alert_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L15
	ldr	r2, .L15+4
	mov	r5, r0
	mov	r4, r1
	movs	r0, #5
	ldr	r1, .L15+8
	bl	furi_log_print_format
	mov	r0, r6
	bl	furi_record_open
	ldr	r1, .L15+12
	bl	notification_message
	mov	r0, r6
	bl	furi_record_close
	ldr	r1, [r5]
	mov	r0, r4
	movs	r2, #0
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L16:
	.align	2
.L15:
	.word	.LC5
	.word	.LC4
	.word	.LC1
	.word	sequence_audiovisual_alert
	.size	rpc_system_system_play_audiovisual_alert_process, .-rpc_system_system_play_audiovisual_alert_process
	.section	.rodata.rpc_system_system_get_datetime_process.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"GetDatetime\000"
	.section	.text.rpc_system_system_get_datetime_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_get_datetime_process, %function
rpc_system_system_get_datetime_process:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldr	r2, .L18
	mov	r6, r0
	mov	r5, r1
	movs	r0, #5
	ldr	r1, .L18+4
	bl	furi_log_print_format
	add	r0, sp, #4
	bl	furi_hal_rtc_get_datetime
	mov	r0, #544
	bl	malloc
	ldr	r3, [r6]
	str	r3, [r0]
	movs	r3, #36
	strh	r3, [r0, #16]	@ movhi
	movs	r3, #0
	strb	r3, [r0, #4]
	movs	r3, #1
	strb	r3, [r0, #24]
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	ldrh	r2, [sp, #4]
	strb	r3, [r0, #30]
	ldrh	r3, [sp, #10]
	strh	r2, [r0, #26]	@ movhi
	strh	r3, [r0, #32]	@ movhi
	ldrh	r2, [sp, #6]
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	strh	r2, [r0, #28]	@ movhi
	mov	r4, r0
	strb	r3, [r0, #34]
	mov	r1, r0
	mov	r0, r5
	bl	rpc_send_and_release
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	free
.L19:
	.align	2
.L18:
	.word	.LC6
	.word	.LC1
	.size	rpc_system_system_get_datetime_process, .-rpc_system_system_get_datetime_process
	.section	.rodata.rpc_system_system_factory_reset_process.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Reset\000"
.LC8:
	.ascii	"power\000"
	.section	.text.rpc_system_system_factory_reset_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_factory_reset_process, %function
rpc_system_system_factory_reset_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r1, .L21
	ldr	r2, .L21+4
	movs	r0, #5
	bl	furi_log_print_format
	bl	furi_hal_rtc_reset_registers
	movs	r0, #2
	bl	furi_hal_rtc_set_flag
	ldr	r0, .L21+8
	bl	furi_record_open
	pop	{r3, lr}
	movs	r1, #0
	b	power_reboot
.L22:
	.align	2
.L21:
	.word	.LC1
	.word	.LC7
	.word	.LC8
	.size	rpc_system_system_factory_reset_process, .-rpc_system_system_factory_reset_process
	.section	.rodata.rpc_system_system_reboot_process.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Reboot\000"
	.section	.text.rpc_system_system_reboot_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_reboot_process, %function
rpc_system_system_reboot_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r2, .L30
	mov	r4, r0
	mov	r5, r1
	movs	r0, #5
	ldr	r1, .L30+4
	bl	furi_log_print_format
	ldr	r0, .L30+8
	bl	furi_record_open
	ldrb	r1, [r4, #24]	@ zero_extendqisi2
	cbnz	r1, .L24
.L29:
	bl	power_reboot
.L25:
	pop	{r3, r4, r5, lr}
	ldr	r0, .L30+8
	b	furi_record_close
.L24:
	cmp	r1, #1
	beq	.L29
	cmp	r1, #2
	beq	.L29
	ldr	r1, [r4]
	movs	r2, #15
	mov	r0, r5
	bl	rpc_send_and_release_empty
	b	.L25
.L31:
	.align	2
.L30:
	.word	.LC9
	.word	.LC1
	.word	.LC8
	.size	rpc_system_system_reboot_process, .-rpc_system_system_reboot_process
	.section	.rodata.rpc_system_system_device_info_process.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"DeviceInfo\000"
	.section	.text.rpc_system_system_device_info_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_device_info_process, %function
rpc_system_system_device_info_process:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r2, .L33
	mov	r6, r0
	mov	r5, r1
	movs	r0, #5
	ldr	r1, .L33+4
	bl	furi_log_print_format
	mov	r0, #544
	bl	malloc
	ldr	r3, [r6]
	str	r3, [r0]
	movs	r3, #33
	strh	r3, [r0, #16]	@ movhi
	movs	r3, #0
	strd	r5, r0, [sp]
	mov	r4, r0
	strb	r3, [r0, #4]
	mov	r2, sp
	ldr	r0, .L33+8
	movs	r1, #95
	bl	furi_hal_info_get
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	free
.L34:
	.align	2
.L33:
	.word	.LC10
	.word	.LC1
	.word	rpc_system_system_device_info_callback
	.size	rpc_system_system_device_info_process, .-rpc_system_system_device_info_process
	.section	.rodata.rpc_system_system_ping_process.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"Ping\000"
	.section	.text.rpc_system_system_ping_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_ping_process, %function
rpc_system_system_ping_process:
	@ args = 0, pretend = 0, frame = 544
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r2, .L44
	sub	sp, sp, #548
	mov	r5, r1
	movs	r0, #5
	ldr	r1, .L44+4
	bl	furi_log_print_format
	ldrb	r1, [r4, #5]	@ zero_extendqisi2
	cbz	r1, .L36
	ldr	r1, [r4]
	movs	r2, #15
	mov	r0, r5
	add	sp, sp, #548
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	rpc_send_and_release_empty
.L36:
	mov	r2, #544
	mov	r0, sp
	bl	memset
	ldr	r3, [r4]
	ldr	r6, [r4, #24]
	str	r3, [sp]
	movs	r3, #6
	strh	r3, [sp, #16]	@ movhi
	cbz	r6, .L37
	ldrh	r7, [r6]
	cbz	r7, .L37
	adds	r0, r7, #2
	bl	malloc
	mov	r2, r7
	mov	r4, r0
	str	r0, [sp, #24]
	adds	r1, r6, #2
	adds	r0, r0, #2
	bl	memcpy
	ldrh	r3, [r6]
	strh	r3, [r4]	@ movhi
.L37:
	mov	r1, sp
	mov	r0, r5
	bl	rpc_send_and_release
	add	sp, sp, #548
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L45:
	.align	2
.L44:
	.word	.LC11
	.word	.LC1
	.size	rpc_system_system_ping_process, .-rpc_system_system_ping_process
	.section	.rodata.rpc_system_system_set_datetime_process.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"SetDatetime\000"
	.section	.text.rpc_system_system_set_datetime_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_set_datetime_process, %function
rpc_system_system_set_datetime_process:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L48
	sub	sp, sp, #20
	mov	r5, r1
	movs	r0, #5
	ldr	r1, .L48+4
	bl	furi_log_print_format
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	cbnz	r3, .L47
	ldr	r1, [r4]
	movs	r2, #15
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	rpc_send_and_release_empty
.L47:
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	ldrh	r2, [r4, #26]
	strb	r3, [sp, #8]
	ldrh	r3, [r4, #32]
	strh	r2, [sp, #4]	@ movhi
	strh	r3, [sp, #10]	@ movhi
	ldrh	r2, [r4, #28]
	ldrb	r3, [r4, #34]	@ zero_extendqisi2
	strh	r2, [sp, #6]	@ movhi
	add	r0, sp, #4
	strb	r3, [sp, #12]
	bl	furi_hal_rtc_set_datetime
	ldr	r1, [r4]
	movs	r2, #0
	mov	r0, r5
	bl	rpc_send_and_release_empty
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L49:
	.align	2
.L48:
	.word	.LC12
	.word	.LC1
	.size	rpc_system_system_set_datetime_process, .-rpc_system_system_set_datetime_process
	.section	.text.rpc_system_system_alloc,"ax",%progbits
	.align	1
	.global	rpc_system_system_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_system_alloc, %function
rpc_system_system_alloc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r4, r0
	ldr	r3, .L51
	str	r0, [sp, #12]
	movs	r5, #0
	add	r2, sp, #4
	movs	r1, #5
	str	r3, [sp, #8]
	str	r5, [sp, #4]
	bl	rpc_add_handler
	ldr	r3, .L51+4
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #31
	bl	rpc_add_handler
	ldr	r3, .L51+8
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #32
	bl	rpc_add_handler
	ldr	r3, .L51+12
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #34
	bl	rpc_add_handler
	ldr	r3, .L51+16
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #35
	bl	rpc_add_handler
	ldr	r3, .L51+20
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #37
	bl	rpc_add_handler
	ldr	r3, .L51+24
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #38
	bl	rpc_add_handler
	ldr	r3, .L51+28
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #39
	bl	rpc_add_handler
	ldr	r3, .L51+32
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #44
	bl	rpc_add_handler
	ldr	r3, .L51+36
	str	r3, [sp, #8]
	mov	r0, r4
	add	r2, sp, #4
	movs	r1, #41
	bl	rpc_add_handler
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L52:
	.align	2
.L51:
	.word	rpc_system_system_ping_process
	.word	rpc_system_system_reboot_process
	.word	rpc_system_system_device_info_process
	.word	rpc_system_system_factory_reset_process
	.word	rpc_system_system_get_datetime_process
	.word	rpc_system_system_set_datetime_process
	.word	rpc_system_system_play_audiovisual_alert_process
	.word	rpc_system_system_protobuf_version_process
	.word	rpc_system_system_get_power_info_process
	.word	rpc_system_system_update_request_process
	.size	rpc_system_system_alloc, .-rpc_system_system_alloc
