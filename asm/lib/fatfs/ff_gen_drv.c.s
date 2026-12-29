@ Main firmware build of lib/fatfs/ff_gen_drv.c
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
	.file	"ff_gen_drv.c"
	.text
	.section	.text.FATFS_LinkDriverEx,"ax",%progbits
	.align	1
	.global	FATFS_LinkDriverEx
	.syntax unified
	.thumb
	.thumb_func
	.type	FATFS_LinkDriverEx, %function
FATFS_LinkDriverEx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, .L4
	ldrb	r4, [r3, #14]	@ zero_extendqisi2
	cmp	r4, #1
	bhi	.L3
	ldrb	r5, [r3, #14]	@ zero_extendqisi2
	uxtb	r5, r5
	movs	r4, #0
	strb	r4, [r3, r5]
	ldrb	r5, [r3, #14]	@ zero_extendqisi2
	add	r5, r3, r5, lsl #2
	str	r0, [r5, #4]
	ldrb	r0, [r3, #14]	@ zero_extendqisi2
	add	r0, r0, r3
	strb	r2, [r0, #12]
	ldrb	r2, [r3, #14]	@ zero_extendqisi2
	adds	r0, r2, #1
	uxtb	r0, r0
	strb	r0, [r3, #14]
	movs	r3, #58
	adds	r2, r2, #48
	strb	r3, [r1, #1]
	movs	r3, #47
	strb	r2, [r1]
	strb	r3, [r1, #2]
	strb	r4, [r1, #3]
	mov	r0, r4
.L2:
	pop	{r4, r5, pc}
.L3:
	movs	r0, #1
	b	.L2
.L5:
	.align	2
.L4:
	.word	disk
	.size	FATFS_LinkDriverEx, .-FATFS_LinkDriverEx
	.section	.text.FATFS_LinkDriver,"ax",%progbits
	.align	1
	.global	FATFS_LinkDriver
	.syntax unified
	.thumb
	.thumb_func
	.type	FATFS_LinkDriver, %function
FATFS_LinkDriver:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	FATFS_LinkDriverEx
	.size	FATFS_LinkDriver, .-FATFS_LinkDriver
	.section	.text.FATFS_UnLinkDriverEx,"ax",%progbits
	.align	1
	.global	FATFS_UnLinkDriverEx
	.syntax unified
	.thumb
	.thumb_func
	.type	FATFS_UnLinkDriverEx, %function
FATFS_UnLinkDriverEx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L11
	ldrb	r3, [r2, #14]	@ zero_extendqisi2
	cbz	r3, .L10
	ldrb	r3, [r0]	@ zero_extendqisi2
	subs	r3, r3, #48
	uxtb	r3, r3
	add	r1, r2, r3, lsl #2
	ldr	r0, [r1, #4]
	cbz	r0, .L10
	add	r3, r3, r2
	movs	r0, #0
	strb	r0, [r3, #12]
	ldrb	r3, [r2, #14]	@ zero_extendqisi2
	str	r0, [r1, #4]
	subs	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r2, #14]
	bx	lr
.L10:
	movs	r0, #1
	bx	lr
.L12:
	.align	2
.L11:
	.word	disk
	.size	FATFS_UnLinkDriverEx, .-FATFS_UnLinkDriverEx
	.section	.text.FATFS_UnLinkDriver,"ax",%progbits
	.align	1
	.global	FATFS_UnLinkDriver
	.syntax unified
	.thumb
	.thumb_func
	.type	FATFS_UnLinkDriver, %function
FATFS_UnLinkDriver:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	FATFS_UnLinkDriverEx
	.size	FATFS_UnLinkDriver, .-FATFS_UnLinkDriver
	.section	.text.FATFS_GetAttachedDriversNbr,"ax",%progbits
	.align	1
	.global	FATFS_GetAttachedDriversNbr
	.syntax unified
	.thumb
	.thumb_func
	.type	FATFS_GetAttachedDriversNbr, %function
FATFS_GetAttachedDriversNbr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L15
	ldrb	r0, [r3, #14]	@ zero_extendqisi2
	bx	lr
.L16:
	.align	2
.L15:
	.word	disk
	.size	FATFS_GetAttachedDriversNbr, .-FATFS_GetAttachedDriversNbr
	.global	disk
	.section	.bss.disk,"aw",%nobits
	.align	2
	.type	disk, %object
	.size	disk, 16
disk:
	.space	16
