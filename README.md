# OPAMP__SKILL

面向模拟集成电路设计的模块化 AI Skill 仓库。目标是把运放设计从单一电路流程扩展为可组合、可复用、可审查的 Analog IC Design Framework。

## 设计原则

1. **通用方法与拓扑知识分离**：gm/Id、器件表征、尺寸计算、仿真和迭代属于通用核心；Telescopic、Folded Cascode、Common-Source、Class-AB 等属于拓扑模块。
2. **按需加载**：AI 根据用户指定的第一级、第二级、补偿和 CMFB 结构，只读取相关模块。
3. **公式随拓扑变化**：替换某一级拓扑后，必须重新建立该级的小信号模型、增益、极点、零点和偏置关系，禁止机械复用旧公式。
4. **PDK 数据优先**：gm/Id、ID/W、gm/gds、fT 和寄生电容必须来自目标 PDK 的仿真表征，不得编造。
5. **仿真证据闭环**：每次迭代记录问题、诊断、修改、预期影响和实际结果。
6. **差模与共模分开验证**：全差分电路必须分别验证差模信号环路和 CMFB 环路。

## 当前模块状态

| 模块 | 状态 | 说明 |
|---|---|---|
| gm/Id 通用方法 | 可用 | PDK 单管表征、查表和尺寸映射 |
| Telescopic 第一级 | 参考案例模块 | 基于用户提供的 40 nm 设计资料整理 |
| 普通共源第二级 | 参考案例模块 | 适用于初始两级 OTA 基线 |
| Class-AB 第二级 | 设计方法模块 | 提供架构选择、偏置、等效跨导和验证流程；具体晶体管实现仍需按选定拓扑补充 |
| Miller 补偿 | 通用初始模型 | 需按实际级间节点和输出级重推 |
| 连续时间 CMFB | 方法模块 | 独立共模环路 |
| 开关电容 CMFB | 方法模块 | 采样、电荷分享和时钟相关验证 |
| Folded Cascode | 模板 | 尚未填入完整推导 |

## 目录结构

~~~text
OPAMP__SKILL/
├── SKILL.md
├── core/
│   ├── 01_specification.md
│   ├── 02_gmid_characterization.md
│   ├── 03_device_sizing.md
│   └── 04_simulation_and_iteration.md
├── topologies/
│   ├── registry.yaml
│   ├── first_stage/
│   │   ├── telescopic.md
│   │   └── folded_cascode.template.md
│   └── second_stage/
│       ├── common_source.md
│       └── class_ab.md
├── compensation/
│   └── miller.md
├── cmfb/
│   ├── continuous_time.md
│   └── switched_capacitor.md
├── templates/
│   ├── topology_module_template.md
│   ├── design_spec.yaml
│   └── iteration_log.csv
├── scripts/
│   └── two_stage_ota_estimator.py
└── references/
    └── README.md
~~~

## 使用方式

1. 将本仓库作为 AI Agent 的 Skill/知识库加载。
2. AI 首先读取根目录 SKILL.md。
3. 用户提供工艺、PDK、指标和拓扑偏好。
4. AI 读取拓扑注册表，按需加载相关拓扑模块。
5. AI 使用 core 中的通用设计流程完成指标分析、gm/Id 尺寸设计和仿真迭代。
6. 若增加新拓扑，按 templates/topology_module_template.md 创建模块，并更新 topologies/registry.yaml。

## 当前版本的边界

本仓库目前整理了用户提供资料中与两级全差分 OTA 相关的设计方法，并补充了 Class-AB 第二级的通用设计框架。Class-AB 有多种电路实现，当前文档不把某一种偏置或小信号公式宣称为所有 Class-AB 的通用模型。完整晶体管级实现必须在确定具体拓扑和 PDK 后完成。

原始 PDF 尚未作为二进制文件提交到本仓库；参考资料名称、页码索引见 references/README.md。
