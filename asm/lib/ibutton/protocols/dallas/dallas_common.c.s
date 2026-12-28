@ Main firmware build of lib/ibutton/protocols/dallas/dallas_common.c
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
	.file	"dallas_common.c"
	.text
	.section	.text.dallas_common_skip_rom,"ax",%progbits
	.align	1
	.global	dallas_common_skip_rom
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_skip_rom, %function
dallas_common_skip_rom:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r1, #204
	bl	onewire_host_write
	movs	r0, #1
	pop	{r3, pc}
	.size	dallas_common_skip_rom, .-dallas_common_skip_rom
	.section	.text.dallas_common_write_scratchpad,"ax",%progbits
	.align	1
	.global	dallas_common_write_scratchpad
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_write_scratchpad, %function
dallas_common_write_scratchpad:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r1
	movs	r1, #15
	mov	r6, r2
	mov	r7, r3
	bl	onewire_host_write
	uxtb	r1, r5
	mov	r0, r4
	bl	onewire_host_write
	lsrs	r1, r5, #8
	mov	r0, r4
	bl	onewire_host_write
	mov	r0, r4
	uxth	r2, r7
	mov	r1, r6
	bl	onewire_host_write_bytes
	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
	.size	dallas_common_write_scratchpad, .-dallas_common_write_scratchpad
	.section	.text.dallas_common_read_scratchpad,"ax",%progbits
	.align	1
	.global	dallas_common_read_scratchpad
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_read_scratchpad, %function
dallas_common_read_scratchpad:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r1
	movs	r1, #170
	mov	r6, r3
	mov	r5, r2
	bl	onewire_host_write
	mov	r1, r7
	mov	r0, r4
	movs	r2, #3
	bl	onewire_host_read_bytes
	mov	r0, r4
	uxth	r2, r6
	mov	r1, r5
	bl	onewire_host_read_bytes
	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
	.size	dallas_common_read_scratchpad, .-dallas_common_read_scratchpad
	.section	.text.dallas_common_copy_scratchpad,"ax",%progbits
	.align	1
	.global	dallas_common_copy_scratchpad
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_copy_scratchpad, %function
dallas_common_copy_scratchpad:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r7, r0
	movs	r1, #85
	mov	r6, r2
	bl	onewire_host_write
	mov	r1, r4
	movs	r2, #3
	mov	r0, r7
	bl	onewire_host_write_bytes
	movs	r5, #20
	udiv	r5, r6, r5
	cmp	r5, #5
	it	cc
	movcc	r5, #5
	movs	r4, #0
.L5:
	cmp	r4, r6
	bcc	.L7
.L8:
	cmp	r4, r6
	ite	cs
	movcs	r0, #0
	movcc	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
.L7:
	mov	r0, r7
	bl	onewire_host_read_bit
	cmp	r0, #0
	beq	.L8
	mov	r0, r5
	bl	furi_delay_us
	add	r4, r4, r5
	b	.L5
	.size	dallas_common_copy_scratchpad, .-dallas_common_copy_scratchpad
	.section	.text.dallas_common_read_mem,"ax",%progbits
	.align	1
	.global	dallas_common_read_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_read_mem, %function
dallas_common_read_mem:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r1
	movs	r1, #240
	mov	r6, r2
	mov	r7, r3
	bl	onewire_host_write
	uxtb	r1, r5
	mov	r0, r4
	bl	onewire_host_write
	lsrs	r1, r5, #8
	mov	r0, r4
	bl	onewire_host_write
	mov	r0, r4
	uxth	r2, r7
	mov	r1, r6
	bl	onewire_host_read_bytes
	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
	.size	dallas_common_read_mem, .-dallas_common_read_mem
	.section	.text.dallas_common_write_mem,"ax",%progbits
	.align	1
	.global	dallas_common_write_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_write_mem, %function
