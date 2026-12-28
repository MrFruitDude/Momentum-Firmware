@ Main firmware build of furi/core/check.c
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
	.file	"check.c"
	.text
	.section	.rodata.__furi_put_uint32_as_text.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"-2147483648\000"
	.section	.text.__furi_put_uint32_as_text,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_put_uint32_as_text, %function
__furi_put_uint32_as_text:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r2, .L2
	mov	r4, r0
	ldr	r1, [r2, #4]	@ unaligned
	ldr	r0, [r2]	@ unaligned
	add	r3, sp, #4
	stmia	r3!, {r0, r1}
	ldr	r0, [r2, #8]	@ unaligned
	str	r0, [r3]
	movs	r2, #10
	add	r1, sp, #4
	mov	r0, r4
	bl	itoa
	add	r0, sp, #4
	bl	furi_log_puts
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	__furi_put_uint32_as_text, .-__furi_put_uint32_as_text
	.section	.rodata.__furi_put_uint32_as_hex.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"0xFFFFFFFF\000"
	.section	.text.__furi_put_uint32_as_hex,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_put_uint32_as_hex, %function
__furi_put_uint32_as_hex:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r2, .L5
	mov	r4, r0
	ldr	r1, [r2, #4]	@ unaligned
	ldr	r0, [r2]	@ unaligned
	add	r3, sp, #4
	stmia	r3!, {r0, r1}
	ldrh	r1, [r2, #8]	@ unaligned
	ldrb	r2, [r2, #10]	@ zero_extendqisi2
	strh	r1, [r3]	@ unaligned
	strb	r2, [r3, #2]
	add	r1, sp, #4
	movs	r2, #16
	mov	r0, r4
	bl	itoa
	add	r0, sp, #4
	bl	furi_log_puts
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L6:
	.align	2
.L5:
	.word	.LC1
	.size	__furi_put_uint32_as_hex, .-__furi_put_uint32_as_hex
	.section	.rodata.__furi_print_name.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"[ISR \000"
.LC3:
	.ascii	"] \000"
.LC4:
	.ascii	"[main] \000"
.LC5:
	.ascii	"[\000"
	.section	.text.__furi_print_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_print_name, %function
__furi_print_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbz	r0, .L8
	.syntax unified
	MRS r0, ipsr
	.thumb
	.syntax unified
	uxtb	r0, r0
	bl	furi_hal_interrupt_get_name
	mov	r4, r0
	ldr	r0, .L15
	bl	furi_log_puts
	cbz	r4, .L9
.L14:
	mov	r0, r4
	bl	furi_log_puts
	b	.L12
.L9:
	.syntax unified
	MRS r0, ipsr
	.thumb
	.syntax unified
	bl	__furi_put_uint32_as_text
.L12:
	ldr	r0, .L15+4
	b	.L13
.L8:
	bl	pcTaskGetName
	mov	r4, r0
	cbnz	r0, .L11
	ldr	r0, .L15+8
.L13:
	pop	{r4, lr}
	b	furi_log_puts
.L11:
	ldr	r0, .L15+12
	bl	furi_log_puts
	b	.L14
.L16:
	.align	2
.L15:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	__furi_print_name, .-__furi_print_name
	.section	.rodata.__furi_crash_implementation.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Fatal Error\000"
.LC7:
	.ascii	"furi_assert failed\000"
.LC8:
	.ascii	"furi_check failed\000"
.LC9:
	.ascii	"\015\012\033[0;31m[CRASH]\000"
.LC10:
	.ascii	"\015\012\011r\000"
.LC11:
	.ascii	" : \000"
.LC12:
	.ascii	"\015\012\011lr : \000"
.LC13:
	.ascii	"\015\012\011stack watermark: \000"
.LC14:
	.ascii	"\015\012\011     heap total: \000"
.LC15:
	.ascii	"\015\012\011      heap free: \000"
.LC16:
	.ascii	"\015\012\011 heap watermark: \000"
.LC17:
	.ascii	"\015\012\011core2: not faulted\000"
.LC18:
	.ascii	"\015\012\011core2: hardfaulted.\015\012\011PC: \000"
.LC19:
	.ascii	"\015\012\011LR: \000"
.LC20:
	.ascii	"\015\012\011SP: \000"
.LC21:
	.ascii	"\015\012System halted. Connect debugger for more in"
	.ascii	"fo\015\012\000"
.LC22:
	.ascii	"\033[0m\015\012\000"
.LC23:
	.ascii	"Check serial logs\000"
.LC24:
	.ascii	"\015\012Rebooting system.\015\012\000"
	.section	.text.__furi_crash_implementation,"ax",%progbits
	.align	1
	.global	__furi_crash_implementation
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_crash_implementation, %function
__furi_crash_implementation:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r7, lr}
	sub	sp, sp, #32
	.syntax unified
	cpsid i
	ldr r11, =__furi_check_message    
str r12, [r11]                    
ldr r12, =__furi_check_registers  
stm r12, {r0-r11}                 
str lr, [r12, #48]                

	MRS r6, ipsr
	.thumb
	.syntax unified
	ldr	r4, .L30
	ldr	r3, [r4]
	subs	r5, r6, #0
	it	ne
	movne	r5, #1
	cmp	r3, #0
	bne	.L18
	ldr	r3, .L30+4
.L29:
	str	r3, [r4]
.L19:
	ldr	r0, .L30+8
	ldr	r7, .L30+12
	ldr	r10, .L30+96
	ldr	r9, .L30+100
	bl	furi_log_puts
	mov	r0, r5
	bl	__furi_print_name
	ldr	r0, [r4]
	bl	furi_log_puts
	movs	r5, #0
	mov	r8, r7
.L21:
	mov	r0, r10
	bl	furi_log_puts
	mov	r0, r5
	bl	__furi_put_uint32_as_text
	mov	r0, r9
	bl	furi_log_puts
	adds	r5, r5, #1
	ldr	r0, [r7], #4
	bl	__furi_put_uint32_as_hex
	cmp	r5, #12
	bne	.L21
	ldr	r0, .L30+16
	bl	furi_log_puts
	ldr	r0, [r8, #48]
	bl	__furi_put_uint32_as_hex
	cbnz	r6, .L22
	ldr	r0, .L30+20
	bl	furi_log_puts
	mov	r0, r6
	bl	uxTaskGetStackHighWaterMark
	lsls	r0, r0, #2
	bl	__furi_put_uint32_as_text
.L22:
	ldr	r0, .L30+24
	bl	furi_log_puts
	ldr	r3, .L30+28
	ldr	r0, .L30+32
	subs	r0, r0, r3
	bl	__furi_put_uint32_as_text
	ldr	r0, .L30+36
	bl	furi_log_puts
	bl	xPortGetFreeHeapSize
	bl	__furi_put_uint32_as_text
	add	r0, sp, #4
	bl	vPortGetHeapStats
	ldr	r0, .L30+40
	bl	furi_log_puts
	ldr	r0, [sp, #20]
	bl	__furi_put_uint32_as_text
	bl	ble_glue_get_hardfault_info
	mov	r5, r0
	cbnz	r0, .L23
	ldr	r0, .L30+44
	bl	furi_log_puts
.L24:
	ldr	r3, .L30+48
	ldr	r3, [r3, #240]
	lsls	r3, r3, #31
	bpl	.L25
	ldr	r0, .L30+52
	bl	furi_log_puts
	ldr	r0, .L30+56
	bl	furi_log_puts
	bl	furi_hal_debug_enable
	mov	r0, #1
	.syntax unified
	cbnz  r0, with_debugger240         
ldr   r12, =__furi_check_registers
ldm   r12, {r0-r11}               
loop240:                           
wfi                               
b     loop240                      
with_debugger240:                  
ldr   r12, =__furi_check_registers
ldm   r12, {r0-r11}               
debug_loop240:                     
bkpt  0x00                        
wfi                               
b     debug_loop240                

	.thumb
	.syntax unified
.L18:
	cmp	r3, #1
	bne	.L20
	ldr	r3, .L30+60
	b	.L29
.L20:
	cmp	r3, #2
	bne	.L19
	ldr	r3, .L30+64
	b	.L29
.L23:
	ldr	r0, .L30+68
	bl	furi_log_puts
	ldr	r0, [r5, #4]
	bl	__furi_put_uint32_as_hex
	ldr	r0, .L30+72
	bl	furi_log_puts
	ldr	r0, [r5, #8]
	bl	__furi_put_uint32_as_hex
	ldr	r0, .L30+76
	bl	furi_log_puts
	ldr	r0, [r5, #12]
	bl	__furi_put_uint32_as_hex
	b	.L24
.L25:
	ldr	r0, [r4]
	cmp	r0, #134217728
	bcc	.L26
	ldr	r3, .L30+80
	ldrh	r2, [r3, #224]
	ldr	r3, .L30+84
	and	r3, r3, r2, lsl #10
	add	r3, r3, #134217728
	cmp	r3, r0
	bcs	.L27
.L26:
	ldr	r0, .L30+88
.L27:
	bl	furi_hal_rtc_set_fault_data
	ldr	r0, .L30+92
	bl	furi_log_puts
	ldr	r0, .L30+56
	bl	furi_log_puts
	bl	furi_hal_power_reset
.L31:
	.align	2
.L30:
	.word	__furi_check_message
	.word	.LC6
	.word	.LC9
	.word	__furi_check_registers
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	__heap_start__
	.word	__heap_end__
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	-536810240
	.word	.LC21
	.word	.LC22
	.word	.LC7
	.word	.LC8
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	536835328
	.word	2096128
	.word	.LC23
	.word	.LC24
	.word	.LC10
	.word	.LC11
	.size	__furi_crash_implementation, .-__furi_crash_implementation
	.section	.rodata.__furi_halt_implementation.str1.1,"aMS",%progbits,1
.LC25:
	.ascii	"System halt requested.\000"
.LC26:
	.ascii	"\015\012\033[0;31m[HALT]\000"
.LC27:
	.ascii	"\015\012System halted. Bye-bye!\015\012\000"
	.section	.text.__furi_halt_implementation,"ax",%progbits
	.align	1
	.global	__furi_halt_implementation
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_halt_implementation, %function
__furi_halt_implementation:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.syntax unified
	cpsid i
	ldr r11, =__furi_check_message    
str r12, [r11]                    
ldr r12, =__furi_check_registers  
stm r12, {r0-r11}                 
str lr, [r12, #48]                

	MRS r5, ipsr
	.thumb
	.syntax unified
	ldr	r4, .L34
	ldr	r3, [r4]
	subs	r5, r5, #0
	it	ne
	movne	r5, #1
	cbnz	r3, .L33
	ldr	r3, .L34+4
	str	r3, [r4]
.L33:
	ldr	r0, .L34+8
	bl	furi_log_puts
	mov	r0, r5
	bl	__furi_print_name
	ldr	r0, [r4]
	bl	furi_log_puts
	ldr	r0, .L34+12
	bl	furi_log_puts
	ldr	r0, .L34+16
	bl	furi_log_puts
	ldr	r3, .L34+20
	ldr	r0, [r3, #240]
	and	r0, r0, #1
	.syntax unified
	cbnz  r0, with_debugger367         
ldr   r12, =__furi_check_registers
ldm   r12, {r0-r11}               
loop367:                           
wfi                               
b     loop367                      
with_debugger367:                  
ldr   r12, =__furi_check_registers
ldm   r12, {r0-r11}               
debug_loop367:                     
bkpt  0x00                        
wfi                               
b     debug_loop367                

	.thumb
	.syntax unified
.L35:
	.align	2
.L34:
	.word	__furi_check_message
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC22
	.word	-536810240
	.size	__furi_halt_implementation, .-__furi_halt_implementation
	.global	__furi_check_registers
	.section	MB_MEM2,"aw"
	.align	2
	.type	__furi_check_registers, %object
	.size	__furi_check_registers, 52
__furi_check_registers:
	.space	52
	.global	__furi_check_message
	.align	2
	.type	__furi_check_message, %object
	.size	__furi_check_message, 4
__furi_check_message:
	.space	4
