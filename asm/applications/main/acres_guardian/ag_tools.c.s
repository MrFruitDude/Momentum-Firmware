@ Main firmware build of applications/main/acres_guardian/ag_tools.c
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
	.file	"ag_tools.c"
	.text
	.section	.text.ag_bug_count,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_bug_count, %function
ag_bug_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r0, #551
	bx	lr
	.size	ag_bug_count, .-ag_bug_count
	.section	.text.ag_bug_freq,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_bug_freq, %function
ag_bug_freq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #96
	bls	.L5
	sub	r3, r0, #97
	uxth	r3, r3
	cmp	r3, #154
	bls	.L6
	subs	r0, r0, #252
	uxth	r0, r0
	cmp	r0, #298
	bhi	.L7
	movw	r3, #779
.L3:
	ldr	r2, .L8
	muls	r0, r2, r0
	ldr	r2, .L8+4
	mla	r0, r2, r3, r0
	bx	lr
.L5:
	mov	r3, #300
	b	.L3
.L6:
	mov	r0, r3
	movw	r3, #387
	b	.L3
.L7:
	movs	r0, #0
	bx	lr
.L9:
	.align	2
.L8:
	.word	500000
	.word	1000000
	.size	ag_bug_freq, .-ag_bug_freq
	.section	.rodata.ag_ir_callback.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	" R\000"
.LC2:
	.ascii	"\000"
.LC3:
	.ascii	"%s A:%lX C:%lX%s\000"
.LC4:
	.ascii	"Unknown IR signal (raw)\000"
	.section	.text.ag_ir_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_ir_callback, %function
