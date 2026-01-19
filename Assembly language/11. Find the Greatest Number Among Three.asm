include "emu8086.inc"
.stack 100h
.model small
.data
A db 4,3,1,7,9
.code
main proc
    mov ax,@data
    mov ds,ax
    mov si, offset A
    mov cx,4
    mov bl, [si]
    
    compare:
    inc si
    mov al, [si]
    cmp al,bl
    jle swap
    mov bl,al
    
    swap:
    dec cl
    jge compare
    mov dl,bl
    add dl,48
    mov ah, 02h
    
    int 21h
    mov ah, 4ch
    int 21h   
    main endp
end main

end 