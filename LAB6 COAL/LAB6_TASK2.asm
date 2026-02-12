TITLE LAB6 TASK2 
.MODEL SMALL
.STACK 100H
.CODE
MAIN PROC
   
    MOV AH,02    
    MOV BH,00
    MOV DL,35            ;SETTING COLUMN
    MOV DH,10            ;SETTING ROW
    INT 10H              ;INVOKE INTRUPT
    
    MOV CX,5             ;SETTING LOOP TO 0-5 
    MOV AH,2             ;FUNCTION 2 TO DISPLAY THE CHARACTOR 
    MOV DL,"1"           ;MOVING CHARACTOR IN DL
    LOOP1:
    INT 21H              ;DISPLAYING THE CHARACTOR 
    INC DL               ;INCREASING DL TILL CX = 5
    LOOP LOOP1
    
    MOV AH,02
    MOV BH,00
    MOV DL,36            ;SETTING COLUMN
    MOV DH,11            ;SETTING ROW
    INT 10H              ;INVOKE INTRUPT
    
    MOV CX,3             ;SETTING LOOP TO 0-3 
    MOV DL,"2"           ;MOVING CHARACTOR IN DL
    LOOP2:
    INT 21H              ;DISPLAYING THE CHARACTOR 
    INC DL               ;INCREASING DL TILL CX = 3
    LOOP LOOP2 
    
    MOV AH,02
    MOV BH,00
    MOV DL,37           ;SETTING COLUMN
    MOV DH,12           ;SETTING ROW
    INT 10H             ;INVOKE INTRUPT
                 
    MOV CX,1            ;SETTING LOOP TO 1 
    MOV DL,"3"          ;MOVING CHARACTOR IN DL
    LOOP3:
    INT 21H             ;DISPLAYING THE CHARACTOR 
    INC DL              ;INCREASING DL TILL CX = 1
    LOOP LOOP3
                
    MOV AH,02
    MOV BH,00
    MOV DL,36            ;SETTING COLUMN
    MOV DH,13            ;SETTING ROW
    INT 10H              ;INVOKE INTRUPT
    
    MOV CX,3             ;SETTING LOOP TO 0-3
    MOV DL,"4"           ;MOVING CHARACTOR IN DL
    LOOP4:          
    INT 21H              ;DISPLAYING THE CHARACTOR 
    DEC DL               ;INCREASING DL TILL CX = 1
    LOOP LOOP4 
    
    MOV AH,02
    MOV BH,00
    MOV DL,35           ;SETTING COLUMN
    MOV DH,14           ;SETTING ROW
    INT 10H             ;INVOKE INTRUPT
    
    MOV CX,5            ;SETTING LOOP TO 0-5
    MOV DL,"5"          ;MOVING CHARACTOR IN DL
    LOOP5:
    INT 21H             ;DISPLAYING THE CHARACTOR 
    DEC DL              ;INCREASING DL TILL CX = 1
    LOOP LOOP5           