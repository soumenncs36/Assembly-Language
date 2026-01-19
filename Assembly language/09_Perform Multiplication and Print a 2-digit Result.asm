include "emu8086.inc"
.stack 100h
.model small
.data
.code
main proc

    ; --- Input first number ---
    print "Enter first number: "
    mov ah, 01h
    int 21h
    sub al, 30h        ; convert ASCII to number
    mov bl, al         ; store first number

    printn ""          ; newline

    ; --- Input second number ---
    print "Enter second number: "
    mov ah, 01h
    int 21h
    sub al, 30h        ; convert ASCII to number
    mov bh, al         ; store second number

    printn ""          ; newline

    ; --- Multiply ---
    mov al, bl
    mul bh             ; AL * BH = AX

    ; --- Print result ---
    print "Result: "

    mov bl, 10
    xor ah, ah         ; clear AH before division
    div bl             ; AX / 10 ? AL = tens, AH = units

    ; Print tens digit
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

    ; Print units digit
    mov al, ah
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h


main endp
end main
