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
	.section	.text.sd_spi_write_byte.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_write_byte.part.0, %function
sd_spi_write_byte.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima51:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	sd_spi_write_byte.part.0, .-sd_spi_write_byte.part.0
	.thumb_set sd_spi_read_bytes_dma.part.0,sd_spi_write_byte.part.0
	.thumb_set sd_spi_read_byte.part.0,sd_spi_write_byte.part.0
	.thumb_set sd_spi_write_bytes.part.0,sd_spi_write_byte.part.0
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
	ldr	r0, .L10
	str	r3, [sp]
	ldr	r0, [r0]
	movs	r3, #1
	movs	r2, #0
	add	r1, sp, #15
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L8
	bl	sd_spi_write_byte.part.0
.L8:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L11:
	.align	2
.L10:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_write_byte, .-sd_spi_write_byte
	.section	.text.sd_spi_write_bytes,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_write_bytes, %function
sd_spi_write_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r1
	mov	r2, #1000
	mov	r1, r0
	ldr	r0, .L14
	str	r2, [sp]
	ldr	r0, [r0]
	movs	r2, #0
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L12
	bl	sd_spi_write_bytes.part.0
.L12:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L15:
	.align	2
.L14:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_write_bytes, .-sd_spi_write_bytes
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
	ldr	r0, .L18
	str	r3, [sp]
	ldr	r0, [r0]
	movs	r3, #1
	add	r2, sp, #15
	movs	r1, #0
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L17
	bl	sd_spi_read_byte.part.0
.L17:
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L19:
	.align	2
.L18:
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
.L22:
	bl	sd_spi_read_byte
	cmp	r0, #255
	bne	.L21
	subs	r4, r4, #1
	ands	r4, r4, #255
	bne	.L22
.L21:
	pop	{r4, pc}
	.size	sd_spi_wait_for_data_and_read, .-sd_spi_wait_for_data_and_read
	.section	.text.sd_spi_send_cmd,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_send_cmd, %function
