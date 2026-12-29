@ Main firmware build of targets/f7/furi_hal/furi_hal_spi_config.c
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
	.file	"furi_hal_spi_config.c"
	.text
	.section	.text.furi_hal_spi_bus_r_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_r_event_callback, %function
furi_hal_spi_bus_r_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cmp	r1, #5
	bhi	.L1
	tbb	[pc, r1]
.L4:
	.byte	(.L9-.L4)/2
	.byte	(.L8-.L4)/2
	.byte	(.L7-.L4)/2
	.byte	(.L6-.L4)/2
	.byte	(.L5-.L4)/2
	.byte	(.L3-.L4)/2
	.p2align 1
.L9:
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r3, .L19
	str	r0, [r3]
	movs	r3, #0
	str	r3, [r4, #8]
.L1:
	pop	{r4, pc}
.L8:
	ldr	r3, .L19
	pop	{r4, lr}
	ldr	r0, [r3]
	b	furi_mutex_free
.L7:
	ldr	r3, .L19
	mov	r1, #-1
	ldr	r0, [r3]
	bl	furi_mutex_acquire
.L18:
	cmp	r0, #0
	beq	.L1
	mov	ip, #2
	.syntax unified
	sukima47:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldr	r3, .L19
	ldr	r0, [r3]
	bl	furi_mutex_release
	b	.L18
.L5:
	pop	{r4, lr}
	movs	r0, #37
	b	furi_hal_bus_enable
.L3:
	pop	{r4, lr}
	movs	r0, #37
	b	furi_hal_bus_disable
.L20:
	.align	2
.L19:
	.word	furi_hal_spi_bus_r_mutex
	.size	furi_hal_spi_bus_r_event_callback, .-furi_hal_spi_bus_r_event_callback
	.section	.text.furi_hal_spi_bus_d_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_d_event_callback, %function
furi_hal_spi_bus_d_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cmp	r1, #5
	bhi	.L21
	tbb	[pc, r1]
.L24:
	.byte	(.L29-.L24)/2
	.byte	(.L28-.L24)/2
	.byte	(.L27-.L24)/2
	.byte	(.L26-.L24)/2
	.byte	(.L25-.L24)/2
	.byte	(.L23-.L24)/2
	.p2align 1
.L29:
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r3, .L39
	str	r0, [r3]
	movs	r3, #0
	str	r3, [r4, #8]
.L21:
	pop	{r4, pc}
.L28:
	ldr	r3, .L39
	pop	{r4, lr}
	ldr	r0, [r3]
	b	furi_mutex_free
.L27:
	ldr	r3, .L39
	mov	r1, #-1
	ldr	r0, [r3]
	bl	furi_mutex_acquire
.L38:
	cmp	r0, #0
	beq	.L21
	mov	ip, #2
	.syntax unified
	sukima124:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldr	r3, .L39
	ldr	r0, [r3]
	bl	furi_mutex_release
	b	.L38
.L25:
	pop	{r4, lr}
	movs	r0, #26
	b	furi_hal_bus_enable
.L23:
	pop	{r4, lr}
	movs	r0, #26
	b	furi_hal_bus_disable
.L40:
	.align	2
.L39:
	.word	furi_hal_spi_bus_d_mutex
	.size	furi_hal_spi_bus_d_event_callback, .-furi_hal_spi_bus_d_event_callback
	.section	.text.furi_hal_spi_bus_d_handle_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_d_handle_event_callback, %function
furi_hal_spi_bus_d_handle_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cmp	r1, #3
	bhi	.L41
	tbb	[pc, r1]
.L44:
	.byte	(.L47-.L44)/2
	.byte	(.L46-.L44)/2
	.byte	(.L45-.L44)/2
	.byte	(.L43-.L44)/2
	.p2align 1
.L47:
	ldr	r0, [r0, #20]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r2, #1
	mov	r1, r2
	movs	r5, #5
	movs	r3, #3
	bl	furi_hal_gpio_init
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #8]
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #12]
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	str	r5, [sp]
	movs	r3, #3
	ldr	r0, [r4, #16]
	movs	r2, #0
	mov	r1, r3
	bl	furi_hal_gpio_init_ex
.L41:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L46:
	ldr	r0, [r0, #20]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r1, #5
	movs	r3, #0
	movs	r2, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_gpio_init
.L45:
	ldr	r3, [r0]
	mov	r1, r2
	ldr	r0, [r3]
	bl	LL_SPI_Init
	ldr	r3, [r4]
	ldr	r3, [r3]
	ldr	r2, [r3, #4]
	orr	r2, r2, #4096
	str	r2, [r3, #4]
	ldr	r2, [r3]
	orr	r2, r2, #64
	str	r2, [r3]
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	b	.L41
.L43:
	ldr	r3, [r0, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	ldr	r3, [r0]
	ldr	r2, [r3]
	ldr	r3, [r2]
	bic	r3, r3, #64
	str	r3, [r2]
	b	.L41
	.size	furi_hal_spi_bus_d_handle_event_callback, .-furi_hal_spi_bus_d_handle_event_callback
	.section	.text.furi_hal_spi_bus_handle_display_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_handle_display_event_callback, %function
furi_hal_spi_bus_handle_display_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L50
	b	furi_hal_spi_bus_d_handle_event_callback
.L51:
	.align	2
.L50:
	.word	furi_hal_spi_preset_1edge_low_4m
	.size	furi_hal_spi_bus_handle_display_event_callback, .-furi_hal_spi_bus_handle_display_event_callback
	.section	.text.furi_hal_spi_bus_handle_sd_fast_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_handle_sd_fast_event_callback, %function
furi_hal_spi_bus_handle_sd_fast_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L53
	b	furi_hal_spi_bus_d_handle_event_callback
.L54:
	.align	2
.L53:
	.word	furi_hal_spi_preset_1edge_low_16m
	.size	furi_hal_spi_bus_handle_sd_fast_event_callback, .-furi_hal_spi_bus_handle_sd_fast_event_callback
	.section	.text.furi_hal_spi_bus_handle_sd_slow_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_handle_sd_slow_event_callback, %function
furi_hal_spi_bus_handle_sd_slow_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L56
	b	furi_hal_spi_bus_d_handle_event_callback
.L57:
	.align	2
.L56:
	.word	furi_hal_spi_preset_1edge_low_2m
	.size	furi_hal_spi_bus_handle_sd_slow_event_callback, .-furi_hal_spi_bus_handle_sd_slow_event_callback
	.section	.text.furi_hal_spi_bus_handle_subghz_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_handle_subghz_event_callback, %function
furi_hal_spi_bus_handle_subghz_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cmp	r1, #3
	bhi	.L58
	tbb	[pc, r1]
.L61:
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.p2align 1
.L64:
	ldr	r0, [r0, #20]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r1, #1
	movs	r3, #3
	movs	r2, #0
.L66:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_gpio_init
.L63:
	ldr	r0, [r0, #20]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	b	.L66
.L62:
	ldr	r3, [r0]
	ldr	r1, .L67
	ldr	r0, [r3]
	bl	LL_SPI_Init
	ldr	r3, [r4]
	ldr	r3, [r3]
	ldr	r2, [r3, #4]
	orr	r2, r2, #4096
	str	r2, [r3, #4]
	ldr	r2, [r3]
	movs	r5, #5
	orr	r2, r2, #64
	str	r2, [r3]
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #8]
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #12]
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	str	r5, [sp]
	movs	r2, #0
	mov	r1, r3
	ldr	r0, [r4, #16]
	bl	furi_hal_gpio_init_ex
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
.L58:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L60:
	ldr	r3, [r0, #20]
	ldr	r0, [r0, #8]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, [r4, #12]
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, [r4, #16]
	movs	r1, #5
	bl	furi_hal_gpio_init
	ldr	r3, [r4]
	ldr	r2, [r3]
	ldr	r3, [r2]
	bic	r3, r3, #64
	str	r3, [r2]
	b	.L58
.L68:
	.align	2
.L67:
	.word	furi_hal_spi_preset_1edge_low_8m
	.size	furi_hal_spi_bus_handle_subghz_event_callback, .-furi_hal_spi_bus_handle_subghz_event_callback
	.section	.text.furi_hal_spi_bus_handle_external_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_handle_external_event_callback, %function
furi_hal_spi_bus_handle_external_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cmp	r1, #3
	bhi	.L69
	tbb	[pc, r1]
.L72:
	.byte	(.L75-.L72)/2
	.byte	(.L74-.L72)/2
	.byte	(.L73-.L72)/2
	.byte	(.L71-.L72)/2
	.p2align 1
.L75:
	ldr	r0, [r0, #20]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r2, #1
	movs	r3, #3
	mov	r1, r2
.L77:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_gpio_init
.L74:
	ldr	r0, [r0, #20]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	b	.L77
.L73:
	ldr	r3, [r0]
	ldr	r1, .L78
	ldr	r0, [r3]
	bl	LL_SPI_Init
	ldr	r3, [r4]
	ldr	r3, [r3]
	ldr	r2, [r3, #4]
	orr	r2, r2, #4096
	str	r2, [r3, #4]
	ldr	r2, [r3]
	movs	r5, #5
	orr	r2, r2, #64
	str	r2, [r3]
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #8]
	movs	r2, #2
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #12]
	movs	r2, #2
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	str	r5, [sp]
	movs	r2, #2
	mov	r1, r3
	ldr	r0, [r4, #16]
	bl	furi_hal_gpio_init_ex
	ldr	r3, [r4, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
.L69:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L71:
	ldr	r3, [r0, #20]
	ldr	r0, [r0, #8]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, [r4, #12]
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, [r4, #16]
	movs	r1, #5
	bl	furi_hal_gpio_init
	ldr	r3, [r4]
	ldr	r2, [r3]
	ldr	r3, [r2]
	bic	r3, r3, #64
	str	r3, [r2]
	b	.L69
.L79:
	.align	2
.L78:
	.word	furi_hal_spi_preset_1edge_low_2m
	.size	furi_hal_spi_bus_handle_external_event_callback, .-furi_hal_spi_bus_handle_external_event_callback
	.section	.text.furi_hal_spi_bus_handle_nfc_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_handle_nfc_event_callback, %function
furi_hal_spi_bus_handle_nfc_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cmp	r1, #3
	bhi	.L80
	tbb	[pc, r1]
.L83:
	.byte	(.L86-.L83)/2
	.byte	(.L85-.L83)/2
	.byte	(.L84-.L83)/2
	.byte	(.L82-.L83)/2
	.p2align 1
.L86:
	movs	r5, #5
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r0, #8]
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #12]
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	str	r5, [sp]
	ldr	r0, [r4, #16]
	movs	r2, #0
	mov	r1, r3
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r4, #20]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #24]
.L88:
	movs	r3, #3
	movs	r2, #0
	movs	r1, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_gpio_init
.L85:
	movs	r3, #0
	mov	r1, r3
	ldr	r0, [r0, #16]
	movs	r2, #1
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r1, r3
	ldr	r0, [r4, #8]
	movs	r2, #1
	bl	furi_hal_gpio_init
	movs	r3, #0
	ldr	r0, [r4, #20]
	movs	r2, #1
	mov	r1, r3
	bl	furi_hal_gpio_init
	ldr	r0, [r4, #12]
	ldrh	r3, [r0, #4]
	ldr	r2, [r0]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	b	.L88
.L84:
	ldr	r3, [r0]
	ldr	r1, .L89
	ldr	r0, [r3]
	bl	LL_SPI_Init
	ldr	r3, [r4]
	ldr	r3, [r3]
	ldr	r2, [r3, #4]
	orr	r2, r2, #4096
	str	r2, [r3, #4]
	ldr	r2, [r3]
	movs	r5, #5
	orr	r2, r2, #64
	str	r2, [r3]
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #8]
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	str	r5, [sp]
	mov	r1, r3
	ldr	r0, [r4, #12]
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	str	r5, [sp]
	movs	r3, #3
	ldr	r0, [r4, #16]
	movs	r2, #0
	mov	r1, r3
	bl	furi_hal_gpio_init_ex
.L80:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L82:
	movs	r3, #0
	mov	r2, r3
	ldr	r0, [r0, #8]
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, [r4, #12]
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, [r4, #16]
	movs	r1, #5
	bl	furi_hal_gpio_init
	ldr	r3, [r4]
	ldr	r2, [r3]
	ldr	r3, [r2]
	bic	r3, r3, #64
	str	r3, [r2]
	b	.L80
.L90:
	.align	2
.L89:
	.word	furi_hal_spi_preset_2edge_low_8m
	.size	furi_hal_spi_bus_handle_nfc_event_callback, .-furi_hal_spi_bus_handle_nfc_event_callback
	.section	.text.furi_hal_spi_config_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_spi_config_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_config_init_early, %function
furi_hal_spi_config_init_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L92
	bl	furi_hal_spi_bus_init
	pop	{r3, lr}
	ldr	r0, .L92+4
	b	furi_hal_spi_bus_handle_init
.L93:
	.align	2
.L92:
	.word	furi_hal_spi_bus_d
	.word	furi_hal_spi_bus_handle_display
	.size	furi_hal_spi_config_init_early, .-furi_hal_spi_config_init_early
	.section	.text.furi_hal_spi_config_deinit_early,"ax",%progbits
	.align	1
	.global	furi_hal_spi_config_deinit_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_config_deinit_early, %function
furi_hal_spi_config_deinit_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L95
	bl	furi_hal_spi_bus_handle_deinit
	pop	{r3, lr}
	ldr	r0, .L95+4
	b	furi_hal_spi_bus_deinit
.L96:
	.align	2
.L95:
	.word	furi_hal_spi_bus_handle_display
	.word	furi_hal_spi_bus_d
	.size	furi_hal_spi_config_deinit_early, .-furi_hal_spi_config_deinit_early
	.section	.rodata.furi_hal_spi_config_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalSpiConfig\000"
	.section	.text.furi_hal_spi_config_init,"ax",%progbits
	.align	1
	.global	furi_hal_spi_config_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_config_init, %function
furi_hal_spi_config_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L98
	bl	furi_hal_spi_bus_init
	ldr	r0, .L98+4
	bl	furi_hal_spi_bus_handle_init
	ldr	r0, .L98+8
	bl	furi_hal_spi_bus_handle_init
	ldr	r0, .L98+12
	bl	furi_hal_spi_bus_handle_init
	ldr	r0, .L98+16
	bl	furi_hal_spi_bus_handle_init
	pop	{r3, lr}
	ldr	r2, .L98+20
	ldr	r1, .L98+24
	movs	r0, #4
	b	furi_log_print_format
.L99:
	.align	2
.L98:
	.word	furi_hal_spi_bus_r
	.word	furi_hal_spi_bus_handle_subghz
	.word	furi_hal_spi_bus_handle_nfc
	.word	furi_hal_spi_bus_handle_sd_fast
	.word	furi_hal_spi_bus_handle_sd_slow
	.word	.LC0
	.word	.LC1
	.size	furi_hal_spi_config_init, .-furi_hal_spi_config_init
	.global	furi_hal_spi_bus_handle_sd_slow
	.section	.rodata.furi_hal_spi_bus_handle_sd_slow,"a"
	.align	2
	.type	furi_hal_spi_bus_handle_sd_slow, %object
	.size	furi_hal_spi_bus_handle_sd_slow, 24
furi_hal_spi_bus_handle_sd_slow:
	.word	furi_hal_spi_bus_d
	.word	furi_hal_spi_bus_handle_sd_slow_event_callback
	.word	gpio_spi_d_miso
	.word	gpio_spi_d_mosi
	.word	gpio_spi_d_sck
	.word	gpio_sdcard_cs
	.global	furi_hal_spi_bus_handle_sd_fast
	.section	.rodata.furi_hal_spi_bus_handle_sd_fast,"a"
	.align	2
	.type	furi_hal_spi_bus_handle_sd_fast, %object
	.size	furi_hal_spi_bus_handle_sd_fast, 24
furi_hal_spi_bus_handle_sd_fast:
	.word	furi_hal_spi_bus_d
	.word	furi_hal_spi_bus_handle_sd_fast_event_callback
	.word	gpio_spi_d_miso
	.word	gpio_spi_d_mosi
	.word	gpio_spi_d_sck
	.word	gpio_sdcard_cs
	.global	furi_hal_spi_bus_handle_display
	.section	.rodata.furi_hal_spi_bus_handle_display,"a"
	.align	2
	.type	furi_hal_spi_bus_handle_display, %object
	.size	furi_hal_spi_bus_handle_display, 24
furi_hal_spi_bus_handle_display:
	.word	furi_hal_spi_bus_d
	.word	furi_hal_spi_bus_handle_display_event_callback
	.word	gpio_spi_d_miso
	.word	gpio_spi_d_mosi
	.word	gpio_spi_d_sck
	.word	gpio_display_cs
	.global	furi_hal_spi_bus_handle_external_extra
	.section	.rodata.furi_hal_spi_bus_handle_external_extra,"a"
	.align	2
	.type	furi_hal_spi_bus_handle_external_extra, %object
	.size	furi_hal_spi_bus_handle_external_extra, 24
furi_hal_spi_bus_handle_external_extra:
	.word	furi_hal_spi_bus_r
	.word	furi_hal_spi_bus_handle_external_event_callback
	.word	gpio_ext_pa6
	.word	gpio_ext_pa7
	.word	gpio_ext_pb3
	.word	gpio_ext_pc3
	.global	furi_hal_spi_bus_handle_external
	.section	.rodata.furi_hal_spi_bus_handle_external,"a"
	.align	2
	.type	furi_hal_spi_bus_handle_external, %object
	.size	furi_hal_spi_bus_handle_external, 24
furi_hal_spi_bus_handle_external:
	.word	furi_hal_spi_bus_r
	.word	furi_hal_spi_bus_handle_external_event_callback
	.word	gpio_ext_pa6
	.word	gpio_ext_pa7
	.word	gpio_ext_pb3
	.word	gpio_ext_pa4
	.global	furi_hal_spi_bus_handle_nfc
	.section	.rodata.furi_hal_spi_bus_handle_nfc,"a"
	.align	2
	.type	furi_hal_spi_bus_handle_nfc, %object
	.size	furi_hal_spi_bus_handle_nfc, 24
furi_hal_spi_bus_handle_nfc:
	.word	furi_hal_spi_bus_r
	.word	furi_hal_spi_bus_handle_nfc_event_callback
	.word	gpio_spi_r_miso
	.word	gpio_spi_r_mosi
	.word	gpio_spi_r_sck
	.word	gpio_nfc_cs
	.global	furi_hal_spi_bus_handle_subghz
	.section	.rodata.furi_hal_spi_bus_handle_subghz,"a"
	.align	2
	.type	furi_hal_spi_bus_handle_subghz, %object
	.size	furi_hal_spi_bus_handle_subghz, 24
furi_hal_spi_bus_handle_subghz:
	.word	furi_hal_spi_bus_r
	.word	furi_hal_spi_bus_handle_subghz_event_callback
	.word	gpio_spi_r_miso
	.word	gpio_spi_r_mosi
	.word	gpio_spi_r_sck
	.word	gpio_subghz_cs
	.global	furi_hal_spi_bus_d
	.section	.data.furi_hal_spi_bus_d,"aw"
	.align	2
	.type	furi_hal_spi_bus_d, %object
	.size	furi_hal_spi_bus_d, 12
furi_hal_spi_bus_d:
	.word	1073756160
	.word	furi_hal_spi_bus_d_event_callback
	.space	4
	.global	furi_hal_spi_bus_d_mutex
	.section	.bss.furi_hal_spi_bus_d_mutex,"aw",%nobits
	.align	2
	.type	furi_hal_spi_bus_d_mutex, %object
	.size	furi_hal_spi_bus_d_mutex, 4
furi_hal_spi_bus_d_mutex:
	.space	4
	.global	furi_hal_spi_bus_r
	.section	.data.furi_hal_spi_bus_r,"aw"
	.align	2
	.type	furi_hal_spi_bus_r, %object
	.size	furi_hal_spi_bus_r, 12
furi_hal_spi_bus_r:
	.word	1073819648
	.word	furi_hal_spi_bus_r_event_callback
	.space	4
	.global	furi_hal_spi_bus_r_mutex
	.section	.bss.furi_hal_spi_bus_r_mutex,"aw",%nobits
	.align	2
	.type	furi_hal_spi_bus_r_mutex, %object
	.size	furi_hal_spi_bus_r_mutex, 4
furi_hal_spi_bus_r_mutex:
	.space	4
	.global	furi_hal_spi_preset_1edge_low_2m
	.section	.rodata.furi_hal_spi_preset_1edge_low_2m,"a"
	.align	2
	.type	furi_hal_spi_preset_1edge_low_2m, %object
	.size	furi_hal_spi_preset_1edge_low_2m, 40
furi_hal_spi_preset_1edge_low_2m:
	.word	0
	.word	260
	.word	1792
	.word	0
	.word	0
	.word	512
	.word	32
	.word	0
	.word	0
	.word	7
	.global	furi_hal_spi_preset_1edge_low_16m
	.section	.rodata.furi_hal_spi_preset_1edge_low_16m,"a"
	.align	2
	.type	furi_hal_spi_preset_1edge_low_16m, %object
	.size	furi_hal_spi_preset_1edge_low_16m, 40
furi_hal_spi_preset_1edge_low_16m:
	.word	0
	.word	260
	.word	1792
	.word	0
	.word	0
	.word	512
	.word	0
	.word	0
	.word	0
	.word	7
	.global	furi_hal_spi_preset_1edge_low_4m
	.section	.rodata.furi_hal_spi_preset_1edge_low_4m,"a"
	.align	2
	.type	furi_hal_spi_preset_1edge_low_4m, %object
	.size	furi_hal_spi_preset_1edge_low_4m, 40
furi_hal_spi_preset_1edge_low_4m:
	.word	0
	.word	260
	.word	1792
	.word	0
	.word	0
	.word	512
	.word	24
	.word	0
	.word	0
	.word	7
	.global	furi_hal_spi_preset_1edge_low_8m
	.section	.rodata.furi_hal_spi_preset_1edge_low_8m,"a"
	.align	2
	.type	furi_hal_spi_preset_1edge_low_8m, %object
	.size	furi_hal_spi_preset_1edge_low_8m, 40
furi_hal_spi_preset_1edge_low_8m:
	.word	0
	.word	260
	.word	1792
	.word	0
	.word	0
	.word	512
	.word	16
	.word	0
	.word	0
	.word	7
	.global	furi_hal_spi_preset_2edge_low_8m
	.section	.rodata.furi_hal_spi_preset_2edge_low_8m,"a"
	.align	2
	.type	furi_hal_spi_preset_2edge_low_8m, %object
	.size	furi_hal_spi_preset_2edge_low_8m, 40
furi_hal_spi_preset_2edge_low_8m:
	.word	0
	.word	260
	.word	1792
	.word	0
	.word	1
	.word	512
	.word	16
	.word	0
	.word	0
	.word	7
