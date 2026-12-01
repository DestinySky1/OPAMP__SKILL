---
name: analog-ic-design-framework
description: Modular CMOS analog IC design workflow using gm/Id, topology-specific derivations, biasing, compensation, CMFB, Cadence simulation and evidence-based optimization.
version: 1.1.0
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
5. compensation/ 和 cmfb/ 中实际使用的模块；
6. 仿真阶段读取 core/04_simulation_and_iteration.md。

拓扑路由：
- Rail-to-Rail 输入 + Folded-Cascode 第一级：topologies/first_stage/folded_cascode.md
- Class-AB 第二级：topologies/second_stage/class_ab.md
- Telescopic 第一级：topologies/first_stage/telescopic.md
- 普通共源第二级：topologies/second_stage/common_source.md

## 3. 默认两级全差分设计路径
1. 分解输入共模、输出摆幅、负载、Gain、GBW、PM、SR、THD、功耗和 PVT 指标。
2. 检查电压余量、电流预算和功耗可行性。
3. 使用目标 PDK 建立 NMOS/PMOS gm/Id lookup tables。
4. 独立设计并验证第一级。
5. 独立设计并验证第二级。
6. 依据真实两级小信号模型设计补偿。
7. 设计并独立验证 CMFB 和 Class-AB bias loop。
8. 集成后执行 DC、AC、STB、Transient、Noise、Swing、PVT 和 Monte Carlo。
9. 按模板记录器件、偏置、仿真和迭代证据。

## 4. 强制技术规则
- Folded Cascode 本身不等于 Rail-to-Rail Input；必须有互补输入对及电流汇合设计。
- (g_{mn}+g_{mp}) 只是在两组输入对都有效且电流正确汇合时的近似，不代表全 VCM 恒定。
- Class-AB 输出级不保证系统 SR 一定提高；同时检查输出负载电流和第一级补偿电容电流。
- Class-AB 有不同拓扑家族；未确定晶体管级实现前不得混用共源级和源跟随器的增益/偏置公式。
- 不使用跨工艺固定 gm/Id、VDSAT、ID/W 或 W/L。
- 全差分设计分别验证差分主环路、CMFB 环路和偏置/replica 环路。
- 任何未执行的仿真都标记为待验证；不得声称已经通过。
- 更换拓扑后必须重推增益、Rout、极点/零点、偏置和补偿关系。

## 5. 交付格式
规格表、架构图、拓扑假设、公式推导、PDK lookup、器件表、偏置表、补偿与 CMFB 说明、仿真矩阵、迭代记录、PVT/Monte Carlo 结果和未解决风险。

## 6. 设计状态
- draft：拓扑和假设尚未完整；
- method：已有设计方法，但没有完整目标 PDK 证据；
- validated：精确晶体管级拓扑、PDK 尺寸及可复现仿真均通过；
- post-layout-validated：包含寄生提取的版图后结果通过。
