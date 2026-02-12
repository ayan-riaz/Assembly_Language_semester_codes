.model small
.stack 100h
.data
msg1 db "12345$"
msg2 db "234$"
msg3 db "3$"
msg4 db "432$"
msg5 db "54321$"

.code
main proc  
    ;initializing data segment
    mov ax,@data
    mov ds,ax
    ;clearing screen
    mov ax,0600h
    mov bh,07
    mov cx,0000
    mov dx,184fh
    int 10h
    ;setting cursor for msg 1
    mov ah,02
    mov bh,00
    mov dl,35
    mov dh,10
    int 10h
    ;display msg 1
    mov ah,9
    mov dx,offset msg1
    int 21h  
    ;setting cursor for msg2
    mov ah,02
    mov bh,00
    mov dl,36
    mov dh,11
    int 10h
    ;display msg 2
    mov ah,9
    mov dx,offset msg2
    int 21h 
    ;setting cursor for msg3
    mov ah,02
    mov bh,00
    mov dl,37
    mov dh,12
    int 10h
    ;display msg 3
    mov ah,9
    mov dx,offset msg3
    int 21h      
    ;setting cursor for msg4
    mov ah,02
    mov bh,00
    mov dl,36
    mov dh,13
    int 10h
    ;display msg 4
    mov ah,9
    mov dx,offset msg4
    int 21h       
    ;setting cursor for msg5
    mov ah,02
    mov bh,00
    mov dl,35
    mov dh,14
    int 10h
    ;display msg 5
    mov ah,9
    mov dx,offset msg5
    int 21h