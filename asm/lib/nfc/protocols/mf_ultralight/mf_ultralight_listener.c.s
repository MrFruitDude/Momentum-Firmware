@ Main firmware build of lib/nfc/protocols/mf_ultralight/mf_ultralight_listener.c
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
	.file	"mf_ultralight_listener.c"
	.text
	.section	.text.mf_ultralight_listener_get_data,"ax",%progbits
	.align	1
	.global	mf_ultralight_listener_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_get_data, %function
mf_ultralight_listener_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	mf_ultralight_listener_get_data, .-mf_ultralight_listener_get_data
	.section	.text.mf_ultralight_listener_set_callback,"ax",%progbits
	.align	1
	.global	mf_ultralight_listener_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_set_callback, %function
mf_ultralight_listener_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #56]
	str	r2, [r0, #484]
	bx	lr
	.size	mf_ultralight_listener_set_callback, .-mf_ultralight_listener_set_callback
	.section	.text.mf_ultralight_listener_alloc,"ax",%progbits
	.align	1
	.global	mf_ultralight_listener_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_alloc, %function
mf_ultralight_listener_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r0, #488
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	bl	furi_string_alloc
	str	r5, [r4, #8]
	str	r0, [r4, #72]
	str	r6, [r4]
	mov	r0, r4
	bl	mf_ultralight_static_lock_bytes_prepare
	ldr	r5, [r4, #8]
	ldrb	r0, [r5, #4]	@ zero_extendqisi2
	bl	mf_ultralight_get_feature_support_set
	add	r1, r4, #20
	strh	r0, [r4, #16]	@ movhi
	mov	r0, r5
	bl	mf_ultralight_get_config_page
	mov	r0, r4
	bl	mf_ultralight_mirror_prepare_emulation
	mov	r0, r4
	bl	mf_ultralight_static_lock_bytes_prepare
	mov	r0, r4
	bl	mf_ultralight_dynamic_lock_bytes_prepare
	mov	r0, r4
	bl	mf_ultralight_composite_command_reset
	movs	r3, #0
	strb	r3, [r4, #60]
	mov	r0, #256
	bl	bit_buffer_alloc
	add	r3, r4, #52
	str	r3, [r4, #48]
	movs	r3, #6
	strb	r3, [r4, #32]
	add	r3, r4, #44
	str	r0, [r4, #12]
	str	r4, [r4, #36]
	add	r0, r4, #84
	str	r3, [r4, #40]
	bl	mbedtls_des3_init
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	mf_ultralight_listener_alloc, .-mf_ultralight_listener_alloc
	.section	.text.mf_ultralight_listener_free,"ax",%progbits
	.align	1
	.global	mf_ultralight_listener_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_free, %function
mf_ultralight_listener_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_free
	ldr	r0, [r4, #72]
	bl	furi_string_free
	add	r0, r4, #84
	bl	mbedtls_des3_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_ultralight_listener_free, .-mf_ultralight_listener_free
	.section	.rodata.mf_ultralight_c_authenticate_handler_p1.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"CMD_ULC_AUTH_1\000"
.LC1:
	.ascii	"MfUltralightListener\000"
	.section	.text.mf_ultralight_c_authenticate_handler_p1,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_c_authenticate_handler_p1, %function
mf_ultralight_c_authenticate_handler_p1:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #20
	movs	r0, #6
	ldr	r2, .L9
	mov	r5, r1
	ldr	r1, .L9+4
	bl	furi_log_print_format
	ldrh	r0, [r4, #16]
	mov	r1, #32768
	bl	mf_ultralight_support_feature
	cbz	r0, .L6
.L8:
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	add	r7, r4, #468
	ldr	r0, [r4, #12]
	movs	r1, #175
	bl	bit_buffer_append_byte
	movs	r1, #8
	mov	r0, r7
	bl	furi_hal_random_fill_buf
	movs	r3, #0
	ldr	r0, [r4, #8]
	strd	r3, r3, [sp, #8]
	bl	mf_ultralight_3des_get_key
	movs	r6, #8
	add	r5, r4, #476
	mov	r3, r7
	mov	r1, r0
	add	r2, sp, r6
	add	r0, r4, #84
	str	r5, [sp, #4]
	str	r6, [sp]
	bl	mf_ultralight_3des_encrypt
	mov	r2, r6
	ldr	r0, [r4, #12]
	mov	r1, r5
	bl	bit_buffer_append_bytes
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	mov	r0, r4
	ldr	r1, .L9+8
	bl	mf_ultralight_composite_command_set_next
	movs	r0, #1
.L7:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L6:
	movs	r1, #1
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r0, #0
	bne	.L8
	movs	r0, #4
	b	.L7
.L10:
	.align	2
.L9:
	.word	.LC0
	.word	.LC1
	.word	mf_ultralight_c_authenticate_handler_p2
	.size	mf_ultralight_c_authenticate_handler_p1, .-mf_ultralight_c_authenticate_handler_p1
	.section	.rodata.mf_ultralight_sector_select_handler_p1.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"CMD_SEC_SEL_1\000"
	.section	.text.mf_ultralight_sector_select_handler_p1,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_sector_select_handler_p1, %function
mf_ultralight_sector_select_handler_p1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L15
	movs	r0, #6
	mov	r5, r1
	ldr	r1, .L15+4
	bl	furi_log_print_format
	ldrh	r0, [r4, #16]
	mov	r1, #1024
	bl	mf_ultralight_support_feature
	cbz	r0, .L12
.L14:
	mov	r0, r4
	ldr	r1, .L15+8
	bl	mf_ultralight_composite_command_set_next
	movs	r0, #2
.L13:
	pop	{r3, r4, r5, pc}
.L12:
	movs	r1, #1
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r0, #255
	bne	.L14
	movs	r0, #4
	b	.L13
.L16:
	.align	2
.L15:
	.word	.LC2
	.word	.LC1
	.word	mf_ultralight_sector_select_handler_p2
	.size	mf_ultralight_sector_select_handler_p1, .-mf_ultralight_sector_select_handler_p1
	.section	.rodata.mf_ultralight_sector_select_handler_p2.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"CMD_SEC_SEL_2\000"
	.section	.text.mf_ultralight_sector_select_handler_p2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_sector_select_handler_p2, %function
mf_ultralight_sector_select_handler_p2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r2, .L24
	mov	r4, r1
	mov	r5, r0
	ldr	r1, .L24+4
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	cmp	r0, #4
	beq	.L18
.L20:
	movs	r0, #4
.L19:
	pop	{r3, r4, r5, pc}
.L18:
	movs	r1, #0
	mov	r0, r4
	bl	bit_buffer_get_byte
	cmp	r0, #255
	beq	.L20
	strb	r0, [r5, #60]
	movs	r0, #3
	b	.L19
.L25:
	.align	2
.L24:
	.word	.LC3
	.word	.LC1
	.size	mf_ultralight_sector_select_handler_p2, .-mf_ultralight_sector_select_handler_p2
	.section	.rodata.mf_ultralight_c_authenticate_handler_p2.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"CMD_ULC_AUTH_2\000"
	.section	.text.mf_ultralight_c_authenticate_handler_p2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_c_authenticate_handler_p2, %function
mf_ultralight_c_authenticate_handler_p2:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r2, .L33
	sub	sp, sp, #24
	mov	r5, r1
	mov	r4, r0
	ldr	r1, .L33+4
	movs	r0, #6
	bl	furi_log_print_format
	movs	r1, #0
	mov	r0, r5
	bl	bit_buffer_get_byte
	cmp	r0, #175
	bne	.L27
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	cmp	r0, #17
	bne	.L27
	ldr	r0, [r4, #8]
	bl	mf_ultralight_3des_key_valid
	cmp	r0, #0
	beq	.L27
	mov	r0, r5
	bl	bit_buffer_get_data
	movs	r3, #0
	mov	r6, r0
	add	r8, r0, #9
	ldr	r0, [r4, #8]
	strd	r3, r3, [sp, #8]
	strd	r3, r3, [sp, #16]
	bl	mf_ultralight_3des_get_key
	add	r3, sp, #8
	str	r3, [sp, #4]
	add	r7, r4, #84
	movs	r3, #16
	mov	r1, r0
	add	r2, r4, #476
	str	r3, [sp]
	mov	r5, r0
	adds	r3, r6, #1
	mov	r0, r7
	bl	mf_ultralight_3des_decrypt
	add	r6, r4, #468
	add	r0, sp, #8
	bl	mf_ultralight_3des_shift_data
	mov	r0, r6
	bl	mf_ultralight_3des_shift_data
	movs	r2, #8
	mov	r1, r6
	add	r0, sp, #16
	bl	memcmp
	cbnz	r0, .L28
	movs	r3, #1
	strb	r3, [r4, #4]
.L28:
	add	r3, sp, #8
	movs	r6, #8
	str	r3, [sp, #4]
	mov	r2, r8
	mov	r1, r5
	mov	r0, r7
	str	r6, [sp]
	bl	mf_ultralight_3des_encrypt
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	mov	r2, r6
	add	r1, sp, r6
	bl	bit_buffer_append_bytes
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	movs	r0, #1
.L29:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L27:
	movs	r0, #4
	b	.L29
.L34:
	.align	2
.L33:
	.word	.LC4
	.word	.LC1
	.size	mf_ultralight_c_authenticate_handler_p2, .-mf_ultralight_c_authenticate_handler_p2
	.section	.rodata.mf_ultralight_listener_vcsl_handler.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"CMD_VCSL\000"
	.section	.text.mf_ultralight_listener_vcsl_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_vcsl_handler, %function
mf_ultralight_listener_vcsl_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	ldr	r1, .L44
	ldr	r2, .L44+4
	movs	r0, #6
	bl	furi_log_print_format
	ldrh	r0, [r4, #16]
	mov	r1, #512
	bl	mf_ultralight_support_feature
	cbz	r0, .L36
	ldr	r0, [r4, #8]
	add	r1, sp, #4
	bl	mf_ultralight_get_config_page
	cbz	r0, .L36
	ldr	r0, [r4, #12]
	movs	r1, #1
	bl	bit_buffer_set_size_bytes
	ldr	r3, [sp, #4]
	ldr	r0, [r4, #12]
	ldrb	r2, [r3, #5]	@ zero_extendqisi2
	movs	r1, #0
	bl	bit_buffer_set_byte
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	movs	r0, #1
.L37:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L36:
	movs	r0, #5
	b	.L37
.L45:
	.align	2
.L44:
	.word	.LC1
	.word	.LC5
	.size	mf_ultralight_listener_vcsl_handler, .-mf_ultralight_listener_vcsl_handler
	.section	.rodata.mf_ultralight_listener_check_tearing_handler.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"CMD_CHECK_TEARING\000"
	.section	.text.mf_ultralight_listener_check_tearing_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_check_tearing_handler, %function
mf_ultralight_listener_check_tearing_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r2, .L52
	mov	r5, r1
	mov	r4, r0
	ldr	r1, .L52+4
	movs	r0, #6
	bl	furi_log_print_format
	movs	r1, #1
	mov	r0, r5
	bl	bit_buffer_get_byte
	movw	r1, #2056
	mov	r5, r0
	ldrh	r0, [r4, #16]
	bl	mf_ultralight_support_feature
	cbnz	r0, .L47
.L50:
	movs	r0, #4
.L48:
	pop	{r3, r4, r5, pc}
.L47:
	ldrh	r0, [r4, #16]
	mov	r1, #2048
	bl	mf_ultralight_support_feature
	cbz	r0, .L49
	cmp	r5, #2
	bne	.L50
.L51:
	ldr	r0, [r4, #12]
	movs	r1, #1
	bl	bit_buffer_set_size_bytes
	ldr	r3, [r4, #8]
	ldr	r0, [r4, #12]
	add	r3, r3, r5
	movs	r1, #0
	ldrb	r2, [r3, #60]	@ zero_extendqisi2
	bl	bit_buffer_set_byte
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	movs	r0, #1
	b	.L48
.L49:
	cmp	r5, #2
	bls	.L51
	b	.L50
.L53:
	.align	2
.L52:
	.word	.LC6
	.word	.LC1
	.size	mf_ultralight_listener_check_tearing_handler, .-mf_ultralight_listener_check_tearing_handler
	.section	.text.mf_ultralight_listener_perform_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_perform_write, %function
mf_ultralight_listener_perform_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #1
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r5, r1
	mov	r4, r2
	mov	r6, r3
	bhi	.L55
	ldrb	r3, [r0, #60]	@ zero_extendqisi2
	cbz	r3, .L62
.L57:
	mov	r1, r4
	mov	r0, r7
	bl	mf_ultralight_is_page_dynamic_lock
	cbz	r0, .L60
	ldr	r1, [r5]
	ldr	r0, [r7, #28]
	bl	mf_ultralight_dynamic_lock_bytes_write
	b	.L59
.L55:
	cmp	r2, #2
	bne	.L58
	ldrb	r3, [r0, #60]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L57
	ldrh	r1, [r1, #2]
	ldr	r0, [r0, #24]
	bl	mf_ultralight_static_lock_bytes_write
.L59:
	movs	r0, #2
.L56:
	pop	{r3, r4, r5, r6, r7, pc}
.L58:
	cmp	r2, #3
	bne	.L57
	ldrb	r3, [r0, #60]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L57
	ldr	r0, [r0, #8]
	adds	r0, r0, #75
	bl	mf_ultralight_capability_container_write
	b	.L59
.L60:
	cbz	r6, .L61
	mov	r0, r4
	mov	r1, r7
	bl	mf_ultralight_i2c_provide_page_by_requested
	mov	r4, r0
.L61:
	ldr	r3, [r7, #8]
	ldr	r2, [r5]	@ unaligned
	add	r3, r3, r4, lsl #2
	str	r2, [r3, #63]	@ unaligned
	b	.L59
.L62:
	movs	r0, #4
	b	.L56
	.size	mf_ultralight_listener_perform_write, .-mf_ultralight_listener_perform_write
	.section	.rodata.mf_ultralight_listener_increase_counter_handler.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"CMD_INCR_CNT\000"
	.section	.text.mf_ultralight_listener_increase_counter_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_increase_counter_handler, %function
mf_ultralight_listener_increase_counter_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	ldr	r2, .L73
	movs	r0, #6
	mov	r6, r1
	ldr	r1, .L73+4
	bl	furi_log_print_format
	ldrh	r0, [r5, #16]
	movs	r1, #32
	bl	mf_ultralight_support_feature
	cbz	r0, .L71
	movs	r1, #1
	mov	r0, r6
	bl	bit_buffer_get_byte
	cmp	r0, #2
	mov	r4, r0
	bls	.L68
.L69:
	movs	r0, #4
.L70:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L68:
	ldr	r3, [r5, #8]
	add	r2, r0, #12
	ldr	r2, [r3, r2, lsl #2]
	mvn	r3, #-16777216
	cmp	r2, r3
	beq	.L72
	movs	r3, #0
	str	r3, [sp, #4]
	movs	r2, #2
	movs	r3, #3
	add	r1, sp, #4
	mov	r0, r6
	bl	bit_buffer_write_bytes_mid
	ldr	r3, [r5, #8]
	ldr	r1, [sp, #4]
	sxth	r4, r4
	add	r3, r3, r4, lsl #2
	ldr	r2, [r3, #48]
	add	r2, r2, r1
	cmp	r2, #16777216
	bcs	.L69
	str	r2, [r3, #48]
	movs	r0, #2
	b	.L70
.L71:
	movs	r0, #5
	b	.L70
.L72:
	movs	r0, #1
	b	.L70
.L74:
	.align	2
.L73:
	.word	.LC7
	.word	.LC1
	.size	mf_ultralight_listener_increase_counter_handler, .-mf_ultralight_listener_increase_counter_handler
	.section	.rodata.mf_ultralight_listener_auth_handler.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"CMD_AUTH\000"
	.section	.text.mf_ultralight_listener_auth_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_auth_handler, %function
mf_ultralight_listener_auth_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L90
	movs	r0, #6
	mov	r5, r1
	ldr	r1, .L90+4
	bl	furi_log_print_format
	ldrh	r0, [r4, #16]
	mov	r1, #256
	bl	mf_ultralight_support_feature
	cbz	r0, .L76
	movs	r3, #4
	mov	r0, r5
	movs	r2, #1
	add	r1, sp, r3
	bl	bit_buffer_write_bytes_mid
	ldr	r5, [r4, #56]
	cbz	r5, .L77
	ldr	r3, [sp, #4]
	str	r3, [r4, #52]
	movs	r3, #0
	strb	r3, [r4, #44]
	add	r2, r4, #32
	ldm	r2, {r0, r1, r2}
	ldr	r3, [r4, #484]
	blx	r5
.L77:
	ldr	r0, [r4, #20]
	add	r1, sp, #4
	adds	r0, r0, #8
	bl	mf_ultralight_auth_check_password
	mov	r5, r0
	mov	r1, r0
	mov	r0, r4
	bl	mf_ultralight_auth_limit_check_and_update
	cbnz	r0, .L80
	cbz	r5, .L76
	ldr	r1, [r4, #20]
	ldr	r0, [r4, #12]
	movs	r2, #2
	adds	r1, r1, #12
	movs	r5, #1
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	strb	r5, [r4, #4]
	bl	iso14443_3a_listener_send_standard_frame
	mov	r0, r5
.L79:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L76:
	movs	r0, #4
	b	.L79
.L80:
	movs	r0, #6
	b	.L79
.L91:
	.align	2
.L90:
	.word	.LC8
	.word	.LC1
	.size	mf_ultralight_listener_auth_handler, .-mf_ultralight_listener_auth_handler
	.section	.rodata.mf_ultralight_listener_read_counter_handler.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"CMD_READ_CNT\000"
	.section	.text.mf_ultralight_listener_read_counter_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_read_counter_handler, %function
mf_ultralight_listener_read_counter_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r1
	ldr	r2, .L109
	ldr	r1, .L109+4
	mov	r4, r0
	movs	r0, #6
	bl	furi_log_print_format
	movs	r1, #1
	mov	r0, r5
	bl	bit_buffer_get_byte
	movs	r1, #4
	mov	r5, r0
	ldrh	r0, [r4, #16]
	bl	mf_ultralight_support_feature
	cbz	r0, .L93
	ldrh	r0, [r4, #16]
	mov	r1, #2048
	bl	mf_ultralight_support_feature
	cbz	r0, .L94
	ldr	r3, [r4, #20]
	cbz	r3, .L93
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	lsls	r2, r3, #27
	bpl	.L93
	cmp	r5, #2
	bne	.L93
	lsls	r3, r3, #28
	bpl	.L95
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L93
.L95:
	ldr	r3, [r4, #8]
	ldr	r0, [r4, #12]
	adds	r5, r5, #12
	add	r1, sp, #4
	ldrh	r2, [r3, r5, lsl #2]
	ldr	r3, [r3, r5, lsl #2]
	strh	r2, [sp, #4]	@ movhi
	lsrs	r3, r3, #16
	movs	r2, #3
	strb	r3, [sp, #6]
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	movs	r0, #1
.L96:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L94:
	cmp	r5, #2
	bls	.L95
.L93:
	movs	r0, #4
	b	.L96
.L110:
	.align	2
.L109:
	.word	.LC9
	.word	.LC1
	.size	mf_ultralight_listener_read_counter_handler, .-mf_ultralight_listener_read_counter_handler
	.section	.text.mf_ultralight_listener_send_short_resp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_send_short_resp, %function
mf_ultralight_listener_send_short_resp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #12]
	movs	r1, #4
	bl	bit_buffer_set_size
	ldr	r0, [r4, #12]
	mov	r2, r5
	movs	r1, #0
	bl	bit_buffer_set_byte
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	iso14443_3a_listener_tx
	.size	mf_ultralight_listener_send_short_resp, .-mf_ultralight_listener_send_short_resp
	.section	.text.mf_ultralight_listener_run,"ax",%progbits
	.align	1
	.global	mf_ultralight_listener_run
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_run, %function
mf_ultralight_listener_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	mov	r3, r2
	ldr	r2, [r2, #4]
	ldrb	r5, [r3]	@ zero_extendqisi2
	ldr	r6, [r2]
	cmp	r5, #2
	bne	.L113
	mov	r0, r6
	bl	bit_buffer_get_size
	movs	r1, #0
	mov	r7, r0
	mov	r0, r6
	bl	bit_buffer_get_byte
	mov	r8, r0
	mov	r0, r4
	bl	mf_ultralight_composite_command_in_progress
	mov	r5, r0
	cbz	r0, .L114
	mov	r1, r6
	mov	r0, r4
	bl	mf_ultralight_composite_command_run
.L115:
	cmp	r0, #2
	bne	.L120
	movs	r1, #10
	mov	r0, r4
	bl	mf_ultralight_listener_send_short_resp
.L123:
	movs	r0, #0
.L137:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L114:
	ldr	r9, .L140
.L117:
	ldr	r3, [r9, #4]
	cmp	r3, r7
	beq	.L116
.L119:
	adds	r5, r5, #1
	cmp	r5, #14
	add	r9, r9, #12
	bne	.L117
	movs	r3, #0
	b	.L139
.L116:
	ldrb	r3, [r9]	@ zero_extendqisi2
	cmp	r3, r8
	bne	.L119
	ldr	r3, [r9, #8]
	mov	r1, r6
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	beq	.L119
	b	.L115
.L120:
	cmp	r0, #3
	beq	.L128
	cmp	r0, #1
	beq	.L123
	movs	r1, #0
	cmp	r0, #4
	strb	r1, [r4, #4]
	bne	.L124
.L138:
	mov	r0, r4
	bl	mf_ultralight_listener_send_short_resp
.L125:
	movs	r0, #3
	b	.L137
.L124:
	cmp	r0, #6
	bne	.L125
	movs	r1, #4
	b	.L138
.L113:
	cmp	r5, #3
	beq	.L126
	cmp	r5, #1
	bhi	.L123
.L126:
	mov	r0, r4
	bl	mf_ultralight_composite_command_reset
	mov	r1, r5
	mov	r0, r4
	bl	mf_ultralight_single_counter_try_to_unlock
	movs	r3, #0
	strb	r3, [r4, #60]
.L139:
	strb	r3, [r4, #4]
	b	.L125
.L128:
	movs	r0, #1
	b	.L137
.L141:
	.align	2
.L140:
	.word	mf_ultralight_command
	.size	mf_ultralight_listener_run, .-mf_ultralight_listener_run
	.section	.rodata.mf_ultralight_listener_fast_write_handler.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"CMD_FAST_WRITE\000"
	.section	.text.mf_ultralight_listener_fast_write_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_fast_write_handler, %function
mf_ultralight_listener_fast_write_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r2, .L147
	movs	r0, #6
	mov	r4, r1
	ldr	r1, .L147+4
	bl	furi_log_print_format
	ldrh	r0, [r5, #16]
	movs	r1, #64
	bl	mf_ultralight_support_feature
	cbz	r0, .L144
	movs	r1, #1
	mov	r0, r4
	bl	bit_buffer_get_byte
	movs	r1, #2
	mov	r5, r0
	mov	r0, r4
	bl	bit_buffer_get_byte
	cmp	r5, #240
	bne	.L145
	cmp	r0, #255
	ite	eq
	moveq	r0, #2
	movne	r0, #4
.L143:
	pop	{r3, r4, r5, pc}
.L144:
	movs	r0, #5
	b	.L143
.L145:
	movs	r0, #4
	b	.L143
.L148:
	.align	2
.L147:
	.word	.LC10
	.word	.LC1
	.size	mf_ultralight_listener_fast_write_handler, .-mf_ultralight_listener_fast_write_handler
	.section	.rodata.mf_ultralight_comp_write_handler_p2.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"CMD_CM_WR_2\000"
	.section	.text.mf_ultralight_comp_write_handler_p2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_comp_write_handler_p2, %function
mf_ultralight_comp_write_handler_p2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r2, .L151
	mov	r5, r1
	mov	r4, r0
	ldr	r1, .L151+4
	movs	r0, #6
	bl	furi_log_print_format
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	cmp	r0, #16
	bne	.L150
	mov	r0, r5
	bl	bit_buffer_get_data
	ldrb	r2, [r4, #76]	@ zero_extendqisi2
	mov	r1, r0
	movs	r3, #0
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_listener_perform_write
.L150:
	movs	r0, #4
	pop	{r4, r5, r6, pc}
.L152:
	.align	2
.L151:
	.word	.LC11
	.word	.LC1
	.size	mf_ultralight_comp_write_handler_p2, .-mf_ultralight_comp_write_handler_p2
	.section	.text.mf_ultralight_listener_check_access,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_check_access, %function
mf_ultralight_listener_check_access:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	ldrh	r0, [r0, #16]
	mov	r1, #32768
	mov	r6, r2
	bl	mf_ultralight_support_feature
	cbz	r0, .L154
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	mov	r2, r6
	mov	r1, r5
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_c_check_access
.L154:
	ldrh	r0, [r4, #16]
	mov	r1, #256
	bl	mf_ultralight_support_feature
	cbz	r0, .L155
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	mf_ultralight_common_check_access
.L155:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
	.size	mf_ultralight_listener_check_access, .-mf_ultralight_listener_check_access
	.section	.rodata.mf_ultralight_listener_write_page_handler.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"CMD_WRITE page %d\000"
.LC13:
	.ascii	"MAGIC: Allowing write to ULC key page %d\000"
	.section	.text.mf_ultralight_listener_write_page_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_write_page_handler, %function
mf_ultralight_listener_write_page_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r5, r0
	movs	r1, #1
	mov	r0, r7
	bl	bit_buffer_get_byte
	ldr	r3, [r5, #8]
	ldr	r2, .L170
	ldrh	r8, [r3, #2106]
	ldr	r1, .L170+4
	mov	r3, r0
	mov	r4, r0
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bl	mf_ultralight_is_i2c_tag
	mov	r6, r0
	cbz	r0, .L157
	mov	r2, r5
	mov	r1, r4
	mov	r0, r4
	bl	mf_ultralight_i2c_validate_pages
	cbz	r0, .L161
.L162:
	ldr	r3, [r5, #8]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L160
	sub	r3, r4, #44
	uxtb	r3, r3
	cmp	r3, #3
	bhi	.L160
	ldr	r2, .L170+8
	ldr	r1, .L170+4
	mov	r3, r4
	movs	r0, #4
	bl	furi_log_print_format
.L163:
	mov	r0, r7
	bl	bit_buffer_get_data
	mov	r3, r6
	mov	r2, r4
	adds	r1, r0, #2
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	mf_ultralight_listener_perform_write
.L157:
	cmp	r4, r8
	bls	.L162
.L161:
	movs	r0, #4
	pop	{r4, r5, r6, r7, r8, pc}
.L160:
	movs	r2, #1
	mov	r1, r4
	mov	r0, r5
	bl	mf_ultralight_listener_check_access
	cmp	r0, #0
	beq	.L161
	ldr	r0, [r5, #24]
	mov	r1, r4
	bl	mf_ultralight_static_lock_check_page
	cmp	r0, #0
	bne	.L161
	mov	r1, r4
	mov	r0, r5
	bl	mf_ultralight_dynamic_lock_check_page
	cmp	r0, #0
	beq	.L163
	b	.L161
.L171:
	.align	2
.L170:
	.word	.LC12
	.word	.LC1
	.word	.LC13
	.size	mf_ultralight_listener_write_page_handler, .-mf_ultralight_listener_write_page_handler
	.section	.text.mf_ultralight_listener_perform_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_perform_read, %function
mf_ultralight_listener_perform_read:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r6, r0
	str	r3, [sp, #8]
	ldrb	r3, [sp, #56]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r3, [r1, #8]
	uxtb	r0, r2
	ldrh	r10, [r3, #2106]
	mov	r4, r1
	mov	r7, r2
	bl	mf_ultralight_mirror_read_prepare
	movs	r5, #0
	mov	r8, r5
.L173:
	ldr	r3, [sp, #8]
	cmp	r5, r3
	bne	.L181
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	mf_ultralight_single_counter_try_increase
.L181:
	adds	r3, r7, r5
	uxth	fp, r3
	movs	r2, #0
	mov	r1, fp
	mov	r0, r4
	bl	mf_ultralight_listener_check_access
	add	r3, r6, r5, lsl #2
	str	r3, [sp, #4]
	ldr	r3, [sp]
	str	r0, [sp, #12]
	lsl	r9, r5, #2
	cbz	r3, .L174
	mov	r2, r4
	mov	r1, fp
	mov	r0, fp
	bl	mf_ultralight_i2c_validate_pages
	cbnz	r0, .L174
	str	r0, [r6, r9]	@ unaligned
.L177:
	adds	r5, r5, #1
	b	.L173
.L174:
	ldr	r2, [r4, #8]
	mov	r1, fp
	ldrb	r0, [r2, #4]	@ zero_extendqisi2
	bl	mf_ultralight_is_page_pwd_or_pack
	cbz	r0, .L176
	movs	r3, #0
	str	r3, [r6, r9]	@ unaligned
	b	.L177
.L176:
	ldr	r3, [sp]
	cbz	r3, .L178
	mov	r0, fp
	mov	r1, r4
	bl	mf_ultralight_i2c_provide_page_by_requested
	mov	fp, r0
.L178:
	ldr	r3, [sp, #12]
	cbnz	r3, .L179
	add	r3, r8, #1
	mov	r0, r8
	uxtb	r8, r3
.L180:
	ldr	r3, [r4, #8]
	ldr	r1, [sp, #4]
	add	r2, r0, #14
	add	r3, r3, r2, lsl #2
	uxtb	r0, r0
	ldr	r3, [r3, #7]	@ unaligned
	str	r3, [r6, r9]	@ unaligned
	mov	r2, r4
	bl	mf_ultralight_mirror_read_handler
	b	.L177
.L179:
	udiv	r2, fp, r10
	mls	r3, r10, r2, fp
	uxth	r0, r3
	b	.L180
	.size	mf_ultralight_listener_perform_read, .-mf_ultralight_listener_perform_read
	.section	.rodata.mf_ultralight_listener_fast_read_handler.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"CMD_FAST_READ\000"
	.section	.text.mf_ultralight_listener_fast_read_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_fast_read_handler, %function
mf_ultralight_listener_fast_read_handler:
	@ args = 0, pretend = 0, frame = 256
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #264
	movs	r0, #6
	ldr	r2, .L205
	mov	r4, r1
	ldr	r1, .L205+4
	bl	furi_log_print_format
	ldrh	r0, [r5, #16]
	movs	r1, #16
	bl	mf_ultralight_support_feature
	cmp	r0, #0
	beq	.L195
	ldr	r3, [r5, #8]
	movs	r1, #1
	mov	r0, r4
	ldrh	r8, [r3, #2106]
	bl	bit_buffer_get_byte
	movs	r1, #2
	mov	r6, r0
	mov	r0, r4
	bl	bit_buffer_get_byte
	ldr	r3, [r5, #8]
	mov	r4, r0
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bl	mf_ultralight_is_i2c_tag
	mov	r7, r0
	cbz	r0, .L190
	mov	r2, r5
	mov	r1, r4
	mov	r0, r6
	bl	mf_ultralight_i2c_validate_pages
	cbz	r0, .L191
.L193:
	cmp	r6, r4
	bls	.L192
.L191:
	movs	r0, #4
.L194:
	add	sp, sp, #264
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L190:
	cmp	r8, r4
	bls	.L191
	b	.L193
.L192:
	movs	r2, #0
	mov	r1, r6
	mov	r0, r5
	bl	mf_ultralight_listener_check_access
	cmp	r0, #0
	beq	.L191
	movs	r2, #0
	mov	r1, r4
	mov	r0, r5
	bl	mf_ultralight_listener_check_access
	cmp	r0, #0
	beq	.L191
	adds	r4, r4, #1
	subs	r4, r4, r6
	mov	r2, #256
	movs	r1, #0
	add	r0, sp, #8
	uxtb	r4, r4
	bl	memset
	cmp	r4, #64
	bhi	.L191
	mov	r3, r4
	mov	r2, r6
	mov	r1, r5
	add	r0, sp, #8
	str	r7, [sp]
	bl	mf_ultralight_listener_perform_read
	ldr	r0, [r5, #12]
	lsls	r2, r4, #2
	add	r1, sp, #8
	bl	bit_buffer_copy_bytes
	ldr	r1, [r5, #12]
	ldr	r0, [r5]
	bl	iso14443_3a_listener_send_standard_frame
	movs	r0, #1
	b	.L194
.L195:
	movs	r0, #5
	b	.L194
.L206:
	.align	2
.L205:
	.word	.LC14
	.word	.LC1
	.size	mf_ultralight_listener_fast_read_handler, .-mf_ultralight_listener_fast_read_handler
	.section	.rodata.mf_ultralight_listener_read_page_handler.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"CMD_READ: %d\000"
	.section	.text.mf_ultralight_listener_read_page_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_read_page_handler, %function
mf_ultralight_listener_read_page_handler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #28
	mov	r0, r1
	movs	r1, #1
	bl	bit_buffer_get_byte
	ldr	r3, [r4, #8]
	ldr	r2, .L216
	ldrh	r7, [r3, #2106]
	ldr	r1, .L216+4
	mov	r3, r0
	mov	r5, r0
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r3, [r4, #8]
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bl	mf_ultralight_is_i2c_tag
	mov	r6, r0
	cbz	r0, .L208
	mov	r2, r4
	mov	r1, r5
	mov	r0, r5
	bl	mf_ultralight_i2c_validate_pages
	cbz	r0, .L209
.L211:
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
	bl	mf_ultralight_listener_check_access
	cbz	r0, .L209
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	movs	r3, #4
	mov	r2, r5
	mov	r1, r4
	add	r0, sp, #8
	str	r6, [sp]
	bl	mf_ultralight_listener_perform_read
	ldr	r0, [r4, #12]
	movs	r2, #16
	add	r1, sp, #8
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	movs	r0, #1
.L212:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L208:
	cmp	r5, r7
	bls	.L211
.L209:
	movs	r0, #4
	b	.L212
.L217:
	.align	2
.L216:
	.word	.LC15
	.word	.LC1
	.size	mf_ultralight_listener_read_page_handler, .-mf_ultralight_listener_read_page_handler
	.section	.rodata.mf_ultralight_comp_write_handler_p1.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"CMD_CM_WR_1\000"
	.section	.text.mf_ultralight_comp_write_handler_p1,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_comp_write_handler_p1, %function
mf_ultralight_comp_write_handler_p1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r2, .L226
	movs	r0, #6
	mov	r5, r1
	ldr	r1, .L226+4
	bl	furi_log_print_format
	ldrh	r0, [r4, #16]
	movs	r1, #128
	bl	mf_ultralight_support_feature
	cbz	r0, .L222
	mov	r0, r5
	movs	r1, #1
	bl	bit_buffer_get_byte
	ldr	r3, [r4, #8]
	cmp	r0, #1
	ldrh	r3, [r3, #2106]
	mov	r5, r0
	bhi	.L220
.L221:
	movs	r0, #4
.L219:
	pop	{r3, r4, r5, pc}
.L220:
	subs	r3, r3, #1
	uxth	r3, r3
	cmp	r3, r0
	bcc	.L221
	mov	r1, r0
	movs	r2, #1
	mov	r0, r4
	bl	mf_ultralight_listener_check_access
	cmp	r0, #0
	beq	.L221
	ldr	r0, [r4, #24]
	mov	r1, r5
	bl	mf_ultralight_static_lock_check_page
	cmp	r0, #0
	bne	.L221
	mov	r1, r5
	mov	r0, r4
	bl	mf_ultralight_dynamic_lock_check_page
	cmp	r0, #0
	bne	.L221
	mov	r0, r4
	ldr	r1, .L226+8
	strb	r5, [r4, #76]
	bl	mf_ultralight_composite_command_set_next
	movs	r0, #2
	b	.L219
.L222:
	movs	r0, #5
	b	.L219
.L227:
	.align	2
.L226:
	.word	.LC16
	.word	.LC1
	.word	mf_ultralight_comp_write_handler_p2
	.size	mf_ultralight_comp_write_handler_p1, .-mf_ultralight_comp_write_handler_p1
	.section	.rodata.mf_ultralight_listener_read_signature_handler.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"CMD_READ_SIG\000"
	.section	.text.mf_ultralight_listener_read_signature_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_read_signature_handler, %function
mf_ultralight_listener_read_signature_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, .L231
	ldr	r2, .L231+4
	movs	r0, #6
	bl	furi_log_print_format
	ldrh	r0, [r4, #16]
	movs	r1, #2
	bl	mf_ultralight_support_feature
	cbz	r0, .L230
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #12]
	movs	r2, #32
	adds	r1, r1, #13
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	movs	r0, #1
.L229:
	pop	{r4, pc}
.L230:
	movs	r0, #5
	b	.L229
.L232:
	.align	2
.L231:
	.word	.LC1
	.word	.LC17
	.size	mf_ultralight_listener_read_signature_handler, .-mf_ultralight_listener_read_signature_handler
	.section	.rodata.mf_ultralight_listener_read_version_handler.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"CMD_GET_VERSION\000"
	.section	.text.mf_ultralight_listener_read_version_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_ultralight_listener_read_version_handler, %function
mf_ultralight_listener_read_version_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, .L236
	ldr	r2, .L236+4
	movs	r0, #6
	bl	furi_log_print_format
	ldrh	r0, [r4, #16]
	movs	r1, #1
	bl	mf_ultralight_support_feature
	cbz	r0, .L235
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #12]
	movs	r2, #8
	adds	r1, r1, #5
	bl	bit_buffer_copy_bytes
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	movs	r0, #1
.L234:
	pop	{r4, pc}
.L235:
	movs	r0, #5
	b	.L234
.L237:
	.align	2
.L236:
	.word	.LC1
	.word	.LC18
	.size	mf_ultralight_listener_read_version_handler, .-mf_ultralight_listener_read_version_handler
	.global	mf_ultralight_listener
	.section	.rodata.mf_ultralight_listener,"a"
	.align	2
	.type	mf_ultralight_listener, %object
	.size	mf_ultralight_listener, 20
mf_ultralight_listener:
	.word	mf_ultralight_listener_alloc
	.word	mf_ultralight_listener_free
	.word	mf_ultralight_listener_set_callback
	.word	mf_ultralight_listener_run
	.word	mf_ultralight_listener_get_data
	.section	.rodata.mf_ultralight_command,"a"
	.align	2
	.type	mf_ultralight_command, %object
	.size	mf_ultralight_command, 168
mf_ultralight_command:
	.byte	48
	.space	3
	.word	16
	.word	mf_ultralight_listener_read_page_handler
	.byte	58
	.space	3
	.word	24
	.word	mf_ultralight_listener_fast_read_handler
	.byte	-94
	.space	3
	.word	48
	.word	mf_ultralight_listener_write_page_handler
	.byte	-90
	.space	3
	.word	536
	.word	mf_ultralight_listener_fast_write_handler
	.byte	96
	.space	3
	.word	8
	.word	mf_ultralight_listener_read_version_handler
	.byte	60
	.space	3
	.word	16
	.word	mf_ultralight_listener_read_signature_handler
	.byte	57
	.space	3
	.word	16
	.word	mf_ultralight_listener_read_counter_handler
	.byte	62
	.space	3
	.word	16
	.word	mf_ultralight_listener_check_tearing_handler
	.byte	27
	.space	3
	.word	40
	.word	mf_ultralight_listener_auth_handler
	.byte	-91
	.space	3
	.word	48
	.word	mf_ultralight_listener_increase_counter_handler
	.byte	-62
	.space	3
	.word	16
	.word	mf_ultralight_sector_select_handler_p1
	.byte	-96
	.space	3
	.word	16
	.word	mf_ultralight_comp_write_handler_p1
	.byte	75
	.space	3
	.word	168
	.word	mf_ultralight_listener_vcsl_handler
	.byte	26
	.space	3
	.word	16
	.word	mf_ultralight_c_authenticate_handler_p1
