@ Main firmware build of lib/u8g2/u8g2_d_memory.c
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
	.file	"u8g2_d_memory.c"
	.text
	.section	.text.u8g2_m_16_4_1,"ax",%progbits
	.align	1
	.global	u8g2_m_16_4_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_4_1, %function
u8g2_m_16_4_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L2
	bx	lr
.L3:
	.align	2
.L2:
	.word	buf.131
	.size	u8g2_m_16_4_1, .-u8g2_m_16_4_1
	.section	.text.u8g2_m_16_4_2,"ax",%progbits
	.align	1
	.global	u8g2_m_16_4_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_4_2, %function
u8g2_m_16_4_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L5
	bx	lr
.L6:
	.align	2
.L5:
	.word	buf.130
	.size	u8g2_m_16_4_2, .-u8g2_m_16_4_2
	.section	.text.u8g2_m_16_4_f,"ax",%progbits
	.align	1
	.global	u8g2_m_16_4_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_4_f, %function
u8g2_m_16_4_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #4
	strb	r3, [r0]
	ldr	r0, .L8
	bx	lr
.L9:
	.align	2
.L8:
	.word	buf.129
	.size	u8g2_m_16_4_f, .-u8g2_m_16_4_f
	.section	.text.u8g2_m_16_8_1,"ax",%progbits
	.align	1
	.global	u8g2_m_16_8_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_8_1, %function
u8g2_m_16_8_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L11
	bx	lr
.L12:
	.align	2
.L11:
	.word	buf.128
	.size	u8g2_m_16_8_1, .-u8g2_m_16_8_1
	.section	.text.u8g2_m_16_8_2,"ax",%progbits
	.align	1
	.global	u8g2_m_16_8_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_8_2, %function
u8g2_m_16_8_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L14
	bx	lr
.L15:
	.align	2
.L14:
	.word	buf.127
	.size	u8g2_m_16_8_2, .-u8g2_m_16_8_2
	.section	.text.u8g2_m_16_8_f,"ax",%progbits
	.align	1
	.global	u8g2_m_16_8_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_8_f, %function
u8g2_m_16_8_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	strb	r3, [r0]
	ldr	r0, .L17
	bx	lr
.L18:
	.align	2
.L17:
	.word	buf.126
	.size	u8g2_m_16_8_f, .-u8g2_m_16_8_f
	.section	.text.u8g2_m_9_5_1,"ax",%progbits
	.align	1
	.global	u8g2_m_9_5_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_9_5_1, %function
u8g2_m_9_5_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L20
	bx	lr
.L21:
	.align	2
.L20:
	.word	buf.125
	.size	u8g2_m_9_5_1, .-u8g2_m_9_5_1
	.section	.text.u8g2_m_9_5_2,"ax",%progbits
	.align	1
	.global	u8g2_m_9_5_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_9_5_2, %function
u8g2_m_9_5_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L23
	bx	lr
.L24:
	.align	2
.L23:
	.word	buf.124
	.size	u8g2_m_9_5_2, .-u8g2_m_9_5_2
	.section	.text.u8g2_m_9_5_f,"ax",%progbits
	.align	1
	.global	u8g2_m_9_5_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_9_5_f, %function
u8g2_m_9_5_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #5
	strb	r3, [r0]
	ldr	r0, .L26
	bx	lr
.L27:
	.align	2
.L26:
	.word	buf.123
	.size	u8g2_m_9_5_f, .-u8g2_m_9_5_f
	.section	.text.u8g2_m_8_4_1,"ax",%progbits
	.align	1
	.global	u8g2_m_8_4_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_4_1, %function
u8g2_m_8_4_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L29
	bx	lr
.L30:
	.align	2
.L29:
	.word	buf.122
	.size	u8g2_m_8_4_1, .-u8g2_m_8_4_1
	.section	.text.u8g2_m_8_4_2,"ax",%progbits
	.align	1
	.global	u8g2_m_8_4_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_4_2, %function
u8g2_m_8_4_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L32
	bx	lr
.L33:
	.align	2
.L32:
	.word	buf.121
	.size	u8g2_m_8_4_2, .-u8g2_m_8_4_2
	.section	.text.u8g2_m_8_4_f,"ax",%progbits
	.align	1
	.global	u8g2_m_8_4_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_4_f, %function
u8g2_m_8_4_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #4
	strb	r3, [r0]
	ldr	r0, .L35
	bx	lr
.L36:
	.align	2
.L35:
	.word	buf.120
	.size	u8g2_m_8_4_f, .-u8g2_m_8_4_f
	.section	.text.u8g2_m_8_16_1,"ax",%progbits
	.align	1
	.global	u8g2_m_8_16_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_16_1, %function
u8g2_m_8_16_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L38
	bx	lr
.L39:
	.align	2
.L38:
	.word	buf.119
	.size	u8g2_m_8_16_1, .-u8g2_m_8_16_1
	.section	.text.u8g2_m_8_16_2,"ax",%progbits
	.align	1
	.global	u8g2_m_8_16_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_16_2, %function
u8g2_m_8_16_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L41
	bx	lr
.L42:
	.align	2
.L41:
	.word	buf.118
	.size	u8g2_m_8_16_2, .-u8g2_m_8_16_2
	.section	.text.u8g2_m_8_16_f,"ax",%progbits
	.align	1
	.global	u8g2_m_8_16_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_16_f, %function
u8g2_m_8_16_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #16
	strb	r3, [r0]
	ldr	r0, .L44
	bx	lr
.L45:
	.align	2
.L44:
	.word	buf.117
	.size	u8g2_m_8_16_f, .-u8g2_m_8_16_f
	.section	.text.u8g2_m_12_12_1,"ax",%progbits
	.align	1
	.global	u8g2_m_12_12_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_12_1, %function
u8g2_m_12_12_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L47
	bx	lr
.L48:
	.align	2
.L47:
	.word	buf.116
	.size	u8g2_m_12_12_1, .-u8g2_m_12_12_1
	.section	.text.u8g2_m_12_12_2,"ax",%progbits
	.align	1
	.global	u8g2_m_12_12_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_12_2, %function
u8g2_m_12_12_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L50
	bx	lr
.L51:
	.align	2
.L50:
	.word	buf.115
	.size	u8g2_m_12_12_2, .-u8g2_m_12_12_2
	.section	.text.u8g2_m_12_12_f,"ax",%progbits
	.align	1
	.global	u8g2_m_12_12_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_12_f, %function
u8g2_m_12_12_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #12
	strb	r3, [r0]
	ldr	r0, .L53
	bx	lr
.L54:
	.align	2
.L53:
	.word	buf.114
	.size	u8g2_m_12_12_f, .-u8g2_m_12_12_f
	.section	.text.u8g2_m_16_16_1,"ax",%progbits
	.align	1
	.global	u8g2_m_16_16_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_16_1, %function
u8g2_m_16_16_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L56
	bx	lr
.L57:
	.align	2
.L56:
	.word	buf.113
	.size	u8g2_m_16_16_1, .-u8g2_m_16_16_1
	.section	.text.u8g2_m_16_16_2,"ax",%progbits
	.align	1
	.global	u8g2_m_16_16_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_16_2, %function
u8g2_m_16_16_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L59
	bx	lr
.L60:
	.align	2
.L59:
	.word	buf.112
	.size	u8g2_m_16_16_2, .-u8g2_m_16_16_2
	.section	.text.u8g2_m_16_16_f,"ax",%progbits
	.align	1
	.global	u8g2_m_16_16_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_16_f, %function
u8g2_m_16_16_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #16
	strb	r3, [r0]
	ldr	r0, .L62
	bx	lr
.L63:
	.align	2
.L62:
	.word	buf.111
	.size	u8g2_m_16_16_f, .-u8g2_m_16_16_f
	.section	.text.u8g2_m_20_20_1,"ax",%progbits
	.align	1
	.global	u8g2_m_20_20_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_20_1, %function
u8g2_m_20_20_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L65
	bx	lr
.L66:
	.align	2
.L65:
	.word	buf.110
	.size	u8g2_m_20_20_1, .-u8g2_m_20_20_1
	.section	.text.u8g2_m_20_20_2,"ax",%progbits
	.align	1
	.global	u8g2_m_20_20_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_20_2, %function
u8g2_m_20_20_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L68
	bx	lr
.L69:
	.align	2
