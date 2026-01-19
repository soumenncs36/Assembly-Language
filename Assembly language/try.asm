include "emu8086.inc"
.stack 100h
.model small
.data
.code

main proc

        print "Enter 1st number: "
        mov ah, 01h 
        int 21h
        sub al, 48
        mov bl, al
        
        printn " "       
        
        print "Enter 2nd number: "
        
        mov ah, 01h 
        int 21h
        sub al, 48
        add bl, al
        
        printn " "
        
        print "Addition:  "
        mov al, bl        
        mov ah, 0 
        mov dl, 10        
        div dl
        
        cmp al, 0        
        je skip_tens        
        add al, 48        
        mov dl, al       
        mov ah, 02h        
        int 21h
        
skip_tens:
        mov al,ah         
        add al, 48        
        mov dl, al        
        mov ah, 02h       
        int 21h
        
        mov ah, 4Ch       
        int 21h
        
main endp
end main