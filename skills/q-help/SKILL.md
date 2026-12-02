---
name: q-help
description: "回答 qstack 的使用问题：该用哪个技能、怎么开始、任务跑偏了怎么修。输入 /q-help 加问题。"
disable-model-invocation: true
---

# q-help：qstack 使用向导

回答用户关于 qstack 的问题，给出一段可以直接发送的提示词，并链接到答案所在的文件。帮助问题不要直接开始干活。用户问的是怎么用，直接跑一次 qstack 会花真实 token。

"用 qstack 修这个 bug"这类要求工作的消息不是帮助问题。读 `../q-mode/SKILL.md`，按它执行，并提醒一次可以用 `/q-mode` 作为每个任务的入口。

本文件把问题映射到技能。细节以技能文件为准。引用前先读对应文件。

## 先判断需求

从消息和对话推断需求。点名了场景的（"哪个技能审查 PR？"）直接跳到对应章节。仍然不清楚时，问一个多选题，只回答用户选中的部分：

- 安装和开始
- 用 `/q-mode` 开始任务
- 不知道该用哪个技能
- 任务跑偏了
- 想改造 qstack

## 安装和开始

1. 在 qstack 仓库运行 `./scripts/install.sh`，技能软链到 `~/.agents/skills/`。装到其他位置用 `npx skills`。
2. 输入 `/q-help` 查用法，或直接用 `/q-mode` 开始任务。
3. 给一个真实任务，目标写清，完成标准要能通过或失败。

成本：额外开销来自子代理和并行审查。少用 q-arena、q-swarm、q-interrogate，或减少候选和审查者。qstack 不绑定模型；环境支持指定模型时再按角色选，不支持就继承当前模型。

qstack 是纯 skills 目录，任何读取 `SKILL.md` 的 agent 都能用。不同 agent 的工具名和子代理类型不同，技能里写的是通用角色，遇到不支持的参数就继承或降级，并在回复里说明。

## 用 q-mode 开始任务

`/q-mode` 把任务匹配到工作流，把步骤抄进任务清单，按步骤需要调用其他技能。好的提示词写清目标和完成检查，不要手写技能顺序。手写顺序容易漏掉或打乱工作流本来会保留的步骤。需要措辞帮助时读 [`references/prompting.md`](references/prompting.md)。

## 选技能

默认答案是 `/q-mode`，它在步骤需要时运行大多数其他技能。用户想要比工作流更多或更少的东西时，直接点名技能。推荐前先读那个技能，并给一个示例提示词。

| 用户想要 | 技能 |
|---|---|
| 用严格纪律做任何非平凡任务 | [`/q-mode`](../q-mode/SKILL.md) |
| 开始前确认 agent 理解目标和问题 | [`/q-in-your-own-words`](../q-in-your-own-words/SKILL.md) |
| 发送前把提示词改深，不是改大 | [`/q-sharpen`](../q-sharpen/SKILL.md) |
| 学会描述自己在构建什么所需的专业词 | [`/q-reframe`](../q-reframe/SKILL.md) |
| 了解代码现在怎么工作，或新代码该放哪 | [`/q-how`](../q-how/SKILL.md) |
| 了解代码为什么这样设计，或数字从哪来 | [`/q-why`](../q-why/SKILL.md) |
| 平实地理解一个改动或子系统 | [`/q-teach`](../q-teach/SKILL.md) |
| 重建自己在某个主题上的最近工作 | [`/q-recall`](../q-recall/SKILL.md) |
| 接上本次对话自上次发言以来的变化 | [`/q-ketchup`](../q-ketchup/SKILL.md) |
| 知道一个小 diff 在别处可能破坏什么 | [`/q-blast-radius`](../q-blast-radius/SKILL.md) |
| 在跨函数边界的代码前定下类型和模块形状 | [`/q-architect`](../q-architect/SKILL.md) |
| 让多个方案竞争，合并出最好的一个 | [`/q-arena`](../q-arena/SKILL.md) |
| 并行检查多个分片，或让 worker 竞速 | [`/q-swarm`](../q-swarm/SKILL.md) |
| 让不同模型审查 diff 并尝试攻破它 | [`/q-interrogate`](../q-interrogate/SKILL.md) |
| 有便宜的本地测试时先写失败测试 | [`/q-tdd`](../q-tdd/SKILL.md) |
| 对 `.ts` 或 `.tsx` 应用 TypeScript 规则 | [`/q-typescript-best-practices`](../q-typescript-best-practices/SKILL.md) |
| 审查前先清注释 | [`/q-no-comments`](../q-no-comments/SKILL.md) |
| 清掉文字里的 AI 味 | [`/q-unslop`](../q-unslop/SKILL.md) |
| 按标准写文档、RFC、README、PR 描述或提交信息 | [`/q-technical-writing`](../q-technical-writing/SKILL.md) |
| 用普通人话再听一遍上一条回复 | [`/q-bro`](../q-bro/SKILL.md) |
| 给项目生成驱动真实应用的验证技能 | [`/q-create-verification-skill`](../q-create-verification-skill/SKILL.md) |
| 让验证技能和功能地图跟应用保持同步 | [`/q-maintain-verification-skill`](../q-maintain-verification-skill/SKILL.md) |
| 形式化验证竞态、不变量或测试难以覆盖的性质 | [`/q-create-formal-verification-skill`](../q-create-formal-verification-skill/SKILL.md) |
| 形式化验证覆盖的代码变了，判断失败是漂移还是 bug | [`/q-maintain-formal-verification-skill`](../q-maintain-formal-verification-skill/SKILL.md) |
| 把用户看到的状态流转画成经 TLA+ 模型检查的图 | [`/q-statechart`](../q-statechart/SKILL.md) |
| 报告或依赖性能数字前先核验 | [`/q-benchmark-checklist`](../q-benchmark-checklist/SKILL.md) |
| 做大范围、跨领域、无人值守或需要事后审查的改动 | [`/q-figure-it-out`](../q-figure-it-out/SKILL.md) |
| 运行期间保留决策日志，事后审查 | [`/q-show-me-your-work`](../q-show-me-your-work/SKILL.md) |
| 把用户自己的工作习惯变成个人 mode 技能 | [`/q-automate-me`](../q-automate-me/SKILL.md) |
| 把完成任务的教训写回技能 | [`/q-reflect`](../q-reflect/SKILL.md) |
| 让 agent 不在同一个仓库里重复犯错 | [`/q-correct`](../q-correct/SKILL.md) |
| 在 qstack 里找路 | `/q-help` |

