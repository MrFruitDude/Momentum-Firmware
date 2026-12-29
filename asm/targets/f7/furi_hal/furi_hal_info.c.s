@ Main firmware build of targets/f7/furi_hal/furi_hal_info.c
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
	.file	"furi_hal_info.c"
	.text
	.section	.text.furi_hal_info_get_api_version,"ax",%progbits
	.align	1
	.weak	furi_hal_info_get_api_version
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_info_get_api_version, %function
furi_hal_info_get_api_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strh	r3, [r0]	@ movhi
	strh	r3, [r1]	@ movhi
	bx	lr
	.size	furi_hal_info_get_api_version, .-furi_hal_info_get_api_version
	.section	.rodata.furi_hal_info_get.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"true\000"
.LC1:
	.ascii	"false\000"
.LC2:
	.ascii	"FUS\000"
.LC3:
	.ascii	"Stack\000"
.LC4:
	.ascii	"format\000"
.LC5:
	.ascii	"3\000"
.LC6:
	.ascii	"major\000"
.LC7:
	.ascii	"minor\000"
.LC8:
	.ascii	"device\000"
.LC9:
	.ascii	"2\000"
.LC10:
	.ascii	"info\000"
.LC11:
	.ascii	"4\000"
.LC12:
	.ascii	"hardware\000"
.LC13:
	.ascii	"model\000"
.LC14:
	.ascii	"%02X\000"
.LC15:
	.ascii	"uid\000"
.LC16:
	.ascii	"%d\000"
.LC17:
	.ascii	"ver\000"
.LC18:
	.ascii	"otp\000"
.LC19:
	.ascii	"%lu\000"
.LC20:
	.ascii	"timestamp\000"
.LC21:
	.ascii	"target\000"
.LC22:
	.ascii	"body\000"
.LC23:
	.ascii	"connect\000"
.LC24:
	.ascii	"display\000"
.LC25:
	.ascii	"color\000"
.LC26:
	.ascii	"builtin\000"
.LC27:
	.ascii	"region\000"
.LC28:
	.ascii	"provisioned\000"
.LC29:
	.ascii	"name\000"
.LC30:
	.ascii	"firmware\000"
.LC31:
	.ascii	"hash\000"
.LC32:
	.ascii	"commit\000"
.LC33:
	.ascii	"dirty\000"
.LC34:
	.ascii	"branch\000"
.LC35:
	.ascii	"num\000"
.LC36:
	.ascii	"version\000"
.LC37:
	.ascii	"date\000"
.LC38:
	.ascii	"build\000"
.LC39:
	.ascii	"api\000"
.LC40:
	.ascii	"fork\000"
.LC41:
	.ascii	"origin\000"
.LC42:
	.ascii	"git\000"
.LC43:
	.ascii	"radio\000"
.LC44:
	.ascii	"alive\000"
.LC45:
	.ascii	"mode\000"
.LC46:
	.ascii	"fus\000"
.LC47:
	.ascii	"sub\000"
.LC48:
	.ascii	"%dK\000"
.LC49:
	.ascii	"sram2b\000"
.LC50:
	.ascii	"sram2a\000"
.LC51:
	.ascii	"flash\000"
.LC52:
	.ascii	"type\000"
.LC53:
	.ascii	"stack\000"
.LC54:
	.ascii	"release\000"
.LC55:
	.ascii	"sram1\000"
.LC56:
	.ascii	"mac\000"
.LC57:
	.ascii	"ble\000"
.LC58:
	.ascii	"enclave\000"
.LC59:
	.ascii	"valid\000"
.LC60:
	.ascii	"keys\000"
.LC61:
	.ascii	"system\000"
.LC62:
	.ascii	"%u\000"
.LC63:
	.ascii	"debug\000"
.LC64:
	.ascii	"lock\000"
.LC65:
	.ascii	"orient\000"
.LC66:
	.ascii	"legacy\000"
.LC67:
	.ascii	"sleep\000"
.LC68:
	.ascii	"stealth\000"
.LC69:
	.ascii	"track\000"
.LC70:
	.ascii	"heap\000"
.LC71:
	.ascii	"boot\000"
