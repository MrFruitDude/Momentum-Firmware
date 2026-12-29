@ Main firmware build of lib/update_util/int_backup.c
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
	.file	"int_backup.c"
	.text
	.section	.text.backup_name_converter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	backup_name_converter, %function
backup_name_converter:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	mov	r7, r0
	bl	furi_string_empty
	mov	r4, r0
	cbnz	r0, .L1
	mov	r1, r0
	mov	r0, r7
	bl	furi_string_get_char
	cmp	r0, #46
	beq	.L1
	ldr	r6, .L10
	ldmia	r6!, {r0, r1, r2, r3}
	mov	r5, sp
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1}
	stm	r5, {r0, r1}
	mov	r5, sp
.L4:
	ldr	r6, [r5], #4
	mov	r0, r7
	adds	r1, r6, #1
	bl	furi_string_equal_str
	cbz	r0, .L3
	mov	r1, r6
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_set_str
.L3:
	adds	r4, r4, #1
	cmp	r4, #6
	bne	.L4
.L1:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L11:
	.align	2
.L10:
	.word	.LANCHOR0
	.size	backup_name_converter, .-backup_name_converter
	.section	.rodata.int_backup_create.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"/ext/backup.tar\000"
	.section	.text.int_backup_create,"ax",%progbits
	.align	1
	.global	int_backup_create
	.syntax unified
	.thumb
	.thumb_func
	.type	int_backup_create, %function
int_backup_create:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r1, .L14
	ldrb	r2, [r1]	@ zero_extendqisi2
	ldr	r3, .L16
	cmp	r2, #0
	it	eq
	moveq	r1, r3
.L13:
	bl	storage_int_backup
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
.L14:
	ldr	r1, .L16
	b	.L13
.L17:
	.align	2
.L16:
	.word	.LC8
	.size	int_backup_create, .-int_backup_create
	.section	.text.int_backup_exists,"ax",%progbits
	.align	1
	.global	int_backup_exists
	.syntax unified
	.thumb
	.thumb_func
	.type	int_backup_exists, %function
int_backup_exists:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r1, .L20
	ldrb	r2, [r1]	@ zero_extendqisi2
	ldr	r3, .L22
	cmp	r2, #0
	it	eq
	moveq	r1, r3
.L19:
	movs	r2, #0
	bl	storage_common_stat
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
.L20:
	ldr	r1, .L22
	b	.L19
.L23:
	.align	2
.L22:
	.word	.LC8
	.size	int_backup_exists, .-int_backup_exists
	.section	.text.int_backup_unpack,"ax",%progbits
	.align	1
	.global	int_backup_unpack
	.syntax unified
	.thumb
	.thumb_func
	.type	int_backup_unpack, %function
int_backup_unpack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r1, .L26
	ldrb	r2, [r1]	@ zero_extendqisi2
	ldr	r3, .L28
	cmp	r2, #0
	it	eq
	moveq	r1, r3
.L25:
	ldr	r2, .L28+4
	bl	storage_int_restore
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
.L26:
	ldr	r1, .L28
	b	.L25
.L29:
	.align	2
.L28:
	.word	.LC8
	.word	backup_name_converter
	.size	int_backup_unpack, .-int_backup_unpack
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	".bt.settings\000"
.LC1:
	.ascii	".bt.keys\000"
.LC2:
	.ascii	".desktop.settings\000"
.LC3:
	.ascii	".notification.settings\000"
.LC4:
	.ascii	".slideshow\000"
.LC5:
	.ascii	".dolphin.state\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC7:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
