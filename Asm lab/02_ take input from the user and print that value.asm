    
include "emu8086.inc"
.stack 100h
.model small
.code

main proc
    print "Enter a Character : "
    
    mov ah, 01h
    int 21h
         
    printn "" 
    print "You Entered :" 
    
    mov dl,al  
    
    mov ah, 02h
    int 21h
    
main endp   
end main
