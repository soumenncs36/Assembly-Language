include "emu8086.inc"
.stack 100h
.model small
.data

array db 1,2,3,4,5

.code

main proc

    mov ax,@data
    mov ds,ax 
    print "Print Array: "   
    mov cx,5    
    mov si, offset array
        
    loopx:  
    mov dl,[si]    
    add dl,48    
    mov ah, 02h    
    int 21h
    
    print " "    
    inc si    
    loop loopx    
    main endp

end main      