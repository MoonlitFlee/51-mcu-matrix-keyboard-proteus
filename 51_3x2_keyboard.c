/* =============================================================
 * 51单片机 3x2 矩阵键盘扫描 (C51 源码)
 * 适用编译器: Keil C51 / SDCC
 * 芯片: AT89C51 @ 12MHz
 *
 * 接线:
 *   P1.0 -> ROW1
 *   P1.1 -> ROW2
 *   P1.2 -> ROW3
 *   P1.3 -> COL1
 *   P1.4 -> COL2
 *   P0   -> 7段数码管 (位选)
 *   P2   -> 数码管段选
 * ============================================================= */

#include <reg51.h>
#include <intrins.h>

/* 按键编码表 */
unsigned char code key_map[3][2] = {
    {0, 1},  /* ROW1 x COL1, ROW1 x COL2 */
    {2, 3},  /* ROW2 x COL1, ROW2 x COL2 */
    {4, 5}   /* ROW3 x COL1, ROW3 x COL2 */
};

/* 7段数码管字形码 (共阴极) */
unsigned char code seg_table[] = {
    0x3F, 0x06, 0x5B, 0x4F, 0x66, 0x6D, 0x7D, 0x07, 0x7F, 0x6F
};

void delay_ms(unsigned int ms)
{
    unsigned int i, j;
    for (i = 0; i < ms; i++)
        for (j = 0; j < 120; j++)
            _nop_();
}

unsigned char key_scan(void)
{
    unsigned char row, col;
    unsigned char key_value = 0xFF;

    for (row = 0; row < 3; row++)
    {
        P1 = (P1 & 0xF8) | (0x07 & ~(1 << row));
        _nop_();
        _nop_();
        col = (P1 >> 3) & 0x03;

        if (col != 0x03)
        {
            key_value = key_map[row][col ^ 0x03];
            delay_ms(20);
            while (((P1 >> 3) & 0x03) != 0x03);
            delay_ms(20);
            return key_value;
        }
        P1 |= (1 << row);
    }
    return 0xFF;
}

void main(void)
{
    unsigned char key;
    P1 = 0x07;
    P0 = 0x00;
    P2 = 0x00;

    while (1)
    {
        key = key_scan();
        if (key != 0xFF)
        {
            P0 = ~(1 << (key & 0x07));
            P2 = seg_table[key];
        }
        else
        {
            P0 = 0xFF;
            P2 = 0x00;
        }
    }
}
