@ Main firmware build of applications/system/findmy/findmy_state.c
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
	.file	"findmy_state.c"
	.text
	.section	.text.findmy_state_data_size,"ax",%progbits
	.align	1
	.global	findmy_state_data_size
	.syntax unified
	.thumb
	.thumb_func
	.type	findmy_state_data_size, %function
findmy_state_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #1
	bls	.L3
	cmp	r0, #2
	ite	eq
	moveq	r0, #21
	movne	r0, #0
	bx	lr
.L3:
	movs	r0, #31
	bx	lr
	.size	findmy_state_data_size, .-findmy_state_data_size
	.section	.rodata.findmy_state_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"/ext/apps_data/findmy/findmy_state.txt\000"
.LC2:
	.ascii	"FindMy Flipper State\000"
.LC3:
	.ascii	"beacon_active\000"
.LC4:
	.ascii	"broadcast_interval\000"
.LC5:
	.ascii	"transmit_power\000"
.LC6:
	.ascii	"tag_type\000"
.LC7:
	.ascii	"show_mac\000"
.LC8:
	.ascii	"mac\000"
.LC9:
	.ascii	"data\000"
.LC10:
	.ascii	"fUD3\"\021\000"
	.section	.text.findmy_state_load,"ax",%progbits
	.align	1
	.global	findmy_state_load
	.syntax unified
	.thumb
	.thumb_func
	.type	findmy_state_load, %function
findmy_state_load:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	sub	sp, sp, #56
	ldr	r0, .L23
	bl	furi_record_open
	ldr	r1, .L23+4
	mov	r4, r0
	bl	storage_file_exists
	add	r7, sp, #4
	cbnz	r0, .L6
