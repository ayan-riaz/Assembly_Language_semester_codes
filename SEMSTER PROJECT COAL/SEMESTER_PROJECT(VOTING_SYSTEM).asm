.MODEL SMALL
.STACK 100H
.DATA           
;DECALRING VARIABLE AND ASSIGN STRINGS
WELCOME_MSG DB "WELCOME TO VOTING SYSTEM",10,13,"$" 
UNDERLINE DB "------------------------",10,13,"$"
CANDIDATES DB 10,13," NAME OF CANDIDATES",10,13," KABEER",10,13," AYAN",10,13," TAHA",10,13,"$" 
MSG_VOTE_PROMPT DB 10,13," ENTER ",10,13," 1 FOR KABEER",10,13," 2 FOR AYAN",10,13," 3 FOR TAHA","$" 
MSG_VOTE DB 10,13," ENTER YOUR VOTE $"       
INVALID_VOTE DB 10,13," INVALID VOTE!$"
THANK_MSG DB 10,13," THANK YOU FOR VOTING!$"
RESULT DB " VOTING RESULT",10,13,"$"       
MSG DB "DO YOU WANT TO CONTINUE VOTING (Y/N)$" 
MSG_KABEER DB " KABEER $" 
MSG_AYAN DB "AYAN $" 
MSG_TAHA DB "TAHA $"
;DECALARING VARAIABLE 
KABEER_COUNT DW 0 
AYAN_COUNT DW 0
TAHA_COUNT DW 0

NEWLINE DB 10,13," $"

.CODE
MACRO SET_CURSOR CURSOR,PAGE,COLUMN,ROW   ;CURSOR MACRO
    MOV AH,CURSOR                         ;SET CURSOR
    MOV BH,PAGE                           ;PAGE
    MOV DL,COLUMN                         ;COLUMN
    MOV DH,ROW                            ;ROW
    INT 10H                               ;INVOKE BIOS 
ENDM     


MACRO DISPLAY_MSG MSG1                       ;DISPLAY STRING MACRO
    LEA DX,MSG1                           ;MOVING OFFSET MSG1 IN DX
    MOV AH,9                              ;FUNCYION 9 USE TO DISPLAY STRING
    INT 21H                               ;INVOKE DOS INTRUPT
ENDM
          
          
MACRO INPUT FUNC1                        ;INPUT MACRO 
                
    MOV AH,FUNC1                         ;FUNCTION 1 TO TAKE INPUT
    INT 21H                              ;INVOKE DOS INTRUPT
ENDM

DISPLAY_NUMBER PROC
    ; Convert number in AX to decimal and print
    PUSH AX                ; Save AX register
    PUSH BX                ; Save BX register
    PUSH CX                ; Save CX register
    MOV CX, 0              ; Initialize digit counter

CONVERTDECIMAL:
    XOR DX, DX             ; Clear DX for division
    MOV BX, 10             ; Set divisor to 10
    DIV BX                 ; Divide AX by 10
    PUSH DX                ; Push remainder (current digit)
    INC CX                 ; Increment digit count
    TEST AX, AX            ; Check if AX is zero
    JNZ CONVERTDECIMAL   ; If not, repeat conversion

PRINTDIGIT:
    POP DX                 ; Retrieve digit from stack
    ADD DL, '0'            ; Convert to ASCII character
    MOV AH, 02H            ; DOS print character function
    INT 21H
    LOOP PRINTDIGIT       ; Loop until all digits are printed

    ; Restore registers and return
    POP CX
    POP BX
    POP AX
    RET
DISPLAY_NUMBER ENDP
 
COMPARE_PROC PROC
    CMP AL,1                  
    JE VOTEKABEER             ;JUMP TO VOTEKABEER IF EQUAL TO 1 
    CMP AL,2
    JE VOTEAYAN               ;JUMP TO VOTEAYAN IF EQUAL TO 2
    CMP AL,3
    JE VOTETAHA               ;JUMP TO VOTETAHA IF EQUAL TO 3
    
    JMP INVALID 
    
    VOTEKABEER:
    INC KABEER_COUNT          ;INCREASING COUNT
    JMP THANKS                ;JUMP TO THANKS
    
    VOTEAYAN:
    INC AYAN_COUNT            ;INCREASING COUNT
    JMP THANKS                ;JUMP TO THANKS
    
    VOTETAHA:
    INC TAHA_COUNT            ;INCREASING COUNT
    JMP THANKS                ;JUMP TO THANKS
    
    INVALID:
    DISPLAY_MSG INVALID_VOTE
    JMP VOTELOOP               ;JUMP TO VOTELOOP
   
    THANKS:                    ;LABEL
    
    DISPLAY_MSG THANK_MSG      ;DISPLAY THANK MSG
    
    DISPLAY_MSG NEWLINE        ;NEWLINE
    
      
    DISPLAY_MSG MSG            ;DISPLAY MSG TO CONTINUE OR STOP
    INPUT 1                    ;USING INPUT MACRO 
    CMP AL,"y"                 ;CAMPARE IF USER GIVE Y INPUT OR NOT
    JE VOTELOOP                ;JUMP IF EQUAL TO VOTELOOP
    
    DISPLAY_MSG RESULT         ;DISPLAY RESULT
    
    DISPLAY_MSG MSG_KABEER       ;DISPLAY KABEER NAME
    MOV AX,KABEER_COUNT          ;MOVING COUNT IN AX REGISTER 
    CALL DISPLAY_NUMBER          ;CALLING DISPLAY_NUMBER TO ATTEMPT WORKING
    
    DISPLAY_MSG NEWLINE  
    
    DISPLAY_MSG MSG_AYAN         ;DISPLAY AYAN NAME
    MOV AX,AYAN_COUNT            ;MOVING COUNT IN AX REGISTER 
    CALL DISPLAY_NUMBER          ;CALLING DISPLAY_NUMBER TO ATTEMPT WORKING
    
    DISPLAY_MSG NEWLINE
    
    DISPLAY_MSG MSG_TAHA        ;DISPLAY TAHA NAME
    MOV AX,TAHA_COUNT           ;MOVING COUNT IN AX REGISTER 
    CALL DISPLAY_NUMBER         ;CALLING DISPLAY_NUMBER TO ATTEMPT WORKING
    
    RET  
    
    
COMPARE_PROC ENDP


MAIN PROC
    MOV AX, @DATA    
    MOV DS, AX
    
    ;SET CURSOR 
    SET_CURSOR 02,00,25,01             ;USING SET CURSOR MACRO IN MAIN
    DISPLAY_MSG WELCOME_MSG            ;DISPLAY WELCOME MSG
    
    SET_CURSOR 02,00,25,02             ;USING SET CURSOR MACRO IN MAIN
    DISPLAY_MSG UNDERLINE              
   
    DISPLAY_MSG CANDIDATES              ;DISPLAY CANDIDATES NAME
    DISPLAY_MSG MSG_VOTE_PROMPT         ;DISPLAY VOTE PROMPT
    
    VOTELOOP:                           ;LABEL
    DISPLAY_MSG NEWLINE
    DISPLAY_MSG MSG_VOTE  
    INPUT 1                              ;USING INPUT MACRO
    SUB AL,"0"                           ;CHANGE IN NUMERIC VALUE 
    
    CALL COMPARE_PROC                  ;CALLING CAMPARE PROCEDURE
    
    MOV AH, 4CH                        ;TERMINATE PROGRAM
    INT 21H                            ;INVOKE DOS INTRUPT 
MAIN ENDP
END MAIN

