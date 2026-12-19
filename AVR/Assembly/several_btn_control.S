; Exercise No2. Several buttons control; GPIO.
; 17.12.2026
; attiny85
; 1 MHz
; PB0 - output LED
; PB1 - input btn1
; PB2 - input btn2
; PB3 - input btn3
;************************************

.nolist
.device attiny85
.equ filtr_01 = 0b00000111
.equ filtr_02 = 0b00000101
.equ filtr_03 = 0b00000010
.equ filtr_04 = 0b00000000
.equ filtr_11 = 0b00000011
.equ filtr_12 = 0b00000110
.equ filtr_13 = 0b00000001
.equ filtr_14 = 0b00000100
.equ LED = 0
.list
.segment .text

    rjmp Init
Init:
    ldi r16, 0b00000001
    out DDRB, r16; PB0-output only
    ldi r16, 0b00001110
    out PORTB, r16; pullup
    ldi r16, LOW(RAMEND)
    out SPL, r16

main:
    in r16, PORTB
    rcall charge
    sub r17, filtr_01
    breq Off
    rcall charge
    sub r17, filtr_02
    breq Off
    rcall charge
    sub r17, filtr_03
    breq Off
    rcall charge
    sub r17,filtr_04
    breq Off
    rcall charge
    sub r17, filtr_11
    breq On
    rcall charge
    sub r17, filtr_12
    breq On
    rcall charge
    sub r17, filtr_13
    breq On
    rcall charge
    sub r17, filtr_14
    breq On
    rjmp main

charge:
    mov r17, r16
    lsr r17
    ret

Off:
    sbic PORTB, LED
    rjmp main
On:
    sbis PORTB, LED
    rjmp main
