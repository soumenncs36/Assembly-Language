include "emu8086.inc"
.stack 100h
.model small
.data

array db 5 dup (?)

.code 

main proc
    mov ax,@data    
    mov ds,ax    
    print "Enter Array[5]:" 
    mov cx,5  
    mov si,offset array
    
    loopx:    
    mov ah,01h 
    int 21h 
    sub al,48 
    mov [si],al    
    print " "   
    inc si
    
    loop loopx    
    print " "    
    printn " "    
    print "Print Array: "
    
    mov cx,5   
    mov si,offset array
    
    loopy:   
    mov dl, [si]  
    add dl,48    
    mov ah, 02h
    int 21h
    print " "
    inc si
       
    loop loopy    
    main endp

end main