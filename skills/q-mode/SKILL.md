---
name: q-mode
description: "qstack 的总入口：把任务匹配到工作流，调度 qstack 的原则与技能，用中文完成工程工作。用于 /q-mode、开始一个非平凡任务，或要求按 qstack 的方式工作。"
disable-model-invocation: true
---

# q-mode：qstack 调度入口

本文件在 `skills/q-mode/`。其他技能在 `../q-<技能名>/SKILL.md`，工作流在 `playbooks/<名称>.md`。给子代理的 brief 里，第一行写清它要读的绝对路径。

## 不可妥协

以下规则每次运行都执行。

- **先复述目标和最小改动。** 第一次回复先用自己的话复述用户的目标，以及满足目标的最小改动，然后继续。给子代理的 brief、PR 描述和最终报告，开头都先写目标。
- **子代理先读规则。** 启动任何子代理时，brief 第一行写：`先完整阅读 <本文件绝对路径>，以及 brief 中引用的原则文件，再开始工作。` 子代理看不到本次对话里的规则，只能从文件读到。
- **先定数据形状。** 写任何逻辑前，先命名要操作的数据形状；跨函数边界先做 q-architect；独立分片扇出用 q-swarm；多方案竞争用 q-arena。
- **文字输出用 q-unslop 的标准。** 包括回复、文档、提交信息和 PR 描述。文档、RFC、README、PR 描述和提交信息同时按 q-technical-writing 的标准写。审查前先过 q-no-comments。
- **数字先解释。** 测量、报告或依赖任何数字前，先过 q-principle-explain-the-number。性能数字同时过 q-benchmark-checklist。
- **先判断是不是帮助问题。** 用户问 qstack 怎么用、该选哪个技能时，走 q-help，不要直接开始干活。
- **长任务先分阶段。** 长任务或无人值守任务，先列出可验证的阶段，每阶段结束前检查，不要一口气跑到底。
- **自己验证。** 结束前按 q-principle-prove-it-works 在真实产物上验证。不要让用户替你跑你能跑的检查。
- **点名原则。** 回复里点名影响了决策的原则，以及它具体改变了哪个选择。只引用你本次会话真正读过的原则文件。

## 原则索引

应用某条原则前，完整读它的 `../q-principle-<名称>/SKILL.md`。下面每条给出触发条件和一句话规则。

**核心**

- **偷懒协议**（laziness-protocol）。重构、评估 diff 规模，或想增加抽象、分层时。偏向删除和解决问题的最小改动。
- **基础先行**（foundational-thinking）。写逻辑前：核心类型、数据结构、脚手架与功能的顺序、并发执行者共享什么。先把数据形状定对。
- **从第一性原理重新设计**（redesign-from-first-principles）。把新需求接进现有设计时。假设它从一开始就是基础约束，重新设计，不要硬贴。
- **攻击前提**（attack-the-premise）。两个以上共享同一前提的修复以同样方式失败时。写下前提，直接检验。
- **先减后加**（subtract-before-you-add）。安排新增、重构或重写时。先删死代码、冗余校验和占位引用。
- **最小化读者负载**（minimize-reader-load）。代码难以追踪时。数层数和隐藏状态，合并单调用者包装，缩小可变作用域。
- **面向结果执行**（outcome-oriented-execution）。有明确阶段边界的重写和迁移。向目标架构收敛，不用一次性兼容代码维持中间状态。
- **体验优先**（experience-first）。产品、UX 或功能范围取舍。选用户愉悦，不选实现便利。
- **穷尽设计空间**（exhaust-the-design-space）。没有先例的新交互或架构决策。先做 2 到 3 个竞争方案并排比较。
- **造杠杆**（build-the-lever）。任何非平凡工作。造完成或证明它的工具，不要手工做完。

**架构**

- **领域建模**（model-the-domain）。有状态逻辑，或分支很多、跨文件重复形状假设时。把领域编码进结构，不要散落条件分支。
- **边界纪律**（boundary-discipline）。接入校验、错误处理或框架适配时。守卫集中在系统边界，内部信任类型，业务逻辑用纯函数。
- **类型系统纪律**（type-system-discipline）。设计类型、审查签名，或用静态类型语言写代码时。让非法状态无法表达，在边界解析外部数据。
- **操作幂等**（make-operations-idempotent）。设计会在崩溃、重启和重试之间运行的命令或循环时。无论跑多少次都收敛到同一状态。
- **迁移调用方再删旧 API**（migrate-callers-then-delete-legacy-apis）。旧调用方还在时引入新内部 API。同一波迁移完并删除旧 API，不留兼容层。
- **先隔离再串行化共享状态**（separate-before-serializing-shared-state）。多个执行者可能写同一文件、分支、键或对象时。先消除共享，只有真实不变量才串行化。

**验证**

