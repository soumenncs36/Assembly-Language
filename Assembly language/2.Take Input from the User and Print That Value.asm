.model small
.stack 100h
.data
msg1 db "Enter a character: $"
msg2 db 13, 10, "You entered: $"
char db ?

.code
main:
    mov ax, @data
    mov ds, ax

    lea dx, msg1
    mov ah, 09h
    int 21h

    mov ah, 01h ; Read character
    int 21h
    mov char, al

    lea dx, msg2
    mov ah, 09h
    int 21h

    mov dl, char
    mov ah, 02h
    int 21h

    mov ah, 4ch
    int 21h
end main
