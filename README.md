# qstack

qstack 是一套中文 agent 工程技能，改编自 [pstack](https://github.com/cursor/plugins/tree/main/pstack)。pstack 由 Lauren Tan（poteto）编写，用一组短技能约束 agent 的工程行为：少写、写对、可验证。qstack 保留它的核心原则和工作流，把内容改写为中文，去掉 Cursor 专属的模型配置、插件机制和自动化。

## 包含什么

24 条原则，32 个技能。

**入口与帮助**

| 技能 | 用途 |
|---|---|
| [q-mode](skills/q-mode/SKILL.md) | 把任务匹配到工作流，调度其余技能 |
| [q-help](skills/q-help/SKILL.md) | 回答 qstack 用法问题，指到具体技能 |

**理解与调查**

| 技能 | 用途 |
|---|---|
| [q-how](skills/q-how/SKILL.md) / [q-why](skills/q-why/SKILL.md) | 解释代码如何工作 / 为什么这样设计 |
| [q-teach](skills/q-teach/SKILL.md) | 把系统或改动讲明白 |
| [q-recall](skills/q-recall/SKILL.md) | 从对话记录和共享记录重建最近上下文 |
| [q-ketchup](skills/q-ketchup/SKILL.md) | 接上本次对话自上次发言以来的变化 |
| [q-in-your-own-words](skills/q-in-your-own-words/SKILL.md) | 用自己的话复述目标和问题 |
| [q-bro](skills/q-bro/SKILL.md) | 用普通人话复述上一条消息 |

**设计与实现**

| 技能 | 用途 |
|---|---|
| [q-architect](skills/q-architect/SKILL.md) / [q-tdd](skills/q-tdd/SKILL.md) | 先定类型和边界 / 先写失败测试 |
| [q-arena](skills/q-arena/SKILL.md) / [q-swarm](skills/q-swarm/SKILL.md) | 多方案竞争 / 并行分片 |
| [q-figure-it-out](skills/q-figure-it-out/SKILL.md) | 没有现成工作流时设计可审计的运行 |

**审查与验证**

| 技能 | 用途 |
|---|---|
| [q-interrogate](skills/q-interrogate/SKILL.md) | 多审查者对抗审查，只保留运行证明的发现 |
| [q-blast-radius](skills/q-blast-radius/SKILL.md) | 找 diff 之外的影响面并证明安全事实 |
| [q-no-comments](skills/q-no-comments/SKILL.md) | 审查前清理注释 |
| [q-benchmark-checklist](skills/q-benchmark-checklist/SKILL.md) | 报告性能数字前核验 |
| [q-create-verification-skill](skills/q-create-verification-skill/SKILL.md) / [q-maintain-verification-skill](skills/q-maintain-verification-skill/SKILL.md) | 生成和维护项目验证技能与功能地图 |
| [q-create-formal-verification-skill](skills/q-create-formal-verification-skill/SKILL.md) / [q-maintain-formal-verification-skill](skills/q-maintain-formal-verification-skill/SKILL.md) | 生成和维护形式化验证 |
| [q-statechart](skills/q-statechart/SKILL.md) | TLA+ 模型检查并画成 Mermaid 状态图 |

**写作与提示词**

| 技能 | 用途 |
|---|---|
| [q-unslop](skills/q-unslop/SKILL.md) | 去掉文字里的 AI 味 |
| [q-technical-writing](skills/q-technical-writing/SKILL.md) | Diátaxis + Google 文风 + STE + Global English |
| [q-sharpen](skills/q-sharpen/SKILL.md) / [q-reframe](skills/q-reframe/SKILL.md) | 把提示词改深 / 学会专业词 |
| [q-typescript-best-practices](skills/q-typescript-best-practices/SKILL.md) | TypeScript 类型和边界规则 |

**过程与沉淀**

| 技能 | 用途 |
|---|---|
| [q-show-me-your-work](skills/q-show-me-your-work/SKILL.md) | 保留可审查的 TSV 决策轨迹 |
| [q-correct](skills/q-correct/SKILL.md) | 让重复错误无法再发生 |
| [q-reflect](skills/q-reflect/SKILL.md) | 把本次经验写回技能 |
| [q-automate-me](skills/q-automate-me/SKILL.md) | 把工作习惯变成个人 mode 技能 |

原则按组排列：

- **核心**：偷懒协议、基础先行、从第一性原理重新设计、攻击前提、先减后加、最小化读者负载、面向结果执行、体验优先、穷尽设计空间、造杠杆
- **架构**：领域建模、边界纪律、类型系统纪律、操作幂等、迁移调用方再删旧 API、先隔离再串行化共享状态
- **验证**：证明它能工作、修根因、可验证单元排序、测行为不测实现、解释这个数字
- **委托**：守住上下文窗口、不阻塞在人身上
- **元**：把经验编码进结构

每条的完整规则在 `skills/q-principle-<名称>/SKILL.md`。

## 安装

qstack 是纯 skills 目录，不依赖插件机制。任何从技能目录读取 `SKILL.md` 的 agent 都可以用。

```bash
./scripts/install.sh
```

脚本把 `skills/q-*` 软链到 `~/.agents/skills/`。这是 qstack 唯一支持的安装位置。需要安装到其他位置时，用 `npx skills` 管理。

移除：

```bash
find ~/.agents/skills -maxdepth 1 -type l -name 'q-*' -delete
```

只删除软链，不会动真实目录和其他技能。

## 使用

主入口：

```
/q-mode 修复这个 PR 里的滚动漂移，先复现再改。
```

`q-mode` 会匹配工作流，调度 `q-how`、`q-architect`、`q-tdd`、`q-interrogate` 等技能，并按原则索引检查工作质量。内置工作流：调查、修 bug、功能、重构、审查、收尾。

也可以单独调用：

```
/q-help 审查 PR 该用哪个技能？
/q-how 我们的取消流程是怎么工作的？
/q-why 这个开关为什么还没开？
/q-teach 给我讲明白这个同步层。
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
- 技能自带的 `references/`、`scripts/` 和示例随技能目录一起安装。删除技能时整目录移除。

## 与 pstack 的差异

- 通用技能已全部移植。只排除 Cursor 专属内容：`setup-pstack`、`make-bot-ui`、`ketchup-video`、automations/benny、`poteto-agent` 和 comment-sicko。
- `q-no-comments` 用内联审查 brief 替代 Comment Sicko。`q-statechart` 的 TypeScript 脚本和测试语料原样移植，包名改为 `@qstack/statechart`。
- `q-mode` 保留五个核心工作流：调查、修 bug、功能、重构、审查。依赖特定平台发布流程的 playbook（shipping、autopilot、babysit 等）没有移植；大范围或无人值守工作改用 `q-figure-it-out`。
- `q-unslop` 在 pstack 的通用规则之外，增加了中文 AI 味规则。
- 技能统一加 `q-` 前缀，作为纯 skills 目录可与其他来源共存。

## 来源与许可

qstack 改编自 [pstack](https://github.com/cursor/plugins/tree/main/pstack)，原作者 Lauren Tan，MIT 许可。原始版权声明保留在 [LICENSE](LICENSE)。

dbskill 只作为组织方式的参考，未复制其内容。

## 后续

- 用 `q-mode`、`q-reflect`、`q-correct` 在真实项目里跑几轮，按反馈调整措辞和路由。
- `q-statechart` 的脚本与测试语料来自 pstack，上游更新时同步并重跑测试。
- 不计划移植 Cursor 专属技能；需要时用通用技能组合实现。
