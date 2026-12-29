@ Main firmware build of lib/u8g2/u8g2_buffer.c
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
	.file	"u8g2_buffer.c"
	.text
	.section	.text.u8g2_send_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_send_buffer, %function
u8g2_send_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, [r0]
	ldrb	r9, [r0, #56]	@ zero_extendqisi2
	ldrb	r7, [r0, #57]	@ zero_extendqisi2
	ldrb	r8, [r3, #17]	@ zero_extendqisi2
	mov	r4, r0
	movs	r6, #0
.L3:
	ldr	r3, [r4]
	ldr	r0, [r4, #52]
	ldrb	r3, [r3, #16]	@ zero_extendqisi2
	smulbb	r1, r3, r6
	lsls	r1, r1, #3
	uxth	r1, r1
	uxtb	r5, r6
	add	r0, r0, r1
	uxtab	r2, r7, r6
	adds	r5, r5, #1
	str	r0, [sp]
	uxtb	r2, r2
	movs	r1, #0
	mov	r0, r4
	uxtb	r5, r5
	bl	u8x8_DrawTile
	cmp	r9, r5
	bls	.L1
	adds	r6, r6, #1
	adds	r3, r7, r6
	uxtb	r3, r3
	cmp	r8, r3
	bhi	.L3
.L1:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	u8g2_send_buffer, .-u8g2_send_buffer
	.section	.text.u8g2_ClearBuffer,"ax",%progbits
	.align	1
	.global	u8g2_ClearBuffer
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_ClearBuffer, %function
u8g2_ClearBuffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldrb	r2, [r3, #16]	@ zero_extendqisi2
	ldrb	r3, [r0, #56]	@ zero_extendqisi2
	ldr	r0, [r0, #52]
	smulbb	r2, r2, r3
	lsls	r2, r2, #3
	movs	r1, #0
	b	memset
	.size	u8g2_ClearBuffer, .-u8g2_ClearBuffer
	.section	.text.u8g2_FillBuffer,"ax",%progbits
	.align	1
	.global	u8g2_FillBuffer
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_FillBuffer, %function
u8g2_FillBuffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldrb	r2, [r3, #16]	@ zero_extendqisi2
	ldrb	r3, [r0, #56]	@ zero_extendqisi2
	ldr	r0, [r0, #52]
	smulbb	r2, r2, r3
	lsls	r2, r2, #3
	movs	r1, #255
	b	memset
	.size	u8g2_FillBuffer, .-u8g2_FillBuffer
	.section	.text.u8g2_SendBuffer,"ax",%progbits
	.align	1
	.global	u8g2_SendBuffer
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SendBuffer, %function
u8g2_SendBuffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	u8g2_send_buffer
	mov	r0, r4
	pop	{r4, lr}
	b	u8x8_RefreshDisplay
	.size	u8g2_SendBuffer, .-u8g2_SendBuffer
	.section	.text.u8g2_SetBufferCurrTileRow,"ax",%progbits
	.align	1
	.global	u8g2_SetBufferCurrTileRow
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetBufferCurrTileRow, %function
u8g2_SetBufferCurrTileRow:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r0, #48]
	strb	r1, [r0, #57]
	mov	r4, r0
	ldr	r3, [r3]
	blx	r3
	ldr	r3, [r4, #48]
	mov	r0, r4
	ldr	r3, [r3, #4]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
	.size	u8g2_SetBufferCurrTileRow, .-u8g2_SetBufferCurrTileRow
	.section	.text.u8g2_FirstPage,"ax",%progbits
	.align	1
	.global	u8g2_FirstPage
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_FirstPage, %function
u8g2_FirstPage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #147]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r3, .L10
	bl	u8g2_ClearBuffer
.L10:
	mov	r0, r4
	movs	r1, #0
	pop	{r4, lr}
	b	u8g2_SetBufferCurrTileRow
	.size	u8g2_FirstPage, .-u8g2_FirstPage
	.section	.text.u8g2_NextPage,"ax",%progbits
	.align	1
	.global	u8g2_NextPage
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_NextPage, %function
u8g2_NextPage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	u8g2_send_buffer
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	ldrb	r5, [r4, #57]	@ zero_extendqisi2
	add	r5, r5, r3
	ldr	r3, [r4]
	ldrb	r3, [r3, #17]	@ zero_extendqisi2
	uxtb	r5, r5
	cmp	r3, r5
	bhi	.L15
	mov	r0, r4
	bl	u8x8_RefreshDisplay
	movs	r0, #0
.L16:
	pop	{r3, r4, r5, pc}
.L15:
	ldrb	r3, [r4, #147]	@ zero_extendqisi2
	cbz	r3, .L17
	mov	r0, r4
	bl	u8g2_ClearBuffer
.L17:
	mov	r0, r4
	mov	r1, r5
	bl	u8g2_SetBufferCurrTileRow
	movs	r0, #1
	b	.L16
	.size	u8g2_NextPage, .-u8g2_NextPage
	.section	.text.u8g2_UpdateDisplayArea,"ax",%progbits
	.align	1
	.global	u8g2_UpdateDisplayArea
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_UpdateDisplayArea, %function
u8g2_UpdateDisplayArea:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r10, r3
	ldr	r3, [r0]
	mov	r4, r2
	ldrb	r3, [r3, #17]	@ zero_extendqisi2
	ldrb	r2, [r0, #56]	@ zero_extendqisi2
	cmp	r2, r3
	mov	r5, r0
	mov	r8, r1
	bne	.L21
	ldrh	r9, [r0, #58]
	ldrb	r6, [sp, #40]	@ zero_extendqisi2
	ldr	r7, [r0, #52]
	mul	r3, r4, r9
	add	r3, r3, r1, lsl #3
	add	r6, r6, r4
	add	r7, r7, r3
	uxtb	r6, r6
.L23:
	cmp	r4, r6
	bne	.L24
.L21:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L24:
	str	r7, [sp]
	mov	r2, r4
	mov	r3, r10
	mov	r1, r8
	mov	r0, r5
	adds	r4, r4, #1
	bl	u8x8_DrawTile
	add	r7, r7, r9
	uxtb	r4, r4
	b	.L23
	.size	u8g2_UpdateDisplayArea, .-u8g2_UpdateDisplayArea
	.section	.text.u8g2_UpdateDisplay,"ax",%progbits
	.align	1
	.global	u8g2_UpdateDisplay
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_UpdateDisplay, %function
u8g2_UpdateDisplay:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	u8g2_send_buffer
	.size	u8g2_UpdateDisplay, .-u8g2_UpdateDisplay
	.section	.text.u8g2_WriteBufferPBM,"ax",%progbits
	.align	1
	.global	u8g2_WriteBufferPBM
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_WriteBufferPBM, %function
u8g2_WriteBufferPBM:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0]
	mov	r4, r0
	mov	r5, r1
	mov	r2, r1
	ldrb	r1, [r0, #56]	@ zero_extendqisi2
	ldrb	r0, [r3, #16]	@ zero_extendqisi2
	bl	u8x8_capture_write_pbm_pre
	ldr	r3, [r4]
	ldrb	r1, [r3, #16]	@ zero_extendqisi2
	str	r5, [sp]
	ldr	r3, .L28
	ldrb	r2, [r4, #56]	@ zero_extendqisi2
	ldr	r0, [r4, #52]
	bl	u8x8_capture_write_pbm_buffer
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L29:
	.align	2
.L28:
	.word	u8x8_capture_get_pixel_1
	.size	u8g2_WriteBufferPBM, .-u8g2_WriteBufferPBM
	.section	.text.u8g2_WriteBufferXBM,"ax",%progbits
	.align	1
	.global	u8g2_WriteBufferXBM
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_WriteBufferXBM, %function
u8g2_WriteBufferXBM:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0]
	mov	r4, r0
	mov	r5, r1
	mov	r2, r1
	ldrb	r1, [r0, #56]	@ zero_extendqisi2
	ldrb	r0, [r3, #16]	@ zero_extendqisi2
	bl	u8x8_capture_write_xbm_pre
	ldr	r3, [r4]
	ldrb	r1, [r3, #16]	@ zero_extendqisi2
	str	r5, [sp]
	ldr	r3, .L31
	ldrb	r2, [r4, #56]	@ zero_extendqisi2
	ldr	r0, [r4, #52]
	bl	u8x8_capture_write_xbm_buffer
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L32:
	.align	2
.L31:
	.word	u8x8_capture_get_pixel_1
	.size	u8g2_WriteBufferXBM, .-u8g2_WriteBufferXBM
	.section	.text.u8g2_WriteBufferPBM2,"ax",%progbits
	.align	1
	.global	u8g2_WriteBufferPBM2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_WriteBufferPBM2, %function
u8g2_WriteBufferPBM2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0]
	mov	r4, r0
	mov	r5, r1
	mov	r2, r1
	ldrb	r1, [r0, #56]	@ zero_extendqisi2
	ldrb	r0, [r3, #16]	@ zero_extendqisi2
	bl	u8x8_capture_write_pbm_pre
	ldr	r3, [r4]
	ldrb	r1, [r3, #16]	@ zero_extendqisi2
	str	r5, [sp]
	ldr	r3, .L34
	ldrb	r2, [r4, #56]	@ zero_extendqisi2
	ldr	r0, [r4, #52]
	bl	u8x8_capture_write_pbm_buffer
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L35:
	.align	2
.L34:
	.word	u8x8_capture_get_pixel_2
	.size	u8g2_WriteBufferPBM2, .-u8g2_WriteBufferPBM2
	.section	.text.u8g2_WriteBufferXBM2,"ax",%progbits
	.align	1
	.global	u8g2_WriteBufferXBM2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_WriteBufferXBM2, %function
u8g2_WriteBufferXBM2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0]
	mov	r4, r0
	mov	r5, r1
	mov	r2, r1
	ldrb	r1, [r0, #56]	@ zero_extendqisi2
	ldrb	r0, [r3, #16]	@ zero_extendqisi2
	bl	u8x8_capture_write_xbm_pre
	ldr	r3, [r4]
	ldrb	r1, [r3, #16]	@ zero_extendqisi2
	str	r5, [sp]
	ldr	r3, .L37
	ldrb	r2, [r4, #56]	@ zero_extendqisi2
	ldr	r0, [r4, #52]
	bl	u8x8_capture_write_xbm_buffer
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L38:
	.align	2
.L37:
	.word	u8x8_capture_get_pixel_2
	.size	u8g2_WriteBufferXBM2, .-u8g2_WriteBufferXBM2
