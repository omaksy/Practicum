; Practical exercisr No2. GPIO
; 03.12.2026
; ATiny85
.device atiny85
.list
.def timer, r17
.section .text

rjmp Init

Init:
    ldi r16, 0b0000001
    out ddrb, r16 

led_on:
    sbi PortB, 0; on
    ldi timer, 255
    call timing
    cbi PortB, 0; off
    ldi timer, 255
    call timing
    rjmp led_on

; subprogram
timing: ;creat time delay
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    dec timer
    cpi timer, 0
    brne timing
    ret
