

include "emu8086.inc"
.stack 100h
.model small
.code

main proc
    print "Ender first number : "
    
    mov ah, 01h
    int 21h
    sub al,48
    mov bl, al
    
    printn ""
    
    
    print "Ender Second number : "
    
    mov ah, 01h   
    int 21h
    sub al,48
    add bl,al
    
    printn ""
    
    print "addition : "
    mov dl,bl
    add dl,48
    
    mov ah,02h
    int 21h
   

main endp

end main