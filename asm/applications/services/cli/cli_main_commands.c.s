@ Main firmware build of applications/services/cli/cli_main_commands.c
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
	.file	"cli_main_commands.c"
	.text
	.section	.rodata.cli_command_info_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%-30s: %s\015\012\000"
	.section	.text.cli_command_info_callback,"ax",%progbits
	.align	1
	.global	cli_command_info_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_info_callback, %function
cli_command_info_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	mov	r1, r0
	ldr	r0, .L2
	b	printf
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	cli_command_info_callback, .-cli_command_info_callback
	.section	.rodata.cli_command_src.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"https://github.com/Next-Flip/Momentum-Firmware\000"
	.section	.text.cli_command_src,"ax",%progbits
	.align	1
	.global	cli_command_src
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_src, %function
cli_command_src:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L5
	b	printf
.L6:
	.align	2
.L5:
	.word	.LC1
	.size	cli_command_src, .-cli_command_src
	.section	.rodata.cli_command_clear.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"\033[2J\033[H\000"
	.section	.text.cli_command_clear,"ax",%progbits
	.align	1
	.global	cli_command_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_clear, %function
cli_command_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L8
	b	printf
.L9:
	.align	2
.L8:
	.word	.LC2
	.size	cli_command_clear, .-cli_command_clear
	.section	.rodata.cli_command_uptime.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Uptime: %luh%lum%lus\000"
	.section	.text.cli_command_uptime,"ax",%progbits
	.align	1
	.global	cli_command_uptime
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_uptime, %function
cli_command_uptime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_get_tick
	mov	r4, r0
	bl	furi_kernel_get_tick_frequency
	movs	r1, #60
	udiv	r0, r4, r0
	udiv	r2, r0, r1
	mls	r3, r1, r2, r0
	udiv	r4, r2, r1
	mls	r2, r1, r4, r2
	mov	r1, #3600
	pop	{r4, lr}
	udiv	r1, r0, r1
	ldr	r0, .L11
	b	printf
.L12:
	.align	2
.L11:
	.word	.LC3
	.size	cli_command_uptime, .-cli_command_uptime
	.section	.rodata.cli_command_date.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"%hu-%hu-%hu %hu:%hu:%hu %hu\000"
.LC5:
	.ascii	"%Y-%m-%d %H:%M:%S %u\000"
.LC6:
	.ascii	"Invalid datetime format, use `%s`. sscanf %d %s\000"
.LC7:
	.ascii	"Invalid datetime data\000"
.LC8:
	.ascii	"New datetime is: %.4d-%.2d-%.2d %.2d:%.2d:%.2d %d\000"
