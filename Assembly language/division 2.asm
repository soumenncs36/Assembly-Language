include "emu8086.inc"
.stack 100h
.model small
.data
.code                         
main proc 
    print "Divisor: "
    mov ah, 01h          
    int 21h
    sub al, 48 
    mov bl, al         
          
    printn " "        

    print "Dividend: "
    mov ah, 01h
    int 21h
    sub al, 48
    mov ah, 0  
    div bl
    
    printn " " 
    
    print "Quotient: "  
    mov dl, al   
    add dl, 48 
          
    mov ah, 02h
    int 21h
     
    printn " " 
    
    print "Remainder: "
    mov dl,ah
    add dl,48 
    mov ah, 02h 
    int 21h
       
main endp
end main
