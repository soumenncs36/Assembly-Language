include "emu8086.inc"
.stack 100h
.model small
.data
S db "Hello"
.code
main proc
    mov ax, @data
    mov ds, ax
    mov si, offset S
    mov cx, 5
    
    loop1:
    mov bx, [si]
    push bx
    inc si
    loop loop1
    mov cx,5
    
    loop2:
    pop dx
    mov ah, 02h
    int 21h
    loop loop2
    
    mov ah, 4ch
    int 21h
    main endp
end main