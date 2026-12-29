@ Main firmware build of targets/f7/ble_glue/ble_event_thread.c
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
	.file	"ble_event_thread.c"
	.text
	.section	.text.ble_event_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_thread, %function
ble_event_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
.L4:
	movs	r1, #0
	mov	r2, #-1
	movs	r0, #7
	bl	furi_thread_flags_wait
	lsls	r1, r0, #31
	mov	r4, r0
	bpl	.L2
	bl	shci_user_evt_proc
.L2:
	lsls	r2, r4, #30
	bpl	.L3
	bl	hci_user_evt_proc
.L3:
	lsls	r3, r4, #29
	bpl	.L4
	movs	r0, #0
	pop	{r4, pc}
	.size	ble_event_thread, .-ble_event_thread
	.section	.text.shci_notify_asynch_evt,"ax",%progbits
	.align	1
	.global	shci_notify_asynch_evt
	.syntax unified
	.thumb
	.thumb_func
	.type	shci_notify_asynch_evt, %function
shci_notify_asynch_evt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L15
	ldr	r0, [r3]
	cbz	r0, .L13
	bl	furi_thread_get_id
	pop	{r3, lr}
	movs	r1, #1
	b	furi_thread_flags_set
.L13:
	pop	{r3, pc}
.L16:
	.align	2
.L15:
	.word	event_thread
	.size	shci_notify_asynch_evt, .-shci_notify_asynch_evt
	.section	.text.hci_notify_asynch_evt,"ax",%progbits
	.align	1
	.global	hci_notify_asynch_evt
	.syntax unified
	.thumb
	.thumb_func
	.type	hci_notify_asynch_evt, %function
hci_notify_asynch_evt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L19
	ldr	r0, [r3]
	cbz	r0, .L17
	bl	furi_thread_get_id
	pop	{r3, lr}
	movs	r1, #2
	b	furi_thread_flags_set
.L17:
	pop	{r3, pc}
.L20:
	.align	2
.L19:
	.word	event_thread
	.size	hci_notify_asynch_evt, .-hci_notify_asynch_evt
	.section	.text.ble_event_thread_stop,"ax",%progbits
	.align	1
	.global	ble_event_thread_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_thread_stop, %function
ble_event_thread_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L27
	ldr	r0, [r4]
	cbz	r0, .L21
	bl	furi_thread_get_id
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima109:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	movs	r1, #4
	bl	furi_thread_flags_set
	ldr	r0, [r4]
	bl	furi_thread_join
	ldr	r0, [r4]
	bl	furi_thread_free
	movs	r3, #0
	str	r3, [r4]
.L21:
	pop	{r4, pc}
.L28:
	.align	2
.L27:
	.word	event_thread
	.size	ble_event_thread_stop, .-ble_event_thread_stop
	.section	.rodata.ble_event_thread_start.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"BleEventWorker\000"
	.section	.text.ble_event_thread_start,"ax",%progbits
	.align	1
	.global	ble_event_thread_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ble_event_thread_start, %function
ble_event_thread_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L31
	ldr	r3, [r4]
	cbz	r3, .L30
	mov	ip, #2
	.syntax unified
	sukima145:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldr	r2, .L31+4
	ldr	r0, .L31+8
	mov	r1, #1280
	bl	furi_thread_alloc_ex
	movs	r1, #17
	str	r0, [r4]
	bl	furi_thread_set_priority
	ldr	r0, [r4]
	pop	{r4, lr}
	b	furi_thread_start
.L32:
	.align	2
.L31:
	.word	event_thread
	.word	ble_event_thread
	.word	.LC0
	.size	ble_event_thread_start, .-ble_event_thread_start
	.section	.bss.event_thread,"aw",%nobits
	.align	2
	.type	event_thread, %object
	.size	event_thread, 4
event_thread:
	.space	4