.L68:
	.word	buf.109
	.size	u8g2_m_20_20_2, .-u8g2_m_20_20_2
	.section	.text.u8g2_m_20_20_f,"ax",%progbits
	.align	1
	.global	u8g2_m_20_20_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_20_f, %function
u8g2_m_20_20_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #20
	strb	r3, [r0]
	ldr	r0, .L71
	bx	lr
.L72:
	.align	2
.L71:
	.word	buf.108
	.size	u8g2_m_20_20_f, .-u8g2_m_20_20_f
	.section	.text.u8g2_m_32_8_1,"ax",%progbits
	.align	1
	.global	u8g2_m_32_8_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_8_1, %function
u8g2_m_32_8_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L74
	bx	lr
.L75:
	.align	2
.L74:
	.word	buf.107
	.size	u8g2_m_32_8_1, .-u8g2_m_32_8_1
	.section	.text.u8g2_m_32_8_2,"ax",%progbits
	.align	1
	.global	u8g2_m_32_8_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_8_2, %function
u8g2_m_32_8_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L77
	bx	lr
.L78:
	.align	2
.L77:
	.word	buf.106
	.size	u8g2_m_32_8_2, .-u8g2_m_32_8_2
	.section	.text.u8g2_m_32_8_f,"ax",%progbits
	.align	1
	.global	u8g2_m_32_8_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_8_f, %function
u8g2_m_32_8_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	strb	r3, [r0]
	ldr	r0, .L80
	bx	lr
.L81:
	.align	2
.L80:
	.word	buf.105
	.size	u8g2_m_32_8_f, .-u8g2_m_32_8_f
	.section	.text.u8g2_m_8_6_1,"ax",%progbits
	.align	1
	.global	u8g2_m_8_6_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_6_1, %function
u8g2_m_8_6_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L83
	bx	lr
.L84:
	.align	2
.L83:
	.word	buf.104
	.size	u8g2_m_8_6_1, .-u8g2_m_8_6_1
	.section	.text.u8g2_m_8_6_2,"ax",%progbits
	.align	1
	.global	u8g2_m_8_6_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_6_2, %function
u8g2_m_8_6_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L86
	bx	lr
.L87:
	.align	2
.L86:
	.word	buf.103
	.size	u8g2_m_8_6_2, .-u8g2_m_8_6_2
	.section	.text.u8g2_m_8_6_f,"ax",%progbits
	.align	1
	.global	u8g2_m_8_6_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_6_f, %function
u8g2_m_8_6_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #6
	strb	r3, [r0]
	ldr	r0, .L89
	bx	lr
.L90:
	.align	2
.L89:
	.word	buf.102
	.size	u8g2_m_8_6_f, .-u8g2_m_8_6_f
	.section	.text.u8g2_m_6_8_1,"ax",%progbits
	.align	1
	.global	u8g2_m_6_8_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_6_8_1, %function
u8g2_m_6_8_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L92
	bx	lr
.L93:
	.align	2
.L92:
	.word	buf.101
	.size	u8g2_m_6_8_1, .-u8g2_m_6_8_1
	.section	.text.u8g2_m_6_8_2,"ax",%progbits
	.align	1
	.global	u8g2_m_6_8_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_6_8_2, %function
u8g2_m_6_8_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L95
	bx	lr
.L96:
	.align	2
.L95:
	.word	buf.100
	.size	u8g2_m_6_8_2, .-u8g2_m_6_8_2
	.section	.text.u8g2_m_6_8_f,"ax",%progbits
	.align	1
	.global	u8g2_m_6_8_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_6_8_f, %function
u8g2_m_6_8_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	strb	r3, [r0]
	ldr	r0, .L98
	bx	lr
.L99:
	.align	2
.L98:
	.word	buf.99
	.size	u8g2_m_6_8_f, .-u8g2_m_6_8_f
	.section	.text.u8g2_m_12_2_1,"ax",%progbits
	.align	1
	.global	u8g2_m_12_2_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_2_1, %function
u8g2_m_12_2_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L101
	bx	lr
.L102:
	.align	2
.L101:
	.word	buf.98
	.size	u8g2_m_12_2_1, .-u8g2_m_12_2_1
	.section	.text.u8g2_m_12_2_2,"ax",%progbits
	.align	1
	.global	u8g2_m_12_2_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_2_2, %function
u8g2_m_12_2_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L104
	bx	lr
.L105:
	.align	2
.L104:
	.word	buf.97
	.size	u8g2_m_12_2_2, .-u8g2_m_12_2_2
	.section	.text.u8g2_m_12_2_f,"ax",%progbits
	.align	1
	.global	u8g2_m_12_2_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_2_f, %function
u8g2_m_12_2_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L107
	bx	lr
.L108:
	.align	2
.L107:
	.word	buf.96
	.size	u8g2_m_12_2_f, .-u8g2_m_12_2_f
	.section	.text.u8g2_m_16_12_1,"ax",%progbits
	.align	1
	.global	u8g2_m_16_12_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_12_1, %function
u8g2_m_16_12_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L110
	bx	lr
.L111:
	.align	2
.L110:
	.word	buf.95
	.size	u8g2_m_16_12_1, .-u8g2_m_16_12_1
	.section	.text.u8g2_m_16_12_2,"ax",%progbits
	.align	1
	.global	u8g2_m_16_12_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_12_2, %function
u8g2_m_16_12_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L113
	bx	lr
.L114:
	.align	2
.L113:
	.word	buf.94
	.size	u8g2_m_16_12_2, .-u8g2_m_16_12_2
	.section	.text.u8g2_m_16_12_f,"ax",%progbits
	.align	1
	.global	u8g2_m_16_12_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_16_12_f, %function
u8g2_m_16_12_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #12
	strb	r3, [r0]
	ldr	r0, .L116
	bx	lr
.L117:
	.align	2
.L116:
	.word	buf.93
	.size	u8g2_m_16_12_f, .-u8g2_m_16_12_f
	.section	.text.u8g2_m_32_4_1,"ax",%progbits
	.align	1
	.global	u8g2_m_32_4_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_4_1, %function
u8g2_m_32_4_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L119
	bx	lr
.L120:
	.align	2
.L119:
	.word	buf.92
	.size	u8g2_m_32_4_1, .-u8g2_m_32_4_1
	.section	.text.u8g2_m_32_4_2,"ax",%progbits
	.align	1
	.global	u8g2_m_32_4_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_4_2, %function
u8g2_m_32_4_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L122
	bx	lr
.L123:
	.align	2
.L122:
	.word	buf.91
	.size	u8g2_m_32_4_2, .-u8g2_m_32_4_2
	.section	.text.u8g2_m_32_4_f,"ax",%progbits
	.align	1
	.global	u8g2_m_32_4_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_4_f, %function
u8g2_m_32_4_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #4
	strb	r3, [r0]
	ldr	r0, .L125
	bx	lr
.L126:
	.align	2
.L125:
	.word	buf.90
	.size	u8g2_m_32_4_f, .-u8g2_m_32_4_f
	.section	.text.u8g2_m_12_8_1,"ax",%progbits
	.align	1
	.global	u8g2_m_12_8_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_8_1, %function
u8g2_m_12_8_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L128
	bx	lr
.L129:
	.align	2
.L128:
	.word	buf.89
	.size	u8g2_m_12_8_1, .-u8g2_m_12_8_1
	.section	.text.u8g2_m_12_8_2,"ax",%progbits
	.align	1
	.global	u8g2_m_12_8_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_8_2, %function
u8g2_m_12_8_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L131
	bx	lr
.L132:
	.align	2
.L131:
	.word	buf.88
	.size	u8g2_m_12_8_2, .-u8g2_m_12_8_2
	.section	.text.u8g2_m_12_8_f,"ax",%progbits
	.align	1
	.global	u8g2_m_12_8_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_8_f, %function
u8g2_m_12_8_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	strb	r3, [r0]
	ldr	r0, .L134
	bx	lr
.L135:
	.align	2
.L134:
	.word	buf.87
	.size	u8g2_m_12_8_f, .-u8g2_m_12_8_f
	.section	.text.u8g2_m_24_4_1,"ax",%progbits
	.align	1
	.global	u8g2_m_24_4_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_4_1, %function
u8g2_m_24_4_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L137
	bx	lr
.L138:
	.align	2
.L137:
	.word	buf.86
	.size	u8g2_m_24_4_1, .-u8g2_m_24_4_1
	.section	.text.u8g2_m_24_4_2,"ax",%progbits
	.align	1
	.global	u8g2_m_24_4_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_4_2, %function
