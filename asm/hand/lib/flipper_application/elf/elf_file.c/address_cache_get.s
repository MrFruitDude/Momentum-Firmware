@ static bool address_cache_get(AddressCache_t cache, int symEntry, Elf32_Addr* symAddr)
@
@ cache: +12 number of buckets (a power of 2), +20 the buckets. Item: +0 next, +4 key, +8 address.
@ The hash of the key has to be the same as in m-core.h (M_HASH_INIT, M_HASH_UP, M_HASH_FINAL).
	.section	.text.address_cache_get,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	address_cache_get, %function

address_cache_get:
	movw	r3, #0x9dc5
	movt	r3, #0x811c
	eors	r3, r3, r1
	movw	r12, #0xd3e7
	movt	r12, #0x000a
	mul	r3, r3, r12
	eor	r3, r3, r3, lsr #16		@ hash
	ldr	r12, [r0, #12]
	ldr	r0, [r0, #20]
	sub	r12, r12, #1
	and	r3, r3, r12
	ldr	r0, [r0, r3, lsl #2]
1:	cbz	r0, 3f				@ end of the list: false
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bne	2f
	ldr	r3, [r0, #8]
	str	r3, [r2]
	movs	r0, #1
	bx	lr
2:	ldr	r0, [r0]
	b	1b
3:	bx	lr
	.size	address_cache_get, .-address_cache_get
