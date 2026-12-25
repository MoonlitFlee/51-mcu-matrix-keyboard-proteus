51单片机 3x2 矩阵键盘 — Proteus 仿真搭建指南
项目目录: 本仓库根目录

已生成文件:
  51_3x2_keyboard.c      — C51 源码 (Keil/SDCC)
  51_3x2_keyboard.A51    — ASM源码 (ASEM51)
  51_3x2_keyboard.HEX    — 编译好的HEX文件 (可直接给Proteus烧录)
  3x2_matrix_keyboard_with_51.svg — 电路原理参考图

===== Proteus 搭接步骤 =====

1. 启动 Proteus 8 Professional:
   PDS.EXE → "打开项目" → 选择 `51_3x2_keyboard.pdsprj`（或新建项目后按下方步骤搭接）
   → 保存到本仓库目录（或任意自建目录）

2. 放置元件 (Component Mode → Pick From Libraries):
   ┌───────────────┬────────────────────────┬──────┐
   │ 元件          │ 关键字                │ 数量 │
   ├───────────────┼────────────────────────┼──────┤
   │ AT89C51       │ AT89C51                │ 1    │
   │ 电阻 10kΩ    │ RES                    │ 3    │
   │ 按键         │ BUTTON                 │ 6    │
   │ 陶瓷电容30pF │ CAP                    │ 2    │
   │ 电解电容10µF │ CAP-ELEC               │ 1    │
   │ 晶振 12MHz  │ CRYSTAL                │ 1    │
   │ 7段数码管    │ 7SEG-COM-CATHODE       │ 1    │
   └───────────────┴────────────────────────┴──────┘

3. 接线 (参考 SVG 图纸):
   P1.0 ── ROW1 ── K11,K12 上端
   P1.1 ── ROW2 ── K21,K22 上端
   P1.2 ── ROW3 ── K31,K32 上端
   P1.3 ── COL1 ── K11,K21,K31 下端 ──10kΩ── VCC
   P1.4 ── COL2 ── K12,K22,K32 下端 ──10kΩ── VCC
   RST  ──10kΩ── GND,  RST ──10µF(+)── VCC
   XTAL1──12MHz──XTAL2,  两脚各30pF下地
   EA(31) 接 VCC
   VCC(40) ──0.1µF── GND(20)

4. 烧录程序:
   双击 AT89C51 → Program File →
   选择 51_3x2_keyboard.HEX → OK

5. 运行仿真:
   左下角 ▶ 按钮 → 按下按键观察数码管显示

===== 按键对照表 =====
  K11→0  K12→1
  K21→2  K22→3
  K31→4  K32→5
=========================

---

> 说明：仓库中的 `51_3x2_keyboard.pdsprj` 为 Proteus 8 工程文件，可直接打开仿真；`README` 同时保留了从零手工搭接的步骤。Proteus 为 Labcenter Electronics 商业软件，本仓库不含其安装程序或示例文件。
