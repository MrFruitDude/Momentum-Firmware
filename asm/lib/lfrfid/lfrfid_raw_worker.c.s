@ Main firmware build of lib/lfrfid/lfrfid_raw_worker.c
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
	.file	"lfrfid_raw_worker.c"
	.text
	.section	.rodata.lfrfid_raw_read_worker_thread.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
	.section	.text.lfrfid_raw_read_worker_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_read_worker_thread, %function
lfrfid_raw_read_worker_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, .L31
	bl	furi_record_open
	bl	lfrfid_raw_file_alloc
	mov	r6, r0
	ldr	r0, [r4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	lfrfid_raw_file_open_write
	mov	r7, r0
	movs	r0, #8
	bl	malloc
	movs	r1, #4
	mov	r5, r0
	mov	r0, #2048
	bl	buffer_stream_alloc
	str	r0, [r5]
	bl	varint_pair_alloc
	str	r0, [r5, #4]
	cmp	r7, #0
	beq	.L2
	vldr.32	s1, [r4, #28]
	vldr.32	s0, [r4, #24]
	mov	r1, #2048
	mov	r0, r6
	bl	lfrfid_raw_file_write_header
	cmp	r0, #0
	beq	.L2
	vldr.32	s1, [r4, #28]
	vldr.32	s0, [r4, #24]
	bl	furi_hal_rfid_tim_read_start
	movw	r0, #1500
	bl	furi_delay_ms
	ldr	r0, .L31+4
	mov	r1, r5
	bl	furi_hal_rfid_tim_read_capture_start
.L8:
	ldr	r0, [r5]
	movs	r1, #100
	bl	buffer_stream_receive
	mov	r7, r0
	cbz	r0, .L3
	bl	buffer_get_data
	mov	r8, r0
	mov	r0, r7
	bl	buffer_get_size
	mov	r1, r8
	mov	r2, r0
	mov	r0, r6
	bl	lfrfid_raw_file_write_buffer
	mov	r8, r0
	mov	r0, r7
	bl	buffer_reset
	cmp	r8, #0
	bne	.L3
	ldr	r3, [r4, #16]
	cbz	r3, .L4
	ldr	r1, [r4, #20]
	mov	r0, r8
	blx	r3
.L4:
	bl	furi_hal_rfid_tim_read_capture_stop
	bl	furi_hal_rfid_tim_read_stop
.L10:
	mov	r3, #-1
	ldr	r0, [r4, #8]
	movs	r2, #0
	movs	r1, #1
	bl	furi_event_flag_wait
	lsls	r3, r0, #31
	bpl	.L10
	b	.L9
.L3:
	ldr	r0, [r5]
	bl	buffer_stream_get_overrun_count
	cbz	r0, .L6
	ldr	r3, [r4, #16]
	cbz	r3, .L6
	ldr	r1, [r4, #20]
	movs	r0, #1
	blx	r3
.L6:
	ldr	r0, [r4, #8]
	bl	furi_event_flag_get
	lsls	r2, r0, #31
	bpl	.L8
	bl	furi_hal_rfid_tim_read_capture_stop
	bl	furi_hal_rfid_tim_read_stop
.L9:
	ldr	r0, [r5, #4]
	bl	varint_pair_free
	ldr	r0, [r5]
	bl	buffer_stream_free
	mov	r0, r6
	bl	lfrfid_raw_file_free
	ldr	r0, .L31
	bl	furi_record_close
	mov	r0, r5
	bl	free
	movs	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
.L2:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	beq	.L10
	ldr	r1, [r4, #20]
	movs	r0, #0
	blx	r3
	b	.L10
.L32:
	.align	2
.L31:
	.word	.LC0
	.word	lfrfid_raw_worker_capture
	.size	lfrfid_raw_read_worker_thread, .-lfrfid_raw_read_worker_thread
	.section	.rodata.lfrfid_raw_emulate_worker_thread.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"overruns: %zu\000"
.LC2:
	.ascii	"RawEmulate\000"
	.section	.text.lfrfid_raw_emulate_worker_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_emulate_worker_thread, %function
lfrfid_raw_emulate_worker_thread:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #28
	movw	r0, #8200
	bl	malloc
	mov	r5, r0
	ldr	r0, .L82
	bl	furi_record_open
	add	r6, r5, #8192
	movs	r3, #0
	movs	r1, #4
	str	r3, [r6]
	mov	r7, r0
	mov	r0, r1
	bl	furi_stream_buffer_alloc
	str	r0, [r6, #4]
	mov	r0, r7
	bl	lfrfid_raw_file_alloc
	mov	r8, r0
	ldr	r0, [r4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	lfrfid_raw_file_open_read
	add	r7, r5, #4096
	cbnz	r0, .L34
.L79:
	ldr	r3, .L82+4
	str	r6, [sp]
	mov	r2, #1024
	mov	r1, r7
	mov	r0, r5
	bl	furi_hal_rfid_tim_emulate_dma_start
.L35:
	ldr	r3, [r4, #12]
	cmp	r3, #0
	bne	.L40
.L80:
	bl	furi_hal_rfid_tim_emulate_dma_stop
.L49:
	mov	r3, #-1
	ldr	r0, [r4, #8]
	movs	r2, #0
	movs	r1, #1
	bl	furi_event_flag_wait
	lsls	r3, r0, #31
	bpl	.L49
	b	.L48
.L34:
	add	r2, r4, #28
	add	r1, r4, #24
	mov	r0, r8
	bl	lfrfid_raw_file_read_header
	cmp	r0, #0
	beq	.L79
	mov	r2, r7
	mov	r1, r5
.L38:
	movs	r3, #0
	mov	r0, r8
	strd	r1, r2, [sp, #8]
	mov	fp, r1
	mov	r10, r2
	bl	lfrfid_raw_file_read_pair
	mov	r9, r0
	cbz	r0, .L37
	ldr	r3, [fp]
	ldr	r1, [sp, #8]
	ldr	r2, [sp, #12]
	lsrs	r3, r3, #3
	subs	r3, r3, #1
	str	r3, [r1], #4
	ldr	r3, [r10]
	cmp	r1, r7
	lsr	r3, r3, #3
	str	r3, [r2], #4
	bne	.L38
.L37:
	ldr	r3, .L82+4
	str	r6, [sp]
	mov	r2, #1024
	mov	r1, r7
	mov	r0, r5
	bl	furi_hal_rfid_tim_emulate_dma_start
	cmp	r9, #0
	beq	.L35
	movs	r3, #0
	str	r3, [sp, #20]
.L39:
	ldr	r0, [r6, #4]
	movs	r3, #100
	movs	r2, #4
	add	r1, sp, #20
	bl	furi_stream_buffer_receive
	cmp	r0, #4
	bne	.L42
	ldr	r7, [sp, #20]
	subs	r1, r7, #1
	rsbs	r7, r1, #0
	adcs	r7, r7, r1
	add	r7, r5, r7, lsl #11
	add	r10, r5, #2048
	mov	r9, r5
.L44:
	movs	r3, #0
	add	r2, r7, #4096
	mov	r1, r7
	mov	r0, r8
	bl	lfrfid_raw_file_read_pair
	cmp	r0, #0
	beq	.L43
	ldr	r3, [r9]
	lsrs	r3, r3, #3
	subs	r3, r3, #1
	str	r3, [r9], #4
	ldr	r3, [r9, #4092]
	cmp	r9, r10
	lsr	r3, r3, #3
	str	r3, [r9, #4092]
	add	r7, r7, #4
	bne	.L44
.L46:
	ldr	r3, [r6]
	cbz	r3, .L47
	ldr	r3, [r4, #12]
	cbz	r3, .L47
	ldr	r1, [r4, #20]
	movs	r0, #1
	blx	r3
.L47:
	ldr	r0, [r4, #8]
	bl	furi_event_flag_get
	lsls	r2, r0, #31
	bpl	.L39
	bl	furi_hal_rfid_tim_emulate_dma_stop
.L48:
	ldr	r3, [r6]
	cbz	r3, .L50
	ldr	r2, .L82+8
	ldr	r1, .L82+12
	movs	r0, #2
	bl	furi_log_print_format
.L50:
	ldr	r0, [r6, #4]
	bl	furi_stream_buffer_free
	mov	r0, r8
	bl	lfrfid_raw_file_free
	ldr	r0, .L82
	bl	furi_record_close
	mov	r0, r5
	bl	free
	movs	r0, #0
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L40:
	ldr	r1, [r4, #20]
	movs	r0, #0
.L81:
	blx	r3
	b	.L80
.L42:
	ldr	r3, [r6]
	cmp	r0, #0
	beq	.L46
	adds	r3, r3, #1
	str	r3, [r6]
	b	.L46
.L43:
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L80
	ldr	r1, [r4, #20]
	b	.L81
.L83:
	.align	2
.L82:
	.word	.LC0
	.word	rfid_emulate_dma_isr
	.word	.LC1
	.word	.LC2
	.size	lfrfid_raw_emulate_worker_thread, .-lfrfid_raw_emulate_worker_thread
	.section	.text.lfrfid_raw_worker_capture,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_worker_capture, %function
lfrfid_raw_worker_capture:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [r4, #4]
	bl	varint_pair_pack
	cbz	r0, .L84
	ldrd	r6, r0, [r4]
	bl	varint_pair_get_data
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl	varint_pair_get_size
	mov	r1, r5
	mov	r2, r0
	mov	r0, r6
	bl	buffer_stream_send_from_isr
	ldr	r0, [r4, #4]
	pop	{r4, r5, r6, lr}
	b	varint_pair_reset
.L84:
	pop	{r4, r5, r6, pc}
	.size	lfrfid_raw_worker_capture, .-lfrfid_raw_worker_capture
	.section	.text.rfid_emulate_dma_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rfid_emulate_dma_isr, %function
rfid_emulate_dma_isr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r1
	movs	r2, #4
	eor	r0, r0, #1
	movs	r3, #0
	str	r0, [sp, #4]
	add	r1, sp, r2
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_send
	cmp	r0, #4
	ittt	ne
	ldrne	r3, [r4]
	addne	r3, r3, #1
	strne	r3, [r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	rfid_emulate_dma_isr, .-rfid_emulate_dma_isr
	.section	.rodata.lfrfid_raw_worker_alloc.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"LfrfidRawWorker\000"
	.section	.text.lfrfid_raw_worker_alloc,"ax",%progbits
	.align	1
	.global	lfrfid_raw_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_worker_alloc, %function
lfrfid_raw_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #32
	bl	malloc
	movs	r2, #0
	mov	r4, r0
	mov	r3, r0
	mov	r1, #2048
	ldr	r0, .L92
	bl	furi_thread_alloc_ex
	str	r0, [r4, #4]
	bl	furi_event_flag_alloc
	str	r0, [r4, #8]
	bl	furi_string_alloc
	str	r0, [r4]
	mov	r0, r4
	pop	{r4, pc}
.L93:
	.align	2
.L92:
	.word	.LC3
	.size	lfrfid_raw_worker_alloc, .-lfrfid_raw_worker_alloc
	.section	.text.lfrfid_raw_worker_free,"ax",%progbits
	.align	1
	.global	lfrfid_raw_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_worker_free, %function
lfrfid_raw_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L95
	mov	ip, #2
	.syntax unified
	sukima514:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
	ldr	r0, [r0, #4]
	bl	furi_thread_free
	ldr	r0, [r4, #8]
	bl	furi_event_flag_free
	ldr	r0, [r4]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	lfrfid_raw_worker_free, .-lfrfid_raw_worker_free
	.section	.text.lfrfid_raw_worker_start_read,"ax",%progbits
	.align	1
	.global	lfrfid_raw_worker_start_read
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_worker_start_read, %function
lfrfid_raw_worker_start_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	vpush.64	{d8}
	mov	r7, r2
	vmov.f32	s17, s0
	vmov.f32	s16, s1
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L97
.L101:
	mov	ip, #2
	.syntax unified
	sukima548:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L97:
	cmp	r1, #0
	beq	.L101
	ldr	r0, [r0, #4]
	bl	furi_thread_get_state
	cmp	r0, #0
	bne	.L101
	ldr	r0, [r4]
	mov	r1, r5
	bl	furi_string_set_str
	ldr	r0, [r4, #4]
	vstr.32	s17, [r4, #24]
	vstr.32	s16, [r4, #28]
	strd	r7, r6, [r4, #16]
	ldr	r1, .L102
	bl	furi_thread_set_callback
	vldm	sp!, {d8}
	ldr	r0, [r4, #4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_thread_start
.L103:
	.align	2
.L102:
	.word	lfrfid_raw_read_worker_thread
	.size	lfrfid_raw_worker_start_read, .-lfrfid_raw_worker_start_read
	.section	.text.lfrfid_raw_worker_start_emulate,"ax",%progbits
	.align	1
	.global	lfrfid_raw_worker_start_emulate
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_worker_start_emulate, %function
lfrfid_raw_worker_start_emulate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L105
.L109:
	mov	ip, #2
	.syntax unified
	sukima598:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L105:
	cmp	r1, #0
	beq	.L109
	ldr	r0, [r0, #4]
	bl	furi_thread_get_state
	cmp	r0, #0
	bne	.L109
	ldr	r0, [r4]
	mov	r1, r5
	bl	furi_string_set_str
	ldr	r0, [r4, #4]
	str	r7, [r4, #12]
	str	r6, [r4, #20]
	ldr	r1, .L110
	bl	furi_thread_set_callback
	ldr	r0, [r4, #4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_thread_start
.L111:
	.align	2
.L110:
	.word	lfrfid_raw_emulate_worker_thread
	.size	lfrfid_raw_worker_start_emulate, .-lfrfid_raw_worker_start_emulate
	.section	.text.lfrfid_raw_worker_stop,"ax",%progbits
	.align	1
	.global	lfrfid_raw_worker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_raw_worker_stop, %function
lfrfid_raw_worker_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L113
	mov	ip, #2
	.syntax unified
	sukima642:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L113:
	movs	r3, #0
	strd	r3, r3, [r0, #16]
	str	r3, [r0, #12]
	movs	r1, #1
	ldr	r0, [r0, #8]
	bl	furi_event_flag_set
	ldr	r0, [r4, #4]
	pop	{r4, lr}
	b	furi_thread_join
	.size	lfrfid_raw_worker_stop, .-lfrfid_raw_worker_stop
