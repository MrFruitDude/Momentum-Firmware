@ Main firmware build of targets/f7/furi_hal/furi_hal_gpio.c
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
	.file	"furi_hal_gpio.c"
	.text
	.section	.text.LL_EXTI_IsActiveFlag_0_31,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_EXTI_IsActiveFlag_0_31, %function
LL_EXTI_IsActiveFlag_0_31:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	ldr	r3, [r3, #12]
	bics	r0, r0, r3
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bx	lr
.L3:
	.align	2
.L2:
	.word	1476397056
	.size	LL_EXTI_IsActiveFlag_0_31, .-LL_EXTI_IsActiveFlag_0_31
	.section	.text.furi_hal_gpio_get_pin_num,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_get_pin_num, %function
furi_hal_gpio_get_pin_num:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r3, [r0, #4]
	lsls	r0, r3, #31
	bmi	.L8
	movs	r0, #1
.L6:
	cmp	r0, #16
	bne	.L7
	bx	lr
.L7:
	asr	r1, r3, r0
	lsls	r1, r1, #31
	add	r2, r0, #1
	bpl	.L9
	uxtb	r0, r0
	bx	lr
.L9:
	mov	r0, r2
	b	.L6
.L8:
	movs	r0, #0
	bx	lr
	.size	furi_hal_gpio_get_pin_num, .-furi_hal_gpio_get_pin_num
	.section	.text.LL_GPIO_SetPinMode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_GPIO_SetPinMode, %function
LL_GPIO_SetPinMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.syntax unified
	rbit r3, r1
	rbit r1, r1
	.thumb
	.syntax unified
	clz	r3, r3
	ldr	r4, [r0]
	lsls	r3, r3, #1
	movs	r5, #3
	clz	r1, r1
	lsl	r3, r5, r3
	lsls	r1, r1, #1
	bic	r3, r4, r3
	lsls	r2, r2, r1
	orrs	r2, r2, r3
	str	r2, [r0]
	pop	{r4, r5, pc}
	.size	LL_GPIO_SetPinMode, .-LL_GPIO_SetPinMode
	.section	.text.LL_GPIO_SetPinSpeed,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_GPIO_SetPinSpeed, %function
LL_GPIO_SetPinSpeed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.syntax unified
	rbit r3, r1
	rbit r1, r1
	.thumb
	.syntax unified
	clz	r3, r3
	ldr	r4, [r0, #8]
	lsls	r3, r3, #1
	movs	r5, #3
	clz	r1, r1
	lsl	r3, r5, r3
	lsls	r1, r1, #1
	bic	r3, r4, r3
	lsls	r2, r2, r1
	orrs	r2, r2, r3
	str	r2, [r0, #8]
	pop	{r4, r5, pc}
	.size	LL_GPIO_SetPinSpeed, .-LL_GPIO_SetPinSpeed
	.section	.text.LL_GPIO_SetPinPull,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_GPIO_SetPinPull, %function
LL_GPIO_SetPinPull:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.syntax unified
	rbit r3, r1
	rbit r1, r1
	.thumb
	.syntax unified
	clz	r3, r3
	ldr	r4, [r0, #12]
	lsls	r3, r3, #1
	movs	r5, #3
	clz	r1, r1
	lsl	r3, r5, r3
	lsls	r1, r1, #1
	bic	r3, r4, r3
	lsls	r2, r2, r1
	orrs	r2, r2, r3
	str	r2, [r0, #12]
	pop	{r4, r5, pc}
	.size	LL_GPIO_SetPinPull, .-LL_GPIO_SetPinPull
	.section	.rodata.furi_hal_gpio_invalid_argument_crash.isra.0.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Invalid argument\000"
	.section	.text.furi_hal_gpio_invalid_argument_crash.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_invalid_argument_crash.isra.0, %function
furi_hal_gpio_invalid_argument_crash.isra.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L26
	.syntax unified
	sukima156:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	.align	2
.L26:
	.word	.LC0
	.size	furi_hal_gpio_invalid_argument_crash.isra.0, .-furi_hal_gpio_invalid_argument_crash.isra.0
	.section	.rodata.furi_hal_gpio_init_ex.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Incorrect GpioPull\000"
	.section	.text.furi_hal_gpio_init_ex,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_init_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_init_ex, %function
furi_hal_gpio_init_ex:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r10, r2
	ldrb	r2, [sp, #56]	@ zero_extendqisi2
	str	r2, [sp]
	ldr	r2, [r0]
	cmp	r2, #1207959552
	mov	r8, r0
	mov	r9, r1
	beq	.L29
	ldr	r1, .L187
	cmp	r2, r1
	beq	.L30
	add	r1, r1, #1024
	cmp	r2, r1
	beq	.L31
	add	r1, r1, #1024
	cmp	r2, r1
	beq	.L32
	add	r1, r1, #1024
	cmp	r2, r1
	beq	.L33
	add	r1, r1, #3072
	cmp	r2, r1
	beq	.L34
.L44:
	bl	furi_hal_gpio_invalid_argument_crash.isra.0
.L30:
	ldrh	r4, [r0, #4]
	cmp	r4, #1
	beq	.L101
	cmp	r4, #256
	bne	.L160
	ldr	r6, .L187+4
	movs	r7, #1
	b	.L163
.L34:
	ldrh	r4, [r0, #4]
	cmp	r4, #1
	mov	r7, #7
	bne	.L37
	mov	r5, #983040
.L166:
	ldr	r6, .L187+8
.L35:
	str	r3, [sp, #4]
	add	r0, sp, #8
	bl	__furi_critical_enter
	ldr	r3, [sp, #4]
	cmp	r3, #3
	bhi	.L57
	tbh	[pc, r3, lsl #1]
.L59:
	.2byte	(.L62-.L59)/2
	.2byte	(.L61-.L59)/2
	.2byte	(.L60-.L59)/2
	.2byte	(.L58-.L59)/2
	.p2align 1
.L32:
	ldrh	r4, [r0, #4]
	cmp	r4, #1
	mov	r7, #3
	bne	.L37
	mov	r5, #983040
.L165:
	ldr	r6, .L187+12
	b	.L35
.L33:
	ldrh	r4, [r0, #4]
	cmp	r4, #1
	mov	r7, #4
	bne	.L37
	mov	r5, #983040
.L115:
	ldr	r6, .L187+16
	b	.L35
.L31:
	ldrh	r4, [r0, #4]
	cmp	r4, #1
	mov	r7, #2
	bne	.L37
	ldr	r6, .L187+20
.L170:
	mov	r5, #983040
	b	.L35
.L29:
	ldrh	r4, [r0, #4]
	cmp	r4, #1
	beq	.L107
	cmp	r4, #256
	bne	.L161
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L163
.L37:
	cmp	r4, #256
	ldr	r1, .L187+28
	beq	.L40
	bhi	.L41
	cmp	r4, #16
	beq	.L109
	bhi	.L43
	cmp	r4, #4
	beq	.L110
	cmp	r4, #8
	beq	.L111
	cmp	r4, #2
	bne	.L44
	mov	r5, #15728640
	b	.L42
.L43:
	cmp	r4, #64
	beq	.L45
	cmp	r4, #128
	beq	.L46
	cmp	r4, #32
	bne	.L44
	ldr	r5, .L187+32
	b	.L42
.L41:
	cmp	r4, #4096
	beq	.L47
	bhi	.L48
	cmp	r4, #1024
	beq	.L49
	cmp	r4, #2048
	beq	.L50
	cmp	r4, #512
	bne	.L44
	cmp	r2, r1
	bne	.L152
	ldr	r6, .L187+20
	b	.L164
.L48:
	cmp	r4, #16384
	beq	.L52
	cmp	r4, #32768
	beq	.L53
	cmp	r4, #8192
	bne	.L44
	cmp	r2, r1
	bne	.L155
	ldr	r6, .L187+20
	b	.L169
.L40:
	cmp	r2, r1
	bne	.L114
	ldr	r6, .L187+20
.L163:
	ldr	r5, .L187+36
	b	.L35
.L101:
	ldr	r6, .L187+4
	mov	r7, r4
	b	.L170
.L107:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L170
.L122:
	ldr	r6, .L187+4
	movs	r7, #1
.L174:
	ldr	r5, .L187+40
	b	.L35
.L123:
	ldr	r6, .L187+4
	movs	r7, #1
.L168:
	mov	r5, #251658240
	b	.L35
.L124:
	ldr	r6, .L187+4
	movs	r7, #1
.L178:
	mov	r5, #-268435456
	b	.L35
.L126:
	ldr	r6, .L187+4
	movs	r7, #1
.L176:
	ldr	r5, .L187+44
	b	.L35
.L127:
	ldr	r6, .L187+4
	movs	r7, #1
.L171:
	ldr	r5, .L187+48
	b	.L35
.L129:
	ldr	r6, .L187+4
	movs	r7, #1
.L179:
	ldr	r5, .L187+52
	b	.L35
.L130:
	ldr	r6, .L187+4
	movs	r7, #1
.L180:
	ldr	r5, .L187+56
	b	.L35
.L131:
	ldr	r6, .L187+4
	movs	r7, #1
.L172:
	ldr	r5, .L187+60
	b	.L35
.L133:
	ldr	r6, .L187+4
	movs	r7, #1
.L173:
	ldr	r5, .L187+64
	b	.L35
.L134:
	ldr	r6, .L187+4
	movs	r7, #1
.L167:
	ldr	r5, .L187+68
	b	.L35
.L136:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L174
.L137:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L168
.L138:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L178
.L140:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L176
.L141:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L171
.L143:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L179
.L144:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L180
.L145:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L172
.L147:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L173
.L148:
	ldr	r6, .L187+24
	movs	r7, #0
	b	.L167
.L62:
	movs	r2, #0
.L181:
	ldrh	r1, [r8, #4]
	ldr	r0, [r8]
	bl	LL_GPIO_SetPinSpeed
.L57:
	cmp	r10, #1
	mvn	fp, r4
	beq	.L63
	cmp	r10, #2
	beq	.L64
	cmp	r10, #0
	bne	.L65
	mov	r2, r10
	ldrh	r1, [r8, #4]
	ldr	r0, [r8]
	bl	LL_GPIO_SetPinPull
	ldr	r2, [r6]
	and	r2, r2, fp
	str	r2, [r6]
	ldr	r2, [r6, #4]
	and	r2, r2, fp
.L182:
	str	r2, [r6, #4]
	b	.L66
.L61:
	movs	r2, #1
	b	.L181
.L60:
	movs	r2, #2
	b	.L181
.L58:
	movs	r2, #3
	b	.L181
.L188:
	.align	2
.L187:
	.word	1207960576
	.word	1476396072
	.word	1476396120
	.word	1476396088
	.word	1476396096
	.word	1476396080
	.word	1476396064
	.word	1207961600
	.word	15728641
	.word	983042
	.word	983041
	.word	251658241
	.word	-268435455
	.word	983043
	.word	251658242
	.word	-268435454
	.word	251658243
	.word	-268435453
.L63:
	mov	r2, r10
	ldrh	r1, [r8, #4]
	ldr	r0, [r8]
	bl	LL_GPIO_SetPinPull
	ldr	r2, [r6, #4]
	and	r2, fp, r2
	str	r2, [r6, #4]
	ldr	r2, [r6]
	orrs	r2, r2, r4
	str	r2, [r6]
.L66:
	cmp	r9, #5
	and	r10, r5, #3
	ldr	r6, [r8]
	ldrh	r1, [r8, #4]
	lsr	r5, r5, #16
	bls	.L67
	lsl	r10, r10, #2
	add	r10, r10, #1073741824
	add	r10, r10, #65536
	movs	r2, #0
	mov	r0, r6
	bl	LL_GPIO_SetPinMode
	.syntax unified
	rbit r3, r5
	.thumb
	.syntax unified
	ldr	r2, [r10, #8]
	clz	r3, r3
	and	r3, r3, #15
	bic	r2, r2, r5
	lsl	r3, r7, r3
	orrs	r3, r3, r2
	cmp	r9, #6
	str	r3, [r10, #8]
	bne	.L69
	ldr	r2, .L189
	ldr	r3, [r2]
	orrs	r3, r3, r4
	str	r3, [r2]
.L70:
	add	r3, sp, #8
	ldm	r3, {r0, r1}
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	__furi_critical_exit
.L64:
	mov	r2, r10
	ldrh	r1, [r8, #4]
	ldr	r0, [r8]
	bl	LL_GPIO_SetPinPull
	ldr	r2, [r6]
	and	r2, fp, r2
	str	r2, [r6]
	ldr	r2, [r6, #4]
	orrs	r2, r2, r4
	b	.L182
.L65:
	ldr	ip, .L189+28
	.syntax unified
	sukima694:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	cmp	r9, #8
	bne	.L71
	ldr	r3, .L189
	ldr	r2, [r3]
	orrs	r2, r2, r4
	str	r2, [r3]
.L184:
	ldr	r2, [r3, #4]
	orrs	r2, r2, r4
	str	r2, [r3, #4]
	b	.L70
.L71:
	sub	r3, r9, #7
	cmp	r3, #1
	bhi	.L73
	ldr	r2, .L189
	ldr	r3, [r2, #4]
	orrs	r3, r3, r4
	str	r3, [r2, #4]
	b	.L70
.L73:
	cmp	r9, #9
	bne	.L74
	ldr	r3, .L189
	ldr	r2, [r3, #132]
	orrs	r2, r2, r4
	str	r2, [r3, #132]
	ldr	r2, [r3]
	orrs	r2, r2, r4
	str	r2, [r3]
	b	.L70
.L74:
	cmp	r9, #11
	bne	.L75
	ldr	r3, .L189
	ldr	r2, [r3, #132]
	orrs	r2, r2, r4
	str	r2, [r3, #132]
	ldr	r2, [r3]
	orrs	r2, r2, r4
	str	r2, [r3]
.L76:
	ldr	r3, .L189
	ldr	r2, [r3, #132]
	orrs	r2, r2, r4
	str	r2, [r3, #132]
	b	.L184
.L75:
	sub	r9, r9, #10
	cmp	r9, #1
	bhi	.L70
	b	.L76
.L67:
	ldr	r2, .L189+4
	add	r10, r10, #2
	ldr	r2, [r2, r10, lsl #2]
	ands	r2, r2, r5
	.syntax unified
	rbit r5, r5
	.thumb
	.syntax unified
	clz	r5, r5
	and	r5, r5, #15
	lsrs	r2, r2, r5
	cmp	r2, r7
	bne	.L78
	ldr	r2, .L189
	ldr	r0, [r2, #128]
	bics	r0, r4, r0
	bne	.L78
	ldr	r0, [r2, #128]
	and	r0, r0, fp
	str	r0, [r2, #128]
	str	r4, [r2, #12]
	ldr	r0, [r2]
	and	r0, r0, fp
	str	r0, [r2]
	ldr	r3, [r2, #4]
	and	r3, r3, fp
	str	r3, [r2, #4]
.L78:
	sub	r3, r9, #3
	cmp	r3, #1
	bhi	.L79
	mov	r0, r8
	str	r1, [sp, #4]
	bl	furi_hal_gpio_get_pin_num
	cmp	r0, #7
	ldr	r1, [sp, #4]
	bhi	.L80
	.syntax unified
	rbit r3, r1
	.thumb
	.syntax unified
	clz	r3, r3
	ldr	r2, [r6, #32]
	movs	r0, #15
	lsls	r3, r3, #2
	lsl	r3, r0, r3
	bic	r2, r2, r3
	ldr	r0, [sp]
	.syntax unified
	rbit r3, r1
	.thumb
	.syntax unified
	clz	r3, r3
	lsls	r3, r3, #2
	lsls	r0, r0, r3
	mov	r3, r0
	orrs	r3, r3, r2
	str	r3, [r6, #32]
.L79:
	add	r9, r9, #-1
	cmp	r9, #4
	bhi	.L85
	tbb	[pc, r9]
.L87:
	.byte	(.L91-.L87)/2
	.byte	(.L90-.L87)/2
	.byte	(.L89-.L87)/2
	.byte	(.L88-.L87)/2
	.byte	(.L86-.L87)/2
	.p2align 1
.L80:
	lsrs	r3, r1, #8
	.syntax unified
	rbit r2, r3
	.thumb
	.syntax unified
	clz	r2, r2
	ldr	r0, [r6, #36]
	.syntax unified
	rbit r3, r3
	.thumb
	.syntax unified
	lsls	r2, r2, #2
	movs	r4, #15
	lsl	r2, r4, r2
	bic	r2, r0, r2
	clz	r3, r3
	ldr	r0, [sp]
	lsls	r3, r3, #2
	lsls	r0, r0, r3
	mov	r3, r0
	orrs	r3, r3, r2
	str	r3, [r6, #36]
	b	.L79
.L85:
	movs	r2, #0
.L183:
	mov	r0, r6
	bl	LL_GPIO_SetPinMode
	b	.L70
.L91:
	ldr	r3, [r6, #4]
	bic	r3, r3, r1
.L185:
	str	r3, [r6, #4]
	movs	r2, #1
	b	.L183
.L89:
	ldr	r3, [r6, #4]
	bic	r3, r3, r1
.L186:
	str	r3, [r6, #4]
	movs	r2, #2
	b	.L183
.L90:
	ldr	r3, [r6, #4]
	orrs	r3, r3, r1
	b	.L185
.L88:
	ldr	r3, [r6, #4]
	orrs	r3, r3, r1
	b	.L186
.L86:
	movs	r2, #3
	b	.L183
.L160:
	bhi	.L92
	cmp	r4, #16
	beq	.L122
	bhi	.L93
	cmp	r4, #4
	beq	.L123
	cmp	r4, #8
	beq	.L124
	cmp	r4, #2
	bne	.L44
	ldr	r6, .L189+8
	movs	r7, #1
	movs	r4, #2
.L177:
	mov	r5, #15728640
	b	.L35
.L93:
	cmp	r4, #64
	beq	.L126
	cmp	r4, #128
	beq	.L127
	cmp	r4, #32
	bne	.L44
	ldr	r6, .L189+8
	movs	r7, #1
	movs	r4, #32
.L175:
	ldr	r5, .L189+12
	b	.L35
.L92:
	cmp	r4, #4096
	beq	.L129
	bhi	.L94
	cmp	r4, #1024
	beq	.L130
	cmp	r4, #2048
	beq	.L131
	cmp	r4, #512
	bne	.L44
	ldr	r6, .L189+8
	movs	r7, #1
	mov	r4, #512
.L164:
	ldr	r5, .L189+16
	b	.L35
.L94:
	cmp	r4, #16384
	beq	.L133
	cmp	r4, #32768
	beq	.L134
	cmp	r4, #8192
	bne	.L44
	ldr	r6, .L189+8
	movs	r7, #1
	mov	r4, #8192
.L169:
	ldr	r5, .L189+20
	b	.L35
.L161:
	bhi	.L95
	cmp	r4, #16
	beq	.L136
	bhi	.L96
	cmp	r4, #4
	beq	.L137
	cmp	r4, #8
	beq	.L138
	cmp	r4, #2
	bne	.L44
	ldr	r6, .L189+24
	movs	r7, #0
	b	.L177
.L96:
	cmp	r4, #64
	beq	.L140
	cmp	r4, #128
	beq	.L141
	cmp	r4, #32
	bne	.L44
	ldr	r6, .L189+24
	movs	r7, #0
	b	.L175
.L95:
	cmp	r4, #4096
	beq	.L143
	bhi	.L97
	cmp	r4, #1024
	beq	.L144
	cmp	r4, #2048
	beq	.L145
	cmp	r4, #512
	bne	.L44
	ldr	r6, .L189+24
	movs	r7, #0
	b	.L164
.L97:
	cmp	r4, #16384
	beq	.L147
	cmp	r4, #32768
	beq	.L148
	cmp	r4, #8192
	bne	.L44
	ldr	r6, .L189+24
	movs	r7, #0
	b	.L169
.L190:
	.align	2
.L189:
	.word	1476397056
	.word	1073807360
	.word	1476396072
	.word	15728641
	.word	15728642
	.word	15728643
	.word	1476396064
	.word	.LC1
.L114:
	ldr	r5, .L191
.L55:
	ldr	r1, .L191+4
	cmp	r2, r1
	beq	.L165
	ldr	r1, .L191+8
	cmp	r2, r1
	beq	.L115
	add	r1, r1, #3072
	cmp	r2, r1
	beq	.L166
	b	.L44
.L150:
	ldr	r5, .L191+12
	b	.L55
.L151:
	ldr	r5, .L191+16
	b	.L55
.L152:
	ldr	r5, .L191+20
	b	.L55
.L153:
	ldr	r5, .L191+24
	b	.L55
.L154:
	ldr	r5, .L191+28
	b	.L55
.L155:
	ldr	r5, .L191+32
	b	.L55
.L156:
	ldr	r5, .L191+36
	b	.L55
.L157:
	ldr	r5, .L191+40
	b	.L55
.L158:
	ldr	r5, .L191+44
	b	.L55
.L109:
	ldr	r5, .L191+48
.L42:
	ldr	r1, .L191+52
	cmp	r2, r1
	bne	.L55
	ldr	r6, .L191+56
	b	.L35
.L110:
	mov	r5, #251658240
	b	.L42
.L111:
	mov	r5, #-268435456
	b	.L42
.L46:
	cmp	r2, r1
	bne	.L150
	ldr	r6, .L191+56
	b	.L171
.L45:
	cmp	r2, r1
	bne	.L151
	ldr	r6, .L191+56
	b	.L176
.L50:
	cmp	r2, r1
	bne	.L153
	ldr	r6, .L191+56
	b	.L172
.L49:
	cmp	r2, r1
	bne	.L154
	ldr	r6, .L191+56
	b	.L180
.L53:
	cmp	r2, r1
	bne	.L156
	ldr	r6, .L191+56
	b	.L167
.L52:
	cmp	r2, r1
	bne	.L157
	ldr	r6, .L191+56
	b	.L173
.L47:
	cmp	r2, r1
	bne	.L158
	ldr	r6, .L191+56
	b	.L179
.L192:
	.align	2
.L191:
	.word	983042
	.word	1207962624
	.word	1207963648
	.word	-268435455
	.word	251658241
	.word	15728642
	.word	-268435454
	.word	251658242
	.word	15728643
	.word	-268435453
	.word	251658243
	.word	983043
	.word	983041
	.word	1207961600
	.word	1476396080
	.size	furi_hal_gpio_init_ex, .-furi_hal_gpio_init_ex
	.section	.text.furi_hal_gpio_init,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_init, %function
furi_hal_gpio_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #3
	push	{r0, r1, r4, lr}
	bne	.L194
.L196:
	mov	ip, #2
	.syntax unified
	sukima1261:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L194:
	cmp	r1, #4
	beq	.L196
	movs	r4, #16
	str	r4, [sp]
	bl	furi_hal_gpio_init_ex
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	furi_hal_gpio_init, .-furi_hal_gpio_init
	.section	.text.furi_hal_gpio_init_simple,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_init_simple
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_init_simple, %function
furi_hal_gpio_init_simple:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	mov	r2, r3
	b	furi_hal_gpio_init
	.size	furi_hal_gpio_init_simple, .-furi_hal_gpio_init_simple
	.section	.text.furi_hal_gpio_add_int_callback,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_add_int_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_add_int_callback, %function
furi_hal_gpio_add_int_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r4, r0
	cbnz	r0, .L199
.L228:
	mov	ip, #2
	.syntax unified
	sukima1301:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L199:
	cmp	r1, #0
	beq	.L228
	mov	r6, sp
	mov	r0, r6
	bl	__furi_critical_enter
	mov	r0, r4
	bl	furi_hal_gpio_get_pin_num
	ldr	r3, .L229
	ldr	r2, [r3, r0, lsl #3]
	cmp	r2, #0
	bne	.L228
	str	r5, [r3, r0, lsl #3]
	add	r3, r3, r0, lsl #3
	str	r7, [r3, #4]
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	beq	.L202
	cmp	r3, #256
	beq	.L202
	bhi	.L203
	cmp	r3, #16
	beq	.L202
	bhi	.L204
	cmp	r3, #4
	beq	.L202
	cmp	r3, #8
	beq	.L211
	cmp	r3, #2
.L224:
	beq	.L202
	bl	furi_hal_gpio_invalid_argument_crash.isra.0
.L204:
	cmp	r3, #64
	beq	.L202
	cmp	r3, #128
	beq	.L214
	cmp	r3, #32
	b	.L224
.L203:
	cmp	r3, #4096
	beq	.L202
	bhi	.L206
	cmp	r3, #1024
	beq	.L202
	cmp	r3, #2048
	beq	.L218
	cmp	r3, #512
	b	.L224
.L206:
	cmp	r3, #16384
	beq	.L202
	cmp	r3, #32768
	beq	.L221
	cmp	r3, #8192
	b	.L224
.L211:
	movs	r3, #8
.L202:
	ldr	r2, .L229+4
	ldr	r1, [r2, #128]
	orrs	r3, r3, r1
	str	r3, [r2, #128]
	ldm	r6, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__furi_critical_exit
.L214:
	movs	r3, #128
	b	.L202
.L218:
	mov	r3, #2048
	b	.L202
.L221:
	mov	r3, #32768
	b	.L202
.L230:
	.align	2
.L229:
	.word	gpio_interrupt
	.word	1476397056
	.size	furi_hal_gpio_add_int_callback, .-furi_hal_gpio_add_int_callback
	.section	.text.furi_hal_gpio_enable_int_callback,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_enable_int_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_enable_int_callback, %function
furi_hal_gpio_enable_int_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L232
	mov	ip, #2
	.syntax unified
	sukima1438:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L232:
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	beq	.L233
	cmp	r3, #256
	beq	.L233
	bhi	.L234
	cmp	r3, #16
	beq	.L233
	bhi	.L235
	cmp	r3, #4
	beq	.L233
	cmp	r3, #8
	beq	.L233
	cmp	r3, #2
.L271:
	beq	.L233
	bl	furi_hal_gpio_invalid_argument_crash.isra.0
.L235:
	cmp	r3, #64
	beq	.L233
	cmp	r3, #128
	beq	.L233
	cmp	r3, #32
	b	.L271
.L234:
	cmp	r3, #4096
	beq	.L233
	bhi	.L237
	cmp	r3, #1024
	beq	.L233
	cmp	r3, #2048
	beq	.L233
	cmp	r3, #512
	b	.L271
.L237:
	cmp	r3, #16384
	beq	.L233
	cmp	r3, #32768
	beq	.L233
	cmp	r3, #8192
	b	.L271
.L233:
	ldr	r2, .L274
	ldr	r1, [r2, #128]
	orrs	r3, r3, r1
	str	r3, [r2, #128]
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L275:
	.align	2
.L274:
	.word	1476397056
	.size	furi_hal_gpio_enable_int_callback, .-furi_hal_gpio_enable_int_callback
	.section	.text.furi_hal_gpio_disable_int_callback,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_disable_int_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_disable_int_callback, %function
furi_hal_gpio_disable_int_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L277
	mov	ip, #2
	.syntax unified
	sukima1542:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L277:
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	beq	.L278
	cmp	r3, #256
	beq	.L278
	bhi	.L279
	cmp	r3, #16
	beq	.L278
	bhi	.L280
	cmp	r3, #4
	beq	.L278
	cmp	r3, #8
	beq	.L278
	cmp	r3, #2
.L316:
	beq	.L278
	bl	furi_hal_gpio_invalid_argument_crash.isra.0
.L280:
	cmp	r3, #64
	beq	.L278
	cmp	r3, #128
	beq	.L278
	cmp	r3, #32
	b	.L316
.L279:
	cmp	r3, #4096
	beq	.L278
	bhi	.L282
	cmp	r3, #1024
	beq	.L278
	cmp	r3, #2048
	beq	.L278
	cmp	r3, #512
	b	.L316
.L282:
	cmp	r3, #16384
	beq	.L278
	cmp	r3, #32768
	beq	.L278
	cmp	r3, #8192
	b	.L316
.L278:
	ldr	r2, .L319
	ldr	r1, [r2, #128]
	bic	r1, r1, r3
	str	r1, [r2, #128]
	str	r3, [r2, #12]
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L320:
	.align	2
.L319:
	.word	1476397056
	.size	furi_hal_gpio_disable_int_callback, .-furi_hal_gpio_disable_int_callback
	.section	.text.furi_hal_gpio_remove_int_callback,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_remove_int_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_remove_int_callback, %function
furi_hal_gpio_remove_int_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L322
	mov	ip, #2
	.syntax unified
	sukima1648:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L322:
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	beq	.L323
	cmp	r3, #256
	beq	.L323
	bhi	.L324
	cmp	r3, #16
	beq	.L323
	bhi	.L325
	cmp	r3, #4
	beq	.L323
	cmp	r3, #8
	beq	.L323
	cmp	r3, #2
.L361:
	beq	.L323
	bl	furi_hal_gpio_invalid_argument_crash.isra.0
.L325:
	cmp	r3, #64
	beq	.L323
	cmp	r3, #128
	beq	.L323
	cmp	r3, #32
	b	.L361
.L324:
	cmp	r3, #4096
	beq	.L323
	bhi	.L327
	cmp	r3, #1024
	beq	.L323
	cmp	r3, #2048
	beq	.L323
	cmp	r3, #512
	b	.L361
.L327:
	cmp	r3, #16384
	beq	.L323
	cmp	r3, #32768
	beq	.L323
	cmp	r3, #8192
	b	.L361
.L323:
	ldr	r2, .L364
	ldr	r1, [r2, #128]
	bic	r1, r1, r3
	str	r1, [r2, #128]
	mov	r0, r4
	str	r3, [r2, #12]
	bl	furi_hal_gpio_get_pin_num
	ldr	r3, .L364+4
	movs	r2, #0
	str	r2, [r3, r0, lsl #3]
	add	r3, r3, r0, lsl #3
	ldm	r5, {r0, r1}
	str	r2, [r3, #4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L365:
	.align	2
.L364:
	.word	1476397056
	.word	gpio_interrupt
	.size	furi_hal_gpio_remove_int_callback, .-furi_hal_gpio_remove_int_callback
	.section	.text.EXTI0_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI0_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI0_IRQHandler, %function
EXTI0_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #1
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L366
	ldr	r3, .L373
	movs	r2, #1
	str	r2, [r3, #12]
	ldr	r3, .L373+4
	ldr	r2, [r3]
	cbz	r2, .L366
	ldr	r2, [r3]
	ldr	r0, [r3, #4]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L366:
	pop	{r4, pc}
.L374:
	.align	2
.L373:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI0_IRQHandler, .-EXTI0_IRQHandler
	.section	.text.EXTI1_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI1_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI1_IRQHandler, %function
EXTI1_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #2
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L375
	ldr	r3, .L382
	movs	r2, #2
	str	r2, [r3, #12]
	ldr	r3, .L382+4
	ldr	r2, [r3, #8]
	cbz	r2, .L375
	ldr	r2, [r3, #8]
	ldr	r0, [r3, #12]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L375:
	pop	{r4, pc}
.L383:
	.align	2
.L382:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI1_IRQHandler, .-EXTI1_IRQHandler
	.section	.text.EXTI2_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI2_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI2_IRQHandler, %function
EXTI2_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #4
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L384
	ldr	r3, .L391
	movs	r2, #4
	str	r2, [r3, #12]
	ldr	r3, .L391+4
	ldr	r2, [r3, #16]
	cbz	r2, .L384
	ldr	r2, [r3, #16]
	ldr	r0, [r3, #20]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L384:
	pop	{r4, pc}
.L392:
	.align	2
.L391:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI2_IRQHandler, .-EXTI2_IRQHandler
	.section	.text.EXTI3_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI3_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI3_IRQHandler, %function
EXTI3_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L393
	ldr	r3, .L400
	movs	r2, #8
	str	r2, [r3, #12]
	ldr	r3, .L400+4
	ldr	r2, [r3, #24]
	cbz	r2, .L393
	ldr	r2, [r3, #24]
	ldr	r0, [r3, #28]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L393:
	pop	{r4, pc}
.L401:
	.align	2
.L400:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI3_IRQHandler, .-EXTI3_IRQHandler
	.section	.text.EXTI4_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI4_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI4_IRQHandler, %function
EXTI4_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #16
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L402
	ldr	r3, .L409
	movs	r2, #16
	str	r2, [r3, #12]
	ldr	r3, .L409+4
	ldr	r2, [r3, #32]
	cbz	r2, .L402
	ldr	r2, [r3, #32]
	ldr	r0, [r3, #36]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L402:
	pop	{r4, pc}
.L410:
	.align	2
.L409:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI4_IRQHandler, .-EXTI4_IRQHandler
	.section	.text.EXTI9_5_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI9_5_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI9_5_IRQHandler, %function
EXTI9_5_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #32
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L413
	ldr	r3, .L442
	movs	r2, #32
	str	r2, [r3, #12]
	ldr	r3, .L442+4
	ldr	r2, [r3, #40]
	cbz	r2, .L413
	ldr	r2, [r3, #40]
	ldr	r0, [r3, #44]
	blx	r2
.L413:
	movs	r0, #64
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L416
	ldr	r3, .L442
	movs	r2, #64
	str	r2, [r3, #12]
	ldr	r3, .L442+4
	ldr	r2, [r3, #48]
	cbz	r2, .L416
	ldr	r2, [r3, #48]
	ldr	r0, [r3, #52]
	blx	r2
.L416:
	movs	r0, #128
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L419
	ldr	r3, .L442
	movs	r2, #128
	str	r2, [r3, #12]
	ldr	r3, .L442+4
	ldr	r2, [r3, #56]
	cbz	r2, .L419
	ldr	r2, [r3, #56]
	ldr	r0, [r3, #60]
	blx	r2
.L419:
	mov	r0, #256
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L422
	ldr	r3, .L442
	mov	r2, #256
	str	r2, [r3, #12]
	ldr	r3, .L442+4
	ldr	r2, [r3, #64]
	cbz	r2, .L422
	ldr	r2, [r3, #64]
	ldr	r0, [r3, #68]
	blx	r2
.L422:
	mov	r0, #512
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L411
	ldr	r3, .L442
	mov	r2, #512
	str	r2, [r3, #12]
	ldr	r3, .L442+4
	ldr	r2, [r3, #72]
	cbz	r2, .L411
	ldr	r2, [r3, #72]
	ldr	r0, [r3, #76]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L411:
	pop	{r4, pc}
.L443:
	.align	2
.L442:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI9_5_IRQHandler, .-EXTI9_5_IRQHandler
	.section	.text.EXTI15_10_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI15_10_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI15_10_IRQHandler, %function
EXTI15_10_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r0, #1024
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L446
	ldr	r3, .L481
	mov	r2, #1024
	str	r2, [r3, #12]
	ldr	r3, .L481+4
	ldr	r2, [r3, #80]
	cbz	r2, .L446
	ldr	r2, [r3, #80]
	ldr	r0, [r3, #84]
	blx	r2
.L446:
	mov	r0, #2048
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L449
	ldr	r3, .L481
	mov	r2, #2048
	str	r2, [r3, #12]
	ldr	r3, .L481+4
	ldr	r2, [r3, #88]
	cbz	r2, .L449
	ldr	r2, [r3, #88]
	ldr	r0, [r3, #92]
	blx	r2
.L449:
	mov	r0, #4096
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L452
	ldr	r3, .L481
	mov	r2, #4096
	str	r2, [r3, #12]
	ldr	r3, .L481+4
	ldr	r2, [r3, #96]
	cbz	r2, .L452
	ldr	r2, [r3, #96]
	ldr	r0, [r3, #100]
	blx	r2
.L452:
	mov	r0, #8192
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L455
	ldr	r3, .L481
	mov	r2, #8192
	str	r2, [r3, #12]
	ldr	r3, .L481+4
	ldr	r2, [r3, #104]
	cbz	r2, .L455
	ldr	r2, [r3, #104]
	ldr	r0, [r3, #108]
	blx	r2
.L455:
	mov	r0, #16384
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L458
	ldr	r3, .L481
	mov	r2, #16384
	str	r2, [r3, #12]
	ldr	r3, .L481+4
	ldr	r2, [r3, #112]
	cbz	r2, .L458
	ldr	r2, [r3, #112]
	ldr	r0, [r3, #116]
	blx	r2
.L458:
	mov	r0, #32768
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L444
	ldr	r3, .L481
	mov	r2, #32768
	str	r2, [r3, #12]
	ldr	r3, .L481+4
	ldr	r2, [r3, #120]
	cbz	r2, .L444
	ldr	r2, [r3, #120]
	ldr	r0, [r3, #124]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L444:
	pop	{r4, pc}
.L482:
	.align	2
.L481:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI15_10_IRQHandler, .-EXTI15_10_IRQHandler
	.section	.bss.gpio_interrupt,"aw",%nobits
	.align	2
	.type	gpio_interrupt, %object
	.size	gpio_interrupt, 128
gpio_interrupt:
	.space	128
