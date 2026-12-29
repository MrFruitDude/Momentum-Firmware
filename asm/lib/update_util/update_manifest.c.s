@ Main firmware build of lib/update_util/update_manifest.c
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
	.file	"update_manifest.c"
	.text
	.section	.rodata.update_manifest_init_from_ff.isra.0.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Flipper firmware upgrade configuration\000"
.LC1:
	.ascii	"Info\000"
.LC2:
	.ascii	"Target\000"
.LC3:
	.ascii	"Loader\000"
.LC4:
	.ascii	"Loader CRC\000"
.LC5:
	.ascii	"Firmware\000"
.LC6:
	.ascii	"Radio\000"
.LC7:
	.ascii	"Radio address\000"
.LC8:
	.ascii	"Radio version\000"
.LC9:
	.ascii	"Radio CRC\000"
.LC10:
	.ascii	"Resources\000"
.LC11:
	.ascii	"OB reference\000"
.LC12:
	.ascii	"OB mask\000"
.LC13:
	.ascii	"OB write mask\000"
.LC14:
	.ascii	"Splashscreen\000"
	.section	.text.update_manifest_init_from_ff.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	update_manifest_init_from_ff.isra.0, %function
update_manifest_init_from_ff.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	bl	furi_string_alloc
	mov	r2, r4
	mov	r6, r0
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_read_header
	cmp	r0, #0
	bne	.L2
.L4:
	movs	r0, #0
