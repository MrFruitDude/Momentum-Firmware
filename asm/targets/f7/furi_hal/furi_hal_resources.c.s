@ Main firmware build of targets/f7/furi_hal/furi_hal_resources.c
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
	.file	"furi_hal_resources.c"
	.text
	.section	.text.__NVIC_GetPriorityGrouping,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	__NVIC_GetPriorityGrouping, %function
__NVIC_GetPriorityGrouping:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	ldr	r0, [r3, #12]
	ubfx	r0, r0, #8, #3
	bx	lr
.L3:
	.align	2
.L2:
	.word	-536810240
	.size	__NVIC_GetPriorityGrouping, .-__NVIC_GetPriorityGrouping
	.section	.text.furi_hal_resources_init_input_pins,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_resources_init_input_pins, %function
furi_hal_resources_init_input_pins:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L7
	mov	r6, r0
	movs	r4, #0
.L5:
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	ldr	r0, [r5], #12
	rsb	r2, r2, #2
	movs	r3, #0
	uxtb	r2, r2
	mov	r1, r6
	adds	r4, r4, #1
	bl	furi_hal_gpio_init
	cmp	r4, #6
	bne	.L5
	pop	{r4, r5, r6, pc}
.L8:
	.align	2
.L7:
	.word	input_pins
	.size	furi_hal_resources_init_input_pins, .-furi_hal_resources_init_input_pins
	.section	.text.NVIC_EncodePriority.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	NVIC_EncodePriority.constprop.0, %function
NVIC_EncodePriority.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	and	r0, r0, #7
	rsb	r2, r0, #7
	adds	r3, r0, #4
	cmp	r2, #4
	it	cs
	movcs	r2, #4
	cmp	r3, #6
	mov	r3, #-1
	lsl	r3, r3, r2
	mvn	r3, r3
	ite	hi
	subhi	r0, r0, #3
	movls	r0, #0
	and	r3, r3, #5
	lsl	r0, r3, r0
	bx	lr
	.size	NVIC_EncodePriority.constprop.0, .-NVIC_EncodePriority.constprop.0
	.section	.text.furi_hal_resources_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_resources_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_resources_init_early, %function
furi_hal_resources_init_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r0, #7
	bl	furi_hal_bus_enable
	movs	r0, #8
	bl	furi_hal_bus_enable
	movs	r0, #9
	bl	furi_hal_bus_enable
	movs	r0, #10
	bl	furi_hal_bus_enable
	movs	r0, #11
	bl	furi_hal_bus_enable
	movs	r0, #12
	bl	furi_hal_bus_enable
	movs	r0, #0
	bl	furi_hal_resources_init_input_pins
	ldr	r2, .L16
	ldr	r6, .L16+4
	ldr	r3, [r2, #8]
	ldr	r0, .L16+8
	mov	r4, #1476395008
	orr	r3, r3, #1024
	str	r3, [r2, #8]
	ldr	r3, [r4, #1060]
	orr	r3, r3, #256
	str	r3, [r4, #1060]
	ldr	r3, [r4, #1068]
	orr	r3, r3, #256
	str	r3, [r4, #1068]
	ldr	r3, [r4, #1068]
	mov	r5, #1207959552
	orr	r3, r3, #512
	str	r3, [r4, #1068]
	movs	r3, #8
	str	r3, [r5, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #2
	bl	furi_hal_gpio_init
	mov	r3, #65536
	str	r3, [r6, #24]
	ldr	r0, .L16+12
	movs	r1, #1
	bl	furi_hal_gpio_init_simple
	ldr	r3, [r4, #1064]
	ldr	r0, .L16+16
	orr	r3, r3, #1
	str	r3, [r4, #1064]
	mov	r3, #131072
	str	r3, [r6, #24]
	movs	r1, #1
	bl	furi_hal_gpio_init_simple
	ldr	r3, [r4, #1068]
	ldr	r0, .L16+20
	orr	r3, r3, #2
	mov	r8, #2048
	mov	r7, #4096
	str	r3, [r4, #1068]
	movs	r1, #2
	str	r8, [r5, #24]
	str	r7, [r5, #24]
	bl	furi_hal_gpio_init_simple
	mov	r4, #268435456
	movs	r1, #2
	ldr	r0, .L16+24
	mov	r6, #134217728
	bl	furi_hal_gpio_init_simple
	str	r6, [r5, #24]
	movs	r0, #5
	str	r4, [r5, #24]
	bl	furi_delay_us
	str	r8, [r5, #24]
	ldr	r0, .L16+20
	str	r7, [r5, #24]
	movs	r1, #5
	bl	furi_hal_gpio_init_simple
	ldr	r0, .L16+24
	movs	r1, #5
	bl	furi_hal_gpio_init_simple
	str	r6, [r5, #24]
	str	r4, [r5, #24]
	ldr	r4, .L16+28
	movs	r5, #15
.L14:
	ldrb	r3, [r4, #11]	@ zero_extendqisi2
	cbnz	r3, .L13
	ldr	r0, [r4]
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
.L13:
	subs	r5, r5, #1
	add	r4, r4, #12
	bne	.L14
	pop	{r4, r5, r6, r7, r8, pc}
.L17:
	.align	2
.L16:
	.word	1476396032
	.word	1207960576
	.word	gpio_periph_power
	.word	gpio_display_rst_n
	.word	gpio_display_di
	.word	gpio_usb_dm
	.word	gpio_usb_dp
	.word	gpio_pins
	.size	furi_hal_resources_init_early, .-furi_hal_resources_init_early
	.section	.text.furi_hal_resources_deinit_early,"ax",%progbits
	.align	1
	.global	furi_hal_resources_deinit_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_resources_deinit_early, %function
furi_hal_resources_deinit_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #5
	bl	furi_hal_resources_init_input_pins
	movs	r0, #7
	bl	furi_hal_bus_disable
	movs	r0, #8
	bl	furi_hal_bus_disable
	movs	r0, #9
	bl	furi_hal_bus_disable
	movs	r0, #10
	bl	furi_hal_bus_disable
	movs	r0, #11
	bl	furi_hal_bus_disable
	pop	{r3, lr}
	movs	r0, #12
	b	furi_hal_bus_disable
	.size	furi_hal_resources_deinit_early, .-furi_hal_resources_deinit_early
	.section	.rodata.furi_hal_resources_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalResources\000"
	.section	.text.furi_hal_resources_init,"ax",%progbits
	.align	1
	.global	furi_hal_resources_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_resources_init, %function
furi_hal_resources_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	furi_hal_resources_init_input_pins
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	ldr	r0, .L20
	bl	furi_hal_gpio_init
	ldr	r3, .L20+4
	ldr	r0, .L20+8
	mov	r2, #67108864
	str	r2, [r3, #24]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, .L20+12
	movs	r1, #6
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, .L20+16
	movs	r1, #1
	bl	furi_hal_gpio_init
	bl	__NVIC_GetPriorityGrouping
	bl	NVIC_EncodePriority.constprop.0
	ldr	r1, .L20+20
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #774]
	movs	r3, #64
	str	r3, [r1]
	bl	__NVIC_GetPriorityGrouping
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #775]
	movs	r3, #128
	str	r3, [r1]
	bl	__NVIC_GetPriorityGrouping
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #776]
	mov	r4, #256
	str	r4, [r1]
	bl	__NVIC_GetPriorityGrouping
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #777]
	mov	r3, #512
	str	r3, [r1]
	bl	__NVIC_GetPriorityGrouping
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #778]
	mov	r3, #1024
	str	r3, [r1]
	bl	__NVIC_GetPriorityGrouping
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #791]
	mov	r3, #8388608
	str	r3, [r1]
	bl	__NVIC_GetPriorityGrouping
	bl	NVIC_EncodePriority.constprop.0
	lsls	r0, r0, #4
	uxtb	r0, r0
	strb	r0, [r1, #808]
	str	r4, [r1, #4]
	ldr	r2, .L20+24
	ldr	r1, .L20+28
	pop	{r4, lr}
	movs	r0, #4
	b	furi_log_print_format
.L21:
	.align	2
.L20:
	.word	gpio_sdcard_cd
	.word	1207961600
	.word	gpio_ibutton
	.word	gpio_nfc_irq_rfid_pull
	.word	gpio_rf_sw_0
	.word	-536813312
	.word	.LC0
	.word	.LC1
	.size	furi_hal_resources_init, .-furi_hal_resources_init
	.section	.text.furi_hal_resources_get_ext_pin_number,"ax",%progbits
	.align	1
	.global	furi_hal_resources_get_ext_pin_number
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_resources_get_ext_pin_number, %function
furi_hal_resources_get_ext_pin_number:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L27
	push	{r4, r5, lr}
	movs	r3, #0
	movs	r4, #12
.L25:
	mul	r1, r4, r3
	adds	r5, r1, r2
	ldr	r1, [r2, r1]
	cmp	r1, r0
	bne	.L23
	ldrb	r0, [r5, #10]	@ zero_extendqisi2
.L22:
	pop	{r4, r5, pc}
.L23:
	adds	r3, r3, #1
	cmp	r3, #15
	bne	.L25
	mov	r0, #-1
	b	.L22
.L28:
	.align	2
.L27:
	.word	gpio_pins
	.size	furi_hal_resources_get_ext_pin_number, .-furi_hal_resources_get_ext_pin_number
	.section	.text.furi_hal_resources_pin_by_name,"ax",%progbits
	.align	1
	.global	furi_hal_resources_pin_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_resources_pin_by_name, %function
furi_hal_resources_pin_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r6, .L34
	mov	r7, r0
	movs	r5, #0
	mov	r4, r6
.L31:
	ldr	r1, [r6, #4]
	mov	r0, r7
	bl	strcasecmp
	cbz	r0, .L30
	adds	r5, r5, #1
	cmp	r5, #15
	add	r6, r6, #12
	bne	.L31
	movs	r0, #0
.L29:
	pop	{r3, r4, r5, r6, r7, pc}
.L30:
	movs	r3, #12
	mla	r0, r3, r5, r4
	b	.L29
.L35:
	.align	2
.L34:
	.word	gpio_pins
	.size	furi_hal_resources_pin_by_name, .-furi_hal_resources_pin_by_name
	.section	.text.furi_hal_resources_pin_by_number,"ax",%progbits
	.align	1
	.global	furi_hal_resources_pin_by_number
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_resources_pin_by_number, %function
furi_hal_resources_pin_by_number:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r1, .L41
	movs	r2, #0
	mov	r3, r1
.L38:
	ldrb	r4, [r1, #10]	@ zero_extendqisi2
	cmp	r4, r0
	beq	.L37
	adds	r2, r2, #1
	cmp	r2, #15
	add	r1, r1, #12
	bne	.L38
	movs	r0, #0
.L36:
	pop	{r4, pc}
.L37:
	movs	r1, #12
	mla	r0, r1, r2, r3
	b	.L36
.L42:
	.align	2
.L41:
	.word	gpio_pins
	.size	furi_hal_resources_pin_by_number, .-furi_hal_resources_pin_by_number
	.global	input_pins_count
	.section	.rodata.input_pins_count,"a"
	.align	2
	.type	input_pins_count, %object
	.size	input_pins_count, 4
input_pins_count:
	.word	6
	.global	input_pins
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Up\000"
.LC3:
	.ascii	"Down\000"
.LC4:
	.ascii	"Right\000"
.LC5:
	.ascii	"Left\000"
.LC6:
	.ascii	"OK\000"
.LC7:
	.ascii	"Back\000"
	.section	.rodata.input_pins,"a"
	.align	2
	.type	input_pins, %object
	.size	input_pins, 72
input_pins:
	.word	gpio_button_up
	.byte	0
	.byte	1
	.space	2
	.word	.LC2
	.word	gpio_button_down
	.byte	1
	.byte	1
	.space	2
	.word	.LC3
	.word	gpio_button_right
	.byte	2
	.byte	1
	.space	2
	.word	.LC4
	.word	gpio_button_left
	.byte	3
	.byte	1
	.space	2
	.word	.LC5
	.word	gpio_button_ok
	.byte	4
	.byte	0
	.space	2
	.word	.LC6
	.word	gpio_button_back
	.byte	5
	.byte	1
	.space	2
	.word	.LC7
	.global	gpio_pins_count
	.section	.rodata.gpio_pins_count,"a"
	.align	2
	.type	gpio_pins_count, %object
	.size	gpio_pins_count, 4
gpio_pins_count:
	.word	15
	.global	gpio_pins
	.section	.rodata.str1.1
.LC8:
	.ascii	"PA7\000"
.LC9:
	.ascii	"PA6\000"
.LC10:
	.ascii	"PA4\000"
.LC11:
	.ascii	"PB3\000"
.LC12:
	.ascii	"PB2\000"
.LC13:
	.ascii	"PC3\000"
.LC14:
	.ascii	"PA14\000"
.LC15:
	.ascii	"PA13\000"
.LC16:
	.ascii	"PB6\000"
.LC17:
	.ascii	"PB7\000"
.LC18:
	.ascii	"PC1\000"
.LC19:
	.ascii	"PC0\000"
.LC20:
	.ascii	"PB14\000"
.LC21:
	.ascii	"PB8\000"
.LC22:
	.ascii	"PB9\000"
	.section	.rodata.gpio_pins,"a"
	.align	2
	.type	gpio_pins, %object
	.size	gpio_pins, 180
gpio_pins:
	.word	gpio_ext_pa7
	.word	.LC8
	.byte	12
	.byte	1
	.byte	2
	.byte	0
	.word	gpio_ext_pa6
	.word	.LC9
	.byte	11
	.space	1
	.byte	3
	.byte	0
	.word	gpio_ext_pa4
	.word	.LC10
	.byte	9
	.byte	2
	.byte	4
	.byte	0
	.word	gpio_ext_pb3
	.word	.LC11
	.byte	22
	.space	1
	.byte	5
	.byte	0
	.word	gpio_ext_pb2
	.word	.LC12
	.byte	22
	.space	1
	.byte	6
	.byte	0
	.word	gpio_ext_pc3
	.word	.LC13
	.byte	4
	.space	1
	.byte	7
	.byte	0
	.word	gpio_swclk
	.word	.LC14
	.byte	22
	.space	1
	.byte	10
	.byte	1
	.word	gpio_swdio
	.word	.LC15
	.byte	22
	.space	1
	.byte	12
	.byte	1
	.word	gpio_usart_tx
	.word	.LC16
	.byte	22
	.space	1
	.byte	13
	.byte	1
	.word	gpio_usart_rx
	.word	.LC17
	.byte	22
	.space	1
	.byte	14
	.byte	1
	.word	gpio_ext_pc1
	.word	.LC18
	.byte	2
	.space	1
	.byte	15
	.byte	0
	.word	gpio_ext_pc0
	.word	.LC19
	.byte	1
	.space	1
	.byte	16
	.byte	0
	.word	gpio_ibutton
	.word	.LC20
	.byte	22
	.space	1
	.byte	17
	.byte	1
	.word	gpio_speaker
	.word	.LC21
	.byte	22
	.space	1
	.byte	0
	.byte	1
	.word	gpio_infrared_tx
	.word	.LC22
	.byte	22
	.space	1
	.byte	0
	.byte	1
	.global	gpio_usb_dp
	.section	.rodata.gpio_usb_dp,"a"
	.align	2
	.type	gpio_usb_dp, %object
	.size	gpio_usb_dp, 8
gpio_usb_dp:
	.word	1207959552
	.short	4096
	.space	2
	.global	gpio_usb_dm
	.section	.rodata.gpio_usb_dm,"a"
	.align	2
	.type	gpio_usb_dm, %object
	.size	gpio_usb_dm, 8
gpio_usb_dm:
	.word	1207959552
	.short	2048
	.space	2
	.global	gpio_periph_power
	.section	.rodata.gpio_periph_power,"a"
	.align	2
	.type	gpio_periph_power, %object
	.size	gpio_periph_power, 8
gpio_periph_power:
	.word	1207959552
	.short	8
	.space	2
	.global	gpio_speaker
	.section	.rodata.gpio_speaker,"a"
	.align	2
	.type	gpio_speaker, %object
	.size	gpio_speaker, 8
gpio_speaker:
	.word	1207960576
	.short	256
	.space	2
	.global	gpio_i2c_power_scl
	.section	.rodata.gpio_i2c_power_scl,"a"
	.align	2
	.type	gpio_i2c_power_scl, %object
	.size	gpio_i2c_power_scl, 8
gpio_i2c_power_scl:
	.word	1207959552
	.short	512
	.space	2
	.global	gpio_i2c_power_sda
	.section	.rodata.gpio_i2c_power_sda,"a"
	.align	2
	.type	gpio_i2c_power_sda, %object
	.size	gpio_i2c_power_sda, 8
gpio_i2c_power_sda:
	.word	1207959552
	.short	1024
	.space	2
	.global	gpio_usart_rx
	.section	.rodata.gpio_usart_rx,"a"
	.align	2
	.type	gpio_usart_rx, %object
	.size	gpio_usart_rx, 8
gpio_usart_rx:
	.word	1207960576
	.short	128
	.space	2
	.global	gpio_usart_tx
	.section	.rodata.gpio_usart_tx,"a"
	.align	2
	.type	gpio_usart_tx, %object
	.size	gpio_usart_tx, 8
gpio_usart_tx:
	.word	1207960576
	.short	64
	.space	2
	.global	gpio_infrared_tx
	.section	.rodata.gpio_infrared_tx,"a"
	.align	2
	.type	gpio_infrared_tx, %object
	.size	gpio_infrared_tx, 8
gpio_infrared_tx:
	.word	1207960576
	.short	512
	.space	2
	.global	gpio_infrared_rx
	.section	.rodata.gpio_infrared_rx,"a"
	.align	2
	.type	gpio_infrared_rx, %object
	.size	gpio_infrared_rx, 8
gpio_infrared_rx:
	.word	1207959552
	.short	1
	.space	2
	.global	gpio_rfid_carrier
	.section	.rodata.gpio_rfid_carrier,"a"
	.align	2
	.type	gpio_rfid_carrier, %object
	.size	gpio_rfid_carrier, 8
gpio_rfid_carrier:
	.word	1207959552
	.short	-32768
	.space	2
	.global	gpio_rfid_data_in
	.section	.rodata.gpio_rfid_data_in,"a"
	.align	2
	.type	gpio_rfid_data_in, %object
	.size	gpio_rfid_data_in, 8
gpio_rfid_data_in:
	.word	1207961600
	.short	32
	.space	2
	.global	gpio_rfid_carrier_out
	.section	.rodata.gpio_rfid_carrier_out,"a"
	.align	2
	.type	gpio_rfid_carrier_out, %object
	.size	gpio_rfid_carrier_out, 8
gpio_rfid_carrier_out:
	.word	1207960576
	.short	8192
	.space	2
	.global	gpio_nfc_irq_rfid_pull
	.section	.rodata.gpio_nfc_irq_rfid_pull,"a"
	.align	2
	.type	gpio_nfc_irq_rfid_pull, %object
	.size	gpio_nfc_irq_rfid_pull, 8
gpio_nfc_irq_rfid_pull:
	.word	1207959552
	.short	4
	.space	2
	.global	gpio_ext_pa7
	.section	.rodata.gpio_ext_pa7,"a"
	.align	2
	.type	gpio_ext_pa7, %object
	.size	gpio_ext_pa7, 8
gpio_ext_pa7:
	.word	1207959552
	.short	128
	.space	2
	.global	gpio_ext_pa6
	.section	.rodata.gpio_ext_pa6,"a"
	.align	2
	.type	gpio_ext_pa6, %object
	.size	gpio_ext_pa6, 8
gpio_ext_pa6:
	.word	1207959552
	.short	64
	.space	2
	.global	gpio_ext_pa4
	.section	.rodata.gpio_ext_pa4,"a"
	.align	2
	.type	gpio_ext_pa4, %object
	.size	gpio_ext_pa4, 8
gpio_ext_pa4:
	.word	1207959552
	.short	16
	.space	2
	.global	gpio_ext_pb3
	.section	.rodata.gpio_ext_pb3,"a"
	.align	2
	.type	gpio_ext_pb3, %object
	.size	gpio_ext_pb3, 8
gpio_ext_pb3:
	.word	1207960576
	.short	8
	.space	2
	.global	gpio_ext_pb2
	.section	.rodata.gpio_ext_pb2,"a"
	.align	2
	.type	gpio_ext_pb2, %object
	.size	gpio_ext_pb2, 8
gpio_ext_pb2:
	.word	1207960576
	.short	4
	.space	2
	.global	gpio_ext_pc3
	.section	.rodata.gpio_ext_pc3,"a"
	.align	2
	.type	gpio_ext_pc3, %object
	.size	gpio_ext_pc3, 8
gpio_ext_pc3:
	.word	1207961600
	.short	8
	.space	2
	.global	gpio_ext_pc1
	.section	.rodata.gpio_ext_pc1,"a"
	.align	2
	.type	gpio_ext_pc1, %object
	.size	gpio_ext_pc1, 8
gpio_ext_pc1:
	.word	1207961600
	.short	2
	.space	2
	.global	gpio_ext_pc0
	.section	.rodata.gpio_ext_pc0,"a"
	.align	2
	.type	gpio_ext_pc0, %object
	.size	gpio_ext_pc0, 8
gpio_ext_pc0:
	.word	1207961600
	.short	1
	.space	2
	.global	gpio_spi_r_sck
	.section	.rodata.gpio_spi_r_sck,"a"
	.align	2
	.type	gpio_spi_r_sck, %object
	.size	gpio_spi_r_sck, 8
gpio_spi_r_sck:
	.word	1207959552
	.short	32
	.space	2
	.global	gpio_spi_r_mosi
	.section	.rodata.gpio_spi_r_mosi,"a"
	.align	2
	.type	gpio_spi_r_mosi, %object
	.size	gpio_spi_r_mosi, 8
gpio_spi_r_mosi:
	.word	1207960576
	.short	32
	.space	2
	.global	gpio_spi_r_miso
	.section	.rodata.gpio_spi_r_miso,"a"
	.align	2
	.type	gpio_spi_r_miso, %object
	.size	gpio_spi_r_miso, 8
gpio_spi_r_miso:
	.word	1207960576
	.short	16
	.space	2
	.global	gpio_spi_d_sck
	.section	.rodata.gpio_spi_d_sck,"a"
	.align	2
	.type	gpio_spi_d_sck, %object
	.size	gpio_spi_d_sck, 8
gpio_spi_d_sck:
	.word	1207962624
	.short	2
	.space	2
	.global	gpio_spi_d_mosi
	.section	.rodata.gpio_spi_d_mosi,"a"
	.align	2
	.type	gpio_spi_d_mosi, %object
	.size	gpio_spi_d_mosi, 8
gpio_spi_d_mosi:
	.word	1207960576
	.short	-32768
	.space	2
	.global	gpio_spi_d_miso
	.section	.rodata.gpio_spi_d_miso,"a"
	.align	2
	.type	gpio_spi_d_miso, %object
	.size	gpio_spi_d_miso, 8
gpio_spi_d_miso:
	.word	1207961600
	.short	4
	.space	2
	.global	gpio_button_back
	.section	.rodata.gpio_button_back,"a"
	.align	2
	.type	gpio_button_back, %object
	.size	gpio_button_back, 8
gpio_button_back:
	.word	1207961600
	.short	8192
	.space	2
	.global	gpio_button_ok
	.section	.rodata.gpio_button_ok,"a"
	.align	2
	.type	gpio_button_ok, %object
	.size	gpio_button_ok, 8
gpio_button_ok:
	.word	1207966720
	.short	8
	.space	2
	.global	gpio_button_left
	.section	.rodata.gpio_button_left,"a"
	.align	2
	.type	gpio_button_left, %object
	.size	gpio_button_left, 8
gpio_button_left:
	.word	1207960576
	.short	2048
	.space	2
	.global	gpio_button_right
	.section	.rodata.gpio_button_right,"a"
	.align	2
	.type	gpio_button_right, %object
	.size	gpio_button_right, 8
gpio_button_right:
	.word	1207960576
	.short	4096
	.space	2
	.global	gpio_button_down
	.section	.rodata.gpio_button_down,"a"
	.align	2
	.type	gpio_button_down, %object
	.size	gpio_button_down, 8
gpio_button_down:
	.word	1207961600
	.short	64
	.space	2
	.global	gpio_button_up
	.section	.rodata.gpio_button_up,"a"
	.align	2
	.type	gpio_button_up, %object
	.size	gpio_button_up, 8
gpio_button_up:
	.word	1207960576
	.short	1024
	.space	2
	.global	gpio_nfc_cs
	.section	.rodata.gpio_nfc_cs,"a"
	.align	2
	.type	gpio_nfc_cs, %object
	.size	gpio_nfc_cs, 8
gpio_nfc_cs:
	.word	1207963648
	.short	16
	.space	2
	.global	gpio_sdcard_cd
	.section	.rodata.gpio_sdcard_cd,"a"
	.align	2
	.type	gpio_sdcard_cd, %object
	.size	gpio_sdcard_cd, 8
gpio_sdcard_cd:
	.word	1207961600
	.short	1024
	.space	2
	.global	gpio_sdcard_cs
	.section	.rodata.gpio_sdcard_cs,"a"
	.align	2
	.type	gpio_sdcard_cs, %object
	.size	gpio_sdcard_cs, 8
gpio_sdcard_cs:
	.word	1207961600
	.short	4096
	.space	2
	.global	gpio_display_di
	.section	.rodata.gpio_display_di,"a"
	.align	2
	.type	gpio_display_di, %object
	.size	gpio_display_di, 8
gpio_display_di:
	.word	1207960576
	.short	2
	.space	2
	.global	gpio_display_rst_n
	.section	.rodata.gpio_display_rst_n,"a"
	.align	2
	.type	gpio_display_rst_n, %object
	.size	gpio_display_rst_n, 8
gpio_display_rst_n:
	.word	1207960576
	.short	1
	.space	2
	.global	gpio_display_cs
	.section	.rodata.gpio_display_cs,"a"
	.align	2
	.type	gpio_display_cs, %object
	.size	gpio_display_cs, 8
gpio_display_cs:
	.word	1207961600
	.short	2048
	.space	2
	.global	gpio_subghz_cs
	.section	.rodata.gpio_subghz_cs,"a"
	.align	2
	.type	gpio_subghz_cs, %object
	.size	gpio_subghz_cs, 8
gpio_subghz_cs:
	.word	1207962624
	.short	1
	.space	2
	.global	gpio_rf_sw_0
	.section	.rodata.gpio_rf_sw_0,"a"
	.align	2
	.type	gpio_rf_sw_0, %object
	.size	gpio_rf_sw_0, 8
gpio_rf_sw_0:
	.word	1207961600
	.short	16
	.space	2
	.global	gpio_cc1101_g0
	.section	.rodata.gpio_cc1101_g0,"a"
	.align	2
	.type	gpio_cc1101_g0, %object
	.size	gpio_cc1101_g0, 8
gpio_cc1101_g0:
	.word	1207959552
	.short	2
	.space	2
	.global	gpio_ibutton
	.section	.rodata.gpio_ibutton,"a"
	.align	2
	.type	gpio_ibutton, %object
	.size	gpio_ibutton, 8
gpio_ibutton:
	.word	1207960576
	.short	16384
	.space	2
	.global	gpio_vibro
	.section	.rodata.gpio_vibro,"a"
	.align	2
	.type	gpio_vibro, %object
	.size	gpio_vibro, 8
gpio_vibro:
	.word	1207959552
	.short	256
	.space	2
	.global	gpio_swclk
	.section	.rodata.gpio_swclk,"a"
	.align	2
	.type	gpio_swclk, %object
	.size	gpio_swclk, 8
gpio_swclk:
	.word	1207959552
	.short	16384
	.space	2
	.global	gpio_swdio
	.section	.rodata.gpio_swdio,"a"
	.align	2
	.type	gpio_swdio, %object
	.size	gpio_swdio, 8
gpio_swdio:
	.word	1207959552
	.short	8192
	.space	2
