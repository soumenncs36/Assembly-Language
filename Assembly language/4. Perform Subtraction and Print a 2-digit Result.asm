.model small
.stack 100h
.data
    num1 db 73      ; First number
    num2 db 28      ; Second number
    msg db 'Result: $'
.code
main:
    mov ax, @data
    mov ds, ax

    ; Show "Result: "
    lea dx, msg
    mov ah, 09h
    int 21h

    ; Subtract numbers
    mov al, num1
    sub al, num2    ; AL = num1 - num2

    ; Convert to decimal digits
    mov ah, 0
    mov bl, 10
    div bl          ; AL = tens, AH = units

    ; Show tens digit
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    ; Show units digit
    mov al, ah
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    ; End program
    mov ah, 4ch
    int 21h
end main