ag_ir_callback:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #64
	mov	r4, r1
	mov	r5, r0
	movs	r1, #0
	movs	r2, #38
	add	r0, sp, #24
	str	r1, [sp, #20]
	bl	memset
	mov	r0, r4
	bl	infrared_worker_signal_is_decoded
	cbz	r0, .L11
	mov	r0, r4
	bl	infrared_worker_get_decoded_signal
	mov	r4, r0
	ldrsb	r0, [r0]
	bl	infrared_get_protocol_name
	ldrb	r6, [r4, #12]	@ zero_extendqisi2
	ldr	r2, .L15
	mov	r3, r0
	ldrd	r1, r0, [r4, #4]
	ldr	r4, .L15+4
	str	r1, [sp]
	cmp	r6, #0
	it	ne
	movne	r2, r4
	strd	r0, r2, [sp, #4]
	movs	r1, #42
	ldr	r2, .L15+8
	add	r0, sp, #20
	bl	snprintf
.L13:
	movs	r2, #0
	add	r1, sp, #20
	mov	r0, r5
	bl	furi_message_queue_put
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, pc}
.L11:
	ldr	r1, .L15+12
	movs	r2, #42
	add	r0, sp, #20
	bl	strlcpy
	b	.L13
.L16:
	.align	2
.L15:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.size	ag_ir_callback, .-ag_ir_callback
	.section	.text.ag_nfc_scanner_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_nfc_scanner_callback, %function
ag_nfc_scanner_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1, r2}
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	cbnz	r2, .L17
	mov	r2, r1
	cmp	r1, #4
	ldr	r1, [sp, #12]
	it	cs
	movcs	r2, #4
	add	r0, r3, #72
	adds	r4, r2, r1
.L19:
	cmp	r1, r4
	bne	.L20
	ldr	r0, [r3, #44]
	strb	r2, [r3, #72]
	bl	furi_thread_get_id
	movs	r1, #1
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_thread_flags_set
.L20:
	ldrb	r5, [r1], #1	@ zero_extendqisi2
	strh	r5, [r0, #2]!	@ movhi
	b	.L19
.L17:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	ag_nfc_scanner_callback, .-ag_nfc_scanner_callback
	.section	.text.ag_nfc_seen,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_nfc_seen, %function
ag_nfc_seen:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r7, r2
	bl	nfc_scanner_alloc
	movs	r3, #0
	strb	r3, [r5, #72]
	mov	r4, r0
	movs	r0, #1
	bl	furi_thread_flags_clear
	ldr	r1, .L29
	mov	r2, r5
	mov	r0, r4
	bl	nfc_scanner_start
	bl	furi_get_tick
	mov	r8, r0
.L28:
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	and	r9, r3, #255
	cbz	r3, .L24
.L26:
	movs	r5, #0
.L23:
	mov	r0, r4
	bl	nfc_scanner_stop
	mov	r0, r4
	bl	nfc_scanner_free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L24:
	bl	furi_get_tick
	sub	r6, r0, r8
	mov	r0, r7
	bl	furi_ms_to_ticks
	cmp	r6, r0
	bcs	.L26
	movs	r2, #100
	mov	r1, r9
	movs	r0, #1
	bl	furi_thread_flags_wait
	subs	r3, r0, #0
	blt	.L28
	lsls	r3, r3, #31
	bpl	.L28
	movs	r5, #1
	b	.L23
.L30:
	.align	2
.L29:
	.word	ag_nfc_scanner_callback
	.size	ag_nfc_seen, .-ag_nfc_seen
	.section	.rodata.ag_freq_text.constprop.0.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"%lu.%02lu\000"
	.section	.text.ag_freq_text.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_freq_text.constprop.0, %function
ag_freq_text.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r2, .L32
	udiv	r3, r0, r2
	mov	r4, r1
	mls	r0, r2, r3, r0
	movs	r1, #16
	movw	r2, #10000
	udiv	r2, r0, r2
	mov	r0, r4
	str	r2, [sp]
	ldr	r2, .L32+4
	bl	snprintf
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L33:
	.align	2
.L32:
	.word	1000000
	.word	.LC5
	.size	ag_freq_text.constprop.0, .-ag_freq_text.constprop.0
	.section	.text.ag_cfg_mark,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_cfg_mark, %function
ag_cfg_mark:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	add	r4, r1, #999424
	mov	r2, r0
	add	r3, r0, r3, lsl #2
	add	r4, r4, #576
.L35:
	cmp	r2, r3
	bne	.L38
	add	r3, r1, #999424
	ldrb	r6, [r0, #68]!	@ zero_extendqisi2
	movs	r2, #0
	add	r3, r3, #576
	b	.L43
.L38:
	ldr	r6, [r2, #4]!
	add	r5, r6, #999424
	add	r5, r5, #576
	cmp	r1, r5
	bcs	.L35
	cmp	r6, r4
	bcs	.L35
	movs	r0, #1
	b	.L47
.L42:
	ldr	r5, [r0, #4]!
	add	r4, r5, #999424
	add	r4, r4, #576
	cmp	r1, r4
	bcs	.L40
	cmp	r5, r3
	bcc	.L45
.L40:
	adds	r2, r2, #1
.L43:
	uxtb	r4, r2
	cmp	r6, r4
	bhi	.L42
	movs	r0, #0
.L41:
	lsls	r0, r0, #1
.L47:
	pop	{r4, r5, r6, pc}
.L45:
	movs	r0, #1
	b	.L41
	.size	ag_cfg_mark, .-ag_cfg_mark
	.section	.rodata.ag_run_subghz.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Listening (external radio)\000"
.LC7:
	.ascii	"Listening...\000"
.LC8:
	.ascii	"cc1101_ext\000"
.LC9:
	.ascii	"cc1101_int\000"
.LC10:
	.ascii	"Radio not available\000"
.LC11:
	.ascii	"Sub-GHz: radio busy\000"
.LC12:
	.ascii	"Possible jamming: many bands loud at once\000"
.LC13:
	.ascii	"Sub-GHz\000"
.LC14:
	.ascii	"Strong signal %s MHz %d dBm\000"
.LC15:
	.ascii	"Sub-GHz: possible jamming!\000"
.LC16:
	.ascii	"Sub-GHz: strong %s %ddBm\000"
.LC17:
	.ascii	"Sub-GHz: some %s %ddBm\000"
.LC18:
	.ascii	"Sub-GHz: quiet, %u bands\000"
.LC19:
	.ascii	"Sweep\000"
	.section	.text.ag_run_subghz,"ax",%progbits
	.align	1
	.global	ag_run_subghz
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_subghz, %function
ag_run_subghz:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	sub	sp, sp, #148
	mov	r5, r0
	str	r1, [sp, #28]
	mov	r7, r2
	str	r3, [sp, #32]
	bl	subghz_devices_init
	ldr	r0, .L102
	bl	subghz_devices_get_by_name
	mov	r4, r0
	cmp	r0, #0
	bne	.L49
.L52:
	ldr	r0, .L102+4
	bl	subghz_devices_get_by_name
	mov	r4, r0
	cmp	r0, #0
	beq	.L50
	movs	r6, #0
.L51:
	mov	r0, r4
	bl	subghz_devices_begin
	mov	r0, r4
	bl	subghz_devices_reset
	movs	r2, #0
	movs	r1, #2
	mov	r0, r4
	bl	subghz_devices_load_preset
	ldr	r0, [r5, #16]
	vldr.32	s16, .L102+8
	vldr.32	s17, .L102+12
	bl	view_get_model
	movs	r2, #24
	strb	r6, [r0, #77]
	movs	r1, #129
	adds	r0, r0, #51
	bl	memset
	ldr	r0, [r5, #16]
	movs	r1, #1
	bl	view_commit_model
	ldr	r3, .L102+16
	ldr	r1, .L102+20
	mov	r0, r5
	cmp	r6, #0
	it	ne
	movne	r1, r3
	bl	ag_status
	bl	furi_get_tick
	mov	r8, #0
	str	r0, [sp, #36]
	mov	r9, r8
	str	r8, [sp, #8]
	mvn	r10, #126
.L55:
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	and	r2, r3, #255
	str	r2, [sp, #16]
	cmp	r3, #0
	beq	.L72
.L76:
	mov	r0, r4
	bl	subghz_devices_idle
	mov	r0, r4
	bl	subghz_devices_sleep
	mov	r0, r4
	bl	subghz_devices_end
	bl	subghz_devices_deinit
	cmp	r7, #0
	bne	.L73
.L48:
	add	sp, sp, #148
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L49:
	bl	subghz_devices_is_connect
	mov	r6, r0
	cmp	r0, #0
	bne	.L51
	b	.L52
.L50:
	ldr	r1, .L102+24
	mov	r0, r5
	bl	ag_status
	cbz	r7, .L53
	ldr	r1, .L102+28
	mov	r0, r7
	bl	strcpy
	ldr	r2, [sp, #32]
	movs	r3, #1
	strb	r3, [r2]
.L53:
	add	sp, sp, #148
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	subghz_devices_deinit
.L83:
	vmov.f32	s0, s16
	b	.L57
.L60:
	cmp	r9, #0
	beq	.L85
	add	r9, r9, #-1
	b	.L61
.L63:
	cmp	r9, #0
	it	eq
	moveq	r8, #0
	b	.L62
.L85:
	mov	r8, r9
	b	.L62
.L68:
	itt	lt
	addlt	r2, r2, #-1
	strblt	r2, [r3]
	b	.L69
.L87:
	movs	r6, #2
	b	.L71
.L72:
	ldr	r3, [sp, #28]
	cbz	r3, .L75
	bl	furi_get_tick
	ldr	r3, [sp, #36]
	subs	r0, r0, r3
	ldr	r3, [sp, #28]
	cmp	r0, r3
	bcs	.L76
.L75:
	add	r3, sp, #52
	str	r3, [sp, #24]
	ldr	r3, .L102+32
	str	r3, [sp, #20]
	ldr	r2, [sp, #24]
	movs	r3, #0
	mov	fp, r3
	str	r3, [sp, #12]
	mvn	r6, #126
.L59:
	str	r3, [sp, #44]
	mvn	r3, #126
	strb	r3, [r2], #1
	ldr	r3, [sp, #20]
	str	r2, [sp, #40]
	ldr	r1, [r3], #4
	str	r3, [sp, #20]
	mov	r0, r4
	bl	subghz_devices_is_frequency_valid
	ldrd	r2, r3, [sp, #40]
	cbz	r0, .L56
	mov	r0, r4
	bl	subghz_devices_idle
	ldr	r3, [sp, #20]
	mov	r0, r4
	ldr	r1, [r3, #-4]
	bl	subghz_devices_set_frequency
	mov	r0, r4
	bl	subghz_devices_set_rx
	movs	r0, #3
	bl	furi_delay_ms
	mov	r0, r4
	bl	subghz_devices_get_rssi
	vcmpe.f32	s0, s16
	vmrs	APSR_nzcv, FPSCR
	ldrd	r2, r3, [sp, #40]
	bmi	.L83
	vcmp.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s0, s17
.L57:
	vcvt.s32.f32	s15, s0
	vstr.32	s15, [sp, #40]	@ int
	ldrsb	r1, [sp, #40]
	strb	r1, [r2, #-1]
	cmp	r1, r6
	ittt	gt
	uxtbgt	r0, r3
	strgt	r0, [sp, #12]
	movgt	r6, r1
	adds	r1, r1, #69
	itt	ge
	addge	fp, fp, #1
	uxtbge	fp, fp
.L56:
	adds	r3, r3, #1
	cmp	r3, #12
	bne	.L59
	mov	r0, r4
	bl	subghz_devices_idle
	cmp	fp, #4
	bls	.L60
	cmn	r6, #54
	blt	.L60
	add	r9, r9, #1
.L61:
	cmp	r9, #25
	bls	.L63
	cmp	r8, #0
	bne	.L64
	ldr	r3, .L102+36
	ldr	r2, .L102+40
	movs	r1, #2
	mov	r0, r5
	bl	ag_alert
.L64:
	movs	r3, #1
	str	r3, [sp, #16]
	mov	r8, r3
.L62:
	ldrd	r3, r2, [sp, #8]
	cmp	r10, r6
	itt	lt
	movlt	r3, r2
	movlt	r10, r6
	cmn	r6, #54
	str	r3, [sp, #8]
	blt	.L66
	ldr	r3, [sp, #28]
	cbnz	r3, .L66
	ldr	r3, .L102+32
	add	r1, sp, #64
	ldr	r0, [r3, r2, lsl #2]
	bl	ag_freq_text.constprop.0
	ldr	r2, .L102+44
	str	r6, [sp]
	mov	r3, r0
	movs	r1, #64
	add	r0, sp, #80
	bl	snprintf
	ldr	r2, .L102+40
	add	r3, sp, #80
	movs	r1, #1
	mov	r0, r5
	bl	ag_alert
.L66:
	ldr	r0, [r5, #16]
	bl	view_get_model
	add	r3, r0, #63
	add	ip, r0, #75
.L70:
	ldr	r2, [sp, #24]
	ldrsb	r1, [r2], #1
	strb	r1, [r3, #-12]
	str	r2, [sp, #24]
	ldrb	r2, [r5, #49]	@ zero_extendqisi2
	cbz	r2, .L67
	strb	r1, [r3]
.L67:
	ldrsb	r2, [r3]
	cmp	r1, r2
	ble	.L68
	strb	r1, [r3]
.L69:
	adds	r3, r3, #1
	cmp	r3, ip
	bne	.L70
	ldr	r3, [sp, #12]
	strb	r3, [r0, #76]
	cmp	r9, #25
	ldr	r3, [sp, #16]
	strb	r6, [r0, #75]
	strb	r3, [r0, #78]
	bhi	.L87
	cmn	r6, #54
	bge	.L87
	cmn	r6, #69
	ite	lt
	movlt	r6, #0
	movge	r6, #1
.L71:
	strb	r6, [r0, #8]
	ldr	r0, [r5, #16]
	movs	r1, #1
	bl	view_commit_model
	movs	r3, #0
	strb	r3, [r5, #49]
	movs	r0, #15
	bl	furi_delay_ms
	b	.L55
.L73:
	cmp	r8, #0
	beq	.L77
	ldr	r1, .L102+48
	mov	r0, r7
	bl	strcpy
.L78:
	movs	r3, #2
	b	.L81
.L77:
	cmn	r10, #54
	blt	.L79
	ldr	r2, [sp, #8]
	ldr	r3, .L102+32
	add	r1, sp, #64
	ldr	r0, [r3, r2, lsl #2]
	bl	ag_freq_text.constprop.0
	ldr	r2, .L102+52
	str	r10, [sp]
	mov	r3, r0
	movs	r1, #42
	mov	r0, r7
	bl	snprintf
	b	.L78
.L103:
	.align	2
.L102:
	.word	.LC8
	.word	.LC9
	.word	-1023541248
	.word	0
	.word	.LC6
	.word	.LC7
	.word	.LC10
	.word	.LC11
	.word	ag_sub_freqs
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
.L79:
	cmn	r10, #69
	blt	.L80
	ldr	r3, .L104
	ldr	r2, [sp, #8]
	add	r1, sp, #64
	ldr	r0, [r3, r2, lsl #2]
	bl	ag_freq_text.constprop.0
	ldr	r2, .L104+4
	str	r10, [sp]
	mov	r3, r0
	movs	r1, #42
	mov	r0, r7
	bl	snprintf
	movs	r3, #1
.L81:
	ldr	r2, [sp, #32]
	ldr	r1, .L104+8
	strb	r3, [r2]
	mov	r0, r5
	mov	r2, r7
	bl	ag_log
	b	.L48
.L80:
	movs	r3, #12
	ldr	r2, .L104+12
	movs	r1, #42
	mov	r0, r7
	bl	snprintf
	ldr	r3, [sp, #32]
	strb	r8, [r3]
	b	.L48
.L105:
	.align	2
.L104:
	.word	ag_sub_freqs
	.word	.LC17
	.word	.LC19
	.word	.LC18
	.size	ag_run_subghz, .-ag_run_subghz
	.section	.rodata.ag_run_nfc_field.str1.1,"aMS",%progbits,1
.LC20:
	.ascii	"NFC is busy\000"
.LC21:
	.ascii	"NFC reader: NFC busy\000"
.LC22:
	.ascii	"Listening for NFC readers\000"
.LC23:
	.ascii	"13.56 MHz reader field detected\000"
.LC24:
	.ascii	"NFC\000"
.LC25:
	.ascii	"NFC reader: FIELD seen x%lu\000"
.LC26:
	.ascii	"NFC readers: none heard\000"
	.section	.text.ag_run_nfc_field,"ax",%progbits
	.align	1
	.global	ag_run_nfc_field
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_nfc_field, %function
ag_run_nfc_field:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	mov	r9, r1
	mov	r6, r2
	mov	r8, r3
	bl	furi_hal_nfc_acquire
	mov	r5, r0
	cbz	r0, .L107
	ldr	r1, .L125
	mov	r0, r4
	bl	ag_status
	cbz	r6, .L106
	ldr	r1, .L125+4
	mov	r0, r6
	bl	strcpy
.L124:
	movs	r3, #1
	strb	r3, [r8]
	b	.L106
.L107:
	bl	furi_hal_nfc_low_power_mode_stop
	bl	furi_hal_nfc_field_detect_start
	ldr	r1, .L125+8
	mov	r0, r4
	bl	ag_status
	bl	furi_get_tick
	mov	r10, r5
	str	r0, [sp, #4]
	mov	fp, #1
.L110:
	ldrb	r2, [r4, #48]	@ zero_extendqisi2
	cbz	r2, .L114
.L118:
	bl	furi_hal_nfc_field_detect_stop
	bl	furi_hal_nfc_low_power_mode_start
	bl	furi_hal_nfc_release
	cmp	r6, #0
	bne	.L115
.L106:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L111:
	cmp	r10, #0
	beq	.L113
.L123:
	ldr	r0, [r4, #16]
	bl	view_get_model
	movs	r3, #2
	strb	fp, [r0, #79]
	str	r5, [r0, #84]
	b	.L112
.L113:
	ldr	r3, .L125+12
	ldr	r2, .L125+16
	movs	r1, #1
	mov	r0, r4
	adds	r5, r5, #1
	bl	ag_alert
	b	.L123
.L114:
	cmp	r9, #0
	beq	.L117
	bl	furi_get_tick
	ldr	r3, [sp, #4]
	subs	r0, r0, r3
	cmp	r0, r9
	bcs	.L118
.L117:
	bl	furi_hal_nfc_field_is_present
	mov	r7, r0
	cmp	r0, #0
	bne	.L111
	ldr	r0, [r4, #16]
	bl	view_get_model
	mov	r3, r7
	strb	r7, [r0, #79]
	str	r5, [r0, #84]
.L112:
	strb	r3, [r0, #8]
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
	movs	r0, #60
	bl	furi_delay_ms
	mov	r10, r7
	b	.L110
.L115:
	cbz	r5, .L119
	ldr	r2, .L125+20
	mov	r3, r5
	movs	r1, #42
	mov	r0, r6
	bl	snprintf
	b	.L124
.L119:
	ldr	r1, .L125+24
	mov	r0, r6
	bl	strcpy
	strb	r5, [r8]
	b	.L106
.L126:
	.align	2
.L125:
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.size	ag_run_nfc_field, .-ag_run_nfc_field
	.section	.rodata.ag_run_rfid_field.str1.1,"aMS",%progbits,1
.LC27:
	.ascii	"Listening for 125 kHz readers\000"
.LC28:
	.ascii	"125 kHz reader field %lu Hz\000"
.LC29:
	.ascii	"RFID\000"
.LC30:
	.ascii	"125kHz: FIELD %lu.%luk\000"
.LC31:
	.ascii	"125kHz readers: none\000"
	.section	.text.ag_run_rfid_field,"ax",%progbits
	.align	1
	.global	ag_run_rfid_field
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_rfid_field, %function
ag_run_rfid_field:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #76
	mov	r8, r2
	mov	r9, r3
	mov	r10, r1
	bl	furi_hal_rfid_field_detect_start
	ldr	r1, .L142
	mov	r0, r4
	bl	ag_status
	bl	furi_get_tick
	mov	fp, #0
	str	r0, [sp, #12]
	mov	r5, fp
	mov	r7, fp
.L128:
	ldrb	r2, [r4, #48]	@ zero_extendqisi2
	cbz	r2, .L133
.L137:
	bl	furi_hal_rfid_field_detect_stop
	cmp	r8, #0
	bne	.L134
.L127:
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L129:
	ldr	r5, [sp, #20]
	cmp	fp, #0
	bne	.L131
	ldr	r2, .L142+4
	mov	r3, r5
	movs	r1, #48
	add	r0, sp, #24
	bl	snprintf
	ldr	r2, .L142+8
	add	r3, sp, #24
	movs	r1, #1
	mov	r0, r4
	adds	r7, r7, #1
	bl	ag_alert
.L131:
	ldr	r0, [r4, #16]
	bl	view_get_model
	movs	r3, #1
	strb	r3, [r0, #79]
	ldr	r3, [sp, #20]
	strd	r3, r7, [r0, #80]
	movs	r3, #2
	b	.L130
.L133:
	cmp	r10, #0
	beq	.L136
	bl	furi_get_tick
	ldr	r3, [sp, #12]
	subs	r0, r0, r3
	cmp	r0, r10
	bcs	.L137
.L136:
	movs	r3, #0
	add	r0, sp, #20
	str	r3, [sp, #20]
	bl	furi_hal_rfid_field_is_present
	mov	r6, r0
	cmp	r0, #0
	bne	.L129
	ldr	r0, [r4, #16]
	bl	view_get_model
	strd	r6, r7, [r0, #80]
	strb	r6, [r0, #79]
	mov	r3, r6
.L130:
	strb	r3, [r0, #8]
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
	movs	r0, #100
	bl	furi_delay_ms
	mov	fp, r6
	b	.L128
.L134:
	cbz	r7, .L138
	mov	r2, #1000
	movs	r1, #42
	udiv	r3, r5, r2
	mov	r0, r8
	mls	r5, r2, r3, r5
	movs	r2, #100
	udiv	r5, r5, r2
	ldr	r2, .L142+12
	str	r5, [sp]
	bl	snprintf
	movs	r3, #1
	strb	r3, [r9]
	b	.L127
.L138:
	ldr	r1, .L142+16
	mov	r0, r8
	bl	strcpy
	strb	r7, [r9]
	b	.L127
.L143:
	.align	2
.L142:
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.size	ag_run_rfid_field, .-ag_run_rfid_field
	.section	.rodata.ag_run_ir.str1.1,"aMS",%progbits,1
.LC32:
	.ascii	"Watching for IR signals\000"
.LC33:
	.ascii	"IR\000"
.LC34:
	.ascii	"IR: %lu signal(s) seen\000"
.LC35:
	.ascii	"Infrared: no remotes\000"
	.section	.text.ag_run_ir,"ax",%progbits
	.align	1
	.global	ag_run_ir
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_ir, %function
ag_run_ir:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #52
	mov	r10, r1
	movs	r0, #4
	movs	r1, #42
	mov	r7, r2
	mov	r9, r3
	bl	furi_message_queue_alloc
	mov	r8, r0
	bl	infrared_worker_alloc
	movs	r1, #1
	mov	r5, r0
	bl	infrared_worker_rx_enable_signal_decoding
	ldr	r3, .L156
	ldrb	r1, [r3]	@ zero_extendqisi2
	subs	r1, r1, #2
	it	ne
	movne	r1, #1
	mov	r0, r5
	bl	infrared_worker_rx_enable_blink_on_receiving
	mov	r2, r8
	ldr	r1, .L156+4
	mov	r0, r5
	bl	infrared_worker_rx_set_received_signal_callback
	mov	r0, r5
	bl	infrared_worker_rx_start
	ldr	r1, .L156+8
	mov	r0, r4
	bl	ag_status
	bl	furi_get_tick
	movs	r6, #0
	mov	fp, r0
.L145:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbz	r3, .L147
.L151:
	mov	r0, r5
	bl	infrared_worker_rx_stop
	mov	r0, r5
	bl	infrared_worker_free
	mov	r0, r8
	bl	furi_message_queue_free
	cbnz	r7, .L148
.L144:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L147:
	cmp	r10, #0
	beq	.L150
	bl	furi_get_tick
	sub	r0, r0, fp
	cmp	r0, r10
	bcs	.L151
.L150:
	movs	r0, #50
	bl	furi_ms_to_ticks
	add	r1, sp, #4
	mov	r2, r0
	mov	r0, r8
	bl	furi_message_queue_get
	cmp	r0, #0
	bne	.L145
	add	r1, sp, #4
	mov	r0, r4
	bl	ag_push_line
	ldr	r2, .L156+12
	add	r3, sp, #4
	movs	r1, #1
	mov	r0, r4
	bl	ag_alert
	ldr	r0, [r4, #16]
	bl	view_get_model
	movs	r1, #1
	adds	r6, r6, #1
	strb	r1, [r0, #8]
	str	r6, [r0, #84]
	ldr	r0, [r4, #16]
	bl	view_commit_model
	b	.L145
.L148:
	cbz	r6, .L152
	mov	r3, r6
	ldr	r2, .L156+16
	movs	r1, #42
	mov	r0, r7
	bl	snprintf
	movs	r3, #1
	strb	r3, [r9]
	b	.L144
.L152:
	ldr	r1, .L156+20
	mov	r0, r7
	bl	strcpy
	strb	r6, [r9]
	b	.L144
.L157:
	.align	2
.L156:
	.word	ag_alerts_mode
	.word	ag_ir_callback
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.size	ag_run_ir, .-ag_run_ir
	.section	.rodata.ag_run_nfc_card.str1.1,"aMS",%progbits,1
.LC36:
	.ascii	", \000"
.LC37:
	.ascii	"Hold your card to the back\000"
.LC38:
	.ascii	"Hold your next card\000"
.LC39:
	.ascii	"%s%s\000"
.LC40:
	.ascii	"Card done. Remove it\000"
.LC41:
	.ascii	"Card detected\000"
.LC42:
	.ascii	"NFC card\000"
	.section	.text.ag_run_nfc_card,"ax",%progbits
	.align	1
	.global	ag_run_nfc_card
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_nfc_card, %function
ag_run_nfc_card:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #108
	mov	r4, r0
	bl	nfc_alloc
	movs	r1, #0
	mov	r7, r0
	movs	r2, #38
	add	r0, sp, #20
	str	r1, [sp, #16]
	bl	memset
	ldr	r10, .L189+28
.L159:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r6, r3, #255
	cmp	r3, #0
	bne	.L174
	mov	r0, r7
	bl	nfc_scanner_alloc
	ldr	r1, .L189
	strb	r6, [r4, #72]
	mov	r2, r4
	mov	r5, r0
	bl	nfc_scanner_start
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	cbnz	r3, .L160
	ldr	r1, .L189+4
	mov	r0, r4
	bl	ag_status
.L160:
	bl	furi_get_tick
	mov	r8, r0
.L164:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r1, r3, #255
	cbz	r3, .L166
.L163:
	mov	r0, r5
	bl	nfc_scanner_stop
	mov	r0, r5
	bl	nfc_scanner_free
	cbz	r6, .L174
	movs	r5, #0
	ldr	fp, .L189+32
	strb	r5, [sp, #60]
	add	r9, r4, #72
	mov	r6, r5
.L168:
	ldrb	r3, [r4, #72]	@ zero_extendqisi2
	cmp	r3, r5
	bls	.L170
	cmp	r6, #40
	bls	.L171
.L170:
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L172
.L188:
	ldr	r1, .L189+8
	mov	r0, r4
	bl	ag_status
	mov	r1, #300
	mov	r0, r4
	bl	ag_wait
	cmp	r0, #0
	bne	.L159
.L174:
	mov	r0, r7
	bl	nfc_free
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L166:
	movs	r2, #100
	movs	r0, #1
	bl	furi_thread_flags_wait
	cmp	r0, #0
	blt	.L162
	lsls	r3, r0, #31
	bmi	.L176
.L162:
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L164
	bl	furi_get_tick
	sub	r9, r0, r8
	movw	r0, #1500
	bl	furi_ms_to_ticks
	cmp	r9, r0
	bls	.L164
	movs	r3, #0
	ldr	r1, .L189+12
	strb	r3, [sp, #16]
	mov	r0, r4
	bl	ag_status
	b	.L164
.L176:
	movs	r6, #1
	b	.L163
.L171:
	add	r3, sp, #60
	rsb	r1, r6, #42
	add	r8, r3, r6
	ldrb	r0, [r9, #2]!	@ zero_extendqisi2
	str	r1, [sp, #12]
	cmp	r5, #0
	ite	ne
	movne	r3, r10
	moveq	r3, fp
	str	r3, [sp, #8]
	bl	nfc_device_get_protocol_name
	ldr	r3, [sp, #8]
	str	r0, [sp]
	ldr	r2, .L189+16
	ldr	r1, [sp, #12]
	mov	r0, r8
	bl	snprintf
	adds	r5, r5, #1
	add	r6, r6, r0
	b	.L168
.L172:
	movs	r2, #42
	add	r1, sp, #60
	add	r0, sp, #16
	bl	strlcpy
	add	r1, sp, #60
	mov	r0, r4
	bl	ag_push_line
	ldr	r3, .L189+20
	ldr	r2, .L189+24
	movs	r1, #1
	mov	r0, r4
	bl	ag_alert
	ldr	r0, [r4, #16]
	bl	view_get_model
	ldr	r3, [r0, #84]
	movs	r1, #1
	adds	r3, r3, #1
	strb	r1, [r0, #8]
	str	r3, [r0, #84]
	ldr	r0, [r4, #16]
	bl	view_commit_model
	b	.L188
.L190:
	.align	2
.L189:
	.word	ag_nfc_scanner_callback
	.word	.LC37
	.word	.LC40
	.word	.LC38
	.word	.LC39
	.word	.LC41
	.word	.LC42
	.word	.LC36
	.word	.LC2
	.size	ag_run_nfc_card, .-ag_run_nfc_card
	.section	.rodata.ag_run_gpio.str1.1,"aMS",%progbits,1
.LC43:
	.ascii	"OK: 5V on/off  Back: exit\000"
	.section	.text.ag_run_gpio,"ax",%progbits
	.align	1
	.global	ag_run_gpio
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_gpio, %function
ag_run_gpio:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	bl	furi_hal_power_is_otg_enabled
	ldr	r6, .L212
	mov	r5, r0
	mov	r8, r6
	movs	r7, #0
.L192:
	movs	r3, #0
	ldr	r0, [r8], #4
	movs	r2, #2
	mov	r1, r3
	adds	r7, r7, #1
	bl	furi_hal_gpio_init
	cmp	r7, #8
	bne	.L192
	ldr	r1, .L212+4
	mov	r0, r4
	bl	ag_status
	mov	r8, #1
.L193:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r2, r3, #255
	cbz	r3, .L198
	movs	r4, #0
.L199:
	ldr	r0, [r6], #4
	movs	r1, #5
	adds	r4, r4, #1
	bl	furi_hal_gpio_init_simple
	cmp	r4, #8
	bne	.L199
	bl	furi_hal_power_is_otg_enabled
	cmp	r0, #0
	bne	.L200
	cmp	r5, #0
	beq	.L191
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	furi_hal_power_enable_otg
.L198:
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cbz	r3, .L194
	strb	r2, [r4, #49]
	bl	furi_hal_power_is_otg_enabled
	cbz	r0, .L195
	bl	furi_hal_power_disable_otg
.L194:
	movs	r3, #0
	mov	r1, r6
	mov	r9, r3
.L197:
	ldr	r0, [r1], #4
	ldr	r2, [r0]
	ldrh	r0, [r0, #4]
	ldr	r2, [r2, #16]
	tst	r0, r2
	itt	ne
	lslne	r2, r8, r3
	orrne	r2, r9, r2
	add	r3, r3, #1
	it	ne
	uxtbne	r9, r2
	cmp	r3, #8
	bne	.L197
	bl	furi_hal_power_is_otg_enabled
	mov	r7, r0
	ldr	r0, [r4, #16]
	bl	view_get_model
	strb	r9, [r0, #302]
	strb	r7, [r0, #303]
	movs	r1, #1
	ldr	r0, [r4, #16]
	bl	view_commit_model
	movs	r0, #100
	bl	furi_delay_ms
	b	.L193
.L195:
	bl	furi_hal_power_enable_otg
	b	.L194
.L200:
	cbnz	r5, .L191
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	furi_hal_power_disable_otg
.L191:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L213:
	.align	2
.L212:
	.word	ag_pins
	.word	.LC43
	.size	ag_run_gpio, .-ag_run_gpio
	.section	.text.ag_sweep_frequency_valid,"ax",%progbits
	.align	1
	.global	ag_sweep_frequency_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_sweep_frequency_valid, %function
ag_sweep_frequency_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L220
	cmp	r0, r3
	bls	.L218
	ldr	r3, .L220+4
	cmp	r0, r3
	bls	.L219
	ldr	r3, .L220+8
	cmp	r0, r3
	bls	.L218
	ldr	r3, .L220+12
	cmp	r0, r3
	bls	.L219
	add	r3, r3, #-1241513984
	sub	r3, r3, #1482752
	sub	r3, r3, #3264
	add	r3, r3, r0
	ldr	r0, .L220+16
	cmp	r3, r0
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L218:
	movs	r0, #0
	bx	lr
.L219:
	movs	r0, #1
	bx	lr
.L221:
	.align	2
.L220:
	.word	299999999
	.word	348000000
	.word	386999999
	.word	464000000
	.word	149000000
	.size	ag_sweep_frequency_valid, .-ag_sweep_frequency_valid
	.section	.rodata.ag_band_kind.str1.1,"aMS",%progbits,1
.LC44:
	.ascii	"phone sends\000"
.LC45:
	.ascii	"868 device\000"
.LC46:
	.ascii	"radio tower\000"
.LC47:
	.ascii	"govt radio\000"
.LC48:
	.ascii	"433 device\000"
.LC49:
	.ascii	"meter/LoRa\000"
.LC50:
	.ascii	"PMR radio\000"
.LC51:
	.ascii	"2-way radio\000"
.LC52:
	.ascii	"ham radio\000"
.LC53:
	.ascii	"TETRA radio\000"
.LC54:
	.ascii	"remote band\000"
.LC55:
	.ascii	"cell tower\000"
	.section	.text.ag_band_kind,"ax",%progbits
	.align	1
	.global	ag_band_kind
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_band_kind, %function
ag_band_kind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L247
	udiv	r0, r0, r3
	ldr	r3, .L247+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L223
	sub	r2, r0, #7904
	subs	r2, r2, #6
	cmp	r2, #300
	bls	.L246
	sub	r2, r0, #8320
	cmp	r2, #300
	bls	.L237
	sub	r2, r0, #8576
	subs	r2, r2, #54
	cmp	r2, #70
	bls	.L228
	sub	r2, r0, #8704
	subs	r2, r2, #56
	cmp	r2, #390
	bls	.L237
	sub	r2, r0, #4320
	subs	r2, r2, #10
	cmp	r2, #18
	bls	.L239
	sub	r2, r0, #4448
	subs	r2, r2, #12
	cmp	r2, #2
	bls	.L231
	subw	r2, r0, #3800
	cmp	r2, #200
	bls	.L232
	sub	r2, r0, #4288
	ldr	r4, .L247+8
	ldr	r0, .L247+12
	subs	r2, r2, #12
	movs	r3, #0
	cmp	r2, #99
	it	ls
	movls	r0, r4
.L224:
	cbz	r1, .L222
	strb	r3, [r1]
.L222:
	pop	{r4, pc}
.L223:
	sub	r3, r0, #8640
	subs	r3, r3, #50
	cmp	r3, #250
	bls	.L234
	sub	r3, r0, #8448
	subs	r3, r3, #62
	cmp	r3, #179
	bls	.L235
	subw	r3, r0, #4060
	cmp	r3, #139
	bls	.L236
	sub	r3, r0, #7776
	subs	r3, r3, #14
	cmp	r3, #700
	bcc	.L237
	sub	r3, r0, #8960
	subs	r3, r3, #60
	cmp	r3, #260
	bls	.L238
	sub	r3, r0, #4320
	subs	r3, r3, #10
	cmp	r3, #18
	bls	.L239
	sub	r3, r0, #4480
	subs	r3, r3, #20
	cmp	r3, #200
	bls	.L240
	sub	r3, r0, #4192
	subs	r3, r3, #8
	cmp	r3, #300
	bcc	.L241
	subw	r2, r0, #3000
	ldr	r4, .L247+16
	ldr	r0, .L247+12
	movs	r3, #0
	cmp	r2, #480
	it	ls
	movls	r0, r4
	b	.L224
.L228:
	ldr	r0, .L247+20
	movs	r3, #0
	b	.L224
.L231:
	ldr	r0, .L247+24
	movs	r3, #0
	b	.L224
.L232:
	ldr	r0, .L247+28
	b	.L224
.L234:
	movs	r3, #1
.L246:
	ldr	r0, .L247+32
	b	.L224
.L235:
	ldr	r0, .L247+36
	movs	r3, #1
	b	.L224
.L236:
	ldr	r0, .L247+40
	movs	r3, #1
	b	.L224
.L237:
	ldr	r0, .L247+44
	movs	r3, #0
	b	.L224
.L238:
	ldr	r0, .L247+48
	movs	r3, #0
	b	.L224
.L239:
	ldr	r0, .L247+52
	movs	r3, #0
	b	.L224
.L240:
	ldr	r0, .L247+56
	movs	r3, #0
	b	.L224
.L241:
	ldr	r0, .L247+8
	movs	r3, #0
	b	.L224
.L248:
	.align	2
.L247:
	.word	100000
	.word	ag_region
	.word	.LC52
	.word	.LC2
	.word	.LC54
	.word	.LC45
	.word	.LC50
	.word	.LC53
	.word	.LC55
	.word	.LC46
	.word	.LC47
	.word	.LC44
	.word	.LC49
	.word	.LC48
	.word	.LC51
	.size	ag_band_kind, .-ag_band_kind
	.section	.rodata.ag_bug_core.str1.1,"aMS",%progbits,1
.LC56:
	.ascii	"right here\000"
.LC57:
	.ascii	"nearby\000"
.LC58:
	.ascii	"close\000"
.LC59:
	.ascii	"far\000"
.LC60:
	.ascii	" \000"
.LC61:
	.ascii	" yours\000"
.LC62:
	.ascii	" usual\000"
.LC63:
	.ascii	"OK=find the strongest\000"
.LC64:
	.ascii	"Quiet so far. Keep going\000"
.LC65:
	.ascii	"Not enough memory\000"
.LC66:
	.ascii	"/data/alerts.txt\000"
.LC67:
	.ascii	"alert_dbm=\000"
.LC68:
	.ascii	"known=\000"
.LC69:
	.ascii	"base=\000"
.LC70:
	.ascii	"Sweeping 300-928 MHz...\000"
.LC71:
	.ascii	"Learning the room...\000"
.LC72:
	.ascii	"Started. Learning the room for about a minute\000"
.LC73:
	.ascii	"Sentry\000"
.LC74:
	.ascii	"Walk around. OK=sweep\000"
.LC75:
	.ascii	"Walk around. OK=back\000"
.LC76:
	.ascii	"Nothing to locate yet\000"
.LC77:
	.ascii	"Learned the room. Watching for anything new\000"
.LC78:
	.ascii	"New always-on signal %s MHz %d dBm (%s)%s%s after %"
	.ascii	"lu min\000"
.LC81:
	.ascii	"Always-on signal %s MHz %d dBm (%s)%s%s\000"
.LC82:
	.ascii	"Bug Sweep\000"
.LC83:
	.ascii	"Learning the room %u/%u\000"
.LC84:
	.ascii	"Watching %lu min. New: %u\000"
.LC85:
	.ascii	"Stopped. %u new signal(s) found\000"
.LC79:
	.ascii	"\201\201\201\000"
	.section	.text.ag_bug_core,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_bug_core, %function
ag_bug_core:
	@ args = 0, pretend = 0, frame = 384
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	sub	sp, sp, #412
	mov	fp, r0
	str	r1, [sp, #32]
	bl	subghz_devices_init
	ldr	r0, .L452
	bl	subghz_devices_get_by_name
	mov	r9, r0
	cbnz	r0, .L250
.L253:
	ldr	r0, .L452+4
	bl	subghz_devices_get_by_name
	mov	r9, r0
	cbz	r0, .L251
	movs	r4, #0
.L252:
	bl	ag_bug_count
	str	r0, [sp, #24]
	bl	malloc
	str	r0, [sp, #40]
	ldr	r0, [sp, #24]
	bl	malloc
	ldr	r3, [sp, #40]
	str	r0, [sp, #44]
	cbz	r3, .L451
	cbnz	r0, .L255
.L451:
	ldr	r0, [sp, #40]
	bl	free
	ldr	r0, [sp, #44]
	bl	free
	ldr	r1, .L452+8
	b	.L450
.L250:
	bl	subghz_devices_is_connect
	mov	r4, r0
	cmp	r0, #0
	bne	.L252
	b	.L253
.L251:
	ldr	r1, .L452+12
.L450:
	mov	r0, fp
	bl	ag_status
	add	sp, sp, #412
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	subghz_devices_deinit
.L255:
	ldr	r2, [sp, #24]
	ldr	r0, [sp, #40]
	mvn	r1, #126
	bl	memset
	ldr	r2, [sp, #24]
	ldr	r0, [sp, #44]
	movs	r1, #0
	bl	memset
	ldr	r3, [sp, #32]
	cmp	r3, #0
	beq	.L363
	ldr	r0, [sp, #24]
	bl	malloc
	str	r0, [sp, #48]
	ldr	r0, [sp, #24]
	bl	malloc
	ldr	r3, [sp, #48]
	str	r0, [sp, #28]
	cbz	r3, .L257
	cbnz	r0, .L258
.L257:
	ldr	r0, [sp, #48]
	bl	free
	ldr	r0, [sp, #28]
	bl	free
	b	.L451
.L258:
	ldr	r2, [sp, #24]
	ldr	r0, [sp, #48]
	movs	r1, #0
	bl	memset
	ldr	r2, [sp, #24]
	ldr	r0, [sp, #28]
	movs	r1, #0
	bl	memset
.L256:
	mov	r0, r9
	bl	subghz_devices_begin
	mov	r0, r9
	bl	subghz_devices_reset
	movs	r2, #0
	movs	r1, #2
	mov	r0, r9
	bl	subghz_devices_load_preset
	ldr	r0, [fp, #16]
	bl	view_get_model
	ldr	r3, [sp, #24]
	strh	r3, [r0, #480]	@ movhi
	movw	r3, #33153
	strb	r4, [r0, #77]
	strh	r3, [r0, #508]	@ movhi
	movs	r4, #0
	ldr	r3, [sp, #32]
	strb	r3, [r0, #514]
	movs	r1, #1
	strh	r4, [r0, #516]	@ movhi
	ldr	r0, [fp, #16]
	bl	view_commit_model
	movs	r3, #191
	ldr	r0, [fp, #36]
	strh	r3, [sp, #240]	@ movhi
	strb	r4, [sp, #308]
	bl	storage_file_alloc
	mov	r6, r0
	mov	r0, #1024
	bl	malloc
	mov	r5, r0
	cmp	r0, #0
	bne	.L259
.L262:
	mov	r0, r6
	bl	storage_file_close
	mov	r0, r6
	bl	storage_file_free
	mov	r0, r5
	bl	free
	ldr	r0, [fp, #16]
	bl	view_get_model
	ldrb	r3, [sp, #240]	@ zero_extendqisi2
	strb	r3, [r0, #510]
	ldr	r0, [fp, #16]
	movs	r1, #0
	bl	view_commit_model
	ldr	r3, [sp, #32]
	cmp	r3, #0
	bne	.L260
	ldr	r1, .L452+16
	mov	r0, fp
	bl	ag_status
.L271:
	ldr	r2, [fp, #56]
	str	r2, [sp, #52]
	movs	r3, #0
	strd	r3, r3, [sp, #136]
	str	r3, [sp, #144]
	cmp	r2, #0
	beq	.L364
	str	r3, [fp, #56]
	ldr	r0, [fp, #16]
	bl	view_get_model
	ldr	r3, [sp, #52]
	str	r3, [r0, #504]
	movs	r3, #129
	movs	r4, #1
	strb	r3, [r0, #509]
	strb	r4, [r0, #502]
	mov	r1, r4
	ldr	r0, [fp, #16]
	bl	view_commit_model
	ldr	r1, .L452+20
	mov	r0, fp
	bl	ag_status
.L272:
	movs	r3, #0
	mov	r10, #0
	str	r3, [sp, #60]
	sub	r3, r3, #508
	vldr.32	s16, .L452+24
	str	r3, [sp, #56]
	str	r10, [sp, #76]
	str	r10, [sp, #36]
	b	.L360
.L363:
	ldr	r3, [sp, #32]
	str	r3, [sp, #28]
	str	r3, [sp, #48]
	b	.L256
.L259:
	movs	r3, #1
	ldr	r1, .L452+28
	mov	r2, r3
	mov	r0, r6
	bl	storage_file_open
	cmp	r0, #0
	beq	.L262
	movw	r2, #1023
	mov	r1, r5
	mov	r0, r6
	bl	storage_file_read
	uxth	r0, r0
	ldr	r7, .L452+32
	strb	r4, [r5, r0]
	ldr	r8, .L452+56
	mov	r10, r5
.L263:
	ldrb	r3, [r10]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L262
	movs	r1, #10
	mov	r0, r10
	bl	strchr
	mov	r4, r0
	cbz	r0, .L264
	movs	r3, #0
	strb	r3, [r4], #1
.L264:
	movs	r2, #10
	mov	r1, r7
	mov	r0, r10
	bl	strncmp
	cbnz	r0, .L265
	add	r0, r10, #10
	bl	atoi
	add	r3, r0, #100
	cmp	r3, #70
	bhi	.L267
	strb	r0, [sp, #240]
.L267:
	cmp	r4, #0
	beq	.L262
	mov	r10, r4
	b	.L263
.L265:
	mov	r1, r8
	movs	r2, #6
	mov	r0, r10
	bl	strncmp
	mov	r1, r0
	cbnz	r0, .L268
	ldrb	r3, [sp, #241]	@ zero_extendqisi2
	cmp	r3, #15
	bhi	.L268
	movs	r2, #10
	add	r0, r10, #6
	bl	strtoul
	cmp	r0, #0
	beq	.L267
	ldrb	r3, [sp, #241]	@ zero_extendqisi2
	adds	r2, r3, #1
	strb	r2, [sp, #241]
	add	r2, sp, #408
	add	r3, r2, r3, lsl #2
	str	r0, [r3, #-164]
	b	.L267
.L268:
	ldr	r1, .L452+36
	movs	r2, #5
	mov	r0, r10
	bl	strncmp
	mov	r1, r0
	cmp	r0, #0
	bne	.L267
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	cmp	r3, #23
	bhi	.L267
	movs	r2, #10
	add	r0, r10, #5
	bl	strtoul
	cmp	r0, #0
	beq	.L267
	ldrb	r3, [sp, #308]	@ zero_extendqisi2
	adds	r2, r3, #1
	strb	r2, [sp, #308]
	add	r2, sp, #408
	add	r3, r2, r3, lsl #2
	str	r0, [r3, #-96]
	b	.L267
.L260:
	mov	r0, fp
	ldr	r1, .L452+40
	bl	ag_status
	ldr	r2, .L452+44
	ldr	r1, .L452+48
	mov	r0, fp
	bl	ag_log
	b	.L271
.L361:
	ldrb	r3, [fp, #49]	@ zero_extendqisi2
	and	r6, r3, #255
	cmp	r3, #0
	beq	.L273
	strb	r2, [fp, #49]
	cbz	r4, .L274
	ldr	r1, .L452+16
.L446:
	mov	r0, fp
	bl	ag_status
	movs	r4, #0
	b	.L278
.L274:
	ldr	r0, [fp, #16]
	bl	view_get_model
	ldrb	r3, [r0, #482]	@ zero_extendqisi2
	cbnz	r3, .L276
	ldr	r0, [fp, #16]
	mov	r1, r4
	bl	view_commit_model
.L277:
	ldr	r1, .L452+52
	b	.L446
.L453:
	.align	2
.L452:
	.word	.LC8
	.word	.LC9
	.word	.LC65
	.word	.LC10
	.word	.LC70
	.word	.LC74
	.word	-1023541248
	.word	.LC66
	.word	.LC67
	.word	.LC69
	.word	.LC71
	.word	.LC72
	.word	.LC73
	.word	.LC76
	.word	.LC68
.L276:
	ldr	r5, [r0, #484]
	ldr	r0, [fp, #16]
	mov	r1, r4
	bl	view_commit_model
	cmp	r5, #0
	beq	.L277
	ldr	r0, [fp, #16]
	bl	view_get_model
	movs	r3, #129
	strb	r3, [r0, #509]
	mov	r1, r4
	ldr	r0, [fp, #16]
	bl	view_commit_model
	ldr	r1, .L454
	mov	r0, fp
	bl	ag_status
	ldr	r3, .L454+4
	str	r5, [sp, #52]
	mov	r4, r6
	str	r3, [sp, #56]
.L278:
	ldr	r0, [fp, #16]
	bl	view_get_model
	ldr	r3, [sp, #52]
	strb	r4, [r0, #502]
	str	r3, [r0, #504]
	movs	r1, #1
	ldr	r0, [fp, #16]
	bl	view_commit_model
.L273:
	cmp	r4, #0
	beq	.L365
	mov	r0, r9
	bl	subghz_devices_idle
	ldr	r1, [sp, #52]
	mov	r0, r9
	bl	subghz_devices_set_frequency
	mov	r0, r9
	bl	subghz_devices_set_rx
	movs	r0, #20
	bl	furi_delay_ms
	mov	r0, r9
	bl	subghz_devices_get_rssi
	vcmpe.f32	s0, s16
	vmrs	APSR_nzcv, FPSCR
	bmi	.L366
	vcmpe.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	bgt	.L367
.L280:
	ldr	r3, [sp, #56]
	ldr	r0, [fp, #16]
	vcvt.s32.f32	s0, s0
	adds	r3, r3, r3, lsl #1
	vmov	r2, s0	@ int
	it	mi
	addmi	r3, r3, #3
	add	r3, r2, r3, asr #2
	sxth	r3, r3
	cmp	r3, #0
	mov	r6, r3
	str	r3, [sp, #56]
	it	lt
	addlt	r6, r3, #3
	bl	view_get_model
	ldrsb	r2, [r0, #509]
	sbfx	r6, r6, #2, #8
	cmp	r2, r6
	it	lt
	strblt	r6, [r0, #509]
	strb	r6, [r0, #508]
	cmn	r6, #54
	mov	r3, r0
	ldr	r0, [fp, #16]
	bge	.L284
	mvn	r5, #39
	cmn	r6, #74
	sub	r5, r5, r6
	ite	lt
	movlt	r2, #0
	movge	r2, #1
	rsb	r5, r5, r5, lsl #4
	strb	r2, [r3, #8]
	movs	r1, #1
	adds	r5, r5, #100
	bl	view_commit_model
	cmp	r5, #1200
	bgt	.L285
.L286:
	bl	furi_get_tick
	ldr	r3, [sp, #60]
	subs	r0, r0, r3
	cmp	r0, r5
	bls	.L360
	adds	r6, r6, #94
	blt	.L360
	b	.L288
.L366:
	vmov.f32	s0, s16
	b	.L280
.L367:
	vldr.32	s0, .L454+8
	b	.L280
.L284:
	movs	r2, #2
	strb	r2, [r3, #8]
	movs	r1, #1
	bl	view_commit_model
	cmn	r6, #39
	blt	.L287
	bl	furi_get_tick
	ldr	r3, [sp, #60]
	subs	r0, r0, r3
	cmp	r0, #100
	bls	.L360
.L288:
	bl	furi_get_tick
	ldr	r3, .L454+12
	str	r0, [sp, #60]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbnz	r3, .L360
	ldr	r1, .L454+16
	ldr	r0, [fp, #32]
	bl	notification_message
	b	.L360
.L287:
	mvn	r5, #39
	subs	r5, r5, r6
	rsb	r5, r5, r5, lsl #4
	adds	r5, r5, #100
	b	.L286
.L285:
	bl	furi_get_tick
.L360:
	ldrb	r3, [fp, #48]	@ zero_extendqisi2
	and	r2, r3, #255
	cmp	r3, #0
	beq	.L361
	mov	r0, r9
	bl	subghz_devices_idle
	mov	r0, r9
	bl	subghz_devices_sleep
	mov	r0, r9
	bl	subghz_devices_end
	bl	subghz_devices_deinit
	ldr	r0, [sp, #40]
	bl	free
	ldr	r0, [sp, #44]
	bl	free
	ldr	r0, [sp, #48]
	bl	free
	ldr	r0, [sp, #28]
	bl	free
	ldr	r3, [sp, #32]
	cbz	r3, .L249
	ldr	r2, .L454+20
	ldr	r3, [sp, #36]
	movs	r1, #64
	add	r0, sp, #176
	bl	snprintf
	ldr	r1, .L454+24
	add	r2, sp, #176
	mov	r0, fp
	bl	ag_log
.L249:
	add	sp, sp, #412
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L455:
	.align	2
.L454:
	.word	.LC75
	.word	-508
	.word	0
	.word	ag_alerts_mode
	.word	ag_click
	.word	.LC85
	.word	.LC73
.L305:
	bl	ag_bug_freq
	mov	r5, r0
	mov	r1, r0
	mov	r0, r9
	bl	subghz_devices_is_frequency_valid
	cmp	r0, #0
	beq	.L295
	mov	r0, r9
	bl	subghz_devices_idle
	mov	r1, r5
	mov	r0, r9
	bl	subghz_devices_set_frequency
	mov	r0, r9
	bl	subghz_devices_set_rx
	movs	r0, #2
	bl	furi_delay_ms
	mov	r0, r9
	bl	subghz_devices_get_rssi
	vcmpe.f32	s0, s16
	vmrs	APSR_nzcv, FPSCR
	bmi	.L368
	vcmp.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s0, s17
.L296:
	vcvt.s32.f32	s15, s0
	ldr	r3, [sp, #40]
	vstr.32	s15, [sp, #64]	@ int
	ldrsb	r2, [sp, #64]
	ldrsb	r3, [r3, r6]
	cmp	r3, r2
	itt	lt
	ldrlt	r3, [sp, #40]
	strblt	r2, [r3, r6]
	cmn	r2, #84
	blt	.L298
	ldr	r3, [sp, #44]
	ldrb	r3, [r3, r6]	@ zero_extendqisi2
	cmp	r3, #255
	ittt	ne
	ldrne	r1, [sp, #44]
	addne	r3, r3, #1
	strbne	r3, [r1, r6]
	ldr	r3, [sp, #28]
	cmp	r3, #0
	bne	.L300
.L301:
	ldr	r3, [sp, #80]
	cmp	r3, r2
	it	lt
	movlt	r3, r2
	str	r3, [sp, #80]
.L295:
	adds	r6, r6, #1
.L279:
	ldr	r3, [sp, #24]
	uxth	r0, r6
	cmp	r3, r0
	bls	.L304
	ldrb	r3, [fp, #48]	@ zero_extendqisi2
	cbnz	r3, .L304
	ldrb	r3, [fp, #49]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L305
.L304:
	mov	r0, r9
	bl	subghz_devices_idle
	ldrb	r3, [fp, #48]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L360
	ldrb	r2, [fp, #49]	@ zero_extendqisi2
	and	r3, r2, #255
	cmp	r2, #0
	bne	.L360
	cmp	r10, #254
	bls	.L306
	ldr	r3, [sp, #32]
	cmp	r3, #0
	bne	.L307
.L308:
	ldr	r2, .L456
	ldrh	r1, [r2]	@ unaligned
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	strb	r2, [sp, #118]
	ldr	r2, .L456+4
	str	r2, [sp, #128]
	movw	r2, #64537
	strh	r2, [sp, #132]	@ movhi
	ldr	r2, .L456+8
	strh	r1, [sp, #116]	@ unaligned
	movs	r7, #0
	ldrh	r1, [r2]	@ unaligned
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	str	r7, [sp, #156]
	cmp	r10, #3
	strd	r7, r7, [sp, #148]
	strh	r1, [sp, #120]	@ unaligned
	strb	r2, [sp, #122]
	bhi	.L376
.L326:
	subs	r3, r7, #0
	it	ne
	movne	r3, #1
	str	r3, [sp, #72]
	ldr	r3, .L456+8
	ldrh	r2, [r3]	@ unaligned
	ldrb	r3, [r3, #2]	@ zero_extendqisi2
	strb	r3, [sp, #126]
	add	r3, sp, #116
	strh	r2, [sp, #124]	@ unaligned
	str	r3, [sp, #64]
	movs	r5, #0
.L339:
	uxtb	r3, r5
	cmp	r3, r7
	bcc	.L351
	ldr	r0, [fp, #16]
	bl	view_get_model
	add	r2, sp, #148
	strb	r7, [r0, #482]
	strh	r10, [r0, #478]	@ movhi
	mov	r3, r0
	ldmia	r2!, {r0, r1}
	str	r1, [r3, #488]	@ unaligned
	str	r0, [r3, #484]	@ unaligned
	ldr	r0, [r2]
	ldrh	r1, [sp, #116]	@ unaligned
	ldrb	r2, [sp, #118]	@ zero_extendqisi2
	strh	r1, [r3, #496]	@ unaligned
	strb	r2, [r3, #498]
	ldrh	r1, [sp, #120]	@ unaligned
	ldrb	r2, [sp, #122]	@ zero_extendqisi2
	str	r0, [r3, #492]	@ unaligned
	strh	r1, [r3, #499]	@ unaligned
	strb	r2, [r3, #501]
	ldrb	r2, [sp, #126]	@ zero_extendqisi2
	ldrh	r1, [sp, #124]	@ unaligned
	strb	r2, [r3, #513]
	ldr	r2, [sp, #80]
	strb	r2, [r3, #508]
	ldr	r2, [sp, #32]
	strh	r1, [r3, #511]	@ unaligned
	ldr	r0, [fp, #16]
	cmp	r2, #0
	bne	.L352
	ldr	r2, [sp, #72]
	strb	r2, [r3, #8]
	ldr	r2, [sp, #36]
	strh	r2, [r3, #516]	@ movhi
	movs	r1, #1
	bl	view_commit_model
	cmp	r10, #3
	bhi	.L353
.L354:
	movs	r4, #0
	b	.L360
.L368:
	vmov.f32	s0, s16
	b	.L296
.L298:
	ldr	r3, [sp, #28]
	cmp	r3, #0
	beq	.L301
	movs	r3, #0
	b	.L303
.L300:
	ldr	r3, [sp, #28]
	ldrb	r3, [r3, r6]	@ zero_extendqisi2
	cmp	r3, #255
	beq	.L303
	adds	r3, r3, #1
	uxtb	r3, r3
.L303:
	ldr	r1, [sp, #28]
	strb	r3, [r1, r6]
	b	.L301
.L365:
	mvn	r3, #126
	vldr.32	s17, .L456+12
	str	r3, [sp, #80]
	mov	r6, r4
	b	.L279
.L306:
	add	r2, r10, #1
	uxth	r10, r2
	ldr	r2, [sp, #32]
	cmp	r2, #0
	beq	.L308
	cmp	r10, #30
	bne	.L445
	ldrsh	r4, [sp, #24]
	movs	r0, #100
	movs	r5, #1
	b	.L309
.L315:
	ldr	r2, [sp, #44]
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	smulbb	r2, r2, r0
	cmp	r2, #600
	bge	.L311
.L314:
	adds	r3, r3, #1
.L309:
	ldr	r1, [sp, #24]
	uxth	r2, r3
	cmp	r1, r2
	bhi	.L315
	bl	furi_get_tick
	ldr	r2, .L456+16
	str	r0, [sp, #76]
	ldr	r1, .L456+20
	mov	r0, fp
	bl	ag_log
	b	.L308
.L311:
	ldr	r6, [sp, #48]
	sxth	r2, r3
	subs	r2, r2, #2
	mvn	r1, #1
	add	r6, r6, r3
.L313:
	cmp	r2, #0
	blt	.L312
	cmp	r4, r2
	it	gt
	strbgt	r5, [r6, r1]
.L312:
	adds	r1, r1, #1
	cmp	r1, #3
	add	r2, r2, #1
	bne	.L313
	b	.L314
.L445:
	bls	.L308
.L307:
	ldrsh	r6, [sp, #24]
	movs	r4, #0
.L316:
	ldr	r3, [sp, #24]
	uxth	r0, r4
	cmp	r3, r0
	bls	.L308
	ldr	r3, [sp, #48]
	ldrb	r1, [r3, r4]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L323
	ldr	r3, [sp, #28]
	ldrb	r3, [r3, r4]	@ zero_extendqisi2
	cmp	r3, #5
	bls	.L323
	bl	ag_bug_freq
	strb	r1, [sp, #148]
	add	r1, sp, #148
	mov	r7, r0
	bl	ag_band_kind
	ldr	r1, [sp, #48]
	sxth	r3, r4
	mov	r5, r0
	subs	r3, r3, #2
	mvn	r2, #1
	add	r1, r1, r4
	movs	r0, #1
.L319:
	cmp	r3, #0
	blt	.L318
	cmp	r6, r3
	it	gt
	strbgt	r0, [r1, r2]
.L318:
	adds	r2, r2, #1
	cmp	r2, #3
	add	r3, r3, #1
	bne	.L319
	ldrb	r3, [sp, #148]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L323
	mov	r1, r7
	add	r0, sp, #240
	bl	ag_cfg_mark
	cmp	r0, #0
	bne	.L323
	ldr	r2, [sp, #36]
	movw	r3, #998
	cmp	r2, r3
	itttt	ls
	movls	r3, r2
	addls	r3, r3, #1
	uxthls	r3, r3
	strls	r3, [sp, #36]
	bl	furi_get_tick
	ldr	r3, [sp, #76]
	sub	r8, r0, r3
	movw	r0, #60000
	bl	furi_ms_to_ticks
	add	r1, sp, #160
	udiv	r8, r8, r0
	mov	r0, r7
	bl	ag_freq_text.constprop.0
	ldr	r2, [sp, #40]
	ldrsb	r1, [r2, r4]
	cmn	r1, #49
	mov	r3, r0
	bge	.L372
	cmn	r1, #64
	bge	.L373
	ldr	r2, .L456+24
	ldr	r0, .L456+28
	cmn	r1, #77
	it	ge
	movge	r2, r0
.L321:
	ldrb	ip, [r5]	@ zero_extendqisi2
	ldr	r0, .L456+32
	ldr	r7, .L456+36
	str	r1, [sp]
	cmp	ip, #0
	it	ne
	movne	r0, r7
	strd	r2, r0, [sp, #4]
	movs	r1, #64
	ldr	r2, .L456+40
	strd	r5, r8, [sp, #12]
	add	r0, sp, #176
	bl	snprintf
	ldr	r2, .L456+20
	add	r3, sp, #176
	movs	r1, #2
	mov	r0, fp
	bl	ag_alert_always
.L323:
	adds	r4, r4, #1
	b	.L316
.L372:
	ldr	r2, .L456+44
	b	.L321
.L373:
	ldr	r2, .L456+48
	b	.L321
.L377:
	movs	r3, #60
	b	.L328
.L332:
	ldr	r6, [ip], #4
	ldr	r0, [sp, #64]
	add	r5, r6, #999424
	add	r5, r5, #576
	cmp	r5, r0
	bls	.L330
	cmp	r6, r4
	bcs	.L330
	ldrsb	r3, [r1]
	ldr	r0, [sp, #68]
	cmp	r3, r0
	bge	.L331
	ldr	r3, [sp, #64]
	str	r3, [ip, #-4]
	add	r3, sp, #128
	strb	r0, [r1]
	ldr	r0, [sp, #88]
	strh	r0, [r3, r2, lsl #1]	@ movhi
.L331:
	movs	r3, #1
.L330:
	adds	r2, r2, #1
	adds	r1, r1, #1
	b	.L329
.L457:
	.align	2
.L456:
	.word	.LC79
	.word	-65405927
	.word	.LANCHOR0
	.word	0
	.word	.LC77
	.word	.LC73
	.word	.LC59
	.word	.LC57
	.word	.LC2
	.word	.LC60
	.word	.LC78
	.word	.LC56
	.word	.LC58
.L335:
	ldrsh	r1, [r2], #2
	ldr	r0, [sp, #88]
	cmp	r1, r0
	add	r3, r3, #1
	bge	.L333
.L334:
	cmp	r5, #3
	beq	.L337
	rsb	r4, r5, #2
	uxtb	r4, r4
	sxtb	r3, r5
	str	r3, [sp, #84]
	rsb	r3, r4, #2
	str	r3, [sp, #72]
	sxth	r3, r4
	str	r3, [sp, #108]
	ldr	r3, [sp, #84]
	cmp	r3, #2
	ldr	r3, [sp, #72]
	rsb	r6, r4, #3
	lsl	r1, r3, #2
	lsl	r0, r6, #2
	add	r3, sp, #148
	itt	gt
	movgt	r1, #8
	movgt	r0, #12
	lsl	r2, r4, #2
	add	r1, r1, r3
	it	gt
	movgt	r2, #0
	add	r0, r0, r3
	bl	memmove
	ldr	r3, [sp, #84]
	cmp	r3, #2
	ite	le
	movle	r3, r4
	movgt	r3, #0
	str	r3, [sp, #96]
	ite	le
	movle	r3, r6
	movgt	r3, #3
	str	r3, [sp, #100]
	ldr	r3, [sp, #72]
	ldr	r0, [sp, #100]
	ldr	r2, [sp, #96]
	it	gt
	movgt	r3, #2
	str	r3, [sp, #104]
	ldr	r1, [sp, #104]
	add	r3, sp, #116
	adds	r1, r3, r1
	adds	r0, r3, r0
	bl	memmove
	ldr	r3, [sp, #108]
	lsls	r2, r3, #1
	ldr	r3, [sp, #84]
	cmp	r3, #2
	ldr	r3, [sp, #72]
	add	r4, sp, #128
	lsl	r1, r3, #1
	lsl	r0, r6, #1
	ittt	gt
	movgt	r1, #4
	movgt	r0, #6
	movgt	r2, #0
	add	r1, r1, r4
	add	r0, r0, r4
	bl	memmove
	ldr	r3, [sp, #104]
	ldr	r2, [sp, #96]
	add	r6, sp, #120
	adds	r1, r6, r3
	ldr	r3, [sp, #100]
	adds	r0, r6, r3
	bl	memmove
	add	r2, sp, #148
	ldr	r3, [sp, #64]
	str	r3, [r2, r5, lsl #2]
	add	r3, sp, #116
	ldr	r2, [sp, #68]
	strb	r2, [r3, r5]
	ldr	r3, [sp, #88]
	strh	r3, [r4, r5, lsl #1]	@ movhi
	cmp	r7, #3
	ldr	r3, [sp, #92]
	strb	r3, [r6, r5]
	itt	ne
	addne	r3, r7, #1
	uxtbne	r7, r3
.L337:
	add	r8, r8, #1
.L325:
	ldr	r3, [sp, #24]
	uxth	r0, r8
	cmp	r3, r0
	bls	.L326
	ldr	r3, [sp, #44]
	ldrb	r3, [r3, r8]	@ zero_extendqisi2
	movs	r2, #100
	smulbb	r3, r3, r2
	udiv	r3, r3, r10
	uxtb	r3, r3
	cmp	r3, #69
	str	r3, [sp, #92]
	bls	.L337
	bl	ag_bug_freq
	add	r1, sp, #124
	mov	r3, #0
	strb	r3, [sp, #124]
	str	r0, [sp, #64]
	bl	ag_band_kind
	ldr	r3, [sp, #40]
	ldrsb	r3, [r3, r8]
	str	r3, [sp, #68]
	ldrb	r3, [sp, #124]	@ zero_extendqisi2
	ldrh	r4, [sp, #68]
	cmp	r3, #0
	bne	.L377
	ldr	r1, [sp, #64]
	add	r0, sp, #240
	bl	ag_cfg_mark
	cmp	r0, #0
	ite	eq
	moveq	r3, #0
	movne	r3, #60
.L328:
	subs	r4, r4, r3
	sxth	r3, r4
	ldr	r4, [sp, #64]
	str	r3, [sp, #88]
	add	r4, r4, #999424
	movs	r3, #0
	add	ip, sp, #148
	add	r1, sp, #116
	mov	r2, r3
	add	r4, r4, #576
.L329:
	uxtb	r5, r2
	cmp	r5, r7
	bcc	.L332
	cmp	r3, #0
	bne	.L337
	add	r2, sp, #128
.L333:
	uxtb	r5, r3
	cmp	r7, r5
	bhi	.L335
	mov	r5, r7
	b	.L334
.L376:
	mov	r8, r7
	b	.L325
.L351:
	mov	r3, #0
	strb	r3, [sp, #115]
	add	r3, sp, #148
	add	r1, sp, #115
	ldr	r8, [r3, r5, lsl #2]
	mov	r0, r8
	bl	ag_band_kind
	mov	r1, r8
	mov	r4, r0
	add	r0, sp, #240
	bl	ag_cfg_mark
	add	r3, sp, #124
	mov	r6, r0
	strb	r0, [r5, r3]
	ldrb	r3, [sp, #115]	@ zero_extendqisi2
	str	r3, [sp, #68]
	cbnz	r3, .L379
	cbnz	r0, .L340
	ldr	r3, [sp, #64]
	movs	r1, #1
	ldrsb	r2, [r3]
	str	r1, [sp, #68]
	ldrsb	r3, [sp, #240]
	ldr	r1, [sp, #72]
	cmp	r2, r3
	it	gt
	movgt	r1, #2
	str	r1, [sp, #72]
.L340:
	ldr	r3, [sp, #32]
	cbz	r3, .L341
.L344:
	ldr	r3, [sp, #64]
	adds	r3, r3, #1
	adds	r5, r5, #1
	str	r3, [sp, #64]
	b	.L339
.L379:
	movs	r3, #0
	str	r3, [sp, #68]
	b	.L340
.L341:
	ldr	r3, [sp, #32]
	add	ip, sp, #136
	movs	r2, #3
.L343:
	ldr	r0, [ip], #4
	cbz	r0, .L342
	add	r1, r0, #999424
	add	r1, r1, #576
	cmp	r8, r1
	bcs	.L342
	add	r1, r8, #999424
	add	r1, r1, #576
	cmp	r0, r1
	it	cc
	movcc	r3, #1
.L342:
	subs	r2, r2, #1
	ands	r2, r2, #255
	bne	.L343
	cmp	r3, #0
	bne	.L344
	cmp	r10, #7
	bls	.L344
	ldr	r2, [sp, #136]
	cbz	r2, .L345
	ldr	r3, [sp, #140]
	cmp	r3, #0
	beq	.L382
	ldr	r3, [sp, #144]
	cbnz	r3, .L346
	movs	r3, #2
.L345:
	add	r2, sp, #136
	str	r8, [r2, r3, lsl #2]
.L346:
	mov	r0, r8
	add	r1, sp, #160
	bl	ag_freq_text.constprop.0
	ldr	r2, [sp, #64]
	ldrsb	r8, [r2]
	cmn	r8, #49
	mov	r3, r0
	bge	.L383
	cmn	r8, #64
	bge	.L384
	ldr	r2, .L458
	ldr	r1, .L458+4
	cmn	r8, #77
	it	lt
	movlt	r2, r1
.L347:
	cmp	r6, #1
	beq	.L386
	cmp	r6, #2
	beq	.L387
	ldrb	ip, [r4]	@ zero_extendqisi2
	ldr	r0, .L458+8
	ldr	r1, .L458+12
	cmp	r6, #0
	it	ne
	movne	r4, r0
	cmp	ip, #0
	it	eq
	moveq	r1, r0
.L348:
	strd	r1, r4, [sp, #8]
	strd	r8, r2, [sp]
	movs	r1, #64
	ldr	r2, .L458+16
	add	r0, sp, #176
	bl	snprintf
	ldr	r3, [sp, #68]
	cbz	r3, .L390
	ldrsb	r1, [sp, #240]
	cmp	r1, r8
	ite	ge
	movge	r1, #1
	movlt	r1, #2
.L350:
	ldr	r2, .L458+20
	add	r3, sp, #176
	mov	r0, fp
	bl	ag_alert
	b	.L344
.L382:
	movs	r3, #1
	b	.L345
.L383:
	ldr	r2, .L458+24
	b	.L347
.L384:
	ldr	r2, .L458+28
	b	.L347
.L386:
	ldr	r1, .L458+32
.L447:
	ldr	r4, .L458+8
	b	.L348
.L387:
	ldr	r1, .L458+36
	b	.L447
.L390:
	movs	r1, #1
	b	.L350
.L352:
	ldr	r2, [sp, #36]
	cbz	r2, .L355
	movs	r2, #2
.L448:
	strb	r2, [r3, #8]
	ldr	r2, [sp, #36]
	strh	r2, [r3, #516]	@ movhi
	movs	r1, #1
	bl	view_commit_model
	cmp	r10, #29
	bhi	.L357
	ldr	r1, .L458+40
	movs	r3, #30
	mov	r2, r10
.L449:
	mov	r0, fp
	bl	ag_status
	b	.L354
.L355:
	cmp	r10, #30
	ite	hi
	movhi	r2, #0
	movls	r2, #1
	b	.L448
.L357:
	bl	furi_get_tick
	ldr	r3, [sp, #76]
	subs	r4, r0, r3
	movw	r0, #60000
	bl	furi_ms_to_ticks
	ldr	r3, [sp, #36]
	ldr	r1, .L458+44
	udiv	r2, r4, r0
	b	.L449
.L353:
	ldr	r3, .L458+48
	ldr	r1, .L458+52
	mov	r0, fp
	cmp	r7, #0
	it	ne
	movne	r1, r3
	bl	ag_status
	b	.L354
.L364:
	ldr	r4, [sp, #52]
	b	.L272
.L459:
	.align	2
.L458:
	.word	.LC57
	.word	.LC59
	.word	.LC2
	.word	.LC60
	.word	.LC81
	.word	.LC82
	.word	.LC56
	.word	.LC58
	.word	.LC61
	.word	.LC62
	.word	.LC83
	.word	.LC84
	.word	.LC63
	.word	.LC64
	.size	ag_bug_core, .-ag_bug_core
	.section	.text.ag_run_bug,"ax",%progbits
	.align	1
	.global	ag_run_bug
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_bug, %function
ag_run_bug:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	ag_bug_core
	.size	ag_run_bug, .-ag_run_bug
	.section	.text.ag_run_sentry,"ax",%progbits
	.align	1
	.global	ag_run_sentry
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_sentry, %function
ag_run_sentry:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	b	ag_bug_core
	.size	ag_run_sentry, .-ag_run_sentry
	.section	.rodata.ag_run_car.str1.1,"aMS",%progbits,1
.LC86:
	.ascii	"Turn off every phone in\000"
.LC87:
	.ascii	"the car, or airplane mode.\000"
.LC88:
	.ascii	"Listen 10 min, then drive.\000"
.LC89:
	.ascii	"Listening 779-849 MHz\000"
.LC90:
	.ascii	"Started. Listening for cell bursts with phones off\000"
.LC91:
	.ascii	"Car check\000"
.LC92:
	.ascii	"Started over\000"
.LC93:
	.ascii	"%lu:%02lu %s MHz %d\000"
.LC94:
	.ascii	"Burst %s MHz %d dBm (%s) at %lu:%02lu with phones o"
	.ascii	"ff\000"
.LC95:
	.ascii	"Something sends. Check the car\000"
.LC96:
	.ascii	"%lu burst(s). A phone still on?\000"
.LC97:
	.ascii	"Quiet %lu:%02lu so far\000"
.LC98:
	.ascii	"Stopped. %lu burst(s) heard\000"
	.section	.text.ag_run_car,"ax",%progbits
	.align	1
	.global	ag_run_car
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_car, %function
ag_run_car:
	@ args = 0, pretend = 0, frame = 160
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	sub	sp, sp, #180
	mov	r4, r0
	bl	subghz_devices_init
	ldr	r0, .L496
	bl	subghz_devices_get_by_name
	mov	r5, r0
	cmp	r0, #0
	bne	.L463
.L466:
	ldr	r0, .L496+4
	bl	subghz_devices_get_by_name
	mov	r5, r0
	cmp	r0, #0
	beq	.L464
	movs	r6, #0
.L465:
	mov	r0, r5
	bl	subghz_devices_begin
	mov	r0, r5
	bl	subghz_devices_reset
	movs	r2, #0
	movs	r1, #2
	mov	r0, r5
	bl	subghz_devices_load_preset
	ldr	r0, [r4, #16]
	bl	view_get_model
	movs	r1, #1
	strb	r6, [r0, #77]
	ldr	r0, [r4, #16]
	bl	view_commit_model
	ldr	r1, .L496+8
	mov	r0, r4
	bl	ag_push_line
	ldr	r1, .L496+12
	mov	r0, r4
	bl	ag_push_line
	ldr	r1, .L496+16
	mov	r0, r4
	bl	ag_push_line
	ldr	r1, .L496+20
	mov	r0, r4
	bl	ag_status
	ldr	r2, .L496+24
	ldr	r1, .L496+28
	mov	r0, r4
	bl	ag_log
	bl	furi_get_tick
	movs	r6, #0
	str	r0, [sp, #20]
	str	r6, [sp, #24]
.L467:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r7, r3, #255
	cbz	r3, .L484
	mov	r0, r5
	bl	subghz_devices_idle
	mov	r0, r5
	bl	subghz_devices_sleep
	mov	r0, r5
	bl	subghz_devices_end
	bl	subghz_devices_deinit
	mov	r3, r6
	ldr	r2, .L496+32
	movs	r1, #80
	add	r0, sp, #96
	bl	snprintf
	ldr	r1, .L496+28
	add	r2, sp, #96
	mov	r0, r4
	bl	ag_log
	add	sp, sp, #180
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L463:
	bl	subghz_devices_is_connect
	mov	r6, r0
	cmp	r0, #0
	bne	.L465
	b	.L466
.L464:
	ldr	r1, .L496+36
	mov	r0, r4
	bl	ag_status
	add	sp, sp, #180
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	subghz_devices_deinit
.L484:
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cbz	r3, .L468
	strb	r7, [r4, #49]
	bl	furi_get_tick
	str	r0, [sp, #20]
	ldr	r0, [r4, #16]
	bl	view_get_model
	strb	r7, [r0, #300]
	strb	r7, [r0, #8]
	str	r7, [r0, #84]
	movs	r1, #1
	ldr	r0, [r4, #16]
	bl	view_commit_model
	ldr	r1, .L496+40
	mov	r0, r4
	bl	ag_status
	mov	r6, r7
.L468:
	ldr	r7, .L496+44
	vldr.32	s16, .L496+48
	vldr.32	s17, .L496+52
	mov	fp, #0
	mvn	r8, #126
.L469:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L473
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cbnz	r3, .L473
	mov	r1, r7
	mov	r0, r5
	bl	subghz_devices_is_frequency_valid
	cbz	r0, .L472
	mov	r0, r5
	bl	subghz_devices_idle
	mov	r1, r7
	mov	r0, r5
	bl	subghz_devices_set_frequency
	mov	r0, r5
	bl	subghz_devices_set_rx
	movs	r0, #2
	bl	furi_delay_ms
	mov	r0, r5
	bl	subghz_devices_get_rssi
	vcmpe.f32	s0, s16
	vmrs	APSR_nzcv, FPSCR
	bmi	.L485
	vcmp.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s0, s17
.L471:
	vcvt.s32.f32	s15, s0
	vstr.32	s15, [sp, #28]	@ int
	ldrsb	r3, [sp, #28]
	cmp	r3, r8
	itt	gt
	movgt	fp, r7
	movgt	r8, r3
.L472:
	ldr	r3, .L496+56
	add	r7, r7, #499712
	add	r7, r7, #288
	cmp	r7, r3
	bne	.L469
.L473:
	mov	r0, r5
	bl	subghz_devices_idle
	bl	furi_get_tick
	ldr	r3, [sp, #20]
	subs	r7, r0, r3
	mov	r0, #1000
	bl	furi_ms_to_ticks
	cmn	r8, #61
	udiv	r7, r7, r0
	blt	.L477
	bl	furi_get_tick
	ldr	r3, [sp, #24]
	sub	r9, r0, r3
	mov	r0, #2000
	bl	furi_ms_to_ticks
	cmp	r9, r0
	bls	.L477
	bl	furi_get_tick
	add	r1, sp, #36
	str	r0, [sp, #24]
	mov	r0, fp
	bl	ag_freq_text.constprop.0
	mov	r9, #60
	udiv	r10, r7, r9
	mls	r9, r9, r10, r7
	strd	r0, r8, [sp, #4]
	ldr	r2, .L496+60
	str	r9, [sp]
	mov	r3, r10
	movs	r1, #42
	add	r0, sp, #52
	bl	snprintf
	add	r1, sp, #52
	mov	r0, r4
	bl	ag_push_line
	add	r1, sp, #36
	mov	r0, fp
	bl	ag_freq_text.constprop.0
	ldr	r1, .L496+64
	ldr	r2, .L496+68
	cmn	r8, #49
	it	ge
	movge	r2, r1
	strd	r8, r2, [sp]
	mov	r3, r0
	ldr	r2, .L496+72
	adds	r6, r6, #1
	movs	r1, #80
	strd	r10, r9, [sp, #8]
	add	r0, sp, #96
	bl	snprintf
	cmp	r6, #2
	ite	hi
	movhi	r8, #2
	movls	r8, #1
	mov	r1, r8
	ldr	r2, .L496+28
	add	r3, sp, #96
	mov	r0, r4
	bl	ag_alert_always
	ldr	r0, [r4, #16]
	bl	view_get_model
	strb	r8, [r0, #8]
	str	r6, [r0, #84]
	movs	r1, #1
	ldr	r0, [r4, #16]
	bl	view_commit_model
.L477:
	cmp	r6, #2
	bls	.L480
	ldr	r1, .L496+76
	mov	r0, r4
	bl	ag_status
	b	.L467
.L485:
	vmov.f32	s0, s16
	b	.L471
.L480:
	cbz	r6, .L482
	ldr	r1, .L496+80
	mov	r2, r6
	mov	r0, r4
	bl	ag_status
	b	.L467
.L482:
	movs	r3, #60
	ldr	r1, .L496+84
	udiv	r2, r7, r3
	mov	r0, r4
	mls	r3, r3, r2, r7
	bl	ag_status
	b	.L467
.L497:
	.align	2
.L496:
	.word	.LC8
	.word	.LC9
	.word	.LC86
	.word	.LC87
	.word	.LC88
	.word	.LC89
	.word	.LC90
	.word	.LC91
	.word	.LC98
	.word	.LC10
	.word	.LC92
	.word	779000000
	.word	-1023541248
	.word	0
	.word	849500000
	.word	.LC93
	.word	.LC56
	.word	.LC58
	.word	.LC94
	.word	.LC95
	.word	.LC96
	.word	.LC97
	.size	ag_run_car, .-ag_run_car
	.section	.rodata.ag_run_sleeve.str1.1,"aMS",%progbits,1
.LC99:
	.ascii	"card\000"
.LC100:
	.ascii	"Sleeve leaks. OK=test again\000"
.LC101:
	.ascii	"Sleeve OK. OK=test again\000"
.LC102:
	.ascii	"1. Hold card, no sleeve\000"
.LC103:
	.ascii	"Card: %s\000"
.LC104:
	.ascii	"2. Take the card away\000"
.LC105:
	.ascii	"3. Card in sleeve? Press OK\000"
.LC106:
	.ascii	"Hold it there... %u s\000"
.LC107:
	.ascii	"READ through sleeve: no block\000"
.LC108:
	.ascii	"Sleeve test: %s was read through the sleeve. It doe"
	.ascii	"s not block\000"
.LC109:
	.ascii	"Sleeve test\000"
.LC110:
	.ascii	"No read in 10 s: it blocks\000"
.LC111:
	.ascii	"Sleeve test: %s could not be read in the sleeve. It"
	.ascii	" blocks\000"
	.section	.text.ag_run_sleeve,"ax",%progbits
	.align	1
	.global	ag_run_sleeve
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_sleeve, %function
ag_run_sleeve:
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #132
	mov	r4, r0
	bl	nfc_alloc
	ldr	r7, .L539
	ldr	r8, .L539+52
	mov	r5, r0
.L499:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r6, r3, #255
	cmp	r3, #0
	bne	.L523
	mov	r1, r7
	mov	r0, r4
	bl	ag_status
.L500:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L501
	cmp	r6, #0
	beq	.L538
.L502:
	ldrb	r3, [r4, #72]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L525
	ldrb	r0, [r4, #74]	@ zero_extendqisi2
	bl	nfc_device_get_protocol_name
	mov	r10, r0
.L505:
	mov	r3, r10
	ldr	r2, .L539+4
	movs	r1, #42
	add	r0, sp, #4
	bl	snprintf
	add	r1, sp, #4
	mov	r0, r4
	bl	ag_push_line
	ldr	r3, .L539+8
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L506
	ldr	r1, .L539+12
	ldr	r0, [r4, #32]
	bl	notification_message
.L506:
	ldr	r1, .L539+16
	mov	r0, r4
	bl	ag_status
.L508:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L507
	movw	r2, #1500
	mov	r1, r5
	mov	r0, r4
	bl	ag_nfc_seen
	cmp	r0, #0
	bne	.L508
.L507:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r6, r3, #255
	cmp	r3, #0
	bne	.L523
	ldr	r1, .L539+20
	mov	r0, r4
	bl	ag_status
	strb	r6, [r4, #49]
.L509:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L510
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L511
.L510:
	movs	r3, #0
	strb	r3, [r4, #49]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	and	r6, r3, #255
	cmp	r3, #0
	bne	.L523
	ldr	fp, .L539+56
	mov	r9, #10
.L512:
	ldrb	r2, [r4, #48]	@ zero_extendqisi2
	cbnz	r2, .L513
	cbnz	r6, .L513
	mov	r2, r9
	mov	r1, fp
	mov	r0, r4
	bl	ag_status
	mov	r2, #1000
	mov	r1, r5
	mov	r0, r4
	bl	ag_nfc_seen
	subs	r9, r9, #1
	mov	r6, r0
	bne	.L512
.L513:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L523
	cmp	r6, #0
	beq	.L515
	ldr	r1, .L539+24
	mov	r0, r4
	bl	ag_push_line
	ldr	r2, .L539+28
	mov	r3, r10
	movs	r1, #80
	add	r0, sp, #48
	bl	snprintf
	add	r3, sp, #48
	ldr	r2, .L539+32
	movs	r1, #2
	mov	r0, r4
	bl	ag_alert_always
	ldr	r0, [r4, #16]
	bl	view_get_model
	ldr	r3, [r0, #84]
	adds	r3, r3, #1
	str	r3, [r0, #84]
	movs	r3, #2
.L516:
	strb	r3, [r0, #8]
	ldr	r0, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
.L518:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L517
	movw	r2, #1500
	mov	r1, r5
	mov	r0, r4
	bl	ag_nfc_seen
	cmp	r0, #0
	bne	.L518
.L517:
	ldr	r3, .L539+36
	ldr	r1, .L539+40
	mov	r0, r4
	cmp	r6, #0
	it	ne
	movne	r1, r3
	bl	ag_status
	movs	r3, #0
	strb	r3, [r4, #49]
.L520:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L521
	ldrb	r3, [r4, #49]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L522
.L521:
	movs	r3, #0
	strb	r3, [r4, #49]
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L499
	b	.L523
.L538:
	mov	r2, #1000
	mov	r1, r5
	mov	r0, r4
	bl	ag_nfc_seen
	mov	r6, r0
	b	.L500
.L501:
	cmp	r6, #0
	bne	.L502
.L523:
	mov	r0, r5
	bl	nfc_free
	add	sp, sp, #132
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L525:
	mov	r10, r8
	b	.L505
.L511:
	movs	r0, #50
	bl	furi_delay_ms
	b	.L509
.L515:
	ldr	r1, .L539+44
	mov	r0, r4
	bl	ag_push_line
	ldr	r2, .L539+48
	mov	r3, r10
	movs	r1, #80
	add	r0, sp, #48
	bl	snprintf
	add	r3, sp, #48
	ldr	r2, .L539+32
	movs	r1, #1
	mov	r0, r4
	bl	ag_alert_always
	ldr	r0, [r4, #16]
	bl	view_get_model
	ldr	r3, [r0, #84]
	adds	r3, r3, #1
	str	r3, [r0, #84]
	movs	r3, #1
	b	.L516
.L522:
	movs	r0, #50
	bl	furi_delay_ms
	b	.L520
.L540:
	.align	2
.L539:
	.word	.LC102
	.word	.LC103
	.word	ag_alerts_mode
	.word	sequence_blink_blue_10
	.word	.LC104
	.word	.LC105
	.word	.LC107
	.word	.LC108
	.word	.LC109
	.word	.LC100
	.word	.LC101
	.word	.LC110
	.word	.LC111
	.word	.LC99
	.word	.LC106
	.size	ag_run_sleeve, .-ag_run_sleeve
	.section	.rodata.ag_run_spectrum.str1.1,"aMS",%progbits,1
.LC112:
	.ascii	",\000"
.LC113:
	.ascii	"Reading every band...\000"
.LC114:
	.ascii	"pass=%u\012bands=300-348,387-464,779-928\012cols=%u"
	.ascii	"\012data=\000"
.LC115:
	.ascii	"%s%d\000"
.LC116:
	.ascii	"/data/spectrum.txt\000"
.LC117:
	.ascii	"Top %s MHz %d dBm\000"
	.section	.text.ag_run_spectrum,"ax",%progbits
	.align	1
	.global	ag_run_spectrum
	.syntax unified
	.thumb
	.thumb_func
	.type	ag_run_spectrum, %function
ag_run_spectrum:
	@ args = 0, pretend = 0, frame = 160
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	sub	sp, sp, #172
	mov	r5, r0
	bl	subghz_devices_init
	ldr	r0, .L585
	bl	subghz_devices_get_by_name
	mov	r4, r0
	cmp	r0, #0
	bne	.L542
.L545:
	ldr	r0, .L585+4
	bl	subghz_devices_get_by_name
	mov	r4, r0
	cmp	r0, #0
	beq	.L543
	movs	r7, #0
.L544:
	mov	r0, r4
	bl	subghz_devices_begin
	mov	r0, r4
	bl	subghz_devices_reset
	movs	r2, #0
	movs	r1, #2
	mov	r0, r4
	bl	subghz_devices_load_preset
	bl	ag_bug_count
	str	r0, [sp, #16]
	ldr	r0, [r5, #16]
	vldr.32	s16, .L585+8
	vldr.32	s17, .L585+12
	bl	view_get_model
	movs	r2, #128
	mov	r6, r0
	strb	r7, [r0, #77]
	mvn	r1, #126
	addw	r0, r0, #518
	bl	memset
	movs	r2, #128
	mvn	r1, #126
	addw	r0, r6, #646
	bl	memset
	ldr	r0, [r5, #16]
	movs	r1, #1
	bl	view_commit_model
	ldr	r1, .L585+16
	mov	r0, r5
	bl	ag_status
	mov	r9, #0
.L546:
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	and	r2, r3, #255
	cbnz	r3, .L564
	ldrb	r3, [r5, #49]	@ zero_extendqisi2
	cbz	r3, .L547
	strb	r2, [r5, #49]
	ldr	r0, [r5, #16]
	bl	view_get_model
	mvn	r1, #126
	movs	r2, #128
	addw	r0, r0, #646
	bl	memset
	ldr	r0, [r5, #16]
	movs	r1, #1
	bl	view_commit_model
.L547:
	add	fp, sp, #40
	movs	r2, #128
	mvn	r1, #126
	mov	r0, fp
	movs	r7, #0
	bl	memset
	mvn	r10, #126
	str	r7, [sp, #12]
.L548:
	ldr	r3, [sp, #16]
	uxth	r0, r7
	cmp	r3, r0
	bls	.L553
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	cbz	r3, .L554
.L553:
	mov	r0, r4
	bl	subghz_devices_idle
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L555
.L564:
	mov	r0, r4
	bl	subghz_devices_idle
	mov	r0, r4
	bl	subghz_devices_sleep
	mov	r0, r4
	bl	subghz_devices_end
	bl	subghz_devices_deinit
	add	sp, sp, #172
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L542:
	bl	subghz_devices_is_connect
	mov	r7, r0
	cmp	r0, #0
	bne	.L544
	b	.L545
.L543:
	ldr	r1, .L585+20
	mov	r0, r5
	bl	ag_status
	add	sp, sp, #172
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	subghz_devices_deinit
.L554:
	bl	ag_bug_freq
	mov	r6, r0
	mov	r1, r0
	mov	r0, r4
	bl	subghz_devices_is_frequency_valid
	cbz	r0, .L549
	mov	r0, r4
	bl	subghz_devices_idle
	mov	r1, r6
	mov	r0, r4
	bl	subghz_devices_set_frequency
	mov	r0, r4
	bl	subghz_devices_set_rx
	movs	r0, #2
	bl	furi_delay_ms
	mov	r0, r4
	bl	subghz_devices_get_rssi
	vcmpe.f32	s0, s16
	vmrs	APSR_nzcv, FPSCR
	bmi	.L566
	vcmp.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s0, s17
.L550:
	ldr	r1, [sp, #16]
	vcvt.s32.f32	s15, s0
	lsls	r2, r7, #7
	udiv	r2, r2, r1
	add	r1, sp, #168
	uxtah	r2, r1, r2
	vstr.32	s15, [sp, #20]	@ int
	ldrsb	r3, [sp, #20]
	ldrsb	r1, [r2, #-128]
	cmp	r1, r3
	it	lt
	strblt	r3, [r2, #-128]
	cmp	r3, r10
	bgt	.L552
.L549:
	ldr	r6, [sp, #12]
	mov	r3, r10
.L552:
	adds	r7, r7, #1
	str	r6, [sp, #12]
	mov	r10, r3
	b	.L548
.L566:
	vmov.f32	s0, s16
	b	.L550
.L555:
	movw	r3, #65535
	cmp	r9, r3
	it	ne
	addne	r9, r9, #1
	ldr	r0, [r5, #16]
	it	ne
	uxthne	r9, r9
	bl	view_get_model
	mov	r1, fp
	addw	r3, r0, #645
	addw	r6, r0, #773
.L559:
	ldrsb	r2, [r1], #1
	strb	r2, [r3, #-127]
	ldrsb	r7, [r3, #1]!
	cmp	r7, r2
	it	lt
	strblt	r2, [r3]
	cmp	r3, r6
	bne	.L559
	movs	r6, #0
	strb	r6, [r0, #8]
	ldr	r0, [r5, #16]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, #736
	bl	malloc
	mov	r7, r0
	cmp	r0, #0
	beq	.L560
	movs	r3, #128
	ldr	r2, .L585+24
	str	r3, [sp]
	movs	r1, #96
	mov	r3, r9
	bl	snprintf
	ldr	r2, .L585+28
	mov	r8, r0
.L562:
	ldrsb	r3, [fp, r6]
	ldr	r1, .L585+32
	str	r3, [sp]
	ldr	r3, .L585+36
	add	r0, r7, r8
	cmp	r6, #0
	it	eq
	moveq	r3, r1
	movs	r1, #6
	bl	snprintf
	adds	r6, r6, #1
	cmp	r6, #128
	ldr	r2, .L585+28
	add	r8, r8, r0
	bne	.L562
	movs	r3, #10
	strb	r3, [r7, r8]
	ldr	r0, [r5, #36]
	bl	storage_file_alloc
	ldr	r1, .L585+40
	movs	r3, #16
	movs	r2, #2
	mov	r6, r0
	bl	storage_file_open
	cbz	r0, .L563
	add	r2, r8, #1
	mov	r1, r7
	mov	r0, r6
	bl	storage_file_write
.L563:
	mov	r0, r6
	bl	storage_file_close
	mov	r0, r6
	bl	storage_file_free
	mov	r0, r7
	bl	free
.L560:
	add	r1, sp, #24
	ldr	r0, [sp, #12]
	bl	ag_freq_text.constprop.0
	ldr	r1, .L585+44
	mov	r2, r0
	mov	r3, r10
	mov	r0, r5
	bl	ag_status
	b	.L546
.L586:
	.align	2
.L585:
	.word	.LC8
	.word	.LC9
	.word	-1023541248
	.word	0
	.word	.LC113
	.word	.LC10
	.word	.LC114
	.word	.LC115
	.word	.LC2
	.word	.LC112
	.word	.LC116
	.word	.LC117
	.size	ag_run_spectrum, .-ag_run_spectrum
	.section	.rodata.ag_click,"a"
	.align	2
	.type	ag_click, %object
	.size	ag_click, 16
ag_click:
	.word	message_note_a6
	.word	message_delay_10
	.word	message_sound_off
	.word	0
	.section	.rodata.ag_pins,"a"
	.align	2
	.type	ag_pins, %object
	.size	ag_pins, 32
ag_pins:
	.word	gpio_ext_pa7
	.word	gpio_ext_pa6
	.word	gpio_ext_pa4
	.word	gpio_ext_pb3
	.word	gpio_ext_pb2
	.word	gpio_ext_pc3
	.word	gpio_ext_pc1
	.word	gpio_ext_pc0
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC80:
	.ascii	"\000\000\000"
