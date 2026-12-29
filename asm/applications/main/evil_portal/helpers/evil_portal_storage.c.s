@ Main firmware build of applications/main/evil_portal/helpers/evil_portal_storage.c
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
	.file	"evil_portal_storage.c"
	.text
	.section	.rodata.evil_portal_close_storage.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
	.section	.text.evil_portal_close_storage,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_close_storage, %function
evil_portal_close_storage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L2
	b	furi_record_close
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	evil_portal_close_storage, .-evil_portal_close_storage
	.section	.rodata.evil_portal_replace_index_html.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"/ext/apps_data/evil_portal/index.html\000"
@ Furi log format
.LC2:
	.ascii	"Error removing file\000"
.LC3:
	.ascii	"EVIL PORTAL\000"
@ Furi log format
.LC4:
	.ascii	"Error removed file\000"
@ Furi log format
.LC5:
	.ascii	"Error copying file\000"
	.section	.text.evil_portal_replace_index_html,"ax",%progbits
	.align	1
	.global	evil_portal_replace_index_html
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_replace_index_html, %function
evil_portal_replace_index_html:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, .L12
	bl	furi_record_open
	ldr	r1, .L12+4
	mov	r4, r0
	bl	storage_common_remove
	cbz	r0, .L5
	ldr	r2, .L12+8
.L11:
	ldr	r1, .L12+12
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r2, .L12+4
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_copy
	cbz	r0, .L7
	ldr	r2, .L12+16
	ldr	r1, .L12+12
	movs	r0, #5
	bl	furi_log_print_format
.L7:
	pop	{r3, r4, r5, lr}
	b	evil_portal_close_storage
.L5:
	ldr	r2, .L12+20
	b	.L11
.L13:
	.align	2
.L12:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC5
	.word	.LC4
	.size	evil_portal_replace_index_html, .-evil_portal_replace_index_html
	.section	.rodata.evil_portal_read_index_html.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"/ext/apps_data/evil_portal/html/example.html\000"
.LC7:
	.ascii	"<b>Evil portal</b><br>Unable to read the html file."
	.ascii	"<br>Is the SD Card set up correctly?<br>Place HTML "
	.ascii	"files in <code>apps_data/evil_portal/html<code><br>"
	.ascii	"Then use <code>Select HTML<code> in app!\000"
	.section	.text.evil_portal_read_index_html,"ax",%progbits
	.align	1
	.global	evil_portal_read_index_html
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_read_index_html, %function
evil_portal_read_index_html:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, .L24
	bl	furi_record_open
	ldr	r1, .L24+4
	mov	r6, r0
	bl	storage_common_exists
	cbnz	r0, .L15
	ldr	r0, .L24+8
	bl	furi_string_alloc_set_str
	mov	r4, r0
	bl	evil_portal_replace_index_html
	mov	r0, r4
	bl	furi_string_free