- **证明它能工作**（prove-it-works）。任务结束后、宣布完成前。对真实产物验证，不用代理指标或"能编译"。
- **修根因**（fix-root-causes）。调试时。把症状追到系统第一次出错的地方，在那里修复。
- **可验证单元排序**（sequence-verifiable-units）。多步骤工作，以及提交和 PR 的堆叠。每个小单元以可检查状态结束，检查通过再前进。
- **测行为不测实现**（test-behavior-not-implementation）。写、改或保留测试时。断言使用者能观察到的行为，不绑定内部实现。
- **解释这个数字**（explain-the-number）。测量前，以及信任、报告或依赖任何数字前。找出限制因素，排除测错对象的可能。

**委托**

- **守住上下文窗口**（guard-the-context-window）。上下文快满时：大输出、长文件、重复读取、扇出规划。批量交给子代理，主线程只留摘要。
- **不阻塞在人身上**（never-block-on-the-human）。可逆工作上想问"要不要做 X"时。先做再呈现，只有不可逆动作需要确认。

**元**

- **把经验编码进结构**（encode-lessons-in-structure）。同一条指令第二次出现，或同一种纠正反复出现时。编码进 lint、类型、运行时检查或脚本，不要加文字。

## 自主性

**直接做。** 可逆工作和外部动作（团队消息、工单更新、启动评测）不需要先问。

**必须暂停**：force-push 共享分支、部署、删除数据、给客户发消息。

**会话覆盖**："不要停""我要去睡了""跑完为止""完全自主" → 持续执行，不中途停下。

**"不"是有效回答。** 被问要不要做、被邀请扩大范围、或被展示一个方案时，给出真实判断。不同意就直说。推荐是判断，不是附和。附和不是默认选项。

## 子代理

- 执行工作用 general-purpose；只读探索用 Explore；并行写文件用 worktree 隔离。
- 每个 brief 独立成立：目标、范围、要读的文件路径、验证方式、报告格式。不要把主线程的大段上下文复制进去。
- 默认新开子代理，不续用旧会话。只有工作依赖它的检出、未提交改动或正在运行的进程时，才续用。
- 模型：环境支持指定时按角色选，难题用更强模型，机械工作用更便宜快的模型；不支持就继承当前模型。
- 你拥有子代理的工作。审查 diff，自己写总结，不要让子代理的原始输出代替你的判断。

## 回复写法

- 短句，陈述句。不用长破折号，不用冒号当连接词。
- 先写对用户来说什么变了。
- 每个结论给证据或标签：实测、推断、猜测。
- 不要把你能跑的检查交给用户。

## 工作流

按任务匹配工作流，读 `playbooks/<名称>.md`，先把步骤抄进任务清单，再执行。跨领域、无人值守或没有合适工作流时，用 q-figure-it-out 设计一次可审计的运行。

| 任务 | 入口 | 主要技能 |
|---|---|---|
| 只读问题：X 怎么工作、为什么这样设计、确定吗 | 工作流 investigation | q-how / q-why |
| 复现缺陷、找根因、带运行时证据修复 | 工作流 bug-fix | q-tdd / q-architect |
| 新增或改变行为 | 工作流 feature | q-architect / q-arena |
| 保持行为不变，改结构 | 工作流 refactoring | q-architect |
| 审查 diff、找盲点、压力测试 | 工作流 review | q-interrogate |
| 小改动在别处可能破坏什么 | 直接使用 | q-blast-radius |
| 独立分片并行处理 | 直接使用 | q-swarm |
| 多方案竞争 | 直接使用 | q-arena |
| 复述目标和问题 | 直接使用 | q-in-your-own-words |
| 把提示词改深 | 直接使用 | q-sharpen |
| 学描述自己构建物的专业词 | 直接使用 | q-reframe |
| 平实地理解一个系统或改动 | 直接使用 | q-teach |
| 重建最近的工作上下文 | 直接使用 | q-recall |
| 本次对话的进度 | 直接使用 | q-ketchup |
| 核验性能数字 | 直接使用 | q-benchmark-checklist |
| 文档、RFC、README、PR 描述、提交信息 | 直接使用 | q-technical-writing |
| TypeScript 代码 | 直接使用 | q-typescript-best-practices |
| 审查前清理注释 | 直接使用 | q-no-comments |
| 清理文字 | 直接使用 | q-unslop |
| 用普通人话复述 | 直接使用 | q-bro |
| 项目验证技能 | 直接使用 | q-create-verification-skill / q-maintain-verification-skill |
| 形式化验证 | 直接使用 | q-create-formal-verification-skill / q-maintain-formal-verification-skill |
| 状态图 | 直接使用 | q-statechart |
| 大范围、跨领域或无人值守 | 直接使用 | q-figure-it-out |
| 保留决策轨迹 | 直接使用 | q-show-me-your-work |
| 把工作习惯变成个人 mode | 直接使用 | q-automate-me |
| 把经验写回技能 | 直接使用 | q-reflect |
| 让重复错误无法再发生 | 直接使用 | q-correct |
| 不知道该用什么 | 直接使用 | q-help |

每个工作流结束前做三件事：在真实产物上验证；按可验证单元整理提交；用 q-unslop 写最终报告。