u8g2_m_24_4_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L140
	bx	lr
.L141:
	.align	2
.L140:
	.word	buf.85
	.size	u8g2_m_24_4_2, .-u8g2_m_24_4_2
	.section	.text.u8g2_m_24_4_f,"ax",%progbits
	.align	1
	.global	u8g2_m_24_4_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_4_f, %function
u8g2_m_24_4_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #4
	strb	r3, [r0]
	ldr	r0, .L143
	bx	lr
.L144:
	.align	2
.L143:
	.word	buf.84
	.size	u8g2_m_24_4_f, .-u8g2_m_24_4_f
	.section	.text.u8g2_m_50_30_1,"ax",%progbits
	.align	1
	.global	u8g2_m_50_30_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_50_30_1, %function
u8g2_m_50_30_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L146
	bx	lr
.L147:
	.align	2
.L146:
	.word	buf.83
	.size	u8g2_m_50_30_1, .-u8g2_m_50_30_1
	.section	.text.u8g2_m_50_30_2,"ax",%progbits
	.align	1
	.global	u8g2_m_50_30_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_50_30_2, %function
u8g2_m_50_30_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L149
	bx	lr
.L150:
	.align	2
.L149:
	.word	buf.82
	.size	u8g2_m_50_30_2, .-u8g2_m_50_30_2
	.section	.text.u8g2_m_50_30_f,"ax",%progbits
	.align	1
	.global	u8g2_m_50_30_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_50_30_f, %function
u8g2_m_50_30_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #30
	strb	r3, [r0]
	ldr	r0, .L152
	bx	lr
.L153:
	.align	2
.L152:
	.word	buf.81
	.size	u8g2_m_50_30_f, .-u8g2_m_50_30_f
	.section	.text.u8g2_m_18_21_1,"ax",%progbits
	.align	1
	.global	u8g2_m_18_21_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_18_21_1, %function
u8g2_m_18_21_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L155
	bx	lr
.L156:
	.align	2
.L155:
	.word	buf.80
	.size	u8g2_m_18_21_1, .-u8g2_m_18_21_1
	.section	.text.u8g2_m_18_21_2,"ax",%progbits
	.align	1
	.global	u8g2_m_18_21_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_18_21_2, %function
u8g2_m_18_21_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L158
	bx	lr
.L159:
	.align	2
.L158:
	.word	buf.79
	.size	u8g2_m_18_21_2, .-u8g2_m_18_21_2
	.section	.text.u8g2_m_18_21_f,"ax",%progbits
	.align	1
	.global	u8g2_m_18_21_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_18_21_f, %function
u8g2_m_18_21_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #21
	strb	r3, [r0]
	ldr	r0, .L161
	bx	lr
.L162:
	.align	2
.L161:
	.word	buf.78
	.size	u8g2_m_18_21_f, .-u8g2_m_18_21_f
	.section	.text.u8g2_m_13_8_1,"ax",%progbits
	.align	1
	.global	u8g2_m_13_8_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_13_8_1, %function
u8g2_m_13_8_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L164
	bx	lr
.L165:
	.align	2
.L164:
	.word	buf.77
	.size	u8g2_m_13_8_1, .-u8g2_m_13_8_1
	.section	.text.u8g2_m_13_8_2,"ax",%progbits
	.align	1
	.global	u8g2_m_13_8_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_13_8_2, %function
u8g2_m_13_8_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L167
	bx	lr
.L168:
	.align	2
.L167:
	.word	buf.76
	.size	u8g2_m_13_8_2, .-u8g2_m_13_8_2
	.section	.text.u8g2_m_13_8_f,"ax",%progbits
	.align	1
	.global	u8g2_m_13_8_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_13_8_f, %function
u8g2_m_13_8_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	strb	r3, [r0]
	ldr	r0, .L170
	bx	lr
.L171:
	.align	2
.L170:
	.word	buf.75
	.size	u8g2_m_13_8_f, .-u8g2_m_13_8_f
	.section	.text.u8g2_m_11_6_1,"ax",%progbits
	.align	1
	.global	u8g2_m_11_6_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_11_6_1, %function
u8g2_m_11_6_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L173
	bx	lr
.L174:
	.align	2
.L173:
	.word	buf.74
	.size	u8g2_m_11_6_1, .-u8g2_m_11_6_1
	.section	.text.u8g2_m_11_6_2,"ax",%progbits
	.align	1
	.global	u8g2_m_11_6_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_11_6_2, %function
u8g2_m_11_6_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L176
	bx	lr
.L177:
	.align	2
.L176:
	.word	buf.73
	.size	u8g2_m_11_6_2, .-u8g2_m_11_6_2
	.section	.text.u8g2_m_11_6_f,"ax",%progbits
	.align	1
	.global	u8g2_m_11_6_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_11_6_f, %function
u8g2_m_11_6_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #6
	strb	r3, [r0]
	ldr	r0, .L179
	bx	lr
.L180:
	.align	2
.L179:
	.word	buf.72
	.size	u8g2_m_11_6_f, .-u8g2_m_11_6_f
	.section	.text.u8g2_m_12_9_1,"ax",%progbits
	.align	1
	.global	u8g2_m_12_9_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_9_1, %function
u8g2_m_12_9_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L182
	bx	lr
.L183:
	.align	2
.L182:
	.word	buf.71
	.size	u8g2_m_12_9_1, .-u8g2_m_12_9_1
	.section	.text.u8g2_m_12_9_2,"ax",%progbits
	.align	1
	.global	u8g2_m_12_9_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_9_2, %function
u8g2_m_12_9_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L185
	bx	lr
.L186:
	.align	2
.L185:
	.word	buf.70
	.size	u8g2_m_12_9_2, .-u8g2_m_12_9_2
	.section	.text.u8g2_m_12_9_f,"ax",%progbits
	.align	1
	.global	u8g2_m_12_9_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_12_9_f, %function
u8g2_m_12_9_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #9
	strb	r3, [r0]
	ldr	r0, .L188
	bx	lr
.L189:
	.align	2
.L188:
	.word	buf.69
	.size	u8g2_m_12_9_f, .-u8g2_m_12_9_f
	.section	.text.u8g2_m_24_8_1,"ax",%progbits
	.align	1
	.global	u8g2_m_24_8_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_8_1, %function
u8g2_m_24_8_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L191
	bx	lr
.L192:
	.align	2
.L191:
	.word	buf.68
	.size	u8g2_m_24_8_1, .-u8g2_m_24_8_1
	.section	.text.u8g2_m_24_8_2,"ax",%progbits
	.align	1
	.global	u8g2_m_24_8_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_8_2, %function
u8g2_m_24_8_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L194
	bx	lr
.L195:
	.align	2
.L194:
	.word	buf.67
	.size	u8g2_m_24_8_2, .-u8g2_m_24_8_2
	.section	.text.u8g2_m_24_8_f,"ax",%progbits
	.align	1
	.global	u8g2_m_24_8_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_8_f, %function
u8g2_m_24_8_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	strb	r3, [r0]
	ldr	r0, .L197
	bx	lr
.L198:
	.align	2
.L197:
	.word	buf.66
	.size	u8g2_m_24_8_f, .-u8g2_m_24_8_f
	.section	.text.u8g2_m_30_8_1,"ax",%progbits
	.align	1
	.global	u8g2_m_30_8_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_8_1, %function
u8g2_m_30_8_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L200
	bx	lr
.L201:
	.align	2
.L200:
	.word	buf.65
	.size	u8g2_m_30_8_1, .-u8g2_m_30_8_1
	.section	.text.u8g2_m_30_8_2,"ax",%progbits
	.align	1
	.global	u8g2_m_30_8_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_8_2, %function
u8g2_m_30_8_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L203
	bx	lr
.L204:
	.align	2
.L203:
	.word	buf.64
	.size	u8g2_m_30_8_2, .-u8g2_m_30_8_2
	.section	.text.u8g2_m_30_8_f,"ax",%progbits
	.align	1
	.global	u8g2_m_30_8_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_8_f, %function
u8g2_m_30_8_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	strb	r3, [r0]
	ldr	r0, .L206
	bx	lr
.L207:
	.align	2
.L206:
	.word	buf.63
	.size	u8g2_m_30_8_f, .-u8g2_m_30_8_f
	.section	.text.u8g2_m_30_15_1,"ax",%progbits
	.align	1
	.global	u8g2_m_30_15_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_15_1, %function