相邻目录里没出现在表中的技能，读它的 frontmatter，按 description 路由。`q-principle-*` 是原则，见下方。

容易混淆的选择：

- q-how 讲代码做什么。q-why 讲原因。q-teach 运行其中一个或两个，再把结果讲清楚。
- q-arena 给每个 worker 相同 brief，合并最强的部分。q-swarm 把工作切成切片或竞速，返回一份报告。
- q-interrogate 审查 diff。q-blast-radius 找 diff 之外的破坏，并证明那个让改动安全的事实。
- q-recall 跨最近多段对话重建上下文。q-ketchup 只覆盖本次对话自用户上一条消息以来的变化。
- q-figure-it-out 为没有现成工作流的任务设计一次严格的运行。q-mode 负责匹配现有工作流。

qstack 没有的东西：Cursor 专属的 `setup-pstack`、`make-bot-ui`、`ketchup-video`、automations 和评论审查 agent 没有移植。需要时按 qstack 的通用技能组合实现。

## 工作流与原则

工作流是 `q-mode` 内部的步骤清单，不是独立技能，所以没有斜杠命令。在 `q-mode` 里描述任务就会选中一个。工作流列表见 `../q-mode/SKILL.md` 的"工作流"表。

原则是一条规则一个技能，`q-mode` 会读它们并在回复里点名。用户很少直接调用。它们通常以名字出现，比如"应用修根因，给我看真实输出"。输入 `/q-principle-<名称>` 仍然可以按需加载。24 条原则的索引在 `../q-mode/SKILL.md`。

## 任务跑偏了

| 症状 | 修法 |
|---|---|
| 入口几轮后不生效了 | 每个新任务重新输入 `/q-mode`，或把它作为持续模式。 |
| 一个问题被当成上一个任务的下一步 | 说"新任务"，或说明这轮不需要入口。 |
| 并行代理互相覆盖 | 给每个代理独立 worktree，或改用串行分片。 |
| 运行成本超出预期 | 少用 arena/swarm/interrogate，减少候选和审查者，机械工作交给便宜模型。 |
| 技能没有自动触发 | qstack 的技能默认手动调用。直接输入命令，或让 `/q-mode` 路由。 |
| 隔夜运行有动作但没完成 | 完成判据要能通过或失败，不能是时长。见 `references/prompting.md`。 |
| 回复用"构建通过"宣称成功 | 要求真实命令、流程、存储值或 profile。这是 prove-it-works 原则。 |

## 改造 qstack

- [`/q-automate-me`](../q-automate-me/SKILL.md) 从用户自己的历史生成个人 mode 技能，和 `/q-mode` 并用。
- [`/q-reflect`](../q-reflect/SKILL.md) 在一次会话后把教训变成用户批准的技能修改。
- [`/q-correct`](../q-correct/SKILL.md) 把仓库里反复出现的错误变成结构约束。
- 技能行为不对时，在单独的提交里修技能，不要混进功能改动。

## 回复

先给答案。最多给一个代码块里的示例提示词，能套用时从 [`references/recipes.md`](references/recipes.md) 改写，然后给对应文件的链接。除非用户要求完整地图，否则保持简短。
