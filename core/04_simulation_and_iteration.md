# Core 04 — Cadence 仿真与迭代

## 1. 仿真顺序

必须按 DC → AC → STB → Transient → Noise → Swing 推进。DC 不通过时，后续动态结果不作为有效设计结论。

## 2. DC Operating Point

检查并导出：
- 每个 MOS 的 region；
- ID、gm、gds、gm/Id、gm/gds；
- VGS/VSG、VDS/VSD、VBS；
- Cgg、Cgd、Cdb/Csb；
- 第一级内部高阻节点；
- 第二级驱动节点；
- Vop、Von 和输出共模；
- 总静态电流和功耗。

## 3. AC Analysis

报告：
- 开环差模低频增益；
- 开环 UGB；
- 主要极点和零点；
- 差模与共模响应（若需要）。

必须写明测试平台、激励幅度、差分定义和负载条件。

## 4. STB

分别检查：
- 差模反馈环路；
- CMFB 共模环路。

报告 loop gain、loop UGB、phase margin、gain margin（若测量）、探针位置和环路定义。开环 AC phase margin 不可直接代替闭环 loop phase margin。

## 5. Transient

至少覆盖：
- 正向和负向差分阶跃；
- 最大目标阶跃；
- 正向/负向 slew rate；
- 静态建立误差；
- 动态建立误差；
- settling time；
- 过冲、振铃；
- 输出共模恢复和 CMFB 响应。

误差定义和采样时刻必须与用户系统应用一致。

## 6. Noise

明确输入参考/输出、单端/差分、积分频带。对输出噪声谱积分得到 RMS。报告各器件噪声贡献，检查输入对、电流源、cascode、第二级、CMFB 和偏置网络。

## 7. Swing 与大信号检查

使用 DC sweep 和 transient：
- 检查正负输出极限；
- 检查增益压缩；
- 检查每个器件在极限摆幅时是否仍满足工作区要求；
- 对 Class-AB 输出级检查 source/sink 峰值电流、交越行为和失真。

## 8. 迭代记录规则

每轮迭代只调整有诊断依据的参数组。记录：
1. 观测到的问题；
2. 测量证据；
3. 可能根因；
4. 修改的器件/参数；
5. 预期影响；
6. 仿真结果；
7. 是否通过及下一步。

| 问题 | 优先诊断 | 可能调整 |
|---|---|---|
| DC gain 低 | gm/gds、负载、节点工作点 | L、支路电流、级间增益分配 |
| UGB 低 | gm1、beta、Cc、寄生 | gm/Id、I1、Cc、Cgg |
| PM 低 | p2、zero、额外 pole | gm2、Rz、Cc、内部节点寄生 |
| SR 低 | 可用充放电电流、Cc、负载 | I1、I2、Cc、输出级结构 |
| 噪声高 | 噪声贡献分布 | 输入级 gm、器件尺寸、偏置和电容 |
| Swing 不足 | headroom、输出共模、负载管余量 | 偏置、器件类型、输出级结构 |
| CMFB 不稳定 | 极点、零点、控制路径延迟 | CMFB gm、补偿、采样参数 |
| Class-AB 交越失真 | 静态偏置、驱动连续性 | AB bias、驱动级和匹配 |

## 9. 误差追踪

手算与 SPICE 的差异应优先追踪：
- 实际 VDS 与查表 VDS 不同；
- Cgd/Cdb 等寄生未计入；
- 偏置点改变了 gm/Id；
- 一阶小信号模型遗漏了内部极点；
- 输出级在大信号下进入不同工作区。

不要通过无依据地扫 W/L 来掩盖模型误差。
