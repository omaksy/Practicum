;Exercise No3. Botton controll. GPIO
;12.12.2026
;ATtiny85
;PB0-output to LED
;PB1-input to Btn
;The botton isn't fixing type and is NO
;If using a several buttons connected
;in parallel then posible has LED oper ;ate from diferent places	
;***********************************
.nolist
.device attiny85
.equ pullup = 0
.equ BTN_PIN= 0
.equ LED = 1
.list
.section .text

rjmp Init
Init:
    ldi r16, 0b0000001 ;PB1 - input btn
    out DDRB, r16 ;PB0 - output LED
    sbi PortB, pullup ;LED out pullup

Btn_switch_on: ; st-by to LED on
    sbis PinB, BTN_PIN
    rjmp LEDon
    rjmp Btn_switch_on

Btn_switch_off: ; st-by to LED off
    sbis PinB, BTN_PIN
    rjmp LEDoff
    rjmp Btn_switch_off

LEDon: ;LED lighting
    sbi PortB, LED 
    rjmp Btn_switch_off ;goto st-by off
    
LEDoff: ;LED is dark
    cbi PortB, LED
    rjmp Btn_switch_on ;goto st-by on

