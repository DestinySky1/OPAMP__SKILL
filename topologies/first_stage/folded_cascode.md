---
name: rail-to-rail-folded-cascode-first-stage
description: Design a rail-to-rail input Folded-Cascode first stage using complementary NMOS/PMOS input pairs, constant-gm control, current summation, gm/Id sizing, bias/headroom analysis and Spectre verification.
version: 1.0.0
language: zh-CN
---

# Skill — Rail-to-Rail Folded-Cascode 第一级

## 1. 目标与边界

设计两级 CMOS 运放的第一级：在指定输入共模范围内把差分电压转换为差分电流，并通过 Folded-Cascode 网络获得高输出阻抗和电压增益。

**架构必须区分：**
- Rail-to-Rail Input 由互补 NMOS/PMOS 输入差分对及其偏置、电流汇合策略实现。
- Folded Cascode 负责电流折叠、级联增益和高输出阻抗；单独的 Folded Cascode 并不自动实现 Rail-to-Rail Input。
- 本模块不负责 Class-AB 第二级的晶体管级设计；其输出节点范围、增益、阻抗、摆幅和寄生应作为第二级设计输入。

## 2. 必需输入

开始前获取：
- PDK、器件模型版本、VDD/VSS、工艺角和温度；
- 输入共模范围、差分输入范围；
- DC Gain/GBW/PM 预算和总功耗；
- 输入噪声、offset、CMRR 要求；
- 第二级输入电容、补偿电容和 CMFB 架构；
- 第一级静态电流预算及允许的内部节点摆幅。

缺少 PDK 时只输出符号推导和流程；不得虚构 gm/Id、ID/W、VDSAT 或器件尺寸。

## 3. 推荐架构与电流路径

功能结构：

```text
VIN+ / VIN-
    |                         |
PMOS input pair          NMOS input pair
(low VCM)                (high VCM)
    |                         |
    +---- gm control / current steering ----+
                         |
                current summation
                         |
                Folded-Cascode
             (folding + cascode gain)
                         |
                   Vx+ / Vx-
                         |
                 second-stage input
```

必须根据实际器件极性画出晶体管级原理图，标明：
- 输入对、尾电流源、折叠管、共栅级联管和电流镜；
- 每个偏置电压及其生成方式；
- 各支路静态电流、信号电流方向和高阻节点；
- 所有 MOS 的 body connection。

对每个支路写 KCL。不可仅凭拓扑名称猜测电流方向。

## 4. 互补输入对与恒定跨导

理想电流汇合且信号极性正确时：

\[
G_{m,eff}(V_{CM})approx g_{mn}(V_{CM})+g_{mp}(V_{CM})
\]

实际应写为：

\[
G_{m,eff}(V_{CM})=
\alpha_n(V_{CM})g_{mn}(V_{CM})+
\alpha_p(V_{CM})g_{mp}(V_{CM})
\]

其中 alpha 表示电流汇合网络的有效传输系数，应由实际电路提取。

平衡差分对的单对跨导近似：

\[
G_{m,pair}\approx g_m=\frac{g_m}{I_D}\frac{I_T}{2}
\]

因此：

\[
I_T\approx\frac{2G_{m,pair}}{g_m/I_D}
\]

普通互补输入对的总跨导会随 VCM 变化：中间区域两组可能同时工作，两端则可能仅一组工作。不能把两组 gm 相加后假定全范围恒定。

恒定 gm 的实现选项：
1. 共模检测 + 尾电流调节/转移；
2. 重叠区电流分配；
3. 辅助差分对补偿切换区 gm 凹陷；
4. 多差分对/电流转向结构。

设计目标：

\[
\epsilon_{gm}=\frac{G_{m,max}-G_{m,min}}{G_{m,avg}}\times100\%
\]

若规格没有给出容差，可把约 ±5% 作为初始探索目标，而非保证指标。还应检查噪声、offset、功耗和 slew current 随 VCM 的变化。

## 5. Folded-Cascode 增益与 headroom

第一级差分增益的一阶估算：

\[
A_{v1,d}\approx G_{m,eff}R_{out,d}
\]

\[
R_{out,d}\approx R_{up}\parallel R_{down}
\]

一个典型共栅级联支路的近似输出电阻：

\[
R_{cas}\approx r_{o,c}+r_{o,l}+
(g_{m,c}+g_{mb,c})r_{o,c}r_{o,l}
\]

在级联增益较大时：

\[
R_{cas}\approx(g_{m,c}+g_{mb,c})r_{o,c}r_{o,l}
\]

