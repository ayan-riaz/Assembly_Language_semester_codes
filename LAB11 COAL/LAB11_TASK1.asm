.MODEL SMALL
.STACK 100H

.DATA
    ;DECLARING VARIABLE
    INPUT DB "ENTER STRING : $"      
    OUTPUT DB 13D,10D,"OUTPUT : $"
    BUFFER_INPUT DB 16, DUP {"$")

.CODE                

MAIN:
    
    MOV AX,@DATA                         ;INITIALIZE DATA SEGMENT 
    MOV DS,AX
                                         
    MOV AH,9                             ;FUNCTION 9 USE TO DISPLAY STRING
    LEA DX,INPUT                         ;LOAD ADDRESS IN DX
    INT 21H                              ;INVOKE INRTRUPT
    
    MOV AH,0AH                           ;0AH USE TO TAKE BUFFER INPUT 
    MOV DX,OFFSET BUFFER_INPUT           ;LOAD ADDRESS IN DX
    INT 21H                              ;INVOKE INRTRUPT
    
    
    LEA DX,OUTPUT                        ;LOAD ADDRESS IN DX
    MOV AH,9                             ;FUNCTION 9 USE TO DISPLAY STRING
    INT 21H                              ;INVOKE INRTRUPT
              
    LEA SI,BUFFER_INPUT + 2              ;LOADING BUFFER INPUT IN SI AND ACTUAL STRING START FROM 2 BYTE SO WE CAN ADD 2  TO SKIP FIRST 2 BYTE
    MOV CL,[BUFFER_INPUT]                ;MOVING INPUT INDEX TO CL REG
    
    MOV AH,2                             ;FUNCTION 2 USE TO DISPLAY CHARACTER
    MOV CL,11                             ;ITERATION CONTINUE TO 4
    
    DSPLY:                               ;LABEL
    MOV DL,[SI]                          ;LOADING SI IN DL 
    INT 21H                              ;INVOKE INTRUPT
    INC SI                               ;INCREASING SI 
    DEC CL                               ;DECREASING CL
    JNZ DSPLY                            ;JUMP TO DISPLAY AGAIN
               
    MOV AH,4CH                           ;TERMINATING PROGRAM
    INT 21H                              ;INVOKE INTRUPT
END MAIN