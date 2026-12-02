---
name: q-typescript-best-practices
description: "TypeScript 最佳实践。读取或编辑任何 .ts 或 .tsx 文件时使用。"
paths: ["**/*.ts", "**/*.tsx"]
disable-model-invocation: true
---

# TypeScript 最佳实践

先应用 `../q-principle-type-system-discipline/SKILL.md`。

| 规则 | 摘要 |
|------|------|
| 可辨识联合 | 用 `kind` 字面量判别字段建模变体，让不可能的状态无法表达。不要用可选字段袋子。 |
| 品牌类型 | 用 `& { readonly __brand: "X" }` 给基础类型打品牌，防止混用。边界只校验一次。品牌来自验证型类型守卫（`input is AgentId`），永远不要来自 `as`。 |
| 构造式建模 | 让非法值根本构造不出来。非空用 `[T, ...T[]]`，偶数长度用 `[T, T][]`，时间范围用 `start` 加 `duration`。不要靠运行时守卫，也不要指望 refinement types。 |
| 最简的全函数类型 | 所有操作对整个 `T[]` 都成立时保留 `T[]`。只有当松散类型逼出 `!`、cast 或"不应该发生"的 throw 时，才加强到 `NonEmpty<T>`。 |
| `unknown` 优于 `any` | 外部数据是 `unknown`。 |
| schema 优先于手写守卫 | 手写逐属性类型守卫之前，先用仓库已有的运行时 schema 库，并从 schema 推导类型，例如 `z.infer`。 |
| 不用 `as` cast | 每个 `as` 都是潜在的运行时崩溃。只在验证之后 cast。 |
| 收窄层级 | 判别字段 switch > `in` 运算符 > `typeof`/`instanceof` > 自定义类型守卫 > `as`。 |
| 类型守卫 | 必须验证它声称的东西。说谎的守卫比 `as` 更糟，因为 bug 藏在"这是安全的"名字后面。命名为 `isX` 或 `hasX`。 |
| 穷尽性 | 在 default 分支里写 `const _exhaustive: never = x;`，新增变体时编译器会报错。 |
| `satisfies` 优于 `as` | 校验值，同时不收窄字面量类型。 |
| 边界校验 | 数据进入时解析成命名的领域类型。`Record<string, unknown>`（无论怎么写）止于这次解析。内部信任类型。见 `../q-principle-boundary-discipline/SKILL.md`。 |
| 从 schema 派生类型 | 声明新 interface 前，先用 `Pick`/`Omit`/`Parameters`/`ReturnType`/`Awaited`/`typeof`。 |
| 对象参数 | 传对象，不传位置参数，让参数顺序自解释。热路径跳过（逐帧渲染、分词器、解析器）。 |
| 真实测试 | 能跑的就不要 mock。优先用框架的真实测试原语，带泄漏和可释放检查；UI 在运行中的构建里验证。只 mock 本地跑不了的东西。 |
| 结构化遥测 | 优先用结构化日志诊断，带足够上下文，能从 id 追到问题。上线代码里不用 `console.log`。 |

示例：`references/patterns.md`。
