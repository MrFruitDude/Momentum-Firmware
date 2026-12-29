@ Main firmware build of furi/core/record.c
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
	.file	"record.c"
	.text
	.section	.text.m_core_cstr_hash,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_core_cstr_hash, %function
m_core_cstr_hash:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L4
	subs	r3, r0, #1
	movs	r0, #0
.L2:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	cbnz	r2, .L3
	orr	r0, r0, r0, lsr #16
	bx	lr
.L3:
	muls	r0, r1, r0
	eors	r0, r0, r2
	b	.L2
.L5:
	.align	2
.L4:
	.word	-2128831035
	.size	m_core_cstr_hash, .-m_core_cstr_hash
	.section	.text.furi_record_lock.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_lock.part.0, %function
furi_record_lock.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima41:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_record_lock.part.0, .-furi_record_lock.part.0
	.thumb_set furi_record_data_get_or_create.part.0,furi_record_lock.part.0
	.thumb_set furi_record_unlock.part.0,furi_record_lock.part.0
	.section	.text.furi_record_lock,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_lock, %function
furi_record_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L9
	ldr	r3, [r3]
	mov	r1, #-1
	ldr	r0, [r3]
	bl	furi_mutex_acquire
	cbz	r0, .L7
	bl	furi_record_lock.part.0
.L7:
	pop	{r3, pc}
.L10:
	.align	2
.L9:
	.word	furi_record
	.size	furi_record_lock, .-furi_record_lock
	.section	.text.furi_record_unlock,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_unlock, %function
furi_record_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L13
	ldr	r3, [r3]
	ldr	r0, [r3]
	bl	furi_mutex_release
	cbz	r0, .L11
	bl	furi_record_unlock.part.0
.L11:
	pop	{r3, pc}
.L14:
	.align	2
.L13:
	.word	furi_record
	.size	furi_record_unlock, .-furi_record_unlock
	.section	.text.FuriRecordDataDict_array_list_pair_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	FuriRecordDataDict_array_list_pair_resize, %function
FuriRecordDataDict_array_list_pair_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, [r0]
	cmp	r3, r1
	mov	r4, r0
	mov	r5, r1
	bhi	.L28
	bcs	.L15
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L22
	cmp	r1, #1073741824
	bcc	.L23
.L24:
	bl	abort