.LC72:
	.ascii	"time\000"
.LC73:
	.ascii	"locale\000"
.LC74:
	.ascii	"unit\000"
.LC75:
	.ascii	"level\000"
.LC76:
	.ascii	"log\000"
.LC77:
	.ascii	"protobuf\000"
	.section	.text.furi_hal_info_get,"ax",%progbits
	.align	1
	.global	furi_hal_info_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_info_get, %function
furi_hal_info_get:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	mov	r7, r1
	mov	r6, r2
	mov	r4, r0
	bl	furi_string_alloc
	mov	fp, r0
	bl	furi_string_alloc
	str	r4, [sp, #28]
	cmp	r7, #46
	mov	r4, #0
	str	r6, [sp, #36]
	strd	fp, r0, [sp, #20]
	ldr	r8, .L35+124
	ldr	r6, .L35
	strb	r7, [sp, #32]
	mov	r5, r0
	strb	r4, [sp, #33]
	bne	.L3
	ldr	r9, .L35+128
	ldr	r3, .L35+4
	movs	r2, #2
	mov	r1, r4
	add	r0, sp, #20
	strd	r8, r9, [sp]
	bl	property_value_out
	strd	r6, r9, [sp]
	ldr	r3, .L35+4
	movs	r2, #2
	mov	r1, r4
	add	r0, sp, #20
	bl	property_value_out
.L4:
	bl	furi_hal_version_get_model_name
	ldr	r3, .L35+8
	str	r0, [sp, #4]
	movs	r2, #2
	movs	r1, #0
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+12
	ldr	r10, .L35+132
	bl	property_value_out
	mov	r0, r5
	bl	furi_string_reset
	bl	furi_hal_version_uid
	movs	r4, #0
	mov	r9, r0
.L5:
	bl	furi_hal_version_uid_size
	cmp	r0, r4
	bhi	.L6
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r3, .L35+16
	str	r0, [sp, #4]
	movs	r2, #2
	movs	r1, #0
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+12
	ldr	r4, .L35+20
	ldr	r9, .L35+136
	bl	property_value_out
	bl	furi_hal_version_get_otp_version
	ldr	r3, .L35+24
	ldr	r1, .L35+28
	str	r0, [sp, #8]
	movs	r2, #3
	str	r4, [sp, #4]
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+12
	bl	property_value_out
	bl	furi_hal_version_get_hw_timestamp
	ldr	r3, .L35+32
	ldr	r1, .L35+36
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+12
	bl	property_value_out
	bl	furi_hal_version_get_hw_version
	ldr	r3, .L35+12
	ldr	r1, .L35+28
	strd	r4, r0, [sp]
	movs	r2, #2
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_version_get_hw_target
	ldr	r3, .L35+12
	ldr	r1, .L35+28
	str	r0, [sp, #4]
	movs	r2, #2
	add	r0, sp, #20
	str	r9, [sp]
	bl	property_value_out
	bl	furi_hal_version_get_hw_body
	ldr	r3, .L35+40
	ldr	r1, .L35+28
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+12
	ldr	r4, .L35+44
	bl	property_value_out
	bl	furi_hal_version_get_hw_connect
	ldr	r3, .L35+48
	ldr	r1, .L35+28
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+12
	bl	property_value_out
	bl	furi_hal_version_get_hw_display
	ldr	r3, .L35+52
	ldr	r1, .L35+28
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+12
	bl	property_value_out
	bl	furi_hal_version_get_hw_color
	ldr	r3, .L35+56
	str	r0, [sp, #4]
	str	r3, [sp]
	ldr	r1, .L35+28
	ldr	r3, .L35+12
	movs	r2, #2
	add	r0, sp, #20
	bl	property_value_out
	cmp	r7, #46
	bne	.L7
	bl	furi_hal_version_get_hw_region
	ldr	r3, .L35+60
	str	r0, [sp, #8]
	strd	r4, r3, [sp]
	ldr	r1, .L35+28
	ldr	r3, .L35+12
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
.L8:
	bl	furi_hal_region_get_name
	ldr	r3, .L35+64
	str	r0, [sp, #8]
	strd	r4, r3, [sp]
	movs	r2, #3
	ldr	r3, .L35+12
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_version_get_name_ptr
	cbz	r0, .L9
	ldr	r3, .L35+68
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L35+12
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
.L9:
	bl	furi_hal_version_get_firmware_version
	mov	r4, r0
	cmp	r0, #0
	beq	.L10
	cmp	r7, #46
	ldr	r10, .L35+140
	bne	.L11
	bl	version_get_githash
	ldr	r3, .L35+72
	str	r0, [sp, #8]
	strd	r10, r3, [sp]
	movs	r2, #3
	ldr	r3, .L35+76
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
.L12:
	mov	r0, r4
	bl	version_get_dirty_flag
	ldr	r2, .L35+80
	ldr	r3, .L35+84
	cmp	r0, #0
	it	ne
	movne	r3, r2
	str	r3, [sp, #8]
	ldr	r3, .L35+88
	add	r0, sp, #20
	strd	r10, r3, [sp]
	movs	r2, #3
	ldr	r3, .L35+76
	ldr	r10, .L35+144
	movs	r1, #0
	bl	property_value_out
	cmp	r7, #46
	mov	r0, r4
	bne	.L14
	bl	version_get_gitbranch
	ldr	r3, .L35+68
	str	r0, [sp, #8]
	strd	r10, r3, [sp]
	movs	r2, #3
	ldr	r3, .L35+76
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
.L15:
	mov	r0, r4
	bl	version_get_gitbranchnum
	ldr	r3, .L35+92
	str	r0, [sp, #8]
	movs	r2, #3
	movs	r1, #0
	strd	r10, r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+76
	bl	property_value_out
	mov	r0, r4
	bl	version_get_version
	ldr	r3, .L35+96
	str	r0, [sp, #4]
	movs	r2, #2
	movs	r1, #0
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+76
	bl	property_value_out
	mov	r0, r4
	bl	version_get_builddate
	ldr	r3, .L35+100
	str	r3, [sp, #4]
	ldr	r3, .L35+104
	str	r0, [sp, #8]
	movs	r2, #3
	movs	r1, #0
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L35+76
	bl	property_value_out
	mov	r0, r4
	bl	version_get_target
	ldr	r3, .L35+76
	ldr	r1, .L35+28
	movs	r2, #2
	strd	r9, r0, [sp]
	add	r0, sp, #20
	bl	property_value_out
	add	r1, sp, #18
	add	r0, sp, #16
	bl	furi_hal_info_get_api_version
	ldrh	r3, [sp, #16]
	ldr	r1, .L35+28
	strd	r8, r3, [sp, #4]
	ldr	r8, .L35+148
	ldr	r3, .L35+76
	str	r8, [sp]
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldrh	r3, [sp, #18]
	ldr	r1, .L35+28
	str	r8, [sp]
	strd	r6, r3, [sp, #4]
	movs	r2, #3
	ldr	r3, .L35+76
	ldr	r6, .L35+108
	add	r0, sp, #20
	bl	property_value_out
	mov	r0, r4
	bl	version_get_firmware_origin
	ldr	r3, .L35+112
	str	r0, [sp, #8]
	movs	r2, #3
	movs	r1, #0
	str	r3, [sp, #4]
	add	r0, sp, #20
	ldr	r3, .L35+76
	str	r6, [sp]
	bl	property_value_out
	mov	r0, r4
	bl	version_get_git_origin
	ldr	r3, .L35+116
	str	r0, [sp, #8]
	strd	r6, r3, [sp]
	movs	r2, #3
	ldr	r3, .L35+76
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
.L10:
	bl	furi_hal_bt_is_alive
	ldr	r6, .L35+120
	mov	r1, r0
	cmp	r0, #0
	beq	.L16
	b	.L36
.L37:
	.align	2
.L35:
	.word	.LC7
	.word	.LC4
	.word	.LC13
	.word	.LC12
	.word	.LC15
	.word	.LC17
	.word	.LC18
	.word	.LC16
	.word	.LC20
	.word	.LC19
	.word	.LC22
	.word	.LC27
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC28
	.word	.LC29
	.word	.LC31
	.word	.LC30
	.word	.LC0
	.word	.LC1
	.word	.LC33
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC41
	.word	.LC40
	.word	.LC42
	.word	.LC44
	.word	.LC6
	.word	.LC5
	.word	.LC14
	.word	.LC21
	.word	.LC32
	.word	.LC34
	.word	.LC39
.L36:
	bl	ble_glue_get_c2_info
	ldr	r3, .L38
	ldr	r10, .L38+124
	ldr	r9, .L38+128
	ldr	r8, .L38+132
	mov	r4, r0
	strd	r6, r3, [sp]
	movs	r2, #2
	ldr	r3, .L38+4
	ldr	r6, .L38+8
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r1, [r4]	@ zero_extendqisi2
	ldr	r2, .L38+12
	ldr	r3, .L38+16
	cmp	r1, #1
	it	eq
	moveq	r3, r2
	str	r3, [sp, #4]
	ldr	r3, .L38+20
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L38+4
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #31]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldr	r3, .L38+24
	ldr	r1, .L38+28
	str	r3, [sp, #4]
	str	r6, [sp]
	ldr	r3, .L38+4
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	ldr	r1, .L38+28
	str	r3, [sp, #8]
	strd	r6, r10, [sp]
	ldr	r3, .L38+4
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldr	r2, .L38+32
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	ldr	r1, .L38+28
	str	r3, [sp, #8]
	strd	r6, r2, [sp]
	ldr	r3, .L38+4
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldr	r1, .L38+36
	ldrb	r3, [r4, #34]	@ zero_extendqisi2
	str	r3, [sp, #8]
	strd	r6, r1, [sp]
	ldr	r3, .L38+4
	ldr	r1, .L38+40
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	ldr	r1, .L38+40
	str	r3, [sp, #8]
	strd	r6, r9, [sp]
	ldr	r3, .L38+4
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	ldr	r1, .L38+40
	lsls	r3, r3, #2
	strd	r6, r8, [sp]
	str	r3, [sp, #8]
	movs	r2, #3
	ldr	r3, .L38+4
	ldr	r6, .L38+44
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldr	r3, .L38+48
	ldr	r1, .L38+28
	str	r3, [sp, #4]
	str	r6, [sp]
	ldr	r3, .L38+4
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldr	r3, .L38+24
	ldr	r1, .L38+28
	strd	r6, r3, [sp]
	movs	r2, #3
	ldr	r3, .L38+4
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	ldr	r1, .L38+28
	str	r6, [sp]
	strd	r10, r3, [sp, #4]
	movs	r2, #3
	ldr	r3, .L38+4
	add	r0, sp, #20
	bl	property_value_out
	ldr	r2, .L38+32
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	ldr	r1, .L38+28
	str	r3, [sp, #8]
	strd	r6, r2, [sp]
	ldr	r3, .L38+4
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldr	r3, .L38+52
	ldr	r1, .L38+28
	strd	r6, r3, [sp]
	movs	r2, #3
	ldr	r3, .L38+4
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldr	r3, .L38+56
	ldr	r1, .L38+28
	strd	r6, r3, [sp]
	movs	r2, #3
	ldr	r3, .L38+4
	add	r0, sp, #20
	bl	property_value_out
	ldr	r1, .L38+36
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	str	r3, [sp, #8]
	strd	r6, r1, [sp]
	ldr	r3, .L38+4
	ldr	r1, .L38+40
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	ldr	r1, .L38+40
	str	r6, [sp]
	strd	r9, r3, [sp, #4]
	movs	r2, #3
	ldr	r3, .L38+4
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldr	r3, .L38+60
	ldr	r1, .L38+40
	strd	r6, r3, [sp]
	movs	r2, #3
	ldr	r3, .L38+4
	add	r0, sp, #20
	bl	property_value_out
	ldrb	r3, [r4, #9]	@ zero_extendqisi2
	ldr	r1, .L38+40
	str	r6, [sp]
	lsls	r3, r3, #2
	strd	r8, r3, [sp, #4]
	movs	r2, #3
	ldr	r3, .L38+4
	ldr	r8, .L38+136
	add	r0, sp, #20
	bl	property_value_out
	mov	r0, r5
	bl	furi_string_reset
	bl	furi_hal_version_get_ble_mac
	subs	r6, r0, #1
	adds	r4, r0, #5
.L18:
	ldrb	r2, [r6, #1]!	@ zero_extendqisi2
	mov	r1, r8
	mov	r0, r5
	bl	furi_string_cat_printf
	cmp	r4, r6
	bne	.L18
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r3, .L38+64
	str	r3, [sp, #4]
	ldr	r3, .L38+68
	str	r0, [sp, #8]
	movs	r2, #3
	str	r3, [sp]
	movs	r1, #0
	ldr	r3, .L38+4
	ldr	r4, .L38+72
	add	r0, sp, #20
	bl	property_value_out
	movs	r3, #0
	add	r1, sp, #18
	add	r0, sp, #16
	strb	r3, [sp, #16]
	strb	r3, [sp, #18]
	bl	furi_hal_crypto_enclave_verify
	ldr	r3, .L38+76
	ldrb	r2, [sp, #18]	@ zero_extendqisi2
	ldr	r1, .L38+28
	str	r2, [sp, #8]
	cmp	r7, #46
	ite	eq
	strdeq	r3, r4, [sp]
	strdne	r4, r3, [sp]
	mov	r6, r0
	ldr	r3, .L38+80
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	ldr	r2, .L38
	ldr	r3, .L38+84
	cmp	r6, #0
	it	ne
	movne	r3, r2
	strd	r4, r3, [sp]
	ldr	r3, .L38+80
	movs	r2, #2
	movs	r1, #0
.L34:
	add	r0, sp, #20
	bl	property_value_out
	movs	r0, #1
	bl	furi_hal_rtc_is_flag_set
	ldr	r3, .L38+88
	ldr	r1, .L38+92
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L38+96
	ldr	r4, .L38+100
	add	r0, sp, #20
	bl	property_value_out
	movs	r0, #4
	bl	furi_hal_rtc_is_flag_set
	ldr	r3, .L38+104
	ldr	r1, .L38+92
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L38+96
	add	r0, sp, #20
	bl	property_value_out
	movs	r0, #16
	bl	furi_hal_rtc_is_flag_set
	ldr	r3, .L38+108
	ldr	r1, .L38+92
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L38+96
	add	r0, sp, #20
	bl	property_value_out
	movs	r0, #32
	bl	furi_hal_rtc_is_flag_set
	ldr	r3, .L38+112
	str	r3, [sp, #4]
	ldr	r3, .L38+116
	ldr	r1, .L38+92
	str	r0, [sp, #8]
	str	r3, [sp]
	movs	r2, #3
	ldr	r3, .L38+96
	add	r0, sp, #20
	bl	property_value_out
	movs	r0, #64
	bl	furi_hal_rtc_is_flag_set
	ldr	r3, .L38+120
	ldr	r1, .L38+92
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L38+96
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_rtc_get_heap_track_mode
	b	.L39
.L40:
	.align	2
.L38:
	.word	.LC0
	.word	.LC43
	.word	.LC46
	.word	.LC2
	.word	.LC3
	.word	.LC45
	.word	.LC6
	.word	.LC16
	.word	.LC47
	.word	.LC49
	.word	.LC48
	.word	.LC53
	.word	.LC52
	.word	.LC34
	.word	.LC54
	.word	.LC55
	.word	.LC56
	.word	.LC57
	.word	.LC59
	.word	.LC60
	.word	.LC58
	.word	.LC1
	.word	.LC63
	.word	.LC62
	.word	.LC61
	.word	.LC73
	.word	.LC64
	.word	.LC65
	.word	.LC66
	.word	.LC67
	.word	.LC68
	.word	.LC7
	.word	.LC50
	.word	.LC51
	.word	.LC14
.L39:
	ldr	r3, .L41
	str	r3, [sp, #4]
	ldr	r3, .L41+4
	ldr	r1, .L41+8
	str	r0, [sp, #8]
	str	r3, [sp]
	movs	r2, #3
	ldr	r3, .L41+12
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_rtc_get_boot_mode
	ldr	r3, .L41+16
	ldr	r1, .L41+8
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L41+12
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_rtc_get_locale_timeformat
	ldr	r3, .L41+20
	ldr	r1, .L41+8
	str	r0, [sp, #8]
	str	r3, [sp, #4]
	str	r4, [sp]
	ldr	r3, .L41+12
	movs	r2, #3
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_rtc_get_locale_dateformat
	ldr	r3, .L41+24
	ldr	r1, .L41+8
	str	r0, [sp, #8]
	strd	r4, r3, [sp]
	movs	r2, #3
	ldr	r3, .L41+12
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_rtc_get_locale_units
	ldr	r3, .L41+28
	ldr	r1, .L41+8
	str	r0, [sp, #8]
	strd	r4, r3, [sp]
	movs	r2, #3
	ldr	r3, .L41+12
	ldr	r4, .L41+32
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_rtc_get_log_level
	ldr	r3, .L41+36
	str	r3, [sp, #4]
	ldr	r3, .L41+40
	str	r0, [sp, #8]
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L41+12
	ldr	r1, .L41+8
	movs	r2, #3
	bl	property_value_out
	movs	r3, #0
	str	r3, [sp, #8]
	ldr	r3, .L41+44
	str	r3, [sp, #4]
	add	r0, sp, #20
	ldr	r3, .L41+48
	ldr	r1, .L41+8
	str	r4, [sp]
	movs	r2, #3
	bl	property_value_out
	movs	r3, #1
	strb	r3, [sp, #33]
	movs	r3, #25
	str	r3, [sp, #8]
	ldr	r3, .L41+52
	ldr	r1, .L41+8
	movs	r2, #3
	strd	r4, r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L41+48
	bl	property_value_out
	mov	r0, fp
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L3:
	ldr	r3, .L41+56
	ldr	r9, .L41+88
	str	r9, [sp]
	strd	r8, r3, [sp, #4]
	mov	r1, r4
	add	r0, sp, #20
	ldr	r3, .L41+60
	movs	r2, #3
	bl	property_value_out
	ldr	r3, .L41+64
	str	r9, [sp]
	strd	r6, r3, [sp, #4]
	movs	r2, #3
	ldr	r3, .L41+60
	mov	r1, r4
	add	r0, sp, #20
	bl	property_value_out
	b	.L4
.L6:
	ldrb	r2, [r9, r4]	@ zero_extendqisi2
	mov	r1, r10
	mov	r0, r5
	bl	furi_string_cat_printf
	adds	r4, r4, #1
	b	.L5
.L7:
	bl	furi_hal_version_get_hw_region
	ldr	r3, .L41+68
	ldr	r1, .L41+72
	strd	r4, r0, [sp]
	movs	r2, #2
	add	r0, sp, #20
	bl	property_value_out
	b	.L8
.L11:
	bl	version_get_githash
	ldr	r3, .L41+76
	strd	r10, r0, [sp]
	movs	r2, #2
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
	b	.L12
.L14:
	bl	version_get_gitbranch
	ldr	r3, .L41+76
	strd	r10, r0, [sp]
	movs	r2, #2
	movs	r1, #0
	add	r0, sp, #20
	bl	property_value_out
	b	.L15
.L16:
	ldr	r3, .L41+80
	movs	r2, #2
	strd	r6, r3, [sp]
	ldr	r3, .L41+84
	b	.L34
.L42:
	.align	2
.L41:
	.word	.LC69
	.word	.LC70
	.word	.LC62
	.word	.LC61
	.word	.LC71
	.word	.LC72
	.word	.LC37
	.word	.LC74
	.word	.LC36
	.word	.LC75
	.word	.LC76
	.word	.LC6
	.word	.LC77
	.word	.LC7
	.word	.LC9
	.word	.LC8
	.word	.LC11
	.word	.LC12
	.word	.LC16
	.word	.LC30
	.word	.LC1
	.word	.LC43
	.word	.LC10
	.size	furi_hal_info_get, .-furi_hal_info_get
