@ Main firmware build of furi/core/memory_ops.c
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
	.file	"memory_ops.c"
	.text
	.section	.text.memcpy,"ax",%progbits
	.align	1
	.global	memcpy
	.syntax unified
	.thumb
	.thumb_func
	.type	memcpy, %function
memcpy:
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.syntax unified
	    mov   ip, r0             
    cmp   r2, #8             
    bhs   4f                 
1:  cbz   r2, 3f             
2:  ldrb  r3, [r1], #1       
    strb  r3, [ip], #1       
    subs  r2, #1             
    bne   2b                 
3:  bx    lr                 
4:  subs  r3, r0, r1         
    cmp   r3, #4             
    blo   1b                 
5:  tst   ip, #3             
    beq   6f                 
    ldrb  r3, [r1], #1       
    strb  r3, [ip], #1       
    subs  r2, #1             
    b     5b                 
6:  subs  r2, #16            
    blo   8f                 
7:  ldr   r3, [r1], #4       
    str   r3, [ip], #4       
    ldr   r3, [r1], #4       
    str   r3, [ip], #4       
    ldr   r3, [r1], #4       
    str   r3, [ip], #4       
    ldr   r3, [r1], #4       
    str   r3, [ip], #4       
    subs  r2, #16            
    bhs   7b                 
8:  adds  r2, #12            
    bmi   10f                
9:  ldr   r3, [r1], #4       
    str   r3, [ip], #4       
    subs  r2, #4             
    bhs   9b                 
10: adds  r2, #4             
    b     1b                 

	.thumb
	.syntax unified
	.size	memcpy, .-memcpy
	.section	.text.memmove,"ax",%progbits
	.align	1
	.global	memmove
	.syntax unified
	.thumb
	.thumb_func
	.type	memmove, %function
memmove:
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.syntax unified
	    subs  r3, r0, r1         
    cmp   r3, r2             
    bhs   memcpy             
    add   ip, r0, r2         
    add   r1, r2             
    cmp   r2, #8             
    bhs   4f                 
1:  cbz   r2, 3f             
2:  ldrb  r3, [r1, #-1]!     
    strb  r3, [ip, #-1]!     
    subs  r2, #1             
    bne   2b                 
3:  bx    lr                 
4:  tst   ip, #3             
    beq   5f                 
    ldrb  r3, [r1, #-1]!     
    strb  r3, [ip, #-1]!     
    subs  r2, #1             
    b     4b                 
5:  subs  r2, #4             
6:  ldr   r3, [r1, #-4]!     
    str   r3, [ip, #-4]!     
    subs  r2, #4             
    bhs   6b                 
    adds  r2, #4             
    b     1b                 

	.thumb
	.syntax unified
	.size	memmove, .-memmove
	.section	.text.memset,"ax",%progbits
	.align	1
	.global	memset
	.syntax unified
	.thumb
	.thumb_func
	.type	memset, %function
memset:
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.syntax unified
	    mov   r3, r0             
    cmp   r2, #8             
    bhs   4f                 
1:  cbz   r2, 3f             
2:  strb  r1, [r3], #1       
    subs  r2, #1             
    bne   2b                 
3:  bx    lr                 
4:  tst   r3, #3             
    beq   5f                 
    strb  r1, [r3], #1       
    subs  r2, #1             
    b     4b                 
5:  uxtb  r1, r1             
    orr   r1, r1, r1, lsl #8 
    orr   r1, r1, r1, lsl #16
    subs  r2, #16            
    blo   7f                 
6:  str   r1, [r3], #4       
    str   r1, [r3], #4       
    str   r1, [r3], #4       
    str   r1, [r3], #4       
    subs  r2, #16            
    bhs   6b                 
7:  adds  r2, #12            
    bmi   9f                 
8:  str   r1, [r3], #4       
    subs  r2, #4             
    bhs   8b                 
9:  adds  r2, #4             
    b     1b                 

	.thumb
	.syntax unified
	.size	memset, .-memset
