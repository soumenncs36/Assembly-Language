.model small
.stack 100h
.data
arr db 1,2,3,4,5,6,7,8,9,10
msg db "Sum = $"
sum dw 0

.code
main:
    mov ax, @data
    mov ds, ax

    lea si, arr
    mov cx, 10
    xor ax, ax       ; AX = 0 (sum)

add_loop:
    mov bl, [si]
    add al, bl
    inc si
    loop add_loop

    ; store sum in variable
    mov sum, ax

    ; print message
    lea dx, msg
    mov ah, 09h
    int 21h

    ; convert and print result
    mov ax, sum
    aam
    add ax, 3030h
    mov dl, ah
    mov ah, 02h
    int 21h
    mov dl, al
    mov ah, 02h
    int 21h

    mov ah, 4ch
    int 21h
end main