u8g2_m_30_15_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L209
	bx	lr
.L210:
	.align	2
.L209:
	.word	buf.62
	.size	u8g2_m_30_15_1, .-u8g2_m_30_15_1
	.section	.text.u8g2_m_30_15_2,"ax",%progbits
	.align	1
	.global	u8g2_m_30_15_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_15_2, %function
u8g2_m_30_15_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L212
	bx	lr
.L213:
	.align	2
.L212:
	.word	buf.61
	.size	u8g2_m_30_15_2, .-u8g2_m_30_15_2
	.section	.text.u8g2_m_30_15_f,"ax",%progbits
	.align	1
	.global	u8g2_m_30_15_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_15_f, %function
u8g2_m_30_15_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #15
	strb	r3, [r0]
	ldr	r0, .L215
	bx	lr
.L216:
	.align	2
.L215:
	.word	buf.60
	.size	u8g2_m_30_15_f, .-u8g2_m_30_15_f
	.section	.text.u8g2_m_30_16_1,"ax",%progbits
	.align	1
	.global	u8g2_m_30_16_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_16_1, %function
u8g2_m_30_16_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L218
	bx	lr
.L219:
	.align	2
.L218:
	.word	buf.59
	.size	u8g2_m_30_16_1, .-u8g2_m_30_16_1
	.section	.text.u8g2_m_30_16_2,"ax",%progbits
	.align	1
	.global	u8g2_m_30_16_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_16_2, %function
u8g2_m_30_16_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L221
	bx	lr
.L222:
	.align	2
.L221:
	.word	buf.58
	.size	u8g2_m_30_16_2, .-u8g2_m_30_16_2
	.section	.text.u8g2_m_30_16_f,"ax",%progbits
	.align	1
	.global	u8g2_m_30_16_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_16_f, %function
u8g2_m_30_16_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #16
	strb	r3, [r0]
	ldr	r0, .L224
	bx	lr
.L225:
	.align	2
.L224:
	.word	buf.57
	.size	u8g2_m_30_16_f, .-u8g2_m_30_16_f
	.section	.text.u8g2_m_20_16_1,"ax",%progbits
	.align	1
	.global	u8g2_m_20_16_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_16_1, %function
u8g2_m_20_16_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L227
	bx	lr
.L228:
	.align	2
.L227:
	.word	buf.56
	.size	u8g2_m_20_16_1, .-u8g2_m_20_16_1
	.section	.text.u8g2_m_20_16_2,"ax",%progbits
	.align	1
	.global	u8g2_m_20_16_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_16_2, %function
u8g2_m_20_16_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L230
	bx	lr
.L231:
	.align	2
.L230:
	.word	buf.55
	.size	u8g2_m_20_16_2, .-u8g2_m_20_16_2
	.section	.text.u8g2_m_20_16_f,"ax",%progbits
	.align	1
	.global	u8g2_m_20_16_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_16_f, %function
u8g2_m_20_16_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #16
	strb	r3, [r0]
	ldr	r0, .L233
	bx	lr
.L234:
	.align	2
.L233:
	.word	buf.54
	.size	u8g2_m_20_16_f, .-u8g2_m_20_16_f
	.section	.text.u8g2_m_20_13_1,"ax",%progbits
	.align	1
	.global	u8g2_m_20_13_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_13_1, %function
u8g2_m_20_13_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L236
	bx	lr
.L237:
	.align	2
.L236:
	.word	buf.53
	.size	u8g2_m_20_13_1, .-u8g2_m_20_13_1
	.section	.text.u8g2_m_20_13_2,"ax",%progbits
	.align	1
	.global	u8g2_m_20_13_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_13_2, %function
u8g2_m_20_13_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L239
	bx	lr
.L240:
	.align	2
.L239:
	.word	buf.52
	.size	u8g2_m_20_13_2, .-u8g2_m_20_13_2
	.section	.text.u8g2_m_20_13_f,"ax",%progbits
	.align	1
	.global	u8g2_m_20_13_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_13_f, %function
u8g2_m_20_13_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #13
	strb	r3, [r0]
	ldr	r0, .L242
	bx	lr
.L243:
	.align	2
.L242:
	.word	buf.51
	.size	u8g2_m_20_13_f, .-u8g2_m_20_13_f
	.section	.text.u8g2_m_30_20_1,"ax",%progbits
	.align	1
	.global	u8g2_m_30_20_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_20_1, %function
u8g2_m_30_20_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L245
	bx	lr
.L246:
	.align	2
.L245:
	.word	buf.50
	.size	u8g2_m_30_20_1, .-u8g2_m_30_20_1
	.section	.text.u8g2_m_30_20_2,"ax",%progbits
	.align	1
	.global	u8g2_m_30_20_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_20_2, %function
u8g2_m_30_20_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L248
	bx	lr
.L249:
	.align	2
.L248:
	.word	buf.49
	.size	u8g2_m_30_20_2, .-u8g2_m_30_20_2
	.section	.text.u8g2_m_30_20_f,"ax",%progbits
	.align	1
	.global	u8g2_m_30_20_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_30_20_f, %function
u8g2_m_30_20_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #20
	strb	r3, [r0]
	ldr	r0, .L251
	bx	lr
.L252:
	.align	2
.L251:
	.word	buf.48
	.size	u8g2_m_30_20_f, .-u8g2_m_30_20_f
	.section	.text.u8g2_m_40_30_1,"ax",%progbits
	.align	1
	.global	u8g2_m_40_30_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_40_30_1, %function
u8g2_m_40_30_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L254
	bx	lr
.L255:
	.align	2
.L254:
	.word	buf.47
	.size	u8g2_m_40_30_1, .-u8g2_m_40_30_1
	.section	.text.u8g2_m_40_30_2,"ax",%progbits
	.align	1
	.global	u8g2_m_40_30_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_40_30_2, %function
u8g2_m_40_30_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L257
	bx	lr
.L258:
	.align	2
.L257:
	.word	buf.46
	.size	u8g2_m_40_30_2, .-u8g2_m_40_30_2
	.section	.text.u8g2_m_40_30_f,"ax",%progbits
	.align	1
	.global	u8g2_m_40_30_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_40_30_f, %function
u8g2_m_40_30_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #30
	strb	r3, [r0]
	ldr	r0, .L260
	bx	lr
.L261:
	.align	2
.L260:
	.word	buf.45
	.size	u8g2_m_40_30_f, .-u8g2_m_40_30_f
	.section	.text.u8g2_m_17_4_1,"ax",%progbits
	.align	1
	.global	u8g2_m_17_4_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_17_4_1, %function
u8g2_m_17_4_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L263
	bx	lr
.L264:
	.align	2
.L263:
	.word	buf.44
	.size	u8g2_m_17_4_1, .-u8g2_m_17_4_1
	.section	.text.u8g2_m_17_4_2,"ax",%progbits
	.align	1
	.global	u8g2_m_17_4_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_17_4_2, %function
u8g2_m_17_4_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L266
	bx	lr
.L267:
	.align	2
.L266:
	.word	buf.43
	.size	u8g2_m_17_4_2, .-u8g2_m_17_4_2
	.section	.text.u8g2_m_17_4_f,"ax",%progbits
	.align	1
	.global	u8g2_m_17_4_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_17_4_f, %function
u8g2_m_17_4_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #4
	strb	r3, [r0]
	ldr	r0, .L269
	bx	lr
.L270:
	.align	2
.L269:
	.word	buf.42
	.size	u8g2_m_17_4_f, .-u8g2_m_17_4_f
	.section	.text.u8g2_m_17_8_1,"ax",%progbits
	.align	1
	.global	u8g2_m_17_8_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_17_8_1, %function
u8g2_m_17_8_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L272
	bx	lr
.L273:
	.align	2
.L272:
	.word	buf.41
	.size	u8g2_m_17_8_1, .-u8g2_m_17_8_1
	.section	.text.u8g2_m_17_8_2,"ax",%progbits
	.align	1
	.global	u8g2_m_17_8_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_17_8_2, %function
u8g2_m_17_8_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L275
	bx	lr
.L276:
	.align	2
.L275:
	.word	buf.40
	.size	u8g2_m_17_8_2, .-u8g2_m_17_8_2
	.section	.text.u8g2_m_17_8_f,"ax",%progbits
	.align	1
	.global	u8g2_m_17_8_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_17_8_f, %function
