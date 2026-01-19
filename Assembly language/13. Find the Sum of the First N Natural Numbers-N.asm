.model small
.stack 100h
.data
msg db "Sum = $"
n db 5
sum db 0

.code
main:
    mov ax, @data
    mov ds, ax

    mov cl, n     ; Loop counter
    mov bl, 1     ; Number to add
    mov al, 0     ; Sum

loop_start:
    add al, bl
    inc bl
    dec cl
    jnz loop_start

    mov sum, al

    lea dx, msg
    mov ah, 09h
    int 21h

    mov al, sum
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
