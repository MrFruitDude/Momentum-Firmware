@ Main firmware build of lib/subghz/environment.c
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
	.file	"environment.c"
	.text
	.section	.rodata.subghz_environment_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\000"
	.section	.text.subghz_environment_alloc,"ax",%progbits
	.align	1
	.global	subghz_environment_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_alloc, %function
subghz_environment_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #24
	bl	malloc
	mov	r4, r0
	bl	subghz_keystore_alloc
	movs	r3, #0
	ldr	r2, .L2
	strb	r3, [r4, #20]
	str	r0, [r4]
	strd	r3, r3, [r4, #4]
	str	r3, [r4, #12]
	str	r2, [r4, #16]
	mov	r0, r4
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	subghz_environment_alloc, .-subghz_environment_alloc
	.section	.text.subghz_environment_free,"ax",%progbits
	.align	1
	.global	subghz_environment_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_free, %function
subghz_environment_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L5
	mov	ip, #2
	.syntax unified
	sukima40:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	movs	r3, #0
	strd	r3, r3, [r0, #4]
	str	r3, [r0, #12]
	ldr	r0, [r0]
	bl	subghz_keystore_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_environment_free, .-subghz_environment_free
	.section	.text.subghz_environment_load_keystore,"ax",%progbits
	.align	1
	.global	subghz_environment_load_keystore
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_load_keystore, %function
subghz_environment_load_keystore:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima65:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	subghz_keystore_load
	.size	subghz_environment_load_keystore, .-subghz_environment_load_keystore
	.section	.text.subghz_environment_get_keystore,"ax",%progbits
	.align	1
	.global	subghz_environment_get_keystore
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_get_keystore, %function
subghz_environment_get_keystore:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima85:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	subghz_environment_get_keystore, .-subghz_environment_get_keystore
	.section	.text.subghz_environment_set_came_atomo_rainbow_table_file_name,"ax",%progbits
	.align	1
	.global	subghz_environment_set_came_atomo_rainbow_table_file_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_set_came_atomo_rainbow_table_file_name, %function
subghz_environment_set_came_atomo_rainbow_table_file_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	subghz_environment_set_came_atomo_rainbow_table_file_name, .-subghz_environment_set_came_atomo_rainbow_table_file_name
	.section	.text.subghz_environment_get_came_atomo_rainbow_table_file_name,"ax",%progbits
	.align	1
	.global	subghz_environment_get_came_atomo_rainbow_table_file_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_get_came_atomo_rainbow_table_file_name, %function
subghz_environment_get_came_atomo_rainbow_table_file_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L12
	bx	lr
.L13:
	.align	2
.L12:
	.word	.LC0
	.size	subghz_environment_get_came_atomo_rainbow_table_file_name, .-subghz_environment_get_came_atomo_rainbow_table_file_name
	.section	.text.subghz_environment_set_alutech_at_4n_rainbow_table_file_name,"ax",%progbits
	.align	1
	.global	subghz_environment_set_alutech_at_4n_rainbow_table_file_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_set_alutech_at_4n_rainbow_table_file_name, %function
subghz_environment_set_alutech_at_4n_rainbow_table_file_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L15
	mov	ip, #2
	.syntax unified
	sukima131:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	str	r1, [r0, #12]
	pop	{r3, pc}
	.size	subghz_environment_set_alutech_at_4n_rainbow_table_file_name, .-subghz_environment_set_alutech_at_4n_rainbow_table_file_name
	.section	.text.subghz_environment_get_alutech_at_4n_rainbow_table_file_name,"ax",%progbits
	.align	1
	.global	subghz_environment_get_alutech_at_4n_rainbow_table_file_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_get_alutech_at_4n_rainbow_table_file_name, %function
subghz_environment_get_alutech_at_4n_rainbow_table_file_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima150:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r0, [r0, #12]
	pop	{r3, pc}
	.size	subghz_environment_get_alutech_at_4n_rainbow_table_file_name, .-subghz_environment_get_alutech_at_4n_rainbow_table_file_name
	.section	.text.subghz_environment_set_nice_flor_s_rainbow_table_file_name,"ax",%progbits
	.align	1
	.global	subghz_environment_set_nice_flor_s_rainbow_table_file_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_set_nice_flor_s_rainbow_table_file_name, %function
subghz_environment_set_nice_flor_s_rainbow_table_file_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L19
	mov	ip, #2
	.syntax unified
	sukima171:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	str	r1, [r0, #8]
	pop	{r3, pc}
	.size	subghz_environment_set_nice_flor_s_rainbow_table_file_name, .-subghz_environment_set_nice_flor_s_rainbow_table_file_name
	.section	.text.subghz_environment_get_nice_flor_s_rainbow_table_file_name,"ax",%progbits
	.align	1
	.global	subghz_environment_get_nice_flor_s_rainbow_table_file_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_get_nice_flor_s_rainbow_table_file_name, %function
subghz_environment_get_nice_flor_s_rainbow_table_file_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L21
	mov	ip, #2
	.syntax unified
	sukima190:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	ldr	r0, [r0, #8]
	pop	{r3, pc}
	.size	subghz_environment_get_nice_flor_s_rainbow_table_file_name, .-subghz_environment_get_nice_flor_s_rainbow_table_file_name
	.section	.text.subghz_environment_set_protocol_registry,"ax",%progbits
	.align	1
	.global	subghz_environment_set_protocol_registry
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_set_protocol_registry, %function
subghz_environment_set_protocol_registry:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima211:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	str	r1, [r0, #4]
	pop	{r3, pc}
	.size	subghz_environment_set_protocol_registry, .-subghz_environment_set_protocol_registry
	.section	.text.subghz_environment_get_protocol_registry,"ax",%progbits
	.align	1
	.global	subghz_environment_get_protocol_registry
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_get_protocol_registry, %function
subghz_environment_get_protocol_registry:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L25
.L27:
	mov	ip, #2
	.syntax unified
	sukima231:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldr	r0, [r0, #4]
	cmp	r0, #0
	beq	.L27
	pop	{r3, pc}
	.size	subghz_environment_get_protocol_registry, .-subghz_environment_get_protocol_registry
	.section	.text.subghz_environment_get_protocol_name_registry,"ax",%progbits
	.align	1
	.global	subghz_environment_get_protocol_name_registry
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_get_protocol_name_registry, %function
subghz_environment_get_protocol_name_registry:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L29
.L35:
	mov	ip, #2
	.syntax unified
	sukima255:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	ldr	r0, [r0, #4]
	cmp	r0, #0
	beq	.L35
	bl	subghz_protocol_registry_get_by_index
	cbz	r0, .L28
	ldr	r0, [r0]
.L28:
	pop	{r3, pc}
	.size	subghz_environment_get_protocol_name_registry, .-subghz_environment_get_protocol_name_registry
	.section	.text.subghz_environment_reset_keeloq,"ax",%progbits
	.align	1
	.global	subghz_environment_reset_keeloq
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_environment_reset_keeloq, %function
subghz_environment_reset_keeloq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	subghz_keystore_reset_kl
	.size	subghz_environment_reset_keeloq, .-subghz_environment_reset_keeloq
@ The same code is also used as:
	.global	subghz_protocol_decoder_secplus_v1_reset
	.thumb_set	subghz_protocol_decoder_secplus_v1_reset, subghz_environment_set_came_atomo_rainbow_table_file_name
	.global	subghz_protocol_decoder_secplus_v2_reset
	.thumb_set	subghz_protocol_decoder_secplus_v2_reset, subghz_environment_set_came_atomo_rainbow_table_file_name
	.global	subghz_keystore_get_data
	.thumb_set	subghz_keystore_get_data, subghz_environment_set_came_atomo_rainbow_table_file_name