u8g2_m_17_8_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	strb	r3, [r0]
	ldr	r0, .L278
	bx	lr
.L279:
	.align	2
.L278:
	.word	buf.39
	.size	u8g2_m_17_8_f, .-u8g2_m_17_8_f
	.section	.text.u8g2_m_48_17_1,"ax",%progbits
	.align	1
	.global	u8g2_m_48_17_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_48_17_1, %function
u8g2_m_48_17_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L281
	bx	lr
.L282:
	.align	2
.L281:
	.word	buf.38
	.size	u8g2_m_48_17_1, .-u8g2_m_48_17_1
	.section	.text.u8g2_m_48_17_2,"ax",%progbits
	.align	1
	.global	u8g2_m_48_17_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_48_17_2, %function
u8g2_m_48_17_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L284
	bx	lr
.L285:
	.align	2
.L284:
	.word	buf.37
	.size	u8g2_m_48_17_2, .-u8g2_m_48_17_2
	.section	.text.u8g2_m_48_17_f,"ax",%progbits
	.align	1
	.global	u8g2_m_48_17_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_48_17_f, %function
u8g2_m_48_17_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #17
	strb	r3, [r0]
	ldr	r0, .L287
	bx	lr
.L288:
	.align	2
.L287:
	.word	buf.36
	.size	u8g2_m_48_17_f, .-u8g2_m_48_17_f
	.section	.text.u8g2_m_32_16_1,"ax",%progbits
	.align	1
	.global	u8g2_m_32_16_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_16_1, %function
u8g2_m_32_16_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L290
	bx	lr
.L291:
	.align	2
.L290:
	.word	buf.35
	.size	u8g2_m_32_16_1, .-u8g2_m_32_16_1
	.section	.text.u8g2_m_32_16_2,"ax",%progbits
	.align	1
	.global	u8g2_m_32_16_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_16_2, %function
u8g2_m_32_16_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L293
	bx	lr
.L294:
	.align	2
.L293:
	.word	buf.34
	.size	u8g2_m_32_16_2, .-u8g2_m_32_16_2
	.section	.text.u8g2_m_32_16_f,"ax",%progbits
	.align	1
	.global	u8g2_m_32_16_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_16_f, %function
u8g2_m_32_16_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #16
	strb	r3, [r0]
	ldr	r0, .L296
	bx	lr
.L297:
	.align	2
.L296:
	.word	buf.33
	.size	u8g2_m_32_16_f, .-u8g2_m_32_16_f
	.section	.text.u8g2_m_32_20_1,"ax",%progbits
	.align	1
	.global	u8g2_m_32_20_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_20_1, %function
u8g2_m_32_20_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L299
	bx	lr
.L300:
	.align	2
.L299:
	.word	buf.32
	.size	u8g2_m_32_20_1, .-u8g2_m_32_20_1
	.section	.text.u8g2_m_32_20_2,"ax",%progbits
	.align	1
	.global	u8g2_m_32_20_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_20_2, %function
u8g2_m_32_20_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L302
	bx	lr
.L303:
	.align	2
.L302:
	.word	buf.31
	.size	u8g2_m_32_20_2, .-u8g2_m_32_20_2
	.section	.text.u8g2_m_32_20_f,"ax",%progbits
	.align	1
	.global	u8g2_m_32_20_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_32_20_f, %function
u8g2_m_32_20_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #20
	strb	r3, [r0]
	ldr	r0, .L305
	bx	lr
.L306:
	.align	2
.L305:
	.word	buf.30
	.size	u8g2_m_32_20_f, .-u8g2_m_32_20_f
	.section	.text.u8g2_m_22_13_1,"ax",%progbits
	.align	1
	.global	u8g2_m_22_13_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_22_13_1, %function
u8g2_m_22_13_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L308
	bx	lr
.L309:
	.align	2
.L308:
	.word	buf.29
	.size	u8g2_m_22_13_1, .-u8g2_m_22_13_1
	.section	.text.u8g2_m_22_13_2,"ax",%progbits
	.align	1
	.global	u8g2_m_22_13_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_22_13_2, %function
u8g2_m_22_13_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L311
	bx	lr
.L312:
	.align	2
.L311:
	.word	buf.28
	.size	u8g2_m_22_13_2, .-u8g2_m_22_13_2
	.section	.text.u8g2_m_22_13_f,"ax",%progbits
	.align	1
	.global	u8g2_m_22_13_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_22_13_f, %function
u8g2_m_22_13_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #13
	strb	r3, [r0]
	ldr	r0, .L314
	bx	lr
.L315:
	.align	2
.L314:
	.word	buf.27
	.size	u8g2_m_22_13_f, .-u8g2_m_22_13_f
	.section	.text.u8g2_m_24_12_1,"ax",%progbits
	.align	1
	.global	u8g2_m_24_12_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_12_1, %function
u8g2_m_24_12_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L317
	bx	lr
.L318:
	.align	2
.L317:
	.word	buf.26
	.size	u8g2_m_24_12_1, .-u8g2_m_24_12_1
	.section	.text.u8g2_m_24_12_2,"ax",%progbits
	.align	1
	.global	u8g2_m_24_12_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_12_2, %function
u8g2_m_24_12_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L320
	bx	lr
.L321:
	.align	2
.L320:
	.word	buf.25
	.size	u8g2_m_24_12_2, .-u8g2_m_24_12_2
	.section	.text.u8g2_m_24_12_f,"ax",%progbits
	.align	1
	.global	u8g2_m_24_12_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_24_12_f, %function
u8g2_m_24_12_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #12
	strb	r3, [r0]
	ldr	r0, .L323
	bx	lr
.L324:
	.align	2
.L323:
	.word	buf.24
	.size	u8g2_m_24_12_f, .-u8g2_m_24_12_f
	.section	.text.u8g2_m_20_10_1,"ax",%progbits
	.align	1
	.global	u8g2_m_20_10_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_10_1, %function
u8g2_m_20_10_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L326
	bx	lr
.L327:
	.align	2
.L326:
	.word	buf.23
	.size	u8g2_m_20_10_1, .-u8g2_m_20_10_1
	.section	.text.u8g2_m_20_10_2,"ax",%progbits
	.align	1
	.global	u8g2_m_20_10_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_10_2, %function
u8g2_m_20_10_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L329
	bx	lr
.L330:
	.align	2
.L329:
	.word	buf.22
	.size	u8g2_m_20_10_2, .-u8g2_m_20_10_2
	.section	.text.u8g2_m_20_10_f,"ax",%progbits
	.align	1
	.global	u8g2_m_20_10_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_20_10_f, %function
u8g2_m_20_10_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #10
	strb	r3, [r0]
	ldr	r0, .L332
	bx	lr
.L333:
	.align	2
.L332:
	.word	buf.21
	.size	u8g2_m_20_10_f, .-u8g2_m_20_10_f
	.section	.text.u8g2_m_22_9_1,"ax",%progbits
	.align	1
	.global	u8g2_m_22_9_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_22_9_1, %function
u8g2_m_22_9_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L335
	bx	lr
.L336:
	.align	2
.L335:
	.word	buf.20
	.size	u8g2_m_22_9_1, .-u8g2_m_22_9_1
	.section	.text.u8g2_m_22_9_2,"ax",%progbits
	.align	1
	.global	u8g2_m_22_9_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_22_9_2, %function
u8g2_m_22_9_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L338
	bx	lr
.L339:
	.align	2
.L338:
	.word	buf.19
	.size	u8g2_m_22_9_2, .-u8g2_m_22_9_2
	.section	.text.u8g2_m_22_9_f,"ax",%progbits
	.align	1
	.global	u8g2_m_22_9_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_22_9_f, %function
u8g2_m_22_9_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #9
	strb	r3, [r0]
	ldr	r0, .L341
	bx	lr
.L342:
	.align	2
.L341:
	.word	buf.18
	.size	u8g2_m_22_9_f, .-u8g2_m_22_9_f
	.section	.text.u8g2_m_25_25_1,"ax",%progbits
	.align	1
	.global	u8g2_m_25_25_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_25_25_1, %function
u8g2_m_25_25_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L344
	bx	lr
.L345:
	.align	2
.L344:
	.word	buf.17
	.size	u8g2_m_25_25_1, .-u8g2_m_25_25_1
	.section	.text.u8g2_m_25_25_2,"ax",%progbits
	.align	1
	.global	u8g2_m_25_25_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_25_25_2, %function
