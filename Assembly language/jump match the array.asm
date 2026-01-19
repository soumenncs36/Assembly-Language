include "emu8086.inc"
.stack 100h
.model small
.data
A db 4,3,4,7,9
B db 4,3,4,7,9
.code
main proc
    mov ax,@data
    mov ds,ax
    mov si, offset A 
    mov di, offset B
    mov cx,5 
    
    loopx:
    mov al, [si] 
    mov bl, [di]
    cmp al,bl 
    jne label1
    inc si 
    inc di
    loop loopx  
    
    print " Match the Array"    
    mov ah, 4ch
    int 21h 
    
    label1:
    print "Dissmatch the Array"
    mov ah, 4ch
    int 21h
    main endp
end main