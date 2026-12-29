@ Main firmware build of lib/nfc/protocols/mf_classic/mf_classic.c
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
	.file	"mf_classic.c"
	.text
	.section	.text.mf_classic_alloc,"ax",%progbits
	.align	1
	.global	mf_classic_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_alloc, %function
mf_classic_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movw	r0, #4152
	bl	malloc
	mov	r4, r0
	bl	iso14443_3a_alloc
	str	r0, [r4]
	mov	r0, r4
	pop	{r4, pc}
	.size	mf_classic_alloc, .-mf_classic_alloc
	.section	.text.mf_classic_write_bytes_str,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_write_bytes_str, %function
mf_classic_write_bytes_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	mov	r4, r2
	mov	r8, r3
	mov	r5, r1
	add	r10, r1, r2
	mov	r6, r0
	mov	r9, #63
	mov	fp, #32
.L3:
	cmp	r5, r10
	bne	.L6
	add	r4, r4, r4, lsl #1
	adds	r0, r7, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L6:
	cmp	r8, #0
	beq	.L4
	movs	r2, #2
	mov	r1, r6
	mov	r0, r5
	bl	uint8_to_hex_chars
.L5:
	strb	fp, [r6, #2]
	adds	r5, r5, #1
	adds	r6, r6, #3
	b	.L3
.L4:
	strb	r9, [r6]
	strb	r9, [r6, #1]
	b	.L5
	.size	mf_classic_write_bytes_str, .-mf_classic_write_bytes_str
	.section	.text.mf_classic_get_device_name.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_device_name.part.0, %function
mf_classic_get_device_name.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima74:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	mf_classic_get_device_name.part.0, .-mf_classic_get_device_name.part.0
	.thumb_set mf_classic_get_blocks_num_in_sector.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_get_first_block_num_of_sector.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_is_block_read.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_is_key_found.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_get_sector_trailer_by_sector.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_get_total_block_num.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_get_total_sectors_num.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_get_uid.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_verify.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_reset.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_free.part.0,mf_classic_get_device_name.part.0
	.thumb_set mf_classic_get_base_data.part.0,mf_classic_get_device_name.part.0
	.section	.text.mf_classic_get_device_name,"ax",%progbits
	.align	1
	.global	mf_classic_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_device_name, %function
mf_classic_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima87:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	cmp	r2, #2
	bls	.L10
	bl	mf_classic_get_device_name.part.0
.L10:
	ldr	r3, .L14
	movs	r0, #12
	mla	r3, r0, r2, r3
	ldrd	r0, r3, [r3, #4]
	cmp	r1, #0
	it	ne
	movne	r0, r3
	pop	{r3, pc}
.L15:
	.align	2
.L14:
	.word	mf_classic_features
	.size	mf_classic_get_device_name, .-mf_classic_get_device_name
	.section	.text.mf_classic_get_base_data,"ax",%progbits
	.align	1
	.global	mf_classic_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_base_data, %function
mf_classic_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L17
	bl	mf_classic_get_base_data.part.0
.L17:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	mf_classic_get_base_data, .-mf_classic_get_base_data
	.section	.text.mf_classic_free,"ax",%progbits
	.align	1
	.global	mf_classic_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_free, %function
mf_classic_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L19
	bl	mf_classic_free.part.0
.L19:
	ldr	r0, [r0]
	bl	iso14443_3a_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_classic_free, .-mf_classic_free
	.section	.text.mf_classic_reset,"ax",%progbits
	.align	1
	.global	mf_classic_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_reset, %function
mf_classic_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L21
	bl	mf_classic_reset.part.0
.L21:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3a_reset
	.size	mf_classic_reset, .-mf_classic_reset
	.section	.text.mf_classic_copy,"ax",%progbits
	.align	1
	.global	mf_classic_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_copy, %function
mf_classic_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L23
.L25:
	mov	ip, #2
	.syntax unified
	sukima189:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	cmp	r1, #0
	beq	.L25
	mov	r7, r1
	mov	r6, r0
	ldr	r1, [r7], #56
	ldr	r0, [r6], #56
	bl	iso14443_3a_copy
	mov	r2, #4096
	mov	r1, r7
	mov	r0, r6
	bl	memmove
	movs	r2, #32
	add	r1, r5, #8
	add	r0, r4, #8
	bl	memmove
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	strb	r3, [r4, #4]
	ldrd	r2, [r5, #40]
	strd	r2, [r4, #40]
	ldrd	r2, [r5, #48]
	strd	r2, [r4, #48]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_classic_copy, .-mf_classic_copy
	.section	.rodata.mf_classic_verify.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Mifare Classic\000"
	.section	.text.mf_classic_verify,"ax",%progbits
	.align	1
	.global	mf_classic_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_verify, %function
mf_classic_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r1
	cbnz	r1, .L27
	bl	mf_classic_verify.part.0
.L27:
	pop	{r3, lr}
	ldr	r1, .L28
	b	furi_string_equal_str
.L29:
	.align	2
.L28:
	.word	.LC0
	.size	mf_classic_verify, .-mf_classic_verify
	.section	.text.mf_classic_is_equal,"ax",%progbits
	.align	1
	.global	mf_classic_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_equal, %function
mf_classic_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L31
.L46:
	mov	ip, #2
	.syntax unified
	sukima259:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	cmp	r1, #0
	beq	.L46
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso14443_3a_is_equal
	mov	r6, r0
	cbz	r0, .L33
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L40
	ldrd	r0, r2, [r4, #40]
	ldrd	r1, r3, [r5, #40]
	cmp	r2, r3
	it	eq
	cmpeq	r0, r1
	bne	.L40
	ldrd	r0, r2, [r4, #48]
	ldrd	r1, r3, [r5, #48]
	cmp	r2, r3
	it	eq
	cmpeq	r0, r1
	bne	.L40
	adds	r3, r4, #4
	adds	r2, r5, #4
	add	r1, r4, #36
.L34:
	ldr	r7, [r3, #4]!
	ldr	r0, [r2, #4]!
	cmp	r7, r0
	bne	.L40
	cmp	r3, r1
	bne	.L34
	movs	r7, #56
	movw	r8, #4152
.L35:
	movs	r2, #16
	adds	r1, r5, r7
	adds	r0, r4, r7
	bl	memcmp
	cbnz	r0, .L40
	adds	r7, r7, #16
	cmp	r7, r8
	bne	.L35
.L33:
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L40:
	movs	r6, #0
	b	.L33
	.size	mf_classic_is_equal, .-mf_classic_is_equal
	.section	.text.mf_classic_get_uid,"ax",%progbits
	.align	1
	.global	mf_classic_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_uid, %function
mf_classic_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L48
	bl	mf_classic_get_uid.part.0
.L48:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3a_get_uid
	.size	mf_classic_get_uid, .-mf_classic_get_uid
	.section	.text.mf_classic_set_uid,"ax",%progbits
	.align	1
	.global	mf_classic_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_set_uid, %function
mf_classic_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L50
	mov	ip, #2
	.syntax unified
	sukima361:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	ldr	r0, [r0]
	bl	iso14443_3a_set_uid
	mov	r5, r0
	cbz	r0, .L51
	mov	r0, r4
	mov	r2, r6
	ldr	r1, [r0], #56
	bl	memcpy
	cmp	r6, #4
	bne	.L51
	movs	r3, #0
	strb	r3, [r4, #60]
	add	r1, r4, #59
	add	r3, r4, #55
.L52:
	ldrb	r0, [r3, #1]!	@ zero_extendqisi2
	ldrb	r2, [r4, #60]	@ zero_extendqisi2
	cmp	r3, r1
	eor	r2, r2, r0
	strb	r2, [r4, #60]
	bne	.L52
.L51:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	.size	mf_classic_set_uid, .-mf_classic_set_uid
	.section	.text.mf_classic_get_total_sectors_num,"ax",%progbits
	.align	1
	.global	mf_classic_get_total_sectors_num
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_total_sectors_num, %function
mf_classic_get_total_sectors_num:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #2
	push	{r3, lr}
	bls	.L58
	bl	mf_classic_get_total_sectors_num.part.0
.L58:
	movs	r3, #12
	muls	r0, r3, r0
	ldr	r3, .L59
	ldrb	r0, [r3, r0]	@ zero_extendqisi2
	pop	{r3, pc}
.L60:
	.align	2
.L59:
	.word	mf_classic_features
	.size	mf_classic_get_total_sectors_num, .-mf_classic_get_total_sectors_num
	.section	.text.mf_classic_get_total_block_num,"ax",%progbits
	.align	1
	.global	mf_classic_get_total_block_num
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_total_block_num, %function
mf_classic_get_total_block_num:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #2
	push	{r3, lr}
	bls	.L62
	bl	mf_classic_get_total_block_num.part.0
.L62:
	ldr	r3, .L63
	movs	r2, #12
	mla	r3, r2, r0, r3
	ldrh	r0, [r3, #2]
	pop	{r3, pc}
.L64:
	.align	2
.L63:
	.word	mf_classic_features
	.size	mf_classic_get_total_block_num, .-mf_classic_get_total_block_num
	.section	.rodata.mf_classic_get_sector_trailer_num_by_sector.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Wrong sector num\000"
	.section	.text.mf_classic_get_sector_trailer_num_by_sector,"ax",%progbits
	.align	1
	.global	mf_classic_get_sector_trailer_num_by_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_sector_trailer_num_by_sector, %function
mf_classic_get_sector_trailer_num_by_sector:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #31
	push	{r3, lr}
	bhi	.L66
	lsls	r0, r0, #2
	adds	r0, r0, #3
.L69:
	uxtb	r0, r0
	pop	{r3, pc}
.L66:
	cmp	r0, #39
	bhi	.L68
	lsls	r0, r0, #4
	mvn	r3, #368
	add	r0, r0, r3
	b	.L69
.L68:
	ldr	ip, .L70
	.syntax unified
	sukima490:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	.align	2
.L70:
	.word	.LC1
	.size	mf_classic_get_sector_trailer_num_by_sector, .-mf_classic_get_sector_trailer_num_by_sector
	.section	.text.mf_classic_get_sector_trailer_num_by_block,"ax",%progbits
	.align	1
	.global	mf_classic_get_sector_trailer_num_by_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_sector_trailer_num_by_block, %function
mf_classic_get_sector_trailer_num_by_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r0, #24
	ite	pl
	orrpl	r0, r0, #3
	orrmi	r0, r0, #15
	bx	lr
	.size	mf_classic_get_sector_trailer_num_by_block, .-mf_classic_get_sector_trailer_num_by_block
	.section	.text.mf_classic_get_sector_trailer_by_sector,"ax",%progbits
	.align	1
	.global	mf_classic_get_sector_trailer_by_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_sector_trailer_by_sector, %function
mf_classic_get_sector_trailer_by_sector:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	cbnz	r4, .L76
	bl	mf_classic_get_sector_trailer_by_sector.part.0
.L76:
	bl	mf_classic_get_sector_trailer_num_by_sector
	sxth	r0, r0
	add	r0, r4, r0, lsl #4
	adds	r0, r0, #56
	pop	{r4, pc}
	.size	mf_classic_get_sector_trailer_by_sector, .-mf_classic_get_sector_trailer_by_sector
	.section	.text.mf_classic_is_sector_trailer,"ax",%progbits
	.align	1
	.global	mf_classic_is_sector_trailer
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_sector_trailer, %function
mf_classic_is_sector_trailer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r0
	bl	mf_classic_get_sector_trailer_num_by_block
	subs	r3, r0, r2
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	mf_classic_is_sector_trailer, .-mf_classic_is_sector_trailer
	.section	.text.mf_classic_get_sector_by_block,"ax",%progbits
	.align	1
	.global	mf_classic_get_sector_by_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_sector_by_block, %function
mf_classic_get_sector_by_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r0, #24
	iteee	pl
	lsrpl	r0, r0, #2
	orrmi	r0, r0, #15
	submi	r0, r0, #128
	asrmi	r0, r0, #4
	itt	mi
	addmi	r0, r0, #32
	uxtbmi	r0, r0
	bx	lr
	.size	mf_classic_get_sector_by_block, .-mf_classic_get_sector_by_block
	.section	.text.mf_classic_set_sector_trailer_read,"ax",%progbits
	.align	1
	.global	mf_classic_set_sector_trailer_read
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_set_sector_trailer_read, %function
mf_classic_set_sector_trailer_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L82
.L88:
	mov	ip, #2
	.syntax unified
	sukima594:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	cmp	r2, #0
	beq	.L88
	mov	r0, r1
	bl	mf_classic_is_sector_trailer
	cmp	r0, #0
	beq	.L88
	mov	r0, r1
	bl	mf_classic_get_sector_by_block
	mov	r1, r0
	mov	r7, r0
	mov	r0, r4
	bl	mf_classic_get_sector_trailer_by_sector
	mov	r2, r6
	add	r3, r6, #16
.L85:
	ldr	r1, [r2], #4	@ unaligned
	str	r1, [r0], #4	@ unaligned
	cmp	r2, r3
	bne	.L85
	lsrs	r2, r5, #5
	add	r2, r4, r2, lsl #2
	movs	r3, #1
	ldr	r1, [r2, #8]
	and	r5, r5, #31
	lsl	r5, r3, r5
	orrs	r1, r1, r5
	str	r1, [r2, #8]
	sub	r2, r7, #32
	rsb	r1, r7, #32
	lsr	r1, r3, r1
	lsl	r2, r3, r2
	orrs	r2, r2, r1
	ldrd	r0, r1, [r4, #40]
	lsls	r3, r3, r7
	orrs	r0, r0, r3
	orrs	r1, r1, r2
	strd	r0, r1, [r4, #40]
	ldrd	r0, r1, [r4, #48]
	orrs	r0, r0, r3
	orrs	r1, r1, r2
	strd	r0, r1, [r4, #48]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_classic_set_sector_trailer_read, .-mf_classic_set_sector_trailer_read
	.section	.text.mf_classic_block_to_value,"ax",%progbits
	.align	1
	.global	mf_classic_block_to_value
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_block_to_value, %function
mf_classic_block_to_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r3, r0
	cbnz	r0, .L90
.L101:
	mov	ip, #2
	.syntax unified
	sukima665:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	cmp	r1, #0
	beq	.L101
	ldrd	r5, r0, [r0]
	ldr	r4, [r3, #8]
	cmp	r5, r4
	bne	.L97
	mvns	r0, r0
	cmp	r0, r5
	bne	.L97
	ldrb	r4, [r3, #13]	@ zero_extendqisi2
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	mvns	r4, r4
	uxtb	r4, r4
	cmp	r0, r4
	bne	.L97
	ldrb	r4, [r3, #15]	@ zero_extendqisi2
	ldrb	r6, [r3, #14]	@ zero_extendqisi2
	mvns	r4, r4
	uxtb	r4, r4
	cmp	r6, r4
	bne	.L97
	subs	r4, r0, r6
	rsbs	r0, r4, #0
	adcs	r0, r0, r4
.L92:
	str	r5, [r1]
	cbz	r2, .L93
	ldrb	r3, [r3, #12]	@ zero_extendqisi2
	strb	r3, [r2]
.L93:
	pop	{r4, r5, r6, pc}
.L97:
	movs	r0, #0
	b	.L92
	.size	mf_classic_block_to_value, .-mf_classic_block_to_value
	.section	.text.mf_classic_value_to_block,"ax",%progbits
	.align	1
	.global	mf_classic_value_to_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_value_to_block, %function
mf_classic_value_to_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r2, .L103
	mov	ip, #2
	.syntax unified
	sukima730:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L103:
	mvns	r3, r0
	str	r3, [r2, #4]	@ unaligned
	mvns	r3, r1
	uxtb	r3, r3
	str	r0, [r2]	@ unaligned
	str	r0, [r2, #8]	@ unaligned
	strb	r1, [r2, #12]
	strb	r3, [r2, #13]
	strb	r1, [r2, #14]
	strb	r3, [r2, #15]
	pop	{r3, pc}
	.size	mf_classic_value_to_block, .-mf_classic_value_to_block
	.section	.text.mf_classic_is_key_found,"ax",%progbits
	.align	1
	.global	mf_classic_is_key_found
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_key_found, %function
mf_classic_is_key_found:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L105
	bl	mf_classic_is_key_found.part.0
.L105:
	cbnz	r2, .L106
	ldrd	r3, r4, [r0, #40]
.L109:
	rsb	r0, r1, #32
	sub	r2, r1, #32
	lsl	r0, r4, r0
	lsr	r1, r3, r1
	orrs	r1, r1, r0
	lsr	r2, r4, r2
	orrs	r1, r1, r2
	and	r0, r1, #1
.L107:
	pop	{r4, pc}
.L106:
	cmp	r2, #1
	bne	.L108
	ldrd	r3, r4, [r0, #48]
	b	.L109
.L108:
	movs	r0, #0
	b	.L107
	.size	mf_classic_is_key_found, .-mf_classic_is_key_found
	.section	.text.mf_classic_set_key_found,"ax",%progbits
	.align	1
	.global	mf_classic_set_key_found
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_set_key_found, %function
mf_classic_set_key_found:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L111
	mov	ip, #2
	.syntax unified
	sukima808:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L111:
	movs	r3, #0
	str	r3, [sp]
	strh	r3, [sp, #4]	@ movhi
	bl	mf_classic_get_sector_trailer_by_sector
	mov	r3, sp
	mov	r7, r0
	movs	r2, #6
	ldrd	r0, [sp, #32]
	bl	bit_lib_num_to_bytes_be
	cbnz	r5, .L112
	ldr	r0, [sp]
	str	r0, [r7]	@ unaligned
	ldrh	r3, [sp, #4]	@ unaligned
	strh	r3, [r7, #4]	@ unaligned
	movs	r2, #1
	sub	r3, r6, #32
	rsb	r1, r6, #32
	lsr	r1, r2, r1
	lsl	r3, r2, r3
	orrs	r3, r3, r1
	ldrd	r0, r1, [r4, #40]
	lsls	r2, r2, r6
	orrs	r0, r0, r2
	orrs	r1, r1, r3
	strd	r0, r1, [r4, #40]
.L110:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L112:
	cmp	r5, #1
	bne	.L110
	ldrh	r3, [sp, #4]	@ unaligned
	strh	r3, [r7, #14]	@ unaligned
	ldr	r0, [sp]
	str	r0, [r7, #10]	@ unaligned
	sub	r3, r6, #32
	rsb	r2, r6, #32
	lsr	r2, r5, r2
	lsl	r3, r5, r3
	orrs	r3, r3, r2
	ldrd	r1, r2, [r4, #48]
	lsls	r5, r5, r6
	orrs	r1, r1, r5
	orrs	r2, r2, r3
	strd	r1, r2, [r4, #48]
	b	.L110
	.size	mf_classic_set_key_found, .-mf_classic_set_key_found
	.section	.text.mf_classic_set_key_not_found,"ax",%progbits
	.align	1
	.global	mf_classic_set_key_not_found
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_set_key_not_found, %function
mf_classic_set_key_not_found:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L115
	mov	ip, #2
	.syntax unified
	sukima881:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L115:
	cbnz	r2, .L116
	movs	r2, #1
	sub	r3, r1, #32
	rsb	r4, r1, #32
	lsr	r4, r2, r4
	lsl	r3, r2, r3
	orrs	r3, r3, r4
	lsls	r2, r2, r1
	ldrd	r4, r1, [r0, #40]
	bic	r4, r4, r2
	bic	r1, r1, r3
	strd	r4, r1, [r0, #40]
.L114:
	pop	{r4, pc}
.L116:
	cmp	r2, #1
	bne	.L114
	sub	r3, r1, #32
	rsb	r4, r1, #32
	lsr	r4, r2, r4
	lsl	r3, r2, r3
	orrs	r3, r3, r4
	lsls	r2, r2, r1
	ldrd	r4, r1, [r0, #48]
	bic	r4, r4, r2
	bic	r1, r1, r3
	strd	r4, r1, [r0, #48]
	b	.L114
	.size	mf_classic_set_key_not_found, .-mf_classic_set_key_not_found
	.section	.text.mf_classic_get_key,"ax",%progbits
	.align	1
	.global	mf_classic_get_key
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_key, %function
mf_classic_get_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r2
	mov	r6, r3
	mov	r5, r1
	cbnz	r1, .L119
.L126:
	mov	ip, #2
	.syntax unified
	sukima941:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
	ldrb	r0, [r1, #4]	@ zero_extendqisi2
	bl	mf_classic_get_total_sectors_num
	cmp	r0, r7
	bls	.L126
	cmp	r6, #1
	bhi	.L126
	mov	r1, r7
	mov	r0, r5
	bl	mf_classic_get_sector_trailer_by_sector
	cbnz	r6, .L122
	ldr	r3, [r0]	@ unaligned
	str	r3, [r4]	@ unaligned
	ldrh	r3, [r0, #4]	@ unaligned
.L124:
	strh	r3, [r4, #4]	@ unaligned
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L122:
	ldr	r3, [r0, #10]	@ unaligned
	str	r3, [r4]	@ unaligned
	ldrh	r3, [r0, #14]	@ unaligned
	b	.L124
	.size	mf_classic_get_key, .-mf_classic_get_key
	.section	.text.mf_classic_is_block_read,"ax",%progbits
	.align	1
	.global	mf_classic_is_block_read
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_block_read, %function
mf_classic_is_block_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L128
	bl	mf_classic_is_block_read.part.0
.L128:
	lsrs	r3, r1, #5
	adds	r3, r3, #2
	and	r1, r1, #31
	ldr	r0, [r0, r3, lsl #2]
	lsrs	r0, r0, r1
	and	r0, r0, #1
	pop	{r3, pc}
	.size	mf_classic_is_block_read, .-mf_classic_is_block_read
	.section	.rodata.mf_classic_save.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Mifare Classic specific data\000"
.LC3:
	.ascii	"Mifare Classic type\000"
.LC4:
	.ascii	"Data format version\000"
.LC5:
	.ascii	"Mifare Classic blocks, '??' means unknown data\000"
.LC6:
	.ascii	"Block %d\000"
	.section	.text.mf_classic_save,"ax",%progbits
	.align	1
	.global	mf_classic_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_save, %function
mf_classic_save:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	sub	sp, sp, #60
	mov	r4, r0
	cbnz	r0, .L130
.L156:
	mov	ip, #2
	.syntax unified
	sukima1022:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L130:
	cmp	r1, #0
	beq	.L156
	bl	furi_string_alloc
	mov	r1, r5
	mov	r7, r0
	ldr	r0, [r4]
	bl	iso14443_3a_save
	cbnz	r0, .L132
.L134:
	movs	r6, #0
.L133:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L132:
	ldr	r1, .L157
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cmp	r0, #0
	beq	.L134
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	ldr	r3, .L157+4
	movs	r1, #12
	mla	r3, r1, r2, r3
	mov	r0, r5
	ldr	r2, [r3, #8]
	ldr	r1, .L157+8
	bl	flipper_format_write_string_cstr
	cmp	r0, #0
	beq	.L134
	ldr	r2, .L157+12
	ldr	r1, .L157+16
	movs	r3, #1
	mov	r0, r5
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L134
	ldr	r1, .L157+20
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	mov	fp, r0
	cmp	r0, #0
	beq	.L134
	ldrb	r0, [r4, #4]	@ zero_extendqisi2
	bl	mf_classic_get_total_block_num
	str	r0, [sp, #4]
	bl	furi_string_alloc
	mov	r9, #0
	mov	r8, r0
.L135:
	ldr	r3, [sp, #4]
	cmp	r3, r9
	bhi	.L139
	mov	r6, fp
.L138:
	mov	r0, r8
	bl	furi_string_free
	b	.L133
.L139:
	ldr	r1, .L157+24
	mov	r2, r9
	uxtb	r6, r9
	mov	r0, r7
	bl	furi_string_printf
	mov	r1, r6
	mov	r0, r4
	bl	mf_classic_is_block_read
	str	r0, [sp]
	mov	r0, r6
	bl	mf_classic_is_sector_trailer
	cmp	r0, #0
	beq	.L136
	mov	r0, r6
	bl	mf_classic_get_sector_by_block
	mov	r6, r0
	mov	r1, r0
	mov	r0, r4
	bl	mf_classic_get_sector_trailer_by_sector
	mov	r10, r0
	ldrd	r3, r0, [r4, #40]
	rsb	r1, r6, #32
	lsl	r1, r0, r1
	sub	r2, r6, #32
	lsrs	r3, r3, r6
	lsr	r2, r0, r2
	orrs	r3, r3, r1
	orrs	r3, r3, r2
	and	r3, r3, #1
	movs	r2, #6
	mov	r1, r10
	add	r0, sp, #8
	bl	mf_classic_write_bytes_str
	ldr	r3, [sp]
	movs	r2, #4
	add	r1, r10, #6
	bl	mf_classic_write_bytes_str
	ldrd	r3, ip, [r4, #48]
	rsb	r1, r6, #32
	lsl	r1, ip, r1
	sub	r2, r6, #32
	lsrs	r3, r3, r6
	orrs	r3, r3, r1
	lsr	r2, ip, r2
	orrs	r3, r3, r2
	and	r3, r3, #1
	movs	r2, #6
	add	r1, r10, #10
.L155:
	bl	mf_classic_write_bytes_str
	movs	r3, #0
	strb	r3, [r0, #-1]
	add	r1, sp, #8
	mov	r0, r8
	bl	furi_string_set_str
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r2, r8
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_write_string
	mov	r6, r0
	cmp	r0, #0
	beq	.L138
	add	r9, r9, #1
	b	.L135
.L136:
	add	r1, r4, r6, lsl #4
	ldr	r3, [sp]
	movs	r2, #16
	adds	r1, r1, #56
	add	r0, sp, #8
	b	.L155
.L158:
	.align	2
.L157:
	.word	.LC2
	.word	mf_classic_features
	.word	.LC3
	.word	mf_classic_data_format_version
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	mf_classic_save, .-mf_classic_save
	.section	.text.mf_classic_set_block_read,"ax",%progbits
	.align	1
	.global	mf_classic_set_block_read
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_set_block_read, %function
mf_classic_set_block_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L160
.L166:
	mov	ip, #2
	.syntax unified
	sukima1229:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L160:
	cmp	r2, #0
	beq	.L166
	mov	r0, r1
	bl	mf_classic_is_sector_trailer
	lsls	r3, r1, #4
	cbz	r0, .L162
	add	r3, r3, r5
	ldr	r2, [r4, #6]	@ unaligned
	str	r2, [r3, #62]	@ unaligned
.L163:
	lsrs	r3, r1, #5
	add	r5, r5, r3, lsl #2
	and	r1, r1, #31
	ldr	r3, [r5, #8]
	movs	r2, #1
	lsls	r2, r2, r1
	orrs	r3, r3, r2
	str	r3, [r5, #8]
	pop	{r3, r4, r5, pc}
.L162:
	adds	r3, r3, #56
	mov	r2, r4
	add	r3, r3, r5
	add	r0, r4, #16
.L164:
	ldr	r4, [r2], #4	@ unaligned
	str	r4, [r3], #4	@ unaligned
	cmp	r2, r0
	bne	.L164
	b	.L163
	.size	mf_classic_set_block_read, .-mf_classic_set_block_read
	.section	.rodata.mf_classic_load.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"  \012\015\011\000"
	.section	.text.mf_classic_load,"ax",%progbits
	.align	1
	.global	mf_classic_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_load, %function
mf_classic_load:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	sub	sp, sp, #60
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L168
.L212:
	mov	ip, #2
	.syntax unified
	sukima1296:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L168:
	cmp	r1, #0
	beq	.L212
	bl	furi_string_alloc
	mov	r2, r5
	mov	r7, r0
	mov	r1, r6
	ldr	r0, [r4]
	bl	iso14443_3a_load
	cbz	r0, .L170
	ldr	r1, .L213
	mov	r2, r7
	mov	r0, r6
	bl	flipper_format_read_string
	cbz	r0, .L170
	movs	r5, #0
	ldr	r8, .L213+16
	str	r5, [sp, #16]
.L172:
	ldr	r1, [r8, #8]
	mov	r0, r7
	bl	furi_string_equal_str
	cbz	r0, .L171
	strb	r5, [r4, #4]
	str	r0, [sp, #16]
.L171:
	adds	r5, r5, #1
	cmp	r5, #3
	add	r8, r8, #12
	bne	.L172
	ldr	r3, [sp, #16]
	cbz	r3, .L170
	movs	r3, #0
	str	r3, [sp, #36]
	ldr	r1, .L213+4
	movs	r3, #1
	add	r2, sp, #36
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L173
	mov	r0, r6
	bl	flipper_format_rewind
	str	r0, [sp, #12]
	cbnz	r0, .L174
.L170:
	mov	r10, #0
	b	.L188
.L173:
	ldr	r3, [sp, #36]
	cmp	r3, #1
	ite	hi
	movhi	r3, #0
	movls	r3, #1
	str	r3, [sp, #12]
.L174:
	bl	furi_string_alloc
	mov	r5, r0
	ldrb	r0, [r4, #4]	@ zero_extendqisi2
	bl	mf_classic_get_total_block_num
	mov	r8, #0
	str	r0, [sp, #20]
.L175:
	ldr	r3, [sp, #20]
	cmp	r3, r8
	bhi	.L186
	ldr	r10, [sp, #16]
.L176:
	mov	r0, r5
	bl	furi_string_free
	cmp	r10, #0
	beq	.L170
	ldr	r3, [sp, #12]
	cbz	r3, .L188
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #40]
	strd	r2, [r4, #48]
	movs	r1, #0
	movs	r2, #32
	add	r0, r4, #8
	bl	memset
.L188:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r10
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L186:
	ldr	r1, .L213+8
	mov	r2, r8
	mov	r0, r7
	bl	furi_string_printf
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_read_string
	mov	r10, r0
	cmp	r0, #0
	beq	.L176
	ldr	r1, .L213+12
	mov	r0, r5
	bl	furi_string_trim
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, #40
	bl	memset
	ldr	r1, .L213+12
	mov	r0, r5
	bl	furi_string_trim
	mov	r9, #0
	mov	fp, r9
	mov	r10, r9
.L179:
	add	r1, fp, fp, lsl #1
	mov	r0, r5
	str	r1, [sp, #28]
	bl	furi_string_get_char
	ldr	r1, [sp, #28]
	str	r0, [sp, #24]
	adds	r1, r1, #1
	mov	r0, r5
	bl	furi_string_get_char
	add	r2, sp, #35
	mov	r1, r0
	ldr	r0, [sp, #24]
	strb	r10, [sp, #35]
	bl	hex_char_to_uint8
	cmp	r0, #0
	beq	.L177
	add	r3, sp, #40
	ldrb	r2, [sp, #35]	@ zero_extendqisi2
	strb	r2, [r3, fp]
.L178:
	add	fp, fp, #1
	cmp	fp, #16
	bne	.L179
	movw	r2, #65535
	cmp	r9, r2
	beq	.L181
	uxtb	r10, r8
	mov	r0, r10
	bl	mf_classic_is_sector_trailer
	cbz	r0, .L182
	mov	r0, r10
	bl	mf_classic_get_sector_by_block
	ands	r2, r9, #63
	mov	fp, r0
	bne	.L183
	movs	r1, #6
	add	r0, sp, #40
	str	r2, [sp, #24]
	bl	bit_lib_bytes_to_num_be
	ldr	r2, [sp, #24]
	strd	r0, [sp]
	mov	r1, fp
	mov	r0, r4
	bl	mf_classic_set_key_found
.L183:
	tst	r9, #960
	bne	.L184
	add	r2, sp, #40
	mov	r1, r10
	mov	r0, r4
	bl	mf_classic_set_block_read
.L184:
	cmp	r9, #1024
	bcs	.L181
	movs	r1, #6
	add	r0, sp, #50
	bl	bit_lib_bytes_to_num_be
	movs	r2, #1
	strd	r0, [sp]
	mov	r1, fp
	mov	r0, r4
	bl	mf_classic_set_key_found
.L181:
	add	r8, r8, #1
	b	.L175
.L177:
	movs	r3, #1
	lsl	r2, r3, fp
	orr	r3, r9, r2
	uxth	r9, r3
	b	.L178
.L182:
	cmp	r9, #0
	bne	.L181
	add	r2, sp, #40
	mov	r1, r10
	mov	r0, r4
	bl	mf_classic_set_block_read
	b	.L181
.L214:
	.align	2
.L213:
	.word	.LC3
	.word	.LC4
	.word	.LC6
	.word	.LC7
	.word	mf_classic_features
	.size	mf_classic_load, .-mf_classic_load
	.section	.text.mf_classic_get_first_block_num_of_sector,"ax",%progbits
	.align	1
	.global	mf_classic_get_first_block_num_of_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_first_block_num_of_sector, %function
mf_classic_get_first_block_num_of_sector:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #39
	push	{r3, lr}
	bls	.L216
	bl	mf_classic_get_first_block_num_of_sector.part.0
.L216:
	cmp	r0, #31
	itet	hi
	subhi	r0, r0, #24
	lslls	r0, r0, #2
	lslhi	r0, r0, #4
	uxtb	r0, r0
	pop	{r3, pc}
	.size	mf_classic_get_first_block_num_of_sector, .-mf_classic_get_first_block_num_of_sector
	.section	.text.mf_classic_get_blocks_num_in_sector,"ax",%progbits
	.align	1
	.global	mf_classic_get_blocks_num_in_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_blocks_num_in_sector, %function
mf_classic_get_blocks_num_in_sector:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #39
	push	{r3, lr}
	bls	.L221
	bl	mf_classic_get_blocks_num_in_sector.part.0
.L221:
	cmp	r0, #31
	ite	hi
	movhi	r0, #16
	movls	r0, #4
	pop	{r3, pc}
	.size	mf_classic_get_blocks_num_in_sector, .-mf_classic_get_blocks_num_in_sector
	.section	.text.mf_classic_get_read_sectors_and_keys,"ax",%progbits
	.align	1
	.global	mf_classic_get_read_sectors_and_keys
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_get_read_sectors_and_keys, %function
mf_classic_get_read_sectors_and_keys:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r8, r1
	mov	r7, r2
	mov	r5, r0
	cbnz	r0, .L225
.L248:
	mov	ip, #2
	.syntax unified
	sukima1639:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L225:
	cmp	r1, #0
	beq	.L248
	cmp	r2, #0
	beq	.L248
	movs	r4, #0
	strb	r4, [r1]
	strb	r4, [r2]
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	bl	mf_classic_get_total_sectors_num
	mov	r9, r0
.L228:
	cmp	r9, r4
	bhi	.L235
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L235:
	ldrd	r3, r0, [r5, #40]
	rsb	r1, r4, #32
	lsl	r1, r0, r1
	sub	r2, r4, #32
	lsrs	r3, r3, r4
	lsr	r2, r0, r2
	orrs	r3, r3, r1
	orrs	r3, r3, r2
	tst	r3, #1
	ittt	ne
	ldrbne	r3, [r7]	@ zero_extendqisi2
	addne	r3, r3, #1
	strbne	r3, [r7]
	ldrd	r3, r2, [r5, #48]
	rsb	r1, r4, #32
	lsl	r1, r2, r1
	sub	r0, r4, #32
	lsrs	r3, r3, r4
	lsrs	r2, r2, r0
	orrs	r3, r3, r1
	orrs	r3, r3, r2
	lsls	r3, r3, #31
	it	mi
	ldrbmi	r3, [r7]	@ zero_extendqisi2
	uxtb	r10, r4
	itt	mi
	addmi	r3, r3, #1
	strbmi	r3, [r7]
	mov	r0, r10
	bl	mf_classic_get_first_block_num_of_sector
	mov	r6, r0
	mov	r0, r10
	bl	mf_classic_get_blocks_num_in_sector
	add	r10, r6, r0
.L231:
	cmp	r10, r6
	bhi	.L233
	ldrb	r3, [r8]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r8]
.L232:
	adds	r4, r4, #1
	b	.L228
.L233:
	uxtb	r1, r6
	mov	r0, r5
	bl	mf_classic_is_block_read
	cmp	r0, #0
	beq	.L232
	adds	r6, r6, #1
	b	.L231
	.size	mf_classic_get_read_sectors_and_keys, .-mf_classic_get_read_sectors_and_keys
	.section	.text.mf_classic_is_card_read,"ax",%progbits
	.align	1
	.global	mf_classic_is_card_read
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_card_read, %function
mf_classic_is_card_read:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L250
	mov	ip, #2
	.syntax unified
	sukima1740:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L250:
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	bl	mf_classic_get_total_sectors_num
	movs	r4, #0
	mov	r6, r0
	add	r2, sp, #7
	add	r1, sp, #6
	mov	r0, r5
	strb	r4, [sp, #6]
	strb	r4, [sp, #7]
	bl	mf_classic_get_read_sectors_and_keys
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	cmp	r3, r6
	bne	.L252
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	cmp	r2, r3, lsl #1
	ite	eq
	moveq	r0, #1
	movne	r0, r4
.L251:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L252:
	mov	r0, r4
	b	.L251
	.size	mf_classic_is_card_read, .-mf_classic_is_card_read
	.section	.text.mf_classic_is_sector_read,"ax",%progbits
	.align	1
	.global	mf_classic_is_sector_read
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_sector_read, %function
mf_classic_is_sector_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L254
	mov	ip, #2
	.syntax unified
	sukima1796:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L254:
	ldrd	r3, r0, [r0, #40]
	rsb	r1, r1, #32
	lsl	r1, r0, r1
	sub	r2, r4, #32
	lsrs	r3, r3, r4
	orrs	r3, r3, r1
	lsr	r2, r0, r2
	orrs	r3, r3, r2
	ands	r0, r3, #1
	rsb	r1, r4, #32
	sub	r6, r4, #32
	beq	.L255
	ldrd	r3, r2, [r5, #48]
	lsl	r1, r2, r1
	lsrs	r3, r3, r4
	orrs	r3, r3, r1
	lsrs	r2, r2, r6
	orrs	r3, r3, r2
	ands	r0, r3, #1
	beq	.L255
	mov	r0, r4
	bl	mf_classic_get_first_block_num_of_sector
	mov	r6, r0
	mov	r0, r4
	bl	mf_classic_get_blocks_num_in_sector
	mov	r4, r6
	add	r6, r6, r0
.L256:
	cmp	r6, r4
	bhi	.L258
	movs	r3, #1
.L257:
	mov	r0, r3
.L255:
	pop	{r4, r5, r6, pc}
.L258:
	uxtb	r1, r4
	mov	r0, r5
	bl	mf_classic_is_block_read
	mov	r3, r0
	cmp	r0, #0
	beq	.L257
	adds	r4, r4, #1
	b	.L256
	.size	mf_classic_is_sector_read, .-mf_classic_is_sector_read
	.section	.text.mf_classic_is_allowed_access_data_block,"ax",%progbits
	.align	1
	.global	mf_classic_is_allowed_access_data_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_allowed_access_data_block, %function
mf_classic_is_allowed_access_data_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L267
	mov	ip, #2
	.syntax unified
	sukima1874:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L267:
	cbnz	r1, .L268
	cmp	r3, #1
	bne	.L295
.L269:
	mov	r0, r1
	pop	{r4, pc}
.L268:
	cmp	r1, #128
	itett	hi
	andhi	r1, r1, #15
	andls	r1, r1, #3
	movhi	r4, #5
	udivhi	r1, r1, r4
	cmp	r1, #1
	beq	.L273
	cmp	r1, #2
	beq	.L274
	cmp	r1, #0
	bne	.L290
.L295:
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	ldrb	r0, [r0, #7]	@ zero_extendqisi2
	lsrs	r0, r0, #2
	ubfx	r4, r1, #4, #1
	and	r0, r0, #4
	orrs	r0, r0, r4
	lsls	r1, r1, #1
.L299:
	and	r1, r1, #2
.L296:
	orrs	r0, r0, r1
	cmp	r3, #3
	bhi	.L290
	tbb	[pc, r3]
.L277:
	.byte	(.L280-.L277)/2
	.byte	(.L279-.L277)/2
	.byte	(.L278-.L277)/2
	.byte	(.L276-.L277)/2
	.p2align 1
.L273:
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	ldrb	r0, [r0, #7]	@ zero_extendqisi2
	lsrs	r0, r0, #3
	and	r0, r0, #4
	ubfx	r4, r1, #5, #1
	orrs	r0, r0, r4
	b	.L299
.L274:
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	ldrb	r0, [r0, #7]	@ zero_extendqisi2
	lsrs	r4, r1, #1
	lsrs	r0, r0, #4
	and	r0, r0, #4
	and	r4, r4, #2
	orrs	r0, r0, r4
	ubfx	r1, r1, #6, #1
	b	.L296
.L280:
	cbnz	r2, .L281
	movs	r1, #168
	lsrs	r1, r1, r0
	and	r1, r1, #1
	eor	r1, r1, #1
	b	.L269
.L281:
	cmp	r2, #1
	bne	.L290
	subs	r1, r0, #7
	it	ne
	movne	r1, #1
	b	.L269
.L279:
	cbnz	r2, .L283
.L298:
	clz	r1, r0
	lsrs	r1, r1, #5
	b	.L269
.L283:
	cmp	r2, #1
	bne	.L290
	movs	r1, #89
.L297:
	lsrs	r1, r1, r0
	and	r1, r1, #1
	b	.L269
.L278:
	cmp	r2, #0
	beq	.L298
	cmp	r2, #1
	bne	.L290
	movs	r1, #65
	b	.L297
.L276:
	cmp	r2, #1
	bhi	.L290
	movs	r1, #67
	b	.L297
.L290:
	movs	r1, #0
	b	.L269
	.size	mf_classic_is_allowed_access_data_block, .-mf_classic_is_allowed_access_data_block
	.section	.rodata.mf_classic_is_allowed_access.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"AC: %02X\000"
.LC9:
	.ascii	"NFC\000"
	.section	.text.mf_classic_is_allowed_access,"ax",%progbits
	.align	1
	.global	mf_classic_is_allowed_access
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_allowed_access, %function
mf_classic_is_allowed_access:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r2
	mov	r6, r3
	mov	r7, r0
	cbnz	r0, .L301
	mov	ip, #2
	.syntax unified
	sukima2037:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L301:
	mov	r0, r1
	bl	mf_classic_is_sector_trailer
	mov	r2, r0
	mov	r0, r1
	bl	mf_classic_get_sector_by_block
	mov	r1, r0
	mov	r0, r7
	cmp	r2, #0
	beq	.L302
	bl	mf_classic_get_sector_trailer_by_sector
	ldrb	r2, [r0, #8]	@ zero_extendqisi2
	ldrb	r5, [r0, #7]	@ zero_extendqisi2
	ldr	r1, .L320
	lsrs	r3, r2, #2
	lsrs	r5, r5, #5
	and	r3, r3, #2
	and	r5, r5, #4
	orrs	r5, r5, r3
	orr	r5, r5, r2, lsr #7
	mov	r3, r5
	ldr	r2, .L320+4
	movs	r0, #6
	subs	r6, r6, #5
	bl	furi_log_print_format
	cmp	r6, #4
	bhi	.L314
	tbb	[pc, r6]
.L305:
	.byte	(.L307-.L305)/2
	.byte	(.L308-.L305)/2
	.byte	(.L307-.L305)/2
	.byte	(.L306-.L305)/2
	.byte	(.L304-.L305)/2
	.p2align 1
.L307:
	cbnz	r4, .L309
	cmp	r5, #1
.L318:
	ite	hi
	movhi	r0, #0
	movls	r0, #1
.L303:
	pop	{r4, r5, r6, r7, r8, pc}
.L309:
	cmp	r4, #1
	bne	.L314
	movs	r0, #27
.L319:
	lsrs	r0, r0, r5
	and	r0, r0, #1
	b	.L303
.L308:
	cmp	r4, #1
	bhi	.L314
	cmp	r5, #2
	b	.L318
.L306:
	cmp	r4, #1
	b	.L318
.L304:
	cbnz	r4, .L312
	subs	r3, r5, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	b	.L303
.L312:
	cmp	r4, #1
	bne	.L314
	movs	r0, #42
	b	.L319
.L302:
	bl	mf_classic_get_sector_trailer_by_sector
	mov	r3, r6
	mov	r2, r4
	mov	r1, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	mf_classic_is_allowed_access_data_block
.L314:
	movs	r0, #0
	b	.L303
.L321:
	.align	2
.L320:
	.word	.LC9
	.word	.LC8
	.size	mf_classic_is_allowed_access, .-mf_classic_is_allowed_access
	.section	.text.mf_classic_is_value_block,"ax",%progbits
	.align	1
	.global	mf_classic_is_value_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_is_value_block, %function
mf_classic_is_value_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L323
	mov	ip, #2
	.syntax unified
	sukima2171:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L323:
	movs	r3, #1
	movs	r2, #0
	bl	mf_classic_is_allowed_access_data_block
	cbnz	r0, .L325
	movs	r3, #2
	movs	r2, #1
	mov	r1, r5
	mov	r0, r4
	bl	mf_classic_is_allowed_access_data_block
	cbnz	r0, .L326
	movs	r3, #3
	movs	r2, #1
	mov	r1, r5
	mov	r0, r4
	bl	mf_classic_is_allowed_access_data_block
.L324:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
.L325:
	movs	r0, #0
	b	.L324
.L326:
	movs	r0, #1
	b	.L324
	.size	mf_classic_is_value_block, .-mf_classic_is_value_block
	.global	nfc_device_mf_classic
	.section	.rodata.nfc_device_mf_classic,"a"
	.align	2
	.type	nfc_device_mf_classic, %object
	.size	nfc_device_mf_classic, 52
nfc_device_mf_classic:
	.word	.LC0
	.word	mf_classic_alloc
	.word	mf_classic_free
	.word	mf_classic_reset
	.word	mf_classic_copy
	.word	mf_classic_verify
	.word	mf_classic_load
	.word	mf_classic_save
	.word	mf_classic_is_equal
	.word	mf_classic_get_device_name
	.word	mf_classic_get_uid
	.word	mf_classic_set_uid
	.word	mf_classic_get_base_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"Mifare Classic Mini 0.3K\000"
.LC11:
	.ascii	"MINI\000"
.LC12:
	.ascii	"Mifare Classic 1K\000"
.LC13:
	.ascii	"1K\000"
.LC14:
	.ascii	"Mifare Classic 4K\000"
.LC15:
	.ascii	"4K\000"
	.section	.rodata.mf_classic_features,"a"
	.align	2
	.type	mf_classic_features, %object
	.size	mf_classic_features, 36
mf_classic_features:
	.byte	5
	.space	1
	.short	20
	.word	.LC10
	.word	.LC11
	.byte	16
	.space	1
	.short	64
	.word	.LC12
	.word	.LC13
	.byte	40
	.space	1
	.short	256
	.word	.LC14
	.word	.LC15
	.section	.rodata.mf_classic_data_format_version,"a"
	.align	2
	.type	mf_classic_data_format_version, %object
	.size	mf_classic_data_format_version, 4
mf_classic_data_format_version:
	.word	2
