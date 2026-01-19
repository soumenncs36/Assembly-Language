.model small
.stack 100h
.data
    num db 5          
    result dw 1       
    msg db 'Factorial = $'
.code
main:
    mov ax, @data
    mov ds, ax

    mov cl, num       
    mov ax, 1         

factorial_loop:
    cmp cl, 1
    jl done           
    mul cl           
    dec cl           
    jmp factorial_loop

done:
   
    lea dx, msg
    mov ah, 09h
    int 21h

    
    call print_number

    mov ah, 4ch
    int 21h


print_number proc
    mov cx, 0          
    mov bx, 10

next_digit:
    xor dx, dx
    div bx             
    push dx            
    inc cx
    cmp ax, 0
    jne next_digit

print_loop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print_loop
    ret
print_number endp

end mainmain
