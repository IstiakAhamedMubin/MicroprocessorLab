.MODEL SMALL
.STACK 100H
.DATA
    TestChar DB '8'
    msg1 DB 'Digit$'
    msg2 DB 'Not a digit$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, TestChar
    CMP AL, '0'
    JB NOT_DIGIT
    CMP AL, '9'
    JA NOT_DIGIT

DIGIT:
    LEA DX, msg1
    MOV AH, 9
    INT 21H
    JMP EXIT

NOT_DIGIT:
    LEA DX, msg2
    MOV AH, 9
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN