@ Main firmware build of lib/fatfs/option/unicode.c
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
	.file	"unicode.c"
	.text
	.section	.text.ff_convert,"ax",%progbits
	.align	1
	.global	ff_convert
	.syntax unified
	.thumb
	.thumb_func
	.type	ff_convert, %function
ff_convert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #127
	bls	.L2
	cbz	r1, .L3
	cmp	r0, #255
	bhi	.L7
	ldr	r3, .L9
	subs	r0, r0, #128
	ldrh	r0, [r3, r0, lsl #1]
	bx	lr
.L3:
	ldr	r3, .L9
.L5:
	ldrh	r2, [r3], #2
	cmp	r2, r0
	beq	.L4
	adds	r1, r1, #1
	cmp	r1, #128
	bne	.L5
.L6:
	adds	r1, r1, #128
	uxtb	r0, r1
	bx	lr
.L4:
	uxth	r1, r1
	b	.L6
.L7:
	movs	r0, #0
.L2:
	bx	lr
.L10:
	.align	2
.L9:
	.word	Tbl
	.size	ff_convert, .-ff_convert
	.section	.text.ff_wtoupper,"ax",%progbits
	.align	1
	.global	ff_wtoupper
	.syntax unified
	.thumb
	.thumb_func
	.type	ff_wtoupper, %function
ff_wtoupper:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L34
	ldr	r2, .L34+4
	cmp	r0, #4096
	it	cs
	movcs	r3, r2
.L26:
	adds	r1, r3, #4
.L25:
	ldrh	r3, [r1, #-4]
	mov	r2, r1
	cbz	r3, .L13
	cmp	r0, r3
	bcc	.L13
	ldrh	r4, [r1, #-2]
	lsrs	r5, r4, #8
	uxtb	r6, r4
	uxtab	r4, r3, r4
	cmp	r0, r4
	bge	.L14
	cmp	r5, #8
	bhi	.L13
	tbb	[pc, r5]
.L16:
	.byte	(.L24-.L16)/2
	.byte	(.L23-.L16)/2
	.byte	(.L22-.L16)/2
	.byte	(.L21-.L16)/2
	.byte	(.L20-.L16)/2
	.byte	(.L19-.L16)/2
	.byte	(.L18-.L16)/2
	.byte	(.L17-.L16)/2
	.byte	(.L15-.L16)/2
	.p2align 1
.L24:
	subs	r0, r0, r3
	ldrh	r0, [r1, r0, lsl #1]
.L13:
	pop	{r4, r5, r6, pc}
.L23:
	subs	r3, r0, r3
	and	r3, r3, #1
	subs	r0, r0, r3
.L33:
	uxth	r0, r0
	b	.L13
.L22:
	subs	r0, r0, #16
	b	.L33
.L21:
	subs	r0, r0, #32
	b	.L33
.L20:
	subs	r0, r0, #48
	b	.L33
.L19:
	subs	r0, r0, #26
	b	.L33
.L18:
	adds	r0, r0, #8
	b	.L33
.L17:
	subs	r0, r0, #80
	b	.L33
.L15:
	sub	r0, r0, #7264
	b	.L33
.L14:
	adds	r1, r1, #4
	cmp	r5, #0
	bne	.L25
	add	r3, r2, r6, lsl #1
	b	.L26
.L35:
	.align	2
.L34:
	.word	cvt1.1
	.word	cvt2.0
	.size	ff_wtoupper, .-ff_wtoupper
	.section	.rodata.cvt2.0,"a"
	.align	1
	.type	cvt2.0, %object
	.size	cvt2.0, 188
cvt2.0:
	.short	7549
	.short	1
	.short	11363
	.short	7680
	.short	406
	.short	7840
	.short	346
	.short	7936
	.short	1544
	.short	7952
	.short	1542
	.short	7968
	.short	1544
	.short	7984
	.short	1544
	.short	8000
	.short	1542
	.short	8017
	.short	7
	.short	8025
	.short	8018
	.short	8027
	.short	8020
	.short	8029
	.short	8022
	.short	8031
	.short	8032
	.short	1544
	.short	8048
	.short	14
	.short	8122
	.short	8123
	.short	8136
	.short	8137
	.short	8138
	.short	8139
	.short	8154
	.short	8155
	.short	8184
	.short	8185
	.short	8170
	.short	8171
	.short	8186
	.short	8187
	.short	8064
	.short	1544
	.short	8080
	.short	1544
	.short	8096
	.short	1544
	.short	8112
	.short	4
	.short	8120
	.short	8121
	.short	8114
	.short	8124
	.short	8140
	.short	1
	.short	8131
	.short	8144
	.short	1538
	.short	8160
	.short	1538
	.short	8165
	.short	1
	.short	8172
	.short	8178
	.short	1
	.short	8188
	.short	8526
	.short	1
	.short	8498
	.short	8560
	.short	528
	.short	8580
	.short	1
	.short	8579
	.short	9424
	.short	1306
	.short	11312
	.short	1071
	.short	11360
	.short	258
	.short	11367
	.short	262
	.short	11381
	.short	258
	.short	11392
	.short	356
	.short	11520
	.short	2086
	.short	-191
	.short	794
	.short	0
	.section	.rodata.cvt1.1,"a"
	.align	1
	.type	cvt1.1, %object
	.size	cvt1.1, 498
cvt1.1:
	.short	97
	.short	794
	.short	224
	.short	791
	.short	248
	.short	775
	.short	255
	.short	1
	.short	376
	.short	256
	.short	304
	.short	306
	.short	262
	.short	313
	.short	272
	.short	330
	.short	302
	.short	377
	.short	262
	.short	384
	.short	77
	.short	579
	.short	385
	.short	386
	.short	386
	.short	388
	.short	388
	.short	390
	.short	391
	.short	391
	.short	393
	.short	394
	.short	395
	.short	395
	.short	397
	.short	398
	.short	399
	.short	400
	.short	401
	.short	401
	.short	403
	.short	404
	.short	502
	.short	406
	.short	407
	.short	408
	.short	408
	.short	573
	.short	411
	.short	412
	.short	413
	.short	544
	.short	415
	.short	416
	.short	416
	.short	418
	.short	418
	.short	420
	.short	420
	.short	422
	.short	423
	.short	423
	.short	425
	.short	426
	.short	427
	.short	428
	.short	428
	.short	430
	.short	431
	.short	431
	.short	433
	.short	434
	.short	435
	.short	435
	.short	437
	.short	437
	.short	439
	.short	440
	.short	440
	.short	442
	.short	443
	.short	444
	.short	444
	.short	446
	.short	503
	.short	448
	.short	449
	.short	450
	.short	451
	.short	452
	.short	453
	.short	452
	.short	455
	.short	456
	.short	455
	.short	458
	.short	459
	.short	458
	.short	461
	.short	272
	.short	477
	.short	1
	.short	398
	.short	478
	.short	274
	.short	499
	.short	3
	.short	497
	.short	500
	.short	500
	.short	504
	.short	296
	.short	546
	.short	274
	.short	570
	.short	9
	.short	11365
	.short	571
	.short	571
	.short	573
	.short	11366
	.short	575
	.short	576
	.short	577
	.short	577
	.short	582
	.short	266
	.short	595
	.short	64
	.short	385
	.short	390
	.short	597
	.short	393
	.short	394
	.short	600
	.short	399
	.short	602
	.short	400
	.short	604
	.short	605
	.short	606
	.short	607
	.short	403
	.short	609
	.short	610
	.short	404
	.short	612
	.short	613
	.short	614
	.short	615
	.short	407
	.short	406
	.short	618
	.short	11362
	.short	620
	.short	621
	.short	622
	.short	412
	.short	624
	.short	625
	.short	413
	.short	627
	.short	628
	.short	415
	.short	630
	.short	631
	.short	632
	.short	633
	.short	634
	.short	635
	.short	636
	.short	11364
	.short	638
	.short	639
	.short	422
	.short	641
	.short	642
	.short	425
	.short	644
	.short	645
	.short	646
	.short	647
	.short	430
	.short	580
	.short	433
	.short	434
	.short	581
	.short	653
	.short	654
	.short	655
	.short	656
	.short	657
	.short	439
	.short	891
	.short	3
	.short	1021
	.short	1022
	.short	1023
	.short	940
	.short	4
	.short	902
	.short	904
	.short	905
	.short	906
	.short	945
	.short	785
	.short	962
	.short	2
	.short	931
	.short	931
	.short	964
	.short	776
	.short	972
	.short	3
	.short	908
	.short	910
	.short	911
	.short	984
	.short	280
	.short	1010
	.short	10
	.short	1017
	.short	1011
	.short	1012
	.short	1013
	.short	1014
	.short	1015
	.short	1015
	.short	1017
	.short	1018
	.short	1018
	.short	1072
	.short	800
	.short	1104
	.short	1808
	.short	1120
	.short	290
	.short	1162
	.short	310
	.short	1217
	.short	270
	.short	1231
	.short	1
	.short	1216
	.short	1232
	.short	324
	.short	1377
	.short	1062
	.short	0
	.section	.rodata.Tbl,"a"
	.align	1
	.type	Tbl, %object
	.size	Tbl, 256
Tbl:
	.short	199
	.short	252
	.short	233
	.short	226
	.short	228
	.short	224
	.short	229
	.short	231
	.short	234
	.short	235
	.short	232
	.short	239
	.short	238
	.short	236
	.short	196
	.short	197
	.short	201
	.short	230
	.short	198
	.short	244
	.short	246
	.short	242
	.short	251
	.short	249
	.short	255
	.short	214
	.short	220
	.short	248
	.short	163
	.short	216
	.short	215
	.short	402
	.short	225
	.short	237
	.short	243
	.short	250
	.short	241
	.short	209
	.short	170
	.short	186
	.short	191
	.short	174
	.short	172
	.short	189
	.short	188
	.short	161
	.short	171
	.short	187
	.short	9617
	.short	9618
	.short	9619
	.short	9474
	.short	9508
	.short	193
	.short	194
	.short	192
	.short	169
	.short	9571
	.short	9553
	.short	9559
	.short	9565
	.short	162
	.short	165
	.short	9488
	.short	9492
	.short	9524
	.short	9516
	.short	9500
	.short	9472
	.short	9532
	.short	227
	.short	195
	.short	9562
	.short	9556
	.short	9577
	.short	9574
	.short	9568
	.short	9552
	.short	9580
	.short	164
	.short	240
	.short	208
	.short	202
	.short	203
	.short	200
	.short	305
	.short	205
	.short	206
	.short	207
	.short	9496
	.short	9484
	.short	9608
	.short	9604
	.short	166
	.short	204
	.short	9600
	.short	211
	.short	223
	.short	212
	.short	210
	.short	245
	.short	213
	.short	181
	.short	254
	.short	222
	.short	218
	.short	219
	.short	217
	.short	253
	.short	221
	.short	175
	.short	180
	.short	173
	.short	177
	.short	8215
	.short	190
	.short	182
	.short	167
	.short	247
	.short	184
	.short	176
	.short	168
	.short	183
	.short	185
	.short	179
	.short	178
	.short	9632
	.short	160
