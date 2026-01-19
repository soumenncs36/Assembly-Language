include "emu8086.inc"
.stack 100h 
.model small 
.code
main proc

    print "Enter first number: "
    mov ah, 01h 
    int 21h 
    sub al, 30h 
    mov bl, al
    
    printn " "
    
    print "Enter second number: "
    mov ah, 01h 
    int 21h 
    sub al, 30h 
    mov cl, al
    
    printn " "
    
    mov al, bl 
    mov ah, 00 
    div cl
    
    print "Quotient: " 
    add al, 30h 
    mov dl, al 
    mov ah, 02h 
    int 21h 
    
    mov ah, 4ch 
    int 21h

main endp 
end main