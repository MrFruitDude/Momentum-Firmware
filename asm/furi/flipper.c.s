@ Main firmware build of furi/flipper.c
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
	.file	"flipper.c"
	.text
	.section	.rodata.infrared_settings_load.str1.1,"aMS",%progbits,1
.LC30:
	.ascii	"/int/.infrared.settings\000"
	.section	.text.infrared_settings_load,"ax",%progbits
	.align	1
	.global	infrared_settings_load
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_settings_load, %function
infrared_settings_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r6, #2
	movs	r3, #31
	mov	r1, r0
	mov	r4, r0
	str	r6, [sp]
	ldr	r0, .L13
	movs	r2, #3
	bl	saved_struct_load
	mov	r3, r0
	mov	r5, r0
	cbnz	r0, .L2
	strb	r0, [r4]
	strb	r0, [r4, #1]
	strb	r0, [r4, #2]
	add	r2, sp, #11
	ldr	r0, .L13
	add	r1, sp, #10
	bl	saved_struct_get_metadata
	cbz	r0, .L5
	ldrb	r3, [sp, #10]	@ zero_extendqisi2
	cmp	r3, #31
	bne	.L5
	ldrb	r2, [sp, #11]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L5
	str	r2, [sp]
	ldr	r0, .L13
	mov	r2, r6
	add	r1, sp, #12
	bl	saved_struct_load
	cbz	r0, .L5
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	strb	r3, [r4]
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	strb	r3, [r4, #1]
.L2:
	movs	r5, #1
.L5:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L14:
	.align	2
.L13:
	.word	.LC30
	.size	infrared_settings_load, .-infrared_settings_load
	.section	.text.infrared_settings_save,"ax",%progbits
	.align	1
	.global	infrared_settings_save
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_settings_save, %function
infrared_settings_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #2
	mov	r1, r0
	str	r3, [sp]
	movs	r2, #3
	movs	r3, #31
	ldr	r0, .L16
	bl	saved_struct_save
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L17:
	.align	2
.L16:
	.word	.LC30
	.size	infrared_settings_save, .-infrared_settings_save
	.section	.rodata.flipper_migrate_files.str1.1,"aMS",%progbits,1
.LC32:
	.ascii	"/ext/u2f/cnt.u2f.old\000"
.LC33:
	.ascii	"/ext/u2f/cnt.u2f\000"
.LC34:
	.ascii	"/ext/u2f/key.u2f.old\000"
.LC35:
	.ascii	"/ext/u2f/key.u2f\000"
.LC36:
	.ascii	"storage\000"
@ Furi log format
.LC37:
	.ascii	"Migrate: Remove unused files\000"
.LC38:
	.ascii	"Flipper\000"
.LC39:
	.ascii	"/int/.passport.settings\000"
@ Furi log format
.LC40:
	.ascii	"Migrate: Rename old paths\000"
@ Furi log format
.LC42:
	.ascii	"Migrate: U2F\000"
.LC43:
	.ascii	"/int/.cnt.u2f\000"
.LC44:
	.ascii	"/int/.key.u2f\000"
.LC45:
	.ascii	"/ext/.config\000"
@ Furi log format
.LC46:
	.ascii	"Can't remove /ext/.config/, probably no"
	.ascii	"t empty\000"
@ Furi log format
.LC47:
	.ascii	"Migrate: Asset Packs\000"
.LC48:
	.ascii	"/ext/asset_packs\000"
.LC49:
	.ascii	"/ext/dolphin_custom\000"
	.section	.text.flipper_migrate_files,"ax",%progbits
	.align	1
	.global	flipper_migrate_files
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_migrate_files, %function
flipper_migrate_files:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r0, .L34
	sub	sp, sp, #140
	bl	furi_record_open
	ldr	r2, .L34+4
	ldr	r1, .L34+8
	mov	r4, r0
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r1, .L34+12
	mov	r0, r4
	bl	storage_common_remove
	ldr	r2, .L34+16
	ldr	r1, .L34+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r1, .L34+20
	movs	r2, #136
	mov	r0, sp
	bl	memcpy
	mov	r5, sp
	movs	r6, #0
.L19:
	ldrd	r7, r2, [r5]
	mov	r0, r4
	mov	r1, r7
	bl	storage_common_copy
	adds	r6, r6, #1
	mov	r1, r7
	mov	r0, r4
	bl	storage_common_remove
	cmp	r6, #17
	add	r5, r5, #8
	bne	.L19
	ldr	r1, .L34+8
	ldr	r2, .L34+24
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r1, .L34+28
	mov	r0, r4
	bl	storage_common_exists
	cbz	r0, .L20
	ldr	r1, .L34+32
	mov	r0, r4
	bl	storage_common_exists
	ldr	r2, .L34+32
	ldr	r3, .L34+36
	ldr	r1, .L34+28
	cmp	r0, #0
	it	ne
	movne	r2, r3
	mov	r0, r4
	bl	storage_common_rename
.L20:
	ldr	r1, .L34+40
	mov	r0, r4
	bl	storage_common_exists
	cbz	r0, .L22
	ldr	r1, .L34+44
	mov	r0, r4
	bl	storage_common_exists
	ldr	r2, .L34+44
	ldr	r3, .L34+48
	ldr	r1, .L34+40
	cmp	r0, #0
	it	ne
	movne	r2, r3
	mov	r0, r4
	bl	storage_common_rename
.L22:
	ldr	r1, .L34+52
	mov	r0, r4
	bl	storage_simply_remove
	cbnz	r0, .L24
	ldr	r2, .L34+56
	ldr	r1, .L34+8
	movs	r0, #3
	bl	furi_log_print_format
.L24:
	ldr	r2, .L34+60
	ldr	r1, .L34+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r2, .L34+64
	ldr	r1, .L34+68
	mov	r0, r4
	bl	storage_common_migrate
	ldr	r0, .L34
	add	sp, sp, #140
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_record_close
.L35:
	.align	2
.L34:
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LANCHOR0
	.word	.LC42
	.word	.LC43
	.word	.LC33
	.word	.LC32
	.word	.LC44
	.word	.LC35
	.word	.LC34
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.size	flipper_migrate_files, .-flipper_migrate_files
	.section	.text.flipper_mount_callback,"ax",%progbits
	.align	1
	.global	flipper_mount_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_mount_callback, %function
flipper_mount_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r2, [r0]	@ zero_extendqisi2
	push	{r3, lr}
	cbnz	r2, .L36
	ldr	r3, .L39
	ldrb	r1, [r3]	@ zero_extendqisi2
	cbz	r1, .L38
	strb	r2, [r3]
.L36:
	pop	{r3, pc}
.L38:
	bl	flipper_migrate_files
	bl	namespoof_init
	bl	momentum_settings_load
	bl	asset_packs_free
	pop	{r3, lr}
	b	asset_packs_init
.L40:
	.align	2
.L39:
	.word	skip_double_mount
	.size	flipper_mount_callback, .-flipper_mount_callback
	.section	.rodata.flipper_start_service.str1.1,"aMS",%progbits,1
@ Furi log format
.LC50:
	.ascii	"Starting service %s\000"
	.section	.text.flipper_start_service,"ax",%progbits
	.align	1
	.global	flipper_start_service
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_start_service, %function
flipper_start_service:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r3, [r0, #4]
	ldr	r2, .L42
	ldr	r1, .L42+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r2, [r4]
	ldr	r1, [r4, #12]
	ldr	r0, [r4, #4]
	movs	r3, #0
	bl	furi_thread_alloc_service
	ldr	r1, [r4, #8]
	mov	r5, r0
	bl	furi_thread_set_appid
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	furi_thread_start
.L43:
	.align	2
.L42:
	.word	.LC50
	.word	.LC38
	.size	flipper_start_service, .-flipper_start_service
	.section	.rodata.flipper_init.str1.1,"aMS",%progbits,1
.LC51:
	.ascii	" (dirty)\000"
.LC52:
	.ascii	"\000"
.LC53:
	.ascii	"rgb WB\000"
.LC54:
	.ascii	"Firmware\000"
@ Furi log format
.LC55:
	.ascii	"\015\012\011%s version:\011%s\015\012\011"
	.ascii	"Build date:\011\011%s\015\012\011Git Commit:\011\011"
	.ascii	"%s (%s)%s\015\012\011Git Branch:\011\011%s\000"
@ Furi log format
.LC56:
	.ascii	"No build info for %s\000"
@ Furi log format
.LC57:
	.ascii	"Boot mode %d\000"
@ Furi log format
.LC58:
	.ascii	"SD Card not ready, skipping early init\000"
.LC59:
	.ascii	"rgb RB\000"
@ Furi log format
.LC60:
	.ascii	"Special boot, skipping optional compone"
	.ascii	"nts\000"
@ Furi log format
.LC61:
	.ascii	"Startup complete\000"
	.section	.text.flipper_init,"ax",%progbits
	.align	1
	.global	flipper_init
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_init, %function
flipper_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r0, .L59
	sub	sp, sp, #28
	bl	furi_hal_light_sequence
	bl	furi_hal_version_get_firmware_version
	mov	r4, r0
	cmp	r0, #0
	beq	.L45
	bl	version_get_version
	mov	r5, r0
	mov	r0, r4
	bl	version_get_builddate
	mov	r6, r0
	mov	r0, r4
	bl	version_get_githash
	mov	r7, r0
	mov	r0, r4
	bl	version_get_gitbranchnum
	mov	r8, r0
	mov	r0, r4
	bl	version_get_dirty_flag
	ldr	r3, .L59+4
	ldr	r2, .L59+8
	cmp	r0, #0
	ite	eq
	moveq	r9, r3
	movne	r9, r2
	mov	r0, r4
	bl	version_get_gitbranch
	strd	r7, r8, [sp, #8]
	strd	r9, r0, [sp, #16]
	strd	r5, r6, [sp]
	ldr	r3, .L59+12
	ldr	r2, .L59+16
	ldr	r1, .L59+20
	movs	r0, #4
	bl	furi_log_print_format
.L47:
	bl	furi_hal_rtc_get_boot_mode
	ldr	r2, .L59+24
	ldr	r1, .L59+20
	mov	r3, r0
	movs	r0, #4
	bl	furi_log_print_format
	bl	canvas_init
	ldr	r3, .L59+28
	movs	r2, #16
	movs	r1, #33
	mov	r4, r0
	bl	canvas_draw_icon
	bl	furi_hal_is_normal_boot
	cbz	r0, .L48
	ldr	r3, .L59+32
	movs	r2, #44
	movs	r1, #19
	mov	r0, r4
	bl	canvas_draw_icon
.L48:
	mov	r0, r4
	bl	canvas_commit
	ldr	r0, .L59+36
	bl	flipper_start_service
	bl	furi_hal_is_normal_boot
	cmp	r0, #0
	beq	.L49
	ldr	r0, .L59+40
	bl	furi_record_open
	bl	storage_sd_status
	cbz	r0, .L50
	ldr	r2, .L59+44
	ldr	r1, .L59+20
	movs	r0, #5
	bl	furi_log_print_format
.L51:
	ldr	r0, .L59+40
	bl	furi_record_close
.L53:
	ldr	r3, .L59+48
	ldr	r6, .L59+36
	ldr	r7, [r3]
	movs	r5, #1
.L52:
	cmp	r7, r5
	add	r6, r6, #24
	bhi	.L54
	mov	r0, r4
	bl	canvas_free
	ldr	r2, .L59+52
	ldr	r1, .L59+20
	movs	r0, #4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	furi_log_print_format
.L45:
	ldr	r3, .L59+12
	ldr	r2, .L59+56
	ldr	r1, .L59+20
	movs	r0, #4
	bl	furi_log_print_format
	b	.L47
.L50:
	ldr	r3, .L59+60
	movs	r2, #1
	movs	r1, #39
	strb	r2, [r3]
	mov	r0, r4
	ldr	r3, .L59+64
	movs	r2, #43
	bl	canvas_draw_icon
	mov	r0, r4
	bl	canvas_commit
	bl	flipper_migrate_files
	ldr	r3, .L59+68
	movs	r2, #42
	movs	r1, #59
	mov	r0, r4
	bl	canvas_draw_icon
	mov	r0, r4
	bl	canvas_commit
	bl	namespoof_init
	ldr	r3, .L59+72
	movs	r2, #44
	movs	r1, #79
	mov	r0, r4
	bl	canvas_draw_icon
	mov	r0, r4
	bl	canvas_commit
	bl	momentum_settings_load
	ldr	r0, .L59+76
	bl	furi_hal_light_sequence
	ldr	r3, .L59+80
	movs	r2, #44
	movs	r1, #99
	mov	r0, r4
	bl	canvas_draw_icon
	mov	r0, r4
	bl	canvas_commit
	bl	asset_packs_init
	b	.L51
.L49:
	ldr	r2, .L59+84
	ldr	r1, .L59+20
	movs	r0, #4
	bl	furi_log_print_format
	b	.L53
.L54:
	mov	r0, r6
	bl	flipper_start_service
	adds	r5, r5, #1
	b	.L52
.L60:
	.align	2
.L59:
	.word	.LC53
	.word	.LC52
	.word	.LC51
	.word	.LC54
	.word	.LC55
	.word	.LC38
	.word	.LC57
	.word	I_Updating_Logo_62x15
	.word	I_SDcardMounted_11x8
	.word	FLIPPER_SERVICES
	.word	.LC36
	.word	.LC58
	.word	FLIPPER_SERVICES_COUNT
	.word	.LC61
	.word	.LC56
	.word	skip_double_mount
	.word	I_dir_10px
	.word	I_Apps_10px
	.word	I_Rpc_active_7x8
	.word	.LC59
	.word	I_Hidden_window_9x8
	.word	.LC60
	.size	flipper_init, .-flipper_init
	.section	.text.vApplicationGetIdleTaskMemory,"ax",%progbits
	.align	1
	.global	vApplicationGetIdleTaskMemory
	.syntax unified
	.thumb
	.thumb_func
	.type	vApplicationGetIdleTaskMemory, %function
vApplicationGetIdleTaskMemory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #132
	mov	r5, r1
	mov	r4, r2
	bl	memmgr_alloc_from_pool
	str	r0, [r6]
	mov	r0, #512
	bl	memmgr_alloc_from_pool
	movs	r3, #128
	str	r0, [r5]
	str	r3, [r4]
	pop	{r4, r5, r6, pc}
	.size	vApplicationGetIdleTaskMemory, .-vApplicationGetIdleTaskMemory
	.section	.text.vApplicationGetTimerTaskMemory,"ax",%progbits
	.align	1
	.global	vApplicationGetTimerTaskMemory
	.syntax unified
	.thumb
	.thumb_func
	.type	vApplicationGetTimerTaskMemory, %function
vApplicationGetTimerTaskMemory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #132
	mov	r5, r1
	mov	r4, r2
	bl	memmgr_alloc_from_pool
	str	r0, [r6]
	mov	r0, #1024
	bl	memmgr_alloc_from_pool
	mov	r3, #256
	str	r0, [r5]
	str	r3, [r4]
	pop	{r4, r5, r6, pc}
	.size	vApplicationGetTimerTaskMemory, .-vApplicationGetTimerTaskMemory
	.section	.text.vApplicationGetRandomHeapCanary,"ax",%progbits
	.align	1
	.global	vApplicationGetRandomHeapCanary
	.syntax unified
	.thumb
	.thumb_func
	.type	vApplicationGetRandomHeapCanary, %function
vApplicationGetRandomHeapCanary:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L64
	str	r3, [r0]
	bx	lr
.L65:
	.align	2
.L64:
	.word	-1951535091
	.size	vApplicationGetRandomHeapCanary, .-vApplicationGetRandomHeapCanary
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/ext/.config/favorites.txt\000"
.LC1:
	.ascii	"/ext/favorites.txt\000"
.LC2:
	.ascii	"/ext/.config/bt.keys\000"
.LC3:
	.ascii	"/int/.bt.keys\000"
.LC4:
	.ascii	"/ext/.config/bt.settings\000"
.LC5:
	.ascii	"/int/.bt.settings\000"
.LC6:
	.ascii	"/ext/.config/desktop.keybinds\000"
.LC7:
	.ascii	"/int/.desktop.keybinds\000"
.LC8:
	.ascii	"/ext/.config/.desktop.keybinds\000"
.LC9:
	.ascii	"/ext/.config/desktop.settings\000"
.LC10:
	.ascii	"/int/.desktop.settings\000"
.LC11:
	.ascii	"/ext/.config/dolphin.state\000"
.LC12:
	.ascii	"/int/.dolphin.state\000"
.LC13:
	.ascii	"/ext/.config/expansion.settings\000"
.LC14:
	.ascii	"/int/.expansion.settings\000"
.LC15:
	.ascii	"/ext/.config/mainmenu_apps.txt\000"
.LC16:
	.ascii	"/int/.mainmenu_apps.txt\000"
.LC17:
	.ascii	"/ext/.config/xtreme_menu.txt\000"
.LC18:
	.ascii	"/ext/.config/momentum_settings.txt\000"
.LC19:
	.ascii	"/int/.momentum_settings.txt\000"
.LC20:
	.ascii	"/ext/.config/xtreme_settings.txt\000"
.LC21:
	.ascii	"/ext/.config/notification.settings\000"
.LC22:
	.ascii	"/int/.notification.settings\000"
.LC23:
	.ascii	"/ext/.config/power.settings\000"
.LC24:
	.ascii	"/int/.power.settings\000"
.LC25:
	.ascii	"/ext/.config/rgb_backlight.settings\000"
.LC26:
	.ascii	"/int/.rgb_backlight.settings\000"
.LC27:
	.ascii	"/ext/dolphin/name.txt\000"
.LC28:
	.ascii	"/ext/dolphin/name.settings\000"
.LC29:
	.ascii	"/ext/infrared/.infrared.settings\000"
	.global	skip_double_mount
	.section	.bss.skip_double_mount,"aw",%nobits
	.type	skip_double_mount, %object
	.size	skip_double_mount, 1
skip_double_mount:
	.space	1
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC41:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC7
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC16
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC19
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
