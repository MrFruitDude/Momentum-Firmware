@ Main firmware build of lib/nfc/protocols/mf_ultralight/mf_ultralight_poller.c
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
	.file	"mf_ultralight_poller.c"
	.text
	.section	.text.mf_ultralight_poller_set_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_set_callback, %function
mf_ultralight_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #496]
	bx	lr
	.size	mf_ultralight_poller_set_callback, .-mf_ultralight_poller_set_callback
	.section	.text.mf_ultralight_poller_get_data,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_get_data, %function
mf_ultralight_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	bx	lr
	.size	mf_ultralight_poller_get_data, .-mf_ultralight_poller_get_data
	.section	.text.mf_ultralight_poller_handler_request_mode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_request_mode, %function
mf_ultralight_poller_handler_request_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #468]
	push	{r3, r4, r5, lr}
	movs	r3, #0
	mov	r4, r0
	strb	r3, [r0, #464]
	strb	r3, [r2]
	add	r2, r0, #452
	ldrd	r5, r3, [r0, #496]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldr	r3, [r4, #468]
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r4, #5]
	movs	r3, #2
	strb	r3, [r4, #4]
	pop	{r3, r4, r5, pc}
	.size	mf_ultralight_poller_handler_request_mode, .-mf_ultralight_poller_handler_request_mode
	.section	.text.mf_ultralight_poller_alloc,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_alloc, %function
mf_ultralight_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, #504
	bl	malloc
	mov	r4, r0
	str	r5, [r0]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #8]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #12]
	bl	mf_ultralight_alloc
	add	r3, r4, #472
	str	r3, [r4, #468]
	movs	r3, #6
	strb	r3, [r4, #452]
	add	r3, r4, #464
	str	r0, [r4, #16]
	strd	r4, r3, [r4, #456]
	add	r0, r4, #68
	bl	mbedtls_des3_init
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	mf_ultralight_poller_alloc, .-mf_ultralight_poller_alloc
	.section	.text.mf_ultralight_poller_free,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_free, %function
mf_ultralight_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	bit_buffer_free
	ldr	r0, [r4, #12]
	bl	bit_buffer_free
	ldr	r0, [r4, #16]
	bl	mf_ultralight_free
	add	r0, r4, #68
	bl	mbedtls_des3_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_ultralight_poller_free, .-mf_ultralight_poller_free
	.section	.rodata.mf_ultralight_poller_handler_write_success.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Write success\000"
.LC1:
	.ascii	"MfUltralightPoller\000"
	.section	.text.mf_ultralight_poller_handler_write_success,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_write_success, %function
mf_ultralight_poller_handler_write_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r2, .L7
	ldr	r1, .L7+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	movs	r3, #9
	strb	r3, [r4, #464]
	ldrd	r5, r3, [r4, #496]
	add	r4, r4, #452
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L8:
	.align	2
.L7:
	.word	.LC0
	.word	.LC1
	.size	mf_ultralight_poller_handler_write_success, .-mf_ultralight_poller_handler_write_success
	.section	.rodata.mf_ultralight_poller_handler_write_fail.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Write failed\000"
	.section	.text.mf_ultralight_poller_handler_write_fail,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_write_fail, %function
mf_ultralight_poller_handler_write_fail:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r2, .L10
	ldr	r1, .L10+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	ldr	r3, [r4, #468]
	ldrb	r2, [r4, #64]	@ zero_extendqisi2
	strb	r2, [r3]
	movs	r3, #10
	strb	r3, [r4, #464]
	ldrd	r5, r3, [r4, #496]
	add	r4, r4, #452
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L11:
	.align	2
.L10:
	.word	.LC2
	.word	.LC1
	.size	mf_ultralight_poller_handler_write_fail, .-mf_ultralight_poller_handler_write_fail
	.section	.rodata.mf_ultralight_poller_handler_read_fail.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Read Failed\000"
	.section	.text.mf_ultralight_poller_handler_read_fail,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_read_fail, %function
mf_ultralight_poller_handler_read_fail:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L13
	ldr	r1, .L13+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	movs	r3, #5
	strb	r3, [r4, #464]
	ldr	r3, [r4, #468]
	ldrb	r2, [r4, #64]	@ zero_extendqisi2
	strb	r2, [r3]
	add	r2, r4, #452
	ldrd	r5, r3, [r4, #496]
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #4]
	pop	{r3, r4, r5, pc}
.L14:
	.align	2
.L13:
	.word	.LC3
	.word	.LC1
	.size	mf_ultralight_poller_handler_read_fail, .-mf_ultralight_poller_handler_read_fail
	.section	.rodata.mf_ultralight_poller_handler_check_ntag_203.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"NTAG203 detected\000"
@ Furi log format
.LC5:
	.ascii	"Original Ultralight detected\000"
	.section	.text.mf_ultralight_poller_handler_check_ntag_203,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_check_ntag_203, %function
mf_ultralight_poller_handler_check_ntag_203:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	mov	r2, sp
	movs	r1, #41
	mov	r0, r4
	bl	mf_ultralight_poller_read_page
	strb	r0, [r4, #64]
	cbnz	r0, .L16
	ldr	r2, .L19
	ldr	r1, .L19+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #16]
	movs	r2, #1
.L18:
	strb	r2, [r3, #4]
	movs	r0, #0
	movs	r3, #5
	strb	r3, [r4, #4]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L16:
	ldr	r2, .L19+8
	ldr	r1, .L19+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	ldr	r3, [r4, #16]
	movs	r2, #0
	b	.L18
.L20:
	.align	2
.L19:
	.word	.LC4
	.word	.LC1
	.word	.LC5
	.size	mf_ultralight_poller_handler_check_ntag_203, .-mf_ultralight_poller_handler_check_ntag_203
	.section	.rodata.mf_ultralight_poller_handler_write_pages.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Writing KEY page %d (byte-order correct"
	.ascii	"ed): %02X %02X %02X %02X\000"
@ Furi log format
.LC7:
	.ascii	"Writing page %d\000"
	.section	.text.mf_ultralight_poller_handler_write_pages,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_write_pages, %function
mf_ultralight_poller_handler_write_pages:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r4, [r0, #60]
	mov	r5, r0
	sub	sp, sp, #44
	ldrb	r0, [r4, #4]	@ zero_extendqisi2
	bl	mf_ultralight_get_write_end_page
	ldrb	r3, [r5, #58]	@ zero_extendqisi2
	cbz	r3, .L22
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L22
	cmp	r0, #44
	it	cs
	movcs	r0, #44
	uxtb	r0, r0
.L22:
	ldrh	r3, [r5, #56]
	cmp	r3, r0
	bne	.L23
	movs	r3, #19
	strb	r3, [r5, #4]
.L30:
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L23:
	sub	r2, r3, #44
	uxth	r1, r2
	cmp	r1, #3
	bhi	.L25
	ldrb	r1, [r4, #4]	@ zero_extendqisi2
	cmp	r1, #2
	bne	.L25
	add	r1, r4, #247
	add	r0, sp, #24
	add	r7, r4, #239
	mov	r6, r1
.L26:
	ldrb	ip, [r1, #-1]!	@ zero_extendqisi2
	strb	ip, [r0], #1
	cmp	r1, r7
	bne	.L26
	adds	r4, r4, #255
	add	r1, sp, #31
.L27:
	ldrb	r0, [r4, #-1]!	@ zero_extendqisi2
	strb	r0, [r1, #1]!
	cmp	r4, r6
	bne	.L27
	lsls	r2, r2, #2
	uxtb	r2, r2
	adds	r2, r2, #40
	add	r2, sp, r2
	movs	r0, #5
	ldr	r2, [r2, #-16]
	str	r2, [sp, #20]
	lsrs	r1, r2, #24
	str	r1, [sp, #12]
	ubfx	r1, r2, #16, #8
	str	r1, [sp, #8]
	ubfx	r1, r2, #8, #8
	uxtb	r2, r2
	str	r1, [sp, #4]
	str	r2, [sp]
	ldr	r1, .L36
	ldr	r2, .L36+4
	bl	furi_log_print_format
.L28:
	ldrb	r1, [r5, #56]	@ zero_extendqisi2
	add	r2, sp, #20
	mov	r0, r5
	bl	mf_ultralight_poller_write_page
	cbz	r0, .L29
	movs	r3, #18
	strb	r3, [r5, #4]
	strb	r0, [r5, #64]
	b	.L30
.L25:
	add	r2, r3, #14
	add	r4, r4, r2, lsl #2
	ldr	r1, .L36
	ldr	r0, [r4, #7]	@ unaligned
	str	r0, [sp, #20]
	ldr	r2, .L36+8
	movs	r0, #5
	bl	furi_log_print_format
	b	.L28
.L29:
	ldrh	r3, [r5, #56]
	adds	r3, r3, #1
	strh	r3, [r5, #56]	@ movhi
	b	.L30
.L37:
	.align	2
.L36:
	.word	.LC1
	.word	.LC6
	.word	.LC7
	.size	mf_ultralight_poller_handler_write_pages, .-mf_ultralight_poller_handler_write_pages
	.section	.rodata.mf_ultralight_poller_handler_request_write_data.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"kept (target unchanged)\000"
.LC9:
	.ascii	"overwrite with source\000"
@ Furi log format
.LC10:
	.ascii	"Check writing capability\000"
@ Furi log format
.LC11:
	.ascii	"Incorrect tag type\000"
@ Furi log format
.LC12:
	.ascii	"Unknown password\000"
@ Furi log format
.LC13:
	.ascii	"Static lock bits are set\000"
@ Furi log format
.LC14:
	.ascii	"Dynamic lock bits are set\000"
@ Furi log format
.LC15:
	.ascii	"ULC write: all keys exhausted\000"
@ Furi log format
.LC16:
	.ascii	"ULC write: card not responding (locked "
	.ascii	"out?)\000"
.LC17:
	.ascii	"success\000"
@ Furi log format
.LC18:
	.ascii	"ULC write auth attempt: %s\000"
.LC19:
	.ascii	"fail\000"
@ Furi log format
.LC20:
	.ascii	"ULC write auth failed - card locked\000"
@ Furi log format
.LC21:
	.ascii	"ULC write: key %s\000"
	.section	.text.mf_ultralight_poller_handler_request_write_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_request_write_data, %function
mf_ultralight_poller_handler_request_write_data:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r2, .L70
	ldr	r1, .L70+4
	mov	r4, r0
	sub	sp, sp, #36
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #4
	strh	r3, [r4, #56]	@ movhi
	movs	r3, #6
	strb	r3, [r4, #464]
	add	r5, r4, #452
	ldm	r5, {r0, r1, r2}
	ldrd	r6, r3, [r4, #496]
	blx	r6
	ldr	r3, [r4, #468]
	ldr	r6, [r4, #16]
	ldr	r8, [r3]
	str	r8, [r4, #60]
	ldrb	r0, [r6, #4]	@ zero_extendqisi2
	bl	mf_ultralight_get_feature_support_set
	movs	r3, #0
	strb	r3, [r4, #58]
	ldrb	r2, [r8, #4]	@ zero_extendqisi2
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r2, r3
	mov	r7, r0
	beq	.L39
	ldr	r2, .L70+8
	ldr	r1, .L70+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #7
.L40:
	strb	r3, [r4, #464]
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	ldrd	r6, r3, [r4, #496]
	ldm	r5, {r0, r1, r2}
	blx	r6
	movs	r3, #18
	mov	r8, r0
	b	.L54
.L39:
	mov	r1, #256
	bl	mf_ultralight_support_feature
	cbz	r0, .L41
	ldrb	r3, [r4, #42]	@ zero_extendqisi2
	cbnz	r3, .L41
	ldr	r2, .L70+12
.L68:
	ldr	r1, .L70+4
	movs	r0, #5
.L69:
	bl	furi_log_print_format
	movs	r3, #8
	b	.L40
.L41:
	ldrb	r8, [r6, #74]	@ zero_extendqisi2
	ldrb	r3, [r6, #73]	@ zero_extendqisi2
	orrs	r8, r8, r3
	beq	.L43
	ldr	r2, .L70+16
	b	.L68
.L43:
	mov	r1, #16384
	mov	r0, r7
	bl	mf_ultralight_support_feature
	cbz	r0, .L44
	ldrb	r0, [r6, #4]	@ zero_extendqisi2
	bl	mf_ultralight_get_config_page_num
	subs	r3, r0, #1
	uxtb	r3, r3
	add	r2, r6, r3, lsl #2
	ldrb	r3, [r2, #64]	@ zero_extendqisi2
	ldrb	r2, [r2, #63]	@ zero_extendqisi2
	orrs	r3, r3, r2
	beq	.L44
	ldr	r2, .L70+20
	b	.L68
.L44:
	mov	r1, #32768
	mov	r0, r7
	bl	mf_ultralight_support_feature
	cmp	r0, #0
	beq	.L45
	ldr	r10, .L70+56
	ldr	r9, .L70+40
.L53:
	ldr	r0, [r4, #468]
	movs	r2, #24
	movs	r1, #0
	bl	memset
	movs	r3, #11
	strb	r3, [r4, #464]
	ldm	r5, {r0, r1, r2}
	ldrd	r6, r3, [r4, #496]
	blx	r6
	ldr	r3, [r4, #468]
	ldrb	r2, [r3, #16]	@ zero_extendqisi2
	cbnz	r2, .L46
	ldr	r2, .L70+24
	ldr	r1, .L70+4
	movs	r0, #5
.L67:
	bl	furi_log_print_format
.L47:
	ldr	r2, .L70+28
	ldr	r1, .L70+4
	movs	r0, #2
	b	.L69
.L46:
	ldm	r3, {r0, r1, r2, r3}
	add	r7, r4, #24
	stm	r7, {r0, r1, r2, r3}
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	ldr	r0, [r4]
	movs	r1, #0
	bl	iso14443_3a_poller_activate
	cbz	r0, .L48
	ldr	r2, .L70+32
	ldr	r1, .L70+4
	movs	r0, #2
	b	.L67
.L48:
	strd	r0, r0, [sp]
	movs	r1, #8
	mov	r0, sp
	add	r6, sp, #16
	bl	furi_hal_random_fill_buf
	mov	r2, r6
	mov	r1, sp
	mov	r0, r4
	bl	mf_ultralight_poller_authenticate_start
	cmp	r0, #0
	bne	.L47
	strd	r0, r0, [sp, #8]
	add	r3, sp, #8
	mov	r2, r6
	add	r1, sp, #24
	mov	r0, r4
	bl	mf_ultralight_poller_authenticate_end
	cmp	r0, #0
	bne	.L53
	mov	r0, sp
	bl	mf_ultralight_3des_shift_data
	movs	r2, #8
	add	r1, sp, r2
	mov	r0, sp
	bl	memcmp
	mov	fp, r0
	cmp	r0, #0
	bne	.L50
	ldr	r3, .L70+36
	ldr	r2, .L70+40
	ldr	r1, .L70+4
	movs	r0, #5
	bl	furi_log_print_format
	ldm	r7, {r0, r1, r2, r3}
	stm	r6, {r0, r1, r2, r3}
	movs	r2, #24
	mov	r1, fp
	ldr	r0, [r4, #468]
	bl	memset
	ldm	r6, {r0, r1, r2, r3}
	ldr	r7, [r4, #468]
	stm	r7, {r0, r1, r2, r3}
	movs	r3, #1
	strb	r3, [r7, #16]
	movs	r3, #12
	strb	r3, [r4, #464]
	ldm	r5, {r0, r1, r2}
	ldrd	r6, r3, [r4, #496]
	blx	r6
	ldr	r3, [r4, #468]
	ldr	r1, .L70+44
	ldrb	r2, [r3]	@ zero_extendqisi2
	ldr	r3, .L70+48
	strb	r2, [r4, #58]
	cmp	r2, #0
	it	ne
	movne	r3, r1
	movs	r0, #5
	ldr	r2, .L70+52
	ldr	r1, .L70+4
	bl	furi_log_print_format
.L45:
	movs	r3, #17
.L54:
	mov	r0, r8
	strb	r3, [r4, #4]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L50:
	ldr	r1, .L70+4
	mov	r3, r10
	mov	r2, r9
	movs	r0, #5
	bl	furi_log_print_format
	b	.L53
.L71:
	.align	2
.L70:
	.word	.LC10
	.word	.LC1
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC20
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC8
	.word	.LC9
	.word	.LC21
	.word	.LC19
	.size	mf_ultralight_poller_handler_request_write_data, .-mf_ultralight_poller_handler_request_write_data
	.section	.rodata.mf_ultralight_poller_handler_auth_ultralight_c.str1.1,"aMS",%progbits,1
@ Furi log format
.LC22:
	.ascii	"MfulC auth\000"
@ Furi log format
.LC23:
	.ascii	"Trying to authenticate with 3des key\000"
@ Furi log format
.LC24:
	.ascii	"No initial key provided, requesting key"
	.ascii	" from dictionary\000"
@ Furi log format
.LC25:
	.ascii	"Key data: %02X%02X%02X%02X%02X%02X%02X%"
	.ascii	"02X%02X%02X%02X%02X%02X%02X%02X%02X\000"
.LC26:
	.ascii	"TAG\000"
@ Furi log format
.LC27:
	.ascii	"Auth success\000"
@ Furi log format
.LC28:
	.ascii	"Auth failed\000"
	.section	.text.mf_ultralight_poller_handler_auth_ultralight_c,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_auth_ultralight_c, %function
mf_ultralight_poller_handler_auth_ultralight_c:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r2, .L94
	ldr	r1, .L94+4
	sub	sp, sp, #100
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #44]
	mov	r1, #32768
	bl	mf_ultralight_support_feature
	mov	r5, r0
	cmp	r0, #0
	beq	.L73
	movs	r3, #1
	strb	r3, [r4, #464]
	add	r6, r4, #452
	ldrd	r5, r3, [r4, #496]
	ldm	r6, {r0, r1, r2}
	blx	r5
	ldr	r3, [r4, #468]
	ldrb	r3, [r3, #23]	@ zero_extendqisi2
	mov	r5, r0
	cmp	r3, #0
	bne	.L73
	ldr	r2, .L94+8
	ldr	r1, .L94+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #468]
	ldrb	r2, [r3, #16]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L74
.L77:
	add	r7, r4, #24
.L93:
	ldm	r3, {r0, r1, r2, r3}
	stm	r7, {r0, r1, r2, r3}
	movs	r7, #0
	ldrb	r3, [r4, #39]	@ zero_extendqisi2
	strb	r7, [r4, #42]
	str	r3, [sp, #56]
	ldrb	r3, [r4, #38]	@ zero_extendqisi2
	str	r3, [sp, #52]
	ldrb	r3, [r4, #37]	@ zero_extendqisi2
	str	r3, [sp, #48]
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	str	r3, [sp, #44]
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	str	r3, [sp, #40]
	ldrb	r3, [r4, #34]	@ zero_extendqisi2
	str	r3, [sp, #36]
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	str	r3, [sp, #32]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	str	r3, [sp, #28]
	ldrb	r3, [r4, #31]	@ zero_extendqisi2
	str	r3, [sp, #24]
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	str	r3, [sp, #20]
	ldrb	r3, [r4, #29]	@ zero_extendqisi2
	str	r3, [sp, #16]
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldrb	r3, [r4, #27]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [r4, #26]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	ldr	r2, .L94+12
	ldr	r1, .L94+16
	movs	r0, #5
	bl	furi_log_print_format
	movs	r1, #8
	add	r0, sp, #64
	strd	r7, r7, [sp, #64]
	bl	furi_hal_random_fill_buf
	add	r2, sp, #80
	add	r1, sp, #64
	mov	r0, r4
	bl	mf_ultralight_poller_authenticate_start
	strb	r0, [r4, #64]
	cbnz	r0, .L84
	strd	r0, r0, [sp, #72]
	add	r3, sp, #72
	add	r2, sp, #80
	add	r1, sp, #88
	mov	r0, r4
	bl	mf_ultralight_poller_authenticate_end
	strb	r0, [r4, #64]
	cbnz	r0, .L84
	add	r0, sp, #64
	bl	mf_ultralight_3des_shift_data
	movs	r2, #8
	add	r1, sp, #72
	add	r0, sp, #64
	bl	memcmp
	cmp	r0, r7
	ite	eq
	moveq	r3, #1
	movne	r3, r7
	strb	r3, [r4, #42]
	bne	.L84
	ldr	r2, .L94+20
	ldr	r1, .L94+4
	movs	r0, #2
	bl	furi_log_print_format
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L84
	ldr	r3, [r4, #16]
	add	r2, r4, #24
	adds	r3, r3, #239
	add	r1, r4, #40
.L81:
	ldr	r0, [r2], #4	@ unaligned
	str	r0, [r3], #4	@ unaligned
	cmp	r2, r1
	bne	.L81
	movs	r3, #11
	strb	r3, [r4, #4]
.L84:
	ldrb	r3, [r4, #64]	@ zero_extendqisi2
	cbnz	r3, .L82
	ldrb	r3, [r4, #42]	@ zero_extendqisi2
	cbnz	r3, .L73
.L82:
	ldr	r2, .L94+24
	ldr	r1, .L94+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L73
	movs	r7, #11
	strb	r7, [r4, #464]
	ldrd	r5, r3, [r4, #496]
	ldm	r6, {r0, r1, r2}
	blx	r5
	ldr	r3, [r4, #468]
	ldrb	r2, [r3, #16]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r2, .L87
	ldm	r3, {r0, r1, r2, r3}
	add	r6, r4, #24
	stm	r6, {r0, r1, r2, r3}
	movs	r7, #10
.L87:
	strb	r7, [r4, #4]
.L73:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #2
	itt	ne
	movne	r3, #11
	strbne	r3, [r4, #4]
	b	.L78
.L74:
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	cmp	r2, #2
	bne	.L76
	ldr	r2, .L94+28
	ldr	r1, .L94+4
	movs	r0, #5
	movs	r7, #11
	bl	furi_log_print_format
	strb	r7, [r4, #464]
	ldrd	r5, r3, [r4, #496]
	ldm	r6, {r0, r1, r2}
	blx	r5
	ldr	r3, [r4, #468]
	ldrb	r2, [r3, #16]	@ zero_extendqisi2
	mov	r5, r0
	cmp	r2, #0
	bne	.L77
	strb	r7, [r4, #4]
.L78:
	mov	r0, r5
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L76:
	add	r7, r4, #24
	adds	r3, r3, #4
	b	.L93
.L95:
	.align	2
.L94:
	.word	.LC22
	.word	.LC1
	.word	.LC23
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC24
	.size	mf_ultralight_poller_handler_auth_ultralight_c, .-mf_ultralight_poller_handler_auth_ultralight_c
	.section	.rodata.mf_ultralight_poller_handler_try_default_pass.str1.1,"aMS",%progbits,1
@ Furi log format
.LC29:
	.ascii	"No limits in authentication. Trying def"
	.ascii	"ault password\000"
@ Furi log format
.LC30:
	.ascii	"Default password detected\000"
	.section	.text.mf_ultralight_poller_handler_try_default_pass,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_try_default_pass, %function
mf_ultralight_poller_handler_try_default_pass:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r1, #256
	ldr	r0, [r0, #44]
	bl	mf_ultralight_support_feature
	cbz	r0, .L97
	movs	r3, #0
	ldr	r0, [r4, #16]
	str	r3, [sp, #4]
	add	r1, sp, #4
	bl	mf_ultralight_get_config_page
	ldrb	r2, [r4, #42]	@ zero_extendqisi2
	ldr	r3, [sp, #4]
	cbz	r2, .L98
	ldr	r0, [r4, #20]
	ldrh	r2, [r4, #40]	@ unaligned
	str	r0, [r3, #8]	@ unaligned
	strh	r2, [r3, #12]	@ unaligned
.L99:
	ldrh	r2, [r4, #48]
	ldrh	r3, [r4, #50]
	cmp	r3, r2
	beq	.L102
	ldr	r3, [sp, #4]
	strb	r2, [r3, #3]
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	orr	r2, r2, #128
	strb	r2, [r3, #4]
.L97:
	movs	r3, #15
	movs	r0, #0
	strb	r3, [r4, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L98:
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	lsls	r3, r3, #29
	bne	.L99
	ldr	r2, .L106
	ldr	r1, .L106+4
	movs	r0, #5
	add	r5, r4, #20
	bl	furi_log_print_format
	mov	r3, r5
	movs	r2, #4
	mov	r0, #-1
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	mov	r1, r5
	mov	r0, r4
	bl	mf_ultralight_poller_auth_pwd
	strb	r0, [r4, #64]
	cmp	r0, #0
	bne	.L99
	ldr	r2, .L106+8
	ldr	r1, .L106+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [sp, #4]
	movs	r2, #4
	adds	r3, r3, #8
	mov	r0, #-1
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	ldr	r3, [sp, #4]
	ldrh	r2, [r4, #40]	@ unaligned
	strh	r2, [r3, #12]	@ unaligned
	movs	r3, #1
	strb	r3, [r4, #42]
	b	.L99
.L102:
	ldrb	r2, [r4, #42]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L97
	ldr	r2, [r4, #16]
	subs	r3, r3, #2
	strh	r3, [r4, #48]	@ movhi
	ldrh	r3, [r2, #2104]
	subs	r3, r3, #2
	strh	r3, [r2, #2104]	@ movhi
	b	.L97
.L107:
	.align	2
.L106:
	.word	.LC29
	.word	.LC1
	.word	.LC30
	.size	mf_ultralight_poller_handler_try_default_pass, .-mf_ultralight_poller_handler_try_default_pass
	.section	.rodata.mf_ultralight_poller_handler_auth.str1.1,"aMS",%progbits,1
@ Furi log format
.LC31:
	.ascii	"Trying to authenticate with password %0"
	.ascii	"8lX\000"
	.section	.text.mf_ultralight_poller_handler_auth,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_auth, %function
mf_ultralight_poller_handler_auth:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r1, #256
	mov	r4, r0
	ldr	r0, [r0, #44]
	bl	mf_ultralight_support_feature
	cmp	r0, #0
	beq	.L111
	movs	r7, #1
	strb	r7, [r4, #464]
	add	r6, r4, #452
	ldrd	r5, r3, [r4, #496]
	ldm	r6, {r0, r1, r2}
	blx	r5
	ldr	r3, [r4, #468]
	ldrb	r8, [r3, #23]	@ zero_extendqisi2
	mov	r5, r0
	cmp	r8, #0
	bne	.L109
	mov	r5, r4
	ldr	r3, [r3]
	str	r3, [r5, #20]!
	movs	r1, #4
	mov	r0, r5
	bl	bit_lib_bytes_to_num_be
	ldr	r2, .L112
	ldr	r1, .L112+4
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	mov	r1, r5
	mov	r0, r4
	bl	mf_ultralight_poller_auth_pwd
	strb	r0, [r4, #64]
	cbnz	r0, .L110
	ldr	r2, .L112+8
	ldr	r1, .L112+4
	movs	r0, #5
	bl	furi_log_print_format
	strb	r7, [r4, #42]
	ldmia	r5!, {r0, r1, r2, r3}
	ldr	r7, [r4, #468]
	stmia	r7!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1}
	movs	r3, #2
	stm	r7, {r0, r1}
	strb	r3, [r4, #464]
	ldm	r6, {r0, r1, r2}
	ldrd	r5, r3, [r4, #496]
	blx	r5
.L111:
	mov	r5, r0
	b	.L109
.L110:
	ldr	r2, .L112+12
	ldr	r1, .L112+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #3
	strb	r3, [r4, #464]
	ldm	r6, {r0, r1, r2}
	ldrd	r5, r3, [r4, #496]
	strb	r8, [r4, #42]
	blx	r5
	mov	r5, r0
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
.L109:
	movs	r3, #11
	strb	r3, [r4, #4]
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L113:
	.align	2
.L112:
	.word	.LC31
	.word	.LC1
	.word	.LC27
	.word	.LC28
	.size	mf_ultralight_poller_handler_auth, .-mf_ultralight_poller_handler_auth
	.section	.rodata.mf_ultralight_poller_handler_read_tearing_flags.str1.1,"aMS",%progbits,1
@ Furi log format
.LC32:
	.ascii	"Reading tearing flag %d\000"
@ Furi log format
.LC33:
	.ascii	"Reading tearing flag %d failed\000"
@ Furi log format
.LC34:
	.ascii	"Skip reading tearing flags\000"
	.section	.text.mf_ultralight_poller_handler_read_tearing_flags,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_read_tearing_flags, %function
mf_ultralight_poller_handler_read_tearing_flags:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movw	r1, #2056
	mov	r4, r0
	ldr	r0, [r0, #44]
	bl	mf_ultralight_support_feature
	cmp	r0, #0
	beq	.L115
	ldrb	r2, [r4, #54]	@ zero_extendqisi2
	ldrb	r3, [r4, #55]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L116
.L123:
	movs	r3, #12
	strb	r3, [r4, #4]
	movs	r0, #1
.L117:
	pop	{r3, r4, r5, pc}
.L116:
	ldr	r0, [r4, #44]
	mov	r1, #2048
	bl	mf_ultralight_support_feature
	mov	r5, r0
	cbz	r0, .L118
	movs	r3, #2
	strb	r3, [r4, #54]
.L118:
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	ldr	r2, .L130
	ldr	r1, .L130+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r1, [r4, #54]	@ zero_extendqisi2
	ldr	r2, [r4, #16]
	add	r3, r1, #60
	add	r2, r2, r3
	mov	r0, r4
	bl	mf_ultralight_poller_read_tearing_flag
	cmp	r0, #2
	ldrb	r3, [r4, #54]	@ zero_extendqisi2
	strb	r0, [r4, #64]
	bne	.L119
	cbz	r5, .L120
.L122:
	adds	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r4, #54]
	movs	r0, #0
	b	.L117
.L119:
	cmp	r0, #0
	beq	.L122
.L120:
	ldr	r2, .L130+8
	ldr	r1, .L130+4
	movs	r0, #5
	bl	furi_log_print_format
	b	.L123
.L115:
	ldr	r2, .L130+12
	ldr	r1, .L130+4
	movs	r0, #5
	bl	furi_log_print_format
	b	.L123
.L131:
	.align	2
.L130:
	.word	.LC32
	.word	.LC1
	.word	.LC33
	.word	.LC34
	.size	mf_ultralight_poller_handler_read_tearing_flags, .-mf_ultralight_poller_handler_read_tearing_flags
	.section	.rodata.mf_ultralight_poller_handler_read_counters.str1.1,"aMS",%progbits,1
@ Furi log format
.LC35:
	.ascii	"Skip reading counters\000"
@ Furi log format
.LC36:
	.ascii	"Counter reading is protected with passw"
	.ascii	"ord\000"
@ Furi log format
.LC37:
	.ascii	"Reading counter %d\000"
@ Furi log format
.LC38:
	.ascii	"Failed to read %d counter\000"
	.section	.text.mf_ultralight_poller_handler_read_counters,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_read_counters, %function
mf_ultralight_poller_handler_read_counters:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	movs	r1, #4
	ldr	r0, [r0, #44]
	bl	mf_ultralight_support_feature
	cbnz	r0, .L133
.L135:
	ldr	r2, .L151
.L150:
	ldr	r1, .L151+4
	movs	r0, #5
	bl	furi_log_print_format
.L149:
	movs	r3, #8
	strb	r3, [r4, #4]
.L134:
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L133:
	ldr	r0, [r4, #16]
	bl	mf_ultralight_is_counter_configured
	cmp	r0, #0
	beq	.L135
	movs	r3, #0
	ldr	r0, [r4, #16]
	str	r3, [sp, #4]
	add	r1, sp, #4
	bl	mf_ultralight_get_config_page
	ldr	r3, [sp, #4]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	lsls	r3, r3, #28
	bpl	.L136
	ldrb	r3, [r4, #42]	@ zero_extendqisi2
	cbnz	r3, .L136
	ldr	r2, .L151+8
	b	.L150
.L136:
	ldrb	r2, [r4, #52]	@ zero_extendqisi2
	ldrb	r3, [r4, #53]	@ zero_extendqisi2
	cmp	r2, r3
	beq	.L149
	ldr	r0, [r4, #44]
	mov	r1, #2048
	bl	mf_ultralight_support_feature
	cbz	r0, .L138
	movs	r3, #2
	strb	r3, [r4, #52]
.L138:
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	ldr	r2, .L151+12
	ldr	r1, .L151+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r1, [r4, #52]	@ zero_extendqisi2
	ldr	r3, [r4, #16]
	add	r2, r1, #12
	add	r2, r3, r2, lsl #2
	mov	r0, r4
	bl	mf_ultralight_poller_read_counter
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	strb	r0, [r4, #64]
	cbz	r0, .L139
	ldr	r2, .L151+16
	ldr	r1, .L151+4
	movs	r0, #5
	bl	furi_log_print_format
	b	.L149
.L139:
	adds	r3, r3, #1
	strb	r3, [r4, #52]
	b	.L134
.L152:
	.align	2
.L151:
	.word	.LC35
	.word	.LC1
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.size	mf_ultralight_poller_handler_read_counters, .-mf_ultralight_poller_handler_read_counters
	.section	.rodata.mf_ultralight_poller_handler_read_signature.str1.1,"aMS",%progbits,1
@ Furi log format
.LC39:
	.ascii	"Reading signature\000"
@ Furi log format
.LC40:
	.ascii	"Read signature failed\000"
@ Furi log format
.LC41:
	.ascii	"Skip reading signature\000"
	.section	.text.mf_ultralight_poller_handler_read_signature,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_read_signature, %function
mf_ultralight_poller_handler_read_signature:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #2
	mov	r4, r0
	ldr	r0, [r0, #44]
	bl	mf_ultralight_support_feature
	cbz	r0, .L154
	ldr	r2, .L157
	ldr	r1, .L157+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, [r4, #16]
	mov	r0, r4
	adds	r1, r1, #13
	bl	mf_ultralight_poller_read_signature
	strb	r0, [r4, #64]
	cbz	r0, .L156
	movs	r0, #5
	ldr	r2, .L157+8
	ldr	r1, .L157+4
	bl	furi_log_print_format
	movs	r0, #14
.L155:
	strb	r0, [r4, #4]
	movs	r0, #0
	pop	{r4, pc}
.L154:
	ldr	r2, .L157+12
	ldr	r1, .L157+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #44]
	mov	r1, #32768
	bl	mf_ultralight_support_feature
	adds	r0, r0, #9
	uxtb	r0, r0
	b	.L155
.L156:
	movs	r0, #9
	b	.L155
.L158:
	.align	2
.L157:
	.word	.LC39
	.word	.LC1
	.word	.LC40
	.word	.LC41
	.size	mf_ultralight_poller_handler_read_signature, .-mf_ultralight_poller_handler_read_signature
	.section	.rodata.mf_ultralight_poller_handler_get_feature_set.str1.1,"aMS",%progbits,1
@ Furi log format
.LC42:
	.ascii	"%s detected. Total pages: %d\000"
	.section	.text.mf_ultralight_poller_handler_get_feature_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_get_feature_set, %function
mf_ultralight_poller_handler_get_feature_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	mov	r4, r0
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bl	mf_ultralight_get_feature_support_set
	ldr	r3, [r4, #16]
	str	r0, [r4, #44]
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bl	mf_ultralight_get_pages_total
	mov	r3, r0
	strh	r0, [r4, #50]	@ movhi
	ldr	r0, [r4, #16]
	movs	r1, #0
	strh	r3, [r0, #2106]	@ movhi
	bl	mf_ultralight_get_device_name
	ldrh	r2, [r4, #50]
	str	r2, [sp]
	mov	r3, r0
	ldr	r2, .L160
	ldr	r1, .L160+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #6
	movs	r0, #0
	strb	r3, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L161:
	.align	2
.L160:
	.word	.LC42
	.word	.LC1
	.size	mf_ultralight_poller_handler_get_feature_set, .-mf_ultralight_poller_handler_get_feature_set
	.section	.rodata.mf_ultralight_poller_handler_check_ultralight_c.str1.1,"aMS",%progbits,1
@ Furi log format
.LC43:
	.ascii	"Ultralight C detected\000"
@ Furi log format
.LC44:
	.ascii	"Didn't respond. Check NTAG 203\000"
	.section	.text.mf_ultralight_poller_handler_check_ultralight_c,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_check_ultralight_c, %function
mf_ultralight_poller_handler_check_ultralight_c:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	mf_ultralight_poller_authentication_test
	strb	r0, [r4, #64]
	cbnz	r0, .L163
	ldr	r2, .L165
	ldr	r1, .L165+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #16]
	movs	r2, #2
	strb	r2, [r3, #4]
	movs	r3, #5
.L164:
	ldr	r0, [r4]
	strb	r3, [r4, #4]
	bl	iso14443_3a_poller_halt
	movs	r0, #0
	pop	{r4, pc}
.L163:
	ldr	r2, .L165+8
	ldr	r1, .L165+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #4
	b	.L164
.L166:
	.align	2
.L165:
	.word	.LC43
	.word	.LC1
	.word	.LC44
	.size	mf_ultralight_poller_handler_check_ultralight_c, .-mf_ultralight_poller_handler_check_ultralight_c
	.section	.text.mf_ultralight_poller_handler_idle,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_idle, %function
mf_ultralight_poller_handler_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r3, [r4, #16]
	ldr	r0, [r4]
	ldr	r5, [r3]
	bl	iso14443_3a_poller_get_data
	mov	r1, r0
	mov	r0, r5
	bl	iso14443_3a_copy
	movs	r3, #1
	strb	r3, [r4, #4]
	mov	r3, #50332416
	movs	r0, #0
	str	r3, [r4, #52]
	strh	r0, [r4, #48]	@ movhi
	strh	r0, [r4, #56]	@ movhi
	pop	{r3, r4, r5, pc}
	.size	mf_ultralight_poller_handler_idle, .-mf_ultralight_poller_handler_idle
	.section	.text.mf_ultralight_poller_run,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_run, %function
mf_ultralight_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r0, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L169
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r3, .L171
	ldr	r3, [r3, r2, lsl #2]
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	r3
.L169:
	cbnz	r3, .L170
	movs	r3, #5
	strb	r3, [r0, #464]
	ldrd	r4, r3, [r0, #496]
	add	r0, r0, #452
	ldm	r0, {r0, r1, r2}
	mov	ip, r4
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	ip
.L170:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	ldr	r4, [sp], #4
	bx	lr
.L172:
	.align	2
.L171:
	.word	mf_ultralight_poller_read_handler
	.size	mf_ultralight_poller_run, .-mf_ultralight_poller_run
	.section	.text.mf_ultralight_poller_detect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_detect, %function
mf_ultralight_poller_detect:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	sub	sp, sp, #36
	add	r4, sp, #4
	cmp	r3, #1
	stm	r4, {r0, r1, r2}
	bne	.L175
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, r2
	bl	memset
	add	r2, sp, #16
	movs	r1, #0
	mov	r0, r5
	bl	mf_ultralight_poller_read_page
	clz	r4, r0
	ldr	r0, [r5]
	lsrs	r4, r4, #5
	bl	iso14443_3a_poller_halt
.L174:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L175:
	movs	r4, #0
	b	.L174
	.size	mf_ultralight_poller_detect, .-mf_ultralight_poller_detect
	.section	.rodata.mf_ultralight_poller_handler_read_success.str1.1,"aMS",%progbits,1
@ Furi log format
.LC45:
	.ascii	"Read success\000"
	.section	.text.mf_ultralight_poller_handler_read_success,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_read_success, %function
mf_ultralight_poller_handler_read_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r2, .L179
	ldr	r1, .L179+4
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #4
	strb	r3, [r4, #464]
	add	r2, r4, #452
	ldrd	r5, r3, [r4, #496]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r6, [r4, #5]	@ zero_extendqisi2
	mov	r5, r0
	cbnz	r6, .L178
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
.L177:
	strb	r6, [r4, #4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L178:
	movs	r6, #16
	b	.L177
.L180:
	.align	2
.L179:
	.word	.LC45
	.word	.LC1
	.size	mf_ultralight_poller_handler_read_success, .-mf_ultralight_poller_handler_read_success
	.section	.rodata.mf_ultralight_poller_handler_check_mfuc_auth_status.str1.1,"aMS",%progbits,1
@ Furi log format
.LC46:
	.ascii	"Skip 3des key populating\000"
	.section	.text.mf_ultralight_poller_handler_check_mfuc_auth_status,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_check_mfuc_auth_status, %function
mf_ultralight_poller_handler_check_mfuc_auth_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #15
	push	{r4, lr}
	mov	r1, #32768
	mov	r4, r0
	strb	r3, [r0, #4]
	ldr	r0, [r0, #44]
	bl	mf_ultralight_support_feature
	cbz	r0, .L182
	ldrb	r3, [r4, #42]	@ zero_extendqisi2
	cbnz	r3, .L183
	ldr	r2, .L189
	ldr	r1, .L189+4
	movs	r0, #5
	bl	furi_log_print_format
.L182:
	movs	r0, #0
	pop	{r4, pc}
.L183:
	ldr	r3, [r4, #16]
	add	r2, r4, #24
	adds	r3, r3, #239
	add	r1, r4, #40
.L184:
	ldr	r0, [r2], #4	@ unaligned
	str	r0, [r3], #4	@ unaligned
	cmp	r2, r1
	bne	.L184
	ldr	r2, [r4, #16]
	ldrh	r3, [r4, #50]
	strh	r3, [r2, #2104]	@ movhi
	strh	r3, [r4, #48]	@ movhi
	b	.L182
.L190:
	.align	2
.L189:
	.word	.LC46
	.word	.LC1
	.size	mf_ultralight_poller_handler_check_mfuc_auth_status, .-mf_ultralight_poller_handler_check_mfuc_auth_status
	.section	.rodata.mf_ultralight_poller_handler_read_version.str1.1,"aMS",%progbits,1
@ Furi log format
.LC47:
	.ascii	"Read version success\000"
@ Furi log format
.LC48:
	.ascii	"Didn't respond. Check Ultralight C\000"
	.section	.text.mf_ultralight_poller_handler_read_version,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_read_version, %function
mf_ultralight_poller_handler_read_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #16]
	push	{r3, r4, r5, lr}
	adds	r1, r1, #5
	mov	r4, r0
	bl	mf_ultralight_poller_read_version
	strb	r0, [r4, #64]
	cbnz	r0, .L192
	ldr	r2, .L194
	ldr	r1, .L194+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r5, [r4, #16]
	adds	r0, r5, #5
	bl	mf_ultralight_get_type_by_version
	movs	r3, #5
	strb	r0, [r5, #4]
.L193:
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L192:
	ldr	r2, .L194+8
	ldr	r1, .L194+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	bl	iso14443_3a_poller_halt
	movs	r3, #3
	b	.L193
.L195:
	.align	2
.L194:
	.word	.LC47
	.word	.LC1
	.word	.LC48
	.size	mf_ultralight_poller_handler_read_version, .-mf_ultralight_poller_handler_read_version
	.section	.text.mf_ultralight_poller_ntag_i2c_addr_lin_to_tag,"ax",%progbits
	.align	1
	.global	mf_ultralight_poller_ntag_i2c_addr_lin_to_tag
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_ntag_i2c_addr_lin_to_tag, %function
mf_ultralight_poller_ntag_i2c_addr_lin_to_tag:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r0, [r0, #16]
	ldr	r4, [sp, #12]
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	cmp	r0, #8
	bne	.L197
	cmp	r1, #230
	bls	.L198
.L205:
	movs	r3, #0
	strb	r3, [r4]
.L199:
	movs	r0, #0
	b	.L203
.L198:
	cmp	r1, #228
	uxtb	r0, r1
	bls	.L200
	rsb	r1, r0, #231
	uxtb	r1, r1
	adds	r0, r0, #19
.L217:
	uxtb	r0, r0
	movs	r5, #3
	b	.L201
.L200:
	cmp	r1, #226
	bls	.L202
	rsb	r1, r0, #229
	uxtb	r1, r1
	adds	r0, r0, #5
.L214:
	uxtb	r0, r0
.L215:
	movs	r5, #0
.L201:
	strb	r5, [r2]
	strb	r1, [r4]
	strb	r0, [r3]
	movs	r0, #1
.L203:
	pop	{r4, r5, pc}
.L202:
	rsb	r1, r0, #227
.L220:
	uxtb	r1, r1
	b	.L215
.L197:
	cmp	r0, #9
	bne	.L204
	cmp	r1, #484
	bhi	.L205
	cmp	r1, #482
	uxtb	r0, r1
	bls	.L206
	rsb	r1, r0, #229
	uxtb	r1, r1
	adds	r0, r0, #21
	b	.L217
.L206:
	cmp	r1, #480
	bls	.L207
	rsb	r1, r0, #227
	uxtb	r1, r1
	adds	r0, r0, #7
.L218:
	uxtb	r0, r0
	b	.L216
.L207:
	cmp	r1, #255
	bls	.L208
	rsb	r1, r0, #225
	uxtb	r1, r1
.L216:
	movs	r5, #1
	b	.L201
.L208:
	rsbs	r1, r0, #0
	b	.L220
.L204:
	cmp	r0, #10
	bne	.L209
	cmp	r1, #235
	bhi	.L205
	uxtb	r0, r1
.L212:
	cmp	r1, #233
	bls	.L213
	rsb	r1, r0, #236
	uxtb	r1, r1
	adds	r0, r0, #2
	b	.L214
.L209:
	cmp	r0, #11
	bne	.L199
	cmp	r1, #492
	bcs	.L205
	cmp	r1, #235
	uxtb	r0, r1
	bls	.L212
	rsb	r1, r0, #236
	uxtb	r1, r1
	adds	r0, r0, #20
	b	.L218
.L213:
	rsb	r1, r0, #234
	b	.L220
	.size	mf_ultralight_poller_ntag_i2c_addr_lin_to_tag, .-mf_ultralight_poller_ntag_i2c_addr_lin_to_tag
	.section	.rodata.mf_ultralight_poller_handler_read_pages.str1.1,"aMS",%progbits,1
@ Furi log format
.LC49:
	.ascii	"Failed to calculate sector and tag from"
	.ascii	" %d page\000"
@ Furi log format
.LC50:
	.ascii	"Read page %d success\000"
@ Furi log format
.LC51:
	.ascii	"Read page %d failed\000"
	.section	.text.mf_ultralight_poller_handler_read_pages,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_poller_handler_read_pages, %function
mf_ultralight_poller_handler_read_pages:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	movs	r2, #16
	mov	r4, r0
	sub	sp, sp, #36
	movs	r1, #0
	add	r0, sp, r2
	bl	memset
	ldr	r3, [r4, #16]
	ldrh	r5, [r4, #48]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	subs	r3, r3, #8
	cmp	r3, #3
	bhi	.L223
	movs	r3, #0
	strb	r3, [sp, #13]
	strb	r3, [sp, #14]
	strb	r3, [sp, #15]
	add	r3, sp, #15
	str	r3, [sp]
	add	r2, sp, #14
	add	r3, sp, #13
	mov	r1, r5
	mov	r0, r4
	bl	mf_ultralight_poller_ntag_i2c_addr_lin_to_tag
	cbz	r0, .L224
	ldrb	r2, [sp, #13]	@ zero_extendqisi2
	ldrb	r1, [sp, #14]	@ zero_extendqisi2
	add	r3, sp, #16
	mov	r0, r4
	bl	mf_ultralight_poller_read_page_from_sector
.L232:
	strb	r0, [r4, #64]
	ldrb	r3, [r4, #64]	@ zero_extendqisi2
	cbnz	r3, .L227
	ldrh	r3, [r4, #50]
	cmp	r3, r5
	bls	.L228
	mov	r3, r5
	ldr	r2, .L234
	ldr	r1, .L234+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r2, [r4, #16]
	ldrh	r3, [r4, #48]
	ldr	r0, [sp, #16]
	add	r5, r2, r5, lsl #2
	adds	r3, r3, #1
	uxth	r3, r3
	str	r0, [r5, #63]	@ unaligned
	strh	r3, [r4, #48]	@ movhi
	strh	r3, [r2, #2104]	@ movhi
.L228:
	ldrh	r2, [r4, #48]
	ldrh	r3, [r4, #50]
	cmp	r2, r3
	bne	.L229
.L231:
	movs	r3, #7
.L233:
	strb	r3, [r4, #4]
.L229:
	movs	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L224:
	movs	r0, #5
	ldr	r2, .L234+8
	ldr	r1, .L234+4
	mov	r3, r5
	bl	furi_log_print_format
	movs	r0, #2
	b	.L232
.L223:
	add	r2, sp, #16
	uxtb	r1, r5
	mov	r0, r4
	bl	mf_ultralight_poller_read_page
	b	.L232
.L227:
	ldr	r0, [r4, #16]
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L230
	bl	mf_ultralight_3des_key_valid
	cbnz	r0, .L230
	movs	r3, #13
	b	.L233
.L230:
	ldrh	r3, [r4, #48]
	ldr	r2, .L234+12
	ldr	r1, .L234+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrh	r3, [r4, #48]
	cmp	r3, #0
	bne	.L231
	movs	r3, #14
	b	.L233
.L235:
	.align	2
.L234:
	.word	.LC50
	.word	.LC1
	.word	.LC49
	.word	.LC51
	.size	mf_ultralight_poller_handler_read_pages, .-mf_ultralight_poller_handler_read_pages
	.global	mf_ultralight_poller
	.section	.rodata.mf_ultralight_poller,"a"
	.align	2
	.type	mf_ultralight_poller, %object
	.size	mf_ultralight_poller, 24
mf_ultralight_poller:
	.word	mf_ultralight_poller_alloc
	.word	mf_ultralight_poller_free
	.word	mf_ultralight_poller_set_callback
	.word	mf_ultralight_poller_run
	.word	mf_ultralight_poller_detect
	.word	mf_ultralight_poller_get_data
	.section	.rodata.mf_ultralight_poller_read_handler,"a"
	.align	2
	.type	mf_ultralight_poller_read_handler, %object
	.size	mf_ultralight_poller_read_handler, 80
mf_ultralight_poller_read_handler:
	.word	mf_ultralight_poller_handler_idle
	.word	mf_ultralight_poller_handler_request_mode
	.word	mf_ultralight_poller_handler_read_version
	.word	mf_ultralight_poller_handler_check_ultralight_c
	.word	mf_ultralight_poller_handler_check_ntag_203
	.word	mf_ultralight_poller_handler_get_feature_set
	.word	mf_ultralight_poller_handler_read_signature
	.word	mf_ultralight_poller_handler_read_counters
	.word	mf_ultralight_poller_handler_read_tearing_flags
	.word	mf_ultralight_poller_handler_auth
	.word	mf_ultralight_poller_handler_auth_ultralight_c
	.word	mf_ultralight_poller_handler_read_pages
	.word	mf_ultralight_poller_handler_try_default_pass
	.word	mf_ultralight_poller_handler_check_mfuc_auth_status
	.word	mf_ultralight_poller_handler_read_fail
	.word	mf_ultralight_poller_handler_read_success
	.word	mf_ultralight_poller_handler_request_write_data
	.word	mf_ultralight_poller_handler_write_pages
	.word	mf_ultralight_poller_handler_write_fail
	.word	mf_ultralight_poller_handler_write_success
