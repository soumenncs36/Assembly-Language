.model small
.stack 100h
.data
msg db "Hello, Assembly!", 13, 10, '$'

.code
main:
    mov ax, @data
    mov ds, ax

    lea dx, msg
    mov ah, 09h
    int 21h

    mov ah, 4ch
    int 21h
end main
