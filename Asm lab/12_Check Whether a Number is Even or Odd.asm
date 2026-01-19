.model small
.stack 100h
.data
    num db ?
    even_msg db 'Number is Even$'
    odd_msg db 'Number is Odd$'
    prompt db 'Enter a number: $'

.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    mov dx, offset prompt
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov num, al

    mov ah, 02h
    mov dl, 0Dh
    int 21h
    mov dl, 0Ah
    int 21h

    mov al, num
    and al, 1
    jz even

    mov ah, 09h
    mov dx, offset odd_msg
    int 21h
    jmp done

even:
    mov ah, 09h
    mov dx, offset even_msg
    int 21h

done:
    mov ah, 4Ch
    int 21h
main endp
end main