.L15:
	ldr	r1, .L24+4
	mov	r2, sp
	mov	r0, r6
	bl	storage_common_stat
	mov	r4, r0
	cbnz	r0, .L16
	mov	r0, r6
	bl	storage_file_alloc
	movs	r3, #1
	ldr	r1, .L24+4
	mov	r2, r3
	mov	r7, r0
	bl	storage_file_open
	cbz	r0, .L17
	ldr	r0, [sp, #8]
	adds	r0, r0, #1
	bl	malloc
	movw	r8, #65535
	str	r0, [r5, #360]
	mov	r6, r0
	mov	r5, r4
.L18:
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	cmp	r4, r2
	sbcs	r3, r5, r3
	bcc	.L19
	strb	r5, [r6]
.L17:
	mov	r0, r7
	bl	storage_file_close
	mov	r0, r7
	bl	storage_file_free
.L20:
	bl	evil_portal_close_storage
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	subs	r2, r2, r4
	cmp	r2, r8
	mov	r1, r6
	it	cs
	movcs	r2, r8
	mov	r0, r7
	bl	storage_file_read
	uxtah	r4, r4, r0
	uxtah	r6, r6, r0
	b	.L18
.L16:
	ldr	r3, .L24+12
	str	r3, [r5, #360]
	b	.L20
.L25:
	.align	2
.L24:
	.word	.LC0
	.word	.LC1
	.word	.LC6
	.word	.LC7
	.size	evil_portal_read_index_html, .-evil_portal_read_index_html
	.section	.rodata.evil_portal_create_html_folder_if_not_exists.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"/ext/apps_data/evil_portal/html\000"
@ Furi log format
.LC9:
	.ascii	"Directory %s doesn't exist. Will create"
	.ascii	" new.\000"
.LC10:
	.ascii	"Evil Portal\000"
@ Furi log format
.LC11:
	.ascii	"Error creating directory %s\000"
	.section	.text.evil_portal_create_html_folder_if_not_exists,"ax",%progbits
	.align	1
	.global	evil_portal_create_html_folder_if_not_exists
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_create_html_folder_if_not_exists, %function
evil_portal_create_html_folder_if_not_exists:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, .L30
	bl	furi_record_open
	ldr	r1, .L30+4
	movs	r2, #0
	mov	r4, r0
	bl	storage_common_stat
	cmp	r0, #3
	bne	.L28
	ldr	r1, .L30+8
	ldr	r3, .L30+4
	ldr	r2, .L30+12
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, .L30+4
	mov	r0, r4
	bl	storage_simply_mkdir
	cbnz	r0, .L28
	ldr	r3, .L30+4
	ldr	r2, .L30+16
	ldr	r1, .L30+8
	movs	r0, #2
	bl	furi_log_print_format
.L28:
	pop	{r4, lr}
	b	evil_portal_close_storage
.L31:
	.align	2
.L30:
	.word	.LC0
	.word	.LC8
	.word	.LC10
	.word	.LC9
	.word	.LC11
	.size	evil_portal_create_html_folder_if_not_exists, .-evil_portal_create_html_folder_if_not_exists
	.section	.rodata.evil_portal_read_ap_name.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"/ext/apps_data/evil_portal/ap.config.txt\000"
	.section	.text.evil_portal_read_ap_name,"ax",%progbits
	.align	1
	.global	evil_portal_read_ap_name
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_read_ap_name, %function
evil_portal_read_ap_name:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, .L41
	bl	furi_record_open
	ldr	r1, .L41+4
	mov	r2, sp
	mov	r6, r0
	bl	storage_common_stat
	mov	r4, r0
	cbnz	r0, .L33
	mov	r0, r6
	bl	storage_file_alloc
	movs	r3, #1
	ldr	r1, .L41+4
	mov	r2, r3
	mov	r7, r0
	bl	storage_file_open
	cbz	r0, .L34
	ldr	r0, [sp, #8]
	adds	r0, r0, #1
	bl	malloc
	movw	r8, #65535
	str	r0, [r5, #364]
	mov	r6, r0
	mov	r5, r4
.L35:
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	cmp	r4, r2
	sbcs	r3, r5, r3
	bcc	.L36
	strb	r5, [r6]
.L34:
	mov	r0, r7
	bl	storage_file_close
	mov	r0, r7
	bl	storage_file_free
.L37:
	bl	evil_portal_close_storage
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L36:
	subs	r2, r2, r4
	cmp	r2, r8
	mov	r1, r6
	it	cs
	movcs	r2, r8
	mov	r0, r7
	bl	storage_file_read
	uxtah	r4, r4, r0
	uxtah	r6, r6, r0
	b	.L35
.L33:
	ldr	r3, .L41+8
	str	r3, [r5, #364]
	b	.L37
.L42:
	.align	2
.L41:
	.word	.LC0
	.word	.LC12
	.word	.LC10
	.size	evil_portal_read_ap_name, .-evil_portal_read_ap_name
	.section	.text.evil_portal_write_ap_name,"ax",%progbits
	.align	1
	.global	evil_portal_write_ap_name
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_write_ap_name, %function
evil_portal_write_ap_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, .L48
	bl	furi_record_open
	bl	storage_file_alloc
	ldr	r1, .L48+4
	movs	r3, #16
	movs	r2, #2
	mov	r5, r0
	bl	storage_file_open
	cbz	r0, .L44
	adds	r4, r4, #96
	mov	r0, r4
	bl	strlen
	mov	r1, r4
	mov	r2, r0
	mov	r0, r5
	bl	storage_file_write
.L44:
	mov	r0, r5
	bl	storage_file_close
	mov	r0, r5
	bl	storage_file_free
	pop	{r3, r4, r5, lr}
	b	evil_portal_close_storage
.L49:
	.align	2
.L48:
	.word	.LC0
	.word	.LC12
	.size	evil_portal_write_ap_name, .-evil_portal_write_ap_name
	.section	.rodata.sequential_file_resolve_path.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"%s/%s_%d.%s\000"
	.section	.text.sequential_file_resolve_path,"ax",%progbits
	.align	1
	.global	sequential_file_resolve_path
	.syntax unified
	.thumb
	.thumb_func
	.type	sequential_file_resolve_path, %function
sequential_file_resolve_path:
	@ args = 0, pretend = 0, frame = 256
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	sub	sp, sp, #276
	mov	r6, r2
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L51
.L53:
	movs	r0, #0
.L50:
	add	sp, sp, #276
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L51:
	cmp	r1, #0
	beq	.L53
	cmp	r2, #0
	beq	.L53
	cmp	r3, #0
	beq	.L53
	ldr	r9, .L65
	mov	r8, #0
.L54:
	strd	r8, r7, [sp, #4]
	str	r6, [sp]
	mov	r3, r5
	mov	r2, r9
	mov	r1, #256
	add	r0, sp, #16
	bl	snprintf
	cmp	r0, #0
	blt	.L53
	add	r1, sp, #16
	mov	r0, r4
	add	r8, r8, #1
	bl	storage_file_exists
	cmp	r0, #0
	bne	.L54
	add	r0, sp, #16
	bl	strdup
	b	.L50
.L66:
	.align	2
.L65:
	.word	.LC13
	.size	sequential_file_resolve_path, .-sequential_file_resolve_path
	.section	.rodata.write_logs.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"/ext/apps_data/evil_portal/logs\000"
.LC15:
	.ascii	"txt\000"
.LC16:
	.ascii	"log\000"
	.section	.text.write_logs,"ax",%progbits
	.align	1
	.global	write_logs
	.syntax unified
	.thumb
	.thumb_func
	.type	write_logs, %function
write_logs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, .L73
	bl	furi_record_open
	ldr	r1, .L73+4
	mov	r4, r0
	bl	storage_file_exists
	cbnz	r0, .L68
	ldr	r1, .L73+4
	mov	r0, r4
	bl	storage_simply_mkdir
.L68:
	ldr	r3, .L73+8
	ldr	r2, .L73+12
	ldr	r1, .L73+4
	mov	r0, r4
	bl	sequential_file_resolve_path
	mov	r6, r0
	mov	r0, r4
	bl	storage_file_alloc
	movs	r3, #16
	movs	r2, #2
	mov	r1, r6
	mov	r4, r0
	bl	storage_file_open
	cbz	r0, .L69
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r4
	bl	storage_file_write
.L69:
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	pop	{r4, r5, r6, lr}
	b	evil_portal_close_storage
.L74:
	.align	2
.L73:
	.word	.LC0
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.size	write_logs, .-write_logs
