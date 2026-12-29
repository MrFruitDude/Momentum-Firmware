@ Main firmware build of lib/nfc/protocols/emv/emv.c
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
	.file	"emv.c"
	.text
	.section	.rodata.emv_get_device_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"EMV\000"
	.section	.text.emv_get_device_name,"ax",%progbits
	.align	1
	.global	emv_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_get_device_name, %function
emv_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L2
	bx	lr
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	emv_get_device_name, .-emv_get_device_name
	.section	.text.emv_get_base_data,"ax",%progbits
	.align	1
	.global	emv_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_get_base_data, %function
emv_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	emv_get_base_data, .-emv_get_base_data
	.section	.text.emv_alloc,"ax",%progbits
	.align	1
	.global	emv_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_alloc, %function
emv_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r0, #1200
	bl	malloc
	mov	r4, r0
	bl	iso14443_4a_alloc
	movs	r3, #255
	strb	r3, [r4, #676]
	str	r0, [r4]
	mov	r0, r4
	pop	{r4, pc}
	.size	emv_alloc, .-emv_alloc
	.section	.text.emv_reset,"ax",%progbits
	.align	1
	.global	emv_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_reset, %function
emv_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r4], #8
	bl	iso14443_4a_reset
	mov	r0, r4
	mov	r2, #1192
	pop	{r4, lr}
	movs	r1, #0
	b	memset
	.size	emv_reset, .-emv_reset
	.section	.text.emv_free,"ax",%progbits
	.align	1
	.global	emv_free
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_free, %function
emv_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	emv_reset
	ldr	r0, [r4]
	bl	iso14443_4a_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	emv_free, .-emv_free
	.section	.text.emv_copy,"ax",%progbits
	.align	1
	.global	emv_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_copy, %function
emv_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	emv_reset
	ldr	r1, [r5], #8
	ldr	r0, [r4], #8
	bl	iso14443_4a_copy
	mov	r2, #1192
	mov	r1, r5
	mov	r0, r4
	bl	memcpy
	pop	{r3, r4, r5, pc}
	.size	emv_copy, .-emv_copy
	.section	.text.emv_verify,"ax",%progbits
	.align	1
	.global	emv_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_verify, %function
emv_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	ldr	r1, .L10
	b	furi_string_equal_str
.L11:
	.align	2
.L10:
	.word	.LC0
	.size	emv_verify, .-emv_verify
	.section	.rodata.emv_load.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Cardholder name\000"
.LC2:
	.ascii	"Application name\000"
.LC3:
	.ascii	"Application label\000"
.LC4:
	.ascii	"PAN length\000"
.LC5:
	.ascii	"PAN\000"
.LC6:
	.ascii	"AID length\000"
.LC7:
	.ascii	"AID\000"
.LC8:
	.ascii	"Application interchange profile\000"
.LC9:
	.ascii	"Country code\000"
.LC10:
	.ascii	"Currency code\000"
.LC11:
	.ascii	"Expiration year\000"
.LC12:
	.ascii	"Expiration month\000"
.LC13:
	.ascii	"Expiration day\000"
.LC14:
	.ascii	"Effective year\000"
.LC15:
	.ascii	"Effective month\000"
.LC16:
	.ascii	"Effective day\000"
