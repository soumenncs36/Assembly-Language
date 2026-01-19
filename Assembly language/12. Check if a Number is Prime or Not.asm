.model small
.stack 100h
.data
msg1 db "Prime",13,10,'$'
msg2 db "Not Prime",13,10,'$'
num db 11 ; Number to check
divisor db 2

.code
main:
    mov ax, @data
    mov ds, ax

    mov al, num
    mov bl, 2       ; Start from 2
    dec al          ; AL = num - 1
    mov cl, al      ; Count from 2 to num-1

    mov al, num
    mov si, 0       ; Flag = 0

check:
    mov ah, 0
    mov dl, bl
    div bl          ; AL / BL, remainder in AH

    cmp ah, 0
    je notprime

    inc bl
    loop check

prime:
    lea dx, msg1
    mov ah, 09h
    int 21h
    jmp exit

notprime:
    lea dx, msg2
    mov ah, 09h
    int 21h

exit:
    mov ah, 4ch
    int 21h
end main
