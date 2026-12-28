@ Main firmware build of targets/f7/furi_hal/furi_hal_version.c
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
	.file	"furi_hal_version.c"
	.text
	.section	.rodata.furi_hal_version_set_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"x%s\000"
.LC1:
	.ascii	"xFlipper\000"
	.section	.text.furi_hal_version_set_name,"ax",%progbits
	.align	1
	.global	furi_hal_version_set_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_set_name, %function
furi_hal_version_set_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L11
	push	{r4, lr}
	mov	r1, r0
	ldr	r4, [r3, #1408]
	cbnz	r0, .L2
	bl	version_get_custom_name
	mov	r1, r0
	cbz	r0, .L3
	ldr	r4, [r0]
.L2:
	ldrb	r3, [r1]	@ zero_extendqisi2
	cbz	r3, .L3
	movs	r2, #9
	ldr	r0, .L11+4
	bl	strlcpy
	ldr	r3, .L11+4
	ldr	r2, .L11+8
	movs	r1, #21
	add	r0, r3, #9
	bl	snprintf
.L4:
	ldr	r3, .L11+12
	movs	r2, #9
	strb	r2, [r3, #20]
	lsrs	r2, r4, #8
	strb	r2, [r3, #42]
	movw	r2, #57638
	strb	r4, [r3, #41]
	strh	r2, [r3, #44]	@ movhi
	lsrs	r4, r4, #16
	movs	r2, #128
	strb	r4, [r3, #43]
	strb	r2, [r3, #46]
	pop	{r4, pc}
.L3:
	ldr	r1, .L11+16
	ldr	r0, .L11+20
	movs	r2, #21
	bl	strlcpy
	b	.L4
.L12:
	.align	2
.L11:
	.word	536834048
	.word	furi_hal_version+11
	.word	.LC0
	.word	furi_hal_version
	.word	.LC1
	.word	furi_hal_version+20
	.size	furi_hal_version_set_name, .-furi_hal_version_set_name
	.section	.text.furi_hal_version_get_otp_version,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_otp_version
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_otp_version, %function
furi_hal_version_get_otp_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L18
	ldrd	r1, r2, [r3]
	cmp	r2, #0
	it	eq
	cmpeq	r1, #-1
	beq	.L16
	ldrh	r1, [r3]
	movw	r2, #47806
	cmp	r1, r2
	bne	.L15
	ldrb	r0, [r3, #2]	@ zero_extendqisi2
	subs	r3, r0, #1
	cmp	r3, #1
	it	hi
	movhi	r0, #-1
	bx	lr
.L15:
	ldrb	r0, [r3]	@ zero_extendqisi2
	cmp	r0, #10
	mov	r0, #-1
	it	ls
	movls	r0, #0
	bx	lr
.L16:
	mvn	r0, #1
	bx	lr
.L19:
	.align	2
.L18:
	.word	536834048
	.size	furi_hal_version_get_otp_version, .-furi_hal_version_get_otp_version
	.section	.rodata.furi_hal_version_init.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Init OK\000"
.LC3:
	.ascii	"FuriHalVersion\000"
	.section	.text.furi_hal_version_init,"ax",%progbits
	.align	1
	.global	furi_hal_version_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_init, %function
furi_hal_version_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_version_get_otp_version
	cmp	r0, #2
	beq	.L21
	bhi	.L22
	ldr	r3, .L30
	ldr	r2, .L30+4
	cbnz	r0, .L28
	ldr	r1, [r2, #4]
	str	r1, [r3]
	ldrb	r1, [r2]	@ zero_extendqisi2
	strb	r1, [r3, #4]
	ldrb	r1, [r2, #1]	@ zero_extendqisi2
	strb	r1, [r3, #5]
	ldrb	r1, [r2, #2]	@ zero_extendqisi2
	strb	r1, [r3, #6]
	ldrb	r2, [r2, #3]	@ zero_extendqisi2
	ldr	r0, .L30+8
	strb	r2, [r3, #7]
	b	.L29
.L22:
	adds	r0, r0, #2
	bcc	.L25
	movs	r0, #0
.L29:
	bl	furi_hal_version_set_name
	bl	version_get
	mov	r1, r0
	movs	r0, #2
	bl	furi_hal_rtc_set_register
	pop	{r3, lr}
	ldr	r2, .L30+12
	ldr	r1, .L30+16
	movs	r0, #4
	b	furi_log_print_format
.L28:
	ldr	r1, [r2, #4]
	str	r1, [r3]
	ldr	r1, [r2, #8]
	str	r1, [r3, #4]
	ldrh	r2, [r2, #12]
	ldr	r0, .L30+20
	strh	r2, [r3, #8]	@ movhi
	b	.L29
.L21:
	ldr	r2, .L30+4
	ldr	r3, .L30
	ldr	r1, [r2, #4]
	str	r1, [r3]
	ldr	r1, [r2, #8]
	str	r1, [r3, #4]
	ldrb	r1, [r2, #12]	@ zero_extendqisi2
	strb	r1, [r3, #10]
	ldrb	r1, [r2, #16]	@ zero_extendqisi2
	cmp	r1, #255
	beq	.L27
	ldrh	r2, [r2, #16]
	ldr	r0, .L30+24
	strh	r2, [r3, #8]	@ movhi
	b	.L29
.L27:
	movs	r0, #0
	strh	r0, [r3, #8]	@ movhi
	b	.L29
.L25:
	mov	ip, #0
	.syntax unified
	sukima208:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	.align	2
.L30:
	.word	furi_hal_version
	.word	536834048
	.word	536834056
	.word	.LC2
	.word	.LC3
	.word	536834064
	.word	536834072
	.size	furi_hal_version_init, .-furi_hal_version_init
	.section	.text.furi_hal_version_get_hw_version,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_version
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_version, %function
furi_hal_version_get_hw_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L33
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bx	lr
.L34:
	.align	2
.L33:
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_version, .-furi_hal_version_get_hw_version
	.section	.text.furi_hal_version_get_hw_target,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_target
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_target, %function
furi_hal_version_get_hw_target:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L36
	ldrb	r0, [r3, #5]	@ zero_extendqisi2
	bx	lr
.L37:
	.align	2
.L36:
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_target, .-furi_hal_version_get_hw_target
	.section	.text.furi_hal_version_get_hw_body,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_body
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_body, %function
furi_hal_version_get_hw_body:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L39
	ldrb	r0, [r3, #6]	@ zero_extendqisi2
	bx	lr
.L40:
	.align	2
.L39:
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_body, .-furi_hal_version_get_hw_body
	.section	.text.furi_hal_version_get_hw_color,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_color
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_color, %function
furi_hal_version_get_hw_color:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L43
	ldrb	r0, [r3, #83]	@ zero_extendqisi2
	cbnz	r0, .L42
	ldr	r3, .L43+4
	ldrb	r0, [r3, #8]	@ zero_extendqisi2
.L42:
	bx	lr
.L44:
	.align	2
.L43:
	.word	momentum_settings
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_color, .-furi_hal_version_get_hw_color
	.section	.text.furi_hal_version_get_hw_connect,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_connect
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_connect, %function
furi_hal_version_get_hw_connect:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L46
	ldrb	r0, [r3, #7]	@ zero_extendqisi2
	bx	lr
.L47:
	.align	2
.L46:
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_connect, .-furi_hal_version_get_hw_connect
	.section	.text.furi_hal_version_get_hw_region,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_region
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_region, %function
furi_hal_version_get_hw_region:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L49
	ldrb	r0, [r3, #9]	@ zero_extendqisi2
	bx	lr
.L50:
	.align	2
.L49:
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_region, .-furi_hal_version_get_hw_region
	.section	.text.furi_hal_version_get_hw_region_otp,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_region_otp
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_region_otp, %function
furi_hal_version_get_hw_region_otp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L52
	ldrb	r0, [r3, #9]	@ zero_extendqisi2
	bx	lr
.L53:
	.align	2
.L52:
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_region_otp, .-furi_hal_version_get_hw_region_otp
	.section	.rodata.furi_hal_version_get_hw_region_name.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"R??\000"
	.section	.text.furi_hal_version_get_hw_region_name,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_region_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_region_name, %function
furi_hal_version_get_hw_region_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L57
	ldrb	r3, [r3, #9]	@ zero_extendqisi2
	cmp	r3, #4
	itte	ls
	ldrls	r2, .L57+4
	ldrls	r0, [r2, r3, lsl #2]
	ldrhi	r0, .L57+8
	bx	lr
.L58:
	.align	2
.L57:
	.word	furi_hal_version
	.word	CSWTCH.17
	.word	.LC4
	.size	furi_hal_version_get_hw_region_name, .-furi_hal_version_get_hw_region_name
	.section	.text.furi_hal_version_get_hw_region_name_otp,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_region_name_otp
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_region_name_otp, %function
furi_hal_version_get_hw_region_name_otp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_version_get_hw_region_name
	.size	furi_hal_version_get_hw_region_name_otp, .-furi_hal_version_get_hw_region_name_otp
	.section	.text.furi_hal_version_get_hw_display,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_display
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_display, %function
furi_hal_version_get_hw_display:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L61
	ldrb	r0, [r3, #10]	@ zero_extendqisi2
	bx	lr
.L62:
	.align	2
.L61:
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_display, .-furi_hal_version_get_hw_display
	.section	.text.furi_hal_version_get_hw_timestamp,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_hw_timestamp
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_hw_timestamp, %function
furi_hal_version_get_hw_timestamp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L64
	ldr	r0, [r3]
	bx	lr
.L65:
	.align	2
.L64:
	.word	furi_hal_version
	.size	furi_hal_version_get_hw_timestamp, .-furi_hal_version_get_hw_timestamp
	.section	.text.furi_hal_version_get_name_ptr,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_name_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_name_ptr, %function
furi_hal_version_get_name_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L69
	ldrb	r3, [r0, #11]!	@ zero_extendqisi2
	cmp	r3, #0
	it	eq
	moveq	r0, #0
	bx	lr
.L70:
	.align	2
.L69:
	.word	furi_hal_version
	.size	furi_hal_version_get_name_ptr, .-furi_hal_version_get_name_ptr
	.section	.text.furi_hal_version_get_device_name_ptr,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_device_name_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_device_name_ptr, %function
furi_hal_version_get_device_name_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L72
	bx	lr
.L73:
	.align	2
.L72:
	.word	furi_hal_version+21
	.size	furi_hal_version_get_device_name_ptr, .-furi_hal_version_get_device_name_ptr
	.section	.text.furi_hal_version_get_ble_local_device_name_ptr,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_ble_local_device_name_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_ble_local_device_name_ptr, %function
furi_hal_version_get_ble_local_device_name_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L75
	bx	lr
.L76:
	.align	2
.L75:
	.word	furi_hal_version+20
	.size	furi_hal_version_get_ble_local_device_name_ptr, .-furi_hal_version_get_ble_local_device_name_ptr
	.section	.text.furi_hal_version_get_ble_mac,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_ble_mac
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_ble_mac, %function
furi_hal_version_get_ble_mac:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L78
	bx	lr
.L79:
	.align	2
.L78:
	.word	furi_hal_version+41
	.size	furi_hal_version_get_ble_mac, .-furi_hal_version_get_ble_mac
	.section	.text.furi_hal_version_get_firmware_version,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_firmware_version
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_firmware_version, %function
furi_hal_version_get_firmware_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	version_get
	.size	furi_hal_version_get_firmware_version, .-furi_hal_version_get_firmware_version
	.section	.text.furi_hal_version_uid_size,"ax",%progbits
	.align	1
	.global	furi_hal_version_uid_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_uid_size, %function
furi_hal_version_uid_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #8
	bx	lr
	.size	furi_hal_version_uid_size, .-furi_hal_version_uid_size
	.section	.text.furi_hal_version_uid_default,"ax",%progbits
	.align	1
	.global	furi_hal_version_uid_default
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_uid_default, %function
furi_hal_version_uid_default:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L83
	bx	lr
.L84:
	.align	2
.L83:
	.word	536835456
	.size	furi_hal_version_uid_default, .-furi_hal_version_uid_default
	.section	.text.furi_hal_version_uid,"ax",%progbits
	.align	1
	.global	furi_hal_version_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_uid, %function
furi_hal_version_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #0
	bl	version_get_custom_name
	cbz	r0, .L86
	pop	{r3, lr}
	movs	r0, #0
	b	version_get_custom_name
.L86:
	ldr	r0, .L87
	pop	{r3, pc}
.L88:
	.align	2
.L87:
	.word	536835456
	.size	furi_hal_version_uid, .-furi_hal_version_uid
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"R00\000"
.LC6:
	.ascii	"R01\000"
.LC7:
	.ascii	"R02\000"
.LC8:
	.ascii	"R03\000"
.LC9:
	.ascii	"R04\000"
	.section	.rodata.CSWTCH.17,"a"
	.align	2
	.type	CSWTCH.17, %object
	.size	CSWTCH.17, 20
CSWTCH.17:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.section	.bss.furi_hal_version,"aw",%nobits
	.align	2
	.type	furi_hal_version, %object
	.size	furi_hal_version, 48
furi_hal_version:
	.space	48
