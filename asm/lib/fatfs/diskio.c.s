@ Main firmware build of lib/fatfs/diskio.c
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
	.file	"diskio.c"
	.text
	.section	.text.disk_status,"ax",%progbits
	.align	1
	.global	disk_status
	.syntax unified
	.thumb
	.thumb_func
	.type	disk_status, %function
disk_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	adds	r2, r3, r0
	add	r3, r3, r0, lsl #2
	ldrb	r0, [r2, #12]	@ zero_extendqisi2
	ldr	r3, [r3, #4]
	ldr	r3, [r3, #4]
	bx	r3
.L3:
	.align	2
.L2:
	.word	disk
	.size	disk_status, .-disk_status
	.section	.text.disk_initialize,"ax",%progbits
	.align	1
	.global	disk_initialize
	.syntax unified
	.thumb
	.thumb_func
	.type	disk_initialize, %function
disk_initialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L6
	ldrb	r2, [r3, r0]	@ zero_extendqisi2
	cbnz	r2, .L5
	movs	r2, #1
	strb	r2, [r3, r0]
	adds	r2, r3, r0
	add	r3, r3, r0, lsl #2
	ldrb	r0, [r2, #12]	@ zero_extendqisi2
	ldr	r3, [r3, #4]
	ldr	r3, [r3]
	bx	r3
.L5:
	movs	r0, #0
	bx	lr
.L7:
	.align	2
.L6:
	.word	disk
	.size	disk_initialize, .-disk_initialize
	.section	.text.disk_read,"ax",%progbits
	.align	1
	.global	disk_read
	.syntax unified
	.thumb
	.thumb_func
	.type	disk_read, %function
disk_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	ldr	r4, .L9
	adds	r5, r4, r0
	add	r4, r4, r0, lsl #2
	ldr	r0, [r4, #4]
	ldr	r4, [r0, #8]
	ldrb	r0, [r5, #12]	@ zero_extendqisi2
	mov	ip, r4
	pop	{r4, r5}
	bx	ip
.L10:
	.align	2
.L9:
	.word	disk
	.size	disk_read, .-disk_read
	.section	.text.disk_write,"ax",%progbits
	.align	1
	.global	disk_write
	.syntax unified
	.thumb
	.thumb_func
	.type	disk_write, %function
disk_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	ldr	r4, .L12
	adds	r5, r4, r0
	add	r4, r4, r0, lsl #2
	ldr	r0, [r4, #4]
	ldr	r4, [r0, #12]
	ldrb	r0, [r5, #12]	@ zero_extendqisi2
	mov	ip, r4
	pop	{r4, r5}
	bx	ip
.L13:
	.align	2
.L12:
	.word	disk
	.size	disk_write, .-disk_write
	.section	.text.disk_ioctl,"ax",%progbits
	.align	1
	.global	disk_ioctl
	.syntax unified
	.thumb
	.thumb_func
	.type	disk_ioctl, %function
disk_ioctl:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L15
	push	{r4}
	adds	r4, r3, r0
	add	r3, r3, r0, lsl #2
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	ldr	r3, [r3, #4]
	ldr	r4, [sp], #4
	ldr	r3, [r3, #16]
	bx	r3
.L16:
	.align	2
.L15:
	.word	disk
	.size	disk_ioctl, .-disk_ioctl
	.section	.text.get_fattime,"ax",%progbits
	.align	1
	.weak	get_fattime
	.syntax unified
	.thumb
	.thumb_func
	.type	get_fattime, %function
get_fattime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	get_fattime, .-get_fattime