u8g2_m_25_25_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L347
	bx	lr
.L348:
	.align	2
.L347:
	.word	buf.16
	.size	u8g2_m_25_25_2, .-u8g2_m_25_25_2
	.section	.text.u8g2_m_25_25_f,"ax",%progbits
	.align	1
	.global	u8g2_m_25_25_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_25_25_f, %function
u8g2_m_25_25_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #25
	strb	r3, [r0]
	ldr	r0, .L350
	bx	lr
.L351:
	.align	2
.L350:
	.word	buf.15
	.size	u8g2_m_25_25_f, .-u8g2_m_25_25_f
	.section	.text.u8g2_m_37_16_1,"ax",%progbits
	.align	1
	.global	u8g2_m_37_16_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_37_16_1, %function
u8g2_m_37_16_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L353
	bx	lr
.L354:
	.align	2
.L353:
	.word	buf.14
	.size	u8g2_m_37_16_1, .-u8g2_m_37_16_1
	.section	.text.u8g2_m_37_16_2,"ax",%progbits
	.align	1
	.global	u8g2_m_37_16_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_37_16_2, %function
u8g2_m_37_16_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L356
	bx	lr
.L357:
	.align	2
.L356:
	.word	buf.13
	.size	u8g2_m_37_16_2, .-u8g2_m_37_16_2
	.section	.text.u8g2_m_37_16_f,"ax",%progbits
	.align	1
	.global	u8g2_m_37_16_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_37_16_f, %function
u8g2_m_37_16_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #16
	strb	r3, [r0]
	ldr	r0, .L359
	bx	lr
.L360:
	.align	2
.L359:
	.word	buf.12
	.size	u8g2_m_37_16_f, .-u8g2_m_37_16_f
	.section	.text.u8g2_m_8_1_1,"ax",%progbits
	.align	1
	.global	u8g2_m_8_1_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_1_1, %function
u8g2_m_8_1_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L362
	bx	lr
.L363:
	.align	2
.L362:
	.word	buf.11
	.size	u8g2_m_8_1_1, .-u8g2_m_8_1_1
	.section	.text.u8g2_m_8_1_2,"ax",%progbits
	.align	1
	.global	u8g2_m_8_1_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_1_2, %function
u8g2_m_8_1_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L365
	bx	lr
.L366:
	.align	2
.L365:
	.word	buf.10
	.size	u8g2_m_8_1_2, .-u8g2_m_8_1_2
	.section	.text.u8g2_m_8_1_f,"ax",%progbits
	.align	1
	.global	u8g2_m_8_1_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_8_1_f, %function
u8g2_m_8_1_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L368
	bx	lr
.L369:
	.align	2
.L368:
	.word	buf.9
	.size	u8g2_m_8_1_f, .-u8g2_m_8_1_f
	.section	.text.u8g2_m_4_1_1,"ax",%progbits
	.align	1
	.global	u8g2_m_4_1_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_4_1_1, %function
u8g2_m_4_1_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L371
	bx	lr
.L372:
	.align	2
.L371:
	.word	buf.8
	.size	u8g2_m_4_1_1, .-u8g2_m_4_1_1
	.section	.text.u8g2_m_4_1_2,"ax",%progbits
	.align	1
	.global	u8g2_m_4_1_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_4_1_2, %function
u8g2_m_4_1_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L374
	bx	lr
.L375:
	.align	2
.L374:
	.word	buf.7
	.size	u8g2_m_4_1_2, .-u8g2_m_4_1_2
	.section	.text.u8g2_m_4_1_f,"ax",%progbits
	.align	1
	.global	u8g2_m_4_1_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_4_1_f, %function
u8g2_m_4_1_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L377
	bx	lr
.L378:
	.align	2
.L377:
	.word	buf.6
	.size	u8g2_m_4_1_f, .-u8g2_m_4_1_f
	.section	.text.u8g2_m_1_1_1,"ax",%progbits
	.align	1
	.global	u8g2_m_1_1_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_1_1_1, %function
u8g2_m_1_1_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L380
	bx	lr
.L381:
	.align	2
.L380:
	.word	buf.5
	.size	u8g2_m_1_1_1, .-u8g2_m_1_1_1
	.section	.text.u8g2_m_1_1_2,"ax",%progbits
	.align	1
	.global	u8g2_m_1_1_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_1_1_2, %function
u8g2_m_1_1_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L383
	bx	lr
.L384:
	.align	2
.L383:
	.word	buf.4
	.size	u8g2_m_1_1_2, .-u8g2_m_1_1_2
	.section	.text.u8g2_m_1_1_f,"ax",%progbits
	.align	1
	.global	u8g2_m_1_1_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_1_1_f, %function
u8g2_m_1_1_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L386
	bx	lr
.L387:
	.align	2
.L386:
	.word	buf.3
	.size	u8g2_m_1_1_f, .-u8g2_m_1_1_f
	.section	.text.u8g2_m_48_30_1,"ax",%progbits
	.align	1
	.global	u8g2_m_48_30_1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_48_30_1, %function
u8g2_m_48_30_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	ldr	r0, .L389
	bx	lr
.L390:
	.align	2
.L389:
	.word	buf.2
	.size	u8g2_m_48_30_1, .-u8g2_m_48_30_1
	.section	.text.u8g2_m_48_30_2,"ax",%progbits
	.align	1
	.global	u8g2_m_48_30_2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_48_30_2, %function
u8g2_m_48_30_2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0]
	ldr	r0, .L392
	bx	lr
.L393:
	.align	2
.L392:
	.word	buf.1
	.size	u8g2_m_48_30_2, .-u8g2_m_48_30_2
	.section	.text.u8g2_m_48_30_f,"ax",%progbits
	.align	1
	.global	u8g2_m_48_30_f
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_m_48_30_f, %function
u8g2_m_48_30_f:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #30
	strb	r3, [r0]
	ldr	r0, .L395
	bx	lr
.L396:
	.align	2
.L395:
	.word	buf.0
	.size	u8g2_m_48_30_f, .-u8g2_m_48_30_f
	.section	.bss.buf.0,"aw",%nobits
	.type	buf.0, %object
	.size	buf.0, 11520
buf.0:
	.space	11520
	.section	.bss.buf.1,"aw",%nobits
	.type	buf.1, %object
	.size	buf.1, 768
buf.1:
	.space	768
	.section	.bss.buf.2,"aw",%nobits
	.type	buf.2, %object
	.size	buf.2, 384
buf.2:
	.space	384
	.section	.bss.buf.3,"aw",%nobits
	.type	buf.3, %object
	.size	buf.3, 8
buf.3:
	.space	8
	.section	.bss.buf.4,"aw",%nobits
	.type	buf.4, %object
	.size	buf.4, 16
buf.4:
	.space	16
	.section	.bss.buf.5,"aw",%nobits
	.type	buf.5, %object
	.size	buf.5, 8
buf.5:
	.space	8
	.section	.bss.buf.6,"aw",%nobits
	.type	buf.6, %object
	.size	buf.6, 32
buf.6:
	.space	32
	.section	.bss.buf.7,"aw",%nobits
	.type	buf.7, %object
	.size	buf.7, 64
buf.7:
	.space	64
	.section	.bss.buf.8,"aw",%nobits
	.type	buf.8, %object
	.size	buf.8, 32
buf.8:
	.space	32
	.section	.bss.buf.9,"aw",%nobits
	.type	buf.9, %object
	.size	buf.9, 64
buf.9:
	.space	64
	.section	.bss.buf.10,"aw",%nobits
	.type	buf.10, %object
	.size	buf.10, 128
buf.10:
	.space	128
	.section	.bss.buf.11,"aw",%nobits
	.type	buf.11, %object
	.size	buf.11, 64
buf.11:
	.space	64
	.section	.bss.buf.12,"aw",%nobits
	.type	buf.12, %object
	.size	buf.12, 4736
buf.12:
	.space	4736
	.section	.bss.buf.13,"aw",%nobits
	.type	buf.13, %object
	.size	buf.13, 592
buf.13:
	.space	592
	.section	.bss.buf.14,"aw",%nobits
	.type	buf.14, %object
	.size	buf.14, 296
buf.14:
	.space	296
	.section	.bss.buf.15,"aw",%nobits
	.type	buf.15, %object
	.size	buf.15, 5000
