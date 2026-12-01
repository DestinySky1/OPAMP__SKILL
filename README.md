# OPAMP__SKILL

面向模拟集成电路设计的模块化 AI Skill 仓库。采用“公共设计方法 + 拓扑专项模块 + RNL 原理图 + SVG 交付 + 仿真证据闭环”的结构。

## RNL 原理图与 SVG

所有拓扑和独立电路功能模块统一使用 **Rich Netlist Language（RNL）0.4**：
- SPICE netlist 定义真实器件和电气连接；
- RNL 注释定义符号、布局、器件结构和导线；
- RNL Viewer 可交互查看原理图；
- RNL core 0.6.3 执行 check、solve、render；
- 生成的 SVG 原理图作为正式文件提交到 各模块自己的 `schematics/` 目录，不是仅保存在 CI Artifact；
- GitHub Actions 在 main 分支更新原理图后自动刷新并提交 SVG，同时保留 Artifact 下载。

原理图索引、SVG 预览和在线 Viewer 链接见 [schematics/README.md](schematics/README.md)，RNL 使用规范见 [references/rnl.md](references/rnl.md)。

## 原理图覆盖清单

| 模块 | RNL 源文件 | 已发布 SVG |
|---|---|---|
| Telescopic | `topologies/first_stage/schematics/telescopic_ota.sp` | `topologies/first_stage/schematics/first_stage/telescopic_ota.svg` |
| NMOS-input Folded Cascode | `topologies/first_stage/schematics/folded_cascode_nmos_input.sp` | `topologies/first_stage/schematics/first_stage/folded_cascode_nmos.svg` |
| Rail-to-Rail Folded Cascode | `topologies/first_stage/schematics/rail_to_rail_folded_cascode.sp` | `topologies/first_stage/schematics/first_stage/rail_to_rail_folded_cascode.svg` |
| Common Source | `topologies/second_stage/schematics/common_source_diff.sp` | `topologies/first_stage/schematics/second_stage/common_source.svg` |
| Class-AB common-source | `topologies/second_stage/schematics/class_ab_common_source.sp` | `topologies/first_stage/schematics/second_stage/class_ab_common_source.svg` |
| Class-AB source follower | `topologies/second_stage/schematics/class_ab_source_follower.sp` | `topologies/first_stage/schematics/second_stage/class_ab_source_follower.svg` |
| Class-AB replica branch | `topologies/second_stage/schematics/class_ab_replica_branch.sp` | `topologies/first_stage/schematics/second_stage/class_ab_replica_branch.svg` |
| Source Follower | `topologies/second_stage/schematics/source_follower_buffer.sp` | `topologies/first_stage/schematics/second_stage/source_follower.svg` |
| Miller Rz-Cc | `compensation/schematics/miller_rc_diff.sp` | `topologies/first_stage/schematics/compensation/miller_rc_diff.svg` |
| Continuous-Time CMFB | `cmfb/schematics/continuous_time_cmfb.sp` | `topologies/first_stage/schematics/cmfb/continuous_time_cmfb.svg` |
| Switched-Capacitor CMFB | `cmfb/schematics/switched_capacitor_cmfb.sp` | `topologies/first_stage/schematics/cmfb/switched_capacitor_cmfb.svg` |

## 当前模块状态

| 模块 | 状态 | 说明 |
|---|---|---|
| gm/Id 通用方法 | 可用 | PDK 单管表征、查表和尺寸映射 |
| Telescopic 第一级 | reference-case + RNL schematic + SVG | 通用参考拓扑，不等于目标 PDK 验证 |
| Folded-Cascode 第一级 | design-method + RNL schematic + SVG | 传统折叠级和互补 Rail-to-Rail current-summing core |
| 普通共源第二级 | reference-case + RNL schematic + SVG | PMOS 共源 / NMOS 电流源负载 |
| Class-AB 第二级 | design-method + 3 RNL schematics + SVG | 区分共源推挽、源跟随推挽和 replica branch |
| Source Follower | reference-method + RNL schematic + SVG | NMOS 源跟随缓冲器 |
| Miller 补偿 | reference-method + RNL schematic + SVG | 串联 Rz-Cc 网络 |
| CMFB | method + 2 RNL schematics + SVG | 连续时间检测器和 SC 采样/电荷共享检测器 |

## 目录结构

```text
OPAMP__SKILL/
├── SKILL.md
├── core/
├── topologies/
│   ├── registry.yaml
│   ├── first_stage/
│   └── second_stage/
├── compensation/
├── cmfb/
├── schematics/
│   └── README.md
├── topologies/
│   ├── first_stage/schematics/*.sp + *.svg
│   └── second_stage/schematics/*.sp + *.svg
├── compensation/schematics/*.sp + *.svg
├── cmfb/schematics/*.sp + *.svg
├── references/
├── scripts/
│   ├── rnl_check_all.sh
│   └── rnl_publish_svgs.sh
└── templates/
```

## 使用方式
1. 读取根目录 SKILL.md。
2. 按 registry.yaml 加载需要的 topology。
3. 阅读拓扑 Markdown、对应 RNL/SPICE 源文件和 各模块自己的 `schematics/` 目录 中的 SVG。
4. 在 RNL Viewer 中检查原理图，或使用 RNL CLI 执行 check/solve/render。
5. 使用 core 中的 gm/Id、尺寸、仿真和迭代方法。
6. 只有具备目标 PDK 仿真证据后，才将模块标记为 validated。

## 技术边界

RNL 原理图中的 generic Level-1 MOS model 和 W/L 是为了表达拓扑连接和绘图，不代表特定工艺器件参数。RNL check/render 证明网表和图纸描述可解析，不证明电路性能。CMFB SC 文件是采样/电荷共享检测前端；Class-AB replica 文件是复制输出支路，误差放大器和偏置伺服仍需单独实现。

Rail-to-Rail Input 来自互补输入对及其共模控制，不是 Folded Cascode 的固有属性。Class-AB 输出电流能力也不等同于系统 SR。Class-AB 有多种拓扑，偏置和增益公式不能跨拓扑照搬。

原始用户教材/讲义的页码索引见 references/README.md。版权受限 PDF 和 PDK 文件不随仓库重新分发。
