@ Main firmware build of applications/services/loader/loader_applications.c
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
	.file	"loader_applications.c"
	.text
	.section	.rodata.loader_applications_start_app.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/ext/apps/Games/\000"
.LC1:
	.ascii	"/ext/apps/Media/\000"
	.section	.text.loader_applications_start_app,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_applications_start_app, %function
loader_applications_start_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	ldr	r0, [r0]
	ldr	r1, .L6
	mov	r7, r2
	bl	furi_string_start_with_str
	cbnz	r0, .L3
	ldr	r1, .L6+4
	ldr	r0, [r4]
	bl	furi_string_start_with_str
	cbnz	r0, .L3
	movs	r0, #33
	bl	dolphin_deed
.L3:
	bl	furi_thread_get_current_id
	mov	r5, r0
	ldr	r0, [r4, #12]
	bl	loader_get_pubsub
	mov	r2, r5
	ldr	r1, .L6+8
	bl	furi_pubsub_subscribe
	mov	r1, r6
	mov	r5, r0
	mov	r2, r7
	ldr	r0, [r4, #12]
	bl	loader_start_with_gui_error
	mov	r1, r0
	cbnz	r0, .L5
	mov	r2, #-1
	movs	r0, #1
	bl	furi_thread_flags_wait
.L5:
	ldr	r0, [r4, #12]
	bl	loader_get_pubsub
	mov	r1, r5
	bl	furi_pubsub_unsubscribe
	pop	{r3, r4, r5, r6, r7, lr}
	movs	r0, #1
	b	furi_thread_flags_clear
.L7:
	.align	2
.L6:
	.word	.LC0
	.word	.LC1
	.word	loader_pubsub_callback
	.size	loader_applications_start_app, .-loader_applications_start_app
	.section	.rodata.loader_applications_thread.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"/ext/apps\000"
.LC3:
	.ascii	"dialogs\000"
.LC4:
	.ascii	"storage\000"
.LC5:
	.ascii	"loader\000"
.LC6:
	.ascii	"gui\000"
.LC7:
	.ascii	".js\000"
.LC8:
	.ascii	"/ext/apps/assets/js_app.fap\000"
.LC9:
	.ascii	".fap|.js\000"
	.section	.text.loader_applications_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_applications_thread, %function
loader_applications_thread:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	sub	sp, sp, #36
	movs	r0, #28
	bl	malloc
	mov	r4, r0
	ldr	r0, .L18
	ldr	r9, .L18+36
	ldr	r8, .L18
	ldr	r7, .L18+4
	bl	furi_string_alloc_set_str
	str	r0, [r4]
	ldr	r0, .L18+8
	bl	furi_record_open
	str	r0, [r4, #4]
	ldr	r0, .L18+12
	bl	furi_record_open
	str	r0, [r4, #8]
	ldr	r0, .L18+16
	bl	furi_record_open
	str	r0, [r4, #12]
	ldr	r0, .L18+20
	bl	furi_record_open
	str	r0, [r4, #16]
	bl	view_holder_alloc
	str	r0, [r4, #20]
	bl	loading_alloc
	str	r0, [r4, #24]
	ldrd	r1, r0, [r4, #16]
	bl	view_holder_attach_to_gui
	ldrd	r6, r0, [r4, #20]
	bl	loading_get_view
	mov	r1, r0
	mov	r0, r6
	bl	view_holder_set_view
.L9:
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	movs	r3, #1
	ldr	r2, [r4]
	strb	r3, [sp, #8]
	strb	r3, [sp, #16]
	ldr	r3, .L18+24
	ldr	r0, [r4, #4]
	str	r7, [sp, #12]
	strd	r3, r4, [sp, #20]
	mov	r1, r2
	mov	r3, sp
	strd	r9, r8, [sp]
	bl	dialog_file_browser_show
	mov	r1, r0
	cbnz	r0, .L12
	ldr	r0, [r4, #20]
	bl	view_holder_set_view
	ldr	r0, [r4, #20]
	bl	view_holder_free
	ldr	r0, [r4, #24]
	bl	loading_free
	ldr	r0, .L18+20
	bl	furi_record_close
	ldr	r0, .L18+16
	bl	furi_record_close
	ldr	r0, .L18+8
	bl	furi_record_close
	ldr	r0, .L18+12
	bl	furi_record_close
	ldr	r0, [r4]
	bl	furi_string_free
	mov	r0, r4
	bl	free
	ldr	r3, [r5, #4]
	cbz	r3, .L13
	ldr	r0, [r5, #8]
	blx	r3
.L13:
	movs	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L12:
	ldr	r1, .L18+28
	ldr	r0, [r4]
	bl	furi_string_end_with_str
	mov	r6, r0
	ldr	r0, [r4]
	cbnz	r6, .L10
	bl	furi_string_get_cstr
	mov	r2, r6
	mov	r1, r0
.L17:
	mov	r0, r4
	bl	loader_applications_start_app
	b	.L9
.L10:
	bl	furi_string_get_cstr
	ldr	r1, .L18+32
	mov	r2, r0
	b	.L17
.L19:
	.align	2
.L18:
	.word	.LC2
	.word	I_unknown_10px
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	loader_applications_item_callback
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	loader_applications_thread, .-loader_applications_thread
	.section	.text.loader_pubsub_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_pubsub_callback, %function
loader_pubsub_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L20
	movs	r1, #1
	b	furi_thread_flags_set
.L20:
	bx	lr
	.size	loader_pubsub_callback, .-loader_pubsub_callback
	.section	.rodata.loader_applications_item_callback.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	".fap\000"
	.section	.text.loader_applications_item_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_applications_item_callback, %function
loader_applications_item_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	ldr	r1, .L26
	mov	r6, r0
	mov	r5, r2
	mov	r7, r3
	bl	furi_string_end_with_str
	mov	r4, r0
	cbz	r0, .L23
	ldr	r1, [r8, #8]
	mov	r3, r7
	mov	r2, r5
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_application_load_name_and_icon
.L23:
	mov	r2, r0
	mov	r1, r7
	mov	r0, r6
	bl	path_extract_filename
	ldr	r0, .L26+4
	ldr	r5, [r5]
	mov	r1, r4
	bl	icon_get_frame_data
	mov	r3, r5
	add	r2, r0, #32
.L24:
	ldr	r1, [r0], #4	@ unaligned
	str	r1, [r3], #4	@ unaligned
	cmp	r0, r2
	bne	.L24
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}
.L27:
	.align	2
.L26:
	.word	.LC10
	.word	I_js_script_10px
	.size	loader_applications_item_callback, .-loader_applications_item_callback
	.section	.rodata.loader_applications_alloc.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"LoaderApplications\000"
	.section	.text.loader_applications_alloc,"ax",%progbits
	.align	1
	.global	loader_applications_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_applications_alloc, %function
loader_applications_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #12
	mov	r5, r1
	bl	malloc
	ldr	r2, .L29
	mov	r4, r0
	mov	r3, r0
	mov	r1, #768
	ldr	r0, .L29+4
	bl	furi_thread_alloc_ex
	str	r5, [r4, #8]
	strd	r0, r6, [r4]
	bl	furi_thread_start
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L30:
	.align	2
.L29:
	.word	loader_applications_thread
	.word	.LC11
	.size	loader_applications_alloc, .-loader_applications_alloc
	.section	.text.loader_applications_free,"ax",%progbits
	.align	1
	.global	loader_applications_free
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_applications_free, %function
loader_applications_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_thread_join
	ldr	r0, [r4]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	loader_applications_free, .-loader_applications_free
