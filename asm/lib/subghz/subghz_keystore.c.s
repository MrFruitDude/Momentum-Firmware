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
	.section	.rodata.subghz_keystore_to_hex.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"0123456789ABCDEF\000"
	.section	.text.subghz_keystore_to_hex,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_to_hex, %function
subghz_keystore_to_hex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r4, .L5
	adds	r2, r0, r1
	add	r1, r0, r1, lsl #1
.L3:
	cmp	r2, r0
	bne	.L4
	pop	{r4, r5, pc}
.L4:
	ldrb	r3, [r2, #-1]!	@ zero_extendqisi2
	and	r5, r3, #15
	lsrs	r3, r3, #4
	ldrb	r5, [r4, r5]	@ zero_extendqisi2
	ldrb	r3, [r4, r3]	@ zero_extendqisi2
	strb	r5, [r1, #-1]
	strb	r3, [r1, #-2]!
	b	.L3
.L6:
	.align	2
.L5:
	.word	.LC0
	.size	subghz_keystore_to_hex, .-subghz_keystore_to_hex
	.section	.rodata.subghz_keystore_open_file.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Unable to open file for read: %s\000"
.LC2:
	.ascii	"SubGhzKeystore\000"
@ Furi log format
.LC3:
	.ascii	"Missing or incorrect header\000"
.LC4:
	.ascii	"Encryption\000"
@ Furi log format
.LC5:
	.ascii	"Missing encryption type\000"
@ Furi log format
.LC6:
	.ascii	"Type or version mismatch\000"
	.section	.text.subghz_keystore_open_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_open_file, %function
subghz_keystore_open_file:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r6, r1
	mov	r7, r2
	mov	r8, r3
	bl	furi_string_alloc
	mov	r1, r6
	mov	r5, r0
	mov	r0, r4
	bl	flipper_format_file_open_existing
	cbnz	r0, .L8
	ldr	r2, .L17
	ldr	r1, .L17+4
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
.L9:
	movs	r4, #0
.L11:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L8:
	add	r2, sp, #4
	mov	r1, r5
	mov	r0, r4
	bl	flipper_format_read_header
	cbnz	r0, .L10
	ldr	r2, .L17+8
.L16:
	ldr	r1, .L17+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L9
.L10:
	mov	r0, r4
	ldr	r1, .L17+12
	movs	r3, #1
	mov	r2, r8
	bl	flipper_format_read_uint32
	mov	r4, r0
	cbnz	r0, .L12
	ldr	r2, .L17+16
	b	.L16
.L12:
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r7
	bl	strcmp
	ldr	r3, [sp, #4]
	orrs	r0, r0, r3
	beq	.L11
	ldr	r2, .L17+20
	b	.L16
.L18:
	.align	2
.L17:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	subghz_keystore_open_file, .-subghz_keystore_open_file
	.section	.text.subghz_keystore_from_hex,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_from_hex, %function
subghz_keystore_from_hex:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	add	r6, r1, r2, lsr #1
	movs	r7, #0
.L20:
	cmp	r4, r6
	add	r5, r5, #2
	bne	.L21
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L21:
	add	r1, sp, #6
	ldrb	r0, [r5, #-2]	@ zero_extendqisi2
	strb	r7, [sp, #6]
	strb	r7, [sp, #7]
	bl	hex_char_to_hex_nibble
	ldrb	r0, [r5, #-1]	@ zero_extendqisi2
	add	r1, sp, #7
	bl	hex_char_to_hex_nibble
	ldrb	r2, [sp, #6]	@ zero_extendqisi2
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #4
	strb	r3, [r4], #1
	b	.L20
	.size	subghz_keystore_from_hex, .-subghz_keystore_from_hex
	.section	.rodata.subghz_keystore_create_file.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Unable to open file for write: %s\000"
@ Furi log format
.LC8:
	.ascii	"Unable to add header\000"
@ Furi log format
.LC9:
	.ascii	"Unable to add Encryption\000"
.LC10:
	.ascii	"IV\000"
@ Furi log format
.LC11:
	.ascii	"Unable to add IV\000"
	.section	.text.subghz_keystore_create_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_create_file, %function
subghz_keystore_create_file:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r1
	mov	r6, r2
	mov	r5, r3
	bl	flipper_format_file_open_always
	cbnz	r0, .L23
	ldr	r2, .L29
	ldr	r1, .L29+4
	mov	r3, r7
	movs	r0, #2
	bl	furi_log_print_format
.L24:
	movs	r0, #0
.L26:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L23:
	movs	r2, #0
	mov	r1, r6
	mov	r0, r4
	bl	flipper_format_write_header_cstr
	cbnz	r0, .L25
	ldr	r2, .L29+8
.L28:
	ldr	r1, .L29+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L24
.L25:
	movs	r3, #1
	ldr	r1, .L29+12
	str	r3, [sp, #4]
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbnz	r0, .L27
	ldr	r2, .L29+16
	b	.L28
.L27:
	ldr	r1, .L29+20
	movs	r3, #16
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	bne	.L26
	ldr	r2, .L29+24
	b	.L28
.L30:
	.align	2
.L29:
	.word	.LC7
	.word	.LC2
	.word	.LC8
	.word	.LC4
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.size	subghz_keystore_create_file, .-subghz_keystore_create_file
	.section	.rodata.subghz_keystore_load_key.str1.1,"aMS",%progbits,1
@ Furi log format
.LC12:
	.ascii	"Unable to load encryption key\000"
	.section	.text.subghz_keystore_load_key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_load_key, %function
subghz_keystore_load_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r1, r0
	movs	r0, #1
	bl	furi_hal_crypto_enclave_load_key
	mov	r4, r0
	cbnz	r0, .L32
	ldr	r2, .L33
	ldr	r1, .L33+4
	movs	r0, #2
	bl	furi_log_print_format
.L32:
	mov	r0, r4
	pop	{r4, pc}
.L34:
	.align	2
.L33:
	.word	.LC12
	.word	.LC2
	.size	subghz_keystore_load_key, .-subghz_keystore_load_key
	.section	.rodata.subghz_keystore_process_line.isra.0.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"%16s:%hu:%64s\000"
@ Furi log format
.LC14:
	.ascii	"Failed to load line: %s\015\012\000"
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
	ldr	r1, .L46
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
	bne	.L36
	ldrd	r3, r2, [r4]
	cmp	r3, r2
	ldrh	r6, [sp, #14]
	bcc	.L37
	cmp	r2, #8
	mov	r3, r2
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r5, r3, #1
	bcc	.L38
.L40:
	bl	abort
.L38:
	ldr	r2, .L46+4
	cmp	r5, r2
	bhi	.L40
	movs	r1, #48
	ldr	r0, [r4, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L40
	strd	r5, r0, [r4, #4]
.L37:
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
.L35:
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L36:
	ldr	r2, .L46+8
	ldr	r1, .L46+12
	mov	r3, r6
	movs	r0, #2
	bl	furi_log_print_format
	b	.L35
.L47:
	.align	2
.L46:
	.word	.LC13
	.word	178956970
	.word	.LC14
	.word	.LC2
	.size	subghz_keystore_process_line.isra.0, .-subghz_keystore_process_line.isra.0
	.section	.rodata.subghz_keystore_read_file.str1.1,"aMS",%progbits,1
@ Furi log format
.LC15:
	.ascii	"Unable to load decryption key\000"
@ Furi log format
.LC16:
	.ascii	"Decryption failed\000"
@ Furi log format
.LC17:
	.ascii	"Invalid encrypted data: %s\000"
@ Furi log format
.LC18:
	.ascii	"Malformed file\000"
	.section	.text.subghz_keystore_read_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_read_file, %function
subghz_keystore_read_file:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r0
	sub	sp, sp, #68
	mov	r0, #512
	mov	fp, r1
	mov	r7, r2
	bl	malloc
	mov	r6, r0
	mov	r0, #1024
	bl	malloc
	mov	r4, r0
	cbz	r7, .L49
	mov	r1, r7
	movs	r0, #1
	bl	furi_hal_crypto_enclave_load_key
	cbnz	r0, .L49
	ldr	r2, .L78
	ldr	r1, .L78+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #1
.L50:
	mov	r0, r4
	bl	free
	mov	r0, r6
	bl	free
	mov	r0, r5
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L49:
	movs	r5, #0
.L63:
	movs	r2, #64
	mov	r1, sp
	mov	r0, fp
	bl	stream_read
	mov	r10, #0
	mov	r8, r0
.L51:
	uxth	r3, r10
	cmp	r3, r8
	bcc	.L62
	cmp	r8, #0
	bne	.L63
	movs	r5, #1
	b	.L61
.L62:
	adds	r3, r3, #64
	add	r3, sp, r3
	ldrb	r3, [r3, #-64]	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L52
	cbz	r5, .L53
	cbz	r7, .L54
	mov	r0, r4
	bl	strlen
	lsls	r3, r0, #27
	mov	r5, r0
	bne	.L55
	mov	r2, r0
	mov	r1, r4
	mov	r0, r4
	bl	subghz_keystore_from_hex
	lsrs	r2, r5, #1
	mov	r1, r6
	mov	r0, r4
	bl	furi_hal_crypto_decrypt
	mov	r5, r0
	cbz	r0, .L56
	mov	r1, r6
.L77:
	mov	r0, r9
	bl	subghz_keystore_process_line.isra.0
	b	.L57
.L56:
	ldr	r2, .L78+8
	ldr	r1, .L78+4
	movs	r0, #2
	bl	furi_log_print_format
.L58:
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
	b	.L50
.L55:
	ldr	r2, .L78+12
	ldr	r1, .L78+4
	mov	r3, r4
	movs	r0, #2
	bl	furi_log_print_format
.L57:
	mov	r2, #512
	movs	r1, #0
	mov	r0, r6
	bl	memset
	mov	r2, #1024
	movs	r1, #0
	mov	r0, r4
	bl	memset
.L53:
	movs	r5, #0
	b	.L59
.L54:
	mov	r1, r4
	b	.L77
.L52:
	cmp	r3, #13
	beq	.L59
	cmp	r5, #1024
	bcs	.L60
	strb	r3, [r4, r5]
	adds	r5, r5, #1
.L59:
	add	r10, r10, #1
	b	.L51
.L60:
	ldr	r2, .L78+16
	ldr	r1, .L78+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #0
.L61:
	cmp	r7, #0
	beq	.L50
	b	.L58
.L79:
	.align	2
.L78:
	.word	.LC15
	.word	.LC2
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.size	subghz_keystore_read_file, .-subghz_keystore_read_file
	.section	.rodata.subghz_keystore_alloc.str1.1,"aMS",%progbits,1
.LC19:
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
	ldr	r1, .L81
	strb	r2, [r0, #16]
	strd	r2, r2, [r0]
	str	r2, [r0, #8]
	str	r1, [r0, #12]
	pop	{r3, pc}
.L82:
	.align	2
.L81:
	.word	.LC19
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
	ldr	r3, .L84
	str	r3, [r0, #12]
	movs	r3, #0
	strb	r3, [r0, #16]
	bx	lr
.L85:
	.align	2
.L84:
	.word	.LC19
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
.L88:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	cmp	r3, r5
	bls	.L87
	mul	r3, r7, r5
	adds	r6, r0, r3
	ldr	r0, [r0, r3]
	bl	furi_string_free
	adds	r5, r5, #1
	strd	r8, [r6, #8]
	b	.L88
.L87:
	bl	free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	free
	.size	subghz_keystore_free, .-subghz_keystore_free
	.section	.rodata.subghz_keystore_load.str1.1,"aMS",%progbits,1
@ Furi log format
.LC20:
	.ascii	"Loading keystore %s\000"
.LC21:
	.ascii	"storage\000"
.LC22:
	.ascii	"Flipper SubGhz Keystore File\000"
@ Furi log format
.LC23:
	.ascii	"Missing IV\000"
@ Furi log format
.LC24:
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
	push	{r4, r5, r6, lr}
	mov	r3, r1
	sub	sp, sp, #24
	ldr	r2, .L100
	mov	r6, r1
	mov	r4, r0
	ldr	r1, .L100+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, .L100+8
	bl	furi_record_open
	bl	flipper_format_file_alloc
	ldr	r2, .L100+12
	add	r3, sp, #4
	mov	r1, r6
	mov	r5, r0
	bl	subghz_keystore_open_file
	cbz	r0, .L90
	mov	r0, r5
	bl	flipper_format_get_raw_stream
	ldr	r2, [sp, #4]
	mov	r6, r0
	cbnz	r2, .L91
.L99:
	mov	r0, r4
	mov	r1, r6
	bl	subghz_keystore_read_file
	mov	r4, r0
	b	.L92
.L91:
	cmp	r2, #1
	bne	.L93
	ldr	r1, .L100+16
	movs	r3, #16
	add	r2, sp, #8
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L94
	ldr	r2, .L100+20
.L98:
	ldr	r1, .L100+4
	movs	r0, #2
	bl	furi_log_print_format
.L90:
	movs	r4, #0
.L92:
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L100+8
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L94:
	add	r0, sp, #8
	bl	subghz_keystore_mess_with_iv
	add	r2, sp, #8
	b	.L99
.L93:
	ldr	r2, .L100+24
	b	.L98
.L101:
	.align	2
.L100:
	.word	.LC20
	.word	.LC2
	.word	.LC21
	.word	.LC22
	.word	.LC10
	.word	.LC23
	.word	.LC24
	.size	subghz_keystore_load, .-subghz_keystore_load
	.section	.rodata.subghz_keystore_save.str1.1,"aMS",%progbits,1
@ Furi log format
.LC25:
	.ascii	"Encryption failed\000"
.LC26:
	.ascii	"%08lX%08lX:%hu:%s\000"
@ Furi log format
.LC27:
	.ascii	"Success. Encrypted: %zu of %zu\000"
@ Furi log format
.LC28:
	.ascii	"Failure. Encrypted: %zu of %zu\000"
	.section	.text.subghz_keystore_save,"ax",%progbits
	.align	1
	.global	subghz_keystore_save
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_keystore_save, %function
subghz_keystore_save:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r0
	sub	sp, sp, #36
	ldr	r0, .L116
	mov	r4, r2
	mov	r7, r1
	bl	furi_record_open
	mov	r9, r0
	mov	r0, #512
	bl	malloc
	mov	r6, r0
	mov	r0, #1024
	bl	malloc
	mov	r5, r0
	mov	r0, r9
	bl	flipper_format_file_alloc
	ldr	r2, .L116+4
	str	r0, [sp, #16]
	mov	r3, r4
	mov	r1, r7
	bl	subghz_keystore_create_file
	cbnz	r0, .L103
.L112:
	movs	r7, #0
.L104:
	ldr	r0, [sp, #16]
	bl	flipper_format_free
	mov	r0, r5
	bl	free
	mov	r0, r6
	bl	free
	ldr	r0, .L116
	bl	furi_record_close
	mov	r0, r7
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L103:
	mov	r0, r4
	bl	subghz_keystore_mess_with_iv
	mov	r0, r4
	bl	subghz_keystore_load_key
	mov	r7, r0
	cmp	r0, #0
	beq	.L112
	ldr	r0, [sp, #16]
	bl	flipper_format_get_raw_stream
	movs	r4, #0
	str	r0, [sp, #20]
.L106:
	ldr	r3, [r8]
	cmp	r4, r3
	bcs	.L108
	movs	r3, #24
	ldr	fp, [r8, #8]
	mul	r9, r3, r4
	add	r10, fp, r9
	mov	r2, #512
	movs	r1, #0
	mov	r0, r6
	bl	memset
	movs	r1, #0
	mov	r2, #1024
	mov	r0, r5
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
	ldr	r2, .L116+8
	mov	r1, #512
	mov	r0, r6
	bl	snprintf
	ands	r3, r0, #15
	mov	r9, r0
	beq	.L110
	rsbs	r2, r9, #0
	and	r2, r2, #15
	it	pl
	rsbpl	r3, r2, #0
	rsb	r3, r3, #16
	add	r9, r9, r3
.L110:
	mov	r2, r9
	mov	r1, r5
	mov	r0, r6
	bl	furi_hal_crypto_encrypt
	cbnz	r0, .L107
	ldr	r2, .L116+12
	ldr	r1, .L116+16
	movs	r0, #2
	bl	furi_log_print_format
.L108:
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
	ldr	r3, [r8]
	cmp	r4, r3
	bne	.L111
	ldr	r2, .L116+20
	ldr	r1, .L116+16
	str	r4, [sp]
	mov	r3, r4
	movs	r0, #4
	bl	furi_log_print_format
	b	.L104
.L107:
	mov	r1, r9
	mov	r0, r5
	bl	subghz_keystore_to_hex
	mov	r1, r5
	ldr	r0, [sp, #20]
	bl	stream_write_cstring
	ldr	r0, [sp, #20]
	movs	r1, #10
	bl	stream_write_char
	adds	r4, r4, #1
	b	.L106
.L111:
	str	r3, [sp]
	ldr	r2, .L116+24
	ldr	r1, .L116+16
	mov	r3, r4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L112
.L117:
	.align	2
.L116:
	.word	.LC21
	.word	.LC22
	.word	.LC26
	.word	.LC25
	.word	.LC2
	.word	.LC27
	.word	.LC28
	.size	subghz_keystore_save, .-subghz_keystore_save
	.section	.rodata.subghz_keystore_raw_encrypted_save.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"Flipper SubGhz Keystore RAW File\000"
@ Furi log format
.LC30:
	.ascii	"Already encryption\000"
.LC31:
	.ascii	"RAW\000"
.LC32:
	.ascii	"Encrypt_data\000"
@ Furi log format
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
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r0
	sub	sp, sp, #76
	ldr	r0, .L138
	mov	r9, r1
	mov	r6, r2
	bl	furi_record_open
	mov	r5, r0
	mov	r0, #1024
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	flipper_format_file_alloc
	ldr	r2, .L138+4
	add	r3, sp, #4
	mov	r1, r8
	mov	r7, r0
	bl	subghz_keystore_open_file
	cbz	r0, .L122
	ldr	r3, [sp, #4]
	cbz	r3, .L121
	ldr	r2, .L138+8
.L137:
	ldr	r1, .L138+12
	movs	r0, #2
	bl	furi_log_print_format
.L122:
	movs	r6, #0
	b	.L127
.L121:
	mov	r0, r7
	bl	flipper_format_get_raw_stream
	mov	r8, r0
	mov	r0, r5
	bl	flipper_format_file_alloc
	ldr	r2, .L138+4
	mov	r3, r6
	mov	r1, r9
	mov	r5, r0
	bl	subghz_keystore_create_file
	cmp	r0, #0
	beq	.L122
	ldr	r2, .L138+16
	ldr	r1, .L138+20
	mov	r0, r5
	bl	flipper_format_write_string_cstr
	cbnz	r0, .L123
	ldr	r2, .L138+24
	b	.L137
.L123:
	mov	r0, r6
	bl	subghz_keystore_mess_with_iv
	mov	r0, r6
	bl	subghz_keystore_load_key
	mov	r6, r0
	cmp	r0, #0
	beq	.L122
	mov	r0, r5
	bl	flipper_format_get_raw_stream
	movs	r2, #1
	mov	r9, r0
	add	r1, sp, #8
	mov	r0, r8
	bl	stream_read
.L126:
	movs	r2, #64
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	movs	r2, #64
	add	r1, sp, #8
	mov	r0, r8
	bl	stream_read
	cbz	r0, .L124
	add	r1, sp, #8
	mov	r0, r1
	movs	r2, #64
	bl	subghz_keystore_from_hex
	mov	r2, #1024
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r2, #32
	mov	r1, r4
	add	r0, sp, #8
	bl	furi_hal_crypto_encrypt
	cbnz	r0, .L125
	ldr	r2, .L138+28
	ldr	r1, .L138+12
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r5
	bl	flipper_format_free
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
	b	.L122
.L125:
	mov	r0, r4
	movs	r1, #32
	bl	subghz_keystore_to_hex
	mov	r1, r4
	mov	r0, r9
	bl	stream_write_cstring
	b	.L126
.L124:
	mov	r0, r5
	bl	flipper_format_free
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
.L127:
	mov	r0, r7
	bl	flipper_format_free
	mov	r0, r4
	bl	free
	ldr	r0, .L138
	bl	furi_record_close
	mov	r0, r6
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L139:
	.align	2
.L138:
	.word	.LC21
	.word	.LC29
	.word	.LC30
	.word	.LC2
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC25
	.size	subghz_keystore_raw_encrypted_save, .-subghz_keystore_raw_encrypted_save
	.section	.rodata.subghz_keystore_raw_get_data.str1.1,"aMS",%progbits,1
@ Furi log format
.LC34:
	.ascii	"Missing Encrypt_data\000"
@ Furi log format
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
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	add	r7, sp, #0
	mov	r4, r1
	str	r2, [r7, #8]
	mov	r10, r3
	mov	r5, r0
	bl	furi_string_alloc
	str	r0, [r7, #16]
	ldr	r0, .L161
	bl	furi_record_open
	mov	r6, r0
	mov	r0, #512
	bl	malloc
	mov	r8, r0
	mov	r0, r6
	bl	flipper_format_file_alloc
	ldr	r2, .L161+4
	str	sp, [r7, #12]
	add	r3, r7, #28
	mov	r1, r5
	mov	r9, r0
	bl	subghz_keystore_open_file
	cbz	r0, .L143
	mov	r0, r9
	bl	flipper_format_get_raw_stream
	ldr	r3, [r7, #28]
	cmp	r3, #1
	mov	r6, r0
	beq	.L142
	ldr	r2, .L161+8
.L160:
	ldr	r1, .L161+12
	movs	r0, #2
	bl	furi_log_print_format
.L143:
	movs	r4, #0
	ldr	sp, [r7, #12]
	b	.L152
.L142:
	cmp	r4, #15
	bhi	.L144
	ldr	r1, .L161+16
	movs	r3, #16
	add	r2, r7, #32
	mov	r0, r9
	bl	flipper_format_read_hex
	cbnz	r0, .L145
	ldr	r2, .L161+20
	b	.L160
.L145:
	add	r0, r7, #32
	bl	subghz_keystore_mess_with_iv
.L144:
	ldr	r2, [r7, #16]
	ldr	r1, .L161+24
	mov	r0, r9
	bl	flipper_format_read_string
	cbnz	r0, .L146
	ldr	r2, .L161+28
	b	.L160
.L146:
	and	r3, r4, #15
	str	r3, [r7, #20]
	rsb	r3, r3, #16
	cmp	r3, r10
	ittte	cc
	lsrcc	r5, r10, #4
	addcc	r5, r5, #2
	lslcc	r5, r5, #5
	movcs	r5, #32
	sub	sp, sp, r5
	movs	r2, #1
	mov	r1, sp
	mov	r0, r6
	bl	stream_read
	mov	r0, r6
	bl	stream_size
	str	r0, [r7, #4]
	mov	r0, r6
	bl	stream_tell
	ldr	r3, [r7, #4]
	add	r2, r4, r10
	subs	r3, r3, r0
	cmp	r3, r2, lsl #1
	mov	fp, sp
	bcs	.L148
	ldr	r2, .L161+32
	b	.L160
.L148:
	cmp	r4, #15
	bls	.L149
	lsrs	r1, r4, #4
	subs	r1, r1, #1
	movs	r2, #0
	lsls	r1, r1, #5
	mov	r0, r6
	bl	stream_seek
	movs	r2, #32
	mov	r1, sp
	mov	r0, r6
	bl	stream_read
	add	r1, r7, #32
	mov	r2, r0
	mov	r0, sp
	bl	subghz_keystore_from_hex
.L149:
	add	r0, r7, #32
	bl	subghz_keystore_load_key
	cmp	r0, #0
	beq	.L143
	mov	r2, r5
	movs	r1, #0
	mov	r0, fp
	bl	memset
	mov	r2, r5
	mov	r1, fp
	mov	r0, r6
	bl	stream_read
	mov	r1, fp
	mov	r2, r0
	mov	r0, fp
	bl	subghz_keystore_from_hex
	mov	r2, #512
	movs	r1, #0
	mov	r0, r8
	bl	memset
	lsrs	r2, r5, #1
	mov	r1, r8
	mov	r0, fp
	bl	furi_hal_crypto_decrypt
	mov	r4, r0
	cbnz	r0, .L150
	ldr	r2, .L161+36
	ldr	r1, .L161+12
	movs	r0, #2
	bl	furi_log_print_format
.L151:
	movs	r0, #1
	bl	furi_hal_crypto_enclave_unload_key
	ldr	sp, [r7, #12]
.L152:
	mov	r0, r9
	bl	flipper_format_free
	ldr	r0, .L161
	bl	furi_record_close
	mov	r0, r8
	bl	free
	ldr	r0, [r7, #16]
	bl	furi_string_free
	mov	r0, r4
	adds	r7, r7, #52
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L150:
	ldr	r1, [r7, #20]
	ldr	r0, [r7, #8]
	mov	r2, r10
	add	r1, r1, r8
	bl	memcpy
	b	.L151
.L162:
	.align	2
.L161:
	.word	.LC21
	.word	.LC29
	.word	.LC24
	.word	.LC2
	.word	.LC10
	.word	.LC23
	.word	.LC32
	.word	.LC34
	.word	.LC35
	.word	.LC16
	.size	subghz_keystore_raw_get_data, .-subghz_keystore_raw_get_data
