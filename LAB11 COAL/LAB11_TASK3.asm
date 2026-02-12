.MODEL SMALL
.STACK 100H

.DATA  
;DECLARING VARIABLES AND ASSIGN STRINGS
INPUT1 DB "ENTER PASSWORD : $"                
INPUT2 DB 0AH,0DH,"CONFIRM PASSWORD : $"     
SUCCESFUL DB 0AH,0DH,"CONGRATULATION! $"  
FAILED DB 0AH,0DH,"ALAS! YOU FAIL TO ENTER CORRECT PASSWORD! $" 
PASSWORD DB 50 DUP("$")                     
PASSWORD_LEN DB 0H                           
CMP_PASSWORD DB 50 DUP("$")                  
CMP_PASS_LEN DB 0H                           

.CODE
MAIN PROC
    
                    
    MOV AX,@DATA                         ; INITIALIZE DATA SEGMENT
    MOV DS,AX      
    MOV ES,AX                            ; SET ES REGISTER 
    
    CLD                                  ; CLEAR DIRECTION FLAG FOR FORWARD MOVEMENT
    
    ; PROMPT FOR ENTERING PASSWORD
    MOV AH,9                             ;  FUNCTION TO DISPLAY STRING
    MOV DX,OFFSET INPUT1                 ; LOAD ADDRESS OF INPUT1 MESSAGE
    INT 21H                              ; INVOKE INTERRUPT
    
    ; SET UP PASSWORD INPUT
    MOV CX,2                             ; NUMBER OF ATTEMPTS (FIRST INPUT + CONFIRMATION)
    LEA SI,PASSWORD                      ; LOAD PASSWORD BUFFER INTO SI
    LEA DI,PASSWORD_LEN                  ; LOAD PASSWORD LENGTH VARIABLE INTO DI
    
   
    INPUT:
    MOV AH,7                             ; SET FUNCTION TO GET CHARACTER WITHOUT ECHO
    INT 21H                              ; INVOKE INTERRUPT
    CMP AL,13                            ; CHECK IF ENTER KEY (CARRIAGE RETURN) WAS PRESSED
    JE NEXT1                             ; IF ENTER PRESSED, GO TO NEXT STEP
    MOV [SI],AL                          ; STORE THE CHARACTER IN PASSWORD BUFFER
    INC SI                               ; MOVE TO NEXT BUFFER LOCATION
    ADD [DI],1                           ; INCREMENT PASSWORD LENGTH
    
   
    MOV AH,2                             ; SET FUNCTION TO DISPLAY CHARACTER
    MOV DL,"*"                           ; CHARACTER TO DISPLAY
    INT 21H                              ; INVOKE INTERRUPT
    JMP INPUT                            ; REPEAT INPUT LOOP UNTIL ENTER IS PRESSED
    
   
    NEXT1:
    DEC CX                               ; DECREMENT ATTEMPT COUNTER
    JZ NEXT2                             ; IF COUNTER REACHED ZERO, MOVE TO PASSWORD COMPARISON
    
    MOV AH,9                             ; SET FUNCTION 9 TO DISPLAY STRING
    LEA DX,INPUT2                        ; LOAD ADDRESS OF INPUT2 MESSAGE
    INT 21H                              ; INVOKE INTERRUPT
    
 
    LEA SI,CMP_PASSWORD                  ; LOAD CONFIRMATION PASSWORD BUFFER INTO SI
    LEA DI,CMP_PASS_LEN                  ; LOAD CONFIRMATION PASSWORD LENGTH INTO DI
    JMP INPUT                            ; START INPUT LOOP AGAIN
    
    ; COMPARE PASSWORDS
    NEXT2:
    CALL COMPARE                         ; CALL COMPARE PROCEDURE
    
    
    MOV AH,4CH                           ; TERMINATE PROGRAM
    INT 21H                              ; INVOKE INTERRUPT
    MAIN ENDP


COMPARE PROC
   
    MOV AL,PASSWORD_LEN                  ; LOAD LENGTH OF FIRST PASSWORD
    CMP AL,CMP_PASS_LEN                  ; COMPARE WITH LENGTH OF CONFIRMATION PASSWORD
    JNZ FALSE                            ; IF LENGTHS DIFFER, PASSWORDS DO NOT MATCH
    
    
    MOV CL,PASSWORD_LEN                  ; LOAD LENGTH OF PASSWORD INTO CL (LOOP COUNTER)
    MOV SI,OFFSET PASSWORD               ; LOAD ADDRESS OF FIRST PASSWORD INTO SI
    MOV DI,OFFSET CMP_PASSWORD           ; LOAD ADDRESS OF CONFIRMATION PASSWORD INTO DI
    REPE CMPSB                           ; REPEAT BYTE-BY-BYTE COMPARISON
    JNZ FALSE                            ; IF ANY CHARACTER DIFFERS, PASSWORDS DO NOT MATCH
    JMP TRUE                             ; IF PASSWORDS MATCH, JUMP TO SUCCESS
                                    
    ; PASSWORDS DO NOT MATCH
    FALSE:
    MOV AH,9                            ; SET FUNCTION TO DISPLAY STRING
    MOV DX,OFFSET FAILED                ; LOAD ADDRESS OF FAILURE MESSAGE
    INT 21H                             ; INVOKE INTERRUPT
    JMP EXIT                            ; EXIT THE PROCEDURE
    
    ; PASSWORDS MATCH
    TRUE:
    MOV AH,9                            ; SET FUNCTION TO DISPLAY STRING
    MOV DX,OFFSET SUCCESFUL             ; LOAD ADDRESS OF SUCCESS MESSAGE
    INT 21H                             ; INVOKE INTERRUPT
    
    ; EXIT PROCEDURE
    EXIT:
    RET                                 ; RETURN TO CALLER
    
COMPARE ENDP
END MAIN
