	PORTB = $6000
	PORTA = $6001
	DDRB = $6002
	DDRA = $6003
	RS = %00100000
	RW = %01000000
	E  = %10000000
	
	.org $8000
reset:	
	LDA #%11111111    	; set all pins output on port B - output out display
	STA DDRB

	LDA #%11100000		; set top 3 pins to output on port A - display pins RS/RW/E
	STA DDRA
	
	LDA #%00111000		; set 8 bit mode, 2 line display, 5x8 font
	JSR lcd_instruction

	LDA #%00001110		; display on, cursor on, blink off
	JSR lcd_instruction

	LDA #%00000110		; increment and shift cursor, don't shift display
        JSR lcd_instruction

	LDA #"H"		; write H to DCRAM
	JSR write_to_screen
	LDA #"e"		; write H to DCRAM
	JSR write_to_screen
	LDA #"l"		; write H to DCRAM
	JSR write_to_screen
	LDA #"l"		; write H to DCRAM
	JSR write_to_screen
	LDA #"o"		; write H to DCRAM
	JSR write_to_screen
	LDA #","		; write H to DCRAM
	JSR write_to_screen
	LDA #" "		; write H to DCRAM
	JSR write_to_screen
	LDA #"w"		; write H to DCRAM
	JSR write_to_screen
	LDA #"o"		; write H to DCRAM
	JSR write_to_screen
	LDA #"r"		; write H to DCRAM
	JSR write_to_screen
	LDA #"l"		; write H to DCRAM
	JSR write_to_screen
	LDA #"d"		; write H to DCRAM
	JSR write_to_screen
	LDA #"!"		; write H to DCRAM
	JSR write_to_screen
loop:
	jmp loop
lcd_instruction:
	STA PORTB
	LDA #0			; clear RS/RW/E
	STA PORTA
	LDA #E			; set E to send instruction
	STA PORTA
	LDA #0			; clear RS/RW/E
	STA PORTA
	RTS
	
write_to_screen:
	STA PORTB
	LDA #RS			; set RS
	STA PORTA
	LDA #(RS | E)		; set E and reg sel
	STA PORTA
	LDA #RS			; set RS
	STA PORTA
	RTS
	
	.org $fffc
	.word reset
	.word $0000
