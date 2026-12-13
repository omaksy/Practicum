;Exercise No1. Botton controll. GPIO
;12.12.2026
;ATtiny85
;1 MHz
;PB0-output to LED
;PB1-input to Btn
;The botton isn't fixing type and is NO
;If using a several buttons connected
;in parallel then posible has LED oper ;ate from diferent places	
;***********************************
.nolist
.device attiny85
.equ pullup = 1
.equ BTN_PIN= 1
.equ LED = 0
.list
.section .text

rjmp Init
Init:
    ldi r16, 0b0000001 ;PB1 - input btn
    out DDRB, r16 ;PB0 - output LED
    sbi PortB, pullup ;LED out pullup
    ldi r16, LOW(RAMEND)
    out SPL, r16

Btn_switch_on: ; st-by to LED on
    sbic PinB, BTN_PIN
    rjmp Btn_switch_on
    rcall shake_time
    sbic PinB, BTN_PIN
    rjmp Btn_switch_on
    rjmp LEDon

Btn_switch_off: ; st-by to LED off
    sbic PinB, BTN_PIN
    rjmp Btn_switch_off
    rcall shake_time                       sbic PinB, BTN_PIN                     rjmp Btn_switch_on
    rjmp LEDoff

LEDon: ;LED lighting
    sbi PortB, LED
    sbis PinB, BTN_PIN ;is btn opened?
    rjmp LEDon
    rjmp Btn_switch_off ;goto st-by off
LEDoff: ;LED is dark
    cbi PortB, LED
    sbis PinB, BTN_PIN
    rjmp LEDoff
    rjmp Btn_switch_on ;goto st-by on

; subprogramm timer
shake_time: ;10 ms
    ldi r17, 4
    ldi r18, 255
start_external:
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop ;1/100000
start_internal:
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop ;1/100000
    dec r18
    brne start_internal
; it will be 255/100000
    dec r17
    brne start_external
; it will be 255*4/1000 or ~10,2 ms
    ret

