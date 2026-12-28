@ Main firmware build of applications/services/gui/scene_manager.c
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
	.file	"scene_manager.c"
	.text
	.section	.text.SceneManagerIdStack_back,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	SceneManagerIdStack_back, %function
SceneManagerIdStack_back:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r0, [r0, #8]
	add	r3, r3, #1073741824
	subs	r3, r3, #1
	add	r0, r0, r3, lsl #2
	bx	lr
	.size	SceneManagerIdStack_back, .-SceneManagerIdStack_back
	.section	.text.SceneManagerIdStack_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	SceneManagerIdStack_resize, %function
SceneManagerIdStack_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0]
	cmp	r3, r1
	mov	r4, r0
	mov	r5, r1
	bls	.L3
.L10:
	str	r5, [r4]
.L2:
	pop	{r3, r4, r5, pc}
.L3:
	bcs	.L2
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bcs	.L5
	cmp	r1, #1073741824
	bcc	.L6
.L7:
	bl	abort
.L6:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L7
	strd	r5, r0, [r4, #4]
.L5:
	ldr	r3, [r4]
	movs	r2, #0
.L8:
	cmp	r3, r5
	bcs	.L10
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L8
	.size	SceneManagerIdStack_resize, .-SceneManagerIdStack_resize
	.section	.text.SceneManagerIdStack_push_raw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	SceneManagerIdStack_push_raw, %function
SceneManagerIdStack_push_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrd	r2, r3, [r0]
	cmp	r2, r3
	mov	r4, r0
	bcc	.L15
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r5, r1, #1
	bcc	.L16
.L18:
	bl	abort
.L16:
	cmp	r5, #1073741824
	bcs	.L18
	ldr	r0, [r0, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L18
	strd	r5, r0, [r4, #4]
.L15:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	adds	r2, r3, #1
	str	r2, [r4]
	add	r0, r0, r3, lsl #2
	pop	{r3, r4, r5, pc}
	.size	SceneManagerIdStack_push_raw, .-SceneManagerIdStack_push_raw
	.section	.text.scene_manager_alloc,"ax",%progbits
	.align	1
	.global	scene_manager_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_alloc, %function
scene_manager_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L24
	mov	ip, #2
	.syntax unified
	sukima133:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	ldr	r0, [r0, #12]
	adds	r0, r0, #5
	lsls	r0, r0, #2
	bl	malloc
	movs	r2, #0
	strd	r4, r5, [r0, #12]
	strd	r2, r2, [r0]
	str	r2, [r0, #8]
	pop	{r3, r4, r5, pc}
	.size	scene_manager_alloc, .-scene_manager_alloc
	.section	.text.scene_manager_free,"ax",%progbits
	.align	1
	.global	scene_manager_free
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_free, %function
scene_manager_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima162:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldr	r0, [r0, #8]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	scene_manager_free, .-scene_manager_free
	.section	.text.scene_manager_set_scene_state,"ax",%progbits
	.align	1
	.global	scene_manager_set_scene_state
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_set_scene_state, %function
scene_manager_set_scene_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L28
.L30:
	mov	ip, #2
	.syntax unified
	sukima185:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r3, [r0, #12]
	ldr	r3, [r3, #12]
	cmp	r3, r1
	bls	.L30
	add	r0, r0, r1, lsl #2
	str	r2, [r0, #20]
	pop	{r3, pc}
	.size	scene_manager_set_scene_state, .-scene_manager_set_scene_state
	.section	.text.scene_manager_get_scene_state,"ax",%progbits
	.align	1
	.global	scene_manager_get_scene_state
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_get_scene_state, %function
scene_manager_get_scene_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L32
.L34:
	mov	ip, #2
	.syntax unified
	sukima213:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	ldr	r3, [r0, #12]
	ldr	r3, [r3, #12]
	cmp	r3, r1
	bls	.L34
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0, #20]
	pop	{r3, pc}
	.size	scene_manager_get_scene_state, .-scene_manager_get_scene_state
	.section	.text.scene_manager_handle_custom_event,"ax",%progbits
	.align	1
	.global	scene_manager_handle_custom_event
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_handle_custom_event, %function
scene_manager_handle_custom_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima243:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	movs	r3, #0
	strb	r3, [sp]
	ldr	r3, [r0]
	str	r1, [sp, #4]
	cbz	r3, .L37
	bl	SceneManagerIdStack_back
	ldr	r3, [r4, #12]
	ldr	r2, [r0]
	ldr	r3, [r3, #4]
	ldr	r0, [r4, #16]
	ldr	r3, [r3, r2, lsl #2]
	add	r2, sp, #8
	ldmdb	r2, {r1, r2}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	bx	r3
.L37:
	mov	r0, r3
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	scene_manager_handle_custom_event, .-scene_manager_handle_custom_event
	.section	.text.scene_manager_handle_tick_event,"ax",%progbits
	.align	1
	.global	scene_manager_handle_tick_event
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_handle_tick_event, %function
scene_manager_handle_tick_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima293:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	mov	r2, sp
	movs	r3, #0
	str	r3, [sp]
	str	r3, [r2, #4]
	movs	r3, #2
	strb	r3, [sp]
	ldr	r3, [r0]
	cbz	r3, .L38
	bl	SceneManagerIdStack_back
	ldr	r3, [r4, #12]
	ldr	r1, [r0]
	ldr	r3, [r3, #4]
	ldr	r0, [r4, #16]
	ldr	r3, [r3, r1, lsl #2]
	ldm	r2, {r1, r2}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	bx	r3
.L38:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	scene_manager_handle_tick_event, .-scene_manager_handle_tick_event
	.section	.text.scene_manager_next_scene,"ax",%progbits
	.align	1
	.global	scene_manager_next_scene
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_next_scene, %function
scene_manager_next_scene:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L42
.L52:
	mov	ip, #2
	.syntax unified
	sukima344:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	ldr	r2, [r0, #12]
	ldr	r3, [r2, #12]
	cmp	r3, r1
	bls	.L52
	ldr	r3, [r0]
	cbz	r3, .L44
	bl	SceneManagerIdStack_back
	ldr	r3, [r2, #8]
	ldr	r1, [r0]
	ldr	r0, [r4, #16]
	ldr	r3, [r3, r1, lsl #2]
	blx	r3
.L44:
	mov	r0, r4
	bl	SceneManagerIdStack_push_raw
	cbz	r0, .L45
	str	r5, [r0]
.L45:
	ldr	r3, [r4, #12]
	ldr	r0, [r4, #16]
	ldr	r3, [r3]
	ldr	r3, [r3, r5, lsl #2]
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
	.size	scene_manager_next_scene, .-scene_manager_next_scene
	.section	.text.scene_manager_previous_scene,"ax",%progbits
	.align	1
	.global	scene_manager_previous_scene
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_previous_scene, %function
scene_manager_previous_scene:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L54
	mov	ip, #2
	.syntax unified
	sukima394:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldr	r3, [r0]
	cbnz	r3, .L55
.L58:
	movs	r0, #0
.L56:
	pop	{r3, r4, r5, pc}
.L55:
	subs	r3, r3, #1
	ldr	r1, [r0, #8]
	str	r3, [r0]
	movs	r5, #0
	ldr	r2, [r1, r3, lsl #2]	@ unaligned
	str	r5, [r1, r3, lsl #2]	@ unaligned
	ldr	r3, [r0]
	ldr	r1, [r0, #12]
	cbnz	r3, .L57
	ldr	r3, [r1, #8]
	ldr	r0, [r0, #16]
	ldr	r3, [r3, r2, lsl #2]
	blx	r3
	b	.L58
.L57:
	bl	SceneManagerIdStack_back
	ldr	r3, [r1, #8]
	ldr	r5, [r0]
	ldr	r3, [r3, r2, lsl #2]
	ldr	r0, [r4, #16]
	blx	r3
	ldr	r3, [r4, #12]
	ldr	r0, [r4, #16]
	ldr	r3, [r3]
	ldr	r3, [r3, r5, lsl #2]
	blx	r3
	movs	r0, #1
	b	.L56
	.size	scene_manager_previous_scene, .-scene_manager_previous_scene
	.section	.text.scene_manager_handle_back_event,"ax",%progbits
	.align	1
	.global	scene_manager_handle_back_event
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_handle_back_event, %function
scene_manager_handle_back_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima458:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	mov	r2, sp
	movs	r3, #0
	str	r3, [sp]
	str	r3, [r2, #4]
	movs	r3, #1
	strb	r3, [sp]
	ldr	r3, [r0]
	cbnz	r3, .L61
.L62:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	scene_manager_previous_scene
.L61:
	bl	SceneManagerIdStack_back
	ldr	r3, [r4, #12]
	ldr	r1, [r0]
	ldr	r3, [r3, #4]
	ldr	r0, [r4, #16]
	ldr	r3, [r3, r1, lsl #2]
	ldm	r2, {r1, r2}
	blx	r3
	cmp	r0, #0
	beq	.L62
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	scene_manager_handle_back_event, .-scene_manager_handle_back_event
	.section	.text.scene_manager_search_and_switch_to_previous_scene,"ax",%progbits
	.align	1
	.global	scene_manager_search_and_switch_to_previous_scene
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_search_and_switch_to_previous_scene, %function
scene_manager_search_and_switch_to_previous_scene:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L67
	mov	ip, #2
	.syntax unified
	sukima516:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L67:
	ldr	r0, [r0]
	cbz	r0, .L68
	subs	r3, r0, #1
.L70:
	mov	r1, r3
	subs	r3, r3, #1
	cmp	r0, r3
	bls	.L72
	ldr	r2, [r4, #8]
	ldr	r2, [r2, r3, lsl #2]
	cmp	r2, r5
	bne	.L70
	mov	r0, r4
	bl	SceneManagerIdStack_back
	ldr	r6, [r0]
	mov	r0, r4
	bl	SceneManagerIdStack_resize
	ldr	r3, [r4, #12]
	ldr	r0, [r4, #16]
	ldr	r3, [r3, #8]
	ldr	r3, [r3, r6, lsl #2]
	blx	r3
	ldr	r3, [r4, #12]
	ldr	r0, [r4, #16]
	ldr	r3, [r3]
	ldr	r3, [r3, r5, lsl #2]
	blx	r3
	movs	r0, #1
.L68:
	pop	{r4, r5, r6, pc}
.L72:
	movs	r0, #0
	b	.L68
	.size	scene_manager_search_and_switch_to_previous_scene, .-scene_manager_search_and_switch_to_previous_scene
	.section	.text.scene_manager_has_previous_scene,"ax",%progbits
	.align	1
	.global	scene_manager_has_previous_scene
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_has_previous_scene, %function
scene_manager_has_previous_scene:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L75
	mov	ip, #2
	.syntax unified
	sukima576:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	ldr	r3, [r0]
	cbz	r3, .L80
	subs	r2, r3, #2
.L77:
	cmp	r2, r3
	bcc	.L79
	movs	r0, #0
.L76:
	pop	{r4, pc}
.L79:
	ldr	r4, [r0, #8]
	ldr	r4, [r4, r2, lsl #2]
	cmp	r4, r1
	add	r2, r2, #-1
	bne	.L77
	movs	r0, #1
	b	.L76
.L80:
	mov	r0, r3
	b	.L76
	.size	scene_manager_has_previous_scene, .-scene_manager_has_previous_scene
	.section	.text.scene_manager_search_and_switch_to_previous_scene_one_of,"ax",%progbits
	.align	1
	.global	scene_manager_search_and_switch_to_previous_scene_one_of
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_search_and_switch_to_previous_scene_one_of, %function
scene_manager_search_and_switch_to_previous_scene_one_of:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r1
	mov	r8, r2
	mov	r5, r0
	cbnz	r0, .L83
.L89:
	mov	ip, #2
	.syntax unified
	sukima628:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L83:
	cmp	r1, #0
	beq	.L89
	movs	r6, #0
	b	.L84
.L87:
	ldr	r9, [r7, r6, lsl #2]
	mov	r0, r5
	mov	r1, r9
	bl	scene_manager_has_previous_scene
	mov	r4, r0
	cbz	r0, .L85
	mov	r1, r9
	mov	r0, r5
	bl	scene_manager_search_and_switch_to_previous_scene
.L86:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L85:
	adds	r6, r6, #1
.L84:
	cmp	r6, r8
	bne	.L87
	movs	r4, #0
	b	.L86
	.size	scene_manager_search_and_switch_to_previous_scene_one_of, .-scene_manager_search_and_switch_to_previous_scene_one_of
	.section	.text.scene_manager_search_and_switch_to_another_scene,"ax",%progbits
	.align	1
	.global	scene_manager_search_and_switch_to_another_scene
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_search_and_switch_to_another_scene, %function
scene_manager_search_and_switch_to_another_scene:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L91
.L99:
	mov	ip, #2
	.syntax unified
	sukima683:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	ldr	r3, [r0, #12]
	ldr	r3, [r3, #12]
	cmp	r3, r1
	bls	.L99
	ldr	r3, [r0]
	cbz	r3, .L95
	bl	SceneManagerIdStack_back
	movs	r1, #1
	ldr	r6, [r0]
	mov	r0, r4
	bl	SceneManagerIdStack_resize
	mov	r0, r4
	bl	SceneManagerIdStack_push_raw
	cbz	r0, .L94
	str	r5, [r0]
.L94:
	ldr	r3, [r4, #12]
	ldr	r0, [r4, #16]
	ldr	r3, [r3, #8]
	ldr	r3, [r3, r6, lsl #2]
	blx	r3
	ldr	r3, [r4, #12]
	ldr	r0, [r4, #16]
	ldr	r3, [r3]
	ldr	r3, [r3, r5, lsl #2]
	blx	r3
	movs	r0, #1
.L93:
	pop	{r4, r5, r6, pc}
.L95:
	mov	r0, r3
	b	.L93
	.size	scene_manager_search_and_switch_to_another_scene, .-scene_manager_search_and_switch_to_another_scene
	.section	.text.scene_manager_get_current_scene,"ax",%progbits
	.align	1
	.global	scene_manager_get_current_scene
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_get_current_scene, %function
scene_manager_get_current_scene:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L101
	mov	ip, #2
	.syntax unified
	sukima744:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L101:
	bl	SceneManagerIdStack_back
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	scene_manager_get_current_scene, .-scene_manager_get_current_scene
	.section	.text.scene_manager_stop,"ax",%progbits
	.align	1
	.global	scene_manager_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	scene_manager_stop, %function
scene_manager_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	cbnz	r0, .L103
	mov	ip, #2
	.syntax unified
	sukima768:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L103:
	ldr	r3, [r0]
	cbz	r3, .L102
	bl	SceneManagerIdStack_back
	ldr	r3, [r2, #12]
	ldr	r1, [r0]
	ldr	r3, [r3, #8]
	ldr	r0, [r2, #16]
	ldr	r3, [r3, r1, lsl #2]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L102:
	pop	{r4, pc}
	.size	scene_manager_stop, .-scene_manager_stop
