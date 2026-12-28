@ Main firmware build of lib/nfc/protocols/nfc_protocol.c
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
	.file	"nfc_protocol.c"
	.text
	.section	.text.nfc_protocol_get_parent,"ax",%progbits
	.align	1
	.global	nfc_protocol_get_parent
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_protocol_get_parent, %function
nfc_protocol_get_parent:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #14
	push	{r3, lr}
	bls	.L2
	mov	ip, #2
	.syntax unified
	sukima10:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r3, #12
	muls	r0, r3, r0
	ldr	r3, .L3
	ldrb	r0, [r3, r0]	@ zero_extendqisi2
	pop	{r3, pc}
.L4:
	.align	2
.L3:
	.word	nfc_protocol_nodes
	.size	nfc_protocol_get_parent, .-nfc_protocol_get_parent
	.section	.text.nfc_protocol_has_parent,"ax",%progbits
	.align	1
	.global	nfc_protocol_has_parent
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_protocol_has_parent, %function
nfc_protocol_has_parent:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #14
	push	{r3, lr}
	bls	.L6
.L13:
	mov	ip, #2
	.syntax unified
	sukima42:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	cmp	r1, #14
	bhi	.L13
	ldr	r2, .L14
	movs	r3, #12
.L12:
	mla	r0, r3, r0, r2
	ldrb	r0, [r0]	@ zero_extendqisi2
	cmp	r0, #16
	bne	.L10
	movs	r0, #0
.L9:
	pop	{r3, pc}
.L10:
	cmp	r0, r1
	bne	.L12
	movs	r0, #1
	b	.L9
.L15:
	.align	2
.L14:
	.word	nfc_protocol_nodes
	.size	nfc_protocol_has_parent, .-nfc_protocol_has_parent
	.section	.rodata.nfc_protocol_nodes,"a"
	.align	2
	.type	nfc_protocol_nodes, %object
	.size	nfc_protocol_nodes, 180
nfc_protocol_nodes:
	.byte	16
	.space	3
	.word	2
	.word	nfc_protocol_iso14443_3a_children_protocol
	.byte	16
	.space	3
	.word	1
	.word	nfc_protocol_iso14443_3b_children_protocol
	.byte	0
	.space	3
	.word	5
	.word	nfc_protocol_iso14443_4a_children_protocol
	.byte	1
	.space	3
	.word	0
	.word	0
	.byte	16
	.space	3
	.word	1
	.word	nfc_protocol_iso15693_3_children_protocol
	.byte	16
	.space	3
	.word	0
	.word	0
	.byte	0
	.space	3
	.word	0
	.word	0
	.byte	0
	.space	3
	.word	0
	.word	0
	.byte	2
	.space	3
	.word	0
	.word	0
	.byte	2
	.space	3
	.word	0
	.word	0
	.byte	4
	.space	3
	.word	0
	.word	0
	.byte	16
	.space	3
	.word	0
	.word	0
	.byte	2
	.space	3
	.word	0
	.word	0
	.byte	2
	.space	3
	.word	0
	.word	0
	.byte	2
	.space	3
	.word	0
	.word	0
	.section	.rodata.nfc_protocol_iso15693_3_children_protocol,"a"
	.type	nfc_protocol_iso15693_3_children_protocol, %object
	.size	nfc_protocol_iso15693_3_children_protocol, 1
nfc_protocol_iso15693_3_children_protocol:
	.byte	10
	.section	.rodata.nfc_protocol_iso14443_4a_children_protocol,"a"
	.type	nfc_protocol_iso14443_4a_children_protocol, %object
	.size	nfc_protocol_iso14443_4a_children_protocol, 5
nfc_protocol_iso14443_4a_children_protocol:
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	14
	.section	.rodata.nfc_protocol_iso14443_3b_children_protocol,"a"
	.type	nfc_protocol_iso14443_3b_children_protocol, %object
	.size	nfc_protocol_iso14443_3b_children_protocol, 1
nfc_protocol_iso14443_3b_children_protocol:
	.byte	3
	.section	.rodata.nfc_protocol_iso14443_3a_children_protocol,"a"
	.type	nfc_protocol_iso14443_3a_children_protocol, %object
	.size	nfc_protocol_iso14443_3a_children_protocol, 2
nfc_protocol_iso14443_3a_children_protocol:
	.byte	2
	.byte	6
