@ Main firmware build of applications/services/bt/bt_service/bt_keys_storage.c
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
	.file	"bt_keys_storage.c"
	.text
	.section	.text.bt_keys_storage_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_save, %function
bt_keys_storage_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldrh	r0, [r0, #6]
	adds	r0, r0, #32
	bl	malloc
	add	r7, r4, #44
	mov	r5, r0
	add	r3, r4, #12
	mov	r6, r0
.L2:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r2, r6
	stmia	r2!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, r7
	mov	r6, r2
	bne	.L2
	bl	furi_hal_bt_nvm_sram_sem_acquire
	ldrh	r2, [r4, #6]
	ldr	r1, [r4]
	add	r0, r5, #32
	bl	memcpy
	bl	furi_hal_bt_nvm_sram_sem_release
	ldr	r0, [r4, #8]
	bl	furi_string_get_cstr
	ldrh	r2, [r4, #6]
	movs	r3, #1
	str	r3, [sp]
	adds	r2, r2, #32
	movs	r3, #24
	mov	r1, r5
	bl	saved_struct_save
	mov	r4, r0
	mov	r0, r5
	bl	free
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	bt_keys_storage_save, .-bt_keys_storage_save
	.section	.rodata.bt_keys_storage_validate_file.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Failed to get metadata\000"
.LC1:
	.ascii	"BtKeyStorage\000"
@ Furi log format
.LC2:
	.ascii	"File magic mismatch\000"
@ Furi log format
.LC3:
	.ascii	"File version %d is newer than supported"
	.ascii	" version %d\000"
	.section	.text.bt_keys_storage_validate_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_validate_file, %function
bt_keys_storage_validate_file:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r5, r1
	mov	r4, r2
	add	r3, sp, #12
	add	r2, sp, #11
	add	r1, sp, #10
	bl	saved_struct_get_metadata
	cbnz	r0, .L5
	ldr	r2, .L11
.L10:
	ldr	r1, .L11+4
	movs	r0, #3
	bl	furi_log_print_format
.L6:
	movs	r0, #0
.L8:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L5:
	ldrb	r3, [sp, #10]	@ zero_extendqisi2
	cmp	r3, #24
	beq	.L7
	ldr	r2, .L11+8
	b	.L10
.L7:
	ldrb	r3, [sp, #11]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L9
	movs	r2, #1
	str	r2, [sp]
	ldr	r1, .L11+4
	ldr	r2, .L11+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L6
.L9:
	ldr	r2, [sp, #12]
	str	r2, [r5]
	strb	r3, [r4]
	b	.L8
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	bt_keys_storage_validate_file, .-bt_keys_storage_validate_file
	.section	.rodata.bt_keys_storage_delete.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Root keys regen\000"
@ Furi log format
.LC5:
	.ascii	"Save after delete failed\000"
	.section	.text.bt_keys_storage_delete,"ax",%progbits
	.align	1
	.global	bt_keys_storage_delete
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_delete, %function
bt_keys_storage_delete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bl	furi_hal_bt_is_active
	mov	r6, r0
	bl	furi_hal_bt_stop_advertising
	bl	furi_hal_bt_clear_white_list
	ldr	r2, .L19
	ldr	r1, .L19+4
	mov	r5, r0
	movs	r0, #4
	bl	furi_log_print_format
	movs	r1, #16
	add	r0, r4, #12
	bl	furi_hal_random_fill_buf
	add	r0, r4, #28
	movs	r1, #16
	bl	furi_hal_random_fill_buf
	movs	r3, #0
	strh	r3, [r4, #6]	@ movhi
	mov	r0, r4
	bl	bt_keys_storage_save
	cbnz	r0, .L14
	ldr	r2, .L19+8
	ldr	r1, .L19+4
	movs	r0, #2
	bl	furi_log_print_format
.L14:
	cbz	r6, .L15
	bl	furi_hal_bt_start_advertising
.L15:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L20:
	.align	2
.L19:
	.word	.LC4
	.word	.LC1
	.word	.LC5
	.size	bt_keys_storage_delete, .-bt_keys_storage_delete
	.section	.text.bt_keys_storage_alloc,"ax",%progbits
	.align	1
	.global	bt_keys_storage_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_alloc, %function
bt_keys_storage_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #44
	bl	malloc
	adds	r1, r0, #4
	mov	r4, r0
	bl	furi_hal_bt_get_key_storage_buff
	bl	furi_string_alloc
	mov	r1, r5
	str	r0, [r4, #8]
	bl	furi_string_set_str
	add	r0, r4, #12
	movs	r1, #16
	bl	furi_hal_random_fill_buf
	add	r0, r4, #28
	movs	r1, #16
	bl	furi_hal_random_fill_buf
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	bt_keys_storage_alloc, .-bt_keys_storage_alloc
	.section	.text.bt_keys_storage_free,"ax",%progbits
	.align	1
	.global	bt_keys_storage_free
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_free, %function
bt_keys_storage_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	bt_keys_storage_free, .-bt_keys_storage_free
	.section	.text.bt_keys_storage_set_file_path,"ax",%progbits
	.align	1
	.global	bt_keys_storage_set_file_path
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_set_file_path, %function
bt_keys_storage_set_file_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	furi_string_set_str
	.size	bt_keys_storage_set_file_path, .-bt_keys_storage_set_file_path
	.section	.text.bt_keys_storage_set_ram_params,"ax",%progbits
	.align	1
	.global	bt_keys_storage_set_ram_params
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_set_ram_params, %function
bt_keys_storage_set_ram_params:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0]
	strh	r2, [r0, #4]	@ movhi
	bx	lr
	.size	bt_keys_storage_set_ram_params, .-bt_keys_storage_set_ram_params
	.section	.rodata.bt_keys_storage_is_changed.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"storage\000"
@ Furi log format
.LC7:
	.ascii	"Missing or empty file\000"
@ Furi log format
.LC8:
	.ascii	"Invalid or corrupted file\000"
@ Furi log format
.LC9:
	.ascii	"Failed to load file\000"
@ Furi log format
.LC10:
	.ascii	"NVRAM sz mismatch (v1)\000"
	.section	.text.bt_keys_storage_is_changed,"ax",%progbits
	.align	1
	.global	bt_keys_storage_is_changed
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_is_changed, %function
bt_keys_storage_is_changed:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	sub	sp, sp, #32
	ldr	r0, [r0, #8]
	bl	furi_string_get_cstr
	mov	r4, r0
	ldr	r0, .L45
	bl	furi_record_open
	add	r2, sp, #16
	mov	r1, r4
	bl	storage_common_stat
	cbnz	r0, .L26
	ldrd	r3, r2, [sp, #24]
	orrs	r3, r3, r2
	beq	.L26
	ldr	r0, .L45
	bl	furi_record_close
	add	r2, sp, #15
	add	r1, sp, #16
	mov	r0, r4
	bl	bt_keys_storage_validate_file
	cbnz	r0, .L27
	ldr	r2, .L45+4
	b	.L43
.L26:
	ldr	r0, .L45
	bl	furi_record_close
	ldr	r2, .L45+8
.L43:
	ldr	r1, .L45+12
	movs	r0, #3
	bl	furi_log_print_format
.L29:
	movs	r4, #1
.L34:
	mov	r0, r4
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L27:
	ldrb	r8, [sp, #15]	@ zero_extendqisi2
	cmp	r8, #0
	beq	.L29
	ldr	r7, [sp, #16]
	mov	r0, r7
	bl	malloc
	str	r8, [sp]
	mov	r1, r0
	mov	r5, r0
	movs	r3, #24
	mov	r0, r4
	mov	r2, r7
	bl	saved_struct_load
	mov	r4, r0
	cbnz	r0, .L30
	ldr	r2, .L45+16
	ldr	r1, .L45+12
	movs	r0, #2
.L44:
	bl	furi_log_print_format
	b	.L31
.L30:
	ldrh	r3, [r6, #6]
	adds	r3, r3, #32
	cmp	r7, r3
	bne	.L32
	bl	furi_hal_bt_nvm_sram_sem_acquire
	ldrh	r2, [r6, #6]
	ldr	r1, [r6]
	add	r0, r5, #32
	bl	memcmp
	subs	r4, r0, #0
	it	ne
	movne	r4, #1
	bl	furi_hal_bt_nvm_sram_sem_release
.L31:
	cmp	r5, #0
	beq	.L34
	mov	r0, r5
	bl	free
	b	.L34
.L32:
	ldr	r2, .L45+20
	ldr	r1, .L45+12
	movs	r0, #5
	b	.L44
.L46:
	.align	2
.L45:
	.word	.LC6
	.word	.LC8
	.word	.LC7
	.word	.LC1
	.word	.LC9
	.word	.LC10
	.size	bt_keys_storage_is_changed, .-bt_keys_storage_is_changed
	.section	.rodata.bt_keys_storage_load.str1.1,"aMS",%progbits,1
@ Furi log format
.LC11:
	.ascii	"Failed to load\000"
@ Furi log format
.LC12:
	.ascii	"Loaded v0, upgrading to v1\000"
@ Furi log format
.LC14:
	.ascii	"Pairing too large\000"
@ Furi log format
.LC15:
	.ascii	"Upgrade to v1 failed\000"
@ Furi log format
.LC16:
	.ascii	"Upgraded to v1\000"
@ Furi log format
.LC17:
	.ascii	"BLE data too large for SRAM buffer\000"
.LC13:
	.ascii	"\376\334\272\011\207eC!\376\334\272\011\207eC!\0224"
	.ascii	"Vx\232\274\336\360\0224Vx\232\274\336\360\000"
	.section	.text.bt_keys_storage_load,"ax",%progbits
	.align	1
	.global	bt_keys_storage_load
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_load, %function
bt_keys_storage_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	sub	sp, sp, #20
	ldr	r0, [r0, #8]
	bl	furi_string_get_cstr
	add	r2, sp, #11
	add	r1, sp, #12
	mov	r8, r0
	bl	bt_keys_storage_validate_file
	mov	r6, r0
	cbnz	r0, .L48
	ldr	r2, .L64
	ldr	r1, .L64+4
	movs	r0, #2
	bl	furi_log_print_format
.L49:
	mov	r0, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L48:
	ldr	r5, [sp, #12]
	mov	r0, r5
	bl	malloc
	ldrb	r9, [sp, #11]	@ zero_extendqisi2
	str	r9, [sp]
	mov	r1, r0
	mov	r7, r0
	movs	r3, #24
	mov	r2, r5
	mov	r0, r8
	bl	saved_struct_load
	mov	r6, r0
	cbnz	r0, .L50
	ldr	r2, .L64+8
.L62:
	ldr	r1, .L64+4
	movs	r0, #2
	bl	furi_log_print_format
.L55:
	movs	r6, #0
.L51:
	mov	r0, r7
	bl	free
	b	.L49
.L50:
	cmp	r9, #0
	bne	.L52
	ldr	r2, .L64+12
	ldr	r1, .L64+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, .L64+16
	add	r2, r4, #12
	add	r1, r3, #32
.L53:
	ldr	r0, [r3], #4	@ unaligned
	str	r0, [r2], #4	@ unaligned
	cmp	r3, r1
	bne	.L53
	ldrh	r3, [r4, #4]
	cmp	r5, r3
	bls	.L54
	ldr	r2, .L64+20
	b	.L62
.L54:
	bl	furi_hal_bt_nvm_sram_sem_acquire
	mov	r2, r5
	mov	r1, r7
	ldr	r0, [r4]
	bl	memcpy
	strh	r5, [r4, #6]	@ movhi
	bl	furi_hal_bt_nvm_sram_sem_release
	mov	r0, r4
	bl	bt_keys_storage_save
	cbnz	r0, .L56
	ldr	r2, .L64+24
	ldr	r1, .L64+4
	movs	r0, #3
.L63:
	bl	furi_log_print_format
	b	.L51
.L56:
	ldr	r2, .L64+28
	ldr	r1, .L64+4
	movs	r0, #4
	b	.L63
.L52:
	cmp	r5, #31
	bls	.L55
	mov	ip, r7
	add	r2, r4, #12
	add	r8, r7, #32
.L58:
	mov	r3, ip
	ldmia	r3!, {r0, r1}
	cmp	r3, r8
	str	r0, [r2]	@ unaligned
	str	r1, [r2, #4]	@ unaligned
	mov	ip, r3
	add	r2, r2, #8
	bne	.L58
	ldrh	r3, [r4, #4]
	subs	r5, r5, #32
	cmp	r5, r3
	bls	.L59
	ldr	r2, .L64+32
	b	.L62
.L59:
	bl	furi_hal_bt_nvm_sram_sem_acquire
	ldr	r0, [r4]
	mov	r2, r5
	mov	r1, r8
	bl	memcpy
	strh	r5, [r4, #6]	@ movhi
	bl	furi_hal_bt_nvm_sram_sem_release
	b	.L51
.L65:
	.align	2
.L64:
	.word	.LC8
	.word	.LC1
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.size	bt_keys_storage_load, .-bt_keys_storage_load
	.section	.rodata.bt_keys_storage_update.str1.1,"aMS",%progbits,1
@ Furi log format
.LC18:
	.ascii	"Base address: %p. Start update address:"
	.ascii	" %p. Size changed: %lu\000"
@ Furi log format
.LC19:
	.ascii	"NVM RAM buffer overflow\000"
@ Furi log format
.LC20:
	.ascii	"Failed to update key storage\000"
	.section	.text.bt_keys_storage_update,"ax",%progbits
	.align	1
	.global	bt_keys_storage_update
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_update, %function
bt_keys_storage_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	strd	r1, r2, [sp]
	mov	r5, r0
	ldr	r3, [r0]
	mov	r4, r1
	mov	r6, r2
	ldr	r1, .L71
	ldr	r2, .L71+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r5]
	subs	r4, r4, r3
	ldrh	r3, [r5, #4]
	adds	r2, r4, r6
	cmp	r3, r2
	bcs	.L67
	ldr	r2, .L71+8
.L70:
	ldr	r1, .L71
	movs	r0, #2
	bl	furi_log_print_format
	movs	r0, #0
.L69:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L67:
	strh	r2, [r5, #6]	@ movhi
	mov	r0, r5
	bl	bt_keys_storage_save
	cmp	r0, #0
	bne	.L69
	ldr	r2, .L71+12
	b	.L70
.L72:
	.align	2
.L71:
	.word	.LC1
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.size	bt_keys_storage_update, .-bt_keys_storage_update
	.section	.text.bt_keys_storage_get_root_keys,"ax",%progbits
	.align	1
	.global	bt_keys_storage_get_root_keys
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_keys_storage_get_root_keys, %function
bt_keys_storage_get_root_keys:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #12
	bx	lr
	.size	bt_keys_storage_get_root_keys, .-bt_keys_storage_get_root_keys
