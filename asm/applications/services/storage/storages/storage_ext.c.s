@ Main firmware build of applications/services/storage/storages/storage_ext.c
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
	.file	"storage_ext.c"
	.text
	.section	.text.storage_ext_parse_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_parse_error, %function
storage_ext_parse_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #19
	itte	ls
	ldrls	r3, .L4
	ldrbls	r0, [r3, r0]	@ zero_extendqisi2
	movhi	r0, #7
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.27
	.size	storage_ext_parse_error, .-storage_ext_parse_error
	.section	.text.mnt_driver_initialize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mnt_driver_initialize, %function
mnt_driver_initialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	mnt_driver_initialize, .-mnt_driver_initialize
	.section	.text.mnt_driver_status,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mnt_driver_status, %function
mnt_driver_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L8
	ldr	r0, [r3]
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
.L9:
	.align	2
.L8:
	.word	mnt_image
	.size	mnt_driver_status, .-mnt_driver_status
	.section	.text.storage_ext_common_fs_info,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_common_fs_info, %function
storage_ext_common_fs_info:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r3
	ldr	r3, [r0, #8]
	mov	r6, r2
	ldr	r0, [r3, #4]
	add	r2, sp, #4
	mov	r1, sp
	bl	f_getfree
	cbnz	r0, .L12
	ldr	r3, [sp, #4]
	ldr	r2, [sp]
	ldrh	r4, [r3, #10]
	cbz	r6, .L13
	ldr	r1, [r3, #28]
	subs	r1, r1, #2
	muls	r1, r4, r1
	lsrs	r3, r1, #23
	lsls	r1, r1, #9
	strd	r1, r3, [r6]
.L13:
	cbz	r5, .L12
	muls	r2, r4, r2
	lsrs	r3, r2, #23
	lsls	r2, r2, #9
	strd	r2, r3, [r5]
.L12:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	storage_ext_parse_error
	.size	storage_ext_common_fs_info, .-storage_ext_common_fs_info
	.section	.text.storage_ext_common_equivalent_path,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_common_equivalent_path, %function
storage_ext_common_equivalent_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	strcasecmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	storage_ext_common_equivalent_path, .-storage_ext_common_equivalent_path
	.section	.text.storage_ext_dir_rewind,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_dir_rewind, %function
storage_ext_dir_rewind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	movs	r1, #0
	bl	f_readdir
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, pc}
	.size	storage_ext_dir_rewind, .-storage_ext_dir_rewind
	.section	.text.storage_ext_dir_close,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_dir_close, %function
storage_ext_dir_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	mov	r5, r0
	bl	f_closedir
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	mov	r0, r5
	bl	free
	ldrb	r0, [r4, #5]	@ zero_extendqisi2
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, pc}
	.size	storage_ext_dir_close, .-storage_ext_dir_close
	.section	.text.storage_ext_file_eof,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_eof, %function
storage_ext_file_eof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	ldrd	r1, r3, [r0, #16]
	ldrd	r5, r2, [r0, #56]
	cmp	r2, r3
	it	eq
	cmpeq	r5, r1
	mov	r3, #0
	strb	r3, [r4, #5]
	str	r3, [r4, #8]
	ite	eq
	moveq	r0, #1
	movne	r0, r3
	pop	{r3, r4, r5, pc}
	.size	storage_ext_file_eof, .-storage_ext_file_eof
	.section	.text.storage_ext_file_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_size, %function
storage_ext_file_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	movs	r3, #0
	ldrd	r0, [r0, #16]
	strb	r3, [r4, #5]
	pop	{r4, pc}
	.size	storage_ext_file_size, .-storage_ext_file_size
	.section	.text.mnt_driver_ioctl,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mnt_driver_ioctl, %function
mnt_driver_ioctl:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r2
	ldr	r2, .L36
	mov	r3, r1
	ldr	r1, [r2]
	cbz	r1, .L33
	cmp	r3, #3
	bhi	.L34
	tbb	[pc, r3]
.L29:
	.byte	(.L32-.L29)/2
	.byte	(.L31-.L29)/2
	.byte	(.L30-.L29)/2
	.byte	(.L28-.L29)/2
	.p2align 1
.L31:
	ldr	r3, .L36+4
	ldr	r0, [r3]
	bl	storage_ext_file_size
	lsrs	r0, r0, #9
	orr	r0, r0, r1, lsl #23
	str	r0, [r4]
.L32:
	movs	r0, #0
.L27:
	pop	{r4, pc}
.L30:
	mov	r3, #512
	strh	r3, [r4]	@ movhi
	b	.L32
.L28:
	mov	r3, #512
	str	r3, [r4]
	b	.L32
.L33:
	movs	r0, #3
	b	.L27
.L34:
	movs	r0, #4
	b	.L27
.L37:
	.align	2
.L36:
	.word	mnt_image
	.word	mnt_image_storage
	.size	mnt_driver_ioctl, .-mnt_driver_ioctl
	.section	.text.storage_ext_file_tell,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_tell, %function
storage_ext_file_tell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	movs	r3, #0
	ldrd	r0, [r0, #56]
	strb	r3, [r4, #5]
	pop	{r4, pc}
	.size	storage_ext_file_tell, .-storage_ext_file_tell
	.section	.text.storage_ext_dir_seek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_dir_seek, %function
storage_ext_dir_seek:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r2
	mov	r4, r1
	sub	sp, sp, #20
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	ldr	r3, [r5]
	str	r3, [sp, #4]
	ldr	r3, [r5, #4]
	str	r3, [sp, #8]
	add	r1, sp, #4
	ldr	r3, [r5, #8]
	str	r3, [sp, #12]
	bl	f_seekdir
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	storage_ext_dir_seek, .-storage_ext_dir_seek
	.section	.text.storage_ext_dir_tell,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_dir_tell, %function
storage_ext_dir_tell:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r1
	sub	sp, sp, #20
	mov	r1, r0
	mov	r0, r5
	mov	r4, r2
	bl	storage_get_storage_file_data
	add	r1, sp, #4
	bl	f_telldir
	str	r0, [r5, #8]
	bl	storage_ext_parse_error
	ldr	r3, [sp, #4]
	strb	r0, [r5, #5]
	str	r3, [r4]
	ldr	r3, [sp, #8]
	str	r3, [r4, #4]
	clz	r0, r0
	ldr	r3, [sp, #12]
	str	r3, [r4, #8]
	lsrs	r0, r0, #5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	storage_ext_dir_tell, .-storage_ext_dir_tell
	.section	.rodata.storage_ext_dir_read.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s\000"
	.section	.text.storage_ext_dir_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_dir_read, %function
storage_ext_dir_read:
	@ args = 4, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	sub	sp, sp, #288
	mov	r1, r0
	mov	r0, r4
	mov	r6, r3
	mov	r5, r2
	bl	storage_get_storage_file_data
	mov	r1, sp
	bl	f_readdir
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	ldrh	r2, [sp, #8]
	ldrh	r3, [sp, #10]
	strb	r0, [r4, #5]
	orr	r3, r3, r2, lsl #16
	str	r3, [r4, #20]
	cbz	r5, .L43
	ldrd	r2, [sp]
	strd	r2, [r5, #8]
	movs	r3, #0
	strb	r3, [r5]
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	lsls	r3, r3, #27
	itt	mi
	movmi	r3, #1
	strbmi	r3, [r5]
.L43:
	cbz	r6, .L45
	ldr	r2, .L53
	ldrh	r1, [sp, #304]
	add	r3, sp, #26
	mov	r0, r6
	bl	snprintf
.L45:
	ldrb	r3, [sp, #26]	@ zero_extendqisi2
	cbnz	r3, .L46
	movs	r3, #3
	strb	r3, [r4, #5]
.L46:
	ldrb	r0, [r4, #5]	@ zero_extendqisi2
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, pc}
.L54:
	.align	2
.L53:
	.word	.LC0
	.size	storage_ext_dir_read, .-storage_ext_dir_read
	.section	.text.storage_ext_file_expand,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_expand, %function
storage_ext_file_expand:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	mov	r5, r3
	mov	r6, r2
	bl	storage_get_storage_file_data
	movs	r3, #1
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r5
	bl	f_expand
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_ext_file_expand, .-storage_ext_file_expand
	.section	.text.storage_ext_file_sync,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_sync, %function
storage_ext_file_sync:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	bl	f_sync
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, pc}
	.size	storage_ext_file_sync, .-storage_ext_file_sync
	.section	.text.storage_ext_file_truncate,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_truncate, %function
storage_ext_file_truncate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	bl	f_truncate
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, pc}
	.size	storage_ext_file_truncate, .-storage_ext_file_truncate
	.section	.text.storage_ext_file_seek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_seek, %function
storage_ext_file_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r3
	mov	r1, r0
	mov	r0, r4
	mov	r5, r2
	bl	storage_get_storage_file_data
	cbz	r6, .L59
	mov	r2, r5
	movs	r3, #0
.L61:
	bl	f_lseek
	str	r0, [r4, #8]
	uxtb	r0, r0
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, r5, r6, pc}
.L59:
	ldrd	r1, r3, [r0, #56]
	adds	r2, r1, r5
	adc	r3, r3, #0
	b	.L61
	.size	storage_ext_file_seek, .-storage_ext_file_seek
	.section	.text.storage_ext_file_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_write, %function
storage_ext_file_write:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r2
	mov	r6, r3
	mov	r1, r0
	movs	r3, #0
	mov	r0, r4
	strh	r3, [sp, #6]	@ movhi
	bl	storage_get_storage_file_data
	add	r3, sp, #6
	mov	r2, r6
	mov	r1, r5
	bl	f_write
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	ldrh	r0, [sp, #6]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_ext_file_write, .-storage_ext_file_write
	.section	.text.storage_ext_file_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_read, %function
storage_ext_file_read:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, r4
	mov	r5, r2
	mov	r6, r3
	bl	storage_get_storage_file_data
	movs	r3, #0
	strh	r3, [sp, #6]	@ movhi
	mov	r2, r6
	add	r3, sp, #6
	mov	r1, r5
	bl	f_read
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	ldrh	r0, [sp, #6]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	storage_ext_file_read, .-storage_ext_file_read
	.section	.text.storage_ext_file_close,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_close, %function
storage_ext_file_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r1, r0
	mov	r0, r4
	bl	storage_get_storage_file_data
	mov	r6, r0
	bl	f_close
	str	r0, [r4, #8]
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	mov	r0, r6
	bl	free
	mov	r0, r4
	mov	r2, r5
	movs	r1, #0
	bl	storage_set_storage_file_data
	ldrb	r0, [r4, #5]	@ zero_extendqisi2
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, r5, r6, pc}
	.size	storage_ext_file_close, .-storage_ext_file_close
	.section	.text.mnt_driver_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mnt_driver_write, %function
mnt_driver_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, .L68
	ldr	r6, .L68+4
	mov	r5, r1
	mov	r4, r3
	ldr	r1, [r7]
	ldr	r0, [r6]
	movs	r3, #1
	lsls	r2, r2, #9
	bl	storage_ext_file_seek
	cbz	r0, .L67
	lsls	r4, r4, #9
	ldr	r1, [r7]
	ldr	r0, [r6]
	and	r3, r4, #65024
	mov	r2, r5
	bl	storage_ext_file_write
	subs	r0, r0, r4
	it	ne
	movne	r0, #1
.L66:
	pop	{r3, r4, r5, r6, r7, pc}
.L67:
	movs	r0, #1
	b	.L66
.L69:
	.align	2
.L68:
	.word	mnt_image
	.word	mnt_image_storage
	.size	mnt_driver_write, .-mnt_driver_write
	.section	.text.mnt_driver_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mnt_driver_read, %function
mnt_driver_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, .L73
	ldr	r6, .L73+4
	mov	r5, r1
	mov	r4, r3
	ldr	r1, [r7]
	ldr	r0, [r6]
	movs	r3, #1
	lsls	r2, r2, #9
	bl	storage_ext_file_seek
	cbz	r0, .L72
	lsls	r4, r4, #9
	ldr	r1, [r7]
	ldr	r0, [r6]
	and	r3, r4, #65024
	mov	r2, r5
	bl	storage_ext_file_read
	subs	r0, r0, r4
	it	ne
	movne	r0, #1
.L71:
	pop	{r3, r4, r5, r6, r7, pc}
.L72:
	movs	r0, #1
	b	.L71
.L74:
	.align	2
.L73:
	.word	mnt_image
	.word	mnt_image_storage
	.size	mnt_driver_read, .-mnt_driver_read
	.section	.text.storage_ext_drive_path.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_drive_path.isra.0, %function
storage_ext_drive_path.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r0, r1
	mov	r5, r1
	bl	strlen
	mov	r6, r0
	adds	r0, r0, #3
	bl	malloc
	ldr	r3, [r7, #4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r0]
	movs	r3, #58
	mov	r4, r0
	strb	r3, [r0, #1]
	adds	r2, r6, #1
	mov	r1, r5
	adds	r0, r0, #2
	bl	strlcpy
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
	.size	storage_ext_drive_path.isra.0, .-storage_ext_drive_path.isra.0
	.section	.text.storage_ext_file_open,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_file_open, %function
storage_ext_file_open:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	ldrb	r0, [sp, #32]	@ zero_extendqisi2
	and	r4, r3, #1
	lsls	r3, r3, #30
	it	mi
	orrmi	r4, r4, #2
	lsls	r7, r0, #30
	mov	r5, r1
	it	mi
	orrmi	r4, r4, #16
	lsls	r1, r0, #29
	mov	r9, r2
	it	mi
	orrmi	r4, r4, #48
	lsls	r2, r0, #28
	it	mi
	orrmi	r4, r4, #4
	lsls	r3, r0, #27
	mov	r0, #600
	it	mi
	orrmi	r4, r4, #8
	bl	malloc
	mov	r2, r6
	mov	r1, r0
	mov	r7, r0
	mov	r0, r5
	bl	storage_set_storage_file_data
	ldr	r0, [r5, #12]
	cbnz	r0, .L82
.L84:
	mov	r8, #0
.L83:
	mov	r1, r9
	ldr	r0, [r6, #8]
	bl	storage_ext_drive_path.isra.0
	mov	r3, r8
	mov	r1, r0
	mov	r6, r0
	mov	r2, r4
	mov	r0, r7
	bl	f_open_near
	str	r0, [r5, #8]
	mov	r0, r6
	bl	free
	ldrb	r0, [r5, #8]	@ zero_extendqisi2
	bl	storage_ext_parse_error
	strb	r0, [r5, #5]
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L82:
	cmp	r4, #1
	bne	.L84
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L84
	mov	r1, r6
	bl	storage_has_file
	cmp	r0, #0
	beq	.L84
	ldr	r0, [r5, #12]
	mov	r1, r6
	bl	storage_get_storage_file_data
	mov	r8, r0
	b	.L83
	.size	storage_ext_file_open, .-storage_ext_file_open
	.section	.text.storage_ext_dir_open,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_dir_open, %function
storage_ext_dir_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	movs	r0, #96
	mov	r4, r1
	mov	r7, r2
	bl	malloc
	mov	r2, r5
	mov	r6, r0
	mov	r1, r0
	mov	r0, r4
	bl	storage_set_storage_file_data
	mov	r1, r7
	ldr	r0, [r5, #8]
	bl	storage_ext_drive_path.isra.0
	mov	r1, r0
	mov	r5, r0
	mov	r0, r6
	bl	f_opendir
	str	r0, [r4, #8]
	mov	r0, r5
	bl	free
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	bl	storage_ext_parse_error
	strb	r0, [r4, #5]
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, r4, r5, r6, r7, pc}
	.size	storage_ext_dir_open, .-storage_ext_dir_open
	.section	.text.storage_ext_common_stat,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_common_stat, %function
storage_ext_common_stat:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r0, [r0, #8]
	sub	sp, sp, #288
	mov	r4, r2
	bl	storage_ext_drive_path.isra.0
	mov	r1, sp
	mov	r6, r0
	bl	f_stat
	mov	r5, r0
	mov	r0, r6
	bl	free
	cbz	r4, .L106
	ldrd	r2, [sp]
	strd	r2, [r4, #8]
	movs	r3, #0
	strb	r3, [r4]
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	lsls	r3, r3, #27
	itt	mi
	movmi	r3, #1
	strbmi	r3, [r4]
.L106:
	mov	r0, r5
	add	sp, sp, #288
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	storage_ext_parse_error
	.size	storage_ext_common_stat, .-storage_ext_common_stat
	.section	.text.storage_ext_common_mkdir,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_common_mkdir, %function
storage_ext_common_mkdir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r0, [r0, #8]
	bl	storage_ext_drive_path.isra.0
	mov	r5, r0
	bl	f_mkdir
	mov	r4, r0
	mov	r0, r5
	bl	free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	storage_ext_parse_error
	.size	storage_ext_common_mkdir, .-storage_ext_common_mkdir
	.section	.text.storage_ext_common_remove,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_common_remove, %function
storage_ext_common_remove:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r0, [r0, #8]
	bl	storage_ext_drive_path.isra.0
	mov	r5, r0
	bl	f_unlink
	mov	r4, r0
	mov	r0, r5
	bl	free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	storage_ext_parse_error
	.size	storage_ext_common_remove, .-storage_ext_common_remove
	.section	.text.storage_ext_common_rename,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_common_rename, %function
storage_ext_common_rename:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	mov	r6, r2
	bl	storage_ext_drive_path.isra.0
	mov	r1, r6
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	storage_ext_drive_path.isra.0
	mov	r1, r0
	mov	r4, r0
	mov	r0, r5
	bl	f_rename
	mov	r6, r0
	mov	r0, r5
	bl	free
	mov	r0, r4
	bl	free
	mov	r0, r6
	pop	{r4, r5, r6, lr}
	b	storage_ext_parse_error
	.size	storage_ext_common_rename, .-storage_ext_common_rename
	.section	.text.sd_unmount_card,"ax",%progbits
	.align	1
	.global	sd_unmount_card
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_unmount_card, %function
sd_unmount_card:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #1
	ldr	r3, [r0, #8]
	strb	r2, [r0, #12]
	movs	r2, #0
	ldr	r1, [r3, #4]
	mov	r0, r2
	bl	f_mount
	movs	r0, #7
	pop	{r3, pc}
	.size	sd_unmount_card, .-sd_unmount_card
	.section	.rodata.sd_mount_card.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"notification\000"
.LC2:
	.ascii	"init cycle %d, error: %s\000"
.LC3:
	.ascii	"StorageExt\000"
.LC4:
	.ascii	"sd init error: %s\000"
.LC5:
	.ascii	"card mounted\000"
.LC6:
	.ascii	"deleting internal storage directory\000"
.LC7:
	.ascii	".int\000"
.LC8:
	.ascii	"/%s\000"
.LC9:
	.ascii	"%s/%s\000"
	.section	.text.sd_mount_card,"ax",%progbits
	.align	1
	.global	sd_mount_card
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_mount_card, %function
sd_mount_card:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r5, r0
	mov	r4, r1
	bl	furi_hal_sd_max_mount_retry_count
	ldr	r7, .L190
	ldr	r8, [r5, #8]
	ldr	r9, .L190+32
	ldr	r10, .L190+8
	mov	r6, r0
.L116:
	uxtb	fp, r6
	cbz	r6, .L121
	bl	furi_hal_sd_is_present
	cbz	r0, .L121
	cbz	r4, .L122
	mov	r0, r7
	bl	furi_record_open
	bl	sd_notify_wait
	mov	r0, r7
	bl	furi_record_close
.L122:
	tst	fp, #1
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bl	furi_hal_sd_init
	uxtb	r0, r0
	cbnz	r0, .L125
	ldrd	r0, r1, [r8]
	movs	r2, #1
	bl	f_mount
	cbz	r0, .L126
	cmp	r0, #13
	bne	.L127
.L126:
	ldr	r0, [r8, #4]
	add	r2, sp, #8
	add	r1, sp, #12
	bl	f_getfree
	cbz	r0, .L128
	cmp	r0, #13
	bne	.L129
	movs	r0, #3
.L128:
	strb	r0, [r5, #12]
	cbz	r4, .L121
	ldr	r0, .L190
	bl	furi_record_open
	bl	sd_notify_wait_off
	ldr	r0, .L190
	bl	furi_record_close
.L121:
	mov	r0, r5
	bl	storage_data_timestamp
	ldrb	r8, [r5, #12]	@ zero_extendqisi2
	cmp	r8, #0
	beq	.L131
	mov	r0, r5
	bl	storage_data_status_text
	ldr	r2, .L190+4
	ldr	r1, .L190+8
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
.L185:
	cmp	r4, #0
	bne	.L183
	mov	r8, #7
.L133:
	mov	r0, r8
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L125:
	movs	r3, #5
	strb	r3, [r5, #12]
	cbz	r4, .L120
	mov	r0, r7
	bl	furi_record_open
	bl	sd_notify_wait_off
	mov	r0, r7
	b	.L181
.L129:
	movs	r3, #4
.L189:
	strb	r3, [r5, #12]
	cbz	r4, .L120
	ldr	r0, .L190
	bl	furi_record_open
	bl	sd_notify_wait_off
	ldr	r0, .L190
.L181:
	bl	furi_record_close
.L120:
	mov	r0, #1000
	bl	furi_delay_ms
	mov	r0, r5
	bl	storage_data_status_text
	mov	r3, r6
	str	r0, [sp]
	mov	r2, r9
	mov	r1, r10
	movs	r0, #2
	bl	furi_log_print_format
	subs	r6, r6, #1
	b	.L116
.L127:
	movs	r3, #2
	b	.L189
.L131:
	movs	r0, #4
	ldr	r2, .L190+12
	ldr	r1, .L190+8
	bl	furi_log_print_format
	movs	r0, #2
	bl	furi_hal_rtc_is_flag_set
	cbnz	r0, .L135
.L187:
	cmp	r4, #0
	beq	.L133
	ldr	r0, .L190
	bl	furi_record_open
	bl	sd_notify_success
.L149:
	ldr	r0, .L190
	bl	furi_record_close
	b	.L133
.L135:
	ldr	r2, .L190+16
	ldr	r1, .L190+8
	movs	r0, #4
	bl	furi_log_print_format
	movs	r0, #96
	bl	malloc
	mov	r7, r0
	mov	r0, #288
	bl	malloc
	mov	r6, r0
	ldr	r0, .L190+20
	bl	furi_string_alloc_set_str
	mov	r5, r0
.L145:
	add	r10, r6, #26
.L143:
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	f_opendir
	mov	r9, r0
	cbnz	r0, .L138
.L144:
	mov	r1, r6
	mov	r0, r7
	bl	f_readdir
	cbz	r0, .L139
.L141:
	mov	r0, r7
	bl	f_closedir
	mov	r9, r0
	cbz	r0, .L180
.L138:
	mov	r0, r7
	bl	free
	mov	r0, r6
	bl	free
	mov	r0, r5
	bl	furi_string_free
	cmp	r9, #0
	beq	.L187
	b	.L185
.L139:
	ldrb	r3, [r6, #26]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L141
	ldrb	r3, [r6, #12]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bpl	.L142
	ldr	r1, .L190+24
	mov	r2, r10
	mov	r0, r5
	bl	furi_string_cat_printf
	mov	r0, r7
	bl	f_closedir
	mov	r9, r0
	cmp	r0, #0
	beq	.L143
	b	.L138
.L142:
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r10
	mov	r1, r0
	ldr	r0, .L190+28
	bl	furi_string_alloc_printf
	mov	r9, r0
	bl	furi_string_get_cstr
	bl	f_unlink
	mov	fp, r0
	mov	r0, r9
	bl	furi_string_free
	cmp	fp, #0
	beq	.L144
	b	.L141
.L180:
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	f_unlink
	mov	r9, r0
	cmp	r0, #0
	bne	.L138
	ldr	r1, .L190+20
	mov	r0, r5
	bl	furi_string_equal_str
	mov	r2, r0
	cmp	r0, #0
	bne	.L138
	movs	r1, #47
	mov	r0, r5
	bl	furi_string_search_rchar
	mov	r1, r0
	mov	r0, r5
	bl	furi_string_left
	b	.L145
.L183:
	ldr	r0, .L190
	bl	furi_record_open
	bl	sd_notify_error
	mov	r8, #7
	b	.L149
.L191:
	.align	2
.L190:
	.word	.LC1
	.word	.LC4
	.word	.LC3
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC2
	.size	sd_mount_card, .-sd_mount_card
	.section	.rodata.storage_ext_tick_internal.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"card detected\000"
.LC11:
	.ascii	"card removed while mounting\000"
.LC12:
	.ascii	"card removed\000"
	.section	.text.storage_ext_tick_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_tick_internal, %function
storage_ext_tick_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, [r0, #8]
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	mov	r4, r0
	mov	r5, r1
	cbz	r3, .L193
	bl	furi_hal_sd_is_present
	cbz	r0, .L192
	ldr	r2, .L200
	ldr	r1, .L200+4
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #0
	strb	r3, [r6, #8]
	mov	r1, r5
	mov	r0, r4
	bl	sd_mount_card
	bl	furi_hal_sd_is_present
	cbnz	r0, .L192
	ldr	r2, .L200+8
	ldr	r1, .L200+4
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r4
	bl	sd_unmount_card
	movs	r3, #1
	strb	r3, [r6, #8]
.L192:
	pop	{r4, r5, r6, pc}
.L193:
	bl	furi_hal_sd_is_present
	cmp	r0, #0
	bne	.L192
	movs	r0, #4
	ldr	r2, .L200+12
	ldr	r1, .L200+4
	bl	furi_log_print_format
	movs	r3, #1
	strb	r3, [r6, #8]
	mov	r0, r4
	bl	sd_unmount_card
	cmp	r5, #0
	beq	.L192
	ldr	r0, .L200+16
	bl	furi_record_open
	bl	sd_notify_eject
	pop	{r4, r5, r6, lr}
	ldr	r0, .L200+16
	b	furi_record_close
.L201:
	.align	2
.L200:
	.word	.LC10
	.word	.LC3
	.word	.LC11
	.word	.LC12
	.word	.LC1
	.size	storage_ext_tick_internal, .-storage_ext_tick_internal
	.section	.text.storage_ext_tick,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_tick, %function
storage_ext_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	b	storage_ext_tick_internal
	.size	storage_ext_tick, .-storage_ext_tick
	.section	.rodata.sd_format_card.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"X:Flipper SD\000"
	.section	.text.sd_format_card,"ax",%progbits
	.align	1
	.global	sd_format_card
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_format_card, %function
sd_format_card:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r6, [r0, #8]
	sub	sp, sp, #28
	mov	r5, r0
	mov	r0, #512
	bl	malloc
	mov	r3, #512
	str	r3, [sp]
	mov	r7, r0
	mov	r3, r0
	movs	r2, #0
	ldr	r0, [r6, #4]
	movs	r1, #7
	bl	f_mkfs
	mov	r4, r0
	mov	r0, r7
	bl	free
	cbnz	r4, .L204
	movs	r3, #3
	strb	r3, [r5, #12]
	ldr	r3, .L209
	add	r2, sp, #8
	add	ip, r3, #8
	mov	r7, r2
.L205:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r4, r2
	stmia	r4!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, ip
	mov	r2, r4
	bne	.L205
	ldr	r0, [r3]	@ unaligned
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	str	r0, [r4]
	strb	r3, [r4, #4]
	ldr	r3, [r6, #4]
	mov	r0, r7
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [sp, #8]
	bl	f_setlabel
	mov	r4, r0
	cbnz	r0, .L207
	movs	r3, #2
	strb	r3, [r5, #12]
	ldrd	r0, r1, [r6]
	movs	r2, #1
	bl	f_mount
	mov	r4, r0
	cbnz	r0, .L207
	strb	r0, [r5, #12]
.L207:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	storage_ext_parse_error
.L204:
	movs	r3, #4
	strb	r3, [r5, #12]
	b	.L207
.L210:
	.align	2
.L209:
	.word	.LC13
	.size	sd_format_card, .-sd_format_card
	.section	.text.sd_card_info,"ax",%progbits
	.align	1
	.global	sd_card_info
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_card_info, %function
sd_card_info:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r6, [r0, #8]
	mov	r4, r1
	sub	sp, sp, #52
	movs	r2, #72
	movs	r1, #0
	mov	r0, r4
	bl	memset
	ldr	r0, [r6, #4]
	movs	r2, #0
	add	r1, r4, #16
	bl	f_getlabel
	mov	r5, r0
	cbnz	r0, .L212
	ldr	r0, [r6, #4]
	add	r2, sp, #4
	mov	r1, sp
	bl	f_getfree
	mov	r5, r0
	cbnz	r0, .L212
	ldr	r0, [sp, #4]
	ldr	r2, [sp]
	ldrh	r1, [r0, #10]
	ldr	r3, [r0, #28]
	ldrb	r0, [r0]	@ zero_extendqisi2
	subs	r3, r3, #2
	subs	r6, r0, #1
	muls	r3, r1, r3
	muls	r2, r1, r2
	cmp	r6, #3
	bhi	.L213
	tbb	[pc, r6]
.L215:
	.byte	(.L214-.L215)/2
	.byte	(.L214-.L215)/2
	.byte	(.L214-.L215)/2
	.byte	(.L214-.L215)/2
	.p2align 1
.L213:
	movs	r0, #0
.L214:
	lsrs	r3, r3, #10
	lsls	r3, r3, #9
	lsrs	r2, r2, #10
	str	r3, [r4, #4]
	lsls	r2, r2, #9
	mov	r3, #512
	strb	r0, [r4]
	str	r2, [r4, #8]
	strh	r1, [r4, #12]	@ movhi
	strh	r3, [r4, #14]	@ movhi
.L212:
	add	r0, sp, #8
	bl	furi_hal_sd_info
	cbnz	r0, .L216
	ldrb	r3, [sp, #28]	@ zero_extendqisi2
	strb	r3, [r4, #50]
	ldrh	r3, [sp, #29]	@ unaligned
	strh	r3, [r4, #51]	@ unaligned
	ldrb	r3, [sp, #31]	@ zero_extendqisi2
	strb	r3, [r4, #53]
	ldrh	r3, [sp, #36]	@ unaligned
	strh	r3, [r4, #58]	@ unaligned
	ldrh	r3, [sp, #38]
	strh	r3, [r4, #60]	@ movhi
	ldr	r3, [sp, #40]
	str	r3, [r4, #64]
	ldrh	r3, [sp, #46]
	ldr	r0, [sp, #32]
	strh	r3, [r4, #70]	@ movhi
	ldrb	r3, [sp, #44]	@ zero_extendqisi2
	str	r0, [r4, #54]	@ unaligned
	strb	r3, [r4, #68]
.L216:
	mov	r0, r5
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	storage_ext_parse_error
	.size	sd_card_info, .-sd_card_info
	.section	.text.storage_ext_init,"ax",%progbits
	.align	1
	.global	storage_ext_init
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_ext_init, %function
storage_ext_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	fatfs_init
	movs	r0, #12
	bl	malloc
	ldr	r3, .L219
	str	r3, [r0]
	ldr	r3, .L219+4
	str	r3, [r0, #4]
	movs	r3, #1
	strb	r3, [r0, #8]
	ldr	r3, .L219+8
	str	r3, [r4, #4]
	ldr	r3, .L219+12
	str	r0, [r4, #8]
	str	r3, [r4]
	bl	furi_hal_sd_presence_init
	mov	r0, r4
	movs	r1, #0
	bl	storage_ext_tick_internal
	pop	{r4, lr}
	movs	r0, #2
	b	furi_hal_rtc_reset_flag
.L220:
	.align	2
.L219:
	.word	fatfs_object
	.word	fatfs_path
	.word	storage_ext_tick
	.word	fs_api
	.size	storage_ext_init, .-storage_ext_init
	.section	.text.storage_process_virtual_init,"ax",%progbits
	.align	1
	.global	storage_process_virtual_init
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_virtual_init, %function
storage_process_virtual_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cmp	r3, #1
	itttt	eq
	ldreq	r3, .L224
	streq	r1, [r3]
	ldreq	r3, .L224+4
	streq	r2, [r3]
	ittte	eq
	moveq	r3, #2
	strbeq	r3, [r0, #12]
	moveq	r0, #0
	movne	r0, #9
	bx	lr
.L225:
	.align	2
.L224:
	.word	mnt_image
	.word	mnt_image_storage
	.size	storage_process_virtual_init, .-storage_process_virtual_init
	.section	.text.storage_process_virtual_mount,"ax",%progbits
	.align	1
	.global	storage_process_virtual_mount
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_virtual_mount, %function
storage_process_virtual_mount:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r3, .L228
	cmp	r3, #2
	bne	.L229
	ldr	r3, [r0, #8]
	movs	r2, #1
	ldrd	r0, r1, [r3]
	bl	f_mount
	cmp	r0, #13
	beq	.L230
	cbnz	r0, .L231
	strb	r0, [r4, #12]
.L227:
	pop	{r4, pc}
.L228:
	movs	r0, #9
	b	.L227
.L229:
	movs	r0, #1
	b	.L227
.L230:
	movs	r0, #4
	b	.L227
.L231:
	movs	r0, #7
	b	.L227
	.size	storage_process_virtual_mount, .-storage_process_virtual_mount
	.section	.text.storage_process_virtual_unmount,"ax",%progbits
	.align	1
	.global	storage_process_virtual_unmount
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_virtual_unmount, %function
storage_process_virtual_unmount:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r2, [r0, #12]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r2, .L234
	ldr	r3, [r0, #8]
	mov	r0, r2
	ldr	r1, [r3, #4]
	bl	f_mount
	cbnz	r0, .L235
	movs	r3, #2
	strb	r3, [r4, #12]
.L233:
	pop	{r4, pc}
.L234:
	movs	r0, #1
	b	.L233
.L235:
	movs	r0, #7
	b	.L233
	.size	storage_process_virtual_unmount, .-storage_process_virtual_unmount
	.section	.text.storage_process_virtual_format,"ax",%progbits
	.align	1
	.global	storage_process_virtual_format
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_virtual_format, %function
storage_process_virtual_format:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	mov	r5, r0
	cmp	r3, #0
	beq	.L240
	cmp	r3, #2
	bne	.L241
	ldr	r4, [r0, #8]
	mov	r0, #512
	bl	malloc
	mov	r3, #512
	str	r3, [sp]
	mov	r6, r0
	mov	r3, r0
	movs	r2, #0
	ldr	r0, [r4, #4]
	movs	r1, #7
	bl	f_mkfs
	mov	r4, r0
	mov	r0, r6
	bl	free
	cbnz	r4, .L242
	mov	r0, r5
	bl	storage_process_virtual_mount
	cbnz	r0, .L237
	ldr	r3, .L243
	ldr	r1, [r3]
	ldr	r3, .L243+4
	ldr	r0, [r3]
	bl	storage_file_get_path
	mov	r7, r0
	bl	furi_string_alloc
	mov	r1, r0
	mov	r6, r0
	mov	r0, r7
	bl	path_extract_filename_no_ext
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, [r5, #8]
	bl	storage_ext_drive_path.isra.0
	mov	r7, r0
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r7
	bl	f_setlabel
	mov	r0, r7
	bl	free
	mov	r0, r5
	bl	storage_process_virtual_unmount
.L237:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L240:
	movs	r4, #9
	b	.L237
.L241:
	movs	r4, #1
	b	.L237
.L242:
	movs	r4, #7
	b	.L237
.L244:
	.align	2
.L243:
	.word	mnt_image_storage
	.word	mnt_image
	.size	storage_process_virtual_format, .-storage_process_virtual_format
	.section	.text.storage_process_virtual_quit,"ax",%progbits
	.align	1
	.global	storage_process_virtual_quit
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_process_virtual_quit, %function
storage_process_virtual_quit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L246
	bl	storage_process_virtual_unmount
.L246:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #2
	itttt	eq
	ldreq	r3, .L249
	moveq	r0, #0
	streq	r0, [r3]
	ldreq	r3, .L249+4
	ittte	eq
	streq	r0, [r3]
	moveq	r3, #1
	strbeq	r3, [r4, #12]
	movne	r0, #1
	pop	{r4, pc}
.L250:
	.align	2
.L249:
	.word	mnt_image
	.word	mnt_image_storage
	.size	storage_process_virtual_quit, .-storage_process_virtual_quit
	.section	.text.storage_mnt_init,"ax",%progbits
	.align	1
	.global	storage_mnt_init
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_mnt_init, %function
storage_mnt_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	add	r1, sp, #4
	mov	r5, r0
	ldr	r0, .L252
	str	r3, [sp, #4]
	bl	FATFS_LinkDriver
	movs	r0, #12
	bl	malloc
	mov	r4, r0
	mov	r0, #568
	bl	malloc
	str	r0, [r4]
	add	r0, sp, #4
	bl	strdup
	ldr	r3, .L252+4
	str	r0, [r4, #4]
	str	r4, [r5, #8]
	str	r3, [r5]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L253:
	.align	2
.L252:
	.word	mnt_driver
	.word	fs_api
	.size	storage_mnt_init, .-storage_mnt_init
	.section	.rodata.CSWTCH.27,"a"
	.type	CSWTCH.27, %object
	.size	CSWTCH.27, 20
CSWTCH.27:
	.byte	0
	.byte	7
	.byte	7
	.byte	1
	.byte	3
	.byte	3
	.byte	6
	.byte	5
	.byte	2
	.byte	4
	.byte	7
	.byte	7
	.byte	7
	.byte	3
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	4
	.section	.data.mnt_driver,"aw"
	.align	2
	.type	mnt_driver, %object
	.size	mnt_driver, 20
mnt_driver:
	.word	mnt_driver_initialize
	.word	mnt_driver_status
	.word	mnt_driver_read
	.word	mnt_driver_write
	.word	mnt_driver_ioctl
	.section	.bss.mnt_image_storage,"aw",%nobits
	.align	2
	.type	mnt_image_storage, %object
	.size	mnt_image_storage, 4
mnt_image_storage:
	.space	4
	.section	.bss.mnt_image,"aw",%nobits
	.align	2
	.type	mnt_image, %object
	.size	mnt_image, 4
mnt_image:
	.space	4
	.section	.rodata.fs_api,"a"
	.align	2
	.type	fs_api, %object
	.size	fs_api, 92
fs_api:
	.word	storage_ext_file_open
	.word	storage_ext_file_close
	.word	storage_ext_file_read
	.word	storage_ext_file_write
	.word	storage_ext_file_seek
	.word	storage_ext_file_tell
	.word	storage_ext_file_truncate
	.word	storage_ext_file_size
	.word	storage_ext_file_sync
	.word	storage_ext_file_eof
	.word	storage_ext_file_expand
	.word	storage_ext_dir_open
	.word	storage_ext_dir_close
	.word	storage_ext_dir_read
	.word	storage_ext_dir_rewind
	.word	storage_ext_dir_tell
	.word	storage_ext_dir_seek
	.word	storage_ext_common_stat
	.word	storage_ext_common_remove
	.word	storage_ext_common_mkdir
	.word	storage_ext_common_fs_info
	.word	storage_ext_common_equivalent_path
	.word	storage_ext_common_rename
