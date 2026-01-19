include "emu8086.inc"
.stack 100h
.model small
.data
.code
main proc
  mov cx,3
  mov bl,0
  
  start:  
  mov dl,bl
  add dl,48 
  
  mov ah,02h
  int 21h
  print "+2=" 
  add bl,2
  
  mov dl,bl
  add dl,48 
  
  mov ah,02h
  int 21h
  printn " "
  
  loop start

main endp
end main