sd_spi_send_cmd:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	orr	r1, r1, #64
	strb	r1, [sp]
	lsrs	r1, r2, #24
	strb	r1, [sp, #1]
	lsrs	r1, r2, #16
	strb	r1, [sp, #2]
	orr	r3, r3, #1
	lsrs	r1, r2, #8
	ldrb	r4, [sp, #32]	@ zero_extendqisi2
	strb	r1, [sp, #3]
	mov	r6, r0
	strb	r2, [sp, #4]
	strb	r3, [sp, #5]
	bl	sd_spi_select_card
	movs	r1, #6
	mov	r0, sp
	bl	sd_spi_write_bytes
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
	add	sp, sp, #8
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
	.size	sd_spi_send_cmd, .-sd_spi_send_cmd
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
	add	r0, sp, #8
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #255
	movs	r1, #13
	bl	sd_spi_send_cmd
	bl	sd_spi_deselect_card_and_purge
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	ldrb	r3, [sp, #9]	@ zero_extendqisi2
	orrs	r4, r0, r3
	bne	.L37
	bl	furi_get_tick
	mov	r3, r0
	mov	r0, r4
.L36:
	ldr	r2, .L38
	str	r3, [r2]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L37:
	movs	r3, #0
	mov	r0, #-1
	b	.L36
.L39:
	.align	2
.L38:
	.word	sd_last_ok
	.size	sd_spi_get_card_state, .-sd_spi_get_card_state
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
	ldr	r1, .L45
	mov	r0, r6
	bl	furi_hal_cortex_timer_get
.L42:
	bl	sd_spi_read_byte
	mov	r5, r0
	ldm	r6, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cbnz	r0, .L43
	cmp	r5, r4
	bne	.L42
.L40:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L43:
	mvn	r0, #1
	b	.L40
.L46:
	.align	2
.L45:
	.word	1000000
	.size	sd_spi_wait_for_data.constprop.0, .-sd_spi_wait_for_data.constprop.0
	.section	.text.sd_spi_read_bytes_dma.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_read_bytes_dma.constprop.0, %function
sd_spi_read_bytes_dma.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, #2000
	mov	r2, r0
	ldr	r0, .L49
	str	r3, [sp]
	ldr	r0, [r0]
	mov	r3, #512
	movs	r1, #0
	bl	furi_hal_spi_bus_trx_dma
	cbnz	r0, .L47
	bl	sd_spi_read_bytes_dma.part.0
.L47:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L50:
	.align	2
.L49:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_read_bytes_dma.constprop.0, .-sd_spi_read_bytes_dma.constprop.0
	.section	.rodata.sd_device_access.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"CMD18 failed\000"
.LC3:
	.ascii	"SdSpi\000"
	.section	.text.sd_device_access,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_device_access, %function
sd_device_access:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r7, .L93
	ldr	r9, .L93+28
	sub	sp, sp, #36
	mov	r5, r0
	mov	r0, r7
	str	r3, [sp, #12]
	mov	r4, r1
	mov	r6, r2
	bl	furi_hal_spi_acquire
	ldr	r3, [sp, #12]
	str	r7, [r9]
	ldr	r7, .L93+4
	cmp	r3, #0
	beq	.L52
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbnz	r3, .L53
	lsls	r4, r4, #9
.L53:
	mov	r10, #0
.L54:
	cbnz	r6, .L63
.L64:
	add	r5, sp, #24
	ldr	r1, .L93+8
	mov	r0, r5
	bl	furi_hal_cortex_timer_get
.L80:
	bl	sd_spi_get_card_state
	mov	r4, r0
	ldm	r5, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L78
	ldr	r3, [sp, #12]
	cbz	r3, .L79
	bl	sector_cache_init
.L79:
	mvn	r4, #1
	b	.L59
.L63:
	movs	r1, #24
	str	r10, [sp]
	movs	r3, #255
	mov	r2, r4
	add	r0, sp, r1
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #24]	@ zero_extendqisi2
	cmp	r8, #0
	beq	.L55
.L91:
	bl	sd_spi_deselect_card_and_purge
	mov	r4, #-1
.L59:
	movs	r3, #0
	ldr	r0, .L93
	str	r3, [r9]
	bl	furi_hal_spi_release
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L55:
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
	cbnz	r0, .L57
	mov	ip, #2
	.syntax unified
	sukima540:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	mov	r8, r0
	and	r8, r8, #31
	bl	sd_spi_read_byte
	cmp	r8, #5
	bne	.L91
	bl	sd_spi_deselect_card
	bl	sd_spi_select_card
	movs	r0, #255
	bl	sd_spi_wait_for_data.constprop.0
	cmp	r0, #0
	bne	.L91
	bl	sd_spi_deselect_card_and_purge
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbz	r3, .L61
	adds	r4, r4, #1
.L62:
	subs	r6, r6, #1
	add	r5, r5, #512
	b	.L54
.L61:
	add	r4, r4, #512
	b	.L62
.L52:
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbnz	r3, .L65
	lsls	r4, r4, #9
.L65:
	cmp	r6, #1
	bls	.L66
	ldr	r3, .L93+12
	ldrb	r8, [r3]	@ zero_extendqisi2
	cmp	r8, #0
	bne	.L66
	movs	r3, #255
	str	r8, [sp]
	mov	r2, r4
	movs	r1, #18
	add	r0, sp, #16
	bl	sd_spi_send_cmd
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	cbz	r3, .L82
.L92:
	bl	sd_spi_deselect_card_and_purge
.L68:
	ldr	r2, .L93+16
	ldr	r1, .L93+20
	movs	r0, #3
	bl	furi_log_print_format
	ldr	r2, .L93+12
	movs	r3, #1
	strb	r3, [r2]
.L66:
	mov	r8, #0
.L71:
	cmp	r6, #0
	beq	.L64
	movs	r3, #255
	str	r8, [sp]
	mov	r2, r4
	movs	r1, #17
	add	r0, sp, #24
	bl	sd_spi_send_cmd
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L91
	movs	r0, #254
	bl	sd_spi_wait_for_data.constprop.0
	cmp	r0, #0
	bne	.L91
	mov	r0, r5
	bl	sd_spi_read_bytes_dma.constprop.0
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbz	r3, .L74
	adds	r4, r4, #1
.L75:
	bl	sd_spi_deselect_card_and_purge
	subs	r6, r6, #1
	add	r5, r5, #512
	b	.L71
.L82:
	mov	r10, r6
	mov	fp, r5
.L67:
	movs	r0, #254
	bl	sd_spi_wait_for_data.constprop.0
	cbnz	r0, .L69
	mov	r0, fp
	bl	sd_spi_read_bytes_dma.constprop.0
	bl	sd_spi_read_byte
	bl	sd_spi_read_byte
	subs	r10, r10, #1
	add	fp, fp, #512
	bne	.L67
	mov	r8, #1
.L69:
	ldr	r3, .L93+24
	ldr	r0, [r3]	@ unaligned
	ldrh	r2, [r3, #4]	@ unaligned
	str	r0, [sp, #24]
	ldrb	r3, [r3, #6]	@ zero_extendqisi2
	strh	r2, [sp, #28]	@ unaligned
	movs	r1, #7
	add	r0, sp, #24
	strb	r3, [sp, #30]
	bl	sd_spi_write_bytes
	bl	sd_spi_wait_for_data_and_read
	movs	r0, #255
	bl	sd_spi_wait_for_data.constprop.0
	cmp	r0, #0
	bne	.L92
	bl	sd_spi_deselect_card_and_purge
	cmp	r8, #0
	bne	.L64
	b	.L68
.L74:
	add	r4, r4, #512
	b	.L75
.L78:
	cmp	r4, #0
	bne	.L80
	b	.L59
.L94:
	.align	2
.L93:
	.word	furi_hal_spi_bus_handle_sd_fast
	.word	sd_high_capacity
	.word	1000000
	.word	sd_single_block_only
	.word	.LC2
	.word	.LC3
	.word	.LANCHOR0
	.word	furi_hal_sd_spi_handle
	.size	sd_device_access, .-sd_device_access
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
	ldr	r0, .L96
	movs	r2, #1
	mov	r1, r3
	b	furi_hal_gpio_init
.L97:
	.align	2
.L96:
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
	ldr	r3, .L99
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bx	lr
.L100:
	.align	2
.L99:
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
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r7, .L145
	ldr	r3, .L145+4
	ldr	r4, .L145+8
	sub	sp, sp, #36
	mov	r6, r0
	movs	r5, #0
	mov	r0, r7
	str	r5, [r3]
	bl	furi_hal_spi_acquire
	str	r7, [r4]
	cmp	r6, #0
	beq	.L103
	ldr	r3, .L145+12
	movs	r6, #16
	strb	r5, [r3]
	bl	furi_hal_power_disable_external_3_3v
	ldr	r0, [r4]
	str	r6, [sp]
	mov	r2, r5
	ldr	r0, [r0, #8]
	movs	r3, #3
	movs	r1, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r4]
	str	r6, [sp]
	mov	r2, r5
	ldr	r0, [r0, #12]
	movs	r3, #3
	movs	r1, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r4]
	str	r6, [sp]
	mov	r2, r5
	ldr	r0, [r0, #16]
	ldr	r5, .L145+16
	movs	r3, #3
	movs	r1, #1
	bl	furi_hal_gpio_init_ex
	bl	sd_spi_select_card
	ldr	r3, [r4]
	ldr	r2, [r3, #8]
	ldr	r1, [r2]
	ldrh	r2, [r2, #4]
	lsls	r2, r2, r6
	str	r2, [r1, #24]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #16]
	ldr	r1, [r2]
	ldrh	r2, [r2, #4]
	lsls	r2, r2, r6
	str	r2, [r1, #24]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, r6
	movs	r1, #2
	str	r3, [r2, #24]
	mov	r0, r5
	bl	furi_hal_gpio_init_simple
	ldrh	r3, [r5, #4]
	ldr	r2, [r5]
	lsls	r3, r3, r6
	str	r3, [r2, #24]
	movs	r0, #250
	bl	furi_delay_ms
	movs	r5, #5
	bl	sd_spi_deselect_card
	ldr	r0, [r4]
	str	r5, [sp]
	movs	r3, #3
	mov	r1, r3
	ldr	r0, [r0, #8]
	movs	r2, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r4]
	str	r5, [sp]
	movs	r3, #3
	mov	r1, r3
	ldr	r0, [r0, #12]
	movs	r2, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, [r4]
	str	r5, [sp]
	movs	r3, #3
	ldr	r0, [r0, #16]
	movs	r2, #1
	mov	r1, r3
	bl	furi_hal_gpio_init_ex
	bl	furi_hal_sd_presence_init
	bl	furi_hal_power_enable_external_3_3v
	movs	r0, #100
	bl	furi_delay_ms
.L103:
	bl	sd_spi_deselect_card
	movs	r5, #80
.L104:
	movs	r0, #255
	subs	r5, r5, #1
	bl	sd_spi_write_byte
	ands	r5, r5, #255
	bne	.L104
	ldr	r7, .L145+20
	movs	r6, #128
.L106:
	movs	r5, #100
	mov	r9, #0
.L108:
	movs	r2, #0
	movs	r3, #149
	mov	r1, r2
	add	r0, sp, #16
	str	r9, [sp]
	subs	r5, r5, #1
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #16]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	ands	r5, r5, #255
	bne	.L105
.L113:
	subs	r6, r6, #1
	ands	r6, r6, #255
	bne	.L106
	mov	r5, #-1
.L107:
	movs	r3, #0
	ldr	r0, .L145
	str	r3, [r4]
	bl	furi_hal_spi_release
	bl	sector_cache_init
	mov	r0, r5
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L105:
	cmp	r8, #1
	bne	.L108
	movs	r3, #5
	str	r3, [sp]
	mov	r2, #426
	movs	r3, #135
	movs	r1, #8
	add	r0, sp, #16
	bl	sd_spi_send_cmd
	ldrb	r5, [sp, #16]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	ands	r9, r5, #4
	beq	.L109
	movs	r5, #100
	mov	r8, #0
.L111:
	movs	r3, #255
	movs	r2, #0
	movs	r1, #55
	add	r0, sp, #8
	str	r8, [sp]
	bl	sd_spi_send_cmd
	subs	r5, r5, #1
	bl	sd_spi_deselect_card_and_purge
	movs	r3, #255
	movs	r2, #0
	movs	r1, #41
	add	r0, sp, #24
	str	r8, [sp]
	bl	sd_spi_send_cmd
	bl	sd_spi_deselect_card_and_purge
	ands	r5, r5, #255
	beq	.L113
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L111
	movs	r3, #0
	b	.L118
.L109:
	cmp	r5, #1
	bne	.L113
	movs	r5, #100
.L115:
	movs	r3, #255
	movs	r2, #0
	movs	r1, #55
	add	r0, sp, #8
	str	r9, [sp]
	bl	sd_spi_send_cmd
	subs	r5, r5, #1
	bl	sd_spi_deselect_card_and_purge
	movs	r3, #255
	mov	r2, #1073741824
	movs	r1, #41
	add	r0, sp, #24
	str	r9, [sp]
	bl	sd_spi_send_cmd
	ldrb	r8, [sp, #24]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	ands	r5, r5, #255
	beq	.L113
	cmp	r8, #1
	beq	.L115
	tst	r8, #4
	beq	.L116
	movs	r5, #100
	mov	r8, #0
.L117:
	movs	r3, #255
	movs	r2, #0
	movs	r1, #55
	add	r0, sp, #24
	str	r8, [sp]
	bl	sd_spi_send_cmd
	ldrb	r9, [sp, #24]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	cmp	r9, #1
	bne	.L113
	movs	r3, #255
	movs	r2, #0
	movs	r1, #41
	add	r0, sp, #24
	str	r8, [sp]
	subs	r5, r5, #1
	bl	sd_spi_send_cmd
	ldrb	r9, [sp, #24]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	ands	r5, r5, #255
	beq	.L113
	cmp	r9, #1
	beq	.L117
.L116:
	movs	r3, #3
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #255
	movs	r1, #58
	add	r0, sp, #16
	bl	sd_spi_send_cmd
	ldrb	r5, [sp, #16]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	cmp	r5, #0
	bne	.L113
	ldrb	r3, [sp, #17]	@ zero_extendqisi2
	ubfx	r3, r3, #6, #1
.L118:
	strb	r3, [r7]
	movs	r1, #16
	movs	r3, #0
	str	r3, [sp]
	mov	r2, #512
	movs	r3, #255
	add	r0, sp, r1
	bl	sd_spi_send_cmd
	ldrb	r5, [sp, #16]	@ zero_extendqisi2
	bl	sd_spi_deselect_card_and_purge
	cmp	r5, #0
	beq	.L107
	b	.L113
.L146:
	.align	2
.L145:
	.word	furi_hal_spi_bus_handle_sd_slow
	.word	sd_last_ok
	.word	furi_hal_sd_spi_handle
	.word	sd_single_block_only
	.word	gpio_sdcard_cd
	.word	sd_high_capacity
	.size	furi_hal_sd_init, .-furi_hal_sd_init
	.section	.text.sd_access_with_retries,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_access_with_retries, %function
sd_access_with_retries:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	mov	r8, r3
	bl	sd_device_access
	mov	r9, #9
	mov	r4, r0
.L148:
	cbnz	r4, .L150
.L147:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L153:
	and	r0, r9, #1
	bl	furi_hal_sd_init
	add	r9, r9, #-1
	mov	r4, r0
	cbz	r0, .L149
	uxtb	r9, r9
.L150:
	cmp	r9, #255
	beq	.L147
	bl	furi_hal_sd_is_present
	cmp	r0, #0
	bne	.L153
	b	.L147
.L149:
	mov	r3, r8
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	sd_device_access
	uxtb	r9, r9
	mov	r4, r0
	b	.L148
	.size	sd_access_with_retries, .-sd_access_with_retries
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
	ldr	r4, .L167
	ldr	r3, [r4]
	cbnz	r3, .L161
.L163:
	ldr	r5, .L167+4
	ldr	r6, .L167+8
	mov	r0, r5
	bl	furi_hal_spi_acquire
	str	r5, [r6]
	bl	sd_spi_get_card_state
	movs	r3, #0
	mov	r4, r0
	mov	r0, r5
	str	r3, [r6]
	bl	furi_hal_spi_release
.L160:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L161:
	bl	furi_get_tick
	ldr	r3, [r4]
	subs	r0, r0, r3
	cmp	r0, #99
	bhi	.L163
	bl	furi_hal_sd_is_present
	cmp	r0, #0
	beq	.L163
	movs	r4, #0
	b	.L160
.L168:
	.align	2
.L167:
	.word	sd_last_ok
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
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L170
	mov	ip, #2
	.syntax unified
	sukima1237:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L170:
	cmp	r2, #1
	bne	.L171
	mov	r0, r1
	bl	sector_cache_get
	mov	r3, r0
	cbnz	r0, .L172
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	sd_access_with_retries
	cbnz	r0, .L169
	mov	r1, r4
	mov	r0, r5
	bl	sector_cache_put
	b	.L175
.L172:
	mov	r1, r0
	mov	r2, #512
	mov	r0, r4
	bl	memcpy
.L175:
	movs	r0, #0
.L169:
	pop	{r4, r5, r6, pc}
.L171:
	pop	{r4, r5, r6, lr}
	movs	r3, #0
	b	sd_access_with_retries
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
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L177
	mov	ip, #2
	.syntax unified
	sukima1298:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L177:
	add	r1, r1, r2
	mov	r0, r4
	bl	sector_cache_invalidate_range
	mov	r2, r6
	mov	r1, r4
	mov	r0, r5
	movs	r3, #1
	pop	{r4, r5, r6, lr}
	b	sd_access_with_retries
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
	cbnz	r0, .L179
	mov	ip, #2
	.syntax unified
	sukima1327:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L179:
	ldr	r4, .L195
	mov	r0, r4
	bl	furi_hal_spi_acquire
	ldr	r3, .L195+4
	movs	r2, #0
	str	r4, [r3]
	movs	r1, #9
	movs	r3, #255
	str	r2, [sp]
	add	r0, sp, #32
	bl	sd_spi_send_cmd
	ldrb	r3, [sp, #32]	@ zero_extendqisi2
	cbz	r3, .L180
.L182:
	bl	sd_spi_deselect_card_and_purge
	mov	r6, #-1
.L181:
	ldr	r3, .L195+4
	ldr	r0, .L195
	movs	r2, #0
	str	r2, [r3]
	bl	furi_hal_spi_release
	mov	r0, r6
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L180:
	movs	r0, #254
	bl	sd_spi_wait_for_data.constprop.0
	mov	r4, r0
	cmp	r0, #0
	bne	.L182
	add	r6, sp, #72
.L183:
	bl	sd_spi_read_byte
	adds	r4, r4, #1
	uxth	r4, r4
	cmp	r4, #16
	strb	r0, [r6], #1
	bne	.L183
	ldr	fp, .L195+12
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
	bne	.L184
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
	ldr	r1, .L195+8
	ands	r1, r1, r2
	orrs	r3, r3, r1
	str	r3, [sp, #56]
	ldrb	r3, [sp, #60]	@ zero_extendqisi2
	bfi	r3, r0, #0, #3
	strb	r3, [sp, #60]
.L185:
	bl	sd_spi_deselect_card_and_purge
	movs	r2, #0
	movs	r3, #255
	str	r2, [sp]
	movs	r1, #10
	add	r0, sp, #24
	bl	sd_spi_send_cmd
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L182
	movs	r0, #254
	bl	sd_spi_wait_for_data.constprop.0
	mov	r6, r0
	cmp	r0, #0
	bne	.L182
	add	r7, sp, #32
.L189:
	bl	sd_spi_read_byte
	subs	r4, r4, #1
	uxth	r4, r4
	strb	r0, [r7], #1
	cmp	r4, #0
	bne	.L189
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
	beq	.L190
	mov	r3, #512
	str	r3, [r5, #16]
	str	r3, [r5, #8]
	ldr	r3, [sp, #56]
	ubfx	r3, r3, #6, #22
	adds	r3, r3, #1
	lsls	r4, r4, #19
	orr	r4, r4, r3, lsr #13
	lsls	r3, r3, #19
.L194:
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
	b	.L181
.L184:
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
	b	.L185
.L190:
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
	b	.L194
.L196:
	.align	2
.L195:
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
	.section	.bss.sd_last_ok,"aw",%nobits
	.align	2
	.type	sd_last_ok, %object
	.size	sd_last_ok, 4
sd_last_ok:
	.space	4
	.section	.bss.sd_single_block_only,"aw",%nobits
	.type	sd_single_block_only, %object
	.size	sd_single_block_only, 1
sd_single_block_only:
	.space	1
	.section	.bss.sd_high_capacity,"aw",%nobits
	.type	sd_high_capacity, %object
	.size	sd_high_capacity, 1
sd_high_capacity:
	.space	1
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC1:
	.ascii	"L\000\000\000\000\377\377"
