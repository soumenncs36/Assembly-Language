.model small
.stack 100h
.data
    fahrenheit db 86
    msg db "Celsius = $"

.code
main:
    mov ax, @data
    mov ds, ax

    ; Show message
    lea dx, msg
    mov ah, 09h
    int 21h

    ; Load Fahrenheit
    mov al, fahrenheit
    cbw                  ; sign extend AL to AX
    sub ax, 32           ; AX = F - 32
    mov bx, 5
    imul bx              ; AX = (F - 32) * 5

    ; Divide AX by 9
    cwd
    mov bx, 9
    idiv bx              ; AX = AX / 9 => result in AX

    ; Convert result to ASCII and show
    mov bx, 10
    xor dx, dx
    div bx               ; AX / 10

    add al, '0'          ; tens digit
    mov dl, al
    mov ah, 02h
    int 21h

    mov al, ah           ; units digit
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    ; Exit
    mov ah, 4ch
    int 21h
end main