.L22:
	ldr	r0, .L23
	bl	furi_record_close
	ldr	r3, .L23+8
	str	r3, [sp, #12]
	ldr	r3, .L23+12
	ldr	r0, [r3]	@ unaligned
	ldrh	r3, [r3, #4]	@ unaligned
	str	r0, [sp, #4]
	strh	r3, [r7, #4]	@ unaligned
	ldm	r7, {r0, r1}
	movs	r4, #0
	movw	r3, #65310
	str	r0, [sp, #16]
	strh	r1, [sp, #20]	@ movhi
	strh	r3, [sp, #22]	@ movhi
	movs	r2, #22
	ldr	r3, .L23+16
	str	r3, [sp, #24]
	mov	r1, r4
	add	r0, sp, #29
	strb	r4, [sp, #28]
	bl	memset
	strb	r4, [sp, #51]
	strh	r4, [sp, #52]	@ movhi
	b	.L19
.L6:
	mov	r0, r4
	bl	flipper_format_file_alloc
	mov	r4, r0
	bl	furi_string_alloc
	ldr	r1, .L23+4
	mov	r5, r0
	mov	r0, r4
	bl	flipper_format_file_open_existing
	cbnz	r0, .L8
.L9:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	b	.L22
.L8:
	mov	r2, r7
	mov	r1, r5
	mov	r0, r4
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L9
	ldr	r1, .L23+20
	mov	r0, r5
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L9
	ldr	r8, [sp, #4]
	cmp	r8, #1
	bne	.L9
	ldr	r1, .L23+24
	mov	r3, r8
	add	r2, sp, #12
	mov	r0, r4
	bl	flipper_format_read_bool
	cmp	r0, #0
	beq	.L9
	ldr	r1, .L23+28
	mov	r3, r8
	mov	r2, r7
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L9
	ldr	r3, [sp, #4]
	strb	r3, [sp, #13]
	ldr	r1, .L23+32
	mov	r3, r8
	mov	r2, r7
	mov	r0, r4
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L9
	ldr	r3, [sp, #4]
	strb	r3, [sp, #14]
	ldr	r1, .L23+36
	mov	r3, r8
	mov	r2, r7
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L15
	str	r0, [sp, #4]
	mov	r0, r4
	bl	flipper_format_rewind
.L15:
	ldr	r3, [sp, #4]
	strb	r3, [sp, #53]
	ldr	r1, .L23+40
	movs	r3, #1
	add	r2, sp, #15
	mov	r0, r4
	bl	flipper_format_read_bool
	cbnz	r0, .L16
	strb	r0, [sp, #15]
	mov	r0, r4
	bl	flipper_format_rewind
.L16:
	ldr	r1, .L23+44
	movs	r3, #6
	add	r2, sp, #16
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L9
	ldrb	r0, [sp, #53]	@ zero_extendqisi2
	ldr	r1, .L23+48
	bl	findmy_state_data_size
	add	r2, sp, #22
	mov	r3, r0
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L9
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L23
	bl	furi_record_close
.L19:
	add	r2, sp, #12
	mov	r3, r6
	add	r5, sp, #52
.L20:
	mov	r4, r2
	ldmia	r4!, {r0, r1}
	cmp	r4, r5
	str	r0, [r3]	@ unaligned
	str	r1, [r3, #4]	@ unaligned
	mov	r2, r4
	add	r3, r3, #8
	bne	.L20
	ldrh	r2, [r4]	@ unaligned
	strh	r2, [r3]	@ unaligned
	ldrb	r0, [sp, #12]	@ zero_extendqisi2
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L24:
	.align	2
.L23:
	.word	.LC0
	.word	.LC1
	.word	394496
	.word	.LC10
	.word	420610124
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	findmy_state_load, .-findmy_state_load
	.section	.text.findmy_state_apply,"ax",%progbits
	.align	1
	.global	findmy_state_apply
	.syntax unified
	.thumb
	.thumb_func
	.type	findmy_state_apply, %function
findmy_state_apply:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	bl	furi_hal_bt_extra_beacon_is_active
	cbz	r0, .L26
	bl	furi_hal_bt_extra_beacon_stop
	cbnz	r0, .L26
.L41:
	mov	ip, #2
	.syntax unified
	sukima264:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	movs	r3, #0
	str	r3, [sp, #10]	@ unaligned
	str	r3, [sp, #6]	@ unaligned
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	rsb	r2, r3, r3, lsl #5
	add	r3, r3, r2, lsl #2
	lsls	r3, r3, #3
	uxth	r3, r3
	strh	r3, [sp]	@ movhi
	adds	r3, r3, #150
	strh	r3, [sp, #2]	@ movhi
	movs	r3, #7
	strb	r3, [sp, #4]
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	adds	r3, r3, #25
	strb	r3, [sp, #5]
	ldr	r3, [r4, #4]	@ unaligned
	str	r3, [sp, #7]	@ unaligned
	mov	r0, sp
	ldrh	r3, [r4, #8]	@ unaligned
	strh	r3, [sp, #11]	@ unaligned
	bl	furi_hal_bt_extra_beacon_set_config
	cmp	r0, #0
	beq	.L41
	ldrb	r5, [r4, #41]	@ zero_extendqisi2
	cbnz	r5, .L28
	bl	furi_hal_power_get_battery_full_capacity
	mov	r6, r0
	bl	furi_hal_power_get_battery_remaining_capacity
	movs	r3, #100
	muls	r0, r3, r0
	udiv	r0, r0, r6
	uxtb	r0, r0
	cmp	r0, #80
	bhi	.L29
	cmp	r0, #50
	bhi	.L32
	cmp	r0, #21
	ite	cc
	movcc	r5, #240
	movcs	r5, #160
.L29:
	strb	r5, [r4, #16]
.L28:
	ldrb	r0, [r4, #41]	@ zero_extendqisi2
	bl	findmy_state_data_size
	mov	r1, r0
	add	r0, r4, #10
	bl	furi_hal_bt_extra_beacon_set_data
	cmp	r0, #0
	beq	.L41
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L25
	bl	furi_hal_bt_extra_beacon_start
	cmp	r0, #0
	beq	.L41
.L25:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L32:
	movs	r5, #80
	b	.L29
	.size	findmy_state_apply, .-findmy_state_apply
	.section	.rodata.findmy_state_save_and_apply.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"/ext/apps_data/findmy\000"
	.section	.text.findmy_state_save_and_apply,"ax",%progbits
	.align	1
	.global	findmy_state_save_and_apply
	.syntax unified
	.thumb
	.thumb_func
	.type	findmy_state_save_and_apply, %function
findmy_state_save_and_apply:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	bl	findmy_state_apply
	ldr	r0, .L69
	bl	furi_record_open
	ldr	r1, .L69+4
	mov	r4, r0
	bl	storage_simply_mkdir
	mov	r0, r4
	bl	flipper_format_file_alloc
	ldr	r1, .L69+8
	mov	r4, r0
	bl	flipper_format_file_open_always
	cmp	r0, #0
	beq	.L44
	ldr	r1, .L69+12
	movs	r2, #1
	mov	r0, r4
	bl	flipper_format_write_header_cstr
	cmp	r0, #0
	beq	.L44
	ldr	r1, .L69+16
	movs	r3, #1
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_write_bool
	cmp	r0, #0
	beq	.L44
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r1, .L69+20
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L44
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r1, .L69+24
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L44
	ldrb	r3, [r5, #41]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r1, .L69+28
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L44
	ldr	r1, .L69+32
	movs	r3, #1
	adds	r2, r5, #3
	mov	r0, r4
	bl	flipper_format_write_bool
	cbz	r0, .L44
	ldr	r1, .L69+36
	movs	r3, #6
	adds	r2, r5, #4
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L44
	ldrb	r0, [r5, #41]	@ zero_extendqisi2
	ldr	r1, .L69+40
	bl	findmy_state_data_size
	add	r2, r5, #10
	mov	r3, r0
	mov	r0, r4
	bl	flipper_format_write_hex
.L44:
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L69
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_record_close
.L70:
	.align	2
.L69:
	.word	.LC0
	.word	.LC11
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	findmy_state_save_and_apply, .-findmy_state_save_and_apply
