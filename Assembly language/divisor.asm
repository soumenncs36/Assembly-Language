include "emu8086.inc"
.stack 100h
.model small
.data
.code                         
main proc 
    print "1st number:"
    mov ah, 01h          
    int 21h
    sub al, 48 
    mov bl, al         
          
    printn " "        

    print "2nd number "
    mov ah, 01h
    int 21h
    sub al, 48
    mov cl, al          
        
    printn " "   
    
    mov al, bl
    mov ah, 0
    div cl
    
    
    print "quotient = " 
    add al, 48 
    mov dl, al
              
    mov ah, 02h
    int 21h 
    
main endp
end main