.L20:
	ldr	r3, [r4, #8]
	ldr	r7, [r3, r6, lsl #2]
	str	r8, [r3, r6, lsl #2]
.L18:
	cbnz	r7, .L19
	adds	r6, r6, #1
.L16:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L20
.L27:
	str	r5, [r4]
.L15:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L19:
	ldrd	r9, r0, [r7]
	bl	free
	mov	r0, r7
	bl	free
	mov	r7, r9
	b	.L18
.L28:
	mov	r6, r1
	mov	r8, #0
	b	.L16
.L23:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L24
	strd	r5, r0, [r4, #4]
.L22:
	ldr	r3, [r4]
	movs	r2, #0
.L25:
	cmp	r5, r3
	bls	.L27
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L25
	.size	FuriRecordDataDict_array_list_pair_resize, .-FuriRecordDataDict_array_list_pair_resize
	.section	.text.furi_record_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_get, %function
furi_record_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, .L38
	ldr	r4, [r3]
	mov	r5, r0
	bl	m_core_cstr_hash
	ldr	r3, [r4, #16]
	ldr	r2, [r4, #24]
	subs	r3, r3, #1
	ands	r3, r3, r0
	ldr	r4, [r2, r3, lsl #2]
.L34:
	cbz	r4, .L33
	ldr	r0, [r4, #4]
	mov	r1, r5
	bl	strcmp
	cbnz	r0, .L35
	adds	r4, r4, #8
.L33:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L35:
	ldr	r4, [r4]
	b	.L34
.L39:
	.align	2
.L38:
	.word	furi_record
	.size	furi_record_get, .-furi_record_get
	.section	.text.furi_record_data_get_or_create,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_data_get_or_create, %function
furi_record_data_get_or_create:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r5, .L63
	ldr	r3, [r5]
	sub	sp, sp, #44
	mov	r8, r0
	cbnz	r3, .L41
	bl	furi_record_data_get_or_create.part.0
.L41:
	bl	furi_record_get
	mov	r4, r0
	cmp	r0, #0
	bne	.L40
	bl	furi_event_flag_alloc
	ldr	r5, [r5]
	str	r4, [sp, #24]
	strd	r0, r4, [sp, #16]
	mov	r0, r8
	bl	m_core_cstr_hash
	ldr	r7, [r5, #16]
	ldr	r9, [r5, #24]
	subs	r7, r7, #1
	ands	r7, r7, r0
	ldr	r10, [r9, r7, lsl #2]
	mov	r4, r10
.L43:
	cbnz	r4, .L46
	movs	r0, #20
	bl	malloc
	mov	r6, r0
	cbnz	r0, .L47
.L49:
	bl	abort
.L46:
	ldr	r0, [r4, #4]
	mov	r1, r8
	bl	strcmp
	cbnz	r0, .L44
	add	r3, sp, #16
	ldmia	r3!, {r0, r1}
	str	r0, [r4, #8]	@ unaligned
	ldr	r0, [r3]
	str	r1, [r4, #12]	@ unaligned
	str	r0, [r4, #16]	@ unaligned
.L45:
	mov	r0, r8
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_record_get
.L44:
	ldr	r4, [r4]
	b	.L43
.L47:
	add	r3, sp, #16
	str	r10, [r0]
	str	r0, [r9, r7, lsl #2]
	ldm	r3, {r0, r1, r2}
	add	r7, sp, #28
	stm	r7, {r0, r1, r2}
	mov	r0, r8
	bl	strdup
	str	r0, [r6, #4]
	ldm	r7, {r0, r1, r2}
	adds	r6, r6, #8
	stm	r6, {r0, r1, r2}
	ldr	r3, [r5, #4]
	ldr	r2, [r5, #12]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r3, [r5, #4]
	bls	.L45
	ldr	r9, [r5, #16]
	cmp	r9, r9, lsl #1
	lsl	r7, r9, #1
	bcs	.L49
	mov	r1, r7
	add	r0, r5, #16
	bl	FuriRecordDataDict_array_list_pair_resize
	lsl	fp, r9, #2
	subs	r2, r7, #1
	mov	r3, fp
	str	r2, [sp, #4]
.L50:
	cmp	r9, r4
	bne	.L58
	cmp	r7, #16
	ite	hi
	lsrhi	r7, r7, #2
	movls	r7, #0
	movs	r3, #3
	str	r7, [r5, #8]
	udiv	r3, fp, r3
	str	r3, [r5, #12]
	b	.L45
.L58:
	ldr	r2, [r5, #24]
	ldr	r6, [r2, r4, lsl #2]
	add	r1, r2, r4, lsl #2
	str	r1, [sp]
	cbnz	r6, .L51
.L57:
	adds	r4, r4, #1
	adds	r3, r3, #4
	b	.L50
.L51:
	add	r10, r2, r3
	movs	r2, #0
.L56:
	ldr	r0, [r6, #4]
	strd	r2, r3, [sp, #8]
	bl	m_core_cstr_hash
	ldr	r3, [sp, #4]
	ldr	r1, [r6]
	ands	r0, r0, r3
	cmp	r9, r0
	ldr	r3, [sp, #12]
	bhi	.L52
	ldr	r2, [sp, #8]
	cbnz	r2, .L53
	ldr	r0, [sp]
	str	r1, [r0]
.L54:
	ldr	r0, [r10]
	str	r0, [r6]
	str	r6, [r10]
.L62:
	mov	r6, r1
	cmp	r1, #0
	bne	.L56
	b	.L57
.L53:
	str	r1, [r2]
	b	.L54
.L52:
	mov	r2, r6
	b	.L62
.L40:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L64:
	.align	2
.L63:
	.word	furi_record
	.size	furi_record_data_get_or_create, .-furi_record_data_get_or_create
	.section	.text.furi_record_init,"ax",%progbits
	.align	1
	.global	furi_record_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_init, %function
furi_record_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #28
	bl	malloc
	ldr	r5, .L66
	mov	r4, r0
	str	r0, [r5]
	movs	r0, #0
	bl	furi_mutex_alloc
	str	r0, [r4]
	ldr	r4, [r5]
	movs	r1, #16
	movs	r5, #0
	strd	r5, r5, [r4, #16]
	str	r5, [r4, #4]
	str	r5, [r4, #24]
	adds	r0, r4, r1
	bl	FuriRecordDataDict_array_list_pair_resize
	movs	r3, #10
	str	r5, [r4, #8]
	str	r3, [r4, #12]
	pop	{r3, r4, r5, pc}
.L67:
	.align	2
.L66:
	.word	furi_record
	.size	furi_record_init, .-furi_record_init
	.section	.text.furi_record_exists,"ax",%progbits
	.align	1
	.global	furi_record_exists
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_exists, %function
furi_record_exists:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L72
	ldr	r3, [r3]
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L69
.L71:
	mov	ip, #2
	.syntax unified
	sukima492:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	cmp	r0, #0
	beq	.L71
	bl	furi_record_lock
	mov	r0, r4
	bl	furi_record_get
	mov	r4, r0
	bl	furi_record_unlock
	subs	r0, r4, #0
	it	ne
	movne	r0, #1
	pop	{r4, pc}
.L73:
	.align	2
.L72:
	.word	furi_record
	.size	furi_record_exists, .-furi_record_exists
	.section	.text.furi_record_create,"ax",%progbits
	.align	1
	.global	furi_record_create
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_create, %function
furi_record_create:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, .L81
	ldr	r3, [r3]
	mov	r5, r0
	mov	r4, r1
	cbnz	r3, .L75
.L80:
	mov	ip, #2
	.syntax unified
	sukima535:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	cmp	r0, #0
	beq	.L80
	cmp	r1, #0
	beq	.L80
	bl	furi_record_lock
	mov	r0, r5
	bl	furi_record_data_get_or_create
	ldr	r3, [r0, #4]
	cmp	r3, #0
	bne	.L80
	str	r4, [r0, #4]
	movs	r1, #1
	ldr	r0, [r0]
	bl	furi_event_flag_set
	pop	{r3, r4, r5, lr}
	b	furi_record_unlock
.L82:
	.align	2
.L81:
	.word	furi_record
	.size	furi_record_create, .-furi_record_create
	.section	.text.furi_record_destroy,"ax",%progbits
	.align	1
	.global	furi_record_destroy
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_destroy, %function
furi_record_destroy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, .L107
	ldr	r3, [r4]
	mov	r6, r0
	cbnz	r3, .L84
.L106:
	mov	ip, #2
	.syntax unified
	sukima581:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	cmp	r0, #0
	beq	.L106
	bl	furi_record_lock
	mov	r0, r6
	bl	furi_record_get
	cmp	r0, #0
	beq	.L106
	ldr	r8, [r0, #8]
	cmp	r8, #0
	bne	.L100
	ldr	r0, [r0]
	bl	furi_event_flag_free
	ldr	r4, [r4]
	mov	r0, r6
	bl	m_core_cstr_hash
	ldr	r7, [r4, #16]
	ldr	r10, [r4, #24]
	subs	r7, r7, #1
	ands	r7, r7, r0
	mov	r9, r8
	ldr	r5, [r10, r7, lsl #2]
.L88:
	cbz	r5, .L91
	ldr	fp, [r5, #4]
	mov	r1, r6
	mov	r0, fp
	bl	strcmp
	ldr	r3, [r5]
	cbnz	r0, .L101
	cmp	r9, #0
	bne	.L89
	str	r3, [r10, r7, lsl #2]
.L90:
	mov	r0, fp
	bl	free
	mov	r0, r5
	bl	free
	ldr	r3, [r4, #4]
	subs	r3, r3, #1
	str	r3, [r4, #4]
.L91:
	ldrd	r2, r3, [r4, #4]
	cmp	r2, r3
	bcs	.L93
	ldr	r5, [r4, #16]
	lsrs	r1, r5, #1
	movs	r0, #0
	mov	r3, r1
.L94:
	cmp	r5, r3
	bhi	.L98
	add	r0, r4, #16
	bl	FuriRecordDataDict_array_list_pair_resize
	movs	r2, #3
	cmp	r5, #33
	it	hi
	lsrhi	r8, r5, r2
	bic	r3, r5, #1
	str	r8, [r4, #8]
	udiv	r3, r3, r2
	str	r3, [r4, #12]
.L93:
	movs	r4, #1
.L87:
	bl	furi_record_unlock
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L89:
	str	r3, [r9]
	b	.L90
.L101:
	mov	r9, r5
	mov	r5, r3
	b	.L88
.L98:
	ldr	r6, [r4, #24]
	ldr	ip, [r6, r3, lsl #2]
	lsl	lr, r3, #2
	cmp	ip, #0
	beq	.L95
	ldr	r2, [r6, r0]
	adds	r7, r6, r0
.L96:
	cbnz	r2, .L97
	str	ip, [r7]
	str	r2, [r6, lr]
.L95:
	adds	r3, r3, #1
	adds	r0, r0, #4
	b	.L94
.L97:
	mov	r7, r2
	ldr	r2, [r2]
	b	.L96
.L100:
	movs	r4, #0
	b	.L87
.L108:
	.align	2
.L107:
	.word	furi_record
	.size	furi_record_destroy, .-furi_record_destroy
	.section	.text.furi_record_open,"ax",%progbits
	.align	1
	.global	furi_record_open
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_open, %function
furi_record_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L115
	ldr	r3, [r3]
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L110
.L114:
	mov	ip, #2
	.syntax unified
	sukima739:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L110:
	cmp	r0, #0
	beq	.L114
	bl	furi_record_lock
	mov	r0, r4
	bl	furi_record_data_get_or_create
	ldr	r3, [r0, #8]
	mov	r4, r0
	adds	r3, r3, #1
	str	r3, [r0, #8]
	bl	furi_record_unlock
	ldr	r0, [r4]
	mov	r3, #-1
	movs	r2, #2
	movs	r1, #1
	bl	furi_event_flag_wait
	cmp	r0, #1
	bne	.L114
	ldr	r0, [r4, #4]
	pop	{r4, pc}
.L116:
	.align	2
.L115:
	.word	furi_record
	.size	furi_record_open, .-furi_record_open
	.section	.text.furi_record_close,"ax",%progbits
	.align	1
	.global	furi_record_close
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_record_close, %function
furi_record_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L123
	ldr	r3, [r3]
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L118
.L122:
	mov	ip, #2
	.syntax unified
	sukima790:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	cmp	r0, #0
	beq	.L122
	bl	furi_record_lock
	mov	r0, r4
	bl	furi_record_get
	cmp	r0, #0
	beq	.L122
	ldr	r3, [r0, #8]
	subs	r3, r3, #1
	pop	{r4, lr}
	str	r3, [r0, #8]
	b	furi_record_unlock
.L124:
	.align	2
.L123:
	.word	furi_record
	.size	furi_record_close, .-furi_record_close
	.section	.bss.furi_record,"aw",%nobits
	.align	2
	.type	furi_record, %object
	.size	furi_record, 4
furi_record:
	.space	4
