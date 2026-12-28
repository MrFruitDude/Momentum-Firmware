@ Main firmware build of lib/stm32wb_copro/wpan/interface/patterns/ble_thread/shci/shci.c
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
	.file	"shci.c"
	.text
	.section	.text.SHCI_C2_FUS_GetState,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_GetState
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_GetState, %function
SHCI_C2_FUS_GetState:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #0
	sub	sp, sp, #24
	mov	r4, r0
	add	r3, sp, #4
	mov	r1, r2
	movw	r0, #64594
	bl	shci_send
	cbz	r4, .L2
	ldrb	r3, [sp, #19]	@ zero_extendqisi2
	strb	r3, [r4]
.L2:
	ldrb	r0, [sp, #18]	@ zero_extendqisi2
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	SHCI_C2_FUS_GetState, .-SHCI_C2_FUS_GetState
	.section	.text.SHCI_C2_FUS_FwUpgrade,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_FwUpgrade
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_FwUpgrade, %function
SHCI_C2_FUS_FwUpgrade:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, r1
	mov	r1, r0
	cbz	r0, .L7
	str	r0, [sp]
	movs	r1, #4
.L7:
	cbz	r3, .L8
	adds	r1, r1, #4
	str	r3, [sp, #4]
	uxtb	r1, r1
.L8:
	mov	r3, sp
	mov	r2, r3
	movw	r0, #64596
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_FwUpgrade, .-SHCI_C2_FUS_FwUpgrade
	.section	.text.SHCI_C2_FUS_FwDelete,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_FwDelete
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_FwDelete, %function
SHCI_C2_FUS_FwDelete:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64597
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_FwDelete, .-SHCI_C2_FUS_FwDelete
	.section	.text.SHCI_C2_FUS_UpdateAuthKey,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_UpdateAuthKey
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_UpdateAuthKey, %function
SHCI_C2_FUS_UpdateAuthKey:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r2, r0
	mov	r3, sp
	movs	r1, #65
	movw	r0, #64598
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_UpdateAuthKey, .-SHCI_C2_FUS_UpdateAuthKey
	.section	.text.SHCI_C2_FUS_LockAuthKey,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_LockAuthKey
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_LockAuthKey, %function
SHCI_C2_FUS_LockAuthKey:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64599
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_LockAuthKey, .-SHCI_C2_FUS_LockAuthKey
	.section	.text.SHCI_C2_FUS_StoreUsrKey,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_StoreUsrKey
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_StoreUsrKey, %function
SHCI_C2_FUS_StoreUsrKey:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	ldrb	r1, [r0]	@ zero_extendqisi2
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	cmp	r1, #3
	sub	sp, sp, #24
	ite	eq
	addeq	r3, r3, #14
	addne	r3, r3, #2
	mov	r2, r0
	uxtb	r1, r3
	movw	r0, #64600
	add	r3, sp, #4
	bl	shci_send
	ldrb	r3, [sp, #19]	@ zero_extendqisi2
	ldrb	r0, [sp, #18]	@ zero_extendqisi2
	strb	r3, [r4]
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	SHCI_C2_FUS_StoreUsrKey, .-SHCI_C2_FUS_StoreUsrKey
	.section	.text.SHCI_C2_FUS_LoadUsrKey,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_LoadUsrKey
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_LoadUsrKey, %function
SHCI_C2_FUS_LoadUsrKey:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64601
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_LoadUsrKey, .-SHCI_C2_FUS_LoadUsrKey
	.section	.text.SHCI_C2_FUS_StartWs,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_StartWs
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_StartWs, %function
SHCI_C2_FUS_StartWs:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64602
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_StartWs, .-SHCI_C2_FUS_StartWs
	.section	.text.SHCI_C2_FUS_LockUsrKey,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_LockUsrKey
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_LockUsrKey, %function
SHCI_C2_FUS_LockUsrKey:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64605
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_LockUsrKey, .-SHCI_C2_FUS_LockUsrKey
	.section	.text.SHCI_C2_FUS_UnloadUsrKey,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_UnloadUsrKey
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_UnloadUsrKey, %function
SHCI_C2_FUS_UnloadUsrKey:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64606
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_UnloadUsrKey, .-SHCI_C2_FUS_UnloadUsrKey
	.section	.text.SHCI_C2_FUS_ActivateAntiRollback,"ax",%progbits
	.align	1
	.global	SHCI_C2_FUS_ActivateAntiRollback
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FUS_ActivateAntiRollback, %function
SHCI_C2_FUS_ActivateAntiRollback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64607
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FUS_ActivateAntiRollback, .-SHCI_C2_FUS_ActivateAntiRollback
	.section	.text.SHCI_C2_BLE_Init,"ax",%progbits
	.align	1
	.global	SHCI_C2_BLE_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_BLE_Init, %function
SHCI_C2_BLE_Init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r2, r0, #12
	mov	r3, sp
	movs	r1, #46
	movw	r0, #64614
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_BLE_Init, .-SHCI_C2_BLE_Init
	.section	.text.SHCI_C2_THREAD_Init,"ax",%progbits
	.align	1
	.global	SHCI_C2_THREAD_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_THREAD_Init, %function
SHCI_C2_THREAD_Init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64615
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_THREAD_Init, .-SHCI_C2_THREAD_Init
	.section	.text.SHCI_C2_LLDTESTS_Init,"ax",%progbits
	.align	1
	.global	SHCI_C2_LLDTESTS_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_LLDTESTS_Init, %function
SHCI_C2_LLDTESTS_Init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r2, r1
	mov	r3, sp
	mov	r1, r0
	movw	r0, #64625
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_LLDTESTS_Init, .-SHCI_C2_LLDTESTS_Init
	.section	.text.SHCI_C2_BLE_LLD_Init,"ax",%progbits
	.align	1
	.global	SHCI_C2_BLE_LLD_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_BLE_LLD_Init, %function
SHCI_C2_BLE_LLD_Init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r2, r1
	mov	r3, sp
	mov	r1, r0
	movw	r0, #64628
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_BLE_LLD_Init, .-SHCI_C2_BLE_LLD_Init
	.section	.text.SHCI_C2_ZIGBEE_Init,"ax",%progbits
	.align	1
	.global	SHCI_C2_ZIGBEE_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_ZIGBEE_Init, %function
SHCI_C2_ZIGBEE_Init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64624
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_ZIGBEE_Init, .-SHCI_C2_ZIGBEE_Init
	.section	.text.SHCI_C2_DEBUG_Init,"ax",%progbits
	.align	1
	.global	SHCI_C2_DEBUG_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_DEBUG_Init, %function
SHCI_C2_DEBUG_Init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r2, r0, #12
	mov	r3, sp
	movs	r1, #15
	movw	r0, #64616
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_DEBUG_Init, .-SHCI_C2_DEBUG_Init
	.section	.text.SHCI_C2_FLASH_EraseActivity,"ax",%progbits
	.align	1
	.global	SHCI_C2_FLASH_EraseActivity
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FLASH_EraseActivity, %function
SHCI_C2_FLASH_EraseActivity:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64617
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FLASH_EraseActivity, .-SHCI_C2_FLASH_EraseActivity
	.section	.text.SHCI_C2_CONCURRENT_SetMode,"ax",%progbits
	.align	1
	.global	SHCI_C2_CONCURRENT_SetMode
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_CONCURRENT_SetMode, %function
SHCI_C2_CONCURRENT_SetMode:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64618
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_CONCURRENT_SetMode, .-SHCI_C2_CONCURRENT_SetMode
	.section	.text.SHCI_C2_CONCURRENT_GetNextBleEvtTime,"ax",%progbits
	.align	1
	.global	SHCI_C2_CONCURRENT_GetNextBleEvtTime
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_CONCURRENT_GetNextBleEvtTime, %function
SHCI_C2_CONCURRENT_GetNextBleEvtTime:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #0
	sub	sp, sp, #24
	mov	r4, r0
	add	r3, sp, #4
	mov	r1, r2
	movw	r0, #64630
	bl	shci_send
	ldr	r3, [sp, #19]	@ unaligned
	ldrb	r0, [sp, #18]	@ zero_extendqisi2
	str	r3, [r4]	@ unaligned
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	SHCI_C2_CONCURRENT_GetNextBleEvtTime, .-SHCI_C2_CONCURRENT_GetNextBleEvtTime
	.section	.text.SHCI_C2_CONCURRENT_EnableNext_802154_EvtNotification,"ax",%progbits
	.align	1
	.global	SHCI_C2_CONCURRENT_EnableNext_802154_EvtNotification
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_CONCURRENT_EnableNext_802154_EvtNotification, %function
SHCI_C2_CONCURRENT_EnableNext_802154_EvtNotification:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64631
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_CONCURRENT_EnableNext_802154_EvtNotification, .-SHCI_C2_CONCURRENT_EnableNext_802154_EvtNotification
	.section	.text.SHCI_C2_FLASH_StoreData,"ax",%progbits
	.align	1
	.global	SHCI_C2_FLASH_StoreData
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FLASH_StoreData, %function
SHCI_C2_FLASH_StoreData:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64619
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FLASH_StoreData, .-SHCI_C2_FLASH_StoreData
	.section	.text.SHCI_C2_FLASH_EraseData,"ax",%progbits
	.align	1
	.global	SHCI_C2_FLASH_EraseData
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_FLASH_EraseData, %function
SHCI_C2_FLASH_EraseData:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64620
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_FLASH_EraseData, .-SHCI_C2_FLASH_EraseData
	.section	.text.SHCI_C2_RADIO_AllowLowPower,"ax",%progbits
	.align	1
	.global	SHCI_C2_RADIO_AllowLowPower
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_RADIO_AllowLowPower, %function
SHCI_C2_RADIO_AllowLowPower:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	strb	r1, [sp, #1]
	mov	r2, r3
	movs	r1, #2
	movw	r0, #64621
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_RADIO_AllowLowPower, .-SHCI_C2_RADIO_AllowLowPower
	.section	.text.SHCI_C2_MAC_802_15_4_Init,"ax",%progbits
	.align	1
	.global	SHCI_C2_MAC_802_15_4_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_MAC_802_15_4_Init, %function
SHCI_C2_MAC_802_15_4_Init:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64622
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_MAC_802_15_4_Init, .-SHCI_C2_MAC_802_15_4_Init
	.section	.text.SHCI_C2_Reinit,"ax",%progbits
	.align	1
	.global	SHCI_C2_Reinit
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_Reinit, %function
SHCI_C2_Reinit:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64623
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_Reinit, .-SHCI_C2_Reinit
	.section	.text.SHCI_C2_ExtpaConfig,"ax",%progbits
	.align	1
	.global	SHCI_C2_ExtpaConfig
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_ExtpaConfig, %function
SHCI_C2_ExtpaConfig:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	strb	r3, [sp, #7]
	mov	r3, sp
	str	r0, [sp]
	strh	r1, [sp, #4]	@ movhi
	strb	r2, [sp, #6]
	movs	r1, #8
	mov	r2, r3
	movw	r0, #64626
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_ExtpaConfig, .-SHCI_C2_ExtpaConfig
	.section	.text.SHCI_C2_SetFlashActivityControl,"ax",%progbits
	.align	1
	.global	SHCI_C2_SetFlashActivityControl
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_SetFlashActivityControl, %function
SHCI_C2_SetFlashActivityControl:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64627
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_SetFlashActivityControl, .-SHCI_C2_SetFlashActivityControl
	.section	.text.SHCI_C2_Config,"ax",%progbits
	.align	1
	.global	SHCI_C2_Config
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_Config, %function
SHCI_C2_Config:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r2, r0
	mov	r3, sp
	movs	r1, #16
	movw	r0, #64629
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_Config, .-SHCI_C2_Config
	.section	.text.SHCI_C2_802_15_4_DeInit,"ax",%progbits
	.align	1
	.global	SHCI_C2_802_15_4_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_802_15_4_DeInit, %function
SHCI_C2_802_15_4_DeInit:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r2, #0
	mov	r3, sp
	mov	r1, r2
	movw	r0, #64632
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_802_15_4_DeInit, .-SHCI_C2_802_15_4_DeInit
	.section	.text.SHCI_C2_SetSystemClock,"ax",%progbits
	.align	1
	.global	SHCI_C2_SetSystemClock
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_C2_SetSystemClock, %function
SHCI_C2_SetSystemClock:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, sp
	strb	r0, [sp]
	mov	r2, r3
	movs	r1, #1
	movw	r0, #64633
	bl	shci_send
	ldrb	r0, [sp, #14]	@ zero_extendqisi2
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	SHCI_C2_SetSystemClock, .-SHCI_C2_SetSystemClock
	.section	.text.SHCI_GetWirelessFwInfo,"ax",%progbits
	.align	1
	.global	SHCI_GetWirelessFwInfo
	.syntax unified
	.thumb
	.thumb_func
	.type	SHCI_GetWirelessFwInfo, %function
SHCI_GetWirelessFwInfo:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L48
	ldr	r2, .L48+4
	ldr	r3, [r3, #60]
	lsls	r3, r3, #2
	uxth	r3, r3
	add	r3, r3, #536870912
	add	r3, r3, #196608
	push	{r4, r5, r6, lr}
	ldr	r3, [r3]
	ldr	r1, [r3]
	cmp	r1, r2
	iteee	eq
	ldrdeq	r2, r4, [r3, #20]
	ldrne	r2, [r3, #16]	@ unaligned
	ldrne	r4, [r3, #20]	@ unaligned
	ldrne	r1, [r3, #4]	@ unaligned
	itee	eq
	ldreq	r5, [r3, #28]
	ldrne	r5, [r3, #24]	@ unaligned
	ldrne	r3, [r3, #8]	@ unaligned
	lsr	r6, r2, #24
	it	eq
	ldrdeq	r1, r3, [r3, #12]
	strb	r6, [r0]
	lsrs	r6, r2, #16
	strb	r6, [r0, #1]
	lsrs	r6, r2, #8
	strb	r6, [r0, #2]
	ubfx	r6, r2, #4, #4
	and	r2, r2, #15
	strb	r2, [r0, #4]
	lsrs	r2, r4, #24
	strb	r2, [r0, #5]
	lsrs	r2, r4, #16
	strb	r2, [r0, #6]
	lsrs	r2, r4, #8
	strb	r2, [r0, #7]
	lsrs	r2, r1, #24
	strb	r2, [r0, #10]
	lsrs	r2, r1, #16
	strb	r2, [r0, #11]
	lsrs	r2, r3, #24
	strb	r2, [r0, #13]
	lsrs	r1, r1, #8
	lsrs	r2, r3, #16
	strb	r6, [r0, #3]
	strb	r4, [r0, #8]
	strb	r5, [r0, #9]
	strb	r1, [r0, #12]
	strb	r2, [r0, #14]
	strb	r3, [r0, #15]
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L49:
	.align	2
.L48:
	.word	1476411392
	.word	-1455008071
	.size	SHCI_GetWirelessFwInfo, .-SHCI_GetWirelessFwInfo
