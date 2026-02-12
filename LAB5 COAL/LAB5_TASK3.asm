TITLE LAB 5 TASK 3
.MODEL SMALL
.STACK 100H

.CODE
MAIN PROC
    
    ;SET CURSOR 
    MOV AX, 0600H
    MOV BH, 07
    MOV CX, 0000H
    MOV DX, 184FH
    INT 10H
    
    ;FIRST HORIZONTAL LINE
    
    MOV AH,2        ; SET CURSOR POSTION
    MOV BH,00      ; PAGE 00
    MOV DL,35     ;SET COLUMN
    MOV DH,10     ; SET ROW
    INT 10H       ;INVOKE INTRUPT
    
    
    MOV CX,10     ;SET LOOP TO 0-10
    MOV AH,2      ;FUNCTION 2 TO DISPLAY CHARACTOR 
    MOV DL,"*"    ;SHIFTED * IN DL REGISTOR
    LOOP1:
    INT 21H       ;DISPLAY
    DEC CX        ;DECREASING CX 
    JNZ LOOP1     ;JUMP TO LOOP1
     
   ; FIRST VERTICAL LINE
    MOV AH, 2          ; SET CURSOR POSTION
    MOV BH, 00         ; PAGE 00
    MOV DL, 35         ;SET COLUMN
    MOV DH, 11         ; SET ROW
    INT 10H            ;INVOKE INTRUPT

    MOV CX, 1         ;SET LOOP TO 1
    MOV AH, 0EH       ; TO DISPLAY CHARACTOR
    MOV DH, '*'        ; LOAD AL WITH CHARACTOR

    LOOP2:
    INT 10H         ;PRINTING CHARACTOR
    
    LOOP LOOP2      ; REEATING UNTIL CX=0


    ;SECOND HORIZONTAL LINE
    MOV AH,2             ; SET CURSOR POSTION
    MOV BH,00            ; PAGE 00
    MOV DL,35            ;SET COLUMN
    MOV DH,12            ; SET ROW
    INT 10H              ;INVOKE INTRUPT
    
    MOV CX,10 
    MOV AH,2
    MOV DL,"*"
    LOOP3:
    INT 21H
    DEC CX
    JNZ LOOP3 
    ;SECOND VERTICAL LINE
    MOV AH, 2           ; SET CURSOR POSTION
    MOV BH, 00          ; PAGE 00
    MOV DL, 44          ;SET COLUMN
    MOV DH, 13           ; SET ROW
    INT 10H            ;INVOKE INTRUPT

    MOV CX, 1          ;SET LOOP TO 1
    MOV AH, 0EH       
    MOV DH, '*'        ;LOAD CHARACTOR IN DL

    LOOP5:
    INT 10H         ; PRINT CHARACTOR
    
    LOOP LOOP5      ; REPEAT UNTIL CX = 0
    ;THIRD HORIZONTAL LINE
    MOV AH,2            ; SET CURSOR POSTION
    MOV BH,00           ; PAGE 00
    MOV DL,35           ;SET COLUMN
    MOV DH,14            ; SET ROW
    INT 10H             ;INVOKE INTRUPT
    
    MOV CX,10          ;SET LOOP TO 0-10
    MOV AH,2           ;DISPLAY
    MOV DL,"*"        ;LOAD CHARACTOR IN DL
    LOOP4:
    INT 21H           ;DISPLAY
    DEC CX            ;DECREASING CX 
    JNZ LOOP4         ;JUMP TO LOOP4

    MAIN ENDP
END MAIN
