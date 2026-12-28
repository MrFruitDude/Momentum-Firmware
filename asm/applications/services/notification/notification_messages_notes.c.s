@ Main firmware build of applications/services/notification/notification_messages_notes.c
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
	.file	"notification_messages_notes.c"
	.text
	.section	.text.notification_messages_notes_frequency_from_name,"ax",%progbits
	.align	1
	.global	notification_messages_notes_frequency_from_name
	.syntax unified
	.thumb
	.thumb_func
	.type	notification_messages_notes_frequency_from_name, %function
notification_messages_notes_frequency_from_name:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r7, .L17
	mov	r5, r7
	vpush.64	{d8}
	mov	r6, r0
	ldmia	r5!, {r0, r1, r2, r3}
	sub	sp, sp, #60
	add	r4, sp, #8
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	ldrh	r3, [r7, #48]	@ unaligned
	strh	r3, [sp, #4]	@ unaligned
	movs	r3, #0
	strb	r3, [sp, #6]
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L9
	ldr	r2, .L17+4
	ldrb	r1, [r2, r3]	@ zero_extendqisi2
	lsls	r1, r1, #30
	beq	.L9
	strb	r3, [sp, #4]
	ldrb	r3, [r6, #1]	@ zero_extendqisi2
	adds	r7, r6, #1
	cbz	r3, .L2
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	lsls	r2, r2, #30
	beq	.L2
	strb	r3, [sp, #5]
	adds	r7, r6, #2
.L2:
	add	r6, sp, #8
	movs	r5, #0
	mov	r4, #-1
.L4:
	ldr	r1, [r6], #4
	add	r0, sp, #4
	bl	strcasecmp
	cmp	r0, #0
	it	eq
	moveq	r4, r5
	adds	r5, r5, #1
	cmp	r5, #12
	bne	.L4
	adds	r3, r4, #1
	bne	.L5
.L7:
	vldr.32	s15, .L17+8
.L1:
	vmov.f32	s0, s15
	add	sp, sp, #60
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, pc}
.L9:
	mov	r7, r6
	b	.L2
.L5:
	movs	r3, #10
	add	r2, sp, #2
	movs	r1, #0
	mov	r0, r7
	bl	strint_to_uint16
	cmp	r0, #0
	bne	.L7
	ldrh	r3, [sp, #2]
	cmp	r3, #8
	bhi	.L7
	mla	r3, r5, r3, r4
	vmov	s1, r3	@ int
	vcvt.f32.s32	s1, s1
	vmov.f32	s15, #1.2e+1
	vdiv.f32	s1, s1, s15
	vmov.f32	s0, #2.0e+0
	bl	powf
	vldr.32	s15, .L17+12
	vldr.32	s16, .L17+16
	vmul.f32	s0, s0, s15
	vmul.f32	s0, s0, s16
	bl	roundf
	vdiv.f32	s15, s0, s16
	b	.L1
.L18:
	.align	2
.L17:
	.word	.LANCHOR0
	.word	_ctype_+1
	.word	0
	.word	1099091987
	.word	1120403456
	.size	notification_messages_notes_frequency_from_name, .-notification_messages_notes_frequency_from_name
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"c\000"
.LC1:
	.ascii	"cs\000"
.LC2:
	.ascii	"d\000"
.LC3:
	.ascii	"ds\000"
.LC4:
	.ascii	"e\000"
.LC5:
	.ascii	"f\000"
.LC6:
	.ascii	"fs\000"
.LC7:
	.ascii	"g\000"
.LC8:
	.ascii	"gs\000"
.LC9:
	.ascii	"a\000"
.LC10:
	.ascii	"as\000"
.LC11:
	.ascii	"b\000"
	.global	message_note_b8
	.section	.rodata.message_note_b8,"a"
	.align	2
	.type	message_note_b8, %object
	.size	message_note_b8, 16
message_note_b8:
	.byte	1
	.space	3
	.word	1173811466
	.word	1065353216
	.space	4
	.global	message_note_as8
	.section	.rodata.message_note_as8,"a"
	.align	2
	.type	message_note_as8, %object
	.size	message_note_as8, 16
message_note_as8:
	.byte	1
	.space	3
	.word	1172903158
	.word	1065353216
	.space	4
	.global	message_note_a8
	.section	.rodata.message_note_a8,"a"
	.align	2
	.type	message_note_a8, %object
	.size	message_note_a8, 16
message_note_a8:
	.byte	1
	.space	3
	.word	1172045824
	.word	1065353216
	.space	4
	.global	message_note_gs8
	.section	.rodata.message_note_gs8,"a"
	.align	2
	.type	message_note_gs8, %object
	.size	message_note_gs8, 16
message_note_gs8:
	.byte	1
	.space	3
	.word	1171236618
	.word	1065353216
	.space	4
	.global	message_note_g8
	.section	.rodata.message_note_g8,"a"
	.align	2
	.type	message_note_g8, %object
	.size	message_note_g8, 16
message_note_g8:
	.byte	1
	.space	3
	.word	1170472817
	.word	1065353216
	.space	4
	.global	message_note_fs8
	.section	.rodata.message_note_fs8,"a"
	.align	2
	.type	message_note_fs8, %object
	.size	message_note_fs8, 16
message_note_fs8:
	.byte	1
	.space	3
	.word	1169751880
	.word	1065353216
	.space	4
	.global	message_note_f8
	.section	.rodata.message_note_f8,"a"
	.align	2
	.type	message_note_f8, %object
	.size	message_note_f8, 16
message_note_f8:
	.byte	1
	.space	3
	.word	1169071411
	.word	1065353216
	.space	4
	.global	message_note_e8
	.section	.rodata.message_note_e8,"a"
	.align	2
	.type	message_note_e8, %object
	.size	message_note_e8, 16
message_note_e8:
	.byte	1
	.space	3
	.word	1168429138
	.word	1065353216
	.space	4
	.global	message_note_ds8
	.section	.rodata.message_note_ds8,"a"
	.align	2
	.type	message_note_ds8, %object
	.size	message_note_ds8, 16
message_note_ds8:
	.byte	1
	.space	3
	.word	1167822909
	.word	1065353216
	.space	4
	.global	message_note_d8
	.section	.rodata.message_note_d8,"a"
	.align	2
	.type	message_note_d8, %object
	.size	message_note_d8, 16
message_note_d8:
	.byte	1
	.space	3
	.word	1167250719
	.word	1065353216
	.space	4
	.global	message_note_cs8
	.section	.rodata.message_note_cs8,"a"
	.align	2
	.type	message_note_cs8, %object
	.size	message_note_cs8, 16
message_note_cs8:
	.byte	1
	.space	3
	.word	1166710620
	.word	1065353216
	.space	4
	.global	message_note_c8
	.section	.rodata.message_note_c8,"a"
	.align	2
	.type	message_note_c8, %object
	.size	message_note_c8, 16
message_note_c8:
	.byte	1
	.space	3
	.word	1166200852
	.word	1065353216
	.space	4
	.global	message_note_b7
	.section	.rodata.message_note_b7,"a"
	.align	2
	.type	message_note_b7, %object
	.size	message_note_b7, 16
message_note_b7:
	.byte	1
	.space	3
	.word	1165422879
	.word	1065353216
	.space	4
	.global	message_note_as7
	.section	.rodata.message_note_as7,"a"
	.align	2
	.type	message_note_as7, %object
	.size	message_note_as7, 16
message_note_as7:
	.byte	1
	.space	3
	.word	1164514550
	.word	1065353216
	.space	4
	.global	message_note_a7
	.section	.rodata.message_note_a7,"a"
	.align	2
	.type	message_note_a7, %object
	.size	message_note_a7, 16
message_note_a7:
	.byte	1
	.space	3
	.word	1163657216
	.word	1065353216
	.space	4
	.global	message_note_gs7
	.section	.rodata.message_note_gs7,"a"
	.align	2
	.type	message_note_gs7, %object
	.size	message_note_gs7, 16
message_note_gs7:
	.byte	1
	.space	3
	.word	1162848010
	.word	1065353216
	.space	4
	.global	message_note_g7
	.section	.rodata.message_note_g7,"a"
	.align	2
	.type	message_note_g7, %object
	.size	message_note_g7, 16
message_note_g7:
	.byte	1
	.space	3
	.word	1162084188
	.word	1065353216
	.space	4
	.global	message_note_fs7
	.section	.rodata.message_note_fs7,"a"
	.align	2
	.type	message_note_fs7, %object
	.size	message_note_fs7, 16
message_note_fs7:
	.byte	1
	.space	3
	.word	1161363292
	.word	1065353216
	.space	4
	.global	message_note_f7
	.section	.rodata.message_note_f7,"a"
	.align	2
	.type	message_note_f7, %object
	.size	message_note_f7, 16
message_note_f7:
	.byte	1
	.space	3
	.word	1160682824
	.word	1065353216
	.space	4
	.global	message_note_e7
	.section	.rodata.message_note_e7,"a"
	.align	2
	.type	message_note_e7, %object
	.size	message_note_e7, 16
message_note_e7:
	.byte	1
	.space	3
	.word	1160040530
	.word	1065353216
	.space	4
	.global	message_note_ds7
	.section	.rodata.message_note_ds7,"a"
	.align	2
	.type	message_note_ds7, %object
	.size	message_note_ds7, 16
message_note_ds7:
	.byte	1
	.space	3
	.word	1159434322
	.word	1065353216
	.space	4
	.global	message_note_d7
	.section	.rodata.message_note_d7,"a"
	.align	2
	.type	message_note_d7, %object
	.size	message_note_d7, 16
message_note_d7:
	.byte	1
	.space	3
	.word	1158862111
	.word	1065353216
	.space	4
	.global	message_note_cs7
	.section	.rodata.message_note_cs7,"a"
	.align	2
	.type	message_note_cs7, %object
	.size	message_note_cs7, 16
message_note_cs7:
	.byte	1
	.space	3
	.word	1158322012
	.word	1065353216
	.space	4
	.global	message_note_c7
	.section	.rodata.message_note_c7,"a"
	.align	2
	.type	message_note_c7, %object
	.size	message_note_c7, 16
message_note_c7:
	.byte	1
	.space	3
	.word	1157812224
	.word	1065353216
	.space	4
	.global	message_note_b6
	.section	.rodata.message_note_b6,"a"
	.align	2
	.type	message_note_b6, %object
	.size	message_note_b6, 16
message_note_b6:
	.byte	1
	.space	3
	.word	1157034230
	.word	1065353216
	.space	4
	.global	message_note_as6
	.section	.rodata.message_note_as6,"a"
	.align	2
	.type	message_note_as6, %object
	.size	message_note_as6, 16
message_note_as6:
	.byte	1
	.space	3
	.word	1156125983
	.word	1065353216
	.space	4
	.global	message_note_a6
	.section	.rodata.message_note_a6,"a"
	.align	2
	.type	message_note_a6, %object
	.size	message_note_a6, 16
message_note_a6:
	.byte	1
	.space	3
	.word	1155268608
	.word	1065353216
	.space	4
	.global	message_note_gs6
	.section	.rodata.message_note_gs6,"a"
	.align	2
	.type	message_note_gs6, %object
	.size	message_note_gs6, 16
message_note_gs6:
	.byte	1
	.space	3
	.word	1154459402
	.word	1065353216
	.space	4
	.global	message_note_g6
	.section	.rodata.message_note_g6,"a"
	.align	2
	.type	message_note_g6, %object
	.size	message_note_g6, 16
message_note_g6:
	.byte	1
	.space	3
	.word	1153695580
	.word	1065353216
	.space	4
	.global	message_note_fs6
	.section	.rodata.message_note_fs6,"a"
	.align	2
	.type	message_note_fs6, %object
	.size	message_note_fs6, 16
message_note_fs6:
	.byte	1
	.space	3
	.word	1152974684
	.word	1065353216
	.space	4
	.global	message_note_f6
	.section	.rodata.message_note_f6,"a"
	.align	2
	.type	message_note_f6, %object
	.size	message_note_f6, 16
message_note_f6:
	.byte	1
	.space	3
	.word	1152294175
	.word	1065353216
	.space	4
	.global	message_note_e6
	.section	.rodata.message_note_e6,"a"
	.align	2
	.type	message_note_e6, %object
	.size	message_note_e6, 16
message_note_e6:
	.byte	1
	.space	3
	.word	1151651922
	.word	1065353216
	.space	4
	.global	message_note_ds6
	.section	.rodata.message_note_ds6,"a"
	.align	2
	.type	message_note_ds6, %object
	.size	message_note_ds6, 16
message_note_ds6:
	.byte	1
	.space	3
	.word	1151045714
	.word	1065353216
	.space	4
	.global	message_note_d6
	.section	.rodata.message_note_d6,"a"
	.align	2
	.type	message_note_d6, %object
	.size	message_note_d6, 16
message_note_d6:
	.byte	1
	.space	3
	.word	1150473503
	.word	1065353216
	.space	4
	.global	message_note_cs6
	.section	.rodata.message_note_cs6,"a"
	.align	2
	.type	message_note_cs6, %object
	.size	message_note_cs6, 16
message_note_cs6:
	.byte	1
	.space	3
	.word	1149933404
	.word	1065353216
	.space	4
	.global	message_note_c6
	.section	.rodata.message_note_c6,"a"
	.align	2
	.type	message_note_c6, %object
	.size	message_note_c6, 16
message_note_c6:
	.byte	1
	.space	3
	.word	1149423616
	.word	1065353216
	.space	4
	.global	message_note_b5
	.section	.rodata.message_note_b5,"a"
	.align	2
	.type	message_note_b5, %object
	.size	message_note_b5, 16
message_note_b5:
	.byte	1
	.space	3
	.word	1148645704
	.word	1065353216
	.space	4
	.global	message_note_as5
	.section	.rodata.message_note_as5,"a"
	.align	2
	.type	message_note_as5, %object
	.size	message_note_as5, 16
message_note_as5:
	.byte	1
	.space	3
	.word	1147737375
	.word	1065353216
	.space	4
	.global	message_note_a5
	.section	.rodata.message_note_a5,"a"
	.align	2
	.type	message_note_a5, %object
	.size	message_note_a5, 16
message_note_a5:
	.byte	1
	.space	3
	.word	1146880000
	.word	1065353216
	.space	4
	.global	message_note_gs5
	.section	.rodata.message_note_gs5,"a"
	.align	2
	.type	message_note_gs5, %object
	.size	message_note_gs5, 16
message_note_gs5:
	.byte	1
	.space	3
	.word	1146070794
	.word	1065353216
	.space	4
	.global	message_note_g5
	.section	.rodata.message_note_g5,"a"
	.align	2
	.type	message_note_g5, %object
	.size	message_note_g5, 16
message_note_g5:
	.byte	1
	.space	3
	.word	1145306972
	.word	1065353216
	.space	4
	.global	message_note_fs5
	.section	.rodata.message_note_fs5,"a"
	.align	2
	.type	message_note_fs5, %object
	.size	message_note_fs5, 16
message_note_fs5:
	.byte	1
	.space	3
	.word	1144586076
	.word	1065353216
	.space	4
	.global	message_note_f5
	.section	.rodata.message_note_f5,"a"
	.align	2
	.type	message_note_f5, %object
	.size	message_note_f5, 16
message_note_f5:
	.byte	1
	.space	3
	.word	1143905649
	.word	1065353216
	.space	4
	.global	message_note_e5
	.section	.rodata.message_note_e5,"a"
	.align	2
	.type	message_note_e5, %object
	.size	message_note_e5, 16
message_note_e5:
	.byte	1
	.space	3
	.word	1143263396
	.word	1065353216
	.space	4
	.global	message_note_ds5
	.section	.rodata.message_note_ds5,"a"
	.align	2
	.type	message_note_ds5, %object
	.size	message_note_ds5, 16
message_note_ds5:
	.byte	1
	.space	3
	.word	1142657024
	.word	1065353216
	.space	4
	.global	message_note_d5
	.section	.rodata.message_note_d5,"a"
	.align	2
	.type	message_note_d5, %object
	.size	message_note_d5, 16
message_note_d5:
	.byte	1
	.space	3
	.word	1142084895
	.word	1065353216
	.space	4
	.global	message_note_cs5
	.section	.rodata.message_note_cs5,"a"
	.align	2
	.type	message_note_cs5, %object
	.size	message_note_cs5, 16
message_note_cs5:
	.byte	1
	.space	3
	.word	1141544878
	.word	1065353216
	.space	4
	.global	message_note_c5
	.section	.rodata.message_note_c5,"a"
	.align	2
	.type	message_note_c5, %object
	.size	message_note_c5, 16
message_note_c5:
	.byte	1
	.space	3
	.word	1141035008
	.word	1065353216
	.space	4
	.global	message_note_b4
	.section	.rodata.message_note_b4,"a"
	.align	2
	.type	message_note_b4, %object
	.size	message_note_b4, 16
message_note_b4:
	.byte	1
	.space	3
	.word	1140256932
	.word	1065353216
	.space	4
	.global	message_note_as4
	.section	.rodata.message_note_as4,"a"
	.align	2
	.type	message_note_as4, %object
	.size	message_note_as4, 16
message_note_as4:
	.byte	1
	.space	3
	.word	1139348603
	.word	1065353216
	.space	4
	.global	message_note_a4
	.section	.rodata.message_note_a4,"a"
	.align	2
	.type	message_note_a4, %object
	.size	message_note_a4, 16
message_note_a4:
	.byte	1
	.space	3
	.word	1138491392
	.word	1065353216
	.space	4
	.global	message_note_gs4
	.section	.rodata.message_note_gs4,"a"
	.align	2
	.type	message_note_gs4, %object
	.size	message_note_gs4, 16
message_note_gs4:
	.byte	1
	.space	3
	.word	1137682022
	.word	1065353216
	.space	4
	.global	message_note_g4
	.section	.rodata.message_note_g4,"a"
	.align	2
	.type	message_note_g4, %object
	.size	message_note_g4, 16
message_note_g4:
	.byte	1
	.space	3
	.word	1136918528
	.word	1065353216
	.space	4
	.global	message_note_fs4
	.section	.rodata.message_note_fs4,"a"
	.align	2
	.type	message_note_fs4, %object
	.size	message_note_fs4, 16
message_note_fs4:
	.byte	1
	.space	3
	.word	1136197304
	.word	1065353216
	.space	4
	.global	message_note_f4
	.section	.rodata.message_note_f4,"a"
	.align	2
	.type	message_note_f4, %object
	.size	message_note_f4, 16
message_note_f4:
	.byte	1
	.space	3
	.word	1135517041
	.word	1065353216
	.space	4
	.global	message_note_e4
	.section	.rodata.message_note_e4,"a"
	.align	2
	.type	message_note_e4, %object
	.size	message_note_e4, 16
message_note_e4:
	.byte	1
	.space	3
	.word	1134874788
	.word	1065353216
	.space	4
	.global	message_note_ds4
	.section	.rodata.message_note_ds4,"a"
	.align	2
	.type	message_note_ds4, %object
	.size	message_note_ds4, 16
message_note_ds4:
	.byte	1
	.space	3
	.word	1134268580
	.word	1065353216
	.space	4
	.global	message_note_d4
	.section	.rodata.message_note_d4,"a"
	.align	2
	.type	message_note_d4, %object
	.size	message_note_d4, 16
message_note_d4:
	.byte	1
	.space	3
	.word	1133696123
	.word	1065353216
	.space	4
	.global	message_note_cs4
	.section	.rodata.message_note_cs4,"a"
	.align	2
	.type	message_note_cs4, %object
	.size	message_note_cs4, 16
message_note_cs4:
	.byte	1
	.space	3
	.word	1133156106
	.word	1065353216
	.space	4
	.global	message_note_c4
	.section	.rodata.message_note_c4,"a"
	.align	2
	.type	message_note_c4, %object
	.size	message_note_c4, 16
message_note_c4:
	.byte	1
	.space	3
	.word	1132646564
	.word	1065353216
	.space	4
	.global	message_note_b3
	.section	.rodata.message_note_b3,"a"
	.align	2
	.type	message_note_b3, %object
	.size	message_note_b3, 16
message_note_b3:
	.byte	1
	.space	3
	.word	1131868324
	.word	1065353216
	.space	4
	.global	message_note_as3
	.section	.rodata.message_note_as3,"a"
	.align	2
	.type	message_note_as3, %object
	.size	message_note_as3, 16
message_note_as3:
	.byte	1
	.space	3
	.word	1130959995
	.word	1065353216
	.space	4
	.global	message_note_a3
	.section	.rodata.message_note_a3,"a"
	.align	2
	.type	message_note_a3, %object
	.size	message_note_a3, 16
message_note_a3:
	.byte	1
	.space	3
	.word	1130102784
	.word	1065353216
	.space	4
	.global	message_note_gs3
	.section	.rodata.message_note_gs3,"a"
	.align	2
	.type	message_note_gs3, %object
	.size	message_note_gs3, 16
message_note_gs3:
	.byte	1
	.space	3
	.word	1129293414
	.word	1065353216
	.space	4
	.global	message_note_g3
	.section	.rodata.message_note_g3,"a"
	.align	2
	.type	message_note_g3, %object
	.size	message_note_g3, 16
message_note_g3:
	.byte	1
	.space	3
	.word	1128529920
	.word	1065353216
	.space	4
	.global	message_note_fs3
	.section	.rodata.message_note_fs3,"a"
	.align	2
	.type	message_note_fs3, %object
	.size	message_note_fs3, 16
message_note_fs3:
	.byte	1
	.space	3
	.word	1127809024
	.word	1065353216
	.space	4
	.global	message_note_f3
	.section	.rodata.message_note_f3,"a"
	.align	2
	.type	message_note_f3, %object
	.size	message_note_f3, 16
message_note_f3:
	.byte	1
	.space	3
	.word	1127128105
	.word	1065353216
	.space	4
	.global	message_note_e3
	.section	.rodata.message_note_e3,"a"
	.align	2
	.type	message_note_e3, %object
	.size	message_note_e3, 16
message_note_e3:
	.byte	1
	.space	3
	.word	1126485852
	.word	1065353216
	.space	4
	.global	message_note_ds3
	.section	.rodata.message_note_ds3,"a"
	.align	2
	.type	message_note_ds3, %object
	.size	message_note_ds3, 16
message_note_ds3:
	.byte	1
	.space	3
	.word	1125879644
	.word	1065353216
	.space	4
	.global	message_note_d3
	.section	.rodata.message_note_d3,"a"
	.align	2
	.type	message_note_d3, %object
	.size	message_note_d3, 16
message_note_d3:
	.byte	1
	.space	3
	.word	1125307515
	.word	1065353216
	.space	4
	.global	message_note_cs3
	.section	.rodata.message_note_cs3,"a"
	.align	2
	.type	message_note_cs3, %object
	.size	message_note_cs3, 16
message_note_cs3:
	.byte	1
	.space	3
	.word	1124767498
	.word	1065353216
	.space	4
	.global	message_note_c3
	.section	.rodata.message_note_c3,"a"
	.align	2
	.type	message_note_c3, %object
	.size	message_note_c3, 16
message_note_c3:
	.byte	1
	.space	3
	.word	1124257628
	.word	1065353216
	.space	4
	.global	message_note_b2
	.section	.rodata.message_note_b2,"a"
	.align	2
	.type	message_note_b2, %object
	.size	message_note_b2, 16
message_note_b2:
	.byte	1
	.space	3
	.word	1123479716
	.word	1065353216
	.space	4
	.global	message_note_as2
	.section	.rodata.message_note_as2,"a"
	.align	2
	.type	message_note_as2, %object
	.size	message_note_as2, 16
message_note_as2:
	.byte	1
	.space	3
	.word	1122571387
	.word	1065353216
	.space	4
	.global	message_note_a2
	.section	.rodata.message_note_a2,"a"
	.align	2
	.type	message_note_a2, %object
	.size	message_note_a2, 16
message_note_a2:
	.byte	1
	.space	3
	.word	1121714176
	.word	1065353216
	.space	4
	.global	message_note_gs2
	.section	.rodata.message_note_gs2,"a"
	.align	2
	.type	message_note_gs2, %object
	.size	message_note_gs2, 16
message_note_gs2:
	.byte	1
	.space	3
	.word	1120905462
	.word	1065353216
	.space	4
	.global	message_note_g2
	.section	.rodata.message_note_g2,"a"
	.align	2
	.type	message_note_g2, %object
	.size	message_note_g2, 16
message_note_g2:
	.byte	1
	.space	3
	.word	1120141312
	.word	1065353216
	.space	4
	.global	message_note_fs2
	.section	.rodata.message_note_fs2,"a"
	.align	2
	.type	message_note_fs2, %object
	.size	message_note_fs2, 16
message_note_fs2:
	.byte	1
	.space	3
	.word	1119420416
	.word	1065353216
	.space	4
	.global	message_note_f2
	.section	.rodata.message_note_f2,"a"
	.align	2
	.type	message_note_f2, %object
	.size	message_note_f2, 16
message_note_f2:
	.byte	1
	.space	3
	.word	1118740152
	.word	1065353216
	.space	4
	.global	message_note_e2
	.section	.rodata.message_note_e2,"a"
	.align	2
	.type	message_note_e2, %object
	.size	message_note_e2, 16
message_note_e2:
	.byte	1
	.space	3
	.word	1118097900
	.word	1065353216
	.space	4
	.global	message_note_ds2
	.section	.rodata.message_note_ds2,"a"
	.align	2
	.type	message_note_ds2, %object
	.size	message_note_ds2, 16
message_note_ds2:
	.byte	1
	.space	3
	.word	1117491036
	.word	1065353216
	.space	4
	.global	message_note_d2
	.section	.rodata.message_note_d2,"a"
	.align	2
	.type	message_note_d2, %object
	.size	message_note_d2, 16
message_note_d2:
	.byte	1
	.space	3
	.word	1116919562
	.word	1065353216
	.space	4
	.global	message_note_cs2
	.section	.rodata.message_note_cs2,"a"
	.align	2
	.type	message_note_cs2, %object
	.size	message_note_cs2, 16
message_note_cs2:
	.byte	1
	.space	3
	.word	1116379546
	.word	1065353216
	.space	4
	.global	message_note_c2
	.section	.rodata.message_note_c2,"a"
	.align	2
	.type	message_note_c2, %object
	.size	message_note_c2, 16
message_note_c2:
	.byte	1
	.space	3
	.word	1115869676
	.word	1065353216
	.space	4
	.global	message_note_b1
	.section	.rodata.message_note_b1,"a"
	.align	2
	.type	message_note_b1, %object
	.size	message_note_b1, 16
message_note_b1:
	.byte	1
	.space	3
	.word	1115092419
	.word	1065353216
	.space	4
	.global	message_note_as1
	.section	.rodata.message_note_as1,"a"
	.align	2
	.type	message_note_as1, %object
	.size	message_note_as1, 16
message_note_as1:
	.byte	1
	.space	3
	.word	1114182779
	.word	1065353216
	.space	4
	.global	message_note_a1
	.section	.rodata.message_note_a1,"a"
	.align	2
	.type	message_note_a1, %object
	.size	message_note_a1, 16
message_note_a1:
	.byte	1
	.space	3
	.word	1113325568
	.word	1065353216
	.space	4
	.global	message_note_gs1
	.section	.rodata.message_note_gs1,"a"
	.align	2
	.type	message_note_gs1, %object
	.size	message_note_gs1, 16
message_note_gs1:
	.byte	1
	.space	3
	.word	1112515543
	.word	1065353216
	.space	4
	.global	message_note_g1
	.section	.rodata.message_note_g1,"a"
	.align	2
	.type	message_note_g1, %object
	.size	message_note_g1, 16
message_note_g1:
	.byte	1
	.space	3
	.word	1111752704
	.word	1065353216
	.space	4
	.global	message_note_fs1
	.section	.rodata.message_note_fs1,"a"
	.align	2
	.type	message_note_fs1, %object
	.size	message_note_fs1, 16
message_note_fs1:
	.byte	1
	.space	3
	.word	1111031808
	.word	1065353216
	.space	4
	.global	message_note_f1
	.section	.rodata.message_note_f1,"a"
	.align	2
	.type	message_note_f1, %object
	.size	message_note_f1, 16
message_note_f1:
	.byte	1
	.space	3
	.word	1110350234
	.word	1065353216
	.space	4
	.global	message_note_e1
	.section	.rodata.message_note_e1,"a"
	.align	2
	.type	message_note_e1, %object
	.size	message_note_e1, 16
message_note_e1:
	.byte	1
	.space	3
	.word	1109707981
	.word	1065353216
	.space	4
	.global	message_note_ds1
	.section	.rodata.message_note_ds1,"a"
	.align	2
	.type	message_note_ds1, %object
	.size	message_note_ds1, 16
message_note_ds1:
	.byte	1
	.space	3
	.word	1109102428
	.word	1065353216
	.space	4
	.global	message_note_d1
	.section	.rodata.message_note_d1,"a"
	.align	2
	.type	message_note_d1, %object
	.size	message_note_d1, 16
message_note_d1:
	.byte	1
	.space	3
	.word	1108530954
	.word	1065353216
	.space	4
	.global	message_note_cs1
	.section	.rodata.message_note_cs1,"a"
	.align	2
	.type	message_note_cs1, %object
	.size	message_note_cs1, 16
message_note_cs1:
	.byte	1
	.space	3
	.word	1107990938
	.word	1065353216
	.space	4
	.global	message_note_c1
	.section	.rodata.message_note_c1,"a"
	.align	2
	.type	message_note_c1, %object
	.size	message_note_c1, 16
message_note_c1:
	.byte	1
	.space	3
	.word	1107479757
	.word	1065353216
	.space	4
	.global	message_note_b0
	.section	.rodata.message_note_b0,"a"
	.align	2
	.type	message_note_b0, %object
	.size	message_note_b0, 16
message_note_b0:
	.byte	1
	.space	3
	.word	1106703811
	.word	1065353216
	.space	4
	.global	message_note_as0
	.section	.rodata.message_note_as0,"a"
	.align	2
	.type	message_note_as0, %object
	.size	message_note_as0, 16
message_note_as0:
	.byte	1
	.space	3
	.word	1105796792
	.word	1065353216
	.space	4
	.global	message_note_a0
	.section	.rodata.message_note_a0,"a"
	.align	2
	.type	message_note_a0, %object
	.size	message_note_a0, 16
message_note_a0:
	.byte	1
	.space	3
	.word	1104936960
	.word	1065353216
	.space	4
	.global	message_note_gs0
	.section	.rodata.message_note_gs0,"a"
	.align	2
	.type	message_note_gs0, %object
	.size	message_note_gs0, 16
message_note_gs0:
	.byte	1
	.space	3
	.word	1104129556
	.word	1065353216
	.space	4
	.global	message_note_g0
	.section	.rodata.message_note_g0,"a"
	.align	2
	.type	message_note_g0, %object
	.size	message_note_g0, 16
message_note_g0:
	.byte	1
	.space	3
	.word	1103364096
	.word	1065353216
	.space	4
	.global	message_note_fs0
	.section	.rodata.message_note_fs0,"a"
	.align	2
	.type	message_note_fs0, %object
	.size	message_note_fs0, 16
message_note_fs0:
	.byte	1
	.space	3
	.word	1102640579
	.word	1065353216
	.space	4
	.global	message_note_f0
	.section	.rodata.message_note_f0,"a"
	.align	2
	.type	message_note_f0, %object
	.size	message_note_f0, 16
message_note_f0:
	.byte	1
	.space	3
	.word	1101964247
	.word	1065353216
	.space	4
	.global	message_note_e0
	.section	.rodata.message_note_e0,"a"
	.align	2
	.type	message_note_e0, %object
	.size	message_note_e0, 16
message_note_e0:
	.byte	1
	.space	3
	.word	1101319373
	.word	1065353216
	.space	4
	.global	message_note_ds0
	.section	.rodata.message_note_ds0,"a"
	.align	2
	.type	message_note_ds0, %object
	.size	message_note_ds0, 16
message_note_ds0:
	.byte	1
	.space	3
	.word	1100716442
	.word	1065353216
	.space	4
	.global	message_note_d0
	.section	.rodata.message_note_d0,"a"
	.align	2
	.type	message_note_d0, %object
	.size	message_note_d0, 16
message_note_d0:
	.byte	1
	.space	3
	.word	1100139725
	.word	1065353216
	.space	4
	.global	message_note_cs0
	.section	.rodata.message_note_cs0,"a"
	.align	2
	.type	message_note_cs0, %object
	.size	message_note_cs0, 16
message_note_cs0:
	.byte	1
	.space	3
	.word	1099599708
	.word	1065353216
	.space	4
	.global	message_note_c0
	.section	.rodata.message_note_c0,"a"
	.align	2
	.type	message_note_c0, %object
	.size	message_note_c0, 16
message_note_c0:
	.byte	1
	.space	3
	.word	1099091149
	.word	1065353216
	.space	4
	.global	message_click
	.section	.rodata.message_click,"a"
	.align	2
	.type	message_click, %object
	.size	message_click, 16
message_click:
	.byte	1
	.space	3
	.word	1065353216
	.word	1065353216
	.space	4
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC13:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
.LC14:
	.ascii	"\000\000"
	.space	1
