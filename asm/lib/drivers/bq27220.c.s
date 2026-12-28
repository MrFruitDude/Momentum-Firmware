@ Main firmware build of lib/drivers/bq27220.c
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
	.file	"bq27220.c"
	.text
	.section	.text.bq27220_control,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_control, %function
bq27220_control:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #2
	movs	r2, #50
	strd	r3, r2, [sp]
	strh	r1, [sp, #14]	@ movhi
	add	r3, sp, #14
	movs	r2, #0
	movs	r1, #170
	bl	furi_hal_i2c_write_mem
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	bq27220_control, .-bq27220_control
	.section	.text.bq27220_read_reg,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_read_reg, %function
bq27220_read_reg:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	strb	r1, [sp, #23]
	movs	r1, #50
	strd	r3, r1, [sp, #4]
	str	r2, [sp]
	movs	r3, #1
	add	r2, sp, #23
	movs	r1, #170
	bl	furi_hal_i2c_trx
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	bq27220_read_reg, .-bq27220_read_reg
	.section	.rodata.bq27220_read_word.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"bq27220_read_word failed\000"
.LC1:
	.ascii	"Gauge\000"
	.section	.text.bq27220_read_word,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_read_word, %function
bq27220_read_word:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #0
	strh	r3, [sp, #6]	@ movhi
	add	r2, sp, #6
	movs	r3, #2
	bl	bq27220_read_reg
	cbnz	r0, .L4
	ldr	r2, .L5
	ldr	r1, .L5+4
	movs	r0, #2
	bl	furi_log_print_format
.L4:
	ldrh	r0, [sp, #6]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L6:
	.align	2
.L5:
	.word	.LC0
	.word	.LC1
	.size	bq27220_read_word, .-bq27220_read_word
	.section	.rodata.bq27220_parameter_check.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"DM write failed\000"
.LC3:
	.ascii	"CRC write failed\000"
.LC4:
	.ascii	"DM SelectSubclass for read failed\000"
.LC5:
	.ascii	"DM read failed\000"
.LC6:
	.ascii	"Data at 0x%04x(%zu): 0x%08lx!=0x%08lx\000"
	.section	.text.bq27220_parameter_check,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_parameter_check, %function
bq27220_parameter_check:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #36
	movs	r4, #0
	mov	r7, r1
	mov	r5, r3
	str	r4, [sp, #24]
	ldrb	ip, [sp, #56]	@ zero_extendqisi2
	strh	r1, [sp, #24]	@ movhi
	adds	r1, r3, #2
	add	r3, sp, #24
	mov	r6, r0
	strh	r4, [sp, #28]	@ movhi
	str	r4, [sp, #20]
	adds	r0, r3, r1
.L8:
	lsls	r3, r4, #3
	adds	r4, r4, #1
	lsr	r3, r2, r3
	cmp	r5, r4
	strb	r3, [r0, #-1]!
	bne	.L8
	movs	r3, #50
	str	r3, [sp, #4]
	cmp	ip, #0
	beq	.L9
	str	r1, [sp]
	add	r3, sp, #24
	movs	r2, #62
	movs	r1, #170
	mov	r0, r6
	bl	furi_hal_i2c_write_mem
	cbnz	r0, .L10
	ldr	r2, .L22
	ldr	r1, .L22+4
	movs	r0, #2
.L20:
	bl	furi_log_print_format
.L11:
	movs	r0, #0
.L14:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L10:
	movs	r0, #250
	bl	furi_delay_us
	adds	r1, r4, #2
	movs	r3, #0
	uxth	r1, r1
	add	r0, sp, #24
	mov	r2, r3
.L12:
	ldrb	r5, [r0], #1	@ zero_extendqisi2
	adds	r2, r2, #1
	uxth	r2, r2
	add	r3, r3, r5
	cmp	r1, r2
	uxtb	r3, r3
	bhi	.L12
	mvns	r3, r3
	adds	r4, r4, #4
	strb	r3, [sp, #24]
	strb	r4, [sp, #25]
	movs	r3, #50
	movs	r4, #2
	strd	r4, r3, [sp]
	movs	r2, #96
	add	r3, sp, #24
	movs	r1, #170
	mov	r0, r6
	bl	furi_hal_i2c_write_mem
	cbnz	r0, .L13
	ldr	r2, .L22+8
.L21:
	ldr	r1, .L22+4
	mov	r0, r4
	b	.L20
.L13:
	movw	r0, #10000
	bl	furi_delay_us
.L15:
	movs	r0, #1
	b	.L14
.L9:
	movs	r4, #2
	str	r4, [sp]
	add	r3, sp, #24
	movs	r2, #62
	movs	r1, #170
	mov	r0, r6
	bl	furi_hal_i2c_write_mem
	cbnz	r0, .L16
	ldr	r2, .L22+12
	b	.L21
.L16:
	mov	r0, #1000
	bl	furi_delay_us
	mov	r3, r5
	add	r2, sp, #20
	movs	r1, #64
	mov	r0, r6
	bl	bq27220_read_reg
	cbnz	r0, .L17
	ldr	r2, .L22+16
	b	.L21
.L17:
	mov	r0, #1000
	bl	furi_delay_us
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #26]	@ unaligned
	cmp	r3, r2
	beq	.L15
	strd	r3, r2, [sp, #4]
	ldr	r1, .L22+4
	ldr	r2, .L22+20
	str	r5, [sp]
	mov	r3, r7
	mov	r0, r4
	bl	furi_log_print_format
	b	.L11
.L23:
	.align	2
.L22:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	bq27220_parameter_check, .-bq27220_parameter_check
	.section	.text.bq27220_get_voltage,"ax",%progbits
	.align	1
	.global	bq27220_get_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_voltage, %function
bq27220_get_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #8
	b	bq27220_read_word
	.size	bq27220_get_voltage, .-bq27220_get_voltage
	.section	.text.bq27220_get_current,"ax",%progbits
	.align	1
	.global	bq27220_get_current
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_current, %function
bq27220_get_current:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r1, #12
	bl	bq27220_read_word
	sxth	r0, r0
	pop	{r3, pc}
	.size	bq27220_get_current, .-bq27220_get_current
	.section	.text.bq27220_get_control_status,"ax",%progbits
	.align	1
	.global	bq27220_get_control_status
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_control_status, %function
bq27220_get_control_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	movs	r3, #2
	movs	r1, #0
	b	bq27220_read_reg
	.size	bq27220_get_control_status, .-bq27220_get_control_status
	.section	.text.bq27220_get_battery_status,"ax",%progbits
	.align	1
	.global	bq27220_get_battery_status
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_battery_status, %function
bq27220_get_battery_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	movs	r3, #2
	movs	r1, #10
	b	bq27220_read_reg
	.size	bq27220_get_battery_status, .-bq27220_get_battery_status
	.section	.text.bq27220_get_operation_status,"ax",%progbits
	.align	1
	.global	bq27220_get_operation_status
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_operation_status, %function
bq27220_get_operation_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	movs	r3, #2
	movs	r1, #58
	b	bq27220_read_reg
	.size	bq27220_get_operation_status, .-bq27220_get_operation_status
	.section	.rodata.bq27220_data_memory_check.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"ENTER_CFG_UPDATE command failed\000"
.LC8:
	.ascii	"Failed to get operation status, retries left %lu\000"
.LC9:
	.ascii	"Invalid DM Type\000"
.LC10:
	.ascii	"Exit CFGUPDATE mode failed\000"
.LC11:
	.ascii	"Enter CFGUPDATE mode failed, CFG %u, SEC %u\000"
	.section	.text.bq27220_data_memory_check,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_data_memory_check, %function
bq27220_data_memory_check:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	sub	sp, sp, #20
	mov	r4, r1
	mov	r7, r2
	cmp	r2, #0
	beq	.L30
	movs	r3, #144
	strh	r3, [sp, #12]	@ movhi
	movs	r5, #2
	movs	r3, #50
	strd	r5, r3, [sp]
	movs	r2, #62
	add	r3, sp, #12
	movs	r1, #170
	bl	furi_hal_i2c_write_mem
	cbnz	r0, .L60
	ldr	r2, .L82
.L79:
	ldr	r1, .L82+4
	movs	r0, #2
	bl	furi_log_print_format
.L38:
	movs	r5, #0
	b	.L61
.L60:
	ldr	r8, .L82+16
	ldr	r9, .L82+4
	movw	r5, #1999
.L31:
	add	r1, sp, #8
	mov	r0, r6
	bl	bq27220_get_operation_status
	cbnz	r0, .L33
	mov	r3, r5
	mov	r2, r8
	mov	r1, r9
	movs	r0, #3
	bl	furi_log_print_format
.L34:
	mov	r0, #1000
	bl	furi_delay_us
	subs	r5, r5, #1
	bne	.L31
	ldrb	r2, [sp, #8]	@ zero_extendqisi2
	ldrb	r3, [sp, #9]	@ zero_extendqisi2
	ldr	r1, .L82+4
	ubfx	r2, r2, #1, #2
	str	r2, [sp]
	ubfx	r3, r3, #2, #1
	ldr	r2, .L82+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L38
.L33:
	ldrb	r3, [sp, #9]	@ zero_extendqisi2
	lsls	r2, r3, #29
	bpl	.L34
.L30:
	adds	r4, r4, #8
	movs	r5, #1
.L37:
	ldrh	r3, [r4, #-8]
	cbnz	r3, .L53
	cmp	r7, #0
	beq	.L61
	cmp	r5, #0
	beq	.L38
	movs	r1, #145
	mov	r0, r6
	bl	bq27220_control
	ldr	r0, .L82+12
	ldr	r7, .L82+16
	ldr	r8, .L82+4
	bl	furi_delay_us
	movw	r4, #1999
.L58:
	add	r1, sp, #12
	mov	r0, r6
	bl	bq27220_get_operation_status
	mov	r5, r0
	cmp	r0, #0
	bne	.L55
	mov	r3, r4
	mov	r2, r7
	mov	r1, r8
	movs	r0, #3
	bl	furi_log_print_format
.L56:
	mov	r0, #1000
	bl	furi_delay_us
	subs	r4, r4, #1
	bne	.L58
	ldr	r2, .L82+20
	b	.L79
.L53:
	subs	r3, r3, #1
	cmp	r3, #10
	bhi	.L39
	tbb	[pc, r3]
.L41:
	.byte	(.L51-.L41)/2
	.byte	(.L50-.L41)/2
	.byte	(.L49-.L41)/2
	.byte	(.L44-.L41)/2
	.byte	(.L47-.L41)/2
	.byte	(.L46-.L41)/2
	.byte	(.L44-.L41)/2
	.byte	(.L44-.L41)/2
	.byte	(.L43-.L41)/2
	.byte	(.L42-.L41)/2
	.byte	(.L40-.L41)/2
	.p2align 1
.L51:
	ldr	r0, [r4, #-4]
	bl	furi_delay_us
.L52:
	adds	r4, r4, #8
	b	.L37
.L50:
	ldrb	r2, [r4, #-4]	@ zero_extendqisi2
.L80:
	ldrh	r1, [r4, #-6]
	str	r7, [sp]
	movs	r3, #1
	b	.L78
.L49:
	ldrh	r2, [r4, #-4]
.L81:
	ldrh	r1, [r4, #-6]
	str	r7, [sp]
	movs	r3, #2
	b	.L78
.L47:
	ldrsb	r2, [r4, #-4]
	b	.L80
.L46:
	ldrsh	r2, [r4, #-4]
	b	.L81
.L44:
	ldrh	r1, [r4, #-6]
	str	r7, [sp]
	ldr	r2, [r4, #-4]
	movs	r3, #4
.L78:
	mov	r0, r6
	bl	bq27220_parameter_check
	ands	r0, r0, r5
	uxtb	r5, r0
	b	.L52
.L43:
	ldr	r3, [r4, #-4]
	ldrb	r2, [r3]	@ zero_extendqisi2
	b	.L80
.L42:
	ldr	r3, [r4, #-4]
	ldrh	r2, [r3]
	b	.L81
.L40:
	ldr	r2, [r4, #-4]
	ldrh	r1, [r4, #-6]
	str	r7, [sp]
	ldr	r2, [r2]
	movs	r3, #4
	b	.L78
.L39:
	ldr	ip, .L82+24
	.syntax unified
	sukima539:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	lsls	r3, r3, #29
	bmi	.L56
.L61:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L83:
	.align	2
.L82:
	.word	.LC7
	.word	.LC1
	.word	.LC11
	.word	2000000
	.word	.LC8
	.word	.LC10
	.word	.LC9
	.size	bq27220_data_memory_check, .-bq27220_data_memory_check
	.section	.rodata.bq27220_reset.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"Reset request failed\000"
.LC13:
	.ascii	"INITCOMP timeout after reset\000"
	.section	.text.bq27220_reset,"ax",%progbits
	.align	1
	.global	bq27220_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_reset, %function
bq27220_reset:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movs	r1, #65
	mov	r5, r0
	bl	bq27220_control
	cbnz	r0, .L91
	ldr	r2, .L96
.L95:
	ldr	r1, .L96+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r0, #0
	b	.L92
.L91:
	ldr	r6, .L96+8
	ldr	r7, .L96+4
	movw	r4, #3999
.L85:
	add	r1, sp, #4
	mov	r0, r5
	bl	bq27220_get_operation_status
	cbnz	r0, .L87
	mov	r3, r4
	mov	r2, r6
	mov	r1, r7
	movs	r0, #3
	bl	furi_log_print_format
.L88:
	mov	r0, #1000
	bl	furi_delay_us
	subs	r4, r4, #1
	bne	.L85
	ldr	r2, .L96+12
	b	.L95
.L87:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	lsls	r3, r3, #26
	bpl	.L88
.L92:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L97:
	.align	2
.L96:
	.word	.LC12
	.word	.LC1
	.word	.LC8
	.word	.LC13
	.size	bq27220_reset, .-bq27220_reset
	.section	.rodata.bq27220_seal.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"Status query failed\000"
.LC15:
	.ascii	"Seal request failed\000"
.LC16:
	.ascii	"Seal failed\000"
	.section	.text.bq27220_seal,"ax",%progbits
	.align	1
	.global	bq27220_seal
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_seal, %function
bq27220_seal:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	add	r1, sp, #4
	mov	r5, r0
	strh	r3, [sp, #4]	@ movhi
	bl	bq27220_get_operation_status
	mov	r4, r0
	cbnz	r0, .L99
.L104:
	ldr	r2, .L113
.L112:
	ldr	r1, .L113+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r4, #0
.L102:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L99:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r3, r3, #6
	cmp	r3, #6
	beq	.L102
	movs	r1, #48
	mov	r0, r5
	bl	bq27220_control
	cbnz	r0, .L103
	ldr	r2, .L113+8
	b	.L112
.L103:
	mov	r0, #1000
	bl	furi_delay_us
	add	r1, sp, #4
	mov	r0, r5
	bl	bq27220_get_operation_status
	cmp	r0, #0
	beq	.L104
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r3, r3, #6
	cmp	r3, #6
	beq	.L102
	ldr	r2, .L113+12
	b	.L112
.L114:
	.align	2
.L113:
	.word	.LC14
	.word	.LC1
	.word	.LC15
	.word	.LC16
	.size	bq27220_seal, .-bq27220_seal
	.section	.rodata.bq27220_unseal.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"Unseal failed %u\000"
	.section	.text.bq27220_unseal,"ax",%progbits
	.align	1
	.global	bq27220_unseal
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_unseal, %function
bq27220_unseal:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	add	r1, sp, #4
	mov	r5, r0
	strh	r3, [sp, #4]	@ movhi
	bl	bq27220_get_operation_status
	mov	r4, r0
	cbnz	r0, .L116
.L119:
	ldr	r2, .L128
	ldr	r1, .L128+4
	movs	r0, #2
	bl	furi_log_print_format
.L121:
	movs	r4, #0
.L117:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L116:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r3, r3, #6
	cmp	r3, #6
	bne	.L117
	movw	r1, #1044
	mov	r0, r5
	bl	bq27220_control
	movw	r0, #5000
	bl	furi_delay_us
	movw	r1, #13938
	mov	r0, r5
	bl	bq27220_control
	movw	r0, #5000
	bl	furi_delay_us
	add	r1, sp, #4
	mov	r0, r5
	bl	bq27220_get_operation_status
	cmp	r0, #0
	beq	.L119
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r2, r3, #6
	cmp	r2, #4
	beq	.L117
	ldr	r2, .L128+8
	ldr	r1, .L128+4
	ubfx	r3, r3, #1, #2
	movs	r0, #2
	bl	furi_log_print_format
	b	.L121
.L129:
	.align	2
.L128:
	.word	.LC14
	.word	.LC1
	.word	.LC17
	.size	bq27220_unseal, .-bq27220_unseal
	.section	.rodata.bq27220_full_access.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"Not in unsealed state\000"
.LC19:
	.ascii	"Full access failed %u\000"
.LC20:
	.ascii	"Failed to get operation status\000"
	.section	.text.bq27220_full_access,"ax",%progbits
	.align	1
	.global	bq27220_full_access
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_full_access, %function
bq27220_full_access:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r7, .L149
	ldr	r6, .L149+4
	mov	r4, r0
	movw	r5, #1999
.L132:
	add	r1, sp, #4
	mov	r0, r4
	bl	bq27220_get_operation_status
	cbnz	r0, .L131
	mov	r3, r5
	mov	r2, r7
	mov	r1, r6
	movs	r0, #3
	bl	furi_log_print_format
	mov	r0, #1000
	bl	furi_delay_us
	subs	r5, r5, #1
	bne	.L132
	ldr	r2, .L149+8
	b	.L148
.L131:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r3, r3, #6
	cmp	r3, #2
	beq	.L139
	cmp	r3, #4
	beq	.L135
	ldr	r2, .L149+12
.L148:
	ldr	r1, .L149+4
	movs	r0, #2
	bl	furi_log_print_format
.L137:
	movs	r0, #0
.L139:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L135:
	movw	r1, #65535
	mov	r0, r4
	bl	bq27220_control
	movw	r0, #5000
	bl	furi_delay_us
	movw	r1, #65535
	mov	r0, r4
	bl	bq27220_control
	movw	r0, #5000
	bl	furi_delay_us
	add	r1, sp, #4
	mov	r0, r4
	bl	bq27220_get_operation_status
	cbnz	r0, .L136
	ldr	r2, .L149+16
	b	.L148
.L136:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r2, r3, #6
	cmp	r2, #2
	beq	.L139
	ldr	r2, .L149+20
	ldr	r1, .L149+4
	ubfx	r3, r3, #1, #2
	movs	r0, #2
	bl	furi_log_print_format
	b	.L137
.L150:
	.align	2
.L149:
	.word	.LC8
	.word	.LC1
	.word	.LC20
	.word	.LC18
	.word	.LC14
	.word	.LC19
	.size	bq27220_full_access, .-bq27220_full_access
	.section	.rodata.bq27220_init.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"ID: Device is not responding\000"
.LC22:
	.ascii	"Invalid Device Number %04x != 0x0220\000"
.LC23:
	.ascii	"Incorrect state, reset needed\000"
.LC24:
	.ascii	"Failed to get control status\000"
.LC25:
	.ascii	"Incorrect profile, reset needed\000"
.LC26:
	.ascii	"Incorrect configuration data, reset needed\000"
.LC27:
	.ascii	"Resetting device\000"
.LC28:
	.ascii	"Failed to reset device\000"
.LC29:
	.ascii	"Updating data memory\000"
.LC30:
	.ascii	"Data memory update failed\000"
	.section	.text.bq27220_init,"ax",%progbits
	.align	1
	.global	bq27220_init
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_init, %function
bq27220_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	movs	r1, #1
	mov	r4, r0
	bl	bq27220_control
	cbnz	r0, .L152
	ldr	r2, .L177
.L176:
	ldr	r1, .L177+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L153
.L152:
	mov	r0, #1000
	bl	furi_delay_us
	movs	r1, #64
	mov	r0, r4
	bl	bq27220_read_word
	cmp	r0, #544
	mov	r3, r0
	beq	.L154
	ldr	r2, .L177+8
	ldr	r1, .L177+4
	movs	r0, #2
	bl	furi_log_print_format
.L153:
	movs	r0, #0
.L164:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L154:
	mov	r0, r4
	bl	bq27220_unseal
	cmp	r0, #0
	beq	.L153
	mov	r1, sp
	mov	r0, r4
	bl	bq27220_get_operation_status
	mov	r5, r0
	cbnz	r0, .L156
	ldr	r2, .L177+12
	b	.L176
.L156:
	ldrb	r3, [sp]	@ zero_extendqisi2
	lsls	r2, r3, #26
	bpl	.L157
	ldrb	r3, [sp, #1]	@ zero_extendqisi2
	ands	r3, r3, #4
	beq	.L165
.L157:
	ldr	r2, .L177+16
	ldr	r1, .L177+4
	movs	r0, #2
	bl	furi_log_print_format
.L158:
	add	r1, sp, #4
	mov	r0, r4
	bl	bq27220_get_control_status
	cbnz	r0, .L159
	ldr	r2, .L177+20
	b	.L176
.L165:
	mov	r5, r3
	b	.L158
.L159:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	lsls	r3, r3, #29
	beq	.L160
	ldr	r2, .L177+24
.L175:
	ldr	r1, .L177+4
	movs	r0, #2
	bl	furi_log_print_format
.L161:
	movs	r0, #3
	ldr	r2, .L177+28
	ldr	r1, .L177+4
	bl	furi_log_print_format
	mov	r0, r4
	bl	bq27220_reset
	cbnz	r0, .L163
	ldr	r2, .L177+32
	b	.L176
.L160:
	cmp	r5, #0
	bne	.L161
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	bq27220_data_memory_check
	cbnz	r0, .L162
	ldr	r2, .L177+36
	b	.L175
.L163:
	mov	r0, r4
	bl	bq27220_full_access
	cmp	r0, #0
	beq	.L153
	ldr	r2, .L177+40
	ldr	r1, .L177+4
	movs	r0, #3
	bl	furi_log_print_format
	movs	r2, #1
	mov	r1, r6
	mov	r0, r4
	bl	bq27220_data_memory_check
	movs	r2, #0
	mov	r1, r6
	mov	r0, r4
	bl	bq27220_data_memory_check
	cbnz	r0, .L162
	ldr	r2, .L177+44
	b	.L176
.L162:
	mov	r0, r4
	bl	bq27220_seal
	cmp	r0, #0
	bne	.L164
	ldr	r2, .L177+48
	b	.L176
.L178:
	.align	2
.L177:
	.word	.LC21
	.word	.LC1
	.word	.LC22
	.word	.LC20
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC27
	.word	.LC28
	.word	.LC26
	.word	.LC29
	.word	.LC30
	.word	.LC16
	.size	bq27220_init, .-bq27220_init
	.section	.text.bq27220_get_gauging_status,"ax",%progbits
	.align	1
	.global	bq27220_get_gauging_status
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_gauging_status, %function
bq27220_get_gauging_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	movs	r1, #86
	mov	r5, r0
	bl	bq27220_control
	mov	r4, r0
	cbz	r0, .L183
	mov	r0, #1000
	bl	furi_delay_us
	mov	r2, r6
	mov	r0, r5
	movs	r3, #2
	pop	{r4, r5, r6, lr}
	movs	r1, #64
	b	bq27220_read_reg
.L183:
	ldr	r2, .L184
	ldr	r1, .L184+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L185:
	.align	2
.L184:
	.word	.LC4
	.word	.LC1
	.size	bq27220_get_gauging_status, .-bq27220_get_gauging_status
	.section	.text.bq27220_get_temperature,"ax",%progbits
	.align	1
	.global	bq27220_get_temperature
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_temperature, %function
bq27220_get_temperature:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #6
	b	bq27220_read_word
	.size	bq27220_get_temperature, .-bq27220_get_temperature
	.section	.text.bq27220_get_full_charge_capacity,"ax",%progbits
	.align	1
	.global	bq27220_get_full_charge_capacity
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_full_charge_capacity, %function
bq27220_get_full_charge_capacity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #18
	b	bq27220_read_word
	.size	bq27220_get_full_charge_capacity, .-bq27220_get_full_charge_capacity
	.section	.text.bq27220_get_design_capacity,"ax",%progbits
	.align	1
	.global	bq27220_get_design_capacity
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_design_capacity, %function
bq27220_get_design_capacity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #60
	b	bq27220_read_word
	.size	bq27220_get_design_capacity, .-bq27220_get_design_capacity
	.section	.text.bq27220_get_remaining_capacity,"ax",%progbits
	.align	1
	.global	bq27220_get_remaining_capacity
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_remaining_capacity, %function
bq27220_get_remaining_capacity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #16
	b	bq27220_read_word
	.size	bq27220_get_remaining_capacity, .-bq27220_get_remaining_capacity
	.section	.text.bq27220_get_state_of_charge,"ax",%progbits
	.align	1
	.global	bq27220_get_state_of_charge
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_state_of_charge, %function
bq27220_get_state_of_charge:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #44
	b	bq27220_read_word
	.size	bq27220_get_state_of_charge, .-bq27220_get_state_of_charge
	.section	.text.bq27220_get_state_of_health,"ax",%progbits
	.align	1
	.global	bq27220_get_state_of_health
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_state_of_health, %function
bq27220_get_state_of_health:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #46
	b	bq27220_read_word
	.size	bq27220_get_state_of_health, .-bq27220_get_state_of_health
