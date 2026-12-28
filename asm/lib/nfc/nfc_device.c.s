@ Main firmware build of lib/nfc/nfc_device.c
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
	.file	"nfc_device.c"
	.text
	.section	.rodata.nfc_device_load_uid.constprop.0.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"UID\000"
	.section	.text.nfc_device_load_uid.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_load_uid.constprop.0, %function
nfc_device_load_uid.constprop.0:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r2
	ldr	r1, .L10
	add	r2, sp, #4
	mov	r5, r0
	bl	flipper_format_get_value_count
	cbz	r0, .L2
	ldr	r3, [sp, #4]
	cmp	r3, #10
	bhi	.L2
	ldr	r1, .L10
	uxth	r3, r3
	mov	r2, r6
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L2
	ldr	r3, [sp, #4]
	str	r3, [r4]
.L3:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L2:
	movs	r0, #0
	b	.L3
.L11:
	.align	2
.L10:
	.word	.LC0
	.size	nfc_device_load_uid.constprop.0, .-nfc_device_load_uid.constprop.0
	.section	.text.nfc_device_alloc,"ax",%progbits
	.align	1
	.global	nfc_device_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_alloc, %function
nfc_device_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #16
	bl	malloc
	movs	r3, #16
	strb	r3, [r0]
	pop	{r3, pc}
	.size	nfc_device_alloc, .-nfc_device_alloc
	.section	.text.nfc_device_clear,"ax",%progbits
	.align	1
	.global	nfc_device_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_clear, %function
nfc_device_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L14
	mov	ip, #2
	.syntax unified
	sukima78:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #14
	bhi	.L13
	ldr	r0, [r0, #4]
	cbz	r0, .L16
	ldr	r2, .L20
	ldr	r3, [r2, r3, lsl #2]
	ldr	r3, [r3, #8]
	blx	r3
	movs	r3, #0
	str	r3, [r4, #4]
.L16:
	movs	r3, #16
	strb	r3, [r4]
.L13:
	pop	{r4, pc}
.L21:
	.align	2
.L20:
	.word	nfc_devices
	.size	nfc_device_clear, .-nfc_device_clear
	.section	.text.nfc_device_free,"ax",%progbits
	.align	1
	.global	nfc_device_free
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_free, %function
nfc_device_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima123:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	bl	nfc_device_clear
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	nfc_device_free, .-nfc_device_free
	.section	.text.nfc_device_reset,"ax",%progbits
	.align	1
	.global	nfc_device_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_reset, %function
nfc_device_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L25
.L28:
	mov	ip, #2
	.syntax unified
	sukima145:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #14
	bhi	.L28
	ldr	r0, [r0, #4]
	cbz	r0, .L24
	ldr	r2, .L29
	ldr	r3, [r2, r3, lsl #2]
	pop	{r4, lr}
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L24:
	pop	{r4, pc}
.L30:
	.align	2
.L29:
	.word	nfc_devices
	.size	nfc_device_reset, .-nfc_device_reset
	.section	.text.nfc_device_get_protocol,"ax",%progbits
	.align	1
	.global	nfc_device_get_protocol
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_get_protocol, %function
nfc_device_get_protocol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L32
	mov	ip, #2
	.syntax unified
	sukima186:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	ldrb	r0, [r0]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	nfc_device_get_protocol, .-nfc_device_get_protocol
	.section	.text.nfc_device_get_data,"ax",%progbits
	.align	1
	.global	nfc_device_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_get_data, %function
nfc_device_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L34
	mov	ip, #2
	.syntax unified
	sukima209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	pop	{r3, lr}
	b	nfc_device_get_data_ptr
	.size	nfc_device_get_data, .-nfc_device_get_data
	.section	.text.nfc_device_get_protocol_name,"ax",%progbits
	.align	1
	.global	nfc_device_get_protocol_name
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_get_protocol_name, %function
nfc_device_get_protocol_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #14
	push	{r3, lr}
	bls	.L36
	mov	ip, #2
	.syntax unified
	sukima228:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	ldr	r3, .L37
	ldr	r3, [r3, r0, lsl #2]
	ldr	r0, [r3]
	pop	{r3, pc}
.L38:
	.align	2
.L37:
	.word	nfc_devices
	.size	nfc_device_get_protocol_name, .-nfc_device_get_protocol_name
	.section	.text.nfc_device_get_name,"ax",%progbits
	.align	1
	.global	nfc_device_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_get_name, %function
nfc_device_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L40
.L42:
	mov	ip, #2
	.syntax unified
	sukima258:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #14
	bhi	.L42
	ldr	r2, .L43
	ldr	r0, [r0, #4]
	ldr	r3, [r2, r3, lsl #2]
	pop	{r4, lr}
	ldr	r3, [r3, #36]
	bx	r3
.L44:
	.align	2
.L43:
	.word	nfc_devices
	.size	nfc_device_get_name, .-nfc_device_get_name
	.section	.text.nfc_device_get_uid,"ax",%progbits
	.align	1
	.global	nfc_device_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_get_uid, %function
nfc_device_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L46
.L50:
	mov	ip, #2
	.syntax unified
	sukima292:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	cmp	r1, #0
	beq	.L50
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #14
	bhi	.L50
	ldr	r2, .L51
	ldr	r0, [r0, #4]
	ldr	r3, [r2, r3, lsl #2]
	pop	{r4, lr}
	ldr	r3, [r3, #40]
	bx	r3
.L52:
	.align	2
.L51:
	.word	nfc_devices
	.size	nfc_device_get_uid, .-nfc_device_get_uid
	.section	.text.nfc_device_set_uid,"ax",%progbits
	.align	1
	.global	nfc_device_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_set_uid, %function
nfc_device_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L54
.L58:
	mov	ip, #2
	.syntax unified
	sukima329:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	cmp	r1, #0
	beq	.L58
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #14
	bhi	.L58
	ldr	r4, .L59
	ldr	r0, [r0, #4]
	ldr	r3, [r4, r3, lsl #2]
	pop	{r4, lr}
	ldr	r3, [r3, #44]
	bx	r3
.L60:
	.align	2
.L59:
	.word	nfc_devices
	.size	nfc_device_set_uid, .-nfc_device_set_uid
	.section	.text.nfc_device_set_data,"ax",%progbits
	.align	1
	.global	nfc_device_set_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_set_data, %function
nfc_device_set_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L62
.L66:
	mov	ip, #2
	.syntax unified
	sukima369:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L62:
	cmp	r2, #0
	beq	.L66
	cmp	r1, #14
	bhi	.L66
	bl	nfc_device_clear
	ldr	r3, .L67
	strb	r5, [r4]
	ldr	r5, [r3, r5, lsl #2]
	ldr	r3, [r5, #4]
	blx	r3
	ldr	r3, [r5, #16]
	str	r0, [r4, #4]
	mov	r1, r6
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L68:
	.align	2
.L67:
	.word	nfc_devices
	.size	nfc_device_set_data, .-nfc_device_set_data
	.section	.rodata.nfc_device_copy_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Protocol type mismatch\000"
	.section	.text.nfc_device_copy_data,"ax",%progbits
	.align	1
	.global	nfc_device_copy_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_copy_data, %function
nfc_device_copy_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r2
	cbnz	r3, .L70
.L76:
	mov	ip, #2
.L75:
	.syntax unified
	sukima415:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	cmp	r1, #14
	bhi	.L76
	cmp	r2, #0
	beq	.L76
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, r1
	beq	.L73
	ldr	ip, .L77+4
	b	.L75
.L73:
	ldr	r1, .L77
	ldr	r2, [r1, r2, lsl #2]
	ldr	r1, [r3, #4]
	ldr	r2, [r2, #16]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L78:
	.align	2
.L77:
	.word	nfc_devices
	.word	.LC1
	.size	nfc_device_copy_data, .-nfc_device_copy_data
	.section	.text.nfc_device_is_equal_data,"ax",%progbits
	.align	1
	.global	nfc_device_is_equal_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_is_equal_data, %function
nfc_device_is_equal_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r1
	mov	r1, r2
	cbnz	r0, .L80
.L86:
	mov	ip, #2
	.syntax unified
	sukima463:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	cmp	r3, #14
	bhi	.L86
	cmp	r2, #0
	beq	.L86
	ldrb	r2, [r0]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L84
	ldr	r3, .L87
	ldr	r0, [r0, #4]
	ldr	r3, [r3, r2, lsl #2]
	ldr	r3, [r3, #32]
	blx	r3
.L83:
	and	r0, r0, #1
	pop	{r3, pc}
.L84:
	movs	r0, #0
	b	.L83
.L88:
	.align	2
.L87:
	.word	nfc_devices
	.size	nfc_device_is_equal_data, .-nfc_device_is_equal_data
	.section	.text.nfc_device_is_equal,"ax",%progbits
	.align	1
	.global	nfc_device_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_is_equal, %function
nfc_device_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L90
.L92:
	mov	ip, #2
	.syntax unified
	sukima515:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	cmp	r1, #0
	beq	.L92
	ldr	r2, [r1, #4]
	ldrb	r1, [r1]	@ zero_extendqisi2
	pop	{r3, lr}
	b	nfc_device_is_equal_data
	.size	nfc_device_is_equal, .-nfc_device_is_equal
	.section	.text.nfc_device_set_loading_callback,"ax",%progbits
	.align	1
	.global	nfc_device_set_loading_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_set_loading_callback, %function
nfc_device_set_loading_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L94
.L96:
	mov	ip, #2
	.syntax unified
	sukima541:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L94:
	cmp	r1, #0
	beq	.L96
	strd	r1, r2, [r0, #8]
	pop	{r3, pc}
	.size	nfc_device_set_loading_callback, .-nfc_device_set_loading_callback
	.section	.rodata.nfc_device_save.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"storage\000"
.LC3:
	.ascii	"Flipper NFC device\000"
.LC4:
	.ascii	"Device type\000"
.LC5:
	.ascii	"%s can be \000"
.LC6:
	.ascii	", \000"
.LC7:
	.ascii	"%s is common for all formats\000"
	.section	.text.nfc_device_save,"ax",%progbits
	.align	1
	.global	nfc_device_save
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_save, %function
nfc_device_save:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r1
	mov	r4, r0
	cbnz	r0, .L98
.L130:
	mov	ip, #2
	.syntax unified
	sukima566:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L98:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #14
	bhi	.L130
	cmp	r1, #0
	beq	.L130
	ldr	r0, .L131
	bl	furi_record_open
	bl	flipper_format_buffered_file_alloc
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r3, [r4, #8]
	mov	r6, r0
	cbz	r3, .L101
	ldr	r0, [r4, #12]
	movs	r1, #1
	blx	r3
.L101:
	mov	r1, r7
	mov	r0, r5
	bl	flipper_format_buffered_file_open_always
	cmp	r0, #0
	beq	.L102
	ldr	r1, .L131+4
	movs	r2, #4
	mov	r0, r5
	bl	flipper_format_write_header_cstr
	cmp	r0, #0
	beq	.L102
	ldr	r2, .L131+8
	ldr	r1, .L131+12
	ldr	r7, .L131+16
	ldr	r10, .L131+28
	mov	r0, r6
	bl	furi_string_printf
	mov	r8, #0
	mov	r9, r7
.L105:
	ldr	r3, [r7]
	mov	r0, r6
	ldr	r1, [r3]
	bl	furi_string_cat_str
	cmp	r8, #14
	bne	.L103
	mov	r1, r6
	mov	r0, r5
	bl	flipper_format_write_comment
	cbz	r0, .L102
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r1, .L131+8
	ldr	r3, [r9, r3, lsl #2]
	mov	r0, r5
	ldr	r2, [r3]
	bl	flipper_format_write_string_cstr
	cbz	r0, .L102
	ldr	r1, .L131+20
	ldr	r2, .L131+24
	mov	r0, r6
	bl	furi_string_printf
	mov	r1, r6
	mov	r0, r5
	bl	flipper_format_write_comment
	cbz	r0, .L102
	add	r1, sp, #4
	mov	r0, r4
	bl	nfc_device_get_uid
	ldrh	r3, [sp, #4]
	ldr	r1, .L131+24
	mov	r2, r0
	mov	r0, r5
	bl	flipper_format_write_hex
	cbz	r0, .L102
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r0, [r4, #4]
	ldr	r3, [r9, r3, lsl #2]
	mov	r1, r5
	ldr	r3, [r3, #28]
	blx	r3
	mov	r7, r0
	cbnz	r0, .L106
.L102:
	movs	r7, #0
.L106:
	ldr	r3, [r4, #8]
	cbz	r3, .L107
	ldr	r0, [r4, #12]
	movs	r1, #0
	blx	r3
.L107:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L131
	bl	furi_record_close
	mov	r0, r7
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L103:
	mov	r1, r10
	mov	r0, r6
	bl	furi_string_cat_str
	adds	r7, r7, #4
	add	r8, r8, #1
	b	.L105
.L132:
	.align	2
.L131:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	nfc_devices
	.word	.LC7
	.word	.LC0
	.word	.LC6
	.size	nfc_device_save, .-nfc_device_save
	.section	.text.nfc_device_load,"ax",%progbits
	.align	1
	.global	nfc_device_load
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_device_load, %function
nfc_device_load:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	sub	sp, sp, #36
	mov	r5, r0
	cbnz	r0, .L134
.L185:
	mov	ip, #2
	.syntax unified
	sukima741:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L134:
	cmp	r1, #0
	beq	.L185
	ldr	r0, .L187
	bl	furi_record_open
	bl	flipper_format_buffered_file_alloc
	mov	r6, r0
	bl	furi_string_alloc
	ldr	r3, [r5, #8]
	mov	r7, r0
	cbz	r3, .L136
	ldr	r0, [r5, #12]
	movs	r1, #1
	blx	r3
.L136:
	mov	r1, r4
	mov	r0, r6
	bl	flipper_format_buffered_file_open_existing
	cmp	r0, #0
	beq	.L137
	movs	r3, #0
	add	r2, sp, #12
	mov	r1, r7
	mov	r0, r6
	str	r3, [sp, #12]
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L137
	ldr	r1, .L187+4
	mov	r0, r7
	bl	furi_string_cmp_str
	mov	r4, r0
	cmp	r0, #0
	bne	.L137
	ldr	r9, [sp, #12]
	cmp	r9, #1
	bls	.L137
	cmp	r9, #3
	bhi	.L138
	bl	furi_string_alloc
	ldr	r1, .L187+8
	mov	r8, r0
	mov	r2, r0
	mov	r0, r6
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L186
	mov	r0, r5
	bl	nfc_device_clear
	ldr	r3, .L187+12
	str	r3, [sp, #4]
	mov	fp, r4
.L145:
	ldr	r3, [sp, #4]
	strb	fp, [r5]
	ldr	r10, [r3], #4
	str	r3, [sp, #4]
	ldr	r2, [r10, #4]
	blx	r2
	ldr	r2, [r10, #20]
	str	r0, [r5, #4]
	mov	r1, r8
	blx	r2
	cbz	r0, .L140
	add	r2, sp, #16
	add	r1, sp, #20
	mov	r0, r6
	bl	nfc_device_load_uid.constprop.0
	cbz	r0, .L142
	ldr	r2, [sp, #16]
	add	r1, sp, #20
	mov	r0, r5
	bl	nfc_device_set_uid
	cbz	r0, .L142
	ldr	r3, [r10, #24]
	ldr	r0, [r5, #4]
	mov	r2, r9
	mov	r1, r6
	blx	r3
	mov	r4, r0
.L142:
	and	r4, r4, #1
.L150:
	mov	r0, r8
	bl	furi_string_free
.L151:
	ldr	r3, [r5, #8]
	cbz	r3, .L152
	ldr	r0, [r5, #12]
	movs	r1, #0
	blx	r3
.L152:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	flipper_format_free
	ldr	r0, .L187
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L140:
	mov	r0, r5
	add	fp, fp, #1
	bl	nfc_device_clear
	cmp	fp, #15
	bne	.L145
.L186:
	movs	r4, #0
	b	.L150
.L138:
	bl	furi_string_alloc
	ldr	r1, .L187+8
	mov	r8, r0
	mov	r2, r0
	mov	r0, r6
	bl	flipper_format_read_string
	cbz	r0, .L147
	ldr	r10, .L187+12
	mov	fp, r10
.L149:
	ldr	r3, [r10], #4
	mov	r0, r8
	ldr	r1, [r3]
	bl	furi_string_equal_str
	cbnz	r0, .L148
	adds	r4, r4, #1
	cmp	r4, #15
	bne	.L149
.L147:
	mov	r0, r5
	bl	nfc_device_clear
	b	.L186
.L148:
	mov	r0, r5
	bl	nfc_device_clear
	strb	r4, [r5]
	ldr	r4, [fp, r4, lsl #2]
	ldr	r3, [r4, #4]
	blx	r3
	add	r2, sp, #16
	str	r0, [r5, #4]
	add	r1, sp, #20
	mov	r0, r6
	bl	nfc_device_load_uid.constprop.0
	cmp	r0, #0
	beq	.L147
	ldr	r2, [sp, #16]
	add	r1, sp, #20
	mov	r0, r5
	bl	nfc_device_set_uid
	cmp	r0, #0
	beq	.L147
	ldr	r3, [r4, #24]
	ldr	r0, [r5, #4]
	mov	r2, r9
	mov	r1, r6
	blx	r3
	mov	r4, r0
	cmp	r0, #0
	bne	.L150
	b	.L147
.L137:
	movs	r4, #0
	b	.L151
.L188:
	.align	2
.L187:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	nfc_devices
	.size	nfc_device_load, .-nfc_device_load
