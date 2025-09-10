;write a program that display "Hello World"
.model small
.stack 100h
.data
msg db "Hello world","$"
.code
main proc
    mov ax,@data
    mov Ds,ax 
    mov ah,09h
    mov Dx,offset msg
    Int 21h
    mov ah,04ch
    Int 21h 
main endp
End
