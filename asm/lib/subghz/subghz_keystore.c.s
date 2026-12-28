@ Main firmware build of lib/subghz/subghz_keystore.c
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
	.file	"subghz_keystore.c"
	.text
	.section	.text.subghz_keystore_mess_with_iv,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_mess_with_iv, %function
subghz_keystore_mess_with_iv:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	.syntax unified
	nani8:                  
ldrd  r0, r2, [r4, #0x0] 
lsl   r1, r0, #8         
lsl   r3, r2, #8         
orr   r3, r3, r0, lsr #24
uadd8 r1, r1, r0         
uadd8 r3, r3, r2         
strd  r1, r3, [r4, #0x0] 
ldrd  r1, r3, [r4, #0x8] 
lsl   r0, r1, #8         
orr   r0, r0, r2, lsr #24
lsl   r2, r3, #8         
orr   r2, r2, r1, lsr #24
uadd8 r1, r1, r0         
uadd8 r3, r3, r2         
strd  r1, r3, [r4, #0x8] 

	.thumb
	.syntax unified
	pop	{r4, pc}
	.size	subghz_keystore_mess_with_iv, .-subghz_keystore_mess_with_iv
	.section	.rodata.subghz_keystore_process_line.isra.0.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%16s:%hu:%64s\000"
.LC1:
	.ascii	"Failed to load line: %s\015\012\000"
.LC2:
	.ascii	"SubGhzKeystore\000"
	.section	.text.subghz_keystore_process_line.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_process_line.isra.0, %function
subghz_keystore_process_line.isra.0:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r5, #0
	sub	sp, sp, #108
	mov	r6, r1
	movs	r2, #13
	mov	r1, r5
	mov	r4, r0
	add	r0, sp, #20
	strh	r5, [sp, #14]	@ movhi
	str	r5, [sp, #16]
	add	r8, sp, #36
	bl	memset
	movs	r2, #61
	mov	r1, r5
	add	r0, sp, #40
	str	r5, [sp, #36]
	bl	memset
	ldr	r1, .L13
	str	r8, [sp]
	add	r3, sp, #14
	add	r2, sp, #16
	mov	r0, r6
	bl	sscanf
	movs	r2, #16
	mov	r10, r0
	mov	r1, r5
	add	r0, sp, r2
	bl	strtoull
	cmp	r10, #3
	mov	r9, r0
	mov	r7, r1
	bne	.L3
	ldrd	r3, r2, [r4]
	cmp	r3, r2
	ldrh	r6, [sp, #14]
	bcc	.L4
	cmp	r2, #8
	mov	r3, r2
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r5, r3, #1
	bcc	.L5
.L7:
	bl	abort
.L5:
	ldr	r2, .L13+4
	cmp	r5, r2
	bhi	.L7
	movs	r1, #48
	ldr	r0, [r4, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L7
	strd	r5, r0, [r4, #4]
.L4:
	ldr	r3, [r4]
	ldr	fp, [r4, #8]
	movs	r5, #24
	muls	r5, r3, r5
	adds	r3, r3, #1
	str	r3, [r4]
	mov	r0, r8
	bl	furi_string_alloc_set_str
	add	r10, fp, r5
	str	r0, [fp, r5]
	strd	r9, r7, [r10, #8]
	strh	r6, [r10, #16]	@ movhi
.L2:
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L3:
	ldr	r2, .L13+8
	ldr	r1, .L13+12
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
	b	.L2
.L14:
	.align	2
.L13:
	.word	.LC0
	.word	178956970
	.word	.LC1
	.word	.LC2
	.size	subghz_keystore_process_line.isra.0, .-subghz_keystore_process_line.isra.0
	.section	.rodata.subghz_keystore_read_file.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Unable to load decryption key\000"
.LC4:
	.ascii	"Decryption failed\000"
.LC5:
	.ascii	"Invalid encrypted data: %s\000"
.LC6:
	.ascii	"Malformed file\000"
	.section	.text.subghz_keystore_read_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_read_file, %function
subghz_keystore_read_file:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #84
	mov	r9, r0
	mov	r0, #512
	str	r1, [sp, #4]
	mov	r7, r2
	bl	malloc
	mov	r6, r0
	mov	r0, #1024
	bl	malloc
	mov	r4, r0
	cbz	r7, .L16
	mov	r1, r7
	movs	r0, #1
	bl	furi_hal_crypto_enclave_load_key
	cbnz	r0, .L16
	ldr	r2, .L50
	ldr	r1, .L50+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #1
.L17:
	mov	r0, r4
	bl	free
	mov	r0, r6
	bl	free
	mov	r0, r5
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L16:
	movs	r5, #0
.L32:
	ldr	r0, [sp, #4]
	movs	r2, #64
	add	r1, sp, #16
	bl	stream_read
	mov	r10, #0
	mov	r8, r0
.L18:
	uxth	r3, r10
	cmp	r3, r8
	bcc	.L31
	cmp	r8, #0
	bne	.L32
	movs	r5, #1
	b	.L30
.L31:
	adds	r3, r3, #80
	add	r3, sp, r3
	ldrb	r3, [r3, #-64]	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L19
	cmp	r5, #0
	beq	.L20
	cmp	r7, #0
	beq	.L21
	mov	r0, r4
	bl	strlen
	ands	r5, r0, #31
	mov	fp, r0
	bne	.L47
.L48:
	cmp	r5, fp
	mov	r3, #0
	bcc	.L24
	lsr	r2, fp, #1
	mov	r1, r6
	mov	r0, r4
	bl	furi_hal_crypto_decrypt
	mov	r5, r0
	cbz	r0, .L25
	mov	r1, r6
.L49:
	mov	r0, r9
	bl	subghz_keystore_process_line.isra.0
	b	.L26
.L24:
	ldrb	r0, [r4, r5]	@ zero_extendqisi2
	strb	r3, [sp, #14]
	add	r1, sp, #14
	strb	r3, [sp, #15]
	bl	hex_char_to_hex_nibble
	adds	r0, r4, #1
	add	r1, sp, #15
	ldrb	r0, [r0, r5]	@ zero_extendqisi2
	bl	hex_char_to_hex_nibble
	ldrb	ip, [sp, #14]	@ zero_extendqisi2
	ldrb	r1, [sp, #15]	@ zero_extendqisi2
	lsrs	r0, r5, #1
	orr	r1, r1, ip, lsl #4
	strb	r1, [r4, r0]
	adds	r5, r5, #2
	b	.L48
.L25:
	ldr	r2, .L50+8
	ldr	r1, .L50+4
	movs	r0, #2
	bl	furi_log_print_format
.L27:
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
	b	.L17
.L47:
	ldr	r2, .L50+12
	ldr	r1, .L50+4
	mov	r3, r4
	movs	r0, #2
	bl	furi_log_print_format
.L26:
	mov	r2, #512
	movs	r1, #0
	mov	r0, r6
	bl	memset
	mov	r2, #1024
	movs	r1, #0
	mov	r0, r4
	bl	memset
.L20:
	movs	r5, #0
	b	.L28
.L21:
	mov	r1, r4
	b	.L49
.L19:
	cmp	r3, #13
	beq	.L28
	cmp	r5, #1024
	bcs	.L29
	strb	r3, [r4, r5]
	adds	r5, r5, #1
.L28:
	add	r10, r10, #1
	b	.L18
.L29:
	ldr	r2, .L50+16
	ldr	r1, .L50+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #0
.L30:
	cmp	r7, #0
	beq	.L17
	b	.L27
.L51:
	.align	2
.L50:
	.word	.LC3
	.word	.LC2
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	subghz_keystore_read_file, .-subghz_keystore_read_file
	.section	.rodata.subghz_keystore_alloc.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"\000"
	.section	.text.subghz_keystore_alloc,"ax",%progbits
	.align	1
	.global	subghz_keystore_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_alloc, %function
subghz_keystore_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #20
	bl	malloc
	movs	r2, #0
	ldr	r1, .L53
	strb	r2, [r0, #16]
	strd	r2, r2, [r0]
	str	r2, [r0, #8]
	str	r1, [r0, #12]
	pop	{r3, pc}
.L54:
	.align	2
.L53:
	.word	.LC7
	.size	subghz_keystore_alloc, .-subghz_keystore_alloc
	.section	.text.subghz_keystore_reset_kl,"ax",%progbits
	.align	1
	.global	subghz_keystore_reset_kl
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_reset_kl, %function
subghz_keystore_reset_kl:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L56
	str	r3, [r0, #12]
	movs	r3, #0
	strb	r3, [r0, #16]
	bx	lr
.L57:
	.align	2
.L56:
	.word	.LC7
	.size	subghz_keystore_reset_kl, .-subghz_keystore_reset_kl
	.section	.text.subghz_keystore_free,"ax",%progbits
	.align	1
	.global	subghz_keystore_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_free, %function
subghz_keystore_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	movs	r5, #0
	movs	r7, #24
	mov	r8, #0
	mov	r9, #0
.L60:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	cmp	r3, r5
	bls	.L59
	mul	r3, r7, r5
	adds	r6, r0, r3
	ldr	r0, [r0, r3]
	bl	furi_string_free
	adds	r5, r5, #1
	strd	r8, [r6, #8]
	b	.L60
.L59:
	bl	free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	free
	.size	subghz_keystore_free, .-subghz_keystore_free
	.section	.rodata.subghz_keystore_load.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Loading keystore %s\000"
.LC9:
	.ascii	"storage\000"
.LC10:
	.ascii	"Unable to open file for read: %s\000"
.LC11:
	.ascii	"Missing or incorrect header\000"
.LC12:
	.ascii	"Encryption\000"
.LC13:
	.ascii	"Missing encryption type\000"
.LC14:
	.ascii	"Flipper SubGhz Keystore File\000"
.LC15:
	.ascii	"Type or version mismatch\000"
.LC16:
	.ascii	"IV\000"
.LC17:
	.ascii	"Missing IV\000"
.LC18:
	.ascii	"Unknown encryption\000"
	.section	.text.subghz_keystore_load,"ax",%progbits
	.align	1
	.global	subghz_keystore_load
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_load, %function
subghz_keystore_load:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	mov	r4, r1
	mov	r7, r0
	bl	furi_string_alloc
	ldr	r1, .L73
	ldr	r2, .L73+4
	mov	r3, r4
	mov	r6, r0
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, .L73+8
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r1, r4
	mov	r5, r0
	bl	flipper_format_file_open_existing
	cbnz	r0, .L62
	ldr	r2, .L73+12
	ldr	r1, .L73
	mov	r3, r4
	movs	r0, #2
	bl	furi_log_print_format
.L63:
	movs	r4, #0
.L65:
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L73+8
	bl	furi_record_close
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L62:
	mov	r2, sp
	mov	r1, r6
	mov	r0, r5
	bl	flipper_format_read_header
	cbnz	r0, .L64
	ldr	r2, .L73+16
.L71:
	ldr	r1, .L73
	movs	r0, #2
	bl	furi_log_print_format
	b	.L63
.L64:
	ldr	r1, .L73+20
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbnz	r0, .L66
	ldr	r2, .L73+24
	b	.L71
.L66:
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r1, .L73+28
	bl	strcmp
	ldr	r3, [sp]
	orrs	r0, r0, r3
	beq	.L67
	ldr	r2, .L73+32
	b	.L71
.L67:
	mov	r0, r5
	bl	flipper_format_get_raw_stream
	ldr	r2, [sp, #4]
	mov	r4, r0
	cbnz	r2, .L68
.L72:
	mov	r1, r4
	mov	r0, r7
	bl	subghz_keystore_read_file
	mov	r4, r0
	b	.L65
.L68:
	cmp	r2, #1
	bne	.L69
	ldr	r1, .L73+36
	movs	r3, #16
	add	r2, sp, #8
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L70
	ldr	r2, .L73+40
	b	.L71
.L70:
	add	r0, sp, #8
	bl	subghz_keystore_mess_with_iv
	add	r2, sp, #8
	b	.L72
.L69:
	ldr	r2, .L73+44
	b	.L71
.L74:
	.align	2
.L73:
	.word	.LC2
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.size	subghz_keystore_load, .-subghz_keystore_load
	.section	.rodata.subghz_keystore_save.str1.1,"aMS",%progbits,1
.LC19:
	.ascii	"Unable to open file for write: %s\000"
.LC20:
	.ascii	"Unable to add header\000"
.LC21:
	.ascii	"Unable to add Encryption\000"
.LC22:
	.ascii	"Unable to add IV\000"
.LC23:
	.ascii	"Unable to load encryption key\000"
.LC24:
	.ascii	"Encryption failed\000"
.LC26:
	.ascii	"%08lX%08lX:%hu:%s\000"
.LC27:
	.ascii	"Success. Encrypted: %zu of %zu\000"
.LC28:
	.ascii	"Failure. Encrypted: %zu of %zu\000"
.LC25:
	.ascii	"0123456789ABCDEF\000"
	.section	.text.subghz_keystore_save,"ax",%progbits
	.align	1
	.global	subghz_keystore_save
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_save, %function
subghz_keystore_save:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r0
	sub	sp, sp, #60
	ldr	r0, .L96
	mov	r9, r1
	mov	r5, r2
	bl	furi_record_open
	mov	r6, r0
	mov	r0, #512
	bl	malloc
	mov	r7, r0
	mov	r0, #1024
	bl	malloc
	mov	r4, r0
	mov	r0, r6
	bl	flipper_format_file_alloc
	mov	r1, r9
	mov	r6, r0
	bl	flipper_format_file_open_always
	cbnz	r0, .L76
	ldr	r2, .L96+4
	ldr	r1, .L96+8
	mov	r3, r9
	movs	r0, #2
	bl	furi_log_print_format
.L77:
	mov	r8, #0
	b	.L92
.L76:
	ldr	r1, .L96+12
	movs	r2, #0
	mov	r0, r6
	bl	flipper_format_write_header_cstr
	cbnz	r0, .L78
	ldr	r2, .L96+16
.L94:
	ldr	r1, .L96+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L77
.L78:
	mov	r9, #1
	ldr	r1, .L96+20
	str	r9, [sp, #32]
	mov	r3, r9
	add	r2, sp, #32
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L79
	ldr	r2, .L96+24
	b	.L94
.L79:
	ldr	r1, .L96+28
	movs	r3, #16
	mov	r2, r5
	mov	r0, r6
	bl	flipper_format_write_hex
	cbnz	r0, .L80
	ldr	r2, .L96+32
	b	.L94
.L80:
	mov	r0, r5
	bl	subghz_keystore_mess_with_iv
	mov	r1, r5
	mov	r0, r9
	bl	furi_hal_crypto_enclave_load_key
	cbnz	r0, .L81
	ldr	r2, .L96+36
	b	.L94
.L81:
	mov	r0, r6
	bl	flipper_format_get_raw_stream
	movs	r5, #0
	str	r0, [sp, #20]
.L82:
	ldr	r3, [r8]
	cmp	r5, r3
	bcs	.L84
	movs	r3, #24
	ldr	fp, [r8, #8]
	mul	r9, r3, r5
	add	r10, fp, r9
	mov	r2, #512
	movs	r1, #0
	mov	r0, r7
	bl	memset
	movs	r1, #0
	mov	r2, #1024
	mov	r0, r4
	bl	memset
	ldr	r2, [r10, #8]
	ldr	r3, [r10, #12]
	ldr	r0, [fp, r9]
	ldrh	r10, [r10, #16]
	str	r2, [sp, #28]
	str	r3, [sp, #24]
	bl	furi_string_get_cstr
	ldr	r2, [sp, #28]
	ldr	r3, [sp, #24]
	str	r2, [sp]
	strd	r10, r0, [sp, #4]
	ldr	r2, .L96+40
	mov	r1, #512
	mov	r0, r7
	bl	snprintf
	ands	r3, r0, #15
	mov	r9, r0
	beq	.L89
	rsbs	r2, r9, #0
	and	r2, r2, #15
	it	pl
	rsbpl	r3, r2, #0
	rsb	r3, r3, #16
	add	r9, r9, r3
.L89:
	mov	r2, r9
	mov	r1, r4
	mov	r0, r7
	bl	furi_hal_crypto_encrypt
	cbnz	r0, .L83
	ldr	r2, .L96+44
	ldr	r1, .L96+8
	movs	r0, #2
	bl	furi_log_print_format
.L84:
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
	ldr	r3, [r8]
	cmp	r5, r3
	ite	eq
	moveq	r8, #1
	movne	r8, #0
	bne	.L90
	ldr	r2, .L96+48
	ldr	r1, .L96+8
	str	r5, [sp]
	mov	r3, r5
	movs	r0, #4
.L95:
	bl	furi_log_print_format
.L92:
	mov	r0, r6
	bl	flipper_format_free
	mov	r0, r4
	bl	free
	mov	r0, r7
	bl	free
	ldr	r0, .L96
	bl	furi_record_close
	mov	r0, r8
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L83:
	ldr	r3, .L96+52
	add	r2, sp, #36
	add	lr, r3, #16
.L85:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	ip, r2
	stmia	ip!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, lr
	mov	r2, ip
	bne	.L85
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [ip]
	add	r3, r4, r9
	add	r1, r4, r9, lsl #1
	mov	r0, r3
.L86:
	subs	r2, r0, r3
	cmp	r9, r2
	bgt	.L87
	mov	r1, r4
	ldr	r0, [sp, #20]
	bl	stream_write_cstring
	ldr	r0, [sp, #20]
	movs	r1, #10
	bl	stream_write_char
	adds	r5, r5, #1
	b	.L82
.L87:
	ldrb	r2, [r3, #-1]!	@ zero_extendqisi2
	and	r2, r2, #15
	adds	r2, r2, #56
	add	r2, sp, r2
	add	ip, sp, #56
	ldrb	r2, [r2, #-20]	@ zero_extendqisi2
	strb	r2, [r1, #-1]
	ldrb	r2, [r3]	@ zero_extendqisi2
	add	r2, ip, r2, lsr #4
	ldrb	r2, [r2, #-20]	@ zero_extendqisi2
	strb	r2, [r1, #-2]!
	b	.L86
.L90:
	str	r3, [sp]
	ldr	r2, .L96+56
	ldr	r1, .L96+8
	mov	r3, r5
	movs	r0, #2
	b	.L95
.L97:
	.align	2
.L96:
	.word	.LC9
	.word	.LC19
	.word	.LC2
	.word	.LC14
	.word	.LC20
	.word	.LC12
	.word	.LC21
	.word	.LC16
	.word	.LC22
	.word	.LC23
	.word	.LC26
	.word	.LC24
	.word	.LC27
	.word	.LC25
	.word	.LC28
	.size	subghz_keystore_save, .-subghz_keystore_save
	.section	.text.subghz_keystore_get_data,"ax",%progbits
	.align	1
	.global	subghz_keystore_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_get_data, %function
subghz_keystore_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	subghz_keystore_get_data, .-subghz_keystore_get_data
	.section	.rodata.subghz_keystore_raw_encrypted_save.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"Flipper SubGhz Keystore RAW File\000"
.LC30:
	.ascii	"Already encryption\000"
.LC31:
	.ascii	"RAW\000"
.LC32:
	.ascii	"Encrypt_data\000"
.LC33:
	.ascii	"Unable to add Encrypt_data\000"
	.section	.text.subghz_keystore_raw_encrypted_save,"ax",%progbits
	.align	1
	.global	subghz_keystore_raw_encrypted_save
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_raw_encrypted_save, %function
subghz_keystore_raw_encrypted_save:
	@ args = 0, pretend = 0, frame = 112
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #116
	mov	r10, r1
	mov	r7, r2
	mov	r8, r0
	bl	furi_string_alloc
	mov	r9, r0
	ldr	r0, .L124
	bl	furi_record_open
	mov	r5, r0
	mov	r0, #1024
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	flipper_format_file_alloc
	mov	r1, r8
	mov	r6, r0
	bl	flipper_format_file_open_existing
	cbnz	r0, .L100
	ldr	r2, .L124+4
	mov	r3, r8
.L122:
	ldr	r1, .L124+8
	movs	r0, #2
	bl	furi_log_print_format
.L101:
	movs	r7, #0
	b	.L118
.L100:
	add	r2, sp, #16
	mov	r1, r9
	mov	r0, r6
	bl	flipper_format_read_header
	cbnz	r0, .L102
	ldr	r2, .L124+12
.L123:
	ldr	r1, .L124+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L101
.L102:
	ldr	r1, .L124+16
	movs	r3, #1
	add	r2, sp, #20
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L103
	ldr	r2, .L124+20
	b	.L123
.L103:
	mov	r0, r9
	bl	furi_string_get_cstr
	ldr	r1, .L124+24
	bl	strcmp
	ldr	r3, [sp, #16]
	orrs	r0, r0, r3
	beq	.L104
	ldr	r2, .L124+28
	b	.L123
.L104:
	ldr	fp, [sp, #20]
	cmp	fp, #0
	beq	.L105
	ldr	r2, .L124+32
	b	.L123
.L105:
	mov	r0, r6
	bl	flipper_format_get_raw_stream
	mov	r8, r0
	mov	r0, r5
	bl	flipper_format_file_alloc
	mov	r1, r10
	mov	r5, r0
	bl	flipper_format_file_open_always
	cbnz	r0, .L106
	ldr	r2, .L124+36
	mov	r3, r10
	b	.L122
.L106:
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r2, fp
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_write_header_cstr
	cbnz	r0, .L107
	ldr	r2, .L124+40
	b	.L123
.L107:
	movs	r3, #1
	ldr	r1, .L124+16
	str	r3, [sp, #24]
	add	r2, sp, #24
	mov	r0, r5
	bl	flipper_format_write_uint32
	cbnz	r0, .L108
	ldr	r2, .L124+44
	b	.L123
.L108:
	ldr	r1, .L124+48
	movs	r3, #16
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_write_hex
	cbnz	r0, .L109
	ldr	r2, .L124+52
	b	.L123
.L109:
	ldr	r2, .L124+56
	ldr	r1, .L124+60
	mov	r0, r5
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L110
	ldr	r2, .L124+64
	b	.L123
.L110:
	mov	r0, r7
	bl	subghz_keystore_mess_with_iv
	mov	r1, r7
	movs	r0, #1
	bl	furi_hal_crypto_enclave_load_key
	mov	r7, r0
	cbnz	r0, .L111
	ldr	r2, .L124+68
	b	.L123
.L111:
	mov	r0, r5
	bl	flipper_format_get_raw_stream
	movs	r2, #1
	str	r0, [sp, #4]
	add	r1, sp, #48
	mov	r0, r8
	bl	stream_read
	mov	r10, #0
.L117:
	movs	r2, #64
	movs	r1, #0
	add	r0, sp, #48
	bl	memset
	movs	r2, #64
	add	r1, sp, #48
	mov	r0, r8
	bl	stream_read
	cmp	r0, #0
	beq	.L112
	add	r9, sp, #48
	mov	fp, #0
.L113:
	ldrb	r0, [r9]	@ zero_extendqisi2
	strb	r10, [sp, #15]
	add	r1, sp, #15
	strb	r10, [sp, #28]
	bl	hex_char_to_hex_nibble
	ldrb	r0, [r9, #1]	@ zero_extendqisi2
	add	r1, sp, #28
	bl	hex_char_to_hex_nibble
	ubfx	r2, fp, #1, #15
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	ldrb	r1, [sp, #28]	@ zero_extendqisi2
	add	r3, r2, #112
	add	r2, sp, r3
	add	fp, fp, #2
	orr	r1, r1, r0, lsl #4
	cmp	fp, #64
	strb	r1, [r2, #-64]
	add	r9, r9, #2
	bne	.L113
	mov	r2, #1024
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r2, #32
	mov	r1, r4
	add	r0, sp, #48
	bl	furi_hal_crypto_encrypt
	cbnz	r0, .L114
	ldr	r2, .L124+72
	ldr	r1, .L124+8
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r5
	bl	flipper_format_free
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
	b	.L101
.L114:
	ldr	r2, .L124+76
	add	r3, sp, #28
	add	lr, r2, #16
.L115:
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	mov	ip, r3
	stmia	ip!, {r0, r1}
	adds	r2, r2, #8
	cmp	r2, lr
	mov	r3, ip
	bne	.L115
	ldrb	r2, [r2]	@ zero_extendqisi2
	strb	r2, [ip]
	mov	r1, r4
	add	r2, r4, #32
.L116:
	ldrb	r3, [r2, #-1]!	@ zero_extendqisi2
	and	r3, r3, #15
	adds	r3, r3, #112
	add	r3, sp, r3
	add	r0, sp, #112
	ldrb	r3, [r3, #-84]	@ zero_extendqisi2
	strb	r3, [r1, #63]
	ldrb	r3, [r2]	@ zero_extendqisi2
	add	r3, r0, r3, lsr #4
	cmp	r4, r2
	ldrb	r3, [r3, #-84]	@ zero_extendqisi2
	strb	r3, [r1, #62]
	sub	r1, r1, #2
	bne	.L116
	ldr	r0, [sp, #4]
	mov	r1, r4
	bl	stream_write_cstring
	b	.L117
.L112:
	mov	r0, r5
	bl	flipper_format_free
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
.L118:
	mov	r0, r6
	bl	flipper_format_free
	mov	r0, r4
	bl	free
	ldr	r0, .L124
	bl	furi_record_close
	mov	r0, r7
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L125:
	.align	2
.L124:
	.word	.LC9
	.word	.LC10
	.word	.LC2
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC29
	.word	.LC15
	.word	.LC30
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC16
	.word	.LC22
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.size	subghz_keystore_raw_encrypted_save, .-subghz_keystore_raw_encrypted_save
	.section	.rodata.subghz_keystore_raw_get_data.str1.1,"aMS",%progbits,1
.LC34:
	.ascii	"Missing Encrypt_data\000"
.LC35:
	.ascii	"Seek position exceeds file size\000"
	.section	.text.subghz_keystore_raw_get_data,"ax",%progbits
	.align	1
	.global	subghz_keystore_raw_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_raw_get_data, %function
subghz_keystore_raw_get_data:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #60
	add	r7, sp, #0
	mov	r4, r1
	str	r2, [r7, #8]
	mov	fp, r3
	mov	r5, r0
	bl	furi_string_alloc
	str	r0, [r7, #20]
	ldr	r0, .L154
	bl	furi_record_open
	mov	r6, r0
	mov	r0, #512
	bl	malloc
	mov	r10, r0
	mov	r0, r6
	bl	flipper_format_file_alloc
	mov	r1, r5
	mov	r6, r0
	str	sp, [r7, #12]
	bl	flipper_format_file_open_existing
	cbnz	r0, .L127
	ldr	r2, .L154+4
	ldr	r1, .L154+8
	mov	r3, r5
	movs	r0, #2
	bl	furi_log_print_format
.L128:
	movs	r4, #0
	ldr	sp, [r7, #12]
	b	.L148
.L127:
	ldr	r1, [r7, #20]
	add	r2, r7, #32
	mov	r0, r6
	bl	flipper_format_read_header
	cbnz	r0, .L129
	ldr	r2, .L154+12
.L153:
	ldr	r1, .L154+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L128
.L129:
	ldr	r1, .L154+16
	movs	r3, #1
	add	r2, r7, #36
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L130
	ldr	r2, .L154+20
	b	.L153
.L130:
	ldr	r0, [r7, #20]
	bl	furi_string_get_cstr
	ldr	r1, .L154+24
	bl	strcmp
	ldr	r3, [r7, #32]
	orrs	r0, r0, r3
	beq	.L131
	ldr	r2, .L154+28
	b	.L153
.L131:
	mov	r0, r6
	bl	flipper_format_get_raw_stream
	ldr	r3, [r7, #36]
	cmp	r3, #1
	mov	r9, r0
	beq	.L132
	ldr	r2, .L154+32
	b	.L153
.L132:
	cmp	r4, #15
	bhi	.L133
	ldr	r1, .L154+36
	movs	r3, #16
	add	r2, r7, #40
	mov	r0, r6
	bl	flipper_format_read_hex
	cbnz	r0, .L134
	ldr	r2, .L154+40
	b	.L153
.L134:
	add	r0, r7, #40
	bl	subghz_keystore_mess_with_iv
.L133:
	ldr	r2, [r7, #20]
	ldr	r1, .L154+44
	mov	r0, r6
	bl	flipper_format_read_string
	cbnz	r0, .L135
	ldr	r2, .L154+48
	b	.L153
.L135:
	and	r3, r4, #15
	str	r3, [r7, #16]
	rsb	r3, r3, #16
	cmp	r3, fp
	ittte	cc
	lsrcc	r5, fp, #4
	addcc	r5, r5, #2
	lslcc	r5, r5, #5
	movcs	r5, #32
	sub	sp, sp, r5
	movs	r2, #1
	mov	r1, sp
	mov	r0, r9
	bl	stream_read
	mov	r0, r9
	bl	stream_size
	str	r0, [r7, #4]
	mov	r0, r9
	bl	stream_tell
	ldr	r3, [r7, #4]
	add	r2, r4, fp
	subs	r3, r3, r0
	cmp	r3, r2, lsl #1
	mov	r8, sp
	bcs	.L137
	ldr	r2, .L154+52
	b	.L153
.L137:
	cmp	r4, #15
	bhi	.L138
.L143:
	add	r1, r7, #40
	movs	r0, #1
	bl	furi_hal_crypto_enclave_load_key
	cbnz	r0, .L139
	ldr	r2, .L154+56
	b	.L153
.L138:
	lsrs	r1, r4, #4
	subs	r1, r1, #1
	movs	r2, #0
	lsls	r1, r1, #5
	mov	r0, r9
	bl	stream_seek
	movs	r2, #32
	mov	r1, sp
	mov	r0, r9
	bl	stream_read
	movs	r4, #0
	subs	r2, r0, #1
.L151:
	cmp	r4, r2
	mov	r3, #0
	bcs	.L143
	ldrb	r0, [r8, r4]	@ zero_extendqisi2
	str	r2, [r7, #4]
	add	r1, r7, #30
	strb	r3, [r7, #30]
	strb	r3, [r7, #31]
	bl	hex_char_to_hex_nibble
	add	r0, r8, r4
	add	r1, r7, #31
	ldrb	r0, [r0, #1]	@ zero_extendqisi2
	bl	hex_char_to_hex_nibble
	ldrb	ip, [r7, #30]	@ zero_extendqisi2
	ldrb	r1, [r7, #31]	@ zero_extendqisi2
	ldr	r2, [r7, #4]
	add	r3, r7, #56
	add	r0, r3, r4, lsr #1
	orr	r1, r1, ip, lsl #4
	adds	r4, r4, #2
	strb	r1, [r0, #-16]
	uxth	r4, r4
	b	.L151
.L139:
	mov	r2, r5
	movs	r1, #0
	mov	r0, r8
	bl	memset
	mov	r0, r9
	mov	r2, r5
	mov	r1, r8
	bl	stream_read
	movs	r4, #0
	add	r9, r0, #-1
.L152:
	cmp	r4, r9
	mov	r3, #0
	bcc	.L145
	mov	r2, #512
	movs	r1, #0
	mov	r0, r10
	bl	memset
	lsrs	r2, r5, #1
	mov	r1, r10
	mov	r0, r8
	bl	furi_hal_crypto_decrypt
	mov	r4, r0
	cbnz	r0, .L146
	ldr	r2, .L154+60
	ldr	r1, .L154+8
	movs	r0, #2
	bl	furi_log_print_format
.L147:
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
	ldr	sp, [r7, #12]
.L148:
	mov	r0, r6
	bl	flipper_format_free
	ldr	r0, .L154
	bl	furi_record_close
	mov	r0, r10
	bl	free
	ldr	r0, [r7, #20]
	bl	furi_string_free
	mov	r0, r4
	adds	r7, r7, #60
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L145:
	ldrb	r0, [r8, r4]	@ zero_extendqisi2
	strb	r3, [r7, #30]
	add	r1, r7, #30
	strb	r3, [r7, #31]
	bl	hex_char_to_hex_nibble
	add	r2, r8, r4
	add	r1, r7, #31
	ldrb	r0, [r2, #1]	@ zero_extendqisi2
	bl	hex_char_to_hex_nibble
	ldrb	r0, [r7, #30]	@ zero_extendqisi2
	ldrb	r2, [r7, #31]	@ zero_extendqisi2
	lsrs	r1, r4, #1
	orr	r2, r2, r0, lsl #4
	adds	r4, r4, #2
	strb	r2, [r8, r1]
	uxth	r4, r4
	b	.L152
.L146:
	ldr	r1, [r7, #16]
	ldr	r0, [r7, #8]
	mov	r2, fp
	add	r1, r1, r10
	bl	memcpy
	b	.L147
.L155:
	.align	2
.L154:
	.word	.LC9
	.word	.LC10
	.word	.LC2
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC29
	.word	.LC15
	.word	.LC18
	.word	.LC16
	.word	.LC17
	.word	.LC32
	.word	.LC34
	.word	.LC35
	.word	.LC23
	.word	.LC4
	.size	subghz_keystore_raw_get_data, .-subghz_keystore_raw_get_data
