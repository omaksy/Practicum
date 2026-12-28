
;Pactical program - one_second.
;26.12.2026
;usesing external clock to reseive
;one secund
;attiny85
;****************"""""""""""""""""""""

.nolist
.device attiny85
.def temp = r18
.def int_count = r16
.def seconds = r17
.list
.segment .text

.org RESET
rjmp Init

.org OVF0addr
rjmp TIMER0_OVF

Init:
    clr int_count
    clr seconds
    clr temp
    out DDRB, temp; pb2 as out
    sbi PortB, 2; pull up pb2
    ldi temp, (1<<TOIE0)
    out TIMSK, temp; TCNT0 actiwated
    ldi temp, 0b00000111;rising edge
    out TCCR0B, temp;ext.clk.
    ldi temp, HIGH(RAMEND)
    out SPH, temp
    ldi temp, LOW(RAMEND)
    out SPL, temp

MAIN:
    cli; disable interrups
    cpi int_count, 128;is one second?
    brne NOT_ONE_SECOND; no
    clr int_count;clean up prog. count
    inc seconds; set 1 second

NOT_ONE_SECOND:
    sei; enable interrups
    rjmp MAIN; return to scanning pb2
    ;and to main program

TIMER0_OVF:
    push temp; save reg. content
    in   temp,SREG; save stat.reg.cont
    push temp; ent in to stack

    inc int_count;counting interrups

    pop temp;status content pull out
    out SREG, temp;status reg.restore
    pop temp; reg. content pull out
    reti
