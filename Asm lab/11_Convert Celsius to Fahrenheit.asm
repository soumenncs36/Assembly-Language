.model small
.stack 100h
.data
msg1 db "Leap Year",13,10,'$'
msg2 db "Not a Leap Year",13,10,'$'
year db 25  ; Example year (you can change it)

.code
main:
    mov ax, @data
    mov ds, ax

    mov al, year
    mov ah, 0
    mov bl, 4
    div bl      ; AL / 4 ? remainder in AH

    cmp ah, 0
    je leap

not_leap:
    lea dx, msg2
    mov ah, 09h
    int 21h
    jmp exit

leap:
    lea dx, msg1
    mov ah, 09h
    int 21h

exit:
    mov ah, 4ch
    int 21h
end main
