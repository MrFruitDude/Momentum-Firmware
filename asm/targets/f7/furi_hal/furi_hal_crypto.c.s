@ Main firmware build of targets/f7/furi_hal/furi_hal_crypto.c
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
	.file	"furi_hal_crypto.c"
	.text
	.section	.text.furi_hal_crypto_load_key_bswap.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_load_key_bswap.part.0, %function
furi_hal_crypto_load_key_bswap.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima7:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_hal_crypto_load_key_bswap.part.0, .-furi_hal_crypto_load_key_bswap.part.0
	.thumb_set furi_hal_crypto_unload_key.part.0,furi_hal_crypto_load_key_bswap.part.0
	.thumb_set furi_hal_crypto_enclave_unload_key.part.0,furi_hal_crypto_load_key_bswap.part.0
	.section	.text.furi_hal_crypto_load_key_bswap.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_load_key_bswap.constprop.0, %function
furi_hal_crypto_load_key_bswap.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L9
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r3]
	mov	r5, r1
	mov	r6, r2
	cbnz	r0, .L3
	mov	ip, #2
	.syntax unified
	sukima25:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L4
	bl	furi_hal_crypto_load_key_bswap.part.0
.L4:
	movs	r0, #14
	bl	furi_hal_bus_enable
	ldr	r3, .L9+4
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
	ldr	r0, [r3]
	bic	r0, r0, #327680
	bic	r0, r0, #102
	orrs	r0, r0, r6
	orr	r0, r0, #262144
	str	r0, [r3]
	cbz	r4, .L5
	ldr	r2, [r4]
	rev	r2, r2
	str	r2, [r3, #60]
	ldr	r2, [r4, #4]
	rev	r2, r2
	str	r2, [r3, #56]
	ldr	r2, [r4, #8]
	rev	r2, r2
	str	r2, [r3, #52]
	ldr	r2, [r4, #12]
	rev	r2, r2
	str	r2, [r3, #48]
	ldr	r2, [r4, #16]
	rev	r2, r2
	str	r2, [r3, #28]
	ldr	r2, [r4, #20]
	rev	r2, r2
	str	r2, [r3, #24]
	ldr	r2, [r4, #24]
	rev	r2, r2
	str	r2, [r3, #20]
	ldr	r2, [r4, #28]
	rev	r2, r2
	str	r2, [r3, #16]
.L5:
	ldr	r3, [r5]
	rev	r2, r3
	ldr	r3, .L9+4
	str	r2, [r3, #44]
	ldr	r2, [r5, #4]
	rev	r2, r2
	str	r2, [r3, #40]
	ldr	r2, [r5, #8]
	rev	r2, r2
	str	r2, [r3, #36]
	ldr	r2, [r5, #12]
	rev	r2, r2
	str	r2, [r3, #32]
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L10:
	.align	2
.L9:
	.word	furi_hal_crypto_mutex
	.word	1342570496
	.size	furi_hal_crypto_load_key_bswap.constprop.0, .-furi_hal_crypto_load_key_bswap.constprop.0
	.section	.text.furi_hal_crypto_wait_flag.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_wait_flag.constprop.0, %function
furi_hal_crypto_wait_flag.constprop.0:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, sp
	ldr	r1, .L16
	ldr	r6, .L16+4
	mov	r0, r5
	bl	furi_hal_cortex_timer_get
.L12:
	ldr	r4, [r6, #4]
	ands	r4, r4, #1
	beq	.L14
	movs	r0, #1
.L13:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L14:
	ldm	r5, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L12
	mov	r0, r4
	b	.L13
.L17:
	.align	2
.L16:
	.word	1000000
	.word	1342570496
	.size	furi_hal_crypto_wait_flag.constprop.0, .-furi_hal_crypto_wait_flag.constprop.0
	.section	.text.wait_for_crypto,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	wait_for_crypto, %function
wait_for_crypto:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_crypto_wait_flag.constprop.0
	cbz	r0, .L19
	ldr	r2, .L23
	ldr	r3, [r2]
	orr	r3, r3, #128
	str	r3, [r2]
.L19:
	pop	{r3, pc}
.L24:
	.align	2
.L23:
	.word	1342570496
	.size	wait_for_crypto, .-wait_for_crypto
	.section	.text.furi_hal_crypto_process_block_no_read_bswap,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_process_block_no_read_bswap, %function
furi_hal_crypto_process_block_no_read_bswap:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r4, r0
	mov	r5, r1
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	mov	r2, r5
	mov	r1, r4
	mov	r0, sp
	bl	memcpy
	ldr	r3, [sp]
	rev	r2, r3
	ldr	r3, .L26
	str	r2, [r3, #8]
	ldr	r2, [sp, #4]
	rev	r2, r2
	str	r2, [r3, #8]
	ldr	r2, [sp, #8]
	rev	r2, r2
	str	r2, [r3, #8]
	ldr	r2, [sp, #12]
	rev	r2, r2
	str	r2, [r3, #8]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	wait_for_crypto
.L27:
	.align	2
.L26:
	.word	1342570496
	.size	furi_hal_crypto_process_block_no_read_bswap, .-furi_hal_crypto_process_block_no_read_bswap
	.section	.text.crypto_process_block.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto_process_block.part.0, %function
crypto_process_block.part.0:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r2
	movs	r3, #0
	ldr	r2, .L37
	mov	r6, r1
	mov	r1, r3
.L31:
	uxtb	r4, r3
	cmp	r5, r4
	itt	hi
	ldrhi	r4, [r0, r3, lsl #2]
	strhi	r4, [r2, #8]
	add	r3, r3, #1
	it	ls
	strls	r1, [r2, #8]
	cmp	r3, #4
	bne	.L31
	bl	furi_hal_crypto_wait_flag.constprop.0
	mov	r4, r0
	cbz	r0, .L32
	ldr	r3, .L37
	ldr	r2, [r3]
	orr	r2, r2, #128
	str	r2, [r3]
	ldr	r2, [r3, #12]
	str	r2, [sp]
	ldr	r2, [r3, #12]
	str	r2, [sp, #4]
	ldr	r2, [r3, #12]
	str	r2, [sp, #8]
	ldr	r3, [r3, #12]
	str	r3, [sp, #12]
	lsls	r2, r5, #2
	mov	r1, sp
	mov	r0, r6
	bl	memcpy
.L32:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L38:
	.align	2
.L37:
	.word	1342570496
	.size	crypto_process_block.part.0, .-crypto_process_block.part.0
	.section	.text.furi_hal_crypto_process_block_bswap,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_process_block_bswap, %function
furi_hal_crypto_process_block_bswap:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r1
	movs	r2, #16
	movs	r1, #0
	mov	r0, sp
	bl	memset
	mov	r1, r4
	mov	r2, r5
	mov	r0, sp
	bl	memcpy
	ldr	r3, [sp]
	rev	r3, r3
	str	r3, [sp]
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [sp, #4]
	ldr	r3, [sp, #8]
	rev	r3, r3
	str	r3, [sp, #8]
	ldr	r3, [sp, #12]
	movs	r2, #4
	rev	r3, r3
	mov	r1, sp
	mov	r0, sp
	str	r3, [sp, #12]
	bl	crypto_process_block.part.0
	mov	r4, r0
	cbz	r0, .L40
	ldr	r3, [sp]
	rev	r3, r3
	str	r3, [sp]
	ldr	r3, [sp, #4]
	rev	r3, r3
	str	r3, [sp, #4]
	ldr	r3, [sp, #8]
	rev	r3, r3
	str	r3, [sp, #8]
	ldr	r3, [sp, #12]
	mov	r2, r5
	rev	r3, r3
	mov	r1, sp
	mov	r0, r6
	str	r3, [sp, #12]
	bl	memcpy
.L40:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	furi_hal_crypto_process_block_bswap, .-furi_hal_crypto_process_block_bswap
	.section	.rodata.furi_hal_crypto_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalCrypto\000"
	.section	.text.furi_hal_crypto_init,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_init, %function
furi_hal_crypto_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r3, .L45
	ldr	r2, .L45+4
	str	r0, [r3]
	ldr	r1, .L45+8
	pop	{r3, lr}
	movs	r0, #4
	b	furi_log_print_format
.L46:
	.align	2
.L45:
	.word	furi_hal_crypto_mutex
	.word	.LC0
	.word	.LC1
	.size	furi_hal_crypto_init, .-furi_hal_crypto_init
	.section	.rodata.furi_hal_crypto_enclave_store_key.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Incorrect key type\000"
.LC3:
	.ascii	"Incorrect key size\000"
	.section	.text.furi_hal_crypto_enclave_store_key,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_enclave_store_key
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_enclave_store_key, %function
furi_hal_crypto_enclave_store_key:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r1
	sub	sp, sp, #52
	mov	r7, r0
	cbnz	r0, .L48
.L64:
	mov	ip, #2
	b	.L65
.L48:
	cmp	r1, #0
	beq	.L64
	ldr	r5, .L66
	mov	r1, #-1
	ldr	r0, [r5]
	bl	furi_mutex_acquire
	mov	r4, r0
	cmp	r0, #0
	bne	.L64
	bl	furi_hal_bt_is_alive
	cbz	r0, .L51
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbz	r3, .L57
	cmp	r3, #1
	beq	.L58
	cmp	r3, #2
	beq	.L59
	ldr	ip, .L66+4
.L65:
	.syntax unified
	sukima424:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	movs	r3, #2
.L58:
	mov	r2, r4
.L52:
	strb	r3, [sp]
	ldrb	r3, [r7, #1]	@ zero_extendqisi2
	cbnz	r3, .L53
	adds	r2, r2, #16
	movs	r3, #16
.L54:
	ldr	r1, [r7, #4]
	strb	r3, [sp, #1]
	add	r0, sp, #2
	bl	memcpy
	mov	r1, r6
	mov	r0, sp
	bl	SHCI_C2_FUS_StoreUsrKey
	mov	r4, r0
	ldr	r0, [r5]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L64
	clz	r0, r4
	lsrs	r0, r0, #5
.L51:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L59:
	movs	r3, #3
	movs	r2, #12
	b	.L52
.L53:
	cmp	r3, #1
	bne	.L55
	adds	r2, r2, #32
	movs	r3, #32
	b	.L54
.L55:
	ldr	ip, .L66+8
	b	.L65
.L67:
	.align	2
.L66:
	.word	furi_hal_crypto_mutex
	.word	.LC2
	.word	.LC3
	.size	furi_hal_crypto_enclave_store_key, .-furi_hal_crypto_enclave_store_key
	.section	.text.furi_hal_crypto_enclave_load_key,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_enclave_load_key
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_enclave_load_key, %function
furi_hal_crypto_enclave_load_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r3, r0, #1
	cmp	r3, #99
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r5, r1
	bls	.L69
.L84:
	mov	ip, #2
	.syntax unified
	sukima516:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	ldr	r8, .L85+8
	ldr	r0, [r8]
	cmp	r0, #0
	beq	.L84
	mov	r1, #-1
	bl	furi_mutex_acquire
	mov	r4, r0
	cmp	r0, #0
	bne	.L84
	movs	r0, #14
	bl	furi_hal_bus_enable
	bl	furi_hal_bt_lock_core2
	bl	furi_hal_bt_is_alive
	mov	r6, r0
	cbz	r0, .L72
	ldr	r3, .L85
	strb	r4, [r3]
	ldr	r4, .L85+4
	ldr	r3, [r4]
	bic	r3, r3, #1
	str	r3, [r4]
	ldr	r3, [r4]
	bic	r3, r3, #327680
	bic	r3, r3, #102
	orr	r3, r3, #262144
	orr	r3, r3, #32
	str	r3, [r4]
	ldr	r3, [r5]
	str	r3, [r4, #44]
	ldr	r3, [r5, #4]
	str	r3, [r4, #40]
	ldr	r3, [r5, #8]
	str	r3, [r4, #36]
	ldr	r3, [r5, #12]
	str	r3, [r4, #32]
	mov	r0, r7
	bl	SHCI_C2_FUS_LoadUsrKey
	cbz	r0, .L73
	ldr	r3, [r4]
	ldr	r0, [r8]
	bic	r3, r3, #1
	str	r3, [r4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L84
.L72:
	movs	r6, #0
.L73:
	bl	furi_hal_bt_unlock_core2
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L86:
	.align	2
.L85:
	.word	furi_hal_crypto_mode_init_done
	.word	1342570496
	.word	furi_hal_crypto_mutex
	.size	furi_hal_crypto_enclave_load_key, .-furi_hal_crypto_enclave_load_key
	.section	.text.furi_hal_crypto_enclave_unload_key,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_enclave_unload_key
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_enclave_unload_key, %function
furi_hal_crypto_enclave_unload_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	furi_hal_bt_lock_core2
	bl	furi_hal_bt_is_alive
	mov	r4, r0
	cbz	r0, .L88
	ldr	r2, .L93
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	mov	r0, r5
	bl	SHCI_C2_FUS_UnloadUsrKey
	mov	r4, r0
	movs	r0, #14
	bl	furi_hal_bus_disable
	ldr	r3, .L93+4
	ldr	r0, [r3]
	bl	furi_mutex_release
	cbz	r0, .L89
	bl	furi_hal_crypto_enclave_unload_key.part.0
.L89:
	clz	r4, r4
	lsrs	r4, r4, #5
.L88:
	bl	furi_hal_bt_unlock_core2
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L94:
	.align	2
.L93:
	.word	1342570496
	.word	furi_hal_crypto_mutex
	.size	furi_hal_crypto_enclave_unload_key, .-furi_hal_crypto_enclave_unload_key
	.section	.text.furi_hal_crypto_load_key,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_load_key
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_load_key, %function
furi_hal_crypto_load_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L103
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r3]
	mov	r5, r1
	cbnz	r0, .L96
.L102:
	mov	ip, #2
	.syntax unified
	sukima662:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L96:
	mov	r1, #-1
	bl	furi_mutex_acquire
	mov	r6, r0
	cmp	r0, #0
	bne	.L102
	movs	r0, #14
	bl	furi_hal_bus_enable
	ldr	r3, .L103+4
	strb	r6, [r3]
	ldr	r3, .L103+8
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
	ldr	r2, [r3]
	bic	r2, r2, #327680
	bic	r2, r2, #102
	orr	r2, r2, #262144
	orr	r2, r2, #32
	str	r2, [r3]
	cbz	r4, .L98
	ldr	r2, [r4]
	str	r2, [r3, #60]
	ldr	r2, [r4, #4]
	str	r2, [r3, #56]
	ldr	r2, [r4, #8]
	str	r2, [r3, #52]
	ldr	r2, [r4, #12]
	str	r2, [r3, #48]
	ldr	r2, [r4, #16]
	str	r2, [r3, #28]
	ldr	r2, [r4, #20]
	str	r2, [r3, #24]
	ldr	r2, [r4, #24]
	str	r2, [r3, #20]
	ldr	r2, [r4, #28]
	str	r2, [r3, #16]
.L98:
	ldr	r3, .L103+8
	ldr	r2, [r5]
	str	r2, [r3, #44]
	ldr	r2, [r5, #4]
	str	r2, [r3, #40]
	ldr	r2, [r5, #8]
	str	r2, [r3, #36]
	ldr	r2, [r5, #12]
	str	r2, [r3, #32]
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L104:
	.align	2
.L103:
	.word	furi_hal_crypto_mutex
	.word	furi_hal_crypto_mode_init_done
	.word	1342570496
	.size	furi_hal_crypto_load_key, .-furi_hal_crypto_load_key
	.section	.text.furi_hal_crypto_unload_key,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_unload_key
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_unload_key, %function
furi_hal_crypto_unload_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L107
	push	{r3, lr}
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	movs	r0, #14
	bl	furi_hal_bus_disable
	ldr	r3, .L107+4
	ldr	r0, [r3]
	bl	furi_mutex_release
	cbz	r0, .L106
	bl	furi_hal_crypto_unload_key.part.0
.L106:
	movs	r0, #1
	pop	{r3, pc}
.L108:
	.align	2
.L107:
	.word	1342570496
	.word	furi_hal_crypto_mutex
	.size	furi_hal_crypto_unload_key, .-furi_hal_crypto_unload_key
	.section	.text.furi_hal_crypto_encrypt,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_encrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_encrypt, %function
furi_hal_crypto_encrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, .L117
	mov	r5, r2
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
	ldr	r2, [r3]
	movs	r4, #0
	bic	r2, r2, #24
	mov	r6, r0
	mov	r7, r1
	str	r2, [r3]
	mov	r0, r4
.L110:
	cmp	r4, r5
	bcc	.L113
.L112:
	ldr	r2, .L117
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	pop	{r3, r4, r5, r6, r7, pc}
.L113:
	subs	r3, r5, r4
	cmp	r3, #16
	it	cs
	movcs	r3, #16
	ubfx	r2, r3, #2, #8
	subs	r3, r2, #1
	cmp	r3, #3
	add	r0, r6, r4
	add	r1, r7, r4
	bls	.L111
	mov	ip, #2
	.syntax unified
	sukima814:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L111:
	bl	crypto_process_block.part.0
	cmp	r0, #0
	beq	.L112
	adds	r4, r4, #16
	b	.L110
.L118:
	.align	2
.L117:
	.word	1342570496
	.size	furi_hal_crypto_encrypt, .-furi_hal_crypto_encrypt
	.section	.text.furi_hal_crypto_enclave_verify,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_enclave_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_enclave_verify, %function
furi_hal_crypto_enclave_verify:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	sub	sp, sp, #20
	mov	r7, r0
	cbnz	r0, .L120
.L132:
	mov	ip, #2
	.syntax unified
	sukima846:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L120:
	cmp	r1, #0
	beq	.L132
	mov	r10, #0
	ldr	fp, .L133+8
	mov	r8, #1
	mov	r4, r10
	mov	r5, r10
.L121:
	ldr	r3, .L133
	uxtb	r9, r8
	add	r1, r3, r10
	mov	r0, r9
	bl	furi_hal_crypto_enclave_load_key
	cbz	r0, .L122
	ldr	r3, .L133+4
	adds	r5, r5, #1
	movs	r2, #16
	mov	r1, sp
	add	r0, r3, r10
	uxtb	r5, r5
	bl	furi_hal_crypto_encrypt
	cbz	r0, .L123
	movs	r2, #16
	add	r1, fp, r10
	mov	r0, sp
	bl	memcmp
	cmp	r0, #0
	it	eq
	addeq	r4, r4, #1
	uxtb	r4, r4
.L123:
	mov	r0, r9
	bl	furi_hal_crypto_enclave_unload_key
.L122:
	add	r10, r10, #16
	cmp	r10, #160
	add	r8, r8, #1
	bne	.L121
	sub	r3, r4, #10
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	strb	r5, [r7]
	strb	r4, [r6]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L134:
	.align	2
.L133:
	.word	enclave_signature_iv
	.word	enclave_signature_input
	.word	enclave_signature_expected
	.size	furi_hal_crypto_enclave_verify, .-furi_hal_crypto_enclave_verify
	.section	.rodata.furi_hal_crypto_enclave_ensure_key.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Generating keys %u..%u\000"
@ Furi log format
.LC5:
	.ascii	"Error writing key to slot %u\000"
	.section	.text.furi_hal_crypto_enclave_ensure_key,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_enclave_ensure_key
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_enclave_ensure_key, %function
furi_hal_crypto_enclave_ensure_key:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #72
	movs	r5, #0
	mov	r6, r0
	add	r1, sp, #14
	add	r0, sp, #13
	strd	r5, r5, [sp, #24]
	strd	r5, r5, [sp, #32]
	strb	r5, [sp, #13]
	strb	r5, [sp, #14]
	bl	furi_hal_crypto_enclave_verify
	cmp	r6, #10
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	bhi	.L136
	cmp	r3, r6
	ite	cc
	movcc	r5, #0
	movcs	r5, #1
.L137:
	mov	r0, r5
	add	sp, sp, #72
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L136:
	cmp	r3, #9
	bls	.L137
	mov	r4, r6
.L140:
	add	r1, sp, #24
	mov	r0, r4
	bl	furi_hal_crypto_enclave_load_key
	mov	r5, r0
	cbz	r0, .L138
	mov	r0, r4
	bl	furi_hal_crypto_enclave_unload_key
	cmp	r6, r4
	beq	.L137
.L139:
	adds	r4, r4, #1
	uxtb	r4, r4
	ldr	r2, .L147
	ldr	r1, .L147+4
	str	r6, [sp]
	mov	r3, r4
	movs	r0, #4
	bl	furi_log_print_format
	movw	r8, #257
	add	r7, sp, #40
.L141:
	cmp	r4, r6
	strb	r4, [sp, #15]
	bls	.L144
	movs	r5, #1
	b	.L137
.L138:
	subs	r4, r4, #1
	uxtb	r4, r4
	cmp	r4, #10
	bne	.L140
	b	.L139
.L144:
	movs	r1, #32
	mov	r0, r7
	strh	r8, [sp, #16]	@ movhi
	str	r7, [sp, #20]
	bl	furi_hal_random_fill_buf
	add	r1, sp, #15
	add	r0, sp, #16
	bl	furi_hal_crypto_enclave_store_key
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	mov	r5, r0
	cbnz	r0, .L142
	ldr	r2, .L147+8
	ldr	r1, .L147+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L137
.L142:
	adds	r3, r3, #1
	uxtb	r4, r3
	b	.L141
.L148:
	.align	2
.L147:
	.word	.LC4
	.word	.LC1
	.word	.LC5
	.size	furi_hal_crypto_enclave_ensure_key, .-furi_hal_crypto_enclave_ensure_key
	.section	.text.furi_hal_crypto_decrypt,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_decrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_decrypt, %function
furi_hal_crypto_decrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r8, .L162+4
	ldrb	r3, [r8]	@ zero_extendqisi2
	mov	r6, r0
	mov	r7, r1
	mov	r5, r2
	cbnz	r3, .L150
	ldr	r4, .L162
	ldr	r3, [r4]
	bic	r3, r3, #24
	orr	r3, r3, #8
	str	r3, [r4]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
	bl	furi_hal_crypto_wait_flag.constprop.0
	cbz	r0, .L151
	ldr	r3, [r4]
	orr	r3, r3, #128
	str	r3, [r4]
	movs	r3, #1
	strb	r3, [r8]
.L150:
	ldr	r2, .L162
	ldr	r3, [r2]
	bic	r3, r3, #24
	orr	r3, r3, #16
	str	r3, [r2]
	ldr	r3, [r2]
	movs	r4, #0
	orr	r3, r3, #1
	str	r3, [r2]
	mov	r0, r4
.L152:
	cmp	r4, r5
	bcc	.L155
.L154:
	ldr	r2, .L162
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
.L151:
	pop	{r4, r5, r6, r7, r8, pc}
.L155:
	subs	r3, r5, r4
	cmp	r3, #16
	it	cs
	movcs	r3, #16
	ubfx	r2, r3, #2, #8
	subs	r3, r2, #1
	cmp	r3, #3
	add	r0, r6, r4
	add	r1, r7, r4
	bls	.L153
	mov	ip, #2
	.syntax unified
	sukima1128:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L153:
	bl	crypto_process_block.part.0
	cmp	r0, #0
	beq	.L154
	adds	r4, r4, #16
	b	.L152
.L163:
	.align	2
.L162:
	.word	1342570496
	.word	furi_hal_crypto_mode_init_done
	.size	furi_hal_crypto_decrypt, .-furi_hal_crypto_decrypt
	.section	.text.furi_hal_crypto_ctr,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_ctr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_ctr, %function
furi_hal_crypto_ctr:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	ip, r0
	sub	sp, sp, #20
	ldr	r0, [r1]	@ unaligned
	ldr	r8, [sp, #48]
	mov	r5, r1
	ldr	r1, [r1, #4]	@ unaligned
	mov	r4, sp
	stmia	r4!, {r0, r1}
	ldr	r0, [r5, #8]	@ unaligned
	str	r0, [r4]
	mov	r6, r2
	mov	r7, r3
	movs	r2, #64
	mov	r3, #16777216
	mov	r1, sp
	mov	r0, ip
	str	r3, [sp, #12]
	bl	furi_hal_crypto_load_key_bswap.constprop.0
	mov	r5, r0
	cbnz	r0, .L165
.L172:
	bl	furi_hal_crypto_unload_key
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L165:
	ldr	r3, .L177
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
	ldr	r2, [r3]
	bic	r2, r2, #24
	and	r9, r8, #15
	str	r2, [r3]
	movs	r4, #0
	bic	r8, r8, #15
.L167:
	cmp	r4, r8
	bcc	.L170
	cmp	r9, #0
	beq	.L171
	mov	r2, r9
	adds	r1, r7, r4
	adds	r0, r6, r4
	bl	furi_hal_crypto_process_block_bswap
	cbz	r0, .L176
.L171:
	ldr	r2, .L177
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	b	.L172
.L170:
	movs	r2, #16
	adds	r1, r7, r4
	adds	r0, r6, r4
	bl	furi_hal_crypto_process_block_bswap
	cbnz	r0, .L168
.L176:
	ldr	r2, .L177
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	movs	r5, #0
	b	.L172
.L168:
	adds	r4, r4, #16
	b	.L167
.L178:
	.align	2
.L177:
	.word	1342570496
	.size	furi_hal_crypto_ctr, .-furi_hal_crypto_ctr
	.section	.text.furi_hal_crypto_gcm,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_gcm
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_gcm, %function
furi_hal_crypto_gcm:
	@ args = 20, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	ip, r0
	sub	sp, sp, #36
	ldr	r0, [r1]	@ unaligned
	ldr	r7, [sp, #72]
	ldr	r6, [sp, #80]
	ldrb	r10, [sp, #88]	@ zero_extendqisi2
	mov	r4, r1
	ldr	r1, [r1, #4]	@ unaligned
	mov	r5, r3
	mov	r3, sp
	stmia	r3!, {r0, r1}
	ldr	r0, [r4, #8]	@ unaligned
	str	r0, [r3]
	mov	r9, r2
	mov	r3, #33554432
	movs	r2, #96
	mov	r1, sp
	mov	r0, ip
	str	r3, [sp, #12]
	bl	furi_hal_crypto_load_key_bswap.constprop.0
	cbnz	r0, .L180
.L205:
	bl	furi_hal_crypto_unload_key
	movs	r4, #0
.L187:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L180:
	ldr	r4, .L206
	ldr	r3, [r4]
	bic	r3, r3, #24576
	str	r3, [r4]
	ldr	r3, [r4]
	bic	r3, r3, #24
	cmp	r10, #0
	beq	.L182
	orr	r3, r3, #16
.L182:
	str	r3, [r4]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
	bl	wait_for_crypto
	cmp	r0, #0
	beq	.L184
	cmp	r5, #0
	bne	.L185
.L186:
	ldr	r2, .L206
	ldr	r3, [r2]
	bic	r3, r3, #24576
	orr	r3, r3, #16384
	str	r3, [r2]
	ldr	r3, [r2]
	orr	r3, r3, #1
	str	r3, [r2]
	and	r9, r6, #15
	movs	r4, #0
	bic	fp, r6, #15
.L192:
	cmp	r4, fp
	bcc	.L194
	cmp	r9, #0
	beq	.L195
	cmp	r10, #0
	bne	.L196
	ldr	r1, .L206
	ldr	r3, [r1]
	rsb	r2, r9, #16
	bic	r3, r3, #15728640
	orr	r3, r3, r2, lsl #20
	str	r3, [r1]
.L196:
	ldr	r3, [sp, #76]
	mov	r2, r9
	adds	r1, r3, r4
	adds	r0, r7, r4
	bl	furi_hal_crypto_process_block_bswap
	cmp	r0, #0
	beq	.L204
.L195:
	ldr	r7, .L206
	ldr	r1, [sp, #84]
	ldr	r3, [r7]
	movs	r2, #16
	orr	r3, r3, #24576
	lsls	r5, r5, #3
	lsls	r6, r6, #3
	str	r3, [r7]
	rev	r5, r5
	movs	r3, #0
	rev	r6, r6
	add	r0, sp, r2
	str	r3, [sp, #16]
	str	r3, [sp, #24]
	str	r5, [sp, #20]
	str	r6, [sp, #28]
	bl	furi_hal_crypto_process_block_bswap
	mov	r4, r0
	cmp	r0, #0
	bne	.L197
	ldr	r3, [r7]
	bic	r3, r3, #1
	str	r3, [r7]
	b	.L205
.L184:
	ldr	r3, [r4]
	bic	r3, r3, #1
	str	r3, [r4]
	b	.L205
.L185:
	ldr	r3, [r4]
	bic	r3, r3, #24576
	orr	r3, r3, #8192
	str	r3, [r4]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
	and	fp, r5, #15
	movs	r4, #0
	bic	r8, r5, #15
.L188:
	cmp	r4, r8
	bcc	.L191
	cmp	fp, #0
	beq	.L186
	mov	r1, fp
	add	r0, r9, r4
	bl	furi_hal_crypto_process_block_no_read_bswap
	cmp	r0, #0
	bne	.L186
	b	.L204
.L191:
	movs	r1, #16
	add	r0, r9, r4
	bl	furi_hal_crypto_process_block_no_read_bswap
	cbnz	r0, .L189
.L204:
	ldr	r2, .L206
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	b	.L205
.L189:
	adds	r4, r4, #16
	b	.L188
.L194:
	ldr	r3, [sp, #76]
	movs	r2, #16
	adds	r1, r3, r4
	adds	r0, r7, r4
	bl	furi_hal_crypto_process_block_bswap
	cmp	r0, #0
	beq	.L204
	adds	r4, r4, #16
	b	.L192
.L197:
	bl	furi_hal_crypto_unload_key
	b	.L187
.L207:
	.align	2
.L206:
	.word	1342570496
	.size	furi_hal_crypto_gcm, .-furi_hal_crypto_gcm
	.section	.text.furi_hal_crypto_gcm_encrypt_and_tag,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_gcm_encrypt_and_tag
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_gcm_encrypt_and_tag, %function
furi_hal_crypto_gcm_encrypt_and_tag:
	@ args = 16, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #24
	ldrd	r7, r8, [sp, #52]
	ldr	r6, [sp, #60]
	ldr	r5, [sp, #48]
	str	r5, [sp]
	movs	r4, #0
	strd	r6, r4, [sp, #12]
	strd	r7, r8, [sp, #4]
	bl	furi_hal_crypto_gcm
	mov	r5, r0
	cbnz	r0, .L210
	mov	r1, r0
	mov	r2, r8
	mov	r0, r7
	bl	memset
	movs	r2, #16
	mov	r1, r5
	mov	r0, r6
	bl	memset
	movs	r0, #1
.L209:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L210:
	mov	r0, r4
	b	.L209
	.size	furi_hal_crypto_gcm_encrypt_and_tag, .-furi_hal_crypto_gcm_encrypt_and_tag
	.section	.text.furi_hal_crypto_gcm_decrypt_and_verify,"ax",%progbits
	.align	1
	.global	furi_hal_crypto_gcm_decrypt_and_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_crypto_gcm_decrypt_and_verify, %function
furi_hal_crypto_gcm_decrypt_and_verify:
	@ args = 16, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #44
	ldrd	r7, r9, [sp, #76]
	ldr	r4, [sp, #72]
	str	r7, [sp, #4]
	mov	r8, #1
	add	r5, sp, #24
	strd	r9, r5, [sp, #8]
	str	r8, [sp, #16]
	str	r4, [sp]
	ldr	r6, [sp, #84]
	bl	furi_hal_crypto_gcm
	mov	r1, r0
	cbnz	r0, .L212
	mov	r2, r9
	mov	r0, r7
	bl	memset
	mov	r0, r8
.L213:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L212:
	subs	r3, r6, #1
	movs	r0, #0
	adds	r6, r6, #15
.L214:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	ldrb	r2, [r5], #1	@ zero_extendqisi2
	cmp	r3, r6
	eor	r2, r2, r1
	orr	r0, r0, r2
	bne	.L214
	cmp	r0, #0
	beq	.L213
	mov	r2, r9
	movs	r1, #0
	mov	r0, r7
	bl	memset
	movs	r0, #2
	b	.L213
	.size	furi_hal_crypto_gcm_decrypt_and_verify, .-furi_hal_crypto_gcm_decrypt_and_verify
	.section	.rodata.enclave_signature_expected,"a"
	.type	enclave_signature_expected, %object
	.size	enclave_signature_expected, 160
enclave_signature_expected:
	.ascii	"\351\232\316\351M\341\177U\313\212\277\362M\230'g"
	.ascii	"4'\247\352\250\230f\233\355C\323\223\265\242\207\216"
	.ascii	"l\363\001xS\033\0212\360'/\343}\246\342\375"
	.ascii	"\337\1777e/\333|\317[\266\344\234c\305\017\340"
	.ascii	"\233\\\356D\016\321\313_(\237\022\027Yd@\273"
	.ascii	"\224\302\011\230b\247+\223\3556\037\020\274&\275A"
	.ascii	"M\262+\305\226Ga\364\026\340\201\303\216\271\234\233"
	.ascii	"\303k\203U\2208\017\352\321e\2772O\216b["
	.ascii	"\215^'\274\024O\010\250+\024\211^\337w\0041"
	.ascii	"\311\367\003\361le\255It\276\000T\375\246\2342"
	.section	.rodata.enclave_signature_input,"a"
	.type	enclave_signature_input, %object
	.size	enclave_signature_input, 160
enclave_signature_input:
	.ascii	"\237\\\261C\027S\030\214f=9E\220\023\251\336"
	.ascii	"\305\230\351\027\270\227\236\0033\024\023\217\316t\015"
	.ascii	"T"
	.ascii	"4\272\231Y\237pg\351\011\356d\016\263\272\373u"
	.ascii	"\334\372l\232o\012>\334B\366\256\015<\367\203\257"
	.ascii	"\352-\343\037\002\231\032~m\223L\265B\360z\233"
	.ascii	"S^\004\242I\240sIV\260\210\214\022\240\344\030"
	.ascii	"}\247\305!\177\022\225\335Mw\001\372q\210+\177"
	.ascii	"\334\233\305\247k\204\\7|\354\005\241\237\221\027;"
	.ascii	"\352\317\331\233\206\315+CTE\202\306\376s\032\032"
	.ascii	"w\270\033\220\264\2672v\217\212W\006\307\335\010\220"
	.section	.rodata.enclave_signature_iv,"a"
	.type	enclave_signature_iv, %object
	.size	enclave_signature_iv, 160
enclave_signature_iv:
	.ascii	"\254]h\270yt\374\177E\002\202\361H~u\212"
	.ascii	"8\346j\220^[\212\246p0\004r\302B\352\257"
	.ascii	"s\325\216\373\017K\251y\017\336\016SD}\252\375"
	.ascii	"<\232\364C+\376\352\256\214\306\321`\322\226d\251"
	.ascii	"\020\254{c\003\177C\030\354\235\234\304\001\3345\247"
	.ascii	"&!d\346\320\362GI\3346\315h\014\221\003D"
	.ascii	"z\275\316\234$z*\261<OZ}\200>\374\015"
	.ascii	"\315\335\323\002\205eC\203\371\254u/!\357(k"
	.ascii	"\253sp\350\342V\017X\253)\245\261\023G^\350"
	.ascii	"O<Cw\336\355y\241\215L\037\375\333\226\207."
	.section	.bss.furi_hal_crypto_mode_init_done,"aw",%nobits
	.type	furi_hal_crypto_mode_init_done, %object
	.size	furi_hal_crypto_mode_init_done, 1
furi_hal_crypto_mode_init_done:
	.space	1
	.section	.bss.furi_hal_crypto_mutex,"aw",%nobits
	.align	2
	.type	furi_hal_crypto_mutex, %object
	.size	furi_hal_crypto_mutex, 4
furi_hal_crypto_mutex:
	.space	4
@ The same code is also used as:
	.global	folded_targets_f7_furi_hal_furi_hal_crypto_c_furi_hal_crypto_load_key_bswap_part_0
	.thumb_set	folded_targets_f7_furi_hal_furi_hal_crypto_c_furi_hal_crypto_load_key_bswap_part_0, furi_hal_crypto_load_key_bswap.part.0
