.MODEL SMALL                 
.STACK 100H                 

.CODE                       

MAIN PROC                   
    MOV CX, 7                 ; Set loop counter 

OUTER_LOOP:
    PUSH CX                   ; Save CX on stack to preserve outer loop counter
    MOV AH, 2                 ; Set AH ,2 to display a character
    MOV DL, '1'               ; Load ASCII value of '1' into DL
INNER_LOOP:
    INT 21H                   ;  incoke interupt
    INC DL                    ; Increment DL to the next character
    
    LOOP INNER_LOOP           ; Decrement CX and repeat INNER_LOOP

    MOV DL, 0AH               ; new line 
    INT 21H                   ;  incoke interupt
    MOV DL, 0DH               ; Load ASCII carriage return character into DL

    INT 21H                  ;  incoke interupt
    
    POP CX                    ; Restore outer loop counter from stack
    LOOP OUTER_LOOP           ; Decrement CX and repeat OUTER_LOOP 

    MOV AH, 4CH               ; Set AH to 4Ch, to terminate the program
    INT 21H                   ;  incoke interupt

MAIN ENDP                     
END MAIN                      ; Mark the end of the program

    
    MAIN ENDP
END MAIN