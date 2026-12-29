@ Main firmware build of lib/lfrfid/protocols/lfrfid_protocols.c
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
	.file	"lfrfid_protocols.c"
	.text
	.section	.text.lfrfid_protocol_write,"ax",%progbits
	.align	1
	.global	lfrfid_protocol_write
	.syntax unified
	.thumb
	.thumb_func
	.type	lfrfid_protocol_write, %function
lfrfid_protocol_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrb	r5, [r0]	@ zero_extendqisi2
	ubfx	r4, r1, #5, #3
	cbnz	r5, .L2
	mov	r2, r0
	add	r5, r3, r4, lsl #2
	str	r1, [r2, #4]!
.L3:
	cmp	r3, r5
	bne	.L4
	adds	r4, r4, #1
	str	r4, [r0, #36]
.L5:
	movs	r0, #1
.L6:
	pop	{r4, r5, pc}
.L4:
	ldr	r1, [r3], #4	@ unaligned
	rev	r1, r1
	str	r1, [r2, #4]!
	b	.L3
.L2:
	cmp	r5, #1
	bne	.L9
	cbz	r2, .L10
	mov	r1, r0
	add	r5, r3, r4, lsl #2
	str	r2, [r1, #20]!
.L7:
	cmp	r3, r5
	bne	.L8
	adds	r4, r4, #1
	movs	r3, #1
	lsls	r3, r3, r4
	subs	r3, r3, #1
	lsls	r3, r3, #4
	strh	r3, [r0, #68]	@ movhi
	b	.L5
.L8:
	ldr	r2, [r3], #4	@ unaligned
	rev	r2, r2
	.syntax unified
	rbit r2, r2
	.thumb
	.syntax unified
	str	r2, [r1, #4]!
	b	.L7
.L9:
	movs	r0, #0
	b	.L6
.L10:
	mov	r0, r2
	b	.L6
	.size	lfrfid_protocol_write, .-lfrfid_protocol_write
	.global	lfrfid_protocols
	.section	.rodata.lfrfid_protocols,"a"
	.align	2
	.type	lfrfid_protocols, %object
	.size	lfrfid_protocols, 104
lfrfid_protocols:
	.word	protocol_em4100
	.word	protocol_em4100_32
	.word	protocol_em4100_16
	.word	protocol_electra
	.word	protocol_h10301
	.word	protocol_idteck
	.word	protocol_indala26
	.word	protocol_indala224
	.word	protocol_io_prox_xsf
	.word	protocol_awid
	.word	protocol_fdx_a
	.word	protocol_fdx_b
	.word	protocol_hid_generic
	.word	protocol_hid_ex_generic
	.word	protocol_pyramid
	.word	protocol_viking
	.word	protocol_jablotron
	.word	protocol_paradox
	.word	protocol_pac_stanley
	.word	protocol_keri
	.word	protocol_gallagher
	.word	protocol_nexwatch
	.word	protocol_securakey
	.word	protocol_gproxii
	.word	protocol_noralsy
	.word	protocol_insta_fob
