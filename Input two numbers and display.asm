;write a program that input a number from user and display it.
cout macro str
    mov ah,09h   
    lea dx,str
    int 21h
endm

.model small
.stack 100h
.data
   msg1 db "Enter a Number :","$" 
   msg2 db "Enter a Number :","$" 
   msg3 db "You Entered :","$" 
   msg4 db "You Entered :","$"
.code
main proc
    mov ax,@data
    mov ds,ax
    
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
    mov ah,01h
    int 21h
    mov cl,al
    
    call newline
    cout msg3
    mov dl,bl
    mov ah,02h
    int 21h
    
    call newline 
    cout msg4
    mov dl,cl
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
     
    mov dl,10
    mov ah,02h
    int 21h 
    
    mov dl,13
    mov ah,02h
    int 21h
    
    ret
newline endp
End