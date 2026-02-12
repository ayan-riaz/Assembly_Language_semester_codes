title lab 7 task 5
.MODEL SMALL
.STACK 100H
.DATA
MSG DB "ENTER A NUMBER FROM 0 - 9 :$"
.CODE

MAIN PROC
    MOV AX,@DATA                   ;INITIALIAZE DATA SEGMENT
    MOV DS,AX
    
    MOV DX,OFFSET MSG              ;MOVING MSG IN DX REGISTOR TO DISPLAY
    MOV AH,9                       ;FUNCTION 9 USE TO DISPLAY VARIABLE
    INT 21H                        ;INVOKE INTRUPT
    
    
    MOV AH,1                       ;FUNCTION 1 USE TO GET INPUT OF ONE KEY
    INT 21H                        ;INVOKE INTRUPT
                                  
    AND AL,0FH                     ;MASKING TO CONVERT ASCII  CHARACTOR TO NUMBER
    MOV BL,AL                      ;STORE THE NUMERIC VALUE IN DL
    MUL BL                         ;MULTIPLYING NUMBER BY IT SELF IN DL REG
   
    MAIN ENDP
END MAIN