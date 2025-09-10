;Write a program that dusplay your name, rollno and class 
.model small
.stack 100h
.data
msg db "Abdur Rafay",10,13,"$"
rno db "62",10,13,"$"
class db "BSCS,B",10,13,"$"
.code
main proc
    mov ax,@data
    mov Ds,ax
    mov ah,09h
    mov Dx,offset msg
    Int 21h
    mov ah,09h
    mov Dx,offset rno
    Int 21h
    mov ah,09h
    mov Dx,offset class
    Int 21h
    mov ah,04ch
    Int 21h
main endp
End    