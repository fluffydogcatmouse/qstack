# qstack

qstack 是一套中文 agent 工程技能，改编自 [pstack](https://github.com/cursor/plugins/tree/main/pstack)。pstack 由 Lauren Tan（poteto）编写，用一组短技能约束 agent 的工程行为：少写、写对、可验证。qstack 保留它的核心原则和工作流，把内容改写为中文，去掉 Cursor 专属的模型配置、插件机制和自动化。

## 包含什么

24 条原则，10 个技能。

| 类别 | 技能 | 用途 |
|---|---|---|
| 入口 | [q-mode](skills/q-mode/SKILL.md) | 把任务匹配到工作流，调度其余技能 |
| 理解 | [q-how](skills/q-how/SKILL.md) / [q-why](skills/q-why/SKILL.md) | 解释代码如何工作 / 为什么这样设计 |
| 设计 | [q-architect](skills/q-architect/SKILL.md) / [q-tdd](skills/q-tdd/SKILL.md) | 先定类型和边界 / 先写失败测试 |
| 审查与并行 | [q-interrogate](skills/q-interrogate/SKILL.md) / [q-swarm](skills/q-swarm/SKILL.md) / [q-arena](skills/q-arena/SKILL.md) | 对抗审查 / 并行分片 / 多方案竞争 |
| 写作 | [q-unslop](skills/q-unslop/SKILL.md) | 去掉文字里的 AI 味 |
| 沉淀 | [q-reflect](skills/q-reflect/SKILL.md) | 把本次经验写回技能 |

原则按组排列：

- **核心**：偷懒协议、基础先行、从第一性原理重新设计、攻击前提、先减后加、最小化读者负载、面向结果执行、体验优先、穷尽设计空间、造杠杆
- **架构**：领域建模、边界纪律、类型系统纪律、操作幂等、迁移调用方再删旧 API、先隔离再串行化共享状态
- **验证**：证明它能工作、修根因、可验证单元排序、测行为不测实现、解释这个数字
- **委托**：守住上下文窗口、不阻塞在人身上
- **元**：把经验编码进结构

每条的完整规则在 `skills/q-principle-<名称>/SKILL.md`。

## 安装

qstack 是纯 skills 目录，不依赖插件机制。任何从技能目录读取 `SKILL.md` 的 agent 都可以用。

Claude Code：

```bash
./scripts/install.sh
```

脚本把 `skills/q-*` 软链到 `~/.claude/skills/`。目标目录可以用 `QSTACK_SKILLS_DIR` 覆盖：

```bash
QSTACK_SKILLS_DIR=/path/to/skills ./scripts/install.sh
```

卸载：

```bash
./scripts/install.sh uninstall
```

卸载只删除指向本仓库的软链，不会动其他技能。

## 使用

主入口：

```
/q-mode 修复这个 PR 里的滚动漂移，先复现再改。
```

`q-mode` 会匹配工作流，调度 `q-how`、`q-architect`、`q-tdd`、`q-interrogate` 等技能，并按原则索引检查工作质量。

也可以单独调用：

```
/q-how 我们的取消流程是怎么工作的？
/q-why 这个开关为什么还没开？
/q-architect 先把这个插桩的类型和边界定下来。
/q-interrogate 审查当前分支的 diff。
/q-unslop 把这段说明改干净。
```

`/q-reflect` 在一项长任务结束后用，把这次学到的经验写回对应的技能。

## 设计约定

- 目录名、frontmatter 的 `name` 使用 `q-` 前缀加小写 kebab-case。中文只出现在 description 和正文。
- 每个技能一个 `SKILL.md`。原则单独成技能，供其他技能按相对路径引用。
- 默认 `disable-model-invocation: true`，由用户或 `q-mode` 显式调用，避免技能在无关任务里自动触发。
- 不绑定模型或 agent 厂商。需要并行、分工或多方案时，写清角色；环境不支持指定模型就继承当前模型。
- 所有技能正文用中文；代码、命令、类型名、专有名词保持原文。

## 与 pstack 的差异

- 去掉 Cursor 专属内容：模型规则文件、`poteto-agent`、bugbot、automations、`cursor-team-kit` 的 `/deslop` 和 `control-ui`。
- `q-mode` 只保留五个核心工作流：调查、修 bug、功能、重构、审查。依赖特定平台发布流程的 playbook（shipping、autopilot、babysit 等）没有移植。
- `q-unslop` 在 pstack 的通用规则之外，增加了中文 AI 味规则。
- 技能统一加 `q-` 前缀，作为纯 skills 目录可与其他来源共存。
- 未移植的技能：`technical-writing`、`ketchup`、`recall`、`statechart`、形式化验证、`figure-it-out` 等。后续按实际需要加入。

## 来源与许可

qstack 改编自 [pstack](https://github.com/cursor/plugins/tree/main/pstack)，原作者 Lauren Tan，MIT 许可。原始版权声明保留在 [LICENSE](LICENSE)。

dbskill 只作为组织方式的参考，未复制其内容。

## 后续

- 第二批候选：`q-blast-radius`、`q-benchmark-checklist`、`q-correct`、`q-show-me-your-work`、`q-technical-writing`。
- 为 `q-mode` 补更多工作流，但只在有真实使用需求时加。
- 用 `q-reflect` 在实际项目里跑几轮，再调整原则和技能的措辞。
