; write a program that inputas two numbers from user and display their sudtraction.
cout macro str
    mov ah,09h
    lea dx,str
    int 21h
endm
.model small
.stack 100h
.data
msg1 db "Enter a  number: ","$"
msg2 db "Enter another  number: ","$"
msg3 db "Their Subtraction is : ","$"
.code
main proc
    mov ax,@data
    mov Ds,ax
    call subtraction
    mov ah,04ch
    int 21h
main endp
Subtraction proc
    cout msg1
    mov ah,01h
    int 21h
    mov bl,al
    call newline
    cout msg2
    mov ah,01h
    int 21h 
    sub bl,al    
    add bl,48 
    call newline
    cout msg3
    mov dl,bl
    mov ah,02h
    int 21h
    ret
Subtraction endp
newline proc
    mov dl,10
    mov ah,02h
    int 21h
    mov dl,13
    mov ah,02h
    int 21h  
    ret
newline endp
End 
