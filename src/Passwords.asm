***********************************************************************
* File: Passwords.asm
* Devices: TMS320F2833x
* Author: David M. Alter, Texas Instruments Inc.
* History:
*   12/18/07 - original (D. Alter)
* Notes:
*  1) The section "passwords" contains the actual CSM passwords that get
*     linked to the CSM password locations in flash.  The user must know
*     what these passwords are in order to unlock the CSM.
*  2) Link the section "passwords" to the memory PASSWORDS on page 0.
*  3) It is recommended that all passwords be left as 0xFFFF during code
*     development.  Passwords of 0xFFFF are dummy passwords, and do not
*     lock the code security module (Dummy reads of CSM PWL registers
*     will unlock the CSM).  When code development is complete, the user
*     can modify the passwords to activate the code security module.
*  4) The section "csm_rsvd" is required when using code security.
*     Failure to program addresses 0x33FF80 through 0x33FFF5 in the
*     flash to all 0x0000 can compromise security.  This is documented
*     in the F2833x datasheet, SPRS439.
*  5) Link the section "csm_rsvd" to the memory CSM_RSVD on page 0.
***********************************************************************
;LOCK and unLock DSP

;LOCKDSP			.set		'L'  ;LOCK DSP
LOCKDSP		.set		'0'  ;UNLOCK DSP


****************************************************************
	.sect "passwords"

 .if LOCKDSP == 'L'
 	.copy "passwordsLock.inc"
 .else
	.copy "passwords.inc"
 .endif
***********************************************************************

	.sect "csm_rsvd"
	.loop (33FFF5h - 33FF80h + 1)
		.int 0x0000
	.endloop

***********************************************************************

          ;.global _PRG_key0
          ;.global _PRG_key1
          ;.global _PRG_key2
          ;.global _PRG_key3
          ;.global _PRG_key4
          ;.global _PRG_key5
          ;.global _PRG_key6
          ;.global _PRG_key7

		  .def		_PRG_key
          .global _PRG_key
; For erased flash the password locations will all be 0xFFFF
		.data
_PRG_key:

 .if LOCKDSP == 'L'
 	.copy "passwordsLock.inc"
 .else
	.copy "passwords.inc"
 .endif

;_PRG_key0  .word 0xFFFF  ; PSWD bits 15-0
;_PRG_key1  .word 0xFFFF  ; PSWD bits 31-16
;_PRG_key2  .word 0xFFFF  ; PSWD bits 47-32
;_PRG_key3  .word 0xFFFF  ; PSWD bits 63-48
;_PRG_key4  .word 0xFFFF  ; PSWD bits 79-64
;_PRG_key5  .word 0xFFFF  ; PSWD bits 95-80
;_PRG_key6  .word 0xFFFF  ; PSWD bits 111-96
;_PRG_key7  .word 0xFFFF  ; PSWD bits 127-112


	.end
; end of file passwords.asm