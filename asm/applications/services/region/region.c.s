@ Main firmware build of applications/services/region/region.c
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
	.file	"region.c"
	.text
	.section	.text.region_loader_release_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	region_loader_release_callback, %function
region_loader_release_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbnz	r1, .L1
	b	furi_thread_free
.L1:
	bx	lr
	.size	region_loader_release_callback, .-region_loader_release_callback
	.section	.rodata.region_load_file.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"/int/.region_data\000"
@ Furi log format
.LC2:
	.ascii	"Region file missing or empty\000"
.LC3:
	.ascii	"RegionSrv\000"
@ Furi log format
.LC4:
	.ascii	"Failed to open region file\000"
@ Furi log format
.LC5:
	.ascii	"Failed to decode region file\000"
@ Furi log format
.LC6:
	.ascii	"Dynamic region set: %s\000"
	.section	.text.region_load_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	region_load_file, %function
region_load_file:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r0, .L11
	sub	sp, sp, #52
	bl	furi_record_open
	mov	r5, r0
	bl	storage_file_alloc
	movs	r2, #16
	movs	r1, #0
	ldr	r3, .L11+4
	str	r1, [sp, #4]
	mov	r4, r0
	add	r0, sp, r2
	str	r1, [sp, #12]
	str	r3, [sp, #8]
	bl	memset
	mov	r0, r5
	ldr	r1, .L11+8
	add	r2, sp, #16
	bl	storage_common_stat
	mov	r5, r0
	cbnz	r0, .L4
	ldrd	r3, r2, [sp, #24]
	orrs	r3, r3, r2
	bne	.L5
.L4:
	ldr	r2, .L11+12
	ldr	r1, .L11+16
	movs	r0, #3
.L10:
	bl	furi_log_print_format
.L9:
	add	r1, sp, #4
	ldr	r0, .L11+20
	bl	pb_release
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L11
	bl	furi_record_close
	movs	r0, #0
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, pc}
.L5:
	movs	r3, #1
	ldr	r1, .L11+8
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	cbnz	r0, .L7
	ldr	r2, .L11+24
	ldr	r1, .L11+16
	movs	r0, #2
	b	.L10
.L7:
	ldr	r3, .L11+28
	strd	r3, r4, [sp, #32]
	ldr	r3, [sp, #24]
	movs	r0, #8
	strd	r3, r5, [sp, #40]
	bl	malloc
	ldr	r1, .L11+20
	str	r0, [sp, #12]
	add	r2, sp, #4
	add	r0, sp, #32
	bl	pb_decode
	cbnz	r0, .L8
	ldr	r2, .L11+32
	ldr	r1, .L11+16
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, [sp, #12]
	bl	free
	b	.L9
.L8:
	ldr	r1, [sp, #4]
	ldr	r5, [sp, #12]
	ldrh	r2, [r1], #2
	cmp	r2, #3
	it	cs
	movcs	r2, #3
	mov	r0, r5
	bl	memcpy
	mov	r0, r5
	bl	furi_hal_region_set
	ldr	r2, .L11+36
	ldr	r1, .L11+16
	mov	r3, r5
	movs	r0, #4
	bl	furi_log_print_format
	b	.L9
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	region_istream_decode_band
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	PB_Region_msg
	.word	.LC4
	.word	region_istream_read
	.word	.LC5
	.word	.LC6
	.size	region_load_file, .-region_load_file
	.section	.text.region_istream_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	region_istream_read, %function
region_istream_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r0, #4]
	mov	r4, r2
	bl	storage_file_read
	subs	r3, r4, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r4, pc}
	.size	region_istream_read, .-region_istream_read
	.section	.rodata.region_istream_decode_band.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"(none)\000"
@ Furi log format
.LC8:
	.ascii	"PB Region band decode error: %s\000"
@ Furi log format
.LC9:
	.ascii	"Add allowed band: start %luHz, stop %lu"
	.ascii	"Hz, power_limit %ddBm, duty_cycle %u%%\000"
	.section	.text.region_istream_decode_band,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	region_istream_decode_band, %function
region_istream_decode_band:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #36
	movs	r3, #0
	ldr	r6, [r2]
	ldr	r1, .L19
	str	r3, [sp, #28]
	mov	r5, r2
	add	r2, sp, #20
	strd	r3, r3, [sp, #20]
	mov	r7, r0
	bl	pb_decode
	mov	r4, r0
	cbnz	r0, .L15
	ldr	r2, .L19+4
	ldr	r3, [r7, #12]
	ldr	r1, .L19+8
	cmp	r3, #0
	it	eq
	moveq	r3, r2
	movs	r0, #2
	ldr	r2, .L19+12
	bl	furi_log_print_format
.L17:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L15:
	ldrh	r1, [r6, #4]
	adds	r1, r1, #1
	movs	r7, #12
	uxth	r1, r1
	strh	r1, [r6, #4]	@ movhi
	muls	r1, r7, r1
	adds	r1, r1, #8
	mov	r0, r6
	bl	realloc
	ldrh	r1, [r0, #4]
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #24]
	subs	r1, r1, #1
	mla	r1, r7, r1, r0
	str	r3, [r1, #8]
	ldrsb	r6, [sp, #28]
	ldrb	r7, [sp, #29]	@ zero_extendqisi2
	str	r2, [r1, #12]
	strb	r6, [r1, #16]
	strb	r7, [r1, #17]
	str	r0, [r5]
	ldr	r1, .L19+8
	str	r2, [sp]
	strd	r6, r7, [sp, #4]
	ldr	r2, .L19+16
	movs	r0, #4
	bl	furi_log_print_format
	b	.L17
.L20:
	.align	2
.L19:
	.word	PB_Region_Band_msg
	.word	.LC7
	.word	.LC3
	.word	.LC8
	.word	.LC9
	.size	region_istream_decode_band, .-region_istream_decode_band
	.section	.text.region_storage_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	region_storage_callback, %function
region_storage_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L21
	ldr	r2, .L23
	mov	r1, #2048
	mov	r0, r3
	bl	furi_thread_alloc_ex
	ldr	r1, .L23+4
	mov	r4, r0
	bl	furi_thread_set_state_callback
	mov	r0, r4
	pop	{r4, lr}
	b	furi_thread_start
.L21:
	pop	{r4, pc}
.L24:
	.align	2
.L23:
	.word	region_load_file
	.word	region_loader_release_callback
	.size	region_storage_callback, .-region_storage_callback
	.section	.rodata.region_on_system_start.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"SD Card not ready, skipping dynamic reg"
	.ascii	"ion\000"
	.section	.text.region_on_system_start,"ax",%progbits
	.align	1
	.global	region_on_system_start
	.syntax unified
	.thumb
	.thumb_func
	.type	region_on_system_start, %function
region_on_system_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, .L28
	bl	furi_record_open
	mov	r4, r0
	bl	storage_get_pubsub
	ldr	r1, .L28+4
	movs	r2, #0
	bl	furi_pubsub_subscribe
	mov	r0, r4
	bl	storage_sd_status
	cbz	r0, .L26
	ldr	r2, .L28+8
	ldr	r1, .L28+12
	movs	r0, #5
	bl	furi_log_print_format
.L27:
	movs	r0, #0
	pop	{r4, pc}
.L26:
	bl	region_load_file
	b	.L27
.L29:
	.align	2
.L28:
	.word	.LC0
	.word	region_storage_callback
	.word	.LC10
	.word	.LC3
	.size	region_on_system_start, .-region_on_system_start
