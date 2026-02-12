.MODEL SMALL
.STACK 100h
.DATA
    ;DECALRING AND ASSIGN VALUES IN VARIABLE 
    MSG1 db "Enter your First name:$"    
    FNAME db 12 dup('$')                   
    MSG2 db "Your first name is: $"       

.CODE
MAIN:
    MOV AX, @DATA                          ; INITIALIZING DATA SEGMENT
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1                         
    INT 21H                                

    LEA SI, FNAME
    ;TAKING INPUT CHARACTOR BY CHARACTOR
    INPUT:
    MOV AH,1
    INT 21H
    
    CMP AL,13          ;COMPARING IF ENTER PRESSED
    JE PRINT           ;JUMP TO PRINT LABEL IF ENTER PRESS
    
    MOV [SI],AL
    INC SI
    
    JMP INPUT
    
    PRINT:
    MOV AH,2
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H
    
    MOV AH,9
    MOV DX,OFFSET MSG2
    INT 21H
    ;DISPLAYING FNAME 
    MOV AH,9
    MOV DX,OFFSET FNAME
    INT 21H
    ;EXIT PROGRAM
    
    MOV AH,4CH
    INT 21H

END MAIN