.LC9:
	.ascii	"%.4d-%.2d-%.2d %.2d:%.2d:%.2d %d\000"
	.section	.text.cli_command_date,"ax",%progbits
	.align	1
	.global	cli_command_date
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_date, %function
cli_command_date:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #60
	movs	r3, #0
	mov	r0, r1
	strd	r3, r3, [sp, #44]
	mov	r4, r1
	strh	r3, [sp, #52]	@ movhi
	bl	furi_string_size
	cmp	r0, #0
	beq	.L14
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r3, sp, #42
	str	r3, [sp, #16]
	add	r3, sp, #34
	str	r3, [sp, #12]
	add	r3, sp, #32
	str	r3, [sp, #8]
	add	r3, sp, #30
	str	r3, [sp, #4]
	add	r3, sp, #38
	str	r3, [sp]
	ldr	r1, .L21
	add	r3, sp, #36
	add	r2, sp, #40
	bl	sscanf
	ldrh	r3, [sp, #30]
	strb	r3, [sp, #44]
	ldrh	r3, [sp, #32]
	strb	r3, [sp, #45]
	ldrh	r3, [sp, #34]
	strb	r3, [sp, #46]
	ldrh	r3, [sp, #42]
	strb	r3, [sp, #52]
	ldrh	r3, [sp, #36]
	strb	r3, [sp, #48]
	ldrh	r3, [sp, #38]
	strb	r3, [sp, #47]
	cmp	r0, #7
	ldrh	r3, [sp, #40]
	strh	r3, [sp, #50]	@ movhi
	mov	r5, r0
	beq	.L15
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L21+4
	mov	r3, r0
	mov	r2, r5
	ldr	r0, .L21+8
	bl	printf
.L13:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, pc}
.L15:
	add	r0, sp, #44
	bl	datetime_validate_datetime
	cbnz	r0, .L17
	ldr	r0, .L21+12
	bl	printf
	b	.L13
.L17:
	add	r0, sp, #44
	bl	furi_hal_rtc_set_datetime
	add	r0, sp, #44
	bl	furi_hal_rtc_get_datetime
	ldrb	r3, [sp, #52]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldrb	r3, [sp, #46]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [sp, #45]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [sp, #44]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r2, [sp, #48]	@ zero_extendqisi2
	ldrb	r3, [sp, #47]	@ zero_extendqisi2
	ldrh	r1, [sp, #50]
	ldr	r0, .L21+16
.L20:
	bl	printf
	b	.L13
.L14:
	add	r0, sp, #44
	bl	furi_hal_rtc_get_datetime
	ldrb	r3, [sp, #52]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldrb	r3, [sp, #46]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [sp, #45]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [sp, #44]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r2, [sp, #48]	@ zero_extendqisi2
	ldrb	r3, [sp, #47]	@ zero_extendqisi2
	ldrh	r1, [sp, #50]
	ldr	r0, .L21+20
	b	.L20
.L22:
	.align	2
.L21:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	cli_command_date, .-cli_command_date
	.section	.text.cli_command_log_tx_callback,"ax",%progbits
	.align	1
	.global	cli_command_log_tx_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_log_tx_callback, %function
cli_command_log_tx_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	mov	r0, r3
	b	pipe_send
	.size	cli_command_log_tx_callback, .-cli_command_log_tx_callback
	.section	.rodata.cli_command_led.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"<r|g|b|bl> <0-255>\000"
.LC11:
	.ascii	"led\000"
.LC12:
	.ascii	"  \012\015\011\000"
.LC13:
	.ascii	"r\000"
.LC14:
	.ascii	"g\000"
.LC15:
	.ascii	"b\000"
.LC16:
	.ascii	"bl\000"
.LC17:
	.ascii	"notification\000"
	.section	.text.cli_command_led,"ax",%progbits
	.align	1
	.global	cli_command_led
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_led, %function
cli_command_led:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #32
	mov	r4, r1
	bl	furi_string_alloc
	movs	r2, #0
	mov	r5, r0
	movs	r1, #32
	mov	r0, r4
	bl	furi_string_search_char
	adds	r3, r0, #1
	mov	r6, r0
	bne	.L25
.L35:
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L36
	mov	r2, r0
	ldr	r0, .L36+4
	bl	cli_print_usage
	mov	r0, r5
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_free
.L25:
	mov	r3, r0
	movs	r2, #0
	mov	r1, r4
	mov	r0, r5
	bl	furi_string_set_n
	mov	r1, r6
	mov	r0, r4
	bl	furi_string_right
	ldr	r1, .L36+8
	mov	r0, r4
	bl	furi_string_trim
	ldr	r1, .L36+12
	mov	r0, r5
	bl	furi_string_cmp_str
	cbz	r0, .L31
	ldr	r1, .L36+16
	mov	r0, r5
	bl	furi_string_cmp_str
	cbz	r0, .L32
	ldr	r1, .L36+20
	mov	r0, r5
	bl	furi_string_cmp_str
	cbz	r0, .L33
	ldr	r1, .L36+24
	mov	r0, r5
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L35
	movs	r3, #10
	b	.L26
.L31:
	movs	r3, #3
.L26:
	mov	r0, r5
	strb	r3, [sp, #16]
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #0
	add	r2, sp, #4
	mov	r1, r3
	bl	strint_to_uint32
	cbnz	r0, .L27
	ldr	r3, [sp, #4]
	cmp	r3, #255
	bls	.L28
.L27:
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L36
	mov	r2, r0
	ldr	r0, .L36+4
	bl	cli_print_usage
.L24:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L32:
	movs	r3, #4
	b	.L26
.L33:
	movs	r3, #5
	b	.L26
.L28:
	strb	r3, [sp, #20]
	add	r3, sp, #16
	strd	r3, r0, [sp, #8]
	ldr	r0, .L36+28
	bl	furi_record_open
	add	r1, sp, #8
	bl	notification_internal_message_block
	ldr	r0, .L36+28
	bl	furi_record_close
	b	.L24
.L37:
	.align	2
.L36:
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.size	cli_command_led, .-cli_command_led
	.section	.rodata.cli_command_free.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"Free heap size: %zu\015\012\000"
.LC19:
	.ascii	"Total heap size: %zu\015\012\000"
.LC20:
	.ascii	"Minimum heap size: %zu\015\012\000"
.LC21:
	.ascii	"Maximum heap block: %zu\015\012\000"
.LC22:
	.ascii	"Pool free: %zu\015\012\000"
.LC23:
	.ascii	"Maximum pool block: %zu\015\012\000"
	.section	.text.cli_command_free,"ax",%progbits
	.align	1
	.global	cli_command_free
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_free, %function
cli_command_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	memmgr_get_free_heap
	mov	r1, r0
	ldr	r0, .L39
	bl	printf
	bl	memmgr_get_total_heap
	mov	r1, r0
	ldr	r0, .L39+4
	bl	printf
	bl	memmgr_get_minimum_free_heap
	mov	r1, r0
	ldr	r0, .L39+8
	bl	printf
	bl	memmgr_heap_get_max_free_block
	mov	r1, r0
	ldr	r0, .L39+12
	bl	printf
	bl	memmgr_pool_get_free
	mov	r1, r0
	ldr	r0, .L39+16
	bl	printf
	bl	memmgr_pool_get_max_block
	pop	{r3, lr}
	mov	r1, r0
	ldr	r0, .L39+20
	b	printf
.L40:
	.align	2
.L39:
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.size	cli_command_free, .-cli_command_free
	.section	.text.cli_command_free_blocks,"ax",%progbits
	.align	1
	.global	cli_command_free_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_free_blocks, %function
cli_command_free_blocks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	memmgr_heap_printf_free_blocks
	.size	cli_command_free_blocks, .-cli_command_free_blocks
	.section	.rodata.cli_command_i2c.str1.1,"aMS",%progbits,1
.LC24:
	.ascii	"Scanning external i2c on PC0(SCL)/PC1(SDA)\015\012C"
	.ascii	"lock: 100khz, 7bit address\015\012\015\000"
.LC25:
	.ascii	"  | 0 1 2 3 4 5 6 7 8 9 A B C D E F\015\000"
.LC26:
	.ascii	"--+--------------------------------\015\000"
.LC27:
	.ascii	"%x | \000"
.LC28:
	.ascii	"%c \000"
.LC29:
	.ascii	"\015\000"
	.section	.text.cli_command_i2c,"ax",%progbits
	.align	1
	.global	cli_command_i2c
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_i2c, %function
cli_command_i2c:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r0, .L49
	ldr	r8, .L49+24
	ldr	r6, .L49
	ldr	r7, .L49+4
	bl	furi_hal_i2c_acquire
	ldr	r0, .L49+8
	bl	puts
	ldr	r0, .L49+12
	bl	puts
	ldr	r0, .L49+16
	bl	puts
	movs	r5, #0
.L45:
	mov	r1, r5
	mov	r0, r8
	bl	printf
	uxtb	r3, r5
	adds	r4, r3, #1
	lsl	r9, r3, #5
	lsls	r4, r4, #5
	uxtb	r9, r9
	uxtb	r4, r4
.L44:
	mov	r1, r9
	movs	r2, #2
	mov	r0, r6
	bl	furi_hal_i2c_is_device_ready
	add	r9, r9, #2
	cmp	r0, #0
	ite	eq
	moveq	r1, #45
	movne	r1, #35
	mov	r0, r7
	uxtb	r9, r9
	bl	printf
	cmp	r9, r4
	bne	.L44
	ldr	r0, .L49+20
	adds	r5, r5, #1
	bl	puts
	cmp	r5, #8
	bne	.L45
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r0, .L49
	b	furi_hal_i2c_release
.L50:
	.align	2
.L49:
	.word	furi_hal_i2c_handle_external
	.word	.LC28
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC29
	.word	.LC27
	.size	cli_command_i2c, .-cli_command_i2c
	.section	.text.cli_command_echo,"ax",%progbits
	.align	1
	.global	cli_command_echo
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_echo, %function
cli_command_echo:
	@ args = 0, pretend = 0, frame = 256
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	sub	sp, sp, #256
.L53:
	mov	r0, r6
	bl	pipe_bytes_available
	cmp	r0, #1
	it	cc
	movcc	r0, #1
	cmp	r0, #256
	mov	r5, r0
	it	cs
	movcs	r5, #256
	mov	r2, r5
	mov	r1, sp
	mov	r0, r6
	bl	pipe_receive
	cmp	r5, r0
	mov	r4, r0
	bhi	.L51
	mov	r2, r0
	movs	r1, #3
	mov	r0, sp
	bl	memchr
	cbnz	r0, .L51
	mov	r2, r4
	mov	r1, sp
	mov	r0, r6
	bl	pipe_send
	cmp	r4, r0
	bls	.L53
.L51:
	add	sp, sp, #256
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	cli_command_echo, .-cli_command_echo
	.section	.rodata.cli_command_sleep.str1.1,"aMS",%progbits,1
.LC30:
	.ascii	"[<0-...>[<ms|s|m|h>]]\000"
.LC31:
	.ascii	"sleep\000"
.LC32:
	.ascii	"s\000"
	.section	.text.cli_command_sleep,"ax",%progbits
	.align	1
	.global	cli_command_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_sleep, %function
cli_command_sleep:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	bl	furi_string_alloc
	movs	r3, #0
	mov	r4, r0
	mov	r1, r0
	mov	r0, r5
	str	r3, [sp, #4]
	bl	args_read_string_and_trim
	cbnz	r0, .L56
.L58:
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r1, .L62
	mov	r2, r0
	ldr	r0, .L62+4
	bl	cli_print_usage
.L57:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_free
.L56:
	ldr	r2, .L62+8
	add	r1, sp, #4
	mov	r0, r4
	bl	args_read_duration
	cmp	r0, #0
	beq	.L58
	ldr	r1, [sp, #4]
	mov	r0, r6
	bl	cli_sleep
	b	.L57
.L63:
	.align	2
.L62:
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.size	cli_command_sleep, .-cli_command_sleep
	.section	.rodata.cli_command_top.str1.1,"aMS",%progbits,1
.LC33:
	.ascii	"\033[1;1H\000"
	.global	__aeabi_f2d
.LC34:
	.ascii	"Threads: %zu, ISR Time: %0.2f%%, Uptime: %luh%lum%l"
	.ascii	"us\033[0K\015\012\000"
.LC35:
	.ascii	"Heap: total %zu, free %zu, minimum %zu, max block %"
	.ascii	"zu\033[0K\015\012\033[0K\015\012\000"
.LC36:
	.ascii	"State\000"
.LC37:
	.ascii	"Name\000"
.LC38:
	.ascii	"AppID\000"
.LC39:
	.ascii	"%-17s %-20s %-10s %5s %12s %6s %10s %7s %5s\033[0K\015"
	.ascii	"\012\000"
.LC40:
	.ascii	"%CPU\000"
.LC41:
	.ascii	"Heap\000"
.LC42:
	.ascii	"Stack Min\000"
.LC43:
	.ascii	"Stack\000"
.LC44:
	.ascii	"Stack start\000"
.LC45:
	.ascii	"Prio\000"
.LC46:
	.ascii	"%-17s %-20s %-10s %5d   0x%08lx %6lu %10lu %7zu %5."
	.ascii	"1f\033[0K\015\012\000"
.LC47:
	.ascii	"\033[0J\000"
	.section	.text.cli_command_top,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_top, %function
cli_command_top:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	mov	r6, r0
	movs	r2, #0
	mov	r0, r1
	add	r1, sp, #36
	bl	args_read_duration
	cbnz	r0, .L65
	mov	r3, #1000
	str	r3, [sp, #36]
.L65:
	bl	furi_thread_list_alloc
	ldr	r8, .L78+48
	ldr	r9, .L78+52
	ldr	r10, .L78+56
	mov	r5, r0
.L70:
	bl	furi_get_tick
	mov	r4, r0
	mov	r0, r5
	bl	furi_thread_enumerate
	ldr	r3, [sp, #36]
	cbz	r3, .L66
	mov	r0, r8
	bl	printf
.L66:
	bl	furi_kernel_get_tick_frequency
	udiv	r4, r4, r0
	mov	r0, r5
	bl	furi_thread_list_size
	mov	r7, r0
	mov	r0, r5
	bl	furi_thread_list_get_isr_time
	vmov	r0, s0
	bl	__aeabi_f2d
	mov	r2, r0
	movs	r0, #60
	mov	r3, r1
	udiv	r1, r4, r0
	mls	ip, r0, r1, r4
	str	ip, [sp, #8]
	udiv	ip, r1, r0
	mls	r1, r0, ip, r1
	str	r1, [sp, #4]
	mov	r0, r9
	mov	r1, #3600
	udiv	r4, r4, r1
	mov	r1, r7
	str	r4, [sp]
	bl	printf
	bl	memmgr_get_total_heap
	mov	r4, r0
	bl	memmgr_get_free_heap
	mov	r7, r0
	bl	memmgr_get_minimum_free_heap
	mov	fp, r0
	bl	memmgr_heap_get_max_free_block
	mov	r3, fp
	mov	r2, r7
	str	r0, [sp]
	mov	r1, r4
	mov	r0, r10
	bl	printf
	ldr	r3, .L78
	str	r3, [sp, #20]
	ldr	r3, .L78+4
	str	r3, [sp, #16]
	ldr	r3, .L78+8
	str	r3, [sp, #12]
	ldr	r3, .L78+12
	str	r3, [sp, #8]
	ldr	r3, .L78+16
	str	r3, [sp, #4]
	ldr	r3, .L78+20
	str	r3, [sp]
	ldr	r2, .L78+24
	ldr	r3, .L78+28
	ldr	r1, .L78+32
	ldr	r0, .L78+36
	ldr	fp, .L78+60
	bl	printf
	movs	r7, #0
.L67:
	mov	r0, r5
	bl	furi_thread_list_size
	cmp	r0, r7
	bhi	.L68
	ldr	r0, .L78+40
	bl	printf
	ldr	r3, .L78+44
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	bl	fflush
	ldr	r1, [sp, #36]
	cbz	r1, .L69
	mov	r0, r6
	bl	cli_sleep
	cmp	r0, #0
	bne	.L70
.L69:
	mov	r0, r5
	bl	furi_thread_list_free
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L68:
	mov	r1, r7
	mov	r0, r5
	bl	furi_thread_list_get_at
	mov	r4, r0
	ldr	r0, [r0, #36]	@ float
	bl	__aeabi_f2d
	strd	r0, [sp, #24]
	ldr	r3, [r4, #20]
	str	r3, [sp, #16]
	ldr	r3, [r4, #28]
	str	r3, [sp, #12]
	ldr	r3, [r4, #24]
	str	r3, [sp, #8]
	ldr	r3, [r4, #16]
	str	r3, [sp, #4]
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r1, r2, [r4, #4]
	ldr	r3, [r4, #32]
	mov	r0, fp
	bl	printf
	adds	r7, r7, #1
	b	.L67
.L79:
	.align	2
.L78:
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC37
	.word	.LC36
	.word	.LC38
	.word	.LC39
	.word	.LC47
	.word	_impure_ptr
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC46
	.size	cli_command_top, .-cli_command_top
	.section	.rodata.cli_command_info.str1.1,"aMS",%progbits,1
.LC48:
	.ascii	"device\000"
.LC49:
	.ascii	"power\000"
.LC50:
	.ascii	"power_debug\000"
.LC51:
	.ascii	"<device|power|power_debug>\000"
.LC52:
	.ascii	"info\000"
	.section	.text.cli_command_info,"ax",%progbits
	.align	1
	.global	cli_command_info
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_info, %function
cli_command_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	cbz	r2, .L81
	movs	r2, #0
	movs	r1, #95
.L85:
	pop	{r4, lr}
	ldr	r0, .L86
	b	furi_hal_info_get
.L81:
	ldr	r1, .L86+4
	mov	r0, r4
	bl	furi_string_cmp_str
	mov	r2, r0
	cbnz	r0, .L82
	movs	r1, #46
	b	.L85
.L82:
	ldr	r1, .L86+8
	mov	r0, r4
	bl	furi_string_cmp_str
	mov	r2, r0
	cbnz	r0, .L83
	pop	{r4, lr}
	ldr	r0, .L86
	movs	r1, #46
	b	furi_hal_power_info_get
.L83:
	ldr	r1, .L86+12
	mov	r0, r4
	bl	furi_string_cmp_str
	mov	r1, r0
	cbnz	r0, .L84
	pop	{r4, lr}
	ldr	r0, .L86
	b	furi_hal_power_debug_get
.L84:
	mov	r0, r4
	bl	furi_string_get_cstr
	pop	{r4, lr}
	mov	r2, r0
	ldr	r1, .L86+16
	ldr	r0, .L86+20
	b	cli_print_usage
.L87:
	.align	2
.L86:
	.word	cli_command_info_callback
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.size	cli_command_info, .-cli_command_info
	.section	.rodata.cli_command_vibro.str1.1,"aMS",%progbits,1
.LC53:
	.ascii	"0\000"
.LC54:
	.ascii	"1\000"
.LC55:
	.ascii	"Flipper is in stealth mode. Unmute the device to co"
	.ascii	"ntrol vibration.\000"
.LC56:
	.ascii	"Vibro is disabled in settings. Enable it to control"
	.ascii	" vibration.\000"
.LC57:
	.ascii	"<1|0>\000"
.LC58:
	.ascii	"vibro\000"
	.section	.text.cli_command_vibro,"ax",%progbits
	.align	1
	.global	cli_command_vibro
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_vibro, %function
cli_command_vibro:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r0, r4
	ldr	r1, .L95
	bl	furi_string_cmp_str
	cbnz	r0, .L89
	ldr	r0, .L95+4
	bl	furi_record_open
	ldr	r1, .L95+8
.L94:
	bl	notification_message_block
.L93:
	pop	{r4, lr}
	ldr	r0, .L95+4
	b	furi_record_close
.L89:
	ldr	r1, .L95+12
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L90
	movs	r0, #64
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L91
	pop	{r4, lr}
	ldr	r0, .L95+16
	b	printf
.L91:
	ldr	r0, .L95+4
	bl	furi_record_open
	ldrb	r3, [r0, #61]	@ zero_extendqisi2
	cbz	r3, .L92
	ldr	r1, .L95+20
	b	.L94
.L92:
	ldr	r0, .L95+24
	bl	printf
	b	.L93
.L90:
	mov	r0, r4
	bl	furi_string_get_cstr
	pop	{r4, lr}
	mov	r2, r0
	ldr	r1, .L95+28
	ldr	r0, .L95+32
	b	cli_print_usage
.L96:
	.align	2
.L95:
	.word	.LC53
	.word	.LC17
	.word	sequence_reset_vibro
	.word	.LC54
	.word	.LC55
	.word	sequence_set_vibro_on
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.size	cli_command_vibro, .-cli_command_vibro
	.section	.rodata.cli_command_log_level_set_from_string.str1.1,"aMS",%progbits,1
.LC59:
	.ascii	"<log> \342\200\224 start logging using the current "
	.ascii	"level from the system settings\015\000"
.LC60:
	.ascii	"<log error> \342\200\224 only critical errors and o"
	.ascii	"ther important messages\015\000"
.LC61:
	.ascii	"<log warn> \342\200\224 non-critical errors and war"
	.ascii	"nings including <log error>\015\000"
.LC62:
	.ascii	"<log info> \342\200\224 non-critical information in"
	.ascii	"cluding <log warn>\015\000"
.LC63:
	.ascii	"<log default> \342\200\224 the default system log l"
	.ascii	"evel (equivalent to <log info>)\015\000"
.LC64:
	.ascii	"<log debug> \342\200\224 debug information includin"
	.ascii	"g <log info> (may impact system performance)\015\000"
.LC65:
	.ascii	"<log trace> \342\200\224 system traces including <l"
	.ascii	"og debug> (may impact system performance)\015\000"
	.section	.text.cli_command_log_level_set_from_string,"ax",%progbits
	.align	1
	.global	cli_command_log_level_set_from_string
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_log_level_set_from_string, %function
cli_command_log_level_set_from_string:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	bl	furi_string_get_cstr
	add	r1, sp, #7
	bl	furi_log_level_from_string
	mov	r4, r0
	cbz	r0, .L98
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	furi_log_set_level
.L99:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L98:
	ldr	r0, .L100
	bl	puts
	ldr	r0, .L100+4
	bl	puts
	ldr	r0, .L100+8
	bl	puts
	ldr	r0, .L100+12
	bl	puts
	ldr	r0, .L100+16
	bl	puts
	ldr	r0, .L100+20
	bl	puts
	ldr	r0, .L100+24
	bl	puts
	b	.L99
.L101:
	.align	2
.L100:
	.word	.LC59
	.word	.LC60
	.word	.LC61
	.word	.LC62
	.word	.LC63
	.word	.LC64
	.word	.LC65
	.size	cli_command_log_level_set_from_string, .-cli_command_log_level_set_from_string
	.section	.rodata.cli_command_log.str1.1,"aMS",%progbits,1
.LC66:
	.ascii	"Current log level: %s\015\012\000"
.LC67:
	.ascii	"Use <log ?> to list available log levels\015\000"
.LC68:
	.ascii	"Press CTRL+C to stop...\015\000"
	.section	.text.cli_command_log,"ax",%progbits
	.align	1
	.global	cli_command_log
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_log, %function
cli_command_log:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r5, r1
	mov	r6, r0
	bl	furi_log_get_level
	mov	r7, r0
	mov	r0, r5
	bl	furi_string_size
	mov	r4, r0
	cbz	r0, .L103
	mov	r0, r5
	bl	cli_command_log_level_set_from_string
	mov	r4, r0
	cbz	r0, .L102
.L103:
	bl	furi_log_get_level
	add	r1, sp, #4
	bl	furi_log_level_to_string
	ldr	r1, [sp, #4]
	ldr	r0, .L111
	bl	printf
	ldr	r3, .L111+4
	strd	r3, r6, [sp, #8]
	add	r5, sp, #8
	ldm	r5, {r0, r1}
	bl	furi_log_add_handler
	ldr	r0, .L111+8
	bl	puts
	ldr	r0, .L111+12
	bl	puts
.L104:
	mov	r0, r6
	bl	cli_is_pipe_broken_or_is_etx_next_char
	cbz	r0, .L105
	ldm	r5, {r0, r1}
	bl	furi_log_remove_handler
	cbz	r4, .L102
	mov	r0, r7
	bl	furi_log_set_level
.L102:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L105:
	movs	r0, #100
	bl	furi_delay_ms
	b	.L104
.L112:
	.align	2
.L111:
	.word	.LC66
	.word	cli_command_log_tx_callback
	.word	.LC67
	.word	.LC68
	.size	cli_command_log, .-cli_command_log
	.section	.rodata.cli_command_sysctl_debug.str1.1,"aMS",%progbits,1
.LC69:
	.ascii	"Debug disabled.\000"
.LC70:
	.ascii	"Debug enabled.\000"
.LC71:
	.ascii	"sysctl debug\000"
	.section	.text.cli_command_sysctl_debug,"ax",%progbits
	.align	1
	.global	cli_command_sysctl_debug
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_sysctl_debug, %function
cli_command_sysctl_debug:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r0, r4
	ldr	r1, .L117
	bl	furi_string_cmp_str
	cbnz	r0, .L114
	movs	r0, #1
	bl	furi_hal_rtc_reset_flag
	ldr	r0, .L117+4
.L116:
	pop	{r4, lr}
	b	printf
.L114:
	ldr	r1, .L117+8
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L115
	movs	r0, #1
	bl	furi_hal_rtc_set_flag
	ldr	r0, .L117+12
	b	.L116
.L115:
	mov	r0, r4
	bl	furi_string_get_cstr
	pop	{r4, lr}
	mov	r2, r0
	ldr	r1, .L117+16
	ldr	r0, .L117+20
	b	cli_print_usage
.L118:
	.align	2
.L117:
	.word	.LC53
	.word	.LC69
	.word	.LC54
	.word	.LC70
	.word	.LC57
	.word	.LC71
	.size	cli_command_sysctl_debug, .-cli_command_sysctl_debug
	.section	.rodata.cli_command_sysctl_heap_track.str1.1,"aMS",%progbits,1
.LC72:
	.ascii	"none\000"
.LC73:
	.ascii	"Heap tracking disabled\000"
.LC74:
	.ascii	"main\000"
.LC75:
	.ascii	"Heap tracking enabled for application main thread\000"
.LC76:
	.ascii	"<none|main|tree|all>\000"
.LC77:
	.ascii	"sysctl heap_track\000"
	.section	.text.cli_command_sysctl_heap_track,"ax",%progbits
	.align	1
	.global	cli_command_sysctl_heap_track
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_sysctl_heap_track, %function
cli_command_sysctl_heap_track:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r0, r4
	ldr	r1, .L123
	bl	furi_string_cmp_str
	cbnz	r0, .L120
	bl	furi_hal_rtc_set_heap_track_mode
	ldr	r0, .L123+4
.L122:
	pop	{r4, lr}
	b	printf
.L120:
	ldr	r1, .L123+8
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L121
	movs	r0, #1
	bl	furi_hal_rtc_set_heap_track_mode
	ldr	r0, .L123+12
	b	.L122
.L121:
	mov	r0, r4
	bl	furi_string_get_cstr
	pop	{r4, lr}
	mov	r2, r0
	ldr	r1, .L123+16
	ldr	r0, .L123+20
	b	cli_print_usage
.L124:
	.align	2
.L123:
	.word	.LC72
	.word	.LC73
	.word	.LC74
	.word	.LC75
	.word	.LC76
	.word	.LC77
	.size	cli_command_sysctl_heap_track, .-cli_command_sysctl_heap_track
	.section	.rodata.cli_command_sysctl_sleep_mode.str1.1,"aMS",%progbits,1
.LC78:
	.ascii	"default\000"
.LC79:
	.ascii	"Deep sleep enabled\000"
.LC80:
	.ascii	"legacy\000"
.LC81:
	.ascii	"Deep sleep disabled\000"
.LC82:
	.ascii	"<default|legacy>\000"
.LC83:
	.ascii	"sysctl sleep_mode\000"
	.section	.text.cli_command_sysctl_sleep_mode,"ax",%progbits
	.align	1
	.global	cli_command_sysctl_sleep_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_sysctl_sleep_mode, %function
cli_command_sysctl_sleep_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r0, r4
	ldr	r1, .L129
	bl	furi_string_cmp_str
	cbnz	r0, .L126
	movs	r0, #32
	bl	furi_hal_rtc_reset_flag
	ldr	r0, .L129+4
.L128:
	pop	{r4, lr}
	b	printf
.L126:
	ldr	r1, .L129+8
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L127
	movs	r0, #32
	bl	furi_hal_rtc_set_flag
	ldr	r0, .L129+12
	b	.L128
.L127:
	mov	r0, r4
	bl	furi_string_get_cstr
	pop	{r4, lr}
	mov	r2, r0
	ldr	r1, .L129+16
	ldr	r0, .L129+20
	b	cli_print_usage
.L130:
	.align	2
.L129:
	.word	.LC78
	.word	.LC79
	.word	.LC80
	.word	.LC81
	.word	.LC82
	.word	.LC83
	.size	cli_command_sysctl_sleep_mode, .-cli_command_sysctl_sleep_mode
	.section	.rodata.cli_command_sysctl_log_level.str1.1,"aMS",%progbits,1
.LC84:
	.ascii	"<error|warn|info|default|debug|trace>\000"
.LC85:
	.ascii	"sysctl log_level\000"
.LC86:
	.ascii	"Set log level to %s\000"
	.section	.text.cli_command_sysctl_log_level,"ax",%progbits
	.align	1
	.global	cli_command_sysctl_log_level
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_sysctl_log_level, %function
cli_command_sysctl_log_level:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r0, r1
	mov	r4, r1
	bl	furi_string_get_cstr
	add	r1, sp, #3
	bl	furi_log_level_from_string
	cbnz	r0, .L132
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L134
	mov	r2, r0
	ldr	r0, .L134+4
	bl	cli_print_usage
.L131:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L132:
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	furi_hal_rtc_set_log_level
	add	r1, sp, #4
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	bl	furi_log_level_to_string
	ldr	r1, [sp, #4]
	ldr	r0, .L134+8
	bl	printf
	b	.L131
.L135:
	.align	2
.L134:
	.word	.LC84
	.word	.LC85
	.word	.LC86
	.size	cli_command_sysctl_log_level, .-cli_command_sysctl_log_level
	.section	.rodata.cli_command_sysctl_print_usage.str1.1,"aMS",%progbits,1
.LC87:
	.ascii	"Usage:\015\000"
.LC88:
	.ascii	"sysctl <cmd> <args>\015\000"
.LC89:
	.ascii	"Cmd list:\015\000"
.LC90:
	.ascii	"\011debug <0|1>\011 - Enable or disable system debu"
	.ascii	"g\015\000"
.LC91:
	.ascii	"\011heap_track <none|main>\011 - Set heap allocatio"
	.ascii	"n tracking mode\015\000"
.LC92:
	.ascii	"\011sleep_mode <default|legacy>\011 - Enable or dis"
	.ascii	"able deep sleep\015\000"
.LC93:
	.ascii	"\011log_level <error|warn|info|default|debug|trace>"
	.ascii	"\011 - Set system log level\015\000"
	.section	.text.cli_command_sysctl_print_usage,"ax",%progbits
	.align	1
	.global	cli_command_sysctl_print_usage
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_sysctl_print_usage, %function
cli_command_sysctl_print_usage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L137
	bl	puts
	ldr	r0, .L137+4
	bl	puts
	ldr	r0, .L137+8
	bl	puts
	ldr	r0, .L137+12
	bl	puts
	ldr	r0, .L137+16
	bl	puts
	ldr	r0, .L137+20
	bl	puts
	pop	{r3, lr}
	ldr	r0, .L137+24
	b	puts
.L138:
	.align	2
.L137:
	.word	.LC87
	.word	.LC88
	.word	.LC89
	.word	.LC90
	.word	.LC91
	.word	.LC92
	.word	.LC93
	.size	cli_command_sysctl_print_usage, .-cli_command_sysctl_print_usage
	.section	.rodata.cli_command_sysctl.str1.1,"aMS",%progbits,1
.LC94:
	.ascii	"debug\000"
.LC95:
	.ascii	"heap_track\000"
.LC96:
	.ascii	"sleep_mode\000"
.LC97:
	.ascii	"log_level\000"
	.section	.text.cli_command_sysctl,"ax",%progbits
	.align	1
	.global	cli_command_sysctl
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_command_sysctl, %function
cli_command_sysctl:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	mov	r7, r2
	bl	furi_string_alloc
	mov	r4, r0
	mov	r1, r0
	mov	r0, r5
	bl	args_read_string_and_trim
	cbnz	r0, .L140
.L145:
	bl	cli_command_sysctl_print_usage
.L141:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_free
.L140:
	ldr	r1, .L146
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L142
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	cli_command_sysctl_debug
	b	.L141
.L142:
	ldr	r1, .L146+4
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L143
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	cli_command_sysctl_heap_track
	b	.L141
.L143:
	ldr	r1, .L146+8
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L144
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	cli_command_sysctl_sleep_mode
	b	.L141
.L144:
	ldr	r1, .L146+12
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L145
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	cli_command_sysctl_log_level
	b	.L141
.L147:
	.align	2
.L146:
	.word	.LC94
	.word	.LC95
	.word	.LC96
	.word	.LC97
	.size	cli_command_sysctl, .-cli_command_sysctl
	.section	.rodata.cli_main_commands_init.str1.1,"aMS",%progbits,1
.LC98:
	.ascii	"!\000"
.LC99:
	.ascii	"device_info\000"
.LC100:
	.ascii	"log\000"
.LC101:
	.ascii	"free\000"
.LC102:
	.ascii	"free_blocks\000"
.LC103:
	.ascii	"echo\000"
	.section	.text.cli_main_commands_init,"ax",%progbits
	.align	1
	.global	cli_main_commands_init
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_main_commands_init, %function
cli_main_commands_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r7, .L149
	ldr	r1, .L149+4
	movs	r4, #1
	mov	r5, r0
	movs	r6, #0
	mov	r3, r7
	mov	r2, r4
	str	r4, [sp]
	bl	cli_registry_add_command
	mov	r3, r7
	mov	r2, r4
	mov	r0, r5
	ldr	r1, .L149+8
	str	r6, [sp]
	bl	cli_registry_add_command
	mov	r3, r7
	mov	r2, r4
	mov	r0, r5
	ldr	r1, .L149+12
	str	r4, [sp]
	bl	cli_registry_add_command
	mov	r2, r4
	mov	r0, r5
	ldr	r3, .L149+16
	ldr	r1, .L149+20
	str	r6, [sp]
	bl	cli_registry_add_command
	mov	r2, r4
	mov	r0, r5
	ldr	r3, .L149+24
	ldr	r1, .L149+28
	str	r6, [sp]
	bl	cli_registry_add_command
	mov	r2, r4
	mov	r0, r5
	ldr	r3, .L149+32
	ldr	r1, .L149+36
	str	r6, [sp]
	bl	cli_registry_add_command
	mov	r2, r4
	mov	r0, r5
	ldr	r3, .L149+40
	ldr	r1, .L149+44
	str	r6, [sp]
	bl	cli_registry_add_command
	ldr	r3, .L149+48
	ldr	r1, .L149+52
	str	r6, [sp]
	mov	r2, r4
	mov	r0, r5
	bl	cli_registry_add_command
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L150:
	.align	2
.L149:
	.word	cli_command_info
	.word	.LC98
	.word	.LC52
	.word	.LC99
	.word	cli_command_log
	.word	.LC100
	.word	cli_command_free
	.word	.LC101
	.word	cli_command_free_blocks
	.word	.LC102
	.word	cli_command_echo
	.word	.LC103
	.word	cli_command_sleep
	.word	.LC31
	.size	cli_main_commands_init, .-cli_main_commands_init
	.section	.text.cli_src_ep,"ax",%progbits
	.align	1
	.global	cli_src_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_src_ep, %function
cli_src_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L152
	bx	lr
.L153:
	.align	2
.L152:
	.word	plugin_descriptor_src
	.size	cli_src_ep, .-cli_src_ep
	.section	.text.cli_uptime_ep,"ax",%progbits
	.align	1
	.global	cli_uptime_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_uptime_ep, %function
cli_uptime_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L155
	bx	lr
.L156:
	.align	2
.L155:
	.word	plugin_descriptor_uptime
	.size	cli_uptime_ep, .-cli_uptime_ep
	.section	.text.cli_date_ep,"ax",%progbits
	.align	1
	.global	cli_date_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_date_ep, %function
cli_date_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L158
	bx	lr
.L159:
	.align	2
.L158:
	.word	plugin_descriptor_date
	.size	cli_date_ep, .-cli_date_ep
	.section	.text.cli_sysctl_ep,"ax",%progbits
	.align	1
	.global	cli_sysctl_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_sysctl_ep, %function
cli_sysctl_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L161
	bx	lr
.L162:
	.align	2
.L161:
	.word	plugin_descriptor_sysctl
	.size	cli_sysctl_ep, .-cli_sysctl_ep
	.section	.text.cli_top_ep,"ax",%progbits
	.align	1
	.global	cli_top_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_top_ep, %function
cli_top_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L164
	bx	lr
.L165:
	.align	2
.L164:
	.word	plugin_descriptor_top
	.size	cli_top_ep, .-cli_top_ep
	.section	.text.cli_vibro_ep,"ax",%progbits
	.align	1
	.global	cli_vibro_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vibro_ep, %function
cli_vibro_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L167
	bx	lr
.L168:
	.align	2
.L167:
	.word	plugin_descriptor_vibro
	.size	cli_vibro_ep, .-cli_vibro_ep
	.section	.text.cli_led_ep,"ax",%progbits
	.align	1
	.global	cli_led_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_led_ep, %function
cli_led_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L170
	bx	lr
.L171:
	.align	2
.L170:
	.word	plugin_descriptor_led
	.size	cli_led_ep, .-cli_led_ep
	.section	.text.cli_gpio_ep,"ax",%progbits
	.align	1
	.global	cli_gpio_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_gpio_ep, %function
cli_gpio_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L173
	bx	lr
.L174:
	.align	2
.L173:
	.word	plugin_descriptor_gpio
	.size	cli_gpio_ep, .-cli_gpio_ep
	.section	.text.cli_i2c_ep,"ax",%progbits
	.align	1
	.global	cli_i2c_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_i2c_ep, %function
cli_i2c_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L176
	bx	lr
.L177:
	.align	2
.L176:
	.word	plugin_descriptor_i2c
	.size	cli_i2c_ep, .-cli_i2c_ep
	.section	.text.cli_clear_ep,"ax",%progbits
	.align	1
	.global	cli_clear_ep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_clear_ep, %function
cli_clear_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L179
	bx	lr
.L180:
	.align	2
.L179:
	.word	plugin_descriptor_clear
	.size	cli_clear_ep, .-cli_clear_ep
	.section	.rodata.cli_on_system_start.str1.1,"aMS",%progbits,1
.LC104:
	.ascii	"cli\000"
	.section	.text.cli_on_system_start,"ax",%progbits
	.align	1
	.global	cli_on_system_start
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_on_system_start, %function
cli_on_system_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	cli_registry_alloc
	mov	r4, r0
	bl	cli_main_commands_init
	mov	r1, r4
	ldr	r0, .L182
	pop	{r4, lr}
	b	furi_record_create
.L183:
	.align	2
.L182:
	.word	.LC104
	.size	cli_on_system_start, .-cli_on_system_start
	.section	.rodata.plugin_descriptor_clear,"a"
	.align	2
	.type	plugin_descriptor_clear, %object
	.size	plugin_descriptor_clear, 12
plugin_descriptor_clear:
	.word	.LC104
	.word	1
	.word	cli_clear_desc
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC105:
	.ascii	"clear\000"
	.section	.rodata.cli_clear_desc,"a"
	.align	2
	.type	cli_clear_desc, %object
	.size	cli_clear_desc, 16
cli_clear_desc:
	.word	.LC105
	.word	cli_command_clear
	.byte	1
	.space	3
	.word	768
	.section	.rodata.plugin_descriptor_i2c,"a"
	.align	2
	.type	plugin_descriptor_i2c, %object
	.size	plugin_descriptor_i2c, 12
plugin_descriptor_i2c:
	.word	.LC104
	.word	1
	.word	cli_i2c_desc
	.section	.rodata.str1.1
.LC106:
	.ascii	"i2c\000"
	.section	.rodata.cli_i2c_desc,"a"
	.align	2
	.type	cli_i2c_desc, %object
	.size	cli_i2c_desc, 16
cli_i2c_desc:
	.word	.LC106
	.word	cli_command_i2c
	.byte	0
	.space	3
	.word	1024
	.section	.rodata.plugin_descriptor_gpio,"a"
	.align	2
	.type	plugin_descriptor_gpio, %object
	.size	plugin_descriptor_gpio, 12
plugin_descriptor_gpio:
	.word	.LC104
	.word	1
	.word	cli_gpio_desc
	.section	.rodata.str1.1
.LC107:
	.ascii	"gpio\000"
	.section	.rodata.cli_gpio_desc,"a"
	.align	2
	.type	cli_gpio_desc, %object
	.size	cli_gpio_desc, 16
cli_gpio_desc:
	.word	.LC107
	.word	cli_command_gpio
	.byte	0
	.space	3
	.word	1024
	.section	.rodata.plugin_descriptor_led,"a"
	.align	2
	.type	plugin_descriptor_led, %object
	.size	plugin_descriptor_led, 12
plugin_descriptor_led:
	.word	.LC104
	.word	1
	.word	cli_led_desc
	.section	.rodata.cli_led_desc,"a"
	.align	2
	.type	cli_led_desc, %object
	.size	cli_led_desc, 16
cli_led_desc:
	.word	.LC11
	.word	cli_command_led
	.byte	0
	.space	3
	.word	1024
	.section	.rodata.plugin_descriptor_vibro,"a"
	.align	2
	.type	plugin_descriptor_vibro, %object
	.size	plugin_descriptor_vibro, 12
plugin_descriptor_vibro:
	.word	.LC104
	.word	1
	.word	cli_vibro_desc
	.section	.rodata.cli_vibro_desc,"a"
	.align	2
	.type	cli_vibro_desc, %object
	.size	cli_vibro_desc, 16
cli_vibro_desc:
	.word	.LC58
	.word	cli_command_vibro
	.byte	0
	.space	3
	.word	1024
	.section	.rodata.plugin_descriptor_top,"a"
	.align	2
	.type	plugin_descriptor_top, %object
	.size	plugin_descriptor_top, 12
plugin_descriptor_top:
	.word	.LC104
	.word	1
	.word	cli_top_desc
	.section	.rodata.str1.1
.LC108:
	.ascii	"top\000"
	.section	.rodata.cli_top_desc,"a"
	.align	2
	.type	cli_top_desc, %object
	.size	cli_top_desc, 16
cli_top_desc:
	.word	.LC108
	.word	cli_command_top
	.byte	1
	.space	3
	.word	1024
	.section	.rodata.plugin_descriptor_sysctl,"a"
	.align	2
	.type	plugin_descriptor_sysctl, %object
	.size	plugin_descriptor_sysctl, 12
plugin_descriptor_sysctl:
	.word	.LC104
	.word	1
	.word	cli_sysctl_desc
	.section	.rodata.str1.1
.LC109:
	.ascii	"sysctl\000"
	.section	.rodata.cli_sysctl_desc,"a"
	.align	2
	.type	cli_sysctl_desc, %object
	.size	cli_sysctl_desc, 16
cli_sysctl_desc:
	.word	.LC109
	.word	cli_command_sysctl
	.byte	0
	.space	3
	.word	1024
	.section	.rodata.plugin_descriptor_date,"a"
	.align	2
	.type	plugin_descriptor_date, %object
	.size	plugin_descriptor_date, 12
plugin_descriptor_date:
	.word	.LC104
	.word	1
	.word	cli_date_desc
	.section	.rodata.str1.1
.LC110:
	.ascii	"date\000"
	.section	.rodata.cli_date_desc,"a"
	.align	2
	.type	cli_date_desc, %object
	.size	cli_date_desc, 16
cli_date_desc:
	.word	.LC110
	.word	cli_command_date
	.byte	1
	.space	3
	.word	2048
	.section	.rodata.plugin_descriptor_uptime,"a"
	.align	2
	.type	plugin_descriptor_uptime, %object
	.size	plugin_descriptor_uptime, 12
plugin_descriptor_uptime:
	.word	.LC104
	.word	1
	.word	cli_uptime_desc
	.section	.rodata.str1.1
.LC111:
	.ascii	"uptime\000"
	.section	.rodata.cli_uptime_desc,"a"
	.align	2
	.type	cli_uptime_desc, %object
	.size	cli_uptime_desc, 16
cli_uptime_desc:
	.word	.LC111
	.word	cli_command_uptime
	.byte	0
	.space	3
	.word	768
	.section	.rodata.plugin_descriptor_src,"a"
	.align	2
	.type	plugin_descriptor_src, %object
	.size	plugin_descriptor_src, 12
plugin_descriptor_src:
	.word	.LC104
	.word	1
	.word	cli_src_desc
	.section	.rodata.str1.1
.LC112:
	.ascii	"src\000"
	.section	.rodata.cli_src_desc,"a"
	.align	2
	.type	cli_src_desc, %object
	.size	cli_src_desc, 16
cli_src_desc:
	.word	.LC112
	.word	cli_command_src
	.byte	1
	.space	3
	.word	768
