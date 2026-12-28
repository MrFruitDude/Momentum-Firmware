@ Main firmware build of targets/f7/furi_hal/furi_hal_flash.c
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
	.file	"furi_hal_flash.c"
	.text
	.section	.text.furi_hal_flash_unlock.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_unlock.part.0, %function
furi_hal_flash_unlock.part.0:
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
	.size	furi_hal_flash_unlock.part.0, .-furi_hal_flash_unlock.part.0
	.thumb_set furi_hal_flash_ob_lock.part.0,furi_hal_flash_unlock.part.0
	.thumb_set furi_hal_flash_ob_unlock.part.0,furi_hal_flash_unlock.part.0
	.thumb_set furi_hal_flash_write_dword_internal.part.0,furi_hal_flash_unlock.part.0
	.thumb_set furi_hal_flash_lock.part.0,furi_hal_flash_unlock.part.0
	.section	.text.furi_hal_flash_unlock,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_unlock, %function
furi_hal_flash_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L5
	ldr	r2, [r3, #20]
	cmp	r2, #0
	blt	.L3
	mov	ip, #2
	.syntax unified
	sukima22:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	ldr	r2, .L5+4
	str	r2, [r3, #8]
	.syntax unified
	isb 0xF
	.thumb
	.syntax unified
	add	r2, r2, #-2004318072
	str	r2, [r3, #8]
	ldr	r3, [r3, #20]
	cmp	r3, #0
	bge	.L2
	bl	furi_hal_flash_unlock.part.0
.L2:
	pop	{r3, pc}
.L6:
	.align	2
.L5:
	.word	1476411392
	.word	1164378403
	.size	furi_hal_flash_unlock, .-furi_hal_flash_unlock
	.section	.text.furi_hal_flash_lock,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_lock, %function
furi_hal_flash_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L10
	ldr	r2, [r3, #20]
	cmp	r2, #0
	bge	.L8
	mov	ip, #2
	.syntax unified
	sukima62:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldr	r2, [r3, #20]
	orr	r2, r2, #-2147483648
	str	r2, [r3, #20]
	ldr	r3, [r3, #20]
	cmp	r3, #0
	blt	.L7
	bl	furi_hal_flash_lock.part.0
.L7:
	pop	{r3, pc}
.L11:
	.align	2
.L10:
	.word	1476411392
	.size	furi_hal_flash_lock, .-furi_hal_flash_lock
	.section	.text.furi_hal_flash_end,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_end, %function
furi_hal_flash_end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	furi_hal_bt_is_alive
	cbz	r0, .L13
	ldr	r3, .L21
	ldr	r5, .L21+4
	mov	r2, #1024
	str	r2, [r3, #28]
	bl	vPortExitCritical
.L14:
	ldr	r0, [r5, #16]
	ands	r0, r0, #65536
	bne	.L15
	cbz	r4, .L16
	bl	SHCI_C2_FLASH_EraseActivity
.L16:
	bl	furi_hal_flash_lock
	ldr	r3, .L21
	mov	r2, #1024
	str	r2, [r3, #8]
	bl	furi_hal_power_insomnia_exit
.L17:
	pop	{r3, r4, r5, lr}
	b	furi_hal_bt_unlock_core2
.L15:
	bl	furi_thread_yield
	b	.L14
.L13:
	bl	furi_hal_flash_lock
	b	.L17
.L22:
	.align	2
.L21:
	.word	1476400128
	.word	1476411392
	.size	furi_hal_flash_end, .-furi_hal_flash_end
	.section	.text.furi_hal_flash_begin,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_begin, %function
furi_hal_flash_begin:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	bl	furi_hal_bt_lock_core2
	bl	furi_hal_bt_is_alive
	cmp	r0, #0
	beq	.L24
	bl	furi_hal_power_insomnia_enter
	ldr	r5, .L51
	ldr	r6, .L51+4
.L26:
	ldr	r3, [r5, #136]
	cmp	r3, r6
	beq	.L25
	bl	furi_thread_yield
	b	.L26
.L25:
	bl	furi_hal_flash_unlock
	cbz	r4, .L27
	movs	r0, #1
	bl	SHCI_C2_FLASH_EraseActivity
.L27:
	movs	r0, #5
	mov	r4, sp
	bl	furi_delay_us
	ldr	r1, .L51+8
	ldr	r6, .L51+12
	ldr	r5, .L51
	ldr	r7, .L51+4
	mov	r0, r4
	bl	furi_hal_cortex_timer_get
.L28:
	ldr	r3, [r6, #16]
	lsls	r3, r3, #12
	bpl	.L29
.L50:
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cbz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima204:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	bl	furi_thread_yield
	b	.L28
.L29:
	bl	vPortEnterCritical
	ldr	r3, [r5, #24]
	cmp	r3, #0
	blt	.L33
	ldr	r3, [r5, #156]
	cmp	r3, r7
	bne	.L33
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L33:
	bl	vPortExitCritical
	b	.L50
.L24:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_hal_flash_unlock
.L52:
	.align	2
.L51:
	.word	1476400128
	.word	-2147482624
	.word	3000000
	.word	1476411392
	.size	furi_hal_flash_begin, .-furi_hal_flash_begin
	.section	.text.furi_hal_flash_get_base,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_base
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_base, %function
furi_hal_flash_get_base:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #134217728
	bx	lr
	.size	furi_hal_flash_get_base, .-furi_hal_flash_get_base
	.section	.text.furi_hal_flash_get_read_block_size,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_read_block_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_read_block_size, %function
furi_hal_flash_get_read_block_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #8
	bx	lr
	.size	furi_hal_flash_get_read_block_size, .-furi_hal_flash_get_read_block_size
	.section	.text.furi_hal_flash_get_write_block_size,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_write_block_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_write_block_size, %function
furi_hal_flash_get_write_block_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #8
	bx	lr
	.size	furi_hal_flash_get_write_block_size, .-furi_hal_flash_get_write_block_size
	.section	.text.furi_hal_flash_get_page_size,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_page_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_page_size, %function
furi_hal_flash_get_page_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #4096
	bx	lr
	.size	furi_hal_flash_get_page_size, .-furi_hal_flash_get_page_size
	.section	.text.furi_hal_flash_get_cycles_count,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_cycles_count
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_cycles_count, %function
furi_hal_flash_get_cycles_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r0, #10000
	bx	lr
	.size	furi_hal_flash_get_cycles_count, .-furi_hal_flash_get_cycles_count
	.section	.text.furi_hal_flash_get_free_start_address,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_free_start_address
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_free_start_address, %function
furi_hal_flash_get_free_start_address:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L59
	bx	lr
.L60:
	.align	2
.L59:
	.word	__free_flash_start__
	.size	furi_hal_flash_get_free_start_address, .-furi_hal_flash_get_free_start_address
	.section	.text.furi_hal_flash_get_free_end_address,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_free_end_address
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_free_end_address, %function
furi_hal_flash_get_free_end_address:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L62
	ldr	r0, [r3, #128]
	uxtb	r0, r0
	add	r0, r0, #32768
	lsls	r0, r0, #12
	bx	lr
.L63:
	.align	2
.L62:
	.word	1476411392
	.size	furi_hal_flash_get_free_end_address, .-furi_hal_flash_get_free_end_address
	.section	.text.furi_hal_flash_get_free_page_start_address,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_free_page_start_address
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_free_page_start_address, %function
furi_hal_flash_get_free_page_start_address:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L69
	bic	r0, r3, #4080
	ubfx	r3, r3, #0, #12
	bic	r0, r0, #15
	cbz	r3, .L64
	add	r0, r0, #4096
.L64:
	bx	lr
.L70:
	.align	2
.L69:
	.word	__free_flash_start__
	.size	furi_hal_flash_get_free_page_start_address, .-furi_hal_flash_get_free_page_start_address
	.section	.text.furi_hal_flash_get_free_page_count,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_free_page_count
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_free_page_count, %function
furi_hal_flash_get_free_page_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L76
	push	{r3, lr}
	bl	furi_hal_flash_get_free_end_address
	bic	r3, r2, #4080
	ubfx	r2, r2, #0, #12
	bic	r3, r3, #15
	cbz	r2, .L72
	add	r3, r3, #4096
.L72:
	subs	r0, r0, r3
	lsrs	r0, r0, #12
	pop	{r3, pc}
.L77:
	.align	2
.L76:
	.word	__free_flash_start__
	.size	furi_hal_flash_get_free_page_count, .-furi_hal_flash_get_free_page_count
	.section	.rodata.furi_hal_flash_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FLASH->SR 0x%08lX(Known ERRATA)\000"
.LC1:
	.ascii	"FuriHalFlash\000"
	.section	.text.furi_hal_flash_init,"ax",%progbits
	.align	1
	.global	furi_hal_flash_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_init, %function
furi_hal_flash_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L83
	ldr	r3, [r4, #16]
	movw	r5, #50170
	tst	r3, r5
	beq	.L78
	ldr	r3, [r4, #16]
	ldr	r2, .L83+4
	ldr	r1, .L83+8
	movs	r0, #3
	bl	furi_log_print_format
	str	r5, [r4, #16]
.L78:
	pop	{r3, r4, r5, pc}
.L84:
	.align	2
.L83:
	.word	1476411392
	.word	.LC0
	.word	.LC1
	.size	furi_hal_flash_init, .-furi_hal_flash_init
	.section	.text.furi_hal_flash_wait_last_operation,"ax",%progbits
	.align	1
	.global	furi_hal_flash_wait_last_operation
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_wait_last_operation, %function
furi_hal_flash_wait_last_operation:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r3, #1000
	mul	r5, r3, r0
	mov	r4, sp
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_cortex_timer_get
	ldr	r6, .L99
.L86:
	ldr	r3, [r6, #16]
	lsls	r0, r3, #15
	bmi	.L88
	ldr	r2, [r6, #16]
	lsls	r1, r2, #31
	ittt	mi
	ldrmi	r3, [r6, #16]
	bicmi	r3, r3, #1
	strmi	r3, [r6, #16]
	movw	r3, #50170
	tst	r2, r3
	beq	.L90
	mov	ip, #2
	.syntax unified
	sukima467:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L86
.L92:
	movs	r0, #0
.L87:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L90:
	ldr	r6, .L99
	ldr	r3, [r6, #16]
	str	r3, [r6, #16]
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_cortex_timer_get
.L91:
	ldr	r3, [r6, #16]
	lsls	r3, r3, #13
	bmi	.L93
	movs	r0, #1
	b	.L87
.L93:
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L91
	b	.L92
.L100:
	.align	2
.L99:
	.word	1476411392
	.size	furi_hal_flash_wait_last_operation, .-furi_hal_flash_wait_last_operation
	.section	.text.furi_hal_flash_write_dword_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_write_dword_internal, %function
furi_hal_flash_write_dword_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, [r1]
	str	r3, [r0]
	.syntax unified
	isb 0xF
	.thumb
	.syntax unified
	ldr	r3, [r1, #4]
	str	r3, [r0, #4]
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	cbnz	r0, .L101
	bl	furi_hal_flash_write_dword_internal.part.0
.L101:
	pop	{r3, pc}
	.size	furi_hal_flash_write_dword_internal, .-furi_hal_flash_write_dword_internal
	.section	.rodata.furi_hal_flash_erase.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"erase took %lu clocks or %luus\000"
	.section	.text.furi_hal_flash_erase,"ax",%progbits
	.align	1
	.global	furi_hal_flash_erase
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_erase, %function
furi_hal_flash_erase:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r3, .L117
	ldr	r4, .L117+4
	ldr	r5, [r3, #4]
	mov	r6, r0
	movs	r0, #1
	bl	furi_hal_flash_begin
	ldr	r3, [r4, #16]
	cbz	r3, .L104
.L116:
	mov	ip, #2
	.syntax unified
	sukima565:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	cmp	r0, #0
	beq	.L116
	ldr	r0, [r4, #20]
	bic	r0, r0, #2040
	orr	r0, r0, r6, lsl #3
	orr	r0, r0, #65536
	orr	r0, r0, #2
	str	r0, [r4, #20]
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	cmp	r0, #0
	beq	.L116
	ldr	r2, [r4, #20]
	bic	r2, r2, #2040
	bic	r2, r2, #2
	str	r2, [r4, #20]
	ldr	r3, [r4]
	lsls	r2, r3, #22
	bpl	.L107
	ldr	r3, [r4]
	bic	r3, r3, #512
	str	r3, [r4]
	ldr	r3, [r4]
	orr	r3, r3, #2048
	str	r3, [r4]
	ldr	r3, [r4]
	bic	r3, r3, #2048
	str	r3, [r4]
	ldr	r3, [r4]
	orr	r3, r3, #512
	str	r3, [r4]
.L107:
	ldr	r2, .L117+4
	ldr	r3, [r2]
	lsls	r3, r3, #21
	bpl	.L108
	ldr	r3, [r2]
	bic	r3, r3, #1024
	str	r3, [r2]
	ldr	r3, [r2]
	orr	r3, r3, #4096
	str	r3, [r2]
	ldr	r3, [r2]
	bic	r3, r3, #4096
	str	r3, [r2]
	ldr	r3, [r2]
	orr	r3, r3, #1024
	str	r3, [r2]
.L108:
	movs	r0, #1
	bl	furi_hal_flash_end
	ldr	r3, .L117
	ldr	r4, [r3, #4]
	bl	furi_hal_cortex_instructions_per_microsecond
	subs	r4, r4, r5
	ldr	r2, .L117+8
	udiv	r0, r4, r0
	ldr	r1, .L117+12
	str	r0, [sp]
	mov	r3, r4
	movs	r0, #6
	bl	furi_log_print_format
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L118:
	.align	2
.L117:
	.word	-536866816
	.word	1476411392
	.word	.LC2
	.word	.LC1
	.size	furi_hal_flash_erase, .-furi_hal_flash_erase
	.section	.rodata.furi_hal_flash_write_dword.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"write_dword took %lu clocks or %fus\000"
	.global	__aeabi_f2d
	.section	.text.furi_hal_flash_write_dword,"ax",%progbits
	.align	1
	.global	furi_hal_flash_write_dword
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_write_dword, %function
furi_hal_flash_write_dword:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	vpush.64	{d8}
	ldr	r6, .L127
	ldr	r5, .L127+4
	ldr	r7, [r6, #4]
	sub	sp, sp, #24
	mov	r4, r0
	movs	r0, #0
	strd	r2, [sp, #16]
	bl	furi_hal_flash_begin
	ldr	r3, [r5, #16]
	cbz	r3, .L120
.L126:
	mov	ip, #2
	.syntax unified
	sukima684:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L120:
	ands	r8, r4, #7
	bne	.L126
	cmp	r4, #134217728
	bcc	.L126
	ldr	r3, .L127+8
	ldr	r2, .L127+12
	ldrh	r3, [r3, #224]
	and	r2, r2, r3, lsl #10
	add	r2, r2, #134217728
	subs	r2, r2, #8
	cmp	r2, r4
	bcc	.L126
	ldr	r3, [r5, #20]
	orr	r3, r3, #1
	str	r3, [r5, #20]
	add	r1, sp, #16
	mov	r0, r4
	bl	furi_hal_flash_write_dword_internal
	ldr	r3, [r5, #20]
	bic	r3, r3, #1
	mov	r0, r8
	str	r3, [r5, #20]
	bl	furi_hal_flash_end
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	cmp	r0, #0
	beq	.L126
	ldr	r3, [r6, #4]
	subs	r3, r3, r7
	vmov	s15, r3	@ int
	str	r3, [sp, #12]
	vcvt.f32.u32	s16, s15
	bl	furi_hal_cortex_instructions_per_microsecond
	vmov	s15, r0	@ int
	vcvt.f32.u32	s15, s15
	vdiv.f32	s15, s16, s15
	vmov	r0, s15
	bl	__aeabi_f2d
	ldr	r3, [sp, #12]
	ldr	r2, .L127+16
	strd	r0, [sp]
	ldr	r1, .L127+20
	movs	r0, #6
	bl	furi_log_print_format
	add	sp, sp, #24
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, pc}
.L128:
	.align	2
.L127:
	.word	-536866816
	.word	1476411392
	.word	536835328
	.word	2096128
	.word	.LC3
	.word	.LC1
	.size	furi_hal_flash_write_dword, .-furi_hal_flash_write_dword
	.section	.rodata.furi_hal_flash_program_page.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"program_page took %lu clocks or %luus\000"
	.section	.text.furi_hal_flash_program_page,"ax",%progbits
	.align	1
	.global	furi_hal_flash_program_page
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_program_page, %function
furi_hal_flash_program_page:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	cmp	r2, #4096
	sub	sp, sp, #20
	mov	r6, r0
	mov	r7, r1
	mov	r5, r2
	bls	.L130
.L150:
	mov	ip, #2
	.syntax unified
	sukima778:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L130:
	bl	furi_hal_flash_erase
	ldr	r3, .L151
	movs	r0, #0
	ldr	r8, [r3, #4]
	bl	furi_hal_flash_begin
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	cmp	r0, #0
	beq	.L150
	ldr	r9, .L151+4
	ldr	r4, [r9, #16]
	cmp	r4, #0
	bne	.L150
	lsls	r6, r6, #12
	cmp	r5, #512
	add	r6, r6, #134217728
	bcc	.L133
	bl	vPortEnterCritical
	ldr	r3, [r9, #20]
	orr	r3, r3, #262144
	str	r3, [r9, #20]
	and	fp, r5, #65024
	sub	r10, r7, #8
	mov	r9, r6
.L135:
	ldr	r3, [r10, #8]!
	str	r3, [r9]
	.syntax unified
	isb 0xF
	.thumb
	.syntax unified
	ldr	r3, [r10, #4]
	str	r3, [r9, #4]
	adds	r4, r4, #8
	ubfx	r3, r4, #0, #9
	cbnz	r3, .L134
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	cmp	r0, #0
	beq	.L150
.L134:
	cmp	fp, r4
	add	r9, r9, #8
	bhi	.L135
	ldr	r2, .L151+4
	ldr	r3, [r2, #20]
	bic	r3, r3, #262144
	str	r3, [r2, #20]
	bl	vPortExitCritical
.L133:
	ldr	r2, .L151+4
	ldr	r3, [r2, #20]
	orr	r3, r3, #1
	str	r3, [r2, #20]
	ubfx	r3, r5, #0, #9
	cbz	r3, .L136
	asr	r9, r5, #3
	lsl	r9, r9, #3
.L137:
	cmp	r9, r4
	bhi	.L138
.L136:
	ands	r5, r5, #7
	beq	.L139
	movs	r2, #0
	add	r7, r7, r4
	mov	ip, r2
	mov	r0, r2
.L140:
	lsl	lr, r0, #3
	ldrb	r1, [r7], #1	@ zero_extendqisi2
	sub	r3, lr, #32
	rsb	r9, lr, #32
	lsl	r3, r1, r3
	lsr	r9, r1, r9
	adds	r0, r0, #1
	orr	r3, r3, r9
	lsl	r1, r1, lr
	cmp	r5, r0
	orr	r2, r2, r1
	orr	ip, r3, ip
	bgt	.L140
	add	r1, sp, #8
	adds	r0, r4, r6
	strd	r2, ip, [sp, #8]
	bl	furi_hal_flash_write_dword_internal
.L139:
	ldr	r2, .L151+4
	ldr	r3, [r2, #20]
	bic	r3, r3, #1
	str	r3, [r2, #20]
	movs	r0, #0
	bl	furi_hal_flash_end
	ldr	r3, .L151
	ldr	r4, [r3, #4]
	bl	furi_hal_cortex_instructions_per_microsecond
	sub	r4, r4, r8
	ldr	r2, .L151+8
	udiv	r0, r4, r0
	ldr	r1, .L151+12
	str	r0, [sp]
	mov	r3, r4
	movs	r0, #6
	bl	furi_log_print_format
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L138:
	adds	r1, r7, r4
	adds	r0, r4, r6
	bl	furi_hal_flash_write_dword_internal
	adds	r4, r4, #8
	b	.L137
.L152:
	.align	2
.L151:
	.word	-536866816
	.word	1476411392
	.word	.LC4
	.word	.LC1
	.size	furi_hal_flash_program_page, .-furi_hal_flash_program_page
	.section	.text.furi_hal_flash_get_page_number,"ax",%progbits
	.align	1
	.global	furi_hal_flash_get_page_number
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_get_page_number, %function
furi_hal_flash_get_page_number:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r0, r0, #-134217728
	cmp	r0, #1048576
	ite	ls
	sbfxls	r0, r0, #12, #16
	movhi	r0, #-1
	bx	lr
	.size	furi_hal_flash_get_page_number, .-furi_hal_flash_get_page_number
	.section	.text.furi_hal_flash_ob_get_word,"ax",%progbits
	.align	1
	.global	furi_hal_flash_ob_get_word
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_ob_get_word, %function
furi_hal_flash_ob_get_word:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #16
	push	{r3, lr}
	bls	.L157
	mov	ip, #2
	.syntax unified
	sukima964:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L157:
	lsls	r0, r0, #1
	cbz	r1, .L158
	adds	r0, r0, #1
.L158:
	lsls	r3, r0, #2
	add	r3, r3, #534773760
	add	r3, r3, #2064384
	ldr	r0, [r3]
	pop	{r3, pc}
	.size	furi_hal_flash_ob_get_word, .-furi_hal_flash_ob_get_word
	.section	.text.furi_hal_flash_ob_unlock,"ax",%progbits
	.align	1
	.global	furi_hal_flash_ob_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_ob_unlock, %function
furi_hal_flash_ob_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L165
	ldr	r3, [r4, #20]
	lsls	r2, r3, #1
	bmi	.L163
	mov	ip, #2
	.syntax unified
	sukima999:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L163:
	movs	r0, #1
	bl	furi_hal_flash_begin
	ldr	r3, .L165+4
	str	r3, [r4, #12]
	.syntax unified
	isb 0xF
	.thumb
	.syntax unified
	add	r3, r3, #1145324612
	str	r3, [r4, #12]
	ldr	r3, [r4, #20]
	lsls	r3, r3, #1
	bpl	.L162
	bl	furi_hal_flash_ob_unlock.part.0
.L162:
	pop	{r4, pc}
.L166:
	.align	2
.L165:
	.word	1476411392
	.word	135866939
	.size	furi_hal_flash_ob_unlock, .-furi_hal_flash_ob_unlock
	.section	.text.furi_hal_flash_ob_lock,"ax",%progbits
	.align	1
	.global	furi_hal_flash_ob_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_ob_lock, %function
furi_hal_flash_ob_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L170
	ldr	r3, [r4, #20]
	lsls	r2, r3, #1
	bpl	.L168
	mov	ip, #2
	.syntax unified
	sukima1043:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L168:
	ldr	r3, [r4, #20]
	orr	r3, r3, #1073741824
	str	r3, [r4, #20]
	movs	r0, #1
	bl	furi_hal_flash_end
	ldr	r3, [r4, #20]
	lsls	r3, r3, #1
	bmi	.L167
	bl	furi_hal_flash_ob_lock.part.0
.L167:
	pop	{r4, pc}
.L171:
	.align	2
.L170:
	.word	1476411392
	.size	furi_hal_flash_ob_lock, .-furi_hal_flash_ob_lock
	.section	.text.furi_hal_flash_ob_apply,"ax",%progbits
	.align	1
	.global	furi_hal_flash_ob_apply
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_ob_apply, %function
furi_hal_flash_ob_apply:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_flash_ob_unlock
	ldr	r2, .L174
	ldr	r3, [r2, #20]
	orr	r3, r3, #134217728
	str	r3, [r2, #20]
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	cbnz	r0, .L173
	mov	ip, #2
	.syntax unified
	sukima1089:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L173:
	pop	{r3, lr}
	b	furi_hal_flash_ob_lock
.L175:
	.align	2
.L174:
	.word	1476411392
	.size	furi_hal_flash_ob_apply, .-furi_hal_flash_ob_apply
	.section	.rodata.furi_hal_flash_ob_set_word.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Attempt to set RO OB word %d\000"
.LC6:
	.ascii	"Setting OB reg %d for word %d (addr 0x%08lX) to 0x%"
	.ascii	"08lX\000"
	.section	.text.furi_hal_flash_ob_set_word,"ax",%progbits
	.align	1
	.global	furi_hal_flash_ob_set_word
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_ob_set_word, %function
furi_hal_flash_ob_set_word:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	cmp	r0, #15
	sub	sp, sp, #20
	mov	r3, r0
	mov	r5, r1
	bls	.L177
.L185:
	mov	ip, #2
	.syntax unified
	sukima1118:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L177:
	ldr	r2, .L186
	add	r1, r2, r0, lsl #3
	ldr	r4, [r1, #4]
	cbnz	r4, .L178
	ldr	r2, .L186+4
	ldr	r1, .L186+8
	movs	r0, #2
	bl	furi_log_print_format
.L179:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L178:
	ldrb	r3, [r2, r0, lsl #3]	@ zero_extendqisi2
	ldr	r1, .L186+8
	ldr	r2, .L186+12
	str	r0, [sp]
	strd	r4, r5, [sp, #4]
	movs	r0, #3
	bl	furi_log_print_format
	bl	furi_hal_flash_ob_unlock
	str	r5, [r4]
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	cmp	r0, #0
	beq	.L185
	ldr	r4, .L186+16
.L180:
	ldr	r3, [r4, #16]
	lsls	r3, r3, #12
	bpl	.L181
	bl	furi_thread_yield
	b	.L180
.L181:
	ldr	r3, [r4, #20]
	orr	r3, r3, #131072
	str	r3, [r4, #20]
	mov	r0, #1000
	bl	furi_hal_flash_wait_last_operation
	mov	r4, r0
	cmp	r0, #0
	beq	.L185
	bl	furi_hal_flash_ob_lock
	b	.L179
.L187:
	.align	2
.L186:
	.word	furi_hal_flash_ob_reg_map
	.word	.LC5
	.word	.LC1
	.word	.LC6
	.word	1476411392
	.size	furi_hal_flash_ob_set_word, .-furi_hal_flash_ob_set_word
	.section	.text.furi_hal_flash_ob_get_raw_ptr,"ax",%progbits
	.align	1
	.global	furi_hal_flash_ob_get_raw_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_flash_ob_get_raw_ptr, %function
furi_hal_flash_ob_get_raw_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L189
	bx	lr
.L190:
	.align	2
.L189:
	.word	536838144
	.size	furi_hal_flash_ob_get_raw_ptr, .-furi_hal_flash_ob_get_raw_ptr
	.section	.rodata.furi_hal_flash_ob_reg_map,"a"
	.align	2
	.type	furi_hal_flash_ob_reg_map, %object
	.size	furi_hal_flash_ob_reg_map, 128
furi_hal_flash_ob_reg_map:
	.byte	1
	.space	3
	.word	1476411424
	.byte	2
	.space	3
	.word	1476411428
	.byte	3
	.space	3
	.word	1476411432
	.byte	4
	.space	3
	.word	1476411436
	.byte	5
	.space	3
	.word	1476411440
	.byte	6
	.space	3
	.word	1476411444
	.byte	7
	.space	3
	.word	1476411448
	.byte	0
	.space	3
	.word	0
	.byte	0
	.space	3
	.word	0
	.byte	0
	.space	3
	.word	0
	.byte	0
	.space	3
	.word	0
	.byte	0
	.space	3
	.word	0
	.byte	0
	.space	3
	.word	0
	.byte	8
	.space	3
	.word	1476411452
	.byte	9
	.space	3
	.word	0
	.byte	10
	.space	3
	.word	0
