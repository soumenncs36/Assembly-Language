.model small
.stack 100h
.data
    num1 db 6       ; First number
    num2 db 7      ; Second number
    msg db 13,10,'Result: $'

.code
main:
    mov ax, @data
    mov ds, ax

    ; Show message
    lea dx, msg
    mov ah, 09h
    int 21h

    ; Load numbers
    mov al, num1
    mov bl, num2
    mul bl            ; AL * BL = AX (result in AX)

    ; Now AX has the result (up to 8-bit × 8-bit = 16-bit)
    ; We assume result < 100 (2-digit)

    ; Convert AX to two ASCII digits
    mov bl, 10
    xor ah, ah        ; Clear AH before division
    div bl            ; AL / 10 ? AL=quotient (tens), AH=remainder (units)

    ; AL has tens, AH has units

    ; Print tens digit
    add al, 30h       ; Convert to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    ; Print units digit
    mov al, ah
    add al, 30h       ; Convert to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    ; Exit
    mov ah, 4ch
    int 21h
end main
