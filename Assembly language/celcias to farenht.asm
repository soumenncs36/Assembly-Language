include "emu8086.inc"
.model small
.stack 100h
.data
    celsius    db 0
    fahrenheit db ?
.code
main proc
    mov ax,@data
    mov ds,ax

    mov al,celsius
    mov bl,9
    mul bl

    mov bl,5
    div bl

    add al,32
    mov fahrenheit,al

    mov ah,02h
    mov bl,10
    mov al,fahrenheit
    mov ah,0
    div bl

    add al,48
    mov dl,al
    mov ah,02h
    int 21h

    mov al,ah
    add al,48
    mov dl,al 
    
    mov ah,02h
    int 21h 
    
main endp
end main
