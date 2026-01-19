include "emu8086.inc"
.stack 100h
.model small

.data

.code
main proc
    
    print "Enter 1st number: "
    
    mov ah,01h
    int 21h       
    sub al, 48
    mov bl,al      
          
    printn "" 
    print "Enter 2nd number: "
    
    mov ah,01h 
    int 21h  
    sub al, 48  
    
    printn ""
    
    add al,bl
            
    mov ah, 0
    mov bl, 10   
    div bl 
    
    mov ch, ah
    mov cl, al
    
    mov dl, cl
    add dl, 48
    
    print "Addition :"   
    mov ah, 02h
    int 21h 
     
    mov dl, ch     
    add dl, 48 
    
    mov ah, 02h
    int 21h
  
    
    main endp
end main
    
 
   