TITLE LAB 9 TASK 2-A
.MODEL SMALL
.STACK 100H
.DATA
FIRST_NUMBER DB "ENTER FIRST NUMBER : $"                 ;DECALRING VARAIBLE AND ASSIGN STRING
SECOND_NUMBER DB 0DH,0AH,"ENTER SECOND NUMBER : $"       ;DECALRING VARAIBLE AND ASSIGN STRING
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
    ADD AL,BL                                            ;ADDING FIRST INPUT AND SECOND
    AAA                                                  ;ADJUST RESULT TO VALID BCD
    OR AX,3030H                                          ;USING OR GATE
    MOV BX,AX                                            ;MOVING AX TO BX REGISTER TO DISPLAY
    
    LEA DX,RESULT                                        ;LOAD ADDRESS TO DX
    MOV AH,9                                             ;FUNCTION 9 USE TO DISPLAY STRING
    INT 21H                                              ;INVOKE INTRUPT
    
    MOV AH,2                                             ;FUNCTION 2 USE TO DISPLAY CHARACTOR
    MOV DL,BL                                            ;MOVING BL TO DESTINATION DL REGISTER
    INT 21H                                              ;INVOKE INTRUPT
    
    MOV AH,4CH                                           ;TERMINATE THE PROGRAM
    INT 21H                                              ;INVOKE INTRUPT
    
    MAIN ENDP
END MAIN