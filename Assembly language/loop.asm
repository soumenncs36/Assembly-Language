include "emu8086.inc"
.stack 100h
.model small
.data
.code
main proc

  mov cx,9
  mov bl,1
  start:
  mov dl,bl
  add dl,48
  mov ah,02h
  int 21h
  print " "
  
  inc bl
  loop start

    main endp
end main