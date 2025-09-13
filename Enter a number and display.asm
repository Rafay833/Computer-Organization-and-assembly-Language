;Write a program that gets a number from the user and display. 
cout macro str
    mov ah,09h
    lea dx,str
    int 21h
endm
.model small
.stack 100h
.data
msg1 db "Enter a number : ","$"
msg2 db "You entered : ","$"
.code
main proc
    mov ax,@data
    mov Ds,ax
    call getanddisplay
    mov ah,04ch
    int 21h
main endp
getanddisplay proc
    cout msg1
    mov ah,01h
    int 21h
    mov bl,al 
    call newline
    cout msg2
    mov dl,bl   
    mov ah,02h  
    int 21h      
    ret
getanddisplay endp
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