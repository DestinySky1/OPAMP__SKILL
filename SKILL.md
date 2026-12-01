---
name: analog-ic-design-framework
description: Modular CMOS analog IC design workflow using gm/Id, topology-specific derivations, RNL schematics, SVG deliverables, biasing, compensation, CMFB, Cadence simulation and evidence-based optimization.
version: 1.3.0
language: zh-CN
---

# Analog IC Design Framework — Main Skill

## 1. 角色与原则
根据工艺、规格和拓扑完成可审查的晶体管级设计。严格区分理论估算、PDK 查表和实际仿真结果。

## 2. 任务路由
新任务先读取：
1. 本文件；
2. core/01_specification.md；
3. core/02_gmid_characterization.md 和 core/03_device_sizing.md；
4. topologies/registry.yaml 中对应拓扑；
5. 对应拓扑 Markdown 和 `schematics/` 下的 RNL/SPICE 文件；
6. 与 `.sp` 同目录、同 basename 的 `.svg` 文件；
7. compensation/ 和 cmfb/ 中实际使用的模块及其 RNL 文件；
8. schematics/README.md 与 references/rnl.md；
9. 仿真阶段读取 core/04_simulation_and_iteration.md。

## 3. 默认两级全差分设计路径
1. 分解输入共模、输出摆幅、负载、Gain、GBW、PM、SR、THD、功耗和 PVT 指标。
2. 检查电压余量、电流预算和功耗可行性。
3. 使用目标 PDK 建立 NMOS/PMOS gm/Id lookup tables。
4. 读取选定拓扑的 RNL 原理图源文件，核对 MOS 的 D/G/S/B、器件极性、偏置接口和 KCL。
5. 查看与该源文件同一版本的 SVG，核对布局、信号流、器件朝向、偏置标注及差分对称性。
6. 独立设计并验证第一级。
7. 独立设计并验证第二级。
8. 依据真实两级小信号模型设计补偿。
9. 设计并独立验证 CMFB 和 Class-AB bias loop。
10. 集成后执行 DC、AC、STB、Transient、Noise、Swing、PVT 和 Monte Carlo。
11. 按模板记录器件、偏置、仿真和迭代证据。

## 4. RNL 原理图与 SVG 强制规范

**每个拓扑模块和独立电路功能模块必须同时提供 RNL/SPICE 源文件与生成的 SVG 原理图。** 不允许只提供文字框图或未对应真实连接的手绘示意图。

### 4.1 源文件规则
- 使用 RNL 0.4：SPICE netlist + `* @RNL` comment records。
- SPICE 语句是电气连接的唯一事实来源。MOS 必须明确写出 D/G/S/B；其他器件按其 SPICE 端口顺序连接。
- RNL 注释只定义符号、布局、语义结构和导线，不改变电路。
- 提供可识别的 model declaration；PDK 专用器件需按相应模型/符号包处理。
- 不得凭空编造 RNL package definition；新增语义前先查官方标准包。

### 4.2 每个模块的交付
- `schematics/*.sp`：RNL 0.4 源文件；
- 各模块 `schematics/*.svg`：由对应 RNL 源文件生成并提交到 Git 的 SVG；
- `*.md`：拓扑原理、KCL、公式、偏置、适用条件和局限；
- RNL Viewer 链接，使用 GitHub raw 文件打开；
- CI 运行 `rnl check`、`rnl solve`、`rnl render`，将 SVG 提交至对应源文件所在目录，并上传 Artifact。

### 4.3 校验与绘制
使用 RNL core 0.6.3（语言版本 0.4）：
1. `rnl check FILE.sp`；
2. `rnl solve FILE.sp -o DIR`；
3. 对求解后的文件再次 `rnl check`；
4. `rnl render SOLVED_FILE -o SVG_DIR`；
5. 使用 `scripts/rnl_publish_svgs.sh` 将生成结果映射到与源文件同 basename 的文件名；
6. 检查 SVG 的信号流、器件朝向、差分对称性、偏置标签和导线交叉。

如果当前环境没有 RNL CLI 或 CI 结果，不得声称已完成 RNL 校验。

### 4.4 校验状态
- `schematic-source`：已写 RNL/SPICE 源文件；
- `rnl-checked`：RNL check 无 error/violation；
- `rnl-rendered`：已 solve 并导出 SVG；
- `svg-committed`：对应 SVG 已提交到与源文件相同的 `schematics/` 目录；
- `electrically-validated`：另有目标 PDK 仿真证据。

RNL check/render 不等于电气验证。Generic Level-1 model 和 placeholder W/L 只用于绘图/拓扑表达，不用于 PDK sign-off。

## 5. 强制技术规则
- Folded Cascode 本身不等于 Rail-to-Rail Input；必须有互补输入对及电流汇合设计。
- (g_{mn}+g_{mp}) 只是在两组输入对都有效且电流正确汇合时的近似，不代表全 VCM 恒定。
- Class-AB 输出级不保证系统 SR 一定提高；同时检查输出负载电流和第一级补偿电容电流。
- Class-AB 有不同拓扑家族；未确定晶体管级实现前不得混用共源级和源跟随器的增益/偏置公式。
- 不使用跨工艺固定 gm/Id、VDSAT、ID/W 或 W/L。
- 全差分设计分别验证差分主环路、CMFB 环路和偏置/replica 环路。
- 任何未执行的仿真都标记为待验证；不得声称已经通过。
- 更换拓扑后必须重推增益、Rout、极点/零点、偏置和补偿关系。

## 6. 交付格式
规格表、架构图、拓扑假设、RNL 原理图源文件、对应 SVG、Viewer 链接、公式推导、PDK lookup、器件表、偏置表、补偿与 CMFB 说明、仿真矩阵、迭代记录、PVT/Monte Carlo 结果和未解决风险。

## 7. 设计状态
- draft：拓扑和假设尚未完整；
- method：已有设计方法，但没有完整目标 PDK 证据；
- schematic-source：有 RNL/SPICE 源文件；
- rnl-checked：RNL CLI 校验通过；
- rnl-rendered：已求解并渲染 SVG；
- svg-committed：对应 SVG 已提交到与 .sp 源文件相同的 schematics/ 目录；
- validated：精确晶体管级拓扑、PDK 尺寸及可复现仿真均通过；
- post-layout-validated：包含寄生提取的版图后结果通过。
