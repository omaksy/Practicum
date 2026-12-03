
; flags
; Practical exercise No1
; 3.12.2026
; ATiny85
.device atiny85
.nolist
;.include 
.list
.def result=r20
.section .text
.global main

main:
   ldi r16, 0x34
   ldi r17, 0x20
   cp r16, r17
   breq equal
   brlt less
   rjmp more
equal:
   ldi result, 0x00
   rjmp end
less:
   ldi result, 0x02
   rjmp end
more:
   ldi result, 0x01
end:
   rjmp end

