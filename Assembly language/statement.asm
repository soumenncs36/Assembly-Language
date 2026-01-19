include "emu8086.inc"
.stack 100h
.model small
.data
.code
main proc
    
    mov cx, 3      
    mov al, 0      
    mov bl, 2      
    
mul_loop:
    add al, bl     
    loop mul_loop   
 
    mov ah, 0      
    mov bl, 2       
    mov al, 8       
    div bl         
 
    mov bl, al     
    mov al, 6       
    sub al, bl     

    add al, 48      
    mov dl, al
    mov ah, 02h
    int 21h      
main endp
end main
