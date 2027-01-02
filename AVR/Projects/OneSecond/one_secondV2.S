;Practical program one_secondV2.S
;The programm hasn't interrupt but chec;ks the timer-counter carrier flags and;incrise the seconds counter if the car;rier flag is enable
;02.01.2027
;attiny85
;*************************************

.nolist
.device attiny85
.def temp = r16
.def seconds = r17
.def flags = r18
.equ delay = 128
.equ pb2 = 2
.equ T0V0_MASK = 0b00000001
.equ RISING_EDGE_MASK = 0b00000111
.list
.segment .text
.org RESET
rjmp Init

Init: 
    clr temp; init. variable
    clr seconds; init. variable
    clr flags
    ldi temp, LOW(RAMEND)
    out SPL, temp; init. stack
    ldi temp, HIGH(RAMEND)
    out SPH, temp

    ; port b init:
    ldi temp, 0b00000010
    out PinB, temp; pb2 adjusted as OUT    ; other pins as IN
    ; counter init.:
    ldi temp, TOV0_MASK
    out TIFR, temp
    ; extern clock
    ldi temp, RISING_EDGE_MASK
    out TCCR0B, temp


Main:
    in flags, TIFR
    sbrs flags, TOV0
    rjmp Main
    ; flag foult
    ldi temp, TOV0_MASK
    out TIFR, temp
    ; seconds counrer inrise
    inc seconds
    rjmp Main

