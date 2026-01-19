include "emu8086.inc"
.stack 100h
.model small
.data
    str db "madam"
    A db "Palindrome",13,10,'$'
    B db "Not Palindrome",13,10,'$'
.code
main proc
    mov ax, @data
    mov ds, ax

    mov al, str[0]
    cmp al, str[4]
    jne not_palindrome

    mov al, str[1]
    cmp al, str[3]
    jne not_palindrome

    lea dx,A
    mov ah, 09h
    int 21h
    jmp exit

not_palindrome:
    lea dx, B
    mov ah, 09h
    int 21h

exit:
    mov ah, 4ch
    int 21h
main endp
end main