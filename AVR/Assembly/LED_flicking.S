; Practical exercisr No2. GPIO
; 03.12.2026
; ATiny85
.device atiny85
.list
.def timer, r17
.def iner_timer, r18
.section .text

rjmp Init

Init:
    ldi r16, LOW(RAMED)
    out SPL, r16
    ldi r16, 0b0000001
    out ddrb, r16 

led_on:
    sbi PortB, 0; on
    ldi timer, 255
    ldi iner_timer, 255
    rcall timing
    cbi PortB, 0; off
    ldi timer, 255
    ldi iner_timer, 255
    rcall timing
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
    rcall iner_timing
    dec timer
    brne timing
    ret

; iner subprogram
iner_timing: ;creat time delay
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    dec iner_timer
    brne iner_timing
    ret
