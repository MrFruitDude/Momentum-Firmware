@ Main firmware build of targets/f7/fatfs/user_diskio.c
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
	.file	"user_diskio.c"
	.text
	.section	.text.driver_initialize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	driver_initialize, %function
driver_initialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	driver_initialize, .-driver_initialize
	.section	.text.driver_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	driver_write, %function
driver_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	bl	furi_hal_sd_write_blocks
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	driver_write, .-driver_write
	.section	.text.driver_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	driver_read, %function
driver_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	bl	furi_hal_sd_read_blocks
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	driver_read, .-driver_read
	.section	.text.driver_status,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	driver_status, %function
driver_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_sd_get_card_state
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	driver_status, .-driver_status
	.section	.text.driver_ioctl,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	driver_ioctl, %function
driver_ioctl:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #40
	mov	r6, r1
	mov	r5, r2
	bl	driver_status
	ands	r4, r0, #1
	bne	.L12
	cmp	r6, #3
	bhi	.L13
	tbb	[pc, r6]
.L8:
	.byte	(.L6-.L8)/2
	.byte	(.L10-.L8)/2
	.byte	(.L9-.L8)/2
	.byte	(.L7-.L8)/2
	.p2align 1
.L10:
	mov	r0, sp
	bl	furi_hal_sd_info
	ldr	r3, [sp, #12]
.L15:
	str	r3, [r5]
	b	.L6
.L9:
	mov	r0, sp
	bl	furi_hal_sd_info
	ldr	r3, [sp, #16]
	strh	r3, [r5]	@ movhi
.L6:
	mov	r0, r4
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L7:
	mov	r0, sp
	bl	furi_hal_sd_info
	ldr	r3, [sp, #16]
	b	.L15
.L12:
	movs	r4, #3
	b	.L6
.L13:
	movs	r4, #4
	b	.L6
	.size	driver_ioctl, .-driver_ioctl
	.global	sd_fatfs_driver
	.section	.rodata.sd_fatfs_driver,"a"
	.align	2
	.type	sd_fatfs_driver, %object
	.size	sd_fatfs_driver, 20
sd_fatfs_driver:
	.word	driver_initialize
	.word	driver_status
	.word	driver_read
	.word	driver_write
	.word	driver_ioctl
@ The same code is also used as:
	.global	folded_targets_f7_fatfs_user_diskio_c_driver_initialize
	.thumb_set	folded_targets_f7_fatfs_user_diskio_c_driver_initialize, driver_initialize
	.global	furi_hal_nfc_felica_listener_idle
	.thumb_set	furi_hal_nfc_felica_listener_idle, driver_initialize
	.global	furi_hal_nfc_felica_listener_sleep
	.thumb_set	furi_hal_nfc_felica_listener_sleep, driver_initialize
	.global	furi_hal_nfc_iso15693_listener_sleep
	.thumb_set	furi_hal_nfc_iso15693_listener_sleep, driver_initialize
