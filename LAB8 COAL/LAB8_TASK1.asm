TITLE LAB8 TASK1 
.MODEL SMALL
.STACK 265
.DATA

NUMBERS DB 68H, 87H, 96H, 45H, 75H      ;DECLARING ARRAY NAMED NUMBERS
.CODE
MAIN PROC
    MOV AX,@DATA                       ;INITIALIZING DATA SEGMENT
    MOV DS,AX
    
    MOV CX,4                           ;ITERATION  WILL COMPLETE 4 TIMES 
    MOV BX,OFFSET NUMBERS              ;MOVING NUMBERS TO BX REGISTOR
    MOV AL,[BX]                        ;STORING BX TO AL 
    
    LBACK:                             ;LABEL
    CMP AL,[BX+1]                      ;COMPARING AL TO NEXT VALUE IN BX
    JC SWAP                            ;JUMP TO SWAP
    
    SBACK:                             ;LABEL
    INC BX                             ;INCREASING BX REGISTOR 
    LOOP LBACK                         ;LOOP END 
    JMP EXIT                           ;JUMP TO EXIT AFTER COMPLETION
    
    SWAP:                              ;LABEL
    MOV AL,[BX+1]                      ;MOVE HIGHEST VALUE AFTER CMP
    JMP SBACK                          ;JUMP TO SBACK LABEL BLOCK
    
    EXIT: 
    MOV AH,2                       
    MOV DL,AL
    INT 21H                            
    MOV AH,4CH                         ;TERMINATING PROGRAM
    INT 21H                            ;INVOKE INTRUPT
    
    MAIN ENDP                          ;END MAIN 
END MAIN