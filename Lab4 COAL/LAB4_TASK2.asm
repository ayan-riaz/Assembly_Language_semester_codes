.MODEL SMALL
.STACK 100h
.DATA        
;DECLARING VARIABLE AND ASSIGING VALUES IN STRING
MSG1 db "Enter your First name:$"     
FNAME db 12 dup('$')                  
MSG2 db "Your first name is: $"       
.CODE
;MAIN CODE START HERE
MAIN PROC
    MOV AX, @DATA     ; INITIALIZING DATA SEGMENT
    MOV DS, AX

    ; DISPLAYING MSG1
    MOV AH, 9
    MOV DX, OFFSET MSG1
    INT 21H

    ;READ FNAME 
    LEA SI, FNAME                       ;LOAD OFFSET FNAME INTO SI
INPUT:
    MOV AH, 1                           ;READ CHARACTOR
    INT 21H
    CMP AL, 0DH                         ;CHECK IF ENTER PRESSED 
    JE OK                               ;IF ENTER PRESS,GO TO OK
    MOV [SI], AL                        
    INC SI                              ;MOVE TOTHE NEXT POSITON IN FNAME
    JMP INPUT                           ; REPEAT TAKING INPUT 
    
OK:
    MOV BYTE PTR [SI], '$'              ; END STRING WITH '$'  
    
    ;SETTING CURSOR          
    MOV AH,2
    MOV BH,0
    MOV DX,0100H
    INT 10H
                  
    ; DISPLAY MSG2
    MOV AH, 9
    MOV DX, OFFSET MSG2
    INT 21H

    ;PRINT FNAME
    MOV SI, OFFSET FNAME               ; LOAD FNAME INTO SI
PRINT:
    MOV AL, [SI]                       ; LOAD CHARACTOR 
    CMP AL, '$'                        ; CHECK IF STRING IS END
    JE EXIT                            ; IF STRING IS END,JUMP TO EXIT
    MOV DL, AL                         ; MOVING IN DL TO DISPLAY
    MOV AH, 2                          ; DISPLAY 
    INT 21H
    INC SI                             ; MOVE TO NEXT CHARACTOR 
    JMP PRINT                          ;REPEAT FOR NEXT CHARACTOR

EXIT:
    MOV AH, 4CH                        ; EXIT PROGRAM 
    INT 21H
MAIN ENDP
END MAIN