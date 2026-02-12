TITLE LAB 5 TASK 2
.MODEL SMALL
.STACK 100H
.DATA
MSG1 DB 10,13,"PRESS ANY KEY TO CONTINUE...$"    ;DECLARING MSG1 VARAIBLE AND ASSIGNING STRING 
.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

    ;LOOP1 FROM 1 TO NEXT 23 CHARACTORS
    MOV CX,23                         ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                          ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,0                          ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP1:
    INT 21H                           ;INVOKE INTRUPT
    INC DL                            ;INCREASING DL REGISTOR 
    DEC CX                            ;DECREASING THE ITERATION
    JNZ LOOP1
    MOV DX,OFFSET MSG1
    MOV AH,9                          ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                           ;INVOKE INTRUPT
     
    MOV AH,1                          ;WAITING TO ENTER ANY KEY
    INT 21H  
    ;CLEARING SCREEN OF LOOP1 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H
    ;LOOP1 END HERE
     
    ;LOOP2 FROM 24 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,24                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP2:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP2
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP2 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP2 END HERE 
    
    ;LOOP3 FROM 47 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,47                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP3:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP3
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP3 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP3 END HERE
    
    ;LOOP4 FROM 70 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,70                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP4:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP4
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP4 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP4 END HERE
    
    ;LOOP5 FROM 93 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,93                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP5:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP5
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP5 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP5 END HERE
    
    ;LOOP6 FROM 116 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,116                       ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP6:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP6
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP6 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP6 END HERE
    
    ;LOOP7 FROM 139 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,139                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP7:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP7
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP7 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP7 END HERE
    
    ;LOOP8 FROM 162 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,162                       ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP8:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP8
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP8 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP8 END HERE       
    
    ;LOOP9 FROM 185 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,185                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP9:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP9
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP9 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP9 END HERE 
    
    ;LOOP10 FROM 208 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,208                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP10:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP10
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP10 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP10 END HERE 
    
    ;LOOP11 FROM 231 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,231                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP11:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP11
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP11 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP11 END HERE 
    
    ;LOOP12 FROM 254 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,254                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP12:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP12
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP12 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP12 END HERE 
    
    ;LOOP13 FROM 256 TO NEXT 23 CHARACTORS
    MOV CX,23                        ;LOOP COUNTER FROM 0 TO 23
    MOV AH,2                         ;FUNCTION 2 USE TO DISPLAY CHARACTORS
    MOV DL,255                        ;ASCII CHARACTOR HEXA CODE SHIFED TO DL REGISTOR
    LOOP13:                       
    INT 21H                          ;INVOKE INTRUPT
    INC DL                           ;INCREASING DL REGISTOR
    DEC CX                           ;DECREASING THE ITERATION
    JNZ LOOP13
    MOV DX,OFFSET MSG1               ;LOAD OFFSET ADRESS IN DX REGISTOR
    MOV AH,9                         ;FUNCTION 9 TO DISPLAY STRING
    INT 21H                          ;INVOKE INTRUPT
    
    MOV AH,1                         ;WAITING TO ENTER ANY KEY
    INT 21H
      
    ;CLEARING SCREEN OF LOOP13 
    MOV AX,0600H
    MOV BH,07
    MOV CX,0000H
    MOV DX,184FH
    INT 10H 
    ;LOOP13 END HERE
    MAIN ENDP
END MAIN
