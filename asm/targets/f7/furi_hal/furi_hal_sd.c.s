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
	.section	.text.sd_spi_read_byte_fast,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_read_byte_fast, %function
sd_spi_read_byte_fast:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L10
	ldr	r3, [r3]
	ldr	r3, [r3]
	ldr	r3, [r3]
.L2:
	ldr	r2, [r3, #8]
	lsls	r0, r2, #30
	bpl	.L2
	movs	r2, #255
	strb	r2, [r3, #12]
.L3:
	ldr	r2, [r3, #8]
	lsls	r1, r2, #31
	bpl	.L3
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	uxtb	r0, r0
.L4:
	ldr	r2, [r3, #8]
	lsls	r2, r2, #24
	bmi	.L4
	bx	lr
.L11:
	.align	2
.L10:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_read_byte_fast, .-sd_spi_read_byte_fast
	.section	.text.sd_spi_init_pins,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_init_pins, %function
sd_spi_init_pins:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r3, .L15
	ldr	r3, [r3]
	sub	sp, sp, #24
	mov	r7, r2
	ldr	r2, [r3, #8]
	str	r2, [sp, #12]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #16]
	str	r2, [sp, #16]
	mov	r5, r0
	mov	r6, r1
	str	r3, [sp, #20]
	movs	r4, #0
	add	r8, sp, #12
.L13:
	str	r7, [sp]
	ldr	r0, [r8, r4, lsl #2]
	movs	r3, #3
	mov	r2, r6
	mov	r1, r5
	adds	r4, r4, #1
	bl	furi_hal_gpio_init_ex
	cmp	r4, #3
	bne	.L13
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L16:
	.align	2
.L15:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_init_pins, .-sd_spi_init_pins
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
	ldr	r3, .L18
	ldr	r3, [r3]
	ldr	r3, [r3, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_deselect_card, .-sd_spi_deselect_card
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
	b	sd_spi_read_byte_fast
	.size	sd_spi_deselect_card_and_purge, .-sd_spi_deselect_card_and_purge
	.section	.text.sd_spi_wait_for_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_wait_for_data, %function
sd_spi_wait_for_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r1, .L26
	ldr	r5, .L26+4
	mov	r4, r0
	mov	r0, sp
	bl	furi_hal_cortex_timer_get
.L23:
	bl	sd_spi_read_byte_fast
	ldr	r2, [sp]
	ldr	r3, [r5, #4]
	subs	r3, r3, r2
	ldr	r2, [sp, #4]
	cmp	r3, r2
	bcs	.L24
	cmp	r0, r4
	bne	.L23
	movs	r0, #1
.L22:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L24:
	movs	r0, #0
	b	.L22
.L27:
	.align	2
.L26:
	.word	1000000
	.word	-536866816
	.size	sd_spi_wait_for_data, .-sd_spi_wait_for_data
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
	ldr	r3, .L29
	ldr	r3, [r3]
	ldr	r3, [r3, #20]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	movs	r0, #10
	b	furi_delay_us
.L30:
	.align	2
.L29:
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
	sukima197:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	sd_spi_write_byte.part.0, .-sd_spi_write_byte.part.0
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
	ldr	r0, .L34
	str	r3, [sp]
	ldr	r0, [r0]
	movs	r3, #1
	movs	r2, #0
	add	r1, sp, #15
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L32
	bl	sd_spi_write_byte.part.0
.L32:
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L35:
	.align	2
.L34:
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
	ldr	r0, .L38
	str	r2, [sp]
	ldr	r0, [r0]
	movs	r2, #0
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L36
	bl	sd_spi_write_bytes.part.0
.L36:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L39:
	.align	2
.L38:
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
	ldr	r0, .L42
	str	r3, [sp]
	ldr	r0, [r0]
	movs	r3, #1
	add	r2, sp, #15
	movs	r1, #0
	bl	furi_hal_spi_bus_trx
	cbnz	r0, .L41
	bl	sd_spi_read_byte.part.0
.L41:
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L43:
	.align	2
.L42:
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
.L46:
	bl	sd_spi_read_byte
	cmp	r0, #255
	bne	.L45
	subs	r4, r4, #1
	ands	r4, r4, #255
	bne	.L46
.L45:
	pop	{r4, pc}
	.size	sd_spi_wait_for_data_and_read, .-sd_spi_wait_for_data_and_read
	.section	.text.sd_spi_send_cmd,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_send_cmd, %function
sd_spi_send_cmd:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	orr	r0, r0, #64
	rev	r1, r1
	mov	r4, r3
	strb	r2, [sp, #5]
	strb	r0, [sp]
	str	r1, [sp, #1]	@ unaligned
	bl	sd_spi_select_card
	movs	r1, #6
	mov	r0, sp
	bl	sd_spi_write_bytes
	bl	sd_spi_wait_for_data_and_read
	mov	r5, r0
	cbz	r4, .L48
	bl	sd_spi_read_byte
	orr	r5, r5, r0, lsl #8
.L50:
	subs	r4, r4, #1
	bne	.L51
.L48:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L51:
	bl	sd_spi_read_byte
	b	.L50
	.size	sd_spi_send_cmd, .-sd_spi_send_cmd
	.section	.text.sd_spi_read_block,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_read_block, %function
sd_spi_read_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, #2000
	mov	r2, r0
	ldr	r0, .L57
	str	r3, [sp]
	ldr	r0, [r0]
	mov	r3, #512
	movs	r1, #0
	bl	furi_hal_spi_bus_trx_dma
	cbnz	r0, .L56
	mov	ip, #2
	.syntax unified
	sukima403:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	bl	sd_spi_read_byte_fast
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	b	sd_spi_read_byte_fast
.L58:
	.align	2
.L57:
	.word	furi_hal_sd_spi_handle
	.size	sd_spi_read_block, .-sd_spi_read_block
	.section	.text.sd_spi_read_register,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_read_register, %function
sd_spi_read_register:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, r5, r6, lr}
	movs	r2, #255
	mov	r4, r1
	mov	r1, r3
	bl	sd_spi_send_cmd
	cbz	r0, .L60
.L62:
	movs	r5, #0
.L61:
	bl	sd_spi_deselect_card_and_purge
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L60:
	movs	r0, #254
	bl	sd_spi_wait_for_data
	mov	r5, r0
	cmp	r0, #0
	beq	.L62
	subs	r6, r4, #1
	adds	r4, r4, #15
.L63:
	bl	sd_spi_read_byte
	strb	r0, [r6, #1]!
	cmp	r6, r4
	bne	.L63
	bl	sd_spi_read_byte_fast
	bl	sd_spi_read_byte_fast
	b	.L61
	.size	sd_spi_read_register, .-sd_spi_read_register
	.section	.text.sd_spi_get_card_state,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_get_card_state, %function
sd_spi_get_card_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r3, #1
	movs	r2, #255
	movs	r1, #0
	movs	r0, #13
	bl	sd_spi_send_cmd
	mov	r4, r0
	bl	sd_spi_deselect_card_and_purge
	cbnz	r4, .L70
	bl	furi_get_tick
	mov	r3, r0
	mov	r0, r4
.L69:
	ldr	r2, .L71
	str	r3, [r2]
	pop	{r4, pc}
.L70:
	movs	r3, #0
	mov	r0, #-1
	b	.L69
.L72:
	.align	2
.L71:
	.word	sd_last_ok
	.size	sd_spi_get_card_state, .-sd_spi_get_card_state
	.section	.rodata.sd_device_access.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"CMD18 failed\000"
.LC2:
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
	ldr	r6, .L133
	sub	sp, sp, #36
	mov	r7, r0
	mov	r0, r6
	mov	r5, r2
	mov	r4, r1
	str	r3, [sp, #16]
	bl	furi_hal_spi_acquire
	ldr	r3, .L133+4
	ldr	r2, [sp, #16]
	str	r6, [r3]
	ldr	r3, .L133+8
	add	r10, r4, r5
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L74
	cmp	r3, #0
	ite	eq
	moveq	r9, #9
	movne	r9, #0
	mov	r6, r4
	mov	r8, r7
.L76:
	cmp	r6, r10
	bne	.L81
.L82:
	add	r8, sp, #24
	ldr	r1, .L133+12
	mov	r0, r8
	bl	furi_hal_cortex_timer_get
.L97:
	bl	sd_spi_get_card_state
	mov	r6, r0
	ldm	r8, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L103
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.L104
	bl	sector_cache_init
	mvn	r6, #1
.L105:
	subs	r1, r5, #1
	add	r1, r1, r4
	mov	r0, r4
	bl	sector_cache_invalidate_range
	b	.L110
.L81:
	movs	r3, #0
	movs	r2, #255
	lsl	r1, r6, r9
	movs	r0, #24
	bl	sd_spi_send_cmd
	mov	fp, r0
	cbz	r0, .L77
.L80:
	bl	sd_spi_deselect_card_and_purge
.L78:
	mov	r6, #-1
	b	.L105
.L77:
	movs	r0, #255
	bl	sd_spi_write_byte
	movs	r0, #255
	bl	sd_spi_write_byte
	movs	r0, #254
	bl	sd_spi_write_byte
	mov	r3, #2000
	ldr	r0, .L133+4
	str	r3, [sp]
	ldr	r0, [r0]
	mov	r3, #512
	mov	r2, fp
	mov	r1, r8
	bl	furi_hal_spi_bus_trx_dma
	cbnz	r0, .L79
	mov	ip, #2
	.syntax unified
	sukima612:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L79:
	bl	sd_spi_read_byte_fast
	bl	sd_spi_read_byte_fast
	bl	sd_spi_read_byte
	mov	fp, r0
	and	fp, fp, #31
	bl	sd_spi_read_byte
	cmp	fp, #5
	bne	.L80
	bl	sd_spi_deselect_card
	bl	sd_spi_select_card
	movs	r0, #255
	bl	sd_spi_wait_for_data
	mov	fp, r0
	bl	sd_spi_deselect_card_and_purge
	cmp	fp, #0
	beq	.L78
	add	r8, r8, #512
	adds	r6, r6, #1
	b	.L76
.L74:
	ldr	r1, .L133+16
	ldr	r8, .L133+32
	ldrb	r2, [r1]	@ zero_extendqisi2
	cmp	r3, #0
	sub	r0, r2, #8
	ite	eq
	moveq	r3, #9
	movne	r3, #0
	cmp	r0, #2
	it	ls
	addls	r2, r2, #1
	str	r3, [sp, #20]
	itt	ls
	movls	r3, r2
	strbls	r3, [r1]
	movs	r3, #1
	lsls	r3, r3, r2
	ldr	r2, .L133+20
	ldrb	r2, [r2]	@ zero_extendqisi2
	lsrs	r3, r3, #9
	strb	r3, [r8]
	cbnz	r2, .L86
	rsb	r2, r10, #0
	and	r2, r2, #63
	uxtb	r3, r3
	cmp	r2, r3
	it	cc
	strbcc	r2, [r8]
	ldrb	r6, [r8]	@ zero_extendqisi2
	add	r6, r6, r5
	cmp	r6, #1
	bls	.L86
	ldr	r1, [sp, #20]
	movs	r3, #0
	movs	r2, #255
	lsl	r1, r4, r1
	movs	r0, #18
	bl	sd_spi_send_cmd
	cbz	r0, .L89
.L132:
	bl	sd_spi_deselect_card_and_purge
.L90:
	ldr	r2, .L133+24
	ldr	r1, .L133+28
	movs	r0, #3
	bl	furi_log_print_format
	ldr	r2, .L133+20
	movs	r3, #1
	strb	r3, [r2]
.L86:
	movs	r3, #0
	strb	r3, [r8]
	mov	r6, r4
	mov	r8, r7
.L98:
	cmp	r6, r10
	beq	.L82
	ldr	r1, [sp, #20]
	movs	r3, #0
	movs	r2, #255
	lsl	r1, r6, r1
	movs	r0, #17
	bl	sd_spi_send_cmd
	cmp	r0, #0
	beq	.L99
.L101:
	bl	sd_spi_deselect_card_and_purge
	mov	r6, #-1
.L100:
	ldr	r3, .L133+32
	ldrb	r0, [r3]	@ zero_extendqisi2
	add	r0, r0, r5
	add	r0, r0, r4
	movs	r1, #0
	b	.L109
.L89:
	ldrb	r3, [r8]	@ zero_extendqisi2
	cmp	r6, r3
	bhi	.L113
	mov	r9, r7
.L95:
	mov	r0, r6
	bl	sector_cache_claim
	mov	fp, r9
	mov	r9, r0
.L91:
	cmp	r9, #0
	bne	.L92
.L94:
	ldrb	r9, [r8]	@ zero_extendqisi2
	cmp	r9, r6
	ite	cc
	movcc	r3, #0
	movcs	r3, #1
	str	r3, [sp, #12]
	movs	r3, #0
	strb	r3, [r8]
	ldr	r3, .L133+36
	movs	r2, #1
	strb	r2, [r3]
.L93:
	ldr	r3, .L133+40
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
	bl	sd_spi_wait_for_data
	cmp	r0, #0
	beq	.L132
	bl	sd_spi_deselect_card_and_purge
	ldr	r3, [sp, #12]
	cmp	r3, #0
	beq	.L90
	b	.L82
.L113:
	mov	fp, r7
	mov	r9, r7
	b	.L91
.L92:
	movs	r0, #254
	bl	sd_spi_wait_for_data
	str	r0, [sp, #12]
	mov	r3, r0
	cmp	r0, #0
	beq	.L94
	mov	r0, r9
	bl	sd_spi_read_block
	subs	r6, r6, #1
	add	r9, fp, #512
	beq	.L93
	ldrb	r2, [r8]	@ zero_extendqisi2
	cmp	r6, r2
	bls	.L95
	mov	fp, r9
	b	.L92
.L99:
	movs	r0, #254
	bl	sd_spi_wait_for_data
	cmp	r0, #0
	beq	.L101
	mov	r0, r8
	bl	sd_spi_read_block
	add	r8, r8, #512
	bl	sd_spi_deselect_card_and_purge
	adds	r6, r6, #1
	b	.L98
.L103:
	cmp	r6, #0
	bne	.L97
	ldr	r3, [sp, #16]
	cbnz	r3, .L107
	cmp	r5, #1
	ldr	r8, .L133+32
	bne	.L108
	mov	r1, r7
	mov	r0, r4
	bl	sector_cache_put
	ldrb	r1, [r8]	@ zero_extendqisi2
	adds	r0, r1, #1
	add	r0, r0, r4
.L109:
	bl	sector_cache_publish
.L110:
	ldr	r2, .L133+4
	ldr	r0, .L133
	movs	r3, #0
	str	r3, [r2]
	bl	furi_hal_spi_release
	mov	r0, r6
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L104:
	mvn	r6, #1
	b	.L100
.L108:
	ldrb	r1, [r8]	@ zero_extendqisi2
	adds	r3, r5, r1
	adds	r0, r3, r4
	b	.L109
.L107:
	mov	r2, r7
	mov	r1, r5
	mov	r0, r4
	bl	sector_cache_update_range
	b	.L110
.L134:
	.align	2
.L133:
	.word	furi_hal_spi_bus_handle_sd_fast
	.word	furi_hal_sd_spi_handle
	.word	sd_high_capacity
	.word	1000000
	.word	sd_run
	.word	sd_single_block_only
	.word	.LC1
	.word	.LC2
	.word	sd_ahead
	.word	sd_ahead_failed
	.word	.LANCHOR0
	.size	sd_device_access, .-sd_device_access
	.section	.text.sd_spi_leave_idle_state,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_spi_leave_idle_state, %function
sd_spi_leave_idle_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r7, r1
	movs	r5, #100
.L138:
	movs	r3, #0
	movs	r2, #255
	mov	r1, r3
	movs	r0, #55
	bl	sd_spi_send_cmd
	mov	r4, r0
	bl	sd_spi_deselect_card_and_purge
	cbz	r7, .L136
	cmp	r4, #1
	bne	.L137
.L136:
	movs	r3, #0
	movs	r2, #255
	mov	r1, r6
	movs	r0, #41
	bl	sd_spi_send_cmd
	subs	r5, r5, #1
	mov	r4, r0
	bl	sd_spi_deselect_card_and_purge
	ands	r5, r5, #255
	beq	.L137
	cmp	r4, #1
	beq	.L138
.L135:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L137:
	movs	r4, #1
	b	.L135
	.size	sd_spi_leave_idle_state, .-sd_spi_leave_idle_state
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
	ldr	r0, .L149
	movs	r2, #1
	mov	r1, r3
	b	furi_hal_gpio_init
.L150:
	.align	2
.L149:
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
	ldr	r3, .L152
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bx	lr
.L153:
	.align	2
.L152:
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L181
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, .L181+4
	ldr	r6, .L181+8
	movs	r4, #0
	str	r4, [r3]
	ldr	r3, .L181+12
	mov	r5, r0
	mov	r0, r7
	strb	r4, [r3]
	bl	furi_hal_spi_acquire
	str	r7, [r6]
	cmp	r5, #0
	beq	.L156
	ldr	r3, .L181+16
	strb	r4, [r3]
	ldr	r3, .L181+20
	strb	r4, [r3]
	bl	furi_hal_power_disable_external_3_3v
	mov	r1, r4
	movs	r2, #16
	movs	r0, #1
	bl	sd_spi_init_pins
	bl	sd_spi_select_card
	ldr	r3, [r6]
	ldr	r4, .L181+24
	ldr	r2, [r3, #8]
	ldr	r1, [r2]
	ldrh	r2, [r2, #4]
	lsls	r2, r2, #16
	str	r2, [r1, #24]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #16]
	ldr	r1, [r2]
	ldrh	r2, [r2, #4]
	lsls	r2, r2, #16
	str	r2, [r1, #24]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	movs	r1, #2
	str	r3, [r2, #24]
	mov	r0, r4
	bl	furi_hal_gpio_init_simple
	ldrh	r3, [r4, #4]
	ldr	r2, [r4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	movs	r0, #250
	bl	furi_delay_ms
	bl	sd_spi_deselect_card
	movs	r0, #3
	movs	r2, #5
	movs	r1, #1
	bl	sd_spi_init_pins
	bl	furi_hal_sd_presence_init
	bl	furi_hal_power_enable_external_3_3v
	movs	r0, #100
	bl	furi_delay_ms
.L156:
	bl	sd_spi_deselect_card
	movs	r4, #80
.L157:
	movs	r0, #255
	subs	r4, r4, #1
	bl	sd_spi_write_byte
	ands	r4, r4, #255
	bne	.L157
	ldr	r7, .L181+28
	movs	r5, #128
.L159:
	movs	r4, #100
.L161:
	movs	r3, #0
	movs	r2, #149
	mov	r1, r3
	mov	r0, r3
	bl	sd_spi_send_cmd
	subs	r4, r4, #1
	mov	r8, r0
	bl	sd_spi_deselect_card_and_purge
	ands	r4, r4, #255
	bne	.L158
.L163:
	subs	r5, r5, #1
	ands	r5, r5, #255
	bne	.L159
	mov	r4, #-1
.L160:
	bl	sector_cache_init
	movs	r3, #0
	ldr	r0, .L181+4
	str	r3, [r6]
	bl	furi_hal_spi_release
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L158:
	cmp	r8, #1
	bne	.L161
	movs	r3, #4
	movs	r2, #135
	mov	r1, #426
	movs	r0, #8
	bl	sd_spi_send_cmd
	mov	r4, r0
	bl	sd_spi_deselect_card_and_purge
	ands	r8, r4, #4
	beq	.L162
	movs	r1, #0
	mov	r0, r1
	bl	sd_spi_leave_idle_state
	cmp	r0, #1
	beq	.L163
	movs	r4, #0
.L164:
	movs	r3, #0
	movs	r2, #255
	mov	r1, #512
	movs	r0, #16
	strb	r4, [r7]
	bl	sd_spi_send_cmd
	mov	r4, r0
	bl	sd_spi_deselect_card_and_purge
	cmp	r4, #0
	beq	.L160
	b	.L163
.L162:
	uxtb	r4, r4
	cmp	r4, #1
	bne	.L163
	mov	r1, r8
	mov	r0, #1073741824
	bl	sd_spi_leave_idle_state
	lsls	r3, r0, #29
	bpl	.L165
	mov	r1, r4
	mov	r0, r8
	bl	sd_spi_leave_idle_state
.L165:
	cmp	r0, #1
	beq	.L163
	movs	r3, #4
	movs	r2, #255
	movs	r1, #0
	movs	r0, #58
	bl	sd_spi_send_cmd
	mov	r4, r0
	bl	sd_spi_deselect_card_and_purge
	uxtb	r3, r4
	cmp	r3, #0
	bne	.L163
	ubfx	r4, r4, #14, #1
	b	.L164
.L182:
	.align	2
.L181:
	.word	sd_last_ok
	.word	furi_hal_spi_bus_handle_sd_slow
	.word	furi_hal_sd_spi_handle
	.word	sd_run
	.word	sd_single_block_only
	.word	sd_ahead_failed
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
.L184:
	cbnz	r4, .L186
.L183:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L189:
	and	r0, r9, #1
	bl	furi_hal_sd_init
	add	r9, r9, #-1
	mov	r4, r0
	cbz	r0, .L185
	uxtb	r9, r9
.L186:
	cmp	r9, #255
	beq	.L183
	bl	furi_hal_sd_is_present
	cmp	r0, #0
	bne	.L189
	b	.L183
.L185:
	mov	r3, r8
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	sd_device_access
	uxtb	r9, r9
	mov	r4, r0
	b	.L184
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
	ldr	r4, .L203
	ldr	r3, [r4]
	cbnz	r3, .L197
.L199:
	ldr	r5, .L203+4
	ldr	r6, .L203+8
	mov	r0, r5
	bl	furi_hal_spi_acquire
	str	r5, [r6]
	bl	sd_spi_get_card_state
	movs	r3, #0
	mov	r4, r0
	mov	r0, r5
	str	r3, [r6]
	bl	furi_hal_spi_release
.L196:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L197:
	bl	furi_get_tick
	ldr	r3, [r4]
	subs	r0, r0, r3
	cmp	r0, #99
	bhi	.L199
	bl	furi_hal_sd_is_present
	cmp	r0, #0
	beq	.L199
	movs	r4, #0
	b	.L196
.L204:
	.align	2
.L203:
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
	mov	r4, r2
	mov	r6, r0
	cbnz	r0, .L206
	mov	ip, #2
	.syntax unified
	sukima1344:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L206:
	ldr	r0, .L223
	ldr	r3, .L223+4
	ldr	r5, [r0]
	cmp	r5, r1
	bne	.L207
	cmp	r2, #4
	bls	.L208
	movs	r1, #0
	add	r5, r5, r2
	strb	r1, [r3]
	str	r5, [r0]
.L213:
	mov	r1, r6
	subs	r0, r5, r4
	bl	sector_cache_get
	cbz	r0, .L212
	subs	r4, r4, #1
	add	r6, r6, #512
	bne	.L213
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L208:
	ldr	r2, .L223+8
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L207
	ldr	r2, .L223+12
	ldrb	r2, [r2]	@ zero_extendqisi2
	cbz	r2, .L210
.L207:
	movs	r2, #0
.L222:
	strb	r2, [r3]
.L211:
	adds	r5, r1, r4
	str	r5, [r0]
	cmp	r4, #0
	bne	.L213
.L212:
	mov	r2, r4
	subs	r1, r5, r4
	mov	r0, r6
	movs	r3, #0
	pop	{r4, r5, r6, lr}
	b	sd_access_with_retries
.L210:
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #7
	bhi	.L211
	adds	r2, r2, #1
	b	.L222
.L224:
	.align	2
.L223:
	.word	sd_next_sector
	.word	sd_run
	.word	sd_high_capacity
	.word	sd_ahead_failed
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
	push	{r4, lr}
	cbnz	r0, .L226
	mov	ip, #2
	.syntax unified
	sukima1445:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L226:
	pop	{r4, lr}
	movs	r3, #1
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
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #32
	cbnz	r0, .L228
	mov	ip, #2
	.syntax unified
	sukima1467:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L228:
	ldr	r6, .L237
	ldr	r4, .L237+4
	mov	r0, r6
	bl	furi_hal_spi_acquire
	mov	r1, sp
	movs	r0, #9
	str	r6, [r4]
	bl	sd_spi_read_register
	cbnz	r0, .L229
.L231:
	mov	r5, #-1
.L230:
	movs	r3, #0
	ldr	r0, .L237
	str	r3, [r4]
	bl	furi_hal_spi_release
	mov	r0, r5
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L229:
	add	r1, sp, #16
	movs	r0, #10
	bl	sd_spi_read_register
	cmp	r0, #0
	beq	.L231
	ldr	r2, .L237+8
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldrb	r2, [r2]	@ zero_extendqisi2
	ldrb	r6, [sp, #8]	@ zero_extendqisi2
	mov	r0, #512
	str	r0, [r5, #16]
	cmp	r2, #0
	beq	.L232
	ldrh	r2, [sp, #8]
	lsls	r3, r3, #16
	rev16	r2, r2
	and	r3, r3, #4128768
	uxth	r2, r2
	orrs	r3, r3, r2
	adds	r3, r3, #1
	lsrs	r1, r3, #13
	lsls	r3, r3, #19
.L233:
	strd	r3, r1, [r5]
	lsrs	r3, r3, #9
	orr	r3, r3, r1, lsl #23
	str	r3, [r5, #12]
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	strb	r3, [r5, #20]
	ldrh	r3, [sp, #17]	@ unaligned
	strh	r3, [r5, #21]	@ unaligned
	ldr	r3, [sp, #19]	@ unaligned
	str	r3, [r5, #24]	@ unaligned
	ldrb	r3, [sp, #23]	@ zero_extendqisi2
	strb	r3, [r5, #28]
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	str	r0, [r5, #8]
	lsrs	r2, r3, #4
	and	r3, r3, #15
	strb	r3, [r5, #31]
	ldr	r3, [sp, #25]	@ unaligned
	strb	r2, [r5, #30]
	rev	r3, r3
	str	r3, [r5, #32]
	ldrb	r3, [sp, #29]	@ zero_extendqisi2
	ldrb	r2, [sp, #30]	@ zero_extendqisi2
	lsls	r3, r3, #4
	uxtb	r3, r3
	orr	r3, r3, r2, lsr #4
	movs	r0, #0
	add	r3, r3, #2000
	and	r2, r2, #15
	strb	r0, [r5, #23]
	strb	r0, [r5, #29]
	strh	r3, [r5, #38]	@ movhi
	strb	r2, [r5, #36]
	mov	r5, r0
	b	.L230
.L232:
	ldrb	r2, [sp, #6]	@ zero_extendqisi2
	ldrb	r1, [sp, #5]	@ zero_extendqisi2
	lsrs	r6, r6, #6
	lsls	r2, r2, #10
	and	r2, r2, #3072
	orr	r3, r6, r3, lsl #2
	orrs	r3, r3, r2
	ldrb	r2, [sp, #9]	@ zero_extendqisi2
	ldrb	r6, [sp, #10]	@ zero_extendqisi2
	lsls	r2, r2, #1
	and	r1, r1, #15
	movs	r0, #1
	and	r2, r2, #6
	orr	r2, r2, r6, lsr #7
	lsls	r0, r0, r1
	adds	r1, r1, #2
	add	r2, r2, r1
	adds	r3, r3, #1
	sub	r1, r2, #32
	rsb	r6, r2, #32
	lsl	r1, r3, r1
	lsr	r6, r3, r6
	orrs	r1, r1, r6
	lsls	r3, r3, r2
	b	.L233
.L238:
	.align	2
.L237:
	.word	furi_hal_spi_bus_handle_sd_fast
	.word	furi_hal_sd_spi_handle
	.word	sd_high_capacity
	.size	furi_hal_sd_info, .-furi_hal_sd_info
	.global	furi_hal_sd_spi_handle
	.section	.bss.furi_hal_sd_spi_handle,"aw",%nobits
	.align	2
	.type	furi_hal_sd_spi_handle, %object
	.size	furi_hal_sd_spi_handle, 4
furi_hal_sd_spi_handle:
	.space	4
	.section	.bss.sd_ahead_failed,"aw",%nobits
	.type	sd_ahead_failed, %object
	.size	sd_ahead_failed, 1
sd_ahead_failed:
	.space	1
	.section	.bss.sd_ahead,"aw",%nobits
	.type	sd_ahead, %object
	.size	sd_ahead, 1
sd_ahead:
	.space	1
	.section	.bss.sd_run,"aw",%nobits
	.type	sd_run, %object
	.size	sd_run, 1
sd_run:
	.space	1
	.section	.bss.sd_next_sector,"aw",%nobits
	.align	2
	.type	sd_next_sector, %object
	.size	sd_next_sector, 4
sd_next_sector:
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
.LC0:
	.ascii	"L\000\000\000\000\377\377"
