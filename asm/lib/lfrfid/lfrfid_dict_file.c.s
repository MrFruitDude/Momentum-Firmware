@ Main firmware build of lib/lfrfid/lfrfid_dict_file.c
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
	.file	"lfrfid_dict_file.c"
	.text
	.section	.rodata.lfrfid_dict_file_save.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"Flipper RFID key\000"
.LC2:
	.ascii	"Key type\000"
.LC3:
	.ascii	"Data\000"
	.section	.text.lfrfid_dict_file_save,"ax",%progbits
	.align	1
	.global	lfrfid_dict_file_save
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_dict_file_save, %function
lfrfid_dict_file_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r1
	mov	r9, r2
	mov	r5, r0
	cbnz	r0, .L2
.L15:
	mov	ip, #2
	.syntax unified
	sukima14:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	adds	r3, r1, #1
	beq	.L15
	cmp	r2, #0
	beq	.L15
	ldr	r0, .L16
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r1, r6
	mov	r4, r0
	mov	r0, r5
	bl	protocol_dict_get_data_size
	mov	r8, r0
	bl	malloc
	mov	r1, r9
	mov	r7, r0
	mov	r0, r4
	bl	flipper_format_file_open_always
	cbnz	r0, .L5
.L7:
	movs	r5, #0
.L6:
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L16
	bl	furi_record_close
	mov	r0, r7
	bl	free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L5:
	ldr	r1, .L16+4
	movs	r2, #1
	mov	r0, r4
	bl	flipper_format_write_header_cstr
	cmp	r0, #0
	beq	.L7
	mov	r1, r6
	mov	r0, r5
	bl	protocol_dict_get_name
	ldr	r1, .L16+8
	mov	r2, r0
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cmp	r0, #0
	beq	.L7
	mov	r0, r5
	mov	r3, r8
	mov	r2, r7
	mov	r1, r6
	bl	protocol_dict_get_data
	ldr	r1, .L16+12
	uxth	r3, r8
	mov	r2, r7
	mov	r0, r4
	bl	flipper_format_write_hex
	mov	r5, r0
	b	.L6
.L17:
	.align	2
.L16:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	lfrfid_dict_file_save, .-lfrfid_dict_file_save
	.section	.rodata.lfrfid_dict_file_load.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"I40134\000"
	.global	__paritysi2
	.section	.text.lfrfid_dict_file_load,"ax",%progbits
	.align	1
	.global	lfrfid_dict_file_load
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_dict_file_load, %function
lfrfid_dict_file_load:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r5, r0
	cbnz	r0, .L19
.L41:
	mov	ip, #2
	.syntax unified
	sukima116:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	cmp	r1, #0
	beq	.L41
	ldr	r0, .L42
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r7, r0
	mov	r0, r5
	bl	protocol_dict_get_max_data_size
	bl	malloc
	str	r0, [sp]
	bl	furi_string_alloc
	mov	r1, r4
	mov	r8, r0
	mov	r0, r7
	bl	flipper_format_file_open_existing
	cmp	r0, #0
	beq	.L26
	add	r2, sp, #12
	mov	r1, r8
	mov	r0, r7
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L26
	ldr	r1, .L42+4
	mov	r0, r8
	bl	furi_string_cmp_str
	cmp	r0, #0
	bne	.L26
	ldr	r3, [sp, #12]
	cmp	r3, #1
	bne	.L26
	ldr	r1, .L42+8
	mov	r2, r8
	mov	r0, r7
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L26
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	protocol_dict_get_protocol_by_name
	adds	r3, r0, #1
	mov	r4, r0
	bne	.L22
	mov	r0, r8
	bl	furi_string_get_cstr
	ldr	r1, .L42+12
	bl	strcmp
	cmp	r0, #0
	bne	.L26
	movs	r1, #6
	mov	r0, r5
	bl	protocol_dict_get_data_size
	mov	r9, r0
	movs	r0, #3
	bl	malloc
	mov	r6, r0
	mov	r0, r9
	bl	malloc
	ldr	r1, .L42+16
	mov	r4, r0
	movs	r3, #3
	mov	r2, r6
	mov	r0, r7
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L23
	mov	r2, r9
	movs	r1, #0
	mov	r0, r4
	bl	memset
	ldr	r3, .L42+20
	mov	r10, #0
.L24:
	ldrb	fp, [r3], #1	@ zero_extendqisi2
	str	r3, [sp, #4]
	mov	r1, r10
	mov	r0, r6
	bl	bit_lib_get_bit
	add	r10, r10, #1
	mov	r2, r0
	mov	r1, fp
	mov	r0, r4
	bl	bit_lib_set_bit
	cmp	r10, #24
	ldr	r3, [sp, #4]
	bne	.L24
	ldrb	r10, [r6, #1]	@ zero_extendqisi2
	ldrb	r3, [r6]	@ zero_extendqisi2
	lsl	r10, r10, #8
	orr	r10, r10, r3, lsl #16
	ldrb	r3, [r6, #2]	@ zero_extendqisi2
	movw	r0, #21349
	orr	r10, r10, r3
	and	r0, r10, r0
	bl	__paritysi2
	eor	r2, r0, #1
	mov	fp, r0
	and	r2, r2, #1
	mov	r0, r4
	movs	r1, #27
	bl	bit_lib_set_bit
	and	r2, fp, #1
	movs	r1, #28
	mov	r0, r4
	bl	bit_lib_set_bit
	lsr	r0, r10, #12
	bl	__paritysi2
	movs	r1, #1
	and	r2, r0, #1
	mov	r0, r4
	bl	bit_lib_set_bit
	ubfx	r0, r10, #0, #12
	bl	__paritysi2
	eor	r2, r0, #1
	and	r2, r2, #1
	mov	r0, r4
	movs	r1, #5
	bl	bit_lib_set_bit
	mov	r2, r4
	mov	r3, r9
	movs	r1, #6
	mov	r0, r5
	bl	protocol_dict_set_data
	mov	r0, r4
	bl	free
	mov	r0, r6
	bl	free
	movs	r4, #6
.L27:
	ldr	r0, [sp]
	bl	free
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r7
	bl	flipper_format_free
	ldr	r0, .L42
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L23:
	mov	r0, r4
	bl	free
	mov	r0, r6
	bl	free
.L26:
	mov	r4, #-1
	b	.L27
.L22:
	mov	r1, r0
	mov	r0, r5
	bl	protocol_dict_get_data_size
	ldr	r2, [sp]
	ldr	r1, .L42+16
	mov	r6, r0
	uxth	r3, r0
	mov	r0, r7
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L26
	ldr	r2, [sp]
	mov	r3, r6
	mov	r1, r4
	mov	r0, r5
	bl	protocol_dict_set_data
	b	.L27
.L43:
	.align	2
.L42:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC4
	.word	.LC3
	.word	protocol_indala26_card_bits
	.size	lfrfid_dict_file_load, .-lfrfid_dict_file_load
