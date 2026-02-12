TITLE LAB 9 TASK 2-C
.MODEL SMALL
.STACK 100H
.DATA
FIRST_NUMBER DB "ENTER FIRST NUMBER : $"                 ;DECALRING VARAIBLE AND ASSIGN STRING
SECOND_NUMBER DB 0DH,0AH,"ENTER SECOND NUMBER : $"       ;DECALRING VARAIBLE AND ASSIGN STRING
REMAINDER DB 0DH,0AH,"REMAINDER : $"                     ;DECALRING VARAIBLE AND ASSIGN STRING 
QUOTIENT DB 0DH,0AH,"QUOTIENT : $"                       ;DECALRING VARAIBLE AND ASSIGN STRING 
RESULT DB 0DH,0AH,"RESULT : $"                           ;DECALRING VARAIBLE AND ASSIGN STRING

.CODE
MAIN PROC
    MOV AX,@DATA                                         ;INITIALIZE DATA SEGMENT
    MOV DS,AX
    
    LEA DX,FIRST_NUMBER                                  ;LOAD ADDRESS TO DX
    MOV AH,9                                             ;FUNCTION 9 USE TO DISPLAY STRING
    INT 21H                                              ;INVOKE INTRUPT
    
    MOV AH,1                                             ;TAKING INPUT WITH FUNCTION 1
    INT 21H                                              ;INVOKE INTRUPT
    MOV BL,AL                                            ;MOVING AL TO BL BCZ OF NEXT INPUT
    
    LEA DX,SECOND_NUMBER                                 ;LOAD ADDRESS TO DX
    MOV AH,9                                             ;FUNCTION 9 USE TO DISPLAY STRING
    INT 21H                                              ;INVOKE INTRUPT
    
    MOV AH,1                                             ;TAKING INPUT WITH FUNCTION 1
    INT 21H                                              ;INVOKE INTRUPT
    
    MOV AH,00H                                           ;AH REGISTOR SHOULD START FROM ZERO TO ADD
    AND AL,0FH                                           ;USING AND GATE IN AL TO CONVERT TO DECIMAL
    XCHG AL,BL                                           ;USING AND GATE IN BLTO CONVERT TO DECIMAL
  
    AAD                                                 ;DIVISION INS
    DIV BL                                                  
                                                        ;USING OR GATE
    OR BX,3030H                                          
    MOV BX,AX
    
    LEA DX,QUOTIENT                                     ;LOAD ADDRESS TO DX
    MOV AH,9                                            ;FUNCTION 9 USE TO DISPLAY STRING
    INT 21H                                             ;INVOKE INTRUPT
    
    MOV AH,2                                            ;FUNCTION 2 USE TO DISPLAY CHARACTOR
    MOV DL,BL                                           ;MOVING BL TO DESTINATION DL REGISTER
    INT 21H
    
    MOV DX,OFFSET REMAINDER                             ;FUNCTION 2 USE TO DISPLAY CHARACTOR
    MOV AH,9                                            ;FUNCTION 9 TO DISPLAY A STRING
    INT 21H                                             ;INVOKE INTRUPT
            
    MOV AH,2                                            ;FUNCTION 2 USE TO DISPLAY CHARACTOR
    MOV DL,BH                                           ;MOVING BL TO DESTINATION DH REGISTER
    INT 21H                                             ;INVOKE INTRUPT

   
    MOV AH,4CH                                          ;TERMINATE THE PROGRAM
    INT 21H                                             ;INVOKE INTRUPT
    
    MAIN ENDP
END MAIN