这是局部一阶模型。实际电路可能包含多级 cascode、电流镜和浮动电流源，必须按实际小信号等效电路重新推导。

对所有堆叠器件列出饱和条件。输入共模边界的初始估算可用：

\[
V_{CM,min,n}\gtrsim V_{SS}+V_{GS,n}+V_{DSAT,tail}
\]

\[
V_{CM,max,p}\lesssim V_{DD}-V_{SG,p}-V_{SDAT,tail}
\]

这些只是尾源相关边界；输入管漏端、折叠管和共栅管的约束也必须逐一列出。最终通过 DC sweep 检查整个共模范围内的实际工作区和电压余量。

## 6. gm/Id 器件尺寸流程

1. 使用目标 PDK 分别建立 NMOS/PMOS lookup table。
2. 扫描 L、VDS/VSD、VSB、温度和 corner。
3. 至少提取 gm/ID、ID/W、gm/gds、VDSAT、Cgg、Cgd、fT。
4. 根据目标输入 gm 反推两组输入对尾电流。
5. 依据 gm/gds 和速度要求选择输入管及 cascode 的 L。
6. 由 ID/W 计算 W；按 PDK finger 规则映射。
7. 在完整电路中复核实际 gm/ID、gm/gds、寄生和 headroom。
8. 记录每只器件的角色、L/W、ID、gm、gds、VDS 和工作区。

\[
I_D=\frac{g_m}{g_m/I_D},\qquad W=\frac{I_D}{I_D/W}
\]

平方律只用于初步直觉估算，最终尺寸必须来自 PDK lookup 与 Spectre operating point。

## 7. 偏置设计

独立列出：
- NMOS/PMOS 输入对尾电流；
- Folded branch 电流；
- cascode gate bias；
- 上下拉电流镜；
- floating current source（若使用）；
- gm-control 电路偏置。

检查静态 KCL、启动、输出电阻、偏置噪声和 PVT 余量。若使用 floating current source，验证它在全 VCM 范围内维持正确支路电流的能力。

## 8. 仿真与迭代

### DC
- (V_{IN+}=V_{IN-}=V_{CM})，扫描全输入共模范围；
- 提取 (g_{mn})、(g_{mp})、(G_{m,eff})、尾电流及总功耗；
- 检查每只输入/折叠/cascode 器件的 region、VDS、VDSAT；
- 检查每支路 KCL 和输出共模。

### AC
在低端、转换区、中间、另一转换区和高端共模点检查：
- 第一级 gain；
- UGB/GBW 和 PM（与第二级集成后）；
- 内部高阻节点极点；
- 输入等效噪声。

### Transient
- 两个共模端点及转换区分别运行大信号阶跃；
- 测量正负向输入级电流能力和 slew；
- 检查 gm 控制切换引起的瞬态 glitch。

### PVT/Monte Carlo
检查 VCM coverage、gm 平坦度、offset、噪声、支路电流和增益分布。

## 9. 常见问题

| 现象 | 优先检查 | 迭代方向 |
|---|---|---|
| 低端共模失效 | PMOS 输入/尾源及折叠支路余量 | 调整偏置和器件堆叠 |
| 高端共模失效 | NMOS 输入/尾源及折叠支路余量 | 调整偏置和器件堆叠 |
| gm 转换区有峰谷 | 两组输入对重叠、电流转移 | 调整 gm-control、尾电流和辅助对 |
| 增益不足 | Rout、cascode gmro、支路电流 | 调整 L、偏置和输入 gm |
| 内部极点过低 | 高阻节点寄生/下一级输入电容 | 优化尺寸、节点电容和级间接口 |
| SR 随 VCM 变化 | 大信号电流是否恒定 | 检查输入对 slew-current 转移 |

## 10. 验收门槛

只有具备实际晶体管级拓扑、完整 KCL/headroom 推导、PDK 尺寸表和可复现仿真证据后，才能将状态从 draft/method 提升为 validated。至少通过：
- 全输入共模范围；
- (G_m(V_{CM})) 容差；
- 第一级增益；
- 所有器件工作区；
- 噪声/offset/CMRR；
- PVT 与 Monte Carlo。

## 11. 参考资料

- Silveira et al., IEEE JSSC 1996, gm/Id methodology: https://doi.org/10.1109/4.535416
- Ahmadi et al., ISLPED 2003, rail-to-rail constant-gm input: https://www.cecs.uci.edu/~papers/compendium94-03/papers/2003/islped03/pdffiles/14_5.pdf
- Choi et al., Electronics 2023, folded-cascode OTA tutorial: https://doi.org/10.3390/electronics12183833
