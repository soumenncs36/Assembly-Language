include "emu8086.inc"
.stack 100h
.model small
.code
main proc

    print "Enter first number: "
    mov ah, 01h
    int 21h
    sub al, 30h
    mov bl, al       ; store first number

    printn ""

    print "Enter second number: "
    mov ah, 01h
    int 21h
    sub al, 30h
    mov cl, al       ; store second number

    printn ""

    mov al, bl
    mov ah, 00
    div cl           ; AX / CL -> AL = quotient, AH = remainder

    ; Print Quotient
    print "Quotient: "
    add al, 30h      ; convert to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    printn ""

    ; Print Remainder
    print "Remainder: "
    mov dl, ah       ; use AH directly for remainder
    add dl, 30h      ; convert to ASCII
    mov ah, 02h
    int 21h

    mov ah, 4ch      ; exit program
    int 21h

main endp
end main
