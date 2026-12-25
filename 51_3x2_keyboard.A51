; ============================================================
; 51单片机 3x2 矩阵键盘扫描 (ASM源码)
; 编译器: ASEM-51 V1.3
; 芯片: AT89C51 @ 12MHz
;
; 接线:
;   P1.0 -> ROW1   P1.1 -> ROW2   P1.2 -> ROW3
;   P1.3 -> COL1   P1.4 -> COL2
;   列线均外接10kΩ上拉到VCC
; ============================================================

KEY     EQU     P1

; 主程序入口
        ORG     0000H
        AJMP    MAIN
        ORG     0030H

MAIN:
        MOV     KEY, #07H       ; P1.0~1.2输出高电平
        MOV     P0, #00H
        MOV     P2, #00H

LOOP:
        ACALL   KEY_SCAN
        CJNE    A, #0FFH, DISP
        MOV     P0, #0FFH
        MOV     P2, #00H
        SJMP    LOOP

DISP:
        MOV     R0, A
        ; 位选: P0 = ~(1 << key)
        MOV     A, #01H
        MOV     R1, A
        MOV     A, R0
        ANL     A, #07H
        JZ      BIT_OK
SHIFT:
        RL      A
        MOV     R1, A
        DEC     A
        JNZ     SHIFT
BIT_OK:
        MOV     A, R1
        CPL     A
        MOV     P0, A

        ; 段选: P2 = seg_table[key]
        MOV     DPTR, #SEG_TABLE
        MOV     A, R0
        MOVC    A, @A+DPTR
        MOV     P2, A
        SJMP    LOOP

; ============================================================
; 矩阵键盘扫描函数
; 返回: A = 0~5 (按键号) 或 0xFF (无按键)
; ============================================================
KEY_SCAN:
        ; 行1: P1.0 = 0
        CLR     P1.0
        NOP
        NOP
        MOV     A, KEY
        ANL     A, #18H         ; 读P1.3,P1.4
        CJNE    A, #18H, K_ROW1

        SETB    P1.0

        ; 行2: P1.1 = 0
        CLR     P1.1
        NOP
        NOP
        MOV     A, KEY
        ANL     A, #18H
        CJNE    A, #18H, K_ROW2

        SETB    P1.1

        ; 行3: P1.2 = 0
        CLR     P1.2
        NOP
        NOP
        MOV     A, KEY
        ANL     A, #18H
        CJNE    A, #18H, K_ROW3

        SETB    P1.2
        MOV     A, #0FFH        ; 无按键
        RET

K_ROW1:
        MOV     A, KEY
        ANL     A, #18H
        CJNE    A, #10H, K_ROW1_COL2
        MOV     A, #00H         ; K11 -> 0
        SJMP    K_WAIT_REL
K_ROW1_COL2:
        MOV     A, #01H         ; K12 -> 1
        SJMP    K_WAIT_REL

K_ROW2:
        MOV     A, KEY
        ANL     A, #18H
        CJNE    A, #10H, K_ROW2_COL2
        MOV     A, #02H         ; K21 -> 2
        SJMP    K_WAIT_REL
K_ROW2_COL2:
        MOV     A, #03H         ; K22 -> 3
        SJMP    K_WAIT_REL

K_ROW3:
        MOV     A, KEY
        ANL     A, #18H
        CJNE    A, #10H, K_ROW3_COL2
        MOV     A, #04H         ; K31 -> 4
        SJMP    K_WAIT_REL
K_ROW3_COL2:
        MOV     A, #05H         ; K32 -> 5

K_WAIT_REL:
        ; 等待按键释放
        MOV     R7, #20
        ACALL  DELAY_1MS_X
        SETB    P1.0
        SETB    P1.1
        SETB    P1.2
K_WAIT:
        MOV     A, KEY
        ANL     A, #18H
        CJNE    A, #18H, K_WAIT
        MOV     R7, #20
        ACALL  DELAY_1MS_X
        RET

; ============================================================
; 延时子程序: R7 * 1ms @ 12MHz
; ============================================================
DELAY_1MS_X:
        PUSH    07H
DLY_LP2:
        PUSH    07H
        MOV     R7, #120
DLY_LP1:
        NOP
        DJNZ    R7, DLY_LP1
        POP     07H
        DJNZ    R7, DLY_LP2
        POP     07H
        RET

; ============================================================
; 7段数码管字形码表 (共阴极)
; ============================================================
SEG_TABLE:
        DB      3FH, 06H, 5BH, 4FH, 66H
        DB      6DH, 7DH, 07H, 7FH, 6FH

        END
