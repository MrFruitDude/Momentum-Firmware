@ Main firmware build of lib/nfc/protocols/mf_classic/mf_classic_poller.c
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
	.file	"mf_classic_poller.c"
	.text
	.section	.text.mf_classic_poller_handler_next_sector,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_next_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_next_sector, %function
mf_classic_poller_handler_next_sector:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	ldrb	r2, [r0, #8]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r2, r3
	mov	r4, r0
	strb	r3, [r0, #12]
	beq	.L4
	movs	r2, #5
	strb	r2, [r0, #144]
	add	r2, r0, #132
	strb	r3, [r0, #152]
	ldrd	r5, r3, [r0, #172]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #26]	@ zero_extendqisi2
	cmp	r3, #3
	itt	eq
	ldrbeq	r3, [r4, #152]	@ zero_extendqisi2
	strbeq	r3, [r4, #12]
	movs	r3, #12
.L2:
	strb	r3, [r4, #4]
	pop	{r3, r4, r5, pc}
.L4:
	movs	r3, #21
	movs	r0, #0
	b	.L2
	.size	mf_classic_poller_handler_next_sector, .-mf_classic_poller_handler_next_sector
	.section	.text.mf_classic_poller_handler_key_reuse_start_no_offset,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_key_reuse_start_no_offset
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_key_reuse_start_no_offset, %function
mf_classic_poller_handler_key_reuse_start_no_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #9
	mov	r4, r0
	strb	r3, [r0, #144]
	add	r2, r0, #132
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	strb	r3, [r0, #152]
	ldrd	r5, r3, [r0, #172]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #19]	@ zero_extendqisi2
	cmp	r3, #0
	ite	ne
	movne	r3, #19
	moveq	r3, #18
	strb	r3, [r4, #4]
	pop	{r3, r4, r5, pc}
	.size	mf_classic_poller_handler_key_reuse_start_no_offset, .-mf_classic_poller_handler_key_reuse_start_no_offset
	.section	.text.mf_classic_poller_handler_success,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_success
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_success, %function
mf_classic_poller_handler_success:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #14
	push	{r4}
	strb	r3, [r0, #144]
	ldrd	r4, r3, [r0, #172]
	adds	r0, r0, #132
	mov	ip, r4
	ldm	r0, {r0, r1, r2}
	ldr	r4, [sp], #4
	bx	ip
	.size	mf_classic_poller_handler_success, .-mf_classic_poller_handler_success
	.section	.text.mf_classic_poller_handler_fail,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_fail
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_fail, %function
mf_classic_poller_handler_fail:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #15
	strb	r3, [r0, #144]
	add	r2, r0, #132
	ldrd	r5, r3, [r0, #172]
	mov	r4, r0
	ldm	r2, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #4]
	pop	{r3, r4, r5, pc}
	.size	mf_classic_poller_handler_fail, .-mf_classic_poller_handler_fail
	.section	.text.mf_classic_poller_run,"ax",%progbits
	.align	1
	.global	mf_classic_poller_run
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_run, %function
mf_classic_poller_run:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	mov	r4, r3
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L11
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L12
	movs	r3, #0
	strb	r3, [r4, #6]
	movs	r3, #12
	strb	r3, [r4, #144]
	add	r2, r4, #132
	ldm	r2, {r0, r1, r2}
	ldrd	r5, r3, [r4, #172]
	blx	r5
.L12:
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	ldr	r3, .L15
	ldr	r3, [r3, r2, lsl #2]
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	bx	r3
.L11:
	cbnz	r3, .L13
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	cbnz	r3, .L13
	movs	r3, #1
	strb	r3, [r4, #6]
	movs	r3, #13
	strb	r3, [r4, #144]
	ldrd	r5, r3, [r4, #172]
	adds	r4, r4, #132
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	bx	ip
.L13:
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L16:
	.align	2
.L15:
	.word	mf_classic_poller_dict_attack_handler
	.size	mf_classic_poller_run, .-mf_classic_poller_run
	.section	.text.mf_classic_poller_set_callback,"ax",%progbits
	.align	1
	.global	mf_classic_poller_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_set_callback, %function
mf_classic_poller_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #172]
	bx	lr
	.size	mf_classic_poller_set_callback, .-mf_classic_poller_set_callback
	.section	.text.mf_classic_poller_get_data,"ax",%progbits
	.align	1
	.global	mf_classic_poller_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_get_data, %function
mf_classic_poller_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #128]
	bx	lr
	.size	mf_classic_poller_get_data, .-mf_classic_poller_get_data
	.section	.text.mf_classic_poller_alloc,"ax",%progbits
	.align	1
	.global	mf_classic_poller_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_alloc, %function
mf_classic_poller_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #180
	bl	malloc
	str	r5, [r0]
	mov	r4, r0
	bl	mf_classic_alloc
	str	r0, [r4, #128]
	bl	crypto1_alloc
	str	r0, [r4, #108]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #112]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #116]
	movs	r0, #64
	bl	bit_buffer_alloc
	str	r0, [r4, #120]
	movs	r0, #64
	bl	bit_buffer_alloc
	movw	r3, #513
	strh	r3, [r4, #6]	@ movhi
	add	r3, r4, #152
	str	r3, [r4, #148]
	movs	r3, #7
	strb	r3, [r4, #132]
	add	r3, r4, #144
	str	r0, [r4, #124]
	strd	r4, r3, [r4, #136]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	mf_classic_poller_alloc, .-mf_classic_poller_alloc
	.section	.text.mf_classic_poller_free,"ax",%progbits
	.align	1
	.global	mf_classic_poller_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_free, %function
mf_classic_poller_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #128]
	bl	mf_classic_free
	ldr	r0, [r4, #108]
	bl	crypto1_free
	ldr	r0, [r4, #112]
	bl	bit_buffer_free
	ldr	r0, [r4, #120]
	bl	bit_buffer_free
	ldr	r0, [r4, #116]
	bl	bit_buffer_free
	ldr	r0, [r4, #124]
	bl	bit_buffer_free
	ldrb	r3, [r4, #9]	@ zero_extendqisi2
	subs	r3, r3, #2
	cmp	r3, #2
	bhi	.L22
	ldr	r0, [r4, #64]
	cbz	r0, .L23
	bl	keys_dict_free
	movs	r3, #0
	str	r3, [r4, #64]
.L23:
	ldr	r0, [r4, #68]
	cbz	r0, .L24
	bl	keys_dict_free
.L24:
	ldr	r0, [r4, #40]
	cbz	r0, .L22
	bl	free
.L22:
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_classic_poller_free, .-mf_classic_poller_free
	.section	.rodata.mf_classic_poller_handler_detect_type.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"4K detected\000"
.LC1:
	.ascii	"MfClassicPoller\000"
@ Furi log format
.LC2:
	.ascii	"1K detected\000"
@ Furi log format
.LC3:
	.ascii	"Mini detected\000"
	.section	.text.mf_classic_poller_handler_detect_type,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_detect_type
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_detect_type, %function
mf_classic_poller_handler_detect_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldrb	r5, [r0, #7]	@ zero_extendqisi2
	cmp	r5, #2
	mov	r4, r0
	bne	.L36
	ldr	r3, [r0, #128]
	ldr	r0, [r0]
	ldr	r6, [r3]
	bl	iso14443_3a_poller_get_data
	mov	r1, r0
	mov	r0, r6
	bl	iso14443_3a_copy
	movs	r3, #0
	str	r3, [sp]
	mov	r2, r3
	movs	r1, #254
	mov	r0, r4
	bl	mf_classic_poller_get_nt
	movs	r3, #1
	cbnz	r0, .L37
	ldr	r2, [r4, #128]
	ldr	r1, .L42
	strb	r5, [r2, #4]
	movs	r0, #5
	ldr	r2, .L42+4
	strb	r3, [r4, #4]
	strb	r5, [r4, #7]
	bl	furi_log_print_format
.L38:
	movs	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L37:
	strb	r3, [r4, #7]
	b	.L38
.L36:
	cmp	r5, #1
	bne	.L38
	movs	r6, #0
	mov	r3, r6
	str	r6, [sp]
	mov	r2, r6
	movs	r1, #62
	bl	mf_classic_poller_get_nt
	ldr	r3, [r4, #128]
	cbnz	r0, .L39
	ldr	r2, .L42+8
	strb	r5, [r3, #4]
.L41:
	ldr	r1, .L42
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #2
	strb	r3, [r4, #7]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L38
.L39:
	ldr	r2, .L42+12
	strb	r6, [r3, #4]
	b	.L41
.L43:
	.align	2
.L42:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.word	.LC3
	.size	mf_classic_poller_handler_detect_type, .-mf_classic_poller_handler_detect_type
	.section	.rodata.mf_classic_poller_handler_start.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Invalid mode selected\000"
	.section	.text.mf_classic_poller_handler_start,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_start
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_start, %function
mf_classic_poller_handler_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #128]
	mov	r4, r0
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bl	mf_classic_get_total_sectors_num
	movs	r2, #96
	strb	r0, [r4, #8]
	movs	r1, #0
	add	r0, r4, #12
	bl	memset
	movs	r3, #0
	strb	r3, [r4, #144]
	add	r2, r4, #132
	ldrd	r5, r3, [r4, #172]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #152]	@ zero_extendqisi2
	strb	r3, [r4, #9]
	subs	r2, r3, #2
	cmp	r2, #1
	mov	r5, r0
	bhi	.L45
	ldr	r1, [r4, #156]
	ldr	r0, [r4, #128]
	bl	mf_classic_copy
	ldrb	r3, [r4, #152]	@ zero_extendqisi2
	strb	r3, [r4, #26]
	movs	r3, #12
.L46:
	strb	r3, [r4, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L45:
	cmp	r3, #4
	bne	.L47
	ldr	r1, [r4, #156]
	ldr	r0, [r4, #128]
	bl	mf_classic_copy
	ldrb	r3, [r4, #152]	@ zero_extendqisi2
	strb	r3, [r4, #26]
	movs	r3, #10
	b	.L46
.L47:
	cbz	r3, .L48
	cmp	r3, #1
	beq	.L49
	ldr	ip, .L50
	.syntax unified
	sukima466:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	movs	r3, #7
	b	.L46
.L49:
	movs	r3, #2
	b	.L46
.L51:
	.align	2
.L50:
	.word	.LC4
	.size	mf_classic_poller_handler_start, .-mf_classic_poller_handler_start
	.section	.text.mf_classic_poller_handler_request_sector_trailer,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_request_sector_trailer
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_request_sector_trailer, %function
mf_classic_poller_handler_request_sector_trailer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	ldrb	r2, [r0, #8]	@ zero_extendqisi2
	cmp	r2, r3
	mov	r4, r0
	bne	.L53
	movs	r3, #21
	strb	r3, [r0, #4]
	movs	r5, #0
.L54:
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L53:
	movs	r2, #2
	strb	r2, [r0, #144]
	add	r2, r0, #132
	strb	r3, [r0, #152]
	ldrd	r5, r3, [r0, #172]
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #169]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L55
	movs	r3, #3
	strb	r3, [r4, #4]
	add	r2, r4, #13
	add	r3, r4, #153
	add	r1, r4, #169
.L56:
	ldr	r0, [r3], #4	@ unaligned
	str	r0, [r2], #4	@ unaligned
	cmp	r3, r1
	bne	.L56
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	bl	mf_classic_get_first_block_num_of_sector
	cmp	r0, #1
	it	lt
	movlt	r0, #1
	strh	r0, [r4, #30]	@ movhi
	b	.L54
.L55:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #12]
	b	.L54
	.size	mf_classic_poller_handler_request_sector_trailer, .-mf_classic_poller_handler_request_sector_trailer
	.section	.rodata.mf_classic_handler_check_write_conditions.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Not allowed to write block %d\000"
@ Furi log format
.LC6:
	.ascii	"Not allowed to read block %d\000"
	.section	.text.mf_classic_handler_check_write_conditions,"ax",%progbits
	.align	1
	.global	mf_classic_handler_check_write_conditions
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_handler_check_write_conditions, %function
mf_classic_handler_check_write_conditions:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldrb	r0, [r0, #12]	@ zero_extendqisi2
	bl	mf_classic_get_sector_trailer_num_by_sector
	ldrh	r1, [r4, #30]
	cmp	r1, r0
	bne	.L60
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #12]
	movs	r3, #2
.L69:
	strb	r3, [r4, #4]
	b	.L61
.L60:
	add	r5, r4, #13
	movs	r3, #1
	movs	r2, #0
	uxtb	r1, r1
	mov	r0, r5
	bl	mf_classic_is_allowed_access_data_block
	cbz	r0, .L62
	movs	r3, #0
.L68:
	strb	r3, [r4, #34]
.L63:
	ldrb	r2, [r4, #34]	@ zero_extendqisi2
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	movs	r3, #0
	mov	r0, r5
	bl	mf_classic_is_allowed_access_data_block
	ldrb	r2, [r4, #34]	@ zero_extendqisi2
	mov	r3, r0
	cbz	r0, .L66
	strb	r2, [r4, #33]
.L67:
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	ldrb	r2, [r4, #34]	@ zero_extendqisi2
	subs	r3, r3, r2
	it	ne
	movne	r3, #1
	strb	r3, [r4, #35]
	movs	r3, #4
	b	.L69
.L62:
	movs	r3, #1
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	mov	r2, r3
	mov	r0, r5
	bl	mf_classic_is_allowed_access_data_block
	cbz	r0, .L64
	movs	r3, #1
	b	.L68
.L64:
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	mov	r0, r5
	bl	mf_classic_is_value_block
	cbz	r0, .L65
	movs	r3, #1
	strb	r3, [r4, #32]
	b	.L63
.L65:
	ldrh	r3, [r4, #30]
	ldr	r2, .L71
.L70:
	ldr	r1, .L71+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrh	r3, [r4, #30]
	adds	r3, r3, #1
	strh	r3, [r4, #30]	@ movhi
.L61:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L66:
	clz	r2, r2
	lsrs	r2, r2, #5
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	strb	r2, [r4, #33]
	mov	r0, r5
	bl	mf_classic_is_allowed_access_data_block
	cmp	r0, #0
	bne	.L67
	ldrh	r3, [r4, #30]
	ldr	r2, .L71+8
	b	.L70
.L72:
	.align	2
.L71:
	.word	.LC5
	.word	.LC1
	.word	.LC6
	.size	mf_classic_handler_check_write_conditions, .-mf_classic_handler_check_write_conditions
	.section	.rodata.mf_classic_poller_handler_read_block.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Failed to auth to block %d\000"
@ Furi log format
.LC8:
	.ascii	"Failed to read block %d\000"
	.section	.text.mf_classic_poller_handler_read_block,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_read_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_read_block, %function
mf_classic_poller_handler_read_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r3, [r0, #33]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L74
	add	r2, r0, #13
.L75:
	movs	r1, #0
	strd	r1, r1, [sp]
	mov	r0, r4
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	bl	mf_classic_poller_auth
	cbz	r0, .L76
	ldrh	r3, [r4, #30]
	ldr	r2, .L86
.L85:
	ldr	r1, .L86+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #22
.L77:
	movs	r0, #0
	strb	r3, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L74:
	add	r2, r0, #23
	b	.L75
.L76:
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	add	r2, r4, #36
	mov	r0, r4
	bl	mf_classic_poller_read_block
	cbz	r0, .L78
	ldrh	r3, [r4, #30]
	ldr	r2, .L86+8
	b	.L85
.L78:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cbz	r3, .L80
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r3, #6
	b	.L77
.L80:
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	cbz	r3, .L81
	mov	r0, r4
	bl	mf_classic_poller_halt
.L81:
	movs	r3, #5
	b	.L77
.L87:
	.align	2
.L86:
	.word	.LC7
	.word	.LC1
	.word	.LC8
	.size	mf_classic_poller_handler_read_block, .-mf_classic_poller_handler_read_block
	.section	.rodata.mf_classic_poller_handler_write_block.str1.1,"aMS",%progbits,1
@ Furi log format
.LC9:
	.ascii	"Block %d is equal. Skip writing\000"
@ Furi log format
.LC10:
	.ascii	"Failed to auth to block %d for writing\000"
@ Furi log format
.LC11:
	.ascii	"Failed to write block %d\000"
	.section	.text.mf_classic_poller_handler_write_block,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_write_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_write_block, %function
mf_classic_poller_handler_write_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldrb	r3, [r0, #34]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L89
	add	r7, r0, #13
.L90:
	movs	r3, #3
	strb	r3, [r4, #144]
	add	r2, r4, #132
	ldrh	r3, [r4, #30]
	strb	r3, [r4, #152]
	ldm	r2, {r0, r1, r2}
	ldrd	r5, r3, [r4, #172]
	blx	r5
	ldrb	r3, [r4, #169]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L92
	add	r6, r4, #153
	mov	r1, r6
	movs	r2, #16
	add	r0, r4, #36
	bl	memcmp
	ldrh	r1, [r4, #30]
	cbnz	r0, .L93
	mov	r3, r1
	ldr	r2, .L106
	ldr	r1, .L106+4
	movs	r0, #5
	bl	furi_log_print_format
.L92:
	mov	r0, r4
	bl	mf_classic_poller_halt
	ldrh	r3, [r4, #30]
	adds	r3, r3, #1
	strh	r3, [r4, #30]	@ movhi
	mov	r0, r5
	movs	r3, #3
	strb	r3, [r4, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L89:
	add	r7, r0, #23
	b	.L90
.L93:
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	cbz	r3, .L94
	movs	r3, #0
	strd	r3, r3, [sp]
	mov	r2, r7
	ldrb	r3, [r4, #34]	@ zero_extendqisi2
	uxtb	r1, r1
	mov	r0, r4
	bl	mf_classic_poller_auth
	cbz	r0, .L94
	ldrh	r3, [r4, #30]
	ldr	r2, .L106+8
.L105:
	ldr	r1, .L106+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #22
	strb	r3, [r4, #4]
	b	.L92
.L94:
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	mov	r2, r6
	mov	r0, r4
	bl	mf_classic_poller_write_block
	cmp	r0, #0
	beq	.L92
	ldrh	r3, [r4, #30]
	ldr	r2, .L106+12
	b	.L105
.L107:
	.align	2
.L106:
	.word	.LC9
	.word	.LC1
	.word	.LC10
	.word	.LC11
	.size	mf_classic_poller_handler_write_block, .-mf_classic_poller_handler_write_block
	.section	.rodata.mf_classic_poller_handler_write_value_block.str1.1,"aMS",%progbits,1
@ Furi log format
.LC12:
	.ascii	"Unable to increment value block\000"
@ Furi log format
.LC13:
	.ascii	"Unable to decrement value block\000"
	.section	.text.mf_classic_poller_handler_write_value_block,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_write_value_block
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_write_value_block, %function
mf_classic_poller_handler_write_value_block:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, #3
	ldrh	r3, [r0, #30]
	strb	r9, [r0, #144]
	add	r2, r0, #132
	strb	r3, [r0, #152]
	sub	sp, sp, #28
	ldrd	r5, r3, [r0, #172]
	mov	r4, r0
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #169]	@ zero_extendqisi2
	str	r0, [sp, #8]
	cbz	r3, .L111
	add	r10, r4, #36
	add	fp, r4, #153
	mov	r1, fp
	movs	r2, #16
	mov	r0, r10
	bl	memcmp
	ldrh	r1, [r4, #30]
	cbnz	r0, .L110
	mov	r3, r1
	ldr	r2, .L129
	ldr	r1, .L129+4
	movs	r0, #5
	bl	furi_log_print_format
.L111:
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r3, #0
	strb	r3, [r4, #32]
	ldrh	r3, [r4, #30]
	ldr	r0, [sp, #8]
	adds	r3, r3, #1
	strh	r3, [r4, #30]	@ movhi
	movs	r3, #3
	strb	r3, [r4, #4]
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L110:
	add	r6, r4, #13
	movs	r3, #2
	movs	r2, #0
	uxtb	r1, r1
	mov	r0, r6
	bl	mf_classic_is_allowed_access_data_block
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	movs	r3, #2
	movs	r2, #1
	mov	r5, r0
	mov	r0, r6
	bl	mf_classic_is_allowed_access_data_block
	mov	r3, r9
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	movs	r2, #0
	mov	r8, r0
	mov	r0, r6
	bl	mf_classic_is_allowed_access_data_block
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	str	r0, [sp, #12]
	mov	r3, r9
	movs	r2, #1
	mov	r0, r6
	bl	mf_classic_is_allowed_access_data_block
	movs	r7, #0
	mov	r9, r0
	mov	r2, r7
	add	r1, sp, #16
	mov	r0, fp
	strd	r7, r7, [sp, #16]
	bl	mf_classic_block_to_value
	cmp	r0, #0
	beq	.L111
	mov	r2, r7
	add	r1, sp, #20
	mov	r0, r10
	bl	mf_classic_block_to_value
	cmp	r0, #0
	beq	.L111
	ldrd	r3, r1, [sp, #16]
	sub	r10, r3, r1
	cmp	r10, r7
	ble	.L112
	cbnz	r5, .L117
	cmp	r8, #0
	bne	.L114
	ldr	r2, .L129+8
.L128:
	ldr	r1, .L129+4
	movs	r0, #5
	bl	furi_log_print_format
	b	.L111
.L112:
	ldr	r2, [sp, #12]
	cbz	r2, .L115
	sub	r10, r1, r3
	movs	r5, #1
	mov	r3, r7
.L113:
	movs	r2, #0
	strd	r2, r2, [sp]
	mov	r0, r4
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	mov	r2, r6
	bl	mf_classic_poller_auth
	cmp	r0, #0
	bne	.L111
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	mov	r3, r10
	mov	r2, r5
	mov	r0, r4
	bl	mf_classic_poller_value_cmd
	cmp	r0, #0
	bne	.L111
	ldrb	r1, [r4, #30]	@ zero_extendqisi2
	mov	r0, r4
	bl	mf_classic_poller_value_transfer
	b	.L111
.L115:
	cmp	r9, #0
	beq	.L116
	sub	r10, r1, r3
	movs	r5, #1
.L114:
	add	r6, r4, #23
	movs	r3, #1
	b	.L113
.L116:
	ldr	r2, .L129+12
	b	.L128
.L117:
	mov	r5, r7
	mov	r3, r7
	b	.L113
.L130:
	.align	2
.L129:
	.word	.LC9
	.word	.LC1
	.word	.LC12
	.word	.LC13
	.size	mf_classic_poller_handler_write_value_block, .-mf_classic_poller_handler_write_value_block
	.section	.rodata.mf_classic_poller_handler_analyze_backdoor.str1.1,"aMS",%progbits,1
@ Furi log format
.LC14:
	.ascii	"Trying backdoor v%d\000"
@ Furi log format
.LC15:
	.ascii	"No backdoor identified\000"
@ Furi log format
.LC16:
	.ascii	"Backdoor identified: v%d\000"
.LC17:
	.ascii	"New backdoor: please report!\000"
	.section	.text.mf_classic_poller_handler_analyze_backdoor,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_analyze_backdoor
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_analyze_backdoor, %function
mf_classic_poller_handler_analyze_backdoor:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r8, .L155+16
	movs	r3, #1
	mov	r5, r0
	strb	r3, [r0, #27]
	mov	r9, #0
	mov	r7, r8
	add	r6, r0, #13
.L133:
	movs	r2, #6
	mov	r1, r8
	mov	r0, r6
	bl	memcmp
	mov	r4, r9
	add	r9, r9, #1
	cbz	r0, .L132
	cmp	r9, #3
	add	r8, r8, #7
	bne	.L133
	movs	r4, #2
.L132:
	adds	r4, r4, #1
	movs	r3, #3
	udiv	r3, r4, r3
	add	r3, r3, r3, lsl #1
	subs	r4, r4, r3
	rsb	fp, r4, r4, lsl #3
	add	r10, r7, fp
	ldr	r2, .L155
	ldrb	r9, [r10, #6]	@ zero_extendqisi2
	ldr	r1, .L155+4
	add	r8, r9, #-1
	uxtb	r8, r8
	mov	r3, r8
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r7, fp]	@ unaligned
	str	r3, [r5, #13]	@ unaligned
	ldrh	r3, [r10, #4]	@ unaligned
	strh	r3, [r6, #4]	@ unaligned
	movs	r2, #1
	movs	r3, #0
	strd	r3, r2, [sp]
	mov	r1, r3
	mov	r2, r6
	mov	r0, r5
	bl	mf_classic_poller_auth
	cbnz	r4, .L134
	cmp	r0, #2
	beq	.L135
	cmp	r0, #5
	bne	.L136
.L135:
	ldr	r2, .L155+8
	ldr	r1, .L155+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #1
	strb	r3, [r5, #25]
.L137:
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	uxtb	r6, r4
	cmp	r3, r6
	bhi	.L141
	movs	r3, #12
	b	.L154
.L141:
	ldr	r0, [r5, #128]
	movs	r2, #0
	mov	r1, r6
	bl	mf_classic_is_key_found
	cbz	r0, .L138
.L140:
	movs	r3, #26
.L154:
	strb	r3, [r5, #4]
.L139:
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L138:
	ldr	r0, [r5, #128]
	movs	r2, #1
	mov	r1, r6
	bl	mf_classic_is_key_found
	adds	r4, r4, #1
	cmp	r0, #0
	beq	.L137
	b	.L140
.L136:
	cmp	r0, #0
	bne	.L139
.L142:
	mov	r3, r8
	ldr	r2, .L155+12
	ldr	r1, .L155+4
	movs	r0, #4
	bl	furi_log_print_format
	strb	r9, [r5, #25]
	movs	r3, #11
	b	.L154
.L134:
	cmp	r0, #0
	beq	.L142
	cmp	r0, #3
	bne	.L139
	cmp	r4, #2
	bne	.L139
	ldr	ip, .L155+20
	.syntax unified
	sukima1261:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L156:
	.align	2
.L155:
	.word	.LC14
	.word	.LC1
	.word	.LC15
	.word	.LC16
	.word	mf_classic_backdoor_keys
	.word	.LC17
	.size	mf_classic_poller_handler_analyze_backdoor, .-mf_classic_poller_handler_analyze_backdoor
	.section	.text.mf_classic_poller_handle_data_update,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handle_data_update, %function
mf_classic_poller_handle_data_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	add	r2, r0, #153
	add	r1, r0, #152
	ldr	r0, [r0, #128]
	bl	mf_classic_get_read_sectors_and_keys
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	strb	r3, [r4, #154]
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	strb	r3, [r4, #155]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	strb	r3, [r4, #156]
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	strb	r3, [r4, #157]
	ldrh	r3, [r4, #38]
	strh	r3, [r4, #158]	@ movhi
	ldrh	r3, [r4, #106]
	strh	r3, [r4, #160]	@ movhi
	movs	r3, #6
	strb	r3, [r4, #144]
	ldrd	r5, r3, [r4, #172]
	adds	r4, r4, #132
	ldm	r4, {r0, r1, r2}
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
	.size	mf_classic_poller_handle_data_update, .-mf_classic_poller_handle_data_update
	.section	.rodata.mf_classic_poller_handler_backdoor_read_sector.str1.1,"aMS",%progbits,1
@ Furi log format
.LC18:
	.ascii	"Failed to authenticate with backdoor ke"
	.ascii	"y for sector %d\000"
	.section	.text.mf_classic_poller_handler_backdoor_read_sector,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_backdoor_read_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_backdoor_read_sector, %function
mf_classic_poller_handler_backdoor_read_sector:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	sub	sp, sp, #28
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	ldrb	r0, [r4, #22]	@ zero_extendqisi2
	bl	mf_classic_get_sector_by_block
	mov	r5, r0
	bl	mf_classic_get_blocks_num_in_sector
	mov	r9, r0
	mov	r0, r5
	bl	mf_classic_get_first_block_num_of_sector
	ldrh	r3, [r4, #22]
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	cmp	r3, r2, lsl #2
	mov	r8, r0
	mov	r3, #0
	blt	.L159
	strh	r3, [r4, #22]	@ movhi
	movs	r3, #26
	strb	r3, [r4, #4]
.L160:
	movs	r0, #0
.L162:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L159:
	movs	r2, #1
	strd	r3, r2, [sp]
	mov	r1, r0
	add	r2, r4, #13
	mov	r0, r4
	bl	mf_classic_poller_auth
	mov	r6, r0
	cbz	r0, .L161
	ldr	r2, .L168
	mov	r3, r5
.L167:
	ldr	r1, .L168+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L160
.L164:
	add	r7, r7, r8
	uxtb	r7, r7
	add	r2, sp, #8
	mov	r1, r7
	mov	r0, r4
	bl	mf_classic_poller_read_block
	adds	r6, r6, #1
	cbz	r0, .L163
	ldr	r2, .L168+8
	mov	r3, r7
	b	.L167
.L163:
	ldr	r0, [r4, #128]
	add	r2, sp, #8
	mov	r1, r7
	bl	mf_classic_set_block_read
.L161:
	uxtb	r7, r6
	cmp	r7, r9
	bcc	.L164
	adds	r5, r5, #1
	uxtb	r5, r5
	mov	r0, r5
	bl	mf_classic_get_first_block_num_of_sector
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	strh	r0, [r4, #22]	@ movhi
	cmp	r3, r5
	bls	.L165
	mov	r0, r5
	bl	mf_classic_get_blocks_num_in_sector
	mov	r0, r5
	bl	mf_classic_get_first_block_num_of_sector
.L165:
	mov	r0, r4
	bl	mf_classic_poller_halt
	mov	r0, r4
	bl	mf_classic_poller_handle_data_update
	b	.L162
.L169:
	.align	2
.L168:
	.word	.LC18
	.word	.LC1
	.word	.LC8
	.size	mf_classic_poller_handler_backdoor_read_sector, .-mf_classic_poller_handler_backdoor_read_sector
	.section	.rodata.mf_classic_poller_handler_auth_a.str1.1,"aMS",%progbits,1
@ Furi log format
.LC19:
	.ascii	"Auth to block %d with key A: %06llx\000"
@ Furi log format
.LC20:
	.ascii	"Key A found\000"
	.section	.text.mf_classic_poller_handler_auth_a,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_auth_a
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_auth_a, %function
mf_classic_poller_handler_auth_a:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldrb	r1, [r0, #12]	@ zero_extendqisi2
	ldr	r0, [r0, #128]
	movs	r2, #0
	bl	mf_classic_is_key_found
	mov	r5, r0
	cbz	r0, .L171
.L180:
	ldrb	r3, [r4, #26]	@ zero_extendqisi2
	cmp	r3, #3
	ite	eq
	moveq	r3, #12
	movne	r3, #15
	movs	r0, #0
.L173:
	strb	r3, [r4, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L171:
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	bl	mf_classic_get_first_block_num_of_sector
	add	r9, r4, #13
	mov	r6, r0
	movs	r1, #6
	mov	r0, r9
	bl	bit_lib_bytes_to_num_be
	ldr	r2, .L182
	strd	r0, r1, [sp]
	mov	r3, r6
	mov	r8, r0
	mov	r7, r1
	movs	r0, #5
	ldr	r1, .L182+4
	bl	furi_log_print_format
	strd	r5, r5, [sp]
	mov	r3, r5
	mov	r2, r9
	mov	r1, r6
	mov	r0, r4
	bl	mf_classic_poller_auth
	mov	r5, r0
	cbnz	r0, .L174
	ldr	r2, .L182+8
	ldr	r1, .L182+4
	movs	r0, #4
	bl	furi_log_print_format
	strd	r8, r7, [sp]
	mov	r2, r5
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	bl	mf_classic_set_key_found
	mov	r0, r4
	bl	mf_classic_poller_handle_data_update
	movs	r3, #1
	strb	r3, [r4, #21]
	strb	r5, [r4, #19]
	strh	r6, [r4, #22]	@ movhi
	movs	r3, #13
	b	.L173
.L174:
	mov	r0, r4
	bl	mf_classic_poller_halt
	b	.L180
.L183:
	.align	2
.L182:
	.word	.LC19
	.word	.LC1
	.word	.LC20
	.size	mf_classic_poller_handler_auth_a, .-mf_classic_poller_handler_auth_a
	.section	.rodata.mf_classic_poller_handler_auth_b.str1.1,"aMS",%progbits,1
@ Furi log format
.LC21:
	.ascii	"Auth to block %d with key B: %06llx\000"
@ Furi log format
.LC22:
	.ascii	"Key B found\000"
	.section	.text.mf_classic_poller_handler_auth_b,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_auth_b
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_auth_b, %function
mf_classic_poller_handler_auth_b:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldrb	r1, [r0, #12]	@ zero_extendqisi2
	ldr	r0, [r0, #128]
	movs	r2, #1
	bl	mf_classic_is_key_found
	mov	r5, r0
	cbz	r0, .L185
	ldrb	r3, [r4, #26]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L186
.L192:
	movs	r3, #12
.L191:
	movs	r0, #0
	b	.L187
.L186:
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	movs	r2, #0
	bl	mf_classic_is_key_found
	cmp	r0, #0
	beq	.L192
	movs	r3, #9
	b	.L191
.L185:
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	bl	mf_classic_get_first_block_num_of_sector
	add	r9, r4, #13
	mov	r6, r0
	movs	r1, #6
	mov	r0, r9
	bl	bit_lib_bytes_to_num_be
	ldr	r2, .L193
	strd	r0, r1, [sp]
	mov	r3, r6
	mov	r8, r0
	mov	r7, r1
	movs	r0, #5
	ldr	r1, .L193+4
	bl	furi_log_print_format
	strd	r5, r5, [sp]
	movs	r3, #1
	mov	r2, r9
	mov	r1, r6
	mov	r0, r4
	bl	mf_classic_poller_auth
	cbnz	r0, .L189
	ldr	r2, .L193+8
	ldr	r1, .L193+4
	movs	r0, #4
	bl	furi_log_print_format
	strd	r8, r7, [sp]
	movs	r2, #1
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	bl	mf_classic_set_key_found
	mov	r0, r4
	bl	mf_classic_poller_handle_data_update
	movs	r3, #1
	strb	r3, [r4, #19]
	strb	r3, [r4, #21]
	strh	r6, [r4, #22]	@ movhi
	movs	r3, #13
.L187:
	strb	r3, [r4, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L189:
	mov	r0, r4
	bl	mf_classic_poller_halt
	b	.L192
.L194:
	.align	2
.L193:
	.word	.LC21
	.word	.LC1
	.word	.LC22
	.size	mf_classic_poller_handler_auth_b, .-mf_classic_poller_handler_auth_b
	.section	.rodata.mf_classic_poller_handler_key_reuse_auth_key_a.str1.1,"aMS",%progbits,1
@ Furi log format
.LC23:
	.ascii	"Key attack auth to block %d with key A:"
	.ascii	" %06llx\000"
	.section	.text.mf_classic_poller_handler_key_reuse_auth_key_a,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_key_reuse_auth_key_a
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_key_reuse_auth_key_a, %function
mf_classic_poller_handler_key_reuse_auth_key_a:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldrb	r1, [r0, #24]	@ zero_extendqisi2
	ldr	r0, [r0, #128]
	movs	r2, #0
	bl	mf_classic_is_key_found
	mov	r5, r0
	cmp	r0, #0
	bne	.L196
	ldrb	r0, [r4, #24]	@ zero_extendqisi2
	bl	mf_classic_get_first_block_num_of_sector
	add	r7, r4, #13
	mov	r6, r0
	movs	r1, #6
	mov	r0, r7
	bl	bit_lib_bytes_to_num_be
	ldr	r2, .L199
	strd	r0, r1, [sp]
	mov	r3, r6
	mov	r9, r0
	mov	r8, r1
	movs	r0, #5
	ldr	r1, .L199+4
	bl	furi_log_print_format
	mov	r2, r7
	strd	r5, r5, [sp]
	mov	r3, r5
	mov	r1, r6
	mov	r0, r4
	bl	mf_classic_poller_auth
	mov	r7, r0
	cbnz	r0, .L197
	ldr	r2, .L199+8
	ldr	r1, .L199+4
	movs	r0, #4
	bl	furi_log_print_format
	strd	r9, r8, [sp]
	mov	r2, r7
	ldrb	r1, [r4, #24]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	bl	mf_classic_set_key_found
	mov	r0, r4
	bl	mf_classic_poller_handle_data_update
	movs	r3, #1
	strb	r3, [r4, #21]
	strb	r7, [r4, #19]
	strh	r6, [r4, #22]	@ movhi
	movs	r3, #20
.L198:
	strb	r3, [r4, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L197:
	mov	r0, r4
	bl	mf_classic_poller_halt
	strb	r5, [r4, #21]
.L196:
	movs	r3, #16
	movs	r0, #0
	b	.L198
.L200:
	.align	2
.L199:
	.word	.LC23
	.word	.LC1
	.word	.LC20
	.size	mf_classic_poller_handler_key_reuse_auth_key_a, .-mf_classic_poller_handler_key_reuse_auth_key_a
	.section	.rodata.mf_classic_poller_handler_key_reuse_auth_key_b.str1.1,"aMS",%progbits,1
@ Furi log format
.LC24:
	.ascii	"Key attack auth to block %d with key B:"
	.ascii	" %06llx\000"
	.section	.text.mf_classic_poller_handler_key_reuse_auth_key_b,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_key_reuse_auth_key_b
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_key_reuse_auth_key_b, %function
mf_classic_poller_handler_key_reuse_auth_key_b:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldrb	r1, [r0, #24]	@ zero_extendqisi2
	ldr	r0, [r0, #128]
	movs	r2, #1
	bl	mf_classic_is_key_found
	mov	r5, r0
	cmp	r0, #0
	bne	.L202
	ldrb	r0, [r4, #24]	@ zero_extendqisi2
	bl	mf_classic_get_first_block_num_of_sector
	add	r9, r4, #13
	mov	r6, r0
	movs	r1, #6
	mov	r0, r9
	bl	bit_lib_bytes_to_num_be
	ldr	r2, .L205
	strd	r0, r1, [sp]
	mov	r3, r6
	mov	r8, r0
	mov	r7, r1
	movs	r0, #5
	ldr	r1, .L205+4
	bl	furi_log_print_format
	strd	r5, r5, [sp]
	movs	r3, #1
	mov	r2, r9
	mov	r1, r6
	mov	r0, r4
	bl	mf_classic_poller_auth
	cbnz	r0, .L203
	ldr	r2, .L205+8
	ldr	r1, .L205+4
	movs	r0, #4
	bl	furi_log_print_format
	strd	r8, r7, [sp]
	movs	r2, #1
	ldrb	r1, [r4, #24]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	bl	mf_classic_set_key_found
	mov	r0, r4
	bl	mf_classic_poller_handle_data_update
	movs	r3, #1
	strb	r3, [r4, #19]
	strb	r3, [r4, #21]
	strh	r6, [r4, #22]	@ movhi
	movs	r3, #20
.L204:
	strb	r3, [r4, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L203:
	mov	r0, r4
	bl	mf_classic_poller_halt
	strb	r5, [r4, #21]
.L202:
	movs	r3, #16
	movs	r0, #0
	b	.L204
.L206:
	.align	2
.L205:
	.word	.LC24
	.word	.LC1
	.word	.LC22
	.size	mf_classic_poller_handler_key_reuse_auth_key_b, .-mf_classic_poller_handler_key_reuse_auth_key_b
	.section	.rodata.mf_classic_poller_handler_nested_analyze_prng.str1.1,"aMS",%progbits,1
@ Furi log format
.LC25:
	.ascii	"Detected Hard PRNG\000"
@ Furi log format
.LC26:
	.ascii	"Detected Weak PRNG\000"
	.section	.text.mf_classic_poller_handler_nested_analyze_prng,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_nested_analyze_prng
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_nested_analyze_prng, %function
mf_classic_poller_handler_nested_analyze_prng:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r6, #0
	mov	r4, r0
	mov	r5, r6
	movs	r7, #20
.L208:
	ldr	r3, [r4, #44]
	uxtb	r2, r6
	cmp	r2, r3
	bcc	.L210
	cmp	r5, #2
	itete	hi
	movhi	r3, #3
	movls	r3, #2
	strbhi	r3, [r4, #48]
	strbls	r3, [r4, #48]
	ite	hi
	ldrhi	r2, .L214
	ldrls	r2, .L214+4
	ldr	r1, .L214+8
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #26
	strb	r3, [r4, #4]
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
.L210:
	ldr	r3, [r4, #40]
	mla	r3, r7, r2, r3
	ldr	r0, [r3, #8]
	bl	crypto1_is_weak_prng_nonce
	cbnz	r0, .L209
	adds	r5, r5, #1
	uxtb	r5, r5
.L209:
	adds	r6, r6, #1
	b	.L208
.L215:
	.align	2
.L214:
	.word	.LC25
	.word	.LC26
	.word	.LC1
	.size	mf_classic_poller_handler_nested_analyze_prng, .-mf_classic_poller_handler_nested_analyze_prng
	.section	.text.add_nested_nonce,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	add_nested_nonce, %function
add_nested_nonce:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r3
	ldr	r3, [r0, #4]
	mov	r4, r0
	mov	r8, r1
	mov	r7, r2
	cbnz	r3, .L217
	movs	r0, #20
	bl	malloc
.L218:
	cbz	r0, .L219
	ldr	r3, [r4, #4]
	str	r0, [r4]
	movs	r2, #20
	muls	r2, r3, r2
	adds	r5, r0, r2
	str	r8, [r0, r2]
	ldr	r2, [sp, #24]
	str	r2, [r5, #12]
	ldrb	r2, [sp, #28]	@ zero_extendqisi2
	strb	r2, [r5, #16]
	adds	r3, r3, #1
	ldrh	r2, [sp, #32]
	strb	r7, [r5, #4]
	str	r6, [r5, #8]
	strh	r2, [r5, #18]	@ movhi
	movs	r0, #1
	str	r3, [r4, #4]
.L219:
	pop	{r4, r5, r6, r7, r8, pc}
.L217:
	movs	r1, #20
	mla	r1, r3, r1, r1
	ldr	r0, [r0]
	bl	realloc
	b	.L218
	.size	add_nested_nonce, .-add_nested_nonce
	.section	.rodata.mf_classic_poller_handler_nested_collect_nt.str1.1,"aMS",%progbits,1
@ Furi log format
.LC27:
	.ascii	"Failed to collect nt\000"
@ Furi log format
.LC28:
	.ascii	"nt: %02x%02x%02x%02x\000"
	.section	.text.mf_classic_poller_handler_nested_collect_nt,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_nested_collect_nt
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_nested_collect_nt, %function
mf_classic_poller_handler_nested_collect_nt:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #24
	movs	r2, #0
	str	r2, [sp]
	add	r3, sp, #20
	mov	r1, r2
	mov	r4, r0
	str	r2, [sp, #20]
	bl	mf_classic_poller_get_nt
	mov	r5, r0
	cbz	r0, .L222
	movs	r3, #1
	ldr	r2, .L224
	ldr	r1, .L224+4
	strb	r3, [r4, #48]
	movs	r0, #2
	bl	furi_log_print_format
.L223:
	movs	r3, #26
	movs	r0, #1
	strb	r3, [r4, #4]
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L222:
	ldrb	r3, [sp, #23]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [sp, #22]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r2, .L224+8
	ldr	r1, .L224+4
	str	r3, [sp]
	movs	r0, #6
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	bl	furi_log_print_format
	movs	r1, #4
	add	r0, sp, #20
	bl	bit_lib_bytes_to_num_be
	ldr	r3, [r4, #128]
	mov	r6, r0
	ldr	r0, [r3]
	bl	iso14443_3a_get_cuid
	strd	r5, r5, [sp, #4]
	mov	r1, r0
	str	r5, [sp]
	mov	r3, r6
	mov	r2, r5
	add	r0, r4, #40
	bl	add_nested_nonce
	cmp	r0, #0
	bne	.L223
	movs	r3, #1
	strb	r3, [r4, #48]
	b	.L223
.L225:
	.align	2
.L224:
	.word	.LC27
	.word	.LC1
	.word	.LC28
	.size	mf_classic_poller_handler_nested_collect_nt, .-mf_classic_poller_handler_nested_collect_nt
	.section	.rodata.mf_classic_poller_handler_nested_calibrate.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"true\000"
.LC30:
	.ascii	"false\000"
@ Furi log format
.LC31:
	.ascii	"Failed to perform full authentication\000"
@ Furi log format
.LC32:
	.ascii	"Full authentication successful\000"
@ Furi log format
.LC33:
	.ascii	"Failed to perform nested authentication"
	.ascii	" for static encrypted tag\000"
@ Furi log format
.LC34:
	.ascii	"Static encrypted tag calibrated. Decryp"
	.ascii	"ted nonce: %08lx\000"
@ Furi log format
.LC35:
	.ascii	"Failed to perform nested authentication"
	.ascii	" %u\000"
@ Furi log format
.LC36:
	.ascii	"Static encrypted nonce detected\000"
@ Furi log format
.LC37:
	.ascii	"Calculating distance between nonces\000"
@ Furi log format
.LC38:
	.ascii	"nt_enc (plain) %08lx\000"
@ Furi log format
.LC39:
	.ascii	"dist from nt prev: %i\000"
@ Furi log format
.LC40:
	.ascii	"Failed to find distance for nt_enc %08l"
	.ascii	"x\000"
@ Furi log format
.LC41:
	.ascii	"using key %06llx and uid %08lx, nt_prev"
	.ascii	" is %08lx\000"
@ Furi log format
.LC42:
	.ascii	"Calibration completed: min=%u max=%u st"
	.ascii	"atic=%s\000"
	.section	.text.mf_classic_poller_handler_nested_calibrate,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_nested_calibrate
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_nested_calibrate, %function
mf_classic_poller_handler_nested_calibrate:
	@ args = 0, pretend = 0, frame = 168
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #188
	mov	r4, r0
	movs	r2, #40
	movs	r1, #0
	add	r0, sp, #60
	bl	memset
	movs	r6, #0
	movw	r3, #65535
	strh	r3, [r4, #58]	@ movhi
	strh	r6, [r4, #60]	@ movhi
	ldrb	r0, [r4, #37]	@ zero_extendqisi2
	bl	mf_classic_get_first_block_num_of_sector
	ldr	r3, [r4, #128]
	str	r0, [sp, #20]
	ldr	r0, [r3]
	bl	iso14443_3a_get_cuid
	add	r5, sp, #36
	movs	r7, #24
	mov	r1, r6
	str	r0, [sp, #16]
	mov	r2, r7
	mov	r0, r5
	bl	memset
	ldrb	r8, [r4, #25]	@ zero_extendqisi2
	ldr	r1, [sp, #20]
	subs	r8, r8, #1
	it	ne
	movne	r8, #1
	strd	r5, r8, [sp]
	add	r9, r4, #29
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	mov	r2, r9
	mov	r0, r4
	bl	mf_classic_poller_auth
	add	fp, r4, #12
	mov	r6, r0
	cbz	r0, .L227
	ldr	r2, .L269
	ldr	r1, .L269+4
	movs	r0, #2
	bl	furi_log_print_format
	strb	r7, [r4, #4]
.L228:
	movs	r0, #0
.L240:
	add	sp, sp, #188
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L227:
	ldr	r2, .L269+8
	ldr	r1, .L269+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r1, #4
	add	r0, sp, #44
	bl	bit_lib_bytes_to_num_be
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	str	r0, [sp, #24]
	cmp	r3, #0
	beq	.L259
	ldrb	r10, [r4, #25]	@ zero_extendqisi2
	cmp	r10, #4
	bne	.L259
	ldrh	r0, [r4, #38]
	ubfx	r0, r0, #2, #8
	bl	mf_classic_get_first_block_num_of_sector
	ldrh	r3, [r4, #38]
	str	r5, [sp]
	mov	r1, r0
	strd	r8, r6, [sp, #4]
	ubfx	r3, r3, #1, #1
	mov	r2, r9
	mov	r0, r4
	bl	mf_classic_poller_auth_nested
	mov	r5, r0
	cbz	r0, .L230
	ldr	r2, .L269+12
	ldr	r1, .L269+4
	movs	r0, #2
	bl	furi_log_print_format
.L231:
	strb	r7, [r4, #4]
	movs	r0, #1
	b	.L240
.L230:
	mov	r1, r10
	add	r0, sp, #44
	bl	bit_lib_bytes_to_num_be
	ldrb	r3, [fp, #22]	@ zero_extendqisi2
	ldrb	r2, [fp, #21]	@ zero_extendqisi2
	orr	r2, r2, r3, lsl #8
	mov	r3, r5
	bfi	r3, r2, #0, #16
	mov	r1, r0
	ldr	r2, [fp, #17]	@ unaligned
	mov	r6, r0
	ldr	r0, [sp, #16]
	bl	crypto1_decrypt_nt_enc
	movs	r3, #1
	str	r0, [r4, #52]
	strb	r3, [r4, #56]
	ldr	r2, .L269+16
	ldr	r1, .L269+4
	mov	r3, r6
	movs	r0, #5
	bl	furi_log_print_format
	movs	r7, #26
	b	.L231
.L259:
	mov	r5, r6
	mov	r7, r6
	mov	r10, #0
.L234:
	strd	r8, r10, [sp, #4]
	add	r3, sp, #36
	str	r3, [sp]
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	ldr	r1, [sp, #20]
	mov	r2, r9
	mov	r0, r4
	bl	mf_classic_poller_auth_nested
	cmp	r0, #0
	beq	.L232
	ldr	r2, .L269+20
	ldr	r1, .L269+4
	mov	r3, r7
	movs	r0, #2
	bl	furi_log_print_format
.L233:
	adds	r7, r7, #1
	cmp	r7, #21
	bne	.L234
	movs	r3, #0
	add	r0, sp, #100
	mov	r2, r3
	mov	r1, r3
.L235:
	cmp	r5, r3
	bgt	.L238
	ldrb	r5, [r4, #49]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L237
	ldr	r2, .L269+24
	ldr	r1, .L269+4
	ldr	r8, [sp, #24]
	movs	r0, #5
	bl	furi_log_print_format
	movs	r1, #6
	mov	r0, r9
	bl	bit_lib_bytes_to_num_be
	strd	r0, r1, [sp, #24]
	mov	r10, #1
.L244:
	add	r3, sp, #100
	ldrb	r1, [fp, #22]	@ zero_extendqisi2
	ldr	r3, [r3, r10, lsl #2]
	str	r3, [sp, #20]
	ldrb	r3, [fp, #21]	@ zero_extendqisi2
	ldr	r2, [fp, #17]	@ unaligned
	orr	r3, r3, r1, lsl #8
	ldrd	r0, r1, [sp, #16]
	bl	crypto1_decrypt_nt_enc
	movs	r7, #0
	mov	r9, r0
.L243:
	mov	r1, r7
	mov	r0, r8
	bl	crypto1_prng_successor
	cmp	r9, r0
	bne	.L241
	ldr	r2, .L269+28
	ldr	r1, .L269+4
	mov	r3, r9
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r2, .L269+32
	ldr	r1, .L269+4
	mov	r3, r7
	movs	r0, #5
	bl	furi_log_print_format
	add	r2, sp, #184
	adds	r3, r5, #1
	add	r5, r2, r5, lsl #1
	mov	r8, r9
	strh	r7, [r5, #-124]	@ movhi
	uxtb	r5, r3
.L242:
	add	r10, r10, #1
	cmp	r10, #21
	bne	.L244
	cmp	r5, #0
	bne	.L261
.L246:
	movs	r3, #1
	strb	r3, [r4, #56]
	movs	r3, #26
	strb	r3, [r4, #4]
	mov	r0, r4
	bl	mf_classic_poller_halt
	ldrh	r0, [r4, #60]
	ldrh	r3, [r4, #58]
	ldr	r1, .L269+36
	ldr	r4, .L269+40
	subs	r2, r0, #3
	subs	r2, r2, r3
	uxth	r2, r2
	cmp	r2, #3
	it	ls
	movls	r1, r4
	strd	r0, r1, [sp]
	ldr	r2, .L269+44
	ldr	r1, .L269+4
	movs	r0, #5
	bl	furi_log_print_format
	b	.L228
.L232:
	movs	r1, #4
	add	r0, sp, #44
	bl	bit_lib_bytes_to_num_be
	add	r3, sp, #100
	adds	r5, r5, #1
	str	r0, [r3, r7, lsl #2]
	uxtb	r5, r5
	b	.L233
.L238:
	ldr	r7, [r0], #4
	cmp	r7, r1
	bne	.L260
	adds	r2, r2, #1
	cmp	r2, #4
	bne	.L236
	movs	r3, #1
	strb	r3, [r4, #49]
.L237:
	ldr	r2, .L269+48
	ldr	r1, .L269+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #1
	strb	r3, [r4, #56]
	movs	r3, #26
	strb	r3, [r4, #4]
	b	.L228
.L260:
	mov	r1, r7
	movs	r2, #0
.L236:
	adds	r3, r3, #1
	b	.L235
.L241:
	adds	r7, r7, #1
	movw	r3, #65535
	cmp	r7, r3
	bne	.L243
	ldr	r3, [sp, #20]
	ldr	r2, .L269+52
	ldr	r1, .L269+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [sp, #16]
	str	r3, [sp, #8]
	ldr	r3, [sp, #24]
	str	r3, [sp]
	ldr	r3, [sp, #28]
	ldr	r2, .L269+56
	ldr	r1, .L269+4
	str	r8, [sp, #12]
	str	r3, [sp, #4]
	movs	r0, #2
	bl	furi_log_print_format
	b	.L242
.L270:
	.align	2
.L269:
	.word	.LC31
	.word	.LC1
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC30
	.word	.LC29
	.word	.LC42
	.word	.LC36
	.word	.LC40
	.word	.LC41
	.word	0
.L248:
	add	r7, sp, #184
	add	ip, r7, r3, lsl #1
	add	r8, sp, #184
	adds	r3, r3, #1
	add	r3, r8, r3, lsl #1
	ldrh	r7, [ip, #-124]
	ldrh	r8, [r3, #-124]
	cmp	r7, r8
	it	hi
	strhhi	r8, [ip, #-124]	@ movhi
	add	r0, r0, #1
	it	hi
	strhhi	r7, [r3, #-124]	@ movhi
.L249:
	uxtb	r3, r0
	cmp	r3, r2
	blt	.L248
	adds	r1, r1, #1
.L245:
	uxtb	r3, r1
	cmp	r3, lr
	blt	.L262
	and	r3, r5, #254
	adds	r3, r3, #184
	add	r3, sp, r3
	lsls	r1, r5, #31
	ldrh	r3, [r3, #-124]
	lsr	r2, r5, #1
	bmi	.L250
	add	r1, sp, #184
	add	r2, r1, r2, lsl #1
	ldrh	r2, [r2, #-126]
	add	r3, r3, r2
	lsrs	r3, r3, #1
.L250:
	vldr.32	s14, .L269+60
	add	r1, sp, #60
	mov	r7, r1
	movs	r2, #0
	vmov.f32	s13, s14
.L251:
	ldrh	r0, [r7], #2
	vmov	s15, r0	@ int
	mov	r0, r2
	adds	r2, r2, #1
	vcvt.f32.s32	s12, s15
	uxtb	r2, r2
	vcvt.f32.u32	s15, s15
	cmp	r5, r2
	vfma.f32	s14, s12, s15
	vadd.f32	s13, s13, s12
	bne	.L251
	vmov	s15, r5	@ int
	vcvt.f32.s32	s15, s15
	vdiv.f32	s12, s13, s15
	vdiv.f32	s13, s14, s15
	vmov.f32	s15, s13
	vfms.f32	s15, s12, s12
	vsqrt.f32	s13, s15
	vmov.f32	s15, #3.0e+0
	vmul.f32	s13, s13, s15
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
.L256:
	ldrh	r3, [r1], #2
	ldrh	r2, [r4, #58]
	vmov	s14, r3	@ int
	vcvt.f32.u32	s14, s14
	vsub.f32	s14, s14, s15
	vabs.f32	s14, s14
	vcmpe.f32	s14, s13
	vmrs	APSR_nzcv, FPSCR
	bhi	.L253
	cmp	r3, r2
	ldrh	r2, [r4, #60]
	it	cc
	strhcc	r3, [r4, #58]	@ movhi
	cmp	r2, r3
	it	cc
	strhcc	r3, [r4, #60]	@ movhi
.L253:
	adds	r3, r6, #1
	cmp	r6, r0
	uxtb	r3, r3
	bne	.L263
	ldrh	r3, [r4, #58]
	cmp	r3, #3
	it	cc
	movcc	r3, #3
	subs	r3, r3, #3
	strh	r3, [r4, #58]	@ movhi
	ldrh	r3, [r4, #60]
	adds	r3, r3, #3
	strh	r3, [r4, #60]	@ movhi
	b	.L246
.L262:
	subs	r3, r5, r3
	movs	r0, #0
	subs	r2, r3, #1
	b	.L249
.L261:
	movs	r1, #0
	add	lr, r5, #-1
	b	.L245
.L263:
	mov	r6, r3
	b	.L256
	.size	mf_classic_poller_handler_nested_calibrate, .-mf_classic_poller_handler_nested_calibrate
	.section	.rodata.mf_classic_poller_handler_nested_collect_nt_enc.str1.1,"aMS",%progbits,1
.LC43:
	.ascii	"A\000"
.LC44:
	.ascii	"B\000"
@ Furi log format
.LC45:
	.ascii	"Failed to collect sufficient nt_enc val"
	.ascii	"ues\000"
@ Furi log format
.LC46:
	.ascii	"Duplicate nonce, dismissing collection "
	.ascii	"attempt\000"
@ Furi log format
.LC47:
	.ascii	"Ambiguous nonce, dismissing collection "
	.ascii	"attempt\000"
@ Furi log format
.LC48:
	.ascii	"Failed to add nested nonce to array. OO"
	.ascii	"M?\000"
@ Furi log format
.LC49:
	.ascii	"Target: %u (nonce pair %u, key type %s,"
	.ascii	" block %u)\000"
@ Furi log format
.LC50:
	.ascii	"cuid: %08lx\000"
@ Furi log format
.LC51:
	.ascii	"nt_enc: %08lx\000"
@ Furi log format
.LC52:
	.ascii	"parity: %u%u%u%u\000"
@ Furi log format
.LC53:
	.ascii	"nt_enc prev: %08lx\000"
@ Furi log format
.LC54:
	.ascii	"nt_enc prev decrypted: %08lx\000"
	.section	.text.mf_classic_poller_handler_nested_collect_nt_enc,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_nested_collect_nt_enc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_nested_collect_nt_enc, %function
mf_classic_poller_handler_nested_collect_nt_enc:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #76
	add	r7, sp, #16
	mov	r4, r0
	ldrb	r0, [r0, #37]	@ zero_extendqisi2
	str	sp, [r7, #8]
	bl	mf_classic_get_first_block_num_of_sector
	ldr	r3, [r4, #128]
	mov	r10, r0
	ldr	r0, [r3]
	bl	iso14443_3a_get_cuid
	movs	r2, #24
	str	r0, [r7, #20]
	movs	r1, #0
	add	r0, r7, #32
	bl	memset
	ldrb	r5, [r4, #25]	@ zero_extendqisi2
	ldrb	r9, [r4, #48]	@ zero_extendqisi2
	ldrh	r3, [r4, #38]
	subs	r5, r5, #1
	it	ne
	movne	r5, #1
	cmp	r9, #2
	bne	.L272
	and	r2, r3, #1
	ubfx	r0, r3, #2, #8
	and	r3, r3, #3
	str	r3, [r7, #12]
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	str	r2, [r7, #16]
	cmp	r3, #0
	bne	.L295
	ldrb	r8, [r4, #62]	@ zero_extendqisi2
	add	r8, r8, #2
	add	r8, r8, r2
	uxtb	r8, r8
.L303:
	str	r9, [r7, #24]
	b	.L273
.L272:
	ubfx	r0, r3, #1, #8
	and	r3, r3, #1
	str	r3, [r7, #12]
	mov	r8, #1
	movs	r3, #0
	str	r3, [r7, #16]
	str	r8, [r7, #24]
.L273:
	bl	mf_classic_get_sector_trailer_num_by_sector
	lsl	r3, r8, #2
	adds	r3, r3, #7
	bic	r3, r3, #7
	sub	sp, sp, r3
	add	r3, sp, #16
	add	r2, r7, #32
	add	r6, r4, #29
	str	r0, [r7, #4]
	str	r3, [r7]
	mov	r1, r10
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	str	r2, [sp]
	str	r5, [sp, #4]
	mov	r2, r6
	mov	r0, r4
	bl	mf_classic_poller_auth
	str	r0, [r7, #28]
	cbz	r0, .L274
	ldr	r2, .L308
.L307:
	ldr	r1, .L308+4
	movs	r0, #2
.L306:
	bl	furi_log_print_format
.L275:
	movs	r3, #26
	ldr	sp, [r7, #8]
	strb	r3, [r4, #4]
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r0, #0
	adds	r7, r7, #60
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L295:
	mov	r8, #1
	b	.L303
.L274:
	ldr	r2, .L308+8
	ldr	r1, .L308+4
	movs	r0, #5
	bl	furi_log_print_format
	add	fp, r8, #-1
	ldr	r8, [r7, #28]
.L276:
	cmp	fp, r8
	ble	.L278
	movs	r2, #0
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	strd	r5, r2, [sp, #4]
	add	r2, r7, #32
	str	r2, [sp]
	mov	r1, r10
	mov	r2, r6
	mov	r0, r4
	bl	mf_classic_poller_auth_nested
	cbz	r0, .L277
	ldr	r2, .L308+12
	ldr	r1, .L308+4
	mov	r3, r8
	movs	r0, #2
	bl	furi_log_print_format
.L278:
	movs	r3, #1
	movs	r5, #0
	strd	r5, r3, [sp, #4]
	add	r3, r7, #32
	str	r3, [sp]
	ldr	r3, [r7, #24]
	ldr	r2, [r7, #12]
	ldr	r1, [r7, #4]
	cmp	r3, r2
	ite	gt
	movgt	r3, #0
	movle	r3, #1
	mov	r2, r6
	mov	r0, r4
	bl	mf_classic_poller_auth_nested
	cmp	fp, r8
	beq	.L280
	ldr	r2, .L308+16
	b	.L307
.L277:
	movs	r1, #4
	add	r0, r7, #40
	bl	bit_lib_bytes_to_num_be
	ldr	r3, [r7]
	str	r0, [r3, r8, lsl #2]
	add	r8, r8, #1
	b	.L276
.L280:
	movs	r1, #4
	add	r0, r7, #40
	bl	bit_lib_bytes_to_num_be
	mov	r6, r0
	ldr	r0, [r4, #120]
	bl	bit_buffer_get_parity
	ldrb	r1, [r0]	@ zero_extendqisi2
	mov	r2, r5
.L281:
	asr	r3, r1, r2
	mvns	r3, r3
	and	r3, r3, #1
	adds	r2, r2, #1
	orr	r3, r3, r5, lsl #1
	cmp	r2, #4
	sxtb	r10, r3
	uxtb	r5, r3
	bne	.L281
	cmp	r9, #2
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	bne	.L282
	cmp	r3, #0
	bne	.L283
	ldr	r3, [r4, #44]
	cmp	r3, #1
	bne	.L284
	ldr	r3, [r4, #40]
	ldr	r3, [r3, #12]
	cmp	r3, r6
	bne	.L284
	ldr	r2, .L308+20
.L305:
	ldr	r1, .L308+4
	movs	r0, #5
	b	.L306
.L284:
	ldr	r3, [r7]
	ldrb	r1, [r4, #34]	@ zero_extendqisi2
	ldr	r2, [r4, #29]	@ unaligned
	ldr	r0, [r7, #20]
	add	r8, r8, #-1
	mov	r9, #0
	ldr	fp, [r3, r8, lsl #2]
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	orr	r3, r3, r1, lsl #8
	mov	r1, fp
	bl	crypto1_decrypt_nt_enc
	ldrh	r10, [r4, #58]
	mov	r8, r0
.L285:
	ldrh	r3, [r4, #60]
	cmp	r3, r10
	bcs	.L287
	ldr	r3, [r7, #28]
	cmp	r3, #1
	bne	.L275
	movs	r3, #0
.L288:
	ldrh	r2, [r4, #38]
	str	r6, [sp]
	strd	r5, r3, [sp, #4]
	add	r0, r4, #40
	ldr	r1, [r7, #20]
	mov	r3, r9
	bl	add_nested_nonce
	cmp	r0, #0
	beq	.L291
	movs	r3, #1
	strb	r3, [r4, #21]
.L292:
	ldr	r0, [r7, #24]
	ldr	r3, [r7, #12]
	ldr	r1, .L308+24
	ldr	r2, .L308+28
	ldrh	ip, [r4, #38]
	cmp	r0, r3
	it	gt
	movgt	r2, r1
	ldr	r3, [r7, #4]
	ldr	r1, .L308+4
	strd	r2, r3, [sp, #4]
	ldr	r3, [r7, #16]
	str	r3, [sp]
	ldr	r2, .L308+32
	mov	r3, ip
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r7, #20]
	ldr	r2, .L308+36
	ldr	r1, .L308+4
	movs	r0, #6
	bl	furi_log_print_format
	mov	r3, r6
	ldr	r2, .L308+40
	ldr	r1, .L308+4
	movs	r0, #6
	bl	furi_log_print_format
	and	r3, r5, #1
	str	r3, [sp, #8]
	ubfx	r3, r5, #1, #1
	str	r3, [sp, #4]
	ubfx	r3, r5, #2, #1
	str	r3, [sp]
	ldr	r2, .L308+44
	ldr	r1, .L308+4
	ubfx	r3, r5, #3, #1
	movs	r0, #6
	bl	furi_log_print_format
	mov	r3, fp
	ldr	r2, .L308+48
	ldr	r1, .L308+4
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r2, .L308+52
	ldr	r1, .L308+4
	mov	r3, r8
	movs	r0, #6
	bl	furi_log_print_format
	b	.L275
.L287:
	mov	r1, r10
	mov	r0, r8
	bl	crypto1_prng_successor
	mov	r2, r5
	eor	r1, r6, r0
	str	r0, [r7]
	bl	crypto1_nonce_matches_encrypted_parity_bits
	cbz	r0, .L286
	ldr	r3, [r7, #28]
	cmp	r3, #1
	ldr	r3, [r7]
	bne	.L296
	ldr	r2, .L308+56
	b	.L305
.L296:
	mov	r9, r3
	movs	r3, #1
	str	r3, [r7, #28]
.L286:
	add	r10, r10, #1
	uxth	r10, r10
	b	.L285
.L282:
	cbz	r3, .L289
.L283:
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L297
	ldr	r9, [r4, #52]
	movs	r3, #0
.L304:
	mov	r8, r3
	mov	fp, r3
	b	.L288
.L289:
	add	r0, r4, #72
	lsrs	r1, r6, #27
	ubfx	r5, r6, #24, #3
	ldrb	r3, [r0, r1]	@ zero_extendqisi2
	asr	r2, r3, r5
	lsls	r2, r2, #31
	bmi	.L290
	movs	r2, #1
	lsls	r2, r2, r5
	orrs	r3, r3, r2
	strb	r3, [r0, r1]
	ldrh	r3, [r4, #106]
	adds	r3, r3, #1
	strh	r3, [r4, #106]	@ movhi
	and	r0, r10, #8
	bl	nfc_util_even_parity32
	ldrh	r3, [r4, #104]
	add	r0, r0, r3
	strh	r0, [r4, #104]	@ movhi
.L290:
	eor	r10, r10, #15
	movs	r3, #0
	uxtb	r5, r10
	mov	r9, r3
	b	.L304
.L297:
	mov	r9, #0
	movw	r3, #65535
	mov	r8, r9
	mov	fp, r9
	b	.L288
.L291:
	ldr	r2, .L308+60
	ldr	r1, .L308+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L292
.L309:
	.align	2
.L308:
	.word	.LC31
	.word	.LC1
	.word	.LC32
	.word	.LC35
	.word	.LC45
	.word	.LC46
	.word	.LC43
	.word	.LC44
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	.LC47
	.word	.LC48
	.size	mf_classic_poller_handler_nested_collect_nt_enc, .-mf_classic_poller_handler_nested_collect_nt_enc
	.section	.rodata.mf_classic_poller_handler_nested_dict_attack.str1.1,"aMS",%progbits,1
@ Furi log format
.LC55:
	.ascii	"Failed to perform nested authentication"
	.ascii	"\000"
@ Furi log format
.LC56:
	.ascii	"Found key candidate %06llx\000"
@ Furi log format
.LC57:
	.ascii	"Target: %u (key type %s, block %u) cuid"
	.ascii	": %08lx\000"
	.section	.text.mf_classic_poller_handler_nested_dict_attack,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_nested_dict_attack
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_nested_dict_attack, %function
mf_classic_poller_handler_nested_dict_attack:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #84
	ldrb	r0, [r0, #37]	@ zero_extendqisi2
	bl	mf_classic_get_first_block_num_of_sector
	ldr	r3, [r4, #128]
	mov	r10, r0
	ldr	r0, [r3]
	bl	iso14443_3a_get_cuid
	movs	r2, #24
	str	r0, [sp, #28]
	movs	r1, #0
	add	r0, sp, #56
	bl	memset
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	ldrb	r7, [r4, #25]	@ zero_extendqisi2
	ldrh	r6, [r4, #38]
	str	r3, [sp, #16]
	cmp	r3, #2
	beq	.L311
	and	r8, r6, #7
	sub	r3, r8, #7
	rsbs	r8, r3, #0
	adc	r8, r8, r3
	ands	r5, r6, #8
	bne	.L341
.L371:
	ubfx	r6, r6, #4, #8
	mov	r0, r6
	bl	mf_classic_get_sector_trailer_num_by_sector
	ldr	r3, [r4, #44]
	str	r0, [sp, #24]
	cmp	r3, #7
	mov	r9, r5
	bls	.L315
.L316:
	cmp	r8, #0
	beq	.L324
	ldr	r3, [r4, #44]
	cmp	r3, #8
	beq	.L323
.L324:
	ldr	r2, .L373
	ldr	r3, .L373+4
	ldr	r1, .L373+8
	cmp	r9, #0
	it	eq
	moveq	r3, r2
	ldr	r2, [sp, #28]
	str	r2, [sp, #8]
	ldr	r2, [sp, #24]
	strd	r3, r2, [sp]
	movs	r0, #5
	ldrh	r3, [r4, #38]
	ldr	r2, .L373+12
	bl	furi_log_print_format
	b	.L339
.L311:
	ands	r5, r6, #1
	bne	.L342
.L372:
	ubfx	r6, r6, #1, #8
	mov	r0, r6
	bl	mf_classic_get_sector_trailer_num_by_sector
	ldr	r3, [r4, #44]
	str	r0, [sp, #24]
	mov	r9, r5
	cmp	r3, #0
	bne	.L343
	mov	r8, r3
.L315:
	subs	r7, r7, #1
	it	ne
	movne	r7, #1
	str	r7, [sp, #4]
	add	r7, sp, #56
	str	r7, [sp]
	add	fp, r4, #29
	mov	r1, r10
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	mov	r2, fp
	mov	r0, r4
	bl	mf_classic_poller_auth
	mov	r10, r0
	cbz	r0, .L318
	ldr	r2, .L373+16
	ldr	r1, .L373+8
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #0
	strb	r3, [r4, #21]
.L339:
	movs	r3, #26
	strb	r3, [r4, #4]
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r0, #0
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L341:
	movs	r5, #1
	b	.L371
.L342:
	movs	r5, #1
	b	.L372
.L318:
	ldr	r2, .L373+20
	ldr	r1, .L373+8
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #1
	strd	r10, r3, [sp, #4]
	str	r7, [sp]
	ldr	r1, [sp, #24]
	mov	r3, r5
	mov	r2, fp
	mov	r0, r4
	bl	mf_classic_poller_auth_nested
	mov	r7, r0
	cbz	r0, .L320
	ldr	r2, .L373+24
	ldr	r1, .L373+8
	movs	r0, #2
	bl	furi_log_print_format
	strb	r10, [r4, #21]
	b	.L339
.L320:
	movs	r1, #4
	add	r0, sp, #64
	bl	bit_lib_bytes_to_num_be
	mov	r10, r0
	ldr	r0, [r4, #120]
	bl	bit_buffer_get_parity
	ldrb	r1, [r0]	@ zero_extendqisi2
	mov	r2, r7
.L321:
	asr	r3, r1, r2
	mvns	r3, r3
	and	r3, r3, #1
	adds	r2, r2, #1
	orr	r3, r3, r7, lsl #1
	cmp	r2, #4
	uxtb	r7, r3
	bne	.L321
	movs	r3, #0
	strd	r7, r3, [sp, #4]
	str	r10, [sp]
	ldrh	r2, [r4, #38]
	ldr	r1, [sp, #28]
	add	r0, r4, #40
	bl	add_nested_nonce
	mov	r7, r0
	cbnz	r0, .L322
	ldr	r2, .L373+28
	ldr	r1, .L373+8
	movs	r0, #2
	bl	furi_log_print_format
	strb	r7, [r4, #21]
	b	.L339
.L322:
	movs	r3, #1
	strb	r3, [r4, #21]
	ldr	r3, [sp, #16]
	cmp	r3, #2
	bne	.L316
.L317:
	ldr	r3, [r4, #44]
	cmp	r3, #1
	bne	.L316
.L323:
	ldrd	r3, r7, [r4, #64]
	strd	r7, r3, [sp, #48]
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	str	r3, [sp, #32]
	mov	r10, r7
	cbz	r7, .L368
	movs	r3, #0
	str	r3, [sp, #20]
	mov	r7, r3
.L337:
	mov	r0, r10
	bl	keys_dict_rewind
.L326:
	movs	r2, #6
	add	r1, sp, #40
	mov	r0, r10
	bl	keys_dict_get_next_key
	cbnz	r0, .L335
	ldr	r3, [sp, #20]
	cmp	r3, #0
	bne	.L336
.L368:
	ldr	r10, [sp, #52]
	cmp	r10, #0
	beq	.L336
	movs	r3, #1
	str	r3, [sp, #20]
	b	.L337
.L343:
	mov	r8, #0
	b	.L317
.L335:
	ldr	r3, [sp, #32]
	cmp	r3, #4
	bne	.L346
	cmp	r7, #0
	bne	.L346
	movs	r2, #6
	add	r1, sp, #40
	add	r0, r4, #13
	bl	memcmp
	clz	r7, r0
	lsrs	r7, r7, #5
	b	.L326
.L333:
	ldr	r0, [r4, #40]
	movs	r3, #20
	mul	r8, r3, r8
	add	r1, r0, r8
	add	r3, sp, #40
	ldm	r3, {r2, r3}
	ldr	r1, [r1, #12]
	ldr	r0, [r0, r8]
	bl	crypto1_decrypt_nt_enc
	ldr	r2, [sp, #16]
	cmp	r2, #2
	mov	r3, r0
	beq	.L329
.L332:
	ldr	r2, [r4, #40]
	add	r2, r2, r8
	mov	r0, r3
	ldr	r1, [r2, #12]
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	eors	r1, r1, r3
	bl	crypto1_nonce_matches_encrypted_parity_bits
	add	fp, fp, #1
	cmp	r0, #0
	beq	.L326
.L330:
	ldr	r3, [r4, #44]
	uxtb	r8, fp
	cmp	r8, r3
	bcc	.L333
	movs	r0, #6
	bl	malloc
	mov	r7, r0
	cbnz	r0, .L370
.L336:
	ldr	r0, [r4, #40]
	bl	free
	movs	r3, #0
	strd	r3, r3, [r4, #40]
	b	.L324
.L329:
	str	r0, [sp, #36]
	bl	crypto1_is_weak_prng_nonce
	ldr	r3, [sp, #36]
	cmp	r0, #0
	bne	.L332
	b	.L326
.L346:
	mov	fp, #0
	b	.L330
.L370:
	ldrd	r0, r1, [sp, #40]
	str	r0, [r7]
	strh	r1, [r7, #4]	@ movhi
	mov	r0, r7
	movs	r1, #6
	bl	bit_lib_bytes_to_num_be
	ldr	r2, .L373+32
	strd	r0, [sp]
	ldr	r1, .L373+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r7]
	ldrh	r3, [r7, #4]	@ unaligned
	str	r0, [r4, #13]	@ unaligned
	strh	r3, [r4, #17]	@ unaligned
	strb	r6, [r4, #24]
	strb	r5, [r4, #19]
	mov	r0, r7
	bl	free
	b	.L339
.L374:
	.align	2
.L373:
	.word	.LC43
	.word	.LC44
	.word	.LC1
	.word	.LC57
	.word	.LC31
	.word	.LC32
	.word	.LC55
	.word	.LC48
	.word	.LC56
	.size	mf_classic_poller_handler_nested_dict_attack, .-mf_classic_poller_handler_nested_dict_attack
	.section	.rodata.mf_classic_poller_handler_nested_log.str1.1,"aMS",%progbits,1
.LC58:
	.ascii	"storage\000"
@ Furi log format
.LC59:
	.ascii	"MfClassicPollerStateNestedLog expected "
	.ascii	"2 nonces, received %zu\000"
.LC60:
	.ascii	"/ext/nfc/.nested.log\000"
.LC61:
	.ascii	"Sec %d key %c cuid %08lx\000"
.LC62:
	.ascii	" nt%u %08lx ks%u %08lx par%u \000"
.LC63:
	.ascii	"%u\000"
.LC64:
	.ascii	" dist %u\012\000"
.LC65:
	.ascii	"\012\000"
	.section	.text.mf_classic_poller_handler_nested_log,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_nested_log
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_nested_log, %function
mf_classic_poller_handler_nested_log:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #36
	ldr	r0, .L400
	bl	furi_record_open
	bl	buffered_file_stream_alloc
	mov	r7, r0
	bl	furi_string_alloc
	ldrb	r8, [r4, #48]	@ zero_extendqisi2
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	str	r3, [sp, #24]
	cmp	r8, #2
	mov	r5, r0
	bne	.L376
	cbnz	r3, .L392
	ldr	r3, [r4, #44]
	cmp	r3, #2
	beq	.L392
	ldr	r2, .L400+4
	ldr	r1, .L400+8
	mov	r0, r8
	bl	furi_log_print_format
.L378:
	ldr	r0, [r4, #40]
	movs	r6, #0
	bl	free
	mov	r0, r5
	strd	r6, r6, [r4, #40]
	bl	furi_string_free
	mov	r0, r7
	bl	buffered_file_stream_close
	mov	r0, r7
	bl	stream_free
	ldr	r0, .L400
	bl	furi_record_close
	movs	r3, #26
	mov	r0, r6
	strb	r3, [r4, #4]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L376:
	ldr	r3, [r4, #44]
.L399:
	str	r3, [sp, #16]
	ldr	r1, .L400+12
	movs	r3, #4
	movs	r2, #2
	mov	r0, r7
	bl	buffered_file_stream_open
	cmp	r0, #0
	beq	.L378
	mov	r10, #0
	b	.L379
.L392:
	movs	r3, #1
	b	.L399
.L390:
	mov	r9, #20
	mul	r9, r9, r10
	add	r6, r1, r9
	cmp	r8, #2
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	ldr	r1, [r1, r9]
	str	r1, [sp]
	itete	ne
	asrne	r2, r3, #1
	asreq	r2, r3, #2
	movne	r0, #1
	moveq	r0, r8
	ite	ne
	andne	r3, r3, #1
	andeq	r3, r3, #3
	cmp	r0, r3
	ite	le
	movle	r3, #66
	movgt	r3, #65
	ldr	r1, .L400+16
	mov	r0, r5
	bl	furi_string_printf
	mov	fp, #0
	movs	r3, #2
	str	r3, [sp, #20]
	mov	r2, fp
.L383:
	ldr	r3, [r6, #8]
	str	r2, [sp, #8]
	ldr	r1, [r6, #12]
	eors	r1, r1, r3
	strd	r2, r1, [sp]
	mov	r0, r5
	ldr	r1, .L400+20
	bl	furi_string_cat_printf
	movs	r3, #3
.L384:
	ldrb	r2, [r6, #16]	@ zero_extendqisi2
	ldr	r1, .L400+24
	str	r3, [sp, #28]
	asrs	r2, r2, r3
	and	r2, r2, #1
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r3, [sp, #28]
	subs	r3, r3, #1
	bcs	.L384
	cmp	r8, #2
	bne	.L385
	ldr	r3, [sp, #24]
	cbnz	r3, .L385
	ldr	r3, [sp, #20]
	cmp	r3, #1
	add	r2, fp, #1
	bne	.L386
.L385:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L387
	ldrh	r2, [r6, #18]
	ldr	r1, .L400+28
	mov	r0, r5
	bl	furi_string_cat_printf
.L388:
	mov	r1, r5
	mov	r0, r7
	bl	stream_write_string
	cmp	r0, #0
	beq	.L378
	add	r10, r10, #1
.L379:
	ldr	r3, [sp, #16]
	ldr	r1, [r4, #40]
	cmp	r10, r3
	bne	.L390
	b	.L378
.L386:
	ldr	r6, [r4, #40]
	add	r3, r9, #20
	add	r6, r6, r3
	movs	r3, #1
	str	r3, [sp, #20]
	mov	fp, r3
	b	.L383
.L387:
	ldr	r1, .L400+32
	mov	r0, r5
	bl	furi_string_cat_printf
	b	.L388
.L401:
	.align	2
.L400:
	.word	.LC58
	.word	.LC59
	.word	.LC1
	.word	.LC60
	.word	.LC61
	.word	.LC62
	.word	.LC63
	.word	.LC64
	.word	.LC65
	.size	mf_classic_poller_handler_nested_log, .-mf_classic_poller_handler_nested_log
	.section	.text.mf_classic_poller_detect,"ax",%progbits
	.align	1
	.global	mf_classic_poller_detect
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_detect, %function
mf_classic_poller_detect:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	add	r3, sp, #4
	stm	r3, {r0, r1, r2}
	movs	r3, #96
	movs	r0, #2
	strh	r3, [sp, #20]	@ movhi
	mov	r7, r2
	mov	r5, r1
	bl	bit_buffer_alloc
	movs	r2, #2
	add	r1, sp, #20
	mov	r6, r0
	bl	bit_buffer_copy_bytes
	movs	r0, #4
	bl	bit_buffer_alloc
	ldrb	r3, [r7]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r4, r0
	beq	.L403
.L405:
	movs	r5, #0
.L404:
	mov	r0, r6
	bl	bit_buffer_free
	mov	r0, r4
	bl	bit_buffer_free
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L403:
	mov	r2, r0
	movw	r3, #60000
	mov	r1, r6
	mov	r0, r5
	bl	iso14443_3a_poller_send_standard_frame
	cmp	r0, #6
	bne	.L405
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	subs	r3, r0, #4
	rsbs	r5, r3, #0
	adcs	r5, r5, r3
	b	.L404
	.size	mf_classic_poller_detect, .-mf_classic_poller_detect
	.section	.text.mf_classic_poller_handler_request_key,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_request_key
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_request_key, %function
mf_classic_poller_handler_request_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #4
	strb	r3, [r0, #144]
	add	r2, r0, #132
	ldrd	r5, r3, [r0, #172]
	mov	r4, r0
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r2, [r4, #159]	@ zero_extendqisi2
	mov	r3, r0
	cbz	r2, .L408
	ldrb	r1, [r4, #26]	@ zero_extendqisi2
	ldrh	r2, [r4, #156]	@ unaligned
	ldr	r0, [r4, #152]
	strh	r2, [r4, #17]	@ unaligned
	cmp	r1, #3
	ldrb	r2, [r4, #158]	@ zero_extendqisi2
	str	r0, [r4, #13]	@ unaligned
	strb	r2, [r4, #20]
	bne	.L409
	cmp	r2, #1
	ite	ne
	movne	r2, #14
	moveq	r2, #15
.L407:
	strb	r2, [r4, #4]
	mov	r0, r3
	pop	{r3, r4, r5, pc}
.L408:
	movs	r2, #9
	b	.L407
.L409:
	movs	r2, #14
	b	.L407
	.size	mf_classic_poller_handler_request_key, .-mf_classic_poller_handler_request_key
	.section	.text.mf_classic_poller_handler_request_read_sector,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_request_read_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_request_read_sector, %function
mf_classic_poller_handler_request_read_sector:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #1
	strb	r3, [r0, #144]
	add	r2, r0, #132
	ldrd	r5, r3, [r0, #172]
	mov	r4, r0
	ldm	r2, {r0, r1, r2}
	blx	r5
	ldrb	r3, [r4, #160]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L413
	ldr	r3, [r4, #153]	@ unaligned
	str	r3, [r4, #17]	@ unaligned
	ldrh	r3, [r4, #157]	@ unaligned
	ldrb	r0, [r4, #152]	@ zero_extendqisi2
	strh	r3, [r4, #21]	@ unaligned
	ldrb	r3, [r4, #159]	@ zero_extendqisi2
	strb	r3, [r4, #16]
	strb	r0, [r4, #12]
	bl	mf_classic_get_first_block_num_of_sector
	movs	r3, #0
	strb	r3, [r4, #23]
	strh	r0, [r4, #14]	@ movhi
	movs	r3, #8
.L412:
	strb	r3, [r4, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L413:
	movs	r3, #21
	b	.L412
	.size	mf_classic_poller_handler_request_read_sector, .-mf_classic_poller_handler_request_read_sector
	.section	.text.mf_classic_poller_check_key_b_is_readable,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_check_key_b_is_readable, %function
mf_classic_poller_check_key_b_is_readable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r1
	mov	r6, r2
	bl	mf_classic_is_sector_trailer
	cbz	r0, .L414
	ldr	r0, [r5, #128]
	movs	r3, #6
	movs	r2, #0
	mov	r1, r4
	bl	mf_classic_is_allowed_access
	cbz	r0, .L414
	add	r0, r6, #10
	movs	r1, #6
	bl	bit_lib_bytes_to_num_be
	mov	r6, r1
	mov	r7, r0
	mov	r0, r4
	bl	mf_classic_get_sector_by_block
	strd	r7, r6, [sp]
	mov	r1, r0
	movs	r2, #1
	ldr	r0, [r5, #128]
	bl	mf_classic_set_key_found
.L414:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	mf_classic_poller_check_key_b_is_readable, .-mf_classic_poller_check_key_b_is_readable
	.section	.rodata.mf_classic_poller_handler_request_read_sector_blocks.str1.1,"aMS",%progbits,1
@ Furi log format
.LC66:
	.ascii	"Auth to block %d with key %c: %06llx\000"
@ Furi log format
.LC67:
	.ascii	"Reading block %d\000"
	.section	.text.mf_classic_poller_handler_request_read_sector_blocks,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_request_read_sector_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_request_read_sector_blocks, %function
mf_classic_poller_handler_request_read_sector_blocks:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldrb	r8, [r0, #23]	@ zero_extendqisi2
	sub	sp, sp, #32
	mov	r4, r0
	cmp	r8, #0
	bne	.L423
	add	r7, r0, #17
	movs	r1, #6
	mov	r0, r7
	bl	bit_lib_bytes_to_num_be
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	ldr	r2, .L432
	cmp	r3, #0
	strd	r0, r1, [sp, #8]
	ite	ne
	movne	r3, #66
	moveq	r3, #65
	str	r3, [sp]
	ldrh	r3, [r4, #14]
	mov	r6, r0
	mov	r5, r1
	movs	r0, #5
	ldr	r1, .L432+4
	bl	furi_log_print_format
	strd	r8, r8, [sp]
	mov	r2, r7
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	ldrb	r1, [r4, #14]	@ zero_extendqisi2
	mov	r0, r4
	bl	mf_classic_poller_auth
	cmp	r0, #0
	bne	.L428
	movs	r3, #1
	ldrb	r2, [r4, #16]	@ zero_extendqisi2
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	strb	r3, [r4, #23]
	bl	mf_classic_is_key_found
	cbnz	r0, .L423
	strd	r6, r5, [sp]
	ldrb	r2, [r4, #16]	@ zero_extendqisi2
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	bl	mf_classic_set_key_found
.L423:
	ldrb	r1, [r4, #14]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	bl	mf_classic_is_block_read
	mov	r5, r0
	cbnz	r0, .L428
	ldrh	r3, [r4, #14]
	ldr	r2, .L432+8
	ldr	r1, .L432+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r2, #16
	mov	r1, r5
	add	r0, sp, r2
	bl	memset
	ldrb	r1, [r4, #14]	@ zero_extendqisi2
	add	r2, sp, #16
	mov	r0, r4
	bl	mf_classic_poller_read_block
	cbnz	r0, .L427
	ldrb	r1, [r4, #14]	@ zero_extendqisi2
	ldr	r0, [r4, #128]
	add	r2, sp, #16
	bl	mf_classic_set_block_read
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbnz	r3, .L428
	ldrb	r1, [r4, #14]	@ zero_extendqisi2
	add	r2, sp, #16
	mov	r0, r4
	bl	mf_classic_poller_check_key_b_is_readable
.L428:
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	bl	mf_classic_get_sector_trailer_num_by_sector
	ldrh	r3, [r4, #14]
	adds	r3, r3, #1
	uxth	r3, r3
	cmp	r3, r0
	strh	r3, [r4, #14]	@ movhi
	bls	.L430
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r3, #7
	strb	r3, [r4, #4]
.L430:
	movs	r0, #0
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L427:
	mov	r0, r4
	bl	mf_classic_poller_halt
	strb	r5, [r4, #23]
	b	.L428
.L433:
	.align	2
.L432:
	.word	.LC66
	.word	.LC1
	.word	.LC67
	.size	mf_classic_poller_handler_request_read_sector_blocks, .-mf_classic_poller_handler_request_read_sector_blocks
	.section	.rodata.mf_classic_poller_handler_read_sector.str1.1,"aMS",%progbits,1
@ Furi log format
.LC68:
	.ascii	"Failed to re-auth. Go to next sector\000"
	.section	.text.mf_classic_poller_handler_read_sector,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_read_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_read_sector, %function
mf_classic_poller_handler_read_sector:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrb	r5, [r0, #22]	@ zero_extendqisi2
	sub	sp, sp, #28
	mov	r4, r0
	movs	r1, #0
	movs	r2, #16
	add	r0, sp, #8
	bl	memset
	ldr	r0, [r4, #128]
	mov	r1, r5
	bl	mf_classic_is_block_read
	cbnz	r0, .L436
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	cbnz	r3, .L437
	strd	r3, r3, [sp]
	add	r2, r4, #13
	ldrb	r3, [r4, #19]	@ zero_extendqisi2
	mov	r1, r5
	mov	r0, r4
	bl	mf_classic_poller_auth
	cbz	r0, .L437
	movs	r3, #9
	ldr	r2, .L446
	ldr	r1, .L446+4
	strb	r3, [r4, #4]
	movs	r0, #3
	bl	furi_log_print_format
.L436:
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	bl	mf_classic_get_sector_trailer_num_by_sector
	ldrh	r3, [r4, #22]
	adds	r3, r3, #1
	uxth	r3, r3
	cmp	r3, r0
	strh	r3, [r4, #22]	@ movhi
	bls	.L440
	mov	r0, r4
	bl	mf_classic_poller_handle_data_update
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r3, #0
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	strb	r3, [r4, #21]
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r2, r3
	mov	r2, #9
	bne	.L441
	strb	r2, [r4, #4]
.L440:
	movs	r0, #0
.L442:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L437:
	ldr	r2, .L446+8
	ldr	r1, .L446+4
	movs	r0, #5
	mov	r3, r5
	bl	furi_log_print_format
	add	r2, sp, #8
	mov	r1, r5
	mov	r0, r4
	bl	mf_classic_poller_read_block
	cbz	r0, .L438
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r3, #0
	strb	r3, [r4, #21]
	ldr	r2, .L446+12
	ldr	r1, .L446+4
	mov	r3, r5
	movs	r0, #5
	bl	furi_log_print_format
	b	.L436
.L438:
	ldr	r0, [r4, #128]
	add	r2, sp, #8
	mov	r1, r5
	bl	mf_classic_set_block_read
	ldrb	r3, [r4, #19]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L436
	add	r2, sp, #8
	mov	r1, r5
	mov	r0, r4
	bl	mf_classic_poller_check_key_b_is_readable
	b	.L436
.L441:
	strb	r3, [r4, #24]
	strb	r2, [r4, #144]
	add	r2, r4, #132
	strb	r3, [r4, #152]
	ldm	r2, {r0, r1, r2}
	ldrd	r5, r3, [r4, #172]
	blx	r5
	movs	r3, #16
	strb	r3, [r4, #4]
	b	.L442
.L447:
	.align	2
.L446:
	.word	.LC68
	.word	.LC1
	.word	.LC67
	.word	.LC8
	.size	mf_classic_poller_handler_read_sector, .-mf_classic_poller_handler_read_sector
	.section	.text.mf_classic_poller_handler_key_reuse_read_sector,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_key_reuse_read_sector
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_key_reuse_read_sector, %function
mf_classic_poller_handler_key_reuse_read_sector:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r5, [r0, #22]	@ zero_extendqisi2
	sub	sp, sp, #24
	mov	r4, r0
	movs	r6, #16
	movs	r1, #0
	mov	r2, r6
	add	r0, sp, #8
	bl	memset
	ldr	r0, [r4, #128]
	mov	r1, r5
	bl	mf_classic_is_block_read
	cbnz	r0, .L450
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	cbnz	r3, .L451
	strd	r3, r3, [sp]
	add	r2, r4, #13
	ldrb	r3, [r4, #19]	@ zero_extendqisi2
	mov	r1, r5
	mov	r0, r4
	bl	mf_classic_poller_auth
	cbz	r0, .L451
	strb	r6, [r4, #4]
.L450:
	ldrb	r0, [r4, #24]	@ zero_extendqisi2
	bl	mf_classic_get_sector_trailer_num_by_sector
	ldrh	r3, [r4, #22]
	adds	r3, r3, #1
	uxth	r3, r3
	cmp	r3, r0
	strh	r3, [r4, #22]	@ movhi
	bls	.L454
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r3, #0
	strb	r3, [r4, #21]
	mov	r0, r4
	bl	mf_classic_poller_handle_data_update
	movs	r3, #16
	strb	r3, [r4, #4]
.L454:
	movs	r0, #0
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L451:
	ldr	r2, .L458
	ldr	r1, .L458+4
	movs	r0, #5
	mov	r3, r5
	bl	furi_log_print_format
	add	r2, sp, #8
	mov	r1, r5
	mov	r0, r4
	bl	mf_classic_poller_read_block
	cbz	r0, .L452
	mov	r0, r4
	bl	mf_classic_poller_halt
	movs	r3, #0
	strb	r3, [r4, #21]
	ldr	r2, .L458+8
	ldr	r1, .L458+4
	mov	r3, r5
	movs	r0, #5
	bl	furi_log_print_format
	b	.L450
.L452:
	ldr	r0, [r4, #128]
	add	r2, sp, #8
	mov	r1, r5
	bl	mf_classic_set_block_read
	ldrb	r3, [r4, #19]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L450
	add	r2, sp, #8
	mov	r1, r5
	mov	r0, r4
	bl	mf_classic_poller_check_key_b_is_readable
	b	.L450
.L459:
	.align	2
.L458:
	.word	.LC67
	.word	.LC1
	.word	.LC8
	.size	mf_classic_poller_handler_key_reuse_read_sector, .-mf_classic_poller_handler_key_reuse_read_sector
	.section	.text.mf_classic_poller_handler_key_reuse_start,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_key_reuse_start
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_key_reuse_start, %function
mf_classic_poller_handler_key_reuse_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r5, [r0, #19]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r5, .L461
	movs	r3, #1
	strb	r3, [r0, #19]
	movs	r3, #19
.L462:
	strb	r3, [r4, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L461:
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	adds	r2, r2, #1
	uxtb	r2, r2
	cmp	r1, r2
	ldrd	r5, r3, [r0, #172]
	strb	r2, [r0, #24]
	add	r1, r0, #132
	bne	.L463
	movs	r2, #10
	strb	r2, [r0, #144]
	ldm	r1, {r0, r1, r2}
	blx	r5
	ldrb	r2, [r4, #27]	@ zero_extendqisi2
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r2, .L464
	cbz	r3, .L465
	cmp	r3, #8
	beq	.L464
.L466:
	movs	r3, #26
	b	.L462
.L465:
	ldr	r0, [r4, #128]
	bl	mf_classic_is_card_read
	cmp	r0, #0
	beq	.L466
.L464:
	movs	r3, #12
	b	.L462
.L463:
	movs	r0, #9
	strb	r0, [r4, #144]
	strb	r2, [r4, #152]
	ldm	r1, {r0, r1, r2}
	blx	r5
	movs	r3, #0
	strb	r3, [r4, #19]
	mov	r5, r0
	movs	r3, #18
	b	.L462
	.size	mf_classic_poller_handler_key_reuse_start, .-mf_classic_poller_handler_key_reuse_start
	.section	.text.mf_classic_nested_is_target_key_found,"ax",%progbits
	.align	1
	.global	mf_classic_nested_is_target_key_found
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_nested_is_target_key_found, %function
mf_classic_nested_is_target_key_found:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0, #48]	@ zero_extendqisi2
	ldrh	r3, [r0, #38]
	cbz	r1, .L477
	cmp	r2, #2
	ittee	eq
	andeq	r2, r3, #1
	ubfxeq	r1, r3, #1, #8
	ubfxne	r2, r3, #3, #1
	ubfxne	r1, r3, #4, #8
.L479:
	ldr	r0, [r0, #128]
	b	mf_classic_is_key_found
.L477:
	cmp	r2, #2
	lsr	r1, r3, #1
	itete	eq
	andeq	r2, r1, #1
	andne	r2, r3, #1
	ubfxeq	r1, r3, #2, #8
	uxtbne	r1, r1
	b	.L479
	.size	mf_classic_nested_is_target_key_found, .-mf_classic_nested_is_target_key_found
	.section	.text.is_valid_sum,"ax",%progbits
	.align	1
	.global	is_valid_sum
	.syntax unified
	.thumb
	.thumb_func
	.type	is_valid_sum, %function
is_valid_sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L486
	movs	r3, #0
.L483:
	ldrh	r1, [r2], #2
	cmp	r1, r0
	beq	.L484
	adds	r3, r3, #1
	cmp	r3, #19
	bne	.L483
	movs	r0, #0
	bx	lr
.L484:
	movs	r0, #1
	bx	lr
.L487:
	.align	2
.L486:
	.word	valid_sums
	.size	is_valid_sum, .-is_valid_sum
	.section	.rodata.mf_classic_poller_handler_nested_controller.str1.1,"aMS",%progbits,1
@ Furi log format
.LC69:
	.ascii	"No tag detected\000"
.LC70:
	.ascii	"/ext/nfc/assets/mf_classic_dict_nested.nfc\000"
.LC71:
	.ascii	"/ext/nfc/assets/mf_classic_dict_user_nested.nfc\000"
@ Furi log format
.LC72:
	.ascii	"All keys collected and sectors read\000"
@ Furi log format
.LC73:
	.ascii	"Failed to collect nonce, skipping key\000"
@ Furi log format
.LC74:
	.ascii	"Nested target key: %u (max: %u)\000"
@ Furi log format
.LC75:
	.ascii	"All nonces collected\000"
@ Furi log format
.LC76:
	.ascii	"Collecting a nonce\000"
	.section	.text.mf_classic_poller_handler_nested_controller,"ax",%progbits
	.align	1
	.global	mf_classic_poller_handler_nested_controller
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_classic_poller_handler_nested_controller, %function
mf_classic_poller_handler_nested_controller:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	bl	mf_classic_poller_handle_data_update
	ldrb	r5, [r4, #28]	@ zero_extendqisi2
	mov	r7, r0
	cbnz	r5, .L489
	ldrb	r1, [r4, #25]	@ zero_extendqisi2
	movs	r2, #1
	cmp	r1, r2
	strb	r2, [r4, #21]
	bne	.L490
	add	r9, r4, #12
.L491:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	uxtb	r6, r5
	cmp	r3, r6
	bls	.L492
	ldr	r0, [r4, #128]
	movs	r2, #0
	mov	r1, r6
	bl	mf_classic_is_key_found
	cbnz	r0, .L572
	ldr	r0, [r4, #128]
	movs	r2, #1
	mov	r1, r6
	bl	mf_classic_is_key_found
	cbz	r0, .L494
	mov	r8, #1
	b	.L493
.L572:
	mov	r8, #0
.L493:
	mov	r3, r8
	ldr	r1, [r4, #128]
	mov	r2, r6
	add	r0, sp, #8
	bl	mf_classic_get_key
	ldr	r3, [sp, #8]	@ unaligned
	str	r3, [r9, #17]	@ unaligned
	ldrh	r3, [sp, #12]	@ unaligned
	strh	r3, [r9, #21]	@ unaligned
	strb	r6, [r4, #37]
	strb	r8, [r4, #35]
.L494:
	adds	r5, r5, #1
	b	.L491
.L492:
	movs	r3, #1
	strb	r3, [r4, #28]
.L495:
	ldr	r2, [r4, #44]
	cmp	r2, #4
	bhi	.L499
	movs	r3, #25
.L638:
	strb	r3, [r4, #4]
	b	.L500
.L489:
	cmp	r5, #1
	beq	.L495
	movs	r6, #0
.L496:
	ldrb	r10, [r4, #48]	@ zero_extendqisi2
	ldrb	r5, [r4, #8]	@ zero_extendqisi2
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cmp	r10, #2
	ite	eq
	lsleq	r5, r5, #1
	lslne	r5, r5, #4
	cmp	r3, #3
	bne	.L507
	movs	r1, #1
	mov	r0, r4
	bl	mf_classic_nested_is_target_key_found
	ldr	r3, [r4, #44]
	cmp	r0, #0
	bne	.L508
	cmp	r3, #0
	beq	.L508
	movs	r3, #4
	strb	r3, [r4, #28]
.L538:
	movs	r3, #28
	b	.L638
.L490:
	ldr	r0, [r4, #13]	@ unaligned
	str	r0, [r4, #29]	@ unaligned
	movs	r3, #2
	ldrh	r0, [r4, #17]	@ unaligned
	strh	r0, [r4, #33]	@ unaligned
	cmp	r1, #4
	strb	r5, [r4, #37]
	strb	r5, [r4, #35]
	strb	r3, [r4, #48]
	bne	.L498
	strb	r2, [r4, #49]
.L498:
	movs	r3, #2
	strb	r3, [r4, #28]
	movs	r6, #1
	b	.L496
.L499:
	cmp	r2, #5
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	bne	.L501
	cbnz	r3, .L501
	movs	r3, #23
	b	.L638
.L501:
	cmp	r3, #1
	bne	.L502
	movs	r0, #2
	ldr	r2, .L642
	ldr	r1, .L642+4
	bl	furi_log_print_format
	ldr	r0, [r4, #40]
	cbz	r0, .L503
	bl	free
	movs	r3, #0
	strd	r3, r3, [r4, #40]
.L503:
	movs	r3, #22
	b	.L638
.L502:
	ldr	r0, [r4, #40]
	cmp	r0, #0
	beq	.L498
	bl	free
	movs	r3, #0
	strd	r3, r3, [r4, #40]
	b	.L498
.L508:
	movs	r2, #1
	strb	r2, [r4, #21]
	cbz	r3, .L509
	ldr	r0, [r4, #40]
	bl	free
	movs	r3, #0
	strd	r3, r3, [r4, #40]
.L509:
	movs	r3, #2
	strb	r3, [r4, #28]
.L507:
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L632
	cmp	r3, #4
	bne	.L511
.L632:
	ldrh	r2, [r4, #38]
	cmp	r5, r2
	bhi	.L512
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L574
.L514:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L540
	movs	r3, #24
	b	.L638
.L512:
	cmp	r10, #2
	beq	.L516
	and	r2, r2, #7
	cmp	r2, #7
	beq	.L517
	cmp	r6, #0
	bne	.L577
	cmp	r3, #4
	bne	.L524
	movs	r3, #2
	strb	r3, [r4, #28]
.L520:
	ldrh	r3, [r4, #38]
	adds	r3, r3, #1
	strh	r3, [r4, #38]	@ movhi
	movs	r3, #0
	b	.L633
.L517:
	cbnz	r6, .L576
.L528:
	ldr	r3, [r4, #44]
	cmp	r3, #8
	bne	.L523
.L522:
	movs	r3, #3
	strb	r3, [r4, #28]
	movs	r3, #0
	strb	r3, [r4, #21]
	movs	r3, #17
	b	.L638
.L516:
	cmp	r6, #0
	bne	.L577
	ldr	r2, [r4, #44]
	cmp	r2, #1
	beq	.L522
	cmp	r3, #4
	bne	.L524
	strb	r10, [r4, #28]
	b	.L520
.L524:
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L520
.L521:
	ldrb	r3, [r4, #62]	@ zero_extendqisi2
	adds	r3, r3, #1
.L633:
	strb	r3, [r4, #62]
	b	.L531
.L576:
	mov	r8, #1
.L518:
	ldr	r0, .L642+8
	bl	keys_dict_check_presence
	cbz	r0, .L525
	ldr	r0, .L642+8
	movs	r2, #6
	movs	r1, #0
	bl	keys_dict_alloc
.L525:
	str	r0, [r4, #64]
	ldr	r0, .L642+12
	bl	keys_dict_check_presence
	cbz	r0, .L526
	ldr	r0, .L642+12
	movs	r2, #6
	movs	r1, #0
	bl	keys_dict_alloc
.L526:
	cmp	r10, #2
	str	r0, [r4, #68]
	bne	.L527
	ldr	r3, [r4, #44]
	cmp	r3, #1
	beq	.L522
.L527:
	cmp	r8, #0
	bne	.L528
.L523:
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L529
	movs	r3, #2
	strb	r3, [r4, #28]
	movs	r3, #1
	strb	r3, [r4, #21]
.L530:
	cmp	r6, #0
	beq	.L520
.L531:
	ldrh	r3, [r4, #38]
	movs	r1, #1
	cmp	r3, r5
	strb	r1, [r4, #21]
	bne	.L532
	ldr	r0, [r4, #64]
	cbz	r0, .L533
	bl	keys_dict_free
	movs	r3, #0
	str	r3, [r4, #64]
.L533:
	ldr	r0, [r4, #68]
	cbz	r0, .L534
	bl	keys_dict_free
	movs	r3, #0
	str	r3, [r4, #68]
.L534:
	movs	r3, #0
	ldr	r0, [r4, #128]
	strh	r3, [r4, #38]	@ movhi
	bl	mf_classic_is_card_read
	cbz	r0, .L535
	ldr	r2, .L642+16
	ldr	r1, .L642+4
	movs	r0, #5
	bl	furi_log_print_format
.L639:
	movs	r3, #8
	strb	r3, [r4, #28]
	movs	r3, #21
	b	.L638
.L577:
	mov	r8, #0
	b	.L518
.L529:
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L521
	b	.L530
.L535:
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	cmp	r3, #4
	itt	eq
	moveq	r3, #1
	strbeq	r3, [r4, #56]
	movs	r3, #5
.L641:
	strb	r3, [r4, #28]
	b	.L640
.L532:
	ldrb	r3, [r4, #62]	@ zero_extendqisi2
	cbnz	r3, .L537
	mov	r0, r4
	bl	mf_classic_nested_is_target_key_found
	cbz	r0, .L537
.L640:
	movs	r3, #26
	b	.L638
.L537:
	ldrb	r3, [r4, #62]	@ zero_extendqisi2
	cmp	r3, #2
	bls	.L538
	ldr	r2, .L642+20
	ldr	r1, .L642+4
	movs	r0, #2
	bl	furi_log_print_format
	ldrh	r3, [r4, #38]
	adds	r3, r3, #1
	strh	r3, [r4, #38]	@ movhi
	movs	r3, #0
	strb	r3, [r4, #62]
	b	.L538
.L511:
	ldrb	r6, [r4, #56]	@ zero_extendqisi2
	cmp	r6, #0
	beq	.L514
	cmp	r3, #5
	beq	.L541
	cmp	r3, #6
	bne	.L580
	movs	r3, #7
	strb	r3, [r4, #28]
.L634:
	mov	r9, #0
	b	.L513
.L540:
	movs	r3, #1
	strb	r3, [r4, #56]
.L541:
	movs	r3, #7
	strb	r3, [r4, #28]
	movs	r6, #0
	mov	r9, #1
.L513:
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cmp	r3, #7
	bne	.L543
	cmp	r10, #2
	ldr	r3, [r4, #44]
	bne	.L544
	cmp	r3, #2
	beq	.L545
	ldrb	r2, [r4, #25]	@ zero_extendqisi2
	cmp	r2, #4
	bne	.L546
	cmp	r3, #1
	bne	.L546
.L545:
	movs	r3, #29
	b	.L638
.L574:
	movs	r6, #0
	b	.L634
.L580:
	movs	r6, #0
	mov	r9, r6
	b	.L513
.L544:
	cmp	r3, #0
	bne	.L545
.L546:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	ldrb	r8, [r4, #8]	@ zero_extendqisi2
	ldrh	r5, [r4, #38]
	cmp	r3, #2
	ite	eq
	lsleq	r8, r8, #2
	lslne	r8, r8, #1
	cmp	r5, r8
	bcs	.L543
	cmp	r10, #2
	beq	.L549
	ldrh	r3, [r4, #106]
	cmp	r3, #256
	bne	.L550
	ldrh	r0, [r4, #104]
	bl	is_valid_sum
	cbz	r0, .L551
	movs	r3, #0
	adds	r5, r5, #1
	strb	r3, [r4, #36]
	strh	r5, [r4, #38]	@ movhi
	movs	r3, #26
.L552:
	movs	r1, #0
	strb	r3, [r4, #4]
	str	r1, [r4, #104]
	movs	r2, #32
	add	r0, r4, #72
	bl	memset
.L500:
	mov	r0, r7
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L551:
	ldrb	r3, [r4, #62]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #62]
	movs	r3, #27
	b	.L552
.L549:
	cmp	r9, #0
	beq	.L553
.L563:
	movs	r3, #0
	strb	r3, [r4, #36]
.L637:
	strb	r3, [r4, #62]
	movs	r3, #1
	strb	r3, [r4, #21]
	b	.L564
.L550:
	cmp	r9, #0
	beq	.L555
	movs	r3, #0
	strb	r3, [r4, #36]
.L556:
	movs	r3, #0
	b	.L637
.L643:
	.align	2
.L642:
	.word	.LC69
	.word	.LC1
	.word	.LC70
	.word	.LC71
	.word	.LC72
	.word	.LC73
.L553:
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L557
	ldrb	r3, [r4, #62]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	movs	r2, #1
	cmp	r3, #59
	strb	r3, [r4, #62]
	strb	r2, [r4, #21]
	bhi	.L558
.L564:
	str	r8, [sp]
	ldr	r1, .L644
	ldrh	r3, [r4, #38]
	ldr	r2, .L644+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r1, [r4, #36]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L568
	ldrh	r3, [r4, #38]
	cmp	r3, r8
	bne	.L569
	ldr	r2, .L644+8
	ldr	r1, .L644
	movs	r0, #5
	bl	furi_log_print_format
	b	.L640
.L555:
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L556
	ldrb	r3, [r4, #62]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	movs	r2, #1
	cmp	r3, #2
	strb	r3, [r4, #62]
	strb	r2, [r4, #21]
	bls	.L564
	movs	r0, #3
	ldr	r2, .L644+12
	ldr	r1, .L644
	bl	furi_log_print_format
	ldr	r0, [r4, #40]
	cbz	r0, .L567
	bl	free
	strd	r9, r9, [r4, #40]
.L567:
	movs	r1, #0
	str	r1, [r4, #104]
	movs	r2, #32
	add	r0, r4, #72
	bl	memset
	ldrh	r3, [r4, #38]
	adds	r3, r3, #1
	b	.L636
.L557:
	cmp	r6, #0
	bne	.L556
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cbnz	r3, .L561
	adds	r5, r5, #1
.L635:
	uxth	r5, r5
	lsls	r3, r5, #31
	strh	r5, [r4, #38]	@ movhi
	bpl	.L563
	b	.L556
.L561:
	adds	r5, r5, #2
	b	.L635
.L558:
	movs	r0, #3
	ldr	r2, .L644+12
	ldr	r1, .L644
	bl	furi_log_print_format
	ldr	r0, [r4, #40]
	cbz	r0, .L565
	bl	free
	strd	r9, r9, [r4, #40]
.L565:
	ldrh	r3, [r4, #38]
	adds	r3, r3, #2
.L636:
	uxth	r3, r3
	strh	r3, [r4, #38]	@ movhi
	movs	r3, #0
	strb	r3, [r4, #36]
	strb	r3, [r4, #62]
	b	.L564
.L569:
	movs	r3, #1
	strb	r3, [r4, #36]
	mov	r0, r4
	bl	mf_classic_nested_is_target_key_found
	cbz	r0, .L570
	ldrb	r2, [r4, #49]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L640
	ldrh	r3, [r4, #38]
	strb	r2, [r4, #36]
	adds	r3, r3, #1
	strh	r3, [r4, #38]	@ movhi
	b	.L640
.L570:
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L568
	ldrh	r3, [r4, #38]
	cmp	r3, r8
	bcs	.L568
	cbnz	r6, .L568
	strb	r6, [r4, #56]
	movs	r3, #6
	b	.L641
.L568:
	ldr	r2, .L644+16
	ldr	r1, .L644
	movs	r0, #6
	bl	furi_log_print_format
	movs	r3, #0
	strb	r3, [r4, #21]
	movs	r3, #27
	b	.L638
.L543:
	movs	r3, #0
	strh	r3, [r4, #38]	@ movhi
	b	.L639
.L645:
	.align	2
.L644:
	.word	.LC1
	.word	.LC74
	.word	.LC75
	.word	.LC73
	.word	.LC76
	.size	mf_classic_poller_handler_nested_controller, .-mf_classic_poller_handler_nested_controller
	.global	mf_classic_poller
	.section	.rodata.mf_classic_poller,"a"
	.align	2
	.type	mf_classic_poller, %object
	.size	mf_classic_poller, 24
mf_classic_poller:
	.word	mf_classic_poller_alloc
	.word	mf_classic_poller_free
	.word	mf_classic_poller_set_callback
	.word	mf_classic_poller_run
	.word	mf_classic_poller_detect
	.word	mf_classic_poller_get_data
	.section	.rodata.mf_classic_poller_dict_attack_handler,"a"
	.align	2
	.type	mf_classic_poller_dict_attack_handler, %object
	.size	mf_classic_poller_dict_attack_handler, 120
mf_classic_poller_dict_attack_handler:
	.word	mf_classic_poller_handler_detect_type
	.word	mf_classic_poller_handler_start
	.word	mf_classic_poller_handler_request_sector_trailer
	.word	mf_classic_handler_check_write_conditions
	.word	mf_classic_poller_handler_read_block
	.word	mf_classic_poller_handler_write_block
	.word	mf_classic_poller_handler_write_value_block
	.word	mf_classic_poller_handler_request_read_sector
	.word	mf_classic_poller_handler_request_read_sector_blocks
	.word	mf_classic_poller_handler_next_sector
	.word	mf_classic_poller_handler_analyze_backdoor
	.word	mf_classic_poller_handler_backdoor_read_sector
	.word	mf_classic_poller_handler_request_key
	.word	mf_classic_poller_handler_read_sector
	.word	mf_classic_poller_handler_auth_a
	.word	mf_classic_poller_handler_auth_b
	.word	mf_classic_poller_handler_key_reuse_start
	.word	mf_classic_poller_handler_key_reuse_start_no_offset
	.word	mf_classic_poller_handler_key_reuse_auth_key_a
	.word	mf_classic_poller_handler_key_reuse_auth_key_b
	.word	mf_classic_poller_handler_key_reuse_read_sector
	.word	mf_classic_poller_handler_success
	.word	mf_classic_poller_handler_fail
	.word	mf_classic_poller_handler_nested_analyze_prng
	.word	mf_classic_poller_handler_nested_calibrate
	.word	mf_classic_poller_handler_nested_collect_nt
	.word	mf_classic_poller_handler_nested_controller
	.word	mf_classic_poller_handler_nested_collect_nt_enc
	.word	mf_classic_poller_handler_nested_dict_attack
	.word	mf_classic_poller_handler_nested_log
	.global	valid_sums
	.section	.rodata.valid_sums,"a"
	.align	1
	.type	valid_sums, %object
	.size	valid_sums, 38
valid_sums:
	.short	0
	.short	32
	.short	56
	.short	64
	.short	80
	.short	96
	.short	104
	.short	112
	.short	120
	.short	128
	.short	136
	.short	144
	.short	152
	.short	160
	.short	176
	.short	192
	.short	200
	.short	224
	.short	256
	.global	mf_classic_backdoor_keys_count
	.section	.rodata.mf_classic_backdoor_keys_count,"a"
	.align	2
	.type	mf_classic_backdoor_keys_count, %object
	.size	mf_classic_backdoor_keys_count, 4
mf_classic_backdoor_keys_count:
	.word	3
	.global	mf_classic_backdoor_keys
	.section	.rodata.mf_classic_backdoor_keys,"a"
	.type	mf_classic_backdoor_keys, %object
	.size	mf_classic_backdoor_keys, 21
mf_classic_backdoor_keys:
	.ascii	"\243\226\357\244\342O"
	.byte	4
	.ascii	"\243\026g\250\316\301"
	.byte	2
	.ascii	"Q\2133T\347`"
	.byte	3
