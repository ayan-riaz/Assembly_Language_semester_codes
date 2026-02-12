TITLE LAB 8 TASK 3
.MODEL SMALL
.STACK 100H
.DATA       
TEMPERATURE DB +13,+29,-14,,+18,-9,+12,-19,+20,-5  ;DECLARING VARIABLE IN FORM AND ASSIGN VALUE IN ARRAY

.CODE
MAIN PROC 
    MOV AX,@DATA                                 ;INITIALIZE DATA SEGMENT
    MOV DS,AX
    
    MOV SI, OFFSET TEMPERATURE      ;MOVING FIRST INDEX IN SI IT CAN ALSO USED BY (LEA SI,TEMPERATURE)
    MOV CX,9                        ;ITERATION TO 9
    MOV AL,[SI]                     ;MOVING SI IN AL 
    LOOP1:                          ;LABEL
    INC SI                          ;INCREASING SI TO GET NEXT INDEX
    CMP AL,[SI]                     ;CAMPARING LAST INDEX TO NEW INDEX
    JGE SEARCH                      ;JUMP TO SEARCH IF IT IS GREATER OR EQUAL
    MOV AL,[SI]                     ;MOVING SI IN AL IF CONDITION NOT MATCH
    SEARCH:                         ;LABEL
    LOOP LOOP1                      ;LOOP BACK TO LINE 15 WHEN CONDITION IS MATCHED
    
    MOV DL,AL                       ;MOVING IN DL TO DISPLAY
    MOV AH,2                        ;FUNCTION 2 TO DISPLAY CHARACTOR
    INT 21H                         ;INVOKE INTRUPT
    
    MOV AH,4CH                      ;TERMINATE THE PROGRAM
    INT 21H                         ;INVOKE INTRUPT
    
    
    MAIN ENDP
END MAIN
