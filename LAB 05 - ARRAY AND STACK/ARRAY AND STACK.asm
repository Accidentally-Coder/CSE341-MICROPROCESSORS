.MODEL SMALL
 
.STACK 100H

.DATA
; declare variables here 
; BYTE ARRAY
NUMBERS DB 1H, 2H, 3H, 4H, 5H  
; INVALID ARRAY DECLARATION 
;NUMBERS DB 1234H, 20H, 30H, 40H, 50H     
LEN EQU 5

; WORD ARRAY
MARKS DW 10 DUP(?) 

; CHAR ARRAY
CHAR DB 'A','B','C'
STR DB 'ABC'
     
.CODE
MAIN PROC

; initialize DS

MOV AX,@DATA
MOV DS,AX
 
; enter your code here
;MOV AL, NUMBERS[0]
; INVALID STORAGE
; MOV AX, NUMBERS[0]
;MOV SI, 1
;MOV BL, NUMBERS[1]

;============  ============
; 1. TRAVERSING BYTE ARRAY
;============  ============

;============ 
; WAY 1: INDEXING   
;============   

;MOV SI, 0
;MOV CX, LEN
;
;FOR:
;    MOV DL, NUMBERS[SI]
;    ADD DL, 30H
;    MOV AH, 2
;    INT 21H  
;    INC SI
;LOOP FOR

;============
; WAY 2:POINTER  
;============       

;LEA SI, NUMBERS
;MOV CX, LEN
;FOR:
;    MOV DL, [SI]
;    ADD DL, 30H
;    MOV AH, 2
;    INT 21H
;    INC SI
;LOOP FOR

;============  ============
; 2. TRAVERSING WORD ARRAY
;============  ============
; INDEXING       
;============
;MOV SI, 0
;MOV CX, LEN
;
;FOR:
;    MOV AH, 1
;    INT 21H
;    SUB AL, 30H    
;    MOV AH,0
;    MOV MARKS[SI], AX 
;    ADD SI,2
;LOOP FOR
            

; LEA SI, MARKS
; PUSH BYTE PTR[SI] ; INVALID
; PUSH WORD PTR[SI]
;exit to DOS 

               
MOV AX,4C00H
INT 21H

MAIN ENDP
    END MAIN
