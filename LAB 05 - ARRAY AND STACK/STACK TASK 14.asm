.MODEL SMALL
 
.STACK 100H

.DATA
; declare variables here
STR1 DB "Enter the number of support tickets to log: $"
STR2 DB "Enter the support ticket number: $"  
STR3 DB "Enter the number of tickets to review: $"     
STR4 DB "Reviewing ticket number: $"  
NEWL DB 10,13,'$'
NUM DW ?

.CODE
MAIN PROC

; initialize DS

MOV AX,@DATA
MOV DS,AX
 
; enter your code here

; PROMPT 1
LEA DX, STR1
MOV AH, 9
INT 21H    

; INPUT 1: NUMBER OF SUPPORT TICKETS
MOV AH, 1
INT 21H
SUB AL, 30H 
MOV AH, 0
MOV NUM, AX  

LEA DX, NEWL
MOV AH, 9
INT 21H

; INPUT 2: SUPPORT TICKETS & PUSH
MOV CX, NUM
FOR_PUSH:  
    ; PROMPT 2
    LEA DX, STR2
    MOV AH, 9
    INT 21H  

    MOV AH, 1
    INT 21H
    SUB AL, 30H 
    MOV AH, 0
    PUSH AX
    
    LEA DX, NEWL
    MOV AH, 9
    INT 21H  
    
LOOP FOR_PUSH

; PROMPT 3
LEA DX, STR3
MOV AH, 9
INT 21H

; INPUT 3: REVIEW
MOV AH, 1
INT 21H
SUB AL, 30H
MOV AH, 0
MOV NUM, AX

MOV CX, NUM
; OUTPUT & POP
FOR_POP: 
    LEA DX, NEWL
    MOV AH, 9
    INT 21H
    ; PROMPT 4
    LEA DX, STR4
    MOV AH, 9
    INT 21H   
    
    POP DX 
    ADD DX, 30H
    
    MOV AH, 2
    INT 21H   
    
    LEA DX, NEWL
    MOV AH, 9
    INT 21H      
    
LOOP FOR_POP

;exit to DOS
               
MOV AX,4C00H
INT 21H

MAIN ENDP
    END MAIN
