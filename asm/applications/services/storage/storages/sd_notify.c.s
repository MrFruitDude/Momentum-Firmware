@ Main firmware build of applications/services/storage/storages/sd_notify.c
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
	.file	"sd_notify.c"
	.text
	.section	.text.sd_notify_wait,"ax",%progbits
	.align	1
	.global	sd_notify_wait
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_notify_wait, %function
sd_notify_wait:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L2
	b	notification_message
.L3:
	.align	2
.L2:
	.word	sd_sequence_wait
	.size	sd_notify_wait, .-sd_notify_wait
	.section	.text.sd_notify_wait_off,"ax",%progbits
	.align	1
	.global	sd_notify_wait_off
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_notify_wait_off, %function
sd_notify_wait_off:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L5
	b	notification_message
.L6:
	.align	2
.L5:
	.word	sd_sequence_wait_off
	.size	sd_notify_wait_off, .-sd_notify_wait_off
	.section	.text.sd_notify_success,"ax",%progbits
	.align	1
	.global	sd_notify_success
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_notify_success, %function
sd_notify_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L8
	b	notification_message
.L9:
	.align	2
.L8:
	.word	sd_sequence_success
	.size	sd_notify_success, .-sd_notify_success
	.section	.text.sd_notify_eject,"ax",%progbits
	.align	1
	.global	sd_notify_eject
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_notify_eject, %function
sd_notify_eject:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L11
	b	notification_message
.L12:
	.align	2
.L11:
	.word	sd_sequence_eject
	.size	sd_notify_eject, .-sd_notify_eject
	.section	.text.sd_notify_error,"ax",%progbits
	.align	1
	.global	sd_notify_error
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_notify_error, %function
sd_notify_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L14
	b	notification_message
.L15:
	.align	2
.L14:
	.word	sd_sequence_error
	.size	sd_notify_error, .-sd_notify_error
	.section	.rodata.sd_sequence_wait_off,"a"
	.align	2
	.type	sd_sequence_wait_off, %object
	.size	sd_sequence_wait_off, 12
sd_sequence_wait_off:
	.word	message_red_0
	.word	message_blue_0
	.word	0
	.section	.rodata.sd_sequence_wait,"a"
	.align	2
	.type	sd_sequence_wait, %object
	.size	sd_sequence_wait, 16
sd_sequence_wait:
	.word	message_red_255
	.word	message_blue_255
	.word	message_do_not_reset
	.word	0
	.section	.rodata.sd_sequence_eject,"a"
	.align	2
	.type	sd_sequence_eject, %object
	.size	sd_sequence_eject, 52
sd_sequence_eject:
	.word	message_blue_255
	.word	message_delay_50
	.word	message_blue_0
	.word	message_delay_50
	.word	message_blue_255
	.word	message_delay_50
	.word	message_blue_0
	.word	message_delay_50
	.word	message_blue_255
	.word	message_delay_50
	.word	message_blue_0
	.word	message_delay_50
	.word	0
	.section	.rodata.sd_sequence_error,"a"
	.align	2
	.type	sd_sequence_error, %object
	.size	sd_sequence_error, 52
sd_sequence_error:
	.word	message_red_255
	.word	message_delay_50
	.word	message_red_0
	.word	message_delay_50
	.word	message_red_255
	.word	message_delay_50
	.word	message_red_0
	.word	message_delay_50
	.word	message_red_255
	.word	message_delay_50
	.word	message_red_0
	.word	message_delay_50
	.word	0
	.section	.rodata.sd_sequence_success,"a"
	.align	2
	.type	sd_sequence_success, %object
	.size	sd_sequence_success, 52
sd_sequence_success:
	.word	message_green_255
	.word	message_delay_50
	.word	message_green_0
	.word	message_delay_50
	.word	message_green_255
	.word	message_delay_50
	.word	message_green_0
	.word	message_delay_50
	.word	message_green_255
	.word	message_delay_50
	.word	message_green_0
	.word	message_delay_50
	.word	0
