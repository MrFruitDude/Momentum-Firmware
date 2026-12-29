@ Main firmware build of lib/nfc/protocols/mf_desfire/mf_desfire.c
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
	.file	"mf_desfire.c"
	.text
	.section	.text.mf_desfire_alloc,"ax",%progbits
	.align	1
	.global	mf_desfire_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_alloc, %function
mf_desfire_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #64
	bl	malloc
	mov	r4, r0
	bl	iso14443_4a_alloc
	str	r0, [r4]
	ldr	r0, .L2
	bl	simple_array_alloc
	str	r0, [r4, #48]
	ldr	r0, .L2+4
	bl	simple_array_alloc
	str	r0, [r4, #52]
	ldr	r0, .L2+8
	bl	simple_array_alloc
	str	r0, [r4, #56]
	bl	furi_string_alloc
	str	r0, [r4, #60]
	mov	r0, r4
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	mf_desfire_key_version_array_config
	.word	mf_desfire_app_id_array_config
	.word	mf_desfire_application_array_config
	.size	mf_desfire_alloc, .-mf_desfire_alloc
	.section	.rodata.mf_desfire_verify.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Mifare DESFire\000"
	.section	.text.mf_desfire_verify,"ax",%progbits
	.align	1
	.global	mf_desfire_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_verify, %function
mf_desfire_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	ldr	r1, .L5
	b	furi_string_equal_str
.L6:
	.align	2
.L5:
	.word	.LC0
	.size	mf_desfire_verify, .-mf_desfire_verify
	.section	.rodata.mf_desfire_load.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"PICC\000"
.LC2:
	.ascii	"Application\000"
.LC3:
	.ascii	"%s %02x%02x%02x\000"
	.section	.text.mf_desfire_load,"ax",%progbits
	.align	1
	.global	mf_desfire_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_load, %function
mf_desfire_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L8
.L42:
	mov	ip, #2
	.syntax unified
	sukima75:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	cmp	r1, #0
	beq	.L42
	bl	furi_string_alloc
	mov	r2, r5
	mov	r9, r0
	mov	r1, r6
	ldr	r0, [r4]
	bl	iso14443_4a_load
	mov	r5, r0
	cmp	r0, #0
	beq	.L10
	mov	r0, r6
	bl	mf_desfire_key_index_alloc
	mov	r1, r6
	mov	r5, r0
	adds	r0, r4, #4
	bl	mf_desfire_version_load
	cmp	r0, #0
	beq	.L10
	mov	r2, r6
	mov	r1, r5
	add	r0, r4, #32
	bl	mf_desfire_free_memory_load
	cmp	r0, #0
	beq	.L10
	ldr	r1, .L43
	mov	r3, r6
	mov	r2, r5
	add	r0, r4, #40
	bl	mf_desfire_key_settings_load
	cmp	r0, #0
	beq	.L10
	ldrb	r8, [r4, #45]	@ zero_extendqisi2
	ldr	r0, [r4, #48]
	ldr	r10, .L43
	mov	r1, r8
	bl	simple_array_init
	movs	r7, #0
.L12:
	cmp	r7, r8
	bcc	.L15
	bne	.L10
	mov	r1, r6
	add	r0, sp, #12
	bl	mf_desfire_application_count_load
	mov	r8, r0
	cmp	r0, #0
	beq	.L10
	ldr	r1, [sp, #12]
	cmp	r1, #0
	beq	.L18
	ldr	r0, [r4, #52]
	bl	simple_array_init
	ldr	r0, [r4, #52]
	bl	simple_array_get_data
	ldr	r1, [sp, #12]
	mov	r2, r6
	bl	mf_desfire_application_ids_load
	cmp	r0, #0
	beq	.L10
	ldr	r1, [sp, #12]
	ldr	r0, [r4, #56]
	ldr	fp, .L43+8
	bl	simple_array_init
	movs	r7, #0
.L19:
	ldr	r3, [sp, #12]
	cmp	r3, r7
	bls	.L23
	mov	r1, r7
	ldr	r0, [r4, #52]
	bl	simple_array_cget
	ldrb	r2, [r0, #2]	@ zero_extendqisi2
	ldrb	r3, [r0]	@ zero_extendqisi2
	str	r2, [sp, #4]
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	str	r2, [sp]
	mov	r1, fp
	ldr	r2, .L43+4
	mov	r0, r9
	bl	furi_string_printf
	mov	r1, r7
	ldr	r0, [r4, #56]
	bl	simple_array_get
	mov	r10, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r3, r6
	mov	r1, r0
	mov	r2, r5
	mov	r0, r10
	bl	mf_desfire_application_load
	cbnz	r0, .L20
.L23:
	ldr	r3, [sp, #12]
	cmp	r3, r7
	bne	.L10
.L18:
	mov	r0, r5
	bl	free
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r8
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L15:
	mov	r1, r7
	ldr	r0, [r4, #48]
	bl	simple_array_get
	mov	r3, r6
	mov	r2, r7
	mov	r1, r10
	bl	mf_desfire_key_version_load
	cbnz	r0, .L13
.L10:
	mov	r8, #0
	b	.L18
.L13:
	adds	r7, r7, #1
	b	.L12
.L20:
	adds	r7, r7, #1
	b	.L19
.L44:
	.align	2
.L43:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	mf_desfire_load, .-mf_desfire_load
	.section	.rodata.mf_desfire_save.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Mifare DESFire specific data\000"
	.section	.text.mf_desfire_save,"ax",%progbits
	.align	1
	.global	mf_desfire_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_save, %function
mf_desfire_save:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	sub	sp, sp, #20
	mov	r4, r0
	cbnz	r0, .L46
.L81:
	mov	ip, #2
	.syntax unified
	sukima266:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	cmp	r1, #0
	beq	.L81
	bl	furi_string_alloc
	mov	r1, r5
	mov	r8, r0
	ldr	r0, [r4]
	bl	iso14443_4a_save
	cmp	r0, #0
	beq	.L48
	ldr	r1, .L82
	mov	r0, r5
	bl	flipper_format_write_comment_cstr
	cbz	r0, .L48
	mov	r1, r5
	adds	r0, r4, #4
	bl	mf_desfire_version_save
	cbz	r0, .L48
	mov	r1, r5
	add	r0, r4, #32
	bl	mf_desfire_free_memory_save
	cbz	r0, .L48
	ldr	r1, .L82+4
	mov	r2, r5
	add	r0, r4, #40
	bl	mf_desfire_key_settings_save
	cbz	r0, .L48
	ldr	r0, [r4, #48]
	ldr	r9, .L82+4
	bl	simple_array_get_count
	movs	r6, #0
	mov	r7, r0
.L49:
	cmp	r6, r7
	bne	.L50
	ldr	r0, [r4, #52]
	bl	simple_array_get_count
	mov	r1, r5
	str	r0, [sp, #12]
	add	r0, sp, #12
	bl	mf_desfire_application_count_save
	mov	r7, r0
	cbz	r0, .L48
	ldr	r3, [sp, #12]
	cmp	r3, #0
	beq	.L53
	ldr	r0, [r4, #52]
	bl	simple_array_cget_data
	ldr	r1, [sp, #12]
	mov	r2, r5
	bl	mf_desfire_application_ids_save
	cmp	r0, #0
	bne	.L60
.L48:
	movs	r7, #0
	b	.L53
.L50:
	mov	r1, r6
	ldr	r0, [r4, #48]
	bl	simple_array_cget
	mov	r3, r5
	mov	r2, r6
	mov	r1, r9
	bl	mf_desfire_key_version_save
	cmp	r0, #0
	beq	.L48
	adds	r6, r6, #1
	b	.L49
.L55:
	adds	r6, r6, #1
.L54:
	ldr	r3, [sp, #12]
	cmp	r3, r6
	bls	.L58
	mov	r1, r6
	ldr	r0, [r4, #52]
	bl	simple_array_cget
	ldrb	r2, [r0, #2]	@ zero_extendqisi2
	ldrb	r3, [r0]	@ zero_extendqisi2
	str	r2, [sp, #4]
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	str	r2, [sp]
	mov	r1, r10
	mov	r2, r9
	mov	r0, r8
	bl	furi_string_printf
	mov	r1, r6
	ldr	r0, [r4, #56]
	bl	simple_array_cget
	mov	fp, r0
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, fp
	bl	mf_desfire_application_save
	cmp	r0, #0
	bne	.L55
.L58:
	ldr	r3, [sp, #12]
	cmp	r3, r6
	bne	.L48
.L53:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L60:
	ldr	r9, .L82+8
	ldr	r10, .L82+12
	movs	r6, #0
	b	.L54
.L83:
	.align	2
.L82:
	.word	.LC4
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	mf_desfire_save, .-mf_desfire_save
	.section	.text.mf_desfire_is_equal,"ax",%progbits
	.align	1
	.global	mf_desfire_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_is_equal, %function
mf_desfire_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L85
.L96:
	mov	ip, #2
	.syntax unified
	sukima451:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L85:
	cmp	r1, #0
	beq	.L96
	ldr	r1, [r1]
	ldr	r0, [r0]
	bl	iso14443_4a_is_equal
	cbnz	r0, .L87
.L89:
	movs	r0, #0
.L88:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
.L87:
	movs	r2, #28
	adds	r1, r5, #4
	adds	r0, r4, #4
	bl	memcmp
	cmp	r0, #0
	bne	.L89
	movs	r2, #8
	add	r1, r5, #32
	add	r0, r4, #32
	bl	memcmp
	cmp	r0, #0
	bne	.L89
	movs	r2, #7
	add	r1, r5, #40
	add	r0, r4, #40
	bl	memcmp
	cmp	r0, #0
	bne	.L89
	ldr	r1, [r5, #48]
	ldr	r0, [r4, #48]
	bl	simple_array_is_equal
	cmp	r0, #0
	beq	.L89
	ldr	r1, [r5, #52]
	ldr	r0, [r4, #52]
	bl	simple_array_is_equal
	cmp	r0, #0
	beq	.L89
	ldr	r1, [r5, #56]
	ldr	r0, [r4, #56]
	bl	simple_array_is_equal
	b	.L88
	.size	mf_desfire_is_equal, .-mf_desfire_is_equal
	.section	.text.mf_desfire_get_base_data.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_get_base_data.part.0, %function
mf_desfire_get_base_data.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima535:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	mf_desfire_get_base_data.part.0, .-mf_desfire_get_base_data.part.0
	.thumb_set mf_desfire_set_uid.part.0,mf_desfire_get_base_data.part.0
	.thumb_set mf_desfire_get_uid.part.0,mf_desfire_get_base_data.part.0
	.thumb_set mf_desfire_free.part.0,mf_desfire_get_base_data.part.0
	.thumb_set mf_desfire_reset.part.0,mf_desfire_get_base_data.part.0
	.section	.text.mf_desfire_get_base_data,"ax",%progbits
	.align	1
	.global	mf_desfire_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_get_base_data, %function
mf_desfire_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L99
	bl	mf_desfire_get_base_data.part.0
.L99:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	mf_desfire_get_base_data, .-mf_desfire_get_base_data
	.section	.text.mf_desfire_reset,"ax",%progbits
	.align	1
	.global	mf_desfire_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_reset, %function
mf_desfire_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L101
	bl	mf_desfire_reset.part.0
.L101:
	mov	r5, r0
	ldr	r0, [r5], #4
	bl	iso14443_4a_reset
	movs	r2, #28
	movs	r1, #0
	mov	r0, r5
	bl	memset
	movs	r3, #0
	ldr	r0, [r4, #48]
	str	r3, [r4, #32]	@ unaligned
	str	r3, [r4, #36]	@ unaligned
	bl	simple_array_reset
	ldr	r0, [r4, #52]
	bl	simple_array_reset
	ldr	r0, [r4, #56]
	pop	{r3, r4, r5, lr}
	b	simple_array_reset
	.size	mf_desfire_reset, .-mf_desfire_reset
	.section	.text.mf_desfire_copy,"ax",%progbits
	.align	1
	.global	mf_desfire_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_copy, %function
mf_desfire_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L103
.L105:
	mov	ip, #2
	.syntax unified
	sukima604:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L103:
	cmp	r1, #0
	beq	.L105
	mov	r7, r5
	mov	r6, r4
	bl	mf_desfire_reset
	ldr	r1, [r7], #4
	ldr	r0, [r6], #4
	bl	iso14443_4a_copy
	ldmia	r7!, {r0, r1, r2, r3}
	stmia	r6!, {r0, r1, r2, r3}
	ldm	r7, {r0, r1, r2}
	stm	r6, {r0, r1, r2}
	ldrd	r0, r1, [r5, #32]
	add	r3, r4, #32
	stm	r3, {r0, r1}
	ldrd	r0, r1, [r5, #40]
	strh	r1, [r4, #44]	@ movhi
	lsrs	r1, r1, #16
	str	r0, [r4, #40]
	strb	r1, [r4, #46]
	ldr	r0, [r4, #48]
	ldr	r1, [r5, #48]
	bl	simple_array_copy
	ldr	r1, [r5, #52]
	ldr	r0, [r4, #52]
	bl	simple_array_copy
	ldr	r1, [r5, #56]
	ldr	r0, [r4, #56]
	pop	{r3, r4, r5, r6, r7, lr}
	b	simple_array_copy
	.size	mf_desfire_copy, .-mf_desfire_copy
	.section	.text.mf_desfire_free,"ax",%progbits
	.align	1
	.global	mf_desfire_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_free, %function
mf_desfire_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L107
	bl	mf_desfire_free.part.0
.L107:
	bl	mf_desfire_reset
	ldr	r0, [r4, #56]
	bl	simple_array_free
	ldr	r0, [r4, #52]
	bl	simple_array_free
	ldr	r0, [r4, #48]
	bl	simple_array_free
	ldr	r0, [r4]
	bl	iso14443_4a_free
	ldr	r0, [r4, #60]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	mf_desfire_free, .-mf_desfire_free
	.section	.text.mf_desfire_get_uid,"ax",%progbits
	.align	1
	.global	mf_desfire_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_get_uid, %function
mf_desfire_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L109
	mov	ip, #2
	.syntax unified
	sukima682:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L109:
	cbnz	r1, .L110
	bl	mf_desfire_get_uid.part.0
.L110:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_4a_get_uid
	.size	mf_desfire_get_uid, .-mf_desfire_get_uid
	.section	.text.mf_desfire_set_uid,"ax",%progbits
	.align	1
	.global	mf_desfire_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_set_uid, %function
mf_desfire_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L112
	bl	mf_desfire_set_uid.part.0
.L112:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_4a_set_uid
	.size	mf_desfire_set_uid, .-mf_desfire_set_uid
	.section	.rodata.mf_desfire_get_device_name.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Unknown %s\000"
.LC6:
	.ascii	"%s %s %s\000"
.LC7:
	.ascii	"%s %s\000"
	.section	.text.mf_desfire_get_device_name,"ax",%progbits
	.align	1
	.global	mf_desfire_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_get_device_name, %function
mf_desfire_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbnz	r0, .L114
	mov	ip, #2
	.syntax unified
	sukima728:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L114:
	ldrb	r3, [r0, #7]	@ zero_extendqisi2
	ldrb	r6, [r0, #8]	@ zero_extendqisi2
	ldrb	r5, [r0, #9]	@ zero_extendqisi2
	ldr	r0, [r0, #60]
	cmp	r3, #34
	beq	.L128
	bhi	.L116
	cmp	r3, #1
	beq	.L129
	cmp	r3, #18
	beq	.L130
	cbnz	r3, .L134
	cmp	r6, #2
	bne	.L134
	cmp	r5, #255
	bne	.L134
	mov	r2, r3
	movs	r3, #1
.L118:
	ldr	r5, .L140
	ldr	r2, [r5, r2, lsl #2]
	ldr	r5, .L140+4
	ldr	r3, [r5, r3, lsl #2]
	cmp	r1, #0
	bne	.L127
	str	r3, [sp]
	ldr	r1, .L140+8
	mov	r3, r2
	ldr	r2, .L140+12
	bl	furi_string_printf
	b	.L126
.L116:
	cmp	r3, #51
	ite	eq
	moveq	r2, #4
	movne	r2, #5
.L115:
	sub	r7, r5, #22
	cmp	r7, #8
	bhi	.L119
	tbb	[pc, r7]
.L121:
	.byte	(.L125-.L121)/2
	.byte	(.L119-.L121)/2
	.byte	(.L124-.L121)/2
	.byte	(.L119-.L121)/2
	.byte	(.L135-.L121)/2
	.byte	(.L119-.L121)/2
	.byte	(.L122-.L121)/2
	.byte	(.L119-.L121)/2
	.byte	(.L120-.L121)/2
	.p2align 1
.L128:
	movs	r2, #3
	b	.L115
.L129:
	mov	r2, r3
	b	.L115
.L130:
	movs	r2, #2
	b	.L115
.L134:
	movs	r2, #5
	b	.L115
.L125:
	movs	r3, #0
.L123:
	cmp	r2, #5
	bne	.L118
	ldr	r2, .L140+12
	ldr	r1, .L140+16
	bl	furi_string_printf
.L126:
	ldr	r0, [r4, #60]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_get_cstr
.L124:
	movs	r3, #1
	b	.L123
.L122:
	movs	r3, #3
	b	.L123
.L120:
	movs	r3, #4
	b	.L123
.L119:
	cbnz	r3, .L137
	cmp	r6, #2
	bne	.L137
	cmp	r5, #255
	ite	ne
	movne	r3, #5
	moveq	r3, #1
	b	.L123
.L135:
	movs	r3, #2
	b	.L123
.L137:
	movs	r3, #5
	b	.L123
.L127:
	ldr	r1, .L140+20
	bl	furi_string_printf
	b	.L126
.L141:
	.align	2
.L140:
	.word	mf_desfire_type_strings
	.word	mf_desfire_size_strings
	.word	.LC6
	.word	.LC0
	.word	.LC5
	.word	.LC7
	.size	mf_desfire_get_device_name, .-mf_desfire_get_device_name
	.section	.text.mf_desfire_get_application,"ax",%progbits
	.align	1
	.global	mf_desfire_get_application
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_get_application, %function
mf_desfire_get_application:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r0
	cbnz	r0, .L143
.L148:
	mov	ip, #2
	.syntax unified
	sukima896:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L143:
	cmp	r1, #0
	beq	.L148
	movs	r4, #0
	mov	r6, r4
	b	.L144
.L146:
	mov	r1, r4
	ldr	r0, [r5, #52]
	bl	simple_array_cget
	movs	r2, #3
	mov	r1, r0
	mov	r0, r7
	bl	memcmp
	cbnz	r0, .L145
	ldr	r0, [r5, #56]
	mov	r1, r4
	bl	simple_array_get
	mov	r6, r0
.L145:
	adds	r4, r4, #1
.L144:
	ldr	r0, [r5, #52]
	bl	simple_array_get_count
	cmp	r0, r4
	bhi	.L146
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_desfire_get_application, .-mf_desfire_get_application
	.section	.text.mf_desfire_get_file_settings,"ax",%progbits
	.align	1
	.global	mf_desfire_get_file_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_get_file_settings, %function
mf_desfire_get_file_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r0
	cbnz	r0, .L150
.L155:
	mov	ip, #2
	.syntax unified
	sukima955:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L150:
	cmp	r1, #0
	beq	.L155
	movs	r4, #0
	mov	r6, r4
	b	.L151
.L153:
	ldr	r0, [r5, #12]
	mov	r1, r4
	bl	simple_array_cget
	ldrb	r2, [r7]	@ zero_extendqisi2
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L152
	ldr	r0, [r5, #16]
	mov	r1, r4
	bl	simple_array_get
	mov	r6, r0
.L152:
	adds	r4, r4, #1
.L151:
	ldr	r0, [r5, #12]
	bl	simple_array_get_count
	cmp	r0, r4
	bhi	.L153
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_desfire_get_file_settings, .-mf_desfire_get_file_settings
	.section	.text.mf_desfire_get_file_data,"ax",%progbits
	.align	1
	.global	mf_desfire_get_file_data
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_get_file_data, %function
mf_desfire_get_file_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r0
	cbnz	r0, .L157
.L162:
	mov	ip, #2
	.syntax unified
	sukima1011:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L157:
	cmp	r1, #0
	beq	.L162
	movs	r4, #0
	mov	r6, r4
	b	.L158
.L160:
	ldr	r0, [r5, #12]
	mov	r1, r4
	bl	simple_array_cget
	ldrb	r2, [r7]	@ zero_extendqisi2
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L159
	ldr	r0, [r5, #20]
	mov	r1, r4
	bl	simple_array_get
	mov	r6, r0
.L159:
	adds	r4, r4, #1
.L158:
	ldr	r0, [r5, #12]
	bl	simple_array_get_count
	cmp	r0, r4
	bhi	.L160
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_desfire_get_file_data, .-mf_desfire_get_file_data
	.global	nfc_device_mf_desfire
	.section	.rodata.nfc_device_mf_desfire,"a"
	.align	2
	.type	nfc_device_mf_desfire, %object
	.size	nfc_device_mf_desfire, 52
nfc_device_mf_desfire:
	.word	.LC0
	.word	mf_desfire_alloc
	.word	mf_desfire_free
	.word	mf_desfire_reset
	.word	mf_desfire_copy
	.word	mf_desfire_verify
	.word	mf_desfire_load
	.word	mf_desfire_save
	.word	mf_desfire_is_equal
	.word	mf_desfire_get_device_name
	.word	mf_desfire_get_uid
	.word	mf_desfire_set_uid
	.word	mf_desfire_get_base_data
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"2K\000"
.LC9:
	.ascii	"4K\000"
.LC10:
	.ascii	"8K\000"
.LC11:
	.ascii	"16K\000"
.LC12:
	.ascii	"32K\000"
.LC13:
	.ascii	"\000"
	.section	.rodata.mf_desfire_size_strings,"a"
	.align	2
	.type	mf_desfire_size_strings, %object
	.size	mf_desfire_size_strings, 24
mf_desfire_size_strings:
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.section	.rodata.str1.1
.LC14:
	.ascii	"(MF3ICD40)\000"
.LC15:
	.ascii	"EV1\000"
.LC16:
	.ascii	"EV2\000"
.LC17:
	.ascii	"EV2 XL\000"
.LC18:
	.ascii	"EV3\000"
.LC19:
	.ascii	"UNK\000"
	.section	.rodata.mf_desfire_type_strings,"a"
	.align	2
	.type	mf_desfire_type_strings, %object
	.size	mf_desfire_type_strings, 24
mf_desfire_type_strings:
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