dallas_common_write_mem:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r8, [sp, #48]
	udiv	r5, r8, r2
	mls	r5, r2, r5, r8
	mov	r4, r0
	mov	r10, r1
	mov	r6, r2
	mov	fp, r3
	cbz	r5, .L12
	mov	ip, #2
	.syntax unified
	sukima171:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	mov	r0, r2
	bl	malloc
	mov	r7, r0
.L13:
	cmp	r5, r8
	bcc	.L16
.L15:
	mov	r0, r7
	bl	free
	sub	r3, r5, r8
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L16:
	mov	r0, r4
	add	r9, fp, r5
	bl	onewire_host_reset
	cmp	r0, #0
	beq	.L15
	movs	r1, #204
	mov	r0, r4
	bl	onewire_host_write
	mov	r3, r6
	mov	r2, r9
	uxth	r1, r5
	mov	r0, r4
	bl	dallas_common_write_scratchpad
	cmp	r0, #0
	beq	.L15
	mov	r0, r4
	bl	onewire_host_reset
	cmp	r0, #0
	beq	.L15
	movs	r1, #204
	mov	r0, r4
	bl	onewire_host_write
	mov	r3, r6
	mov	r2, r7
	add	r1, sp, #4
	mov	r0, r4
	bl	dallas_common_read_scratchpad
	cmp	r0, #0
	beq	.L15
	mov	r0, r9
	mov	r2, r6
	mov	r1, r7
	bl	memcmp
	mov	r9, r0
	cmp	r0, #0
	bne	.L15
	mov	r0, r4
	bl	onewire_host_reset
	cmp	r0, #0
	beq	.L15
	movs	r1, #204
	mov	r0, r4
	bl	onewire_host_write
	mov	r2, r10
	add	r1, sp, #4
	mov	r0, r4
	bl	dallas_common_copy_scratchpad
	cmp	r0, #0
	beq	.L15
	mov	r0, r4
	bl	onewire_host_reset
	cmp	r0, #0
	beq	.L15
	movs	r1, #204
	mov	r0, r4
	bl	onewire_host_write
	mov	r3, r9
	mov	r2, r7
	add	r1, sp, #4
	mov	r0, r4
	bl	dallas_common_read_scratchpad
	cmp	r0, #0
	beq	.L15
	ldrsb	r3, [sp, #6]
	cmp	r3, #0
	bge	.L15
	add	r5, r5, r6
	b	.L13
	.size	dallas_common_write_mem, .-dallas_common_write_mem
	.section	.text.dallas_common_emulate_search_rom,"ax",%progbits
	.align	1
	.global	dallas_common_emulate_search_rom
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_emulate_search_rom, %function
dallas_common_emulate_search_rom:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r8, r1
	movs	r7, #0
.L40:
	movs	r6, #0
.L42:
	ldrb	r4, [r8, r7]	@ zero_extendqisi2
	asrs	r4, r4, r6
	and	r1, r4, #1
	mov	r0, r5
	bl	onewire_slave_send_bit
	cbz	r0, .L41
	mvns	r4, r4
	and	r1, r4, #1
	mov	r0, r5
	bl	onewire_slave_send_bit
	mov	r4, r0
	cbz	r0, .L41
	mov	r0, r5
	adds	r6, r6, #1
	bl	onewire_slave_receive_bit
	cmp	r6, #8
	bne	.L42
	adds	r7, r7, #1
	cmp	r7, #8
	bne	.L40
.L43:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L41:
	movs	r4, #0
	b	.L43
	.size	dallas_common_emulate_search_rom, .-dallas_common_emulate_search_rom
	.section	.text.dallas_common_emulate_read_rom,"ax",%progbits
	.align	1
	.global	dallas_common_emulate_read_rom
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_emulate_read_rom, %function
dallas_common_emulate_read_rom:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #8
	b	onewire_slave_send
	.size	dallas_common_emulate_read_rom, .-dallas_common_emulate_read_rom
	.section	.text.dallas_common_emulate_read_mem,"ax",%progbits
	.align	1
	.global	dallas_common_emulate_read_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_emulate_read_mem, %function
dallas_common_emulate_read_mem:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r2
	add	r1, sp, #4
	movs	r2, #2
	mov	r5, r0
	bl	onewire_slave_receive
	cbz	r0, .L56
	ldrh	r1, [sp, #4]
	cmp	r1, r4
	bcs	.L57
	subs	r2, r4, r1
	mov	r0, r5
	add	r1, r1, r6
	bl	onewire_slave_send
.L56:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L57:
	movs	r0, #0
	b	.L56
	.size	dallas_common_emulate_read_mem, .-dallas_common_emulate_read_mem
	.section	.rodata.dallas_common_save_rom_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Rom Data\000"
	.section	.text.dallas_common_save_rom_data,"ax",%progbits
	.align	1
	.global	dallas_common_save_rom_data
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_save_rom_data, %function
dallas_common_save_rom_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	movs	r3, #8
	ldr	r1, .L62
	b	flipper_format_write_hex
.L63:
	.align	2
.L62:
	.word	.LC0
	.size	dallas_common_save_rom_data, .-dallas_common_save_rom_data
	.section	.rodata.dallas_common_load_rom_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Data\000"
	.section	.text.dallas_common_load_rom_data,"ax",%progbits
	.align	1
	.global	dallas_common_load_rom_data
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_load_rom_data, %function
dallas_common_load_rom_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #1
	beq	.L65
	cmp	r1, #2
	beq	.L66
	movs	r0, #0
	bx	lr
.L65:
	ldr	r1, .L70
	movs	r3, #8
.L69:
	b	flipper_format_read_hex
.L66:
	ldr	r1, .L70+4
	movs	r3, #8
	b	.L69
.L71:
	.align	2
.L70:
	.word	.LC1
	.word	.LC0
	.size	dallas_common_load_rom_data, .-dallas_common_load_rom_data
	.section	.text.dallas_common_is_valid_crc,"ax",%progbits
	.align	1
	.global	dallas_common_is_valid_crc
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_is_valid_crc, %function
dallas_common_is_valid_crc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #0
	mov	r4, r0
	movs	r1, #7
	bl	maxim_crc8
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r4, pc}
	.size	dallas_common_is_valid_crc, .-dallas_common_is_valid_crc
	.section	.text.dallas_common_read_rom,"ax",%progbits
	.align	1
	.global	dallas_common_read_rom
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_read_rom, %function
dallas_common_read_rom:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	movs	r1, #51
	bl	onewire_host_write
	mov	r0, r5
	mov	r1, r4
	movs	r2, #8
	bl	onewire_host_read_bytes
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	dallas_common_is_valid_crc
	.size	dallas_common_read_rom, .-dallas_common_read_rom
	.section	.rodata.dallas_common_render_uid.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"ID: \000"
.LC3:
	.ascii	"%02X \000"
	.section	.text.dallas_common_render_uid,"ax",%progbits
	.align	1
	.global	dallas_common_render_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_render_uid, %function
dallas_common_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	ldr	r1, .L77
	ldr	r7, .L77+4
	mov	r6, r0
	bl	furi_string_cat_printf
	subs	r5, r4, #1
	adds	r4, r4, #7
.L75:
	ldrb	r2, [r5, #1]!	@ zero_extendqisi2
	mov	r1, r7
	mov	r0, r6
	bl	furi_string_cat_printf
	cmp	r5, r4
	bne	.L75
	pop	{r3, r4, r5, r6, r7, pc}
.L78:
	.align	2
.L77:
	.word	.LC2
	.word	.LC3
	.size	dallas_common_render_uid, .-dallas_common_render_uid
	.section	.rodata.dallas_common_render_brief_data.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"M\000"
.LC5:
	.ascii	"\000"
.LC6:
	.ascii	"K\000"
.LC7:
	.ascii	"\012Family Code: %02X\012\000"
.LC8:
	.ascii	"%s: %zu %sbit\012\000"
	.section	.text.dallas_common_render_brief_data,"ax",%progbits
	.align	1
	.global	dallas_common_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_render_brief_data, %function
dallas_common_render_brief_data:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r1
	ldr	r1, .L85
	ldr	r8, [sp, #32]
	ldr	r10, .L85+24
	mov	r5, r0
	mov	r4, r3
	bl	furi_string_cat_printf
	subs	r7, r6, #1
	add	r9, r6, #7
.L80:
	ldrb	r2, [r7, #1]!	@ zero_extendqisi2
	mov	r1, r10
	mov	r0, r5
	bl	furi_string_cat_printf
	cmp	r7, r9
	bne	.L80
	ldrb	r2, [r6]	@ zero_extendqisi2
	ldr	r1, .L85+4
	mov	r0, r5
	bl	furi_string_cat_printf
	lsls	r3, r4, #3
	cmp	r3, #1048576
	bcc	.L81
	ldr	r2, .L85+8
	lsrs	r3, r3, #20
.L82:
	str	r2, [sp, #32]
	mov	r0, r5
	mov	r2, r8
	ldr	r1, .L85+12
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_string_cat_printf
.L81:
	cmp	r3, #1024
	itet	cs
	ldrcs	r2, .L85+16
	ldrcc	r2, .L85+20
	lsrcs	r3, r3, #10
	b	.L82
.L86:
	.align	2
.L85:
	.word	.LC2
	.word	.LC7
	.word	.LC4
	.word	.LC8
	.word	.LC6
	.word	.LC5
	.word	.LC3
	.size	dallas_common_render_brief_data, .-dallas_common_render_brief_data
	.section	.rodata.dallas_common_render_crc_error.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"\033#CRC Error\033#\012\000"
.LC10:
	.ascii	"\033!%02X\033!\000"
.LC11:
	.ascii	"\012Expected CRC: \033!%02X\033!\000"
	.section	.text.dallas_common_render_crc_error,"ax",%progbits
	.align	1
	.global	dallas_common_render_crc_error
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_render_crc_error, %function
dallas_common_render_crc_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	ldr	r1, .L92
	ldr	r7, .L92+4
	mov	r5, r0
	bl	furi_string_set_str
	movs	r4, #0
.L88:
	ldrb	r2, [r6, r4]	@ zero_extendqisi2
	mov	r1, r7
	mov	r0, r5
	adds	r4, r4, #1
	bl	furi_string_cat_printf
	cmp	r4, #7
	bne	.L88
	ldrb	r2, [r6, #7]	@ zero_extendqisi2
	ldr	r1, .L92+8
	mov	r0, r5
	bl	furi_string_cat_printf
	mov	r1, r4
	movs	r2, #0
	mov	r0, r6
	bl	maxim_crc8
	ldr	r1, .L92+12
	mov	r2, r0
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_cat_printf
.L93:
	.align	2
.L92:
	.word	.LC9
	.word	.LC3
	.word	.LC10
	.word	.LC11
	.size	dallas_common_render_crc_error, .-dallas_common_render_crc_error
	.section	.text.dallas_common_apply_edits,"ax",%progbits
	.align	1
	.global	dallas_common_apply_edits
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_common_apply_edits, %function
dallas_common_apply_edits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #0
	strb	r1, [r0]
	movs	r1, #7
	mov	r4, r0
	bl	maxim_crc8
	strb	r0, [r4, #7]
	pop	{r4, pc}
	.size	dallas_common_apply_edits, .-dallas_common_apply_edits
