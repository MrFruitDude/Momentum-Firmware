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
	.section	.text.bq27220_get_parameter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_get_parameter, %function
bq27220_get_parameter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r2, [r0]
	ldr	r3, [r0, #4]
	cmp	r2, #8
	bhi	.L2
	cmp	r2, #1
	bls	.L10
	movs	r0, #1
	lsls	r0, r0, r2
	tst	r0, #400
	bne	.L4
	tst	r0, #72
	bne	.L5
	ands	r0, r0, #36
	bne	.L6
	bx	lr
.L2:
	cmp	r2, #10
	beq	.L7
	cmp	r2, #11
	beq	.L8
	cmp	r2, #9
	bne	.L10
	ldrb	r3, [r3]	@ zero_extendqisi2
.L6:
	str	r3, [r1]
	movs	r0, #1
	bx	lr
.L7:
	ldrh	r3, [r3]
.L5:
	str	r3, [r1]
	movs	r0, #2
	bx	lr
.L8:
	ldr	r3, [r3]
.L4:
	str	r3, [r1]
	movs	r0, #4
	bx	lr
.L10:
	movs	r0, #0
	bx	lr
	.size	bq27220_get_parameter, .-bq27220_get_parameter
	.section	.text.bq27220_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_write, %function
bq27220_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r4, #50
	strd	r3, r4, [sp]
	mov	r3, r2
	mov	r2, r1
	movs	r1, #170
	bl	furi_hal_i2c_write_mem
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	bq27220_write, .-bq27220_write
	.section	.text.bq27220_control,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_control, %function
bq27220_control:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #2
	strh	r1, [sp, #6]	@ movhi
	add	r2, sp, #6
	movs	r1, #0
	bl	bq27220_write
	add	sp, sp, #12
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
	.section	.text.bq27220_block_check,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bq27220_block_check, %function
bq27220_block_check:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #40
	ldrh	r3, [r1, #2]
	strh	r3, [sp, #2]	@ movhi
	movs	r3, #2
	mov	r4, r1
	add	r2, sp, r3
	movs	r1, #62
	mov	r5, r0
	bl	bq27220_write
	cbnz	r0, .L15
.L17:
	movs	r5, #0
.L14:
	mov	r0, r5
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L15:
	mov	r0, #1000
	bl	furi_delay_us
	movs	r3, #32
	add	r2, sp, #8
	movs	r1, #64
	mov	r0, r5
	bl	bq27220_read_reg
	cmp	r0, #0
	beq	.L17
	mov	r0, #1000
	bl	furi_delay_us
	movs	r5, #0
.L20:
	add	r1, sp, #4
	mov	r0, r4
	bl	bq27220_get_parameter
	ldrh	r3, [r4, #2]
	ldrh	r2, [sp, #2]
	subs	r3, r3, r2
	cmp	r0, #0
	beq	.L14
	rsb	r2, r0, #32
	cmp	r2, r3
	bcc	.L14
	add	r3, r3, r0
	add	r1, sp, #8
	ldr	r2, [sp, #4]
	add	r3, r3, r1
.L19:
	ldrb	r6, [r3, #-1]!	@ zero_extendqisi2
	uxtb	r1, r2
	cmp	r6, r1
	bne	.L14
	subs	r0, r0, #1
	lsr	r2, r2, #8
	bne	.L19
	adds	r5, r5, #1
	adds	r4, r4, #8
	b	.L20
	.size	bq27220_block_check, .-bq27220_block_check
	.section	.rodata.bq27220_parameter_check.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"DM write failed\000"
.LC1:
	.ascii	"Gauge\000"
@ Furi log format
.LC2:
	.ascii	"CRC write failed\000"
@ Furi log format
.LC3:
	.ascii	"DM SelectSubclass for read failed\000"
@ Furi log format
.LC4:
	.ascii	"DM read failed\000"
@ Furi log format
.LC5:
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
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #32
	movs	r4, #0
	adds	r7, r3, #2
	mov	r6, r0
	mov	r5, r3
	ldrb	r0, [sp, #56]	@ zero_extendqisi2
	str	r4, [sp, #24]
	add	r3, sp, #24
	mov	r8, r1
	strh	r1, [sp, #24]	@ movhi
	strh	r4, [sp, #28]	@ movhi
	str	r4, [sp, #20]
	adds	r1, r3, r7
.L29:
	cmp	r4, r5
	bne	.L30
	cmp	r0, #0
	beq	.L31
	mov	r3, r7
	add	r2, sp, #24
	movs	r1, #62
	mov	r0, r6
	bl	bq27220_write
	cbnz	r0, .L32
	ldr	r2, .L42
.L41:
	ldr	r1, .L42+4
	movs	r0, #2
	bl	furi_log_print_format
.L33:
	movs	r0, #0
.L36:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L30:
	lsls	r3, r4, #3
	lsr	r3, r2, r3
	strb	r3, [r1, #-1]!
	adds	r4, r4, #1
	b	.L29
.L32:
	movs	r0, #250
	bl	furi_delay_us
	movs	r2, #0
	uxth	r7, r7
	add	r3, sp, #24
	mov	r1, r2
.L34:
	ldrb	r0, [r3], #1	@ zero_extendqisi2
	adds	r1, r1, #1
	uxth	r1, r1
	add	r2, r2, r0
	cmp	r7, r1
	uxtb	r2, r2
	bhi	.L34
	mvns	r2, r2
	strb	r2, [sp, #24]
	adds	r5, r5, #4
	movs	r3, #2
	add	r2, sp, #24
	movs	r1, #96
	mov	r0, r6
	strb	r5, [sp, #25]
	bl	bq27220_write
	cbnz	r0, .L35
	ldr	r2, .L42+8
	b	.L41
.L35:
	movw	r0, #10000
	bl	furi_delay_us
.L37:
	movs	r0, #1
	b	.L36
.L31:
	movs	r3, #2
	add	r2, sp, #24
	movs	r1, #62
	mov	r0, r6
	bl	bq27220_write
	cbnz	r0, .L38
	ldr	r2, .L42+12
	b	.L41
.L38:
	mov	r0, #1000
	bl	furi_delay_us
	mov	r3, r4
	add	r2, sp, #20
	movs	r1, #64
	mov	r0, r6
	bl	bq27220_read_reg
	cbnz	r0, .L39
	ldr	r2, .L42+16
	b	.L41
.L39:
	mov	r0, #1000
	bl	furi_delay_us
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #26]	@ unaligned
	cmp	r3, r2
	beq	.L37
	strd	r3, r2, [sp, #4]
	ldr	r1, .L42+4
	ldr	r2, .L42+20
	str	r4, [sp]
	mov	r3, r8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L33
.L43:
	.align	2
.L42:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	bq27220_parameter_check, .-bq27220_parameter_check
	.section	.rodata.bq27220_read_word.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"bq27220_read_word failed\000"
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
	cbnz	r0, .L45
	ldr	r2, .L46
	ldr	r1, .L46+4
	movs	r0, #2
	bl	furi_log_print_format
.L45:
	ldrh	r0, [sp, #6]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L47:
	.align	2
.L46:
	.word	.LC6
	.word	.LC1
	.size	bq27220_read_word, .-bq27220_read_word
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
@ Furi log format
.LC7:
	.ascii	"ENTER_CFG_UPDATE command failed\000"
@ Furi log format
.LC8:
	.ascii	"Failed to get operation status, retries"
	.ascii	" left %lu\000"
.LC9:
	.ascii	"Invalid DM Type\000"
@ Furi log format
.LC10:
	.ascii	"Exit CFGUPDATE mode failed\000"
@ Furi log format
.LC11:
	.ascii	"Enter CFGUPDATE mode failed, CFG %u, SE"
	.ascii	"C %u\000"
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
	beq	.L54
	movs	r3, #144
	strh	r3, [sp, #12]	@ movhi
	add	r2, sp, #12
	movs	r3, #2
	movs	r1, #62
	bl	bq27220_write
	cbnz	r0, .L75
	ldr	r2, .L100
.L99:
	ldr	r1, .L100+4
	movs	r0, #2
	bl	furi_log_print_format
.L61:
	movs	r5, #0
	b	.L76
.L75:
	ldr	r8, .L100+16
	ldr	r9, .L100+4
	movw	r5, #1999
.L55:
	add	r1, sp, #8
	mov	r0, r6
	bl	bq27220_get_operation_status
	cbnz	r0, .L57
	mov	r3, r5
	mov	r2, r8
	mov	r1, r9
	movs	r0, #3
	bl	furi_log_print_format
.L58:
	mov	r0, #1000
	bl	furi_delay_us
	subs	r5, r5, #1
	bne	.L55
	ldrb	r2, [sp, #8]	@ zero_extendqisi2
	ldrb	r3, [sp, #9]	@ zero_extendqisi2
	ldr	r1, .L100+4
	ubfx	r2, r2, #1, #2
	str	r2, [sp]
	ubfx	r3, r3, #2, #1
	ldr	r2, .L100+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L61
.L57:
	ldrb	r3, [sp, #9]	@ zero_extendqisi2
	lsls	r2, r3, #29
	bpl	.L58
.L54:
	eor	r9, r7, #1
	movs	r5, #1
.L62:
	ldrh	r3, [r4]
	cbnz	r3, .L68
	cmp	r7, #0
	beq	.L76
	cmp	r5, #0
	beq	.L61
	movs	r1, #145
	mov	r0, r6
	bl	bq27220_control
	ldr	r0, .L100+12
	ldr	r7, .L100+16
	ldr	r8, .L100+4
	bl	furi_delay_us
	movw	r4, #1999
.L73:
	add	r1, sp, #12
	mov	r0, r6
	bl	bq27220_get_operation_status
	mov	r5, r0
	cmp	r0, #0
	bne	.L70
	mov	r3, r4
	mov	r2, r7
	mov	r1, r8
	movs	r0, #3
	bl	furi_log_print_format
.L71:
	mov	r0, #1000
	bl	furi_delay_us
	subs	r4, r4, #1
	bne	.L73
	ldr	r2, .L100+20
	b	.L99
.L68:
	cmp	r3, #1
	bne	.L63
	ldr	r0, [r4, #4]
	bl	furi_delay_us
	adds	r4, r4, #8
	b	.L62
.L63:
	add	r1, sp, #12
	mov	r0, r4
	bl	bq27220_get_parameter
	mov	r8, r0
	cbnz	r0, .L65
	ldr	ip, .L100+24
	.syntax unified
	sukima644:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	cmp	r9, #0
	beq	.L66
	mov	r1, r4
	mov	r0, r6
	bl	bq27220_block_check
	cbz	r0, .L66
	add	r4, r4, r0, lsl #3
	b	.L62
.L66:
	str	r7, [sp]
	ldrh	r1, [r4, #2]
	ldr	r2, [sp, #12]
	mov	r3, r8
	mov	r0, r6
	bl	bq27220_parameter_check
	ands	r0, r0, r5
	uxtb	r5, r0
	adds	r4, r4, #8
	mov	r9, #0
	b	.L62
.L70:
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	lsls	r3, r3, #29
	bmi	.L71
.L76:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L101:
	.align	2
.L100:
	.word	.LC7
	.word	.LC1
	.word	.LC11
	.word	2000000
	.word	.LC8
	.word	.LC10
	.word	.LC9
	.size	bq27220_data_memory_check, .-bq27220_data_memory_check
	.section	.rodata.bq27220_reset.str1.1,"aMS",%progbits,1
@ Furi log format
.LC12:
	.ascii	"Reset request failed\000"
@ Furi log format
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
	cbnz	r0, .L109
	ldr	r2, .L114
.L113:
	ldr	r1, .L114+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r0, #0
	b	.L110
.L109:
	ldr	r6, .L114+8
	ldr	r7, .L114+4
	movw	r4, #3999
.L103:
	add	r1, sp, #4
	mov	r0, r5
	bl	bq27220_get_operation_status
	cbnz	r0, .L105
	mov	r3, r4
	mov	r2, r6
	mov	r1, r7
	movs	r0, #3
	bl	furi_log_print_format
.L106:
	mov	r0, #1000
	bl	furi_delay_us
	subs	r4, r4, #1
	bne	.L103
	ldr	r2, .L114+12
	b	.L113
.L105:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	lsls	r3, r3, #26
	bpl	.L106
.L110:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L115:
	.align	2
.L114:
	.word	.LC12
	.word	.LC1
	.word	.LC8
	.word	.LC13
	.size	bq27220_reset, .-bq27220_reset
	.section	.rodata.bq27220_seal.str1.1,"aMS",%progbits,1
@ Furi log format
.LC14:
	.ascii	"Status query failed\000"
@ Furi log format
.LC15:
	.ascii	"Seal request failed\000"
@ Furi log format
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
	cbnz	r0, .L117
.L122:
	ldr	r2, .L131
.L130:
	ldr	r1, .L131+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r4, #0
.L120:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L117:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r3, r3, #6
	cmp	r3, #6
	beq	.L120
	movs	r1, #48
	mov	r0, r5
	bl	bq27220_control
	cbnz	r0, .L121
	ldr	r2, .L131+8
	b	.L130
.L121:
	mov	r0, #1000
	bl	furi_delay_us
	add	r1, sp, #4
	mov	r0, r5
	bl	bq27220_get_operation_status
	cmp	r0, #0
	beq	.L122
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r3, r3, #6
	cmp	r3, #6
	beq	.L120
	ldr	r2, .L131+12
	b	.L130
.L132:
	.align	2
.L131:
	.word	.LC14
	.word	.LC1
	.word	.LC15
	.word	.LC16
	.size	bq27220_seal, .-bq27220_seal
	.section	.rodata.bq27220_unseal.str1.1,"aMS",%progbits,1
@ Furi log format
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
	cbnz	r0, .L134
.L137:
	ldr	r2, .L146
	ldr	r1, .L146+4
	movs	r0, #2
	bl	furi_log_print_format
.L139:
	movs	r4, #0
.L135:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L134:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r3, r3, #6
	cmp	r3, #6
	bne	.L135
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
	beq	.L137
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r2, r3, #6
	cmp	r2, #4
	beq	.L135
	ldr	r2, .L146+8
	ldr	r1, .L146+4
	ubfx	r3, r3, #1, #2
	movs	r0, #2
	bl	furi_log_print_format
	b	.L139
.L147:
	.align	2
.L146:
	.word	.LC14
	.word	.LC1
	.word	.LC17
	.size	bq27220_unseal, .-bq27220_unseal
	.section	.rodata.bq27220_full_access.str1.1,"aMS",%progbits,1
@ Furi log format
.LC18:
	.ascii	"Not in unsealed state\000"
@ Furi log format
.LC19:
	.ascii	"Full access failed %u\000"
@ Furi log format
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
	ldr	r7, .L167
	ldr	r6, .L167+4
	mov	r4, r0
	movw	r5, #1999
.L150:
	add	r1, sp, #4
	mov	r0, r4
	bl	bq27220_get_operation_status
	cbnz	r0, .L149
	mov	r3, r5
	mov	r2, r7
	mov	r1, r6
	movs	r0, #3
	bl	furi_log_print_format
	mov	r0, #1000
	bl	furi_delay_us
	subs	r5, r5, #1
	bne	.L150
	ldr	r2, .L167+8
	b	.L166
.L149:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r3, r3, #6
	cmp	r3, #2
	beq	.L157
	cmp	r3, #4
	beq	.L153
	ldr	r2, .L167+12
.L166:
	ldr	r1, .L167+4
	movs	r0, #2
	bl	furi_log_print_format
.L155:
	movs	r0, #0
.L157:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L153:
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
	cbnz	r0, .L154
	ldr	r2, .L167+16
	b	.L166
.L154:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	and	r2, r3, #6
	cmp	r2, #2
	beq	.L157
	ldr	r2, .L167+20
	ldr	r1, .L167+4
	ubfx	r3, r3, #1, #2
	movs	r0, #2
	bl	furi_log_print_format
	b	.L155
.L168:
	.align	2
.L167:
	.word	.LC8
	.word	.LC1
	.word	.LC20
	.word	.LC18
	.word	.LC14
	.word	.LC19
	.size	bq27220_full_access, .-bq27220_full_access
	.section	.rodata.bq27220_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC21:
	.ascii	"ID: Device is not responding\000"
@ Furi log format
.LC22:
	.ascii	"Invalid Device Number %04x != 0x0220\000"
@ Furi log format
.LC23:
	.ascii	"Incorrect state, reset needed\000"
@ Furi log format
.LC24:
	.ascii	"Failed to get control status\000"
@ Furi log format
.LC25:
	.ascii	"Incorrect profile, reset needed\000"
@ Furi log format
.LC26:
	.ascii	"Incorrect configuration data, reset nee"
	.ascii	"ded\000"
@ Furi log format
.LC27:
	.ascii	"Resetting device\000"
@ Furi log format
.LC28:
	.ascii	"Failed to reset device\000"
@ Furi log format
.LC29:
	.ascii	"Updating data memory\000"
@ Furi log format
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
	cbnz	r0, .L170
	ldr	r2, .L195
.L194:
	ldr	r1, .L195+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L171
.L170:
	mov	r0, #1000
	bl	furi_delay_us
	movs	r1, #64
	mov	r0, r4
	bl	bq27220_read_word
	cmp	r0, #544
	mov	r3, r0
	beq	.L172
	ldr	r2, .L195+8
	ldr	r1, .L195+4
	movs	r0, #2
	bl	furi_log_print_format
.L171:
	movs	r0, #0
.L182:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L172:
	mov	r0, r4
	bl	bq27220_unseal
	cmp	r0, #0
	beq	.L171
	mov	r1, sp
	mov	r0, r4
	bl	bq27220_get_operation_status
	mov	r5, r0
	cbnz	r0, .L174
	ldr	r2, .L195+12
	b	.L194
.L174:
	ldrb	r3, [sp]	@ zero_extendqisi2
	lsls	r2, r3, #26
	bpl	.L175
	ldrb	r3, [sp, #1]	@ zero_extendqisi2
	ands	r3, r3, #4
	beq	.L183
.L175:
	ldr	r2, .L195+16
	ldr	r1, .L195+4
	movs	r0, #2
	bl	furi_log_print_format
.L176:
	add	r1, sp, #4
	mov	r0, r4
	bl	bq27220_get_control_status
	cbnz	r0, .L177
	ldr	r2, .L195+20
	b	.L194
.L183:
	mov	r5, r3
	b	.L176
.L177:
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	lsls	r3, r3, #29
	beq	.L178
	ldr	r2, .L195+24
.L193:
	ldr	r1, .L195+4
	movs	r0, #2
	bl	furi_log_print_format
.L179:
	movs	r0, #3
	ldr	r2, .L195+28
	ldr	r1, .L195+4
	bl	furi_log_print_format
	mov	r0, r4
	bl	bq27220_reset
	cbnz	r0, .L181
	ldr	r2, .L195+32
	b	.L194
.L178:
	cmp	r5, #0
	bne	.L179
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	bq27220_data_memory_check
	cbnz	r0, .L180
	ldr	r2, .L195+36
	b	.L193
.L181:
	mov	r0, r4
	bl	bq27220_full_access
	cmp	r0, #0
	beq	.L171
	ldr	r2, .L195+40
	ldr	r1, .L195+4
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
	cbnz	r0, .L180
	ldr	r2, .L195+44
	b	.L194
.L180:
	mov	r0, r4
	bl	bq27220_seal
	cmp	r0, #0
	bne	.L182
	ldr	r2, .L195+48
	b	.L194
.L196:
	.align	2
.L195:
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
	cbz	r0, .L201
	mov	r0, #1000
	bl	furi_delay_us
	mov	r2, r6
	mov	r0, r5
	movs	r3, #2
	pop	{r4, r5, r6, lr}
	movs	r1, #64
	b	bq27220_read_reg
.L201:
	ldr	r2, .L202
	ldr	r1, .L202+4
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L203:
	.align	2
.L202:
	.word	.LC3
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
