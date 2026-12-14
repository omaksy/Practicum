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
.def external=r18
.def internal=r17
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
    rcall shake_time   ;3
    sbic PinB, BTN_PIN
    rjmp Btn_switch_on
    rjmp LEDon

Btn_switch_off: ; st-by to LED off
    sbic PinB, BTN_PIN
    rjmp Btn_switch_off
    rcall shake_time     ;3
    sbic PinB, BTN_PIN                     rjmp Btn_switch_off
    rjmp LEDoff

LEDon: ;LED lighting
    sbi PortB, LED
    sbis PinB, BTN_PIN ;is btn opened?
    rjmp LEDon
    rcall shake_time
    sbis PinB, BTN_PIN ;check after sha;ke_time
    rjmp LEDon
    rjmp Btn_switch_off ;goto st-by off

LEDoff: ;LED is dark
    cbi PortB, LED
    sbis PinB, BTN_PIN
    rjmp LEDoff
    rcall shake_time
    sbis PinB, BTN_PIN ;check after shake_time
    rjmp LEDoff
    rjmp Btn_switch_on ;goto st-by on

; subprogramm timer
shake_time: 
    ldi external, 8
start_extern:
    ldi internal, 100
start_inter:
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop ;total 10 mks
    dec internal ;1 mks
    brne start_inter ;2 mks
;total 13 mks x internal = 1,3 ms

;external cycle
    dec external ;1 mks
    brne start_extern ;2 mks
    ret ;5 mks + 3 mks(rcall)
;total 1,3 x external = 10,401 ms

