# Core 02 — gm/Id 工艺表征

## 1. 目标

通过目标 PDK 的 SPICE 仿真建立可复用的器件查找表，将小信号设计参数映射为偏置点和晶体管尺寸。

## 2. 每种器件需要提取的数据

NMOS 与 PMOS 分别处理；不同 L、VDS/VSD、corner 和温度应有独立数据集或清楚的索引。

| 字段 | 用途 |
|---|---|
| ID | 支路电流 |
| gm | 跨导 |
| gds | 输出电导 |
| gm/ID | 跨导效率 |
| ID/W | 单位宽度电流密度 |
| gm/gds | 本征增益 |
| Cgg | 栅总电容近似 |
| Cgd | Miller 前馈和补偿零点相关寄生 |
| Cdb/Csb | 结电容和节点负载 |
| VGS/VSG | 偏置电压 |
| VDS/VSD | 工作点电压 |
| fT | 特征频率 |

常用派生量：
\[
\eta=g_m/I_D
\]
\[
J_D=I_D/W
\]
\[
A_i=g_m/g_{ds}
\]
\[
f_T\approx g_m/(2\pi C_{gg})
\]

若 PDK/仿真器提供更准确的 fT 定义，应采用仿真器定义，并在数据集中注明。

## 3. 单管测试平台

1. 建立单管 DC testbench，体端连接遵循 PDK 规则。
2. 选择一组 L 和 W；为了提取归一化特性，记录 W。
3. 扫描 VGS/VSG，覆盖弱反型至强反型的有效工作区。
4. 设置实际可能出现的 VDS/VSD；低压堆叠结构应重点覆盖低 VDS。
5. 运行 DC operating point，导出 ID、gm、gds、各类电容。
6. 对 NMOS、PMOS、多个 L、温度和 corner 重复。
7. 计算 gm/Id、ID/W、gm/gds、fT 和电容归一化数据。
8. 检查曲线连续性、单位和异常点，形成 CSV/MAT 数据库。

## 4. 查找表使用规则

- 优先在与最终器件实际 VDS、温度和 corner 接近的数据中插值。
- 不得把某个 VDS 下的曲线宣称为完全不依赖 VDS。
- 若宽度效应、窄宽效应或多指寄生明显，需额外建立 W/finger 维度。
- 对最终尺寸必须回到完整电路 operating point 复核。
- 查表数据应保存 PDK 版本和仿真条件，保证可追溯。

## 5. 设计曲线建议

至少绘制：
1. gm/Id vs VGS/VSG；
2. ID/W vs gm/Id；
3. gm/gds vs gm/Id；
4. fT vs gm/Id；
5. Cgg/W、Cgd/W vs gm/Id；
6. gm/gds vs L（多条 gm/Id 曲线）。

## 6. 参考资料中的方法要点

用户提供的《第五章：基于跨导效率的模拟电路设计方法》强调：设计曲线应由 SPICE 模型预先仿真得到，手工分析负责求 gm、ID 等工作条件，查找表负责将工作条件转换为 W/L。不要使用平方律模型替代实际 PDK 表征。

## 7. 阶段交付

- 单管 testbench；
- 原始 operating point 数据；
- 清洗后的查找表；
- 曲线图；
- 数据条件说明；
- 对目标拓扑各器件推荐的初始 gm/Id 和 L 区间（需说明依据）。