buf.15:
	.space	5000
	.section	.bss.buf.16,"aw",%nobits
	.type	buf.16, %object
	.size	buf.16, 400
buf.16:
	.space	400
	.section	.bss.buf.17,"aw",%nobits
	.type	buf.17, %object
	.size	buf.17, 200
buf.17:
	.space	200
	.section	.bss.buf.18,"aw",%nobits
	.type	buf.18, %object
	.size	buf.18, 1584
buf.18:
	.space	1584
	.section	.bss.buf.19,"aw",%nobits
	.type	buf.19, %object
	.size	buf.19, 352
buf.19:
	.space	352
	.section	.bss.buf.20,"aw",%nobits
	.type	buf.20, %object
	.size	buf.20, 176
buf.20:
	.space	176
	.section	.bss.buf.21,"aw",%nobits
	.type	buf.21, %object
	.size	buf.21, 1600
buf.21:
	.space	1600
	.section	.bss.buf.22,"aw",%nobits
	.type	buf.22, %object
	.size	buf.22, 320
buf.22:
	.space	320
	.section	.bss.buf.23,"aw",%nobits
	.type	buf.23, %object
	.size	buf.23, 160
buf.23:
	.space	160
	.section	.bss.buf.24,"aw",%nobits
	.type	buf.24, %object
	.size	buf.24, 2304
buf.24:
	.space	2304
	.section	.bss.buf.25,"aw",%nobits
	.type	buf.25, %object
	.size	buf.25, 384
buf.25:
	.space	384
	.section	.bss.buf.26,"aw",%nobits
	.type	buf.26, %object
	.size	buf.26, 192
buf.26:
	.space	192
	.section	.bss.buf.27,"aw",%nobits
	.type	buf.27, %object
	.size	buf.27, 2288
buf.27:
	.space	2288
	.section	.bss.buf.28,"aw",%nobits
	.type	buf.28, %object
	.size	buf.28, 352
buf.28:
	.space	352
	.section	.bss.buf.29,"aw",%nobits
	.type	buf.29, %object
	.size	buf.29, 176
buf.29:
	.space	176
	.section	.bss.buf.30,"aw",%nobits
	.type	buf.30, %object
	.size	buf.30, 5120
buf.30:
	.space	5120
	.section	.bss.buf.31,"aw",%nobits
	.type	buf.31, %object
	.size	buf.31, 512
buf.31:
	.space	512
	.section	.bss.buf.32,"aw",%nobits
	.type	buf.32, %object
	.size	buf.32, 256
buf.32:
	.space	256
	.section	.bss.buf.33,"aw",%nobits
	.type	buf.33, %object
	.size	buf.33, 4096
buf.33:
	.space	4096
	.section	.bss.buf.34,"aw",%nobits
	.type	buf.34, %object
	.size	buf.34, 512
buf.34:
	.space	512
	.section	.bss.buf.35,"aw",%nobits
	.type	buf.35, %object
	.size	buf.35, 256
buf.35:
	.space	256
	.section	.bss.buf.36,"aw",%nobits
	.type	buf.36, %object
	.size	buf.36, 6528
buf.36:
	.space	6528
	.section	.bss.buf.37,"aw",%nobits
	.type	buf.37, %object
	.size	buf.37, 768
buf.37:
	.space	768
	.section	.bss.buf.38,"aw",%nobits
	.type	buf.38, %object
	.size	buf.38, 384
buf.38:
	.space	384
	.section	.bss.buf.39,"aw",%nobits
	.type	buf.39, %object
	.size	buf.39, 1088
buf.39:
	.space	1088
	.section	.bss.buf.40,"aw",%nobits
	.type	buf.40, %object
	.size	buf.40, 272
buf.40:
	.space	272
	.section	.bss.buf.41,"aw",%nobits
	.type	buf.41, %object
	.size	buf.41, 136
buf.41:
	.space	136
	.section	.bss.buf.42,"aw",%nobits
	.type	buf.42, %object
	.size	buf.42, 544
buf.42:
	.space	544
	.section	.bss.buf.43,"aw",%nobits
	.type	buf.43, %object
	.size	buf.43, 272
buf.43:
	.space	272
	.section	.bss.buf.44,"aw",%nobits
	.type	buf.44, %object
	.size	buf.44, 136
buf.44:
	.space	136
	.section	.bss.buf.45,"aw",%nobits
	.type	buf.45, %object
	.size	buf.45, 9600
buf.45:
	.space	9600
	.section	.bss.buf.46,"aw",%nobits
	.type	buf.46, %object
	.size	buf.46, 640
buf.46:
	.space	640
	.section	.bss.buf.47,"aw",%nobits
	.type	buf.47, %object
	.size	buf.47, 320
buf.47:
	.space	320
	.section	.bss.buf.48,"aw",%nobits
	.type	buf.48, %object
	.size	buf.48, 4800
buf.48:
	.space	4800
	.section	.bss.buf.49,"aw",%nobits
	.type	buf.49, %object
	.size	buf.49, 480
buf.49:
	.space	480
	.section	.bss.buf.50,"aw",%nobits
	.type	buf.50, %object
	.size	buf.50, 240
buf.50:
	.space	240
	.section	.bss.buf.51,"aw",%nobits
	.type	buf.51, %object
	.size	buf.51, 2080
buf.51:
	.space	2080
	.section	.bss.buf.52,"aw",%nobits
	.type	buf.52, %object
	.size	buf.52, 320
buf.52:
	.space	320
	.section	.bss.buf.53,"aw",%nobits
	.type	buf.53, %object
	.size	buf.53, 160
buf.53:
	.space	160
	.section	.bss.buf.54,"aw",%nobits
	.type	buf.54, %object
	.size	buf.54, 2560
buf.54:
	.space	2560
	.section	.bss.buf.55,"aw",%nobits
	.type	buf.55, %object
	.size	buf.55, 320
buf.55:
	.space	320
	.section	.bss.buf.56,"aw",%nobits
	.type	buf.56, %object
	.size	buf.56, 160
buf.56:
	.space	160
	.section	.bss.buf.57,"aw",%nobits
	.type	buf.57, %object
	.size	buf.57, 3840
buf.57:
	.space	3840
	.section	.bss.buf.58,"aw",%nobits
	.type	buf.58, %object
	.size	buf.58, 480
buf.58:
	.space	480
	.section	.bss.buf.59,"aw",%nobits
	.type	buf.59, %object
	.size	buf.59, 240
buf.59:
	.space	240
	.section	.bss.buf.60,"aw",%nobits
	.type	buf.60, %object
	.size	buf.60, 3600
buf.60:
	.space	3600
	.section	.bss.buf.61,"aw",%nobits
	.type	buf.61, %object
	.size	buf.61, 480
buf.61:
	.space	480
	.section	.bss.buf.62,"aw",%nobits
	.type	buf.62, %object
	.size	buf.62, 240
buf.62:
	.space	240
	.section	.bss.buf.63,"aw",%nobits
	.type	buf.63, %object
	.size	buf.63, 1920
buf.63:
	.space	1920
	.section	.bss.buf.64,"aw",%nobits
	.type	buf.64, %object
	.size	buf.64, 480
buf.64:
	.space	480
	.section	.bss.buf.65,"aw",%nobits
	.type	buf.65, %object
	.size	buf.65, 240
buf.65:
	.space	240
	.section	.bss.buf.66,"aw",%nobits
	.type	buf.66, %object
	.size	buf.66, 1536
buf.66:
	.space	1536
	.section	.bss.buf.67,"aw",%nobits
	.type	buf.67, %object
	.size	buf.67, 384
buf.67:
	.space	384
	.section	.bss.buf.68,"aw",%nobits
	.type	buf.68, %object
	.size	buf.68, 192
buf.68:
	.space	192
	.section	.bss.buf.69,"aw",%nobits
	.type	buf.69, %object
	.size	buf.69, 864
buf.69:
	.space	864
	.section	.bss.buf.70,"aw",%nobits
	.type	buf.70, %object
	.size	buf.70, 192
buf.70:
	.space	192
	.section	.bss.buf.71,"aw",%nobits
	.type	buf.71, %object
	.size	buf.71, 96
buf.71:
	.space	96
	.section	.bss.buf.72,"aw",%nobits
	.type	buf.72, %object
	.size	buf.72, 528
buf.72:
	.space	528
	.section	.bss.buf.73,"aw",%nobits
	.type	buf.73, %object
	.size	buf.73, 176