.L3:
	and	r3, r0, #1
	strb	r3, [r4, #436]
	mov	r0, r6
	bl	furi_string_free
	ldrb	r3, [r4, #436]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L1
	ldr	r2, [r4, #20]
	ldr	r1, .L24
	mov	r0, r5
	bl	flipper_format_read_string
	ldr	r2, [r4, #24]
	ldr	r1, .L24+4
	mov	r0, r5
	bl	flipper_format_read_string
	ldr	r1, .L24+8
	movs	r3, #4
	add	r2, r4, #28
	mov	r0, r5
	bl	flipper_format_read_hex
	ldr	r1, .L24+12
	movs	r3, #6
	add	r2, r4, #32
	mov	r0, r5
	bl	flipper_format_read_hex
	movs	r3, #4
	ldr	r1, .L24+16
	add	r2, r4, #40
	mov	r0, r5
	bl	flipper_format_read_hex
	ldr	r2, [r4, #44]
	ldr	r1, .L24+20
	mov	r0, r5
	bl	flipper_format_read_string
	ldr	r1, .L24+24
	movs	r3, #128
	add	r2, r4, #48
	mov	r0, r5
	bl	flipper_format_read_hex
	ldr	r1, .L24+28
	movs	r3, #128
	add	r2, r4, #176
	mov	r0, r5
	bl	flipper_format_read_hex
	ldr	r1, .L24+32
	movs	r3, #128
	add	r2, r4, #304
	mov	r0, r5
	bl	flipper_format_read_hex
	ldr	r2, [r4, #432]
	ldr	r1, .L24+36
	mov	r0, r5
	bl	flipper_format_read_string
	ldr	r0, [r4, #20]
	bl	furi_string_empty
	cbnz	r0, .L6
.L8:
	movs	r0, #1
.L7:
	and	r0, r0, #1
	strb	r0, [r4, #436]
.L1:
	pop	{r4, r5, r6, pc}
.L2:
	ldr	r1, .L24+40
	mov	r0, r6
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L4
	ldr	r2, [r4, #4]
	ldr	r1, .L24+44
	mov	r0, r5
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L4
	ldr	r1, .L24+48
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L4
	ldr	r2, [r4, #12]
	ldr	r1, .L24+52
	mov	r0, r5
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L4
	ldr	r1, .L24+56
	movs	r3, #4
	add	r2, r4, #16
	mov	r0, r5
	bl	flipper_format_read_hex
	b	.L3
.L6:
	ldr	r0, [r4, #24]
	bl	furi_string_empty
	cmp	r0, #0
	beq	.L8
	ldr	r0, [r4, #44]
	bl	furi_string_empty
	eor	r0, r0, #1
	uxtb	r0, r0
	b	.L7
.L25:
	.align	2
.L24:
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
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	update_manifest_init_from_ff.isra.0, .-update_manifest_init_from_ff.isra.0
	.section	.text.update_manifest_alloc,"ax",%progbits
	.align	1
	.global	update_manifest_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	update_manifest_alloc, %function
update_manifest_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r0, #440
	bl	malloc
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #4]
	bl	furi_string_alloc
	str	r0, [r4, #20]
	bl	furi_string_alloc
	str	r0, [r4, #24]
	bl	furi_string_alloc
	str	r0, [r4, #12]
	bl	furi_string_alloc
	str	r0, [r4, #44]
	bl	furi_string_alloc
	str	r0, [r4, #432]
	mov	r0, r4
	movs	r5, #0
	movs	r6, #128
	str	r5, [r4, #8]
	mov	r2, r6
	mov	r1, r5
	str	r5, [r0], #48
	bl	memset
	mov	r2, r6
	mov	r1, r5
	add	r0, r4, #176
	bl	memset
	mov	r2, r6
	mov	r1, r5
	add	r0, r4, #304
	bl	memset
	strb	r5, [r4, #436]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	update_manifest_alloc, .-update_manifest_alloc
	.section	.text.update_manifest_free,"ax",%progbits
	.align	1
	.global	update_manifest_free
	.syntax unified
	.thumb
	.thumb_func
	.type	update_manifest_free, %function
update_manifest_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	furi_string_free
	ldr	r0, [r4, #20]
	bl	furi_string_free
	ldr	r0, [r4, #24]
	bl	furi_string_free
	ldr	r0, [r4, #12]
	bl	furi_string_free
	ldr	r0, [r4, #44]
	bl	furi_string_free
	ldr	r0, [r4, #432]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	update_manifest_free, .-update_manifest_free
	.section	.text.update_manifest_has_obdata,"ax",%progbits
	.align	1
	.global	update_manifest_has_obdata
	.syntax unified
	.thumb
	.thumb_func
	.type	update_manifest_has_obdata, %function
update_manifest_has_obdata:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r2, r0, #47
	add	r1, r0, #175
.L30:
	ldrb	r3, [r2, #1]!	@ zero_extendqisi2
	cbnz	r3, .L37
	cmp	r2, r1
	bne	.L30
.L29:
	add	r1, r0, #128
	mov	r2, r0
.L32:
	ldrd	r5, r4, [r2, #304]
	cmp	r5, r4
	bne	.L38
	adds	r2, r2, #8
	cmp	r2, r1
	bne	.L32
	movs	r2, #1
.L31:
	ands	r3, r3, r2
	mov	r2, r0
.L34:
	ldrd	r5, r4, [r2, #176]
	cmp	r5, r4
	bne	.L39
	adds	r2, r2, #8
	cmp	r2, r1
	bne	.L34
	movs	r2, #1
.L33:
	ands	r3, r3, r2
	add	r2, r0, #40
	adds	r0, r0, #168
.L36:
	ldr	r6, [r2, #8]!
	ldrd	r4, r1, [r2, #128]
	ldr	r5, [r2, #4]
	ands	r4, r4, r6
	ands	r1, r1, r5
	cmp	r5, r1
	it	eq
	cmpeq	r6, r4
	bne	.L40
	cmp	r0, r2
	bne	.L36
	movs	r0, #1
.L35:
	ands	r0, r0, r3
	pop	{r4, r5, r6, pc}
.L37:
	movs	r3, #1
	b	.L29
.L38:
	movs	r2, #0
	b	.L31
.L39:
	movs	r2, #0
	b	.L33
.L40:
	movs	r0, #0
	b	.L35
	.size	update_manifest_has_obdata, .-update_manifest_has_obdata
	.section	.rodata.update_manifest_init.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"storage\000"
	.section	.text.update_manifest_init,"ax",%progbits
	.align	1
	.global	update_manifest_init
	.syntax unified
	.thumb
	.thumb_func
	.type	update_manifest_init, %function
update_manifest_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, .L50
	mov	r6, r1
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r1, r6
	mov	r5, r0
	bl	flipper_format_file_open_existing
	cbz	r0, .L46
	mov	r1, r5
	mov	r0, r4
	bl	update_manifest_init_from_ff.isra.0
.L46:
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L50
	bl	furi_record_close
	ldrb	r0, [r4, #436]	@ zero_extendqisi2
	pop	{r4, r5, r6, pc}
.L51:
	.align	2
.L50:
	.word	.LC15
	.size	update_manifest_init, .-update_manifest_init
	.section	.text.update_manifest_init_mem,"ax",%progbits
	.align	1
	.global	update_manifest_init_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	update_manifest_init_mem, %function
update_manifest_init_mem:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r7, r1
	mov	r8, r2
	bl	flipper_format_string_alloc
	mov	r5, r0
	bl	flipper_format_get_raw_stream
	mov	r2, r8
	mov	r6, r0
	mov	r1, r7
	bl	stream_write
	movs	r2, #1
	movs	r1, #0
	mov	r0, r6
	bl	stream_seek
	mov	r1, r5
	mov	r0, r4
	bl	update_manifest_init_from_ff.isra.0
	mov	r0, r5
	bl	flipper_format_free
	ldrb	r0, [r4, #436]	@ zero_extendqisi2
	pop	{r4, r5, r6, r7, r8, pc}
	.size	update_manifest_init_mem, .-update_manifest_init_mem
