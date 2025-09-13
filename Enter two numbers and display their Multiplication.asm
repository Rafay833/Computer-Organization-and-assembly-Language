; write a program that gets two numbers from user and display their multiplication.
cout macro str
    mov ah,09h
    lea dx,str
    int 21h
endm
.model small
.stack 100h
.data
msg1 db "Enter a number: ","$"
msg2 db "Enter another number: ","$"
msg3 db "Multiplication is: ","$"
num1 db ?
num2 db ?
result db ?
.code
main proc
    mov ax,@data
    mov ds,ax
    call Multiplication
    mov ah,4Ch
    int 21h
main endp
Multiplication proc
    cout msg1
    mov ah,01h
    int 21h
    sub al,48
    mov num1,al
    call newline
    cout msg2
    mov ah,01h
    int 21h
    sub al,48
    mov num2,al
    call newline
    mov al,num1
    mov bl,num2
    mul bl
    mov ah,0
    mov bx,ax
    add bl,48
    mov result,bl
    cout msg3
    mov dl,result
    mov ah,02h
    int 21h
    call newline
    ret
Multiplication endp
newline proc
    mov dl,13
    mov ah,02h
    int 21h
    mov dl,10
    mov ah,02h
    int 21h
    ret
newline endp
