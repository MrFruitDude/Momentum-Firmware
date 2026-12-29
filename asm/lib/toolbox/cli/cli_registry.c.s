@ Main firmware build of lib/toolbox/cli/cli_registry.c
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
	.file	"cli_registry.c"
	.text
	.section	.text.CliCommandDict_list_pair_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	CliCommandDict_list_pair_reset, %function
CliCommandDict_list_pair_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #0
	ldr	r4, [r0]
	str	r3, [r0]
.L2:
	cbnz	r4, .L3
	pop	{r3, r4, r5, pc}
.L3:
	ldrd	r5, r0, [r4]
	bl	furi_string_free
	mov	r0, r4
	bl	free
	mov	r4, r5
	b	.L2
	.size	CliCommandDict_list_pair_reset, .-CliCommandDict_list_pair_reset
	.section	.text.CliCommandDict_array_list_pair_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	CliCommandDict_array_list_pair_resize, %function
CliCommandDict_array_list_pair_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	cmp	r3, r1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bhi	.L15
	bcs	.L4
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L9
	cmp	r1, #1073741824
	bcc	.L10
.L11:
	bl	abort
.L7:
	ldr	r0, [r4, #8]
	add	r0, r0, r6, lsl #2
	bl	CliCommandDict_list_pair_reset
	adds	r6, r6, #1
.L5:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L7
.L14:
	str	r5, [r4]
.L4:
	pop	{r4, r5, r6, pc}
.L15:
	mov	r6, r1
	b	.L5
.L10:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L11
	strd	r5, r0, [r4, #4]
.L9:
	ldr	r3, [r4]
	movs	r2, #0
.L12:
	cmp	r5, r3
	bls	.L14
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L12
	.size	CliCommandDict_array_list_pair_resize, .-CliCommandDict_array_list_pair_resize
	.section	.text.CliCommandDict_array_list_pair_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	CliCommandDict_array_list_pair_reset, %function
CliCommandDict_array_list_pair_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
.L21:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L22
	movs	r3, #0
	str	r3, [r4]
	pop	{r3, r4, r5, pc}
.L22:
	ldr	r0, [r4, #8]
	add	r0, r0, r5, lsl #2
	bl	CliCommandDict_list_pair_reset
	adds	r5, r5, #1
	b	.L21
	.size	CliCommandDict_array_list_pair_reset, .-CliCommandDict_array_list_pair_reset
	.section	.text.CliCommandDict_set_at,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	CliCommandDict_set_at, %function
CliCommandDict_set_at:
	@ args = 16, pretend = 8, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	sp, sp, #8
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #28
	mov	r8, r1
	mov	r0, r8
	add	r1, sp, #64
	stm	r1, {r2, r3}
	bl	furi_string_hash
	ldr	r7, [r5, #12]
	ldr	r9, [r5, #20]
	subs	r7, r7, #1
	ands	r7, r7, r0
	ldr	r4, [r9, r7, lsl #2]
.L24:
	cbnz	r4, .L28
	movs	r0, #24
	bl	malloc
	mov	r6, r0
	cbnz	r0, .L29
.L31:
	bl	abort
.L28:
	ldr	r0, [r4, #4]
	mov	r1, r8
	bl	furi_string_equal
	cbz	r0, .L25
	add	r2, sp, #64
	adds	r4, r4, #8
	add	r5, sp, #80
.L26:
	mov	r3, r2
	ldmia	r3!, {r0, r1}
	cmp	r3, r5
	str	r0, [r4]	@ unaligned
	str	r1, [r4, #4]	@ unaligned
	mov	r2, r3
	add	r4, r4, #8
	bne	.L26
.L23:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	sp, sp, #8
	bx	lr
.L25:
	ldr	r4, [r4]
	b	.L24
.L29:
	ldr	r3, [r9, r7, lsl #2]
	str	r3, [r0]
	add	r3, sp, #64
	str	r0, [r9, r7, lsl #2]
	ldm	r3, {r0, r1, r2, r3}
	add	r7, sp, #8
	stm	r7, {r0, r1, r2, r3}
	mov	r0, r8
	bl	furi_string_alloc_set
	str	r0, [r6, #4]
	ldm	r7, {r0, r1, r2, r3}
	adds	r6, r6, #8
	stm	r6, {r0, r1, r2, r3}
	ldr	r3, [r5]
	ldr	r2, [r5, #8]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r3, [r5]
	bls	.L23
	ldr	r8, [r5, #12]
	cmp	r8, r8, lsl #1
	lsl	r7, r8, #1
	bcs	.L31
	mov	r1, r7
	add	r0, r5, #12
	bl	CliCommandDict_array_list_pair_resize
	lsl	r9, r8, #2
	subs	r3, r7, #1
	mov	r10, r9
	str	r3, [sp]
.L32:
	cmp	r8, r4
	bne	.L39
	cmp	r7, #16
	ite	hi
	lsrhi	r7, r7, #2
	movls	r7, #0
	movs	r3, #3
	str	r7, [r5, #4]
	udiv	r3, r9, r3
	str	r3, [r5, #8]
	b	.L23
.L39:
	ldr	r3, [r5, #20]
	ldr	r6, [r3, r4, lsl #2]
	add	r1, r3, r4, lsl #2
	cbnz	r6, .L41
.L38:
	adds	r4, r4, #1
	add	r10, r10, #4
	b	.L32
.L41:
	mov	fp, #0
.L33:
	ldr	r0, [r6, #4]
	str	r1, [sp, #4]
	bl	furi_string_hash
	ldr	r3, [sp]
	ldr	r2, [r6]
	ldr	r1, [sp, #4]
	ands	r0, r0, r3
	cmp	r8, r0
	bhi	.L34
	ldr	r3, [r5, #20]
	add	r3, r3, r10
	cmp	fp, #0
	bne	.L35
	str	r2, [r1]
.L36:
	ldr	r0, [r3]
	str	r0, [r6]
	str	r6, [r3]
.L45:
	mov	r6, r2
	cmp	r2, #0
	bne	.L33
	b	.L38
.L35:
	str	r2, [fp]
	b	.L36
.L34:
	mov	fp, r6
	b	.L45
	.size	CliCommandDict_set_at, .-CliCommandDict_set_at
	.section	.text.cli_registry_alloc,"ax",%progbits
	.align	1
	.global	cli_registry_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_alloc, %function
cli_registry_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #28
	bl	malloc
	movs	r5, #0
	mov	r4, r0
	str	r5, [r0]
	str	r5, [r0, #20]
	strd	r5, r5, [r0, #12]
	movs	r1, #16
	adds	r0, r0, #12
	bl	CliCommandDict_array_list_pair_resize
	movs	r3, #10
	str	r5, [r4, #4]
	str	r3, [r4, #8]
	movs	r0, #1
	bl	furi_mutex_alloc
	str	r0, [r4, #24]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	cli_registry_alloc, .-cli_registry_alloc
	.section	.text.cli_registry_free,"ax",%progbits
	.align	1
	.global	cli_registry_free
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_free, %function
cli_registry_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r1, #-1
	mov	r4, r0
	ldr	r0, [r0, #24]
	bl	furi_mutex_acquire
	cbz	r0, .L48
	mov	ip, #2
	.syntax unified
	sukima355:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r0, [r4, #24]
	bl	furi_mutex_free
	add	r0, r4, #12
	bl	CliCommandDict_array_list_pair_reset
	ldr	r0, [r4, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	cli_registry_free, .-cli_registry_free
	.section	.text.cli_registry_add_command_ex,"ax",%progbits
	.align	1
	.global	cli_registry_add_command_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_add_command_ex, %function
cli_registry_add_command_ex:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #28
	ldrd	r9, r8, [sp, #56]
	mov	r6, r2
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L50
.L58:
	mov	ip, #2
	.syntax unified
	sukima388:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	cmp	r1, #0
	beq	.L58
	cmp	r3, #0
	beq	.L58
	and	r3, r2, #12
	cmp	r3, #12
	beq	.L58
	mov	r0, r1
	bl	furi_string_alloc_set_str
	movs	r1, #32
	movs	r2, #0
	mov	r5, r0
	bl	furi_string_search_char
	adds	r3, r0, #1
	mov	r1, r0
	bne	.L58
	ldr	r0, [r4, #24]
	strb	r6, [sp, #16]
	strd	r9, r7, [sp, #8]
	str	r8, [sp, #20]
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L58
	add	r3, sp, #24
	ldmdb	r3, {r0, r1}
	ldrd	r2, r3, [sp, #8]
	stm	sp, {r0, r1}
	mov	r0, r4
	mov	r1, r5
	bl	CliCommandDict_set_at
	ldr	r0, [r4, #24]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L58
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	furi_string_free
	.size	cli_registry_add_command_ex, .-cli_registry_add_command_ex
	.section	.text.cli_registry_add_command,"ax",%progbits
	.align	1
	.global	cli_registry_add_command
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_add_command, %function
cli_registry_add_command:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, #4096
	str	r4, [sp, #4]
	ldr	r4, [sp, #16]
	str	r4, [sp]
	bl	cli_registry_add_command_ex
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	cli_registry_add_command, .-cli_registry_add_command
	.section	.rodata.cli_registry_delete_command.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"  \012\015\011\000"
.LC1:
	.ascii	"_\000"
.LC2:
	.ascii	" \000"
	.section	.text.cli_registry_delete_command,"ax",%progbits
	.align	1
	.global	cli_registry_delete_command
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_delete_command, %function
cli_registry_delete_command:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	cbnz	r0, .L61
.L84:
	mov	ip, #2
	.syntax unified
	sukima474:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	mov	r0, r1
	bl	furi_string_alloc_set_str
	ldr	r1, .L85
	ldr	r6, .L85+4
	ldr	r5, .L85+8
	mov	r7, r0
	bl	furi_string_trim
.L62:
	movs	r3, #0
	mov	r1, r5
	mov	r2, r6
	mov	r0, r7
	bl	furi_string_replace_str
	adds	r3, r0, #1
	mov	r1, r0
	bne	.L62
	ldr	r0, [r4, #24]
	bl	furi_mutex_acquire
	mov	r5, r0
	cmp	r0, #0
	bne	.L84
	mov	r0, r7
	bl	furi_string_hash
	ldr	r3, [r4, #12]
	ldr	r9, [r4, #20]
	subs	r3, r3, #1
	and	r8, r3, r0
	ldr	r6, [r9, r8, lsl #2]
.L64:
	cbz	r6, .L68
	ldr	r0, [r6, #4]
	mov	r1, r7
	bl	furi_string_equal
	ldr	r3, [r6]
	cbz	r0, .L65
	cbnz	r5, .L66
	str	r3, [r9, r8, lsl #2]
.L67:
	ldr	r0, [r6, #4]
	bl	furi_string_free
	mov	r0, r6
	bl	free
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
.L68:
	ldrd	r2, r3, [r4]
	cmp	r2, r3
	bcs	.L70
	ldr	r5, [r4, #12]
	lsrs	r1, r5, #1
	mov	r3, r1
	movs	r0, #0
.L71:
	cmp	r5, r3
	bhi	.L75
	add	r0, r4, #12
	bl	CliCommandDict_array_list_pair_resize
	movs	r2, #3
	cmp	r5, #33
	bic	r3, r5, #1
	ite	hi
	lsrhi	r5, r5, r2
	movls	r5, #0
	udiv	r3, r3, r2
	str	r5, [r4, #4]
	str	r3, [r4, #8]
.L70:
	ldr	r0, [r4, #24]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L84
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	furi_string_free
.L66:
	str	r3, [r5]
	b	.L67
.L65:
	mov	r5, r6
	mov	r6, r3
	b	.L64
.L75:
	ldr	r6, [r4, #20]
	ldr	lr, [r6, r3, lsl #2]
	lsl	r8, r3, #2
	cmp	lr, #0
	beq	.L72
	ldr	r2, [r6, r0]
	add	ip, r6, r0
.L73:
	cbnz	r2, .L74
	str	lr, [ip]
	str	r2, [r6, r8]
.L72:
	adds	r3, r3, #1
	adds	r0, r0, #4
	b	.L71
.L74:
	mov	ip, r2
	ldr	r2, [r2]
	b	.L73
.L86:
	.align	2
.L85:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	cli_registry_delete_command, .-cli_registry_delete_command
	.section	.text.cli_registry_get_command,"ax",%progbits
	.align	1
	.global	cli_registry_get_command
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_get_command, %function
cli_registry_get_command:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r7, r1
	ldr	r0, [r0, #24]
	mov	r1, #-1
	mov	r6, r2
	bl	furi_mutex_acquire
	cbz	r0, .L88
.L94:
	mov	ip, #2
	.syntax unified
	sukima642:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	mov	r0, r7
	bl	furi_string_hash
	ldr	r3, [r5, #12]
	ldr	r2, [r5, #20]
	subs	r3, r3, #1
	ands	r3, r3, r0
	ldr	r4, [r2, r3, lsl #2]
.L89:
	cbz	r4, .L91
	ldr	r0, [r4, #4]
	mov	r1, r7
	bl	furi_string_equal
	cbz	r0, .L90
	add	r3, r4, #8
	ldm	r3, {r0, r1, r2, r3}
	stm	r6, {r0, r1, r2, r3}
	adds	r4, r4, #8
.L91:
	ldr	r0, [r5, #24]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L94
	subs	r0, r4, #0
	it	ne
	movne	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
.L90:
	ldr	r4, [r4]
	b	.L89
	.size	cli_registry_get_command, .-cli_registry_get_command
	.section	.text.cli_registry_remove_external_commands,"ax",%progbits
	.align	1
	.global	cli_registry_remove_external_commands
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_remove_external_commands, %function
cli_registry_remove_external_commands:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r0
	sub	sp, sp, #36
	cbnz	r0, .L96
.L108:
	mov	ip, #2
	.syntax unified
	sukima708:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L96:
	ldr	r0, [r0, #24]
	mov	r1, #-1
	bl	furi_mutex_acquire
	mov	r4, r0
	cmp	r0, #0
	bne	.L108
	strd	r0, r0, [sp, #20]
	str	r0, [sp, #8]
	str	r0, [sp, #28]
	movs	r1, #16
	add	r0, sp, #20
	bl	CliCommandDict_array_list_pair_resize
	movs	r3, #10
	str	r3, [sp, #16]
	ldr	r3, [r6, #20]
	str	r4, [sp, #12]
	ldr	r5, [r3]
	add	r7, r6, #12
.L98:
	cbz	r5, .L100
.L101:
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bmi	.L105
	ldrd	r0, r1, [r5, #16]
	stm	sp, {r0, r1}
	add	r0, sp, #8
	ldrd	r2, r3, [r5, #8]
	ldr	r1, [r5, #4]
	bl	CliCommandDict_set_at
.L105:
	ldr	r5, [r5]
.L102:
	cmp	r5, #0
	bne	.L101
	ldr	r3, [r6, #12]
	adds	r4, r4, #1
	cmp	r4, r3
	bcs	.L99
	ldr	r3, [r6, #20]
	ldr	r5, [r3, r4, lsl #2]
	b	.L102
.L100:
	ldr	r2, [r6, #12]
	adds	r4, r4, #1
	cmp	r4, r2
	bcs	.L99
	ldr	r5, [r3, r4, lsl #2]
	b	.L98
.L99:
	mov	r0, r7
	bl	CliCommandDict_array_list_pair_reset
	ldr	r0, [r6, #20]
	bl	free
	ldr	r3, [sp, #8]
	str	r3, [r6]
	ldr	r3, [sp, #12]
	str	r3, [r6, #4]
	ldr	r3, [sp, #16]
	str	r3, [r6, #8]
	ldr	r3, [sp, #20]
	str	r3, [r6, #12]
	ldr	r3, [sp, #24]
	str	r3, [r6, #16]
	ldr	r3, [sp, #28]
	str	r3, [r6, #20]
	movs	r2, #1
	movs	r3, #0
	ldr	r0, [r6, #24]
	strd	r2, r3, [sp, #24]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L108
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	cli_registry_remove_external_commands, .-cli_registry_remove_external_commands
	.section	.rodata.cli_registry_reload_external_commands.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Reloading ext commands\000"
.LC4:
	.ascii	"CliRegistry\000"
.LC5:
	.ascii	"storage\000"
@ Furi log format
.LC6:
	.ascii	"Plugin: %s\000"
.LC7:
	.ascii	".fal\000"
.LC8:
	.ascii	"\000"
@ Furi log format
.LC9:
	.ascii	"Done reloading ext commands\000"
	.section	.text.cli_registry_reload_external_commands,"ax",%progbits
	.align	1
	.global	cli_registry_reload_external_commands
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_reload_external_commands, %function
cli_registry_reload_external_commands:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r1
	sub	sp, sp, #92
	mov	r5, r0
	cbnz	r0, .L110
.L128:
	mov	ip, #2
	.syntax unified
	sukima825:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L110:
	ldr	r0, [r0, #24]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L128
	ldr	r1, .L129
	ldr	r2, .L129+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r5
	bl	cli_registry_remove_external_commands
	ldr	r0, .L129+8
	bl	furi_record_open
	bl	storage_file_alloc
	ldr	r1, [r7]
	mov	r6, r0
	bl	storage_dir_open
	cbz	r0, .L112
	bl	furi_string_alloc
	ldr	r9, .L129+20
	ldr	r10, .L129
	ldr	r8, .L129+24
	mov	r4, r0
.L113:
	movs	r3, #64
	add	r2, sp, #24
	movs	r1, #0
	mov	r0, r6
	bl	storage_dir_read
	cbnz	r0, .L116
	mov	r0, r4
	bl	furi_string_free
.L112:
	mov	r0, r6
	bl	storage_dir_close
	mov	r0, r6
	bl	storage_file_free
	ldr	r0, .L129+8
	bl	furi_record_close
	movs	r0, #5
	ldr	r2, .L129+12
	ldr	r1, .L129
	bl	furi_log_print_format
	ldr	r0, [r5, #24]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L128
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L116:
	add	r3, sp, #24
	mov	r2, r9
	mov	r1, r10
	movs	r0, #6
	bl	furi_log_print_format
	add	r1, sp, #24
	mov	r0, r4
	bl	furi_string_set_str
	mov	r1, r8
	mov	r0, r4
	bl	furi_string_end_with_str
	cmp	r0, #0
	beq	.L113
	mov	r1, r8
	mov	r0, r4
	ldr	r2, .L129+16
	bl	furi_string_replace_all_str
	ldr	r1, [r7, #4]
	mov	r0, r4
	bl	furi_string_start_with_str
	cmp	r0, #0
	beq	.L113
	ldr	r0, [r7, #4]
	bl	strlen
	ldr	r3, .L129+16
	mov	r2, r0
	movs	r1, #0
	mov	r0, r4
	bl	furi_string_replace_at
	mov	fp, #16
	add	r3, sp, #8
	mov	r2, fp
	movs	r1, #0
	mov	r0, r3
	bl	memset
	strb	fp, [sp, #16]
	mov	r3, r0
	ldrd	r0, r1, [sp, #16]
	stm	sp, {r0, r1}
	mov	r1, r4
	ldm	r3, {r2, r3}
	mov	r0, r5
	bl	CliCommandDict_set_at
	b	.L113
.L130:
	.align	2
.L129:
	.word	.LC4
	.word	.LC3
	.word	.LC5
	.word	.LC9
	.word	.LC8
	.word	.LC6
	.word	.LC7
	.size	cli_registry_reload_external_commands, .-cli_registry_reload_external_commands
	.section	.text.cli_registry_lock,"ax",%progbits
	.align	1
	.global	cli_registry_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_lock, %function
cli_registry_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0, #24]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L131
	mov	ip, #2
	.syntax unified
	sukima975:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L131:
	pop	{r3, pc}
	.size	cli_registry_lock, .-cli_registry_lock
	.section	.text.cli_registry_unlock,"ax",%progbits
	.align	1
	.global	cli_registry_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_unlock, %function
cli_registry_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	b	furi_mutex_release
	.size	cli_registry_unlock, .-cli_registry_unlock
	.section	.text.cli_registry_get_commands,"ax",%progbits
	.align	1
	.global	cli_registry_get_commands
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_registry_get_commands, %function
cli_registry_get_commands:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	cli_registry_get_commands, .-cli_registry_get_commands
