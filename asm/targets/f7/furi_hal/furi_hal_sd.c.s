@ Main firmware build of targets/f7/furi_hal/furi_hal_sd.c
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
	.file	"furi_hal_sd.c"
	.text
	.section	.text.sd_spi_deselect_card,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_deselect_card, %function
sd_spi_deselect_card:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #10
	bl	furi_delay_us
	ldr	r3, .L2
	ldr	r3, [r3]
	ldr	r3, [r3, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r3, pc}
.L3:
	.align	2
.L2:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_deselect_card, .-sd_spi_deselect_card
	.section	.text.sd_spi_select_card,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_select_card, %function
sd_spi_select_card:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L5
	ldr	r3, [r3]
	ldr	r3, [r3, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	movs	r0, #10
	b	furi_delay_us
.L6:
	.align	2
.L5:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_select_card, .-sd_spi_select_card
	.section	.text.sd_spi_read_byte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_read_byte, %function
sd_spi_read_byte:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, #1000
	ldr	r0, .L9
	str	r3, [sp]
	ldr	r0, [r0]
	movs	r3, #1
	add	r2, sp, #15
	movs	r1, #0
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L8
	mov	ip, #2
	.syntax unified
	sukima64:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L10:
	.align	2
.L9:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_read_byte, .-sd_spi_read_byte
	.section	.text.sd_spi_wait_for_data_and_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_wait_for_data_and_read, %function
sd_spi_wait_for_data_and_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r4, #8
.L13:
	bl	sd_spi_read_byte
	cmp	r0, #255
	bne	.L12
	subs	r4, r4, #1
	ands	r4, r4, #255
	bne	.L13
.L12:
	pop	{r4, pc}
	.size	sd_spi_wait_for_data_and_read, .-sd_spi_wait_for_data_and_read
	.section	.text.sd_spi_deselect_card_and_purge,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_deselect_card_and_purge, %function
sd_spi_deselect_card_and_purge:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	sd_spi_deselect_card
	pop	{r3, lr}
	b	sd_spi_read_byte
	.size	sd_spi_deselect_card_and_purge, .-sd_spi_deselect_card_and_purge
	.section	.text.sd_spi_wait_for_data.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_wait_for_data.constprop.0, %function
sd_spi_wait_for_data.constprop.0:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, sp
	mov	r4, r0
	ldr	r1, .L21
	mov	r0, r6
	bl	furi_hal_cortex_timer_get
.L18:
	bl	sd_spi_read_byte
	mov	r5, r0
	ldm	r6, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cbnz	r0, .L19
	cmp	r5, r4
	bne	.L18
.L16:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L19:
	mvn	r0, #1
	b	.L16
.L22:
	.align	2
.L21:
	.word	1000000
	.size	sd_spi_wait_for_data.constprop.0, .-sd_spi_wait_for_data.constprop.0
	.section	.text.sd_spi_send_cmd,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_send_cmd, %function
sd_spi_send_cmd:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	orr	r1, r1, #64
	strb	r1, [sp, #8]
	lsrs	r1, r2, #24
	strb	r1, [sp, #9]
	lsrs	r1, r2, #16
	orr	r3, r3, #1
	strb	r1, [sp, #10]
	lsrs	r1, r2, #8
	mov	r6, r0
	strb	r1, [sp, #11]
	strb	r2, [sp, #12]
	strb	r3, [sp, #13]
	ldrb	r4, [sp, #40]	@ zero_extendqisi2
	bl	sd_spi_select_card
	mov	r3, #1000
	ldr	r0, .L34
	str	r3, [sp]
	ldr	r0, [r0]
	movs	r3, #6
	movs	r2, #0
	add	r1, sp, #8
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L24
	mov	ip, #2
	.syntax unified
	sukima196:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	cmp	r4, #5
	bhi	.L32
	tbb	[pc, r4]
.L27:
	.byte	(.L30-.L27)/2
	.byte	(.L29-.L27)/2
	.byte	(.L28-.L27)/2
	.byte	(.L26-.L27)/2
	.byte	(.L32-.L27)/2
	.byte	(.L26-.L27)/2
	.p2align 1
.L30:
	bl	sd_spi_wait_for_data_and_read
	movs	r3, #255
	mov	r5, r0
	mov	r7, r3
	mov	r8, r3
	mov	r4, r3
.L25:
	mov	r0, r6
	strb	r5, [r6]
	strb	r4, [r6, #1]
	strb	r8, [r6, #2]
	strb	r7, [r6, #3]
	strb	r3, [r6, #4]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L29:
	bl	sd_spi_wait_for_data_and_read
	mov	r5, r0
	bl	sd_spi_deselect_card
	mov	r0, #1000
	bl	furi_delay_us
	bl	sd_spi_deselect_card
.L31:
	bl	sd_spi_read_byte
	cmp	r0, #255
	mov	r4, r0
	bne	.L31
	mov	r3, r0
	mov	r7, r0
	mov	r8, r0
	b	.L25
.L28:
	bl	sd_spi_wait_for_data_and_read
	mov	r5, r0
	bl	sd_spi_read_byte
	movs	r3, #255
	mov	r4, r0
	mov	r7, r3
	mov	r8, r3
	b	.L25
.L26:
	bl	sd_spi_wait_for_data_and_read
	mov	r5, r0
	bl	sd_spi_read_byte
	mov	r4, r0
	bl	sd_spi_read_byte
	mov	r8, r0
	bl	sd_spi_read_byte
	mov	r7, r0
	bl	sd_spi_read_byte
	mov	r3, r0
	b	.L25
.L32:
	movs	r3, #255
	mov	r7, r3
	mov	r8, r3
	mov	r4, r3
	mov	r5, r3
	b	.L25
.L35:
	.align	2
.L34:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_send_cmd, .-sd_spi_send_cmd
	.section	.text.sd_spi_get_card_state,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_get_card_state, %function
sd_spi_get_card_state:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #2
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #255
	movs	r1, #13
	add	r0, sp, #8
	bl	sd_spi_send_cmd
	bl	sd_spi_deselect_card_and_purge
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cbnz	r3, .L38
	ldrb	r0, [sp, #9]	@ zero_extendqisi2
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	rsbs	r0, r0, #0
.L36:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L38:
	mov	r0, #-1
	b	.L36
	.size	sd_spi_get_card_state, .-sd_spi_get_card_state
	.section	.text.sd_spi_write_byte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_write_byte, %function
sd_spi_write_byte:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, #1000
	strb	r0, [sp, #15]
	ldr	r0, .L41
	str	r3, [sp]
	ldr	r0, [r0]
	movs	r3, #1
	movs	r2, #0
	add	r1, sp, #15
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima348:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L42:
	.align	2
.L41:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_write_byte, .-sd_spi_write_byte
	.section	.text.sd_device_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_device_read, %function
sd_device_read:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, .L59
	ldr	r8, .L59+8
	mov	r5, r0
	mov	r0, r6
	mov	r4, r1
	mov	r7, r2
	bl	furi_hal_spi_acquire
	str	r6, [r8]
	movs	r3, #0
	add	r6, sp, #8
	str	r3, [sp]
	mov	r2, #512
	movs	r3, #255
	movs	r1, #16
	mov	r0, r6
	bl	sd_spi_send_cmd
	ldrb	r9, [sp, #8]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	cmp	r9, #0
	beq	.L44
.L49:
	mov	r4, #-1
.L45:
	movs	r3, #0
	ldr	r0, .L59
	str	r3, [r8]
	bl	furi_hal_spi_release
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L44:
	ldr	r9, .L59+12
	ldrb	r3, [r9]	@ zero_extendqisi2
	cbnz	r3, .L46
	lsls	r4, r4, #9
.L46:
	mov	r10, #0
.L47:
	cbnz	r7, .L54
	ldr	r1, .L59+4
	mov	r0, r6
	bl	furi_hal_cortex_timer_get
.L56:
	bl	sd_spi_get_card_state
	mov	r4, r0
	ldm	r6, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cbnz	r0, .L57
	cmp	r4, #0
	bne	.L56
	b	.L45
.L54:
	movs	r3, #255
	str	r10, [sp]
	mov	r2, r4
	movs	r1, #17
	mov	r0, r6
	bl	sd_spi_send_cmd
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cbz	r3, .L48
.L50:
	bl	sd_spi_deselect_card_and_purge
	b	.L49
.L48:
	movs	r0, #254
	bl	sd_spi_wait_for_data.constprop.0
	mov	r1, r0
	cmp	r0, #0
	bne	.L50
	mov	r3, #2000
	str	r3, [sp]
	ldr	r0, [r8]
	mov	r3, #512
	mov	r2, r5
	bl	furi_hal_spi_bus_trx_dma
	cbnz	r0, .L51
	mov	ip, #2
	.syntax unified
	sukima477:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	ldrb	r3, [r9]	@ zero_extendqisi2
	cbz	r3, .L52
	adds	r4, r4, #1
.L53:
	bl	sd_spi_deselect_card_and_purge
	subs	r7, r7, #1
	add	r5, r5, #512
	b	.L47
.L52:
	add	r4, r4, #512
	b	.L53
.L57:
	mvn	r4, #1
	b	.L45
.L60:
	.align	2
.L59:
	.word	furi_hal_spi_bus_handle_sd_fast
	.word	1000000
	.word	furi_hal_sd_spi_handle
	.word	sd_high_capacity
	.size	sd_device_read, .-sd_device_read
	.section	.text.sd_device_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_device_write, %function
sd_device_write:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r6, .L78
	ldr	r9, .L78+8
	sub	sp, sp, #20
	mov	r5, r0
	mov	r0, r6
	mov	r4, r1
	mov	r7, r2
	bl	furi_hal_spi_acquire
	str	r6, [r9]
	movs	r3, #0
	add	r6, sp, #8
	str	r3, [sp]
	mov	r2, #512
	movs	r3, #255
	movs	r1, #16
	mov	r0, r6
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #8]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	cmp	r8, #0
	bne	.L62
	ldr	r10, .L78+12
	ldrb	r3, [r10]	@ zero_extendqisi2
	cbnz	r3, .L63
	lsls	r4, r4, #9
.L63:
	mov	fp, #0
.L64:
	cbnz	r7, .L72
	ldr	r1, .L78+4
	mov	r0, r6
	bl	furi_hal_cortex_timer_get
.L75:
	bl	sd_spi_get_card_state
	mov	r4, r0
	ldm	r6, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L73
	bl	sector_cache_init
	mvn	r4, #1
	b	.L68
.L72:
	str	fp, [sp]
	movs	r3, #255
	mov	r2, r4
	movs	r1, #24
	mov	r0, r6
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #8]	@ zero_extendqisi2
	cmp	r8, #0
	beq	.L65
.L77:
	bl	sd_spi_deselect_card_and_purge
.L62:
	mov	r4, #-1
.L68:
	movs	r3, #0
	ldr	r0, .L78
	str	r3, [r9]
	bl	furi_hal_spi_release
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L65:
	movs	r0, #255
	bl	sd_spi_write_byte
	movs	r0, #255
	bl	sd_spi_write_byte
	movs	r0, #254
	bl	sd_spi_write_byte
	mov	r3, #2000
	str	r3, [sp]
	ldr	r0, [r9]
	mov	r3, #512
	mov	r2, r8
	mov	r1, r5
	bl	furi_hal_spi_bus_trx_dma
	cbnz	r0, .L66
	mov	ip, #2
	.syntax unified
	sukima625:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L66:
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	mov	r8, r0
	and	r8, r8, #31
	bl	sd_spi_read_byte
	cmp	r8, #5
	bne	.L77
	bl	sd_spi_deselect_card
	bl	sd_spi_select_card
	movs	r0, #255
	bl	sd_spi_wait_for_data.constprop.0
	cmp	r0, #0
	bne	.L77
	bl	sd_spi_deselect_card_and_purge
	ldrb	r3, [r10]	@ zero_extendqisi2
	cbz	r3, .L70
	adds	r4, r4, #1
.L71:
	subs	r7, r7, #1
	add	r5, r5, #512
	b	.L64
.L70:
	add	r4, r4, #512
	b	.L71
.L73:
	cmp	r4, #0
	bne	.L75
	b	.L68
.L79:
	.align	2
.L78:
	.word	furi_hal_spi_bus_handle_sd_fast
	.word	1000000
	.word	furi_hal_sd_spi_handle
	.word	sd_high_capacity
	.size	sd_device_write, .-sd_device_write
	.section	.text.furi_hal_sd_presence_init,"ax",%progbits
	.align	1
	.global	furi_hal_sd_presence_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sd_presence_init, %function
furi_hal_sd_presence_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	ldr	r0, .L81
	movs	r2, #1
	mov	r1, r3
	b	furi_hal_gpio_init
.L82:
	.align	2
.L81:
	.word	gpio_sdcard_cd
	.size	furi_hal_sd_presence_init, .-furi_hal_sd_presence_init
	.section	.text.furi_hal_sd_is_present,"ax",%progbits
	.align	1
	.global	furi_hal_sd_is_present
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sd_is_present, %function
furi_hal_sd_is_present:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L84
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bx	lr
.L85:
	.align	2
.L84:
	.word	gpio_sdcard_cd
	.size	furi_hal_sd_is_present, .-furi_hal_sd_is_present
	.section	.text.furi_hal_sd_max_mount_retry_count,"ax",%progbits
	.align	1
	.global	furi_hal_sd_max_mount_retry_count
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sd_max_mount_retry_count, %function
furi_hal_sd_max_mount_retry_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #10
	bx	lr
	.size	furi_hal_sd_max_mount_retry_count, .-furi_hal_sd_max_mount_retry_count
	.section	.text.furi_hal_sd_init,"ax",%progbits
	.align	1
	.global	furi_hal_sd_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sd_init, %function
furi_hal_sd_init:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r6, .L134
	ldr	r5, .L134+4
	sub	sp, sp, #32
	mov	r4, r0
	mov	r0, r6
	bl	furi_hal_spi_acquire
	str	r6, [r5]
	cmp	r4, #0
	beq	.L88
	bl	furi_hal_power_disable_external_3_3v
	movs	r4, #16
	ldr	r0, [r5]
	str	r4, [sp]
	ldr	r0, [r0, #8]
	movs	r3, #3
	movs	r2, #0
	movs	r1, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r5]
	str	r4, [sp]
	ldr	r0, [r0, #12]
	movs	r3, #3
	movs	r2, #0
	movs	r1, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r5]
	str	r4, [sp]
	ldr	r0, [r0, #16]
	movs	r3, #3
	movs	r2, #0
	movs	r1, #1
	bl	furi_hal_gpio_init_ex
	bl	sd_spi_select_card
	ldr	r3, [r5]
	ldr	r2, [r3, #8]
	ldr	r1, [r2]
	ldrh	r2, [r2, #4]
	lsls	r2, r2, r4
	str	r2, [r1, #24]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #16]
	ldr	r1, [r2]
	ldrh	r2, [r2, #4]
	lsls	r2, r2, r4
	str	r2, [r1, #24]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, r4
	ldr	r4, .L134+8
	str	r3, [r2, #24]
	movs	r1, #2
	mov	r0, r4
	bl	furi_hal_gpio_init_simple
	ldrh	r3, [r4, #4]
	ldr	r2, [r4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	movs	r0, #250
	bl	furi_delay_ms
	movs	r4, #5
	bl	sd_spi_deselect_card
	ldr	r0, [r5]
	str	r4, [sp]
	movs	r3, #3
	mov	r1, r3
	ldr	r0, [r0, #8]
	movs	r2, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r5]
	str	r4, [sp]
	movs	r3, #3
	mov	r1, r3
	ldr	r0, [r0, #12]
	movs	r2, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r5]
	str	r4, [sp]
	movs	r3, #3
	ldr	r0, [r0, #16]
	movs	r2, #1
	mov	r1, r3
	bl	furi_hal_gpio_init_ex
	bl	furi_hal_sd_presence_init
	bl	furi_hal_power_enable_external_3_3v
	movs	r0, #100
	bl	furi_delay_ms
.L88:
	bl	sd_spi_deselect_card
	movs	r4, #80
.L89:
	movs	r0, #255
	subs	r4, r4, #1
	bl	sd_spi_write_byte
	ands	r4, r4, #255
	bne	.L89
	movs	r6, #128
.L102:
	movs	r7, #100
.L91:
	movs	r2, #0
	movs	r3, #149
	mov	r1, r2
	add	r0, sp, #16
	str	r4, [sp]
	subs	r7, r7, #1
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #16]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	ands	r7, r7, #255
	beq	.L96
	cmp	r8, #1
	bne	.L91
	movs	r3, #5
	str	r3, [sp]
	mov	r2, #426
	movs	r3, #135
	movs	r1, #8
	add	r0, sp, #16
	bl	sd_spi_send_cmd
	ldrb	r7, [sp, #16]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	lsls	r3, r7, #29
	bpl	.L92
	movs	r7, #100
.L94:
	movs	r3, #255
	movs	r2, #0
	movs	r1, #55
	add	r0, sp, #8
	str	r4, [sp]
	bl	sd_spi_send_cmd
	subs	r7, r7, #1
	bl	sd_spi_deselect_card_and_purge
	movs	r3, #255
	movs	r2, #0
	movs	r1, #41
	add	r0, sp, #24
	str	r4, [sp]
	bl	sd_spi_send_cmd
	bl	sd_spi_deselect_card_and_purge
	ands	r7, r7, #255
	beq	.L96
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L94
	movs	r3, #0
	b	.L101
.L92:
	cmp	r7, #1
	bne	.L96
	movs	r7, #100
.L97:
	movs	r3, #255
	movs	r2, #0
	movs	r1, #55
	add	r0, sp, #8
	str	r4, [sp]
	bl	sd_spi_send_cmd
	subs	r7, r7, #1
	bl	sd_spi_deselect_card_and_purge
	movs	r3, #255
	mov	r2, #1073741824
	movs	r1, #41
	add	r0, sp, #24
	str	r4, [sp]
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #24]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	ands	r7, r7, #255
	beq	.L96
	cmp	r8, #1
	beq	.L97
	tst	r8, #4
	beq	.L99
	movs	r7, #100
.L100:
	movs	r3, #255
	movs	r2, #0
	movs	r1, #55
	add	r0, sp, #24
	str	r4, [sp]
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #24]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	cmp	r8, #1
	bne	.L96
	movs	r3, #255
	movs	r2, #0
	movs	r1, #41
	add	r0, sp, #24
	str	r4, [sp]
	subs	r7, r7, #1
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #24]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	ands	r7, r7, #255
	beq	.L96
	cmp	r8, #1
	beq	.L100
.L99:
	movs	r3, #3
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #255
	movs	r1, #58
	add	r0, sp, #16
	bl	sd_spi_send_cmd
	ldrb	r7, [sp, #16]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	cbnz	r7, .L96
	ldrb	r3, [sp, #17]	@ zero_extendqisi2
	ubfx	r3, r3, #6, #1
.L101:
	ldr	r2, .L134+12
	movs	r4, #0
	strb	r3, [r2]
	b	.L103
.L96:
	subs	r6, r6, #1
	ands	r6, r6, #255
	bne	.L102
	mov	r4, #-1
.L103:
	movs	r3, #0
	ldr	r0, .L134
	str	r3, [r5]
	bl	furi_hal_spi_release
	bl	sector_cache_init
	mov	r0, r4
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L135:
	.align	2
.L134:
	.word	furi_hal_spi_bus_handle_sd_slow
	.word	furi_hal_sd_spi_handle
	.word	gpio_sdcard_cd
	.word	sd_high_capacity
	.size	furi_hal_sd_init, .-furi_hal_sd_init
	.section	.text.furi_hal_sd_get_card_state,"ax",%progbits
	.align	1
	.global	furi_hal_sd_get_card_state
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sd_get_card_state, %function
furi_hal_sd_get_card_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L137
	ldr	r6, .L137+4
	mov	r0, r5
	bl	furi_hal_spi_acquire
	str	r5, [r6]
	bl	sd_spi_get_card_state
	movs	r3, #0
	mov	r4, r0
	mov	r0, r5
	str	r3, [r6]
	bl	furi_hal_spi_release
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L138:
	.align	2
.L137:
	.word	furi_hal_spi_bus_handle_sd_fast
	.word	furi_hal_sd_spi_handle
	.size	furi_hal_sd_get_card_state, .-furi_hal_sd_get_card_state
	.section	.text.furi_hal_sd_read_blocks,"ax",%progbits
	.align	1
	.global	furi_hal_sd_read_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sd_read_blocks, %function
furi_hal_sd_read_blocks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r7, r2
	mov	r5, r0
	cbnz	r0, .L140
	mov	ip, #2
	.syntax unified
	sukima1075:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L140:
	cmp	r2, #1
	bne	.L141
	mov	r0, r1
	bl	sector_cache_get
	mov	r1, r0
	cbz	r0, .L142
	mov	r2, #512
	mov	r0, r5
	bl	memcpy
.L154:
	movs	r4, #0
.L139:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L141:
	bl	sd_device_read
	mov	r4, r0
	cmp	r0, #0
	beq	.L154
.L144:
	mov	r8, #10
.L146:
	bl	furi_hal_sd_is_present
	cmp	r0, #0
	beq	.L139
	tst	r8, #1
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bl	furi_hal_sd_init
	mov	r4, r0
	cbnz	r0, .L149
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	sd_device_read
	mov	r4, r0
	cbz	r0, .L150
.L149:
	add	r8, r8, #-1
	ands	r8, r8, #255
	bne	.L146
	b	.L139
.L142:
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	sd_device_read
	mov	r4, r0
	cmp	r0, #0
	bne	.L144
.L153:
	mov	r1, r5
	mov	r0, r6
	bl	sector_cache_put
	b	.L154
.L150:
	cmp	r7, #1
	bne	.L154
	b	.L153
	.size	furi_hal_sd_read_blocks, .-furi_hal_sd_read_blocks
	.section	.text.furi_hal_sd_write_blocks,"ax",%progbits
	.align	1
	.global	furi_hal_sd_write_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sd_write_blocks, %function
furi_hal_sd_write_blocks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r6, r0
	cbnz	r0, .L163
	mov	ip, #2
	.syntax unified
	sukima1180:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L163:
	add	r1, r1, r2
	mov	r0, r5
	bl	sector_cache_invalidate_range
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	sd_device_write
	mov	r4, r0
	cbnz	r0, .L171
.L169:
	movs	r4, #0
.L162:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L170:
	tst	r8, #1
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bl	furi_hal_sd_init
	mov	r4, r0
	cbnz	r0, .L168
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	sd_device_write
	mov	r4, r0
	cmp	r0, #0
	beq	.L169
.L168:
	add	r8, r8, #-1
	ands	r8, r8, #255
	beq	.L162
.L164:
	bl	furi_hal_sd_is_present
	cmp	r0, #0
	bne	.L170
	b	.L162
.L171:
	mov	r8, #10
	b	.L164
	.size	furi_hal_sd_write_blocks, .-furi_hal_sd_write_blocks
	.section	.text.furi_hal_sd_info,"ax",%progbits
	.align	1
	.global	furi_hal_sd_info
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sd_info, %function
furi_hal_sd_info:
	@ args = 0, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #100
	cbnz	r0, .L180
	mov	ip, #2
	.syntax unified
	sukima1257:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L180:
	ldr	r4, .L196
	mov	r0, r4
	bl	furi_hal_spi_acquire
	ldr	r3, .L196+4
	movs	r2, #0
	str	r4, [r3]
	movs	r1, #9
	movs	r3, #255
	str	r2, [sp]
	add	r0, sp, #32
	bl	sd_spi_send_cmd
	ldrb	r3, [sp, #32]	@ zero_extendqisi2
	cbz	r3, .L181
.L183:
	bl	sd_spi_deselect_card_and_purge
	mov	r6, #-1
.L182:
	ldr	r3, .L196+4
	ldr	r0, .L196
	movs	r2, #0
	str	r2, [r3]
	bl	furi_hal_spi_release
	mov	r0, r6
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L181:
	movs	r0, #254
	bl	sd_spi_wait_for_data.constprop.0
	mov	r4, r0
	cmp	r0, #0
	bne	.L183
	add	r6, sp, #72
.L184:
	bl	sd_spi_read_byte
	adds	r4, r4, #1
	uxth	r4, r4
	cmp	r4, #16
	strb	r0, [r6], #1
	bne	.L184
	ldr	fp, .L196+12
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	ldrb	r0, [fp]	@ zero_extendqisi2
	ldrb	r10, [sp, #77]	@ zero_extendqisi2
	ldrb	r3, [sp, #78]	@ zero_extendqisi2
	ldrb	r6, [sp, #79]	@ zero_extendqisi2
	ldrb	r7, [sp, #80]	@ zero_extendqisi2
	ldrb	r1, [sp, #81]	@ zero_extendqisi2
	ldr	r2, [sp, #56]
	cmp	r0, #0
	bne	.L185
	ldrb	ip, [sp, #82]	@ zero_extendqisi2
	lsls	r0, r1, #1
	and	r0, r0, #6
	orr	r0, r0, ip, lsr #7
	lsls	r3, r3, #10
	lsr	ip, r7, #6
	and	r3, r3, #3072
	orr	r6, ip, r6, lsl #2
	orrs	r6, r6, r3
	lsls	r3, r7, #13
	and	r3, r3, #458752
	orr	r3, r3, r6, lsl #2
	and	r7, r7, #7
	lsrs	r6, r1, #5
	orr	r3, r3, r7, lsl #19
	lsls	r1, r1, #25
	and	r1, r1, #939524096
	orr	r3, r3, r6, lsl #24
	orrs	r3, r3, r1
	ldr	r1, .L196+8
	ands	r1, r1, r2
	orrs	r3, r3, r1
	str	r3, [sp, #56]
	ldrb	r3, [sp, #60]	@ zero_extendqisi2
	bfi	r3, r0, #0, #3
	strb	r3, [sp, #60]
.L186:
	bl	sd_spi_deselect_card_and_purge
	movs	r2, #0
	movs	r3, #255
	str	r2, [sp]
	movs	r1, #10
	add	r0, sp, #24
	bl	sd_spi_send_cmd
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L183
	movs	r0, #254
	bl	sd_spi_wait_for_data.constprop.0
	mov	r6, r0
	cmp	r0, #0
	bne	.L183
	add	r7, sp, #32
.L190:
	bl	sd_spi_read_byte
	subs	r4, r4, #1
	uxth	r4, r4
	strb	r0, [r7], #1
	cmp	r4, #0
	bne	.L190
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	ldr	r3, [sp, #35]	@ unaligned
	str	r3, [sp, #75]	@ unaligned
	ldrb	r3, [sp, #39]	@ zero_extendqisi2
	ldrb	r0, [sp, #32]	@ zero_extendqisi2
	ldrh	r1, [sp, #33]	@ unaligned
	strb	r3, [sp, #79]
	ldrb	r3, [sp, #45]	@ zero_extendqisi2
	str	r0, [sp, #20]
	str	r1, [sp, #16]
	str	r3, [sp, #12]
	ldrb	r8, [sp, #40]	@ zero_extendqisi2
	ldr	r9, [sp, #41]	@ unaligned
	ldrb	r7, [sp, #46]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	ldrb	r3, [fp]	@ zero_extendqisi2
	ldrd	r1, r0, [sp, #16]
	cmp	r3, #0
	beq	.L191
	mov	r3, #512
	str	r3, [r5, #16]
	str	r3, [r5, #8]
	ldr	r3, [sp, #56]
	ubfx	r3, r3, #6, #22
	adds	r3, r3, #1
	lsls	r4, r4, #19
	orr	r4, r4, r3, lsr #13
	lsls	r3, r3, #19
.L195:
	lsr	ip, r3, #9
	strd	r3, r4, [r5]
	movs	r3, #0
	orr	r2, ip, r4, lsl #23
	strb	r3, [r5, #23]
	strb	r3, [r5, #29]
	lsr	r3, r8, #4
	str	r2, [r5, #12]
	strb	r3, [r5, #30]
	ldr	r2, [sp, #12]
	strh	r1, [r5, #21]	@ unaligned
	rev	r3, r9
	str	r3, [r5, #32]
	lsrs	r3, r7, #4
	orr	r3, r3, r2, lsl #4
	ldr	r1, [sp, #75]	@ unaligned
	str	r1, [r5, #24]	@ unaligned
	uxtb	r3, r3
	ldrb	r1, [sp, #79]	@ zero_extendqisi2
	strb	r0, [r5, #20]
	and	r8, r8, #15
	add	r3, r3, #2000
	and	r7, r7, #15
	strb	r1, [r5, #28]
	strb	r8, [r5, #31]
	strh	r3, [r5, #38]	@ movhi
	strb	r7, [r5, #36]
	b	.L182
.L185:
	ldrh	r0, [sp, #80]
	lsls	r1, r6, #16
	rev16	r0, r0
	lsls	r3, r3, #2
	and	r1, r1, #4128768
	uxth	r0, r0
	and	r3, r3, #60
	orrs	r1, r1, r0
	orr	r3, r3, r6, lsr #6
	orr	r3, r3, r1, lsl #6
	and	r2, r2, #-268435456
	orrs	r3, r3, r2
	str	r3, [sp, #56]
	b	.L186
.L191:
	ldrb	r3, [sp, #60]	@ zero_extendqisi2
	ldrh	ip, [sp, #56]
	and	r3, r3, #7
	mov	lr, #1
	mov	r2, #512
	and	r10, r10, #15
	adds	r3, r3, #2
	ubfx	ip, ip, #2, #12
	lsl	r3, lr, r3
	str	r2, [r5, #16]
	lsl	r2, lr, r10
	umull	r3, r10, r3, r2
	add	r4, ip, #1
	mla	r10, ip, r10, r10
	umull	r3, r4, r3, r4
	str	r2, [r5, #8]
	add	r4, r4, r10
	b	.L195
.L197:
	.align	2
.L196:
	.word	furi_hal_spi_bus_handle_sd_fast
	.word	furi_hal_sd_spi_handle
	.word	-1061109757
	.word	sd_high_capacity
	.size	furi_hal_sd_info, .-furi_hal_sd_info
	.global	furi_hal_sd_spi_handle
	.section	.bss.furi_hal_sd_spi_handle,"aw",%nobits
	.align	2
	.type	furi_hal_sd_spi_handle, %object
	.size	furi_hal_sd_spi_handle, 4
furi_hal_sd_spi_handle:
	.space	4
	.section	.bss.sd_high_capacity,"aw",%nobits
	.type	sd_high_capacity, %object
	.size	sd_high_capacity, 1
sd_high_capacity:
	.space	1
