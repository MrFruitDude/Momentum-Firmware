@ Main firmware build of lib/nfc/protocols/iso14443_4a/iso14443_4a.c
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
	.file	"iso14443_4a.c"
	.text
	.section	.text.iso14443_4a_verify,"ax",%progbits
	.align	1
	.global	iso14443_4a_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_verify, %function
iso14443_4a_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	iso14443_4a_verify, .-iso14443_4a_verify
	.section	.rodata.iso14443_4a_get_device_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ISO14443-4A (Unknown)\000"
	.section	.text.iso14443_4a_get_device_name,"ax",%progbits
	.align	1
	.global	iso14443_4a_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_get_device_name, %function
iso14443_4a_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L3
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LC0
	.size	iso14443_4a_get_device_name, .-iso14443_4a_get_device_name
	.section	.text.iso14443_4a_alloc,"ax",%progbits
	.align	1
	.global	iso14443_4a_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_alloc, %function
iso14443_4a_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #16
	bl	malloc
	mov	r4, r0
	bl	iso14443_3a_alloc
	str	r0, [r4]
	ldr	r0, .L6
	bl	simple_array_alloc
	str	r0, [r4, #12]
	mov	r0, r4
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	simple_array_config_uint8_t
	.size	iso14443_4a_alloc, .-iso14443_4a_alloc
	.section	.text.iso14443_4a_copy,"ax",%progbits
	.align	1
	.global	iso14443_4a_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_copy, %function
iso14443_4a_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L9
.L11:
	mov	ip, #2
	.syntax unified
	sukima69:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	cmp	r1, #0
	beq	.L11
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso14443_3a_copy
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	strb	r3, [r4, #4]
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	strb	r3, [r4, #5]
	ldrb	r3, [r5, #6]	@ zero_extendqisi2
	strb	r3, [r4, #6]
	ldrb	r3, [r5, #7]	@ zero_extendqisi2
	strb	r3, [r4, #7]
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	strb	r3, [r4, #8]
	ldr	r1, [r5, #12]
	ldr	r0, [r4, #12]
	pop	{r3, r4, r5, lr}
	b	simple_array_copy
	.size	iso14443_4a_copy, .-iso14443_4a_copy
	.section	.rodata.iso14443_4a_load.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"T0\000"
.LC2:
	.ascii	"TA(1)\000"
.LC3:
	.ascii	"TB(1)\000"
.LC4:
	.ascii	"TC(1)\000"
.LC5:
	.ascii	"T1...Tk\000"
	.section	.text.iso14443_4a_load,"ax",%progbits
	.align	1
	.global	iso14443_4a_load
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_load, %function
iso14443_4a_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L13
.L69:
	mov	ip, #2
	.syntax unified
	sukima109:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	cmp	r1, #0
	beq	.L69
	ldr	r0, [r0]
	bl	iso14443_3a_load
	mov	r6, r0
	cmp	r0, #0
	beq	.L16
	movs	r7, #1
	ldr	r1, .L70
	strb	r7, [r4, #4]
	mov	r0, r5
	bl	flipper_format_key_exist
	cbz	r0, .L17
	ldr	r1, .L70
	mov	r3, r7
	adds	r2, r4, #5
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L16
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	add	r3, r3, r7
	strb	r3, [r4, #4]
.L17:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bpl	.L19
	ldr	r1, .L70+4
	mov	r0, r5
	bl	flipper_format_key_exist
	cmp	r0, #0
	beq	.L16
	ldr	r1, .L70+4
	movs	r3, #1
	adds	r2, r4, #6
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L16
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #4]
.L19:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	lsls	r2, r3, #26
	bpl	.L20
	ldr	r1, .L70+8
	mov	r0, r5
	bl	flipper_format_key_exist
	cmp	r0, #0
	beq	.L16
	ldr	r1, .L70+8
	movs	r3, #1
	adds	r2, r4, #7
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L16
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #4]
.L20:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	lsls	r3, r3, #25
	bpl	.L21
	ldr	r1, .L70+12
	mov	r0, r5
	bl	flipper_format_key_exist
	cbz	r0, .L16
	ldr	r1, .L70+12
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L16
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #4]
.L21:
	ldr	r1, .L70+16
	mov	r0, r5
	bl	flipper_format_key_exist
	cbz	r0, .L23
	ldr	r1, .L70+16
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_get_value_count
	cbz	r0, .L16
	ldr	r1, [sp, #4]
	cbz	r1, .L23
	ldr	r0, [r4, #12]
	bl	simple_array_init
	ldr	r0, [r4, #12]
	bl	simple_array_get_data
	ldrh	r3, [sp, #4]
	ldr	r1, .L70+16
	mov	r2, r0
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L16
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	ldr	r2, [sp, #4]
	add	r3, r3, r2
	strb	r3, [r4, #4]
.L23:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L16:
	movs	r6, #0
	b	.L23
.L71:
	.align	2
.L70:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	iso14443_4a_load, .-iso14443_4a_load
	.section	.rodata.iso14443_4a_save.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"ISO14443-4A specific data\000"
	.section	.text.iso14443_4a_save,"ax",%progbits
	.align	1
	.global	iso14443_4a_save
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_save, %function
iso14443_4a_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L73
.L93:
	mov	ip, #2
	.syntax unified
	sukima309:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	cmp	r1, #0
	beq	.L93
	ldr	r0, [r0]
	bl	iso14443_3a_save
	cbnz	r0, .L75
.L77:
	movs	r6, #0
.L76:
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L75:
	ldr	r1, .L94
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	mov	r6, r0
	cmp	r0, #0
	beq	.L77
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L76
	ldr	r1, .L94+4
	movs	r3, #1
	adds	r2, r4, #5
	mov	r0, r5
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L77
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bmi	.L79
.L82:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	lsls	r2, r3, #26
	bpl	.L81
	ldr	r1, .L94+8
	movs	r3, #1
	adds	r2, r4, #7
	mov	r0, r5
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L77
.L81:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	lsls	r3, r3, #25
	bmi	.L83
.L84:
	ldr	r0, [r4, #12]
	bl	simple_array_get_count
	mov	r7, r0
	cmp	r0, #0
	beq	.L76
	ldr	r0, [r4, #12]
	bl	simple_array_cget_data
	uxth	r3, r7
	mov	r2, r0
	ldr	r1, .L94+12
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_write_hex
.L79:
	ldr	r1, .L94+16
	movs	r3, #1
	adds	r2, r4, #6
	mov	r0, r5
	bl	flipper_format_write_hex
	cmp	r0, #0
	bne	.L82
	b	.L77
.L83:
	ldr	r1, .L94+20
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_write_hex
	cmp	r0, #0
	bne	.L84
	b	.L77
.L95:
	.align	2
.L94:
	.word	.LC6
	.word	.LC1
	.word	.LC3
	.word	.LC5
	.word	.LC2
	.word	.LC4
	.size	iso14443_4a_save, .-iso14443_4a_save
	.section	.text.iso14443_4a_get_base_data.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_get_base_data.part.0, %function
iso14443_4a_get_base_data.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima451:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	iso14443_4a_get_base_data.part.0, .-iso14443_4a_get_base_data.part.0
	.thumb_set iso14443_4a_set_uid.part.0,iso14443_4a_get_base_data.part.0
	.thumb_set iso14443_4a_get_uid.part.0,iso14443_4a_get_base_data.part.0
	.thumb_set iso14443_4a_is_equal.part.0,iso14443_4a_get_base_data.part.0
	.thumb_set iso14443_4a_reset.part.0,iso14443_4a_get_base_data.part.0
	.thumb_set iso14443_4a_free.part.0,iso14443_4a_get_base_data.part.0
	.section	.text.iso14443_4a_get_base_data,"ax",%progbits
	.align	1
	.global	iso14443_4a_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_get_base_data, %function
iso14443_4a_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L98
	bl	iso14443_4a_get_base_data.part.0
.L98:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	iso14443_4a_get_base_data, .-iso14443_4a_get_base_data
	.section	.text.iso14443_4a_free,"ax",%progbits
	.align	1
	.global	iso14443_4a_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_free, %function
iso14443_4a_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L100
	bl	iso14443_4a_free.part.0
.L100:
	ldr	r0, [r0, #12]
	bl	simple_array_free
	ldr	r0, [r4]
	bl	iso14443_3a_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso14443_4a_free, .-iso14443_4a_free
	.section	.text.iso14443_4a_reset,"ax",%progbits
	.align	1
	.global	iso14443_4a_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_reset, %function
iso14443_4a_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L102
	bl	iso14443_4a_reset.part.0
.L102:
	ldr	r0, [r0]
	bl	iso14443_3a_reset
	movs	r3, #1
	str	r3, [r4, #4]
	movs	r3, #0
	strb	r3, [r4, #8]
	ldr	r0, [r4, #12]
	pop	{r4, lr}
	b	simple_array_reset
	.size	iso14443_4a_reset, .-iso14443_4a_reset
	.section	.text.iso14443_4a_is_equal,"ax",%progbits
	.align	1
	.global	iso14443_4a_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_is_equal, %function
iso14443_4a_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L104
	mov	ip, #2
	.syntax unified
	sukima531:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	cbnz	r1, .L105
	bl	iso14443_4a_is_equal.part.0
.L105:
	pop	{r3, lr}
	ldr	r1, [r1]
	ldr	r0, [r0]
	b	iso14443_3a_is_equal
	.size	iso14443_4a_is_equal, .-iso14443_4a_is_equal
	.section	.text.iso14443_4a_get_uid,"ax",%progbits
	.align	1
	.global	iso14443_4a_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_get_uid, %function
iso14443_4a_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L107
	mov	ip, #2
	.syntax unified
	sukima559:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L107:
	cbnz	r1, .L108
	bl	iso14443_4a_get_uid.part.0
.L108:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3a_get_uid
	.size	iso14443_4a_get_uid, .-iso14443_4a_get_uid
	.section	.text.iso14443_4a_set_uid,"ax",%progbits
	.align	1
	.global	iso14443_4a_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_set_uid, %function
iso14443_4a_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L110
	bl	iso14443_4a_set_uid.part.0
.L110:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3a_set_uid
	.size	iso14443_4a_set_uid, .-iso14443_4a_set_uid
	.section	.text.iso14443_4a_get_frame_size_max,"ax",%progbits
	.align	1
	.global	iso14443_4a_get_frame_size_max
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_get_frame_size_max, %function
iso14443_4a_get_frame_size_max:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L112
	mov	ip, #2
	.syntax unified
	sukima604:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L112:
	ldrb	r0, [r0, #5]	@ zero_extendqisi2
	and	r0, r0, #15
	cmp	r0, #4
	bhi	.L113
	adds	r0, r0, #2
	lsls	r0, r0, #3
.L114:
	pop	{r3, pc}
.L113:
	cmp	r0, #5
	beq	.L115
	cmp	r0, #6
	beq	.L116
	cmp	r0, #12
	bhi	.L117
	subs	r0, r0, #7
	movs	r3, #128
	lsl	r0, r3, r0
	uxth	r0, r0
	b	.L114
.L115:
	movs	r0, #64
	b	.L114
.L116:
	movs	r0, #96
	b	.L114
.L117:
	movs	r0, #0
	b	.L114
	.size	iso14443_4a_get_frame_size_max, .-iso14443_4a_get_frame_size_max
	.section	.text.iso14443_4a_get_fwt_fc_max,"ax",%progbits
	.align	1
	.global	iso14443_4a_get_fwt_fc_max
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_get_fwt_fc_max, %function
iso14443_4a_get_fwt_fc_max:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L119
	mov	ip, #2
	.syntax unified
	sukima667:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L123
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	lsls	r3, r3, #26
	bpl	.L123
	ldrb	r3, [r0, #7]	@ zero_extendqisi2
	lsrs	r3, r3, #4
	cmp	r3, #15
	beq	.L123
	mov	r0, #4096
	lsls	r0, r0, r3
.L118:
	pop	{r3, pc}
.L123:
	movw	r0, #1620
	b	.L118
	.size	iso14443_4a_get_fwt_fc_max, .-iso14443_4a_get_fwt_fc_max
	.section	.text.iso14443_4a_get_historical_bytes,"ax",%progbits
	.align	1
	.global	iso14443_4a_get_historical_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_get_historical_bytes, %function
iso14443_4a_get_historical_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L125
.L128:
	mov	ip, #2
	.syntax unified
	sukima714:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L125:
	cmp	r1, #0
	beq	.L128
	ldr	r0, [r0, #12]
	bl	simple_array_get_count
	str	r0, [r5]
	cbz	r0, .L127
	ldr	r0, [r4, #12]
	pop	{r3, r4, r5, lr}
	b	simple_array_cget_data
.L127:
	pop	{r3, r4, r5, pc}
	.size	iso14443_4a_get_historical_bytes, .-iso14443_4a_get_historical_bytes
	.section	.text.iso14443_4a_supports_bit_rate,"ax",%progbits
	.align	1
	.global	iso14443_4a_supports_bit_rate
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_supports_bit_rate, %function
iso14443_4a_supports_bit_rate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L130
	mov	ip, #2
	.syntax unified
	sukima749:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L130:
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	lsls	r2, r3, #27
	bmi	.L131
	clz	r0, r1
	lsrs	r0, r0, #5
.L132:
	pop	{r3, pc}
.L131:
	ldrb	r0, [r0, #6]	@ zero_extendqisi2
	cmp	r1, #6
	bhi	.L141
	tbb	[pc, r1]
.L134:
	.byte	(.L140-.L134)/2
	.byte	(.L139-.L134)/2
	.byte	(.L138-.L134)/2
	.byte	(.L137-.L134)/2
	.byte	(.L136-.L134)/2
	.byte	(.L135-.L134)/2
	.byte	(.L133-.L134)/2
	.p2align 1
.L140:
	sub	r3, r0, #128
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	b	.L132
.L139:
	and	r0, r0, #1
	b	.L132
.L138:
	ubfx	r0, r0, #1, #1
	b	.L132
.L137:
	ubfx	r0, r0, #2, #1
	b	.L132
.L136:
	ubfx	r0, r0, #4, #1
	b	.L132
.L135:
	ubfx	r0, r0, #5, #1
	b	.L132
.L133:
	ubfx	r0, r0, #6, #1
	b	.L132
.L141:
	movs	r0, #0
	b	.L132
	.size	iso14443_4a_supports_bit_rate, .-iso14443_4a_supports_bit_rate
	.section	.text.iso14443_4a_supports_frame_option,"ax",%progbits
	.align	1
	.global	iso14443_4a_supports_frame_option
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_supports_frame_option, %function
iso14443_4a_supports_frame_option:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r0
	cbnz	r0, .L143
	mov	ip, #2
	.syntax unified
	sukima843:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L143:
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	ands	r0, r3, #64
	beq	.L144
	cbz	r1, .L145
	cmp	r1, #1
	beq	.L146
	movs	r0, #0
.L144:
	pop	{r3, pc}
.L145:
	ldrb	r0, [r2, #8]	@ zero_extendqisi2
	and	r0, r0, #1
	b	.L144
.L146:
	ldrb	r0, [r2, #8]	@ zero_extendqisi2
	ubfx	r0, r0, #1, #1
	b	.L144
	.size	iso14443_4a_supports_frame_option, .-iso14443_4a_supports_frame_option
	.global	nfc_device_iso14443_4a
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"ISO14443-4A\000"
	.section	.rodata.nfc_device_iso14443_4a,"a"
	.align	2
	.type	nfc_device_iso14443_4a, %object
	.size	nfc_device_iso14443_4a, 52
nfc_device_iso14443_4a:
	.word	.LC7
	.word	iso14443_4a_alloc
	.word	iso14443_4a_free
	.word	iso14443_4a_reset
	.word	iso14443_4a_copy
	.word	iso14443_4a_verify
	.word	iso14443_4a_load
	.word	iso14443_4a_save
	.word	iso14443_4a_is_equal
	.word	iso14443_4a_get_device_name
	.word	iso14443_4a_get_uid
	.word	iso14443_4a_set_uid
	.word	iso14443_4a_get_base_data
