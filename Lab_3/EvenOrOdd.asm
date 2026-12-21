.MODEL SMALL
.STACK 100H
.DATA
    number DB 12
    msg1 DB 'Even number$'
    msg2 DB 'Odd number$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, number
    TEST AL, 1
    JNZ ODD_NUMBER

EVEN_NUMBER:
    LEA DX, msg1
    MOV AH, 9
    INT 21H
    JMP EXIT

ODD_NUMBER:
    LEA DX, msg2
    MOV AH, 9
    INT 21H
EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN