.setcpu "6502"

PPUCTRL = $2000
PPUMASK = $2001
PPUSTATUS = $2002
PPUSCROLL = $2005
PPUADDR = $2006
PPUDATA = $2007
DMC_FREQ = $4010
APU_FRAME = $4017

.segment "HEADER"
	.byte "NES", $1A
	.byte 2 ; 2 x 16 KiB PRG-ROM
	.byte 1 ; 1 x 8 KiB CHR-ROM
	.byte %00000000 ; mapper 0, horizontal mirroring
	.byte %00000000
	.res 8, 0

.segment "ZEROPAGE"
	; TODO: zeropage variables for this lab

.segment "BSS"
	; TODO: RAM variables for this lab

.segment "CODE"
.proc Reset
	sei ; ignore maskable IRQs
	cld ; decimal mode is unused on the NES
	ldx #$40
	stx APU_FRAME ; disable the APU frame IRQ
	ldx #$FF
	txs ; initialize the stack pointer
	inx ; X = 0
	stx PPUCTRL ; disable NMI
	stx PPUMASK ; disable rendering
	stx DMC_FREQ ; disable DMC IRQ generation

bit PPUSTATUS
@wait_vblank_1:
	bit PPUSTATUS
	bpl @wait_vblank_1

@wait_vblank_2:
	bit PPUSTATUS
	bpl @wait_vblank_2
	txa ; A = 0 because X is still 0

@clear_ram:
	sta $0000,x
	sta $0200,x
	sta $0300,x
	sta $0400,x
	sta $0500,x
	sta $0600,x
	sta $0700,x
	inx
	bne @clear_ram

	; TODO: lab setup goes here (palettes, nametables, ...)

	lda #$00
	sta PPUSCROLL
	sta PPUSCROLL
	lda #%10000000 ; enable vblank NMI
	sta PPUCTRL
	lda #%00001000 ; enable background rendering
	sta PPUMASK

Forever:
	; TODO: main loop for this lab
	jmp Forever
.endproc

.proc NMI
	; TODO: per-frame work goes here
	rti
.endproc

.proc IRQ
	rti
.endproc

.segment "VECTORS"
	.addr NMI, Reset, IRQ

.segment "CHARS"
	.res 8192, 0 ; blank 8 KiB CHR-ROM; replace with .incbin "tiles.chr" when needed
