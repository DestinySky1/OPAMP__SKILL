# OPAMP__SKILL

面向模拟集成电路设计的模块化 AI Skill 仓库。采用“公共设计方法 + 拓扑专项模块 + 仿真证据闭环”的结构。

## 本次更新

- 将 Folded-Cascode 从模板升级为独立的 **Rail-to-Rail 输入 Folded-Cascode 第一级设计方法模块**。
- 完善 **Class-AB 第二级**：明确共源推挽与源跟随推挽的拓扑区别，增加有效跨导定义、偏置、Replica Bias、输出电流、SR、补偿与环路验证要求。
- 更新拓扑注册表和根入口路由。
- 保留现有 core、40 nm reference case、compensation、CMFB、scripts 和 templates，不覆盖原有参考案例。

## 当前模块状态

| 模块 | 状态 | 说明 |
|---|---|---|
| gm/Id 通用方法 | 可用 | PDK 单管表征、查表和尺寸映射 |
| Telescopic 第一级 | 参考案例 | 依赖案例工艺条件 |
| Folded-Cascode 第一级 | design-method | 互补输入对、constant-gm、电流汇合和折叠增益；尚非 PDK validated |
| 普通共源第二级 | 参考案例 | 两级 OTA 基线 |
| Class-AB 第二级 | design-method | 拓扑家族、偏置、有效 gm、输出电流与稳定性方法；需选定具体晶体管电路后验证 |
| Miller 补偿 | reference-method | 需按实际级间模型重推 |
| CMFB | method | 差模与共模环路独立验证 |

## 目录结构

```text
OPAMP__SKILL/
├── SKILL.md
├── core/
├── topologies/
│   ├── registry.yaml
│   ├── first_stage/
│   │   ├── telescopic.md
│   │   └── folded_cascode.md
│   └── second_stage/
│       ├── common_source.md
│       └── class_ab.md
├── compensation/
├── cmfb/
├── references/
├── scripts/
└── templates/
```

## 使用方式
1. 读取根目录 SKILL.md。
2. 按 registry.yaml 加载需要的 topology。
3. 使用 core 中的 gm/Id、尺寸、仿真和迭代方法。
4. 依据真实晶体管级拓扑重推小信号模型。
5. 只有具备目标 PDK 仿真证据后，才将模块标记为 validated。

## 技术边界
Rail-to-Rail Input 来自互补输入对及其共模控制，不是 Folded Cascode 的固有属性。Class-AB 输出电流能力也不等同于系统 SR。Class-AB 有多种拓扑，偏置和增益公式不能跨拓扑照搬。

原始用户教材/讲义的页码索引见 references/README.md。版权受限 PDF 和 PDK 文件不随仓库重新分发。
