title lab4 task1 
.model small
.stack 100h
.data
;declaring variable
INTRO DB "Ayan is a student of Computer Science and Informaion Technology department $"
.code

;Main program start from here

MAIN PROC
    ;clearing the screen
    MOV Ax,0600H
    MOV BH,07
    MOV Cx,0000
    MOV Dx,184FH
    INT 10H
    ;setting cursor to fifth row 
    MOV AH,02     ;set cursor option
    MOV BH,00     ;page 0
    MOV DL,02     ;setting column to 02
    MOV DH,05     ;setting row to 05
    INT 10H
   
   ;displaying Intro(msg) 
    MOV AX,@DATA
    MOV DS,AX
    MOV DX,OFFSET INTRO
    MOV AH,9
    INT 21H 
           
MAIN ENDP    
END MAIN