_Head:
	adr		x1, _Payload
	b		_Start

	/* Standard ARM64 Linux Image Header (for kexec / LK) */
	.quad 0x00080000		/* text_offset = 512 KiB */
	.quad UEFI_SIZE			/* image_size = 2 MiB */
	.quad 0				/* flags */
	.quad 0
	.quad 0
	.quad 0
	.ascii "ARM\x64"		/* ARM64 Image magic */
	.long 0

_Start:
	/* x1 = _Payload, copy UEFI_SIZE bytes to UEFI_BASE (0x50000000) */
	mov		x4, x1
	ldr		x5, =UEFI_BASE
	cmp		x4, x5
	beq		_Entry
	ldr		x6, =UEFI_SIZE

_CopyLoop:
	ldp		x2, x3, [x4], #16
	stp		x2, x3, [x5]
	dc		civac, x5
	add		x5, x5, #16
	subs		x6, x6, #16
	b.ne		_CopyLoop

	dsb		ish
	ic		iallu
	dsb		ish
	isb

_Entry:
	/* Disable MediaTek TOP_RGU Watchdog (0x10007000) */
	ldr		x2, =0x10007000
	ldr		w3, =0x22000000		/* KEY=0x2200, ENABLE=0 */
	str		w3, [x2, #0x00]		/* WDT_MODE */
	str		wzr, [x2, #0x04]	/* WDT_LENGTH */
	ldr		w3, =0x1971
	str		w3, [x2, #0x08]		/* WDT_RESTART */

	/* Early visual heartbeat: paint 48px Cyan bar at top of G510 FB (0x7E250000, stride 2944) */
	ldr		x0, =0x7E250000
	ldr		w1, =0xFF00CCFF		/* ARGB Cyan */
	mov		w3, #48			/* 48 rows */
1:
	mov		x4, x0
	mov		w6, #720
2:
	str		w1, [x4], #4
	subs		w6, w6, #1
	b.ne		2b
	add		x0, x0, #2944		/* G510 stride = 736 * 4 = 2944 */
	subs		w3, w3, #1
	b.ne		1b
	dsb		ish

	/* Jump cleanly to UEFI_BASE (0x50000000) */
	ldr		x5, =UEFI_BASE
	br		x5

_Dead:
	b		_Dead

.ltorg
.balign 16

_Payload:
