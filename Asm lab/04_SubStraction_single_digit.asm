include "emu8086.inc"
.stack 100h
.model small
.code

main proc
    print "Enter first number : "
    
    mov ah, 01h
    int 21h
    sub al, 48
    mov bl, al
    
    printn ""
    
    print "Enter second number : "
    
    mov ah, 01h
    int 21h
    sub al, 48
    
    sub bl, al      ; BL = first - second
    
    printn ""
    
    print "Subtraction : "
    
    mov dl, bl
    add dl, 48
    
    mov ah, 02h
    int 21h
main endp

end main
