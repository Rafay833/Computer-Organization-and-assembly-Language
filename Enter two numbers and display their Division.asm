; write a program that gets two numbers from user and display their division.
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
msg3 db "Their Division is: ","$"                          
msg4 db "Remainder: ","$"
error_msg db "Error: Division by zero is not allowed.", "$"
num1 db ?
num2 db ?
quotient_char db ?
remainder_char db ?
.code
main proc
    mov ax,@data
    mov ds,ax
    call Division
    mov ah,4Ch
    int 21h
main endp
Division proc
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
    mov al,num2
    cmp al,0
    je error_exit
    mov al,num1
    mov ah,0
    mov bl,num2
    div bl
    mov quotient_char,al
    mov remainder_char,ah
    add quotient_char,48
    add remainder_char,48
    cout msg3
    mov dl,quotient_char
    mov ah,02h
    int 21h
    call newline
    cout msg4
    mov dl,remainder_char
    mov ah,02h
    int 21h
    call newline
    jmp end_proc
error_exit:
    cout error_msg
end_proc:
    ret
Division endp
newline proc
    mov dl,13
    mov ah,02h
    int 21h
    mov dl,10
    mov ah,02h
    int 21h
    ret
newline endp
end main