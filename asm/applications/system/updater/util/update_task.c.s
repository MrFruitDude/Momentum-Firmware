@ Main firmware build of applications/system/updater/util/update_task.c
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
	.file	"update_task.c"
	.text
	.section	.text.update_task_check_file_exists,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_check_file_exists, %function
update_task_check_file_exists:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0, #20]
	mov	r6, r1
	bl	furi_string_alloc_set
	mov	r4, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	path_append
	mov	r0, r4
	ldr	r5, [r5, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	storage_file_exists
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	.size	update_task_check_file_exists, .-update_task_check_file_exists
	.section	.text.update_task_worker_thread_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_worker_thread_cb, %function
update_task_worker_thread_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r1, .L2
	bl	furi_thread_get_return_code
	cbnz	r0, .L2
	movs	r0, #10
	bl	furi_delay_ms
	bl	furi_hal_power_reset
.L2:
	pop	{r3, pc}
	.size	update_task_worker_thread_cb, .-update_task_worker_thread_cb
	.section	.rodata.update_task_set_progress.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown error\000"
.LC1:
	.ascii	"Stage %d, progress %d\000"
.LC2:
	.ascii	"UpdWorker\000"
.LC3:
	.ascii	"%s\012#[%d-%d]\000"
.LC4:
	.ascii	"%s %d%%\000"
	.section	.text.update_task_set_progress,"ax",%progbits
	.align	1
	.global	update_task_set_progress
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_set_progress, %function
update_task_set_progress:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	cbnz	r1, .L5
.L32:
	ldr	r3, [r4, #12]
	strb	r6, [r4, #2]
	cmp	r3, #0
	bne	.L6
.L15:
	movs	r1, #1
.L7:
	ldr	r7, [r4, #40]
	uxtb	r5, r1
	strb	r5, [r4, #1]
	cmp	r7, #0
	beq	.L4
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r0, [r4, #4]
	cmp	r3, #17
	bls	.L20
	bl	furi_string_get_cstr
	ldrb	r2, [r4]	@ zero_extendqisi2
	ldr	r3, [r4, #44]
	cmp	r2, #17
	ite	ls
	movls	r2, #0
	movhi	r2, #1
	mov	r1, r5
	mov	ip, r7
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip	@ indirect register sibling call
.L5:
	str	r2, [sp]
	mov	r3, r1
	ldr	r2, .L35
	ldr	r1, .L35+4
	movs	r0, #4
	bl	furi_log_print_format
	cmp	r5, #17
	bls	.L8
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #17
	bhi	.L4
	ldr	r2, .L35+8
	ldr	r0, [r4, #4]
	ldrb	r7, [r4, #2]	@ zero_extendqisi2
	movs	r1, #0
	mov	ip, r2
.L13:
	ldrb	lr, [r2]	@ zero_extendqisi2
	cmp	lr, r3
	bne	.L11
	ldrb	lr, [r2, #1]	@ zero_extendqisi2
	cmp	lr, r7
	bhi	.L11
	ldrb	lr, [r2, #2]	@ zero_extendqisi2
	cmp	lr, r7
	bcc	.L11
	add	ip, ip, r1, lsl #3
	ldr	r2, [ip, #4]
.L12:
	ldr	r1, .L35+12
	str	r7, [sp]
	bl	furi_string_printf
	strb	r5, [r4]
.L34:
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L15
	ldrb	r1, [r4, #1]	@ zero_extendqisi2
	b	.L7
.L11:
	adds	r1, r1, #1
	cmp	r1, #12
	add	r2, r2, #8
	bne	.L13
	ldr	r2, .L35+16
	b	.L12
.L8:
	ldr	r3, .L35+20
	ldr	r0, [r4, #4]
	ldr	r1, [r3, r5, lsl #2]
	bl	furi_string_set_str
	cmp	r5, #17
	strb	r5, [r4]
	bne	.L16
	strb	r6, [r4, #2]
	b	.L34
.L16:
	movs	r3, #0
	ldrb	r7, [r4, #8]	@ zero_extendqisi2
	ldr	r2, .L35+24
	mov	r1, r3
.L18:
	ldrb	r0, [r2]	@ zero_extendqisi2
	tst	r7, r0
	it	ne
	ldrbne	r0, [r2, #1]	@ zero_extendqisi2
	add	r3, r3, #1
	it	ne
	addne	r1, r1, r0
	uxtb	r0, r3
	cmp	r5, r0
	add	r2, r2, #2
	bhi	.L18
	str	r1, [r4, #16]
	b	.L32
.L6:
	ldrb	r1, [r4]	@ zero_extendqisi2
	ldr	r2, .L35+24
	ldr	r0, [r4, #16]
	add	r2, r2, r1, lsl #1
	ldrb	r1, [r2, #1]	@ zero_extendqisi2
	movs	r2, #100
	smulbb	r1, r1, r6
	udiv	r1, r1, r2
	add	r1, r1, r0
	muls	r1, r2, r1
	udiv	r1, r1, r3
	cmp	r1, r2
	it	cs
	movcs	r1, r2
	b	.L7
.L20:
	bl	furi_string_size
	add	r8, r0, #6
	mov	r0, r8
	bl	malloc
	mov	r7, r0
	ldr	r0, [r4, #4]
	bl	furi_string_get_cstr
	str	r6, [sp]
	mov	r3, r0
	mov	r1, r8
	ldr	r2, .L35+28
	mov	r0, r7
	bl	snprintf
	ldrb	r2, [r4]	@ zero_extendqisi2
	cmp	r2, #17
	mov	r0, r7
	ldrd	r6, r3, [r4, #40]
	ite	ls
	movls	r2, #0
	movhi	r2, #1
	mov	r1, r5
	blx	r6
	mov	r0, r7
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	free
.L4:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L36:
	.align	2
.L35:
	.word	.LC1
	.word	.LC2
	.word	update_task_error_detail
	.word	.LC3
	.word	.LC0
	.word	update_task_stage_descr
	.word	update_task_stage_progress
	.word	.LC4
	.size	update_task_set_progress, .-update_task_set_progress
	.section	.text.update_task_open_file,"ax",%progbits
	.align	1
	.global	update_task_open_file
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_open_file, %function
update_task_open_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #36]
	mov	r6, r1
	bl	storage_file_is_open
	cbz	r0, .L38
	ldr	r0, [r4, #36]
	bl	storage_file_close
.L38:
	ldr	r0, [r4, #20]
	bl	furi_string_alloc_set
	mov	r5, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	path_append
	mov	r0, r5
	ldr	r4, [r4, #36]
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	update_task_open_file, .-update_task_open_file
	.section	.rodata.update_task_alloc.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"storage\000"
.LC6:
	.ascii	"UpdateWorker\000"
	.section	.text.update_task_alloc,"ax",%progbits
	.align	1
	.global	update_task_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_alloc, %function
update_task_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #52
	bl	malloc
	movs	r5, #0
	strh	r5, [r0]	@ movhi
	strb	r5, [r0, #2]
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #4]
	bl	update_manifest_alloc
	str	r0, [r4, #24]
	ldr	r0, .L43
	bl	furi_record_open
	str	r0, [r4, #32]
	bl	storage_file_alloc
	strd	r0, r5, [r4, #36]
	bl	furi_hal_rtc_get_boot_mode
	strb	r0, [r4, #48]
	bl	furi_string_alloc
	mov	r2, r5
	mov	r3, r4
	str	r0, [r4, #20]
	mov	r1, #5120
	ldr	r0, .L43+4
	bl	furi_thread_alloc_ex
	ldr	r1, .L43+8
	str	r0, [r4, #28]
	mov	r5, r0
	bl	furi_thread_set_state_callback
	mov	r0, r5
	ldr	r1, .L43+12
	bl	furi_thread_set_callback
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L44:
	.align	2
.L43:
	.word	.LC5
	.word	.LC6
	.word	update_task_worker_thread_cb
	.word	update_task_worker_backup_restore
	.size	update_task_alloc, .-update_task_alloc
	.section	.text.update_task_free,"ax",%progbits
	.align	1
	.global	update_task_free
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_free, %function
update_task_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #28]
	bl	furi_thread_join
	ldr	r0, [r4, #28]
	bl	furi_thread_free
	ldr	r0, [r4, #36]
	bl	storage_file_is_open
	cbz	r0, .L46
	ldr	r0, [r4, #36]
	bl	storage_file_close
.L46:
	ldr	r0, [r4, #36]
	bl	storage_file_free
	ldr	r0, [r4, #24]
	bl	update_manifest_free
	ldr	r0, .L50
	bl	furi_record_close
	ldr	r0, [r4, #20]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L51:
	.align	2
.L50:
	.word	.LC5
	.size	update_task_free, .-update_task_free
	.section	.text.update_task_parse_manifest,"ax",%progbits
	.align	1
	.global	update_task_parse_manifest
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_parse_manifest, %function
update_task_parse_manifest:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r5, #0
	mov	r2, r5
	movs	r1, #1
	strd	r5, r5, [r0, #12]
	strb	r5, [r0, #2]
	strb	r5, [r0, #1]
	strb	r5, [r0, #8]
	mov	r4, r0
	bl	update_task_set_progress
	bl	furi_string_alloc
	movs	r2, #13
	mov	r6, r0
	mov	r1, r5
	mov	r0, r4
	bl	update_task_set_progress
	bl	furi_hal_version_do_i_belong_here
	cbnz	r0, .L53
.L55:
	mov	r8, #0
.L54:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r8
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L53:
	mov	r1, r5
	mov	r0, r4
	movs	r2, #20
	bl	update_task_set_progress
	ldr	r0, [r4, #32]
	mov	r1, r6
	bl	update_operation_get_current_package_manifest_path
	cmp	r0, #0
	beq	.L55
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r1, [r4, #20]
	bl	path_extract_dirname
	movs	r2, #30
	mov	r1, r5
	mov	r0, r4
	bl	update_task_set_progress
	mov	r0, r6
	ldr	r7, [r4, #24]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	update_manifest_init
	mov	r8, r0
	cmp	r0, #0
	beq	.L55
	movs	r2, #40
	mov	r1, r5
	mov	r0, r4
	bl	update_task_set_progress
	ldr	r3, [r7]
	cmp	r3, #1
	bls	.L55
	movs	r2, #50
	mov	r1, r5
	mov	r0, r4
	bl	update_task_set_progress
	bl	furi_hal_version_get_hw_target
	cmp	r0, #0
	bne	.L56
.L59:
	ldr	r9, [r4, #24]
	ldr	r0, [r9, #24]
	bl	furi_string_empty
	cmp	r0, #0
	mov	r0, r9
	ite	ne
	movne	r5, #34
	moveq	r5, #50
	bl	update_manifest_has_obdata
	cbz	r0, .L60
	orr	r5, r5, #8
.L60:
	ldr	r0, [r9, #20]
	bl	furi_string_empty
	cbnz	r0, .L61
	orr	r5, r5, #4
.L61:
	ldr	r0, [r9, #44]
	bl	furi_string_empty
	cbnz	r0, .L62
	orr	r5, r5, #64
.L62:
	ldr	r0, [r9, #432]
	bl	furi_string_empty
	cbnz	r0, .L63
	orr	r5, r5, #128
.L63:
	ldr	r3, .L90
	strb	r5, [r4, #8]
	movs	r2, #0
.L65:
	ldrb	r1, [r3]	@ zero_extendqisi2
	tst	r5, r1
	itt	ne
	ldrbne	r0, [r3, #1]	@ zero_extendqisi2
	ldrne	r1, [r4, #12]
	add	r2, r2, #1
	itt	ne
	addne	r1, r1, r0
	strne	r1, [r4, #12]
	cmp	r2, #20
	add	r3, r3, #2
	bne	.L65
	movs	r2, #60
	movs	r1, #0
	mov	r0, r4
	bl	update_task_set_progress
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	lsls	r2, r3, #29
	bmi	.L66
.L69:
	movs	r2, #80
	movs	r1, #0
	mov	r0, r4
	bl	update_task_set_progress
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	lsls	r3, r3, #27
	bmi	.L67
.L68:
	movs	r2, #100
	movs	r1, #0
	mov	r0, r4
	bl	update_task_set_progress
	b	.L54
.L56:
	ldr	r5, [r7, #8]
	bl	furi_hal_version_get_hw_target
	cmp	r5, r0
	bne	.L55
	b	.L59
.L66:
	ldr	r1, [r7, #20]
	mov	r0, r4
	bl	update_task_check_file_exists
	cmp	r0, #0
	bne	.L69
	b	.L55
.L67:
	ldr	r1, [r7, #24]
	mov	r0, r4
	bl	update_task_check_file_exists
	cmp	r0, #0
	beq	.L55
	ldrb	r3, [r7, #37]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L55
	b	.L68
.L91:
	.align	2
.L90:
	.word	update_task_stage_progress
	.size	update_task_parse_manifest, .-update_task_parse_manifest
	.section	.text.update_task_set_progress_cb,"ax",%progbits
	.align	1
	.global	update_task_set_progress_cb
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_set_progress_cb, %function
update_task_set_progress_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #40]
	bx	lr
	.size	update_task_set_progress_cb, .-update_task_set_progress_cb
	.section	.text.update_task_start,"ax",%progbits
	.align	1
	.global	update_task_start
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_start, %function
update_task_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #28]
	b	furi_thread_start
	.size	update_task_start, .-update_task_start
	.section	.text.update_task_is_running,"ax",%progbits
	.align	1
	.global	update_task_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_is_running, %function
update_task_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0, #28]
	bl	furi_thread_get_state
	subs	r3, r0, #3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	update_task_is_running, .-update_task_is_running
	.section	.text.update_task_get_state,"ax",%progbits
	.align	1
	.global	update_task_get_state
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_get_state, %function
update_task_get_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	update_task_get_state, .-update_task_get_state
	.section	.text.update_task_get_manifest,"ax",%progbits
	.align	1
	.global	update_task_get_manifest
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_get_manifest, %function
update_task_get_manifest:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	bx	lr
	.size	update_task_get_manifest, .-update_task_get_manifest
	.section	.rodata.update_task_stage_progress,"a"
	.type	update_task_stage_progress, %object
	.size	update_task_stage_progress, 40
update_task_stage_progress:
	.byte	0
	.byte	0
	.byte	2
	.byte	45
	.byte	2
	.byte	5
	.byte	16
	.byte	15
	.byte	16
	.byte	25
	.byte	16
	.byte	40
	.byte	16
	.byte	30
	.byte	16
	.byte	5
	.byte	8
	.byte	2
	.byte	4
	.byte	33
	.byte	4
	.byte	100
	.byte	4
	.byte	20
	.byte	32
	.byte	5
	.byte	64
	.byte	100
	.byte	64
	.byte	50
	.byte	64
	.byte	-1
	.byte	-128
	.byte	5
	.byte	0
	.byte	1
	.byte	0
	.byte	1
	.byte	0
	.byte	1
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Wrong Updater HW\000"
.LC8:
	.ascii	"Manifest pointer error\000"
.LC9:
	.ascii	"Manifest load error\000"
.LC10:
	.ascii	"Wrong package version\000"
.LC11:
	.ascii	"HW Target mismatch\000"
.LC12:
	.ascii	"No DFU file\000"
.LC13:
	.ascii	"No Radio file\000"
.LC14:
	.ascii	"FS R/W error\000"
.LC15:
	.ascii	"SD card I/O error\000"
	.section	.rodata.update_task_error_detail,"a"
	.align	2
	.type	update_task_error_detail, %object
	.size	update_task_error_detail, 96
update_task_error_detail:
	.byte	1
	.byte	0
	.byte	13
	.space	1
	.word	.LC7
	.byte	1
	.byte	14
	.byte	20
	.space	1
	.word	.LC8
	.byte	1
	.byte	21
	.byte	30
	.space	1
	.word	.LC9
	.byte	1
	.byte	31
	.byte	40
	.space	1
	.word	.LC10
	.byte	1
	.byte	41
	.byte	50
	.space	1
	.word	.LC11
	.byte	1
	.byte	51
	.byte	60
	.space	1
	.word	.LC12
	.byte	1
	.byte	61
	.byte	80
	.space	1
	.word	.LC13
	.byte	2
	.byte	0
	.byte	100
	.space	1
	.word	.LC14
	.byte	12
	.byte	0
	.byte	100
	.space	1
	.word	.LC15
	.byte	13
	.byte	0
	.byte	100
	.space	1
	.word	.LC15
	.byte	14
	.byte	0
	.byte	100
	.space	1
	.word	.LC15
	.byte	15
	.byte	0
	.byte	100
	.space	1
	.word	.LC15
	.section	.rodata.str1.1
.LC16:
	.ascii	"...\000"
.LC17:
	.ascii	"Loading update manifest\000"
.LC18:
	.ascii	"Backing up configuration\000"
.LC19:
	.ascii	"Checking radio FW\000"
.LC20:
	.ascii	"Uninstalling radio FW\000"
.LC21:
	.ascii	"Writing radio FW\000"
.LC22:
	.ascii	"Installing radio FW\000"
.LC23:
	.ascii	"Core 2 busy\000"
.LC24:
	.ascii	"Validating opt. bytes\000"
.LC25:
	.ascii	"Checking DFU file\000"
.LC26:
	.ascii	"Writing flash\000"
.LC27:
	.ascii	"Validating flash\000"
.LC28:
	.ascii	"Restoring configuration\000"
.LC29:
	.ascii	"Cleaning up files\000"
.LC30:
	.ascii	"Cleaning up directories\000"
.LC31:
	.ascii	"Extracting resources\000"
.LC32:
	.ascii	"Installing splashscreen\000"
.LC33:
	.ascii	"Restarting...\000"
.LC34:
	.ascii	"Error\000"
.LC35:
	.ascii	"OB, report\000"
	.section	.rodata.update_task_stage_descr,"a"
	.align	2
	.type	update_task_stage_descr, %object
	.size	update_task_stage_descr, 80
update_task_stage_descr:
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
