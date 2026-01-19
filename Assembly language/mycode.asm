include "emu8086.inc"
.stack 100h
.model small
.data
.code
main proc

    print "1st Number:" 
    mov ah, 01h 
    int 21h 
    sub al, 48 
    mov bl, al
    
    printn " "
    
    print "2nd Number:" 
    mov ah, 01h 
    int 21h 
    sub al, 48
    
    printn " "
    
    mul bl
    
    print "Multiplication = "
    add al, 48 
    mov dl, al 
    mov ah, 02h 
    int 21h 

    main endp
end main