@ static int _vsnprintf(out_fct_type out, char* buffer, const size_t maxlen, const char* format, va_list va)
@
@ The compiled version (-Os) with faster paths for what is used most:
@ - Text and strings go straight into the buffer when out is _out_buffer.
@ - A plain %s skips the checks for flags, width, precision and length.
@ - A string is not measured first when there is nothing to pad or to cut off.
@ Other output functions still get the same calls in the same order. Same stack as before.
@
@ r4 characters so far   r5 precision   r6 next argument   r7 width   r8 maxlen
@ r9 out   r11 next format character   r3 flags   [sp, #40] buffer
	.section	.text._vsnprintf,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	_vsnprintf, %function
_vsnprintf:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #68
	mov	fp, r3
	subs	r3, r1, #0
	str	r3, [sp, #40]
	ldr	r3, .Lvsn_428
	ldr	r6, [sp, #104]
	mov	r8, r2
	ite	ne
	movne	r9, r0
	moveq	r9, r3
	movs	r4, #0
.Lvsn_369:
	@ Text up to the next %. Into a buffer it is stored right here, like _out_buffer does.
	ldr	r1, [sp, #40]
	movw	r5, #:lower16:_out_buffer
	movt	r5, #:upper16:_out_buffer
	cmp	r9, r5
	bne	.Lvsn_text
.Lvsn_text_buffer:
	ldrb	r0, [fp], #1
	cbz	r0, .Lvsn_end
	cmp	r0, #37
	beq	.Lvsn_372
	cmp	r4, r8
	bhs	.Lvsn_text_full		@ keep counting
	strb	r0, [r1, r4]
.Lvsn_text_full:
	adds	r4, r4, #1
	b	.Lvsn_text_buffer
.Lvsn_end:
	cmp	r4, r8
	ldr	r1, [sp, #40]
	ite	cs
	addcs	r2, r8, #-1
	movcc	r2, r4
	mov	r3, r8
	movs	r0, #0
	blx	r9
	mov	r0, r4
	add	sp, sp, #68
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.Lvsn_text:
	ldrb	r0, [fp], #1
	cmp	r0, #0
	beq	.Lvsn_end
	cmp	r0, #37
	beq	.Lvsn_372
.Lvsn_308:
	mov	r2, r4
	ldr	r1, [sp, #40]
	adds	r5, r4, #1
	mov	r3, r8
	blx	r9
	mov	r4, r5
	b	.Lvsn_text
.Lvsn_372:
	@ Most are a plain %s
	ldrb	r0, [fp]
	cmp	r0, #115
	beq	.Lvsn_string_next
	movs	r3, #0
	b	.Lvsn_276
.Lvsn_279:
	cmp	r2, #45
	beq	.Lvsn_284
	cmp	r2, #48
	beq	.Lvsn_285
	subs	r2, r2, #48
	cmp	r2, #9
	mov	r7, #0
	bhi	.Lvsn_283
	movs	r5, #10
	b	.Lvsn_286
.Lvsn_285:
	orr	r3, r3, #1
.Lvsn_287:
	mov	fp, r1
.Lvsn_276:
	mov	r1, fp
	ldrb	r2, [r1], #1
	cmp	r2, #43
	beq	.Lvsn_278
	bhi	.Lvsn_279
	cmp	r2, #32
	beq	.Lvsn_280
	cmp	r2, #35
	beq	.Lvsn_281
	cmp	r2, #42
	beq	.Lvsn_282
	movs	r7, #0
.Lvsn_283:
	ldrb	r2, [fp]
	cmp	r2, #46
	bne	.Lvsn_374
	ldrb	r1, [fp, #1]
	sub	r0, r1, #48
	cmp	r0, #9
	add	r2, fp, #1
	orr	r3, r3, #1024
	bhi	.Lvsn_410
	movs	r5, #0
	mov	ip, #10
	b	.Lvsn_292
.Lvsn_284:
	orr	r3, r3, #2
	b	.Lvsn_287
.Lvsn_278:
	orr	r3, r3, #4
	b	.Lvsn_287
.Lvsn_280:
	orr	r3, r3, #8
	b	.Lvsn_287
.Lvsn_281:
	orr	r3, r3, #16
	b	.Lvsn_287
.Lvsn_288:
	mla	r2, r5, r7, r2
	sub	r7, r2, #48
	mov	fp, r1
.Lvsn_286:
	mov	r1, fp
	ldrb	r2, [r1], #1
	sub	r0, r2, #48
	cmp	r0, #9
	bls	.Lvsn_288
	b	.Lvsn_283
.Lvsn_282:
	ldr	r7, [r6], #4
	cmp	r7, #0
	itt	lt
	orrlt	r3, r3, #2
	rsblt	r7, r7, #0
	mov	fp, r1
	b	.Lvsn_283
.Lvsn_294:
	mla	r1, ip, r5, r1
	sub	r5, r1, #48
	mov	r2, r0
.Lvsn_292:
	mov	r0, r2
	ldrb	r1, [r0], #1
	sub	lr, r1, #48
	cmp	lr, #9
	bls	.Lvsn_294
.Lvsn_291:
	mov	r1, r2
	ldrb	r0, [r1], #1
	cmp	r0, #108
	beq	.Lvsn_295
	bhi	.Lvsn_296
	cmp	r0, #104
	beq	.Lvsn_297
	cmp	r0, #106
	beq	.Lvsn_298
.Lvsn_419:
	mov	r1, r2
.Lvsn_299:
	mov	fp, r1
	ldrb	r0, [fp], #1
	cmp	r0, #103
	bhi	.Lvsn_303
	cmp	r0, #87
	bhi	.Lvsn_304
	cmp	r0, #69
	beq	.Lvsn_305
	bls	.Lvsn_308
	cmp	r0, #70
	beq	.Lvsn_319
	cmp	r0, #71
	bne	.Lvsn_308
	orr	r3, r3, #2048
.Lvsn_305:
	orr	r3, r3, #32
	b	.Lvsn_348
.Lvsn_410:
	cmp	r1, #42
	bne	.Lvsn_376
	ldr	r5, [r6], #4
	add	r2, fp, #2
	bic	r5, r5, r5, asr #31
	b	.Lvsn_291
.Lvsn_374:
	mov	r2, fp
.Lvsn_376:
	movs	r5, #0
	b	.Lvsn_291
.Lvsn_296:
	cmp	r0, #116
	beq	.Lvsn_300
	cmp	r0, #122
	bne	.Lvsn_419
.Lvsn_300:
	orr	r3, r3, #256
	b	.Lvsn_299
.Lvsn_295:
	ldrb	r0, [r2, #1]
	cmp	r0, #108
	bne	.Lvsn_300
	orr	r3, r3, #768
.Lvsn_418:
	adds	r1, r2, #2
	b	.Lvsn_299
.Lvsn_297:
	ldrb	r0, [r2, #1]
	cmp	r0, #104
	beq	.Lvsn_302
	orr	r3, r3, #128
	b	.Lvsn_299
.Lvsn_302:
	orr	r3, r3, #192
	b	.Lvsn_418
.Lvsn_298:
	orr	r3, r3, #512
	b	.Lvsn_299
.Lvsn_309:
	cmp	r2, #10
	beq	.Lvsn_312
	cmp	r2, #7
	bne	.Lvsn_308
	orr	r3, r3, #33
	str	r3, [sp, #20]
	movs	r3, #8
	strd	r5, r3, [sp, #12]
	movs	r3, #16
	strd	r1, r3, [sp, #4]
	ldr	r3, [r6], #4
	str	r3, [sp]
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_ntoa_long
	b	.Lvsn_424
.Lvsn_304:
	sub	r2, r0, #88
	cmp	r2, #15
	bhi	.Lvsn_308
	adr	r1, .Lvsn_315
	ldr	pc, [r1, r2, lsl #2]
	.p2align 2
.Lvsn_315:
	.word	.Lvsn_317+1
	.word	.Lvsn_308+1
	.word	.Lvsn_308+1
	.word	.Lvsn_308+1
	.word	.Lvsn_308+1
	.word	.Lvsn_308+1
	.word	.Lvsn_308+1
	.word	.Lvsn_308+1
	.word	.Lvsn_308+1
	.word	.Lvsn_308+1
	.word	.Lvsn_317+1
	.word	.Lvsn_318+1
	.word	.Lvsn_317+1
	.word	.Lvsn_314+1
	.word	.Lvsn_316+1
	.word	.Lvsn_314+1
	.p2align 1
.Lvsn_303:
	sub	r2, r0, #105
	uxtb	r2, r2
	cmp	r2, #15
	bhi	.Lvsn_308
	movs	r1, #1
	lsls	r1, r1, r2
	movw	ip, #36929
	ands	r1, r1, ip
	beq	.Lvsn_309
	cmp	r0, #120
	and	r1, r3, #1024
	bne	.Lvsn_411
	cmp	r1, #0
	beq	.Lvsn_324
	bic	r2, r3, #13
.Lvsn_420:
	movs	r3, #16
	b	.Lvsn_325
.Lvsn_317:
	cmp	r0, #98
	and	r2, r3, #1024
	bne	.Lvsn_413
	cbnz	r2, .Lvsn_329
	bic	r2, r3, #12
.Lvsn_421:
	movs	r3, #2
.Lvsn_325:
	ands	r1, r2, #512
	beq	.Lvsn_342
	strd	r7, r2, [sp, #28]
	movs	r2, #0
	strd	r3, r2, [sp, #16]
	add	r10, r6, #7
	bic	r10, r10, #7
	str	r5, [sp, #24]
	str	r2, [sp, #8]
	ldrd	r2, [r10], #8
	strd	r2, [sp]
	b	.Lvsn_427
.Lvsn_411:
	cmp	r0, #111
	bne	.Lvsn_326
	bic	r2, r3, #12
	cbz	r1, .Lvsn_377
	bic	r2, r3, #13
.Lvsn_377:
	movs	r3, #8
	b	.Lvsn_325
.Lvsn_413:
	cmp	r0, #88
	bne	.Lvsn_414
	cmp	r2, #0
	bne	.Lvsn_334
	bic	r2, r3, #12
.Lvsn_425:
	orr	r2, r2, #32
	b	.Lvsn_420
.Lvsn_329:
	bic	r2, r3, #13
	b	.Lvsn_421
.Lvsn_326:
	cmp	r0, #105
	bic	r2, r3, #16
	beq	.Lvsn_415
	bic	r2, r3, #28
	cbz	r1, .Lvsn_378
	bic	r2, r3, #29
.Lvsn_378:
	movs	r3, #10
	b	.Lvsn_325
.Lvsn_429:
	.align	2
.Lvsn_428:
	.word	_out_null
.Lvsn_414:
	cbnz	r2, .Lvsn_332
	bic	r2, r3, #16
.Lvsn_333:
	lsls	r3, r2, #22
	bpl	.Lvsn_335
	adds	r6, r6, #7
	bic	r6, r6, #7
	mov	r10, r6
	ldr	r1, [r6, #4]
	ldr	r3, [r10], #8
	str	r5, [sp, #24]
	strd	r7, r2, [sp, #28]
	movs	r6, #10
	lsrs	r2, r1, #31
	movs	r7, #0
	cmp	r1, #0
	strd	r6, [sp, #16]
	str	r2, [sp, #8]
	bge	.Lvsn_336
	negs	r3, r3
	sbc	r1, r1, r1, lsl #1
.Lvsn_336:
	strd	r3, r1, [sp]
.Lvsn_427:
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_ntoa_long_long
.Lvsn_422:
	mov	r4, r0
	mov	r6, r10
	b	.Lvsn_369
.Lvsn_334:
	bic	r2, r3, #13
	b	.Lvsn_425
.Lvsn_415:
	cmp	r1, #0
	beq	.Lvsn_333
.Lvsn_332:
	bic	r2, r3, #17
	b	.Lvsn_333
.Lvsn_335:
	lsls	r0, r2, #23
	add	r10, r6, #4
	bpl	.Lvsn_338
.Lvsn_341:
	ldr	r3, [r6]
	b	.Lvsn_340
.Lvsn_338:
	lsls	r1, r2, #25
	bpl	.Lvsn_339
	ldrb	r3, [r6]
.Lvsn_340:
	str	r5, [sp, #12]
	strd	r7, r2, [sp, #16]
	movs	r2, #10
	str	r2, [sp, #8]
	cmp	r3, #0
	lsr	r2, r3, #31
	str	r2, [sp, #4]
	it	lt
	rsblt	r3, r3, #0
.Lvsn_426:
	str	r3, [sp]
.Lvsn_423:
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_ntoa_long
	b	.Lvsn_422
.Lvsn_339:
	lsls	r3, r2, #24
	bpl	.Lvsn_341
	ldrsh	r3, [r6]
	b	.Lvsn_340
.Lvsn_324:
	bic	r2, r3, #12
	b	.Lvsn_420
.Lvsn_342:
	lsls	r0, r2, #23
	add	r10, r6, #4
	bpl	.Lvsn_343
	strd	r7, r2, [sp, #16]
	strd	r3, r5, [sp, #8]
	str	r1, [sp, #4]
	ldr	r3, [r6]
	b	.Lvsn_426
.Lvsn_343:
	lsls	r1, r2, #25
	bpl	.Lvsn_344
	ldrb	r1, [r6]
.Lvsn_345:
	strd	r3, r5, [sp, #8]
	movs	r3, #0
	strd	r7, r2, [sp, #16]
	strd	r1, r3, [sp]
	b	.Lvsn_423
.Lvsn_344:
	ldr	r1, [r6]
	tst	r2, #128
	it	ne
	uxthne	r1, r1
	b	.Lvsn_345
.Lvsn_319:
	orr	r3, r3, #32
.Lvsn_316:
	strd	r7, r3, [sp, #4]
	adds	r6, r6, #7
	bic	r6, r6, #7
	str	r5, [sp]
	vldmia.64	r6!, {d0}
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_ftoa
.Lvsn_424:
	mov	r4, r0
	b	.Lvsn_369
.Lvsn_314:
	cmp	r0, #103
	bne	.Lvsn_348
	orr	r3, r3, #2048
.Lvsn_348:
	strd	r7, r3, [sp, #4]
	adds	r6, r6, #7
	bic	r6, r6, #7
	str	r5, [sp]
	vldmia.64	r6!, {d0}
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	mov	r0, r9
	bl	_etoa
	b	.Lvsn_424
.Lvsn_318:
	ands	r5, r3, #2
	beq	.Lvsn_379
	mov	r10, #1
.Lvsn_350:
	adds	r3, r4, #1
	str	r3, [sp, #44]
	ldr	r1, [sp, #40]
	ldrb	r0, [r6], #4
	mov	r3, r8
	mov	r2, r4
	blx	r9
	cbz	r5, .Lvsn_353
	ldr	r2, [sp, #44]
	mov	r4, r10
	b	.Lvsn_352
.Lvsn_351:
	ldr	r1, [sp, #40]
	mov	r3, r8
	movs	r0, #32
	blx	r9
.Lvsn_349:
	add	r2, r10, r4
	add	r10, r10, #1
	cmp	r7, r10
	bhi	.Lvsn_351
	cmp	r7, #0
	add	r3, r7, #-1
	it	eq
	moveq	r3, #0
	add	r10, r7, #1
	add	r4, r4, r3
	it	eq
	moveq	r10, #2
	b	.Lvsn_350
.Lvsn_379:
	mov	r10, r5
	b	.Lvsn_349
.Lvsn_354:
	adds	r5, r2, #1
	ldr	r1, [sp, #40]
	mov	r3, r8
	movs	r0, #32
	blx	r9
	adds	r4, r4, #1
	mov	r2, r5
.Lvsn_352:
	cmp	r4, r7
	bcc	.Lvsn_354
	ldr	r2, [sp, #44]
	sub	r3, r7, r10
	cmp	r7, r10
	it	cc
	movcc	r3, #0
	add	r2, r2, r3
	str	r2, [sp, #44]
.Lvsn_353:
	ldr	r4, [sp, #44]
	b	.Lvsn_369
.Lvsn_312:
	@ The length is only needed for padding. Without width and precision, copy right away.
	cbnz	r7, .Lvsn_string_padded
	lsls	r2, r3, #21		@ FLAGS_PRECISION
	bpl	.Lvsn_string
	b	.Lvsn_string_padded
.Lvsn_string_next:
	add	fp, fp, #1
.Lvsn_string:
	@ r10 string   r6 next argument
	ldr	r10, [r6], #4
	ldr	r1, [sp, #40]
	movw	r5, #:lower16:_out_buffer
	movt	r5, #:upper16:_out_buffer
	cmp	r9, r5
	bne	.Lvsn_string_out
.Lvsn_string_buffer:
	ldrb	r0, [r10], #1
	cmp	r0, #0
	beq	.Lvsn_369
	cmp	r4, r8
	bhs	.Lvsn_string_full
	strb	r0, [r1, r4]
.Lvsn_string_full:
	adds	r4, r4, #1
	b	.Lvsn_string_buffer
.Lvsn_string_out:
	ldrb	r0, [r10], #1
	cmp	r0, #0
	beq	.Lvsn_369
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	adds	r4, r4, #1
	blx	r9
	b	.Lvsn_string_out
.Lvsn_string_padded:
	mov	r2, r6
	cmp	r5, #0
	ldr	r6, [r2], #4
	str	r2, [sp, #44]
	ite	ne
	movne	r1, r5
	moveq	r1, #-1
	add	r1, r1, r6
	mov	r2, r6
.Lvsn_356:
	ldrb	r0, [r2]
	cbz	r0, .Lvsn_357
	cmp	r2, r1
	bne	.Lvsn_358
.Lvsn_357:
	sub	r10, r2, r6
	ands	r2, r3, #1024
	str	r2, [sp, #48]
	beq	.Lvsn_359
	cmp	r10, r5
	it	cs
	movcs	r10, r5
.Lvsn_359:
	ands	r3, r3, #2
	str	r3, [sp, #52]
	bne	.Lvsn_361
	sub	r3, r10, r4
	mov	r2, r4
	str	r3, [sp, #60]
	b	.Lvsn_360
.Lvsn_358:
	adds	r2, r2, #1
	b	.Lvsn_356
.Lvsn_362:
	adds	r3, r2, #1
	str	r3, [sp, #56]
	ldr	r1, [sp, #40]
	mov	r3, r8
	movs	r0, #32
	blx	r9
	ldr	r2, [sp, #56]
.Lvsn_360:
	ldr	r3, [sp, #60]
	adds	r3, r2, r3
	cmp	r7, r3
	bhi	.Lvsn_362
	sub	r3, r7, r10
	cmp	r7, r10
	it	cc
	movcc	r3, #0
	add	r2, r10, #1
	add	r4, r4, r3
	add	r10, r3, r2
.Lvsn_361:
	subs	r3, r4, r6
	str	r3, [sp, #56]
	b	.Lvsn_363
.Lvsn_383:
	mov	r5, r3
.Lvsn_365:
	ldr	r1, [sp, #40]
	mov	r3, r8
	mov	r2, r4
	blx	r9
.Lvsn_363:
	ldr	r3, [sp, #56]
	adds	r4, r6, r3
	ldrb	r0, [r6], #1
	cbz	r0, .Lvsn_364
	ldr	r3, [sp, #48]
	cmp	r3, #0
	beq	.Lvsn_365
	subs	r3, r5, #1
	cmp	r5, #0
	bne	.Lvsn_383
.Lvsn_364:
	ldr	r3, [sp, #52]
	cbz	r3, .Lvsn_367
	mov	r2, r4
	sub	r5, r10, r4
	b	.Lvsn_366
.Lvsn_368:
	adds	r6, r2, #1
	ldr	r1, [sp, #40]
	mov	r3, r8
	movs	r0, #32
	blx	r9
	mov	r2, r6
.Lvsn_366:
	adds	r3, r2, r5
	cmp	r7, r3
	bhi	.Lvsn_368
	sub	r3, r7, r10
	cmp	r7, r10
	it	cc
	movcc	r3, #0
	add	r4, r4, r3
.Lvsn_367:
	ldr	r6, [sp, #44]
	b	.Lvsn_369
	.size	_vsnprintf, .-_vsnprintf