buf.73:
	.space	176
	.section	.bss.buf.74,"aw",%nobits
	.type	buf.74, %object
	.size	buf.74, 88
buf.74:
	.space	88
	.section	.bss.buf.75,"aw",%nobits
	.type	buf.75, %object
	.size	buf.75, 832
buf.75:
	.space	832
	.section	.bss.buf.76,"aw",%nobits
	.type	buf.76, %object
	.size	buf.76, 208
buf.76:
	.space	208
	.section	.bss.buf.77,"aw",%nobits
	.type	buf.77, %object
	.size	buf.77, 104
buf.77:
	.space	104
	.section	.bss.buf.78,"aw",%nobits
	.type	buf.78, %object
	.size	buf.78, 3024
buf.78:
	.space	3024
	.section	.bss.buf.79,"aw",%nobits
	.type	buf.79, %object
	.size	buf.79, 288
buf.79:
	.space	288
	.section	.bss.buf.80,"aw",%nobits
	.type	buf.80, %object
	.size	buf.80, 144
buf.80:
	.space	144
	.section	.bss.buf.81,"aw",%nobits
	.type	buf.81, %object
	.size	buf.81, 12000
buf.81:
	.space	12000
	.section	.bss.buf.82,"aw",%nobits
	.type	buf.82, %object
	.size	buf.82, 800
buf.82:
	.space	800
	.section	.bss.buf.83,"aw",%nobits
	.type	buf.83, %object
	.size	buf.83, 400
buf.83:
	.space	400
	.section	.bss.buf.84,"aw",%nobits
	.type	buf.84, %object
	.size	buf.84, 768
buf.84:
	.space	768
	.section	.bss.buf.85,"aw",%nobits
	.type	buf.85, %object
	.size	buf.85, 384
buf.85:
	.space	384
	.section	.bss.buf.86,"aw",%nobits
	.type	buf.86, %object
	.size	buf.86, 192
buf.86:
	.space	192
	.section	.bss.buf.87,"aw",%nobits
	.type	buf.87, %object
	.size	buf.87, 768
buf.87:
	.space	768
	.section	.bss.buf.88,"aw",%nobits
	.type	buf.88, %object
	.size	buf.88, 192
buf.88:
	.space	192
	.section	.bss.buf.89,"aw",%nobits
	.type	buf.89, %object
	.size	buf.89, 96
buf.89:
	.space	96
	.section	.bss.buf.90,"aw",%nobits
	.type	buf.90, %object
	.size	buf.90, 1024
buf.90:
	.space	1024
	.section	.bss.buf.91,"aw",%nobits
	.type	buf.91, %object
	.size	buf.91, 512
buf.91:
	.space	512
	.section	.bss.buf.92,"aw",%nobits
	.type	buf.92, %object
	.size	buf.92, 256
buf.92:
	.space	256
	.section	.bss.buf.93,"aw",%nobits
	.type	buf.93, %object
	.size	buf.93, 1536
buf.93:
	.space	1536
	.section	.bss.buf.94,"aw",%nobits
	.type	buf.94, %object
	.size	buf.94, 256
buf.94:
	.space	256
	.section	.bss.buf.95,"aw",%nobits
	.type	buf.95, %object
	.size	buf.95, 128
buf.95:
	.space	128
	.section	.bss.buf.96,"aw",%nobits
	.type	buf.96, %object
	.size	buf.96, 192
buf.96:
	.space	192
	.section	.bss.buf.97,"aw",%nobits
	.type	buf.97, %object
	.size	buf.97, 192
buf.97:
	.space	192
	.section	.bss.buf.98,"aw",%nobits
	.type	buf.98, %object
	.size	buf.98, 96
buf.98:
	.space	96
	.section	.bss.buf.99,"aw",%nobits
	.type	buf.99, %object
	.size	buf.99, 384
buf.99:
	.space	384
	.section	.bss.buf.100,"aw",%nobits
	.type	buf.100, %object
	.size	buf.100, 96
buf.100:
	.space	96
	.section	.bss.buf.101,"aw",%nobits
	.type	buf.101, %object
	.size	buf.101, 48
buf.101:
	.space	48
	.section	.bss.buf.102,"aw",%nobits
	.type	buf.102, %object
	.size	buf.102, 384
buf.102:
	.space	384
	.section	.bss.buf.103,"aw",%nobits
	.type	buf.103, %object
	.size	buf.103, 128
buf.103:
	.space	128
	.section	.bss.buf.104,"aw",%nobits
	.type	buf.104, %object
	.size	buf.104, 64
buf.104:
	.space	64
	.section	.bss.buf.105,"aw",%nobits
	.type	buf.105, %object
	.size	buf.105, 2048
buf.105:
	.space	2048
	.section	.bss.buf.106,"aw",%nobits
	.type	buf.106, %object
	.size	buf.106, 512
buf.106:
	.space	512
	.section	.bss.buf.107,"aw",%nobits
	.type	buf.107, %object
	.size	buf.107, 256
buf.107:
	.space	256
	.section	.bss.buf.108,"aw",%nobits
	.type	buf.108, %object
	.size	buf.108, 3200
buf.108:
	.space	3200
	.section	.bss.buf.109,"aw",%nobits
	.type	buf.109, %object
	.size	buf.109, 320
buf.109:
	.space	320
	.section	.bss.buf.110,"aw",%nobits
	.type	buf.110, %object
	.size	buf.110, 160
buf.110:
	.space	160
	.section	.bss.buf.111,"aw",%nobits
	.type	buf.111, %object
	.size	buf.111, 2048
buf.111:
	.space	2048
	.section	.bss.buf.112,"aw",%nobits
	.type	buf.112, %object
	.size	buf.112, 256
buf.112:
	.space	256
	.section	.bss.buf.113,"aw",%nobits
	.type	buf.113, %object
	.size	buf.113, 128
buf.113:
	.space	128
	.section	.bss.buf.114,"aw",%nobits
	.type	buf.114, %object
	.size	buf.114, 1152
buf.114:
	.space	1152
	.section	.bss.buf.115,"aw",%nobits
	.type	buf.115, %object
	.size	buf.115, 192
buf.115:
	.space	192
	.section	.bss.buf.116,"aw",%nobits
	.type	buf.116, %object
	.size	buf.116, 96
buf.116:
	.space	96
	.section	.bss.buf.117,"aw",%nobits
	.type	buf.117, %object
	.size	buf.117, 1024
buf.117:
	.space	1024
	.section	.bss.buf.118,"aw",%nobits
	.type	buf.118, %object
	.size	buf.118, 128
buf.118:
	.space	128
	.section	.bss.buf.119,"aw",%nobits
	.type	buf.119, %object
	.size	buf.119, 64
buf.119:
	.space	64
	.section	.bss.buf.120,"aw",%nobits
	.type	buf.120, %object
	.size	buf.120, 256
buf.120:
	.space	256
	.section	.bss.buf.121,"aw",%nobits
	.type	buf.121, %object
	.size	buf.121, 128
buf.121:
	.space	128
	.section	.bss.buf.122,"aw",%nobits
	.type	buf.122, %object
	.size	buf.122, 64
buf.122:
	.space	64
	.section	.bss.buf.123,"aw",%nobits
	.type	buf.123, %object
	.size	buf.123, 360
buf.123:
	.space	360
	.section	.bss.buf.124,"aw",%nobits
	.type	buf.124, %object
	.size	buf.124, 144
buf.124:
	.space	144
	.section	.bss.buf.125,"aw",%nobits
	.type	buf.125, %object
	.size	buf.125, 72
buf.125:
	.space	72
	.section	.bss.buf.126,"aw",%nobits
	.type	buf.126, %object
	.size	buf.126, 1024
buf.126:
	.space	1024
	.section	.bss.buf.127,"aw",%nobits
	.type	buf.127, %object
	.size	buf.127, 256
buf.127:
	.space	256
	.section	.bss.buf.128,"aw",%nobits
	.type	buf.128, %object
	.size	buf.128, 128
buf.128:
	.space	128
	.section	.bss.buf.129,"aw",%nobits
	.type	buf.129, %object
	.size	buf.129, 512
buf.129:
	.space	512
	.section	.bss.buf.130,"aw",%nobits
	.type	buf.130, %object
	.size	buf.130, 256
buf.130:
	.space	256
	.section	.bss.buf.131,"aw",%nobits
	.type	buf.131, %object
	.size	buf.131, 128
buf.131:
	.space	128