.LC17:
	.ascii	"PIN try counter\000"
	.section	.text.emv_load,"ax",%progbits
	.align	1
	.global	emv_load
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_load, %function
emv_load:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r4, r0
	mov	r5, r1
	mov	r7, r2
	bl	furi_string_alloc
	mov	r2, r7
	mov	r6, r0
	mov	r1, r5
	ldr	r0, [r4]
	bl	iso14443_4a_load
	cmp	r0, #0
	beq	.L13
	mov	r2, r6
	ldr	r1, .L60
	mov	r0, r5
	bl	flipper_format_read_string
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	addw	r0, r4, #630
	bl	strcpy
	mov	r2, r6
	ldr	r1, .L60+4
	mov	r0, r5
	bl	flipper_format_read_string
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	add	r0, r4, #596
	bl	strcpy
	mov	r2, r6
	ldr	r1, .L60+8
	mov	r0, r5
	bl	flipper_format_read_string
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	addw	r0, r4, #613
	bl	strcpy
	ldr	r1, .L60+12
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L13
	ldr	r3, [sp, #4]
	strb	r3, [r4, #665]
	ldr	r1, .L60+16
	uxth	r3, r3
	addw	r2, r4, #655
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L13
	ldr	r1, .L60+20
	movs	r3, #1
	add	r2, sp, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L13
	ldr	r3, [sp, #8]
	strb	r3, [r4, #593]
	ldr	r1, .L60+24
	uxth	r3, r3
	addw	r2, r4, #577
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L13
	ldr	r1, .L60+28
	movs	r3, #2
	addw	r2, r4, #594
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L13
	ldr	r1, .L60+32
	movs	r3, #2
	add	r2, r4, #672
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L13
	ldr	r1, .L60+36
	movs	r3, #2
	addw	r2, r4, #674
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L13
	ldr	r1, .L60+40
	movs	r3, #1
	add	r2, r4, #668
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L13
	ldr	r1, .L60+44
	movs	r3, #1
	addw	r2, r4, #667
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L13
	ldr	r1, .L60+48
	movs	r3, #1
	addw	r2, r4, #666
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L13
	ldr	r1, .L60+52
	movs	r3, #1
	addw	r2, r4, #671
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L13
	ldr	r1, .L60+56
	movs	r3, #1
	addw	r2, r4, #670
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L13
	ldr	r1, .L60+60
	movs	r3, #1
	addw	r2, r4, #669
	mov	r0, r5
	bl	flipper_format_read_hex
	cbz	r0, .L13
	mov	r0, r5
	ldr	r1, .L60+64
	movs	r3, #1
	add	r2, sp, #12
	bl	flipper_format_read_uint32
	mov	r5, r0
	cbz	r0, .L13
	ldr	r3, [sp, #12]
	strb	r3, [r4, #676]
.L14:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L13:
	movs	r5, #0
	b	.L14
.L61:
	.align	2
.L60:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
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
	.size	emv_load, .-emv_load
	.section	.rodata.emv_save.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"EMV specific data:\012\000"
	.section	.text.emv_save,"ax",%progbits
	.align	1
	.global	emv_save
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_save, %function
emv_save:
	@ args = 0, pretend = 0, frame = 1200
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #1200
	mov	r5, r0
	mov	r4, r1
	bl	furi_string_alloc
	add	r1, r5, #8
	mov	r6, r0
	mov	r2, #1192
	add	r0, sp, #8
	bl	memcpy
	ldr	r0, [r5]
	mov	r1, r4
	bl	iso14443_4a_save
	cmp	r0, #0
	beq	.L63
	ldr	r1, .L119
	mov	r0, r4
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L63
	ldr	r1, .L119+4
	addw	r2, sp, #630
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cmp	r0, #0
	beq	.L63
	ldr	r1, .L119+8
	add	r2, sp, #596
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cmp	r0, #0
	beq	.L63
	ldr	r1, .L119+12
	addw	r2, sp, #613
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cmp	r0, #0
	beq	.L63
	ldrb	r3, [sp, #665]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r1, .L119+16
	movs	r3, #1
	mov	r2, sp
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L63
	ldrh	r3, [sp]
	ldr	r1, .L119+20
	addw	r2, sp, #655
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L63
	ldrb	r3, [sp, #593]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r1, .L119+24
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L63
	ldrh	r3, [sp, #4]
	ldr	r1, .L119+28
	addw	r2, sp, #577
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L63
	ldr	r1, .L119+32
	movs	r3, #2
	addw	r2, sp, #594
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L63
	ldr	r1, .L119+36
	movs	r3, #2
	add	r2, sp, #672
	mov	r0, r4
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L63
	ldr	r1, .L119+40
	movs	r3, #2
	addw	r2, sp, #674
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L63
	ldr	r1, .L119+44
	movs	r3, #1
	add	r2, sp, #668
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L63
	ldr	r1, .L119+48
	movs	r3, #1
	addw	r2, sp, #667
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L63
	ldr	r1, .L119+52
	movs	r3, #1
	addw	r2, sp, #666
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L63
	ldr	r1, .L119+56
	movs	r3, #1
	addw	r2, sp, #671
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L63
	ldr	r1, .L119+60
	movs	r3, #1
	addw	r2, sp, #670
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L63
	ldr	r1, .L119+64
	movs	r3, #1
	addw	r2, sp, #669
	mov	r0, r4
	bl	flipper_format_write_hex
	cbz	r0, .L63
	mov	r0, r4
	ldr	r1, .L119+68
	movs	r3, #1
	add	r2, sp, #676
	bl	flipper_format_write_uint32
	mov	r4, r0
	cbnz	r0, .L64
.L63:
	movs	r4, #0
.L64:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #1200
	@ sp needed
	pop	{r4, r5, r6, pc}
.L120:
	.align	2
.L119:
	.word	.LC18
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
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
	.size	emv_save, .-emv_save
	.section	.text.emv_is_equal,"ax",%progbits
	.align	1
	.global	emv_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_is_equal, %function
emv_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0]
	ldr	r1, [r1]
	bl	iso14443_4a_is_equal
	cbz	r0, .L122
	mov	r2, #1192
	add	r1, r5, #8
	add	r0, r4, #8
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
.L122:
	pop	{r3, r4, r5, pc}
	.size	emv_is_equal, .-emv_is_equal
	.section	.text.emv_get_uid,"ax",%progbits
	.align	1
	.global	emv_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_get_uid, %function
emv_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	iso14443_4a_get_uid
	.size	emv_get_uid, .-emv_get_uid
	.section	.text.emv_set_uid,"ax",%progbits
	.align	1
	.global	emv_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	emv_set_uid, %function
emv_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	iso14443_4a_set_uid
	.size	emv_set_uid, .-emv_set_uid
	.global	nfc_device_emv
	.section	.rodata.nfc_device_emv,"a"
	.align	2
	.type	nfc_device_emv, %object
	.size	nfc_device_emv, 52
nfc_device_emv:
	.word	.LC0
	.word	emv_alloc
	.word	emv_free
	.word	emv_reset
	.word	emv_copy
	.word	emv_verify
	.word	emv_load
	.word	emv_save
	.word	emv_is_equal
	.word	emv_get_device_name
	.word	emv_get_uid
	.word	emv_set_uid
	.word	emv_get_base_data
