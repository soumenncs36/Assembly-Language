include "emu8086.inc"

.model small
.stack 100h
.data
    prompt db 'Celsius: $'
    result db 0dh, 0ah, 'Fahrenheit: $'
    celsius dw ?
    fahrenheit dw ?
    newline db 0dh, 0ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    mov dx, offset prompt
    int 21h

    xor ax, ax
    xor bx, bx
    mov cx, 10
    
read_loop:
    mov ah, 01h
    int 21h
    cmp al, 0dh    
    je read_done
    sub al, 30h   
    mov ah, 0
    xchg ax, bx   
    mul cx         
    add bx, ax    
    jmp read_loop

read_done:
    mov celsius, bx

  
    mov ax, celsius
    mov bx, 9
    mul bx        
    mov bx, 5
    div bx        
    add ax, 32    
    mov fahrenheit, ax

    mov ah, 09h
    mov dx, offset result
    int 21h

    mov ax, fahrenheit
    xor cx, cx
    mov bx, 10
    
divide_loop:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne divide_loop
    
print_loop:
    pop dx
    add dl, 30h    
    mov ah, 02h
    int 21h
    loop print_loop

   
    mov ah, 09h
    mov dx, offset newline
    int 21h

    mov ah, 4ch
    int 21h
main endp
end main